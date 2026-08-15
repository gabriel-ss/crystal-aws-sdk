require "../spec_helper"
require "./harness"
require "../../src/aws-sdk/s3"
require "../core/auth/spec_helpers"

# Crystal type-checks method bodies only when called, so the entry point is
# exercised directly, through endpoint resolution and a real dispatch.
describe "Config.for_profile e2e" do
  fx = E2E::LocalHttpFixture.new
  after_all { fx.close }
  before_each { fx.reset }

  it "for_profile builds a Config and dispatches through the profile's endpoint_url" do
    # Nothing else overrides the endpoint, so the profile's `endpoint_url` applies.
    config_ini = <<-INI
      [profile e2e-fixture]
      region = us-east-1
      endpoint_url = http://127.0.0.1:#{fx.port}
      INI
    credentials_ini = <<-INI
      [e2e-fixture]
      aws_access_key_id = AKIDEXAMPLE
      aws_secret_access_key = wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY
      INI
    AuthSpecHelpers.with_aws_files(credentials: credentials_ini, config: config_ini) do
      fx.stub_ok("GET", %r{^/bucket/key$}, "from-profile")
      client = AWS::S3::Client.new(AWS::Config.for_profile("e2e-fixture"))
      result = client.get_object(AWS::S3::GetObjectRequest.new(bucket: "bucket", key: "key"))
      result.body.not_nil!.gets_to_end.should eq("from-profile")

      fx.requests.size.should eq(1)
      fx.requests[0].headers["Authorization"].not_nil!.should contain("Credential=AKIDEXAMPLE/")
    end
  end
end
