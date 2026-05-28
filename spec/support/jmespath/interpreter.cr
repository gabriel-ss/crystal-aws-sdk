require "json"
require "../../../src/aws-sdk/core/jmespath/jmespath"
require "./functions"

# JMESPath evaluator over `JSON::Any`, used as the compliance-test oracle.
# Null propagates: field access on non-objects, out-of-range indices, etc.
# return null rather than raising.
module AWS::JMESPath
  # Errors the spec defines as fatal (most failures return null instead).
  class RuntimeError < ::AWS::Error
  end

  class Interpreter
    NULL = ::JSON::Any.new(nil)

    def initialize
    end

    def self.search(expression : String, input : ::JSON::Any) : ::JSON::Any
      ast = Parser.parse(expression)
      new.eval(ast, input)
    end

    # An unknown AST node class raises, so a new node type can't be skipped silently.
    def eval(node : AST::Expression, input : ::JSON::Any) : ::JSON::Any
      case node
      when AST::Identifier           then access_field(input, node.name)
      when AST::RawString            then ::JSON::Any.new(node.value)
      when AST::LiteralNode          then node.value
      when AST::CurrentNode          then input
      when AST::SubExpression        then eval(node.right, eval(node.left, input))
      when AST::IndexExpression      then access_index(input, node.index)
      when AST::SliceExpression      then access_slice(input, node.start, node.stop, node.step)
      when AST::FilterProjection     then filter_projection(node, input)
      when AST::SliceProjection      then slice_projection(node, input)
      when AST::Projection           then list_projection(node, input)
      when AST::FlattenProjection    then flatten_projection(node, input)
      when AST::ObjectProjection     then object_projection(node, input)
      when AST::MultiSelectList      then multi_select_list(node, input)
      when AST::MultiSelectHash      then multi_select_hash(node, input)
      when AST::ComparatorExpression then comparator(node, input)
      when AST::AndExpression        then and_eval(node, input)
      when AST::OrExpression         then or_eval(node, input)
      when AST::NotExpression        then ::JSON::Any.new(!truthy?(eval(node.expression, input)))
      when AST::PipeExpression       then eval(node.right, eval(node.left, input))
      when AST::ParenExpression      then eval(node.expression, input)
      when AST::FunctionExpression   then call_function(node, input)
      when AST::ExpressionReference
        # Only `&expr` function arguments; deferred-arg functions consume them.
        raise RuntimeError.new("expression reference evaluated outside of a deferred-arg function")
      else
        raise RuntimeError.new("interpreter: unhandled AST node #{node.class.name}")
      end
    end

    # Public so the `_by` functions can evaluate per element.
    def eval_against(ref : AST::ExpressionReference, element : ::JSON::Any) : ::JSON::Any
      eval(ref.expression, element)
    end

    # Null when the input isn't an object or the field is absent.
    private def access_field(input : ::JSON::Any, name : String) : ::JSON::Any
      obj = input.as_h?
      return NULL if obj.nil?
      obj.fetch(name) { NULL }
    end

    # Negative indices wrap from the end; out-of-bounds → null.
    private def access_index(input : ::JSON::Any, index : Int32) : ::JSON::Any
      arr = input.as_a?
      return NULL if arr.nil?
      idx = index < 0 ? arr.size + index : index
      return NULL if idx < 0 || idx >= arr.size
      arr[idx]
    end

    # Python slice semantics: negative indices count from the end, negative step
    # reverses, out-of-range bounds clamp.
    private def access_slice(input : ::JSON::Any, start : Int32?, stop : Int32?, step : Int32?) : ::JSON::Any
      case raw = input.raw
      when Array
        slice_array(raw, start, stop, step)
      when String
        # Community extension: slicing a string by characters.
        chars = raw.chars
        arr = chars.map { |c| ::JSON::Any.new(c.to_s).as(::JSON::Any) }
        sliced = slice_array(arr, start, stop, step)
        ::JSON::Any.new(sliced.as_a.map(&.as_s).join)
      else
        NULL
      end
    end

    private def slice_array(arr : Array(::JSON::Any), start : Int32?, stop : Int32?, step : Int32?) : ::JSON::Any
      step_val = step || 1
      raise RuntimeError.new("slice step cannot be 0") if step_val == 0
      size = arr.size
      result = [] of ::JSON::Any
      if step_val > 0
        s = normalize_slice_start(start, size, 0, forward: true)
        e = normalize_slice_stop(stop, size, size, forward: true)
        i = s
        while i < e
          result << arr[i]
          i += step_val
        end
      else
        s = normalize_slice_start(start, size, size - 1, forward: false)
        e = normalize_slice_stop(stop, size, -1, forward: false)
        i = s
        while i > e
          result << arr[i]
          i += step_val
        end
      end
      ::JSON::Any.new(result)
    end

    private def normalize_slice_start(value : Int32?, size : Int32, default : Int32, forward : Bool) : Int32
      return default if value.nil?
      v = value < 0 ? size + value : value
      # Forward: [0, size]. Reverse: [-1, size - 1], so the first read is in range.
      forward ? v.clamp(0, size) : v.clamp(-1, size - 1)
    end

    private def normalize_slice_stop(value : Int32?, size : Int32, default : Int32, forward : Bool) : Int32
      return default if value.nil?
      v = value < 0 ? size + value : value
      # Exclusive stop; reverse iteration needs -1, so don't clamp to 0.
      forward ? v.clamp(0, size) : v.clamp(-1, size)
    end

    # `foo[*].bar`; null results are dropped.
    private def list_projection(node : AST::Projection, input : ::JSON::Any) : ::JSON::Any
      left = eval(node.left, input)
      arr = left.as_a?
      return NULL if arr.nil?
      result = [] of ::JSON::Any
      arr.each do |element|
        value = eval(node.right, element)
        result << value unless value.raw.nil?
      end
      ::JSON::Any.new(result)
    end

    # Like `list_projection`, but a sliced string gets the RHS applied once.
    private def slice_projection(node : AST::SliceProjection, input : ::JSON::Any) : ::JSON::Any
      left = eval(node.left, input)
      case raw = left.raw
      when Array
        result = [] of ::JSON::Any
        raw.each do |element|
          value = eval(node.right, element)
          result << value unless value.raw.nil?
        end
        ::JSON::Any.new(result)
      when String
        eval(node.right, left)
      else
        NULL
      end
    end

    # `foo[].bar`: flattens one level; non-array elements pass through.
    private def flatten_projection(node : AST::FlattenProjection, input : ::JSON::Any) : ::JSON::Any
      left = eval(node.left, input)
      arr = left.as_a?
      return NULL if arr.nil?
      flattened = [] of ::JSON::Any
      arr.each do |element|
        if inner = element.as_a?
          inner.each { |v| flattened << v }
        else
          flattened << element
        end
      end
      result = [] of ::JSON::Any
      flattened.each do |element|
        value = eval(node.right, element)
        result << value unless value.raw.nil?
      end
      ::JSON::Any.new(result)
    end

    # `foo[?expr].bar`
    private def filter_projection(node : AST::FilterProjection, input : ::JSON::Any) : ::JSON::Any
      left = eval(node.left, input)
      arr = left.as_a?
      return NULL if arr.nil?
      result = [] of ::JSON::Any
      arr.each do |element|
        next unless truthy?(eval(node.condition, element))
        value = eval(node.right, element)
        result << value unless value.raw.nil?
      end
      ::JSON::Any.new(result)
    end

    # `foo.*.bar`: projects over hash values.
    private def object_projection(node : AST::ObjectProjection, input : ::JSON::Any) : ::JSON::Any
      left = eval(node.left, input)
      obj = left.as_h?
      return NULL if obj.nil?
      result = [] of ::JSON::Any
      obj.each_value do |element|
        value = eval(node.right, element)
        result << value unless value.raw.nil?
      end
      ::JSON::Any.new(result)
    end

    private def multi_select_list(node : AST::MultiSelectList, input : ::JSON::Any) : ::JSON::Any
      return NULL if input.raw.nil?
      ::JSON::Any.new(node.expressions.map { |e| eval(e, input).as(::JSON::Any) })
    end

    private def multi_select_hash(node : AST::MultiSelectHash, input : ::JSON::Any) : ::JSON::Any
      return NULL if input.raw.nil?
      result = {} of String => ::JSON::Any
      node.pairs.each { |key, expr| result[key] = eval(expr, input) }
      ::JSON::Any.new(result)
    end

    private def comparator(node : AST::ComparatorExpression, input : ::JSON::Any) : ::JSON::Any
      left = eval(node.left, input)
      right = eval(node.right, input)
      case node.op
      in AST::Comparator::Equal        then ::JSON::Any.new(jmes_equal?(left, right))
      in AST::Comparator::NotEqual     then ::JSON::Any.new(!jmes_equal?(left, right))
      in AST::Comparator::Greater      then numeric_compare(left, right) { |l, r| l > r }
      in AST::Comparator::GreaterEqual then numeric_compare(left, right) { |l, r| l >= r }
      in AST::Comparator::Less         then numeric_compare(left, right) { |l, r| l < r }
      in AST::Comparator::LessEqual    then numeric_compare(left, right) { |l, r| l <= r }
      end
    end

    # Ordering comparisons on non-numbers return null.
    private def numeric_compare(left : ::JSON::Any, right : ::JSON::Any, & : Float64, Float64 -> Bool) : ::JSON::Any
      l = number_of(left)
      r = number_of(right)
      return NULL if l.nil? || r.nil?
      ::JSON::Any.new(yield l, r)
    end

    private def number_of(value : ::JSON::Any) : Float64?
      case raw = value.raw
      when Int64, Int32 then raw.to_f
      when Float64      then raw
      end
    end

    private def and_eval(node : AST::AndExpression, input : ::JSON::Any) : ::JSON::Any
      left = eval(node.left, input)
      truthy?(left) ? eval(node.right, input) : left
    end

    private def or_eval(node : AST::OrExpression, input : ::JSON::Any) : ::JSON::Any
      left = eval(node.left, input)
      truthy?(left) ? left : eval(node.right, input)
    end

    # JMESPath truthiness: null, false, and empty strings/arrays/objects are
    # false; 0 is true.
    def truthy?(value : ::JSON::Any) : Bool
      case raw = value.raw
      when Nil    then false
      when Bool   then raw
      when String then !raw.empty?
      when Array  then !raw.empty?
      when Hash   then !raw.empty?
      else             true
      end
    end

    # Deep equality; numbers compare by value at every level (`[1] == [1.0]`).
    private def jmes_equal?(left : ::JSON::Any, right : ::JSON::Any) : Bool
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

    private def call_function(node : AST::FunctionExpression, input : ::JSON::Any) : ::JSON::Any
      # These take an `&expr` argument evaluated per element, so it must not be
      # evaluated eagerly.
      case node.name
      when "sort_by", "max_by", "min_by", "map"
        Functions.call_with_ref(self, node.name, node.args, input)
      else
        args = node.args.map { |a| eval(a, input).as(::JSON::Any) }
        Functions.call(node.name, args)
      end
    end
  end

  # The SDK ships only the parser (codegen lowers JMESPath to typed accessors);
  # runtime evaluation exists only for tests.
  def self.search(expression : String, input : ::JSON::Any) : ::JSON::Any
    Interpreter.search(expression, input)
  end
end
