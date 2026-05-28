require "json"

# JMESPath built-in functions
# (https://jmespath.org/specification.html#built-in-functions).
# Type and arity errors raise `JMESPath::RuntimeError`; unimplemented
# functions raise "unknown function" rather than returning null.
module AWS::JMESPath::Functions
  NULL = ::JSON::Any.new(nil)

  def self.call(name : String, args : Array(::JSON::Any)) : ::JSON::Any
    case name
    when "abs"         then abs(args)
    when "avg"         then avg(args)
    when "ceil"        then ceil(args)
    when "contains"    then contains(args)
    when "items"       then items(args)
    when "from_items"  then from_items(args)
    when "zip"         then zip(args)
    when "ends_with"   then ends_with(args)
    when "floor"       then floor(args)
    when "join"        then join(args)
    when "keys"        then keys(args)
    when "length"      then length(args)
    when "max"         then max(args)
    when "merge"       then merge(args)
    when "min"         then min(args)
    when "not_null"    then not_null(args)
    when "reverse"     then reverse(args)
    when "sort"        then sort(args)
    when "starts_with" then starts_with(args)
    when "sum"         then sum(args)
    when "to_array"    then to_array(args)
    when "to_number"   then to_number(args)
    when "to_string"   then to_string(args)
    when "type"        then type_of(args)
    when "values"      then values(args)
    else                    raise ::AWS::JMESPath::RuntimeError.new("unknown function: #{name}")
    end
  end

  private def self.arity!(name : String, args : Array(::JSON::Any), expected : Int32) : Nil
    return if args.size == expected
    raise ::AWS::JMESPath::RuntimeError.new("function #{name} expected #{expected} argument(s), got #{args.size}")
  end

  private def self.arity_at_least!(name : String, args : Array(::JSON::Any), min : Int32) : Nil
    return if args.size >= min
    raise ::AWS::JMESPath::RuntimeError.new("function #{name} expected at least #{min} argument(s), got #{args.size}")
  end

  private def self.as_number!(name : String, value : ::JSON::Any) : Float64
    case raw = value.raw
    when Int64, Int32 then raw.to_f
    when Float64      then raw
    else                   raise ::AWS::JMESPath::RuntimeError.new("#{name}: expected number, got #{type_name(value)}")
    end
  end

  private def self.as_string!(name : String, value : ::JSON::Any) : String
    case raw = value.raw
    when String then raw
    else             raise ::AWS::JMESPath::RuntimeError.new("#{name}: expected string, got #{type_name(value)}")
    end
  end

  private def self.as_array!(name : String, value : ::JSON::Any) : Array(::JSON::Any)
    case raw = value.raw
    when Array then raw
    else            raise ::AWS::JMESPath::RuntimeError.new("#{name}: expected array, got #{type_name(value)}")
    end
  end

  # The spec's `type()` name for a value.
  def self.type_name(value : ::JSON::Any) : String
    case value.raw
    when Nil                   then "null"
    when Bool                  then "boolean"
    when String                then "string"
    when Array                 then "array"
    when Hash                  then "object"
    when Int64, Int32, Float64 then "number"
    else                            "unknown"
    end
  end

  def self.abs(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("abs", args, 1)
    n = as_number!("abs", args[0])
    ::JSON::Any.new(n.abs)
  end

  def self.avg(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("avg", args, 1)
    arr = as_array!("avg", args[0])
    return NULL if arr.empty?
    nums = arr.map { |v| as_number!("avg", v) }
    ::JSON::Any.new(nums.sum / nums.size)
  end

  def self.ceil(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("ceil", args, 1)
    n = as_number!("ceil", args[0])
    ::JSON::Any.new(n.ceil)
  end

  def self.floor(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("floor", args, 1)
    n = as_number!("floor", args[0])
    ::JSON::Any.new(n.floor)
  end

  # `contains(subject, search)`: array membership or substring; a type
  # mismatch yields `false`, not an error.
  def self.contains(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("contains", args, 2)
    case raw = args[0].raw
    when String
      needle = args[1].raw
      return ::JSON::Any.new(false) unless needle.is_a?(String)
      ::JSON::Any.new(raw.includes?(needle))
    when Array
      ::JSON::Any.new(raw.any? { |e| jmes_equal?(e, args[1]) })
    else
      raise ::AWS::JMESPath::RuntimeError.new("contains: subject must be string or array")
    end
  end

  # Equality with the interpreter's `==` semantics (numeric coercion, deep compare).
  private def self.jmes_equal?(left : ::JSON::Any, right : ::JSON::Any) : Bool
    l = left.raw
    r = right.raw
    if (l.is_a?(Int64) || l.is_a?(Int32) || l.is_a?(Float64)) &&
       (r.is_a?(Int64) || r.is_a?(Int32) || r.is_a?(Float64))
      return l.to_f == r.to_f
    end
    if l.is_a?(Array) && r.is_a?(Array)
      return false unless l.size == r.size
      return l.each_with_index.all? { |v, i| jmes_equal?(v, r[i]) }
    end
    if l.is_a?(Hash) && r.is_a?(Hash)
      return false unless l.size == r.size
      return l.all? { |k, v| r.has_key?(k) && jmes_equal?(v, r[k]) }
    end
    l == r
  end

  def self.ends_with(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("ends_with", args, 2)
    subject = as_string!("ends_with", args[0])
    suffix = as_string!("ends_with", args[1])
    ::JSON::Any.new(subject.ends_with?(suffix))
  end

  def self.starts_with(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("starts_with", args, 2)
    subject = as_string!("starts_with", args[0])
    prefix = as_string!("starts_with", args[1])
    ::JSON::Any.new(subject.starts_with?(prefix))
  end

  def self.join(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("join", args, 2)
    glue = as_string!("join", args[0])
    arr = as_array!("join", args[1])
    parts = arr.map { |v| as_string!("join", v) }
    ::JSON::Any.new(parts.join(glue))
  end

  def self.keys(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("keys", args, 1)
    raw = args[0].raw
    raise ::AWS::JMESPath::RuntimeError.new("keys: expected object, got #{type_name(args[0])}") unless raw.is_a?(Hash)
    ::JSON::Any.new(raw.keys.map { |k| ::JSON::Any.new(k).as(::JSON::Any) })
  end

  # Functions taking an `&expr` argument; the interpreter passes the AST
  # unevaluated and each element is evaluated through `interpreter`.
  def self.call_with_ref(interpreter, name : String, args : Array(::AWS::JMESPath::AST::Expression), input : ::JSON::Any) : ::JSON::Any
    case name
    when "sort_by" then sort_by_impl(interpreter, args, input)
    when "max_by"  then max_by_impl(interpreter, args, input)
    when "min_by"  then min_by_impl(interpreter, args, input)
    when "map"     then map_impl(interpreter, args, input)
    else                raise ::AWS::JMESPath::RuntimeError.new("unhandled deferred-arg function: #{name}")
    end
  end

  private def self.expression_ref!(name : String, arg : ::AWS::JMESPath::AST::Expression) : ::AWS::JMESPath::AST::ExpressionReference
    raise ::AWS::JMESPath::RuntimeError.new("#{name}: expected expression reference (`&expr`)") unless arg.is_a?(::AWS::JMESPath::AST::ExpressionReference)
    arg
  end

  private def self.sort_by_impl(interpreter, args, input) : ::JSON::Any
    raise ::AWS::JMESPath::RuntimeError.new("sort_by: expected 2 arguments, got #{args.size}") unless args.size == 2
    arr_val = interpreter.eval(args[0], input)
    ref = expression_ref!("sort_by", args[1])
    arr = as_array!("sort_by", arr_val)
    return ::JSON::Any.new([] of ::JSON::Any) if arr.empty?
    keys = arr.map { |e| interpreter.eval_against(ref, e) }
    # The spec requires homogeneous key types; the first key decides.
    case keys.first.raw
    when Int64, Int32, Float64
      indexed = arr.each_with_index.to_a
      sorted = indexed.sort_by { |(_, i)| as_number!("sort_by", keys[i]) }
      ::JSON::Any.new(sorted.map(&.first))
    when String
      indexed = arr.each_with_index.to_a
      sorted = indexed.sort_by { |(_, i)| as_string!("sort_by", keys[i]) }
      ::JSON::Any.new(sorted.map(&.first))
    else
      raise ::AWS::JMESPath::RuntimeError.new("sort_by: key must be number or string")
    end
  end

  private def self.max_by_impl(interpreter, args, input) : ::JSON::Any
    raise ::AWS::JMESPath::RuntimeError.new("max_by: expected 2 arguments, got #{args.size}") unless args.size == 2
    arr_val = interpreter.eval(args[0], input)
    ref = expression_ref!("max_by", args[1])
    arr = as_array!("max_by", arr_val)
    return NULL if arr.empty?
    by_key(arr, interpreter, ref, "max_by", maximize: true)
  end

  private def self.min_by_impl(interpreter, args, input) : ::JSON::Any
    raise ::AWS::JMESPath::RuntimeError.new("min_by: expected 2 arguments, got #{args.size}") unless args.size == 2
    arr_val = interpreter.eval(args[0], input)
    ref = expression_ref!("min_by", args[1])
    arr = as_array!("min_by", arr_val)
    return NULL if arr.empty?
    by_key(arr, interpreter, ref, "min_by", maximize: false)
  end

  # Shared min/max walker; the first key decides numeric vs string comparison.
  private def self.by_key(arr : Array(::JSON::Any), interpreter, ref, fname : String, maximize : Bool) : ::JSON::Any
    best = arr[0]
    best_key = interpreter.eval_against(ref, best)
    first = best_key.raw
    numeric = first.is_a?(Int64) || first.is_a?(Int32) || first.is_a?(Float64)
    raise ::AWS::JMESPath::RuntimeError.new("#{fname}: key must be number or string") unless numeric || first.is_a?(String)
    (1...arr.size).each do |i|
      e = arr[i]
      key = interpreter.eval_against(ref, e)
      better =
        if numeric
          a = as_number!(fname, key)
          b = as_number!(fname, best_key)
          maximize ? a > b : a < b
        else
          a = as_string!(fname, key)
          b = as_string!(fname, best_key)
          maximize ? a > b : a < b
        end
      if better
        best = e
        best_key = key
      end
    end
    best
  end

  private def self.map_impl(interpreter, args, input) : ::JSON::Any
    raise ::AWS::JMESPath::RuntimeError.new("map: expected 2 arguments, got #{args.size}") unless args.size == 2
    ref = expression_ref!("map", args[0])
    arr_val = interpreter.eval(args[1], input)
    arr = as_array!("map", arr_val)
    ::JSON::Any.new(arr.map { |e| interpreter.eval_against(ref, e).as(::JSON::Any) })
  end

  def self.values(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("values", args, 1)
    raw = args[0].raw
    raise ::AWS::JMESPath::RuntimeError.new("values: expected object, got #{type_name(args[0])}") unless raw.is_a?(Hash)
    ::JSON::Any.new(raw.values)
  end

  def self.length(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("length", args, 1)
    raw = args[0].raw
    size = case raw
           when String then raw.size
           when Array  then raw.size
           when Hash   then raw.size
           else             raise ::AWS::JMESPath::RuntimeError.new("length: expected string/array/object, got #{type_name(args[0])}")
           end
    ::JSON::Any.new(size.to_i64)
  end

  def self.max(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("max", args, 1)
    arr = as_array!("max", args[0])
    return NULL if arr.empty?
    case arr.first.raw
    when Int64, Int32, Float64
      nums = arr.map { |v| as_number!("max", v) }
      ::JSON::Any.new(nums.max)
    when String
      strs = arr.map { |v| as_string!("max", v) }
      ::JSON::Any.new(strs.max)
    else
      raise ::AWS::JMESPath::RuntimeError.new("max: expected array of number or string")
    end
  end

  def self.min(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("min", args, 1)
    arr = as_array!("min", args[0])
    return NULL if arr.empty?
    case arr.first.raw
    when Int64, Int32, Float64
      nums = arr.map { |v| as_number!("min", v) }
      ::JSON::Any.new(nums.min)
    when String
      strs = arr.map { |v| as_string!("min", v) }
      ::JSON::Any.new(strs.min)
    else
      raise ::AWS::JMESPath::RuntimeError.new("min: expected array of number or string")
    end
  end

  # `merge(o1, o2, ...)`: shallow merge, later args win. Zero args is an
  # arity error, per the compliance tests.
  def self.merge(args : Array(::JSON::Any)) : ::JSON::Any
    arity_at_least!("merge", args, 1)
    result = {} of String => ::JSON::Any
    args.each do |arg|
      raw = arg.raw
      raise ::AWS::JMESPath::RuntimeError.new("merge: expected object, got #{type_name(arg)}") unless raw.is_a?(Hash)
      raw.each { |k, v| result[k] = v }
    end
    ::JSON::Any.new(result)
  end

  # First non-null argument, or null.
  def self.not_null(args : Array(::JSON::Any)) : ::JSON::Any
    arity_at_least!("not_null", args, 1)
    args.each { |v| return v unless v.raw.nil? }
    NULL
  end

  def self.reverse(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("reverse", args, 1)
    case raw = args[0].raw
    when String then ::JSON::Any.new(raw.reverse)
    when Array  then ::JSON::Any.new(raw.reverse)
    else             raise ::AWS::JMESPath::RuntimeError.new("reverse: expected string or array")
    end
  end

  def self.sort(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("sort", args, 1)
    arr = as_array!("sort", args[0])
    return ::JSON::Any.new([] of ::JSON::Any) if arr.empty?
    case arr.first.raw
    when Int64, Int32, Float64
      sorted = arr.sort_by { |v| as_number!("sort", v) }
      ::JSON::Any.new(sorted)
    when String
      sorted = arr.sort_by { |v| as_string!("sort", v) }
      ::JSON::Any.new(sorted)
    else
      raise ::AWS::JMESPath::RuntimeError.new("sort: expected array of number or string")
    end
  end

  def self.sum(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("sum", args, 1)
    arr = as_array!("sum", args[0])
    return ::JSON::Any.new(0_i64) if arr.empty?
    total = arr.sum { |v| as_number!("sum", v) }
    # Int64 when every input is integral, Float64 otherwise.
    all_int = arr.all? { |v| v.raw.is_a?(Int64) || v.raw.is_a?(Int32) }
    all_int ? ::JSON::Any.new(total.to_i64) : ::JSON::Any.new(total)
  end

  def self.to_array(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("to_array", args, 1)
    case args[0].raw
    when Array then args[0]
    else            ::JSON::Any.new([args[0]] of ::JSON::Any)
    end
  end

  def self.to_string(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("to_string", args, 1)
    case args[0].raw
    when String then args[0]
    else             ::JSON::Any.new(args[0].to_json)
    end
  end

  # Strict JSON-number grammar; `String#to_f?` also accepts "inf", "nan",
  # "+1" and hex. Anything else gives null.
  JSON_NUMBER_RE = /\A-?(?:0|[1-9]\d*)(?:\.\d+)?(?:[eE][-+]?\d+)?\z/

  def self.to_number(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("to_number", args, 1)
    case raw = args[0].raw
    when Int64, Int32, Float64 then args[0]
    when String
      return NULL unless JSON_NUMBER_RE.matches?(raw)
      n = raw.to_f64?
      return NULL if n.nil?
      if (i = raw.to_i64?) && i.to_f == n
        ::JSON::Any.new(i)
      else
        ::JSON::Any.new(n)
      end
    else NULL
    end
  end

  def self.items(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("items", args, 1)
    raw = args[0].raw
    raise ::AWS::JMESPath::RuntimeError.new("items: expected object, got #{type_name(args[0])}") unless raw.is_a?(Hash)
    pairs = raw.map do |k, v|
      ::JSON::Any.new([::JSON::Any.new(k), v] of ::JSON::Any).as(::JSON::Any)
    end
    ::JSON::Any.new(pairs)
  end

  def self.from_items(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("from_items", args, 1)
    arr = as_array!("from_items", args[0])
    result = {} of String => ::JSON::Any
    arr.each do |pair|
      pair_arr = pair.raw
      raise ::AWS::JMESPath::RuntimeError.new("from_items: expected array of [key, value] pairs") unless pair_arr.is_a?(Array) && pair_arr.size == 2
      key = pair_arr[0].raw
      raise ::AWS::JMESPath::RuntimeError.new("from_items: pair key must be a string") unless key.is_a?(String)
      result[key] = pair_arr[1]
    end
    ::JSON::Any.new(result)
  end

  # `zip(a1, a2, ...)`: positional pairs, truncated to the shortest input.
  def self.zip(args : Array(::JSON::Any)) : ::JSON::Any
    arity_at_least!("zip", args, 1)
    arrays = args.map { |a| as_array!("zip", a) }
    min_size = arrays.min_of(&.size)
    result = [] of ::JSON::Any
    (0...min_size).each do |i|
      tuple = arrays.map { |a| a[i].as(::JSON::Any) }
      result << ::JSON::Any.new(tuple)
    end
    ::JSON::Any.new(result)
  end

  def self.type_of(args : Array(::JSON::Any)) : ::JSON::Any
    arity!("type", args, 1)
    ::JSON::Any.new(type_name(args[0]))
  end
end
