require "../../spec_helper"
require "../../../src/aws-sdk/core/middleware/apigateway_accept"

private NEXT_CALL = ->(_ctx : AWS::Middleware::Context) {
  ::HTTP::Client::Response.new(200, body: "")
}

describe AWS::ApiGatewayAcceptMiddleware do
  # Smithy API Gateway customization: `Accept: application/json` on every request.

  it "sets Accept: application/json on every request" do
    ctx = AWS::Middleware::Context.new(
      request: ::HTTP::Request.new("GET", "/restapis"),
      endpoint: ::URI.parse("https://apigateway.us-east-1.amazonaws.com"),
      service: "apigateway",
      region: "us-east-1",
      operation: "GetRestApis",
      config: AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKID", "secret"),
      ),
    )
    AWS::ApiGatewayAcceptMiddleware.new.call(ctx, NEXT_CALL)
    ctx.request.headers["Accept"]?.should eq("application/json")
  end

  it "leaves a caller-supplied Accept untouched" do
    ctx = AWS::Middleware::Context.new(
      request: ::HTTP::Request.new("GET", "/restapis"),
      endpoint: ::URI.parse("https://apigateway.us-east-1.amazonaws.com"),
      service: "apigateway",
      region: "us-east-1",
      operation: "GetRestApis",
      config: AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AKID", "secret"),
      ),
    )
    ctx.request.headers["Accept"] = "application/yaml"
    AWS::ApiGatewayAcceptMiddleware.new.call(ctx, NEXT_CALL)
    ctx.request.headers["Accept"].should eq("application/yaml")
  end
end
