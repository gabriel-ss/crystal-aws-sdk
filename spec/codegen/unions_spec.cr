require "../spec_helper"
require "../protocol_tests/runner"
require "../../src/aws-sdk/appmesh"
require "../../src/aws-sdk/cloudfront"
require "../../src/aws-sdk/restxmlprotocol"
require "../../src/aws-sdk/s3"

# Smithy unions: exactly one member must be set. The XML deserializer raises
# on several recognized members and on none.

private def parse_union(xml : String) : AWS::RestXmlProtocol::XmlUnionShape::Type
  reader = ::XML::Reader.new(xml)
  loop do
    break unless reader.read
    break if reader.node_type.element?
  end
  AWS::RestXmlProtocol::XmlUnionShape.from_xml(reader)
end

describe "AWS::RestXmlProtocol::XmlUnionShape strict decoding" do
  it "raises MalformedUnionPayloadError on multiple recognized child elements" do
    expect_raises(AWS::Core::TaggedUnion::MalformedUnionPayloadError, /multiple member elements/) do
      parse_union("<XmlUnionShape><stringValue>a</stringValue><booleanValue>true</booleanValue></XmlUnionShape>")
    end
  end

  it "raises MalformedUnionPayloadError on a recognized + unknown child element combo" do
    expect_raises(AWS::Core::TaggedUnion::MalformedUnionPayloadError, /multiple member elements/) do
      parse_union("<XmlUnionShape><stringValue>a</stringValue><futureVariant>x</futureVariant></XmlUnionShape>")
    end
  end

  it "raises MalformedUnionPayloadError on an empty payload (no member elements)" do
    expect_raises(AWS::Core::TaggedUnion::MalformedUnionPayloadError, /no member elements/) do
      parse_union("<XmlUnionShape></XmlUnionShape>")
    end
  end

  it "accepts a single unknown variant as forward-compat Unknown" do
    parsed = parse_union("<XmlUnionShape><futureVariant>x</futureVariant></XmlUnionShape>")
    parsed.should be_a(AWS::RestXmlProtocol::XmlUnionShape::Unknown)
  end
end

# A union member whose name camelcases to a Crystal built-in (`Range`,
# `Nil`, `Self`, ...) gets a trailing `_` (`Variants::Range_`, wire tag
# `range`), and every codegen consumer (union writer, validation dispatch,
# serializer) must use the suffixed name or the module won't compile.

describe "AppMesh reserved-name variant class references" do
  it "constructs a HeaderMatchMethod.range variant via the module factory" do
    range = AWS::AppMesh::MatchRange.new(start: 1_i64, end_: 10_i64)
    header = AWS::AppMesh::HeaderMatchMethod.range(range)
    # Also checks the generated case-dispatch uses the same identifier.
    case header
    when AWS::AppMesh::HeaderMatchMethod::Variants::Range_
      header.value.start.should eq(1_i64)
    else
      raise "expected Range_ variant"
    end
  end
end

# A restXml union `@httpPayload` body carries the service `@xmlNamespace` on
# its root, although unions have no namespace of their own, as in Rust's S3
# and CloudFront serializers.

describe "restXml union @httpPayload request body" do
  it "declares the S3 namespace on the root" do
    client = AWS::S3::Client.new(AWS::Testing.config)
    encryption = AWS::S3::ObjectEncryption.ssekms(AWS::S3::SSEKMSEncryption.new(kms_key_arn: "arn:aws:kms:us-east-1:1:key/a"))
    captured = ProtocolTestRunner.capture { client.update_object_encryption(bucket: "b", key: "k", object_encryption: encryption) }
    captured.body.not_nil!.gets_to_end.should contain(%(<ObjectEncryption xmlns="http://s3.amazonaws.com/doc/2006-03-01/">))
  end

  it "declares the CloudFront namespace on the root" do
    client = AWS::CloudFront::Client.new(AWS::Testing.config)
    location = AWS::CloudFront::CaCertificatesBundleS3Location.new(bucket: "b", key: "k", region: "us-east-1")
    source = AWS::CloudFront::CaCertificatesBundleSource.ca_certificates_bundle_s3_location(location)
    captured = ProtocolTestRunner.capture { client.update_trust_store(id: "ts", ca_certificates_bundle_source: source, if_match: "etag") }
    captured.body.not_nil!.gets_to_end.should contain(%(<CaCertificatesBundleSource xmlns="http://cloudfront.amazonaws.com/doc/2020-05-31/">))
  end
end
