require "../spec_helper"
# The service umbrella, not just `defaults.cr`: the shape references sibling
# files, so this spec must also compile on its own.
require "../../src/aws-sdk/restjsonprotocol"

# Smithy `@default` applies on both `.new` and `from_json("{}")`.
describe AWS::RestJsonProtocol::Defaults do
  it "applies the modeled default on .new (the hand-built path)" do
    instance = AWS::RestJsonProtocol::Defaults.new
    instance.default_integer.should eq(10)
    instance.default_string.should eq("hi")
    instance.default_boolean.should be_true
    instance.empty_string.should eq("")
    instance.zero_integer.should eq(0)
  end

  it "applies the modeled default on from_json (the deserialization path)" do
    instance = AWS::RestJsonProtocol::Defaults.from_json("{}")
    instance.default_integer.should eq(10)
    instance.default_string.should eq("hi")
    instance.default_boolean.should be_true
    instance.empty_string.should eq("")
    instance.zero_integer.should eq(0)
  end
end
