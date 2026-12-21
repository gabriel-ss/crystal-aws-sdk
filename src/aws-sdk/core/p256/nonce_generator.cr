require "../hmac_sha256"

module AWS::Core::P256
  # :nodoc:
  # The nonce candidates of RFC 6979 section 3.2 for P-256 with
  # SHA-256: an HMAC_DRBG seeded with the private scalar and the
  # digest. qlen and hlen are both 256 bits, so `bits2octets` is the
  # digest reduced mod n and a candidate is one HMAC output.
  #
  # Constant-time in its inputs as far as OpenSSL's HMAC-SHA256 is:
  # every HMAC input has a fixed length. Raises if an HMAC fails.
  class NonceGenerator
    # *private_scalar* is `int2octets(x)` and *reduced_digest* is
    # `bits2octets(h1)`, 32 bytes each.
    def initialize(private_scalar : Bytes, reduced_digest : Bytes)
      raise ArgumentError.new("expected 32-byte inputs") unless private_scalar.size == 32 && reduced_digest.size == 32
      @v = Bytes.new(32, 0x01_u8) # step b
      @k = Bytes.new(32, 0x00_u8) # step c
      @generated = false
      seed = Bytes.new(64)
      private_scalar.copy_to(seed[0, 32])
      reduced_digest.copy_to(seed[32, 32])
      update(0x00_u8, seed) # steps d and e
      update(0x01_u8, seed) # steps f and g
    end

    # The next candidate, 32 bytes big-endian (step h). Every call
    # after the first starts with step h.3's update, which follows a
    # rejected candidate.
    def next : Bytes
      update(0x00_u8, Bytes.empty) if @generated
      @generated = true
      @v = hmac(@v)
      @v.dup
    end

    # Without the state, which gives away the nonces.
    def inspect(io : IO) : Nil
      to_s(io)
    end

    # `K = HMAC_K(V || separator || seed)`, then `V = HMAC_K(V)`.
    private def update(separator : UInt8, seed : Bytes) : Nil
      input = Bytes.new(@v.size + 1 + seed.size)
      @v.copy_to(input)
      input[@v.size] = separator
      seed.copy_to(input + (@v.size + 1))
      @k = hmac(input)
      @v = hmac(@v)
    end

    private def hmac(data : Bytes) : Bytes
      HMACSHA256.digest(@k, data)
    end
  end
end
