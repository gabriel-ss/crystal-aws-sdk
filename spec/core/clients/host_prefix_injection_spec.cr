require "../../spec_helper"
require "../../support/stub_http"
require "../../../src/aws-sdk/restjsonprotocol"

# `@endpoint(hostPrefix: ...)` prepends a modeled subdomain to the host;
# `Config#disable_host_prefix_injection` turns it off (LocalStack, proxies,
# VPC endpoints), like Ruby's option of the same name and JS's
# `disableHostPrefix`. The protocol-test service `RestJsonProtocol` has a
# static (`EndpointOperation`) and a label (`EndpointWithHostLabelOperation`)
# prefix.

describe "modeled host-prefix injection" do
  it "skips the prefix when `Config#disable_host_prefix_injection` is true" do
    captured : String? = nil
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |req|
        captured = req.headers["Host"]?
        ::HTTP::Client::Response.new(200, body: "")
      end
      cfg = AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
        endpoint_url: "https://example.amazonaws.com",
        disable_host_prefix_injection: true,
      )
      client = AWS::RestJsonProtocol::Client.new(cfg)
      client.endpoint_operation rescue nil
    end
    captured.not_nil!.should eq("example.amazonaws.com")
  end

  it "validates dynamic labels at input-substitution time (raises typed error naming operation + member)" do
    # Raised as AWS::InvalidHostLabelError before `HTTP::Client.new` would
    # reject the host with a generic ArgumentError.
    cfg = AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
    )
    client = AWS::RestJsonProtocol::Client.new(cfg)
    input = AWS::RestJsonProtocol::HostLabelRequest.new(label: "bad/name")
    err = expect_raises(AWS::InvalidHostLabelError) do
      client.endpoint_with_host_label_operation(input)
    end
    err.operation.should eq("EndpointWithHostLabelOperation")
    err.field.should eq("label")
    err.value.should eq("bad/name")
  end
end
