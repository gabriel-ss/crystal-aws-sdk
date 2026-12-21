# 256-bit integers and residues modulo the P-256 field prime and group
# order.
#
# Everything here must stay constant-time in the limbs, which can be
# secret: only wrapping operators, constant shifts and masks, no checked
# operator, comparison, branch or index on a limb's value. Choose between
# values with `select`.
module AWS::Core::P256
  # :nodoc:
  # A 256-bit integer as four 64-bit limbs, least significant first.
  alias Limbs = StaticArray(UInt64, 4)

  # :nodoc:
  # The limbs of a 32-byte big-endian integer.
  def self.limbs(bytes : Bytes) : Limbs
    raise ArgumentError.new("expected 32 bytes, got #{bytes.size}") unless bytes.size == 32
    Limbs.new { |i| IO::ByteFormat::BigEndian.decode(UInt64, bytes[(3 &- i) << 3, 8]) }
  end

  # :nodoc:
  # The limbs of an integer below 2^64.
  def self.limbs(value : UInt64) : Limbs
    Limbs[value, 0_u64, 0_u64, 0_u64]
  end

  # :nodoc:
  # The 32-byte big-endian form of *a*.
  def self.bytes(a : Limbs) : Bytes
    bytes = Bytes.new(32)
    4.times { |i| IO::ByteFormat::BigEndian.encode(a[3 &- i], bytes[i << 3, 8]) }
    bytes
  end

  # :nodoc:
  # `a + b + carry` as {sum, carry out}; *carry* is 0 or 1.
  @[AlwaysInline]
  def self.add_carry(a : UInt64, b : UInt64, carry : UInt64) : {UInt64, UInt64}
    wide = a.to_u128! &+ b.to_u128! &+ carry.to_u128!
    {wide.to_u64!, (wide >> 64).to_u64!}
  end

  # :nodoc:
  # `a - b - borrow` as {difference, borrow out}; *borrow* is 0 or 1.
  @[AlwaysInline]
  def self.sub_borrow(a : UInt64, b : UInt64, borrow : UInt64) : {UInt64, UInt64}
    wide = a.to_u128! &- b.to_u128! &- borrow.to_u128!
    {wide.to_u64!, (wide >> 64).to_u64! & 1}
  end

  # :nodoc:
  # `acc + a * b + carry` as {low, high}. The sum fits 128 bits for any
  # operands: (2^64 - 1)^2 + 2 * (2^64 - 1) = 2^128 - 1.
  @[AlwaysInline]
  def self.mul_add(acc : UInt64, a : UInt64, b : UInt64, carry : UInt64) : {UInt64, UInt64}
    wide = a.to_u128! &* b.to_u128! &+ acc.to_u128! &+ carry.to_u128!
    {wide.to_u64!, (wide >> 64).to_u64!}
  end

  # :nodoc:
  # All ones when *x* is zero, else zero.
  @[AlwaysInline]
  def self.zero_mask(x : UInt64) : UInt64
    ((x | (0_u64 &- x)) >> 63) &- 1
  end

  # :nodoc:
  # All ones when *a* is zero, else zero.
  def self.zero_mask(a : Limbs) : UInt64
    zero_mask(a[0] | a[1] | a[2] | a[3])
  end

  # :nodoc:
  # All ones when *a* equals *b*, else zero.
  def self.equal_mask(a : Limbs, b : Limbs) : UInt64
    zero_mask((a[0] ^ b[0]) | (a[1] ^ b[1]) | (a[2] ^ b[2]) | (a[3] ^ b[3]))
  end

  # :nodoc:
  # *value*, hidden from the optimizer; emits no instruction. Without it
  # LLVM recognizes a mask as a comparison's result and can turn the
  # selection into a branch, and a table lookup into a single load.
  @[AlwaysInline]
  def self.barrier(value : UInt64) : UInt64
    result = uninitialized UInt64
    asm("" : "=r"(result) : "0"(value)) # ameba:disable Lint/UnusedExpression
    result
  end

  # :nodoc:
  # *a* where *mask* is all ones, *b* where it is zero.
  @[AlwaysInline]
  def self.select(mask : UInt64, a : Limbs, b : Limbs) : Limbs
    mask = barrier(mask)
    keep = ~mask
    Limbs[(a[0] & mask) | (b[0] & keep), (a[1] & mask) | (b[1] & keep), (a[2] & mask) | (b[2] & keep), (a[3] & mask) | (b[3] & keep)]
  end

  # :nodoc:
  # `a - b` modulo 2^256 as {difference, borrow out}.
  def self.sub(a : Limbs, b : Limbs) : {Limbs, UInt64}
    d0, borrow = sub_borrow(a[0], b[0], 0_u64)
    d1, borrow = sub_borrow(a[1], b[1], borrow)
    d2, borrow = sub_borrow(a[2], b[2], borrow)
    d3, borrow = sub_borrow(a[3], b[3], borrow)
    {Limbs[d0, d1, d2, d3], borrow}
  end

  # :nodoc:
  # `a + b` modulo 2^256 as {sum, carry out}.
  def self.add(a : Limbs, b : Limbs) : {Limbs, UInt64}
    s0, carry = add_carry(a[0], b[0], 0_u64)
    s1, carry = add_carry(a[1], b[1], carry)
    s2, carry = add_carry(a[2], b[2], carry)
    s3, carry = add_carry(a[3], b[3], carry)
    {Limbs[s0, s1, s2, s3], carry}
  end

  # :nodoc:
  # Residues modulo an odd *m* with 2^255 < m < 2^256.
  #
  # Operands must be in [0, m) unless a method says otherwise, and
  # results are: equal residues have equal limbs. `add`, `sub` and
  # `negate` work on residues in either form. `mul` is Montgomery
  # multiplication, `a * b / R mod m` with R = 2^256: on residues in
  # Montgomery form (`a * R mod m`) it gives the product in Montgomery
  # form.
  struct Modulus
    getter m : Limbs

    # `R mod m`: 1 in Montgomery form.
    getter one : Limbs

    # `R^2 mod m`, which `mul` turns a residue into Montgomery form with.
    @r2 : Limbs

    # `-1 / m mod 2^64`.
    @m_prime : UInt64

    # `m - 2`, the exponent that inverts modulo a prime *m*.
    @m_minus_2 : Limbs

    def initialize(@m : Limbs)
      # Newton's iteration for 1 / m mod 2^64: each step doubles the
      # number of correct low bits, starting from one (m is odd).
      inverse = 1_u64
      6.times { inverse = inverse &* (2_u64 &- @m[0] &* inverse) }
      @m_prime = 0_u64 &- inverse
      @m_minus_2, _ = P256.sub(@m, P256.limbs(2_u64))

      # 2^256 and 2^512 mod m, by doubling 1.
      @one = @r2 = Limbs.new(0_u64)
      power = P256.limbs(1_u64)
      256.times { power = add(power, power) }
      @one = power
      256.times { power = add(power, power) }
      @r2 = power
    end

    # `a mod m` for any 256-bit *a*: `a < 2m`, so one subtraction.
    def reduce(a : Limbs) : Limbs
      reduce_once(a, 0_u64)
    end

    # All ones when `a < m`, else zero.
    def reduced_mask(a : Limbs) : UInt64
      _, borrow = P256.sub(a, @m)
      0_u64 &- borrow
    end

    # `a + b mod m`.
    def add(a : Limbs, b : Limbs) : Limbs
      sum, carry = P256.add(a, b)
      reduce_once(sum, carry)
    end

    # `a - b mod m`.
    def sub(a : Limbs, b : Limbs) : Limbs
      difference, borrow = P256.sub(a, b)
      wrapped, _ = P256.add(difference, P256.select(0_u64 &- borrow, @m, Limbs.new(0_u64)))
      wrapped
    end

    # `-a mod m`.
    def negate(a : Limbs) : Limbs
      sub(Limbs.new(0_u64), a)
    end

    # `a * b / R mod m`: word-by-word Montgomery multiplication
    # (Koç, Acar, Kaliski, "Analyzing and Comparing Montgomery
    # Multiplication Algorithms", 1996, the CIOS method).
    #
    # Each round adds `a * b[i]` and the multiple of m that clears the
    # low limb, then drops that limb. With `a < m` and any 256-bit *b*
    # the accumulator (t4 : t3 : t2 : t1 : t0) stays below 2m, so t4
    # is 0 or 1 and one subtraction of m completes the reduction.
    def mul(a : Limbs, b : Limbs) : Limbs
      a0, a1, a2, a3 = a[0], a[1], a[2], a[3]
      m0, m1, m2, m3 = @m[0], @m[1], @m[2], @m[3]
      t0 = t1 = t2 = t3 = t4 = 0_u64
      4.times do |i|
        b_i = b[i]
        t0, carry = P256.mul_add(t0, a0, b_i, 0_u64)
        t1, carry = P256.mul_add(t1, a1, b_i, carry)
        t2, carry = P256.mul_add(t2, a2, b_i, carry)
        t3, carry = P256.mul_add(t3, a3, b_i, carry)
        t4, t5 = P256.add_carry(t4, carry, 0_u64)

        q = t0 &* @m_prime
        _, carry = P256.mul_add(t0, q, m0, 0_u64)
        t0, carry = P256.mul_add(t1, q, m1, carry)
        t1, carry = P256.mul_add(t2, q, m2, carry)
        t2, carry = P256.mul_add(t3, q, m3, carry)
        t3, carry = P256.add_carry(t4, carry, 0_u64)
        t4 = t5 &+ carry
      end
      reduce_once(Limbs[t0, t1, t2, t3], t4)
    end

    # *a* in Montgomery form.
    def to_montgomery(a : Limbs) : Limbs
      mul(a, @r2)
    end

    # The residue whose Montgomery form is *a*.
    def from_montgomery(a : Limbs) : Limbs
      mul(a, P256.limbs(1_u64))
    end

    # `1 / a` for *a* in Montgomery form, in Montgomery form; 0 for 0.
    # Needs *m* prime: Fermat's `a^(m - 2)`, by square-and-multiply
    # over the exponent's bits. The branch is on the exponent, which
    # is public, so the sequence of operations is the same for every
    # *a*.
    def invert(a : Limbs) : Limbs
      result = @one
      255.downto(0) do |bit|
        result = mul(result, result)
        result = mul(result, a) if @m_minus_2[bit >> 6].bit(bit & 63) == 1
      end
      result
    end

    # `(high * 2^256 + a) mod m` for a value below 2m (*high* is 0 or
    # 1): subtracts m, and keeps the difference unless that borrowed.
    private def reduce_once(a : Limbs, high : UInt64) : Limbs
      difference, borrow = P256.sub(a, @m)
      _, borrow = P256.sub_borrow(high, 0_u64, borrow)
      P256.select(0_u64 &- borrow, a, difference)
    end
  end

  # :nodoc:
  # Residues modulo the field prime p = 2^256 - 2^224 + 2^192 + 2^96 - 1
  # (FIPS 186-4 D.1.2.3).
  FIELD = Modulus.new(Limbs[0xffffffffffffffff_u64, 0x00000000ffffffff_u64, 0x0000000000000000_u64, 0xffffffff00000001_u64])

  # :nodoc:
  # Residues modulo the group order n (FIPS 186-4 D.1.2.3): scalars.
  SCALAR = Modulus.new(Limbs[0xf3b9cac2fc632551_u64, 0xbce6faada7179e84_u64, 0xffffffffffffffff_u64, 0xffffffff00000000_u64])
end
