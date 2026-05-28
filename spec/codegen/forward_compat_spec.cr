require "../spec_helper"
require "../../src/aws-sdk/ebs"
require "../../src/aws-sdk/restxmlprotocol"

# Unknown enum values from headers and JSON map keys go through
# `ForwardCompat.unknown_enum_fallback` like body values: the raw string is
# kept and `on_unknown_enum_value` fires.

describe "ForwardCompat.on_unknown_enum_value fires on header-scalar fallback" do
  # EBS `PutSnapshotBlockResponse.ChecksumAlgorithm` is bound to a response header.
  it "fires when a header carries an unknown ChecksumAlgorithm value" do
    seen = [] of {String, String}
    AWS::Core::ForwardCompat.on_unknown_enum_value = ->(cls : String, raw : String) {
      seen << {cls, raw}
      nil
    }
    begin
      headers = ::HTTP::Headers{"x-amz-Checksum-Algorithm" => "FUTURE_HASH"}
      response = ::HTTP::Client::Response.new(201, body: "", headers: headers)
      parsed = AWS::EBS::PutSnapshotBlockResponse.from_response(response)
      parsed.checksum_algorithm.should eq("FUTURE_HASH")
      seen.size.should eq(1)
      seen.first[0].should contain("ChecksumAlgorithm")
      seen.first[1].should eq("FUTURE_HASH")
    ensure
      AWS::Core::ForwardCompat.on_unknown_enum_value = nil
    end
  end

  it "decodes known values to the enum without firing" do
    seen = [] of {String, String}
    AWS::Core::ForwardCompat.on_unknown_enum_value = ->(cls : String, raw : String) {
      seen << {cls, raw}
      nil
    }
    begin
      headers = ::HTTP::Headers{"x-amz-Checksum-Algorithm" => "SHA256"}
      response = ::HTTP::Client::Response.new(201, body: "", headers: headers)
      parsed = AWS::EBS::PutSnapshotBlockResponse.from_response(response)
      parsed.checksum_algorithm.should eq(AWS::EBS::ChecksumAlgorithm::ChecksumAlgorithmSha256)
      seen.should be_empty
    ensure
      AWS::Core::ForwardCompat.on_unknown_enum_value = nil
    end
  end

  it "does NOT fire on an empty string (absent-value / documented-sentinel case)" do
    # An empty value (S3's `<LocationConstraint/>` means us-east-1) is not an
    # unknown enum value.
    seen = [] of {String, String}
    AWS::Core::ForwardCompat.on_unknown_enum_value = ->(cls : String, raw : String) {
      seen << {cls, raw}
      nil
    }
    begin
      result = AWS::Core::ForwardCompat.unknown_enum_fallback(String, "")
      result.should eq("")
      seen.should be_empty
    ensure
      AWS::Core::ForwardCompat.on_unknown_enum_value = nil
    end
  end
end

# Generated JSON and XML union serializers call
# `ForwardCompat.on_unknown_union_serialize` before raising on the
# `Unknown` variant, as the runtime `Unknown#to_json` does.

describe "generated unknown-union serializers fire ForwardCompat hook" do
  before_each { AWS::Core::ForwardCompat.on_unknown_union_serialize = nil }
  after_each { AWS::Core::ForwardCompat.on_unknown_union_serialize = nil }

  it "JSON serializer fires the hook before raising" do
    seen = [] of String
    AWS::Core::ForwardCompat.on_unknown_union_serialize = ->(name : String) { seen << name; nil }

    expect_raises(AWS::Core::TaggedUnion::UnknownMemberSerializationAttemptException) do
      AWS::RestXmlProtocol::UnionPayload.to_json(AWS::RestXmlProtocol::UnionPayload::Unknown.new)
    end

    seen.size.should eq(1)
    seen.first.should contain("Unknown")
    seen.first.should contain("UnionPayload")
  end

  it "XML serializer fires the hook before raising" do
    seen = [] of String
    AWS::Core::ForwardCompat.on_unknown_union_serialize = ->(name : String) { seen << name; nil }

    expect_raises(AWS::Core::TaggedUnion::UnknownMemberSerializationAttemptException) do
      AWS::RestXmlProtocol::UnionPayload.to_xml(
        AWS::RestXmlProtocol::UnionPayload::Unknown.new,
        XML::Builder.new(IO::Memory.new),
        "UnionPayload",
      )
    end

    seen.size.should eq(1)
    seen.first.should contain("Unknown")
  end
end
