require "../spec_helper"
require "./support"

# Smithy RPC v2 CBOR defines no document encoding, so a CBOR service
# with a document member stops the generator. No published model has
# one yet.
private def model(protocol_trait : String) : String
  <<-JSON
    {
      "com.example#Example": {
        "type": "service",
        "version": "2024-01-01",
        "operations": [{"target": "com.example#Put"}],
        "traits": {
          "aws.api#service": {"sdkId": "Example", "endpointPrefix": "example"},
          "aws.auth#sigv4": {"name": "example"},
          "#{protocol_trait}": {}
        }
      },
      "com.example#Put": {
        "type": "operation",
        "input": {"target": "com.example#PutInput"},
        "output": {"target": "smithy.api#Unit"}
      },
      "com.example#PutInput": {
        "type": "structure",
        "members": {"Content": {"target": "smithy.api#Document"}}
      }
    }
    JSON
end

private def renderer(protocol_trait : String) : AWS::Codegen::Render::Renderer
  CodegenSpecSupport.renderer(model(protocol_trait))
end

describe "document members" do
  it "stop the generator for an RPC v2 CBOR service" do
    expect_raises(Exception, /Unsupported Smithy type for RPC v2 CBOR: smithy.api#Document in com.example#Example/) do
      renderer("smithy.protocols#rpcv2Cbor").render_type("smithy.api#Document")
    end
  end

  it "render as AWS::Document on AWS JSON" do
    renderer("aws.protocols#awsJson1_0").render_type("smithy.api#Document").should eq("::AWS::Document")
  end
end
