# Service-shape walkers: primary-service selection, protocol-test detection,
# and the per-service operation and reachability sets on `Renderer`.
module AWS::Codegen::Render
  class Module
    getter module_version, module_name, module_file

    def initialize(service : ServiceAPI::Shape::Service)
      @module_version = service.version
      @module_name = Naming.service_module_name service.traits.service.sdk_id
      @module_file = Naming.service_file_name @module_name
    end
  end

  # True when some operation carries `@httpRequestTests` / `@httpResponseTests`.
  # Protocol-test bundles vendor example services (Glacier, MachineLearning)
  # next to the service under test; only the latter has test fixtures.
  def self.protocol_test_service?(service : ServiceAPI::Shape::Service, shapes : Hash(String, ServiceAPI::Shape)) : Bool
    service.operations.any? do |op_target|
      op = shapes[op_target.target]?.as?(ServiceAPI::Shape::Operation)
      next false if op.nil?
      traits = op.traits
      next false if traits.nil?
      !traits.http_request_tests.empty? || !traits.http_response_tests.empty?
    end
  end

  # The `{id, Service}` entry to render: the protocol-test service if any,
  # else the first service.
  def self.pick_primary_service(shapes : Hash(String, ServiceAPI::Shape))
    services = shapes.select { |_, value| value.is_a? ServiceAPI::Shape::Service }
    primary = services.find do |_key, value|
      protocol_test_service?(value.as(ServiceAPI::Shape::Service), shapes)
    end
    primary || services.first?
  end

  # https://smithy.io/2.0/spec/service-types.html#resource
  # Appends every operation bound to the resource tree. `visited` guards
  # against cyclic `resources` references.
  def self.collect_resource_operations(
    resource_ref : ServiceAPI::Target,
    shapes : Hash(String, ServiceAPI::Shape),
    targets : Array(ServiceAPI::Target),
    visited : Set(String),
  ) : Nil
    return unless visited.add?(resource_ref.target)
    resource = shapes[resource_ref.target]?
    return unless resource.is_a?(ServiceAPI::Shape::Resource)
    {% for slot in %w[create read update delete put list] %}
      if op = resource.{{ slot.id }}
        targets << op
      end
    {% end %}
    targets.concat(resource.operations)
    targets.concat(resource.collection_operations)
    resource.resources.each { |sub_resource| collect_resource_operations(sub_resource, shapes, targets, visited) }
  end

  # Keep the model order, including resource lifecycle and collection operations.
  def self.operation_targets(service : ServiceAPI::Shape::Service, shapes : Hash(String, ServiceAPI::Shape)) : Array(ServiceAPI::Target)
    targets = service.operations.dup
    visited = Set(String).new
    service.resources.each { |resource| collect_resource_operations(resource, shapes, targets, visited) }
    targets
  end

  class Renderer
    @operation_targets : Array(ServiceAPI::Target)

    # Shape selection and I/O renaming use raw model targets. Building the
    # operation views here would depend on the very names we're computing.
    private def each_operation_shape(service = @service, &) : Nil
      targets = service.same?(@service) ? @operation_targets : Render.operation_targets(service, @shapes)
      targets.each do |target|
        shape = @shapes[target.target]?
        yield shape if shape.is_a?(ServiceAPI::Shape::Operation)
      end
    end

    getter operations : Hash(String, Operation) do
      # Legacy error codes apply only to awsQuery and awsQueryCompatible.
      aws_query_compat = @protocol.aws_query? || @service.traits.aws_query_compatible?
      @operation_targets.to_h do |target|
        {canonicalize_name(target.target), Operation.new(self, target, aws_query_compat)}
      end
    end

    # Only direct inputs suppress serialization of top-level defaults.
    getter direct_input_shapes : Set(String) do
      direct = Set(String).new
      each_operation_shape do |op|
        direct << op.input.target unless op.input.target == "smithy.api#Unit"
      end
      direct
    end

    # Reachable inputs need request serializers.
    getter input_reachable_shapes : Set(String) do
      visited = Set(String).new
      direct_input_shapes.each { |id| walk_shapes(id, visited) }
      visited
    end

    private def walk_shapes(shape_id : String, visited : Set(String)) : Nil
      return unless visited.add?(shape_id)
      shape = @shapes[shape_id]?
      return if shape.nil?
      case shape
      when ServiceAPI::Shape::Structure
        Render.flatten_mixins(shape, @shapes, flatten_mixins_cache).each_value do |target|
          walk_shapes(target.target, visited)
        end
      when ServiceAPI::Shape::List
        walk_shapes(shape.member.target, visited)
      when ServiceAPI::Shape::Map
        walk_shapes(shape.key.target, visited)
        walk_shapes(shape.value.target, visited)
      when ServiceAPI::Shape::ShapeUnion
        shape.members.each_value { |target| walk_shapes(target.target, visited) }
      end
    end

    # Whether `shape_id` (a structure, union or enum) is generated:
    # every shape a service in the spec reaches through its operations
    # (inputs, outputs, errors), its resources' operations and its own
    # errors. A published model can carry shapes no service uses —
    # HealthLake's ships another namespace's `TagResourceRequest`,
    # which would collide with its own on the generated name.
    # Protocol-test bundles generate everything: their tests use
    # shapes no operation reaches.
    def generates?(shape_id : String) : Bool
      protocol_test_service? || service_reached_shapes.includes?(shape_id)
    end

    private getter service_reached_shapes : Set(String) do
      reached = Set(String).new
      @shapes.each_value do |shape|
        next unless shape.is_a?(ServiceAPI::Shape::Service)
        each_operation_shape(shape) do |op|
          walk_shapes(op.input.target, reached)
          walk_shapes(op.output.target, reached)
          op.errors.try &.each { |error| walk_shapes(error.target, reached) }
        end
        shape.errors.each { |error| walk_shapes(error.target, reached) }
      end
      reached
    end

    # Shape IDs reachable from some operation output or modeled error. Shapes
    # outside it get no response deserializers (`from_xml`). Errors are
    # included because error dispatch calls each error class's `from_xml`.
    getter output_reachable_shapes : Set(String) do
      visited = Set(String).new
      each_operation_shape do |op|
        walk_shapes(op.output.target, visited) unless op.output.target == "smithy.api#Unit"
        op.errors.try &.each { |error| walk_shapes(error.target, visited) }
      end
      visited
    end

    # S3 GetBucketLocation reads a single member directly from the root.
    getter unwrapped_xml_output_targets : Set(String) do
      output_targets { |op| op.traits.try(&.s3_unwrapped_xml_output?) }
    end

    # Only these outputs get a checksum_validated_algorithm getter.
    getter response_checksum_output_targets : Set(String) do
      output_targets { |op| op.traits.try(&.http_checksum).try(&.response_algorithms).try(&.present?) }
    end

    private def output_targets(&) : Set(String)
      result = Set(String).new
      each_operation_shape do |op|
        output = op.output.target
        result << output if output != "smithy.api#Unit" && yield op
      end
      result
    end

    # `Render.flatten_mixins` cache; the same shape is flattened from several
    # call sites.
    getter flatten_mixins_cache : Hash(UInt64, Hash(String, ServiceAPI::Target)) do
      {} of UInt64 => Hash(String, ServiceAPI::Target)
    end
  end
end
