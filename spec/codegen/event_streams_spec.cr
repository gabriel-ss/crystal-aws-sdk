require "../spec_helper"
require "../support/stub_http"
require "../support/event_stream_frames"
require "../../src/aws-sdk/bedrockruntime"
require "../../src/aws-sdk/cloudwatchlogs"
require "../../src/aws-sdk/kinesis"
require "../../src/aws-sdk/s3"

# Event-stream ops pass `response_streaming: true` so
# `ResponseChecksumMiddleware` skips buffered-body validation; the body is
# consumed as a stream.
describe "event-stream operations emit response_streaming flag" do
  it "S3 SelectObjectContent" do
    src = ::File.read("#{__DIR__}/../../src/aws-sdk/s3/client.cr")
    line = src.lines.find! { |l| l.includes?("stream_exec(") && l.includes?("\"SelectObjectContent\"") }
    line.should contain("response_streaming: true")
  end

  it "BedrockRuntime ConverseStream" do
    src = ::File.read("#{__DIR__}/../../src/aws-sdk/bedrockruntime/client.cr")
    line = src.lines.find! { |l| l.includes?("stream_exec(") && l.includes?("\"ConverseStream\"") }
    line.should contain("response_streaming: true")
  end
end

# `SubscribeToShard` requires HTTP/2, which stdlib `HTTP::Client` lacks, so
# it is not emitted (`HTTP2_REQUIRED_OPS`).
describe "Kinesis::SubscribeToShard" do
  it "is not generated" do
    has_method = {{ AWS::Kinesis::Client.methods.any? { |m| m.name.stringify == "subscribe_to_shard" } }}
    has_method.should be_false
    AWS::Kinesis::Client::OPERATIONS.any? { |op| op[:name] == :subscribe_to_shard }.should be_false
  end
end

# A modeled event-stream exception whose members are all optional may
# arrive with a zero-byte payload, which decodes as `{}`. Its code comes
# from the `:exception-type` header.

private def frame(headers : Hash(String, String), payload : Bytes = Bytes.empty) : Bytes
  EventStreamFrames.build(headers, payload)
end

describe "event-stream exception frames" do
  it "raises the modeled error, with its code, for an exception frame without a payload" do
    body = IO::Memory.new
    body.write(frame({":message-type" => "event", ":event-type" => "initial-response", ":content-type" => "application/json"}, "{}".to_slice))
    body.write(frame({":message-type" => "exception", ":exception-type" => "SessionTimeoutException"}))

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: 200, body: String.new(body.to_slice))
      client = AWS::CloudWatchLogs::Client.new(AWS::Testing.config)
      error = expect_raises(AWS::CloudWatchLogs::SessionTimeoutException) do
        client.start_live_tail(AWS::CloudWatchLogs::StartLiveTailRequest.new(log_group_identifiers: ["arn"])) do |response|
          response.response_stream!.each { }
        end
      end
      error.aws_error_code.should eq("SessionTimeoutException")
    end
  end
end

# `from_event_stream_response` is emitted only for output-reachable shapes,
# not for input shapes that embed a `@streaming` union (bidirectional requests).

# Returns the class's text up to the next class/struct/module declaration in
# the per-service `shapes.cr`.
private def slice_class_body(src : String, class_name : String) : String
  start = src.index!("class #{class_name}")
  remainder = src[start..]
  # The next declaration may be at column 0 or indented two spaces.
  next_decl = remainder[1..].index(/^(?:  )?(class|struct|module) /m)
  next_decl.nil? ? remainder : remainder[0, next_decl + 1]
end

describe "event-stream from_response emission" do
  it "input-only bidirectional request shape has no from_event_stream_response" do
    src = ::File.read("#{__DIR__}/../../src/aws-sdk/bedrockruntime/shapes.cr")
    slice_class_body(src, "InvokeModelWithBidirectionalStreamRequest").should_not contain("from_event_stream_response")
  end

  it "output shape that DOES model an event stream still emits from_event_stream_response" do
    # Unidirectional response stream, dispatched over HTTP/1.1.
    src = ::File.read("#{__DIR__}/../../src/aws-sdk/bedrockruntime/shapes.cr")
    slice_class_body(src, "InvokeModelWithResponseStreamResponse").should contain("def self.from_event_stream_response")
  end
end

# `from_streaming_response` is emitted only for output-reachable shapes:
# input shapes with streaming members (S3 `PutObjectRequest.body`) never
# come back over the wire.
describe "streaming reachability gate" do
  it "S3 PutObjectRequest (input-only) does NOT carry from_streaming_response" do
    AWS::S3::PutObjectRequest.responds_to?(:from_streaming_response).should be_false
  end

  it "S3 UploadPartRequest (input-only) does NOT carry from_streaming_response" do
    AWS::S3::UploadPartRequest.responds_to?(:from_streaming_response).should be_false
  end

  it "S3 GetObjectResponse (output) keeps from_streaming_response" do
    AWS::S3::GetObjectResponse.responds_to?(:from_streaming_response).should be_true
  end
end
