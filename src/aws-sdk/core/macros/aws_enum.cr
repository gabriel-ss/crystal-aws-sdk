# Defines a generated Smithy enum with its wire-value methods, plus a
# `Converters::<EnumName>` module for the open `Union(EnumType, ::String)`.
#
#   - `qualified`: the enum's absolute path. Members are referenced through
#     it because a member named like its enum (Route53Domains
#     `Transferable::Transferable`) or the `Converters::<EnumName>` module
#     would shadow a bare name.
#   - `local`: the bare enum name, for the `enum` declaration.
#   - `*specs`: `{Variant, "WIRE_VALUE", "doc"}` tuples; a non-empty doc is
#     emitted as comment lines above the member.
module AWS::Core
  macro define_aws_enum(qualified, local, *specs)
    enum {{ local.id }}
      {% for spec in specs %}
        {% doc = spec[2] %}
        {% if doc && !doc.empty? %}
          {% for line in doc.lines %}
            # {{ line.id.strip }}
          {% end %}
        {% end %}
        {{ spec[0].id }}
      {% end %}

      def to_s(io : ::IO) : ::Nil
        io << case self
              {% for spec in specs %}
                in {{ qualified.id }}::{{ spec[0].id }} then {{ spec[1] }}
              {% end %}
              end
      end

      def to_s : ::String
        ::String.build { |io| to_s(io) }
      end

      def to_json_object_key : ::String
        to_s
      end

      # Used by `Hash(K, V)#from_json` for enum-keyed maps.
      def self.from_json_object_key?(string : ::String)
        parse?(string)
      end

      def self.parse?(string : ::String)
        case string
        {% for spec in specs %}
          when {{ spec[1] }} then {{ qualified.id }}::{{ spec[0].id }}
        {% end %}
        else nil
        end
      end
    end

    module Converters::{{ local.id }}
      def self.from_json(pull : ::JSON::PullParser)
        value = pull.read_string
        {{ qualified.id }}.parse?(value) ||
          ::AWS::Core::ForwardCompat.unknown_enum_fallback({{ qualified.id }}, value)
      end

      def self.to_json(input : {{ qualified.id }} | ::String, json : ::JSON::Builder)
        value = case input
                in {{ qualified.id }} then input.to_s
                in ::String         then input
                end
        json.string(value)
      end
    end
  end
end
