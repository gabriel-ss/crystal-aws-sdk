require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/s3control"

# Account-scoped S3Control operations model both
# `@endpoint(hostPrefix: "{AccountId}.")` and
# `@staticContextParams: {RequiresAccountId: true}`; the rule set already
# adds the account subdomain, so codegen omits `host_prefix:` for them.
describe "S3Control host prefix" do
  it "puts the account ID on the wire ONCE (rule-set path only)" do
    captured : String? = nil
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |req|
        captured = req.headers["Host"]?
        ::HTTP::Client::Response.new(200, body: "<xml/>")
      end
      cfg = AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
      )
      client = AWS::S3Control::Client.new(cfg)
      client.list_regional_buckets(AWS::S3Control::ListRegionalBucketsRequest.new(account_id: "111122223333")) rescue nil
    end
    host = captured.not_nil!
    host.should eq("111122223333.s3-control.us-east-1.amazonaws.com")
    # Doubling would look like `111122223333.111122223333.s3-control…`
    host.scan("111122223333.").size.should eq(1)
  end
end
