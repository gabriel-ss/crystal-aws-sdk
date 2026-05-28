# JMESPath parser (https://jmespath.org/specification.html), self-contained
# apart from `AWS::Error`. Only the parser ships: codegen lowers the models'
# JMESPath expressions (waiters, `operationContextParams`) into typed Crystal,
# and the evaluator in `spec/support/jmespath/` serves as the compliance
# suite's oracle.
#
# ```
# ast = AWS::JMESPath.parse("foo.bar") # => AST::Expression
# ```
#
# `parse` raises `AWS::JMESPath::SyntaxError`.
require "../errors"
require "./ast"
require "./lexer"
require "./parser"

module AWS::JMESPath
  def self.parse(expression : String) : AST::Expression
    Parser.parse(expression)
  end
end
