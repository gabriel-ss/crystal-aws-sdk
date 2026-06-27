require "../spec_helper"
require "../support/stub_http"
require "../support/event_stream_frames"
require "../../src/aws-sdk/lambda"

# Lambda's `PayloadChunk` event targets a struct whose `payload : Bytes`
# member is the `@eventPayload`: the frame bytes are the value itself,
# not a JSON document.

private def build_event_frame(event_type : String, payload : Bytes, content_type : String? = nil) : Bytes
  EventStreamFrames.event(event_type, payload, content_type)
end

describe "Lambda InvokeWithResponseStream event-stream decode" do
  it "delivers a PayloadChunk blob @eventPayload as raw bytes (not JSON-decoded)" do
    expected_bytes = Bytes[0xDE, 0xAD, 0xBE, 0xEF, 0x00, 0xFF, 0x7F, 0x80]
    body = build_event_frame("PayloadChunk", expected_bytes)

    received : Bytes? = nil
    client = AWS::Lambda::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
    ))

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: 200, body: String.new(body))
      client.invoke_with_response_stream(AWS::Lambda::InvokeWithResponseStreamRequest.new(function_name: "my-func")) do |response|
        # The block gets the whole response; events hang off `event_stream`.
        response.event_stream.not_nil!.each do |event|
          case event
          in AWS::Lambda::InvokeWithResponseStreamResponseEvent::Variants::PayloadChunk
            received = event.value.payload
          in AWS::Lambda::InvokeWithResponseStreamResponseEvent::Variants::InvokeComplete,
             AWS::Lambda::InvokeWithResponseStreamResponseEvent::Unknown
            # Other variants — irrelevant for this test.
          end
        end
      end
    end

    received.should eq(expected_bytes)
  end

  # Lambda forwards the function's own response type in `:content-type`,
  # so blob payloads accept any value, as Go and Rust do.
  it "accepts non-octet-stream :content-type on a Blob-payload variant (matches Go/Rust)" do
    body = build_event_frame(
      "PayloadChunk",
      Bytes[0xDE, 0xAD, 0xBE, 0xEF],
      content_type: "application/json",
    )

    client = AWS::Lambda::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
    ))

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: 200, body: String.new(body))
      received = [] of Bytes
      client.invoke_with_response_stream(AWS::Lambda::InvokeWithResponseStreamRequest.new(function_name: "my-func")) do |response|
        response.event_stream.not_nil!.each do |ev|
          case ev
          in AWS::Lambda::InvokeWithResponseStreamResponseEvent::Variants::PayloadChunk
            received << ev.value.payload!
          in AWS::Lambda::InvokeWithResponseStreamResponseEvent::Variants::InvokeComplete
            # ignore
          in AWS::Lambda::InvokeWithResponseStreamResponseEvent::Unknown
            # ignore
          end
        end
      end
      received.should eq([Bytes[0xDE, 0xAD, 0xBE, 0xEF]])
    end
  end

  it "yields the Unknown variant for an unrecognized :event-type (forward-compat)" do
    # A variant the client wasn't generated for surfaces as `Unknown`.
    body = build_event_frame("FutureVariant", "anything".to_slice)

    saw_unknown = false
    client = AWS::Lambda::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
    ))

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: 200, body: String.new(body))
      client.invoke_with_response_stream(AWS::Lambda::InvokeWithResponseStreamRequest.new(function_name: "my-func")) do |response|
        response.event_stream.not_nil!.each do |event|
          case event
          in AWS::Lambda::InvokeWithResponseStreamResponseEvent::Unknown
            saw_unknown = true
          in AWS::Lambda::InvokeWithResponseStreamResponseEvent::Variants::PayloadChunk,
             AWS::Lambda::InvokeWithResponseStreamResponseEvent::Variants::InvokeComplete
            # n/a for this fixture.
          end
        end
      end
    end

    saw_unknown.should be_true
  end

  it "accepts an empty InvokeComplete frame payload (all-optional event struct)" do
    # InvokeComplete has only optional members and may arrive with an empty
    # payload, which decodes as `{}` (as Rust's `or_empty_doc` does).
    body = build_event_frame("InvokeComplete", Bytes.empty)

    received_complete = false
    client = AWS::Lambda::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
    ))

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: 200, body: String.new(body))
      client.invoke_with_response_stream(AWS::Lambda::InvokeWithResponseStreamRequest.new(function_name: "my-func")) do |response|
        response.event_stream.not_nil!.each do |event|
          case event
          in AWS::Lambda::InvokeWithResponseStreamResponseEvent::Variants::InvokeComplete
            received_complete = true
          in AWS::Lambda::InvokeWithResponseStreamResponseEvent::Variants::PayloadChunk,
             AWS::Lambda::InvokeWithResponseStreamResponseEvent::Unknown
            # n/a for this fixture.
          end
        end
      end
    end

    received_complete.should be_true
  end
end
