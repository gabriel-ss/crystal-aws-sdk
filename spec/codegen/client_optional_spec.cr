require "../spec_helper"
# Skipped when a partial codegen left these services out.
{% if file_exists?("#{__DIR__}/../../src/aws-sdk/mediaconnect.cr") && file_exists?("#{__DIR__}/../../src/aws-sdk/personalize.cr") %}
  require "../../src/aws-sdk/mediaconnect"
  require "../../src/aws-sdk/personalize"

  # Smithy `@clientOptional` (and the implicit rule for `@input` structures):
  # such members are nilable, so output parsing tolerates their absence and
  # inputs can be constructed without them.
  describe "@clientOptional + @input carve-out" do
    it "lets `Flow.from_json` tolerate elided @required+@clientOptional members" do
      # MediaConnect `Flow` marks these `@required` + `@clientOptional`.
      flow = AWS::MediaConnect::Flow.from_json("{}")
      flow.flow_arn.should be_nil
      flow.name.should be_nil
      flow.outputs.should be_nil
      flow.source.should be_nil
      flow.status.should be_nil
    end

    it "lets callers construct an @input request without supplying every @required+@clientOptional member" do
      # `@input`-marked, so every member is implicitly clientOptional.
      request = AWS::MediaConnect::CreateBridgeRequest.new
      request.name.should be_nil
      request.placement_arn.should be_nil
      request.sources.should be_nil
    end

    it "@required members are also nilable on storage; the bang accessor is the strict variant" do
      # `@required` members are stored nilable, as in other SDKs; `field!` raises on nil.
      tag = AWS::Personalize::Tag.new(tag_key: "env", tag_value: "prod")
      tag.tag_key.should eq("env")
      typeof(tag.tag_key).should eq(::String?)
      tag.tag_key!.should eq("env")
      typeof(tag.tag_key!).should eq(::String)

      bare = AWS::Personalize::Tag.new
      bare.tag_key.should be_nil
      expect_raises(AWS::MissingRequiredFieldError, /tag_key/) { bare.tag_key! }
    end
  end
{% end %}
