require "../spec_helper"
require "yaml"
require "../../src/aws-sdk"

describe "AWS::VERSION" do
  it "is the version in shard.yml" do
    AWS::VERSION.should eq(YAML.parse(File.read("#{__DIR__}/../../shard.yml"))["version"].as_s)
  end

  it "is in the credential providers' User-Agent" do
    AWS::Core::USER_AGENT.should start_with("aws-sdk-crystal/#{AWS::VERSION} ")
  end

  it "comes with the commit of the models the services were generated from" do
    AWS::MODELS_COMMIT.should match(/\A[0-9a-f]{40}\z/)
    AWS::MODELS_DATE.should match(/\A\d{4}-\d{2}-\d{2}\z/)
  end
end
