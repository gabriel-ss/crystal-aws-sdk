require "uri"
require "base64"
require "./timestamps"

module AWS::Core
  # Implemented by generated structures and unions to write themselves as
  # awsQuery / ec2Query parameters.
  module QueryEncodable
    abstract def encode_query_into(params : URI::Params, key_path : Array(String)) : Nil
  end

  module QueryEncoder
    extend self

    def encode(
      value : Bool | Int8 | Int16 | Int32 | Int64 | Int128 | Float32 | Float64 | String,
      params : URI::Params,
      key_path : Array(String),
    )
      params[key_path.join('.')] = value.to_s
    end

    # For collection elements; generated code calls `encode_query_into`
    # directly where the member's type is known.
    def encode(value : QueryEncodable, params : URI::Params, key_path : Array(String))
      value.encode_query_into(params, key_path)
    end

    # Enums encode as their wire value (`to_s`).
    def encode(value : ::Enum, params : URI::Params, key_path : Array(String))
      params[key_path.join('.')] = value.to_s
    end

    def encode(value : Time, params : URI::Params, key_path : Array(String), *, format : String? = nil)
      params[key_path.join('.')] = format_timestamp(value, format)
    end

    private def format_timestamp(value : Time, format : String?) : String
      # Crystal's formatters convert to UTC, so no explicit `to_utc` is needed.
      case format
      when "epoch-seconds" then AWS::Core::Timestamps.format_epoch_seconds(value)
      when "http-date"     then Time::Format::HTTP_DATE.format(value)
      else                      AWS::Core::Timestamps.format_date_time(value)
      end
    end

    def encode(value : Bytes, params : URI::Params, key_path : Array(String))
      params[key_path.join('.')] = Base64.strict_encode(value)
    end

    # awsQuery list: elements under `<key>.<member_name>.<N>`, 1-based
    # (https://smithy.io/2.0/aws/protocols/aws-query-protocol.html).
    # `flattened` (`@xmlFlattened`; always for ec2Query) drops `<member_name>`.
    def encode_list(
      value : Array,
      params : URI::Params,
      key_path : Array(String),
      *,
      member_name : String = "member",
      flattened : Bool = false,
      format : String? = nil,
    )
      # An empty non-flattened list sends `<key>=` (awsQuery
      # `EmptyQueryLists`); an empty flattened list is omitted (ec2Query
      # `Ec2EmptyQueryLists`).
      if value.empty?
        params.add(key_path.join("."), "") unless flattened
        return
      end
      prefix = flattened ? key_path : [*key_path, member_name]
      value.each_with_index do |element, i|
        encode_element(element, params, [*prefix, (i + 1).to_s], format)
      end
    end

    # Passes the member's `@timestampFormat` to timestamp elements.
    private def encode_element(value, params : URI::Params, key_path : Array(String), format : String?)
      case value
      when Time
        encode(value, params, key_path, format: format)
      else
        encode(value, params, key_path)
      end
    end

    # awsQuery map: `<key>.entry.<N>.key` / `.value`, 1-based. `flattened`
    # drops `entry`; `key_name` / `value_name` carry `@xmlName`.
    def encode_map(
      value : Hash,
      params : URI::Params,
      key_path : Array(String),
      *,
      entry_name : String = "entry",
      key_name : String = "key",
      value_name : String = "value",
      flattened : Bool = false,
      value_format : String? = nil,
    )
      # Map keys are scalars, so only values take a timestamp format.
      prefix = flattened ? key_path : [*key_path, entry_name]
      value.each_with_index do |(k, v), i|
        encode(k, params, [*prefix, (i + 1).to_s, key_name])
        encode_element(v, params, [*prefix, (i + 1).to_s, value_name], value_format)
      end
    end

    # Nested collections not routed through generated code.
    def encode(value : Array, params : URI::Params, key_path : Array(String))
      encode_list(value, params, key_path)
    end

    def encode(value : Hash, params : URI::Params, key_path : Array(String))
      encode_map(value, params, key_path)
    end
  end
end
