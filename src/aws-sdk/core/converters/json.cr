require "base64"
require "json"
require "../codecs/timestamps"

module AWS::JSON
  module Base64Converter
    def self.from_json(pull : ::JSON::PullParser)
      Base64.decode(pull.read_string)
    end

    def self.to_json(value : Bytes, builder : ::JSON::Builder)
      builder.string do |io|
        Base64.strict_encode(value, io)
      end
    end
  end

  # For `@streaming` blob members (`IO?`). Used only by the protocol-test
  # runner; on the wire the IO is the request body itself.
  module Base64IOConverter
    def self.from_json(pull : ::JSON::PullParser) : ::IO
      ::IO::Memory.new(Base64.decode(pull.read_string))
    end

    def self.to_json(value : ::IO, builder : ::JSON::Builder) : Nil
      buf = if value.responds_to?(:to_slice)
              value.to_slice
            else
              value.gets_to_end.to_slice
            end
      builder.string do |io|
        Base64.strict_encode(buf, io)
      end
    end
  end

  # awsJson default timestamp format: epoch seconds, optionally fractional.
  module EpochSecondsConverter
    def self.to_json(value : Time, json : ::JSON::Builder) : Nil
      # `1576540098`, or `1576540098.123` with a fraction; never `.0`.
      AWS::Core::Timestamps.emit_epoch_seconds_json(value, json)
    end

    # Integers are read as `Int64`, exactly; the Float64 path loses
    # precision past 2^53 ms.
    def self.from_json(pull : ::JSON::PullParser)
      case pull.kind
      when .int? then Time.unix(pull.read_int)
      else            Time.unix_ms((pull.read_float * 1000).round.to_i64)
      end
    end
  end

  # `@timestampFormat("date-time")`: RFC 3339 with optional fractional
  # seconds. Numbers are read as epoch seconds (protocol-test fixtures use them).
  module DateTimeStringConverter
    def self.to_json(value : Time, json : ::JSON::Builder) : Nil
      # Keeps sub-second precision, which `to_rfc3339` drops.
      json.string(AWS::Core::Timestamps.format_date_time(value))
    end

    def self.from_json(pull : ::JSON::PullParser)
      case pull.kind
      when .int?   then Time.unix(pull.read_int)
      when .float? then Time.unix_ms((pull.read_float * 1000).round.to_i64)
      else              Time.parse_rfc3339(pull.read_string)
      end
    end
  end

  # `http-date` → IMF-fixdate / RFC 7231 §7.1.1.1.
  module HttpDateStringConverter
    def self.to_json(value : Time, json : ::JSON::Builder) : Nil
      json.string(Time::Format::HTTP_DATE.format(value))
    end

    def self.from_json(pull : ::JSON::PullParser)
      case pull.kind
      when .int?   then Time.unix(pull.read_int)
      when .float? then Time.unix_ms((pull.read_float * 1000).round.to_i64)
      else              Time::Format::HTTP_DATE.parse(pull.read_string)
      end
    end
  end

  # The AWS JSON protocols send NaN and infinities as the strings `"NaN"`,
  # `"Infinity"` and `"-Infinity"`.
  macro def_float_converter(name, type, parser)
    module {{ name.id }}
      def self.to_json(value : {{ type.id }}, json : ::JSON::Builder) : Nil
        case
        when value.nan?      then json.string("NaN")
        when value.infinite? then json.string(value > 0 ? "Infinity" : "-Infinity")
        else                      json.number(value)
        end
      end

      # Nilable overload — `JSON::Serializable` calls
      # `to_json(value, builder)` on whatever the property holds,
      # so an `@property : {{ type.id }}?` carrying `nil` dispatches
      # here. Without this, services like RDSData
      # (`SqlParameter.value : Float64?`) fail to type-check at
      # the codegened structure level.
      def self.to_json(value : Nil, json : ::JSON::Builder) : Nil
        json.null
      end

      def self.from_json(pull : ::JSON::PullParser) : {{ type.id }}
        case pull.kind
        when .string?
          case s = pull.read_string
          when "NaN"       then {{ type.id }}::NAN
          when "Infinity"  then {{ type.id }}::INFINITY
          when "-Infinity" then -{{ type.id }}::INFINITY
          else                  s.{{ parser.id }}
          end
        else
          pull.read_float.{{ parser.id }}
        end
      end
    end
  end

  def_float_converter Float64Converter, Float64, to_f64
  def_float_converter Float32Converter, Float32, to_f32

  # Wraps an element converter for `@sparse` lists and maps: `null` <-> `nil`.
  module NilableConverter(Inner)
    def self.from_json(pull : ::JSON::PullParser)
      if pull.kind.null?
        pull.read_null
        nil
      else
        Inner.from_json(pull)
      end
    end

    def self.to_json(value, json : ::JSON::Builder) : Nil
      if value.nil?
        json.null
      else
        Inner.to_json(value, json)
      end
    end
  end

  # Converter using the type's own JSON methods, for `EnumKeyedHashConverter`
  # values that need no conversion.
  module IdentityConverter(V)
    def self.from_json(pull : ::JSON::PullParser) : V
      V.new(pull)
    end

    def self.to_json(value, json : ::JSON::Builder) : Nil
      value.to_json(json)
    end
  end

  # For `Hash(Union(EnumK, ::String), V)` properties: enum keys stay open,
  # so unknown keys are kept as strings. The stdlib `Hash` converter cannot
  # parse a union key type. `ValueConverter` converts each value.
  module EnumKeyedHashConverter(EnumK, ValueConverter)
    def self.from_json(pull : ::JSON::PullParser)
      # `typeof` is compile-time only; `pull` is not consumed.
      result = ::Hash(::Union(EnumK, ::String), typeof(ValueConverter.from_json(pull))).new
      pull.read_object do |key|
        # Through `unknown_enum_fallback` so its observability hook fires.
        union_key : ::Union(EnumK, ::String) = EnumK.parse?(key) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(EnumK, key)
        result[union_key] = ValueConverter.from_json(pull)
      end
      result
    end

    def self.to_json(value, json : ::JSON::Builder) : Nil
      json.object do
        value.each do |k, v|
          key_str = k.is_a?(EnumK) ? k.to_s : k.as(::String)
          json.field(key_str) { ValueConverter.to_json(v, json) }
        end
      end
    end
  end
end
