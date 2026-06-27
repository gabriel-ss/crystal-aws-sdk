require "../../spec_helper"
require "../../../src/aws-sdk/core/middleware/endpoint_path_prefix"
require "../../../src/aws-sdk/core/middleware/machinelearning_predict"

private def predict_context(body : ::String, operation : String = "Predict") : AWS::Middleware::Context
  AWS::Middleware::Context.new(
    request: ::HTTP::Request.new("POST", "/", ::HTTP::Headers.new, ::IO::Memory.new(body)),
    endpoint: ::URI.parse("https://machinelearning.us-east-1.amazonaws.com"),
    service: "machinelearning",
    region: "us-east-1",
    operation: operation,
    config: AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKID", "secret"),
    ),
  )
end

private NEXT_CALL = ->(_ctx : AWS::Middleware::Context) {
  ::HTTP::Client::Response.new(200, body: "")
}

describe AWS::MachineLearningPredictMiddleware do
  # Smithy MachineLearning customizations: `Predict` goes to the host in
  # `input.PredictEndpoint`; the body is unchanged.

  it "rewrites context.endpoint to the host from PredictEndpoint" do
    body = %({"MLModelId":"m-abc","PredictEndpoint":"https://custom.example.com","Record":{"k":"v"}})
    ctx = predict_context(body)
    AWS::MachineLearningPredictMiddleware.new.call(ctx, NEXT_CALL)
    ctx.endpoint.to_s.should eq("https://custom.example.com")
  end

  it "defaults to https:// when PredictEndpoint is a bare host" do
    body = %({"PredictEndpoint":"custom.example.com"})
    ctx = predict_context(body)
    AWS::MachineLearningPredictMiddleware.new.call(ctx, NEXT_CALL)
    ctx.endpoint.host.should eq("custom.example.com")
    ctx.endpoint.scheme.should eq("https")
  end

  it "no-ops on operations other than Predict" do
    body = %({"PredictEndpoint":"https://shouldnt-override.example.com"})
    ctx = predict_context(body, operation: "CreateMLModel")
    AWS::MachineLearningPredictMiddleware.new.call(ctx, NEXT_CALL)
    ctx.endpoint.host.should eq("machinelearning.us-east-1.amazonaws.com")
  end

  it "leaves context.endpoint alone when PredictEndpoint is absent from the body" do
    body = %({"MLModelId":"m-abc","Record":{"k":"v"}})
    ctx = predict_context(body)
    AWS::MachineLearningPredictMiddleware.new.call(ctx, NEXT_CALL)
    ctx.endpoint.host.should eq("machinelearning.us-east-1.amazonaws.com")
  end

  it "leaves context.endpoint alone when PredictEndpoint is empty" do
    body = %({"PredictEndpoint":""})
    ctx = predict_context(body)
    AWS::MachineLearningPredictMiddleware.new.call(ctx, NEXT_CALL)
    ctx.endpoint.host.should eq("machinelearning.us-east-1.amazonaws.com")
  end

  it "does not double the path when PredictEndpoint carries one" do
    # Only `context.endpoint` is set; `EndpointPathPrefixMiddleware` then
    # merges its path into the request path exactly once.
    body = %({"PredictEndpoint":"https://custom.example.com/v1/predict"})
    ctx = predict_context(body)
    AWS::MachineLearningPredictMiddleware.new.call(ctx, NEXT_CALL)

    AWS::EndpointPathPrefixMiddleware.new.call(ctx, NEXT_CALL)
    ctx.request.path.should eq("/v1/predict/")
    ctx.request.path.should_not contain("/v1/predict/v1/predict")
  end

  it "leaves the body intact (IO::Memory pos unchanged)" do
    body = %({"PredictEndpoint":"https://custom.example.com"})
    ctx = predict_context(body)
    io = ctx.request.body.as(::IO::Memory)
    AWS::MachineLearningPredictMiddleware.new.call(ctx, NEXT_CALL)
    io.pos.should eq(0)
    io.gets_to_end.should eq(body)
  end
end
