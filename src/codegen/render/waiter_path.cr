require "../../aws-sdk/core/jmespath/jmespath"
require "./naming"

# Compiles a Smithy waiter `output` matcher (JMESPath path, comparator,
# expected value) into a typed Crystal boolean predicate over the operation
# output, as the JS/Go/Rust SDKs do. A path naming a missing field fails at
# `crystal build`, and XML-protocol structs (not JSON-serializable) work.
#
# Supported: identifier chains, `[]` / `[*]` / `.*` / `[?cond]` projections,
# comparisons (`==`, `!=`, ordering on numbers and `length(...)`), `&&`, `||`,
# `!`, and the `contains(<source>[].[<bool>][], <bool literal>)` pattern.
# Anything else returns nil and the acceptor is unsupported.
#
# Errors (`length(null)`, `contains(null, …)`) evaluate to nil, and the
# `booleanEquals` wrap turns nil into "no match" for both expected values.
# Negating such a nil would turn an error into a match, so negations use
# `.try` or `== false`, never `!`.
module AWS::Codegen::Render::WaiterPath
  # Default name of the variable holding the operation output; callers may
  # pass another `receiver` (`__o`).
  OUTPUT_VAR = "__output"

  def self.compile(path : String, comparator : String, expected : String, output_target : String, receiver : String = OUTPUT_VAR) : String?
    return if output_target == "smithy.api#Unit"

    ast = parse_or_nil(path)
    return if ast.nil?

    emit(ast, comparator, expected, receiver)
  end

  private def self.parse_or_nil(path : String) : ::AWS::JMESPath::AST::Expression?
    ::AWS::JMESPath::Parser.parse(path)
  rescue ::AWS::JMESPath::SyntaxError
    nil
  end

  # `booleanEquals` over a boolean-producing expression (`status != 'X'`,
  # `length(X) > 0`, `a && b`) compiles via `compile_boolean_expression`;
  # anything else is walked as a path and compared with `compare`.
  private def self.emit(ast : ::AWS::JMESPath::AST::Expression, comparator : String, expected : String, receiver : String) : String?
    if comparator == "booleanEquals"
      if bool_expr = compile_boolean_expression(ast, receiver: receiver)
        expected_bool = expected == "true"
        # `nil == true` and `nil == false` are both false: an error never
        # matches. `bool_expr` is already parenthesized.
        return "(#{bool_expr} == #{expected_bool})"
      end
    end

    walked = walk(ast, receiver)
    return if walked.nil?
    compare(walked.accessor, walked.projection?, comparator, expected)
  end

  # A compiled path: the accessor expression and whether it yields an array.
  record Walked, accessor : String, projection : Bool do
    def projection? : Bool
      projection
    end
  end

  # Compiles a path expression into a typed accessor; nil if unsupported.
  private def self.walk(node : ::AWS::JMESPath::AST::Expression, receiver : String = OUTPUT_VAR) : Walked?
    walk_with(receiver, projected: false, node: node)
  end

  # `walk` for other lowerers (`OpCtxPath`).
  def self.walk_path(node : ::AWS::JMESPath::AST::Expression, receiver : String) : Walked?
    walk(node, receiver)
  end

  # `projected`: `receiver` is an array, so identifier steps `map` over it and
  # a further `[]` flattens with `flat_map`.
  private def self.walk_with(receiver : String, projected : Bool, node : ::AWS::JMESPath::AST::Expression) : Walked?
    case node
    when ::AWS::JMESPath::AST::Identifier
      # `accessor_name` gives the emitted accessor (`hash_v`, `for_`).
      accessor = ::AWS::Codegen::Render::Naming.accessor_name(node.name)
      if projected
        Walked.new("#{receiver}.try(&.map { |__el| __el.try(&.#{accessor}) })", projection: true)
      else
        Walked.new("#{receiver}.try(&.#{accessor})", projection: false)
      end
    when ::AWS::JMESPath::AST::SubExpression
      left = walk_with(receiver, projected, node.left)
      return if left.nil?
      walk_with(left.accessor, left.projection?, node.right)
    when ::AWS::JMESPath::AST::FlattenProjection
      walk_flatten(receiver, projected, node.left, node.right)
    when ::AWS::JMESPath::AST::Projection
      # `A[*].B` compiles like `A[].B`.
      walk_flatten(receiver, projected, node.left, node.right)
    when ::AWS::JMESPath::AST::ObjectProjection
      # `A.*.B`: projects over a map's values (SES `IdentityExists`).
      walk_object_projection(receiver, projected, node.left, node.right)
    when ::AWS::JMESPath::AST::FilterProjection
      # `A[?cond]`: `select` with the condition compiled against `__el`.
      walk_filter(receiver, projected, node.left, node.condition, node.right)
    when ::AWS::JMESPath::AST::CurrentNode
      Walked.new(receiver, projected)
    end
  end

  # `path.*` followed by `right`, applied to each of the hash's values.
  private def self.walk_object_projection(receiver : String, projected : Bool, left : ::AWS::JMESPath::AST::Expression, right : ::AWS::JMESPath::AST::Expression) : Walked?
    left_walked = walk_with(receiver, projected, left)
    return if left_walked.nil?
    # Nested projection over map values is unsupported.
    return if left_walked.projection?

    values_expr = "#{left_walked.accessor}.try(&.values)"
    if right.is_a?(::AWS::JMESPath::AST::CurrentNode)
      Walked.new(values_expr, projection: true)
    else
      walk_with(values_expr, projected: true, node: right)
    end
  end

  # `path[?cond]` followed by `right`; the condition's paths are rooted at
  # the element (`__el`).
  private def self.walk_filter(receiver : String, projected : Bool, left : ::AWS::JMESPath::AST::Expression, condition : ::AWS::JMESPath::AST::Expression, right : ::AWS::JMESPath::AST::Expression) : Walked?
    left_walked = walk_with(receiver, projected, left)
    return if left_walked.nil?
    # A filter over an already projected source is unsupported.
    return if left_walked.projection?

    cond_expr = compile_boolean_expression(condition, receiver: "__el")
    return if cond_expr.nil?

    filtered = "#{left_walked.accessor}.try(&.select { |__el| #{cond_expr} })"
    if right.is_a?(::AWS::JMESPath::AST::CurrentNode)
      Walked.new(filtered, projection: true)
    else
      walk_with(filtered, projected: true, node: right)
    end
  end

  # ---- boolean-expression predicate -------------------------

  # Compiles a Bool-producing expression (`Bool?`; nil on error) into Crystal:
  # string `==` / `!=`, numeric comparisons, `&&`, `||`, `!`, parentheses and
  # `contains`. `receiver` is the root for paths. Nil if unsupported.
  private def self.compile_boolean_expression(node : ::AWS::JMESPath::AST::Expression, *, receiver : String = OUTPUT_VAR) : String?
    case node
    when ::AWS::JMESPath::AST::ComparatorExpression
      compile_compare(node, receiver)
    when ::AWS::JMESPath::AST::AndExpression
      # Crystal's `&&` already propagates nil (`nil && x` → nil).
      left = compile_boolean_expression(node.left, receiver: receiver)
      right = compile_boolean_expression(node.right, receiver: receiver)
      return if left.nil? || right.nil?
      "(#{left} && #{right})"
    when ::AWS::JMESPath::AST::OrExpression
      # nil when either side is nil; plain `||` would turn `nil || false` into
      # a definite false. `true || <error>` is also nil, which is stricter
      # than JMESPath but only delays a match.
      left = compile_boolean_expression(node.left, receiver: receiver)
      right = compile_boolean_expression(node.right, receiver: receiver)
      return if left.nil? || right.nil?
      "((#{left}).try { |__or_l| (#{right}).try { |__or_r| __or_l || __or_r } })"
    when ::AWS::JMESPath::AST::NotExpression
      # `.try`, because `!nil` is `true`.
      inner = compile_boolean_expression(node.expression, receiver: receiver)
      return if inner.nil?
      "((#{inner}).try { |__not_b| !__not_b })"
    when ::AWS::JMESPath::AST::ParenExpression
      compile_boolean_expression(node.expression, receiver: receiver)
    when ::AWS::JMESPath::AST::FunctionExpression
      compile_function_boolean(node, receiver)
    end
  end

  # `contains(<source>[].[<bool_expr>][], <true|false>)`: whether any element's
  # expression has the given value (AutoScaling `GroupInService`). Only this
  # pattern is supported, not general multi-select lists.
  private def self.compile_function_boolean(node : ::AWS::JMESPath::AST::FunctionExpression, receiver : String) : String?
    return unless node.name == "contains"
    return unless node.args.size == 2

    flattened = node.args[0]
    literal = node.args[1]

    # Outer `[]` flattening the per-element single-item lists.
    return unless flattened.is_a?(::AWS::JMESPath::AST::FlattenProjection)
    inner_proj = flattened.left
    return unless flattened.right.is_a?(::AWS::JMESPath::AST::CurrentNode)
    return unless inner_proj.is_a?(::AWS::JMESPath::AST::FlattenProjection)

    # `<source>[].[<bool_expr>]`.
    source_node = inner_proj.left
    msl = inner_proj.right
    return unless msl.is_a?(::AWS::JMESPath::AST::MultiSelectList)
    return unless msl.expressions.size == 1

    source_walked = walk_with(receiver, projected: false, node: source_node)
    return if source_walked.nil?
    return if source_walked.projection?

    elem_bool = compile_boolean_expression(msl.expressions[0], receiver: "__el")
    return if elem_bool.nil?

    # The literal must be a JMESPath boolean.
    return unless literal.is_a?(::AWS::JMESPath::AST::LiteralNode)
    raw = literal.value.raw
    return unless raw.is_a?(Bool)

    # A missing source is an error (nil). Inside the block a nil element result
    # simply doesn't count as a match.
    if raw
      "(#{source_walked.accessor}.try(&.any? { |__el| #{elem_bool} }))"
    else
      # `== false`, not `!`: a nil (error) element must not count as false.
      "(#{source_walked.accessor}.try(&.any? { |__el| (#{elem_bool}) == false }))"
    end
  end

  # String compare first, then numeric.
  private def self.compile_compare(node : ::AWS::JMESPath::AST::ComparatorExpression, receiver : String) : String?
    compile_string_compare(node, receiver) || compile_numeric_compare(node, receiver)
  end

  # `<path> == '<literal>'` / `<path> != '<literal>'` on a scalar path; nil for
  # other operators or non-string literals.
  private def self.compile_string_compare(node : ::AWS::JMESPath::AST::ComparatorExpression, receiver : String) : String?
    right = node.right
    literal = case right
              when ::AWS::JMESPath::AST::RawString then right.value
              when ::AWS::JMESPath::AST::LiteralNode
                raw = right.value.raw
                raw.is_a?(::String) ? raw : nil
              end
    return if literal.nil?

    op = case node.op
         in ::AWS::JMESPath::AST::Comparator::Equal    then "=="
         in ::AWS::JMESPath::AST::Comparator::NotEqual then "!="
         in ::AWS::JMESPath::AST::Comparator::Greater,
            ::AWS::JMESPath::AST::Comparator::GreaterEqual,
            ::AWS::JMESPath::AST::Comparator::Less,
            ::AWS::JMESPath::AST::Comparator::LessEqual
           # Ordering on strings is not used by waiters; try numeric instead.
           return
         end

    walked = walk_with(receiver, projected: false, node: node.left)
    return if walked.nil?
    return if walked.projection?

    # A nil accessor gives `nil == 'x'` → false and `nil != 'x'` → true, as in
    # JMESPath (neptune-graph waits on `status != "DELETING"`). Enum values
    # compare by their string form.
    "(#{walked.accessor}.try(&.to_s) #{op} #{literal.inspect})"
  end

  # Numeric comparison; each side is `length(...)`, a numeric literal or a
  # numeric field path. A nil operand (missing field, `length(null)`) makes
  # the result nil, which the `booleanEquals` wrap treats as no match.
  private def self.compile_numeric_compare(node : ::AWS::JMESPath::AST::ComparatorExpression, receiver : String) : String?
    lhs = compile_numeric_term(node.left, receiver)
    rhs = compile_numeric_term(node.right, receiver)
    return if lhs.nil? || rhs.nil?
    op = case node.op
         in ::AWS::JMESPath::AST::Comparator::Equal        then "=="
         in ::AWS::JMESPath::AST::Comparator::NotEqual     then "!="
         in ::AWS::JMESPath::AST::Comparator::Greater      then ">"
         in ::AWS::JMESPath::AST::Comparator::GreaterEqual then ">="
         in ::AWS::JMESPath::AST::Comparator::Less         then "<"
         in ::AWS::JMESPath::AST::Comparator::LessEqual    then "<="
         end
    "((#{lhs}).try { |__cmp_l| (#{rhs}).try { |__cmp_r| __cmp_l #{op} __cmp_r } })"
  end

  # One side of a numeric comparison. Literals are never nil; `length(...)`
  # and field paths are nil when the value is absent.
  private def self.compile_numeric_term(node : ::AWS::JMESPath::AST::Expression, receiver : String) : String?
    case node
    when ::AWS::JMESPath::AST::FunctionExpression
      return unless node.name == "length" && node.args.size == 1
      walked = walk_with(receiver, projected: false, node: node.args[0])
      return if walked.nil?
      # `.size` covers Array, String and Hash. `length(null)` is an error, so
      # no `|| 0`. Chained `.try` instead of a local variable, so nested
      # `length(...)` inside a filter (ECS `ServicesStable`) can't collide.
      "(#{walked.accessor}).try(&.size)"
    when ::AWS::JMESPath::AST::LiteralNode
      raw = node.value.raw
      case raw
      when Int64, Int32, Float64 then raw.to_s
      end
    when ::AWS::JMESPath::AST::Identifier, ::AWS::JMESPath::AST::SubExpression
      # Numeric field (`runningCount`); nil when absent, never treated as 0.
      walked = walk_with(receiver, projected: false, node: node)
      return if walked.nil?
      return if walked.projection?
      walked.accessor
    end
  end

  # `[]` / `[*]` plus an optional per-element tail. Under an existing
  # projection, flattens `Array(Array(X))` with `flat_map`;
  # `typeof(__el.not_nil!.first)` types the empty fallback.
  private def self.walk_flatten(receiver : String, projected : Bool, left : ::AWS::JMESPath::AST::Expression, right : ::AWS::JMESPath::AST::Expression) : Walked?
    left_walked = walk_with(receiver, projected, left)
    return if left_walked.nil?

    flattened =
      if left_walked.projection?
        "#{left_walked.accessor}.try(&.flat_map { |__el| __el || ([] of typeof(__el.not_nil!.first)) })"
      else
        left_walked.accessor
      end

    if right.is_a?(::AWS::JMESPath::AST::CurrentNode)
      Walked.new(flattened, projection: true)
    else
      walk_with(flattened, projected: true, node: right)
    end
  end

  # Smithy comparators: `stringEquals` / `booleanEquals` need a scalar,
  # `anyStringEquals` / `allStringEquals` a projection.
  private def self.compare(accessor : String, projected : Bool, comparator : String, expected : String) : String?
    # Values compare by string form (fields may be `<Enum> | String`). A nil
    # value never matches.
    case comparator
    when "stringEquals"
      return if projected
      "(#{accessor}.try { |__v| __v.to_s == #{expected.inspect} })"
    when "booleanEquals"
      return if projected
      bool_val = expected == "true" ? "true" : "false"
      "(#{accessor} == #{bool_val})"
    when "anyStringEquals"
      return unless projected
      "((__arr = #{accessor}); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == #{expected.inspect} })"
    when "allStringEquals"
      # An empty list does not satisfy `allStringEquals`; a nil element fails it.
      return unless projected
      "((__arr = #{accessor}); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == #{expected.inspect} })"
    end
  end
end
