require "../../spec_helper"

# `ShapeDSL::CborCoding` on hand-declared shapes, as the generator declares
# RPC v2 CBOR structures (keys from `ShapeField`, no `JSON::Serializable`).
module AWS::CborDSLSpec
  # A generated enum's wire contract: `to_s` is the wire value, `parse?`
  # reads one.
  enum Color
    Red
    Blue

    def to_s(io : ::IO) : ::Nil
      io << to_s
    end

    def to_s : ::String
      red? ? "red" : "blue"
    end

    def self.parse?(string : ::String)
      {"red" => Red, "blue" => Blue}[string]?
    end
  end

  class Inner
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member name : ::String, "name", required: true
    define_shape_methods
  end

  class Outer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member text : ::String, "text"
    member count : ::Int32, "count"
    member big : ::Int64, "big"
    member small : ::Int8, "small"
    member ratio : ::Float32, "ratio"
    member precise : ::Float64, "precise"
    member flag : ::Bool, "flag"
    member blob : ::Bytes, "blob"
    member at : ::Time, "at"
    member color : (::AWS::CborDSLSpec::Color | ::String), "color"
    member colors : ::Array((::AWS::CborDSLSpec::Color | ::String)), "colors"
    member sparse : ::Hash(::String, ::String?), "sparse"
    member dense : ::Hash(::String, ::Int32), "dense"
    member inner : ::AWS::CborDSLSpec::Inner, "inner"
    member inners : ::Array(::AWS::CborDSLSpec::Inner), "inners"
    member with_default : ::Int32, "withDefault", default: 7
    define_shape_methods
  end
end

private def roundtrip(value : AWS::CborDSLSpec::Outer) : AWS::CborDSLSpec::Outer
  AWS::CborDSLSpec::Outer.from_cbor(value.to_cbor)
end

describe AWS::Core::ShapeDSL::CborCoding do
  it "round-trips every member type" do
    original = AWS::CborDSLSpec::Outer.new(
      text: "hi", count: -5, big: 1_i64 << 40, small: -3_i8, ratio: 1.5_f32, precise: 0.1, flag: false,
      blob: Bytes[0, 255], at: Time.unix_ms(1_700_000_000_250), color: AWS::CborDSLSpec::Color::Blue,
      colors: [AWS::CborDSLSpec::Color::Red, "purple"] of (::AWS::CborDSLSpec::Color | ::String),
      sparse: {"a" => "x", "b" => nil} of String => String?, dense: {"n" => 1},
      inner: AWS::CborDSLSpec::Inner.new(name: "in"), inners: [AWS::CborDSLSpec::Inner.new(name: "a")],
      with_default: 9,
    )
    copy = roundtrip(original)
    copy.text.should eq("hi")
    copy.count.should eq(-5)
    copy.big.should eq(1_i64 << 40)
    copy.small.should eq(-3_i8)
    copy.ratio.should eq(1.5_f32)
    copy.precise.should eq(0.1)
    copy.flag.should be_false
    copy.blob.should eq(Bytes[0, 255])
    copy.at.should eq(Time.unix_ms(1_700_000_000_250))
    copy.color.should eq(AWS::CborDSLSpec::Color::Blue)
    copy.colors.should eq([AWS::CborDSLSpec::Color::Red, "purple"])
    copy.sparse.should eq({"a" => "x", "b" => nil})
    copy.dense.should eq({"n" => 1})
    copy.inner.not_nil!.name.should eq("in")
    copy.inners.not_nil!.map(&.name).should eq(["a"])
    copy.with_default.should eq(9)
  end

  it "leaves out null members and writes a definite-length map" do
    AWS::CborDSLSpec::Inner.new.to_cbor.hexstring.should eq("a0")
    AWS::CborDSLSpec::Inner.new(name: "x").to_cbor.hexstring.should eq("a1646e616d656178")
  end

  it "skips unknown keys and null values, and applies model defaults to absent members" do
    # {"unknown": [1, {"a": 2}], "count": null, "text": "t"}
    body = "a367756e6b6e6f776e8201a16161026563" + "6f756e74f6" + "6474657874" + "6174"
    decoded = AWS::CborDSLSpec::Outer.from_cbor(body.hexbytes)
    decoded.text.should eq("t")
    decoded.count.should be_nil
    decoded.with_default.should eq(7)
  end

  it "drops nulls from a dense collection" do
    # {"dense": {"a": 1, "b": null}}
    decoded = AWS::CborDSLSpec::Outer.from_cbor("a16564656e7365a2616101616 2f6".delete(' ').hexbytes)
    decoded.dense.should eq({"a" => 1})
  end

  it "reports an integer out of range for the member" do
    # {"small": 300}
    expect_raises(AWS::Core::CBOR::Error, /out of range for Int8/) do
      AWS::CborDSLSpec::Outer.from_cbor("a165736d616c6c19012c".hexbytes)
    end
  end
end
