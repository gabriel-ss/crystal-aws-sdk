require "digest"

# NVMe CRC64 (NVMe Base Specification 2.0 §5.2.1.4.7): polynomial
# 0xAD93D23594C93659 (reflected 0x9A6C9329AC4BC9B5), reflected input/output,
# init and final XOR all ones. Used by `x-amz-checksum-crc64nvme`, S3's default
# for new objects. Table-driven slice-by-4.
class AWS::Core::CRC64NVME < Digest
  REFLECTED_POLYNOMIAL = 0x9A6C9329AC4BC9B5_u64

  TABLE = begin
    table = Slice(UInt64).new(256)
    256.times do |byte|
      value = byte.to_u64
      8.times do
        value = (value & 1 == 1) ? (REFLECTED_POLYNOMIAL ^ (value >> 1)) : (value >> 1)
      end
      table[byte] = value
    end
    table
  end

  # TABLE_n[byte] folds a byte at offset n, so four parallel lookups equal
  # four sequential single-byte folds.
  TABLE_1 = begin
    t = Slice(UInt64).new(256)
    256.times do |i|
      v = TABLE[i]
      t[i] = (v >> 8) ^ TABLE[v & 0xFF]
    end
    t
  end

  TABLE_2 = begin
    t = Slice(UInt64).new(256)
    256.times do |i|
      v = TABLE_1[i]
      t[i] = (v >> 8) ^ TABLE[v & 0xFF]
    end
    t
  end

  TABLE_3 = begin
    t = Slice(UInt64).new(256)
    256.times do |i|
      v = TABLE_2[i]
      t[i] = (v >> 8) ^ TABLE[v & 0xFF]
    end
    t
  end

  protected getter state : UInt64 = 0xFFFFFFFFFFFFFFFF_u64

  def initialize
  end

  def reset_impl : Nil
    @state = 0xFFFFFFFFFFFFFFFF_u64
  end

  def update_impl(data : Bytes) : Nil
    state = @state
    size = data.size
    i = 0
    # Slice-by-4: XOR 4 little-endian bytes into the low 32 bits of the state
    # and fold through all four tables; the tail goes byte by byte.
    while i + 4 <= size
      ptr = data.to_unsafe + i
      word = ptr[0].to_u64 | (ptr[1].to_u64 << 8) | (ptr[2].to_u64 << 16) | (ptr[3].to_u64 << 24)
      state ^= word
      state = TABLE_3[state & 0xFF] ^
              TABLE_2[(state >> 8) & 0xFF] ^
              TABLE_1[(state >> 16) & 0xFF] ^
              TABLE[(state >> 24) & 0xFF] ^
              (state >> 32)
      i += 4
    end
    while i < size
      state = TABLE[(state ^ data[i]) & 0xFF] ^ (state >> 8)
      i += 1
    end
    @state = state
  end

  def final_impl(dst : Bytes) : Nil
    digest = @state ^ 0xFFFFFFFFFFFFFFFF_u64
    # Big-endian, as the AWS wire format.
    8.times do |i|
      dst[i] = ((digest >> ((7 - i) * 8)) & 0xFF).to_u8
    end
  end

  def digest_size : Int32
    8
  end

  # One-shot computation returning the 64-bit value.
  def self.checksum(data : String | Bytes) : UInt64
    crc = new
    crc.update(data)
    crc.state ^ 0xFFFFFFFFFFFFFFFF_u64
  end

  # Load-time self-check against the check value, so a corrupted constant or
  # table fails at startup instead of mis-validating.
  unless checksum("123456789") == 0xAE8B14860A799888_u64
    raise "AWS::Core::CRC64NVME constant corruption: \"123456789\" computed " \
          "#{checksum("123456789").to_s(16)}, expected ae8b14860a799888. " \
          "Check REFLECTED_POLYNOMIAL / TABLE build / final-XOR."
  end
end
