require "json"

# The type for Smithy `document` shapes: untyped, protocol-agnostic
# content. The accessors mirror `JSON::Any`. Numbers that `Int64` /
# `Float64` can't hold exactly are kept as their wire lexeme
# (`Document::Number`), since Smithy documents allow arbitrary precision.
#
# ```
# AWS::Document.from({"temperature" => 0.7, "stop" => ["a", "b"]})
# ```
struct AWS::Document
  # A JSON number kept as its wire lexeme because no `Int64` / `Float64`
  # reproduces it exactly (out-of-range integers, excess precision, or
  # spellings like `1e3`). Serializes the lexeme verbatim. No bignum
  # support (it would link libgmp); feed `#raw` to `BigInt` /
  # `BigDecimal` if needed.
  struct Number
    # The number exactly as it appeared on the wire.
    getter raw : String

    # Raises `ArgumentError` unless *raw* is exactly one JSON number
    # lexeme, as the stdlib JSON lexer reads it.
    def initialize(raw : String)
      Number.validate_lexeme(raw)
      @raw = raw
    end

    protected def self.validate_lexeme(raw : String) : Nil
      pull = ::JSON::PullParser.new(raw)
      unless (pull.kind.int? || pull.kind.float?) && pull.raw_value == raw
        raise ArgumentError.new("Invalid JSON number lexeme: #{raw.inspect}")
      end
    rescue ::JSON::ParseException
      raise ArgumentError.new("Invalid JSON number lexeme: #{raw.inspect}")
    end

    # Parses the lexeme as `Int64`. Raises `ArgumentError` when out
    # of range or not an integer form.
    def to_i64 : Int64
      @raw.to_i64
    end

    # Parses the lexeme as `Int64`, or `nil` when out of range or
    # not an integer form.
    def to_i64? : Int64?
      @raw.to_i64?
    end

    # The nearest `Float64` (lossy beyond double precision). Raises
    # `ArgumentError` outside `Float64` range (e.g. `1e999`).
    def to_f64 : Float64
      @raw.to_f
    end

    # Like `#to_f64`, but returns `nil` when the magnitude is
    # outside `Float64` range.
    def to_f64? : Float64?
      @raw.to_f?
    end

    # The `Float64` when the lexeme denotes the same decimal as that
    # float's shortest representation (so `1e3`, `1E+3`, `1e23` qualify),
    # else nil. Full decimal expansions of big integers such as 2^64 are
    # rejected even when a `Float64` holds them.
    def to_f64_roundtrip? : Float64?
      f = @raw.to_f?
      return unless f && f.finite?
      canon = Number.canonical(@raw)
      canon && canon == Number.canonical(f.to_s) ? f : nil
    end

    # The value as `Int64` or `Float64` when one represents it exactly,
    # else nil. Must classify every spelling of a value the same way, or
    # `hash` would disagree with `==`.
    def machine_value : Int64 | Float64?
      to_i64? || to_f64_roundtrip? || canonical_integer
    end

    # An in-range integer written in non-integer notation (`1e3`,
    # `9223372036854775807.0`). The exponent bound (19, `Int64::MAX`'s
    # width) only keeps the rebuilt string short; `to_i64?` checks range.
    private def canonical_integer : Int64?
      canon = Number.canonical(@raw)
      return unless canon
      negative, digits, exponent = canon
      return 0_i64 if digits.empty?
      return unless digits.size <= exponent && exponent <= 19
      "#{negative ? "-" : ""}#{digits}#{"0" * (exponent - digits.size)}".to_i64?
    end

    # `{negative, digits, exponent}` with value `±0.<digits> × 10^exponent`:
    # equal for two lexemes iff they denote the same number. `nil` when the
    # exponent overflows `Int64`.
    protected def self.canonical(lexeme : String) : {Bool, String, Int64}?
      negative = lexeme.starts_with?('-')
      rest = negative ? lexeme[1..] : lexeme
      mantissa, _, exponent_part = rest.downcase.partition('e')
      exponent = exponent_part.empty? ? 0_i64 : (exponent_part.to_i64? || return)
      int_part, _, frac_part = mantissa.partition('.')
      digits = int_part + frac_part
      exponent += int_part.size

      leading = digits.size - digits.lstrip('0').size
      digits = digits.strip('0')
      return {false, "", 0_i64} if digits.empty?
      {negative, digits, exponent - leading}
    rescue OverflowError
      nil
    end

    # Exact numeric equality (`1.0 == 1.00 == 1e0`); byte-wise when a
    # canonical form can't be computed.
    def ==(other : Number) : Bool
      a = Number.canonical(@raw)
      b = Number.canonical(other.raw)
      a && b ? a == b : @raw == other.raw
    end

    # True only when `#machine_value` equals *other*:
    # `0.10000000000000000000001` is not `0.1`.
    def ==(other : Int | Float) : Bool
      if exact = machine_value
        exact == other
      else
        false
      end
    end

    # Needed: `Struct#==` would otherwise answer `false`.
    def ==(other : Document) : Bool
      self == other.raw
    end

    def to_s(io : IO) : Nil
      io << @raw
    end

    def inspect(io : IO) : Nil
      io << "AWS::Document::Number(" << @raw << ")"
    end

    def to_json(json : ::JSON::Builder) : Nil
      json.raw(@raw)
    end

    # Consistent with `==`: machine-representable values hash like that
    # number, others by canonical form.
    def hash(hasher)
      if exact = machine_value
        exact.hash(hasher)
      elsif canon = Number.canonical(@raw)
        canon.hash(hasher)
      else
        @raw.hash(hasher)
      end
    end
  end

  # `JSON::Any::Type` plus `Number`.
  alias Type = (Bool | Int64 | Float64 | String | Number |
                Array(Document) | Hash(String, Document))?

  # Reads a document. Integers in range become `Int64`, floats whose
  # `to_s` reproduces the lexeme become `Float64`, other numbers `Number`.
  def self.new(pull : ::JSON::PullParser) : self
    case pull.kind
    when .null?
      new pull.read_null
    when .bool?
      new pull.read_bool
    when .int?
      lexeme = pull.read_raw
      new(lexeme.to_i64? || Number.new(lexeme))
    when .float?
      # `to_f?`: an out-of-range lexeme (`1e999`) becomes a `Number`.
      lexeme = pull.read_raw
      parsed = lexeme.to_f?
      new(parsed && parsed.to_s == lexeme ? parsed : Number.new(lexeme))
    when .string?
      new pull.read_string
    when .begin_array?
      ary = [] of Document
      pull.read_array do
        ary << new(pull)
      end
      new ary
    when .begin_object?
      hash = {} of String => Document
      pull.read_object do |key|
        hash[key] = new(pull)
      end
      new hash
    else
      raise "Unknown pull kind: #{pull.kind}"
    end
  end

  # Returns the raw underlying value.
  getter raw : Type

  # Creates a document wrapping the given value.
  def initialize(@raw : Type)
  end

  # :ditto:
  def self.new(raw : Int) : self
    new(raw.to_i64)
  end

  # :ditto:
  def self.new(raw : Float) : self
    new(raw.to_f64)
  end

  # Deep-converts Crystal values into a document:
  #
  # ```
  # AWS::Document.from({"stop" => ["\n", "Human:"], "nested" => {"k" => 1}})
  # ```
  #
  # Accepts nil, Bool, Int, Float, String, Symbol, arrays, hashes and
  # named tuples of those, `Document`, `Number` and `JSON::Any`.
  def self.from(value : Document) : Document
    value
  end

  # :ditto:
  def self.from(value : Bool | String | Number?) : Document
    new(value)
  end

  # :ditto:
  def self.from(value : Int) : Document
    new(value.to_i64)
  end

  # :ditto:
  def self.from(value : Float) : Document
    new(value.to_f64)
  end

  # :ditto:
  def self.from(value : Symbol) : Document
    new(value.to_s)
  end

  # :ditto:
  def self.from(value : Array) : Document
    new(value.map { |element| from(element).as(Document) })
  end

  # :ditto:
  def self.from(value : Hash) : Document
    hash = {} of String => Document
    value.each { |k, v| hash[k.to_s] = from(v) }
    new(hash)
  end

  # :ditto:
  def self.from(value : NamedTuple) : Document
    hash = {} of String => Document
    value.each { |k, v| hash[k.to_s] = from(v) }
    new(hash)
  end

  # :ditto:
  def self.from(value : ::JSON::Any) : Document
    from(value.raw)
  end

  # Converts to `JSON::Any`. Raises `ArgumentError` for a `Number` with no
  # exact machine value (see `Number#machine_value`); use `#as_f` on that
  # node to accept rounding.
  def to_any : ::JSON::Any
    case raw = @raw
    when Nil, Bool, Int64, Float64, String
      ::JSON::Any.new(raw)
    when Number
      if exact = raw.machine_value
        ::JSON::Any.new(exact)
      else
        raise ArgumentError.new(
          "Document number #{raw.raw.inspect} has no lossless JSON::Any representation")
      end
    when Array(Document)
      ::JSON::Any.new(raw.map { |element| element.to_any.as(::JSON::Any) })
    else
      hash = {} of String => ::JSON::Any
      raw.as(Hash(String, Document)).each { |k, v| hash[k] = v.to_any }
      ::JSON::Any.new(hash)
    end
  end

  # Assumes the underlying value is an `Array` or `Hash` and returns
  # its size. Raises otherwise.
  def size : Int
    case object = @raw
    when Array, Hash
      object.size
    else
      raise "Expected Array or Hash for #size, not #{object.class}"
    end
  end

  # Assumes the underlying value is an `Array` and returns the
  # element at the given index. Raises otherwise.
  def [](index : Int) : Document
    case object = @raw
    when Array
      object[index]
    else
      raise "Expected Array for #[](index : Int), not #{object.class}"
    end
  end

  # Assumes the underlying value is an `Array` and returns the
  # element at the given index, or `nil` if out of bounds.
  # Raises if the underlying value is not an `Array`.
  def []?(index : Int) : Document?
    case object = @raw
    when Array
      object[index]?
    else
      raise "Expected Array for #[]?(index : Int), not #{object.class}"
    end
  end

  # Assumes the underlying value is a `Hash` and returns the element
  # with the given key. Raises otherwise.
  def [](key : String) : Document
    case object = @raw
    when Hash
      object[key]
    else
      raise "Expected Hash for #[](key : String), not #{object.class}"
    end
  end

  # Assumes the underlying value is a `Hash` and returns the element
  # with the given key, or `nil` if the key is not present.
  # Raises if the underlying value is not a `Hash`.
  def []?(key : String) : Document?
    case object = @raw
    when Hash
      object[key]?
    else
      raise "Expected Hash for #[]?(key : String), not #{object.class}"
    end
  end

  # Traverses the depth of a structure and returns the value.
  # Returns `nil` if not found.
  def dig?(index_or_key : Int | String, *subkeys : Int | String) : Document?
    self[index_or_key]?.try &.dig?(*subkeys)
  end

  # :nodoc:
  def dig?(index_or_key : Int | String) : Document?
    case @raw
    when Hash, Array
      self[index_or_key]?
    end
  end

  # Traverses the depth of a structure and returns the value,
  # otherwise raises.
  def dig(index_or_key : Int | String, *subkeys : Int | String) : Document
    self[index_or_key].dig(*subkeys)
  end

  # :nodoc:
  def dig(index_or_key : Int | String) : Document
    self[index_or_key]
  end

  # Checks that the underlying value is `Nil`, and returns `nil`.
  # Raises otherwise.
  def as_nil : Nil
    @raw.as(Nil)
  end

  # Checks that the underlying value is `Bool`, and returns its
  # value. Raises otherwise.
  def as_bool : Bool
    @raw.as(Bool)
  end

  # Checks that the underlying value is `Bool`, and returns its
  # value. Returns `nil` otherwise.
  def as_bool? : Bool?
    as_bool if @raw.is_a?(Bool)
  end

  # Checks that the underlying value is an integer, and returns it
  # as an `Int32`. Raises on any other type, and raises
  # `ArgumentError` / `OverflowError` when a lexeme-preserved
  # integer doesn't fit.
  def as_i : Int32
    case raw = @raw
    when Number then raw.to_i64.to_i
    else             raw.as(Int).to_i
    end
  end

  # Checks that the underlying value is an integer that fits
  # `Int32`, and returns it. Returns `nil` otherwise.
  def as_i? : Int32?
    int = case raw = @raw
          when Number then raw.to_i64?
          when Int    then raw.to_i64
          else             return
          end
    return unless int
    int >= Int32::MIN && int <= Int32::MAX ? int.to_i32 : nil
  end

  # Checks that the underlying value is an integer, and returns it
  # as an `Int64`. Raises on any other type, and raises
  # `ArgumentError` when a lexeme-preserved integer is outside
  # `Int64` range.
  def as_i64 : Int64
    case raw = @raw
    when Number then raw.to_i64
    else             raw.as(Int).to_i64
    end
  end

  # Checks that the underlying value is an integer that fits
  # `Int64`, and returns it. Returns `nil` otherwise.
  def as_i64? : Int64?
    case raw = @raw
    when Number then raw.to_i64?
    when Int64  then raw
    end
  end

  # Checks that the underlying value is numeric, and returns it as a
  # `Float64` (lossy for a `Number` beyond double precision; `#raw_number`
  # is exact). Raises otherwise, and outside `Float64` range (`1e999`).
  def as_f : Float64
    case raw = @raw
    when Int    then raw.to_f
    when Number then raw.to_f64
    else             raw.as(Float64)
    end
  end

  # Like `#as_f`, but returns `nil` on non-numeric types — and on a
  # numeric lexeme whose magnitude no `Float64` can hold.
  def as_f? : Float64?
    case raw = @raw
    when Int    then raw.to_f
    when Number then raw.to_f64?
    else             raw.as?(Float64)
    end
  end

  # Checks that the underlying value is numeric, and returns it as
  # a `Float32`. Raises otherwise.
  def as_f32 : Float32
    case raw = @raw
    when Int    then raw.to_f32
    when Number then raw.to_f64.to_f32
    else             raw.as(Float).to_f32
    end
  end

  # Like `#as_f32`, but returns `nil` on non-numeric types.
  def as_f32? : Float32?
    case raw = @raw
    when Int    then raw.to_f32
    when Float  then raw.to_f32
    when Number then raw.to_f64?.try(&.to_f32)
    end
  end

  # The number's decimal text (exact for any magnitude), or nil when not
  # a number.
  def raw_number : String?
    case raw = @raw
    when Number         then raw.raw
    when Int64, Float64 then raw.to_s
    end
  end

  # Checks that the underlying value is `String`, and returns its
  # value. Raises otherwise.
  def as_s : String
    @raw.as(String)
  end

  # Checks that the underlying value is `String`, and returns its
  # value. Returns `nil` otherwise.
  def as_s? : String?
    as_s if @raw.is_a?(String)
  end

  # Checks that the underlying value is `Array`, and returns its
  # value. Raises otherwise.
  def as_a : Array(Document)
    @raw.as(Array)
  end

  # Checks that the underlying value is `Array`, and returns its
  # value. Returns `nil` otherwise.
  def as_a? : Array(Document)?
    as_a if @raw.is_a?(Array)
  end

  # Checks that the underlying value is `Hash`, and returns its
  # value. Raises otherwise.
  def as_h : Hash(String, Document)
    @raw.as(Hash)
  end

  # Checks that the underlying value is `Hash`, and returns its
  # value. Returns `nil` otherwise.
  def as_h? : Hash(String, Document)?
    as_h if @raw.is_a?(Hash)
  end

  def inspect(io : IO) : Nil
    # Only the outermost node gets the "AWS::Document(…)" wrapper (the
    # same recursion guard as stdlib `JSON::Any`).
    hash = Fiber.current.exec_recursive_hash
    inspect_key = {0_u64, :__aws_document_inspect__}

    hash.put(inspect_key, nil) do
      io << "AWS::Document("
      @raw.inspect(io)
      io << ")"
      return
    ensure
      hash.delete(inspect_key)
    end

    @raw.inspect(io)
  end

  def to_s(io : IO) : Nil
    @raw.to_s(io)
  end

  # :nodoc:
  def pretty_print(pp)
    @raw.pretty_print(pp)
  end

  # Returns `true` if both `self` and *other*'s raw object are equal.
  def ==(other : Document)
    raw == other.raw
  end

  # Returns `true` if the raw object is equal to *other*.
  def ==(other)
    raw == other
  end

  # See `Object#hash(hasher)`
  def_hash raw

  # :nodoc:
  def to_json(json : ::JSON::Builder) : Nil
    @raw.to_json(json)
  end

  # Returns a new document with the `raw` value `dup`ed.
  def dup
    Document.new(raw.dup)
  end

  # Returns a new document with the `raw` value `clone`ed.
  def clone : Document
    Document.new(raw.clone)
  end
end

# Lets plain values compare with documents from either side (`1 == doc`,
# `when /re/`), as stdlib does for `JSON::Any`.
class Object
  def ===(other : AWS::Document)
    self === other.raw
  end
end

struct Value
  def ==(other : AWS::Document)
    self == other.raw
  end
end

class Reference
  def ==(other : AWS::Document)
    self == other.raw
  end
end

class Array
  def ==(other : AWS::Document)
    self == other.raw
  end
end

class Hash
  def ==(other : AWS::Document)
    self == other.raw
  end
end

class Regex
  def ===(other : AWS::Document)
    value = self === other.raw
    $~ = $~
    value
  end
end

# Makes `1000 == Number("1000")` agree with the reverse; `Value#==` would
# answer `false`.
struct Int
  def ==(other : AWS::Document::Number)
    other == self
  end
end

struct Float
  def ==(other : AWS::Document::Number)
    other == self
  end
end
