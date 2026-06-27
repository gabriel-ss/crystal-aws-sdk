require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/cloudformation"

# Smithy client error correction: a `@required` output member the server
# omits gets its type's zero value (`""` / `0` / epoch), so `.field!` works
# against servers like LocalStack or moto. Query-protocol responses too.
describe "query-protocol client error correction" do
  it "DescribeStackDriftDetectionStatus corrects missing @required top-level members" do
    # The body omits all three @required members.
    body = <<-XML
      <?xml version="1.0"?>
      <DescribeStackDriftDetectionStatusResponse xmlns="http://cloudformation.amazonaws.com/doc/2010-05-15/">
        <DescribeStackDriftDetectionStatusResult>
          <DetectionStatus>DETECTION_COMPLETE</DetectionStatus>
        </DescribeStackDriftDetectionStatusResult>
      </DescribeStackDriftDetectionStatusResponse>
      XML
    StubHTTP.wrap do
      StubHTTP.stub(:any, /cloudformation/).to_return(
        status: 200,
        body: body,
        headers: ::HTTP::Headers{"Content-Type" => "text/xml"},
      )
      client = AWS::CloudFormation::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
      ))
      response = client.describe_stack_drift_detection_status(
        AWS::CloudFormation::DescribeStackDriftDetectionStatusRequest.new(stack_drift_detection_id: "detection-id"),
      )
      response.stack_id.should eq("")
      response.stack_drift_detection_id.should eq("")
      response.timestamp.should eq(::Time.unix(0))
      response.detection_status.should eq(AWS::CloudFormation::StackDriftDetectionStatus::DetectionComplete)
    end
  end
end
