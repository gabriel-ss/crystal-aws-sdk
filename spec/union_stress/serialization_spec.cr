require "../spec_helper"
require "../../src/aws-sdk/unionstressjson"

# JSON round-trip beyond the protocol-test fixtures.

private def payload(variant : AWS::UnionStressJSON::ScalarVariants::Type)
  raise "unexpected Unknown" if variant.is_a?(AWS::UnionStressJSON::ScalarVariants::Unknown)
  variant.value
end

describe "AWS::UnionStressJSON JSON round-trips" do
  it "round-trips every scalar variant" do
    samples = [
      AWS::UnionStressJSON::ScalarVariants.string_v("hi"),
      AWS::UnionStressJSON::ScalarVariants.int_v(42),
      AWS::UnionStressJSON::ScalarVariants.long_v(9_999_999_999_i64),
      AWS::UnionStressJSON::ScalarVariants.short_v(7_i16),
      AWS::UnionStressJSON::ScalarVariants.byte_v(3_i8),
      AWS::UnionStressJSON::ScalarVariants.float_v(1.5_f32),
      AWS::UnionStressJSON::ScalarVariants.double_v(2.5_f64),
      AWS::UnionStressJSON::ScalarVariants.bool_v(true),
      AWS::UnionStressJSON::ScalarVariants.bytes_v(Bytes[0, 255]),
      AWS::UnionStressJSON::ScalarVariants.time_v(Time.utc(2026, 1, 2, 3, 4, 5)),
    ]
    samples.each do |sample|
      decoded = AWS::UnionStressJSON::ScalarVariants.from_json(AWS::UnionStressJSON::ScalarVariants.to_json(sample))
      decoded.class.should eq(sample.class)
      payload(decoded).should eq(payload(sample))
    end
  end

  it "round-trips a nested union variant (Union targeting another Union)" do
    inner : AWS::UnionStressJSON::ScalarVariants::Type = AWS::UnionStressJSON::ScalarVariants::Variants::IntV.new(123)
    outer : AWS::UnionStressJSON::NestedVariants::Type = AWS::UnionStressJSON::NestedVariants::Variants::InnerUnionV.new(inner)

    json = AWS::UnionStressJSON::NestedVariants.to_json(outer)
    decoded = AWS::UnionStressJSON::NestedVariants.from_json(json)

    case decoded
    in AWS::UnionStressJSON::NestedVariants::Variants::InnerUnionV
      case decoded.value
      in AWS::UnionStressJSON::ScalarVariants::Variants::IntV then decoded.value.as(AWS::UnionStressJSON::ScalarVariants::Variants::IntV).value.should eq 123
      in AWS::UnionStressJSON::ScalarVariants::Variants::StringV,
         AWS::UnionStressJSON::ScalarVariants::Variants::LongV,
         AWS::UnionStressJSON::ScalarVariants::Variants::ShortV,
         AWS::UnionStressJSON::ScalarVariants::Variants::ByteV,
         AWS::UnionStressJSON::ScalarVariants::Variants::FloatV,
         AWS::UnionStressJSON::ScalarVariants::Variants::DoubleV,
         AWS::UnionStressJSON::ScalarVariants::Variants::BoolV,
         AWS::UnionStressJSON::ScalarVariants::Variants::BytesV,
         AWS::UnionStressJSON::ScalarVariants::Variants::TimeV,
         AWS::UnionStressJSON::ScalarVariants::Unknown then fail "expected IntV"
      end
    in AWS::UnionStressJSON::NestedVariants::Variants::StructV,
       AWS::UnionStressJSON::NestedVariants::Unknown
      fail "expected InnerUnionV"
    end
  end

  it "round-trips the shadowed name case (variant `tag` targeting `Tag`)" do
    payload = AWS::UnionStressJSON::Tag.new(key: "k", value: "v")
    union : AWS::UnionStressJSON::ShadowedNames::Type = AWS::UnionStressJSON::ShadowedNames::Variants::Tag.new(payload)

    json = AWS::UnionStressJSON::ShadowedNames.to_json(union)
    decoded = AWS::UnionStressJSON::ShadowedNames.from_json(json)
    case decoded
    in AWS::UnionStressJSON::ShadowedNames::Variants::Tag
      decoded.value.key.should eq "k"
      decoded.value.value.should eq "v"
    in AWS::UnionStressJSON::ShadowedNames::Variants::Other,
       AWS::UnionStressJSON::ShadowedNames::Unknown
      fail "expected Tag"
    end
  end

  it "round-trips List<Union> as a variant payload" do
    items = [
      AWS::UnionStressJSON::ScalarVariants::Variants::StringV.new("a"),
      AWS::UnionStressJSON::ScalarVariants::Variants::IntV.new(2),
    ] of AWS::UnionStressJSON::ScalarVariants::Type
    union : AWS::UnionStressJSON::AggregateVariants::Type = AWS::UnionStressJSON::AggregateVariants::Variants::UnionListV.new(items)

    json = AWS::UnionStressJSON::AggregateVariants.to_json(union)
    decoded = AWS::UnionStressJSON::AggregateVariants.from_json(json)
    case decoded
    in AWS::UnionStressJSON::AggregateVariants::Variants::UnionListV
      decoded.value.size.should eq 2
      decoded.value[0].should be_a(AWS::UnionStressJSON::ScalarVariants::Variants::StringV)
      decoded.value[1].should be_a(AWS::UnionStressJSON::ScalarVariants::Variants::IntV)
    in AWS::UnionStressJSON::AggregateVariants::Variants::StringListV,
       AWS::UnionStressJSON::AggregateVariants::Variants::StructListV,
       AWS::UnionStressJSON::AggregateVariants::Variants::StringMapV,
       AWS::UnionStressJSON::AggregateVariants::Variants::StructMapV,
       AWS::UnionStressJSON::AggregateVariants::Unknown
      fail "expected UnionListV"
    end
  end

  # A Smithy union on the wire has exactly one non-null member; more or none
  # raises, as Rust's DynamoDB `AttributeValue` deserializer does.
  describe "strict multi-key / zero-key rejection" do
    it "raises MalformedUnionPayloadError on multiple non-null keys (recognized + unknown)" do
      json = %({"stringV":"hello","futureVariant":"surprise"})
      expect_raises(AWS::Core::TaggedUnion::MalformedUnionPayloadError, /multiple non-null members/) do
        AWS::UnionStressJSON::ScalarVariants.from_json(json)
      end
    end

    it "raises MalformedUnionPayloadError on two unknown non-null keys" do
      json = %({"futureA":"x","futureB":"y"})
      expect_raises(AWS::Core::TaggedUnion::MalformedUnionPayloadError, /multiple non-null members/) do
        AWS::UnionStressJSON::ScalarVariants.from_json(json)
      end
    end

    it "raises MalformedUnionPayloadError on two recognized non-null keys" do
      json = %({"intV":42,"stringV":"hi"})
      expect_raises(AWS::Core::TaggedUnion::MalformedUnionPayloadError, /multiple non-null members/) do
        AWS::UnionStressJSON::ScalarVariants.from_json(json)
      end
    end

    it "accepts a single unknown non-null key as forward-compat Unknown" do
      # One unknown member is a variant this SDK wasn't generated with.
      json = %({"futureVariant":"surprise"})
      decoded = AWS::UnionStressJSON::ScalarVariants.from_json(json)
      decoded.should be_a(AWS::UnionStressJSON::ScalarVariants::Unknown)
    end

    it "accepts a recognized key alongside null placeholders for other members" do
      # Like the `AwsJson10DeserializeAllowNulls` fixture: nulls don't count as members.
      json = %({"stringV":"hello","intV":null,"floatV":null})
      decoded = AWS::UnionStressJSON::ScalarVariants.from_json(json)
      decoded.should be_a(AWS::UnionStressJSON::ScalarVariants::Variants::StringV)
      decoded.as(AWS::UnionStressJSON::ScalarVariants::Variants::StringV).value.should eq "hello"
    end
  end
end
