require "../../spec_helper"
require "../../../src/aws-sdk/core/checksums/crc64nvme"
require "../../../src/aws-sdk/core/checksums/algorithm"

describe AWS::Core::CRC64NVME do
  # Vectors from NVMe Base Specification 2.0 §5.2.1.4.7 and the AWS Common
  # Runtime test suite; "123456789" is the Rocksoft check value.
  it "matches NVMe spec + AWS test vectors" do
    {
      ""          => 0x0000000000000000_u64,
      "123456789" => 0xAE8B14860A799888_u64,
    }.each do |input, expected|
      AWS::Core::CRC64NVME.checksum(input).should eq(expected)
    end
  end

  it "produces 8 big-endian bytes from #final (matches wire convention)" do
    # 0xAE8B14860A799888.
    crc = AWS::Core::CRC64NVME.new
    crc.update("123456789")
    crc.final.should eq(Bytes[0xAE_u8, 0x8B, 0x14, 0x86, 0x0A, 0x79, 0x98, 0x88])
  end

  it "matches the same value across the streaming + one-shot APIs" do
    one_shot_bytes = begin
      crc = AWS::Core::CRC64NVME.new
      crc.update("the quick brown fox jumps over the lazy dog")
      crc.final
    end
    streamed_bytes = begin
      crc = AWS::Core::CRC64NVME.new
      "the quick brown fox jumps over the lazy dog".each_char do |c|
        crc.update(Bytes[c.ord.to_u8])
      end
      crc.final
    end
    streamed_bytes.should eq(one_shot_bytes)
  end

  it "is listed first in PREFERENCE_ORDER (S3's default since mid-2024)" do
    AWS::Core::ChecksumAlgorithm::PREFERENCE_ORDER.first.should eq("CRC64NVME")
  end
end
