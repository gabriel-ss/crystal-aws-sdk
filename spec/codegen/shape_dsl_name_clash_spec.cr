require "../spec_helper"
require "./support"

# Names a modeled shape or member could share with what the macro-form
# runtime (`AWS::Core::ShapeDSL`) puts on every shape it expands. No
# published model hits these yet.
private MODEL = <<-JSON
  {
    "com.example#Example": {
      "type": "service",
      "version": "2024-01-01",
      "operations": [{"target": "com.example#Describe"}],
      "traits": {
        "aws.api#service": {"sdkId": "Example", "endpointPrefix": "example"},
        "aws.auth#sigv4": {"name": "example"},
        "aws.protocols#awsQuery": {}
      }
    },
    "com.example#Describe": {
      "type": "operation",
      "input": {"target": "com.example#DescribeInput"},
      "output": {"target": "com.example#DescribeOutput"}
    },
    "com.example#DescribeInput": {
      "type": "structure",
      "members": {"MakePath": {"target": "smithy.api#String"}}
    },
    "com.example#DescribeOutput": {
      "type": "structure",
      "members": {
        "Counts": {"target": "com.example#CountsByMethod"},
        "Plain": {"target": "com.example#PlainOutput"}
      }
    },
    "com.example#Http": {"type": "enum", "members": {"GET": {"target": "smithy.api#Unit", "traits": {"smithy.api#enumValue": "GET"}}}},
    "com.example#CountsByMethod": {
      "type": "map",
      "key": {"target": "com.example#Http"},
      "value": {"target": "smithy.api#Integer"}
    },
    "com.example#PlainOutput": {
      "type": "structure",
      "members": {"Name": {"target": "smithy.api#String"}}
    }
  }
  JSON

private def rendered(shape : String) : String
  CodegenSpecSupport.render_structure(MODEL, "com.example##{shape}")
end

describe "macro-form name clashes" do
  # Inside a macro-form shape, an unqualified `Http` would resolve to
  # `AWS::Core::ShapeDSL::Http`, not the service's enum.
  it "keeps the expanded form for a shape whose reader names a DSL module unqualified" do
    source = rendered("DescribeOutput")
    source.should contain("Http.parse?")
    source.should_not contain("define_shape_methods")
  end

  it "keeps the macro form otherwise" do
    rendered("PlainOutput").should contain("define_shape_methods")
  end

  it "renames the accessor of a member named like a DSL method" do
    rendered("DescribeInput").should contain("accessor: make_path_v")
  end
end
