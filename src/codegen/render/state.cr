require "./io_rename"

# Per-service rendering context. Each service gets its own `Renderer`, which
# owns the rename maps `canonicalize_name` consults.
module AWS::Codegen::Render
  class Renderer
    # Every shape in the spec, including transitively referenced ones.
    getter shapes : Hash(String, ServiceAPI::Shape)

    # The primary service; multi-service bundles (protocol-test specs) resolve
    # to one via `Render.pick_primary_service`.
    getter service : ServiceAPI::Shape::Service

    # Shared by shape, union and protocol-test writers.
    getter? protocol_test_service : Bool

    # Fully-qualified Smithy ID of `service`.
    getter selected_service_id : String

    # Smithy service `rename` map: shape ID → service-local alias.
    getter service_rename : Hash(String, String)

    # Operation input/output shape ID → class name with the I/O suffix
    # normalized to `Request` / `Response`.
    getter operation_io_renames : Hash(String, String)

    # Canonicalized service module name (e.g. `"STS"`, `"DynamoDB"`).
    getter module_name : String

    # Wire protocol (`aws_query`, `rest_json1`, ...).
    getter protocol : ServiceAPI::Shape::Service::Protocol

    def initialize(@shapes : Hash(String, ServiceAPI::Shape))
      entry = Render.pick_primary_service(@shapes).not_nil!
      @selected_service_id = entry.first
      @service = entry.last.as(ServiceAPI::Shape::Service)
      @protocol_test_service = Render.protocol_test_service?(@service, @shapes)
      @service_rename = @service.rename
      @operation_targets = Render.operation_targets(@service, @shapes)
      @operation_io_renames = Render.compute_operation_io_renames(@service, @shapes, @operation_targets)
      @module_name = Naming.service_module_name @service.traits.service.sdk_id
      @protocol = @service.traits.protocol
    end

    # Enum shape IDs bound as an operation's `@httpChecksum requestAlgorithmMember`.
    # Only these enums hide the constants the SDK cannot compute (XXHASH);
    # output-only algorithm enums keep every constant.
    getter request_checksum_algorithm_enum_ids : Set(String) do
      ids = Set(String).new
      @shapes.each do |_, shape|
        next unless shape.is_a?(ServiceAPI::Shape::Operation)
        member_name = shape.traits.try(&.http_checksum).try(&.request_algorithm_member)
        next if member_name.nil?
        input = @shapes[shape.input.target]?
        next unless input.is_a?(ServiceAPI::Shape::Structure)
        input.members.each do |name, target|
          if name == member_name
            ids << target.target
            break
          end
        end
      end
      ids
    end
  end

  # Maps the input/output shape IDs of every operation reachable from `service`
  # (including resource-nested ones) to names with the suffix normalized:
  # Input|Request → Request, Output|Response|Result → Response. Shapes without
  # such a suffix are left out, as is a shape that would get two different names.
  def self.compute_operation_io_renames(
    service : ServiceAPI::Shape::Service,
    shapes : Hash(String, ServiceAPI::Shape),
    targets = operation_targets(service, shapes),
  ) : Hash(String, String)
    out = {} of String => String
    conflicts = Set(String).new

    targets.each do |op_target|
      op = shapes[op_target.target]?
      next unless op.is_a?(ServiceAPI::Shape::Operation)
      {op.input => "Request", op.output => "Response"}.each do |io_target, canonical|
        next if io_target.target == "smithy.api#Unit"
        original_name = io_target.target.split('#').last
        new_name = rewrite_io_suffix(original_name, canonical)
        next if new_name.nil?
        if (existing = out[io_target.target]?) && existing != new_name
          conflicts << io_target.target
        else
          out[io_target.target] = new_name
        end
      end
    end

    conflicts.each { |id| out.delete(id) }
    out
  end
end
