require "../../spec_helper"
require "../../support/stub_http"
require "../../../src/aws-sdk/testing"
require "../../../src/aws-sdk/sts"
require "../../../src/aws-sdk/dynamodb"
require "../../../src/aws-sdk/s3"

# `define_kwargs_overload` / `define_kwargs_overload_with_block` against
# generated clients (STS, DynamoDB, S3): stub the typed-input variant, call
# with kwargs, and check the struct the stub received.

describe "kwargs convenience overload" do
  before_each do
    AWS::STS::Client.reset_stubs
    AWS::DynamoDB::Client.reset_stubs
    AWS::S3::Client.reset_stubs
  end

  describe "regular ops (def <op>(input) : Output)" do
    it "constructs the input struct from kwargs and forwards to the typed variant" do
      AWS::DynamoDB::Client.stub_get_item do |_input|
        AWS::DynamoDB::GetItemResponse.new(
          item: {"name" => AWS::DynamoDB::AttributeValue.s("Alice")},
        )
      end

      client = AWS::DynamoDB::Client.new(AWS::Testing.config)
      result = client.get_item(
        table_name: "Users",
        key: {"id" => AWS::DynamoDB::AttributeValue.s("u1")},
        consistent_read: true,
      )

      AWS::DynamoDB::Client.get_item_calls.size.should eq(1)
      received = AWS::DynamoDB::Client.get_item_calls.first
      received.table_name.should eq("Users")
      received.consistent_read.should be_true
      received.key.not_nil!.size.should eq(1)
      result.item.not_nil!["name"].as(AWS::DynamoDB::AttributeValue::Variants::S).value.should eq("Alice")
    end

    it "is interchangeable with the typed-input form (same stub fires)" do
      # Both forms reach `def <op>(input : InputClass)`.
      AWS::DynamoDB::Client.stub_put_item do |_input|
        AWS::DynamoDB::PutItemResponse.new
      end

      client = AWS::DynamoDB::Client.new(AWS::Testing.config)
      client.put_item(
        table_name: "T",
        item: {"id" => AWS::DynamoDB::AttributeValue.s("a")},
      )
      client.put_item(AWS::DynamoDB::PutItemRequest.new(
        table_name: "T",
        item: {"id" => AWS::DynamoDB::AttributeValue.s("b")},
      ))

      AWS::DynamoDB::Client.put_item_calls.size.should eq(2)
      AWS::DynamoDB::Client.put_item_calls.map(&.item.not_nil!.keys.first).should eq(["id", "id"])
    end

    it "omits optional kwargs (each maps to the struct's default value)" do
      # Nilable fields default to nil, so any subset can be omitted.
      AWS::DynamoDB::Client.stub_get_item do |_input|
        AWS::DynamoDB::GetItemResponse.new
      end

      client = AWS::DynamoDB::Client.new(AWS::Testing.config)
      client.get_item(
        table_name: "T",
        key: {"id" => AWS::DynamoDB::AttributeValue.s("x")},
      )

      received = AWS::DynamoDB::Client.get_item_calls.first
      received.consistent_read.should be_nil
      received.attributes_to_get.should be_nil
      received.return_consumed_capacity.should be_nil
    end
  end

  describe "empty-input ops (zero-arg overload)" do
    it "exposes a zero-arg method when the input struct has no members" do
      # GetCallerIdentity's input is an empty `@input` struct (not
      # smithy.api#Unit), so the macro emits a zero-arg overload. The stub still
      # receives an empty struct, since OPERATIONS marks it `kind: :request`.
      AWS::STS::Client.stub_get_caller_identity do |_input|
        AWS::STS::GetCallerIdentityResponse.new(
          user_id: "AIDA123",
          account: "111122223333",
          arn: "arn:aws:iam::111122223333:user/Alice",
        )
      end

      client = AWS::STS::Client.new(AWS::Testing.config)
      result = client.get_caller_identity

      result.account.should eq("111122223333")
      AWS::STS::Client.get_caller_identity_calls.size.should eq(1)
    end
  end

  describe "streaming-output ops (block-form)" do
    it "forwards both kwargs AND the captured user block to the typed variant" do
      # `define_kwargs_overload_with_block` passes the caller's block through.
      # Exercised on the wire here; the stub path is in
      # spec/s3/streaming_stub_spec.cr.
      StubHTTP.wrap do
        StubHTTP.stub(:get, /.*/).to_return(status: 200, body: "hello body bytes")

        captured_body = ""
        client = AWS::S3::Client.new(AWS::Testing.config.with(force_path_style: true))
        client.get_object(bucket: "mybucket", key: "greeting.txt") do |output|
          captured_body = output.body.try(&.gets_to_end) || ""
        end

        captured_body.should eq("hello body bytes")
      end
    end
  end
end
