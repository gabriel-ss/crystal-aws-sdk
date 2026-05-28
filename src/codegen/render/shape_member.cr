# Per-member view of a structure field: Crystal type, wire names,
# converters, defaults and trait-derived flags.
module AWS::Codegen::Render
  # Crystal keywords; member names that snake_case to one of these get a `_`
  # suffix. Wire names are unaffected.
  RESERVED_WORDS = Naming::CRYSTAL_KEYWORDS

  class ShapeMember
    # Crystal property name for a Smithy member (`class` → `class_`). Code that
    # refers to a member's property must use this, not `String#underscore`.
    def self.property_name_for(name : String) : String
      AWS::Codegen::Render::Naming.property_name(name)
    end

    # Public accessor name (`input.<accessor>`): like `property_name_for`, plus a
    # `_v` suffix on names that collide with Object methods (`hash`), so the
    # ivar keeps the bare name.
    def self.accessor_name_for(name : String) : String
      AWS::Codegen::Render::Naming.accessor_name(name)
    end

    @property_name : String
    @accessor_name : String

    getter renderer : Renderer
    getter name, json_name : String, query_name : String, xml_response_name : String, rendered_type : String, property_name, accessor_name, converter : String?, http_query_param : String?, http_header : String?, http_prefix_headers : String?, media_type : String?, timestamp_format : String?, default : String?, from_xml_expression : String, target_shape : ServiceAPI::Shape?, target_name : String
    # https://smithy.io/2.0/additional-specs/rules-engine/parameters.html#smithy-rules-contextparam-trait
    # Endpoint rule-set parameter this member feeds, or nil.
    getter context_param_name : String?
    getter list_member_xml_name : String?, map_key_xml_name : String?, map_value_xml_name : String?
    # `@timestampFormat` of the list element / map value (member trait, then
    # target shape), as opposed to `timestamp_format` on the member itself.
    getter list_member_timestamp_format : String?, map_value_timestamp_format : String?
    # Member-level `@documentation` (raw HTML).
    getter documentation : String?
    # Raw `smithy.api#deprecated` trait body, or nil. Rendered as a doc prefix
    # only: the accessor macro can't take an `@[Deprecated]` annotation.
    getter deprecated : ::JSON::Any?
    # The member's model reference: its target and member-level traits.
    getter shape_ref : ServiceAPI::Target
    # Entry parsers for flattened XML lists / maps (see `initialize`).
    getter flattened_element_expression : String?, flattened_map_key_expression : String?, flattened_map_value_expression : String?
    getter flattened_map_key_xml_name : String, flattened_map_value_xml_name : String
    # Member-level `@xmlNamespace`, declared on the member's element.
    getter xml_namespace_uri : String?, xml_namespace_prefix : String?
    getter? is_required : Bool, http_payload : Bool, http_uri_param : Bool, http_response_code : Bool, json_serializable : Bool, idempotency_token : Bool, http_query_params : Bool, http_query_params_list_values : Bool, flattened : Bool, requires_length : Bool, prefix_headers_list_values : Bool, xml_attribute : Bool, streaming : Bool, host_label : Bool, event_stream_iterator : Bool, sensitive : Bool
    # True when the member is `@required` (or in an `@input` structure) but
    # `@clientOptional` makes it nilable. Its accessor returns nil instead of
    # raising, as in other AWS SDKs.
    getter? client_optional_folded : Bool

    # Documentation and validation follow the model even when the Crystal
    # accessor allows a missing value.
    def modeled_required? : Bool
      is_required? || client_optional_folded?
    end

    def initialize(@renderer : Renderer, @name : String, shape_ref : ServiceAPI::Target, *, parent_is_input : Bool = false, parent_suppresses_defaults : Bool = false)
      shapes = @renderer.shapes
      module_name = @renderer.module_name
      protocol = @renderer.protocol
      @shape_ref = shape_ref
      @target_name = shape_ref.target
      # https://smithy.io/2.0/spec/type-refinement-traits.html#clientoptional-trait
      # `@clientOptional` (explicit, or implied by `@input` on the parent)
      # makes a `@required` member optional on the client.
      @documentation = shape_ref.traits.try(&.documentation)
      @deprecated = shape_ref.traits.try(&.deprecated)
      required = shape_ref.traits.try(&.required?) || false
      client_optional = (shape_ref.traits.try(&.client_optional?) || false) || parent_is_input
      @is_required = required && !client_optional
      @client_optional_folded = required && client_optional
      # https://smithy.io/2.0/spec/type-refinement-traits.html#default-trait
      # `@default` is not serialized for top-level members of an operation input
      # (any direct input, as in Go and Rust, not only `@input` structures) or
      # for `@clientOptional` members.
      default_suppressed = parent_suppresses_defaults || (shape_ref.traits.try(&.client_optional?) || false)
      @default = default_suppressed ? nil : shape_ref.traits.try(&.default)

      @http_payload = shape_ref.traits.try(&.http_payload?) || false
      @http_uri_param = shape_ref.traits.try(&.http_uri_param?) || false
      @host_label = shape_ref.traits.try(&.host_label?) || false
      @http_response_code = shape_ref.traits.try(&.http_response_code?) || false
      @http_query_param = shape_ref.traits.try(&.http_query_param)
      @http_query_params = shape_ref.traits.try(&.http_query_params?) || false
      @http_header = shape_ref.traits.try(&.http_header)
      @http_prefix_headers = shape_ref.traits.try(&.http_prefix_headers)
      @idempotency_token = shape_ref.traits.try(&.idempotency_token?) || false
      # Member-level `@mediaType` wins over the target shape's.
      target = shapes[shape_ref.target]?
      target_media_type = case target
                          when ServiceAPI::Shape::Blob       then target.traits.try(&.media_type)
                          when ServiceAPI::Shape::StringLike then target.traits.try(&.media_type)
                          end
      @media_type = shape_ref.traits.try(&.media_type) || target_media_type
      # https://smithy.io/2.0/spec/protocol-traits.html#timestampformat-trait
      # Member-level `@timestampFormat` wins over the target shape's.
      @timestamp_format = shape_ref.traits.try(&.timestamp_format) ||
                          target.as?(ServiceAPI::Shape::Timestamp).try(&.traits.try(&.timestamp_format))
      # The trait is only valid on a member targeting a timestamp; elsewhere
      # (e.g. on a list of timestamps) it is a model error, warned about and
      # dropped. `smithy.api#Timestamp` is not in `shapes`, so match it by name.
      if member_format = shape_ref.traits.try(&.timestamp_format)
        target_id = shape_ref.target
        target_shape = shapes[target_id]?
        targets_timestamp = target_id == "smithy.api#Timestamp" || target_shape.is_a?(ServiceAPI::Shape::Timestamp)
        unless targets_timestamp
          target_kind = target_shape.try(&.class.name.split("::").last) || "<unresolved>"
          ::AWS::Codegen.warn("@timestampFormat #{member_format.inspect} on member #{@name.inspect} targets #{target_id} (#{target_kind}) — Smithy selector forbids this; place the trait on the inner timestamp shape / member instead. Value dropped.")
        end
      end
      @requires_length = shape_ref.traits.try(&.requires_length?) || false
      # `@sensitive` on the member or anywhere in its target graph; the struct
      # writer then emits a redacted `inspect`.
      @sensitive = AWS::Codegen::Render.contains_sensitive_target?(shape_ref, shapes)
      @context_param_name = shape_ref.traits.try(&.context_param_name)
      @xml_attribute = shape_ref.traits.try(&.xml_attribute?) || false
      @xml_namespace_uri = shape_ref.traits.try(&.xml_namespace_uri)
      @xml_namespace_prefix = shape_ref.traits.try(&.xml_namespace_prefix)

      # https://smithy.io/2.0/spec/streaming-traits.html#smithy-api-streaming-trait
      # `@streaming` on the member or, usually, on the target shape. Event-stream
      # unions are tracked by `event_stream_iterator` instead.
      @streaming = AWS::Codegen::Render.streaming_target?(shape_ref, shapes)

      # Targets a `@streaming` union (event stream). Such a field has type
      # `AWS::Core::EventStream::EventStream(T)`, has no JSON converter, is
      # ignored by JSON deserialization, and makes the parent struct get a
      # `from_event_stream_response(response, stream)` constructor.
      @event_stream_iterator = target.is_a?(ServiceAPI::Shape::ShapeUnion) &&
                               (target.traits.try(&.streaming?) || false)

      # restJson1 and restXml exclude HTTP-bound members from the body. awsJson
      # ignores HTTP bindings; awsQuery doesn't use the flag.
      out_of_body = http_payload? || http_uri_param? || http_response_code? || http_query_params? ||
                    !http_query_param.nil? || !http_header.nil? || !http_prefix_headers.nil?
      @json_serializable = case protocol
                           when .rest_json1?, .rest_xml? then !out_of_body
                           else                               true
                           end

      # JSON::Field key, used by the protocol-test runner to read fixture
      # `params` (not the restXml / awsQuery wire key):
      #   * restJson1: `@jsonName`, else the member name.
      #   * restXml: `@xmlName`, else the member name, matching the keys the
      #     request-test writer emits.
      #   * others: the member name.
      @json_name = if protocol.rest_json1?
                     shape_ref.traits.try(&.json_name) || @name
                   elsif protocol.rest_xml?
                     shape_ref.traits.try(&.xml_name) || @name
                   else
                     @name
                   end
      # Query form key: `@xmlName`, else the member name. ec2Query uses
      # `@ec2QueryName` verbatim, else `@xmlName` or the member name with the
      # first letter uppercased (`instanceId` → `InstanceId`).
      @query_name = if protocol.ec2_query?
                      # https://smithy.io/2.0/aws/protocols/aws-ec2-query-protocol.html#request-serialization
                      shape_ref.traits.try(&.ec2_query_name) ||
                        Render.ec2_query_default_name(shape_ref.traits.try(&.xml_name) || @name)
                    else
                      shape_ref.traits.try(&.xml_name) || @name
                    end
      # ec2Query responses use `@xmlName` or the bare member name, unlike its
      # requests; awsQuery uses the same name both ways.
      @xml_response_name = protocol.ec2_query? ? (shape_ref.traits.try(&.xml_name) || @name) : @query_name

      @rendered_type = @renderer.render_type(shape_ref, module_name: module_name)
      # `@streaming` blobs are `IO`, so the body is streamed rather than buffered.
      if @streaming && @rendered_type == "::Bytes"
        @rendered_type = "::IO"
      end
      # Event-stream members hold the runtime iterator wrapping the union type.
      if @event_stream_iterator
        @rendered_type = "::AWS::Core::EventStream::EventStream(#{@rendered_type})"
      end
      # Resolves the member's `@timestampFormat` over the target shape's.
      @from_xml_expression = @renderer.render_from_xml_expression(shape_ref)
      @property_name = self.class.property_name_for(name)
      @accessor_name = self.class.accessor_name_for(name)
      @converter = @renderer.render_converter(shape_ref, module_name)
      # Streaming blobs decode protocol-test JSON into an `IO::Memory`.
      if @streaming && @rendered_type == "::IO"
        @converter = "AWS::JSON::Base64IOConverter"
      end
      # The client populates event-stream fields directly; no converter.
      if @event_stream_iterator
        @converter = nil
      end
      # https://smithy.io/2.0/spec/protocol-traits.html#timestampformat-trait
      # A member-level format selects the matching converter.
      if fmt = shape_ref.traits.try(&.timestamp_format)
        override = case fmt
                   when "epoch-seconds" then "AWS::JSON::EpochSecondsConverter"
                   when "date-time"     then "AWS::JSON::DateTimeStringConverter"
                   when "http-date"     then "AWS::JSON::HttpDateStringConverter"
                   end
        @converter = override if override
      end
      # nil for Smithy prelude scalars, which are not in `shapes`.
      @target_shape = shapes[shape_ref.target]?

      # Member-level `@xmlFlattened` drops the `member` / `entry` wrapper. The
      # trait on the target list/map shape itself is not read.
      @flattened = shape_ref.traits.try(&.xml_flattened?) || false

      # awsQuery names from the collection: list member `@xmlName` renames
      # `.member.N`; map key/value `@xmlName` rename `.key` / `.value`.
      target = @target_shape
      case target
      when ServiceAPI::Shape::List
        @list_member_xml_name = target.member.traits.try(&.xml_name)
        # Element format: list-member trait, then the element Timestamp shape's.
        member_fmt = target.member.traits.try(&.timestamp_format)
        list_target_fmt = shapes[target.member.target]?.try(&.as?(ServiceAPI::Shape::Timestamp)).try(&.traits.try(&.timestamp_format))
        @list_member_timestamp_format = member_fmt || list_target_fmt
      when ServiceAPI::Shape::Map
        @map_key_xml_name = target.key.traits.try(&.xml_name)
        @map_value_xml_name = target.value.traits.try(&.xml_name)
        # Same precedence for map values.
        value_member_fmt = target.value.traits.try(&.timestamp_format)
        value_target_fmt = shapes[target.value.target]?.try(&.as?(ServiceAPI::Shape::Timestamp)).try(&.traits.try(&.timestamp_format))
        @map_value_timestamp_format = value_member_fmt || value_target_fmt
      end

      # https://smithy.io/2.0/spec/http-bindings.html#httpprefixheaders-trait
      # A `list<string>` map value is sent as one comma-joined header per key.
      @prefix_headers_list_values = if (map_target = @target_shape).is_a?(ServiceAPI::Shape::Map)
                                      shapes[map_target.value.target]?.is_a?(ServiceAPI::Shape::List)
                                    else
                                      false
                                    end

      # `@httpQueryParams` with list values repeats the query pair per element.
      @http_query_params_list_values = if (map_target = @target_shape).is_a?(ServiceAPI::Shape::Map)
                                         shapes[map_target.value.target]?.is_a?(ServiceAPI::Shape::List)
                                       else
                                         false
                                       end

      # Element / key / value parsers for flattened XML lists and maps, whose
      # entries are siblings with no wrapper. Set for every List/Map target;
      # used only when `flattened?`.
      @flattened_map_key_xml_name = "key"
      @flattened_map_value_xml_name = "value"
      case target
      when ServiceAPI::Shape::List
        @flattened_element_expression = @renderer.render_from_xml_expression(target.member)
      when ServiceAPI::Shape::Map
        @flattened_map_key_xml_name = target.key.traits.try(&.xml_name) || "key"
        @flattened_map_value_xml_name = target.value.traits.try(&.xml_name) || "value"
        @flattened_map_key_expression = @renderer.render_from_xml_expression(target.key)
        @flattened_map_value_expression = @renderer.render_from_xml_expression(target.value)
      end
    end

    # awsQuery encodes List/Map members with `member.N` / `entry.N.key`
    # (1-based) paths.
    def list? : Bool
      target_shape.is_a?(ServiceAPI::Shape::List)
    end

    def map? : Bool
      target_shape.is_a?(ServiceAPI::Shape::Map)
    end
  end
end
