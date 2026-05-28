require "../spec_helper"
require "../../src/aws-sdk/bedrockruntime"

# Smithy `document` members are `::AWS::Document`, which keeps numbers that
# don't fit Int64/Float64 (Smithy requires arbitrary precision) and
# re-serializes them unchanged. BedrockRuntime `ToolUseBlock.input` is one.

describe "codegened document members" do
  it "deserializes arbitrary-precision numbers through a generated shape" do
    block = AWS::BedrockRuntime::ToolUseBlock.from_json(
      %({"toolUseId":"id","name":"calc","input":{"n":123456789012345678901234567890}}))

    input = block.input.not_nil!
    input["n"].raw_number.should eq("123456789012345678901234567890")
    input.to_json.should eq(%({"n":123456789012345678901234567890}))
  end

  it "accepts deep-literal documents on input construction" do
    block = AWS::BedrockRuntime::ToolUseBlock.new(
      tool_use_id: "id",
      name: "calc",
      input: AWS::Document.from({"operands" => [1, 2], "mode" => "add"}),
    )

    block.input.not_nil!["operands"].as_a.map(&.as_i).should eq([1, 2])
  end
end
