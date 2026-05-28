require "spec"
# The resolver has no Smithy-model dependency; loading the codegen models
# alongside the SDK runtime conflicts.
require "../../../src/codegen/render/signing_name.cr"

# The SigV4 credential scope uses the `aws.auth#sigv4.name` override
# (`bedrock`), not the endpoint prefix (`bedrock-runtime`), which Bedrock
# Runtime would reject. Several services sign under a different name than
# their host.

private alias R = AWS::Codegen::Render

describe ".signing_name_for" do
  it "uses the aws.auth#sigv4.name override when present" do
    R.signing_name_for("bedrock", "bedrock-runtime").should eq("bedrock")
  end

  it "falls back to the endpoint prefix when no sigv4 override is set" do
    R.signing_name_for(nil, "sts").should eq("sts")
  end

  it "treats an empty-string override as a real value (does NOT fall back)" do
    # A blank name is almost certainly a model error; don't mask it.
    R.signing_name_for("", "endpoint").should eq("")
  end

  it "uses the endpoint prefix verbatim — no canonicalization" do
    # The name goes into the credential scope literally.
    R.signing_name_for(nil, "API Gateway").should eq("API Gateway")
  end
end
