require "../../spec_helper"
require "../../../src/aws-sdk/core/checksums/crc32c"

describe AWS::Core::CRC32C do
  # Vectors from RFC 3720 §B.4 and the AWS Java SDK v2 test suite.
  it "matches RFC 3720 + AWS test vectors" do
    {
      ""          => 0x00000000_u32,
      "a"         => 0xC1D04330_u32,
      "abc"       => 0x364B3FB7_u32,
      "123456789" => 0xE3069283_u32,
    }.each do |input, expected|
      AWS::Core::CRC32C.checksum(input).should eq(expected)
    end
  end

  it "gives the digest as 4 big-endian bytes" do
    crc = AWS::Core::CRC32C.new
    crc.update("hello world")
    bytes = crc.final
    bytes.size.should eq(4)
    # Plain CRC32 of the same string is 0x0D4A1185.
    (bytes[0].to_u32 << 24 | bytes[1].to_u32 << 16 | bytes[2].to_u32 << 8 | bytes[3].to_u32).should eq(0xC99465AA_u32)
  end

  it "incrementally hashes across multiple update calls" do
    one_shot = AWS::Core::CRC32C.checksum("hello world")
    crc = AWS::Core::CRC32C.new
    crc.update("hello ")
    crc.update("world")
    state = crc.@state ^ 0xFFFFFFFF_u32
    state.should eq(one_shot)
  end

  it "resets to initial state" do
    crc = AWS::Core::CRC32C.new
    crc.update("abc")
    crc.reset
    crc.update("abc")
    state = crc.@state ^ 0xFFFFFFFF_u32
    state.should eq(0x364B3FB7_u32)
  end

  it "hashes binary input, 0xFF bytes included" do
    AWS::Core::CRC32C.checksum(Bytes[0xFF, 0xFF, 0xFF, 0xFF]).should eq(0xFFFFFFFF_u32)
  end
end
