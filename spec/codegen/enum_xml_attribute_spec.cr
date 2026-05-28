require "../spec_helper"
require "../../src/aws-sdk/s3"

# An `@xmlAttribute` member targeting a string enum (S3 `Grantee.Type`,
# `xsi:type="CanonicalUser"`) decodes to the enum variant via
# `Enum.parse?`, so `case ... when AWS::S3::Type::CanonicalUser` matches.

describe "S3 Grantee xsi:type" do
  it "parses xsi:type=\"CanonicalUser\" into the typed AWS::S3::Type enum variant" do
    xml = <<-XML
      <Grantee xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:type="CanonicalUser">
        <ID>abc123</ID>
        <DisplayName>example</DisplayName>
      </Grantee>
      XML
    reader = ::XML::Reader.new(xml)
    # Advance to the <Grantee> element.
    while reader.node_type != ::XML::Reader::Type::ELEMENT
      reader.read
    end
    grantee = AWS::S3::Grantee.from_xml(reader)

    grantee.type_.should eq(AWS::S3::Type::CanonicalUser)
    matched = case grantee.type_
              when AWS::S3::Type::CanonicalUser         then :canonical
              when AWS::S3::Type::AmazonCustomerByEmail then :email
              when AWS::S3::Type::Group                 then :group
              else                                           :unmatched
              end
    matched.should eq(:canonical)
  end

  it "falls back to forward-compat unknown variant for an unrecognized xsi:type" do
    xml = <<-XML
      <Grantee xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:type="FutureVariantAWSAdded">
        <ID>abc123</ID>
      </Grantee>
      XML
    reader = ::XML::Reader.new(xml)
    while reader.node_type != ::XML::Reader::Type::ELEMENT
      reader.read
    end
    grantee = AWS::S3::Grantee.from_xml(reader)

    # Unknown values land on the union's String arm.
    grantee.type_.should eq("FutureVariantAWSAdded")
  end
end
