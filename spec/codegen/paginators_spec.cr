require "../spec_helper"
require "./support"
require "../../src/aws-sdk/appflow"
require "../../src/aws-sdk/dynamodb"
require "../../src/aws-sdk/s3"

# Every generated paginator stops when the service returns the token it was
# just sent (documented for CloudWatch Logs `GetLogEvents`, possible from any
# misbehaving endpoint), as Ruby's `Aws::Pager` and Rust's
# `stop_on_duplicate_token` do.

describe "generic paginator duplicate-token stop" do
  before_each do
    AWS::DynamoDB::Client.reset_stubs
    AWS::S3::Client.reset_stubs
  end

  it "DynamoDB list_tables stops on repeated LastEvaluatedTableName" do
    cursor = 0
    AWS::DynamoDB::Client.stub_list_tables do |_input|
      cursor += 1
      case cursor
      when 1 then AWS::DynamoDB::ListTablesResponse.new(
        table_names: ["a"], last_evaluated_table_name: "same",
      )
        # The service echoes the same token back.
      else AWS::DynamoDB::ListTablesResponse.new(
        table_names: ["b"], last_evaluated_table_name: "same",
      )
      end
    end

    client = AWS::DynamoDB::Client.new(AWS::Testing.config)
    pages = client.list_tables_pages(AWS::DynamoDB::ListTablesRequest.new).to_a

    # The second echo stops before a third dispatch.
    pages.size.should eq(2)
    pages.last.table_names.should eq(["b"])
    cursor.should eq(2)
  end

  it "S3 list_objects_v2 stops on repeated NextContinuationToken" do
    cursor = 0
    AWS::S3::Client.stub_list_objects_v2 do |_input|
      cursor += 1
      AWS::S3::ListObjectsV2Response.new(
        # Truncated, so the duplicate-token guard is what stops it.
        is_truncated: true,
        next_continuation_token: "same-cursor",
      )
    end

    client = AWS::S3::Client.new(AWS::Testing.config)
    pages = client.list_objects_v2_pages(bucket: "b").to_a

    pages.size.should eq(2)
    cursor.should eq(2)
  end
end

# The input-token setter on paginated inputs is a reopened
# `def <ivar>=(value)`, not `setter`: re-declaring the ivar would mask its
# `@[JSON::Field(key:, converter:)]` annotation, breaking wire keys and
# converters for every use of the struct.
describe "paginator input-token setter reopen preserves JSON::Field annotation" do
  it "DynamoDB ListTablesRequest keeps `ExclusiveStartTableName` wire key" do
    input = AWS::DynamoDB::ListTablesRequest.new(
      exclusive_start_table_name: "tbl",
      limit: 5,
    )
    json = input.to_json
    json.should contain(%("ExclusiveStartTableName":"tbl"))
    json.should_not contain(%("exclusive_start_table_name":))
  end

  it "DynamoDB QueryRequest keeps `ExclusiveStartKey` wire key AND the union converter" do
    # Without the converter the AttributeValue loses its `{"S": ...}` tag.
    input = AWS::DynamoDB::QueryRequest.new(
      table_name: "t",
      exclusive_start_key: {"pk" => AWS::DynamoDB::AttributeValue.s("part#1")},
    )
    json = input.to_json
    json.should contain(%("ExclusiveStartKey":{"pk":{"S":"part#1"}}))
    json.should_not contain(%("exclusive_start_key":))
  end
end

# A `@paginated` trait without `items` still gets `<op>_each_item` when the
# output has exactly one list member (botocore fills the same gap with its
# `result_key` customizations). Outputs with several lists get none.
describe "paginator items auto-detection" do
  it "emits _each_item on single-list outputs whose @paginated omits `items` (Appflow ListFlows)" do
    # `ListFlows` @paginated has no `items`; its output has one list, `flows`.
    client = AWS::Appflow::Client.new(AWS::Testing.config)
    client.responds_to?(:list_flows_each_item).should be_true
    client.responds_to?(:list_flows_pages).should be_true
  end

  it "skips _each_item on multi-list outputs (S3 ListObjectsV2 with Contents + CommonPrefixes)" do
    # `contents` and `common_prefixes` are both lists; `_pages` is still emitted.
    client = AWS::S3::Client.new(AWS::Testing.config)
    client.responds_to?(:list_objects_v2_pages).should be_true
    client.responds_to?(:list_objects_v2_each_item).should be_false
  end

  it "still emits _each_item when the model DID supply an explicit items path (S3 ListParts.Parts)" do
    AWS::S3::Client.new(AWS::Testing.config).responds_to?(:list_parts_each_item).should be_true
  end
end

describe "paginator keyword forms" do
  client = AWS::S3::Client.new(AWS::Testing.config)

  it "<op>_pages passes the keywords to the operation" do
    AWS::S3::Client.stub_list_buckets { |_| AWS::S3::ListBucketsResponse.new }
    client.list_buckets_pages(bucket_region: "eu-west-1").to_a.size.should eq(1)
    AWS::S3::Client.list_buckets_calls.map(&.bucket_region).should eq(["eu-west-1"])
  end

  it "<op>_each_item passes the keywords to the operation" do
    AWS::S3::Client.stub_list_buckets do |_|
      AWS::S3::ListBucketsResponse.new(buckets: [AWS::S3::Bucket.new(name: "b1")])
    end
    client.list_buckets_each_item(bucket_region: "eu-west-1").map(&.name).to_a.should eq(["b1"])
    AWS::S3::Client.list_buckets_calls.map(&.bucket_region).should eq(["eu-west-1"])
  end
end

# Paginators read the input token through the accessor and write the raw
# ivar. For a token member named like an Object method (`hash`), the accessor
# is `hash_v` while the ivar stays `@hash`; a setter on the wrong name would
# leave the real token unchanged and loop forever. No current model has such
# a token.

private def accessor_for(name)
  AWS::Codegen::Render::Naming.accessor_name(name)
end

private def ivar_for(name)
  AWS::Codegen::Render::Naming.property_name(name)
end

describe "paginator input-token naming (accessor vs ivar)" do
  it "another Object-method (tap) — same split" do
    accessor_for("tap").should eq("tap_v")
    ivar_for("tap").should eq("tap")
  end

  it "non-colliding names — accessor equals ivar" do
    accessor_for("NextToken").should eq("next_token")
    ivar_for("NextToken").should eq("next_token")
  end

  it "Crystal keyword collision — accessor equals ivar (both `class_`)" do
    # The collision check runs on the suffixed name `class_`, so there is no
    # double suffix.
    ivar_for("class").should eq("class_")
    accessor_for("class").should eq("class_")
  end
end

private MODEL = <<-JSON
  {
    "example#Example": {
      "type": "service", "version": "1",
      "operations": [{"target": "example#ListThings"}],
      "traits": {
        "aws.api#service": {"sdkId": "Example", "endpointPrefix": "example"},
        "aws.auth#sigv4": {"name": "example"},
        "aws.protocols#restXml": {}
      }
    },
    "example#ListThings": {
      "type": "operation",
      "input": {"target": "example#ListThingsInput"},
      "output": {"target": "example#ListThingsOutput"},
      "traits": {
        "smithy.api#http": {"method": "GET", "uri": "/things"},
        "smithy.api#paginated": {"inputToken": "Hash", "outputToken": "Next"}
      }
    },
    "example#ListThingsInput": {
      "type": "structure",
      "members": {"Hash": {"target": "smithy.api#String", "traits": {"smithy.api#httpQuery": "hash"}}}
    },
    "example#ListThingsOutput": {"type": "structure", "members": {"Next": {"target": "smithy.api#String"}}}
  }
  JSON

private def renderer : AWS::Codegen::Render::Renderer
  CodegenSpecSupport.renderer(MODEL)
end

describe "a paginated input token named like an Object method" do
  it "is read through the accessor and written through the ivar's setter" do
    view = renderer
    source = AWS::Codegen::Render::Paginators.new(view.module_name, view.operations).to_s
    source.should contain("previous_token = @input.hash_v\n")
    source.should contain("@input.hash = next_token\n")
    source.should contain("def hash=(value : ::String?)\n    @hash = value\n")
  end

  it "has `_v` accessors over the raw ivar in the expanded form" do
    source = AWS::Codegen::Render::Structure.new(renderer, "example#ListThingsInput").to_s
    source.should contain("def hash_v : ::String?\n      @hash\n")
    source.should contain("def hash_v=(value : ::String?)\n      @hash = value\n")
  end
end
