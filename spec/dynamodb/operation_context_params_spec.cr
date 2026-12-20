require "../spec_helper"
# `testing` must load before the service module in every file of this directory.
require "../../src/aws-sdk/testing"
require "../../src/aws-sdk/dynamodb"
require "../protocol_tests/runner"

# DynamoDB ops with `smithy.rules#operationContextParams`. Codegen lowers each
# JMESPath to a typed accessor chain on the input (as Go and Rust do) instead
# of re-parsing the serialized body, which can approach 16 MB.
private OP_CTX_OPS = %w[BatchGetItem BatchWriteItem ImportTable TransactGetItems TransactWriteItems]

describe "DynamoDB operationContextParams — typed codegen lowering" do
  it "emits typed accessor chains, never a wire-body re-parse" do
    src = ::File.read("src/aws-sdk/dynamodb/client.cr")
    OP_CTX_OPS.each do |op_name|
      # The op's `json_operation` call, up to the next blank line.
      call = src[/^    json_operation \w+, #{op_name.inspect},.*?\n\n/m]?
      call.should_not be_nil, "no json_operation call found for #{op_name}"
      exec_line = call.not_nil!

      exec_line.should contain("endpoint_params: (__ep = ::AWS::DynamoDB::Client::EndpointParams.new"),
        "expected typed EndpointParams merge for #{op_name}"

      exec_line.should_not contain("JSON.parse"), "#{op_name} must not re-parse the wire body"
      exec_line.should_not contain("op_ctx_"), "#{op_name} must not call runtime JMESPath extractors"
    end

    # One per distinct JMESPath expression in the AWS models.
    src.should contain("input.try(&.request_items).try(&.keys)")                              # keys(RequestItems)
    src.should contain("input.try(&.table_creation_parameters).try(&.table_name)")            # dotted path
    src.should contain(%q(input.try(&.transact_items).try(&.map { |__el| __el.try(&.get) }))) # projection
    src.should contain(%q(__el.try(&.condition_check).try(&.table_name)))                     # multi-select member
  end

  it "extracted values reach account-based endpoint routing end-to-end" do
    # The account id in the ARN-keyed `RequestItems` drives the
    # `<account>.ddb.<region>` host (account-id routing is DynamoDB's default).
    config = AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
    )
    client = AWS::DynamoDB::Client.new(config)
    input = AWS::DynamoDB::BatchGetItemRequest.new(
      request_items: {
        "arn:aws:dynamodb:us-east-1:333333333333:table/table_name" => AWS::DynamoDB::KeysAndAttributes.new(
          keys: [{"pk" => AWS::DynamoDB::AttributeValue.s("v")}],
        ),
      },
    )
    captured = ProtocolTestRunner.capture { client.batch_get_item(input) }
    captured.headers["Host"]?.should eq("333333333333.ddb.us-east-1.amazonaws.com")
  end
end
