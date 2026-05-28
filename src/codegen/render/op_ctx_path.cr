require "../../aws-sdk/core/jmespath/jmespath"
require "./waiter_path"

# Compiles a `smithy.rules#operationContextParams` JMESPath expression into a
# typed Crystal accessor on the operation's input struct, as Go and Rust do.
# A path naming a missing member then fails at `crystal build`.
#
# Supported forms (the whole published corpus, all DynamoDB):
#
#   * dotted paths (`TableCreationParameters.TableName`)
#   * `keys(<map member>)` (`keys(RequestItems)`)
#   * star projections over dotted tails (`TransactItems[*].Get.TableName`)
#   * star projection into a flattened multi-select list
#     (`TransactItems[*].[ConditionCheck.TableName, …][]`)
#
# Returns nil for anything else; the caller then fails codegen. Nil members
# leave the endpoint parameter unset (as in Go and Rust) instead of raising
# like JMESPath's `keys(null)` would.
module AWS::Codegen::Render::OpCtxPath
  # `declared_type` is the rule-set parameter type ("string" / "boolean" /
  # "stringArray", case-insensitive); the result's Crystal type matches it.
  def self.compile(path : String, declared_type : String, receiver : String = "input") : String?
    ast = ::AWS::JMESPath::Parser.parse(path)
    compile_node(ast, declared_type.downcase, receiver)
  rescue ::AWS::JMESPath::SyntaxError
    nil
  end

  private def self.compile_node(ast : ::AWS::JMESPath::AST::Expression, declared_type : String, receiver : String) : String?
    case ast
    when ::AWS::JMESPath::AST::FunctionExpression
      compile_keys(ast, declared_type, receiver)
    when ::AWS::JMESPath::AST::FlattenProjection
      compile_multi_select_flatten(ast, declared_type, receiver) ||
        compile_path(ast, declared_type, receiver)
    else
      compile_path(ast, declared_type, receiver)
    end
  end

  # `keys(<path>)` over a Smithy map member. Other functions are unsupported.
  private def self.compile_keys(node : ::AWS::JMESPath::AST::FunctionExpression, declared_type : String, receiver : String) : String?
    return unless node.name == "keys" && node.args.size == 1 && declared_type == "stringarray"
    walked = WaiterPath.walk_path(node.args.first, receiver)
    return if walked.nil? || walked.projection?
    "#{walked.accessor}.try(&.keys)"
  end

  # `P[*].[A.x, B.x, …][]`. Nulls are compacted away, unlike JMESPath
  # multi-select: the rule set wants only the present values, as in Go.
  private def self.compile_multi_select_flatten(node : ::AWS::JMESPath::AST::FlattenProjection, declared_type : String, receiver : String) : String?
    return unless declared_type == "stringarray"
    inner = node.left
    return unless inner.is_a?(::AWS::JMESPath::AST::Projection)
    multi = inner.right
    return unless multi.is_a?(::AWS::JMESPath::AST::MultiSelectList)
    return unless node.right.is_a?(::AWS::JMESPath::AST::CurrentNode)

    source = WaiterPath.walk_path(inner.left, receiver)
    return if source.nil? || source.projection?

    parts = multi.expressions.map do |expr|
      walked = WaiterPath.walk_path(expr, "__el")
      return if walked.nil? || walked.projection?
      walked.accessor
    end
    "#{source.accessor}.try(&.flat_map { |__el| [#{parts.join(", ")}] }.compact)"
  end

  # Dotted chains and projections, via `WaiterPath`. A projection result
  # (`Array(T?)?`) is compacted for a stringArray parameter. A scalar path for
  # a stringArray parameter, or the reverse, returns nil.
  private def self.compile_path(ast : ::AWS::JMESPath::AST::Expression, declared_type : String, receiver : String) : String?
    walked = WaiterPath.walk_path(ast, receiver)
    return if walked.nil?
    if declared_type == "stringarray"
      return unless walked.projection?
      "#{walked.accessor}.try(&.compact)"
    else
      return if walked.projection?
      walked.accessor
    end
  end
end
