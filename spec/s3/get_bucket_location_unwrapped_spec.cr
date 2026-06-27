require "../spec_helper"
require "../../src/aws-sdk/s3"

# S3 `GetBucketLocation` has `aws.customizations#s3UnwrappedXmlOutput`: the
# body's root element is the output member itself
# (`<LocationConstraint>us-west-2</LocationConstraint>`), not a wrapper.
describe "S3 GetBucketLocationResponse unwrapped XML output" do
  it "parses a real us-west-2 response body" do
    body = <<-XML
      <?xml version="1.0" encoding="UTF-8"?>
      <LocationConstraint xmlns="http://s3.amazonaws.com/doc/2006-03-01/">us-west-2</LocationConstraint>
      XML
    response = ::HTTP::Client::Response.new(200, body: body)
    parsed = AWS::S3::GetBucketLocationResponse.from_response(response)
    parsed.location_constraint.should_not be_nil
    # An enum value or its String fallback; compare the wire form.
    parsed.location_constraint.to_s.should eq("us-west-2")
  end

  it "parses the canonical EU response body" do
    body = %(<?xml version="1.0" encoding="UTF-8"?>\n<LocationConstraint xmlns="http://s3.amazonaws.com/doc/2006-03-01/">EU</LocationConstraint>)
    parsed = AWS::S3::GetBucketLocationResponse.from_response(::HTTP::Client::Response.new(200, body: body))
    parsed.location_constraint.to_s.should eq("EU")
  end

  it "represents an empty <LocationConstraint/> as the empty string (us-east-1 convention)" do
    # `us-east-1` buckets return an empty `<LocationConstraint/>`.
    body = %(<?xml version="1.0" encoding="UTF-8"?>\n<LocationConstraint xmlns="http://s3.amazonaws.com/doc/2006-03-01/"/>)
    parsed = AWS::S3::GetBucketLocationResponse.from_response(::HTTP::Client::Response.new(200, body: body))
    parsed.location_constraint.should eq("")
  end
end
