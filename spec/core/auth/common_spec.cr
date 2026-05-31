require "../../spec_helper"
require "../../../src/aws-sdk/core/auth"

describe AWS::Auth::Credentials do
  describe "masking" do
    it "inspect masks the secret + session token and truncates the access key" do
      creds = AWS::Auth::Credentials.new(
        access_key_id: "AKIAEXAMPLEKEY",
        secret_access_key: "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY",
        session_token: "FwoGZXIvYXdzEJfFAKETOKEN",
      )
      str = creds.inspect
      # Access key shown as its first 4 chars plus an ellipsis.
      str.should contain("AKIA…")
      str.should_not contain("AKIAEXAMPLEKEY")
      # Secret and session token fully redacted.
      str.should contain("[REDACTED]")
      str.should_not contain("wJalrXUtnFEMI")
      str.should_not contain("FwoGZXIvYXdzEJfFAKETOKEN")
    end

    it "to_s also masks (logger sinks call to_s without inspect)" do
      creds = AWS::Auth::Credentials.new(access_key_id: "AKIAEXAMPLEKEY", secret_access_key: "topsecret-key-value")
      creds.to_s.should_not contain("topsecret-key-value")
      creds.to_s.should contain("[REDACTED]")
    end
  end
end

describe "AWS::Auth.partition_default_region" do
  it "maps each partition to a region of its own, and nothing else" do
    {
      "aws"        => "us-east-1",
      "aws-cn"     => "cn-north-1",
      "aws-us-gov" => "us-gov-west-1",
      "aws-iso"    => "us-iso-east-1",
      "aws-iso-b"  => "us-isob-east-1",
      "aws-iso-e"  => "eu-isoe-west-1",
      "aws-iso-f"  => "us-isof-south-1",
      "aws-eusc"   => "eusc-de-east-1",
      "aws-mars"   => nil,
    }.each do |partition, region|
      AWS::Auth.partition_default_region("arn:#{partition}:iam::123:role/T").should eq(region)
    end
    AWS::Auth.partition_default_region("not-an-arn").should be_nil
    AWS::Auth.partition_default_region("").should be_nil
    AWS::Auth.partition_default_region(nil).should be_nil
  end
end
