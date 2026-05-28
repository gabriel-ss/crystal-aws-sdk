require "json"

# JMESPath tokenizer (https://jmespath.org/specification.html#grammar).
module AWS::JMESPath
  # `position` is the 0-based source column, for error messages.
  enum TokenKind
    Identifier    # `foo`
    QuotedIdent   # `"foo bar"`
    Number        # `-?\d+`
    RawString     # `'foo'`
    Literal       # `` `...` ``
    Star          # `*`
    Dot           # `.`
    LBracket      # `[`
    RBracket      # `]`
    LBraceFilter  # `[?` — opens a filter projection
    LBraceFlatten # `[]` — flatten-projection token (matched as a unit)
    LParen        # `(`
    RParen        # `)`
    LBrace        # `{`
    RBrace        # `}`
    Comma         # `,`
    Colon         # `:`
    At            # `@`
    Pipe          # `|`
    Or            # `||`
    And           # `&&`
    Not           # `!`
    Eq            # `==`
    NotEq         # `!=`
    Lt            # `<`
    LtEq          # `<=`
    Gt            # `>`
    GtEq          # `>=`
    Ampersand     # `&` (expression reference)
    EOF
  end

  # Lexer and parser error; `position` is the 0-based column.
  class SyntaxError < ::AWS::Error
    getter position : Int32

    def initialize(message : String, @position : Int32)
      super(message)
    end
  end

  record Token, kind : TokenKind, value : String, position : Int32

  # Tokenizes the whole source up front; the parser looks ahead by index.
  class Lexer
    @source : String
    @bytes : Bytes
    @pos : Int32

    def initialize(@source : String)
      @bytes = source.to_slice
      @pos = 0
    end

    def self.tokenize(source : String) : Array(Token)
      new(source).tokenize
    end

    def tokenize : Array(Token)
      tokens = [] of Token
      loop do
        skip_whitespace
        break if @pos >= @bytes.size
        tokens << next_token
      end
      tokens << Token.new(TokenKind::EOF, "", @bytes.size)
      tokens
    end

    private def skip_whitespace : Nil
      while @pos < @bytes.size && whitespace?(@bytes[@pos])
        @pos += 1
      end
    end

    private def whitespace?(byte : UInt8) : Bool
      byte == 0x20_u8 || byte == 0x09_u8 || byte == 0x0A_u8 || byte == 0x0D_u8
    end

    private def next_token : Token
      start = @pos
      byte = @bytes[@pos]
      case byte
      when 0x2E_u8 then advance_single(TokenKind::Dot, ".", start)
      when 0x5B_u8 then lex_bracket(start)
      when 0x5D_u8 then advance_single(TokenKind::RBracket, "]", start)
      when 0x28_u8 then advance_single(TokenKind::LParen, "(", start)
      when 0x29_u8 then advance_single(TokenKind::RParen, ")", start)
      when 0x7B_u8 then advance_single(TokenKind::LBrace, "{", start)
      when 0x7D_u8 then advance_single(TokenKind::RBrace, "}", start)
      when 0x2C_u8 then advance_single(TokenKind::Comma, ",", start)
      when 0x3A_u8 then advance_single(TokenKind::Colon, ":", start)
      when 0x40_u8 then advance_single(TokenKind::At, "@", start)
      when 0x2A_u8 then advance_single(TokenKind::Star, "*", start)
      when 0x7C_u8 then lex_pipe(start)
      when 0x26_u8 then lex_ampersand(start)
      when 0x21_u8 then lex_bang(start)
      when 0x3D_u8 then lex_eq(start)
      when 0x3C_u8 then lex_lt(start)
      when 0x3E_u8 then lex_gt(start)
      when 0x22_u8 then lex_quoted_ident(start)
      when 0x27_u8 then lex_raw_string(start)
      when 0x60_u8 then lex_literal(start)
      when 0x2D_u8 then lex_number(start, negative: true)
      else
        if byte >= 0x30_u8 && byte <= 0x39_u8
          lex_number(start, negative: false)
        elsif identifier_start?(byte)
          lex_identifier(start)
        else
          raise SyntaxError.new("unexpected character #{byte.chr.inspect}", start)
        end
      end
    end

    private def advance_single(kind : TokenKind, text : String, start : Int32) : Token
      @pos += 1
      Token.new(kind, text, start)
    end

    # `[]` (flatten) and `[?` (filter) are single tokens; other `[` forms
    # are left to the parser.
    private def lex_bracket(start : Int32) : Token
      @pos += 1
      if @pos < @bytes.size
        case @bytes[@pos]
        when 0x5D_u8 # `]`
          @pos += 1
          return Token.new(TokenKind::LBraceFlatten, "[]", start)
        when 0x3F_u8 # `?`
          @pos += 1
          return Token.new(TokenKind::LBraceFilter, "[?", start)
        end
      end
      Token.new(TokenKind::LBracket, "[", start)
    end

    private def lex_pipe(start : Int32) : Token
      @pos += 1
      if @pos < @bytes.size && @bytes[@pos] == 0x7C_u8
        @pos += 1
        Token.new(TokenKind::Or, "||", start)
      else
        Token.new(TokenKind::Pipe, "|", start)
      end
    end

    private def lex_ampersand(start : Int32) : Token
      @pos += 1
      if @pos < @bytes.size && @bytes[@pos] == 0x26_u8
        @pos += 1
        Token.new(TokenKind::And, "&&", start)
      else
        Token.new(TokenKind::Ampersand, "&", start)
      end
    end

    private def lex_bang(start : Int32) : Token
      @pos += 1
      if @pos < @bytes.size && @bytes[@pos] == 0x3D_u8
        @pos += 1
        Token.new(TokenKind::NotEq, "!=", start)
      else
        Token.new(TokenKind::Not, "!", start)
      end
    end

    private def lex_eq(start : Int32) : Token
      @pos += 1
      raise SyntaxError.new("expected `=` after `=`", start) unless @pos < @bytes.size && @bytes[@pos] == 0x3D_u8
      @pos += 1
      Token.new(TokenKind::Eq, "==", start)
    end

    private def lex_lt(start : Int32) : Token
      @pos += 1
      if @pos < @bytes.size && @bytes[@pos] == 0x3D_u8
        @pos += 1
        Token.new(TokenKind::LtEq, "<=", start)
      else
        Token.new(TokenKind::Lt, "<", start)
      end
    end

    private def lex_gt(start : Int32) : Token
      @pos += 1
      if @pos < @bytes.size && @bytes[@pos] == 0x3D_u8
        @pos += 1
        Token.new(TokenKind::GtEq, ">=", start)
      else
        Token.new(TokenKind::Gt, ">", start)
      end
    end

    private def identifier_start?(byte : UInt8) : Bool
      (byte >= 0x41_u8 && byte <= 0x5A_u8) ||   # A-Z
        (byte >= 0x61_u8 && byte <= 0x7A_u8) || # a-z
        byte == 0x5F_u8                         # _
    end

    private def identifier_continue?(byte : UInt8) : Bool
      identifier_start?(byte) || (byte >= 0x30_u8 && byte <= 0x39_u8)
    end

    private def lex_identifier(start : Int32) : Token
      while @pos < @bytes.size && identifier_continue?(@bytes[@pos])
        @pos += 1
      end
      Token.new(TokenKind::Identifier, String.new(@bytes[start, @pos - start]), start)
    end

    # `"foo bar"`: a JSON string body, decoded with stdlib's JSON escapes.
    private def lex_quoted_ident(start : Int32) : Token
      raw, new_pos = consume_json_string(start)
      @pos = new_pos
      Token.new(TokenKind::QuotedIdent, raw, start)
    end

    # `'raw'`: verbatim except `\'`, which becomes `'`.
    private def lex_raw_string(start : Int32) : Token
      @pos += 1
      buf = ::IO::Memory.new
      while @pos < @bytes.size
        byte = @bytes[@pos]
        if byte == 0x27_u8
          @pos += 1
          return Token.new(TokenKind::RawString, buf.to_s, start)
        elsif byte == 0x5C_u8 && @pos + 1 < @bytes.size
          nxt = @bytes[@pos + 1]
          if nxt == 0x27_u8
            buf.write_byte('\''.ord.to_u8)
            @pos += 2
          else
            # Any other `\x` is kept as is.
            buf.write_byte(byte)
            buf.write_byte(nxt)
            @pos += 2
          end
        else
          # Bytes are copied as is so multi-byte UTF-8 survives.
          buf.write_byte(byte)
          @pos += 1
        end
      end
      raise SyntaxError.new("unterminated raw string literal", start)
    end

    # `` `json` ``: a JSON literal; `` \` `` is unescaped first. An empty
    # literal is a syntax error.
    private def lex_literal(start : Int32) : Token
      @pos += 1
      buf = ::IO::Memory.new
      while @pos < @bytes.size
        byte = @bytes[@pos]
        if byte == 0x60_u8
          @pos += 1
          raw = buf.to_s
          raise SyntaxError.new("empty literal", start) if raw.empty?
          return Token.new(TokenKind::Literal, raw, start)
        elsif byte == 0x5C_u8 && @pos + 1 < @bytes.size && @bytes[@pos + 1] == 0x60_u8
          buf.write_byte('`'.ord.to_u8)
          @pos += 2
        else
          buf.write_byte(byte)
          @pos += 1
        end
      end
      raise SyntaxError.new("unterminated literal", start)
    end

    private def lex_number(start : Int32, negative : Bool) : Token
      @pos += 1 if negative
      digits_start = @pos
      while @pos < @bytes.size && @bytes[@pos] >= 0x30_u8 && @bytes[@pos] <= 0x39_u8
        @pos += 1
      end
      raise SyntaxError.new("expected digits after `-`", start) if @pos == digits_start
      Token.new(TokenKind::Number, String.new(@bytes[start, @pos - start]), start)
    end

    # Decodes a quoted identifier; returns the string and the position after
    # the closing `"`.
    private def consume_json_string(start : Int32) : {String, Int32}
      idx = @pos + 1
      while idx < @bytes.size
        byte = @bytes[idx]
        if byte == 0x22_u8
          break
        elsif byte == 0x5C_u8 && idx + 1 < @bytes.size
          idx += 2
        else
          idx += 1
        end
      end
      raise SyntaxError.new("unterminated quoted identifier", start) unless idx < @bytes.size && @bytes[idx] == 0x22_u8
      raw = String.new(@bytes[start, idx + 1 - start])
      # Malformed escapes become `SyntaxError`.
      parsed =
        begin
          ::JSON::PullParser.new(raw).read_string
        rescue ex : ::JSON::ParseException
          raise SyntaxError.new("invalid quoted identifier #{raw.inspect}: #{ex.message}", start)
        end
      {parsed, idx + 1}
    end
  end
end
