require "../spec_helper"
require "../../src/aws-sdk/unionstressjson"

# case/in exhaustiveness and is_a? narrowing on the Type alias.

describe "AWS::UnionStressJSON pattern matching" do
  it "narrows through case/in directly on the variant" do
    union : AWS::UnionStressJSON::ScalarVariants::Type = AWS::UnionStressJSON::ScalarVariants::Variants::StringV.new("hi")
    result = case union
             in AWS::UnionStressJSON::ScalarVariants::Variants::StringV then "string=#{union.value}"
             in AWS::UnionStressJSON::ScalarVariants::Variants::IntV    then "int=#{union.value}"
             in AWS::UnionStressJSON::ScalarVariants::Variants::LongV,
                AWS::UnionStressJSON::ScalarVariants::Variants::ShortV,
                AWS::UnionStressJSON::ScalarVariants::Variants::ByteV,
                AWS::UnionStressJSON::ScalarVariants::Variants::FloatV,
                AWS::UnionStressJSON::ScalarVariants::Variants::DoubleV,
                AWS::UnionStressJSON::ScalarVariants::Variants::BoolV,
                AWS::UnionStressJSON::ScalarVariants::Variants::BytesV,
                AWS::UnionStressJSON::ScalarVariants::Variants::TimeV,
                AWS::UnionStressJSON::ScalarVariants::Unknown
               "other"
             end
    result.should eq "string=hi"
  end

  it "type-narrows in is_a?" do
    union : AWS::UnionStressJSON::ScalarVariants::Type = AWS::UnionStressJSON::ScalarVariants::Variants::IntV.new(7)
    if union.is_a?(AWS::UnionStressJSON::ScalarVariants::Variants::IntV)
      (union.value + 1).should eq 8
    else
      fail "expected IntV branch"
    end
  end

  it "preserves exhaustiveness for the 50-variant case" do
    # If this compiles, the case/in chain handled all 51 branches
    # (50 vXX + Unknown) without overflow / macro depth issues.
    union : AWS::UnionStressJSON::ManyVariants::Type = AWS::UnionStressJSON::ManyVariants::Variants::V25.new("mid")
    matched = case union
              in AWS::UnionStressJSON::ManyVariants::Variants::V25 then "matched 25"
              in AWS::UnionStressJSON::ManyVariants::Variants::V01,
                 AWS::UnionStressJSON::ManyVariants::Variants::V02,
                 AWS::UnionStressJSON::ManyVariants::Variants::V03,
                 AWS::UnionStressJSON::ManyVariants::Variants::V04,
                 AWS::UnionStressJSON::ManyVariants::Variants::V05,
                 AWS::UnionStressJSON::ManyVariants::Variants::V06,
                 AWS::UnionStressJSON::ManyVariants::Variants::V07,
                 AWS::UnionStressJSON::ManyVariants::Variants::V08,
                 AWS::UnionStressJSON::ManyVariants::Variants::V09,
                 AWS::UnionStressJSON::ManyVariants::Variants::V10,
                 AWS::UnionStressJSON::ManyVariants::Variants::V11,
                 AWS::UnionStressJSON::ManyVariants::Variants::V12,
                 AWS::UnionStressJSON::ManyVariants::Variants::V13,
                 AWS::UnionStressJSON::ManyVariants::Variants::V14,
                 AWS::UnionStressJSON::ManyVariants::Variants::V15,
                 AWS::UnionStressJSON::ManyVariants::Variants::V16,
                 AWS::UnionStressJSON::ManyVariants::Variants::V17,
                 AWS::UnionStressJSON::ManyVariants::Variants::V18,
                 AWS::UnionStressJSON::ManyVariants::Variants::V19,
                 AWS::UnionStressJSON::ManyVariants::Variants::V20,
                 AWS::UnionStressJSON::ManyVariants::Variants::V21,
                 AWS::UnionStressJSON::ManyVariants::Variants::V22,
                 AWS::UnionStressJSON::ManyVariants::Variants::V23,
                 AWS::UnionStressJSON::ManyVariants::Variants::V24,
                 AWS::UnionStressJSON::ManyVariants::Variants::V26,
                 AWS::UnionStressJSON::ManyVariants::Variants::V27,
                 AWS::UnionStressJSON::ManyVariants::Variants::V28,
                 AWS::UnionStressJSON::ManyVariants::Variants::V29,
                 AWS::UnionStressJSON::ManyVariants::Variants::V30,
                 AWS::UnionStressJSON::ManyVariants::Variants::V31,
                 AWS::UnionStressJSON::ManyVariants::Variants::V32,
                 AWS::UnionStressJSON::ManyVariants::Variants::V33,
                 AWS::UnionStressJSON::ManyVariants::Variants::V34,
                 AWS::UnionStressJSON::ManyVariants::Variants::V35,
                 AWS::UnionStressJSON::ManyVariants::Variants::V36,
                 AWS::UnionStressJSON::ManyVariants::Variants::V37,
                 AWS::UnionStressJSON::ManyVariants::Variants::V38,
                 AWS::UnionStressJSON::ManyVariants::Variants::V39,
                 AWS::UnionStressJSON::ManyVariants::Variants::V40,
                 AWS::UnionStressJSON::ManyVariants::Variants::V41,
                 AWS::UnionStressJSON::ManyVariants::Variants::V42,
                 AWS::UnionStressJSON::ManyVariants::Variants::V43,
                 AWS::UnionStressJSON::ManyVariants::Variants::V44,
                 AWS::UnionStressJSON::ManyVariants::Variants::V45,
                 AWS::UnionStressJSON::ManyVariants::Variants::V46,
                 AWS::UnionStressJSON::ManyVariants::Variants::V47,
                 AWS::UnionStressJSON::ManyVariants::Variants::V48,
                 AWS::UnionStressJSON::ManyVariants::Variants::V49,
                 AWS::UnionStressJSON::ManyVariants::Variants::V50,
                 AWS::UnionStressJSON::ManyVariants::Unknown
                "other"
              end
    matched.should eq "matched 25"
  end
end
