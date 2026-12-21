require "../spec_helper"
require "../support/mt_stress"
require "../../src/aws-sdk/core/p256"
require "../../src/aws-sdk/core/sigv4a_signer"

private alias P256 = AWS::Core::P256

# Access to the base point table, which only `mul_base` reads.
struct AWS::Core::P256::Point
  def self.table_for_spec : Array(Slice(Point))
    base_table
  end

  # So that the next `mul_base` builds it again.
  def self.drop_base_table : Nil
    @@base_table.set(nil)
  end
end

private ORDER_HEX = "ffffffff00000000ffffffffffffffffbce6faada7179e84f3b9cac2fc632551"
private PRIME_HEX = "ffffffff00000001000000000000000000000000ffffffffffffffffffffffff"

# The base point (FIPS 186-4 D.1.2.3), and small multiples of it computed
# by Python integers and affine formulas.
private G_X      = "6b17d1f2e12c4247f8bce6e563a440f277037d812deb33a0f4a13945d898c296"
private G_Y      = "4fe342e2fe1a7f9b8ee7eb4a7c0f9e162bce33576b315ececbb6406837bf51f5"
private NEG_G_Y  = "b01cbd1c01e58065711814b583f061e9d431cca994cea1313449bf97c840ae0a"
private TWO_G_X  = "7cf27b188d034f7e8a52380304b51ac3c08969e277f21b35a60b48fc47669978"
private TWO_G_Y  = "07775510db8ed040293d9ac69f7430dbba7dade63ce982299e04b79d227873d1"
private NEG_2G_Y = "f888aaee24712fc0d6c26539608bcf244582521ac3167dd661fb4862dd878c2e"

# RFC 6979 appendix A.2.5: the key pair.
private RFC_X  = "c9afa9d845ba75166b5c215767b1d6934e50c3db36e89b127b8a622b120f6721"
private RFC_UX = "60fed4ba255a9d31c961eb74c6356d68c049b8923b61fa6ce669622e60f29fb6"
private RFC_UY = "7903fe1008b8bc99a41ae9e95628bc64f2f1b20c2d7e9f5177a3c294d4462299"

# Reference arithmetic for the specs: integers as 33 little-endian
# bytes in an `Array(Int32)` (room for a 257-bit sum), one byte at a
# time with checked operations, and multiplication by doubling and
# adding. Slow, and nothing like the implementation.
private module Reference
  def self.number(hex : String) : Array(Int32)
    bytes = hex.rjust(66, '0').hexbytes
    Array.new(33) { |i| bytes[32 - i].to_i }
  end

  def self.hex(a : Array(Int32)) : String
    raise "#{a} doesn't fit 256 bits" unless a[32] == 0
    String.build { |io| 31.downto(0) { |i| io << a[i].to_s(16).rjust(2, '0') } }
  end

  def self.add(a : Array(Int32), b : Array(Int32)) : Array(Int32)
    carry = 0
    Array.new(33) do |i|
      sum = a[i] + b[i] + carry
      carry = sum // 256
      sum % 256
    end
  end

  def self.less?(a : Array(Int32), b : Array(Int32)) : Bool
    32.downto(0) { |i| return a[i] < b[i] if a[i] != b[i] }
    false
  end

  # `a - b` for `a >= b`.
  def self.sub(a : Array(Int32), b : Array(Int32)) : Array(Int32)
    borrow = 0
    Array.new(33) do |i|
      difference = a[i] - b[i] - borrow
      borrow = difference < 0 ? 1 : 0
      difference % 256
    end
  end

  def self.mod(a : Array(Int32), m : Array(Int32)) : Array(Int32)
    until less?(a, m)
      a = sub(a, m)
    end
    a
  end

  def self.add_mod(a : Array(Int32), b : Array(Int32), m : Array(Int32)) : Array(Int32)
    mod(add(a, b), m)
  end

  def self.sub_mod(a : Array(Int32), b : Array(Int32), m : Array(Int32)) : Array(Int32)
    less?(a, b) ? sub(add(a, m), b) : sub(a, b)
  end

  def self.mul_mod(a : Array(Int32), b : Array(Int32), m : Array(Int32)) : Array(Int32)
    product = number("0")
    255.downto(0) do |bit|
      product = add_mod(product, product, m)
      product = add_mod(product, a, m) if b[bit // 8].bit(bit % 8) == 1
    end
    product
  end
end

private def limbs(hex : String) : P256::Limbs
  P256.limbs(hex.rjust(64, '0').hexbytes)
end

private def hex(value : P256::Limbs) : String
  P256.bytes(value).hexstring
end

# A point's affine coordinates in hex, nil for the identity.
private def coordinates(point : P256::Point) : {String, String}?
  return if point.identity?
  x, y = point.affine
  {x.to_bytes.hexstring, y.to_bytes.hexstring}
end

private def point(x : String, y : String) : P256::Point
  P256::Point.from_affine?(P256::FieldElement.from_integer(limbs(x)), P256::FieldElement.from_integer(limbs(y))) || raise "(#{x}, #{y}) is not on the curve"
end

# Operands that reach the carries and the final subtraction: values
# around 0, the modulus and powers of 2^64, every mix of all-ones and
# all-zero limbs, and R = 2^256 and R^2 reduced.
private def edge_operands(modulus_hex : String) : Array(String)
  m = Reference.number(modulus_hex)
  one = Reference.number("1")
  values = %w[0 1 2 3].map { |small| Reference.number(small) }
  values << Reference.sub(m, one) << Reference.sub(m, Reference.number("2")) << Reference.sub(m, Reference.number("3"))
  {64, 128, 192}.each do |bits|
    power = Reference.number("1" + "0" * (bits // 4))
    values << power << Reference.sub(power, one) << Reference.add(power, one) << Reference.sub(m, power)
  end
  values << Reference.number("8" + "0" * 63) << Reference.number("7" + "f" * 63)
  16.times do |pattern|
    value = Reference.number((0...4).join { |limb| pattern.bit(3 - limb) == 1 ? "f" * 16 : "0" * 16 })
    values << Reference.mod(value, m)
    values << Reference.sub(m, Reference.mod(value, m)) unless pattern == 0
  end
  r = Reference.mod(Reference.number("1" + "0" * 64), m)
  values << r << Reference.mul_mod(r, r, m) << Reference.sub(m, r)
  values.map { |value| Reference.hex(value) }.uniq!
end

private def random_hex(random : Random) : String
  random.random_bytes(32).hexstring
end

# `P256::Modulus` against `Reference`, for one of the two moduli.
private def describe_modulus(name : String, modulus : P256::Modulus, modulus_hex : String) : Nil
  describe "arithmetic modulo #{name}" do
    m = Reference.number(modulus_hex)
    r = Reference.mod(Reference.number("1" + "0" * 64), m)
    edges = edge_operands(modulus_hex)

    it "has the modulus and R = 2^256 reduced" do
      hex(modulus.m).should eq(modulus_hex)
      hex(modulus.one).should eq(Reference.hex(r))
    end

    it "adds, subtracts and multiplies edge values as the reference does" do
      edges.each_with_index do |a, i|
        edges.each_with_index do |b, j|
          ra, rb = Reference.number(a), Reference.number(b)
          hex(modulus.add(limbs(a), limbs(b))).should eq(Reference.hex(Reference.add_mod(ra, rb, m)))
          hex(modulus.sub(limbs(a), limbs(b))).should eq(Reference.hex(Reference.sub_mod(ra, rb, m)))
          a_montgomery, b_montgomery = modulus.to_montgomery(limbs(a)), modulus.to_montgomery(limbs(b))
          product = modulus.mul(a_montgomery, b_montgomery)
          modulus.mul(b_montgomery, a_montgomery).should eq(product)
          # The reference is slow: one order of each pair.
          hex(modulus.from_montgomery(product)).should eq(Reference.hex(Reference.mul_mod(ra, rb, m))) if i <= j
        end
      end
    end

    it "adds, subtracts and multiplies random values as the reference does" do
      random = Random.new(256)
      200.times do
        a = Reference.hex(Reference.mod(Reference.number(random_hex(random)), m))
        b = Reference.hex(Reference.mod(Reference.number(random_hex(random)), m))
        ra, rb = Reference.number(a), Reference.number(b)
        hex(modulus.add(limbs(a), limbs(b))).should eq(Reference.hex(Reference.add_mod(ra, rb, m)))
        hex(modulus.sub(limbs(a), limbs(b))).should eq(Reference.hex(Reference.sub_mod(ra, rb, m)))
        product = modulus.mul(modulus.to_montgomery(limbs(a)), modulus.to_montgomery(limbs(b)))
        hex(modulus.from_montgomery(product)).should eq(Reference.hex(Reference.mul_mod(ra, rb, m)))
      end
    end

    it "reduces any 256-bit value" do
      random = Random.new(257)
      values = edges + [modulus_hex, Reference.hex(Reference.add(m, Reference.number("1"))), "f" * 64, "f" * 63 + "e"]
      values.concat(Array.new(200) { random_hex(random) })
      values.concat(Array.new(200) { "ffffffff" + random_hex(random)[8..] })
      values.each do |value|
        hex(modulus.reduce(limbs(value))).should eq(Reference.hex(Reference.mod(Reference.number(value), m)))
        (modulus.reduced_mask(limbs(value)) == UInt64::MAX).should eq(Reference.less?(Reference.number(value), m))
      end
    end

    it "negates, and converts to and from Montgomery form" do
      edges.each do |a|
        hex(modulus.negate(limbs(a))).should eq(Reference.hex(Reference.sub_mod(Reference.number("0"), Reference.number(a), m)))
        hex(modulus.to_montgomery(limbs(a))).should eq(Reference.hex(Reference.mul_mod(Reference.number(a), r, m)))
        hex(modulus.from_montgomery(modulus.to_montgomery(limbs(a)))).should eq(a)
      end
    end

    it "inverts: 0 to 0, 1 to 1, -1 to -1, and any other value to what multiplies it to 1" do
      random = Random.new(258)
      zero = P256.limbs(0_u64)
      minus_one = modulus.negate(modulus.one)
      modulus.invert(zero).should eq(zero)
      modulus.invert(modulus.one).should eq(modulus.one)
      modulus.invert(minus_one).should eq(minus_one)
      (edges + Array.new(20) { random_hex(random) }).each do |a|
        value = modulus.to_montgomery(modulus.reduce(limbs(a)))
        next if value == zero
        inverse = modulus.invert(value)
        modulus.mul(value, inverse).should eq(modulus.one)
        modulus.invert(inverse).should eq(value)
      end
    end
  end
end

describe AWS::Core::P256 do
  describe "RFC 6979 appendix A.2.5 (P-256, SHA-256)" do
    key = P256::PrivateKey.new(RFC_X.hexbytes)

    it "derives the public key" do
      key.public_key.x.hexstring.should eq(RFC_UX)
      key.public_key.y.hexstring.should eq(RFC_UY)
    end

    {
      {"sample", "a6e3c57dd01abe90086538398355dd4c3b17aa873382b0f24d6129493d8aad60",
       "efd48b2aacb6a8fd1140dd9cd45e81d69d2c877b56aaf991c34d0ea84eaf3716",
       "f7cb1c942d657c41d436c7a1b6e29f65f3e900dbb9aff4064dc4ab2f843acda8"},
      {"test", "d16b6ae827f17175e040871a1c7ec3500192c4c92677336ec2537acaee0008e0",
       "f1abb023518351cd71d881567b1ea663ed3efcf6c5132b354f28d3b0b7d38367",
       "019f4113742a2b14bd25926b49c649155f267e60d3814b4c0cc84250e46f0083"},
    }.each do |message, nonce, expected_r, expected_s|
      it "signs #{message.inspect} with the published k, r and s" do
        reduced_digest = P256.bytes(P256::SCALAR.reduce(P256.limbs(Digest::SHA256.digest(message))))
        P256::NonceGenerator.new(RFC_X.hexbytes, reduced_digest).next.hexstring.should eq(nonce)

        signature = key.sign(message.to_slice)
        signature.r.hexstring.should eq(expected_r)
        signature.s.hexstring.should eq(expected_s)
        signature.should eq(P256::Signature.new(expected_r.hexbytes, expected_s.hexbytes))
        key.public_key.verify(message.to_slice, signature).should be_true
      end
    end

    # Section 3.2 step h.3, which no published vector reaches: the
    # values are from Python's hmac, following the section.
    it "continues the generator after a rejected candidate" do
      reduced_digest = P256.bytes(P256::SCALAR.reduce(P256.limbs(Digest::SHA256.digest("sample"))))
      nonces = P256::NonceGenerator.new(RFC_X.hexbytes, reduced_digest)
      Array.new(3) { nonces.next.hexstring }.should eq([
        "a6e3c57dd01abe90086538398355dd4c3b17aa873382b0f24d6129493d8aad60",
        "8e83dc490bc5fc4d5992bd63cd87f254adffcb930f8a8011702a88870f638fdb",
        "7b8dc9ad8ce159abca1b9915fc1470e91d5ad2443b3032557e78f47e180ab702",
      ])
    end
  end

  describe AWS::Core::P256::PrivateKey do
    it "accepts the scalars 1 and n-1, whose public keys are G and -G" do
      one = P256::PrivateKey.new(("0" * 63 + "1").hexbytes).public_key
      {one.x.hexstring, one.y.hexstring}.should eq({G_X, G_Y})
      last = P256::PrivateKey.new((ORDER_HEX[0, 62] + "50").hexbytes).public_key
      {last.x.hexstring, last.y.hexstring}.should eq({G_X, NEG_G_Y})
    end

    it "rejects scalars outside [1, n-1] and other sizes" do
      ["0" * 64, ORDER_HEX, ORDER_HEX[0, 62] + "52", "f" * 64].each do |scalar|
        expect_raises(ArgumentError, /\[1, n-1\]/) { P256::PrivateKey.new(scalar.hexbytes) }
      end
      [0, 31, 33].each do |size|
        expect_raises(ArgumentError, /32 bytes/) { P256::PrivateKey.new(Bytes.new(size, 1_u8)) }
      end
    end

    it "keeps the nonces out of the generator's string forms" do
      nonces = P256::NonceGenerator.new(RFC_X.hexbytes, Bytes.new(32, 1_u8))
      nonces.next
      [nonces.to_s, nonces.inspect, nonces.pretty_inspect, "#{nonces}"].each do |text|
        text.should match(/\A#<AWS::Core::P256::NonceGenerator:0x[0-9a-f]+>\z/)
      end
    end

    it "gives the same signatures when several threads sign first, before the base table is built" do
      key = P256::PrivateKey.new(RFC_X.hexbytes)
      expected = key.sign("sample".to_slice)
      mismatches = Atomic(Int32).new(0)
      5.times do
        P256::Point.drop_base_table
        AWS::Spec.mt_stress(fibers: 8, workers: 4, iterations: 1) do |_|
          mismatches.add(1) unless key.sign("sample".to_slice) == expected
        end
      end
      mismatches.get.should eq(0)
    end

    it "keeps the scalar out of its string forms" do
      key = P256::PrivateKey.new(RFC_X.hexbytes)
      [key.to_s, key.inspect, key.pretty_inspect, "#{key}"].each do |text|
        text.should match(/\A#<AWS::Core::P256::PrivateKey:0x[0-9a-f]+>\z/)
      end
    end

    # Deterministic signatures by OpenSSL 4.1 (Python's cryptography,
    # `deterministic_signing=True`).
    it "signs with the scalars 1 and n-1 as OpenSSL does" do
      signature = P256::PrivateKey.new(("0" * 63 + "1").hexbytes).sign("sample".to_slice)
      signature.r.hexstring.should eq("0466341174d59e93eb984c2a7c923a80ab99a9e91555bc73ebd8073d4c722121")
      signature.s.hexstring.should eq("998f2b7bb63082e976215e6ae46344d66d2d4edea67d65d91595f21311df5030")
      signature = P256::PrivateKey.new((ORDER_HEX[0, 62] + "50").hexbytes).sign("sample".to_slice)
      signature.r.hexstring.should eq("a2e09df104aafc802a50c6684f6db83355a0a2588585a778b311e7e6c7c600ce")
      signature.s.hexstring.should eq("b783aa569666ddbb05d0a5b9ce18b2757b27e2f6a4b4b1a3e4b4ced21f4174b2")
    end

    it "signs digests 0, n-1 and 2^256-1 as OpenSSL does, and a digest of n or more as its residue" do
      key = P256::PrivateKey.new(RFC_X.hexbytes)
      {
        {"0" * 64, "68897a78df51058b490c6012251c95921abba96e2e488c8cc998942e440db9b7", "80587fb387363a1df2c9e83c00f8ca990fc0a55b5e470946499b82ca3b552a87"},
        {ORDER_HEX[0, 62] + "50", "c675c43e829a5e838be6014515bcc7d82fb8d3053c770d32d322a9e9e35530e7", "49996eb95b9f4471484b96cd60fef80a14f6504ed7279e133404a61e1ab8aee5"},
        {"f" * 64, "1f2adbc54b88764c279f689fc9505959fc9e73e80dc20889a4e0be91865de75b", "9d109b65e2fbfc0ae42ba0b2e5f03670cd458cff4882df6783f3d93d607d1755"},
      }.each do |digest, expected_r, expected_s|
        signature = key.sign_digest(digest.hexbytes)
        {signature.r.hexstring, signature.s.hexstring}.should eq({expected_r, expected_s})
        key.public_key.verify_digest(digest.hexbytes, signature).should be_true
      end

      # n is 0 mod n, n + 1 is 1, and 2^256 - 1 is 2^256 - 1 - n.
      key.sign_digest(ORDER_HEX.hexbytes).should eq(key.sign_digest(("0" * 64).hexbytes))
      key.sign_digest((ORDER_HEX[0, 62] + "52").hexbytes).should eq(key.sign_digest(("0" * 63 + "1").hexbytes))
      key.sign_digest(("f" * 64).hexbytes).should eq(key.sign_digest("00000000ffffffff00000000000000004319055258e8617b0c46353d039cdaae".hexbytes))
    end

    it "is deterministic, and signs different messages differently" do
      key = P256::PrivateKey.new(RFC_X.hexbytes)
      key.sign("a".to_slice).should eq(key.sign("a".to_slice))
      key.sign("a".to_slice).should_not eq(key.sign("b".to_slice))
      key.sign(Bytes.empty).should eq(key.sign(Bytes.empty))
    end

    it "signs with one key from several threads at once" do
      key = P256::PrivateKey.new(RFC_X.hexbytes)
      public_key = key.public_key
      messages = Array.new(8) { |i| "message #{i}".to_slice }
      expected = messages.map { |message| key.sign(message) }
      mismatches = Atomic(Int32).new(0)
      AWS::Spec.mt_stress(fibers: 8, workers: 4, iterations: 5) do |i|
        mismatches.add(1) unless key.sign(messages[i]) == expected[i]
        mismatches.add(1) unless key.public_key == public_key
        mismatches.add(1) unless public_key.verify(messages[i], expected[i])
      end
      mismatches.get.should eq(0)
    end

    it "skips nonce candidates that are 0, n or more" do
      key = P256::PrivateKey.new(RFC_X.hexbytes)
      digest = Digest::SHA256.digest("sample")
      valid = "a6e3c57dd01abe90086538398355dd4c3b17aa873382b0f24d6129493d8aad60"
      candidates = ["0" * 64, ORDER_HEX, ORDER_HEX[0, 62] + "52", "f" * 64, valid, RFC_X]
      consumed = 0
      signature = key.sign_digest(digest) do
        consumed += 1
        candidates[consumed - 1].hexbytes
      end
      consumed.should eq(5)
      signature.should eq(key.sign("sample".to_slice))
    end

    it "uses the nonce candidates 1 and n-1" do
      key = P256::PrivateKey.new(RFC_X.hexbytes)
      digest = Digest::SHA256.digest("sample")
      # k = 1 and k = n - 1 give the points G and -G: r is G's x mod n.
      ["0" * 63 + "1", ORDER_HEX[0, 62] + "50"].each do |k|
        signature = key.sign_digest(digest) { k.hexbytes }
        signature.r.hexstring.should eq(G_X)
        key.public_key.verify_digest(digest, signature).should be_true
      end
    end

    it "skips a nonce candidate that gives s = 0" do
      n = P256::SCALAR
      # With nonce k and r = (k * G).x mod n, the key d = -z / r has
      # z + r * d = 0.
      k = limbs("a6e3c57dd01abe90086538398355dd4c3b17aa873382b0f24d6129493d8aad60")
      digest = Digest::SHA256.digest("sample")
      z = n.reduce(P256.limbs(digest))
      r = n.reduce(P256::Point.mul_base(k).affine[0].to_integer)
      d = n.from_montgomery(n.mul(n.negate(n.to_montgomery(z)), n.invert(n.to_montgomery(r))))
      key = P256::PrivateKey.new(P256.bytes(d))

      candidates = [P256.bytes(k), RFC_X.hexbytes, Bytes.new(32, 1_u8)]
      consumed = 0
      signature = key.sign_digest(digest) do
        consumed += 1
        candidates[consumed - 1]
      end
      consumed.should eq(2)
      signature.should eq(key.sign_digest(digest) { RFC_X.hexbytes })
      key.public_key.verify_digest(digest, signature).should be_true
    end
  end

  describe AWS::Core::P256::PublicKey do
    it "takes a point on the curve" do
      key = P256::PublicKey.new(RFC_UX.hexbytes, RFC_UY.hexbytes)
      {key.x.hexstring, key.y.hexstring}.should eq({RFC_UX, RFC_UY})
      key.should eq(P256::PrivateKey.new(RFC_X.hexbytes).public_key)
    end

    it "rejects points off the curve, coordinates of p or more, and other sizes" do
      off_curve = {
        {G_X, G_Y[0, 62] + "f4"},
        {G_Y, G_X},
        {"0" * 64, "0" * 64},
        {RFC_UX, G_Y},
      }
      off_curve.each do |x, y|
        expect_raises(ArgumentError, /not on the curve/) { P256::PublicKey.new(x.hexbytes, y.hexbytes) }
      end
      {
        {PRIME_HEX, G_Y},
        {G_X, PRIME_HEX},
        {"f" * 64, G_Y},
        {G_X, "f" * 64},
      }.each do |x, y|
        expect_raises(ArgumentError, /below p/) { P256::PublicKey.new(x.hexbytes, y.hexbytes) }
      end
      expect_raises(ArgumentError, /32 bytes/) { P256::PublicKey.new(G_X.hexbytes[1..], G_Y.hexbytes) }
      expect_raises(ArgumentError, /32 bytes/) { P256::PublicKey.new(G_X.hexbytes, Bytes.new(33)) }
    end

    it "rejects r and s outside [1, n-1], and any change to a valid signature" do
      private_key = P256::PrivateKey.new(RFC_X.hexbytes)
      key = private_key.public_key
      message = "sample".to_slice
      signature = private_key.sign(message)
      r, s = signature.r, signature.s
      key.verify(message, signature).should be_true

      zero = Bytes.new(32)
      order = ORDER_HEX.hexbytes
      order_plus_one = (ORDER_HEX[0, 62] + "52").hexbytes
      [
        P256::Signature.new(zero, s), P256::Signature.new(r, zero), P256::Signature.new(zero, zero),
        P256::Signature.new(order, s), P256::Signature.new(r, order), P256::Signature.new(order_plus_one, s),
        P256::Signature.new(Bytes.new(32, 0xff_u8), s), P256::Signature.new(r, Bytes.new(32, 0xff_u8)),
        P256::Signature.new(s, r),
      ].each do |invalid|
        key.verify(message, invalid).should be_false
      end
      32.times do |i|
        flipped = r.dup
        flipped[i] ^= 0x01_u8
        key.verify(message, P256::Signature.new(flipped, s)).should be_false
        flipped = s.dup
        flipped[i] ^= 0x80_u8
        key.verify(message, P256::Signature.new(r, flipped)).should be_false
      end
      key.verify("sampl".to_slice, signature).should be_false
      P256::PrivateKey.new(Bytes.new(32, 1_u8)).public_key.verify(message, signature).should be_false
    end

    it "accepts n - s for s (there is no low-s rule)" do
      private_key = P256::PrivateKey.new(RFC_X.hexbytes)
      signature = private_key.sign("sample".to_slice)
      negated = P256.bytes(P256::SCALAR.negate(P256.limbs(signature.s)))
      private_key.public_key.verify("sample".to_slice, P256::Signature.new(signature.r, negated)).should be_true
    end

    it "returns false when the verification point is the identity" do
      n = P256::SCALAR
      private_key = P256::PrivateKey.new(RFC_X.hexbytes)
      # With z = -r * d, (z / s) * G + (r / s) * Q is the identity.
      signature = private_key.sign("sample".to_slice)
      z = n.from_montgomery(n.negate(n.mul(n.to_montgomery(P256.limbs(signature.r)), n.to_montgomery(limbs(RFC_X)))))
      private_key.public_key.verify_digest(P256.bytes(z), signature).should be_false
    end

    it "verifies when the two points it adds are equal" do
      n = P256::SCALAR
      d = n.to_montgomery(limbs(RFC_X))
      # With z = r * d and s = 2 * z / k, both (z / s) * G and
      # (r / s) * Q are (k / 2) * G, and their sum is k * G.
      k = limbs("d16b6ae827f17175e040871a1c7ec3500192c4c92677336ec2537acaee0008e0")
      r = n.reduce(P256::Point.mul_base(k).affine[0].to_integer)
      z = n.mul(n.to_montgomery(r), d)
      s = n.mul(n.add(z, z), n.invert(n.to_montgomery(k)))
      signature = P256::Signature.new(P256.bytes(r), P256.bytes(n.from_montgomery(s)))
      P256::PrivateKey.new(RFC_X.hexbytes).public_key.verify_digest(P256.bytes(n.from_montgomery(z)), signature).should be_true
    end
  end

  describe AWS::Core::P256::Signature do
    it "encodes DER integers in their shortest non-negative form" do
      {
        {"0" * 63 + "1", "0" * 63 + "1", "3006020101020101"},
        {"0" * 62 + "7f", "0" * 62 + "80", "300702017f02020080"},
        {"0" * 60 + "0100", "0" * 60 + "ffff", "300902020100020300ffff"},
        {"0" * 64, "0" * 64, "3006020100020100"},
        {"7f" + "ff" * 31, "80" + "00" * 31, "3045" + "0220" + "7f" + "ff" * 31 + "0221" + "0080" + "00" * 31},
        {"ff" * 32, "ff" * 32, "3046" + "022100" + "ff" * 32 + "022100" + "ff" * 32},
      }.each do |r_hex, s_hex, der|
        signature = P256::Signature.new(r_hex.hexbytes, s_hex.hexbytes)
        signature.to_der.hexstring.should eq(der)
        P256::Signature.from_der(der.hexbytes).should eq(signature)
      end
    end

    it "rejects what isn't strict DER of two integers below 2^256" do
      {
        "",                                              # empty
        "30",                                            # truncated header
        "3000",                                          # no integers
        "3003020101",                                    # one integer
        "300602010102010100",                            # a byte after the sequence
        "3007020101020101",                              # length longer than the content
        "3005020101020101",                              # length shorter than the content
        "300702010102010100",                            # a byte after s inside the sequence
        "3106020101020101",                              # not a sequence
        "3006030101020101",                              # r is not an integer
        "3006020101040101",                              # s is not an integer
        "308106020101020101",                            # long-form sequence length
        "30070281010102" + "0101",                       # long-form integer length
        "3080020101020101" + "0000",                     # indefinite length
        "30050200020101",                                # empty integer
        "3006020180020101",                              # negative r
        "30060201010201ff",                              # negative s
        "300702020001020101",                            # r with a needless leading zero
        "30070201010202007f",                            # s with a needless leading zero
        "3026" + "0221" + "01" + "00" * 32 + "020101",   # r = 2^256
        "3027" + "0222" + "0000" + "ff" * 32 + "020101", # r in 34 bytes
        "3006020101020201",                              # s shorter than its length
      }.each do |der|
        expect_raises(ArgumentError, /P-256 signature/) { P256::Signature.from_der(der.hexbytes) }
      end
    end

    it "needs 32-byte r and s" do
      expect_raises(ArgumentError, /32 bytes/) { P256::Signature.new(Bytes.new(31), Bytes.new(32)) }
      expect_raises(ArgumentError, /32 bytes/) { P256::Signature.new(Bytes.new(32), Bytes.new(33)) }
    end

    it "shows r and s in hex" do
      P256::Signature.new(Bytes.new(32, 0xab_u8), Bytes.new(32, 0x01_u8)).inspect.should eq("#<AWS::Core::P256::Signature r=#{"ab" * 32} s=#{"01" * 32}>")
    end

    it "produces signatures that verify across many inputs (DER lengths vary with r and s)" do
      key = AWS::Core::SigV4aSigner.derive_private_key("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG+bPxRfiCYEXAMPLEKEY")
      public_key = key.public_key
      verifier = AWS::Core::P256::PublicKey.new(public_key.x, public_key.y)
      lengths = Set(Int32).new
      200.times do |i|
        message = "message #{i}".to_slice
        der = key.sign(message).to_der
        lengths << der.size
        verifier.verify(message, AWS::Core::P256::Signature.from_der(der)).should be_true
      end
      lengths.size.should be > 1
    end
  end

  describe_modulus("the field prime", P256::FIELD, PRIME_HEX)
  describe_modulus("the group order", P256::SCALAR, ORDER_HEX)
  # The curve's moduli have a top limb too small for a multiplication
  # round to carry into the accumulator's sixth limb; the largest
  # 256-bit prime, 2^256 - 189, does.
  describe_modulus("a prime with all-ones upper limbs", P256::Modulus.new(P256.limbs(("f" * 62 + "43").hexbytes)), "f" * 62 + "43")

  describe AWS::Core::P256::Point do
    g = P256::Point::G
    identity = P256::Point::IDENTITY

    it "has the base point, on the curve" do
      coordinates(g).should eq({G_X, G_Y})
      P256::Point.from_affine?(g.x, g.y).should_not be_nil
      P256::Point.from_affine?(g.x, g.y + P256::FieldElement::ONE).should be_nil
      P256::Point.from_affine?(P256::FieldElement::ZERO, P256::FieldElement::ZERO).should be_nil
    end

    it "adds with the identity, an opposite, and an equal point" do
      minus_g = point(G_X, NEG_G_Y)
      coordinates(g + identity).should eq({G_X, G_Y})
      coordinates(identity + g).should eq({G_X, G_Y})
      coordinates(identity + identity).should be_nil
      coordinates(g + minus_g).should be_nil
      coordinates(minus_g + g).should be_nil
      coordinates(g + g).should eq({TWO_G_X, TWO_G_Y})
      coordinates(g.double).should eq({TWO_G_X, TWO_G_Y})
      coordinates(identity.double).should be_nil
      coordinates(minus_g + minus_g).should eq({TWO_G_X, NEG_2G_Y})
      coordinates(g.double + minus_g).should eq({G_X, G_Y})
      identity.affine.should eq({P256::FieldElement::ZERO, P256::FieldElement::ZERO})
    end

    it "adds points whose coordinates aren't normalized" do
      # 3G as 2G + G and as G + 2G, and 4G as 2G + 2G and 3G + G,
      # from operands with Z other than 1.
      three_g = {"5ecbe4d1a6330a44c8f7ef951d4bf165e6c6b721efada985fb41661bc6e7fd6c", "8734640c4998ff7e374b06ce1a64a2ecd82ab036384fb83d9a79b127a27d5032"}
      two_g = g + g
      coordinates(two_g + g).should eq(three_g)
      coordinates(g + two_g).should eq(three_g)
      coordinates(two_g + two_g).should eq(coordinates((two_g + g) + g))
      coordinates((two_g + g) + (two_g + two_g)).should eq(coordinates(g.mul(limbs("7"))))
    end

    # Expected points computed with Python integers and affine formulas,
    # and by OpenSSL as public keys.
    it "multiplies the base point by edge scalars" do
      {
        {"0", nil},
        {"1", {G_X, G_Y}},
        {"2", {TWO_G_X, TWO_G_Y}},
        {"3", {"5ecbe4d1a6330a44c8f7ef951d4bf165e6c6b721efada985fb41661bc6e7fd6c", "8734640c4998ff7e374b06ce1a64a2ecd82ab036384fb83d9a79b127a27d5032"}},
        {ORDER_HEX[0, 62] + "4f", {TWO_G_X, NEG_2G_Y}},
        {ORDER_HEX[0, 62] + "50", {G_X, NEG_G_Y}},
        {ORDER_HEX, nil},
        {ORDER_HEX[0, 62] + "52", {G_X, G_Y}},
        {"8" + "0" * 63, {"77b20a912e6b23135066e911891524bc4efe3560e3e92350b52dec8f375f2b54", "a3dc291825cea3f7f7b10bfcdd038a72df623da1e850e0f1caa801fcd6cc67ff"}},
        {"f" * 64, {"f72cbd240e26c0d21b1023179586eb532c6102c49c3677cc1a3d132b9db9d31a", "43e4ca77e2a36621dc0dbd91bfe7a5d223250ef0cdca831ee453d93fa83408a7"}},
        {RFC_X, {RFC_UX, RFC_UY}},
      }.each do |scalar, expected|
        coordinates(P256::Point.mul_base(limbs(scalar))).should eq(expected)
        coordinates(g.mul(limbs(scalar))).should eq(expected)
      end
    end

    it "multiplies the base point the same way with and without its table" do
      random = Random.new(259)
      scalars = ["f" * 64, "0f" * 32, "f0" * 32, "1" * 64, "8" * 64, "0" * 32 + "f" * 32, "f" * 32 + "0" * 32]
      64.times { |digit| scalars << ("0" * (63 - digit) + "f" + "0" * digit) }
      scalars.concat(Array.new(24) { random_hex(random) })
      scalars.each do |scalar|
        coordinates(P256::Point.mul_base(limbs(scalar))).should eq(coordinates(g.mul(limbs(scalar))))
      end
    end

    it "multiplies other points: (a * G) * b is (a * b) * G" do
      n = P256::SCALAR
      random = Random.new(260)
      pairs = [{"2", ORDER_HEX[0, 62] + "50"}, {RFC_X, ORDER_HEX}, {RFC_X, "0"}, {RFC_X, "1"}, {ORDER_HEX[0, 62] + "50", ORDER_HEX[0, 62] + "50"}, {RFC_X, "f" * 64}]
      pairs.concat(Array.new(8) { {random_hex(random), random_hex(random)} })
      pairs.each do |a, b|
        product = n.from_montgomery(n.mul(n.to_montgomery(n.reduce(limbs(a))), n.to_montgomery(n.reduce(limbs(b)))))
        coordinates(P256::Point.mul_base(limbs(a)).mul(limbs(b))).should eq(coordinates(P256::Point.mul_base(product)))
      end
      coordinates(identity.mul(limbs(RFC_X))).should be_nil
    end

    it "looks up every entry of a table" do
      table = P256::Point.table_for_spec[5]
      table.size.should eq(16)
      16.times do |index|
        P256::Point.lookup(table, index.to_u64).should eq(table[index])
      end
      coordinates(P256::Point.table_for_spec[0][1]).should eq({G_X, G_Y})
      coordinates(P256::Point.table_for_spec[1][1]).should eq(coordinates(g.mul(limbs("10"))))
      coordinates(P256::Point.table_for_spec[63][15]).should eq(coordinates(g.mul(limbs("f" + "0" * 63))))
    end
  end
end
