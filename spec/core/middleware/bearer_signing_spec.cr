require "../../spec_helper"
require "../../support/middleware_context"
require "../../../src/aws-sdk/core/middleware/bearer_signing"

private def fixture_context(endpoint : String = "https://example.amazonaws.com", unsigned : Bool = false, prior_auth : String? = nil)
  headers = ::HTTP::Headers.new
  headers["Authorization"] = prior_auth if prior_auth
  MiddlewareSpecHelpers.context(headers: headers, endpoint: endpoint, traits: AWS::Middleware::OperationTraits.new(unsigned: unsigned))
end

private def fixture_signer(token : String = "test-token")
  AWS::Core::BearerSigner.new(AWS::Auth::StaticBearerToken.new(token))
end

private def noop_next
  ->(_ctx : AWS::Middleware::Context) {
    HTTP::Client::Response.new(HTTP::Status::OK, body: "")
  }
end

describe AWS::BearerSigningMiddleware do
  it "signs with the provider's token on the happy path" do
    middleware = AWS::BearerSigningMiddleware.new(fixture_signer("live-token"))
    ctx = fixture_context
    middleware.call(ctx, noop_next)
    ctx.request.headers["Authorization"].should eq("Bearer live-token")
  end

  it "purges a stale Authorization the previous attempt left behind before signing (re-sign per attempt)" do
    # The pipeline runs this middleware once per attempt; a header left by an
    # earlier attempt must be replaced, not carried into signing.
    middleware = AWS::BearerSigningMiddleware.new(fixture_signer("attempt-2-token"))
    ctx = fixture_context(prior_auth: "Bearer stale-attempt-1")
    middleware.call(ctx, noop_next)
    ctx.request.headers["Authorization"].should eq("Bearer attempt-2-token")
  end

  it "purges Authorization AND skips signing when the operation is @auth: []" do
    middleware = AWS::BearerSigningMiddleware.new(fixture_signer("secret"))
    ctx = fixture_context(unsigned: true, prior_auth: "Bearer leftover")
    middleware.call(ctx, noop_next)
    ctx.request.headers["Authorization"]?.should be_nil
  end

  it "sets Host from the endpoint before signing" do
    middleware = AWS::BearerSigningMiddleware.new(fixture_signer)
    ctx = fixture_context(endpoint: "https://api.example.com")
    middleware.call(ctx, noop_next)
    ctx.request.headers["Host"].should eq("api.example.com")
  end

  it "refuses http:// through the full middleware call — session-hijack primitive won't ride the wire in cleartext" do
    middleware = AWS::BearerSigningMiddleware.new(fixture_signer)
    ctx = fixture_context(endpoint: "http://api.example.com")
    expect_raises(AWS::Error, /requires https/) do
      middleware.call(ctx, noop_next)
    end
  end
end
