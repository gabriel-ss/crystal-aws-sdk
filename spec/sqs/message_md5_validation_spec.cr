require "digest/md5"
require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/sqs"

# SQS's `MD5OfMessageBody` (not modeled as `httpChecksum`) is checked against
# the MD5 of the sent or received body; a mismatch raises
# `MessageMD5MismatchError`.

private def build_client : AWS::SQS::Client
  AWS::SQS::Client.new(AWS::Config.new(
    region: "us-east-1",
    credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
  ))
end

private def md5(s : String) : String
  ::Digest::MD5.hexdigest(s)
end

describe "SQS message-body MD5 validation" do
  describe "SendMessage" do
    it "passes when the service-returned MD5 matches the sent body" do
      body = "hello"
      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |_|
          ::HTTP::Client::Response.new(200, body: %({"MessageId":"m1","MD5OfMessageBody":"#{md5(body)}"}))
        end
        response = build_client.send_message(queue_url: "https://q", message_body: body)
        response.message_id.should eq("m1")
      end
    end

    it "raises MessageMD5MismatchError when the service returns a wrong MD5" do
      body = "hello"
      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |_|
          ::HTTP::Client::Response.new(200, body: %({"MessageId":"m1","MD5OfMessageBody":"deadbeef"}))
        end
        ex = expect_raises(AWS::SQS::MessageMD5MismatchError, /SendMessage/) do
          build_client.send_message(queue_url: "https://q", message_body: body)
        end
        ex.operation.should eq("SendMessage")
        ex.expected.should eq("deadbeef")
        ex.computed.should eq(md5(body))
        ex.message_id.should eq("m1")
      end
    end
  end

  describe "SendMessageBatch" do
    it "validates per-entry MD5 and raises with the failing entry id" do
      body_a = "message-a"
      body_b = "message-b"
      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |_|
          ::HTTP::Client::Response.new(200, body: <<-JSON)
            {"Successful":[
              {"Id":"a","MessageId":"m-a","MD5OfMessageBody":"#{md5(body_a)}"},
              {"Id":"b","MessageId":"m-b","MD5OfMessageBody":"deadbeef"}
            ],"Failed":[]}
            JSON
        end
        ex = expect_raises(AWS::SQS::MessageMD5MismatchError, /SendMessageBatch/) do
          build_client.send_message_batch(
            queue_url: "https://q",
            entries: [
              AWS::SQS::SendMessageBatchRequestEntry.new(id: "a", message_body: body_a),
              AWS::SQS::SendMessageBatchRequestEntry.new(id: "b", message_body: body_b),
            ],
          )
        end
        ex.entry_id.should eq("b")
        ex.message_id.should eq("m-b")
      end
    end

    it "passes when every batch entry's MD5 matches" do
      body_a = "message-a"
      body_b = "message-b"
      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |_|
          ::HTTP::Client::Response.new(200, body: <<-JSON)
            {"Successful":[
              {"Id":"a","MessageId":"m-a","MD5OfMessageBody":"#{md5(body_a)}"},
              {"Id":"b","MessageId":"m-b","MD5OfMessageBody":"#{md5(body_b)}"}
            ],"Failed":[]}
            JSON
        end
        result = build_client.send_message_batch(
          queue_url: "https://q",
          entries: [
            AWS::SQS::SendMessageBatchRequestEntry.new(id: "a", message_body: body_a),
            AWS::SQS::SendMessageBatchRequestEntry.new(id: "b", message_body: body_b),
          ],
        )
        result.successful.not_nil!.size.should eq(2)
      end
    end
  end

  describe "ReceiveMessage" do
    it "validates each received message's MD5 and raises on a bad one" do
      body_ok = "clean"
      body_tampered_by_wire = "clean"
      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |_|
          ::HTTP::Client::Response.new(200, body: <<-JSON)
            {"Messages":[
              {"MessageId":"m1","Body":"#{body_ok}","MD5OfBody":"#{md5(body_ok)}"},
              {"MessageId":"m2","Body":"#{body_tampered_by_wire}","MD5OfBody":"deadbeef"}
            ]}
            JSON
        end
        ex = expect_raises(AWS::SQS::MessageMD5MismatchError, /ReceiveMessage/) do
          build_client.receive_message(queue_url: "https://q")
        end
        ex.message_id.should eq("m2")
      end
    end

    it "passes when every received message's MD5 matches" do
      body = "ok"
      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |_|
          ::HTTP::Client::Response.new(200, body: %({"Messages":[{"MessageId":"m1","Body":"#{body}","MD5OfBody":"#{md5(body)}"}]}))
        end
        result = build_client.receive_message(queue_url: "https://q")
        result.messages.not_nil!.size.should eq(1)
      end
    end
  end
end
