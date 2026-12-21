require "../spec_helper"
require "../../src/aws-sdk/core/sigv4_signer"
require "../../src/aws-sdk/core/sigv4a_signer"
require "../../src/aws-sdk/core/auth"

# SigV4 against AWS's published test suite and documented examples
# (https://docs.aws.amazon.com/general/latest/gr/sigv4_signing.html), using
# the suite's credentials, region, service and timestamp. One deviation: the
# signer always signs `x-amz-content-sha256` (S3 requires it; boto3, Go and
# JS v3 do the same), so expected canonical requests include it and the
# signatures differ from the published ones.

# Shared reference values used by every fixture.
private ACCESS_KEY = "AKIDEXAMPLE"
private SECRET_KEY = "wJalrXUtnFEMI/K7MDENG+bPxRfiCYEXAMPLEKEY"
private REGION     = "us-east-1"
private SERVICE    = "service"
private TIMESTAMP  = Time.utc(2015, 8, 30, 12, 36, 0)

# SHA-256 of the empty string.
EMPTY_BODY_SHA = "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"

private def make_signer(session_token : String? = nil) : AWS::Core::SigV4Signer
  provider = AWS::Auth::StaticCredentials.new(ACCESS_KEY, SECRET_KEY, session_token)
  AWS::Core::SigV4Signer.new(SERVICE, REGION, provider)
end

private def fixture_signer
  AWS::Core::SigV4Signer.new(
    "execute-api",
    "us-east-1",
    AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
  )
end

# A request shaped like the test-suite fixtures: path, optional query, Host
# and X-Amz-Date.
private def make_request(
  method : String,
  path : String,
  *,
  query : String? = nil,
  headers : ::HTTP::Headers = ::HTTP::Headers.new,
  body : String? = nil,
) : ::HTTP::Request
  full_path = query.nil? ? path : "#{path}?#{query}"
  req = ::HTTP::Request.new(method, full_path, headers, body)
  req.headers["Host"] = "example.amazonaws.com" unless req.headers.has_key?("Host")
  req.headers["X-Amz-Date"] = "20150830T123600Z"
  req
end

describe AWS::Core::SigV4Signer do
  it "does not print the secret or the signing key it caches" do
    signer = AWS::Core::SigV4Signer.new("s3", "us-east-1", AWS::CredentialsResolver.static("AKIDEXAMPLE", "raw-secret-key"))
    signer.sign(HTTP::Request.new("GET", "/", HTTP::Headers{"Host" => "s3.amazonaws.com"}))
    signer.@signing_key_cache.should_not be_nil
    [signer.inspect, signer.pretty_inspect, signer.to_s].each do |printed|
      printed.should_not contain("raw-secret-key")
      printed.should_not contain("Bytes")
    end
    signer.inspect.should contain(%(service="s3" region="us-east-1"))
  end

  describe "#canonical_request — protocol fixtures" do
    it "get-vanilla (minimal GET, empty body)" do
      req = make_request("GET", "/")
      expected = <<-CR
        GET
        /

        host:example.amazonaws.com
        x-amz-content-sha256:#{EMPTY_BODY_SHA}
        x-amz-date:20150830T123600Z

        host;x-amz-content-sha256;x-amz-date
        #{EMPTY_BODY_SHA}
        CR
      make_signer.canonical_request(req).should eq(expected)
    end

    it "get-vanilla-query (query string preserved verbatim)" do
      req = make_request("GET", "/", query: "Param1=value1")
      expected = <<-CR
        GET
        /
        Param1=value1
        host:example.amazonaws.com
        x-amz-content-sha256:#{EMPTY_BODY_SHA}
        x-amz-date:20150830T123600Z

        host;x-amz-content-sha256;x-amz-date
        #{EMPTY_BODY_SHA}
        CR
      make_signer.canonical_request(req).should eq(expected)
    end

    it "get-vanilla-query-order-key-case (params sorted lexicographically, case-sensitive)" do
      # Byte-wise sort: `Param10` would sort before `Param2`.
      req = make_request("GET", "/", query: "Param2=value2&Param1=value1")
      expected = <<-CR
        GET
        /
        Param1=value1&Param2=value2
        host:example.amazonaws.com
        x-amz-content-sha256:#{EMPTY_BODY_SHA}
        x-amz-date:20150830T123600Z

        host;x-amz-content-sha256;x-amz-date
        #{EMPTY_BODY_SHA}
        CR
      make_signer.canonical_request(req).should eq(expected)
    end

    it "get-vanilla-query-unreserved (RFC 3986 unreserved chars are NOT percent-encoded)" do
      unreserved = "-._~0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
      req = make_request("GET", "/", query: "Param1=#{unreserved}")
      expected = <<-CR
        GET
        /
        Param1=#{unreserved}
        host:example.amazonaws.com
        x-amz-content-sha256:#{EMPTY_BODY_SHA}
        x-amz-date:20150830T123600Z

        host;x-amz-content-sha256;x-amz-date
        #{EMPTY_BODY_SHA}
        CR
      make_signer.canonical_request(req).should eq(expected)
    end

    it "get-space (space in path encoded as %20)" do
      # `+` is not a path encoding of space. Checked via `canonical_path`
      # because `HTTP::Request` rejects a raw space; the presigner passes
      # caller paths through the same method.
      make_signer.canonical_path("/example space").should eq("/example%20space")
    end

    it "encodes non-unreserved bytes in query values as %XX with UPPERCASE hex" do
      # Query keys and values: every byte outside `A-Za-z0-9-_.~` becomes
      # `%HH` with uppercase hex, which AWS's canonical hash requires.
      # The value arrives wire-encoded (`%20`; `+` is a literal plus) and is
      # decoded then re-encoded; the high-bit bytes check `HEX[b >> 4]`.
      req = make_request("GET", "/", query: "k=%20+%C3%A9")
      cr = make_signer.canonical_request(req)
      cr.lines[2].should eq("k=%20%2B%C3%A9")
    end

    it "get-header-value-trim (whitespace trimmed and internal runs collapsed)" do
      # Canonical headers are also sorted by lowercased name.
      headers = ::HTTP::Headers.new
      headers["My-Header1"] = "    a   b   c  "
      req = make_request("GET", "/", headers: headers)
      expected = <<-CR
        GET
        /

        host:example.amazonaws.com
        my-header1:a b c
        x-amz-content-sha256:#{EMPTY_BODY_SHA}
        x-amz-date:20150830T123600Z

        host;my-header1;x-amz-content-sha256;x-amz-date
        #{EMPTY_BODY_SHA}
        CR
      make_signer.canonical_request(req).should eq(expected)
    end

    it "get-header-key-duplicate (multiple values for the same header combined by comma)" do
      # Values joined with `,` in send order (RFC 7230 §3.2.2).
      headers = ::HTTP::Headers.new
      headers.add("My-Header1", "value1")
      headers.add("My-Header1", "value2")
      headers.add("My-Header1", "value3")
      req = make_request("GET", "/", headers: headers)
      expected = <<-CR
        GET
        /

        host:example.amazonaws.com
        my-header1:value1,value2,value3
        x-amz-content-sha256:#{EMPTY_BODY_SHA}
        x-amz-date:20150830T123600Z

        host;my-header1;x-amz-content-sha256;x-amz-date
        #{EMPTY_BODY_SHA}
        CR
      make_signer.canonical_request(req).should eq(expected)
    end

    it "post-vanilla (POST verb, empty body)" do
      req = make_request("POST", "/")
      cr = make_signer.canonical_request(req)
      cr.lines[0].should eq("POST")
      cr.lines.last.should eq(EMPTY_BODY_SHA)
    end

    it "post-x-www-form-urlencoded (form body hashed as-is, not parsed into query)" do
      headers = ::HTTP::Headers.new
      headers["Content-Type"] = "application/x-www-form-urlencoded"
      req = make_request("POST", "/", headers: headers, body: "Param1=value1")
      cr = make_signer.canonical_request(req)
      cr.lines[0].should eq("POST")
      cr.lines[2].should eq("")
      cr.lines.last.should eq("9095672bbd1f56dfc5b65f3e153adc8731a4a654192329106275f4c7b24d0b6e")
    end

    it "same-key query params sort by value (AWS canonical-query secondary sort)" do
      # SigV4: "Parameters with duplicate names should be sorted by value."
      req = make_request("GET", "/", query: "Filter.1=B&Filter.1=A")
      cr = make_signer.canonical_request(req)
      cr.lines[2].should eq("Filter.1=A&Filter.1=B")
    end

    it "empty path canonicalizes to /" do
      # Checked via `canonical_path`, since `HTTP::Request` rejects an empty
      # resource; the presigner can pass one.
      make_signer.canonical_path("").should eq("/")
    end

    it "post-vanilla-empty-query-value (emits trailing `=` for empty values)" do
      # Dropping the `=` would not match the server's canonical query.
      req = make_request("POST", "/", query: "Param1=")
      cr = make_signer.canonical_request(req)
      cr.lines[2].should eq("Param1=")
    end

    it "preserves a pre-set X-Amz-Content-Sha256 (streaming middleware → UNSIGNED-PAYLOAD)" do
      # The canonical request must commit to the header's sentinel; hashing
      # instead would consume a streamed body and sign the wrong hash.
      req = make_request("PUT", "/big.bin", body: "should-not-be-hashed")
      req.headers["X-Amz-Content-Sha256"] = "UNSIGNED-PAYLOAD"
      cr = make_signer.canonical_request(req)
      cr.should contain("x-amz-content-sha256:UNSIGNED-PAYLOAD")
      cr.lines.last.should eq("UNSIGNED-PAYLOAD")
    end
  end

  describe "session_token_header override (S3 Express)" do
    # S3 Express signs its session token as `x-amz-s3session-token`
    # (`session_token_header:`, set by `S3ExpressMiddleware`).

    it "emits the session token under the override name" do
      signer = make_signer(session_token: "express-token")
      req = make_request("GET", "/")
      signer.sign(req, session_token_header: "x-amz-s3session-token")
      req.headers["x-amz-s3session-token"]?.should eq("express-token")
      req.headers["X-Amz-Security-Token"]?.should be_nil
    end

    it "falls back to X-Amz-Security-Token when no override is set" do
      signer = make_signer(session_token: "vanilla-token")
      req = make_request("GET", "/")
      signer.sign(req)
      req.headers["X-Amz-Security-Token"]?.should eq("vanilla-token")
      req.headers["x-amz-s3session-token"]?.should be_nil
    end

    it "includes the override token in the canonical request + signed-headers list" do
      signer = make_signer(session_token: "express-token")
      req = make_request("GET", "/")
      signer.sign(req, session_token_header: "x-amz-s3session-token")
      auth = req.headers["Authorization"]
      signed_headers = auth.split("SignedHeaders=", 2).last.split(",", 2).first
      signed_headers.should contain("x-amz-s3session-token")
      signed_headers.should_not contain("x-amz-security-token")
    end
  end

  describe "credentials override (S3 Express)" do
    it "signs with the per-call credentials when provided" do
      # `S3ExpressMiddleware` passes session credentials via `credentials:`.
      base_provider = AWS::Auth::StaticCredentials.new(ACCESS_KEY, SECRET_KEY)
      signer = AWS::Core::SigV4Signer.new("s3", "us-west-2", base_provider)
      session_creds = AWS::Auth::Credentials.new(
        access_key_id: "EXPRESS_AKID",
        secret_access_key: "EXPRESS_SECRET",
        session_token: "express-token",
      )
      req = make_request("GET", "/")
      signer.sign(req, credentials: session_creds, session_token_header: "x-amz-s3session-token")
      # The per-call access key drove the signing key.
      req.headers["Authorization"].should contain("Credential=EXPRESS_AKID/")
      req.headers["x-amz-s3session-token"]?.should eq("express-token")
    end
  end

  describe "#string_to_sign" do
    it "concatenates algorithm / timestamp / credential scope / canonical-request hash" do
      req = make_request("GET", "/")
      cr = make_signer.canonical_request(req)
      sts = make_signer.string_to_sign(cr, TIMESTAMP)
      # The canonical-request hash differs from AWS's published value because
      # of the added `x-amz-content-sha256` header.
      expected = <<-STS
        AWS4-HMAC-SHA256
        20150830T123600Z
        20150830/us-east-1/service/aws4_request
        bd2af82b09d2569ab8594ef6bcc1638c8675cb753915d0f401b2f40ecde6f823
        STS
      sts.should eq(expected)
    end
  end

  describe "#sign" do
    it "produces a verifiable Authorization header for the get-vanilla fixture" do
      # Differs from the published fixture because of the added
      # `x-amz-content-sha256` header; AWS recomputes the canonical request
      # from the headers it receives, so either verifies.
      req = make_request("GET", "/")
      make_signer.sign(req, at: TIMESTAMP)
      req.headers["Authorization"].should eq(
        "AWS4-HMAC-SHA256 Credential=AKIDEXAMPLE/20150830/us-east-1/service/aws4_request, SignedHeaders=host;x-amz-content-sha256;x-amz-date, Signature=726c5c4879a6b4ccbbd3b24edbd6b8826d34f87450fbbf4e85546fc7ba9c1642"
      )
    end

    it "adds X-Amz-Date matching the signing timestamp when absent" do
      # Written from `at:` so the header and the scope agree.
      req = ::HTTP::Request.new("GET", "/", ::HTTP::Headers{"Host" => "example.amazonaws.com"})
      make_signer.sign(req, at: TIMESTAMP)
      req.headers["X-Amz-Date"].should eq("20150830T123600Z")
    end

    it "adds X-Amz-Security-Token when the signer carries a session token" do
      signer = make_signer(session_token: "session-abc")
      req = ::HTTP::Request.new("GET", "/", ::HTTP::Headers{"Host" => "example.amazonaws.com"})
      signer.sign(req, at: TIMESTAMP)
      req.headers["X-Amz-Security-Token"].should eq("session-abc")
      req.headers["Authorization"].should contain("x-amz-security-token")
    end

    it "omits X-Amz-Security-Token when no session token is present" do
      req = ::HTTP::Request.new("GET", "/", ::HTTP::Headers{"Host" => "example.amazonaws.com"})
      make_signer.sign(req, at: TIMESTAMP)
      req.headers.has_key?("X-Amz-Security-Token").should be_false
    end

    it "leaves an IO::Memory body readable in full" do
      # Hashed via `to_slice`, without moving `pos`.
      payload = %({"action":"do-the-thing"})
      req = ::HTTP::Request.new(
        "POST", "/",
        ::HTTP::Headers{"Host" => "example.amazonaws.com", "Content-Type" => "application/json"},
        ::IO::Memory.new(payload),
      )
      make_signer.sign(req, at: TIMESTAMP)
      req.body.not_nil!.gets_to_end.should eq(payload)
    end

    it "keeps a pre-set X-Amz-Content-Sha256 without reading the body" do
      ["UNSIGNED-PAYLOAD", "0123456789abcdef" * 4].each do |preset|
        # The signer refuses to hash a pipe.
        reader, writer = IO.pipe
        req = ::HTTP::Request.new(
          "PUT", "/key",
          ::HTTP::Headers{"Host" => "example.amazonaws.com", "X-Amz-Content-Sha256" => preset},
          reader,
        )
        make_signer.sign(req, at: TIMESTAMP)
        req.headers.get("X-Amz-Content-Sha256").should eq([preset])
        reader.close
        writer.close
      end
    end

    it "SIGV4_HEADERS names every header a signer writes" do
      # The middleware deletes these before signing each attempt.
      provider = AWS::Auth::StaticCredentials.new(ACCESS_KEY, SECRET_KEY, "token")
      sigv4 = AWS::Core::SigV4Signer.new(SERVICE, REGION, provider)
      written = Set(String).new
      [
        ->(request : ::HTTP::Request) { sigv4.sign(request) },
        ->(request : ::HTTP::Request) { sigv4.sign(request, session_token_header: "x-amz-s3session-token") },
        ->(request : ::HTTP::Request) { AWS::Core::SigV4aSigner.new(SERVICE, "*", provider).sign(request) },
      ].each do |sign|
        request = ::HTTP::Request.new("GET", "/")
        sign.call(request)
        request.headers.each { |name, _| written << name.downcase }
      end
      written.should eq(AWS::Core::SigV4Signer::SIGV4_HEADERS.map(&.downcase).to_set)
    end

    # RFC 3986 §5.2.4 dot-segment and `//` normalization, which SigV4
    # requires for every service but S3.
    describe "non-S3 path normalization" do
      it "collapses repeated slashes" do
        signer = AWS::Core::SigV4Signer.new("dynamodb", "us-east-1", AWS::CredentialsResolver.static("AK", "SK"))
        req = ::HTTP::Request.new("GET", "//foo//bar", ::HTTP::Headers{"Host" => "h"})
        signer.sign(req, at: Time.utc(2024, 1, 1))
        # Signs the same as `/foo/bar`.
        req2 = ::HTTP::Request.new("GET", "/foo/bar", ::HTTP::Headers{"Host" => "h"})
        signer.sign(req2, at: Time.utc(2024, 1, 1))
        sig1 = req.headers["Authorization"].split("Signature=").last
        sig2 = req2.headers["Authorization"].split("Signature=").last
        sig1.should eq(sig2)
      end

      it "removes `.` segments and resolves `..`" do
        signer = AWS::Core::SigV4Signer.new("dynamodb", "us-east-1", AWS::CredentialsResolver.static("AK", "SK"))
        req_dotted = ::HTTP::Request.new("GET", "/a/./b/../c", ::HTTP::Headers{"Host" => "h"})
        req_normal = ::HTTP::Request.new("GET", "/a/c", ::HTTP::Headers{"Host" => "h"})
        signer.sign(req_dotted, at: Time.utc(2024, 1, 1))
        signer.sign(req_normal, at: Time.utc(2024, 1, 1))
        sig1 = req_dotted.headers["Authorization"].split("Signature=").last
        sig2 = req_normal.headers["Authorization"].split("Signature=").last
        sig1.should eq(sig2)
      end

      it "leaves S3-family paths unchanged (single-encode preserves wire form)" do
        signer = AWS::Core::SigV4Signer.new("s3", "us-east-1", AWS::CredentialsResolver.static("AK", "SK"))
        # S3 keys may contain `..` and `//` literally.
        req = ::HTTP::Request.new("GET", "/bucket/foo/../bar", ::HTTP::Headers{"Host" => "h"})
        signer.sign(req, at: Time.utc(2024, 1, 1))
        req2 = ::HTTP::Request.new("GET", "/bucket/bar", ::HTTP::Headers{"Host" => "h"})
        signer.sign(req2, at: Time.utc(2024, 1, 1))
        sig1 = req.headers["Authorization"].split("Signature=").last
        sig2 = req2.headers["Authorization"].split("Signature=").last
        sig1.should_not eq(sig2)
      end
    end

    it "normalizes a non-UTC `at:` timestamp to UTC before formatting" do
      # X-Amz-Date and the scope date must be UTC whatever zone `at:` is in.
      utc_ts = Time.utc(2015, 8, 30, 12, 36, 0)
      offset_ts = utc_ts.in(Time::Location.fixed("PST", -8 * 3600))
      offset_ts.to_unix.should eq(utc_ts.to_unix)

      req_utc = make_request("GET", "/")
      req_offset = make_request("GET", "/")
      make_signer.sign(req_utc, at: utc_ts)
      make_signer.sign(req_offset, at: offset_ts)

      req_utc.headers["X-Amz-Date"].should eq("20150830T123600Z")
      req_offset.headers["X-Amz-Date"].should eq("20150830T123600Z")
      req_offset.headers["Authorization"].should eq(req_utc.headers["Authorization"])
    end

    it "picks up rotated credentials on subsequent sign() calls without rebuilding the signer" do
      # The signer asks its provider on each call, so rotated keys apply
      # without rebuilding it.
      provider = RotatingProvider.new(
        AWS::Auth::Credentials.new("AKIA_INITIAL", "secret-initial"),
      )
      signer = AWS::Core::SigV4Signer.new(SERVICE, REGION, provider)

      req1 = ::HTTP::Request.new("GET", "/", ::HTTP::Headers{"Host" => "example.amazonaws.com"})
      signer.sign(req1, at: TIMESTAMP)
      req1.headers["Authorization"].should contain("Credential=AKIA_INITIAL/")

      provider.set(AWS::Auth::Credentials.new("AKIA_ROTATED", "secret-rotated"))

      req2 = ::HTTP::Request.new("GET", "/", ::HTTP::Headers{"Host" => "example.amazonaws.com"})
      signer.sign(req2, at: TIMESTAMP)
      req2.headers["Authorization"].should contain("Credential=AKIA_ROTATED/")

      # The derived signing key must change too, not just the access key ID.
      sig1 = req1.headers["Authorization"].split("Signature=").last
      sig2 = req2.headers["Authorization"].split("Signature=").last
      sig1.should_not eq(sig2)
    end

    it "invalidates the signing-key cache on same-AKID-different-secret rotation" do
      # `k_signing` derives from the secret, so the cache keys on (date,
      # AKID, secret).
      provider = RotatingProvider.new(
        AWS::Auth::Credentials.new("AKIA_SAME", "secret-before"),
      )
      signer = AWS::Core::SigV4Signer.new(SERVICE, REGION, provider)

      req1 = ::HTTP::Request.new("GET", "/", ::HTTP::Headers{"Host" => "example.amazonaws.com"})
      signer.sign(req1, at: TIMESTAMP)

      provider.set(AWS::Auth::Credentials.new("AKIA_SAME", "secret-after"))

      req2 = ::HTTP::Request.new("GET", "/", ::HTTP::Headers{"Host" => "example.amazonaws.com"})
      signer.sign(req2, at: TIMESTAMP)

      sig1 = req1.headers["Authorization"].split("Signature=").last
      sig2 = req2.headers["Authorization"].split("Signature=").last
      sig1.should_not eq(sig2)
    end
  end

  # S3 signs the path as sent (single-encoded); every other service
  # double-encodes. Generated clients percent-encode path labels, so these
  # requests use the encoded wire form.
  describe "S3 single-encoded canonical path" do
    s3_creds = AWS::Auth::StaticCredentials.new(
      "AKIAIOSFODNN7EXAMPLE",
      "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY",
    )
    s3_signer = AWS::Core::SigV4Signer.new("s3", "us-east-1", s3_creds)
    s3_time = Time.utc(2013, 5, 24)

    it "keeps a pre-encoded S3 path verbatim in the canonical request" do
      req = ::HTTP::Request.new("GET", "/my-bucket/my%20key%2Bplus.txt", ::HTTP::Headers{
        "Host"       => "s3.us-east-1.amazonaws.com",
        "X-Amz-Date" => "20130524T000000Z",
      })
      canonical_uri = s3_signer.canonical_request(req).split('\n')[1]
      canonical_uri.should eq("/my-bucket/my%20key%2Bplus.txt")
    end

    it "double-encodes the same pre-encoded path for a non-S3 service" do
      req = make_request("GET", "/my-bucket/my%20key.txt")
      canonical_uri = make_signer.canonical_request(req).split('\n')[1]
      canonical_uri.should eq("/my-bucket/my%2520key.txt")
    end

    it "reproduces the AWS-documented S3 GetObject Authorization header" do
      # https://docs.aws.amazon.com/AmazonS3/latest/API/sig-v4-header-based-auth.html
      # "Example: GET Object" with the published example keypair.
      req = ::HTTP::Request.new("GET", "/test.txt", ::HTTP::Headers{
        "Host"  => "examplebucket.s3.amazonaws.com",
        "Range" => "bytes=0-9",
      })
      s3_signer.sign(req, at: s3_time)
      req.headers["Authorization"].should eq(
        "AWS4-HMAC-SHA256 Credential=AKIAIOSFODNN7EXAMPLE/20130524/us-east-1/s3/aws4_request, " \
        "SignedHeaders=host;range;x-amz-content-sha256;x-amz-date, " \
        "Signature=f0e8bdb87c964420e857bd35b5d6ed310bd44f0170aba48dd91039c6036bdb41"
      )
    end
  end

  describe ".compute_body_hash" do
    it "exposes compute_body_hash as a public class method (middleware + power-user hook)" do
      # SigningMiddleware pre-fills X-Amz-Content-Sha256 with it.
      req = ::HTTP::Request.new(
        "POST", "/",
        ::HTTP::Headers{"Host" => "example.amazonaws.com"},
        ::IO::Memory.new(%({"k":"v"})),
      )
      hash = AWS::Core::SigV4Signer.compute_body_hash(req)
      hash.should eq("666c1aa02e8068c6d5cc1d3295009432c16790bec28ec8ce119d0d1a18d61319")
    end

    # The signature covers a body from its current position, and the standard
    # library sends it from there too.
    it "hashes an IO::Memory body from its position, the bytes HTTP::Request writes" do
      body = ::IO::Memory.new("hello world")
      body.pos = 6
      request = ::HTTP::Request.new("PUT", "/x", ::HTTP::Headers.new, body)
      hash = AWS::Core::SigV4Signer.compute_body_hash(request)

      wire = ::IO::Memory.new
      request.to_io(wire)
      sent = wire.to_s.split("\r\n\r\n", 2).last
      sent.should eq("world")
      hash.should eq(::Digest::SHA256.hexdigest(sent))
    end

    it "hashes a File body from its position and leaves it there" do
      file = ::File.tempfile("sigv4-offset", &.print("hello world"))
      ::File.open(file.path) do |body|
        body.pos = 6
        request = ::HTTP::Request.new("PUT", "/x", ::HTTP::Headers.new, body)
        AWS::Core::SigV4Signer.compute_body_hash(request).should eq(::Digest::SHA256.hexdigest("world"))
        body.pos.should eq(6)
      end
    ensure
      file.try(&.delete)
    end
  end

  # From the endpoint rule set's selected `authSchemes` entry.
  describe "per-call scope overrides" do
    it "derives a new signing key when the service or region changes between calls" do
      at = Time.utc(2024, 5, 1, 12, 0, 0)
      signature = ->(signer : AWS::Core::SigV4Signer, service : String, region : String) {
        request = ::HTTP::Request.new("GET", "/", ::HTTP::Headers{"Host" => "h"})
        signer.sign(request, at, service: service, region: region)
        request.headers["Authorization"].split("Signature=").last
      }

      reused = fixture_signer
      [{"s3", "us-east-1"}, {"s3-object-lambda", "us-east-1"}, {"s3-object-lambda", "eu-west-1"}].each do |service, region|
        signature.call(reused, service, region).should eq(signature.call(fixture_signer, service, region))
      end
    end

    it "single_encode_path? branches on the EFFECTIVE service (s3 family)" do
      # S3-family services single-encode the path, others double-encode it.
      signer = AWS::Core::SigV4Signer.new(
        "dynamodb",
        "us-east-1",
        AWS::CredentialsResolver.static("AKID", "SECRET"),
      )
      at = Time.utc(2024, 5, 1, 12, 0, 0)
      req = ::HTTP::Request.new("GET", "/foo%20bar", ::HTTP::Headers{"Host" => "x"})
      signer.sign(req, at, service: "s3")
      req.headers["Authorization"].should contain("/s3/aws4_request")
      signature = req.headers["Authorization"].split("Signature=").last

      # An S3 signer signs the same request the same way; its path is encoded once.
      s3_req = ::HTTP::Request.new("GET", "/foo%20bar", ::HTTP::Headers{"Host" => "x"})
      AWS::Core::SigV4Signer.new("s3", "us-east-1", AWS::CredentialsResolver.static("AKID", "SECRET")).sign(s3_req, at)
      s3_req.headers["Authorization"].split("Signature=").last.should eq(signature)
      signer.canonical_path("/foo%20bar", service: "s3").should eq("/foo%20bar")
      signer.canonical_path("/foo%20bar").should eq("/foo%2520bar")
    end
  end

  describe "canonical query with a trailing / adjacent-delimiter empty pair" do
    it "skips empty query splits so the signature agrees with what the server canonicalizes" do
      # A stray `&` (e.g. `?tenant=abc&` from a pasted endpoint URL) must not add
      # an empty pair to the canonical query; the server ignores it, so the
      # signatures would differ. Presigning drops empties too.
      at = Time.utc(2024, 5, 1, 12, 34, 56)
      authorizations = {"/?tenant=abc&", "/?tenant=abc"}.map do |resource|
        request = HTTP::Request.new("GET", resource, ::HTTP::Headers{"Host" => "example.amazonaws.com"})
        fixture_signer.sign(request, at: at)
        request.headers["Authorization"]
      end
      authorizations[0].should eq(authorizations[1])
    end
  end

  describe "#clock_skew" do
    it "the recorded offset is applied on the next sign() call" do
      # A retry re-signs with the corrected timestamp.
      signer = fixture_signer
      signer.clock_skew = 10.minutes
      request = ::HTTP::Request.new("GET", "/", ::HTTP::Headers{"Host" => "example.amazonaws.com"})
      signer.sign(request)
      raw = request.headers["X-Amz-Date"]
      stamped = ::Time.parse_utc(raw, "%Y%m%dT%H%M%SZ")
      (stamped - ::Time.utc).total_minutes.should be_close(10.0, 0.1)
    end
  end

  # Lowercased, as the Host header is (RFC 9110 §5.4) and as AWS
  # canonicalizes it.
  describe ".canonical_host" do
    it "lowercases the host" do
      AWS::Core::SigV4Signer.canonical_host(URI.parse("https://EXAMPLE.com/path"))
        .should eq("example.com")
    end

    it "leaves an already-lowercase host alone" do
      AWS::Core::SigV4Signer.canonical_host(URI.parse("https://example.com"))
        .should eq("example.com")
    end

    it "includes a non-default port and lowercases only the host" do
      AWS::Core::SigV4Signer.canonical_host(URI.parse("https://LOCALHOST:4566"))
        .should eq("localhost:4566")
    end
  end

  # Single encoding applies only to the S3 family (s3, s3express,
  # s3-outposts, s3-object-lambda), not to names that merely start with
  # `s3` such as `s3tables`.
  describe "#canonical_path single-encoding boundary" do
    creds = AWS::CredentialsResolver.static("AKID", "secret")
    signer = AWS::Core::SigV4Signer.new("test", "us-east-1", creds)

    it "double-encodes `:` for plain s3tables (REST JSON, signs as `s3tables`)" do
      # The wire form's `%3A` becomes `%253A` under generic encoding.
      signer.canonical_path("/tables/arn%3Aaws%3As3tables%3A%3A123%3Abucket/foo", service: "s3tables")
        .should contain("%253A")
    end

    it "single-encodes for the canonical S3 service" do
      signer.canonical_path("/key%3Awith%3Acolons", service: "s3")
        .should eq("/key%3Awith%3Acolons")
    end

    it "single-encodes for s3express / s3-outposts / s3-object-lambda" do
      ["s3express", "s3-outposts", "s3-object-lambda"].each do |svc|
        signer.canonical_path("/x%3Ay", service: svc).should eq("/x%3Ay")
      end
    end

    it "double-encodes for hypothetical `s3foo` and other non-family names that share the prefix" do
      signer.canonical_path("/x%3Ay", service: "s3foo").should contain("%253A")
      signer.canonical_path("/x%3Ay", service: "lambda").should contain("%253A")
    end
  end

  # A last segment that is `..` (`/a/..`) leaves a trailing `/`; one that
  # merely ends in `..` (`/a..`) is a filename and does not.
  describe "#canonical_path trailing-slash rule" do
    creds = AWS::CredentialsResolver.static("AKID", "secret")
    signer = AWS::Core::SigV4Signer.new("test", "us-east-1", creds)

    it "preserves `/a..` verbatim (filename ending in `..`, not a parent ref)" do
      signer.canonical_path("/a..", service: "test").should eq("/a..")
    end

    it "appends a trailing slash for `/a/..` (real parent-ref segment)" do
      signer.canonical_path("/a/..", service: "test").should eq("/")
    end

    it "preserves the leading slash when `..` would escape root" do
      # RFC 3986 §5.2.4: `..` at the root is a no-op.
      signer.canonical_path("/..", service: "test").should eq("/")
      signer.canonical_path("/../../x", service: "test").should eq("/x")
      signer.canonical_path("/../a/b", service: "test").should eq("/a/b")
    end
  end

  # `UNSIGNED_HEADERS` are left out of the canonical request: proxies change
  # some (`User-Agent`, `X-Amzn-Trace-Id`) and others are not request
  # semantics (`Authorization`, `Expect`, `Transfer-Encoding`).
  describe "UNSIGNED_HEADERS" do
    it "excludes the unsigned set from the canonical request's SignedHeaders" do
      signer = AWS::Core::SigV4Signer.new("svc", "us-east-1", AWS::CredentialsResolver.static("AKID", "secret"))
      request = ::HTTP::Request.new(
        "GET",
        "/",
        ::HTTP::Headers{
          "Host"              => "example.amazonaws.com",
          "Authorization"     => "stale",
          "User-Agent"        => "should-not-be-signed",
          "X-Amzn-Trace-Id"   => "Root=1-abc",
          "Expect"            => "100-continue",
          "Transfer-Encoding" => "chunked",
          "Connection"        => "close",
          "Content-Type"      => "application/json",
        },
      )
      signer.sign(request, at: Time.utc(2026, 1, 1))
      request.headers["Authorization"].should contain("SignedHeaders=content-type;host;x-amz-content-sha256;x-amz-date,")
    end
  end
end

# A provider whose credentials a spec can swap between `sign` calls.
private class RotatingProvider
  include AWS::Auth::CredentialProvider

  def initialize(@credentials : AWS::Auth::Credentials)
  end

  def set(creds : AWS::Auth::Credentials)
    @credentials = creds
  end

  def credentials : AWS::Auth::Credentials
    @credentials
  end
end
