require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/directoryservicedata"

# `@idempotencyToken` members are filled at dispatch, only when nil, so
# reusing an input for an application-level retry sends the same token and
# the service can deduplicate. Same as Go and Ruby.

private def request(client_token : String? = nil) : AWS::DirectoryServiceData::AddGroupMemberRequest
  AWS::DirectoryServiceData::AddGroupMemberRequest.new(
    directory_id: "d-abc",
    group_name: "g",
    member_name: "u",
    client_token: client_token,
  )
end

# The `ClientToken` of every request the block sends. Generated tokens are
# `gen-1`, `gen-2`, ...
private def sent_tokens(& : AWS::DirectoryServiceData::Client ->) : Array(String?)
  tokens = [] of String?
  counter = 0
  StubHTTP.wrap do
    StubHTTP.stub(:any, /.*/).to_return do |http_request|
      tokens << JSON.parse(StubHTTP.body(http_request) || "{}")["ClientToken"]?.try(&.as_s)
      ::HTTP::Client::Response.new(200, body: "{}")
    end
    client = AWS::DirectoryServiceData::Client.new(AWS::Testing.config)
    AWS::Core.with_token_generator(-> { "gen-#{counter += 1}" }) { yield client }
  end
  tokens
end

describe "idempotency-token dispatch-time fill" do
  it "does NOT auto-fill client_token in the constructor" do
    input = AWS::DirectoryServiceData::AddGroupMemberRequest.new(directory_id: "d-abc", group_name: "g", member_name: "u")
    input.client_token.should be_nil
  end

  it "sends the same generated token when an input is dispatched again" do
    input = request
    tokens = sent_tokens { |client| 2.times { client.add_group_member(input) } }
    tokens.should eq(["gen-1", "gen-1"])
  end

  it "sends a caller-supplied token unchanged" do
    tokens = sent_tokens { |client| client.add_group_member(request(client_token: "user-dedup-key-abc")) }
    tokens.should eq(["user-dedup-key-abc"])
  end

  it "generates a new token once the field is set back to nil" do
    input = request
    tokens = sent_tokens do |client|
      client.add_group_member(input)
      input.client_token = nil
      client.add_group_member(input)
    end
    tokens.should eq(["gen-1", "gen-2"])
  end
end
