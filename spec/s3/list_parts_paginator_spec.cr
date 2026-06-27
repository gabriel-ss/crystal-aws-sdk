require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/s3"

# S3 sends `NextPartNumberMarker` even on the final ListParts page, so the
# paginator stops on `IsTruncated` whenever the output has it (as Go, Ruby
# and botocore do).
describe "ListParts paginator termination" do
  it "stops when IsTruncated=false even if NextPartNumberMarker is present" do
    page_bodies = [
      # Final page that still carries NextPartNumberMarker, as AWS does.
      <<-XML,
        <?xml version="1.0" encoding="UTF-8"?>
        <ListPartsResult xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
          <Bucket>b</Bucket>
          <Key>k</Key>
          <UploadId>u</UploadId>
          <NextPartNumberMarker>7</NextPartNumberMarker>
          <IsTruncated>false</IsTruncated>
          <Part>
            <PartNumber>1</PartNumber>
            <ETag>"abc"</ETag>
          </Part>
        </ListPartsResult>
        XML
    ]

    call_count = 0
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |_req|
        call_count += 1
        # Serves the final page every time; the paginator must stop after one.
        ::HTTP::Client::Response.new(200, body: page_bodies.first, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
      end

      client = AWS::S3::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
        force_path_style: true,
      ))
      pages = client.list_parts_pages(bucket: "b", key: "k", upload_id: "u").to_a
      pages.size.should eq(1)
    end
    call_count.should eq(1)
  end
end
