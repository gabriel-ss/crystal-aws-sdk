require "../spec_helper"
require "./support"

# An XML attribute forces the expanded Query writer, so we can compare both
# forms of the same input without relying on any particular AWS model.
private def render_documented_input(protocol : String, xml_attribute : Bool = false)
  attribute = xml_attribute ? %("smithy.api#xmlAttribute": {},) : ""
  model = <<-JSON
    {
      "example#Example": {
        "type": "service", "version": "1",
        "traits": {
          "aws.api#service": {"sdkId": "Example"},
          "aws.protocols##{protocol}": {}
        }
      },
      "example#Input": {
        "type": "structure", "traits": {"smithy.api#input": {}},
        "members": {
          "Name": {"target": "smithy.api#String", "traits": {
            "smithy.api#documentation": "Name to display.",
            #{attribute}
            "smithy.api#required": {}
          }},
          "Token": {"target": "smithy.api#String", "traits": {
            "smithy.api#documentation": "Request token.",
            "smithy.api#idempotencyToken": {}
          }}
        }
      }
    }
    JSON
  CodegenSpecSupport.render_structure(model, "example#Input")
end

describe "generated field documentation" do
  it "keeps field documentation and method spacing consistent across protocols and forms" do
    query = render_documented_input("awsQuery")
    expanded = render_documented_input("awsQuery", xml_attribute: true)
    query.should contain("member name :")
    expanded.should contain("@name :")

    [query, expanded, render_documented_input("restJson1"), render_documented_input("restXml")].each do |source|
      source.should contain("\n\n    # **Required.**\n    # Name to display.\n")
      source.should contain("\n\n    # Request token.\n")
      source.should contain("\n\n    def refresh_idempotency_tokens! : Nil\n")
    end
  end
end

# `@httpPrefixHeaders` properties keep the caller's key case on send but
# come back lowercased (RFC 9110 §5.1, `HTTP::Headers`); codegen documents
# this on every such property. Assertions slice the bundled `shapes.cr` from
# the class to the next top-level `class `.
private def slice_class_body(src : String, class_name : String) : String
  start = src.index!("class #{class_name}")
  remainder = src[start..]
  next_decl = remainder[1..].index(/^  (class|struct|module) /m)
  next_decl.nil? ? remainder : remainder[0, next_decl + 1]
end

describe "@httpPrefixHeaders property docstrings" do
  it "S3 GetObjectResponse#metadata explains the asymmetric send/receive contract" do
    src = ::File.read("#{__DIR__}/../../src/aws-sdk/s3/shapes.cr")
    body = slice_class_body(src, "GetObjectResponse")
    body.should contain("Key normalization is asymmetric by design")
    body.should contain("`x-amz-meta-` prefix")
    body.should contain("Send side:")
    body.should contain("Receive side:")
    body.should contain("VERBATIM")
  end

  it "S3 HeadObjectResponse#metadata carries the same note" do
    src = ::File.read("#{__DIR__}/../../src/aws-sdk/s3/shapes.cr")
    slice_class_body(src, "HeadObjectResponse").should contain("Key normalization is asymmetric by design")
  end

  it "non-prefix-headers properties don't carry the note (no false positives)" do
    src = ::File.read("#{__DIR__}/../../src/aws-sdk/s3/shapes.cr")
    slice_class_body(src, "GetObjectRequest").should_not contain("Key normalization")
  end
end
