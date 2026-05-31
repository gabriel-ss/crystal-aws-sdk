require "./errors"

module AWS
  # Parser for the AWS shared config and credentials files. Unlike
  # stdlib `INI` it handles nested blocks (`s3 =` followed by indented
  # subkeys), lowercases keys as botocore does, and raises
  # `SharedConfigParseError` with the file and line.
  #
  # - Section names are kept verbatim; callers apply the `profile `
  #   convention. A repeated section merges into the first, later keys
  #   winning, as in Go's and Ruby's SDKs.
  # - `key = value` or `key : value`; values are stripped.
  # - Lines starting with `#` or `;` are comments.
  module SharedConfigParser
    class SharedConfigParseError < ::AWS::Error
      getter path : String
      getter line_no : Int32

      def initialize(@path : String, @line_no : Int32, reason : String)
        super("#{path}:#{line_no}: #{reason}")
      end
    end

    # Parses an IO into `{section_name => {key => value}}`. Keys nested
    # under an empty `key =` are stored as `<block>.<subkey>`:
    #
    #   [default]
    #   s3 =
    #     endpoint_url = https://s3-mock.local
    #     addressing_style = virtual
    #
    # yields `{"default" => {"s3" => "", "s3.endpoint_url" => "https://s3-mock.local",
    # "s3.addressing_style" => "virtual"}}`.
    def self.parse(io : ::IO, path : String = "<inline>") : Hash(String, Hash(String, String))
      sections = {} of String => Hash(String, String)
      current : Hash(String, String)? = nil
      # The open nested block's key, if any.
      nested_prefix : String? = nil
      # The key an indented continuation line appends to.
      last_key : String? = nil
      line_no = 0

      io.each_line(chomp: true) do |raw|
        line_no += 1
        # Leading whitespace is kept for nested-block detection.
        line = raw.rchop('\r')
        line = strip_inline_comment(line)
        trimmed = line.lstrip
        next if trimmed.empty? || trimmed.starts_with?('#') || trimmed.starts_with?(';')

        if trimmed.starts_with?('[') && trimmed.ends_with?(']')
          # `[profile\tprod]` normalizes to the `"profile prod"` lookup
          # builds; otherwise the profile would be missed silently.
          name = trimmed[1..-2].strip.gsub(/\s+/, ' ')
          if name.empty?
            raise SharedConfigParseError.new(path, line_no, "empty section header")
          end
          # A repeated header reopens the existing section.
          current = sections[name] ||= {} of String => String
          nested_prefix = nil
          last_key = nil
          next
        end

        # Indented line inside a nested block: stored as
        # `<block>.<subkey>`. Nesting is one level deep, as in Go and
        # botocore; an empty subkey value doesn't open a deeper block.
        if (prefix = nested_prefix) && line.size > trimmed.size
          eq = trimmed.index('=')
          # A wrapped nested value; skipped.
          next if eq.nil?
          sub_key = trimmed[0...eq].strip.downcase
          sub_value = trimmed[(eq + 1)..].strip
          next if sub_key.empty?
          composed_key = "#{prefix}.#{sub_key}"
          current.try &.[composed_key] = sub_value
          next
        end
        nested_prefix = nil

        if current.nil?
          raise SharedConfigParseError.new(path, line_no, "key/value outside any section: #{trimmed.inspect}")
        end

        # `=` or `:` (accepted by Go's SDK), whichever comes first.
        eq = trimmed.index('=')
        colon = trimmed.index(':')
        sep = case {eq, colon}
              when {nil, nil} then nil
              when {nil, _}   then colon
              when {_, nil}   then eq
              else                 eq.not_nil! < colon.not_nil! ? eq : colon
              end
        if sep.nil?
          # An indented line continues the previous value, joined with a
          # newline as botocore does (it is ignored when there is no
          # previous key). An unindented one is malformed.
          if line.size > trimmed.size
            if (key = last_key) && (existing = current.try &.[key]?)
              current.not_nil![key] = "#{existing}\n#{trimmed}"
            end
            next
          end
          raise SharedConfigParseError.new(path, line_no, "malformed line (no `=` or `:`): #{trimmed.inspect}")
        end

        # Outside a nested block, an indented `key = value` is an
        # ordinary key.

        key = trimmed[0...sep].strip.downcase
        value = trimmed[(sep + 1)..].strip
        if key.empty?
          raise SharedConfigParseError.new(path, line_no, "empty key")
        end

        if value.empty?
          # Opens a nested block; the key itself is kept with an empty
          # value, as in botocore.
          current[key] = ""
          nested_prefix = key
          last_key = nil
        else
          current[key] = value
          last_key = key
        end
      end

      sections
    end

    # Truncates at the first `#` or `;` preceded by whitespace, so
    # `region = us-east-1 # prod` loses the comment while
    # `https://example/path#frag` and `abc;xyz` stay intact. botocore
    # keeps mid-line `#`/`;` in the value; Go's SDK strips like this.
    private def self.strip_inline_comment(line : String) : String
      i = 0
      while i < line.size
        c = line[i]
        if (c == '#' || c == ';') && i > 0 && line[i - 1].ascii_whitespace?
          return line[0...i].rstrip
        end
        i += 1
      end
      line
    end
  end
end
