# Umbrella file. Users don't normally `require "aws-sdk"` directly —
# the codegen tree is too large to load wholesale (compile time + memory
# both blow up). Require one service per usage:
#
#   require "aws-sdk/dynamodb"
#   require "aws-sdk/s3"
#   require "aws-sdk/lambda"
#
# Each per-service file (`src/aws-sdk/<Module>.cr`) sets up
# `AWS::<Module>::Client`,
# every operation's input/output structs, every union module, and the
# service's endpoint rule set. Construction:
#
#   client = AWS::S3::Client.new                   # uses Config.default
#   client = AWS::S3::Client.new(my_config)        # explicit config
#
# Opt into stub-friendly mocks via:
#
#   require "aws-sdk/testing"
#
# which reopens `AWS::<Module>::Client` with stub-tracking methods
# (`Client.stub_<op>`, `Client.<op>_calls`, `Client.reset_stubs`) for
# already-required service.
require "./aws-sdk/core/*"
require "./aws-sdk/models_version"
