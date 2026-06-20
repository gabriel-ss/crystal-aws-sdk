require "../spec_helper"
require "../../src/aws-sdk/s3control"
require "../../src/aws-sdk/presigner"

enable_presigning_for AWS::S3Control

# For an Outposts access-point ARN the S3 Control rule set emits
# `x-amz-account-id` and `x-amz-outpost-id` headers; presigned requests must
# sign them as dispatch sends them.
describe "S3Control presigner Outposts routing headers" do
  it "merges resolver-emitted headers into the signed set" do
    outposts_ap_arn = "arn:aws:s3-outposts:us-west-2:123456789012:outpost/op-0123456789abcdef0/accesspoint/example-ap"

    client = AWS::S3Control::Client.new(AWS::Config.new(
      region: "us-west-2",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
    ))

    req = client.presign_get_access_point(account_id: "123456789012", name: outposts_ap_arn).request(1.hour, at: Time.utc(2026, 1, 1))
    req.signed_headers["x-amz-account-id"]?.should eq("123456789012")
    req.signed_headers["x-amz-outpost-id"]?.should eq("op-0123456789abcdef0")

    # Signed: named in `X-Amz-SignedHeaders`.
    query = req.uri.query.not_nil!
    match = query.match!(/(?:^|&)X-Amz-SignedHeaders=([^&]+)/)
    names = ::URI.decode(match[1]).split(';')
    names.should contain("x-amz-account-id")
    names.should contain("x-amz-outpost-id")
  end
end
