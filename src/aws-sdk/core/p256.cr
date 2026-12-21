require "digest/sha256"
require "./p256/point"
require "./p256/nonce_generator"

# ECDSA over NIST P-256 with SHA-256 (FIPS 186-4 section 6) and RFC 6979
# deterministic nonces, for SigV4a.
#
# `PrivateKey` is constant-time in the private scalar and the nonce.
# `PublicKey` and `Signature` handle public values and are not. Secrets
# are not erased from memory.
module AWS::Core::P256
  # :nodoc:
  # A SHA-256 digest as an integer mod n (RFC 6979 section 2.3.2,
  # `bits2int`). Constant-time.
  def self.reduce_digest(digest : Bytes) : Limbs
    raise ArgumentError.new("SHA-256 digest must be 32 bytes") unless digest.size == 32
    SCALAR.reduce(P256.limbs(digest))
  end

  # An ECDSA signature: the integers r and s.
  struct Signature
    @r : Limbs
    @s : Limbs

    # From r and s as 32-byte big-endian integers. `PublicKey#verify`
    # rejects those outside [1, n-1].
    def self.new(r : Bytes, s : Bytes) : self
      raise ArgumentError.new("P-256 signature r and s must be 32 bytes each") unless r.size == 32 && s.size == 32
      new(P256.limbs(r), P256.limbs(s))
    end

    # :nodoc:
    def initialize(@r : Limbs, @s : Limbs)
    end

    # From a DER `Ecdsa-Sig-Value` (RFC 3279 section 2.2.3). Raises
    # `ArgumentError` unless *der* is exactly one strict DER encoding
    # of two non-negative integers below 2^256.
    def self.from_der(der : Bytes) : self
      # Two integers of at most 33 content bytes: the sequence's length
      # always fits the one-byte form.
      unless der.size >= 2 && der[0] == 0x30 && der[1] < 0x80 && der[1] == der.size - 2
        raise ArgumentError.new("P-256 signature is not a DER sequence of its own length")
      end
      r, rest = read_der_integer(der + 2)
      s, rest = read_der_integer(rest)
      raise ArgumentError.new("P-256 signature has bytes after its two integers") unless rest.empty?
      new(r, s)
    end

    # r as a 32-byte big-endian integer.
    def r : Bytes
      P256.bytes(@r)
    end

    # s as a 32-byte big-endian integer.
    def s : Bytes
      P256.bytes(@s)
    end

    # The DER `Ecdsa-Sig-Value`, `SEQUENCE { r INTEGER, s INTEGER }`:
    # 8 to 72 bytes, depending on r and s.
    def to_der : Bytes
      integers = IO::Memory.new(70)
      Signature.write_der_integer(integers, r)
      Signature.write_der_integer(integers, s)
      # At most 70 bytes of content, so the length takes one byte.
      der = Bytes.new(2 + integers.size)
      der[0] = 0x30_u8
      der[1] = integers.size.to_u8
      integers.to_slice.copy_to(der + 2)
      der
    end

    def inspect(io : IO) : Nil
      io << "#<" << self.class.name << " r=" << r.hexstring << " s=" << s.hexstring << '>'
    end

    protected def scalars : {Limbs, Limbs}
      {@r, @s}
    end

    # A DER INTEGER: shortest form, with a leading zero byte when the top
    # bit is set, which would otherwise read as a sign.
    protected def self.write_der_integer(io : IO, value : Bytes) : Nil
      significant = value[(value.index { |byte| byte != 0 } || value.size - 1)..]
      padded = significant[0] >= 0x80
      io.write_byte(0x02_u8)
      io.write_byte((significant.size + (padded ? 1 : 0)).to_u8)
      io.write_byte(0x00_u8) if padded
      io.write(significant)
    end

    # The DER INTEGER that *der* starts with, and what follows it.
    private def self.read_der_integer(der : Bytes) : {Limbs, Bytes}
      malformed = ArgumentError.new("P-256 signature has a malformed DER integer")
      raise malformed unless der.size >= 2 && der[0] == 0x02
      size = der[1].to_i
      raise malformed unless 1 <= size <= 33 && der.size >= 2 + size
      content = der[2, size]
      raise malformed if content[0] >= 0x80                                  # negative
      raise malformed if size > 1 && content[0] == 0x00 && content[1] < 0x80 # not the shortest form
      raise malformed if size == 33 && content[0] != 0x00                    # 2^256 or more
      content += 1 if size == 33
      value = Bytes.new(32)
      content.copy_to(value + (32 - content.size))
      {P256.limbs(value), der + (2 + size)}
    end
  end

  # A P-256 private key: a scalar d in [1, n-1]. Immutable, so one
  # instance can be shared between fibers and threads.
  class PrivateKey
    @scalar : Limbs

    # From the scalar as a 32-byte big-endian integer. Raises
    # `ArgumentError` unless it is in [1, n-1]. Constant-time in the
    # scalar, except that whether it is in range is not hidden.
    def self.new(scalar : Bytes) : self
      raise ArgumentError.new("P-256 private scalar must be 32 bytes") unless scalar.size == 32
      new(P256.limbs(scalar))
    end

    # :nodoc:
    def initialize(@scalar : Limbs)
      in_range = ~P256.zero_mask(@scalar) & SCALAR.reduced_mask(@scalar)
      raise ArgumentError.new("P-256 private scalar must be in [1, n-1]") if in_range == 0
    end

    # The ECDSA signature of SHA-256(*message*). Deterministic.
    # Constant-time in the private scalar and the nonce: see
    # `#sign_digest`. Doesn't compute the public key.
    def sign(message : Bytes) : Signature
      sign_digest(Digest::SHA256.digest(message))
    end

    # :nodoc:
    # `#sign` for a message whose SHA-256 is *digest* (32 bytes).
    #
    # Constant-time in the private scalar and the nonce, except for the
    # number of nonce candidates rejected (one is with probability
    # 2^-32), as in any implementation of RFC 6979.
    def sign_digest(digest : Bytes) : Signature
      z = P256.reduce_digest(digest)
      nonces = NonceGenerator.new(P256.bytes(@scalar), P256.bytes(z))
      sign_reduced(z) { nonces.next }
    end

    # :nodoc:
    # `#sign_digest` with the nonce candidates given by the block (32
    # bytes each, big-endian) instead of RFC 6979's, for specs.
    def sign_digest(digest : Bytes, & : -> Bytes) : Signature
      sign_reduced(P256.reduce_digest(digest)) { yield }
    end

    # The public key `d * G`, computed on each call. Constant-time in
    # the private scalar.
    def public_key : PublicKey
      x, y = Point.mul_base(@scalar).affine
      PublicKey.new(x, y)
    end

    # Without the scalar.
    def inspect(io : IO) : Nil
      to_s(io)
    end

    # The signature over *z*, the digest reduced mod n (SEC 1 version
    # 2.0 section 4.1.3), with the first candidate from the block that
    # is in [1, n-1] and gives nonzero r and s (RFC 6979 sections 3.2
    # step h.3 and 3.4).
    private def sign_reduced(z : Limbs, & : -> Bytes) : Signature
      n = SCALAR
      loop do
        k = P256.limbs(yield)
        next if (P256.zero_mask(k) | ~n.reduced_mask(k)) != 0

        # r = (k * G).x mod n; the x coordinate is below p < 2n.
        x, _ = Point.mul_base(k).affine
        r = n.reduce(x.to_integer)

        # s = (z + r * d) / k mod n.
        r_times_d = n.mul(n.to_montgomery(r), n.to_montgomery(@scalar))
        k_inverse = n.invert(n.to_montgomery(k))
        s = n.from_montgomery(n.mul(k_inverse, n.add(n.to_montgomery(z), r_times_d)))

        next if (P256.zero_mask(r) | P256.zero_mask(s)) != 0
        return Signature.new(r, s)
      end
    end
  end

  # A P-256 public key: a point of the curve other than the identity.
  # Not constant-time: everything it handles is public.
  struct PublicKey
    # The point, with Z = 1.
    @point : Point

    # From the point's affine coordinates as 32-byte big-endian
    # integers. Raises `ArgumentError` unless both are below p and
    # satisfy the curve equation.
    def self.new(x : Bytes, y : Bytes) : self
      raise ArgumentError.new("P-256 coordinates must be 32 bytes each") unless x.size == 32 && y.size == 32
      x_element = FieldElement.from_bytes?(x)
      y_element = FieldElement.from_bytes?(y)
      raise ArgumentError.new("P-256 coordinates must be below p") unless x_element && y_element
      new(x_element, y_element)
    end

    # :nodoc:
    def self.new(x : FieldElement, y : FieldElement) : self
      new(Point.from_affine?(x, y) || raise ArgumentError.new("P-256 public point is not on the curve"))
    end

    private def initialize(@point : Point)
    end

    # The x coordinate as a 32-byte big-endian integer.
    def x : Bytes
      @point.x.to_bytes
    end

    # The y coordinate as a 32-byte big-endian integer.
    def y : Bytes
      @point.y.to_bytes
    end

    def inspect(io : IO) : Nil
      io << "#<" << self.class.name << " x=" << x.hexstring << " y=" << y.hexstring << '>'
    end

    # Whether *signature* is this key's signature of SHA-256(*message*).
    # False when r or s is outside [1, n-1] or the verification
    # equation doesn't hold; never raises.
    def verify(message : Bytes, signature : Signature) : Bool
      verify_digest(Digest::SHA256.digest(message), signature)
    end

    # :nodoc:
    # `#verify` for a message whose SHA-256 is *digest* (32 bytes).
    def verify_digest(digest : Bytes, signature : Signature) : Bool
      n = SCALAR
      z = P256.reduce_digest(digest)
      r, s = signature.scalars
      in_range = ~P256.zero_mask(r) & n.reduced_mask(r) & ~P256.zero_mask(s) & n.reduced_mask(s)
      return false if in_range == 0

      # SEC 1 version 2.0 section 4.1.4: R = (z / s) * G + (r / s) * Q,
      # valid when R is not the identity and its x coordinate is r
      # mod n.
      s_inverse = n.invert(n.to_montgomery(s))
      u1 = n.from_montgomery(n.mul(n.to_montgomery(z), s_inverse))
      u2 = n.from_montgomery(n.mul(n.to_montgomery(r), s_inverse))
      point = Point.mul_base(u1) + @point.mul(u2)
      return false if point.identity?
      x, _ = point.affine
      n.reduce(x.to_integer) == r
    end
  end
end
