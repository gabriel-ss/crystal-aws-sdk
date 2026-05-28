# Union-shape writer view: variant class names, wire tags and converters.
module AWS::Codegen::Render
  # Variant class names suffixed with `_` because they would shadow Crystal
  # built-ins. The wire tag comes from the Smithy name, so it is unaffected.
  RESERVED_VARIANT_CLASS_NAMES = Naming::BUILTIN_CLASS_NAMES

  class ShapeUnion
    getter renderer : Renderer
    # Tuple elements: (Crystal class name, rendered type, wire tag, converter,
    # Smithy member name, raw doc HTML, deprecated trait). Protocol-test
    # fixtures key the active variant by Smithy name, not by wire tag.
    getter module_name, shape_name : String, members : Array(Tuple(String, String, String, String?, String, String?, ::JSON::Any?))
    # Shape-level `@documentation` for the union itself.
    getter documentation : String?
    # Shape-level `smithy.api#deprecated`; nil when absent.
    getter deprecated : ::JSON::Any?
    # Shape catalog, so the union writer can tell struct from scalar variants
    # for restXml.
    getter shapes : Hash(String, ServiceAPI::Shape)
    # Per-variant XML tag (`@xmlName`, else the member name), keyed by class name.
    getter xml_tags : Hash(String, String)
    # Per-variant target shape ID, keyed by class name.
    getter targets : Hash(String, String)
    # Per-variant `@timestampFormat` for Timestamp variants (member trait, then
    # target shape trait); nil means the protocol default.
    getter timestamp_formats : Hash(String, String?)

    def initialize(@renderer : Renderer, shape_id : String)
      @module_name = @renderer.module_name
      @protocol = @renderer.protocol
      @shapes = @renderer.shapes
      shapes = @shapes
      @target = shapes[shape_id].as(ServiceAPI::Shape::ShapeUnion)
      @shape_name = @renderer.canonicalize_name shape_id
      @documentation = @target.traits.try(&.documentation)
      @deprecated = @target.traits.try(&.deprecated)
      @xml_tags = {} of String => String
      @targets = {} of String => String
      @timestamp_formats = {} of String => String?
      @members = @target.members.map do |member, target|
        # `@jsonName` applies to restJson1 only. The class name always comes
        # from the member name so it is stable across wire renames.
        wire_tag = (@protocol.rest_json1? ? target.traits.try(&.json_name) : nil) || member
        class_name = Naming.variant_class_name(member)
        # restXml tags use `@xmlName`, not `@jsonName`.
        @xml_tags[class_name] = target.traits.try(&.xml_name) || member
        @targets[class_name] = target.target
        if target.target == "smithy.api#Timestamp" || shapes[target.target]?.is_a?(ServiceAPI::Shape::Timestamp)
          member_fmt = target.traits.try(&.timestamp_format)
          shape_fmt = shapes[target.target]?.try(&.as?(ServiceAPI::Shape::Timestamp)).try(&.traits.try(&.timestamp_format))
          @timestamp_formats[class_name] = member_fmt || shape_fmt
        else
          @timestamp_formats[class_name] = nil
        end
        # `module_name:` makes union targets render as absolute paths: a bare
        # `OtherUnion::Type` would resolve against the variant class itself when
        # the two share a name. The Target overload of `render_converter`
        # honors a member-level `@timestampFormat`.
        {class_name, @renderer.render_type(target.target, module_name: @module_name), wire_tag, @renderer.render_converter(target, @module_name), member, target.traits.try(&.documentation), target.traits.try(&.deprecated)}
      end
    end
  end
end
