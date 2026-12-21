require "../errors"

# CBOR (RFC 8949) as the Smithy RPC v2 CBOR protocol uses it
# (https://smithy.io/2.0/additional-specs/protocols/smithy-rpc-v2-cbor.html):
# structures and maps are maps with text keys, timestamps are tag 1 over
# epoch seconds, and nothing else is tagged. The encoder writes definite
# lengths and the smallest integer encoding; the decoder also accepts
# indefinite lengths, half-precision floats and `undefined` (read as
# null), which servers may send.
module AWS::Core::CBOR
  # The body isn't CBOR, or not the CBOR the reader expected.
  class Error < ::AWS::Error
  end

  # A decoded value of no particular shape (`Decoder#read_any`): what a
  # CBOR body holds when the reader has no model for it, such as an
  # error body before its type is known.
  alias Any = (Bool | Int64 | UInt64 | Float64 | String | Bytes | Time | Array(Any) | Hash(String, Any))?

  private MAJOR_UNSIGNED = 0_u8
  private MAJOR_NEGATIVE = 1_u8
  private MAJOR_BYTES    = 2_u8
  private MAJOR_TEXT     = 3_u8
  private MAJOR_ARRAY    = 4_u8
  private MAJOR_MAP      = 5_u8
  private MAJOR_TAG      = 6_u8
  private MAJOR_SIMPLE   = 7_u8

  private TAG_EPOCH = 1_u64

  class Encoder
    def initialize(@io : IO)
    end

    def write_null : Nil
      @io.write_byte(0xf6_u8)
    end

    def write(value : Nil) : Nil
      write_null
    end

    def write(value : Bool) : Nil
      @io.write_byte(value ? 0xf5_u8 : 0xf4_u8)
    end

    def write(value : Int) : Nil
      if value >= 0
        write_head(MAJOR_UNSIGNED, value.to_u64)
      else
        # -1 - n, computed without overflowing on Int64::MIN.
        write_head(MAJOR_NEGATIVE, (-(value + 1)).to_u64)
      end
    end

    def write(value : Float32) : Nil
      @io.write_byte(0xfa_u8)
      @io.write_bytes(value, IO::ByteFormat::BigEndian)
    end

    def write(value : Float64) : Nil
      @io.write_byte(0xfb_u8)
      @io.write_bytes(value, IO::ByteFormat::BigEndian)
    end

    def write(value : String) : Nil
      write_head(MAJOR_TEXT, value.bytesize.to_u64)
      @io.write_string(value.to_slice)
    end

    def write(value : Bytes) : Nil
      write_head(MAJOR_BYTES, value.size.to_u64)
      @io.write(value)
    end

    # Tag 1 over epoch seconds, with the millisecond resolution the
    # protocol defines: an integer when the time is whole seconds, a
    # double otherwise.
    def write(value : Time) : Nil
      write_head(MAJOR_TAG, TAG_EPOCH)
      ms = value.to_unix_ms
      if ms % 1000 == 0
        write(ms // 1000)
      else
        write(ms / 1000.0)
      end
    end

    def write_array_start(size : Int) : Nil
      write_head(MAJOR_ARRAY, size.to_u64)
    end

    def write_map_start(size : Int) : Nil
      write_head(MAJOR_MAP, size.to_u64)
    end

    private def write_head(major : UInt8, argument : UInt64) : Nil
      initial = major << 5
      if argument < 24
        @io.write_byte(initial | argument.to_u8)
      elsif argument <= UInt8::MAX
        @io.write_byte(initial | 24_u8)
        @io.write_byte(argument.to_u8)
      elsif argument <= UInt16::MAX
        @io.write_byte(initial | 25_u8)
        @io.write_bytes(argument.to_u16, IO::ByteFormat::BigEndian)
      elsif argument <= UInt32::MAX
        @io.write_byte(initial | 26_u8)
        @io.write_bytes(argument.to_u32, IO::ByteFormat::BigEndian)
      else
        @io.write_byte(initial | 27_u8)
        @io.write_bytes(argument, IO::ByteFormat::BigEndian)
      end
    end
  end

  # Pull decoder over a complete body.
  class Decoder
    # Nesting bound for `skip` and `read_any`, which recurse; typed
    # reads are bounded by the model.
    MAX_DEPTH = 512

    def initialize(@bytes : Bytes)
      @pos = 0
    end

    def self.new(body : String)
      new(body.to_slice)
    end

    def eof? : Bool
      @pos >= @bytes.size
    end

    # Consumes a null (or `undefined`) and returns true; otherwise
    # leaves the item in place and returns false.
    def null? : Bool
      byte = peek_byte
      return false unless byte == 0xf6_u8 || byte == 0xf7_u8
      @pos += 1
      true
    end

    def read_bool : Bool
      case byte = next_byte
      when 0xf4_u8 then false
      when 0xf5_u8 then true
      else              raise unexpected("a boolean", byte)
      end
    end

    # Any integer item that fits in an Int64.
    def read_int : Int64
      initial = next_byte
      major = initial >> 5
      argument = read_argument(initial)
      raise Error.new("CBOR: indefinite length on an integer") if argument.nil?
      case major
      when MAJOR_UNSIGNED
        raise Error.new("CBOR: integer #{argument} out of range") if argument > Int64::MAX.to_u64
        argument.to_i64
      when MAJOR_NEGATIVE
        raise Error.new("CBOR: integer -1-#{argument} out of range") if argument > Int64::MAX.to_u64
        -1_i64 - argument.to_i64
      else
        raise unexpected("an integer", initial)
      end
    end

    # A float of any width, or an integer, as a Float64.
    def read_float : Float64
      byte = peek_byte
      case byte
      when 0xf9_u8
        @pos += 1
        half_to_f64(read_be(UInt16))
      when 0xfa_u8
        @pos += 1
        read_be(UInt32).unsafe_as(Float32).to_f64
      when 0xfb_u8
        @pos += 1
        read_be(UInt64).unsafe_as(Float64)
      else
        major = byte >> 5
        raise unexpected("a number", byte) unless major == MAJOR_UNSIGNED || major == MAJOR_NEGATIVE
        read_int.to_f64
      end
    end

    def read_string : String
      String.new(read_chunks(MAJOR_TEXT, "a text string"))
    end

    def read_bytes : Bytes
      read_chunks(MAJOR_BYTES, "a byte string")
    end

    # Tag 1 (epoch seconds, integer or float). An untagged number is
    # accepted too.
    def read_time : Time
      if (peek_byte >> 5) == MAJOR_TAG
        initial = next_byte
        tag = read_argument(initial)
        raise Error.new("CBOR: expected tag 1 (epoch time), got tag #{tag}") unless tag == TAG_EPOCH
      end
      seconds = read_float
      raise Error.new("CBOR: timestamp #{seconds} isn't finite") unless seconds.finite?
      Time.unix_ms((seconds * 1000).round.to_i64)
    end

    # Yields once per element; definite or indefinite length.
    def read_array(& : ->) : Nil
      size = read_container_head(MAJOR_ARRAY, "an array")
      if size
        size.times { yield }
      else
        until break_next?
          yield
        end
      end
    end

    # Yields each key; the block must consume the value. Keys must be
    # text, as every map and structure in the protocol has string keys.
    def read_map(& : String ->) : Nil
      size = read_container_head(MAJOR_MAP, "a map")
      if size
        size.times { yield read_string }
      else
        until break_next?
          yield read_string
        end
      end
    end

    # Skips one complete item.
    def skip : Nil
      read_any
      nil
    end

    def read_any(depth : Int32 = 0) : Any
      raise Error.new("CBOR: nesting deeper than #{MAX_DEPTH}") if depth > MAX_DEPTH
      byte = peek_byte
      case byte >> 5
      when MAJOR_UNSIGNED
        initial = next_byte
        argument = read_argument(initial)
        raise Error.new("CBOR: indefinite length on an integer") if argument.nil?
        argument <= Int64::MAX.to_u64 ? argument.to_i64 : argument
      when MAJOR_NEGATIVE then read_int
      when MAJOR_BYTES    then read_bytes
      when MAJOR_TEXT     then read_string
      when MAJOR_ARRAY
        array = [] of Any
        read_array { array << read_any(depth + 1) }
        array
      when MAJOR_MAP
        hash = {} of String => Any
        read_map { |key| hash[key] = read_any(depth + 1) }
        hash
      when MAJOR_TAG
        initial = next_byte
        tag = read_argument(initial)
        if tag == TAG_EPOCH
          seconds = read_float
          Time.unix_ms((seconds * 1000).round.to_i64)
        else
          # Other tags (bignums, decimal fractions) aren't used by the
          # SDK's models; keep the tagged value.
          read_any(depth + 1)
        end
      else
        case byte
        when 0xf4_u8, 0xf5_u8 then read_bool
        when 0xf6_u8, 0xf7_u8
          @pos += 1
          nil
        when 0xf9_u8, 0xfa_u8, 0xfb_u8 then read_float
        else                                raise unexpected("a CBOR item", byte)
        end
      end
    end

    private def read_chunks(major : UInt8, what : String) : Bytes
      initial = next_byte
      raise unexpected(what, initial) unless (initial >> 5) == major
      length = read_argument(initial)
      return take(length) if length
      io = IO::Memory.new
      until break_next?
        chunk = next_byte
        raise Error.new("CBOR: chunk of #{what} has a different type") unless (chunk >> 5) == major
        chunk_length = read_argument(chunk)
        raise Error.new("CBOR: nested indefinite-length chunk in #{what}") if chunk_length.nil?
        io.write(take(chunk_length))
      end
      io.to_slice
    end

    private def read_container_head(major : UInt8, what : String) : UInt64?
      initial = next_byte
      raise unexpected(what, initial) unless (initial >> 5) == major
      read_argument(initial)
    end

    # The head's argument; nil for indefinite length (additional info 31).
    private def read_argument(initial : UInt8) : UInt64?
      info = initial & 0x1f_u8
      case info
      when 0..23 then info.to_u64
      when 24    then next_byte.to_u64
      when 25    then read_be(UInt16).to_u64
      when 26    then read_be(UInt32).to_u64
      when 27    then read_be(UInt64)
      when 31    then nil
      else            raise Error.new("CBOR: reserved additional information #{info}")
      end
    end

    private def break_next? : Bool
      return false unless peek_byte == 0xff_u8
      @pos += 1
      true
    end

    private def take(length : UInt64) : Bytes
      raise Error.new("CBOR: item runs past the end of the body") if length > (@bytes.size - @pos).to_u64
      slice = @bytes[@pos, length.to_i32]
      @pos += length.to_i32
      slice
    end

    private def read_be(type : T.class) : T forall T
      IO::ByteFormat::BigEndian.decode(T, take(sizeof(T).to_u64))
    end

    private def peek_byte : UInt8
      raise Error.new("CBOR: unexpected end of body") if eof?
      @bytes[@pos]
    end

    private def next_byte : UInt8
      byte = peek_byte
      @pos += 1
      byte
    end

    private def unexpected(what : String, byte : UInt8) : Error
      Error.new("CBOR: expected #{what}, got major type #{byte >> 5} (0x#{byte.to_s(16).rjust(2, '0')}) at offset #{@pos}")
    end

    # IEEE 754 half precision, including subnormals, infinities and NaN.
    private def half_to_f64(bits : UInt16) : Float64
      sign = (bits >> 15) == 1 ? -1.0 : 1.0
      exponent = (bits >> 10) & 0x1f
      fraction = (bits & 0x3ff).to_f64
      if exponent == 0
        sign * fraction * 2.0 ** -24
      elsif exponent == 0x1f
        fraction == 0 ? sign * Float64::INFINITY : Float64::NAN
      else
        sign * (1.0 + fraction / 1024.0) * 2.0 ** (exponent.to_i - 15)
      end
    end
  end
end
