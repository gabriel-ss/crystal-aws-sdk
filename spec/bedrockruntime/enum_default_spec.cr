require "../spec_helper"
require "../../src/aws-sdk/bedrockruntime"

# A Smithy `@default` on an enum member renders as the enum variant, not the
# wire string, as in Rust. The wire form is unchanged.

describe "Smithy @default targeting an enum renders as the typed variant" do
  it "GuardrailStreamConfiguration#trace defaults to GuardrailTrace::Disabled" do
    config = AWS::BedrockRuntime::GuardrailStreamConfiguration.new(
      guardrail_identifier: "g",
      guardrail_version: "v1",
    )
    config.trace.should eq(AWS::BedrockRuntime::GuardrailTrace::Disabled)
  end

  it "GuardrailStreamConfiguration#stream_processing_mode defaults to Sync variant" do
    config = AWS::BedrockRuntime::GuardrailStreamConfiguration.new
    config.stream_processing_mode.should eq(AWS::BedrockRuntime::GuardrailStreamProcessingMode::Sync)
  end
end
