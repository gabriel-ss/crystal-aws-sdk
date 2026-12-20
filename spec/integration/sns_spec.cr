require "./spec_helper"

# awsQuery: a topic's lifecycle, its attribute map (an XML map in the
# response), a publish with message attributes, and a modeled error.

if Integration.enabled?
  describe "AWS::SNS integration" do
    client = AWS::SNS::Client.new(Integration.config)

    it "creates a topic, sets an attribute, publishes, and deletes it" do
      name = Integration.unique("crystal-sdk-test")
      arn = client.create_topic(name: name, tags: [AWS::SNS::Tag.new(key: "suite", value: "crystal-sdk")]).topic_arn.not_nil!
      begin
        client.set_topic_attributes(topic_arn: arn, attribute_name: "DisplayName", attribute_value: "Crystal SDK")
        client.get_topic_attributes(topic_arn: arn).attributes.not_nil!["DisplayName"].should eq("Crystal SDK")

        client.list_topics.topics.not_nil!.map(&.topic_arn).should contain(arn)

        published = client.publish(
          topic_arn: arn,
          message: "hello",
          message_attributes: {"kind" => AWS::SNS::MessageAttributeValue.new(data_type: "String", string_value: "greeting")},
        )
        published.message_id.should_not be_nil
      ensure
        client.delete_topic(topic_arn: arn) rescue nil
      end
    end

    it "raises NotFoundException for a deleted topic" do
      arn = client.create_topic(name: Integration.unique("crystal-sdk-test")).topic_arn.not_nil!
      client.delete_topic(topic_arn: arn)
      expect_raises(AWS::SNS::NotFoundException) do
        client.get_topic_attributes(topic_arn: arn)
      end
    end
  end
end
