require "../spec_helper"
# Client stubs (`reset_stubs` etc.) exist only when `aws-sdk/testing` is
# loaded; `mock_for` defers to `macro finished`, so require order is free.
require "../../src/aws-sdk/testing"
require "../../src/aws-sdk/dynamodb"

# AttributeValue is a ten-variant Smithy union, including the recursive
# `M` and `L` forms. Variants live under `Variants::` with the Smithy
# member casing; narrow with `.as(Variants::Foo)` and read `.value`.
describe AWS::DynamoDB::AttributeValue do
  describe ".from_json / .to_json" do
    it "round-trips every variant" do
      av = AWS::DynamoDB::AttributeValue
      {
        %({"S":"hello"})                    => av.s("hello"),
        %({"N":"42.5"})                     => av.n("42.5"),
        %({"B":"aGVsbG8="})                 => av.b("hello".to_slice),
        %({"SS":["a","b"]})                 => av.ss(["a", "b"]),
        %({"NS":["1","2"]})                 => av.ns(["1", "2"]),
        %({"BS":["aGVsbG8="]})              => av.bs(["hello".to_slice]),
        %({"M":{"age":{"N":"30"}}})         => av.m({"age" => av.n("30")}),
        %({"L":[{"S":"x"},{"BOOL":false}]}) => av.l([av.s("x"), av.bool(false)]),
        %({"NULL":true})                    => av.null(true),
        %({"BOOL":true})                    => av.bool(true),
      }.each do |json, value|
        av.to_json(value).should eq(json)
        parsed = av.from_json(json)
        parsed.class.should eq(value.class)
        av.to_json(parsed).should eq(json)
      end
    end

    it "reads a false BOOL through the strict accessor" do
      # Also covers the NULL marker's Bool payload.
      AWS::DynamoDB::AttributeValue.from_json(%({"BOOL":false})).as_bool.should be_false
      AWS::DynamoDB::AttributeValue.bool(false).as_bool.should be_false
      AWS::DynamoDB::AttributeValue.null(false).as_null.should be_false
    end

    it "captures an unknown variant via Unknown" do
      av = AWS::DynamoDB::AttributeValue.from_json(%({"FutureType":"whatever"}))
      av.should be_a(AWS::DynamoDB::AttributeValue::Unknown)
    end

    it "raises when an Unknown variant is serialized" do
      av = AWS::DynamoDB::AttributeValue.from_json(%({"FutureType":"whatever"}))
      expect_raises(AWS::Core::TaggedUnion::UnknownMemberSerializationAttemptException) do
        AWS::DynamoDB::AttributeValue.to_json(av)
      end
    end

    # Smithy unions: "Exactly one of the members of a union MUST be set."
    # Multi-key and all-null payloads are rejected, as Rust's SDK does.
    describe "strict spec conformance" do
      it "raises on multi-key payload (two recognized variants)" do
        expect_raises(AWS::Core::TaggedUnion::MalformedUnionPayloadError, /multiple non-null members/) do
          AWS::DynamoDB::AttributeValue.from_json(%({"S":"x","N":"1"}))
        end
      end

      it "raises on a single null-valued key (no active member)" do
        expect_raises(AWS::Core::TaggedUnion::MalformedUnionPayloadError, /no non-null member/) do
          AWS::DynamoDB::AttributeValue.from_json(%({"S":null}))
        end
      end

      it "raises on a completely empty payload" do
        expect_raises(AWS::Core::TaggedUnion::MalformedUnionPayloadError, /no non-null member/) do
          AWS::DynamoDB::AttributeValue.from_json("{}")
        end
      end

      it "still accepts null placeholders alongside the active member" do
        # Null placeholders next to the active member don't violate the rule.
        av = AWS::DynamoDB::AttributeValue.from_json(%({"S":"x","N":null,"BOOL":null}))
        av.should be_a(AWS::DynamoDB::AttributeValue::Variants::S)
      end
    end
  end
end

# The `Hash(String, AttributeValue::Type)` container keeps the union dispatch.
describe AWS::DynamoDB::GetItemResponse do
  it "deserializes a realistic GetItem response with a mixed-type Item" do
    body = <<-JSON
      {
        "Item": {
          "pk":       {"S": "user#1"},
          "balance":  {"N": "100.50"},
          "active":   {"BOOL": true},
          "tags":     {"SS": ["a","b"]},
          "metadata": {"M": {"login_count": {"N": "5"}}}
        }
      }
      JSON

    output = AWS::DynamoDB::GetItemResponse.from_json(body)
    item = output.item.should_not be_nil

    item["pk"].as(AWS::DynamoDB::AttributeValue::Variants::S).value.should eq("user#1")
    item["balance"].as(AWS::DynamoDB::AttributeValue::Variants::N).value.should eq("100.50")
    item["active"].as(AWS::DynamoDB::AttributeValue::Variants::BOOL).value.should be_true
    item["tags"].as(AWS::DynamoDB::AttributeValue::Variants::SS).value.should eq(["a", "b"])

    nested = item["metadata"].as(AWS::DynamoDB::AttributeValue::Variants::M).value
    nested["login_count"].as(AWS::DynamoDB::AttributeValue::Variants::N).value.should eq("5")
  end
end

# `to_protocol_test_form` is emitted only for protocol-test services
# (`Render.protocol_test_service?`), never for real services.
describe "AttributeValue protocol-test-form gating" do
  it "does not define `to_protocol_test_form` on real-service unions" do
    # `responds_to?` is resolved at compile time.
    av = AWS::DynamoDB::AttributeValue::Variants::S.new("x")
    av.responds_to?(:to_protocol_test_form).should be_false
  end

  it "does not define `to_protocol_test_form` on the Unknown variant either" do
    unk = AWS::DynamoDB::AttributeValue::Unknown.new
    unk.responds_to?(:to_protocol_test_form).should be_false
  end
end

# Variants don't `forward_missing_to @value`, so dispatch agrees with type
# checks; `.value` and `.as_<x>` / `.as_<x>?` are the way to the payload.
describe "AttributeValue variants — no forward_missing_to" do
  it "does not delegate String methods on Variants::S" do
    av = AWS::DynamoDB::AttributeValue::Variants::S.new("hello")
    av.responds_to?(:upcase).should be_false
    av.responds_to?(:size).should be_false
    av.responds_to?(:bytesize).should be_false
  end

  it "does not delegate Array methods on Variants::SS" do
    av = AWS::DynamoDB::AttributeValue::Variants::SS.new(["a", "b", "c"])
    av.responds_to?(:first).should be_false
    av.responds_to?(:last).should be_false
    av.responds_to?(:size).should be_false
  end

  it "does not delegate Hash methods on Variants::M" do
    av = AWS::DynamoDB::AttributeValue::Variants::M.new(
      {} of ::String => AWS::DynamoDB::AttributeValue::Type
    )
    av.responds_to?(:keys).should be_false
    av.responds_to?(:has_key?).should be_false
  end

  it "still exposes the typed payload via .value and the accessor pair" do
    av = AWS::DynamoDB::AttributeValue::Variants::S.new("hello")
    av.value.should eq("hello") # variant-narrowed
    av.as_s.should eq("hello")  # strict accessor (raises on wrong variant)
    av.as_s?.should eq("hello") # nilable accessor
    av.responds_to?(:value).should be_true
    av.responds_to?(:as_s).should be_true
    av.responds_to?(:as_s?).should be_true
  end

  it "supports JSON::Any-style bracket chaining via as_m / as_m?" do
    # `as_m` returns the Hash itself, so bracket chaining works.
    body = <<-JSON
      {
        "Item": {
          "metadata": {"M": {"login_count": {"N": "5"}}}
        }
      }
      JSON
    output = AWS::DynamoDB::GetItemResponse.from_json(body)
    metadata = output.item.not_nil!["metadata"]
    metadata.as_m["login_count"].as_n.should eq("5")
    metadata.as_m?.try(&.["login_count"]).try(&.as_n?).should eq("5")
  end
end
