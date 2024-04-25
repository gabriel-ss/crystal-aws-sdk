class AWS::Codegen::ServiceAPI::Target
  include ::JSON::Serializable
  getter type : String?
  getter target : String
  getter traits : Traits?

  class Traits
    getter? required, client_optional, http_payload, http_uri_param, http_response_code, idempotency_token, http_query_params, xml_flattened, requires_length, xml_attribute, streaming, event_payload, host_label, sensitive
    getter documentation : String?, default : String?, http_query_param : String?, http_header : String?, http_prefix_headers : String?,
      enum_value : String?, json_name : String?, xml_name : String?, media_type : String?, timestamp_format : String?, ec2_query_name : String?,
      xml_namespace_uri : String?, xml_namespace_prefix : String?, context_param_name : String?
    # https://smithy.io/2.0/spec/documentation-traits.html#deprecated-trait
    # Raw `{message?, since?}` body, rendered into the accessor's doc comment:
    # `@[Deprecated]` can't be applied to the macro-emitted accessors.
    getter deprecated : ::JSON::Any?

    # Only `@required` is validated client-side (`validate!`). As in the other
    # AWS SDKs, `@range`, `@length`, `@pattern` and `@uniqueItems` are left to
    # the service.

    def initialize(pull : ::JSON::PullParser)
      @required = false
      @client_optional = false
      @http_uri_param = false
      @http_payload = false
      @http_response_code = false
      @idempotency_token = false
      @http_query_params = false
      @xml_flattened = false
      @requires_length = false
      @xml_attribute = false
      @streaming = false
      @event_payload = false
      @host_label = false
      @sensitive = false

      pull.read_object do |key, _key_location|
        case key
        # `enumValue` is a string on enum members and an int on intEnum members.
        when "smithy.api#enumValue"      then @enum_value = pull.kind.int? ? pull.read_int.to_s : pull.read_string
        when "smithy.api#required"       then @required = true; pull.skip
        when "smithy.api#clientOptional" then @client_optional = true; pull.skip
        when "smithy.api#documentation"  then @documentation = pull.read_string
        when "smithy.api#default"        then @default = pull.read_raw
        when "smithy.api#httpLabel" then @http_uri_param = true; pull.skip
        # https://smithy.io/2.0/spec/endpoint-traits.html#hostlabel-trait
        # Member substituted into the operation's `@endpoint(hostPrefix:)`.
        when "smithy.api#hostLabel"         then @host_label = true; pull.skip
        when "smithy.api#httpQuery"         then @http_query_param = pull.read_string
        when "smithy.api#httpQueryParams"   then @http_query_params = true; pull.skip
        when "smithy.api#httpHeader"        then @http_header = pull.read_string
        when "smithy.api#httpPrefixHeaders" then @http_prefix_headers = pull.read_string
        when "smithy.api#httpPayload" then @http_payload = true; pull.skip
        # https://smithy.io/2.0/spec/streaming-traits.html#smithy-api-eventpayload-trait
        # The member holding an event-stream variant's wire payload.
        when "smithy.api#eventPayload"     then @event_payload = true; pull.skip
        when "smithy.api#httpResponseCode" then @http_response_code = true; pull.skip
        when "smithy.api#jsonName"         then @json_name = pull.read_string
        when "smithy.api#xmlName"          then @xml_name = pull.read_string
        when "smithy.api#xmlFlattened"     then @xml_flattened = true; pull.skip
        when "smithy.api#xmlAttribute" then @xml_attribute = true; pull.skip
        # https://smithy.io/2.0/spec/protocol-traits.html#smithy-api-xmlnamespace-trait
        # `{uri, prefix?}`: emits `xmlns:<prefix>="<uri>"`, or `xmlns="<uri>"`.
        when "smithy.api#xmlNamespace"
          pull.read_object do |ns_key|
            case ns_key
            when "uri"    then @xml_namespace_uri = pull.read_string
            when "prefix" then @xml_namespace_prefix = pull.read_string
            else               pull.skip
            end
          end
          # `@streaming` normally sits on the target shape; also accepted here.
        when "smithy.api#streaming"       then @streaming = true; pull.skip
        when "smithy.api#mediaType"       then @media_type = pull.read_string
        when "smithy.api#timestampFormat" then @timestamp_format = pull.read_string
          # Form-key override for ec2Query bodies (default: capitalized member name).
        when "aws.protocols#ec2QueryName"  then @ec2_query_name = pull.read_string
        when "smithy.api#idempotencyToken" then @idempotency_token = true; pull.skip
        when "smithy.api#requiresLength" then @requires_length = true; pull.skip
        # https://smithy.io/2.0/spec/documentation-traits.html#smithy-api-sensitive-trait
        # Usually on the target shape; member-level is rare but legal.
        when "smithy.api#sensitive" then @sensitive = true; pull.skip
        when "smithy.api#deprecated"
          @deprecated = ::JSON::Any.new(::JSON::PullParser.new(pull.read_raw))
          # https://smithy.io/2.0/additional-specs/rules-engine/parameters.html#smithy-rules-contextparam-trait
          # `{"name": ...}`: binds the member to a named endpoint rule-set parameter.
        when "smithy.rules#contextParam"
          pull.read_object do |cp_key|
            case cp_key
            when "name" then @context_param_name = pull.read_string
            else             pull.skip
            end
          end
        else pull.skip
        end
      end
    end
  end
end
