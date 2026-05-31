require "../spec_helper"
require "../../src/aws-sdk/s3"
require "../protocol_tests/runner"

# S3 `CreateBucket` sets two `smithy.rules#staticContextParams`:
# `UseS3ExpressControlEndpoint` and `DisableAccessPoints`.
# `DisableS3ExpressSessionAuth` is covered in `spec/s3/express_dispatch_spec.cr`.

describe "S3 CreateBucket staticContextParams" do
  client = AWS::S3::Client.new(AWS::Testing.config)

  it "send a directory bucket's creation to the S3 Express control endpoint" do
    captured = ProtocolTestRunner.capture { client.create_bucket(bucket: "my-bucket--use1-az1--x-s3") }
    captured.headers["Host"].should eq("s3express-control.us-east-1.amazonaws.com")
    captured.path.should eq("/my-bucket--use1-az1--x-s3")
  end

  it "reject an access point ARN as the bucket" do
    expect_raises(AWS::Endpoints::ResolutionError, "Access points are not supported for this operation") do
      client.create_bucket(bucket: "arn:aws:s3:us-east-1:123456789012:accesspoint:myendpoint")
    end
  end
end
