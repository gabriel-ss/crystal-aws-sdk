require "../../spec_helper"
require "../../../src/aws-sdk/core/converters/json"

# `date-time` emits milliseconds when the Time has sub-second precision, as
# boto3 does.

describe AWS::JSON::DateTimeStringConverter do
  it "emits sub-second precision when the Time carries nanoseconds" do
    t = Time.utc(2026, 6, 19, 12, 30, 45, nanosecond: 123_000_000)
    out = String.build do |io|
      builder = ::JSON::Builder.new(io)
      builder.document { AWS::JSON::DateTimeStringConverter.to_json(t, builder) }
    end
    out.should eq(%("2026-06-19T12:30:45.123Z"))
  end

  it "emits plain seconds when the Time has none" do
    t = Time.utc(2026, 6, 19, 12, 30, 45)
    out = String.build do |io|
      builder = ::JSON::Builder.new(io)
      builder.document { AWS::JSON::DateTimeStringConverter.to_json(t, builder) }
    end
    out.should eq(%("2026-06-19T12:30:45Z"))
  end
end

# Fractional epoch-seconds timestamps round to the nearest millisecond when
# parsed (`1081542863.205 * 1000` is `...204.9999`, which truncation would
# make one ms early), as smithy-go and smithy-typescript do. Smithy mandates
# truncation only when serializing.
describe "epoch-seconds parsing rounds to nearest ms" do
  it "EpochSecondsConverter.from_json rounds fractional inputs" do
    pull = JSON::PullParser.new("1081542863.205")
    parsed = AWS::JSON::EpochSecondsConverter.from_json(pull)
    parsed.to_unix_ms.should eq(1081542863205)
  end

  it "DateTimeStringConverter.from_json rounds float input" do
    pull = JSON::PullParser.new("1081542863.205")
    parsed = AWS::JSON::DateTimeStringConverter.from_json(pull)
    parsed.to_unix_ms.should eq(1081542863205)
  end

  it "HttpDateStringConverter.from_json rounds float input" do
    pull = JSON::PullParser.new("1081542863.205")
    parsed = AWS::JSON::HttpDateStringConverter.from_json(pull)
    parsed.to_unix_ms.should eq(1081542863205)
  end
end

# `Float64Converter` and `Float32Converter` come from one
# `def_float_converter` macro, so both are tested.

describe AWS::JSON::Float64Converter do
  describe ".from_json" do
    it "reads numeric Float64 literals" do
      AWS::JSON::Float64Converter.from_json(::JSON::PullParser.new("1.5")).should eq(1.5_f64)
    end

    it "reads the canonical NaN string" do
      AWS::JSON::Float64Converter.from_json(::JSON::PullParser.new(%("NaN"))).nan?.should be_true
    end

    it "reads the canonical Infinity string" do
      AWS::JSON::Float64Converter.from_json(::JSON::PullParser.new(%("Infinity"))).should eq(Float64::INFINITY)
    end

    it "reads the canonical -Infinity string" do
      AWS::JSON::Float64Converter.from_json(::JSON::PullParser.new(%("-Infinity"))).should eq(-Float64::INFINITY)
    end

    it "reads a numeric string via Float64#to_f64 fallback" do
      # AWS sometimes sends numbers as JSON strings; anything but the three named
      # specials goes through `to_f64`.
      AWS::JSON::Float64Converter.from_json(::JSON::PullParser.new(%("3.14"))).should eq(3.14_f64)
    end
  end

  describe ".to_json" do
    it "writes finite Float64 as JSON number" do
      out = String.build { |io| ::JSON.build(io) { |json| AWS::JSON::Float64Converter.to_json(2.5_f64, json) } }
      out.should eq("2.5")
    end

    it "writes NaN as the canonical string" do
      out = String.build { |io| ::JSON.build(io) { |json| AWS::JSON::Float64Converter.to_json(Float64::NAN, json) } }
      out.should eq(%("NaN"))
    end

    it "writes +Infinity and -Infinity as their canonical strings" do
      out_pos = String.build { |io| ::JSON.build(io) { |json| AWS::JSON::Float64Converter.to_json(Float64::INFINITY, json) } }
      out_pos.should eq(%("Infinity"))
      out_neg = String.build { |io| ::JSON.build(io) { |json| AWS::JSON::Float64Converter.to_json(-Float64::INFINITY, json) } }
      out_neg.should eq(%("-Infinity"))
    end

    it "writes nil as JSON null (nilable overload)" do
      # `JSON::Serializable` passes nil properties here.
      out = String.build { |io| ::JSON.build(io) { |json| AWS::JSON::Float64Converter.to_json(nil, json) } }
      out.should eq("null")
    end
  end
end

# The same scenarios for Float32.
describe AWS::JSON::Float32Converter do
  describe ".from_json" do
    it "reads numeric Float32 literals" do
      AWS::JSON::Float32Converter.from_json(::JSON::PullParser.new("1.5")).should eq(1.5_f32)
    end

    it "reads the canonical NaN string" do
      AWS::JSON::Float32Converter.from_json(::JSON::PullParser.new(%("NaN"))).nan?.should be_true
    end

    it "reads the canonical Infinity string" do
      AWS::JSON::Float32Converter.from_json(::JSON::PullParser.new(%("Infinity"))).should eq(Float32::INFINITY)
    end

    it "reads the canonical -Infinity string" do
      AWS::JSON::Float32Converter.from_json(::JSON::PullParser.new(%("-Infinity"))).should eq(-Float32::INFINITY)
    end

    it "reads a numeric string via Float32#to_f32 fallback" do
      AWS::JSON::Float32Converter.from_json(::JSON::PullParser.new(%("3.5"))).should eq(3.5_f32)
    end
  end

  describe ".to_json" do
    it "writes finite Float32 as JSON number" do
      out = String.build { |io| ::JSON.build(io) { |json| AWS::JSON::Float32Converter.to_json(2.5_f32, json) } }
      out.should eq("2.5")
    end

    it "writes NaN as the canonical string" do
      out = String.build { |io| ::JSON.build(io) { |json| AWS::JSON::Float32Converter.to_json(Float32::NAN, json) } }
      out.should eq(%("NaN"))
    end

    it "writes +Infinity and -Infinity as their canonical strings" do
      out_pos = String.build { |io| ::JSON.build(io) { |json| AWS::JSON::Float32Converter.to_json(Float32::INFINITY, json) } }
      out_pos.should eq(%("Infinity"))
      out_neg = String.build { |io| ::JSON.build(io) { |json| AWS::JSON::Float32Converter.to_json(-Float32::INFINITY, json) } }
      out_neg.should eq(%("-Infinity"))
    end

    it "writes nil as JSON null (nilable overload)" do
      out = String.build { |io| ::JSON.build(io) { |json| AWS::JSON::Float32Converter.to_json(nil, json) } }
      out.should eq("null")
    end
  end
end

# Stands in for a generated enum (`parse?`, `to_s`) and its converter.
private enum Color
  Red
  Blue

  def to_s : ::String
    case self
    in Color::Red  then "RED"
    in Color::Blue then "BLUE"
    end
  end

  def self.parse?(s : ::String) : Color?
    case s
    when "RED"  then Color::Red
    when "BLUE" then Color::Blue
    end
  end
end

private module ColorConverter
  def self.from_json(pull : ::JSON::PullParser)
    s = pull.read_string
    Color.parse?(s) || s
  end

  def self.to_json(value : Color | ::String, json : ::JSON::Builder)
    json.string(value.is_a?(Color) ? value.to_s : value)
  end
end

describe AWS::JSON::NilableConverter do
  it "reads JSON null as nil" do
    AWS::JSON::NilableConverter(AWS::JSON::Float64Converter).from_json(::JSON::PullParser.new("null")).should be_nil
  end

  it "delegates non-null to the inner converter" do
    AWS::JSON::NilableConverter(AWS::JSON::Float64Converter).from_json(::JSON::PullParser.new("1.5")).should eq(1.5)
  end

  it "writes nil as JSON null" do
    out = String.build { |io| ::JSON.build(io) { |json| AWS::JSON::NilableConverter(AWS::JSON::Float64Converter).to_json(nil, json) } }
    out.should eq("null")
  end

  it "delegates non-nil writes to the inner converter" do
    out = String.build { |io| ::JSON.build(io) { |json| AWS::JSON::NilableConverter(AWS::JSON::Float64Converter).to_json(1.5_f64, json) } }
    out.should eq("1.5")
  end

  it "handles the special-value Float64 path through the inner converter" do
    out = String.build { |io| ::JSON.build(io) { |json| AWS::JSON::NilableConverter(AWS::JSON::Float64Converter).to_json(Float64::NAN, json) } }
    out.should eq(%("NaN"))
  end
end

describe AWS::JSON::EnumKeyedHashConverter do
  it "round-trips a Hash<Color|String, String> with all known keys" do
    body = %({"RED": "ok", "BLUE": "fine"})
    h = AWS::JSON::EnumKeyedHashConverter(Color, AWS::JSON::IdentityConverter(::String)).from_json(::JSON::PullParser.new(body))
    h[Color::Red].should eq("ok")
    h[Color::Blue].should eq("fine")
  end

  it "falls back to the raw string for unknown enum keys" do
    # Smithy enums are open: unknown values survive as raw strings.
    body = %({"VIOLET": "novel"})
    h = AWS::JSON::EnumKeyedHashConverter(Color, AWS::JSON::IdentityConverter(::String)).from_json(::JSON::PullParser.new(body))
    h["VIOLET"].should eq("novel")
  end

  it "writes known keys via the enum's to_s" do
    h = ::Hash(::Union(Color, ::String), ::String).new
    h[Color::Red] = "ok"
    out = String.build { |io| ::JSON.build(io) { |json| AWS::JSON::EnumKeyedHashConverter(Color, AWS::JSON::IdentityConverter(::String)).to_json(h, json) } }
    out.should eq(%({"RED":"ok"}))
  end

  it "writes unknown keys as the raw string the caller stored" do
    h = ::Hash(::Union(Color, ::String), ::String).new
    h["VIOLET"] = "novel"
    out = String.build { |io| ::JSON.build(io) { |json| AWS::JSON::EnumKeyedHashConverter(Color, AWS::JSON::IdentityConverter(::String)).to_json(h, json) } }
    out.should eq(%({"VIOLET":"novel"}))
  end

  it "composes with a value-side converter (Hash<EnumK, EnumV>)" do
    # Both sides open enums, as in Glue's `Hash<EnumKey, EnumVal>` properties.
    body = %({"RED": "BLUE", "VIOLET": "INDIGO"})
    h = AWS::JSON::EnumKeyedHashConverter(Color, ColorConverter).from_json(::JSON::PullParser.new(body))
    h[Color::Red].should eq(Color::Blue)
    h["VIOLET"].should eq("INDIGO")
  end
end
