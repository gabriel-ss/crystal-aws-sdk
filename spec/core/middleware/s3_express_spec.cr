require "../../spec_helper"
require "../../support/middleware_context"
require "../../support/stub_http"
require "../../../src/aws-sdk/core/middleware/s3_express"

# On the `sigv4-s3express` auth scheme, `S3ExpressMiddleware` fetches per-bucket
# session credentials (CreateSession, cached) and sets `credentials_override`
# and `session_token_header_override` for `SigningMiddleware`.

private SUCCESS_BODY = <<-XML
  <?xml version="1.0" encoding="UTF-8"?>
  <CreateSessionResult>
    <Credentials>
      <AccessKeyId>EXPRESS_AKID</AccessKeyId>
      <SecretAccessKey>EXPRESS_SECRET</SecretAccessKey>
      <SessionToken>express-token</SessionToken>
      <Expiration>2099-01-01T00:00:00Z</Expiration>
    </Credentials>
  </CreateSessionResult>
  XML

private def make_context(
  *,
  bucket : String = "my-bucket--usw2-az1--x-s3",
  auth_scheme : String? = "sigv4-s3express",
)
  host = "#{bucket}.s3express-usw2-az1.us-west-2.amazonaws.com"
  ctx = MiddlewareSpecHelpers.context(
    headers: ::HTTP::Headers{"Host" => host},
    endpoint: "https://#{host}",
    region: "us-west-2",
    config: MiddlewareSpecHelpers.config(region: "us-west-2"),
  )
  ctx.auth_scheme_override = auth_scheme
  ctx
end

private NEXT_CALL = ->(_ctx : AWS::Middleware::Context) {
  ::HTTP::Client::Response.new(200, body: "")
}

describe AWS::S3ExpressMiddleware do
  it "is a no-op when auth_scheme_override is not sigv4-s3express" do
    cache = AWS::Auth::S3ExpressIdentityCache.new
    mw = AWS::S3ExpressMiddleware.new(cache)
    ctx = make_context(auth_scheme: nil)
    mw.call(ctx, NEXT_CALL)
    ctx.credentials_override.should be_nil
    ctx.session_token_header_override.should be_nil
  end

  it "fetches session credentials and writes the context overrides on the express path" do
    cache = AWS::Auth::S3ExpressIdentityCache.new
    mw = AWS::S3ExpressMiddleware.new(cache)
    ctx = make_context
    StubHTTP.wrap do
      StubHTTP.stub(:get, %r{my-bucket--usw2-az1--x-s3.*?session}).to_return(status: 200, body: SUCCESS_BODY)
      mw.call(ctx, NEXT_CALL)
    end
    ctx.credentials_override.not_nil!.access_key_id.should eq("EXPRESS_AKID")
    ctx.credentials_override.not_nil!.session_token.should eq("express-token")
    ctx.session_token_header_override.should eq("x-amz-s3session-token")
  end

  it "shares the cache across calls (second express op hits the cache)" do
    cache = AWS::Auth::S3ExpressIdentityCache.new
    mw = AWS::S3ExpressMiddleware.new(cache)
    create_session_calls = 0
    StubHTTP.wrap do
      StubHTTP.stub(:get, %r{my-bucket--usw2-az1--x-s3.*?session}).to_return do
        create_session_calls += 1
        ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
      end
      mw.call(make_context, NEXT_CALL)
      mw.call(make_context, NEXT_CALL)
    end
    create_session_calls.should eq(1)
  end

  it "raises S3ExpressBucketNotFoundError when the express scheme fires but the host has no directory-bucket subdomain" do
    cache = AWS::Auth::S3ExpressIdentityCache.new
    mw = AWS::S3ExpressMiddleware.new(cache)
    ctx = make_context(bucket: "regular-bucket") # no --x-s3 suffix
    expect_raises(AWS::Auth::S3ExpressBucketNotFoundError) do
      mw.call(ctx, NEXT_CALL)
    end
  end

  it "signs CreateSession at the rule-set `signingRegion` when it differs from `Config#region`" do
    # Client region is us-east-1; the rule set resolved signingRegion us-west-2
    # into `signing_region_override`. CreateSession must be signed with it, or
    # S3 answers `SignatureDoesNotMatch`.
    cache = AWS::Auth::S3ExpressIdentityCache.new
    mw = AWS::S3ExpressMiddleware.new(cache)
    request = ::HTTP::Request.new("GET", "/")
    request.headers["Host"] = "my-bucket--usw2-az1--x-s3.s3express-usw2-az1.us-west-2.amazonaws.com"
    ctx = AWS::Middleware::Context.new(
      request: request,
      endpoint: URI.parse("https://my-bucket--usw2-az1--x-s3.s3express-usw2-az1.us-west-2.amazonaws.com"),
      service: "s3",
      region: "us-east-1", # client's config region
      operation: "ListObjectsV2",
      config: AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
      ),
    )
    ctx.auth_scheme_override = "sigv4-s3express"
    ctx.signing_region_override = "us-west-2" # rule-set override

    seen_authorization : String? = nil
    StubHTTP.wrap do
      StubHTTP.stub(:get, %r{my-bucket--usw2-az1--x-s3.*?session}).to_return do |session_request|
        seen_authorization = session_request.headers["Authorization"]?
        ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
      end
      mw.call(ctx, NEXT_CALL)
    end
    # Credential scope is `<date>/<region>/<service>/aws4_request`.
    seen_authorization.not_nil!.should contain("/us-west-2/s3express/aws4_request")
    seen_authorization.not_nil!.should_not contain("/us-east-1/s3express/aws4_request")
  end

  it "signs CreateSession at `Config#region` when the rule-set signingRegion is absent" do
    # Without an override, the config region is used.
    cache = AWS::Auth::S3ExpressIdentityCache.new
    mw = AWS::S3ExpressMiddleware.new(cache)
    ctx = make_context # signing_region_override left nil

    seen_authorization : String? = nil
    StubHTTP.wrap do
      StubHTTP.stub(:get, %r{my-bucket--usw2-az1--x-s3.*?session}).to_return do |request|
        seen_authorization = request.headers["Authorization"]?
        ::HTTP::Client::Response.new(200, body: SUCCESS_BODY)
      end
      mw.call(ctx, NEXT_CALL)
    end
    seen_authorization.not_nil!.should contain("/us-west-2/s3express/aws4_request")
  end
end
