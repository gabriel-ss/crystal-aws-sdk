require "../../spec_helper"
require "../../../src/aws-sdk/core/checksums/algorithm"

describe AWS::Core::ChecksumAlgorithm do
  describe "compute" do
    it "produces the base64 digest for every supported algorithm" do
      # Covers dispatch through `ChecksumAlgorithm.compute`; crc64nvme_spec.cr has
      # the algorithm vectors.
      {
        "CRC64NVME" => "jSnVw/bqjr4=",
        "CRC32C"    => "yZRlqg==",
        "CRC32"     => "DUoRhQ==",
        "SHA1"      => "Kq5sNclPz7QV2+lfQIuc6R7oRu0=",
        "SHA256"    => "uU0nuZNNPgilLlLX2n2r+sSE7+N6U4DukIj3rOLvzek=",
        # Response-checksum lists can include MD5 and SHA512, so they need a digest.
        "MD5"    => "XrY7u+Ae7tCTyyK7j1rNww==",
        "SHA512" => "MJ7MSJwS1utMxA9QyQLytNDtd+5RGnx6m808qG1M2G+YndNbxf9JlnDaNCVbRbDP2DDoH2Bdz33FVC6TrpzXbw==",
      }.each do |algorithm, expected|
        AWS::Core::ChecksumAlgorithm.compute(algorithm, "hello world").should eq(expected)
      end
    end

    it "is case-insensitive on the algorithm name" do
      AWS::Core::ChecksumAlgorithm.compute("sha256", "hello world").should eq(
        AWS::Core::ChecksumAlgorithm.compute("SHA256", "hello world"))
    end

    it "raises UnsupportedChecksumAlgorithmError on an unknown algorithm" do
      # A typed `AWS::Error` carrying the rejected name, not `ArgumentError`.
      err = expect_raises(AWS::UnsupportedChecksumAlgorithmError, /unsupported checksum algorithm/) do
        AWS::Core::ChecksumAlgorithm.compute("BLAKE2", "hello")
      end
      err.algorithm.should eq("BLAKE2")
      err.is_a?(AWS::Error).should be_true
    end
  end

  describe "header_name" do
    it "maps to lowercased x-amz-checksum-<algo>" do
      AWS::Core::ChecksumAlgorithm.header_name("CRC32C").should eq("x-amz-checksum-crc32c")
      AWS::Core::ChecksumAlgorithm.header_name("SHA256").should eq("x-amz-checksum-sha256")
    end
  end

  describe "base64_digest_size" do
    it "predicts the exact width of the encoded digest for every supported algorithm" do
      # The aws-chunked Content-Length includes the trailer line, so the digest's
      # base64 width must be known before hashing.
      AWS::Core::ChecksumAlgorithm::PREFERENCE_ORDER.each do |algorithm|
        predicted = AWS::Core::ChecksumAlgorithm.base64_digest_size(algorithm)
        actual = AWS::Core::ChecksumAlgorithm.compute(algorithm, "any payload").bytesize
        predicted.should eq(actual)
      end
    end
  end

  describe "select_from_response" do
    it "picks the highest-preference algorithm present in BOTH headers and allowed" do
      headers = HTTP::Headers{
        "x-amz-checksum-sha256" => "abc",
        "x-amz-checksum-crc32c" => "xyz",
      }
      result = AWS::Core::ChecksumAlgorithm.select_from_response(headers, %w[SHA256 CRC32C])
      result.should eq({"CRC32C", "xyz"})
    end

    it "honors the operation's allowed list — skips an algorithm the model doesn't declare" do
      # The op declares only CRC32.
      headers = HTTP::Headers{"x-amz-checksum-sha256" => "abc"}
      result = AWS::Core::ChecksumAlgorithm.select_from_response(headers, %w[CRC32])
      result.should be_nil
    end

    it "returns nil when no x-amz-checksum-* header is present" do
      headers = HTTP::Headers{"content-type" => "application/json"}
      AWS::Core::ChecksumAlgorithm.select_from_response(headers, %w[CRC32C SHA256]).should be_nil
    end

    it "skips a composite (multipart) checksum value" do
      # `AAAA-2`: a multipart hash-of-hashes.
      headers = HTTP::Headers{"x-amz-checksum-crc32c" => "AAAA-2"}
      AWS::Core::ChecksumAlgorithm.select_from_response(headers, %w[CRC32C]).should be_nil
    end

    it "does not treat a trailing base64 hyphen as composite" do
      # Only a numeric suffix marks a composite.
      headers = HTTP::Headers{"x-amz-checksum-crc32c" => "AAAA-foo"}
      AWS::Core::ChecksumAlgorithm.select_from_response(headers, %w[CRC32C]).should_not be_nil
    end
  end

  describe "validate!" do
    it "returns nil on a match" do
      expected = AWS::Core::ChecksumAlgorithm.compute("SHA256", "hello world")
      AWS::Core::ChecksumAlgorithm.validate!("SHA256", expected, "hello world").should be_nil
    end

    it "raises ChecksumMismatchError on a mismatch" do
      expect_raises(AWS::ChecksumMismatchError, /SHA256/) do
        AWS::Core::ChecksumAlgorithm.validate!("SHA256", "definitely-wrong", "hello world")
      end
    end
  end
end
