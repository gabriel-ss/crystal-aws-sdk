require "../../spec_helper"
require "../../../src/aws-sdk/core/codecs/http_field"

private alias HttpField = AWS::Core::HttpField

# The HTTP-field codec's wire decisions: default timestamp formats per
# binding, overrides, header-list quoting and parsing.

describe HttpField do
  describe ".to_header" do
    it "renders a Time as http-date by default (Smithy default for @httpHeader)" do
      # https://smithy.io/2.0/spec/http-bindings.html#httpheader-trait
      ts = Time.utc(2024, 1, 2, 3, 4, 5)
      HttpField.to_header(ts).should eq("Tue, 02 Jan 2024 03:04:05 GMT")
    end

    it "honors a member-level @timestampFormat override (epoch-seconds)" do
      ts = Time.utc(2024, 1, 2, 3, 4, 5)
      HttpField.to_header(ts, format: "epoch-seconds").should eq("1704164645")
    end

    it "honors a member-level @timestampFormat override (date-time)" do
      ts = Time.utc(2024, 1, 2, 3, 4, 5)
      HttpField.to_header(ts, format: "date-time").should eq("2024-01-02T03:04:05Z")
    end

    it "falls through to .to_s for non-Time values" do
      HttpField.to_header("plain-string").should eq("plain-string")
      HttpField.to_header(42).should eq("42")
      HttpField.to_header(true).should eq("true")
    end

    it "emits UTC wire bytes for a non-UTC Time across every timestamp format" do
      # The stdlib formatters convert to UTC (`HTTP_DATE.format` and `to_rfc3339`
      # call `to_utc`; `to_unix_f` is offset-agnostic). Checked for all three.
      utc = Time.utc(2024, 1, 2, 3, 4, 5)
      tokyo = Time.local(2024, 1, 2, 12, 4, 5, location: Time::Location.fixed(9 * 3600)) # same instant as utc

      HttpField.to_header(tokyo).should eq(HttpField.to_header(utc))
      HttpField.to_header(tokyo).should eq("Tue, 02 Jan 2024 03:04:05 GMT")
      HttpField.to_header(tokyo, format: "date-time").should eq("2024-01-02T03:04:05Z")
      HttpField.to_header(tokyo, format: "epoch-seconds").should eq("1704164645")
      # The query and label encoders agree.
      HttpField.to_query(tokyo).should eq(HttpField.to_query(utc))
      HttpField.to_label(tokyo).should eq(HttpField.to_label(utc))
    end
  end

  describe ".to_query" do
    it "renders a Time as date-time by default (Smithy default for @httpQuery)" do
      # `@httpQuery` defaults to date-time, unlike `@httpHeader`.
      ts = Time.utc(2024, 1, 2, 3, 4, 5)
      HttpField.to_query(ts).should eq("2024-01-02T03:04:05Z")
    end

    it "honors a member-level @timestampFormat override" do
      ts = Time.utc(2024, 1, 2, 3, 4, 5)
      HttpField.to_query(ts, format: "http-date").should eq("Tue, 02 Jan 2024 03:04:05 GMT")
    end
  end

  describe ".to_label" do
    it "renders a Time as date-time by default (Smithy default for @httpLabel)" do
      ts = Time.utc(2024, 1, 2, 3, 4, 5)
      HttpField.to_label(ts).should eq("2024-01-02T03:04:05Z")
    end
  end

  describe ".validate_host_label!" do
    it "accepts an RFC 1123 label with letters, digits, and internal hyphens" do
      HttpField.validate_host_label!("tenant-42", "Op", "member").should eq("tenant-42")
      HttpField.validate_host_label!("abc123", "Op", "member").should eq("abc123")
      HttpField.validate_host_label!("a", "Op", "member").should eq("a")
    end

    it "rejects a value containing `/`" do
      # Fails before `HTTP::Client.new`, naming the operation and member.
      err = expect_raises(AWS::InvalidHostLabelError) do
        HttpField.validate_host_label!("bad/name", "GetTenant", "tenant")
      end
      err.operation.should eq("GetTenant")
      err.field.should eq("tenant")
      err.value.should eq("bad/name")
    end

    it "rejects underscore, dot, and other non-hostname characters" do
      {"bad_name", "bad.name", "bad name", "bad?name"}.each do |value|
        expect_raises(AWS::InvalidHostLabelError, /outside RFC 1123/) do
          HttpField.validate_host_label!(value, "Op", "member")
        end
      end
    end

    it "rejects leading and trailing hyphens" do
      expect_raises(AWS::InvalidHostLabelError, /leading or trailing hyphen/) do
        HttpField.validate_host_label!("-leading", "Op", "member")
      end
      expect_raises(AWS::InvalidHostLabelError, /leading or trailing hyphen/) do
        HttpField.validate_host_label!("trailing-", "Op", "member")
      end
    end

    it "rejects labels over 63 bytes" do
      expect_raises(AWS::InvalidHostLabelError, /63-byte/) do
        HttpField.validate_host_label!("a" * 64, "Op", "member")
      end
    end

    it "rejects the empty string" do
      # `required_non_blank_field!` catches blanks at the input struct; this is a
      # defensive second check.
      expect_raises(AWS::InvalidHostLabelError, /empty/) do
        HttpField.validate_host_label!("", "Op", "member")
      end
    end
  end

  describe ".parse_header_time" do
    it "round-trips http-date" do
      raw = "Tue, 02 Jan 2024 03:04:05 GMT"
      HttpField.parse_header_time(raw).should eq(Time.utc(2024, 1, 2, 3, 4, 5))
    end

    it "parses epoch-seconds with fractional precision" do
      HttpField.parse_header_time("1576540098.123", format: "epoch-seconds")
        .should eq(Time.unix_ms(1576540098_123))
    end

    it "parses date-time when explicit format is set" do
      HttpField.parse_header_time("2024-01-02T03:04:05Z", format: "date-time")
        .should eq(Time.utc(2024, 1, 2, 3, 4, 5))
    end
  end

  describe ".parse_header_bool" do
    it "treats `true` as true (case-insensitive)" do
      HttpField.parse_header_bool("true").should be_true
      HttpField.parse_header_bool("TRUE").should be_true
      HttpField.parse_header_bool("True").should be_true
    end

    it "treats everything else as false" do
      HttpField.parse_header_bool("false").should be_false
      HttpField.parse_header_bool("1").should be_false
      HttpField.parse_header_bool("").should be_false
      HttpField.parse_header_bool("yes").should be_false
    end
  end

  describe ".join_header_list" do
    it "joins simple String values with `, ` (comma + space)" do
      # Comma + space, as other SDKs emit; the splitter strips RFC 7230 §7 OWS
      # either way.
      HttpField.join_header_list(["a", "b", "c"]).should eq("a, b, c")
    end

    it "quotes strings that contain commas" do
      HttpField.join_header_list(["plain", "with,comma"]).should eq(%(plain, "with,comma"))
    end

    it "quotes strings that contain double quotes (and escapes the inner quotes)" do
      HttpField.join_header_list([%(with"quote)]).should eq(%("with\\"quote"))
    end

    it "joins non-String values via their wire form (timestamps as http-date by default)" do
      # HTTP-dates contain commas but aren't quoted; only String elements are.
      ts1 = Time.utc(2024, 1, 2, 3, 4, 5)
      ts2 = Time.utc(2024, 1, 3, 4, 5, 6)
      result = HttpField.join_header_list([ts1, ts2])
      result.should eq("Tue, 02 Jan 2024 03:04:05 GMT, Wed, 03 Jan 2024 04:05:06 GMT")
    end

    it "honors `format:` override for Time list elements" do
      ts = Time.utc(2024, 1, 2, 3, 4, 5)
      HttpField.join_header_list([ts], format: "epoch-seconds").should eq("1704164645")
    end

    it "joins integer values literally" do
      HttpField.join_header_list([1, 2, 3]).should eq("1, 2, 3")
    end

    it "joins boolean values literally" do
      HttpField.join_header_list([true, false, true]).should eq("true, false, true")
    end

    it "quotes elements with leading or trailing whitespace" do
      # RFC 9110 §5.6.1 splitters strip whitespace around elements, so edge
      # whitespace must be quoted to survive (as smithy-rs does).
      HttpField.join_header_list([" leading"]).should eq(%(" leading"))
      HttpField.join_header_list(["trailing "]).should eq(%("trailing "))
      HttpField.join_header_list(["\tleading-tab"]).should eq(%("\tleading-tab"))
      HttpField.join_header_list([" both "]).should eq(%(" both "))
    end
  end

  describe ".split_header_string_list" do
    it "splits a plain comma-separated list" do
      HttpField.split_header_string_list("a, b, c").should eq(["a", "b", "c"])
    end

    it "strips surrounding whitespace from each element (RFC 7230 §7 OWS)" do
      HttpField.split_header_string_list("a , b  ,c").should eq(["a", "b", "c"])
    end

    it "preserves commas inside quoted strings" do
      HttpField.split_header_string_list(%(plain, "with,comma")).should eq(["plain", "with,comma"])
    end

    it "unescapes `\\\"` inside a quoted string" do
      HttpField.split_header_string_list(%("with\\"quote")).should eq([%(with"quote)])
    end

    it "round-trips with join_header_list (lossless quoting)" do
      values = ["plain", "with,comma", %(with"quote)]
      joined = HttpField.join_header_list(values)
      HttpField.split_header_string_list(joined).should eq(values)
    end

    it "preserves non-ASCII codepoints" do
      # Walks by codepoint (`Char::Reader`), not by byte.
      HttpField.split_header_string_list("héllo, wörld").should eq(["héllo", "wörld"])
    end

    it "preserves interior whitespace inside quoted strings" do
      # Unquoted tokens get OWS stripped; whitespace inside quotes is kept.
      HttpField.split_header_string_list(%("  foo bar  ")).should eq(["  foo bar  "])
    end

    it "unescapes `\\\\` inside a quoted string (quoted-pair for backslash)" do
      HttpField.split_header_string_list(%("with\\\\backslash")).should eq(["with\\backslash"])
    end

    it "round-trips a value containing a backslash (encoder must escape `\\`)" do
      values = [%(path\\to\\file)]
      joined = HttpField.join_header_list(values)
      HttpField.split_header_string_list(joined).should eq(values)
    end

    it "empty header value decodes as [] not [\"\"]" do
      # Per the Smithy httpHeader spec and the `HttpEmptyPrefixHeaders*` protocol
      # tests, an empty header parses to zero elements.
      HttpField.split_header_string_list("").should eq([] of String)
      HttpField.split_header_string_list("   ").should eq([] of String)
    end
  end

  # Splitting a timestamp-list header depends on the element's format:
  # an HTTP date contains commas itself (`Mon, 16 Dec 2019 …`), so those
  # lists split only after each `GMT`; other formats split at every comma.
  describe "list<timestamp> header split" do
    it "splits HTTP-date lists after each GMT (the default format)" do
      list = AWS::Core::HttpField.from_header_list("Mon, 16 Dec 2019 23:48:18 GMT, Mon, 16 Dec 2019 23:48:19 GMT", ::Array(::Time))
      list.not_nil!.map(&.to_unix).should eq([1576540098, 1576540099])
    end

    it "splits other formats at every comma" do
      list = AWS::Core::HttpField.from_header_list("1576540098, 1576540099", ::Array(::Time), format: "epoch-seconds")
      list.not_nil!.map(&.to_unix).should eq([1576540098, 1576540099])
    end
  end

  # Fractional epoch-seconds timestamps round to the nearest millisecond when
  # parsed (`1081542863.205 * 1000` is `...204.9999`, which truncation would
  # make one ms early), as smithy-go and smithy-typescript do. Smithy mandates
  # truncation only when serializing.
  describe "epoch-seconds parsing rounds to nearest ms" do
    it "http_field.parse_header_time rounds a value that would otherwise truncate" do
      parsed = AWS::Core::HttpField.parse_header_time("1081542863.205", format: "epoch-seconds")
      parsed.to_unix_ms.should eq(1081542863205)
    end
  end
end
