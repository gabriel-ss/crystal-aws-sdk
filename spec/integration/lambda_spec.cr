require "compress/zip"
require "./spec_helper"

# restJson1: a function created from an in-memory zip (a blob in a JSON
# body) under an IAM role, tagged and read back through its ARN in a
# URI label, and a modeled error.

if Integration.enabled?
  describe "AWS::Lambda integration" do
    client = AWS::Lambda::Client.new(Integration.config)
    iam = AWS::IAM::Client.new(Integration.config)

    it "creates, tags, reads and deletes a function" do
      name = Integration.unique("crystal-sdk-test")
      trust = %({"Version":"2012-10-17","Statement":[{"Effect":"Allow","Principal":{"Service":"lambda.amazonaws.com"},"Action":"sts:AssumeRole"}]})
      role = iam.create_role(role_name: name, assume_role_policy_document: trust).role!.arn!

      zip = IO::Memory.new
      Compress::Zip::Writer.open(zip) do |writer|
        writer.add("index.py", "def handler(event, context):\n    return event\n")
      end

      begin
        arn = client.create_function(
          function_name: name,
          runtime: "python3.12",
          role: role,
          handler: "index.handler",
          code: AWS::Lambda::FunctionCode.new(zip_file: zip.to_slice),
        ).function_arn.not_nil!

        client.get_function(function_name: name).configuration.not_nil!.function_name.should eq(name)

        client.tag_resource(resource: arn, tags: {"suite" => "crystal-sdk"})
        client.list_tags(resource: arn).tags.not_nil!["suite"].should eq("crystal-sdk")
      ensure
        client.delete_function(function_name: name) rescue nil
        iam.delete_role(role_name: name) rescue nil
      end
    end

    it "raises ResourceNotFoundException for an unknown function" do
      expect_raises(AWS::Lambda::ResourceNotFoundException) do
        client.get_function(function_name: Integration.unique("missing"))
      end
    end
  end
end
