require "./modulus"

# Points of the NIST P-256 curve, y^2 = x^3 - 3x + b over the field of
# p elements.
#
# The arithmetic operators in this file act on `FieldElement` and
# `Point` only, never on integers. `FieldElement#+`, `#-`, `#*`,
# `#invert`, `Point#+`, `#double`, `#mul`, `#affine`, `Point.mul_base`
# and `Point.lookup` are constant-time in their operands; what is not
# says so.
module AWS::Core::P256
  # :nodoc:
  # An element of the field, held in Montgomery form.
  struct FieldElement
    # Montgomery form of the element, in [0, p).
    getter limbs : Limbs

    def initialize(@limbs : Limbs)
    end

    ZERO = new(Limbs.new(0_u64))
    ONE  = new(FIELD.one)

    # The element *value* mod p.
    def self.from_integer(value : Limbs) : self
      new(FIELD.to_montgomery(FIELD.reduce(value)))
    end

    # The element with this 32-byte big-endian encoding, nil when the
    # encoded integer is not below p. Not constant-time in whether it is.
    def self.from_bytes?(bytes : Bytes) : self?
      value = P256.limbs(bytes)
      new(FIELD.to_montgomery(value)) if FIELD.reduced_mask(value) != 0
    end

    # The element as an integer in [0, p).
    def to_integer : Limbs
      FIELD.from_montgomery(@limbs)
    end

    # The element's 32-byte big-endian encoding.
    def to_bytes : Bytes
      P256.bytes(to_integer)
    end

    def +(other : FieldElement) : FieldElement
      FieldElement.new(FIELD.add(@limbs, other.limbs))
    end

    def -(other : FieldElement) : FieldElement
      FieldElement.new(FIELD.sub(@limbs, other.limbs))
    end

    def *(other : FieldElement) : FieldElement
      FieldElement.new(FIELD.mul(@limbs, other.limbs))
    end

    # `1 / self`; 0 for 0.
    def invert : FieldElement
      FieldElement.new(FIELD.invert(@limbs))
    end

    # Not constant-time: for public values.
    def zero? : Bool
      P256.zero_mask(@limbs) != 0
    end

    # Not constant-time: for public values.
    def ==(other : FieldElement) : Bool
      P256.equal_mask(@limbs, other.limbs) != 0
    end
  end

  # :nodoc:
  # The curve's coefficient b (FIPS 186-4 D.1.2.3).
  B = FieldElement.from_integer(Limbs[0x3bce3c3e27d2604b_u64, 0x651d06b0cc53b0f6_u64, 0xb3ebbd55769886bc_u64, 0x5ac635d8aa3a93e7_u64])

  # :nodoc:
  # A point in homogeneous projective coordinates: (X : Y : Z) stands
  # for the affine point (X / Z, Y / Z), and (0 : 1 : 0) for the point
  # at infinity, the group's identity. Every instance is on the curve.
  struct Point
    getter x : FieldElement
    getter y : FieldElement
    getter z : FieldElement

    protected def initialize(@x : FieldElement, @y : FieldElement, @z : FieldElement)
    end

    IDENTITY = new(FieldElement::ZERO, FieldElement::ONE, FieldElement::ZERO)

    # The base point G (FIPS 186-4 D.1.2.3).
    G = new(
      FieldElement.from_integer(Limbs[0xf4a13945d898c296_u64, 0x77037d812deb33a0_u64, 0xf8bce6e563a440f2_u64, 0x6b17d1f2e12c4247_u64]),
      FieldElement.from_integer(Limbs[0xcbb6406837bf51f5_u64, 0x2bce33576b315ece_u64, 0x8ee7eb4a7c0f9e16_u64, 0x4fe342e2fe1a7f9b_u64]),
      FieldElement::ONE,
    )

    # Built by the first `mul_base`. Atomic, so that a thread sees a
    # finished table or none; racing threads each build the same one.
    @@base_table = Atomic(Array(Slice(Point))?).new(nil)

    # `base_table[i][j]` is `j * 16^i * G`, for the 64 four-bit digits
    # of a scalar.
    protected def self.base_table : Array(Slice(Point))
      @@base_table.get || begin
        base = G
        table = Array.new(64) do
          window, base = multiples(base)
          window
        end
        @@base_table.set(table)
        table
      end
    end

    # The point with affine coordinates (x, y), nil when they don't
    # satisfy the curve equation. Not constant-time: for public points.
    def self.from_affine?(x : FieldElement, y : FieldElement) : self?
      three = FieldElement::ONE + FieldElement::ONE + FieldElement::ONE
      new(x, y, FieldElement::ONE) if y * y == x * x * x - three * x + B
    end

    # Not constant-time: for public points.
    def identity? : Bool
      @z.zero?
    end

    # The affine coordinates; (0, 0) for the identity. The inversion
    # is Fermat's, by a fixed exponent.
    def affine : {FieldElement, FieldElement}
      z_inverse = @z.invert
      {@x * z_inverse, @y * z_inverse}
    end

    # Complete addition for a = -3: Renes, Costello and Batina,
    # "Complete addition formulas for prime order elliptic curves"
    # (EUROCRYPT 2016, https://eprint.iacr.org/2015/1060), Algorithm 4,
    # step by step. It has no exceptional cases: the operands can be
    # equal, opposite or the identity.
    def +(other : Point) : Point
      x1, y1, z1 = @x, @y, @z
      x2, y2, z2 = other.x, other.y, other.z
      b = B

      t0 = x1 * x2 #  1
      t1 = y1 * y2 #  2
      t2 = z1 * z2 #  3
      t3 = x1 + y1 #  4
      t4 = x2 + y2 #  5
      t3 = t3 * t4 #  6
      t4 = t0 + t1 #  7
      t3 = t3 - t4 #  8
      t4 = y1 + z1 #  9
      x3 = y2 + z2 # 10
      t4 = t4 * x3 # 11
      x3 = t1 + t2 # 12
      t4 = t4 - x3 # 13
      x3 = x1 + z1 # 14
      y3 = x2 + z2 # 15
      x3 = x3 * y3 # 16
      y3 = t0 + t2 # 17
      y3 = x3 - y3 # 18
      z3 = b * t2  # 19
      x3 = y3 - z3 # 20
      z3 = x3 + x3 # 21
      x3 = x3 + z3 # 22
      z3 = t1 - x3 # 23
      x3 = t1 + x3 # 24
      y3 = b * y3  # 25
      t1 = t2 + t2 # 26
      t2 = t1 + t2 # 27
      y3 = y3 - t2 # 28
      y3 = y3 - t0 # 29
      t1 = y3 + y3 # 30
      y3 = t1 + y3 # 31
      t1 = t0 + t0 # 32
      t0 = t1 + t0 # 33
      t0 = t0 - t2 # 34
      t1 = t4 * y3 # 35
      t2 = t0 * y3 # 36
      y3 = x3 * z3 # 37
      y3 = y3 + t2 # 38
      x3 = t3 * x3 # 39
      x3 = x3 - t1 # 40
      z3 = t4 * z3 # 41
      t1 = t3 * t0 # 42
      z3 = z3 + t1 # 43

      Point.new(x3, y3, z3)
    end

    # `2 * self`, by the same formulas.
    def double : Point
      self + self
    end

    # `scalar * self` for any 256-bit scalar: four doublings and one
    # addition of a table entry per four-bit digit, from the most
    # significant, whatever the scalar.
    def mul(scalar : Limbs) : Point
      table, _ = Point.multiples(self)
      digits = Point.digits(scalar)
      result = IDENTITY
      63.downto(0) do |i|
        4.times { result = result.double }
        result += Point.lookup(table, digits[i])
      end
      result
    end

    # `scalar * G` for any 256-bit scalar: one addition of a table
    # entry per four-bit digit, whatever the scalar.
    def self.mul_base(scalar : Limbs) : Point
      digits = digits(scalar)
      result = IDENTITY
      base_table.each_with_index do |table, i|
        result += lookup(table, digits[i])
      end
      result
    end

    # `table[index]`, reading every entry so that the memory accessed
    # doesn't depend on *index*.
    def self.lookup(table : Slice(Point), index : UInt64) : Point
      x = y = z = Limbs.new(0_u64)
      table.each_with_index do |entry, position|
        mask = P256.zero_mask(position.to_u64! ^ index)
        x = P256.select(mask, entry.x.limbs, x)
        y = P256.select(mask, entry.y.limbs, y)
        z = P256.select(mask, entry.z.limbs, z)
      end
      new(FieldElement.new(x), FieldElement.new(y), FieldElement.new(z))
    end

    # The 64 four-bit digits of *scalar*, least significant first.
    protected def self.digits(scalar : Limbs) : StaticArray(UInt64, 64)
      StaticArray(UInt64, 64).new { |i| (scalar[i >> 4] >> ((i & 15) << 2)) & 0xf }
    end

    # `{[0 * P, 1 * P, ..., 15 * P], 16 * P}` for a point P.
    protected def self.multiples(point : Point) : {Slice(Point), Point}
      multiple = IDENTITY
      table = Slice(Point).new(16, read_only: true) do
        entry = multiple
        multiple += point
        entry
      end
      {table, multiple}
    end
  end
end
