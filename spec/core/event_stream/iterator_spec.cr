require "../../spec_helper"
require "../../support/event_stream_frames"
require "../../../src/aws-sdk/core/event_stream/iterator"

private def build_frame(headers : Hash(String, AWS::Core::EventStream::HeaderValue), payload : Bytes) : Bytes
  EventStreamFrames.build(headers, payload)
end

describe AWS::Core::EventStream::EventStream do
  it "yields event-type messages as the dispatched type" do
    headers_a = {
      ":message-type" => "event".as(AWS::Core::EventStream::HeaderValue),
      ":event-type"   => "chunk".as(AWS::Core::EventStream::HeaderValue),
    }
    headers_b = {
      ":message-type" => "event".as(AWS::Core::EventStream::HeaderValue),
      ":event-type"   => "chunk".as(AWS::Core::EventStream::HeaderValue),
    }
    io = IO::Memory.new
    io.write(build_frame(headers_a, "one".to_slice))
    io.write(build_frame(headers_b, "two".to_slice))
    io.rewind

    on_event = ->(event_type : String, payload : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) {
      event_type == "chunk" ? String.new(payload).as(String?) : nil
    }
    on_exception = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(Exception?) }

    stream = AWS::Core::EventStream::EventStream(String).from_io(io, on_event, on_exception)
    stream.to_a.should eq(["one", "two"])
  end

  it "skips event-type messages the dispatcher returns nil for (forward compat)" do
    io = IO::Memory.new
    io.write(build_frame({
      ":message-type" => "event".as(AWS::Core::EventStream::HeaderValue),
      ":event-type"   => "future_variant".as(AWS::Core::EventStream::HeaderValue),
    }, "skip".to_slice))
    io.write(build_frame({
      ":message-type" => "event".as(AWS::Core::EventStream::HeaderValue),
      ":event-type"   => "known".as(AWS::Core::EventStream::HeaderValue),
    }, "yield".to_slice))
    io.rewind

    on_event = ->(event_type : String, payload : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) {
      event_type == "known" ? String.new(payload).as(String?) : nil
    }
    on_exception = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(Exception?) }

    stream = AWS::Core::EventStream::EventStream(String).from_io(io, on_event, on_exception)
    stream.to_a.should eq(["yield"])
  end

  it "raises on `:message-type=exception` with the dispatched exception" do
    headers = {
      ":message-type"   => "exception".as(AWS::Core::EventStream::HeaderValue),
      ":exception-type" => "ModelStreamErrorException".as(AWS::Core::EventStream::HeaderValue),
    }
    io = IO::Memory.new(build_frame(headers, %({"message":"too long"}).to_slice))

    on_event = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(String?) }
    sentinel = ArgumentError.new("modeled")
    on_exception = ->(exception_type : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) {
      exception_type == "ModelStreamErrorException" ? sentinel.as(Exception?) : nil
    }
    stream = AWS::Core::EventStream::EventStream(String).from_io(io, on_event, on_exception)
    raised = expect_raises(ArgumentError) { stream.next }
    raised.should be(sentinel)
  end

  it "raises MalformedEventStreamFrameError when `:message-type=exception` has no `:exception-type` header" do
    # Exception frames must carry `:exception-type`. A missing one is frame
    # corruption, raised as a transport error so it can't be confused with a
    # modeled "InvalidEventStream" service error.
    headers = {":message-type" => "exception".as(AWS::Core::EventStream::HeaderValue)}
    io = IO::Memory.new(build_frame(headers, Bytes.empty))

    on_event = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(String?) }
    on_exception = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(Exception?) }
    stream = AWS::Core::EventStream::EventStream(String).from_io(io, on_event, on_exception)
    expect_raises(AWS::MalformedEventStreamFrameError, /without :exception-type/) { stream.next }
  end

  it "falls back to a generic ServiceError when `:exception-type` is unknown to the dispatcher" do
    # An exception type the SDK wasn't generated with still surfaces its name,
    # without the modeled fields.
    headers = {
      ":message-type"   => "exception".as(AWS::Core::EventStream::HeaderValue),
      ":exception-type" => "FutureExceptionVariant".as(AWS::Core::EventStream::HeaderValue),
    }
    io = IO::Memory.new(build_frame(headers, Bytes.empty))

    on_event = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(String?) }
    on_exception = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(Exception?) }
    stream = AWS::Core::EventStream::EventStream(String).from_io(io, on_event, on_exception)
    raised = expect_raises(AWS::ServiceError, /unknown modeled exception/) { stream.next }
    raised.aws_error_code.should eq("FutureExceptionVariant")
  end

  it "lifts `:error-message` and `:error-code` headers into the unknown-exception fallback" do
    # `:error-message` becomes the message and `:error-code` the
    # `aws_error_code`.
    headers = {
      ":message-type"   => "exception".as(AWS::Core::EventStream::HeaderValue),
      ":exception-type" => "FutureExceptionVariant".as(AWS::Core::EventStream::HeaderValue),
      ":error-code"     => "ThrottlingException".as(AWS::Core::EventStream::HeaderValue),
      ":error-message"  => "slow down".as(AWS::Core::EventStream::HeaderValue),
    }
    io = IO::Memory.new(build_frame(headers, Bytes.empty))

    on_event = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(String?) }
    on_exception = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(Exception?) }
    stream = AWS::Core::EventStream::EventStream(String).from_io(io, on_event, on_exception)
    raised = expect_raises(AWS::ServiceError, /slow down/) { stream.next }
    raised.aws_error_code.should eq("ThrottlingException")
  end

  it "lifts `message`/`Message` from a JSON payload on the unknown-exception fallback" do
    # Without `:error-message`, a JSON payload's `Message` / `message` is used.
    # Best-effort: non-JSON or a missing field gives the default text.
    headers = {
      ":message-type"   => "exception".as(AWS::Core::EventStream::HeaderValue),
      ":exception-type" => "FutureExceptionVariant".as(AWS::Core::EventStream::HeaderValue),
    }
    io = IO::Memory.new(build_frame(headers, %({"Message": "rate exceeded"}).to_slice))

    on_event = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(String?) }
    on_exception = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(Exception?) }
    stream = AWS::Core::EventStream::EventStream(String).from_io(io, on_event, on_exception)
    raised = expect_raises(AWS::ServiceError, /rate exceeded/) { stream.next }
    raised.aws_error_code.should eq("FutureExceptionVariant")
  end

  it "raises MalformedEventStreamFrameError on `event` frames missing `:event-type`" do
    # The spec requires `:event-type` on event frames; skipping would look like
    # a heartbeat.
    io = IO::Memory.new(build_frame({":message-type" => "event".as(AWS::Core::EventStream::HeaderValue)}, "no-type".to_slice))
    on_event = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(String?) }
    on_exception = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(Exception?) }
    stream = AWS::Core::EventStream::EventStream(String).from_io(io, on_event, on_exception)
    expect_raises(AWS::MalformedEventStreamFrameError, /missing required `:event-type`/) { stream.next }
  end

  # Unlike event types, message types form a closed set. A malformed frame
  # must be reported consistently, even before an initial response.
  {
    {"future_variant", /unrecognized.*future_variant.*spec defines only/},
    {nil, /missing required `:message-type` header.*wire corruption/},
  }.each do |message_type, diagnostic|
    it "reports the same error for :message-type=#{message_type.inspect} on initial read and iteration" do
      headers = {} of String => AWS::Core::EventStream::HeaderValue
      headers[":message-type"] = message_type if message_type
      bytes = build_frame(headers, Bytes.empty)
      on_event = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(String?) }
      on_exception = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(Exception?) }

      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(bytes))
      initial = expect_raises(AWS::MalformedEventStreamFrameError, diagnostic) do
        AWS::Core::EventStream.read_initial_response!(decoder, on_exception)
      end
      stream = AWS::Core::EventStream::EventStream(String).from_io(IO::Memory.new(bytes), on_event, on_exception)
      error = expect_raises(AWS::MalformedEventStreamFrameError) { stream.next }
      error.message.should eq(initial.message)
    end
  end

  it "raises a generic ServiceError on `:message-type=error`" do
    headers = {
      ":message-type"  => "error".as(AWS::Core::EventStream::HeaderValue),
      ":error-code"    => "ThrottlingException".as(AWS::Core::EventStream::HeaderValue),
      ":error-message" => "slow down".as(AWS::Core::EventStream::HeaderValue),
    }
    io = IO::Memory.new(build_frame(headers, Bytes.empty))

    on_event = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(String?) }
    on_exception = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(Exception?) }
    stream = AWS::Core::EventStream::EventStream(String).from_io(io, on_event, on_exception)
    raised = expect_raises(AWS::ServiceError, /slow down/) { stream.next }
    raised.aws_error_code.should eq("ThrottlingException")
  end

  # The spec requires both `:error-code` and `:error-message` on `error` frames.
  it "raises MalformedEventStreamFrameError when an `error` frame is missing `:error-code`" do
    headers = {
      ":message-type"  => "error".as(AWS::Core::EventStream::HeaderValue),
      ":error-message" => "slow down".as(AWS::Core::EventStream::HeaderValue),
    }
    io = IO::Memory.new(build_frame(headers, Bytes.empty))

    on_event = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(String?) }
    on_exception = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(Exception?) }
    stream = AWS::Core::EventStream::EventStream(String).from_io(io, on_event, on_exception)
    expect_raises(AWS::MalformedEventStreamFrameError, /:error-code/) { stream.next }
  end

  it "raises MalformedEventStreamFrameError when an `error` frame is missing `:error-message`" do
    headers = {
      ":message-type" => "error".as(AWS::Core::EventStream::HeaderValue),
      ":error-code"   => "ThrottlingException".as(AWS::Core::EventStream::HeaderValue),
    }
    io = IO::Memory.new(build_frame(headers, Bytes.empty))

    on_event = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(String?) }
    on_exception = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(Exception?) }
    stream = AWS::Core::EventStream::EventStream(String).from_io(io, on_event, on_exception)
    expect_raises(AWS::MalformedEventStreamFrameError, /:error-message/) { stream.next }
  end
end

describe AWS::Core::EventStream do
  describe ".read_initial_response!" do
    it "read_initial_response! treats a zero-frame stream as empty (clean EOF, no MalformedEventStreamFrameError)" do
      # Initial-response members are all optional, so a stream with no frames is
      # valid. Rust's `try_recv_initial` also returns `Ok(None)`.
      io = IO::Memory.new
      decoder = AWS::Core::EventStream::Decoder.new(io)
      on_exception = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(Exception?) }
      result = AWS::Core::EventStream.read_initial_response!(decoder, on_exception)
      result.should eq(Bytes.empty)
    end

    it "raises an unknown exception before the initial response with its wire code and payload message" do
      headers = {
        ":message-type"   => "exception",
        ":exception-type" => "FutureException",
        ":error-code"     => "ThrottlingException",
      } of String => AWS::Core::EventStream::HeaderValue
      bytes = build_frame(headers, %({"message":"slow down"}).to_slice)
      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(bytes))
      on_exception = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(Exception?) }

      raised = expect_raises(AWS::ServiceError, /slow down/) do
        AWS::Core::EventStream.read_initial_response!(decoder, on_exception)
      end
      raised.aws_error_code.should eq("ThrottlingException")
    end

    it "reports both missing headers on a malformed first error frame" do
      headers = {":message-type" => "error"} of String => AWS::Core::EventStream::HeaderValue
      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(build_frame(headers, Bytes.empty)))
      on_exception = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(Exception?) }

      expect_raises(AWS::MalformedEventStreamFrameError, /:error-code, :error-message/) do
        AWS::Core::EventStream.read_initial_response!(decoder, on_exception)
      end
    end
  end
end
