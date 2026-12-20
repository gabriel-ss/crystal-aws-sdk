require "./spec_helper"

# awsJson1.1: a secret's string and binary values (the binary one is
# base64 on the wire), and a modeled error.

if Integration.enabled?
  describe "AWS::SecretsManager integration" do
    client = AWS::SecretsManager::Client.new(Integration.config)

    it "stores and reads string and binary secret values" do
      name = Integration.unique("crystal-sdk-test")
      client.create_secret(name: name, secret_string: "s3cr3t").arn.should_not be_nil
      begin
        client.get_secret_value(secret_id: name).secret_string.should eq("s3cr3t")

        client.put_secret_value(secret_id: name, secret_binary: Bytes[0, 1, 2, 255])
        client.get_secret_value(secret_id: name).secret_binary.should eq(Bytes[0, 1, 2, 255])
      ensure
        client.delete_secret(secret_id: name, force_delete_without_recovery: true) rescue nil
      end
    end

    it "raises ResourceNotFoundException for an unknown secret" do
      expect_raises(AWS::SecretsManager::ResourceNotFoundException) do
        client.get_secret_value(secret_id: Integration.unique("missing"))
      end
    end
  end
end
