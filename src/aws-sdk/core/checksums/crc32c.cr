require "digest"

# Castagnoli CRC32C (RFC 3720), polynomial 0x1EDC6F41 (reflected 0x82F63B78),
# used by `x-amz-checksum-crc32c`. Distinct from stdlib's `Digest::CRC32`
# (Ethernet polynomial). Table-driven slice-by-4.
class AWS::Core::CRC32C < Digest
  REFLECTED_POLYNOMIAL = 0x82F63B78_u32

  # T0 is the single-byte table; T_k[i] = (T_{k-1}[i] >> 8) ^ T0[T_{k-1}[i] & 0xFF],
  # so four parallel lookups equal four sequential single-byte folds.
  TABLE = begin
    table = Slice(UInt32).new(256)
    256.times do |byte|
      value = byte.to_u32
      8.times do
        value = (value & 1 == 1) ? (REFLECTED_POLYNOMIAL ^ (value >> 1)) : (value >> 1)
      end
      table[byte] = value
    end
    table
  end

  TABLE_1 = begin
    t1 = Slice(UInt32).new(256)
    256.times do |i|
      v = TABLE[i]
      t1[i] = (v >> 8) ^ TABLE[v & 0xFF]
    end
    t1
  end

  TABLE_2 = begin
    t2 = Slice(UInt32).new(256)
    256.times do |i|
      v = TABLE_1[i]
      t2[i] = (v >> 8) ^ TABLE[v & 0xFF]
    end
    t2
  end

  TABLE_3 = begin
    t3 = Slice(UInt32).new(256)
    256.times do |i|
      v = TABLE_2[i]
      t3[i] = (v >> 8) ^ TABLE[v & 0xFF]
    end
    t3
  end

  protected getter state : UInt32 = 0xFFFFFFFF_u32

  def initialize
  end

  def reset_impl : Nil
    @state = 0xFFFFFFFF_u32
  end

  def update_impl(data : Bytes) : Nil
    state = @state
    size = data.size
    i = 0
    # Slice-by-4: XOR 4 little-endian bytes into the state, fold through
    # all four tables. `i + 4 <= size` bounds the unsafe reads.
    while i + 4 <= size
      ptr = data.to_unsafe + i
      word = ptr[0].to_u32 | (ptr[1].to_u32 << 8) | (ptr[2].to_u32 << 16) | (ptr[3].to_u32 << 24)
      state ^= word
      state = TABLE_3[state & 0xFF] ^
              TABLE_2[(state >> 8) & 0xFF] ^
              TABLE_1[(state >> 16) & 0xFF] ^
              TABLE[(state >> 24) & 0xFF]
      i += 4
    end
    while i < size
      state = TABLE[(state ^ data[i]) & 0xFF] ^ (state >> 8)
      i += 1
    end
    @state = state
  end

  def final_impl(dst : Bytes) : Nil
    digest = @state ^ 0xFFFFFFFF_u32
    # Big-endian, as `Digest::CRC32` and the AWS wire format.
    dst[0] = ((digest >> 24) & 0xFF).to_u8
    dst[1] = ((digest >> 16) & 0xFF).to_u8
    dst[2] = ((digest >> 8) & 0xFF).to_u8
    dst[3] = (digest & 0xFF).to_u8
  end

  def digest_size : Int32
    4
  end

  # One-shot computation returning the 32-bit value.
  def self.checksum(data : String | Bytes) : UInt32
    crc = new
    crc.update(data)
    crc.state ^ 0xFFFFFFFF_u32
  end

  # Load-time self-check against the RFC 3720 check value, so a corrupted
  # constant or table fails at startup instead of mis-validating.
  unless checksum("123456789") == 0xE3069283_u32
    raise "AWS::Core::CRC32C constant corruption: \"123456789\" computed " \
          "#{checksum("123456789").to_s(16)}, expected e3069283. " \
          "Check REFLECTED_POLYNOMIAL / TABLE / TABLE_1..3 build / final-XOR."
  end
end
