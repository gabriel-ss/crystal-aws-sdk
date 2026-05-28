require "../../spec_helper"
require "../../../src/aws-sdk/core/codecs/query"

private alias Q = AWS::Core::QueryEncoder

# awsQuery / ec2Query wire formatting: 1-based list indexes, `member`/`entry`
# segments, `<key>=` for empty non-flattened lists.

describe Q do
  describe ".encode (primitives)" do
    it "encodes a String at the key path" do
      p = URI::Params.new
      Q.encode("value", p, ["Foo"])
      p.to_s.should eq("Foo=value")
    end

    it "encodes a nested key path joined by `.`" do
      p = URI::Params.new
      Q.encode("v", p, ["Outer", "Inner"])
      p.to_s.should eq("Outer.Inner=v")
    end

    it "encodes an integer via to_s" do
      p = URI::Params.new
      Q.encode(42, p, ["N"])
      p.to_s.should eq("N=42")
    end

    it "encodes a boolean as true/false" do
      p = URI::Params.new
      Q.encode(true, p, ["B"])
      p.to_s.should eq("B=true")
    end

    it "encodes a Time as date-time by default" do
      p = URI::Params.new
      Q.encode(Time.utc(2024, 1, 2, 3, 4, 5), p, ["When"])
      p.to_s.should eq("When=2024-01-02T03%3A04%3A05Z")
    end

    it "honors format: epoch-seconds for timestamps" do
      p = URI::Params.new
      Q.encode(Time.utc(2024, 1, 2, 3, 4, 5), p, ["When"], format: "epoch-seconds")
      p.to_s.should eq("When=1704164645")
    end

    it "encodes Bytes as base64" do
      p = URI::Params.new
      Q.encode("hi".to_slice, p, ["Blob"])
      # Base64 of "hi"; URL encoding happens at serialization.
      p["Blob"].should eq("aGk=")
    end

    it "encodes a Smithy enum via to_s (no enum->int collapse)" do
      enum_value = MyEnum::Beta
      p = URI::Params.new
      Q.encode(enum_value, p, ["E"])
      p["E"].should eq("Beta")
    end
  end

  describe ".encode_list" do
    it "encodes a non-flattened list with the `member.<N>` segment, 1-indexed" do
      p = URI::Params.new
      Q.encode_list(["a", "b", "c"], p, ["Foo"])
      p["Foo.member.1"].should eq("a")
      p["Foo.member.2"].should eq("b")
      p["Foo.member.3"].should eq("c")
    end

    it "encodes a flattened list without the `member` segment" do
      p = URI::Params.new
      Q.encode_list(["a", "b"], p, ["Foo"], flattened: true)
      p["Foo.1"].should eq("a")
      p["Foo.2"].should eq("b")
    end

    it "honors a custom member name (@xmlName on the list member)" do
      p = URI::Params.new
      Q.encode_list(["x", "y"], p, ["Foo"], member_name: "Item")
      p["Foo.Item.1"].should eq("x")
      p["Foo.Item.2"].should eq("y")
    end

    it "emits a single `<key>=` pair for an empty non-flattened list (EmptyQueryLists fixture)" do
      # Per the awsQuery `EmptyQueryLists` protocol test, this tells the server
      # the list is empty rather than omitted.
      p = URI::Params.new
      Q.encode_list([] of String, p, ["Foo"])
      p["Foo"].should eq("")
    end

    it "omits empty flattened lists entirely (ec2Query Ec2EmptyQueryLists)" do
      # ec2Query represents an empty list by absence; `Foo=` would be a list with
      # one empty string.
      p = URI::Params.new
      Q.encode_list([] of String, p, ["Foo"], flattened: true)
      p.has_key?("Foo").should be_false
    end

    it "encodes nested arrays via the generic Array dispatch" do
      # For nested lists encoded without generated encoders.
      p = URI::Params.new
      Q.encode([["a", "b"], ["c"]], p, ["Outer"])
      p["Outer.member.1.member.1"].should eq("a")
      p["Outer.member.1.member.2"].should eq("b")
      p["Outer.member.2.member.1"].should eq("c")
    end
  end

  describe ".encode_map" do
    it "encodes a non-flattened map with `entry.<N>.key` / `entry.<N>.value`, 1-indexed" do
      p = URI::Params.new
      Q.encode_map({"a" => "1", "b" => "2"}, p, ["M"])
      p["M.entry.1.key"].should eq("a")
      p["M.entry.1.value"].should eq("1")
      p["M.entry.2.key"].should eq("b")
      p["M.entry.2.value"].should eq("2")
    end

    it "drops the `entry` segment when flattened" do
      p = URI::Params.new
      Q.encode_map({"a" => "1"}, p, ["M"], flattened: true)
      p["M.1.key"].should eq("a")
      p["M.1.value"].should eq("1")
    end

    it "honors custom key_name / value_name (@xmlName on key/value)" do
      p = URI::Params.new
      Q.encode_map({"a" => "1"}, p, ["M"], key_name: "K", value_name: "V")
      p["M.entry.1.K"].should eq("a")
      p["M.entry.1.V"].should eq("1")
    end
  end
end

# Stands in for generated enums, which stringify to their wire value.
private enum MyEnum
  Alpha
  Beta
  Gamma
end
