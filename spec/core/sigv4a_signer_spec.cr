require "../spec_helper"
require "../../src/aws-sdk/core/sigv4a_signer"

# AWS's SigV4a signing test suite (vendor/aws-signing-test-suite/v4a). Per
# case: the derived key matches the published public key and verifies the
# published signatures; header signing yields the published canonical request
# and string to sign; a presigned URL's signature verifies against the
# suite's string to sign, so ours must be byte-identical.
#
# The signer always signs `x-amz-content-sha256`, so the expected canonical
# request gets that header added. Unnormalized paths and an unsigned session
# token are modes the SDK never uses and are skipped.

private SUITE      = Path[__DIR__, "..", "..", "vendor", "aws-signing-test-suite", "v4a"].expand.to_s
private EMPTY_HASH = "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"

private record SuiteCase, name : String, dir : String, context : JSON::Any do
  def file(name : String) : String
    File.read(File.join(dir, name))
  end

  def file?(name : String) : String?
    path = File.join(dir, name)
    File.exists?(path) ? File.read(path) : nil
  end

  def credentials : AWS::Auth::Credentials
    c = context["credentials"]
    AWS::Auth::Credentials.new(c["access_key_id"].as_s, c["secret_access_key"].as_s, c["token"]?.try(&.as_s))
  end

  def time : Time
    Time.parse_rfc3339(context["timestamp"].as_s)
  end

  def region : String
    context["region"].as_s
  end

  def service : String
    context["service"].as_s
  end

  def signer : AWS::Core::SigV4aSigner
    AWS::Core::SigV4aSigner.new(service, region, AWS::CredentialsResolver.static("unused", "unused"))
  end

  # `request.txt`: request line, headers (folded continuation lines
  # unfold into the previous value), blank line, body.
  def request : HTTP::Request
    head, _, body = file("request.txt").partition("\n\n")
    method, _ = head.lines.first.split(' ', 2)
    path, query = raw_resource
    resource = query ? "#{path}?#{wire_form(query)}" : path
    headers = [] of {String, String}
    head.lines[1..].each do |line|
      if line.starts_with?(' ') || line.starts_with?('\t')
        name, value = headers.pop
        headers << {name, "#{value} #{line.strip}"}
      else
        name, _, value = line.partition(':')
        headers << {name, value}
      end
    end
    http_headers = HTTP::Headers.new
    headers.each { |name, value| http_headers.add(name, value) }
    HTTP::Request.new(method, resource, http_headers, body.empty? ? nil : body)
  end

  # The request line's path and query, as written in the fixture (raw
  # UTF-8 and spaces included).
  def raw_resource : {String, String?}
    resource = file("request.txt").lines.first.split(' ', 2)[1].rchop(" HTTP/1.1")
    path, sep, query = resource.partition('?')
    {path, sep.empty? ? nil : query}
  end

  # A raw space or UTF-8 in the path, which no HTTP request carries:
  # checked through `canonical_path`, as the SigV4 spec does.
  def raw_path? : Bool
    raw_resource[0].each_byte.any? { |b| b == 0x20 || b >= 0x80 }
  end

  # Percent-encodes the bytes a request line can't carry raw; the
  # canonical query decodes them again.
  private def wire_form(query : String) : String
    String.build do |io|
      query.each_byte do |b|
        if b == 0x20 || b >= 0x80
          io << '%' << b.to_s(16).upcase.rjust(2, '0')
        else
          io.write_byte(b)
        end
      end
    end
  end

  def public_key : AWS::Core::P256::PublicKey?
    file?("public-key.json").try do |json|
      pub = JSON.parse(json)
      AWS::Core::P256::PublicKey.new(pub["X"].as_s.hexbytes, pub["Y"].as_s.hexbytes)
    end
  end

  def private_key : AWS::Core::P256::PrivateKey
    c = context["credentials"]
    AWS::Core::SigV4aSigner.derive_private_key(c["access_key_id"].as_s, c["secret_access_key"].as_s)
  end

  def skip_reason : String?
    return "no expected output (aws-c-auth doesn't run it either)" unless File.exists?(File.join(dir, "header-canonical-request.txt"))
    return "unnormalized path mode" if context["normalize"]? == JSON::Any.new(false)
    return "unsigned session token mode" if context["omit_session_token"]? == JSON::Any.new(true)
    nil
  end
end

private def suite_cases : Array(SuiteCase)
  Dir.children(SUITE).sort.map do |name|
    dir = File.join(SUITE, name)
    SuiteCase.new(name, dir, JSON.parse(File.read(File.join(dir, "context.json"))))
  end
end

# The fixture's canonical request with the `x-amz-content-sha256`
# header the signer always signs.
private def with_content_sha256(canonical : String, body_hash : String) : String
  return canonical if canonical.includes?("\nx-amz-content-sha256:")
  method, uri, query, rest = canonical.split('\n', 4)
  header_block, _, tail = rest.partition("\n\n")
  signed_headers, payload_hash = tail.split('\n', 2)
  headers = header_block.split('\n') << "x-amz-content-sha256:#{body_hash}"
  headers.sort_by! { |h| h.partition(':')[0] }
  signed = (signed_headers.split(';') << "x-amz-content-sha256").sort!
  [method, uri, query, headers.join('\n'), "", signed.join(';'), payload_hash].join('\n')
end

describe AWS::Core::SigV4aSigner do
  describe "AWS SigV4a test suite" do
    suite_cases.each do |c|
      if reason = c.skip_reason
        pending("#{c.name} (#{reason})") { }
        next
      end

      it "#{c.name}: derives the published public key, which verifies the published signatures" do
        derived = c.private_key.public_key
        if expected = c.file?("public-key.json")
          pub = JSON.parse(expected)
          derived.x.hexstring.should eq(pub["X"].as_s.downcase)
          derived.y.hexstring.should eq(pub["Y"].as_s.downcase)
        end
        verifier = c.public_key || derived
        {"header", "query"}.each do |kind|
          sts = c.file("#{kind}-string-to-sign.txt").to_slice
          signature = AWS::Core::P256::Signature.from_der(c.file("#{kind}-signature.txt").strip.hexbytes)
          verifier.verify(sts, signature).should be_true
        end
      end

      if c.raw_path?
        it "#{c.name}: canonical URI of the raw path" do
          c.signer.canonical_path(c.raw_resource[0]).should eq(c.file("header-canonical-request.txt").split('\n')[1])
        end
        pending("#{c.name}: header signing and presigning (a raw path can't ride in an HTTP request)") { }
        next
      end

      it "#{c.name}: header signing" do
        request = c.request
        c.signer.sign(request, c.time, credentials: c.credentials)
        authorization = request.headers.delete("Authorization").not_nil!
        canonical = c.signer.canonical_request(request)
        canonical.should eq(with_content_sha256(c.file("header-canonical-request.txt"), request.headers["X-Amz-Content-Sha256"]))

        string_to_sign = c.signer.string_to_sign(canonical, c.time)
        expected_sts = c.file("header-string-to-sign.txt").split('\n')
        actual_sts = string_to_sign.split('\n')
        actual_sts[0, 3].should eq(expected_sts[0, 3])
        actual_sts[3].should eq(OpenSSL::Digest.new("SHA256").update(canonical).final.hexstring)

        match = authorization.match!(/\AAWS4-ECDSA-P256-SHA256 Credential=([^,]+), SignedHeaders=([^,]+), Signature=([0-9a-f]+)\z/)
        match[1].should eq("#{c.credentials.access_key_id}/#{c.time.to_s("%Y%m%d")}/#{c.service}/aws4_request")
        c.private_key.public_key.verify(string_to_sign.to_slice, AWS::Core::P256::Signature.from_der(match[3].hexbytes)).should be_true
      end

      it "#{c.name}: presigning" do
        request = c.request
        host = request.headers["Host"]
        extra = HTTP::Headers.new
        request.headers.each { |name, values| values.each { |v| extra.add(name, v) } unless name.downcase == "host" }
        uri = URI.parse("https://#{host}#{request.resource}")
        url = c.signer.presigned_url(request.method, uri, c.context["expiration_in_seconds"].as_i.seconds, c.time,
          credentials: c.credentials, headers: extra,
          payload_hash: c.context["sign_body"]? == JSON::Any.new(true) ? OpenSSL::Digest.new("SHA256").update(request.body.try(&.gets_to_end) || "").final.hexstring : EMPTY_HASH)
        params = URI::Params.parse(url.query.not_nil!)
        params["X-Amz-Algorithm"].should eq("AWS4-ECDSA-P256-SHA256")
        params["X-Amz-Region-Set"].should eq(c.region)
        signature = AWS::Core::P256::Signature.from_der(params["X-Amz-Signature"].hexbytes)
        c.private_key.public_key.verify(c.file("query-string-to-sign.txt").to_slice, signature).should be_true
      end
    end
  end
end
