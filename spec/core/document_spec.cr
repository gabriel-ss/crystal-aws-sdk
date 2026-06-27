require "../spec_helper"
require "../../src/aws-sdk/core/document"

# `AWS::Document` models Smithy `document` shapes, which must support
# arbitrary-precision numbers. `JSON::Any` raises outside Int64 range, so
# such numbers are kept as raw lexemes (`Document::Number`).

describe AWS::Document do
  describe "parsing" do
    it "parses the JSON scalar types" do
      AWS::Document.from_json("null").raw.should be_nil
      AWS::Document.from_json("true").raw.should be_true
      AWS::Document.from_json("42").raw.should eq(42_i64)
      AWS::Document.from_json("1.5").raw.should eq(1.5)
      AWS::Document.from_json(%("hi")).raw.should eq("hi")
    end

    it "parses arrays and objects recursively" do
      doc = AWS::Document.from_json(%({"list": [1, {"k": "v"}]}))
      doc["list"][0].should eq(1)
      doc["list"][1]["k"].should eq("v")
    end

    it "parses integers beyond Int64 range as lexeme Numbers" do
      doc = AWS::Document.from_json(%({"n": 123456789012345678901234567890}))
      number = doc["n"].raw.as(AWS::Document::Number)
      number.raw.should eq("123456789012345678901234567890")
    end

    it "parses high-precision decimals as lexeme Numbers" do
      doc = AWS::Document.from_json(%(0.12345678901234567890123456789))
      doc.raw.as(AWS::Document::Number).raw.should eq("0.12345678901234567890123456789")
    end

    it "keeps cleanly round-tripping numbers as native Int64/Float64" do
      AWS::Document.from_json("9223372036854775807").raw.should eq(Int64::MAX)
      AWS::Document.from_json("0.7").raw.should eq(0.7)
    end

    it "preserves formatting-variant lexemes like 1e3" do
      # `1000.0` is not provably the same lexeme, so `1e3` is kept.
      doc = AWS::Document.from_json("1e3")
      doc.raw.should be_a(AWS::Document::Number)
      doc.as_f.should eq(1000.0)
    end

    it "parses lexemes beyond Float64 range instead of raising" do
      # `String#to_f` raises on overflow; the lexeme must be kept instead.
      AWS::Document.from_json("1e999").raw_number.should eq("1e999")
      AWS::Document.from_json("-1e999").raw_number.should eq("-1e999")
      AWS::Document.from_json("1e-999").raw_number.should eq("1e-999")
      AWS::Document.from_json(%({"n": 2.5e308}))["n"].raw_number.should eq("2.5e308")
    end
  end

  describe "serialization" do
    it "round-trips arbitrary-precision numbers byte-faithfully" do
      json = %({"big":123456789012345678901234567890,"small":1,"precise":0.10000000000000000000001})
      AWS::Document.from_json(json).to_json.should eq(json)
    end

    it "serializes native variants through stdlib" do
      AWS::Document.from({"a" => [1, true, nil, "s"]}).to_json
        .should eq(%({"a":[1,true,null,"s"]}))
    end
  end

  describe ".from deep conversion" do
    it "converts nested Crystal literals without per-node wrapping" do
      doc = AWS::Document.from({
        "temperature" => 0.7,
        "stop"        => ["a", "b"],
        "nested"      => {"k" => 1},
      })
      doc["temperature"].should eq(0.7)
      doc["stop"].as_a.map(&.as_s).should eq(["a", "b"])
      doc["nested"]["k"].should eq(1)
    end

    it "converts named tuples and symbols" do
      doc = AWS::Document.from({mode: :fast, count: 2})
      doc["mode"].should eq("fast")
      doc["count"].should eq(2)
    end

    it "converts from JSON::Any and back" do
      any = JSON.parse(%({"k": [1, "s"]}))
      doc = AWS::Document.from(any)
      doc["k"][0].should eq(1)
      doc.to_any.should eq(any)
    end
  end

  describe "#to_any" do
    it "converts Int64-range lexeme Numbers losslessly" do
      doc = AWS::Document.new(AWS::Document::Number.new("42"))
      doc.to_any.should eq(JSON::Any.new(42_i64))
    end

    it "converts float lexemes whose Float64 conversion round-trips" do
      # Exponent styles other encoders emit (Go above 1e21, Python's
      # zero-padded exponents).
      AWS::Document.from_json("1e3").to_any.should eq(JSON::Any.new(1000.0))
      AWS::Document.from_json("1E+3").to_any.should eq(JSON::Any.new(1000.0))
      AWS::Document.from_json("1.2e-07").to_any.should eq(JSON::Any.new(1.2e-7))
      AWS::Document.from_json("1e21").to_any.should eq(JSON::Any.new(1e21))
    end

    it "keeps the wire's float typing and negative zero's sign" do
      # A float-spelled integer stays Float64 and `-0.0` keeps its sign.
      number = AWS::Document::Number.new("1e3")
      number.machine_value.should be_a(Float64)
      neg_zero = AWS::Document::Number.new("-0.0")
      value = neg_zero.machine_value.as(Float64)
      (1.0 / value).should eq(-Float64::INFINITY)
      AWS::Document.new(neg_zero).to_any.to_json.should eq("-0.0")
    end

    it "raises on lexemes with no lossless JSON::Any representation" do
      expect_raises(ArgumentError, /lossless/) do
        AWS::Document.from_json("123456789012345678901234567890").to_any
      end
      expect_raises(ArgumentError, /lossless/) do
        AWS::Document.from_json("0.10000000000000000000001").to_any
      end
      expect_raises(ArgumentError, /lossless/) do
        AWS::Document.from_json("1e999").to_any
      end
    end
  end

  describe "accessors" do
    it "mirrors JSON::Any's as_* surface" do
      AWS::Document.new("s").as_s.should eq("s")
      AWS::Document.new(1).as_i.should eq(1)
      AWS::Document.new(1).as_i64.should eq(1_i64)
      AWS::Document.new(1.5).as_f.should eq(1.5)
      AWS::Document.new(true).as_bool.should be_true
      AWS::Document.new(nil).as_nil.should be_nil
      AWS::Document.new("s").as_i?.should be_nil
      AWS::Document.from([1]).as_a.size.should eq(1)
      AWS::Document.from({"k" => 1}).as_h.keys.should eq(["k"])
    end

    it "digs through nested structures" do
      doc = AWS::Document.from({"a" => [{"b" => 7}]})
      doc.dig("a", 0, "b").should eq(7)
      doc.dig?("a", 9, "b").should be_nil
    end

    it "raises with a numeric diagnostic when a lexeme Number overflows as_i64" do
      doc = AWS::Document.from_json("123456789012345678901234567890")
      doc.as_i64?.should be_nil
      expect_raises(ArgumentError) { doc.as_i64 }
    end

    it "exposes the lossless lexeme via raw_number" do
      AWS::Document.from_json("123456789012345678901234567890")
        .raw_number.should eq("123456789012345678901234567890")
      AWS::Document.new(42).raw_number.should eq("42")
      AWS::Document.new("s").raw_number.should be_nil
    end

    it "parses a lexeme Number to the nearest Float64 on as_f" do
      AWS::Document.from_json("123456789012345678901234567890")
        .as_f.should eq(1.2345678901234568e+29)
    end
  end

  describe "equality" do
    it "compares against raw values from either operand side" do
      doc = AWS::Document.from({"k" => [1, "s"]})
      (doc["k"][0] == 1).should be_true
      (1 == doc["k"][0]).should be_true
      ([1, "s"] == doc["k"]).should be_true
      ({"k" => [1, "s"]} == doc).should be_true
    end

    it "case-matches through the raw value" do
      matched = case AWS::Document.new("hello")
                when /ell/ then true
                else            false
                end
      matched.should be_true
    end

    it "compares lexeme Numbers numerically at arbitrary precision" do
      (AWS::Document::Number.new("1.0") == AWS::Document::Number.new("1.00")).should be_true
      (AWS::Document::Number.new("1e3") == AWS::Document::Number.new("1000.0")).should be_true
      # Values that differ beyond Float64 precision stay distinct.
      a = AWS::Document::Number.new("0.10000000000000000000001")
      b = AWS::Document::Number.new("0.10000000000000000000002")
      (a == b).should be_false
      (a == AWS::Document::Number.new("0.10000000000000000000001")).should be_true
    end

    it "compares lexeme Numbers against machine numbers only on faithful conversion" do
      (AWS::Document::Number.new("1000") == 1000).should be_true
      (AWS::Document::Number.new("1e3") == 1000.0).should be_true
      (AWS::Document::Number.new("123456789012345678901234567890") == 1).should be_false
      # `to_f64` rounds this onto 0.1, but it is a different number.
      (AWS::Document::Number.new("0.10000000000000000000001") == 0.1).should be_false
    end

    it "classifies integers spelling-insensitively up to Int64 range" do
      # Above 2^53 the float spelling fails the round-trip check, so the
      # integer check must classify it, or equal values hash differently.
      a = AWS::Document.from_json("9223372036854775807")
      b = AWS::Document.from_json("9223372036854775807.0")
      (a == b).should be_true
      a.hash.should eq(b.hash)
      (b == Int64::MAX).should be_true

      set = Set(AWS::Document).new
      70.times { |i| set << AWS::Document.new(i.to_i64) }
      set << a
      set.includes?(b).should be_true

      # Int64::MIN: magnitude exceeds Int64::MAX yet must parse.
      min_int = AWS::Document.from_json("-9223372036854775808")
      min_float = AWS::Document.from_json("-9223372036854775808.0")
      min_exp = AWS::Document.from_json("-9.223372036854775808e18")
      (min_float == Int64::MIN).should be_true
      (min_exp == Int64::MIN).should be_true
      min_int.hash.should eq(min_float.hash)
      min_int.hash.should eq(min_exp.hash)
    end

    it "classifies just-above-Int64-range integers consistently across spellings" do
      # Overflows `to_i64?`; every spelling must classify alike and hash
      # equal.
      a = AWS::Document.from_json("9999999999999999999")
      b = AWS::Document.from_json("9999999999999999999.0")
      c = AWS::Document.from_json("9.999999999999999999e18")
      (a == b).should be_true
      (a == c).should be_true
      a.hash.should eq(b.hash)
      a.hash.should eq(c.hash)
      (a == Int64::MAX).should be_false
      a.raw_number.should eq("9999999999999999999")
    end

    it "compares symmetrically from the machine-number side" do
      (1000 == AWS::Document::Number.new("1000")).should be_true
      (1000.0 == AWS::Document::Number.new("1e3")).should be_true
      # Nested: Hash#== compares in either direction per entry.
      parsed = AWS::Document.from_json(%({"a":1e3}))
      built = AWS::Document.from({"a" => 1000.0})
      (parsed == built).should be_true
      (built == parsed).should be_true
    end

    it "compares a Number against a Document" do
      (AWS::Document::Number.new("5") == AWS::Document.new(5_i64)).should be_true
      (AWS::Document::Number.new("5") == AWS::Document.new("5")).should be_false
    end

    it "hashes consistently with equality" do
      # Equal values must hash equal, or Set/Hash membership changes with
      # collection size (small hashes are linear-scanned).
      lexeme = AWS::Document.from_json("1e3")
      native = AWS::Document.new(1000.0)
      as_int = AWS::Document.new(1000_i64)
      lexeme.hash.should eq(native.hash)
      lexeme.hash.should eq(as_int.hash)
      set = Set(AWS::Document).new
      18.times { |i| set << AWS::Document.new(i.to_i64 + 10_000) }
      set << lexeme
      set.includes?(native).should be_true

      variant_a = AWS::Document::Number.new("1.0")
      variant_b = AWS::Document::Number.new("1.00")
      variant_a.hash.should eq(variant_b.hash)
    end
  end

  describe "Number construction" do
    it "rejects lexemes that are not valid JSON numbers" do
      # The canonicalizer assumes valid JSON number lexemes, so the public
      # constructor rejects anything else.
      ["", ".", "-", "+5", "05", "abc", "1e2e3", "1.2.3", "NaN",
       "Infinity", " 5", "5 ", "1."].each do |garbage|
        expect_raises(ArgumentError, /Invalid JSON number/) do
          AWS::Document::Number.new(garbage)
        end
      end
    end

    it "accepts every wire-producible lexeme, including beyond-range ones" do
      ["0", "-0", "-0.0", "1E3", "1e+3", "0.0e5", "1e999",
       "123456789012345678901234567890"].each do |lexeme|
        AWS::Document::Number.new(lexeme).raw.should eq(lexeme)
      end
    end
  end

  describe "inspect" do
    it "wraps only the outermost node" do
      AWS::Document.from({"k" => 1}).inspect
        .should eq(%(AWS::Document({"k" => 1})))
    end
  end
end
