require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/testing"
require "../../src/aws-sdk/s3"
require "../../src/aws-sdk/presigner"

# Emits a `presign_<op>` method for every operation in `OPERATIONS`.
enable_presigning_for AWS::S3

# URL synthesis side of presigning; signer vectors live in `core/sigv4_presign_spec.cr`.
private def static_client(*, force_path_style : Bool = false, use_accelerate : Bool = false, use_dualstack : Bool = false)
  AWS::S3::Client.new(AWS::Config.new(
    region: "us-east-1",
    credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
    force_path_style: force_path_style,
    use_accelerate: use_accelerate,
    use_dualstack: use_dualstack,
  ))
end

# Region segment of `X-Amz-Credential` (`AKID/yyyymmdd/<region>/<service>/aws4_request`).
private def credential_scope_region(url : ::URI) : String
  cred = ::URI::Params.parse(url.query.not_nil!)["X-Amz-Credential"]
  cred.split('/')[2]
end

describe "AWS::S3::Client presigning" do
  describe "URL synthesis" do
    it "uses vhost-style host for a DNS-safe bucket" do
      url = static_client.presign_get_object(bucket: "my-bucket", key: "data.bin").for(1.hour)
      url.host.not_nil!.should start_with("my-bucket.s3")
      url.path.should eq("/data.bin")
      url.query.not_nil!.should contain("X-Amz-Signature=")
    end

    it "falls back to path-style for a bucket containing `.` (TLS cert conflict)" do
      url = static_client.presign_get_object(bucket: "my.dotted.bucket", key: "data.bin").for(1.hour)
      url.host.not_nil!.should_not start_with("my.dotted.bucket")
      url.path.should eq("/my.dotted.bucket/data.bin")
    end

    it "respects force_path_style" do
      url = static_client(force_path_style: true).presign_get_object(bucket: "my-bucket", key: "data.bin").for(1.hour)
      url.host.not_nil!.should_not start_with("my-bucket.")
      url.path.should eq("/my-bucket/data.bin")
    end

    it "doesn't false-positive the vhost strip when the bucket name equals the base host's leading label" do
      # Bucket `s3` matches the leading label of `s3.us-east-1.amazonaws.com`;
      # the vhost strip must compare against the base endpoint host exactly.
      url = static_client(force_path_style: true).presign_get_object(bucket: "s3", key: "obj").for(15.minutes)
      url.path.should eq("/s3/obj")
    end

    it "routes via the accelerate endpoint when use_accelerate is set" do
      url = static_client(use_accelerate: true).presign_get_object(bucket: "my-bucket", key: "data.bin").for(1.hour)
      url.host.should eq("my-bucket.s3-accelerate.amazonaws.com")
    end

    it "composes accelerate with dualstack" do
      url = static_client(use_accelerate: true, use_dualstack: true).presign_get_object(bucket: "my-bucket", key: "data.bin").for(1.hour)
      url.host.should eq("my-bucket.s3-accelerate.dualstack.amazonaws.com")
    end

    it "URL-encodes path segments containing spaces / unicode" do
      url = static_client.presign_get_object(bucket: "my-bucket", key: "path with spaces/héllo.txt").for(1.hour)
      url.path.should eq("/path%20with%20spaces/h%C3%A9llo.txt")
    end
  end

  describe "verb routing — every op exposed via macro" do
    it "signs each URL for the operation's own method" do
      at = Time.utc(2026, 6, 20, 12, 0, 0)
      client = static_client
      signer = AWS::Core::SigV4Signer.new("s3", "us-east-1", AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"))
      {
        {"GET", client.presign_get_object(bucket: "my-bucket", key: "data.bin").request(1.hour, at: at)},
        {"PUT", client.presign_put_object(bucket: "my-bucket", key: "data.bin").request(1.hour, at: at)},
        {"HEAD", client.presign_head_object(bucket: "my-bucket", key: "data.bin").request(1.hour, at: at)},
        {"DELETE", client.presign_delete_object(bucket: "my-bucket", key: "data.bin").request(1.hour, at: at)},
        {"POST", client.presign_create_multipart_upload(bucket: "my-bucket", key: "data.bin").request(1.hour, at: at)},
      }.each do |method, request|
        request.method.should eq(method)
        # Signing the same URL again for `method` gives the same signature.
        signer.presigned_url(
          method, request.uri, 1.hour, at,
          headers: request.signed_headers,
          payload_hash: AWS::Core::SigV4Signer::UNSIGNED_PAYLOAD,
        ).to_s.should eq(request.uri.to_s)
      end
    end

    it "presign_put_object refuses an input that carries checksum_algorithm" do
      # The recipient supplies the body, so the SDK has nothing to hash at sign time.
      expect_raises(AWS::PresignChecksumNotSupportedError, /put_object.*checksum_algorithm/) do
        static_client.presign_put_object(
          AWS::S3::PutObjectRequest.new(
            bucket: "my-bucket",
            key: "data.bin",
            checksum_algorithm: AWS::S3::ChecksumAlgorithm::Crc32,
          )
        )
      end
    end

    # The codegen-default `application/octet-stream` must not be signed: browsers
    # and `curl -T` send their own Content-Type (or none). A caller-supplied
    # `content_type:` is signed.
    it "presign_put_object does NOT sign the codegen-default Content-Type" do
      url = static_client.presign_put_object(bucket: "my-bucket", key: "data.bin").for(1.hour)
      signed_headers = URI::Params.parse(url.query.not_nil!)["X-Amz-SignedHeaders"]
      signed_headers.split(';').should_not contain("content-type")
    end

    it "presign_put_object DOES sign a caller-supplied Content-Type" do
      url = static_client.presign_put_object(
        AWS::S3::PutObjectRequest.new(
          bucket: "my-bucket",
          key: "data.bin",
          content_type: "image/png",
        )
      ).for(1.hour)
      signed_headers = URI::Params.parse(url.query.not_nil!)["X-Amz-SignedHeaders"]
      signed_headers.split(';').should contain("content-type")
    end

    it "presign_create_multipart_upload exposes the multipart-upload-init URL" do
      url = static_client.presign_create_multipart_upload(bucket: "my-bucket", key: "big.bin").for(15.minutes)
      url.query.not_nil!.should contain("X-Amz-Algorithm=AWS4-HMAC-SHA256")
      url.query.not_nil!.should contain("uploads")
    end
  end

  describe ".for kwargs — signing config" do
    it "raises AWS::Error when expires_in exceeds the 7-day cap" do
      expect_raises(AWS::Error, /exceeds the AWS-side cap of 7 days/) do
        static_client.presign_get_object(bucket: "my-bucket", key: "data.bin").for(8.days)
      end
    end

    it "honors `at:` as the signing time" do
      url = static_client.presign_get_object(bucket: "my-bucket", key: "data.bin").for(1.hour, at: Time.utc(2026, 6, 20, 12, 0, 0))
      ::URI::Params.parse(url.query.not_nil!)["X-Amz-Date"].should eq("20260620T120000Z")
    end

    it "honors `signing_region:` — overrides the SigV4 scope's region" do
      url = static_client.presign_get_object(bucket: "my-bucket", key: "data.bin").for(1.hour, signing_region: "eu-west-1")
      credential_scope_region(url).should eq("eu-west-1")
    end

    it "honors `signing_service:` — overrides the SigV4 scope's service segment" do
      url = static_client.presign_get_object(bucket: "my-bucket", key: "data.bin").for(1.hour, signing_service: "s3-object-lambda")
      cred = ::URI::Params.parse(url.query.not_nil!)["X-Amz-Credential"]
      cred.split('/')[3].should eq("s3-object-lambda")
    end

    it "does not sign Content-Length / Cache-Control / Expect / If-* headers into the URL" do
      # Signing these breaks clients that switch to chunked transfer or whose proxies
      # rewrite them. Ruby's presigner excludes them; Go and JS never sign them.
      url = static_client.presign_put_object(
        bucket: "my-bucket",
        key: "data.bin",
        content_length: 100_i64,
        cache_control: "no-store",
        if_match: "\"etag\"",
      ).for(1.hour)
      signed = ::URI::Params.parse(url.query.not_nil!)["X-Amz-SignedHeaders"]
      signed.downcase.should_not contain("content-length")
      signed.downcase.should_not contain("cache-control")
      signed.downcase.should_not contain("expect")
      signed.downcase.should_not contain("if-match")
    end

    it "honors `credentials:` — overrides the signer's construction-time credentials" do
      url = static_client.presign_get_object(bucket: "my-bucket", key: "data.bin").for(
        1.hour,
        credentials: AWS::Auth::Credentials.new(access_key_id: "AKID_TEMP", secret_access_key: "temp-secret"),
      )
      cred = ::URI::Params.parse(url.query.not_nil!)["X-Amz-Credential"]
      cred.should start_with("AKID_TEMP/")
    end
  end

  describe "ARN-based signing-scope routing" do
    it "signs an access-point ARN at the ARN's region, not config.region" do
      ap_arn = "arn:aws:s3:us-west-2:123456789012:accesspoint/myendpoint"
      url = static_client.presign_get_object(bucket: ap_arn, key: "data.bin").for(1.hour)
      url.host.not_nil!.should contain("us-west-2")
      credential_scope_region(url).should eq("us-west-2")
    end

    it "leaves plain-bucket presigns signing at config.region (no overrides)" do
      url = static_client.presign_get_object(bucket: "my-bucket", key: "data.bin").for(1.hour)
      credential_scope_region(url).should eq("us-east-1")
    end
  end

  describe "typed-input vs kwargs convenience" do
    it "the typed-input form returns the same URL as the kwargs form" do
      t = Time.utc(2026, 6, 20, 12, 0, 0)
      kwargs_url = static_client.presign_get_object(bucket: "my-bucket", key: "data.bin").for(1.hour, at: t)
      typed_url = static_client.presign_get_object(AWS::S3::GetObjectRequest.new(bucket: "my-bucket", key: "data.bin")).for(1.hour, at: t)
      kwargs_url.to_s.should eq(typed_url.to_s)
    end
  end

  describe "S3 Express directory buckets" do
    # Express presigned URLs must be signed with CreateSession credentials, carry
    # the token as `X-Amz-S3session-Token`, and use the `s3express` scope segment.

    create_session_body = <<-XML
      <?xml version="1.0" encoding="UTF-8"?>
      <CreateSessionResult>
        <Credentials>
          <AccessKeyId>EXPRESS_AKID</AccessKeyId>
          <SecretAccessKey>EXPRESS_SECRET</SecretAccessKey>
          <SessionToken>express-session-token</SessionToken>
          <Expiration>2099-01-01T00:00:00Z</Expiration>
        </Credentials>
      </CreateSessionResult>
      XML

    # Stubs CreateSession with fixture credentials after clearing the identity
    # cache. Any other request returns 500, so an accidental dispatch shows up.
    stub_create_session = ->(block : -> ::URI) do
      AWS::S3::Client.s3_express_identity_cache.clear
      url = nil.as(::URI?)
      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |request|
          if request.resource.ends_with?("?session")
            ::HTTP::Client::Response.new(200, body: create_session_body, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
          else
            ::HTTP::Client::Response.new(500, body: "unexpected dispatch from presigner")
          end
        end
        url = block.call
      end
      url.not_nil!
    end

    express_client = -> {
      AWS::S3::Client.new(AWS::Config.new(
        region: "us-west-2",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret-1234"),
      ))
    }

    it "signs the URL with CreateSession-derived credentials, not the caller's IAM creds" do
      bucket = "my-bucket--usw2-az1--x-s3"
      url = stub_create_session.call(-> {
        express_client.call.presign_get_object(bucket: bucket, key: "k").for(1.hour)
      })
      params = ::URI::Params.parse(url.query.not_nil!)
      params["X-Amz-Credential"].should start_with("EXPRESS_AKID/")
    end

    it "uses `s3express` as the credential-scope service segment, not `s3`" do
      bucket = "my-bucket--usw2-az1--x-s3"
      url = stub_create_session.call(-> {
        express_client.call.presign_get_object(bucket: bucket, key: "k").for(1.hour)
      })
      params = ::URI::Params.parse(url.query.not_nil!)
      params["X-Amz-Credential"].split('/')[3].should eq("s3express")
    end

    it "emits the session token as `X-Amz-S3session-Token`, NOT `X-Amz-Security-Token`" do
      bucket = "my-bucket--usw2-az1--x-s3"
      url = stub_create_session.call(-> {
        express_client.call.presign_get_object(bucket: bucket, key: "k").for(1.hour)
      })
      params = ::URI::Params.parse(url.query.not_nil!)
      params["X-Amz-S3session-Token"]?.should eq("express-session-token")
      params["X-Amz-Security-Token"]?.should be_nil
    end

    it "leaves non-Express presigns on the vanilla SigV4 path (no Express token, signs at `s3`)" do
      url = stub_create_session.call(-> {
        express_client.call.presign_get_object(bucket: "regular-bucket", key: "k").for(1.hour)
      })
      params = ::URI::Params.parse(url.query.not_nil!)
      params["X-Amz-Credential"].should start_with("AKIDEXAMPLE/")
      params["X-Amz-Credential"].split('/')[3].should eq("s3")
      params["X-Amz-S3session-Token"]?.should be_nil
      params["X-Amz-Security-Token"]?.should be_nil
    end

    it "honors an explicit `credentials:` override on the Express path (vector-reproduction escape hatch)" do
      # An explicit override replaces the CreateSession lookup, but the token header
      # name and the `s3express` scope still apply.
      bucket = "my-bucket--usw2-az1--x-s3"
      explicit = AWS::Auth::Credentials.new(
        access_key_id: "EXPLICIT_AKID",
        secret_access_key: "explicit-secret",
        session_token: "explicit-token",
      )
      url = stub_create_session.call(-> {
        express_client.call.presign_get_object(bucket: bucket, key: "k").for(
          1.hour,
          credentials: explicit,
        )
      })
      params = ::URI::Params.parse(url.query.not_nil!)
      params["X-Amz-Credential"].should start_with("EXPLICIT_AKID/")
      params["X-Amz-Credential"].split('/')[3].should eq("s3express")
      params["X-Amz-S3session-Token"]?.should eq("explicit-token")
      params["X-Amz-Security-Token"]?.should be_nil
    end
  end

  # Ops whose URI template has a literal subresource flag (`?analytics`) must
  # split the `?` off before the vhost bucket strip.
  describe "subresource-flag paths" do
    it "vhost-strips the bucket when the op path carries a literal `?analytics`" do
      url = static_client.presign_delete_bucket_analytics_configuration(
        bucket: "my-bucket",
        id: "cfg-1",
      ).for(15.minutes)

      url.host.not_nil!.should start_with("my-bucket.s3")
      url.path.should_not contain("my-bucket")
      url.path.in?(["/", ""]).should be_true
      # S3 matches subresource keys literally: `analytics`, not `analytics=`.
      query = url.query.not_nil!
      query.should match(/(^|&)analytics(&|$)/)
      query.should_not match(/(^|&)analytics=/)
      query.should contain("id=cfg-1")
      query.should contain("X-Amz-Signature=")
    end

    it "subresource flags survive on force-path-style too" do
      url = static_client(force_path_style: true).presign_delete_bucket_analytics_configuration(
        bucket: "my-bucket",
        id: "cfg-1",
      ).for(15.minutes)

      url.path.should contain("my-bucket")
      query = url.query.not_nil!
      query.should match(/(^|&)analytics(&|$)/)
      query.should_not match(/(^|&)analytics=/)
    end
  end

  # Ops that need a request-body checksum (`httpChecksumRequired`) can't be
  # presigned: the recipient would have to reproduce the body and its checksum.
  # Codegen marks them `presign_unsafe` and emits no `presign_` method.
  describe "presign gate for checksum-required operations" do
    it "does NOT emit presign_delete_objects (requestChecksumRequired)" do
      client = static_client
      client.responds_to?(:presign_delete_objects).should be_false
    end

    it "still emits presign_get_object and presign_put_object (safe ops)" do
      static_client.responds_to?(:presign_get_object).should be_true
      static_client.responds_to?(:presign_put_object).should be_true
    end
  end

  # `#request` returns method, URI, and the signed headers the recipient must
  # send, like Go's `PresignedHTTPRequest` and Rust's `PresignedRequest`.
  describe "PresignedOperation#request" do
    it "returns the method, the URI and the signed headers the recipient must send" do
      req = static_client.presign_put_object(bucket: "my-bucket", key: "data.bin", content_type: "image/png", metadata: {"owner" => "me"}).request(1.hour)
      req.method.should eq("PUT")
      req.uri.path.should eq("/data.bin")
      req.signed_headers["content-type"]?.should eq("image/png")
      # `host` comes from the URI, so it isn't listed.
      names = req.signed_headers.map { |name, _| name.downcase } << "host"
      ::URI::Params.parse(req.uri.query.not_nil!)["X-Amz-SignedHeaders"].split(';').should eq(names.sort)
    end

    it "#for returns just the URI (== #request.uri)" do
      op = static_client.presign_get_object(bucket: "my-bucket", key: "data.bin")
      at = Time.utc(2026, 1, 1, 0, 0, 0)
      req = op.request(1.hour, at: at)
      uri = op.for(1.hour, at: at)
      uri.to_s.should eq(req.uri.to_s)
    end
  end
end
