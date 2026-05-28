require "../spec_helper"
require "./support"

# The generator emits only the shapes a service reaches. A published
# model can carry shapes no service uses: HealthLake's ships a second
# namespace's `TagResource` operation and `TagResourceRequest`, which
# would otherwise be generated as a second `AWS::HealthLake::TagResourceRequest`.
# Service-level errors count as reached: Smithy applies them to every
# operation.
private MODEL = <<-JSON
  {
    "com.example#Example": {
      "type": "service",
      "version": "2024-01-01",
      "operations": [{"target": "com.example#TagResource"}],
      "errors": [{"target": "com.example#ThrottlingException"}],
      "traits": {
        "aws.api#service": {"sdkId": "Example", "endpointPrefix": "example"},
        "aws.auth#sigv4": {"name": "example"},
        "aws.protocols#awsJson1_0": {}
      }
    },
    "com.example#TagResource": {
      "type": "operation",
      "input": {"target": "com.example#TagResourceRequest"},
      "output": {"target": "smithy.api#Unit"}
    },
    "com.example#TagResourceRequest": {
      "type": "structure",
      "members": {"Tags": {"target": "com.example#TagList"}}
    },
    "com.example#TagList": {"type": "list", "member": {"target": "com.example#Tag"}},
    "com.example#Tag": {"type": "structure", "members": {"Key": {"target": "smithy.api#String"}}},
    "com.example#ThrottlingException": {
      "type": "structure",
      "members": {"Message": {"target": "smithy.api#String"}},
      "traits": {"smithy.api#error": "client"}
    },
    "com.example.internal#TagResource": {
      "type": "operation",
      "input": {"target": "com.example.internal#TagResourceRequest"},
      "output": {"target": "smithy.api#Unit"}
    },
    "com.example.internal#TagResourceRequest": {
      "type": "structure",
      "members": {"ResourceArn": {"target": "smithy.api#String"}}
    }
  }
  JSON

private def renderer : AWS::Codegen::Render::Renderer
  CodegenSpecSupport.renderer(MODEL)
end

describe "generated shapes" do
  it "include what the service's operations reach" do
    renderer.generates?("com.example#TagResourceRequest").should be_true
    renderer.generates?("com.example#Tag").should be_true
  end

  it "include the service's own errors" do
    renderer.generates?("com.example#ThrottlingException").should be_true
  end

  it "leave out shapes no service reaches" do
    renderer.generates?("com.example.internal#TagResourceRequest").should be_false
  end

  it "includes shapes from a second service without adding its operations to the primary client" do
    shapes = Hash(String, AWS::Codegen::ServiceAPI::Shape).from_json(MODEL)
    shapes["com.example.internal#Internal"] = AWS::Codegen::ServiceAPI::Shape.from_json(<<-JSON
      {
        "type": "service", "version": "1",
        "operations": [{"target": "com.example.internal#TagResource"}],
        "traits": {
          "aws.api#service": {"sdkId": "Internal", "endpointPrefix": "internal"},
          "aws.protocols#awsJson1_0": {}
        }
      }
      JSON
    )
    view = AWS::Codegen::Render::Renderer.new(shapes)
    view.generates?("com.example.internal#TagResourceRequest").should be_true
    view.direct_input_shapes.should_not contain("com.example.internal#TagResourceRequest")
    view.operations["TagResource"].input_shape_id.should eq("com.example#TagResourceRequest")
  end
end

describe "resource-bound operations" do
  it "uses the same nested operations for naming, reachability and pagination, even with a resource cycle" do
    model = <<-JSON
      {
        "example#Store": {
          "type": "service", "version": "1",
          "resources": [{"target": "example#StoreRoot"}],
          "traits": {
            "aws.api#service": {"sdkId": "Store", "endpointPrefix": "store"},
            "aws.protocols#awsJson1_0": {}
          }
        },
        "example#StoreRoot": {"type": "resource", "resources": [{"target": "example#Shelf"}]},
        "example#Shelf": {
          "type": "resource", "resources": [{"target": "example#StoreRoot"}],
          "collectionOperations": [{"target": "example#ListBooks"}]
        },
        "example#ListBooks": {
          "type": "operation",
          "input": {"target": "example#ListBooksInput"},
          "output": {"target": "example#ListBooksOutput"},
          "traits": {"smithy.api#paginated": {"inputToken": "Token", "outputToken": "Page.Next", "items": "Page.Data.Books"}}
        },
        "example#ListBooksInput": {"type": "structure", "members": {"Token": {"target": "smithy.api#String"}}},
        "example#ListBooksOutput": {"type": "structure", "members": {"Page": {"target": "example#Page"}}},
        "example#Page": {"type": "structure", "members": {
          "Next": {"target": "smithy.api#String"}, "Data": {"target": "example#Data"}
        }},
        "example#Data": {"type": "structure", "members": {"Books": {"target": "example#Titles"}}},
        "example#Titles": {"type": "list", "member": {"target": "smithy.api#String"}}
      }
      JSON
    shapes = Hash(String, AWS::Codegen::ServiceAPI::Shape).from_json(model)
    view = AWS::Codegen::Render::Renderer.new(shapes)
    view.direct_input_shapes.should eq(Set{"example#ListBooksInput"})
    view.input_reachable_shapes.should contain("example#ListBooksInput")
    view.output_reachable_shapes.should contain("example#Titles")
    view.generates?("example#Data").should be_true

    operation = view.operations["ListBooks"]
    operation.input_type.should eq("ListBooksRequest")
    operation.return_type.should eq("ListBooksResponse")
    pagination = operation.paginated.should_not be_nil
    pagination.output_token_property.should eq("page.try(&.next_)")
    pagination.items_property.should eq("page.try(&.data.try(&.books))")
    pagination.items_element_type.should eq("::String")
  end
end
