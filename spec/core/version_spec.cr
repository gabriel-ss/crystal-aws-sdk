require "../spec_helper"
require "yaml"
require "../../src/aws-sdk/core/user_agent"

describe "AWS::VERSION" do
  it "is the version in shard.yml" do
    AWS::VERSION.should eq(YAML.parse(File.read("#{__DIR__}/../../shard.yml"))["version"].as_s)
  end

  it "is in the credential providers' User-Agent" do
    AWS::Core::USER_AGENT.should start_with("aws-sdk-crystal/#{AWS::VERSION} ")
  end
end
