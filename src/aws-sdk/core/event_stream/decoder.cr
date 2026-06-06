require "digest/crc32"
require "uuid"
require "./frame"
require "../errors"

module AWS::Core::EventStream
  # Malformed event-stream framing. Transport failures stay `IO::Error`.
  class DecodeError < ::AWS::Error
  end

  # Streaming decoder. `next_frame` returns one frame, nil at a clean end of
  # stream, and raises `DecodeError` on a malformed or truncated frame; both
  # CRC32s are checked.
  #
  # The spec's payload and header size limits are service-side ("Clients MUST
  # NOT validate them"). Allocation is instead bounded by copying the frame
  # into a growable buffer, as Go's SDK does: a corrupt `total_length` grows
  # it only as far as bytes actually arrive. `total_length` must fit in
  # Int32, and `headers_length` must fit inside it.
  class Decoder
    PRELUDE_SIZE = 12

    @source : IO
    # One-slot push-back, used by `EventStream.read_initial_response!` to
    # return a first frame that isn't the initial-response (as Rust's
    # `try_recv_initial` does).
    @pending : Frame? = nil

    def initialize(@source : IO)
    end

    # Pushes a frame back for the next `next_frame`. Raises if one is
    # already pending.
    def push_back(frame : Frame) : Nil
      unless @pending.nil?
        raise ::AWS::Error.new("EventStream::Decoder#push_back called twice without an intervening next_frame")
      end
      @pending = frame
    end

    # The next frame, or nil at a clean end of stream. Raises `DecodeError`
    # on malformed input; transport `IO::Error`s propagate unchanged.
    def next_frame : Frame?
      if buffered = @pending
        @pending = nil
        return buffered
      end
      # Read one byte first: no bytes is a clean end of stream, while a
      # partial prelude is a `DecodeError`.
      prelude = Bytes.new(PRELUDE_SIZE)
      first = @source.read(prelude[0, 1])
      return if first == 0
      begin
        @source.read_fully(prelude + 1)
      rescue ::IO::EOFError
        raise DecodeError.new(
          "truncated prelude: expected #{PRELUDE_SIZE} bytes, got EOF after the first byte (partial frame header)"
        )
      end

      total_length = read_u32(prelude, 0)
      headers_length = read_u32(prelude, 4)
      prelude_crc = read_u32(prelude, 8)

      expected_prelude_crc = ::Digest::CRC32.checksum(prelude[0, 8])
      if prelude_crc != expected_prelude_crc
        raise DecodeError.new("prelude CRC32 mismatch (expected #{expected_prelude_crc.to_s(16)}, got #{prelude_crc.to_s(16)})")
      end

      # The lower bound keeps the remainder arithmetic from underflowing; the
      # upper keeps `.to_i32` from overflowing.
      if total_length < PRELUDE_SIZE + 4
        raise DecodeError.new("frame total length #{total_length} smaller than minimum (#{PRELUDE_SIZE + 4})")
      end
      if total_length > Int32::MAX.to_u32
        raise DecodeError.new("frame total length #{total_length} exceeds Int32::MAX — treating as corruption")
      end
      if headers_length > total_length - PRELUDE_SIZE - 4
        raise DecodeError.new("declared headers length #{headers_length} doesn't fit total length #{total_length}")
      end

      remainder_size = (total_length - PRELUDE_SIZE).to_i32
      headers_length_i = headers_length.to_i32

      # Grows only as bytes arrive; a short copy (EOF mid-frame) is a
      # `DecodeError`.
      buffer = IO::Memory.new
      copied = IO.copy(@source, buffer, remainder_size)
      if copied != remainder_size
        raise DecodeError.new(
          "truncated frame: expected #{remainder_size} bytes after prelude (total_length=#{total_length}, headers_length=#{headers_length}), got #{copied} before EOF"
        )
      end
      remainder = buffer.to_slice

      payload_size = remainder_size - headers_length_i - 4
      message_crc = read_u32(remainder, remainder_size - 4)

      # The message CRC covers the prelude, headers and payload.
      crc = ::Digest::CRC32.new
      crc.update(prelude)
      crc.update(remainder[0, remainder_size - 4])
      expected_message_crc = bytes_to_u32(crc.final)
      if message_crc != expected_message_crc
        raise DecodeError.new("message CRC32 mismatch (expected #{expected_message_crc.to_s(16)}, got #{message_crc.to_s(16)})")
      end

      headers = decode_headers(remainder[0, headers_length_i])
      # Copied so a retained Frame doesn't keep the whole frame buffer alive.
      payload = remainder[headers_length_i, payload_size].dup
      Frame.new(headers, payload)
    end

    private def decode_headers(slice : Bytes) : Hash(String, HeaderValue)
      headers = {} of String => HeaderValue
      offset = 0
      while offset < slice.size
        name_len = slice[offset]
        offset += 1
        # Header names are at least 1 byte.
        if name_len == 0
          raise DecodeError.new("header name length must be at least 1 byte")
        end
        if offset + name_len > slice.size
          raise DecodeError.new("header name extends past headers segment")
        end
        name = String.new(slice[offset, name_len])
        # Names must be valid UTF-8; `String.new` doesn't check.
        unless name.valid_encoding?
          raise DecodeError.new("header name is not valid UTF-8")
        end
        offset += name_len

        # Headers form a map, so a duplicate name is malformed (the Python
        # reference decoder rejects it too).
        if headers.has_key?(name)
          raise DecodeError.new("duplicate header name #{name.inspect} in frame")
        end

        if offset >= slice.size
          raise DecodeError.new("missing header type byte")
        end
        type_byte = slice[offset]
        offset += 1
        type = HeaderType.from_value?(type_byte) ||
               (raise DecodeError.new("unknown header type tag #{type_byte}"))

        value, consumed = decode_header_value(type, slice, offset)
        offset += consumed
        headers[name] = value
      end
      headers
    end

    private def decode_header_value(type : HeaderType, slice : Bytes, offset : Int32) : Tuple(HeaderValue, Int32)
      case type
      in .bool_true?  then {true, 0}
      in .bool_false? then {false, 0}
      in .byte?
        ensure_room(slice, offset, 1, "byte header value")
        {slice[offset].to_i8!, 1}
      in .int16?
        ensure_room(slice, offset, 2, "int16 header value")
        {read_i16(slice, offset), 2}
      in .int32?
        ensure_room(slice, offset, 4, "int32 header value")
        {read_i32(slice, offset), 4}
      in .int64?
        ensure_room(slice, offset, 8, "int64 header value")
        {read_i64(slice, offset), 8}
      in .byte_array?
        ensure_room(slice, offset, 2, "byte_array length prefix")
        len = read_u16(slice, offset)
        ensure_room(slice, offset + 2, len, "byte_array value")
        # Copy so the slice doesn't outlive the source buffer.
        bytes = Bytes.new(len)
        bytes.copy_from(slice[offset + 2, len])
        {bytes, 2 + len}
      in .string?
        ensure_room(slice, offset, 2, "string length prefix")
        len = read_u16(slice, offset)
        ensure_room(slice, offset + 2, len, "string value")
        # Values must be valid UTF-8.
        value = String.new(slice[offset + 2, len])
        unless value.valid_encoding?
          raise DecodeError.new("string header value is not valid UTF-8")
        end
        {value, 2 + len}
      in .timestamp?
        ensure_room(slice, offset, 8, "timestamp header value")
        # Signed int64 milliseconds since epoch; values `Time` can't represent
        # are a `DecodeError`.
        millis = read_i64(slice, offset)
        parsed = begin
          Time.unix_ms(millis)
        rescue ex : ArgumentError
          raise DecodeError.new("timestamp header value #{millis} outside representable range: #{ex.message}")
        end
        {parsed, 8}
      in .uuid?
        ensure_room(slice, offset, 16, "UUID header value")
        {UUID.new(slice[offset, 16]), 16}
      end
    end

    private def ensure_room(slice : Bytes, offset : Int32, count : Int32, what : String) : Nil
      if offset + count > slice.size
        raise DecodeError.new("truncated frame: #{what} extends past headers segment")
      end
    end

    private def read_u16(slice : Bytes, offset : Int32) : UInt16
      ::IO::ByteFormat::BigEndian.decode(UInt16, slice[offset, 2])
    end

    private def read_u32(slice : Bytes, offset : Int32) : UInt32
      ::IO::ByteFormat::BigEndian.decode(UInt32, slice[offset, 4])
    end

    private def read_i16(slice : Bytes, offset : Int32) : Int16
      ::IO::ByteFormat::BigEndian.decode(Int16, slice[offset, 2])
    end

    private def read_i32(slice : Bytes, offset : Int32) : Int32
      ::IO::ByteFormat::BigEndian.decode(Int32, slice[offset, 4])
    end

    private def read_i64(slice : Bytes, offset : Int32) : Int64
      ::IO::ByteFormat::BigEndian.decode(Int64, slice[offset, 8])
    end

    private def bytes_to_u32(bytes : Bytes) : UInt32
      ::IO::ByteFormat::BigEndian.decode(UInt32, bytes)
    end
  end
end
