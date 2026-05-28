require "base64"
require "http/headers"
require "./timestamps"
# For `::AWS::Error`; this file is also loaded on its own by specs.
require "../errors"

module AWS::Core
  # Formats member values bound to headers, query strings and labels, and
  # parses response headers. Timestamps default to `http-date` for headers and
  # `date-time` for query strings and labels, unless the member's
  # `@timestampFormat` (passed as `format:`) says otherwise. Other values use
  # `to_s`, which for generated enums is the wire value.
  module HttpField
    extend self

    def to_header(value : Time, *, format : String? = nil) : String
      format_timestamp(value, format || "http-date")
    end

    def to_header(value, *, format : String? = nil) : String
      value.to_s
    end

    def to_query(value : Time, *, format : String? = nil) : String
      format_timestamp(value, format || "date-time")
    end

    def to_query(value, *, format : String? = nil) : String
      value.to_s
    end

    def to_label(value : Time, *, format : String? = nil) : String
      format_timestamp(value, format || "date-time")
    end

    def to_label(value, *, format : String? = nil) : String
      value.to_s
    end

    # Validates a `@hostLabel` value as an RFC 1123 label (1..63 bytes of
    # `[a-zA-Z0-9-]`, no leading or trailing hyphen) before it is put into the
    # `@endpoint(hostPrefix:)` host.
    def validate_host_label!(value : String, operation : String, field : String) : String
      raise ::AWS::InvalidHostLabelError.new(operation, field, value, "empty after coercion") if value.empty?
      if value.bytesize > 63
        raise ::AWS::InvalidHostLabelError.new(operation, field, value, "exceeds 63-byte RFC 1123 length limit")
      end
      if value.starts_with?('-') || value.ends_with?('-')
        raise ::AWS::InvalidHostLabelError.new(operation, field, value, "leading or trailing hyphen")
      end
      value.each_byte do |b|
        # ASCII only; punycode IDNs are already ASCII.
        valid = (b >= 0x30 && b <= 0x39) || # 0-9
                (b >= 0x41 && b <= 0x5a) || # A-Z
                (b >= 0x61 && b <= 0x7a) || # a-z
                b == 0x2d                   # -
        unless valid
          raise ::AWS::InvalidHostLabelError.new(operation, field, value, "byte #{b.to_s(16)} outside RFC 1123 label set (letters, digits, hyphen)")
        end
      end
      value
    end

    # Crystal's formatters convert to UTC, so no explicit `to_utc` is needed.
    private def format_timestamp(value : Time, format : String) : String
      case format
      when "epoch-seconds" then AWS::Core::Timestamps.format_epoch_seconds(value)
      when "http-date"     then Time::Format::HTTP_DATE.format(value)
      else                      AWS::Core::Timestamps.format_date_time(value)
      end
    end

    # Parses a `@httpHeader` timestamp; `http-date` unless `format` says
    # otherwise. Epoch seconds keep millisecond precision.
    def parse_header_time(raw : String, *, format : String? = nil) : Time
      case format
      when nil, "http-date" then Time::Format::HTTP_DATE.parse(raw)
      when "epoch-seconds"  then Time.unix_ms((raw.to_f64 * 1000).round.to_i64)
      when "date-time"      then Time.parse_rfc3339(raw)
      else
        # Smithy defines only these three formats; anything else is a codegen bug.
        raise ::AWS::Error.new("Unknown @timestampFormat #{format.inspect} — expected one of `http-date`, `epoch-seconds`, `date-time`")
      end
    end

    def parse_header_bool(raw : String) : Bool
      raw.downcase == "true"
    end

    # Splits a String-list header (RFC 9110 §5.6.4): an element is bare, or a
    # quoted-string with `\`-escaped `"` and `\`. OWS around bare elements is
    # stripped; inside quotes it is kept.
    def split_header_string_list(raw : String) : Array(String)
      # An empty or whitespace-only value is `[]`, not `[""]` (protocol tests
      # such as `HttpEmptyPrefixHeadersResponseServer`).
      tokens = [] of String
      return tokens if raw.empty?
      return tokens if raw.each_char.all?(&.ascii_whitespace?)
      # For a quoted token only the quoted-string's content is kept; anything
      # outside the quotes is dropped. Bare tokens are stripped at flush.
      buffer = String::Builder.new
      in_quotes = false
      token_was_quoted = false
      reader = Char::Reader.new(raw)
      while reader.has_next?
        ch = reader.current_char
        if in_quotes
          if ch == '\\'
            # Quoted-pair: emit the escaped character verbatim.
            reader.next_char
            if reader.has_next?
              buffer << reader.current_char
              reader.next_char
            end
          elsif ch == '"'
            in_quotes = false
            reader.next_char
          else
            buffer << ch
            reader.next_char
          end
        else
          case ch
          when '"'
            in_quotes = true
            token_was_quoted = true
            # Drop anything before the opening quote.
            buffer = String::Builder.new
            reader.next_char
          when ','
            tokens << (token_was_quoted ? buffer.to_s : buffer.to_s.strip)
            buffer = String::Builder.new
            token_was_quoted = false
            reader.next_char
          else
            buffer << ch unless token_was_quoted
            reader.next_char
          end
        end
      end
      tokens << (token_was_quoted ? buffer.to_s : buffer.to_s.strip)
      tokens
    end

    # Joins a list-valued `@httpHeader` with `, `. String elements containing
    # `,`, `"`, `\` or leading/trailing whitespace are quoted; other element
    # types are joined as-is even when they contain commas (http-date
    # timestamps do).
    def join_header_list(values : Array, *, format : String? = nil) : String
      values.map { |v| header_list_element(v, format: format) }.join(", ")
    end

    private def header_list_element(value : String, *, format : String? = nil) : String
      # Escape `\` before `"` so the added backslashes aren't escaped again.
      needs_quoting = value.includes?(',') || value.includes?('"') || value.includes?('\\') ||
                      leading_or_trailing_whitespace?(value)
      if needs_quoting
        escaped = value.gsub('\\', "\\\\").gsub('"', %(\\"))
        %("#{escaped}")
      else
        value
      end
    end

    # Receivers strip OWS around list elements (RFC 9110 §5.6.1), so padded
    # elements are quoted to keep their whitespace, as smithy-rs does.
    private def leading_or_trailing_whitespace?(value : String) : Bool
      return false if value.empty?
      first = value[0]
      last = value[-1]
      whitespace_element_char?(first) || whitespace_element_char?(last)
    end

    private def whitespace_element_char?(c : Char) : Bool
      c == ' ' || c == '\t'
    end

    private def header_list_element(value, *, format : String? = nil) : String
      to_header(value, format: format)
    end

    # Typed value of a response header bound to a member of type `T`,
    # or nil when the header is absent. `base64` decodes a
    # `@mediaType`-carrying String header.
    def from_header(raw : String?, type : T.class, *, format : String? = nil, base64 : Bool = false) forall T
      return if raw.nil?
      {% if T == String %}
        base64 ? ::String.new(::Base64.decode(raw)) : raw
      {% elsif T == Time %}
        parse_header_time(raw, format: format)
      {% elsif T == Bool %}
        parse_header_bool(raw)
      {% elsif T.union? && T.union_types.includes?(String) && T.union_types.size == 2 %}
        {% enum_type = T.union_types.find { |u| u != String } %}
        {{ enum_type }}.parse?(raw) || ::AWS::Core::ForwardCompat.unknown_enum_fallback({{ enum_type }}, raw)
      {% elsif T < Number %}
        header_number(raw, T)
      {% else %}
        raw
      {% end %}
    end

    # Typed value of a list-valued response header (`Array(E)`
    # member), or nil when the header is absent.
    def from_header_list(raw : String?, type : Array(E).class, *, format : String? = nil) forall E
      return if raw.nil?
      {% if E == String %}
        split_header_string_list(raw)
      {% else %}
        pattern = {% if E == Time %} (format.nil? || format == "http-date") ? /(?<=GMT),\s*/ : /\s*,\s*/ {% else %} /\s*,\s*/ {% end %}
        parts = raw.empty? ? [] of ::String : raw.split(pattern)
        {% if E == Time %}
          parts.map { |e| parse_header_time(e, format: format) }
        {% elsif E == Bool %}
          parts.map { |e| parse_header_bool(e) }
        {% elsif E < Number %}
          parts.map { |e| header_number(e, E) }
        {% elsif E.union? && E.union_types.includes?(String) && E.union_types.size == 2 %}
          {% enum_type = E.union_types.find { |u| u != String } %}
          parts.map { |e| {{ enum_type }}.parse?(e) || ::AWS::Core::ForwardCompat.unknown_enum_fallback({{ enum_type }}, e) }
        {% else %}
          parts
        {% end %}
      {% end %}
    end

    # `@httpPrefixHeaders` members: every response header under `prefix`
    # (an empty prefix collects all of them), keyed by the lowercased
    # remainder. Matching is case-insensitive because `HTTP::Headers#to_h`
    # keeps the wire case and intermediaries may re-case header names
    # (RFC 9110 §5.1); lowercase keys let callers index `metadata["foo"]`
    # regardless, matching how S3 stores user metadata.
    def prefix_headers(headers : ::HTTP::Headers, prefix : String) : Hash(String, String)
      prefixed(headers, prefix).transform_values(&.join(","))
    end

    # List-valued `@httpPrefixHeaders` members.
    def prefix_header_lists(headers : ::HTTP::Headers, prefix : String) : Hash(String, Array(String))
      prefixed(headers, prefix).transform_values { |values| values.flat_map { |v| split_header_string_list(v) } }
    end

    private def prefixed(headers : ::HTTP::Headers, prefix : String) : Hash(String, Array(String))
      lc = prefix.downcase
      headers.to_h.select { |k, _| k.downcase.starts_with?(lc) }.transform_keys { |k| k.downcase[lc.size..] }
    end

    private def header_number(raw : String, type : T.class) : T forall T
      {% if T == Int8 %}
        raw.to_i8
      {% elsif T == Int16 %}
        raw.to_i16
      {% elsif T == Int32 %}
        raw.to_i32
      {% elsif T == Int64 %}
        raw.to_i64
      {% elsif T == UInt8 %}
        raw.to_u8
      {% elsif T == UInt16 %}
        raw.to_u16
      {% elsif T == UInt32 %}
        raw.to_u32
      {% elsif T == UInt64 %}
        raw.to_u64
      {% elsif T == Float32 %}
        raw.to_f32
      {% elsif T == Float64 %}
        raw.to_f64
      {% else %} {{ raise "unsupported header number type #{T}" }}
      {% end %}
    end
  end
end
