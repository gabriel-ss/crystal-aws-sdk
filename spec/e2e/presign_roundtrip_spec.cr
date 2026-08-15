require "../spec_helper"
require "./harness"
require "../../src/aws-sdk/testing"
require "../../src/aws-sdk/s3"
require "../../src/aws-sdk/presigner"

enable_presigning_for AWS::S3

# A presigned URL fetched with a bare `HTTP::Client` (no SDK dispatch)
# reaches the server with every query-string auth parameter intact.
describe "presign roundtrip e2e" do
  fx = E2E::LocalHttpFixture.new
  after_all { fx.close }
  before_each { fx.reset }

  it "presigned GET URL is fetchable by a bare HTTP::Client and delivers auth params in the query string" do
    fx.stub_ok("GET", %r{^/mybucket/data\.bin$}, "presigned-body-bytes")

    client = AWS::S3::Client.new(fx.config)
    presigned = client.presign_get_object(bucket: "mybucket", key: "data.bin").for(15.minutes)

    presigned.host.not_nil!.should eq("127.0.0.1")
    presigned.port.should eq(fx.port)
    presigned.path.should eq("/mybucket/data.bin")

    url_params = ::URI::Params.parse(presigned.query.not_nil!)
    url_params["X-Amz-Algorithm"].should eq("AWS4-HMAC-SHA256")
    url_params["X-Amz-Credential"].should contain("AKIDEXAMPLE/")
    url_params["X-Amz-Signature"]?.should_not be_nil
    url_params["X-Amz-Date"]?.should_not be_nil
    url_params["X-Amz-Expires"].should eq(15.minutes.total_seconds.to_i.to_s)
    # Query-string auth: nothing goes in an `Authorization` header.
    url_params["Authorization"]?.should be_nil

    response = ::HTTP::Client.get(presigned)
    response.status_code.should eq(200)
    response.body.should eq("presigned-body-bytes")

    fx.requests.size.should eq(1)
    req = fx.requests[0]
    req.method.should eq("GET")
    req.path.should eq("/mybucket/data.bin")
    wire_params = ::URI::Params.parse(req.query.not_nil!)
    wire_params["X-Amz-Signature"].should eq(url_params["X-Amz-Signature"])
    wire_params["X-Amz-Credential"].should eq(url_params["X-Amz-Credential"])
    wire_params["X-Amz-Date"].should eq(url_params["X-Amz-Date"])
    req.headers["Authorization"]?.should be_nil
  end
end
