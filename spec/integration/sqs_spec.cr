require "./spec_helper"

# awsJson1.0: a queue's lifecycle and a message round trip with
# attributes, which also runs the SDK's MD5 checks on sent and
# received messages, and a modeled error.

if Integration.enabled?
  describe "AWS::SQS integration" do
    client = AWS::SQS::Client.new(Integration.config)

    it "sends, receives and deletes a message with attributes" do
      name = Integration.unique("crystal-sdk-test")
      url = client.create_queue(queue_name: name).queue_url.not_nil!
      begin
        client.get_queue_url(queue_name: name).queue_url.should eq(url)

        sent = client.send_message(
          queue_url: url,
          message_body: "hello",
          message_attributes: {"kind" => AWS::SQS::MessageAttributeValue.new(data_type: "String", string_value: "greeting")},
        )
        sent.message_id.should_not be_nil

        received = client.receive_message(queue_url: url, max_number_of_messages: 1, wait_time_seconds: 1, message_attribute_names: ["All"])
        messages = received.messages.not_nil!
        messages.size.should eq(1)
        message = messages.first
        message.body.should eq("hello")
        message.message_attributes.not_nil!["kind"].string_value.should eq("greeting")

        client.delete_message(queue_url: url, receipt_handle: message.receipt_handle.not_nil!)
      ensure
        client.delete_queue(queue_url: url) rescue nil
      end
    end

    it "raises QueueDoesNotExist for an unknown queue" do
      expect_raises(AWS::SQS::QueueDoesNotExist) do
        client.get_queue_url(queue_name: Integration.unique("missing"))
      end
    end
  end
end
