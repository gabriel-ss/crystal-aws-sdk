require "digest/crc32"
require "uuid"
require "../../src/aws-sdk/core/event_stream/frame"

# Event-stream frames built by hand, so specs test against wire bytes and not
# against an encoder.
module EventStreamFrames
  # An `event` frame.
  def self.event(event_type : String, payload : Bytes, content_type : String? = nil) : Bytes
    headers = {
      ":message-type" => "event",
      ":event-type"   => event_type,
    } of String => String
    headers[":content-type"] = content_type if content_type
    build(headers, payload)
  end

  def self.build(headers : Hash, payload : Bytes) : Bytes
    build_raw(encode_headers(headers), payload)
  end

  # Takes the header segment as is, for malformed headers.
  def self.build_raw(header_bytes : Bytes, payload : Bytes) : Bytes
    total = 12 + header_bytes.size + payload.size + 4
    io = IO::Memory.new
    io.write_bytes(total.to_u32, IO::ByteFormat::BigEndian)
    io.write_bytes(header_bytes.size.to_u32, IO::ByteFormat::BigEndian)
    prelude_crc = Digest::CRC32.checksum(io.to_slice)
    io.write_bytes(prelude_crc.to_u32, IO::ByteFormat::BigEndian)
    io.write(header_bytes)
    io.write(payload)
    message_crc = Digest::CRC32.checksum(io.to_slice)
    io.write_bytes(message_crc.to_u32, IO::ByteFormat::BigEndian)
    io.to_slice
  end

  def self.encode_headers(headers : Hash) : Bytes
    io = IO::Memory.new
    headers.each do |name, value|
      name_bytes = name.to_slice
      io.write_byte(name_bytes.size.to_u8)
      io.write(name_bytes)
      encode_header_value(io, value.as(AWS::Core::EventStream::HeaderValue))
    end
    io.to_slice
  end

  private def self.encode_header_value(io : IO, value : AWS::Core::EventStream::HeaderValue) : Nil
    case value
    when true
      io.write_byte(0_u8)
    when false
      io.write_byte(1_u8)
    when String
      io.write_byte(7_u8)
      bytes = value.to_slice
      io.write_bytes(bytes.size.to_u16, IO::ByteFormat::BigEndian)
      io.write(bytes)
    when Int8
      io.write_byte(2_u8)
      io.write_byte(value.to_u8!)
    when Int16
      io.write_byte(3_u8)
      io.write_bytes(value, IO::ByteFormat::BigEndian)
    when Int32
      io.write_byte(4_u8)
      io.write_bytes(value, IO::ByteFormat::BigEndian)
    when Int64
      io.write_byte(5_u8)
      io.write_bytes(value, IO::ByteFormat::BigEndian)
    when Bytes
      io.write_byte(6_u8)
      io.write_bytes(value.size.to_u16, IO::ByteFormat::BigEndian)
      io.write(value)
    when Time
      io.write_byte(8_u8)
      io.write_bytes(value.to_unix_ms, IO::ByteFormat::BigEndian)
    when UUID
      io.write_byte(9_u8)
      io.write(value.bytes.to_slice)
    end
  end
end
