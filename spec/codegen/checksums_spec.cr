require "../spec_helper"
require "../../src/aws-sdk/s3"
require "../../src/aws-sdk/s3control"

# S3's model lists XXHASH64 / XXHASH3 / XXHASH128, which
# `AWS::Core::ChecksumAlgorithm.compute` can't produce, so codegen omits
# those constants. Inputs are still `Enum | String`, so a raw XXHASH name
# type-checks and is rejected by the checksum middleware.

describe "S3::ChecksumAlgorithm enum omits unsupported values" do
  %w[XXHASH64 XXHASH3 XXHASH128].each do |algo|
    it "does not expose #{algo}" do
      AWS::S3::ChecksumAlgorithm.parse?(algo).should be_nil
    end
  end

  it "still exposes every algorithm the runtime CAN compute" do
    %w[CRC32 CRC32C SHA1 SHA256 CRC64NVME SHA512 MD5].each do |algo|
      AWS::S3::ChecksumAlgorithm.parse?(algo).should_not be_nil
    end
  end
end

# XXHASH constants are hidden only on enums bound as an operation's
# `@httpChecksum requestAlgorithmMember`, i.e. algorithms the SDK must
# compute itself. Elsewhere (server-side selectors, outputs) they stay.

describe "checksum-algorithm enum XXHASH filter scope" do
  it "keeps XXHASH constants on S3Control ComputeObjectChecksumAlgorithm (server-side selector)" do
    # S3 computes this one server-side.
    AWS::S3Control::ComputeObjectChecksumAlgorithm::Xxhash64.to_s.should eq("XXHASH64")
    AWS::S3Control::ComputeObjectChecksumAlgorithm::Xxhash3.to_s.should eq("XXHASH3")
  end
end

# Outputs of ops with `@httpChecksum` `responseAlgorithms` get
# `checksum_validated_algorithm`, read from the SDK-internal
# `x-aws-sdk-checksum-validated` header. Smithy requires clients to expose
# whether and with which algorithm a response checksum was validated.

describe "checksum_validated_algorithm codegen" do
  it "from_streaming_response populates the field from the SDK header" do
    # The runtime sets this header when it validates a streamed body; here the
    # response is built by hand.
    headers = ::HTTP::Headers.new
    headers["x-aws-sdk-checksum-validated"] = "CRC32C"
    headers["ETag"] = %("abc")
    response = ::HTTP::Client::Response.new(
      200,
      body: "hello",
      headers: headers,
    )
    result = AWS::S3::GetObjectResponse.from_streaming_response(response)
    result.checksum_validated_algorithm.should eq("CRC32C")
    result.e_tag.should eq(%("abc"))
  end

  it "leaves the field nil when the response has no SDK checksum header" do
    headers = ::HTTP::Headers.new
    response = ::HTTP::Client::Response.new(200, body: "hello", headers: headers)
    result = AWS::S3::GetObjectResponse.from_streaming_response(response)
    result.checksum_validated_algorithm.should be_nil
  end

  it "does NOT emit the field on shapes without response-side @httpChecksum" do
    response = AWS::S3::ListBucketsResponse.new
    response.responds_to?(:checksum_validated_algorithm).should be_false
  end
end
