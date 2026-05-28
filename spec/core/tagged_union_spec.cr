require "../spec_helper"
require "../../src/aws-sdk/core/tagged_union"

describe AWS::Core::TaggedUnion::MalformedUnionPayloadError do
  it "carries the union name and names it in the message" do
    ex = AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("MyUnion", "two non-null keys")
    ex.union_name.should eq("MyUnion")
    ex.message.not_nil!.should contain("MyUnion")
    ex.message.not_nil!.should contain("two non-null keys")
  end
end
