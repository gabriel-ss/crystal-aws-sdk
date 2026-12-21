require "../../spec_helper"
require "../../../src/aws-sdk/core/codecs/cbor"

# Vectors from RFC 8949 Appendix A.

private def hex(s : String) : Bytes
  s.hexbytes
end

private def encode(& : AWS::Core::CBOR::Encoder ->) : String
  io = IO::Memory.new
  yield AWS::Core::CBOR::Encoder.new(io)
  io.to_slice.hexstring
end

private def decode(s : String) : AWS::Core::CBOR::Any
  decoder = AWS::Core::CBOR::Decoder.new(hex(s))
  value = decoder.read_any
  decoder.eof?.should be_true
  value
end

describe AWS::Core::CBOR do
  describe "encoding" do
    it "writes integers in their smallest form" do
      {0 => "00", 1 => "01", 23 => "17", 24 => "1818", 100 => "1864", 1000 => "1903e8",
       1000000 => "1a000f4240", 1000000000000_i64 => "1b000000e8d4a51000",
       -1 => "20", -100 => "3863", -1000 => "3903e7"}.each do |value, expected|
        encode(&.write(value)).should eq(expected)
      end
      encode(&.write(Int64::MIN)).should eq("3b7fffffffffffffff")
    end

    it "writes floats at the member's width" do
      encode(&.write(1.1)).should eq("fb3ff199999999999a")
      encode(&.write(100000.0_f32)).should eq("fa47c35000")
      encode(&.write(Float64::INFINITY)).should eq("fb7ff0000000000000")
    end

    it "writes simple values, strings and byte strings" do
      encode(&.write(false)).should eq("f4")
      encode(&.write(true)).should eq("f5")
      encode(&.write_null).should eq("f6")
      encode(&.write("")).should eq("60")
      encode(&.write("IETF")).should eq("6449455446")
      encode(&.write("ü")).should eq("62c3bc")
      encode(&.write(Bytes[1, 2, 3, 4])).should eq("4401020304")
    end

    it "writes containers with definite lengths" do
      encode { |e| e.write_array_start(3); e.write(1); e.write(2); e.write(3) }.should eq("83010203")
      encode { |e| e.write_map_start(2); e.write("a"); e.write(1); e.write("b"); e.write_array_start(2); e.write(2); e.write(3) }
        .should eq("a26161016162820203")
    end

    it "writes timestamps as tag 1 epoch seconds" do
      encode(&.write(Time.unix(1363896240))).should eq("c11a514b67b0")
      encode(&.write(Time.unix_ms(1363896240500))).should eq("c1fb41d452d9ec200000")
    end
  end

  describe "decoding" do
    it "reads integers" do
      decode("1b000000e8d4a51000").should eq(1000000000000_i64)
      decode("3903e7").should eq(-1000_i64)
      decode("1bffffffffffffffff").should eq(UInt64::MAX)
    end

    it "reads floats of every width, including half precision" do
      {"f90000" => 0.0, "f93c00" => 1.0, "f93e00" => 1.5, "f97bff" => 65504.0,
       "f90001" => 5.960464477539063e-08, "f90400" => 0.00006103515625, "f9c400" => -4.0,
       "fa47c35000" => 100000.0, "fb3ff199999999999a" => 1.1,
       "f97c00" => Float64::INFINITY, "f9fc00" => -Float64::INFINITY}.each do |bytes, expected|
        decode(bytes).should eq(expected)
      end
      decode("f97e00").as(Float64).nan?.should be_true
      AWS::Core::CBOR::Decoder.new(hex("f98000")).read_float.sign_bit.should eq(-1)
    end

    it "reads null and undefined as nil" do
      decode("f6").should be_nil
      decode("f7").should be_nil
    end

    it "reads definite and indefinite strings and byte strings" do
      decode("6449455446").should eq("IETF")
      decode("7f657374726561646d696e67ff").should eq("streaming")
      decode("5f42010243030405ff").should eq(Bytes[1, 2, 3, 4, 5])
    end

    it "reads definite and indefinite containers" do
      decode("8301820203820405").should eq([1_i64, [2_i64, 3_i64], [4_i64, 5_i64]])
      decode("9f018202039f0405ffff").should eq([1_i64, [2_i64, 3_i64], [4_i64, 5_i64]])
      decode("bf61610161629f0203ffff").should eq({"a" => 1_i64, "b" => [2_i64, 3_i64]})
      decode("9fff").should eq([] of AWS::Core::CBOR::Any)
    end

    it "reads tag 1 timestamps given as integers or floats" do
      decode("c11a514b67b0").should eq(Time.unix(1363896240))
      decode("c1fb41d452d9ec200000").should eq(Time.unix_ms(1363896240500))
      AWS::Core::CBOR::Decoder.new(hex("c1f97c00")).tap do |d|
        expect_raises(AWS::Core::CBOR::Error, /isn't finite/) { d.read_time }
      end
    end

    it "skips an item it doesn't need" do
      decoder = AWS::Core::CBOR::Decoder.new(hex("82bf61610161629f0203ffff07"))
      decoder.read_array { decoder.null? || decoder.skip }
      decoder.eof?.should be_true
    end

    it "rejects truncated or mistyped input" do
      expect_raises(AWS::Core::CBOR::Error, /past the end/) { decode("6449") }
      expect_raises(AWS::Core::CBOR::Error, /end of body/) { decode("82") }
      expect_raises(AWS::Core::CBOR::Error, /expected a text string/) do
        AWS::Core::CBOR::Decoder.new(hex("01")).read_string
      end
      expect_raises(AWS::Core::CBOR::Error, /out of range/) do
        AWS::Core::CBOR::Decoder.new(hex("1bffffffffffffffff")).read_int
      end
    end

    it "round-trips what it encodes" do
      io = IO::Memory.new
      encoder = AWS::Core::CBOR::Encoder.new(io)
      encoder.write_map_start(3)
      encoder.write("n"); encoder.write(-7)
      encoder.write("s"); encoder.write("text")
      encoder.write("t"); encoder.write(Time.unix_ms(1_700_000_000_123))
      AWS::Core::CBOR::Decoder.new(io.to_slice).read_any
        .should eq({"n" => -7_i64, "s" => "text", "t" => Time.unix_ms(1_700_000_000_123)})
    end
  end
end
