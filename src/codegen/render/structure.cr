# Structure-shape writer view and helpers (mixin flattening, xmlNamespace
# inheritance, streaming / sensitivity detection).
module AWS::Codegen::Render
  class Structure
    getter renderer : Renderer
    getter module_name, shape_name : String, target : ServiceAPI::Shape::Structure, shape_members : Array(ShapeMember)
    # restXml root element name (`@xmlName`, else the shape name) and the
    # `@xmlNamespace` declaration emitted with the element.
    getter xml_root_name : String, xml_namespace_uri : String?, xml_namespace_prefix : String?
    # Raw `@documentation` HTML; nil when undocumented.
    getter documentation : String?
    # Raw `smithy.api#deprecated` trait body; nil when absent.
    getter deprecated : ::JSON::Any?
    # Shape catalog, so the restXml writer can read traits of list/map targets.
    getter shapes : Hash(String, ServiceAPI::Shape)
    getter? has_query_params : Bool, has_header_params : Bool, has_response_metadata : Bool, has_http_payload : Bool, error : Bool, has_streaming_payload : Bool, has_event_stream_payload : Bool, has_context_params : Bool, input_reachable : Bool, output_reachable : Bool, s3_unwrapped_xml_output : Bool, response_checksum_validating_output : Bool

    def initialize(@renderer : Renderer, shape_id : String)
      @module_name = @renderer.module_name
      @protocol = @renderer.protocol
      @shapes = @renderer.shapes
      shapes = @shapes
      @target = shapes[shape_id].as(ServiceAPI::Shape::Structure)
      @shape_name = @renderer.canonicalize_name shape_id
      @documentation = @target.traits.try(&.documentation)
      @deprecated = @target.traits.try(&.deprecated)
      # Mixin members are treated like locally declared ones.
      all_members = Render.flatten_mixins(@target, shapes, @renderer.flatten_mixins_cache)

      @has_query_params = all_members.any? { |_, member| member.traits.try { |traits| !traits.http_query_param.nil? || traits.http_query_params? } }
      @has_header_params = all_members.any? { |_, member| member.traits.try { |traits| !traits.http_header.nil? || !traits.http_prefix_headers.nil? } }
      @has_http_payload = all_members.any? { |_, member| member.traits.try(&.http_payload?) }
      # An `@httpPayload` member targets a `@streaming` shape: the output reads
      # `response.body_io` via `from_streaming_response`.
      @has_streaming_payload = all_members.any? do |_, member|
        next false if (traits = member.traits).nil?
        next false unless traits.http_payload?
        Render.streaming_target?(member, shapes)
      end
      # A member targets a `@streaming union` (event stream): the output gets
      # `from_event_stream_response(response, stream)`.
      @has_event_stream_payload = all_members.any? do |_, member|
        target = shapes[member.target]?
        target.is_a?(ServiceAPI::Shape::ShapeUnion) && (target.traits.try(&.streaming?) || false)
      end
      # Any member bound to a header, prefix headers, the status code or the
      # payload: the output needs a `from_response`.
      @has_response_metadata = all_members.any? do |_, member|
        next false if (traits = member.traits).nil?
        traits.http_header || traits.http_prefix_headers || traits.http_response_code? || traits.http_payload?
      end
      @error = !@target.traits.try(&.error).nil?
      # https://smithy.io/2.0/spec/type-refinement-traits.html#input-trait
      # Top-level members of an `@input` structure are implicitly `@clientOptional`.
      parent_is_input = @target.input?
      # Top-level `@default`s are not serialized for any operation input, with
      # or without `@input`, as in Go and Rust (Wisdom `GetRecommendationsRequest`
      # would otherwise send `waitTimeSeconds=0`).
      parent_suppresses_defaults = parent_is_input || @renderer.direct_input_shapes.includes?(shape_id)
      @shape_members = all_members
        .map { |member, shape| ShapeMember.new(@renderer, member, shape, parent_is_input: parent_is_input, parent_suppresses_defaults: parent_suppresses_defaults) }
        .sort_by! { |shape_member| shape_member.is_required? ? -1 : 1 }
      # Some member has `smithy.rules#contextParam`: emit `context_params`.
      @has_context_params = @shape_members.any? { |m| !m.context_param_name.nil? }
      # Reachable (transitively) from some operation input; request
      # serializers are emitted only for these shapes.
      @input_reachable = @renderer.input_reachable_shapes.includes?(shape_id)
      # Reachable from some operation output or error; response deserializers
      # are emitted only for these shapes.
      @output_reachable = @renderer.output_reachable_shapes.includes?(shape_id)
      # Output of an `s3UnwrappedXmlOutput` operation: the root element is the
      # single member's value.
      @s3_unwrapped_xml_output = @renderer.unwrapped_xml_output_targets.includes?(shape_id)
      # Output of an operation whose `@httpChecksum` has `responseAlgorithms`:
      # gets a `checksum_validated_algorithm : String?` getter.
      @response_checksum_validating_output = @renderer.response_checksum_output_targets.includes?(shape_id)

      # `@xmlName` / `@xmlNamespace` may come from the shape itself or from a
      # mixin (restXml protocol tests use a shared `*InputOutput` mixin).
      shape_xml_name = @target.traits.try(&.xml_name) || Render.mixin_xml_name(@target, shapes)
      @xml_root_name = shape_xml_name || @shape_name
      # A service-level `@xmlNamespace` (S3, CloudFront, Route53) is the
      # default for every root element; shape and mixin declarations override it.
      ns = @target.traits.try(&.xml_namespace) ||
           Render.mixin_xml_namespace(@target, shapes) ||
           @renderer.service.traits.xml_namespace
      @xml_namespace_uri = ns.try(&.uri)
      @xml_namespace_prefix = ns.try(&.prefix)
    end
  end

  # First shape-level `@xmlNamespace` in the mixin chain (depth-first), or nil.
  def self.mixin_xml_namespace(structure : ServiceAPI::Shape::Structure, shapes : Hash(String, ServiceAPI::Shape)) : ServiceAPI::Shape::Structure::Traits::XmlNamespace?
    structure.mixins.each do |mixin_ref|
      mixin = shapes[mixin_ref.target]?
      next unless mixin.is_a?(ServiceAPI::Shape::Structure)
      if ns = mixin.traits.try(&.xml_namespace)
        return ns
      end
      if ns = mixin_xml_namespace(mixin, shapes)
        return ns
      end
    end
    nil
  end

  # First shape-level `@xmlName` in the mixin chain (depth-first), or nil.
  def self.mixin_xml_name(structure : ServiceAPI::Shape::Structure, shapes : Hash(String, ServiceAPI::Shape)) : String?
    structure.mixins.each do |mixin_ref|
      mixin = shapes[mixin_ref.target]?
      next unless mixin.is_a?(ServiceAPI::Shape::Structure)
      if name = mixin.traits.try(&.xml_name)
        return name
      end
      if name = mixin_xml_name(mixin, shapes)
        return name
      end
    end
    nil
  end

  # True when `@streaming` is on the member or on its target shape.
  def self.streaming_target?(target : ServiceAPI::Target, shapes : Hash(String, ServiceAPI::Shape)) : Bool
    return true if target.traits.try(&.streaming?)
    target_shape = shapes[target.target]?
    case target_shape
    when ServiceAPI::Shape::Blob       then target_shape.traits.try(&.streaming?) || false
    when ServiceAPI::Shape::StringLike then target_shape.traits.try(&.streaming?) || false
    else                                    false
    end
  end

  # True when the member, its target, or any shape reachable from it carries
  # `@sensitive` (STS / SSO / Cognito outputs); such responses are not logged.
  # `seen` guards against recursive shapes.
  def self.contains_sensitive_target?(target : ServiceAPI::Target, shapes : Hash(String, ServiceAPI::Shape), seen : Set(String) = Set(String).new) : Bool
    return true if target.traits.try(&.sensitive?)
    target_shape = shapes[target.target]?
    return false if target_shape.nil?
    return false if seen.includes?(target.target)
    seen << target.target

    # `Shape#sensitive?` covers the shape's own marker for every kind; the case
    # below only descends into containers.
    return true if target_shape.sensitive?
    case target_shape
    when ServiceAPI::Shape::Structure
      target_shape.members.any? { |_, member| contains_sensitive_target?(member, shapes, seen) }
    when ServiceAPI::Shape::List
      contains_sensitive_target?(target_shape.member, shapes, seen)
    when ServiceAPI::Shape::Map
      contains_sensitive_target?(target_shape.value, shapes, seen) ||
        contains_sensitive_target?(target_shape.key, shapes, seen)
    when ServiceAPI::Shape::ShapeUnion
      target_shape.members.any? { |_, member| contains_sensitive_target?(member, shapes, seen) }
    else
      false
    end
  end

  # True when `@requiresLength` is on the member or on its target shape, where
  # the trait normally sits (Omics `ReadSetPartStreamingBlob`).
  def self.requires_length_target?(target : ServiceAPI::Target, shapes : Hash(String, ServiceAPI::Shape)) : Bool
    return true if target.traits.try(&.requires_length?)
    target_shape = shapes[target.target]?
    case target_shape
    when ServiceAPI::Shape::Blob       then target_shape.traits.try(&.requires_length?) || false
    when ServiceAPI::Shape::StringLike then target_shape.traits.try(&.requires_length?) || false
    else                                    false
    end
  end

  # https://smithy.io/2.0/spec/mixins.html
  # Members of the structure merged with those of its mixins. `cache`, keyed by
  # shape `object_id`, memoizes results (including those of shared mixins).
  def self.flatten_mixins(structure : ServiceAPI::Shape::Structure, shapes : Hash(String, ServiceAPI::Shape), cache : Hash(UInt64, Hash(String, ServiceAPI::Target))? = nil) : Hash(String, ServiceAPI::Target)
    if cache && (cached = cache[structure.object_id]?)
      return cached
    end
    merged = {} of String => ServiceAPI::Target
    structure.mixins.each do |mixin_target|
      next unless (mixin_shape = shapes[mixin_target.target]?).is_a?(ServiceAPI::Shape::Structure)
      # Later mixins override earlier ones; local members override every mixin.
      flatten_mixins(mixin_shape, shapes, cache).each do |name, member|
        merged[name] = member
      end
    end
    structure.members.each { |name, member| merged[name] = member }
    cache[structure.object_id] = merged if cache
    merged
  end
end
