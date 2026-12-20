require "./spec_helper"

# awsQuery: a user's lifecycle with tags (lists of structures on both
# the request and the response), and a modeled error.

if Integration.enabled?
  describe "AWS::IAM integration" do
    client = AWS::IAM::Client.new(Integration.config)

    it "creates a tagged user, reads and lists it, and deletes it" do
      name = Integration.unique("crystal-sdk-test")
      client.create_user(user_name: name, tags: [AWS::IAM::Tag.new(key: "suite", value: "crystal-sdk")])
      begin
        user = client.get_user(user_name: name).user!
        user.user_name.should eq(name)
        user.arn!.should end_with(":user/#{name}")

        client.list_users.users!.map(&.user_name).should contain(name)
        client.list_user_tags(user_name: name).tags!.map { |t| {t.key, t.value} }.should eq([{"suite", "crystal-sdk"}])
      ensure
        client.delete_user(user_name: name) rescue nil
      end
    end

    it "raises NoSuchEntityException for an unknown user" do
      expect_raises(AWS::IAM::NoSuchEntityException) do
        client.get_user(user_name: Integration.unique("missing"))
      end
    end
  end
end
