require "json"
require "log"
require "./decoder"
require "../errors"

# The `Iterator` generated operations return for `@streaming` union outputs.
# Each frame's `:message-type` decides what happens:
#
#   "event"      → `on_event` builds the typed variant, which is yielded
#   "exception"  → `on_exception` builds the modeled error, which is raised
#   "error"      → a `ServiceError` with the frame's `:error-code` /
#                  `:error-message` is raised
#
# The procs are generated per operation, so this class knows no service types.
class AWS::Core::EventStream::EventStream(T)
  include Iterator(T)

  @decoder : Decoder
  @on_event : Proc(String, Bytes, Hash(String, HeaderValue), T?)
  @on_exception : Proc(String, Bytes, Hash(String, HeaderValue), Exception?)
  # Set only by `.stub`: `next` then drains this list instead of the decoder.
  @stub_events : Array(T | Exception)?

  def initialize(
    @decoder : Decoder,
    @on_event : Proc(String, Bytes, Hash(String, HeaderValue), T?),
    @on_exception : Proc(String, Bytes, Hash(String, HeaderValue), Exception?),
    @stub_events : Array(T | Exception)? = nil,
  )
  end

  def self.from_io(
    io : IO,
    on_event : Proc(String, Bytes, Hash(String, HeaderValue), T?),
    on_exception : Proc(String, Bytes, Hash(String, HeaderValue), Exception?),
  ) : self
    new(Decoder.new(io), on_event, on_exception)
  end

  # Test constructor: a stream over a list of variants and exceptions,
  # yielded or raised in order. Used by the `AWS::Testing` event-stream
  # stubs. The decoder is an unused placeholder.
  def self.stub(events : Array(T | Exception)) : self
    new(
      decoder: Decoder.new(::IO::Memory.new),
      on_event: ->(_type : String, _payload : Bytes, _headers : Hash(String, HeaderValue)) { nil.as(T?) },
      on_exception: ->(_type : String, _payload : Bytes, _headers : Hash(String, HeaderValue)) { nil.as(Exception?) },
      stub_events: events,
    )
  end

  def next
    if events = @stub_events
      return stop if events.empty?
      element = events.shift
      raise element if element.is_a?(Exception)
      return element
    end
    # Loop past events for which the dispatcher returns nil.
    while frame = EventFrameReader.read(@decoder, @on_exception)
      event_type = frame.event_type
      unless event_type
        raise AWS::MalformedEventStreamFrameError.new(
          "event stream `event` frame missing required `:event-type` header (wire corruption, mid-stream framing desync, or truncated server stream)"
        )
      end
      value = @on_event.call(event_type, frame.payload, frame.headers)
      return value unless value.nil?
    end
    stop
  end
end

# awsJson event-stream output: reads the `initial-response` frame and returns
# its payload, the output's non-streaming members as JSON. A modeled
# exception arriving first is raised as its type.
#
# The initial response is optional, as in Rust's `try_recv_initial`: a
# stream with no frames gives an empty payload, and a first frame that is a
# regular event is pushed back for the iterator, also giving an empty payload.
module AWS::Core::EventStream
  def self.read_initial_response!(
    decoder : Decoder,
    on_exception : Proc(String, Bytes, Hash(String, HeaderValue), Exception?),
  ) : Bytes
    frame = EventFrameReader.read(decoder, on_exception)
    return Bytes.empty unless frame
    return frame.payload if frame.event_type == "initial-response"

    decoder.push_back(frame)
    Bytes.empty
  end

  # Both the initial response and the iterator consume event frames. Any
  # exception or error frame must be raised immediately, even on the first read.
  private module EventFrameReader
    def self.read(decoder : Decoder, on_exception) : Frame?
      frame = decoder.next_frame
      return unless frame

      case message_type = frame.message_type
      when "event"
        frame
      when "exception"
        exception_type = frame.exception_type
        unless exception_type
          raise ::AWS::MalformedEventStreamFrameError.new(
            "event stream carried `exception` message-type without :exception-type header"
          )
        end
        if ex = on_exception.call(exception_type, frame.payload, frame.headers)
          raise ex
        end

        # An unknown modeled error may still carry a service code and message.
        message = frame.error_message || ::AWS::Core::EventStream.extract_payload_message(frame.payload) ||
                  "unknown modeled exception in event stream: #{exception_type}"
        raise ::AWS::ServiceError.new(message, aws_error_code: frame.error_code || exception_type)
      when "error"
        code = frame.error_code
        message = frame.error_message
        if code && message
          raise ::AWS::ServiceError.new(message, aws_error_code: code)
        end

        missing = [] of String
        missing << ":error-code" unless code
        missing << ":error-message" unless message
        raise ::AWS::MalformedEventStreamFrameError.new(
          "event stream `error` frame missing required header(s): #{missing.join(", ")} (per spec, both MUST be present)"
        )
      when nil
        raise ::AWS::MalformedEventStreamFrameError.new(
          "event stream frame missing required `:message-type` header (wire corruption, mid-stream framing desync, or truncated server stream)"
        )
      else
        raise ::AWS::MalformedEventStreamFrameError.new(
          "event stream frame carries unrecognized `:message-type=#{message_type.inspect}` (spec defines only `event` / `exception` / `error`)"
        )
      end
    end
  end

  # The top-level `Message` or `message` string of a JSON payload; nil
  # otherwise.
  def self.extract_payload_message(payload : Bytes) : String?
    return if payload.empty?
    parsed = ::JSON.parse(::String.new(payload))
    return unless parsed.as_h?
    parsed["Message"]?.try(&.as_s?) || parsed["message"]?.try(&.as_s?)
  rescue ::JSON::ParseException
    nil
  end
end
