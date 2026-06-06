require "../../spec_helper"
require "../../support/event_stream_frames"
require "digest/crc32"
require "../../../src/aws-sdk/core/event_stream/decoder"
require "../../../src/aws-sdk/core/event_stream/iterator"

private def build_frame(headers : Hash(String, AWS::Core::EventStream::HeaderValue), payload : Bytes) : Bytes
  EventStreamFrames.build(headers, payload)
end

private def build_raw_frame(header_bytes : Bytes, payload : Bytes) : Bytes
  EventStreamFrames.build_raw(header_bytes, payload)
end

private class ResetAfterPreludeIO < IO
  def initialize(prefix : Bytes)
    @source = IO::Memory.new
    @source.write(prefix)
    @source.rewind
  end

  def read(slice : Bytes) : Int32
    remaining = @source.bytesize - @source.pos
    if remaining <= 0
      raise ::IO::Error.new("simulated TCP RST")
    end
    @source.read(slice)
  end

  def write(slice : Bytes) : Nil
    raise "read-only"
  end
end

describe AWS::Core::EventStream::Decoder do
  it "decodes a minimal frame with one string header and a payload" do
    headers = {":message-type" => "event".as(AWS::Core::EventStream::HeaderValue)}
    payload = "hello".to_slice
    bytes = build_frame(headers, payload)

    decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(bytes))
    frame = decoder.next_frame.not_nil!
    frame.headers[":message-type"].should eq("event")
    String.new(frame.payload).should eq("hello")
  end

  it "returns nil on a cleanly closed stream" do
    decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new)
    decoder.next_frame.should be_nil
  end

  it "decodes multiple back-to-back frames" do
    payloads = ["one", "two", "three"]
    io = IO::Memory.new
    payloads.each do |p|
      io.write(build_frame({":message-type" => "event".as(AWS::Core::EventStream::HeaderValue)}, p.to_slice))
    end
    io.rewind

    decoder = AWS::Core::EventStream::Decoder.new(io)
    payloads.each do |expected|
      frame = decoder.next_frame.not_nil!
      String.new(frame.payload).should eq(expected)
    end
    decoder.next_frame.should be_nil
  end

  describe "header value types" do
    it "wraps Time.unix_ms's ArgumentError as DecodeError on an out-of-range timestamp header" do
      # `Time.unix_ms` raises `ArgumentError` outside `Time`'s range; the decoder
      # wraps it as `DecodeError`. Tag 8 (timestamp) with `Int64::MAX` ms.
      header_io = ::IO::Memory.new
      name = "ts".to_slice
      header_io.write_byte(name.size.to_u8)
      header_io.write(name)
      header_io.write_byte(8_u8) # type tag: timestamp
      header_io.write_bytes(Int64::MAX, ::IO::ByteFormat::BigEndian)
      header_bytes = header_io.to_slice

      payload = Bytes.empty
      total = 12 + header_bytes.size + payload.size + 4
      io = ::IO::Memory.new
      io.write_bytes(total.to_u32, ::IO::ByteFormat::BigEndian)
      io.write_bytes(header_bytes.size.to_u32, ::IO::ByteFormat::BigEndian)
      io.write_bytes(::Digest::CRC32.checksum(io.to_slice).to_u32, ::IO::ByteFormat::BigEndian)
      io.write(header_bytes)
      io.write(payload)
      io.write_bytes(::Digest::CRC32.checksum(io.to_slice).to_u32, ::IO::ByteFormat::BigEndian)

      decoder = AWS::Core::EventStream::Decoder.new(::IO::Memory.new(io.to_slice))
      expect_raises(AWS::Core::EventStream::DecodeError, /timestamp header value.*outside representable range/) do
        decoder.next_frame
      end
    end

    it "round-trips every header type the spec defines" do
      uuid = UUID.random
      now = Time.unix_ms(1_700_000_000_123_i64)
      headers = {
        "bool_t".as(String) => true.as(AWS::Core::EventStream::HeaderValue),
        "bool_f"            => false.as(AWS::Core::EventStream::HeaderValue),
        "byte"              => 42_i8.as(AWS::Core::EventStream::HeaderValue),
        "i16"               => 1234_i16.as(AWS::Core::EventStream::HeaderValue),
        "i32"               => -1_i32.as(AWS::Core::EventStream::HeaderValue),
        "i64"               => 9_000_000_000_i64.as(AWS::Core::EventStream::HeaderValue),
        "bytes"             => Bytes[1_u8, 2_u8, 3_u8].as(AWS::Core::EventStream::HeaderValue),
        "string"            => "héllo".as(AWS::Core::EventStream::HeaderValue),
        "time"              => now.as(AWS::Core::EventStream::HeaderValue),
        "uuid"              => uuid.as(AWS::Core::EventStream::HeaderValue),
      }
      bytes = build_frame(headers, Bytes.empty)
      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(bytes))
      frame = decoder.next_frame.not_nil!

      frame.headers["bool_t"].should be_true
      frame.headers["bool_f"].should be_false
      frame.headers["byte"].should eq(42_i8)
      frame.headers["i16"].should eq(1234_i16)
      frame.headers["i32"].should eq(-1_i32)
      frame.headers["i64"].should eq(9_000_000_000_i64)
      frame.headers["bytes"].should eq(Bytes[1_u8, 2_u8, 3_u8])
      frame.headers["string"].should eq("héllo")
      frame.headers["time"].should eq(now)
      frame.headers["uuid"].should eq(uuid)
    end
  end

  describe "convenience accessors" do
    it "exposes standard `:`-prefixed headers as typed methods" do
      headers = {
        ":message-type" => "event".as(AWS::Core::EventStream::HeaderValue),
        ":event-type"   => "chunk".as(AWS::Core::EventStream::HeaderValue),
        ":content-type" => "application/json".as(AWS::Core::EventStream::HeaderValue),
      }
      bytes = build_frame(headers, Bytes.empty)
      frame = AWS::Core::EventStream::Decoder.new(IO::Memory.new(bytes)).next_frame.not_nil!
      frame.message_type.should eq("event")
      frame.event_type.should eq("chunk")
      frame.content_type.should eq("application/json")
      frame.exception_type.should be_nil
    end
  end

  describe "error cases" do
    it "raises on a bad prelude CRC" do
      headers = {":message-type" => "event".as(AWS::Core::EventStream::HeaderValue)}
      bytes = build_frame(headers, "x".to_slice)
      # Flip a total-length bit, leaving the prelude CRC stale.
      bytes[3] = (bytes[3] ^ 0xFF).to_u8

      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(bytes))
      expect_raises(AWS::Core::EventStream::DecodeError, /prelude CRC32 mismatch/) do
        decoder.next_frame
      end
    end

    it "raises on a bad message CRC" do
      headers = {":message-type" => "event".as(AWS::Core::EventStream::HeaderValue)}
      bytes = build_frame(headers, "hello".to_slice)
      # Flip a payload byte: prelude valid, message CRC broken.
      bytes[bytes.size - 5] = (bytes[bytes.size - 5] ^ 0xFF).to_u8

      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(bytes))
      expect_raises(AWS::Core::EventStream::DecodeError, /message CRC32 mismatch/) do
        decoder.next_frame
      end
    end

    it "raises on an unknown header type tag" do
      # Type tag 99 is not in the spec.
      header_bytes = IO::Memory.new
      header_bytes.write_byte(1_u8) # name length
      header_bytes.write_byte('x'.ord.to_u8)
      header_bytes.write_byte(99_u8) # unknown type
      hdrs = header_bytes.to_slice
      payload = Bytes.empty
      total = 12 + hdrs.size + payload.size + 4
      io = IO::Memory.new
      io.write_bytes(total.to_u32, IO::ByteFormat::BigEndian)
      io.write_bytes(hdrs.size.to_u32, IO::ByteFormat::BigEndian)
      io.write_bytes(Digest::CRC32.checksum(io.to_slice).to_u32, IO::ByteFormat::BigEndian)
      io.write(hdrs)
      io.write_bytes(Digest::CRC32.checksum(io.to_slice).to_u32, IO::ByteFormat::BigEndian)

      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(io.to_slice))
      expect_raises(AWS::Core::EventStream::DecodeError, /unknown header type tag 99/) do
        decoder.next_frame
      end
    end

    # The event-stream spec's size limits bind services: "Clients MUST NOT
    # validate them." Only structural arithmetic guards remain, so
    # `remainder_size` can't underflow.

    it "raises DecodeError on mid-prelude EOF (1-11 bytes consumed before EOS)" do
      # A partial prelude must not look like a clean end of stream.
      partial = Bytes[1, 2, 3, 4, 5]
      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(partial))
      ex = expect_raises(AWS::Core::EventStream::DecodeError, /truncated prelude/) do
        decoder.next_frame
      end
      ex.message.not_nil!.should contain("partial frame header")
    end

    it "wraps mid-frame EOF into a DecodeError naming the truncation" do
      # Carries the expected vs. got byte count.
      headers = {":message-type" => "event".as(AWS::Core::EventStream::HeaderValue)}
      bytes = build_frame(headers, "hello".to_slice)
      truncated = bytes[0, bytes.size - 4]
      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(truncated))
      ex = expect_raises(AWS::Core::EventStream::DecodeError, /truncated frame/) do
        decoder.next_frame
      end
      ex.message.not_nil!.should contain("before EOF")
    end

    it "accepts a frame with more than 128 headers (spec has no count cap)" do
      # The spec limits only the encoded header bytes (128 KiB), not the count.
      headers = {} of String => AWS::Core::EventStream::HeaderValue
      (1..129).each do |i|
        headers["h#{i}"] = true.as(AWS::Core::EventStream::HeaderValue)
      end
      bytes = build_frame(headers, Bytes.empty)
      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(bytes))
      frame = decoder.next_frame.not_nil!
      frame.headers.size.should eq(129)
    end

    it "decodes a large frame comfortably above the spec's payload limit (no client-side size cap)" do
      # The 24 MB payload / 128 KiB header limits are service-side; the decoder
      # streams into a growable buffer, as the Go, Rust, and Ruby SDKs do.
      payload = Bytes.new(40 * 1024 * 1024) # 40 MiB — well above the spec limit, still legal on the wire
      headers = {":message-type" => "event".as(AWS::Core::EventStream::HeaderValue)}
      bytes = build_frame(headers, payload)
      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(bytes))
      frame = decoder.next_frame.not_nil!
      frame.payload.size.should eq(payload.size)
    end

    it "rejects a total_length above Int32::MAX (arithmetic-overflow guard)" do
      # Wire `total_length` is UInt32 but buffer sizing uses Int32; larger values
      # are corruption and raise `DecodeError`, not `OverflowError`.
      io = IO::Memory.new
      total_length = 0xFFFFFFF0_u32 # far above Int32::MAX
      headers_length = 0_u32
      io.write_bytes(total_length, IO::ByteFormat::BigEndian)
      io.write_bytes(headers_length, IO::ByteFormat::BigEndian)
      io.write_bytes(::Digest::CRC32.checksum(io.to_slice).to_u32, IO::ByteFormat::BigEndian)
      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(io.to_slice))
      expect_raises(AWS::Core::EventStream::DecodeError, /exceeds Int32::MAX/) do
        decoder.next_frame
      end
    end

    it "surfaces mid-frame IO::Error unchanged (transport vs framing taxonomy)" do
      # A transport failure mid-frame stays `IO::Error`, distinct from
      # `DecodeError` for framing corruption, as `next_frame` documents.
      headers = {":message-type" => "event".as(AWS::Core::EventStream::HeaderValue)}
      payload = "0" * 4096
      bytes = build_frame(headers, payload.to_slice)

      inner = ResetAfterPreludeIO.new(bytes[0, 40])
      decoder = AWS::Core::EventStream::Decoder.new(inner)
      expect_raises(::IO::Error, /simulated TCP RST/) do
        decoder.next_frame
      end
    end

    it "does not allocate the size a prelude overclaims" do
      # DoS guard: an overclaimed `total_length` must not allocate the declared
      # size. Streaming via `IO.copy` bounds memory by the bytes on the wire,
      # then raises `DecodeError` for the truncation.
      io = IO::Memory.new
      total_length = 100_000_000_u32 # ~95 MiB declared
      headers_length = 0_u32
      io.write_bytes(total_length, IO::ByteFormat::BigEndian)
      io.write_bytes(headers_length, IO::ByteFormat::BigEndian)
      io.write_bytes(::Digest::CRC32.checksum(io.to_slice).to_u32, IO::ByteFormat::BigEndian)
      # Only 16 bytes follow the prelude.
      io.write(Bytes.new(16))

      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(io.to_slice))
      allocated = GC.stats.total_bytes
      expect_raises(AWS::Core::EventStream::DecodeError, /truncated frame/) do
        decoder.next_frame
      end
      (GC.stats.total_bytes - allocated).should be < 10_000_000
    end

    it "still rejects a headers_length that overruns the declared total_length (structural sanity)" do
      # A structural guard, not a size limit: `headers_length` must fit in
      # `total_length - PRELUDE - trailer_crc`, or the header parser would walk
      # into the payload.
      io = IO::Memory.new
      total_length = 50_u32    # prelude(12) + headers + payload(0) + crc(4) = 50, so headers_room = 34
      headers_length = 200_u32 # past the structural fit (34)
      io.write_bytes(total_length, IO::ByteFormat::BigEndian)
      io.write_bytes(headers_length, IO::ByteFormat::BigEndian)
      io.write_bytes(::Digest::CRC32.checksum(io.to_slice).to_u32, IO::ByteFormat::BigEndian)
      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(io.to_slice))
      expect_raises(AWS::Core::EventStream::DecodeError, /doesn't fit/) do
        decoder.next_frame
      end
    end

    it "rejects a total_length smaller than an empty frame" do
      io = IO::Memory.new
      io.write_bytes(10_u32, IO::ByteFormat::BigEndian)
      io.write_bytes(0_u32, IO::ByteFormat::BigEndian)
      io.write_bytes(::Digest::CRC32.checksum(io.to_slice).to_u32, IO::ByteFormat::BigEndian)
      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(io.to_slice))
      expect_raises(AWS::Core::EventStream::DecodeError, /total length 10 smaller than minimum/) do
        decoder.next_frame
      end
    end

    it "rejects a header value cut short by the headers segment" do
      # Name "x", type 4 (int32), then two of its four bytes.
      bytes = build_raw_frame(Bytes[0x01, 0x78, 0x04, 0x00, 0x00], Bytes.empty)
      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(bytes))
      expect_raises(AWS::Core::EventStream::DecodeError, /int32 header value extends past headers segment/) do
        decoder.next_frame
      end
    end

    it "accepts header names up to uint8 max" do
      # The wire field is uint8, as Go's `maxHeaderNameLen = 255`.
      headers = {} of String => AWS::Core::EventStream::HeaderValue
      headers["x" * 255] = true.as(AWS::Core::EventStream::HeaderValue)
      bytes = build_frame(headers, Bytes.empty)
      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(bytes))
      frame = decoder.next_frame.not_nil!
      frame.headers.keys.should eq(["x" * 255])
    end

    it "rejects a zero-length header name (spec requires name >= 1 byte)" do
      # The spec requires header names of at least one byte.
      header_bytes = IO::Memory.new
      header_bytes.write_byte(0_u8) # name length = 0 (malformed)
      header_bytes.write_byte(0_u8) # type = bool_true (any value)
      hdrs = header_bytes.to_slice
      total = 12 + hdrs.size + 0 + 4
      io = IO::Memory.new
      io.write_bytes(total.to_u32, IO::ByteFormat::BigEndian)
      io.write_bytes(hdrs.size.to_u32, IO::ByteFormat::BigEndian)
      io.write_bytes(Digest::CRC32.checksum(io.to_slice).to_u32, IO::ByteFormat::BigEndian)
      io.write(hdrs)
      io.write_bytes(Digest::CRC32.checksum(io.to_slice).to_u32, IO::ByteFormat::BigEndian)

      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(io.to_slice))
      expect_raises(AWS::Core::EventStream::DecodeError, /header name length must be at least 1 byte/) do
        decoder.next_frame
      end
    end

    it "rejects a duplicate header name within one frame" do
      # Headers are a map; the Python reference decoder raises `DuplicateHeader`.
      header_bytes = IO::Memory.new
      # First header: name "x", type bool_true
      header_bytes.write_byte(1_u8)
      header_bytes.write_byte('x'.ord.to_u8)
      header_bytes.write_byte(0_u8) # bool_true
      # Duplicate "x"
      header_bytes.write_byte(1_u8)
      header_bytes.write_byte('x'.ord.to_u8)
      header_bytes.write_byte(0_u8)
      hdrs = header_bytes.to_slice
      total = 12 + hdrs.size + 0 + 4
      io = IO::Memory.new
      io.write_bytes(total.to_u32, IO::ByteFormat::BigEndian)
      io.write_bytes(hdrs.size.to_u32, IO::ByteFormat::BigEndian)
      io.write_bytes(Digest::CRC32.checksum(io.to_slice).to_u32, IO::ByteFormat::BigEndian)
      io.write(hdrs)
      io.write_bytes(Digest::CRC32.checksum(io.to_slice).to_u32, IO::ByteFormat::BigEndian)

      decoder = AWS::Core::EventStream::Decoder.new(IO::Memory.new(io.to_slice))
      expect_raises(AWS::Core::EventStream::DecodeError, /duplicate header name "x"/) do
        decoder.next_frame
      end
    end

    # The spec requires UTF-8 header names and string values.
    it "rejects a frame with an invalid-UTF-8 header NAME" do
      # `build_frame` takes String keys, so this header segment is written by hand.
      headers_segment = ::IO::Memory.new
      headers_segment.write_byte(1_u8)                                             # name length
      headers_segment.write(Bytes[0xff_u8])                                        # invalid-UTF-8 name byte
      headers_segment.write_byte(AWS::Core::EventStream::HeaderType::String.value) # type tag
      headers_segment.write_bytes(0_u16, ::IO::ByteFormat::BigEndian)              # zero-length string value
      header_bytes = headers_segment.to_slice

      payload = Bytes.empty
      total = 12 + header_bytes.size + payload.size + 4
      frame_io = ::IO::Memory.new
      frame_io.write_bytes(total.to_u32, ::IO::ByteFormat::BigEndian)
      frame_io.write_bytes(header_bytes.size.to_u32, ::IO::ByteFormat::BigEndian)
      prelude_crc = ::Digest::CRC32.checksum(frame_io.to_slice)
      frame_io.write_bytes(prelude_crc.to_u32, ::IO::ByteFormat::BigEndian)
      frame_io.write(header_bytes)
      frame_io.write(payload)
      message_crc = ::Digest::CRC32.checksum(frame_io.to_slice)
      frame_io.write_bytes(message_crc.to_u32, ::IO::ByteFormat::BigEndian)

      io = IO::Memory.new(frame_io.to_slice)
      on_event = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(String?) }
      on_exception = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(Exception?) }
      stream = AWS::Core::EventStream::EventStream(String).from_io(io, on_event, on_exception)
      expect_raises(Exception, /not valid UTF-8/) { stream.next }
    end

    it "rejects a frame with an invalid-UTF-8 string header VALUE" do
      headers_segment = ::IO::Memory.new
      headers_segment.write_byte(1_u8)                                             # name length
      headers_segment.write("x".to_slice)                                          # valid name
      headers_segment.write_byte(AWS::Core::EventStream::HeaderType::String.value) # type tag
      headers_segment.write_bytes(1_u16, ::IO::ByteFormat::BigEndian)              # 1-byte value
      headers_segment.write_byte(0xff_u8)                                          # invalid UTF-8 byte
      header_bytes = headers_segment.to_slice

      payload = Bytes.empty
      total = 12 + header_bytes.size + payload.size + 4
      frame_io = ::IO::Memory.new
      frame_io.write_bytes(total.to_u32, ::IO::ByteFormat::BigEndian)
      frame_io.write_bytes(header_bytes.size.to_u32, ::IO::ByteFormat::BigEndian)
      prelude_crc = ::Digest::CRC32.checksum(frame_io.to_slice)
      frame_io.write_bytes(prelude_crc.to_u32, ::IO::ByteFormat::BigEndian)
      frame_io.write(header_bytes)
      frame_io.write(payload)
      message_crc = ::Digest::CRC32.checksum(frame_io.to_slice)
      frame_io.write_bytes(message_crc.to_u32, ::IO::ByteFormat::BigEndian)

      io = IO::Memory.new(frame_io.to_slice)
      on_event = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(String?) }
      on_exception = ->(_t : String, _p : Bytes, _h : Hash(String, AWS::Core::EventStream::HeaderValue)) { nil.as(Exception?) }
      stream = AWS::Core::EventStream::EventStream(String).from_io(io, on_event, on_exception)
      expect_raises(Exception, /not valid UTF-8/) { stream.next }
    end
  end
end
