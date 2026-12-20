require "./spec_helper"

# awsQuery: `GetCallerIdentity` takes no parameters and returns the
# caller's account, user ID and ARN, so a parseable response confirms
# the request → XML response loop.

if Integration.enabled?
  describe "AWS::STS integration" do
    client = AWS::STS::Client.new(Integration.config)

    it "GetCallerIdentity returns a parseable identity" do
      response = client.get_caller_identity(AWS::STS::GetCallerIdentityRequest.new)

      response.account.should_not be_nil
      response.arn.should_not be_nil
      response.user_id.should_not be_nil

      account = response.account.not_nil!
      account.matches?(/\A\d{12}\z/).should be_true
    end
  end
end
