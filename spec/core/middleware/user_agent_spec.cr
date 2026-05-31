require "../../spec_helper"
require "../../support/middleware_context"
require "../../../src/aws-sdk/core/middleware/user_agent"

private def context_for
  MiddlewareSpecHelpers.context
end

private NEXT_CALL = ->(_ctx : AWS::Middleware::Context) {
  ::HTTP::Client::Response.new(200, body: "")
}

describe AWS::UserAgentMiddleware do
  it "stamps the SDK User-Agent header" do
    ctx = context_for
    AWS::UserAgentMiddleware.new.call(ctx, NEXT_CALL)
    ctx.request.headers["User-Agent"].should eq(AWS::Core::USER_AGENT)
  end

  it "preserves a caller-supplied User-Agent" do
    ctx = context_for
    ctx.request.headers["User-Agent"] = "caller-override/1.0"
    AWS::UserAgentMiddleware.new.call(ctx, NEXT_CALL)
    ctx.request.headers["User-Agent"].should eq("caller-override/1.0")
  end

  it "is wired into the default pipeline" do
    signer = AWS::Core::SigV4Signer.new("s3", "us-east-1", AWS::CredentialsResolver.static("AK", "SK"))
    chain = AWS::PooledClient.default_pipeline(signer, token_bucket: AWS::RetryTokenBucket.new).middlewares
    chain.any?(AWS::UserAgentMiddleware).should be_true
  end
end
