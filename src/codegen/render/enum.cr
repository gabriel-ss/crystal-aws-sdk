# Enum-shape writer view: Crystal member names, wire values and per-member docs.
module AWS::Codegen::Render
  # Checksum-algorithm wire values that `AWS::Core::ChecksumAlgorithm.compute`
  # can't produce. Request-algorithm enums omit their named constants; a raw
  # string with one of these values is rejected by the checksum middleware.
  UNSUPPORTED_CHECKSUM_ALGORITHM_VALUES = {"XXHASH64", "XXHASH3", "XXHASH128"}

  class Enum
    getter renderer : Renderer
    # Tuple elements: (Crystal member name, wire enumValue, raw doc HTML,
    # raw `smithy.api#deprecated` trait body).
    getter module_name, shape_name : String, members : Array(Tuple(String, String, String?, ::JSON::Any?))
    # Shape-level `@documentation` for the enum itself.
    getter documentation : String?
    # Shape-level `smithy.api#deprecated`; nil when absent.
    getter deprecated : ::JSON::Any?

    def initialize(@renderer : Renderer, shape_id : String)
      @module_name = @renderer.module_name
      @target = @renderer.shapes[shape_id].as(ServiceAPI::Shape::Enum)
      @shape_name = @renderer.canonicalize_name shape_id
      @documentation = @target.traits.try(&.documentation)
      @deprecated = @target.traits.try(&.deprecated)
      # Only enums bound as an operation's `@httpChecksum requestAlgorithmMember`
      # drop unsupported algorithms; output enums and server-side selectors (S3Control
      # `ComputeObjectChecksumAlgorithm`) list every value.
      filter_unsupported_checksums = @renderer.request_checksum_algorithm_enum_ids.includes?(shape_id)
      # `Naming.enum_member_name` normalizes both AWS conventions (SCREAMING_SNAKE
      # and PascalCase) the way smithy-go / smithy-rs do: `STANDARD_IA` →
      # `StandardIa`, `TCP_UDP` → `TcpUdp`, `VisibilityTimeout` unchanged. Distinct
      # identifiers can still normalize to the same constant, hence the collision check.
      crystal_names = Hash(String, String).new
      @members = @target.members.compact_map do |member, target|
        traits = target.traits || raise "enum member #{member.inspect} on #{shape_id} has no traits — Smithy spec requires `enumValue` on every enum member"
        enum_value = traits.enum_value || raise "enum member #{member.inspect} on #{shape_id} has no `enumValue` trait"
        next if filter_unsupported_checksums && UNSUPPORTED_CHECKSUM_ALGORITHM_VALUES.includes?(enum_value)

        # Shared with the enum-default emitter so both pick the same constant.
        crystal_name = Naming.enum_member_name(member)
        if (existing = crystal_names[crystal_name]?) && existing != member
          # A duplicate constant would fail to compile; fail codegen instead.
          raise "enum casing collision on #{shape_id}: both #{existing.inspect} and #{member.inspect} map to Crystal identifier #{crystal_name.inspect} — Smithy spec change requires disambiguation in codegen"
        end
        crystal_names[crystal_name] = member
        {crystal_name, enum_value, traits.documentation, traits.deprecated}
      end
    end
  end
end
