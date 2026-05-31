require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/s3"

# A call against a directory bucket (`<bucket>--<azid>--x-s3`) sends
# `CreateSession` (plain SigV4) and then the data-plane op signed with the
# session credentials plus `x-amz-s3session-token`, as in Rust's
# `tests/express.rs`.

private CREATE_SESSION_BODY = <<-XML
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

private LIST_OBJECTS_BODY = <<-XML
  <?xml version="1.0" encoding="UTF-8"?>
  <ListBucketResult>
    <Name>my-bucket--usw2-az1--x-s3</Name>
  </ListBucketResult>
  XML

private COPY_OBJECT_BODY = <<-XML
  <?xml version="1.0" encoding="UTF-8"?>
  <CopyObjectResult><ETag>"abc"</ETag></CopyObjectResult>
  XML

describe "S3 Express dispatch" do
  # The identity cache is class-scoped on `S3::Client`.
  before_each { AWS::S3::Client.s3_express_identity_cache.clear }

  it "fires CreateSession on the first call, then signs the data-plane op with the session token" do
    client = AWS::S3::Client.new(AWS::Config.new(
      region: "us-west-2",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret-1234"),
    ))

    create_session_calls = 0
    list_calls = 0
    create_session_had_express_token = false
    create_session_authorization : ::String? = nil
    list_authorization : ::String? = nil
    list_express_token : ::String? = nil
    list_security_token : ::String? = nil

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        # `?session` is CreateSession; anything else is the data-plane op.
        if request.resource.includes?("session") && !request.resource.includes?("=") && request.resource.ends_with?("?session")
          create_session_calls += 1
          create_session_had_express_token = request.headers.has_key?("x-amz-s3session-token")
          create_session_authorization = request.headers["Authorization"]?
          ::HTTP::Client::Response.new(200, body: CREATE_SESSION_BODY, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        else
          list_calls += 1
          list_authorization = request.headers["Authorization"]?
          list_express_token = request.headers["x-amz-s3session-token"]?
          list_security_token = request.headers["X-Amz-Security-Token"]?
          ::HTTP::Client::Response.new(200, body: LIST_OBJECTS_BODY, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        end
      end

      client.list_objects_v2(AWS::S3::ListObjectsV2Request.new(bucket: "my-bucket--usw2-az1--x-s3"))
    end

    create_session_calls.should eq(1)
    create_session_had_express_token.should be_false
    # The S3 rule set gives `signingName: "s3express"` on every Express
    # branch, CreateSession's included; `s3` scope is rejected by the service.
    create_session_authorization.not_nil!.should contain("/s3express/aws4_request")

    list_calls.should eq(1)
    # Signed with the session credentials, not the caller's.
    list_authorization.not_nil!.should contain("Credential=EXPRESS_AKID/")
    # Express uses `x-amz-s3session-token`, not `X-Amz-Security-Token`.
    list_express_token.should eq("express-session-token")
    list_security_token.should be_nil
  end

  it "reuses the cached session credentials on a second call against the same bucket" do
    client = AWS::S3::Client.new(AWS::Config.new(
      region: "us-west-2",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
    ))

    create_session_calls = 0
    list_calls = 0
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        if request.resource.ends_with?("?session")
          create_session_calls += 1
          ::HTTP::Client::Response.new(200, body: CREATE_SESSION_BODY, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        else
          list_calls += 1
          ::HTTP::Client::Response.new(200, body: LIST_OBJECTS_BODY, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        end
      end

      client.list_objects_v2(AWS::S3::ListObjectsV2Request.new(bucket: "my-bucket--usw2-az1--x-s3"))
      client.list_objects_v2(AWS::S3::ListObjectsV2Request.new(bucket: "my-bucket--usw2-az1--x-s3"))
    end

    create_session_calls.should eq(1)
    list_calls.should eq(2)
  end

  it "does NOT invoke CreateSession for CopyObject against a directory bucket (staticContextParam opt-out)" do
    # The S3 model sets `DisableS3ExpressSessionAuth: true` as a
    # `@staticContextParam` on `CopyObject` / `UploadPartCopy` /
    # `CreateSession`, so the rule set resolves plain `sigv4` at
    # `s3express` scope and `S3ExpressMiddleware` (which engages only on
    # `sigv4-s3express`) stays out: caller credentials, no CreateSession.
    client = AWS::S3::Client.new(AWS::Config.new(
      region: "us-west-2",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret-1234"),
    ))

    create_session_calls = 0
    copy_calls = 0
    copy_authorization = nil.as(::String?)
    copy_carried_express_token = false

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        if request.resource.includes?("?session")
          create_session_calls += 1
          ::HTTP::Client::Response.new(200, body: CREATE_SESSION_BODY, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        else
          copy_calls += 1
          copy_authorization = request.headers["Authorization"]?
          copy_carried_express_token = request.headers.has_key?("x-amz-s3session-token")
          ::HTTP::Client::Response.new(200, body: COPY_OBJECT_BODY, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        end
      end

      client.copy_object(
        bucket: "my-bucket--usw2-az1--x-s3",
        key: "dst",
        copy_source: "src-bucket--usw2-az1--x-s3/src-key",
      )
    end

    create_session_calls.should eq(0)
    copy_calls.should eq(1)
    # `s3express` scope without a session token means the opt-out applied.
    copy_authorization.not_nil!.should contain("/s3express/")
    copy_authorization.not_nil!.should contain("Credential=AKIDEXAMPLE/")
    copy_carried_express_token.should be_false
  end

  it "does NOT invoke CreateSession on a call against a non-express bucket" do
    client = AWS::S3::Client.new(AWS::Config.new(
      region: "us-west-2",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
    ))

    create_session_calls = 0
    list_calls = 0
    list_security_token : ::String? = nil
    list_express_token : ::String? = nil

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        if request.resource.ends_with?("?session")
          create_session_calls += 1
          ::HTTP::Client::Response.new(200, body: CREATE_SESSION_BODY, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        else
          list_calls += 1
          list_security_token = request.headers["X-Amz-Security-Token"]?
          list_express_token = request.headers["x-amz-s3session-token"]?
          ::HTTP::Client::Response.new(200, body: LIST_OBJECTS_BODY, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        end
      end

      client.list_objects_v2(AWS::S3::ListObjectsV2Request.new(bucket: "regular-bucket"))
    end

    create_session_calls.should eq(0)
    list_calls.should eq(1)
    list_express_token.should be_nil
    list_security_token.should be_nil
  end

  it "the CreateSession sub-signer inherits Config.clock_skew from the data-plane signer" do
    # `S3ExpressMiddleware` builds a signer per CreateSession; it must read
    # `Config#clock_skew` (which `SigningMiddleware` keeps corrected) so the
    # sub-request signs at the corrected time.
    config = AWS::Config.new(
      region: "us-west-2",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
    )
    config.clock_skew = 20.minutes
    client = AWS::S3::Client.new(config)

    create_session_date : ::String? = nil
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        if request.resource.ends_with?("?session")
          create_session_date = request.headers["X-Amz-Date"]?
          ::HTTP::Client::Response.new(200, body: CREATE_SESSION_BODY, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        else
          ::HTTP::Client::Response.new(200, body: LIST_OBJECTS_BODY, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        end
      end

      client.list_objects_v2(AWS::S3::ListObjectsV2Request.new(bucket: "my-bucket--usw2-az1--x-s3"))
    end

    raw = create_session_date.not_nil!
    stamped = ::Time.parse_utc(raw, "%Y%m%dT%H%M%SZ")
    (stamped - ::Time.utc).total_minutes.should be_close(20.0, 1.0)
  end
end
