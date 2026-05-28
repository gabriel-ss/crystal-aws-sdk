require "./lexer"
require "./ast"

# Recursive-descent JMESPath parser with Pratt-style precedence for infix
# operators (https://jmespath.org/specification.html#grammar).
module AWS::JMESPath
  class Parser
    # Binding powers from the spec's grammar; higher binds tighter.
    BINDING_POWERS = {
      TokenKind::Pipe          => 1,
      TokenKind::Or            => 2,
      TokenKind::And           => 3,
      TokenKind::Eq            => 5,
      TokenKind::NotEq         => 5,
      TokenKind::Lt            => 5,
      TokenKind::LtEq          => 5,
      TokenKind::Gt            => 5,
      TokenKind::GtEq          => 5,
      TokenKind::Star          => 20, # wildcard projection after a value
      TokenKind::Dot           => 40,
      TokenKind::LBracket      => 55,
      TokenKind::LBraceFlatten => 9,  # `[]` flatten projection
      TokenKind::LBraceFilter  => 21, # `[?…]` filter projection
      TokenKind::LParen        => 60, # function call (only valid after Identifier — handled in `nud`)
    } of TokenKind => Int32

    @tokens : Array(Token)
    @pos : Int32

    def initialize(@tokens : Array(Token))
      @pos = 0
    end

    def self.parse(source : String) : AST::Expression
      tokens = Lexer.tokenize(source)
      parser = new(tokens)
      expr = parser.parse_expression(0)
      tok = parser.@tokens[parser.@pos]
      raise SyntaxError.new("unexpected trailing token #{tok.value.inspect}", tok.position) unless tok.kind == TokenKind::EOF
      expr
    end

    # Parses a prefix (`nud`), then folds infix operators (`led`) while the
    # next token's binding power exceeds `min_bp`.
    def parse_expression(min_bp : Int32) : AST::Expression
      left = nud
      loop do
        tok = current
        bp = BINDING_POWERS[tok.kind]?
        break if bp.nil? || bp <= min_bp
        left = led(left, tok)
      end
      left
    end

    private def current : Token
      @tokens[@pos]
    end

    private def advance : Token
      tok = @tokens[@pos]
      @pos += 1
      tok
    end

    private def expect(kind : TokenKind) : Token
      tok = advance
      raise SyntaxError.new("expected #{kind}, got #{tok.kind} (#{tok.value.inspect})", tok.position) unless tok.kind == kind
      tok
    end

    # Prefix dispatch.
    private def nud : AST::Expression
      tok = current
      case tok.kind
      when TokenKind::Identifier    then parse_identifier_or_function
      when TokenKind::QuotedIdent   then advance; AST::Identifier.new(tok.value)
      when TokenKind::At            then advance; AST::CurrentNode.new
      when TokenKind::Star          then parse_object_projection_no_left
      when TokenKind::LBracket      then parse_bracket_specifier_no_left
      when TokenKind::LBraceFlatten then parse_flatten_no_left
      when TokenKind::LBraceFilter  then parse_filter_no_left
      when TokenKind::LBrace        then parse_multi_select_hash
      when TokenKind::Literal       then parse_literal(tok)
      when TokenKind::RawString     then advance; AST::RawString.new(tok.value)
      when TokenKind::Not           then advance; AST::NotExpression.new(parse_expression(45))
      when TokenKind::LParen        then advance; expr = parse_expression(0); expect(TokenKind::RParen); AST::ParenExpression.new(expr)
      when TokenKind::Number        then raise SyntaxError.new("bare number outside literal — wrap in backticks (`#{tok.value}`)", tok.position)
      else
        raise SyntaxError.new("unexpected token #{tok.kind} (#{tok.value.inspect})", tok.position)
      end
    end

    # Backtick literals must be JSON; failures become `SyntaxError`.
    private def parse_literal(tok : Token) : AST::Expression
      advance
      AST::LiteralNode.new(::JSON.parse(tok.value))
    rescue ex : ::JSON::ParseException
      raise SyntaxError.new("invalid backtick literal #{tok.value.inspect}: #{ex.message}", tok.position)
    end

    # Infix dispatch: `left` is the parsed left operand, `op` the operator.
    private def led(left : AST::Expression, op : Token) : AST::Expression
      case op.kind
      when TokenKind::Dot
        advance
        # After `.`: an identifier, function call, `*`, a multi-select list
        # `[...]` or a multi-select hash `{...}`.
        rhs_tok = current
        right = case rhs_tok.kind
                when TokenKind::Identifier
                  # `Identifier(` is a function call (`foo.keys(@)`).
                  parse_identifier_or_function
                when TokenKind::QuotedIdent then advance; AST::Identifier.new(rhs_tok.value)
                when TokenKind::Star
                  advance
                  AST::ObjectProjection.new(AST::CurrentNode.new, parse_projection_rhs(BINDING_POWERS[TokenKind::Star]))
                when TokenKind::LBracket
                  # After `.`, `[...]` can only be a multi-select list, not
                  # an index, wildcard or slice.
                  parse_multi_select_list_after_dot
                when TokenKind::LBrace
                  parse_multi_select_hash
                else
                  raise SyntaxError.new("expected identifier / *  / [ / { after `.`, got #{rhs_tok.kind}", rhs_tok.position)
                end
        case right
        when AST::ObjectProjection
          AST::ObjectProjection.new(left, right.right)
        else
          AST::SubExpression.new(left, right)
        end
      when TokenKind::LBracket
        # `foo[N]` index, `foo[A:B:C]` slice (projects), `foo[*]` wildcard
        # (projects).
        advance
        if current.kind == TokenKind::Star
          advance
          expect(TokenKind::RBracket)
          AST::Projection.new(left, parse_projection_rhs(BINDING_POWERS[TokenKind::Star]))
        else
          spec = parse_bracket_inner
          case spec
          when AST::IndexExpression
            AST::SubExpression.new(left, spec)
          when AST::SliceExpression
            AST::SliceProjection.new(AST::SubExpression.new(left, spec), parse_projection_rhs(BINDING_POWERS[TokenKind::Star]))
          else
            raise SyntaxError.new("unsupported bracket form", op.position)
          end
        end
      when TokenKind::LBraceFlatten
        advance
        AST::FlattenProjection.new(left, parse_projection_rhs(BINDING_POWERS[TokenKind::Star]))
      when TokenKind::LBraceFilter
        advance
        cond = parse_expression(0)
        expect(TokenKind::RBracket)
        AST::FilterProjection.new(left, cond, parse_projection_rhs(BINDING_POWERS[TokenKind::Star]))
      when TokenKind::Pipe
        advance
        AST::PipeExpression.new(left, parse_expression(BINDING_POWERS[TokenKind::Pipe]))
      when TokenKind::Or
        advance
        AST::OrExpression.new(left, parse_expression(BINDING_POWERS[TokenKind::Or]))
      when TokenKind::And
        advance
        AST::AndExpression.new(left, parse_expression(BINDING_POWERS[TokenKind::And]))
      when TokenKind::Eq, TokenKind::NotEq, TokenKind::Lt, TokenKind::LtEq, TokenKind::Gt, TokenKind::GtEq
        advance
        comparator = case op.kind
                     when TokenKind::Eq    then AST::Comparator::Equal
                     when TokenKind::NotEq then AST::Comparator::NotEqual
                     when TokenKind::Lt    then AST::Comparator::Less
                     when TokenKind::LtEq  then AST::Comparator::LessEqual
                     when TokenKind::Gt    then AST::Comparator::Greater
                     when TokenKind::GtEq  then AST::Comparator::GreaterEqual
                     else                       raise "unreachable"
                     end
        AST::ComparatorExpression.new(left, comparator, parse_expression(BINDING_POWERS[op.kind]))
      else
        raise SyntaxError.new("unexpected operator #{op.kind}", op.position)
      end
    end

    # `foo` or, when followed by `(`, a function call.
    private def parse_identifier_or_function : AST::Expression
      ident = advance
      if current.kind == TokenKind::LParen
        advance
        args = [] of AST::Expression
        unless current.kind == TokenKind::RParen
          args << parse_function_arg
          while current.kind == TokenKind::Comma
            advance
            args << parse_function_arg
          end
        end
        expect(TokenKind::RParen)
        AST::FunctionExpression.new(ident.value, args)
      else
        AST::Identifier.new(ident.value)
      end
    end

    # A function argument; `&expr` is an expression reference, evaluated
    # per element by `sort_by` / `max_by` / etc.
    private def parse_function_arg : AST::Expression
      if current.kind == TokenKind::Ampersand
        advance
        AST::ExpressionReference.new(parse_expression(0))
      else
        parse_expression(0)
      end
    end

    # `*` at expression start: object projection of the current node.
    private def parse_object_projection_no_left : AST::Expression
      advance
      AST::ObjectProjection.new(AST::CurrentNode.new, parse_projection_rhs(BINDING_POWERS[TokenKind::Star]))
    end

    # `[...]` at expression start: index, slice, `[*]` wildcard projection or
    # multi-select list. `[*` is a wildcard only when `]` follows; `[*.x]` is
    # a multi-select list.
    private def parse_bracket_specifier_no_left : AST::Expression
      tok = current
      advance # consume `[`
      case current.kind
      when TokenKind::Star
        if @tokens[@pos + 1].kind == TokenKind::RBracket
          advance # `*`
          advance # `]`
          AST::Projection.new(AST::CurrentNode.new, parse_projection_rhs(BINDING_POWERS[TokenKind::Star]))
        else
          parse_multi_select_list_elements
        end
      when TokenKind::Number, TokenKind::Colon
        spec = parse_bracket_inner_after_lbracket_consumed
        case spec
        when AST::SliceExpression
          AST::Projection.new(AST::SubExpression.new(AST::CurrentNode.new, spec), parse_projection_rhs(BINDING_POWERS[TokenKind::Star]))
        when AST::IndexExpression
          AST::SubExpression.new(AST::CurrentNode.new, spec)
        else
          raise SyntaxError.new("unexpected bracket form", tok.position)
        end
      else
        parse_multi_select_list_elements
      end
    end

    # Multi-select list body, after `[`. Bare numbers are rejected, so `[0]`
    # isn't accepted here.
    private def parse_multi_select_list_elements : AST::Expression
      elements = [parse_expression(0)] of AST::Expression
      while current.kind == TokenKind::Comma
        advance
        elements << parse_expression(0)
      end
      expect(TokenKind::RBracket)
      AST::MultiSelectList.new(elements)
    end

    # `.[...]`: only a multi-select list is allowed after `.`.
    private def parse_multi_select_list_after_dot : AST::Expression
      advance # consume `[`
      parse_multi_select_list_elements
    end

    private def parse_flatten_no_left : AST::Expression
      advance
      AST::FlattenProjection.new(AST::CurrentNode.new, parse_projection_rhs(BINDING_POWERS[TokenKind::Star]))
    end

    private def parse_filter_no_left : AST::Expression
      advance
      cond = parse_expression(0)
      expect(TokenKind::RBracket)
      AST::FilterProjection.new(AST::CurrentNode.new, cond, parse_projection_rhs(BINDING_POWERS[TokenKind::Star]))
    end

    private def parse_multi_select_hash : AST::Expression
      advance # consume `{`
      pairs = [] of {String, AST::Expression}
      pairs << parse_hash_pair
      while current.kind == TokenKind::Comma
        advance
        pairs << parse_hash_pair
      end
      expect(TokenKind::RBrace)
      AST::MultiSelectHash.new(pairs)
    end

    private def parse_hash_pair : {String, AST::Expression}
      key_tok = advance
      key = case key_tok.kind
            when TokenKind::Identifier, TokenKind::QuotedIdent then key_tok.value
            else
              raise SyntaxError.new("expected identifier as multi-select-hash key, got #{key_tok.kind}", key_tok.position)
            end
      expect(TokenKind::Colon)
      {key, parse_expression(0)}
    end

    # Contents of `[...]` after `[`: an `IndexExpression` or, if a `:`
    # appears, a `SliceExpression`.
    private def parse_bracket_inner : AST::Expression
      parse_bracket_inner_after_lbracket_consumed
    end

    private def parse_bracket_inner_after_lbracket_consumed : AST::Expression
      saw_colon = false
      probe = @pos
      depth = 0
      while probe < @tokens.size
        case @tokens[probe].kind
        when TokenKind::Colon
          saw_colon = true if depth == 0
        when TokenKind::LBracket
          depth += 1
        when TokenKind::RBracket
          break if depth == 0
          depth -= 1
        when TokenKind::EOF
          break
        end
        break if saw_colon
        probe += 1
      end
      if saw_colon
        parse_slice
      else
        idx_tok = expect(TokenKind::Number)
        expect(TokenKind::RBracket)
        AST::IndexExpression.new(parse_int_token(idx_tok))
      end
    end

    private def parse_slice : AST::Expression
      start = parse_optional_number
      expect(TokenKind::Colon)
      stop = parse_optional_number
      step = nil.as(Int32?)
      if current.kind == TokenKind::Colon
        advance
        step = parse_optional_number
      end
      expect(TokenKind::RBracket)
      AST::SliceExpression.new(start, stop, step)
    end

    private def parse_optional_number : Int32?
      if current.kind == TokenKind::Number
        tok = advance
        parse_int_token(tok)
      end
    end

    # Out-of-range numbers (`foo[9999999999999]`) become `SyntaxError`
    # rather than `ArgumentError`.
    private def parse_int_token(tok : Token) : Int32
      tok.value.to_i? || raise SyntaxError.new(
        "integer #{tok.value.inspect} out of range for Int32",
        tok.position,
      )
    end

    # The right-hand side of a projection. `[?...]`, `[N]` / `[*]` / slices
    # and `.` are applied per element. `[]` ends the projection, so
    # `X[?cond][]` flattens the filter's result, not each element. Anything
    # else ends with identity for the outer loop to continue.
    private def parse_projection_rhs(min_bp : Int32) : AST::Expression
      case current.kind
      when TokenKind::Dot
        advance
        parse_dot_rhs(min_bp)
      when TokenKind::LBracket, TokenKind::LBraceFilter
        parse_expression(min_bp)
      else
        # The outer loop wraps this projection in a `Flatten`.
        AST::CurrentNode.new
      end
    end

    # After `.` inside a projection's right-hand side; like `led`'s `.` case,
    # but bounded so later infix operators stay outside the projection.
    private def parse_dot_rhs(min_bp : Int32) : AST::Expression
      rhs_tok = current
      base = case rhs_tok.kind
             when TokenKind::Identifier
               # `Identifier(` is a function call (`array[].to_string(@)`).
               parse_identifier_or_function
             when TokenKind::QuotedIdent
               advance
               AST::Identifier.new(rhs_tok.value).as(AST::Expression)
             when TokenKind::Star
               advance
               AST::ObjectProjection.new(AST::CurrentNode.new, parse_projection_rhs(BINDING_POWERS[TokenKind::Star]))
             when TokenKind::LBracket
               # `.[...]`: multi-select list only.
               parse_multi_select_list_after_dot
             when TokenKind::LBrace
               parse_multi_select_hash
             else
               raise SyntaxError.new("expected identifier / * / [ / { after `.` in projection", rhs_tok.position)
             end
      loop do
        tok = current
        bp = BINDING_POWERS[tok.kind]?
        break if bp.nil? || bp <= min_bp
        base = led(base, tok)
      end
      base
    end
  end
end
