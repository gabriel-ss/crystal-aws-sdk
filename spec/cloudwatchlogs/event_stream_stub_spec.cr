require "../spec_helper"
require "../../src/aws-sdk/testing"
require "../../src/aws-sdk/cloudwatchlogs"

# Event-stream operations yield a response whose stream field is an
# `EventStream(T)`; a stub returns the response with
# `EventStream(T).stub([variants...])` in that slot, so no binary frames
# are needed.

describe "AWS::CloudWatchLogs event-stream stubs" do
  before_each { AWS::CloudWatchLogs::Client.reset_stubs }

  it "stubs StartLiveTail and yields the caller's block a stream that iterates the provided variants" do
    session_start = AWS::CloudWatchLogs::StartLiveTailResponseStream::Variants::SessionStart.new(
      value: AWS::CloudWatchLogs::LiveTailSessionStart.new(request_id: "req-1", session_id: "sess-1"),
    )
    session_update = AWS::CloudWatchLogs::StartLiveTailResponseStream::Variants::SessionUpdate.new(
      value: AWS::CloudWatchLogs::LiveTailSessionUpdate.new(
        session_metadata: AWS::CloudWatchLogs::LiveTailSessionMetadata.new(sampled: false),
      ),
    )

    stream = AWS::Core::EventStream::EventStream(AWS::CloudWatchLogs::StartLiveTailResponseStream::Type).stub([
      session_start.as(AWS::CloudWatchLogs::StartLiveTailResponseStream::Type | Exception),
      session_update.as(AWS::CloudWatchLogs::StartLiveTailResponseStream::Type | Exception),
    ])

    AWS::CloudWatchLogs::Client.stub_start_live_tail do |input|
      input.log_group_identifiers.should eq(["arn:aws:logs:us-east-1:1:log-group:app"])
      AWS::CloudWatchLogs::StartLiveTailResponse.new(response_stream: stream)
    end

    client = AWS::CloudWatchLogs::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKID", "secret"),
    ))

    collected = [] of AWS::CloudWatchLogs::StartLiveTailResponseStream::Type
    client.start_live_tail(AWS::CloudWatchLogs::StartLiveTailRequest.new(
      log_group_identifiers: ["arn:aws:logs:us-east-1:1:log-group:app"],
    )) do |response|
      response.response_stream.not_nil!.each { |event| collected << event }
    end

    collected.size.should eq(2)
    collected[0].should be_a(AWS::CloudWatchLogs::StartLiveTailResponseStream::Variants::SessionStart)
    collected[1].should be_a(AWS::CloudWatchLogs::StartLiveTailResponseStream::Variants::SessionUpdate)
  end

  it "raises Exception elements at their position in the stream (mirrors the wire path's exception-frame dispatch)" do
    normal_event = AWS::CloudWatchLogs::StartLiveTailResponseStream::Variants::SessionStart.new(
      value: AWS::CloudWatchLogs::LiveTailSessionStart.new(session_id: "s"),
    )
    modeled_ex = AWS::CloudWatchLogs::SessionTimeoutException.new(
      AWS::CloudWatchLogs::SessionTimeoutExceptionPayload.new(message: "session expired"),
    )

    stream = AWS::Core::EventStream::EventStream(AWS::CloudWatchLogs::StartLiveTailResponseStream::Type).stub([
      normal_event.as(AWS::CloudWatchLogs::StartLiveTailResponseStream::Type | Exception),
      modeled_ex.as(AWS::CloudWatchLogs::StartLiveTailResponseStream::Type | Exception),
    ])

    AWS::CloudWatchLogs::Client.stub_start_live_tail do |_input|
      AWS::CloudWatchLogs::StartLiveTailResponse.new(response_stream: stream)
    end

    client = AWS::CloudWatchLogs::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKID", "secret"),
    ))

    first_seen : AWS::CloudWatchLogs::StartLiveTailResponseStream::Type? = nil
    expect_raises(AWS::CloudWatchLogs::SessionTimeoutException, /session expired/) do
      client.start_live_tail(AWS::CloudWatchLogs::StartLiveTailRequest.new(
        log_group_identifiers: ["arn"],
      )) do |response|
        response.response_stream.not_nil!.each { |event| first_seen ||= event }
      end
    end
    first_seen.should be_a(AWS::CloudWatchLogs::StartLiveTailResponseStream::Variants::SessionStart)
  end
end
