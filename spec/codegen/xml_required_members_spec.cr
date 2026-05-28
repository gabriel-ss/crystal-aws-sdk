require "../spec_helper"
require "../../src/aws-sdk/s3"

# Positioned on the root element, as `from_response` leaves it.
private def reader_at_root(xml : String) : ::XML::Reader
  reader = ::XML::Reader.new(xml)
  loop do
    break unless reader.read
    break if reader.node_type.element?
  end
  reader
end

# A required XML member with a falsy wire value (`false`, `0`, `""`, `[]`)
# is present, not missing.
describe "S3 from_xml required-field check on falsy values" do
  it "parses InventoryConfiguration with IsEnabled=false" do
    xml = <<-XML
      <?xml version="1.0" encoding="UTF-8"?>
      <InventoryConfiguration>
        <Destination>
          <S3BucketDestination>
            <Bucket>arn:aws:s3:::dest-bucket</Bucket>
            <Format>CSV</Format>
          </S3BucketDestination>
        </Destination>
        <IsEnabled>false</IsEnabled>
        <Id>weekly-report</Id>
        <IncludedObjectVersions>Current</IncludedObjectVersions>
        <Schedule>
          <Frequency>Weekly</Frequency>
        </Schedule>
      </InventoryConfiguration>
      XML
    config = AWS::S3::InventoryConfiguration.from_xml(reader_at_root(xml))
    config.is_enabled.should be_false
    config.id.should eq("weekly-report")
  end

  it "leaves IsEnabled nil when genuinely absent; the bang accessor raises at access time" do
    # Storage is nilable for every protocol (as in Rust, Go and JS v3); the
    # bang accessor raises when the caller needs the value.
    xml = <<-XML
      <?xml version="1.0" encoding="UTF-8"?>
      <InventoryConfiguration>
        <Destination>
          <S3BucketDestination>
            <Bucket>arn:aws:s3:::dest-bucket</Bucket>
            <Format>CSV</Format>
          </S3BucketDestination>
        </Destination>
        <Id>weekly-report</Id>
        <IncludedObjectVersions>Current</IncludedObjectVersions>
        <Schedule>
          <Frequency>Weekly</Frequency>
        </Schedule>
      </InventoryConfiguration>
      XML
    config = AWS::S3::InventoryConfiguration.from_xml(reader_at_root(xml))
    config.is_enabled.should be_nil
    error = expect_raises(::AWS::MissingRequiredFieldError) { config.is_enabled! }
    error.shape.should eq("InventoryConfiguration")
    error.field.should eq("is_enabled")
  end
end
