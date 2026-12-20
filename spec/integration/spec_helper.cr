require "spec"
require "../../src/aws-sdk/apigateway"
require "../../src/aws-sdk/cloudwatch"
require "../../src/aws-sdk/dynamodb"
require "../../src/aws-sdk/ec2"
require "../../src/aws-sdk/iam"
require "../../src/aws-sdk/lambda"
require "../../src/aws-sdk/s3"
require "../../src/aws-sdk/secretsmanager"
require "../../src/aws-sdk/sns"
require "../../src/aws-sdk/sqs"
require "../../src/aws-sdk/sts"

# Per-protocol smoke tests against a live AWS-compatible endpoint, normally
# the AWS Emulator started by `scripts/emulator_test.sh`. Skipped unless
# `AWS_EMULATOR_TESTING` is set.
module Integration
  extend self

  def enabled? : Bool
    !ENV["AWS_EMULATOR_TESTING"]?.nil?
  end

  # Environment from the script, plus path-style S3 and no host prefixes so
  # every request goes to the single local host.
  def config : AWS::Config
    AWS::Config.default.with(force_path_style: true, disable_host_prefix_injection: true)
  end

  # Randomized so leftovers from a failed run don't collide.
  def unique(prefix : String) : String
    "#{prefix}-#{Random.new.urlsafe_base64(8).downcase.tr("_-", "ab")}"
  end
end
