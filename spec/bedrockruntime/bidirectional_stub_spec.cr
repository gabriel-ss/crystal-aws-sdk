require "../spec_helper"
require "../../src/aws-sdk/bedrockruntime"

# Bidirectional event-stream ops need HTTP/2, which stdlib `HTTP::Client`
# lacks. They are omitted from the client rather than emitted as raising
# stubs, so using one fails at compile time with `undefined method`.

describe "BedrockRuntime InvokeModelWithBidirectionalStream — hidden surface" do
  it "is absent from the Client::OPERATIONS manifest" do
    # The testing macro walks this manifest, so no stub method is emitted either.
    entry = AWS::BedrockRuntime::Client::OPERATIONS.find { |op| op[:name] == :invoke_model_with_bidirectional_stream }
    entry.should be_nil
  end

  it "Client does not define a bidirectional method (compile-time gap)" do
    has_method = {{ AWS::BedrockRuntime::Client.methods.any? { |m| m.name.stringify == "invoke_model_with_bidirectional_stream" } }}
    has_method.should be_false
  end
end
