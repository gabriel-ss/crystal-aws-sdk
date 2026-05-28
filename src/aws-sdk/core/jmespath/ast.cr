# AST for JMESPath expressions, following the grammar at
# https://jmespath.org/specification.html. Nodes subclass `Expression` so
# the tree can refer to itself.
module AWS::JMESPath::AST
  abstract class Expression
  end

  class Identifier < Expression
    getter name : String

    def initialize(@name : String)
    end
  end

  class RawString < Expression
    getter value : String

    def initialize(@value : String)
    end
  end

  class LiteralNode < Expression
    getter value : ::JSON::Any

    def initialize(@value : ::JSON::Any)
    end
  end

  class CurrentNode < Expression
  end

  class SubExpression < Expression
    getter left : Expression
    getter right : Expression

    def initialize(@left : Expression, @right : Expression)
    end
  end

  class IndexExpression < Expression
    getter index : Int32

    def initialize(@index : Int32)
    end
  end

  class SliceExpression < Expression
    getter start : Int32?
    getter stop : Int32?
    getter step : Int32?

    def initialize(@start : Int32?, @stop : Int32?, @step : Int32?)
    end
  end

  # Common base for projections — list, flatten, filter, object.
  # Each holds a left source, an optional condition, and the
  # right-of-projection expression applied to each element.
  abstract class ProjectionBase < Expression
    getter left : Expression
    getter right : Expression

    def initialize(@left : Expression, @right : Expression)
    end
  end

  class Projection < ProjectionBase
  end

  # `foo[start:stop:step]`. Separate from `Projection` because slicing a
  # string yields a string.
  class SliceProjection < ProjectionBase
  end

  class FlattenProjection < ProjectionBase
  end

  class ObjectProjection < ProjectionBase
  end

  class FilterProjection < ProjectionBase
    getter condition : Expression

    def initialize(left : Expression, @condition : Expression, right : Expression)
      super(left, right)
    end
  end

  class MultiSelectList < Expression
    getter expressions : Array(Expression)

    def initialize(@expressions : Array(Expression))
    end
  end

  class MultiSelectHash < Expression
    getter pairs : Array({String, Expression})

    def initialize(@pairs : Array({String, Expression}))
    end
  end

  enum Comparator
    Equal
    NotEqual
    Greater
    GreaterEqual
    Less
    LessEqual
  end

  class ComparatorExpression < Expression
    getter left : Expression
    getter op : Comparator
    getter right : Expression

    def initialize(@left : Expression, @op : Comparator, @right : Expression)
    end
  end

  abstract class BinaryExpression < Expression
    getter left : Expression
    getter right : Expression

    def initialize(@left : Expression, @right : Expression)
    end
  end

  class AndExpression < BinaryExpression
  end

  class OrExpression < BinaryExpression
  end

  class PipeExpression < BinaryExpression
  end

  class NotExpression < Expression
    getter expression : Expression

    def initialize(@expression : Expression)
    end
  end

  class ParenExpression < Expression
    getter expression : Expression

    def initialize(@expression : Expression)
    end
  end

  class FunctionExpression < Expression
    getter name : String
    getter args : Array(Expression)

    def initialize(@name : String, @args : Array(Expression))
    end
  end

  # `&expr`: an expression passed to `sort_by` / `max_by` / `min_by` / `map`
  # and evaluated per element.
  class ExpressionReference < Expression
    getter expression : Expression

    def initialize(@expression : Expression)
    end
  end
end
