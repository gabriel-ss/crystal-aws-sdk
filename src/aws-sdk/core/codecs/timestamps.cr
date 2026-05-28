module AWS::Core
  # Timestamp wire forms for the Smithy `@timestampFormat` trait
  # (https://smithy.io/2.0/spec/protocol-traits.html#timestampformat-trait),
  # shared by every protocol codec. Precision is milliseconds.
  module Timestamps
    extend self

    # epoch-seconds as text. Sub-millisecond precision is truncated, as the
    # Smithy spec requires; `Time#to_unix_f` would keep nanoseconds and can
    # round up into the next second.
    def format_epoch_seconds(value : ::Time) : String
      format_epoch_seconds_string(value.to_unix_ms)
    end

    # epoch-seconds as a raw JSON number, byte-identical to
    # `format_epoch_seconds`; a Float would show precision artifacts
    # (`-0.0010000000000000009`).
    def emit_epoch_seconds_json(value : ::Time, json : ::JSON::Builder) : Nil
      json.raw(format_epoch_seconds_string(value.to_unix_ms))
    end

    # `[-]<sec>` or `[-]<sec>.<mmm>`. Works on the magnitude so negative
    # values keep a positive millisecond part (`unix_ms(-1)` -> `-0.001`).
    # Whole seconds have no fraction, as Smithy fixtures expect.
    private def format_epoch_seconds_string(whole_ms_total : Int64) : String
      sign = whole_ms_total < 0 ? "-" : ""
      abs_ms = whole_ms_total.abs
      sec = abs_ms // 1_000
      ms = (abs_ms - sec * 1_000).to_i
      ms == 0 ? "#{sign}#{sec}" : "#{sign}#{sec}.#{ms.to_s.rjust(3, '0')}"
    end

    # date-time (RFC 3339): `.mmm` only when there is at least one whole
    # millisecond, plain seconds otherwise (including sub-millisecond values).
    def format_date_time(value : ::Time) : String
      whole_ms = value.nanosecond // 1_000_000
      whole_ms == 0 ? value.to_rfc3339 : value.to_rfc3339(fraction_digits: 3)
    end

    # http-date (RFC 7231 IMF-fixdate).
    def format_http_date(value : ::Time) : String
      ::Time::Format::HTTP_DATE.format(value)
    end
  end
end
