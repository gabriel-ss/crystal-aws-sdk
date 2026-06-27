require "../spec_helper"
require "../../src/aws-sdk/testing"
require "../../src/aws-sdk/cloudwatchlogs"

# CloudWatch Logs `GetLogEvents` documents the duplicate-token case: "If
# you have reached the end of the stream, it returns the same token you
# passed in." Mirrors aws-sdk-cloudwatchlogs (Ruby)'s "stops paginating
# when the next tokens are fixed".

describe "AWS::CloudWatchLogs GetLogEvents pagination" do
  before_each { AWS::CloudWatchLogs::Client.reset_stubs }

  it "stops on the iteration that returns a token equal to the input token" do
    client = AWS::CloudWatchLogs::Client.new(AWS::Testing.config)
    pages = [
      AWS::CloudWatchLogs::GetLogEventsResponse.new(
        events: [AWS::CloudWatchLogs::OutputLogEvent.new(message: "Example Event 1")],
        next_forward_token: "abc",
      ),
      AWS::CloudWatchLogs::GetLogEventsResponse.new(
        events: [AWS::CloudWatchLogs::OutputLogEvent.new(message: "Example Event 2")],
        next_forward_token: "mno",
      ),
      AWS::CloudWatchLogs::GetLogEventsResponse.new(
        events: [] of AWS::CloudWatchLogs::OutputLogEvent,
        next_forward_token: "mno",
      ),
    ]
    cursor = 0
    AWS::CloudWatchLogs::Client.stub_get_log_events do |_input|
      page = pages[cursor]
      cursor += 1
      page
    end

    yielded = client.get_log_events_pages(
      AWS::CloudWatchLogs::GetLogEventsRequest.new(log_group_name: "g", log_stream_name: "s")
    ).to_a

    # The duplicate-token page is still delivered (three yields, as in Ruby).
    yielded.size.should eq(3)
    yielded.map(&.events.try(&.map(&.message!))).should eq([
      ["Example Event 1"],
      ["Example Event 2"],
      [] of String,
    ])
  end
end
