require "../spec_helper"
require "../../src/aws-sdk/unionstressjson"

# Unions are modules: variant classes in `Variants`, the union alias as
# `Type`, and dispatchers at module level.

describe "AWS::UnionStressJSON union API surface" do
  it "covers the single-variant degenerate case" do
    v = AWS::UnionStressJSON::SingleVariant::Variants::Only.new("payload")
    v.value.should eq "payload"
  end

  it "compiles the 50-variant pathological case" do
    v = AWS::UnionStressJSON::ManyVariants::Variants::V01.new("x")
    v.value.should eq "x"
  end
end

# Variant class names keep the member's casing with the first letter
# capitalized. They live in `Variants`, so names like `type` and `unknown`
# don't clash with the union's `Type` alias.

describe "AWS::UnionStressJSON variant class casing" do
  it "renames lakeFormation → LakeFormation" do
    AWS::UnionStressJSON::CasingNames::Variants::LakeFormation.new("v").value.should eq "v"
  end

  it "renames s3AccessGrants → S3AccessGrants" do
    AWS::UnionStressJSON::CasingNames::Variants::S3AccessGrants.new("v").value.should eq "v"
  end

  it "preserves IAMRoleArn → IAMRoleArn (all-caps prefix survives)" do
    AWS::UnionStressJSON::CasingNames::Variants::IAMRoleArn.new("v").value.should eq "v"
  end

  it "preserves GoA / GoB in mutual recursion (inner cap survives)" do
    a = AWS::UnionStressJSON::MutualA::Variants::Terminal.new("end")
    b = AWS::UnionStressJSON::MutualB::Variants::GoA.new(a)
    AWS::UnionStressJSON::MutualA::Variants::GoB.new(b).value.should eq b
  end

  it "preserves IntV / StringV / TimeV (trailing cap survives)" do
    AWS::UnionStressJSON::ScalarVariants::Variants::IntV.new(1).value.should eq 1
    AWS::UnionStressJSON::ScalarVariants::Variants::StringV.new("x").value.should eq "x"
  end
end

# Per-variant factories on the union module return the `Type` alias, not
# the concrete `Variants::Foo`, so heterogeneous collection literals infer
# `Array(Type)` / `Hash(K, Type)` without annotations.

describe "AWS::UnionStressJSON variant factories" do
  it "returns the Type alias, not the concrete Variants class" do
    v = AWS::UnionStressJSON::ScalarVariants.string_v("hi")
    typeof(v).should eq(AWS::UnionStressJSON::ScalarVariants::Type)
  end

  it "produces values that match every variant arm of Type" do
    samples = [
      AWS::UnionStressJSON::ScalarVariants.string_v("x"),
      AWS::UnionStressJSON::ScalarVariants.int_v(1),
      AWS::UnionStressJSON::ScalarVariants.long_v(2_i64),
      AWS::UnionStressJSON::ScalarVariants.bool_v(true),
    ]
    # No `of Type` annotation needed.
    typeof(samples).should eq(::Array(AWS::UnionStressJSON::ScalarVariants::Type))
  end

  it "lets heterogeneous Hash literals infer Hash(K, Type) directly" do
    h = {
      "a" => AWS::UnionStressJSON::ScalarVariants.string_v("x"),
      "b" => AWS::UnionStressJSON::ScalarVariants.int_v(7),
      "c" => AWS::UnionStressJSON::ScalarVariants.bool_v(true),
    }
    typeof(h).should eq(::Hash(::String, AWS::UnionStressJSON::ScalarVariants::Type))
  end

  it "exposes factories for variants with collection payloads" do
    # `unionListV` targets `List<ScalarVariants>`; its factory takes
    # `Array(ScalarVariants::Type)`.
    inner = [
      AWS::UnionStressJSON::ScalarVariants.string_v("a"),
      AWS::UnionStressJSON::ScalarVariants.int_v(1),
    ]
    outer = AWS::UnionStressJSON::AggregateVariants.union_list_v(inner)
    typeof(outer).should eq(AWS::UnionStressJSON::AggregateVariants::Type)
  end

  it "preserves casing in factory names (snake_cased original member)" do
    # Smithy `lakeFormation` → factory `lake_formation`.
    v = AWS::UnionStressJSON::CasingNames.lake_formation("v")
    v.should be_a(AWS::UnionStressJSON::CasingNames::Variants::LakeFormation)

    # `IAMRoleArn` → `iam_role_arn`.
    w = AWS::UnionStressJSON::CasingNames.iam_role_arn("v")
    w.should be_a(AWS::UnionStressJSON::CasingNames::Variants::IAMRoleArn)
  end
end

# Per-variant `as_<name>` (raises `TypeCastError` on the wrong variant) and
# `as_<name>?` (returns nil), like `JSON::Any`; names match the factories.

describe "AWS::UnionStressJSON variant readers" do
  describe "nilable form (as_<x>?)" do
    it "returns the payload when the variant matches" do
      v : AWS::UnionStressJSON::ScalarVariants::Type = AWS::UnionStressJSON::ScalarVariants.string_v("hi")
      v.as_string_v?.should eq "hi"
    end

    it "returns nil when the variant does not match" do
      v : AWS::UnionStressJSON::ScalarVariants::Type = AWS::UnionStressJSON::ScalarVariants.int_v(42)
      v.as_string_v?.should be_nil
      v.as_int_v?.should eq 42
    end

    it "returns nil for the Unknown variant — every accessor" do
      unknown = AWS::UnionStressJSON::ScalarVariants.from_json(%({"futureVariant":"x"}))
      unknown.as_string_v?.should be_nil
      unknown.as_int_v?.should be_nil
      unknown.as_bool_v?.should be_nil
    end

    it "chains for nested collection payloads" do
      inner = AWS::UnionStressJSON::ScalarVariants.string_v("nested")
      items = [inner] of AWS::UnionStressJSON::ScalarVariants::Type
      agg : AWS::UnionStressJSON::AggregateVariants::Type = AWS::UnionStressJSON::AggregateVariants.union_list_v(items)
      first = agg.as_union_list_v?.try(&.[0]).try(&.as_string_v?)
      first.should eq "nested"
    end
  end

  describe "strict form (as_<x>)" do
    it "returns the payload when the variant matches" do
      v : AWS::UnionStressJSON::ScalarVariants::Type = AWS::UnionStressJSON::ScalarVariants.int_v(7)
      v.as_int_v.should eq 7
    end

    it "returns a falsy payload instead of raising" do
      # The strict reader must not treat a `false` payload as a missing variant.
      v : AWS::UnionStressJSON::ScalarVariants::Type = AWS::UnionStressJSON::ScalarVariants.bool_v(false)
      v.as_bool_v.should be_false
      v.as_bool_v?.should be_false
    end

    it "raises TypeCastError with both classes in the message on a wrong-variant call" do
      v : AWS::UnionStressJSON::ScalarVariants::Type = AWS::UnionStressJSON::ScalarVariants.string_v("hi")
      expect_raises(TypeCastError, /AWS::UnionStressJSON::ScalarVariants::Variants::IntV.*AWS::UnionStressJSON::ScalarVariants::Variants::StringV/m) do
        v.as_int_v
      end
    end

    it "raises TypeCastError on Unknown" do
      unknown = AWS::UnionStressJSON::ScalarVariants.from_json(%({"futureVariant":"x"}))
      expect_raises(TypeCastError, /Unknown/) do
        unknown.as_string_v
      end
    end
  end

  describe "naming" do
    it "preserves casing from the Smithy member's snake_case form" do
      v = AWS::UnionStressJSON::CasingNames.lake_formation("v")
      v.as_lake_formation.should eq "v"
      v.as_lake_formation?.should eq "v"

      w = AWS::UnionStressJSON::CasingNames.iam_role_arn("v")
      w.as_iam_role_arn.should eq "v"
    end
  end
end

# A null member doesn't count as set, so it can't become an `Unknown` variant.

describe "AWS::UnionStressJSON payload without a member" do
  it "raises MalformedUnionPayloadError on an all-null body (zero non-null members)" do
    # Smithy: "no members are invalid"; this is a protocol violation, not
    # an unknown member.
    expect_raises(AWS::Core::TaggedUnion::MalformedUnionPayloadError, /no non-null member/) do
      AWS::UnionStressJSON::ScalarVariants.from_json(%({"stringV": null, "intV": null}))
    end
  end
end
