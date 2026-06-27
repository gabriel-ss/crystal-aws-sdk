require "../spec_helper"
require "../support/stub_http"
require "../support/event_stream_frames"
require "../../src/aws-sdk/cloudwatchlogs"

# CloudWatch Logs `StartLiveTail` is an awsJson event-stream output over
# HTTP/1.1 (Kinesis `SubscribeToShard` needs HTTP/2 and is not emitted).
# Covers the initial-response peel and variant decode end to end.

private def build_event_frame(event_type : String, payload : Bytes, content_type : String? = "application/json") : Bytes
  EventStreamFrames.event(event_type, payload, content_type)
end

private def cwl_client
  AWS::CloudWatchLogs::Client.new(AWS::Config.new(
    region: "us-east-1",
    credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
  ))
end

describe "AWS::CloudWatchLogs StartLiveTail awsJson event-stream decode" do
  it "peels the initial-response frame, then yields variant frames" do
    body = IO::Memory.new
    body.write(build_event_frame("initial-response", "{}".to_slice))
    body.write(build_event_frame("sessionStart", {
      requestId:           "req-xyz",
      sessionId:           "session-abc",
      logGroupIdentifiers: ["arn:aws:logs:us-east-1:000:log-group:foo"],
      sampled:             false,
    }.to_json.to_slice))
    body.write(build_event_frame("sessionUpdate", {
      sessionMetadata: {sampled: false},
      sessionResults:  [] of String,
    }.to_json.to_slice))

    received = [] of AWS::CloudWatchLogs::StartLiveTailResponseStream::Type
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: 200, body: String.new(body.to_slice))
      cwl_client.start_live_tail(AWS::CloudWatchLogs::StartLiveTailRequest.new(
        log_group_identifiers: ["arn:aws:logs:us-east-1:000:log-group:foo"],
      )) do |response|
        response.response_stream!.each { |variant| received << variant }
      end
    end

    received.size.should eq(2)
    received[0].should be_a(AWS::CloudWatchLogs::StartLiveTailResponseStream::Variants::SessionStart)
    received[1].should be_a(AWS::CloudWatchLogs::StartLiveTailResponseStream::Variants::SessionUpdate)
    first = received[0].as(AWS::CloudWatchLogs::StartLiveTailResponseStream::Variants::SessionStart)
    first.value.session_id!.should eq("session-abc")
  end

  # Omitting the `initial-response` frame is valid (its members are
  # optional): the initial response is default-constructed and the first
  # frame goes to the iterator, as Rust's `try_recv_initial` does.
  it "delivers a non-initial first frame to the iterator instead of raising" do
    body = build_event_frame("sessionUpdate", %({"sessionResults":[]}).to_slice)

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: 200, body: String.new(body))
      received = [] of AWS::CloudWatchLogs::StartLiveTailResponseStream::Type
      cwl_client.start_live_tail(AWS::CloudWatchLogs::StartLiveTailRequest.new(
        log_group_identifiers: ["arn:aws:logs:us-east-1:000:log-group:foo"],
      )) do |response|
        response.response_stream!.each { |ev| received << ev }
      end
      received.size.should eq(1)
      received[0].should be_a(AWS::CloudWatchLogs::StartLiveTailResponseStream::Variants::SessionUpdate)
    end
  end
end
