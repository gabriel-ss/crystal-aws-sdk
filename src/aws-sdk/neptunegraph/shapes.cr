require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::NeptuneGraph
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the problem.
    member message : ::String, "message"

    define_shape_methods
  end

  # Raised in case of an authentication or authorization failure.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::BlankNodeHandling, BlankNodeHandling,
    {ConvertToIri, "convertToIri", ""},
  )

  class CancelExportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the export task.
    member task_identifier : ::String, "taskIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "taskIdentifier"}

    define_shape_methods
  end

  class CancelExportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source graph identifier of the cancelled export task.
    member graph_id : ::String, "graphId", required: true

    # **Required.**
    # The ARN of the IAM role that will allow the exporting of data to the
    # destination.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The unique identifier of the export task.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The current status of the export task. The status is `CANCELLING` when
    # the export task is cancelled.
    member status : (AWS::NeptuneGraph::ExportTaskStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::ExportTaskStatus, required: true

    # **Required.**
    # The format of the cancelled export task.
    member format : (AWS::NeptuneGraph::ExportFormat | ::String), "format", converter: AWS::NeptuneGraph::Converters::ExportFormat, required: true

    # **Required.**
    # The Amazon S3 URI of the cancelled export task where data will be
    # exported to.
    member destination : ::String, "destination", required: true

    # **Required.**
    # The KMS key identifier of the cancelled export task.
    member kms_key_identifier : ::String, "kmsKeyIdentifier", required: true

    # The parquet type of the cancelled export task.
    member parquet_type : (AWS::NeptuneGraph::ParquetType | ::String), "parquetType", converter: AWS::NeptuneGraph::Converters::ParquetType

    # The reason that the export task has this status value.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  class CancelImportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the import task.
    member task_identifier : ::String, "taskIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "taskIdentifier"}

    define_shape_methods
  end

  class CancelImportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the import task.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # A URL identifying to the location of the data to be imported. This can
    # be an Amazon S3 path, or can point to a Neptune database endpoint or
    # snapshot.
    member source : ::String, "source", required: true

    # **Required.**
    # The ARN of the IAM role that will allow access to the data that is to
    # be imported.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # Current status of the task. Status is CANCELLING when the import task
    # is cancelled.
    member status : (AWS::NeptuneGraph::ImportTaskStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::ImportTaskStatus, required: true

    # The unique identifier of the Neptune Analytics graph.
    member graph_id : ::String, "graphId"

    # Specifies the format of S3 data to be imported. Valid values are
    # `CSV`, which identifies the [Gremlin CSV
    # format](https://docs.aws.amazon.com/neptune/latest/userguide/bulk-load-tutorial-format-gremlin.html)
    # or `OPENCYPHER`, which identifies the [openCypher load
    # format](https://docs.aws.amazon.com/neptune/latest/userguide/bulk-load-tutorial-format-opencypher.html).
    member format : (AWS::NeptuneGraph::Format | ::String), "format", converter: AWS::NeptuneGraph::Converters::Format

    # The parquet type of the cancelled import task.
    member parquet_type : (AWS::NeptuneGraph::ParquetType | ::String), "parquetType", converter: AWS::NeptuneGraph::Converters::ParquetType

    define_shape_methods
  end

  class CancelQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Neptune Analytics graph.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, required: true, host_label: true, http: {location: :header, wire: "graphIdentifier"}

    # **Required.**
    # The unique identifier of the query to cancel.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    define_shape_methods
  end

  # The compute configuration of a graph. A graph is either a provisioned
  # graph or a graph session.
  module ComputeConfiguration
    module Readers
      define_variant_readers(
        {as_provisioned_graph, Variants::ProvisionedGraph, AWS::NeptuneGraph::ProvisionedGraphConfiguration},
        {as_graph_session, Variants::GraphSession, AWS::NeptuneGraph::GraphSessionConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for a provisioned graph. A provisioned graph uses
      # dedicated compute that is always available. Use provisioned graphs for
      # workloads that require higher memory or predictable latency.
      class ProvisionedGraph
        getter value : AWS::NeptuneGraph::ProvisionedGraphConfiguration

        def initialize(@value : AWS::NeptuneGraph::ProvisionedGraphConfiguration)
        end

        include Readers
        override_variant_reader(as_provisioned_graph, AWS::NeptuneGraph::ProvisionedGraphConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::NeptuneGraph::ProvisionedGraphConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for a graph session. A graph session uses ephemeral
      # compute that is bootstrapped when a query is sent to the graph. The
      # compute is automatically stopped after a few minutes with no traffic;
      # the next query bootstraps the compute again. Queries that bootstrap
      # the compute are subject to cold start latency.
      class GraphSession
        getter value : AWS::NeptuneGraph::GraphSessionConfiguration

        def initialize(@value : AWS::NeptuneGraph::GraphSessionConfiguration)
        end

        include Readers
        override_variant_reader(as_graph_session, AWS::NeptuneGraph::GraphSessionConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::NeptuneGraph::GraphSessionConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ProvisionedGraph | Variants::GraphSession | Unknown

    define_variant_factories(
      {provisioned_graph, ProvisionedGraph, AWS::NeptuneGraph::ProvisionedGraphConfiguration},
      {graph_session, GraphSession, AWS::NeptuneGraph::GraphSessionConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "provisionedGraph" then Variants::ProvisionedGraph.new(pull)
                 when "graphSession"     then Variants::GraphSession.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ComputeConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ComputeConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::ProvisionedGraph then "provisionedGraph"
              in Variants::GraphSession     then "graphSession"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("NeptuneGraph::ComputeConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::NeptuneGraph::ComputeConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::NeptuneGraph::ComputeConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::NeptuneGraph::ComputeConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::NeptuneGraph::ComputeConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the problem.
    member message : ::String, "message"

    # The reason for the conflict exception.
    member reason : (AWS::NeptuneGraph::ConflictExceptionReason | ::String), "reason", converter: AWS::NeptuneGraph::Converters::ConflictExceptionReason

    define_shape_methods
  end

  # Raised when a conflict is encountered.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::ConflictExceptionReason, ConflictExceptionReason,
    {ConcurrentModification, "CONCURRENT_MODIFICATION", ""},
  )

  class CreateGraphRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the new Neptune Analytics graph to be created.
    #
    # The name must contain from 1 to 63 letters, numbers, or hyphens, and
    # its first character must be a letter. It cannot end with a hyphen or
    # contain two consecutive hyphens. Only lowercase letters are allowed.
    member graph_name : ::String, "graphName", required: true

    # Adds metadata tags to the new graph. These tags can also be used with
    # cost allocation reporting, or used in a Condition statement in an IAM
    # policy.
    member tags : ::Hash(::String, ::String), "tags"

    # Specifies whether or not the graph can be reachable over the internet.
    # All access to graphs is IAM authenticated. (`true` to enable, or
    # `false` to disable.
    member public_connectivity : ::Bool, "publicConnectivity"

    # Specifies a KMS key to use to encrypt data in the new graph.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # Specifies the number of dimensions for vector embeddings that will be
    # loaded into the graph. The value is specified as `dimension=`value.
    # Max = 65,535
    member vector_search_configuration : AWS::NeptuneGraph::VectorSearchConfiguration, "vectorSearchConfiguration"

    # The number of replicas in other AZs. Min =0, Max = 2, Default = 1.
    #
    # **Important:**
    #
    # Additional charges equivalent to the m-NCUs selected for the graph
    # apply for each replica.
    member replica_count : ::Int32, "replicaCount"

    # Indicates whether or not to enable deletion protection on the graph.
    # The graph can’t be deleted when deletion protection is enabled.
    # (`true` or `false`).
    member deletion_protection : ::Bool, "deletionProtection"

    # **Deprecated since 2026-11-25.** ProvisionedMemory is deprecated. Use
    # ComputeConfiguration instead.
    #
    # The provisioned memory-optimized Neptune Capacity Units (m-NCUs) to
    # use for the graph. Min = 16
    #
    # **Note:**
    #
    # This field is deprecated. We recommend using `computeConfiguration`
    # instead.
    member provisioned_memory : ::Int32, "provisionedMemory"

    # The compute configuration for the new graph. Specify
    # `provisionedGraph` to create a provisioned graph with dedicated,
    # always-available compute, or `graphSession` to create a graph session
    # that uses ephemeral compute bootstrapped on demand when a query is
    # sent, and is subject to cold start latency.
    member compute_configuration : AWS::NeptuneGraph::ComputeConfiguration::Type, "computeConfiguration", converter: AWS::NeptuneGraph::ComputeConfiguration

    define_shape_methods
  end

  class CreateGraphResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the graph.
    member id : ::String, "id", required: true

    # **Required.**
    # The graph name. For example: `my-graph-1`.
    #
    # The name must contain from 1 to 63 letters, numbers, or hyphens, and
    # its first character must be a letter. It cannot end with a hyphen or
    # contain two consecutive hyphens. Only lowercase letters are allowed.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the graph.
    member arn : ::String, "arn", required: true

    # The current status of the graph.
    member status : (AWS::NeptuneGraph::GraphStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::GraphStatus

    # The reason the status was given.
    member status_reason : ::String, "statusReason"

    # The time when the graph was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter

    # **Deprecated since 2026-11-25.** ProvisionedMemory is deprecated.
    # Refer to ComputeConfiguration instead.
    #
    # The provisioned memory-optimized Neptune Capacity Units (m-NCUs) to
    # use for the graph.
    #
    # Min = 16
    #
    # **Note:**
    #
    # This field is deprecated. For backward compatibility, it returns
    # `memory` for a `provisionedGraph` and `minMemory` for a
    # `graphSession`. Use `computeConfiguration` instead.
    member provisioned_memory : ::Int32, "provisionedMemory"

    # The compute configuration of the graph: either a provisioned graph or
    # a graph session.
    member compute_configuration : AWS::NeptuneGraph::ComputeConfiguration::Type, "computeConfiguration", converter: AWS::NeptuneGraph::ComputeConfiguration

    # The graph endpoint.
    member endpoint : ::String, "endpoint"

    # Specifies whether or not the graph can be reachable over the internet.
    # All access to graphs is IAM authenticated.
    #
    # **Note:**
    #
    # If enabling public connectivity for the first time, there will be a
    # delay while it is enabled.
    member public_connectivity : ::Bool, "publicConnectivity"

    # The vector-search configuration for the graph, which specifies the
    # vector dimension to use in the vector index, if any.
    member vector_search_configuration : AWS::NeptuneGraph::VectorSearchConfiguration, "vectorSearchConfiguration"

    # The number of replicas in other AZs.
    #
    # Default: If not specified, the default value is 1.
    member replica_count : ::Int32, "replicaCount"

    # Specifies the KMS key used to encrypt data in the new graph.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # The ID of the source graph.
    member source_snapshot_id : ::String, "sourceSnapshotId"

    # A value that indicates whether the graph has deletion protection
    # enabled. The graph can't be deleted when deletion protection is
    # enabled.
    member deletion_protection : ::Bool, "deletionProtection"

    # The build number of the graph software.
    member build_number : ::String, "buildNumber"

    define_shape_methods
  end

  class CreateGraphSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Neptune Analytics graph.
    member graph_identifier : ::String, "graphIdentifier", required: true

    # **Required.**
    # The snapshot name. For example: `my-snapshot-1`.
    #
    # The name must contain from 1 to 63 letters, numbers, or hyphens, and
    # its first character must be a letter. It cannot end with a hyphen or
    # contain two consecutive hyphens. Only lowercase letters are allowed.
    member snapshot_name : ::String, "snapshotName", required: true

    # Adds metadata tags to the new graph. These tags can also be used with
    # cost allocation reporting, or used in a Condition statement in an IAM
    # policy.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateGraphSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the snapshot created.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the snapshot created.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the snapshot created.
    member arn : ::String, "arn", required: true

    # The Id of the Neptune Analytics graph from which the snapshot is
    # created.
    member source_graph_id : ::String, "sourceGraphId"

    # The snapshot creation time
    member snapshot_create_time : ::Time, "snapshotCreateTime", converter: AWS::JSON::EpochSecondsConverter

    # The current state of the snapshot.
    member status : (AWS::NeptuneGraph::SnapshotStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::SnapshotStatus

    # The ID of the KMS key used to encrypt and decrypt graph data.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    define_shape_methods
  end

  class CreateGraphUsingImportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the new Neptune Analytics graph to be created.
    #
    # The name must contain from 1 to 63 letters, numbers, or hyphens, and
    # its first character must be a letter. It cannot end with a hyphen or
    # contain two consecutive hyphens. Only lowercase letters are allowed.
    member graph_name : ::String, "graphName", required: true

    # Adds metadata tags to the new graph. These tags can also be used with
    # cost allocation reporting, or used in a Condition statement in an IAM
    # policy.
    member tags : ::Hash(::String, ::String), "tags"

    # Specifies whether or not the graph can be reachable over the internet.
    # All access to graphs is IAM authenticated. (`true` to enable, or
    # `false` to disable).
    member public_connectivity : ::Bool, "publicConnectivity"

    # Specifies a KMS key to use to encrypt data imported into the new
    # graph.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # Specifies the number of dimensions for vector embeddings that will be
    # loaded into the graph. The value is specified as `dimension=`value.
    # Max = 65,535
    member vector_search_configuration : AWS::NeptuneGraph::VectorSearchConfiguration, "vectorSearchConfiguration"

    # The number of replicas in other AZs to provision on the new graph
    # after import. Default = 1, Min = 0, Max = 2.
    #
    # **Important:**
    #
    # Additional charges equivalent to the m-NCUs selected for the graph
    # apply for each replica.
    member replica_count : ::Int32, "replicaCount"

    # Indicates whether or not to enable deletion protection on the graph.
    # The graph can’t be deleted when deletion protection is enabled.
    # (`true` or `false`).
    member deletion_protection : ::Bool, "deletionProtection"

    # Contains options for controlling the import process. For example, if
    # the `failOnError` key is set to `false`, the import skips problem data
    # and attempts to continue (whereas if set to `true`, the default, or if
    # omitted, the import operation halts immediately when an error is
    # encountered.
    member import_options : AWS::NeptuneGraph::ImportOptions::Type, "importOptions", converter: AWS::NeptuneGraph::ImportOptions

    # The maximum provisioned memory-optimized Neptune Capacity Units
    # (m-NCUs) to use for the graph. Default: 1024, or the approved upper
    # limit for your account.
    #
    # If both the minimum and maximum values are specified, the final
    # `provisioned-memory` will be chosen per the actual size of your
    # imported data. If neither value is specified, 128 m-NCUs are used.
    member max_provisioned_memory : ::Int32, "maxProvisionedMemory"

    # The minimum provisioned memory-optimized Neptune Capacity Units
    # (m-NCUs) to use for the graph. Default: 16
    member min_provisioned_memory : ::Int32, "minProvisionedMemory"

    # If set to `true`, the task halts when an import error is encountered.
    # If set to `false`, the task skips the data that caused the error and
    # continues if possible.
    member fail_on_error : ::Bool, "failOnError"

    # **Required.**
    # A URL identifying to the location of the data to be imported. This can
    # be an Amazon S3 path, or can point to a Neptune database endpoint or
    # snapshot.
    member source : ::String, "source", required: true

    # Specifies the format of S3 data to be imported. Valid values are
    # `CSV`, which identifies the [Gremlin CSV
    # format](https://docs.aws.amazon.com/neptune/latest/userguide/bulk-load-tutorial-format-gremlin.html),
    # `OPEN_CYPHER`, which identifies the [openCypher load
    # format](https://docs.aws.amazon.com/neptune/latest/userguide/bulk-load-tutorial-format-opencypher.html),
    # or `ntriples`, which identifies the [RDF
    # n-triples](https://docs.aws.amazon.com/neptune-analytics/latest/userguide/using-rdf-data.html)
    # format.
    member format : (AWS::NeptuneGraph::Format | ::String), "format", converter: AWS::NeptuneGraph::Converters::Format

    # The parquet type of the import task.
    member parquet_type : (AWS::NeptuneGraph::ParquetType | ::String), "parquetType", converter: AWS::NeptuneGraph::Converters::ParquetType

    # The method to handle blank nodes in the dataset. Currently, only
    # `convertToIri` is supported, meaning blank nodes are converted to
    # unique IRIs at load time. Must be provided when format is `ntriples`.
    # For more information, see [Handling RDF
    # values](https://docs.aws.amazon.com/neptune-analytics/latest/userguide/using-rdf-data.html#rdf-handling).
    member blank_node_handling : (AWS::NeptuneGraph::BlankNodeHandling | ::String), "blankNodeHandling", converter: AWS::NeptuneGraph::Converters::BlankNodeHandling

    # **Required.**
    # The ARN of the IAM role that will allow access to the data that is to
    # be imported.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  class CreateGraphUsingImportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the import task.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # A URL identifying to the location of the data to be imported. This can
    # be an Amazon S3 path, or can point to a Neptune database endpoint or
    # snapshot.
    member source : ::String, "source", required: true

    # **Required.**
    # The ARN of the IAM role that will allow access to the data that is to
    # be imported.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The status of the import task.
    member status : (AWS::NeptuneGraph::ImportTaskStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::ImportTaskStatus, required: true

    # The unique identifier of the Neptune Analytics graph.
    member graph_id : ::String, "graphId"

    # Specifies the format of S3 data to be imported. Valid values are
    # `CSV`, which identifies the [Gremlin CSV
    # format](https://docs.aws.amazon.com/neptune/latest/userguide/bulk-load-tutorial-format-gremlin.html),
    # `OPENCYPHER`, which identifies the [openCypher load
    # format](https://docs.aws.amazon.com/neptune/latest/userguide/bulk-load-tutorial-format-opencypher.html),
    # or `ntriples`, which identifies the [RDF
    # n-triples](https://docs.aws.amazon.com/neptune-analytics/latest/userguide/using-rdf-data.html)
    # format.
    member format : (AWS::NeptuneGraph::Format | ::String), "format", converter: AWS::NeptuneGraph::Converters::Format

    # The parquet type of the import task.
    member parquet_type : (AWS::NeptuneGraph::ParquetType | ::String), "parquetType", converter: AWS::NeptuneGraph::Converters::ParquetType

    # Contains options for controlling the import process. For example, if
    # the `failOnError` key is set to `false`, the import skips problem data
    # and attempts to continue (whereas if set to `true`, the default, or if
    # omitted, the import operation halts immediately when an error is
    # encountered.
    member import_options : AWS::NeptuneGraph::ImportOptions::Type, "importOptions", converter: AWS::NeptuneGraph::ImportOptions

    define_shape_methods
  end

  class CreatePrivateGraphEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Neptune Analytics graph.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "graphIdentifier"}

    # The VPC in which the private graph endpoint needs to be created.
    member vpc_id : ::String, "vpcId"

    # Subnets in which private graph endpoint ENIs are created.
    member subnet_ids : ::Array(::String), "subnetIds"

    # Security groups to be attached to the private graph endpoint.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds"

    define_shape_methods
  end

  class CreatePrivateGraphEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # VPC in which the private graph endpoint is created.
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # Subnets in which the private graph endpoint ENIs are created.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # Status of the private graph endpoint.
    member status : (AWS::NeptuneGraph::PrivateGraphEndpointStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::PrivateGraphEndpointStatus, required: true

    # Endpoint ID of the private graph endpoint.
    member vpc_endpoint_id : ::String, "vpcEndpointId"

    define_shape_methods
  end

  class DeleteGraphRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Neptune Analytics graph.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "graphIdentifier"}

    # **Required.**
    # Determines whether a final graph snapshot is created before the graph
    # is deleted. If `true` is specified, no graph snapshot is created. If
    # `false` is specified, a graph snapshot is created before the graph is
    # deleted.
    member skip_snapshot : ::Bool, "skipSnapshot", ignore_serialize: true, required: true, http: {location: :query, wire: "skipSnapshot"}

    define_shape_methods
  end

  class DeleteGraphResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the graph.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the graph.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN associated with the graph.
    member arn : ::String, "arn", required: true

    # The status of the graph.
    member status : (AWS::NeptuneGraph::GraphStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::GraphStatus

    # The reason for the status of the graph.
    member status_reason : ::String, "statusReason"

    # The time at which the graph was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter

    # **Deprecated since 2026-11-25.** ProvisionedMemory is deprecated.
    # Refer to ComputeConfiguration instead.
    #
    # The number of memory-optimized Neptune Capacity Units (m-NCUs)
    # allocated to the graph.
    #
    # **Note:**
    #
    # This field is deprecated. For backward compatibility, it returns
    # `memory` for a `provisionedGraph` and `minMemory` for a
    # `graphSession`. Use `computeConfiguration` instead.
    member provisioned_memory : ::Int32, "provisionedMemory"

    # The compute configuration of the graph: either a provisioned graph or
    # a graph session.
    member compute_configuration : AWS::NeptuneGraph::ComputeConfiguration::Type, "computeConfiguration", converter: AWS::NeptuneGraph::ComputeConfiguration

    # The graph endpoint.
    member endpoint : ::String, "endpoint"

    # If `true`, the graph has a public endpoint, otherwise not.
    member public_connectivity : ::Bool, "publicConnectivity"

    # The vector-search configuration for the graph, which specifies the
    # vector dimension to use in the vector index, if any.
    member vector_search_configuration : AWS::NeptuneGraph::VectorSearchConfiguration, "vectorSearchConfiguration"

    # The number of replicas for the graph.
    member replica_count : ::Int32, "replicaCount"

    # The ID of the KMS key used to encrypt and decrypt graph data.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # The ID of the snapshot from which the graph was created, if the graph
    # was recovered from a snapshot.
    member source_snapshot_id : ::String, "sourceSnapshotId"

    # If `true`, deletion protection was enabled for the graph.
    member deletion_protection : ::Bool, "deletionProtection"

    # The build number associated with the graph.
    member build_number : ::String, "buildNumber"

    define_shape_methods
  end

  class DeleteGraphSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the graph snapshot to be deleted.
    member snapshot_identifier : ::String, "snapshotIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "snapshotIdentifier"}

    define_shape_methods
  end

  class DeleteGraphSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the graph snapshot.
    member id : ::String, "id", required: true

    # **Required.**
    # The snapshot name. For example: `my-snapshot-1`.
    #
    # The name must contain from 1 to 63 letters, numbers, or hyphens, and
    # its first character must be a letter. It cannot end with a hyphen or
    # contain two consecutive hyphens. Only lowercase letters are allowed.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the graph snapshot.
    member arn : ::String, "arn", required: true

    # The graph identifier for the graph from which the snapshot was
    # created.
    member source_graph_id : ::String, "sourceGraphId"

    # The time when the snapshot was created.
    member snapshot_create_time : ::Time, "snapshotCreateTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the graph snapshot.
    member status : (AWS::NeptuneGraph::SnapshotStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::SnapshotStatus

    # The ID of the KMS key used to encrypt and decrypt the snapshot.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    define_shape_methods
  end

  class DeletePrivateGraphEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Neptune Analytics graph.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "graphIdentifier"}

    # **Required.**
    # The ID of the VPC where the private endpoint is located.
    member vpc_id : ::String, "vpcId", ignore_serialize: true, required: true, http: {location: :label, wire: "vpcId"}

    define_shape_methods
  end

  class DeletePrivateGraphEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the VPC where the private endpoint was deleted.
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # The subnet IDs involved.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # The status of the delete operation.
    member status : (AWS::NeptuneGraph::PrivateGraphEndpointStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::PrivateGraphEndpointStatus, required: true

    # The ID of the VPC endpoint that was deleted.
    member vpc_endpoint_id : ::String, "vpcEndpointId"

    define_shape_methods
  end

  # Contains information about an edge in a Neptune Analytics graph.
  class EdgeStructure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of instances of the edge in the graph.
    member count : ::Int64, "count"

    # A list of the properties associated with the edge.
    member edge_properties : ::Array(::String), "edgeProperties"

    define_shape_methods
  end

  class ExecuteQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Neptune Analytics graph.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, required: true, host_label: true, http: {location: :header, wire: "graphIdentifier"}

    # **Required.**
    # The query string to be executed.
    member query_string : ::String, "query", required: true

    # **Required.**
    # The query language the query is written in. Currently only openCypher
    # is supported.
    member language : (AWS::NeptuneGraph::QueryLanguage | ::String), "language", converter: AWS::NeptuneGraph::Converters::QueryLanguage, required: true

    # The data parameters the query can use in JSON format. For example:
    # {"name": "john", "age": 20}. (optional)
    member parameters : ::Hash(::String, ::AWS::Document), "parameters"

    # Query plan cache is a feature that saves the query plan and reuses it
    # on successive executions of the same query. This reduces query
    # latency, and works for both `READ` and `UPDATE` queries. The plan
    # cache is an LRU cache with a 5 minute TTL and a capacity of 1000.
    member plan_cache : (AWS::NeptuneGraph::PlanCacheType | ::String), "planCache", converter: AWS::NeptuneGraph::Converters::PlanCacheType

    # The explain mode parameter returns a query explain instead of the
    # actual query results. A query explain can be used to gather insights
    # about the query execution such as planning decisions, time spent on
    # each operator, solutions flowing etc.
    member explain_mode : (AWS::NeptuneGraph::ExplainMode | ::String), "explain", converter: AWS::NeptuneGraph::Converters::ExplainMode

    # Specifies the query timeout duration, in milliseconds. (optional)
    member query_timeout_milliseconds : ::Int32, "queryTimeoutMilliseconds"

    define_shape_methods
  end

  class ExecuteQueryResponse
    include ::JSON::Serializable

    # **Required.**
    # The query results.
    @[::JSON::Field(key: "payload", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @payload : ::IO? = nil
    define_field_accessors(payload, ::IO)

    def initialize(
      @payload : ::IO? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.payload = ::IO::Memory.new(response.body.to_slice.dup)
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.payload = __body_io
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::ExplainMode, ExplainMode,
    {Static, "STATIC", ""},
    {Details, "DETAILS", ""},
  )

  # This is the top-level field for specifying vertex or edge filters. If
  # the ExportFilter is not provided, then all properties for all labels
  # will be exported. If the ExportFilter is provided but is an empty
  # object, then no data will be exported.
  class ExportFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Used to specify filters on a per-label basis for vertices. This allows
    # you to control which vertex labels and properties are included in the
    # export.
    member vertex_filter : ::Hash(::String, AWS::NeptuneGraph::ExportFilterElement), "vertexFilter"

    # Used to specify filters on a per-label basis for edges. This allows
    # you to control which edge labels and properties are included in the
    # export.
    member edge_filter : ::Hash(::String, AWS::NeptuneGraph::ExportFilterElement), "edgeFilter"

    define_shape_methods
  end

  # Specifies which properties of that label should be included in the
  # export.
  class ExportFilterElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Each property is defined by a key-value pair, where the key is the
    # desired output property name (e.g. "name"), and the value is an
    # object.
    member properties : ::Hash(::String, AWS::NeptuneGraph::ExportFilterPropertyAttributes), "properties"

    define_shape_methods
  end

  # A structure representing a property's attributes. It is a map object of
  # outputType, sourcePropertyName and multiValueHandling.
  class ExportFilterPropertyAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the data type to use for the property in the exported data
    # (e.g. "String", "Int", "Float"). If a type is not provided, the export
    # process will determine the type. If a given property is present as
    # multiple types (e.g. one vertex has "height" stored as a double, and
    # another edge has it stored as a string), the type will be of Any type,
    # otherwise, it will be the type of the property as present in vertices.
    member output_type : ::String, "outputType"

    # The name of the property as it exists in the original graph data. If
    # not provided, it is assumed that the key matches the desired
    # sourcePropertyName.
    member source_property_name : ::String, "sourcePropertyName"

    # Specifies how to handle properties that have multiple values. Can be
    # either `TO_LIST` to export all values as a list, or `PICK_FIRST` to
    # export the first value encountered. If not specified, the default
    # value is `PICK_FIRST`.
    member multi_value_handling : (AWS::NeptuneGraph::MultiValueHandlingType | ::String), "multiValueHandling", default: AWS::NeptuneGraph::MultiValueHandlingType::PickFirst, converter: AWS::NeptuneGraph::Converters::MultiValueHandlingType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::ExportFormat, ExportFormat,
    {Parquet, "PARQUET", ""},
    {Csv, "CSV", ""},
  )

  # Contains details about the specified export task.
  class ExportTaskDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start time of the export task.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time elapsed, in seconds, since the start time of the export task.
    member time_elapsed_seconds : ::Int64, "timeElapsedSeconds", required: true

    # **Required.**
    # The number of progress percentage of the export task.
    member progress_percentage : ::Int32, "progressPercentage", required: true

    # The number of exported vertices.
    member num_vertices_written : ::Int64, "numVerticesWritten"

    # The number of exported edges.
    member num_edges_written : ::Int64, "numEdgesWritten"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::ExportTaskStatus, ExportTaskStatus,
    {Initializing, "INITIALIZING", ""},
    {Exporting, "EXPORTING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
    {Deleted, "DELETED", ""},
  )

  # Provides details about an export task.
  class ExportTaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source graph identifier of the export task.
    member graph_id : ::String, "graphId", required: true

    # **Required.**
    # The ARN of the IAM role that will allow the data to be exported to the
    # destination.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The unique identifier of the export task.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The current status of the export task.
    member status : (AWS::NeptuneGraph::ExportTaskStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::ExportTaskStatus, required: true

    # **Required.**
    # The format of the export task.
    member format : (AWS::NeptuneGraph::ExportFormat | ::String), "format", converter: AWS::NeptuneGraph::Converters::ExportFormat, required: true

    # **Required.**
    # The Amazon S3 URI of the export task where data will be exported to.
    member destination : ::String, "destination", required: true

    # **Required.**
    # The KMS key identifier of the export task.
    member kms_key_identifier : ::String, "kmsKeyIdentifier", required: true

    # The parquet type of the export task.
    member parquet_type : (AWS::NeptuneGraph::ParquetType | ::String), "parquetType", converter: AWS::NeptuneGraph::Converters::ParquetType

    # The reason that the export task has this status value.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::Format, Format,
    {Csv, "CSV", ""},
    {OpenCypher, "OPEN_CYPHER", ""},
    {Parquet, "PARQUET", ""},
    {Ntriples, "NTRIPLES", ""},
  )

  class GetExportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the export task.
    member task_identifier : ::String, "taskIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "taskIdentifier"}

    define_shape_methods
  end

  class GetExportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source graph identifier of the export task.
    member graph_id : ::String, "graphId", required: true

    # **Required.**
    # The ARN of the IAM role that will allow data to be exported to the
    # destination.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The unique identifier of the export task.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The current status of the export task.
    member status : (AWS::NeptuneGraph::ExportTaskStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::ExportTaskStatus, required: true

    # **Required.**
    # The format of the export task.
    member format : (AWS::NeptuneGraph::ExportFormat | ::String), "format", converter: AWS::NeptuneGraph::Converters::ExportFormat, required: true

    # **Required.**
    # The Amazon S3 URI of the export task where data will be exported.
    member destination : ::String, "destination", required: true

    # **Required.**
    # The KMS key identifier of the export task.
    member kms_key_identifier : ::String, "kmsKeyIdentifier", required: true

    # The parquet type of the export task.
    member parquet_type : (AWS::NeptuneGraph::ParquetType | ::String), "parquetType", converter: AWS::NeptuneGraph::Converters::ParquetType

    # The reason that the export task has this status value.
    member status_reason : ::String, "statusReason"

    # The details of the export task.
    member export_task_details : AWS::NeptuneGraph::ExportTaskDetails, "exportTaskDetails"

    # The export filter of the export task.
    member export_filter : AWS::NeptuneGraph::ExportFilter, "exportFilter"

    define_shape_methods
  end

  class GetGraphRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Neptune Analytics graph.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "graphIdentifier"}

    define_shape_methods
  end

  class GetGraphResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the graph.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the graph.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN associated with the graph.
    member arn : ::String, "arn", required: true

    # The status of the graph.
    member status : (AWS::NeptuneGraph::GraphStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::GraphStatus

    # The reason that the graph has this status.
    member status_reason : ::String, "statusReason"

    # The time at which the graph was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter

    # **Deprecated since 2026-11-25.** ProvisionedMemory is deprecated.
    # Refer to ComputeConfiguration instead.
    #
    # The number of memory-optimized Neptune Capacity Units (m-NCUs)
    # allocated to the graph.
    #
    # **Note:**
    #
    # This field is deprecated. For backward compatibility, it returns
    # `memory` for a `provisionedGraph` and `minMemory` for a
    # `graphSession`. Use `computeConfiguration` instead.
    member provisioned_memory : ::Int32, "provisionedMemory"

    # The compute configuration of the graph: either a provisioned graph or
    # a graph session.
    member compute_configuration : AWS::NeptuneGraph::ComputeConfiguration::Type, "computeConfiguration", converter: AWS::NeptuneGraph::ComputeConfiguration

    # The graph endpoint.
    member endpoint : ::String, "endpoint"

    # If `true`, the graph has a public endpoint, otherwise not.
    member public_connectivity : ::Bool, "publicConnectivity"

    # The vector-search configuration for the graph, which specifies the
    # vector dimension to use in the vector index, if any.
    member vector_search_configuration : AWS::NeptuneGraph::VectorSearchConfiguration, "vectorSearchConfiguration"

    # The number of replicas for the graph.
    member replica_count : ::Int32, "replicaCount"

    # The ID of the KMS key used to encrypt and decrypt graph data.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # The ID of the snapshot from which the graph was created, if it was
    # created from a snapshot.
    member source_snapshot_id : ::String, "sourceSnapshotId"

    # If `true`, deletion protection is enabled for the graph.
    member deletion_protection : ::Bool, "deletionProtection"

    # The build number of the graph.
    member build_number : ::String, "buildNumber"

    define_shape_methods
  end

  class GetGraphSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the snapshot to retrieve.
    member snapshot_identifier : ::String, "snapshotIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "snapshotIdentifier"}

    define_shape_methods
  end

  class GetGraphSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the graph snapshot.
    member id : ::String, "id", required: true

    # **Required.**
    # The snapshot name. For example: `my-snapshot-1`.
    #
    # The name must contain from 1 to 63 letters, numbers, or hyphens, and
    # its first character must be a letter. It cannot end with a hyphen or
    # contain two consecutive hyphens. Only lowercase letters are allowed.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the graph snapshot.
    member arn : ::String, "arn", required: true

    # The graph identifier for the graph for which a snapshot is to be
    # created.
    member source_graph_id : ::String, "sourceGraphId"

    # The time when the snapshot was created.
    member snapshot_create_time : ::Time, "snapshotCreateTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the graph snapshot.
    member status : (AWS::NeptuneGraph::SnapshotStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::SnapshotStatus

    # The ID of the KMS key used to encrypt and decrypt the snapshot.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    define_shape_methods
  end

  class GetGraphSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Neptune Analytics graph.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, required: true, host_label: true, http: {location: :header, wire: "graphIdentifier"}

    # The summary mode can take one of two values: `basic` (the default),
    # and `detailed`.
    member mode : (AWS::NeptuneGraph::GraphSummaryMode | ::String), "mode", converter: AWS::NeptuneGraph::Converters::GraphSummaryMode, ignore_serialize: true, http: {location: :query, wire: "mode"}

    define_shape_methods
  end

  class GetGraphSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Display the version of this tool.
    member version : ::String, "version"

    # The timestamp, in ISO 8601 format, of the time at which Neptune
    # Analytics last computed statistics.
    member last_statistics_computation_time : ::Time, "lastStatisticsComputationTime", converter: AWS::JSON::DateTimeStringConverter

    # The graph summary.
    member graph_summary : AWS::NeptuneGraph::GraphDataSummary, "graphSummary"

    define_shape_methods
  end

  class GetImportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the import task.
    member task_identifier : ::String, "taskIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "taskIdentifier"}

    define_shape_methods
  end

  class GetImportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the import task.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # A URL identifying to the location of the data to be imported. This can
    # be an Amazon S3 path, or can point to a Neptune database endpoint or
    # snapshot
    member source : ::String, "source", required: true

    # **Required.**
    # The ARN of the IAM role that will allow access to the data that is to
    # be imported.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The status of the import task:
    #
    # - **INITIALIZING** – The necessary resources needed to create the
    #   graph are being prepared.
    # - **ANALYZING_DATA** – The data is being analyzed to determine the
    #   optimal infrastructure configuration for the new graph.
    # - **RE_PROVISIONING** – The data did not fit into the provisioned
    #   graph, so it is being re-provisioned with more capacity.
    # - **IMPORTING** – The data is being loaded.
    # - **ERROR_ENCOUNTERED** – An error has been encountered while trying
    #   to create the graph and import the data.
    # - **ERROR_ENCOUNTERED_ROLLING_BACK** – Because of the error that was
    #   encountered, the graph is being rolled back and all its resources
    #   released.
    # - **SUCCEEDED** – Graph creation and data loading succeeded.
    # - **FAILED** – Graph creation or data loading failed. When the
    #   status is `FAILED`, you can use `get-graphs` to get more information
    #   about the state of the graph.
    # - **CANCELLING** – Because you cancelled the import task,
    #   cancellation is in progress.
    # - **CANCELLED** – You have successfully cancelled the import task.
    member status : (AWS::NeptuneGraph::ImportTaskStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::ImportTaskStatus, required: true

    # The unique identifier of the Neptune Analytics graph.
    member graph_id : ::String, "graphId"

    # Specifies the format of S3 data to be imported. Valid values are
    # `CSV`, which identifies the [Gremlin CSV
    # format](https://docs.aws.amazon.com/neptune/latest/userguide/bulk-load-tutorial-format-gremlin.html)
    # or `OPENCYPHER`, which identifies the [openCypher load
    # format](https://docs.aws.amazon.com/neptune/latest/userguide/bulk-load-tutorial-format-opencypher.html).
    member format : (AWS::NeptuneGraph::Format | ::String), "format", converter: AWS::NeptuneGraph::Converters::Format

    # The parquet type of the import task.
    member parquet_type : (AWS::NeptuneGraph::ParquetType | ::String), "parquetType", converter: AWS::NeptuneGraph::Converters::ParquetType

    # Contains options for controlling the import process. For example, if
    # the `failOnError` key is set to `false`, the import skips problem data
    # and attempts to continue (whereas if set to `true`, the default, or if
    # omitted, the import operation halts immediately when an error is
    # encountered.
    member import_options : AWS::NeptuneGraph::ImportOptions::Type, "importOptions", converter: AWS::NeptuneGraph::ImportOptions

    # Contains details about the specified import task.
    member import_task_details : AWS::NeptuneGraph::ImportTaskDetails, "importTaskDetails"

    # The number of the current attempts to execute the import task.
    member attempt_number : ::Int32, "attemptNumber"

    # The reason that the import task has this status value.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  class GetPrivateGraphEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Neptune Analytics graph.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "graphIdentifier"}

    # **Required.**
    # The ID of the VPC where the private endpoint is located.
    member vpc_id : ::String, "vpcId", ignore_serialize: true, required: true, http: {location: :label, wire: "vpcId"}

    define_shape_methods
  end

  class GetPrivateGraphEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the VPC where the private endpoint is located.
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # The subnet IDs involved.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # The current status of the private endpoint.
    member status : (AWS::NeptuneGraph::PrivateGraphEndpointStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::PrivateGraphEndpointStatus, required: true

    # The ID of the private endpoint.
    member vpc_endpoint_id : ::String, "vpcEndpointId"

    define_shape_methods
  end

  class GetQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Neptune Analytics graph.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, required: true, host_label: true, http: {location: :header, wire: "graphIdentifier"}

    # **Required.**
    # The ID of the query in question.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    define_shape_methods
  end

  class GetQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the query in question.
    member id : ::String, "id"

    # The query in question.
    member query_string : ::String, "queryString"

    # Indicates how long the query waited, in milliseconds.
    member waited : ::Int32, "waited"

    # The number of milliseconds the query has been running.
    member elapsed : ::Int32, "elapsed"

    # State of the query.
    member state : (AWS::NeptuneGraph::QueryState | ::String), "state", converter: AWS::NeptuneGraph::Converters::QueryState

    define_shape_methods
  end

  # Summary information about the graph.
  class GraphDataSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of nodes in the graph.
    member num_nodes : ::Int64, "numNodes"

    # The number of edges in the graph.
    member num_edges : ::Int64, "numEdges"

    # The number of distinct node labels in the graph.
    member num_node_labels : ::Int64, "numNodeLabels"

    # The number of unique edge labels in the graph.
    member num_edge_labels : ::Int64, "numEdgeLabels"

    # A list of distinct node labels in the graph.
    member node_labels : ::Array(::String), "nodeLabels"

    # A list of the edge labels in the graph.
    member edge_labels : ::Array(::String), "edgeLabels"

    # The number of distinct node properties in the graph.
    member num_node_properties : ::Int64, "numNodeProperties"

    # The number of edge properties in the graph.
    member num_edge_properties : ::Int64, "numEdgeProperties"

    # A list of the distinct node properties in the graph, along with the
    # count of nodes where each property is used.
    member node_properties : ::Array(::Hash(::String, ::Int64)), "nodeProperties"

    # A list of the distinct edge properties in the graph, along with the
    # count of edges where each property is used.
    member edge_properties : ::Array(::Hash(::String, ::Int64)), "edgeProperties"

    # The total number of usages of all node properties.
    member total_node_property_values : ::Int64, "totalNodePropertyValues"

    # The total number of usages of all edge properties.
    member total_edge_property_values : ::Int64, "totalEdgePropertyValues"

    # This field is only present when the requested mode is DETAILED. It
    # contains a list of node structures.
    member node_structures : ::Array(AWS::NeptuneGraph::NodeStructure), "nodeStructures"

    # This field is only present when the requested mode is DETAILED. It
    # contains a list of edge structures.
    member edge_structures : ::Array(AWS::NeptuneGraph::EdgeStructure), "edgeStructures"

    define_shape_methods
  end

  # The compute configuration for a graph session.
  class GraphSessionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The minimum Session Neptune Capacity Units (s-NCUs) available to the
    # graph session.
    #
    # A graph session can burst up to 2x the configured min memory. For
    # example, a `minMemory` of 4 can burst up to 8 s-NCUs, and a
    # `minMemory` of 8 can burst up to 16 s-NCUs.
    member min_memory : ::Int32, "minMemory"

    define_shape_methods
  end

  # Details about a graph snapshot.
  class GraphSnapshotSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the graph snapshot.
    member id : ::String, "id", required: true

    # **Required.**
    # The snapshot name. For example: `my-snapshot-1`.
    #
    # The name must contain from 1 to 63 letters, numbers, or hyphens, and
    # its first character must be a letter. It cannot end with a hyphen or
    # contain two consecutive hyphens. Only lowercase letters are allowed.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the graph snapshot.
    member arn : ::String, "arn", required: true

    # The graph identifier for the graph for which a snapshot is to be
    # created.
    member source_graph_id : ::String, "sourceGraphId"

    # The time when the snapshot was created.
    member snapshot_create_time : ::Time, "snapshotCreateTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the graph snapshot.
    member status : (AWS::NeptuneGraph::SnapshotStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::SnapshotStatus

    # The ID of the KMS key used to encrypt and decrypt the snapshot.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::GraphStatus, GraphStatus,
    {Creating, "CREATING", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Resetting, "RESETTING", ""},
    {Updating, "UPDATING", ""},
    {Snapshotting, "SNAPSHOTTING", ""},
    {Failed, "FAILED", ""},
    {Importing, "IMPORTING", ""},
    {Starting, "STARTING", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
  )

  # Summary details about a graph.
  class GraphSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the graph.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the graph.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN associated with the graph.
    member arn : ::String, "arn", required: true

    # The status of the graph.
    member status : (AWS::NeptuneGraph::GraphStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::GraphStatus

    # **Deprecated since 2026-11-25.** ProvisionedMemory is deprecated.
    # Refer to ComputeConfiguration instead.
    #
    # The number of memory-optimized Neptune Capacity Units (m-NCUs)
    # allocated to the graph.
    #
    # **Note:**
    #
    # This field is deprecated. For backward compatibility, it returns
    # `memory` for a `provisionedGraph` and `minMemory` for a
    # `graphSession`. Use `computeConfiguration` instead.
    member provisioned_memory : ::Int32, "provisionedMemory"

    # If `true`, the graph has a public endpoint, otherwise not.
    member public_connectivity : ::Bool, "publicConnectivity"

    # The graph endpoint.
    member endpoint : ::String, "endpoint"

    # The number of replicas for the graph.
    member replica_count : ::Int32, "replicaCount"

    # The ID of the KMS key used to encrypt and decrypt graph data.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # If `true`, deletion protection is enabled for the graph.
    member deletion_protection : ::Bool, "deletionProtection"

    # The compute configuration of the graph: either a provisioned graph or
    # a graph session.
    member compute_configuration : AWS::NeptuneGraph::ComputeConfiguration::Type, "computeConfiguration", converter: AWS::NeptuneGraph::ComputeConfiguration

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::GraphSummaryMode, GraphSummaryMode,
    {Basic, "BASIC", ""},
    {Detailed, "DETAILED", ""},
  )

  # Options for how to perform an import.
  module ImportOptions
    module Readers
      define_variant_readers(
        {as_neptune, Variants::Neptune, AWS::NeptuneGraph::NeptuneImportOptions},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Options for importing data from a Neptune database.
      class Neptune
        getter value : AWS::NeptuneGraph::NeptuneImportOptions

        def initialize(@value : AWS::NeptuneGraph::NeptuneImportOptions)
        end

        include Readers
        override_variant_reader(as_neptune, AWS::NeptuneGraph::NeptuneImportOptions)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::NeptuneGraph::NeptuneImportOptions.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Neptune | Unknown

    define_variant_factories(
      {neptune, Neptune, AWS::NeptuneGraph::NeptuneImportOptions},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "neptune" then Variants::Neptune.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ImportOptions",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ImportOptions",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Neptune then "neptune"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("NeptuneGraph::ImportOptions::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::NeptuneGraph::ImportOptions.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::NeptuneGraph::ImportOptions.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::NeptuneGraph::ImportOptions.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::NeptuneGraph::ImportOptions.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains details about an import task.
  class ImportTaskDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Status of the import task.
    member status : ::String, "status", required: true

    # **Required.**
    # Time at which the import task started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Seconds elapsed since the import task started.
    member time_elapsed_seconds : ::Int64, "timeElapsedSeconds", required: true

    # **Required.**
    # The percentage progress so far.
    member progress_percentage : ::Int32, "progressPercentage", required: true

    # **Required.**
    # The number of errors encountered so far.
    member error_count : ::Int32, "errorCount", required: true

    # **Required.**
    # The number of statements in the import task.
    member statement_count : ::Int64, "statementCount", required: true

    # **Required.**
    # The number of dictionary entries in the import task.
    member dictionary_entry_count : ::Int64, "dictionaryEntryCount", required: true

    # Details about the errors that have been encountered.
    member error_details : ::String, "errorDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::ImportTaskStatus, ImportTaskStatus,
    {Initializing, "INITIALIZING", ""},
    {Exporting, "EXPORTING", ""},
    {AnalyzingData, "ANALYZING_DATA", ""},
    {Importing, "IMPORTING", ""},
    {Reprovisioning, "REPROVISIONING", ""},
    {RollingBack, "ROLLING_BACK", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
    {Deleted, "DELETED", ""},
  )

  # Details about an import task.
  class ImportTaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the import task.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # A URL identifying to the location of the data to be imported. This can
    # be an Amazon S3 path, or can point to a Neptune database endpoint or
    # snapshot
    member source : ::String, "source", required: true

    # **Required.**
    # The ARN of the IAM role that will allow access to the data that is to
    # be imported.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # Status of the import task.
    member status : (AWS::NeptuneGraph::ImportTaskStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::ImportTaskStatus, required: true

    # The unique identifier of the Neptune Analytics graph.
    member graph_id : ::String, "graphId"

    # Specifies the format of S3 data to be imported. Valid values are
    # `CSV`, which identifies the [Gremlin CSV
    # format](https://docs.aws.amazon.com/neptune/latest/userguide/bulk-load-tutorial-format-gremlin.html)
    # or `OPENCYPHER`, which identies the [openCypher load
    # format](https://docs.aws.amazon.com/neptune/latest/userguide/bulk-load-tutorial-format-opencypher.html).
    member format : (AWS::NeptuneGraph::Format | ::String), "format", converter: AWS::NeptuneGraph::Converters::Format

    # The parquet type of the import task.
    member parquet_type : (AWS::NeptuneGraph::ParquetType | ::String), "parquetType", converter: AWS::NeptuneGraph::Converters::ParquetType

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the problem.
    member message : ::String, "message"

    define_shape_methods
  end

  # A failure occurred on the server.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListExportTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier of the Neptune Analytics graph.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, http: {location: :query, wire: "graphIdentifier"}

    # Pagination token used to paginate input.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of export tasks to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListExportTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested list of export tasks.
    member tasks : ::Array(AWS::NeptuneGraph::ExportTaskSummary), "tasks", required: true

    # Pagination token used to paginate output.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListGraphSnapshotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier of the Neptune Analytics graph.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, http: {location: :query, wire: "graphIdentifier"}

    # Pagination token used to paginate output.
    #
    # When this value is provided as input, the service returns results from
    # where the previous response left off. When this value is present in
    # output, it indicates that there are more results to retrieve.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The total number of records to return in the command's output.
    #
    # If the total number of records available is more than the value
    # specified, `nextToken` is provided in the command's output. To resume
    # pagination, provide the `nextToken` output value in the `nextToken`
    # argument of a subsequent command. Do not use the `nextToken` response
    # element directly outside of the Amazon CLI.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListGraphSnapshotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested list of snapshots.
    member graph_snapshots : ::Array(AWS::NeptuneGraph::GraphSnapshotSummary), "graphSnapshots", required: true

    # Pagination token used to paginate output.
    #
    # When this value is provided as input, the service returns results from
    # where the previous response left off. When this value is present in
    # output, it indicates that there are more results to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListGraphsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Pagination token used to paginate output.
    #
    # When this value is provided as input, the service returns results from
    # where the previous response left off. When this value is present in
    # output, it indicates that there are more results to retrieve.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The total number of records to return in the command's output.
    #
    # If the total number of records available is more than the value
    # specified, `nextToken` is provided in the command's output. To resume
    # pagination, provide the `nextToken` output value in the `nextToken`
    # argument of a subsequent command. Do not use the `nextToken` response
    # element directly outside of the Amazon CLI.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListGraphsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of the graphs.
    member graphs : ::Array(AWS::NeptuneGraph::GraphSummary), "graphs", required: true

    # Pagination token used to paginate output.
    #
    # When this value is provided as input, the service returns results from
    # where the previous response left off. When this value is present in
    # output, it indicates that there are more results to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImportTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier of the Neptune Analytics graph. When provided,
    # the service returns only import tasks associated with this graph. If
    # not specified, the service returns all import tasks.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, http: {location: :query, wire: "graphIdentifier"}

    # Pagination token used to paginate output.
    #
    # When this value is provided as input, the service returns results from
    # where the previous response left off. When this value is present in
    # output, it indicates that there are more results to retrieve.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The total number of records to return in the command's output.
    #
    # If the total number of records available is more than the value
    # specified, `nextToken` is provided in the command's output. To resume
    # pagination, provide the `nextToken` output value in the `nextToken`
    # argument of a subsequent command. Do not use the `nextToken` response
    # element directly outside of the Amazon CLI.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListImportTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested list of import tasks.
    member tasks : ::Array(AWS::NeptuneGraph::ImportTaskSummary), "tasks", required: true

    # Pagination token used to paginate output.
    #
    # When this value is provided as input, the service returns results from
    # where the previous response left off. When this value is present in
    # output, it indicates that there are more results to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPrivateGraphEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Neptune Analytics graph.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "graphIdentifier"}

    # Pagination token used to paginate output.
    #
    # When this value is provided as input, the service returns results from
    # where the previous response left off. When this value is present in
    # output, it indicates that there are more results to retrieve.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The total number of records to return in the command's output.
    #
    # If the total number of records available is more than the value
    # specified, `nextToken` is provided in the command's output. To resume
    # pagination, provide the `nextToken` output value in the `nextToken`
    # argument of a subsequent command. Do not use the `nextToken` response
    # element directly outside of the Amazon CLI.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListPrivateGraphEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of private endpoints for the specified Neptune Analytics graph.
    member private_graph_endpoints : ::Array(AWS::NeptuneGraph::PrivateGraphEndpointSummary), "privateGraphEndpoints", required: true

    # Pagination token used to paginate output.
    #
    # When this value is provided as input, the service returns results from
    # where the previous response left off. When this value is present in
    # output, it indicates that there are more results to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListQueriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Neptune Analytics graph.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, required: true, host_label: true, http: {location: :header, wire: "graphIdentifier"}

    # **Required.**
    # The maximum number of results to be fetched by the API.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, required: true, http: {location: :query, wire: "maxResults"}

    # Filtered list of queries based on state.
    member state : (AWS::NeptuneGraph::QueryStateInput | ::String), "state", converter: AWS::NeptuneGraph::Converters::QueryStateInput, ignore_serialize: true, http: {location: :query, wire: "state"}

    define_shape_methods
  end

  class ListQueriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of current openCypher queries.
    member queries : ::Array(AWS::NeptuneGraph::QuerySummary), "queries", required: true

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of metadata tags associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::MultiValueHandlingType, MultiValueHandlingType,
    {ToList, "TO_LIST", ""},
    {PickFirst, "PICK_FIRST", ""},
  )

  # Options for how to import Neptune data.
  class NeptuneImportOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The path to an S3 bucket from which to import data.
    member s3_export_path : ::String, "s3ExportPath", required: true

    # **Required.**
    # The KMS key to use to encrypt data in the S3 bucket where the graph
    # data is exported
    member s3_export_kms_key_id : ::String, "s3ExportKmsKeyId", required: true

    # Neptune Analytics supports label-less vertices and no labels are
    # assigned unless one is explicitly provided. Neptune assigns default
    # labels when none is explicitly provided. When importing the data into
    # Neptune Analytics, the default vertex labels can be omitted by setting
    # *preserveDefaultVertexLabels* to false. Note that if the vertex only
    # has default labels, and has no other properties or edges, then the
    # vertex will effectively not get imported into Neptune Analytics when
    # preserveDefaultVertexLabels is set to false.
    member preserve_default_vertex_labels : ::Bool, "preserveDefaultVertexLabels"

    # Neptune Analytics currently does not support user defined edge ids.
    # The edge ids are not imported by default. They are imported if
    # *preserveEdgeIds* is set to true, and ids are stored as properties on
    # the relationships with the property name *neptuneEdgeId*.
    member preserve_edge_ids : ::Bool, "preserveEdgeIds"

    define_shape_methods
  end

  # Information about a node.
  class NodeStructure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of instances of this node.
    member count : ::Int64, "count"

    # Properties associated with this node.
    member node_properties : ::Array(::String), "nodeProperties"

    # The outgoing edge labels associated with this node.
    member distinct_outgoing_edge_labels : ::Array(::String), "distinctOutgoingEdgeLabels"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::ParquetType, ParquetType,
    {Columnar, "COLUMNAR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::PlanCacheType, PlanCacheType,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {Auto, "AUTO", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::PrivateGraphEndpointStatus, PrivateGraphEndpointStatus,
    {Creating, "CREATING", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # Details about a private graph endpoint.
  class PrivateGraphEndpointSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the VPC in which the private graph endpoint is located.
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # The subnet IDs associated with the private graph endpoint.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # The status of the private graph endpoint.
    member status : (AWS::NeptuneGraph::PrivateGraphEndpointStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::PrivateGraphEndpointStatus, required: true

    # The ID of the VPC endpoint.
    member vpc_endpoint_id : ::String, "vpcEndpointId"

    define_shape_methods
  end

  # The compute configuration for a provisioned graph.
  class ProvisionedGraphConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The provisioned memory-optimized Neptune Capacity Units (m-NCUs) to
    # use for the graph.
    member memory : ::Int32, "memory", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::QueryLanguage, QueryLanguage,
    {OpenCypher, "OPEN_CYPHER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::QueryState, QueryState,
    {Running, "RUNNING", ""},
    {Waiting, "WAITING", ""},
    {Cancelling, "CANCELLING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::QueryStateInput, QueryStateInput,
    {All, "ALL", ""},
    {Running, "RUNNING", ""},
    {Waiting, "WAITING", ""},
    {Cancelling, "CANCELLING", ""},
  )

  # Details of the query listed.
  class QuerySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string representation of the id of the query.
    member id : ::String, "id"

    # The actual query text. The `queryString` may be truncated if the
    # actual query string is too long.
    member query_string : ::String, "queryString"

    # The amount of time, in milliseconds, the query has waited in the queue
    # before being picked up by a worker thread.
    member waited : ::Int32, "waited"

    # The running time of the query, in milliseconds.
    member elapsed : ::Int32, "elapsed"

    # State of the query.
    member state : (AWS::NeptuneGraph::QueryState | ::String), "state", converter: AWS::NeptuneGraph::Converters::QueryState

    define_shape_methods
  end

  class ResetGraphRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the graph to reset.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "graphIdentifier"}

    # **Required.**
    # Determines whether a final graph snapshot is created before the graph
    # data is deleted. If set to `true`, no graph snapshot is created. If
    # set to `false`, a graph snapshot is created before the data is
    # deleted.
    member skip_snapshot : ::Bool, "skipSnapshot", required: true

    define_shape_methods
  end

  class ResetGraphResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the graph.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the graph.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN associated with the graph.
    member arn : ::String, "arn", required: true

    # The status of the graph.
    member status : (AWS::NeptuneGraph::GraphStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::GraphStatus

    # The reason that the graph has this status.
    member status_reason : ::String, "statusReason"

    # The time at which the graph was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter

    # **Deprecated since 2026-11-25.** ProvisionedMemory is deprecated.
    # Refer to ComputeConfiguration instead.
    #
    # The number of memory-optimized Neptune Capacity Units (m-NCUs)
    # allocated to the graph.
    #
    # **Note:**
    #
    # This field is deprecated. For backward compatibility, it returns
    # `memory` for a `provisionedGraph` and `minMemory` for a
    # `graphSession`. Use `computeConfiguration` instead.
    member provisioned_memory : ::Int32, "provisionedMemory"

    # The compute configuration of the graph: either a provisioned graph or
    # a graph session.
    member compute_configuration : AWS::NeptuneGraph::ComputeConfiguration::Type, "computeConfiguration", converter: AWS::NeptuneGraph::ComputeConfiguration

    # The graph endpoint.
    member endpoint : ::String, "endpoint"

    # If `true`, the graph has a public endpoint, otherwise not.
    member public_connectivity : ::Bool, "publicConnectivity"

    # The vector-search configuration for the graph, which specifies the
    # vector dimension to use in the vector index, if any.
    member vector_search_configuration : AWS::NeptuneGraph::VectorSearchConfiguration, "vectorSearchConfiguration"

    # The number of replicas for the graph.
    member replica_count : ::Int32, "replicaCount"

    # The ID of the KMS key used to encrypt and decrypt graph data.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # The ID of the snapshot from which the graph was created, if any.
    member source_snapshot_id : ::String, "sourceSnapshotId"

    # If `true`, deletion protection is enabled for the graph.
    member deletion_protection : ::Bool, "deletionProtection"

    # The build number of the graph.
    member build_number : ::String, "buildNumber"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the problem.
    member message : ::String, "message"

    define_shape_methods
  end

  # A specified resource could not be located.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  class RestoreGraphFromSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the snapshot in question.
    member snapshot_identifier : ::String, "snapshotIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "snapshotIdentifier"}

    # **Required.**
    # A name for the new Neptune Analytics graph to be created from the
    # snapshot.
    #
    # The name must contain from 1 to 63 letters, numbers, or hyphens, and
    # its first character must be a letter. It cannot end with a hyphen or
    # contain two consecutive hyphens. Only lowercase letters are allowed.
    member graph_name : ::String, "graphName", required: true

    # **Deprecated since 2026-11-25.** ProvisionedMemory is deprecated. Use
    # ComputeConfiguration instead.
    #
    # The provisioned memory-optimized Neptune Capacity Units (m-NCUs) to
    # use for the graph.
    #
    # Min = 16
    #
    # **Note:**
    #
    # This field is deprecated. We recommend using `computeConfiguration`
    # instead.
    member provisioned_memory : ::Int32, "provisionedMemory"

    # The compute configuration for the restored graph. A snapshot can be
    # restored into either a provisioned graph or a graph session,
    # regardless of the compute type of the source graph. A snapshot taken
    # from a provisioned graph can be restored into a graph session as long
    # as the data in the snapshot fits within the graph session.
    member compute_configuration : AWS::NeptuneGraph::ComputeConfiguration::Type, "computeConfiguration", converter: AWS::NeptuneGraph::ComputeConfiguration

    # A value that indicates whether the graph has deletion protection
    # enabled. The graph can't be deleted when deletion protection is
    # enabled.
    member deletion_protection : ::Bool, "deletionProtection"

    # Adds metadata tags to the snapshot. These tags can also be used with
    # cost allocation reporting, or used in a Condition statement in an IAM
    # policy.
    member tags : ::Hash(::String, ::String), "tags"

    # The number of replicas in other AZs. Min =0, Max = 2, Default =1
    #
    # **Important:**
    #
    # Additional charges equivalent to the m-NCUs selected for the graph
    # apply for each replica.
    member replica_count : ::Int32, "replicaCount"

    # Specifies whether or not the graph can be reachable over the internet.
    # All access to graphs is IAM authenticated. (`true` to enable, or
    # `false` to disable).
    member public_connectivity : ::Bool, "publicConnectivity"

    define_shape_methods
  end

  class RestoreGraphFromSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the graph.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the graph.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN associated with the graph.
    member arn : ::String, "arn", required: true

    # The status of the graph.
    member status : (AWS::NeptuneGraph::GraphStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::GraphStatus

    # The reason that the graph has this status.
    member status_reason : ::String, "statusReason"

    # The time at which the graph was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter

    # **Deprecated since 2026-11-25.** ProvisionedMemory is deprecated.
    # Refer to ComputeConfiguration instead.
    #
    # The number of memory-optimized Neptune Capacity Units (m-NCUs)
    # allocated to the graph.
    #
    # **Note:**
    #
    # This field is deprecated. For backward compatibility, it returns
    # `memory` for a `provisionedGraph` and `minMemory` for a
    # `graphSession`. Use `computeConfiguration` instead.
    member provisioned_memory : ::Int32, "provisionedMemory"

    # The compute configuration of the graph: either a provisioned graph or
    # a graph session.
    member compute_configuration : AWS::NeptuneGraph::ComputeConfiguration::Type, "computeConfiguration", converter: AWS::NeptuneGraph::ComputeConfiguration

    # The graph endpoint.
    member endpoint : ::String, "endpoint"

    # If `true`, the graph has a public endpoint, otherwise not.
    member public_connectivity : ::Bool, "publicConnectivity"

    # The vector-search configuration for the graph, which specifies the
    # vector dimension to use in the vector index, if any.
    member vector_search_configuration : AWS::NeptuneGraph::VectorSearchConfiguration, "vectorSearchConfiguration"

    # The number of replicas for the graph.
    member replica_count : ::Int32, "replicaCount"

    # The ID of the KMS key used to encrypt and decrypt graph data.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # The ID of the snapshot from which the graph was created, if any.
    member source_snapshot_id : ::String, "sourceSnapshotId"

    # If `true`, deletion protection is enabled for the graph.
    member deletion_protection : ::Bool, "deletionProtection"

    # The build number of the graph.
    member build_number : ::String, "buildNumber"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the problem.
    member message : ::String, "message"

    # The identifier of the resource that exceeded quota.
    member resource_id : ::String, "resourceId"

    # The type of the resource that exceeded quota. Ex: Graph, Snapshot
    member resource_type : ::String, "resourceType"

    # The service code that exceeded quota.
    member service_code : ::String, "serviceCode"

    # Service quota code of the resource for which quota was exceeded.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # A service quota was exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::SnapshotStatus, SnapshotStatus,
    {Creating, "CREATING", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  class StartExportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source graph identifier of the export task.
    member graph_identifier : ::String, "graphIdentifier", required: true

    # **Required.**
    # The ARN of the IAM role that will allow data to be exported to the
    # destination.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The format of the export task.
    member format : (AWS::NeptuneGraph::ExportFormat | ::String), "format", converter: AWS::NeptuneGraph::Converters::ExportFormat, required: true

    # **Required.**
    # The Amazon S3 URI where data will be exported to.
    member destination : ::String, "destination", required: true

    # **Required.**
    # The KMS key identifier of the export task.
    member kms_key_identifier : ::String, "kmsKeyIdentifier", required: true

    # The parquet type of the export task.
    member parquet_type : (AWS::NeptuneGraph::ParquetType | ::String), "parquetType", converter: AWS::NeptuneGraph::Converters::ParquetType

    # The export filter of the export task.
    member export_filter : AWS::NeptuneGraph::ExportFilter, "exportFilter"

    # Tags to be applied to the export task.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class StartExportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source graph identifier of the export task.
    member graph_id : ::String, "graphId", required: true

    # **Required.**
    # The ARN of the IAM role that will allow data to be exported to the
    # destination.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The unique identifier of the export task.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The current status of the export task.
    member status : (AWS::NeptuneGraph::ExportTaskStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::ExportTaskStatus, required: true

    # **Required.**
    # The format of the export task.
    member format : (AWS::NeptuneGraph::ExportFormat | ::String), "format", converter: AWS::NeptuneGraph::Converters::ExportFormat, required: true

    # **Required.**
    # The Amazon S3 URI of the export task where data will be exported to.
    member destination : ::String, "destination", required: true

    # **Required.**
    # The KMS key identifier of the export task.
    member kms_key_identifier : ::String, "kmsKeyIdentifier", required: true

    # The parquet type of the export task.
    member parquet_type : (AWS::NeptuneGraph::ParquetType | ::String), "parquetType", converter: AWS::NeptuneGraph::Converters::ParquetType

    # The reason that the export task has this status value.
    member status_reason : ::String, "statusReason"

    # The export filter of the export task.
    member export_filter : AWS::NeptuneGraph::ExportFilter, "exportFilter"

    define_shape_methods
  end

  class StartGraphRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Neptune Analytics graph.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "graphIdentifier"}

    define_shape_methods
  end

  class StartGraphResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the graph.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the graph.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN associated with the graph.
    member arn : ::String, "arn", required: true

    # The status of the graph.
    member status : (AWS::NeptuneGraph::GraphStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::GraphStatus

    # The reason that the graph has this status.
    member status_reason : ::String, "statusReason"

    # The time at which the graph was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter

    # **Deprecated since 2026-11-25.** ProvisionedMemory is deprecated.
    # Refer to ComputeConfiguration instead.
    #
    # The number of memory-optimized Neptune Capacity Units (m-NCUs)
    # allocated to the graph.
    #
    # **Note:**
    #
    # This field is deprecated. For backward compatibility, it returns
    # `memory` for a `provisionedGraph` and `minMemory` for a
    # `graphSession`. Use `computeConfiguration` instead.
    member provisioned_memory : ::Int32, "provisionedMemory"

    # The compute configuration of the graph: either a provisioned graph or
    # a graph session.
    member compute_configuration : AWS::NeptuneGraph::ComputeConfiguration::Type, "computeConfiguration", converter: AWS::NeptuneGraph::ComputeConfiguration

    # The graph endpoint.
    member endpoint : ::String, "endpoint"

    # If `true`, the graph has a public endpoint, otherwise not.
    member public_connectivity : ::Bool, "publicConnectivity"

    # The vector-search configuration for the graph, which specifies the
    # vector dimension to use in the vector index, if any.
    member vector_search_configuration : AWS::NeptuneGraph::VectorSearchConfiguration, "vectorSearchConfiguration"

    # The number of replicas for the graph.
    member replica_count : ::Int32, "replicaCount"

    # The ID of the KMS key used to encrypt and decrypt graph data.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # The ID of the snapshot from which the graph was created, if it was
    # created from a snapshot.
    member source_snapshot_id : ::String, "sourceSnapshotId"

    # If `true`, deletion protection is enabled for the graph.
    member deletion_protection : ::Bool, "deletionProtection"

    # The build number of the graph.
    member build_number : ::String, "buildNumber"

    define_shape_methods
  end

  class StartImportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains options for controlling the import process. For example, if
    # the `failOnError` key is set to `false`, the import skips problem data
    # and attempts to continue (whereas if set to `true`, the default, or if
    # omitted, the import operation halts immediately when an error is
    # encountered.
    member import_options : AWS::NeptuneGraph::ImportOptions::Type, "importOptions", converter: AWS::NeptuneGraph::ImportOptions

    # If set to true, the task halts when an import error is encountered. If
    # set to false, the task skips the data that caused the error and
    # continues if possible.
    member fail_on_error : ::Bool, "failOnError"

    # **Required.**
    # A URL identifying the location of the data to be imported. This can be
    # an Amazon S3 path, or can point to a Neptune database endpoint or
    # snapshot.
    member source : ::String, "source", required: true

    # Specifies the format of Amazon S3 data to be imported. Valid values
    # are CSV, which identifies the Gremlin CSV format or OPENCYPHER, which
    # identifies the openCypher load format.
    member format : (AWS::NeptuneGraph::Format | ::String), "format", converter: AWS::NeptuneGraph::Converters::Format

    # The parquet type of the import task.
    member parquet_type : (AWS::NeptuneGraph::ParquetType | ::String), "parquetType", converter: AWS::NeptuneGraph::Converters::ParquetType

    # The method to handle blank nodes in the dataset. Currently, only
    # `convertToIri` is supported, meaning blank nodes are converted to
    # unique IRIs at load time. Must be provided when format is `ntriples`.
    # For more information, see [Handling RDF
    # values](https://docs.aws.amazon.com/neptune-analytics/latest/userguide/using-rdf-data.html#rdf-handling).
    member blank_node_handling : (AWS::NeptuneGraph::BlankNodeHandling | ::String), "blankNodeHandling", converter: AWS::NeptuneGraph::Converters::BlankNodeHandling

    # **Required.**
    # The unique identifier of the Neptune Analytics graph.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "graphIdentifier"}

    # **Required.**
    # The ARN of the IAM role that will allow access to the data that is to
    # be imported.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  class StartImportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the import task.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # A URL identifying the location of the data to be imported. This can be
    # an Amazon S3 path, or can point to a Neptune database endpoint or
    # snapshot.
    member source : ::String, "source", required: true

    # **Required.**
    # The ARN of the IAM role that will allow access to the data that is to
    # be imported.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The status of the import task.
    member status : (AWS::NeptuneGraph::ImportTaskStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::ImportTaskStatus, required: true

    # The unique identifier of the Neptune Analytics graph.
    member graph_id : ::String, "graphId"

    # Specifies the format of Amazon S3 data to be imported. Valid values
    # are CSV, which identifies the Gremlin CSV format or OPENCYPHER, which
    # identifies the openCypher load format.
    member format : (AWS::NeptuneGraph::Format | ::String), "format", converter: AWS::NeptuneGraph::Converters::Format

    # The parquet type of the import task.
    member parquet_type : (AWS::NeptuneGraph::ParquetType | ::String), "parquetType", converter: AWS::NeptuneGraph::Converters::ParquetType

    # Contains options for controlling the import process. For example, if
    # the `failOnError` key is set to `false`, the import skips problem data
    # and attempts to continue (whereas if set to `true`, the default, or if
    # omitted, the import operation halts immediately when an error is
    # encountered.
    member import_options : AWS::NeptuneGraph::ImportOptions::Type, "importOptions", converter: AWS::NeptuneGraph::ImportOptions

    define_shape_methods
  end

  class StopGraphRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Neptune Analytics graph.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "graphIdentifier"}

    define_shape_methods
  end

  class StopGraphResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the graph.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the graph.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN associated with the graph.
    member arn : ::String, "arn", required: true

    # The status of the graph.
    member status : (AWS::NeptuneGraph::GraphStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::GraphStatus

    # The reason that the graph has this status.
    member status_reason : ::String, "statusReason"

    # The time at which the graph was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter

    # **Deprecated since 2026-11-25.** ProvisionedMemory is deprecated.
    # Refer to ComputeConfiguration instead.
    #
    # The number of memory-optimized Neptune Capacity Units (m-NCUs)
    # allocated to the graph.
    #
    # **Note:**
    #
    # This field is deprecated. For backward compatibility, it returns
    # `memory` for a `provisionedGraph` and `minMemory` for a
    # `graphSession`. Use `computeConfiguration` instead.
    member provisioned_memory : ::Int32, "provisionedMemory"

    # The compute configuration of the graph: either a provisioned graph or
    # a graph session.
    member compute_configuration : AWS::NeptuneGraph::ComputeConfiguration::Type, "computeConfiguration", converter: AWS::NeptuneGraph::ComputeConfiguration

    # The graph endpoint.
    member endpoint : ::String, "endpoint"

    # If true, the graph has a public endpoint, otherwise not.
    member public_connectivity : ::Bool, "publicConnectivity"

    # The vector-search configuration for the graph, which specifies the
    # vector dimension to use in the vector index, if any.
    member vector_search_configuration : AWS::NeptuneGraph::VectorSearchConfiguration, "vectorSearchConfiguration"

    # The number of replicas for the graph.
    member replica_count : ::Int32, "replicaCount"

    # The ID of the KMS key used to encrypt and decrypt graph data.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # The ID of the snapshot from which the graph was created, if it was
    # created from a snapshot.
    member source_snapshot_id : ::String, "sourceSnapshotId"

    # If `true`, deletion protection is enabled for the graph.
    member deletion_protection : ::Bool, "deletionProtection"

    # The build number of the graph.
    member build_number : ::String, "buildNumber"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the resource for which tags need to be added.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags to be assigned to the Neptune Analytics resource.
    #
    # The tags are metadata that are specified as a list of key-value pairs:
    #
    # **Key** (string)   –   A key is the required name of the tag. The
    # string value can be from 1 to 128 Unicode characters in length. It
    # can't be prefixed with `aws:` and can only contain the set of Unicode
    # characters specified by this Java regular expression:
    # `"^([\p{L}\p{Z}\p{N}_.:/=+\-]*)$")`.
    #
    # **Value** (string)   –   A value is the optional value of the tag.
    # The string value can be from 1 to 256 Unicode characters in length. It
    # can't be prefixed with `aws:` and can only contain the set of Unicode
    # characters specified by this Java regular expression:
    # `"^([\p{L}\p{Z}\p{N}_.:/=+\-]*)$")`.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the problem.
    member message : ::String, "message"

    define_shape_methods
  end

  # The exception was interrupted by throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct UnprocessableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the problem.
    member message : ::String, "message"

    # **Required.**
    # The reason for the unprocessable exception.
    member reason : (AWS::NeptuneGraph::UnprocessableExceptionReason | ::String), "reason", converter: AWS::NeptuneGraph::Converters::UnprocessableExceptionReason

    define_shape_methods
  end

  # Request cannot be processed due to known reasons. Eg. partition full.
  class UnprocessableException < ServiceError
    json_error UnprocessableExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::UnprocessableExceptionReason, UnprocessableExceptionReason,
    {QueryTimeout, "QUERY_TIMEOUT", ""},
    {InternalLimitExceeded, "INTERNAL_LIMIT_EXCEEDED", ""},
    {MemoryLimitExceeded, "MEMORY_LIMIT_EXCEEDED", ""},
    {StorageLimitExceeded, "STORAGE_LIMIT_EXCEEDED", ""},
    {PartitionFull, "PARTITION_FULL", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the resource whose tag needs to be removed.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Tag keys for the tags to be removed.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateGraphRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Neptune Analytics graph.
    member graph_identifier : ::String, "graphIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "graphIdentifier"}

    # Specifies whether or not the graph can be reachable over the internet.
    # All access to graphs is IAM authenticated. (`true` to enable, or
    # `false` to disable.
    member public_connectivity : ::Bool, "publicConnectivity"

    # **Deprecated since 2026-11-25.** ProvisionedMemory is deprecated. Use
    # ComputeConfiguration instead.
    #
    # The provisioned memory-optimized Neptune Capacity Units (m-NCUs) to
    # use for the graph.
    #
    # Min = 16
    #
    # **Note:**
    #
    # This field is deprecated. We recommend using `computeConfiguration`
    # instead.
    member provisioned_memory : ::Int32, "provisionedMemory"

    # The updated compute configuration for the graph. A graph session can
    # be scaled up to a provisioned graph, and a provisioned graph can be
    # scaled down to a graph session, as long as the data in the graph fits
    # within the graph session.
    member compute_configuration : AWS::NeptuneGraph::ComputeConfiguration::Type, "computeConfiguration", converter: AWS::NeptuneGraph::ComputeConfiguration

    # A value that indicates whether the graph has deletion protection
    # enabled. The graph can't be deleted when deletion protection is
    # enabled.
    member deletion_protection : ::Bool, "deletionProtection"

    define_shape_methods
  end

  class UpdateGraphResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the graph.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the graph.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN associated with the graph.
    member arn : ::String, "arn", required: true

    # The status of the graph.
    member status : (AWS::NeptuneGraph::GraphStatus | ::String), "status", converter: AWS::NeptuneGraph::Converters::GraphStatus

    # The reason that the graph has this status.
    member status_reason : ::String, "statusReason"

    # The time at which the graph was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter

    # **Deprecated since 2026-11-25.** ProvisionedMemory is deprecated.
    # Refer to ComputeConfiguration instead.
    #
    # The number of memory-optimized Neptune Capacity Units (m-NCUs)
    # allocated to the graph.
    #
    # **Note:**
    #
    # This field is deprecated. For backward compatibility, it returns
    # `memory` for a `provisionedGraph` and `minMemory` for a
    # `graphSession`. Use `computeConfiguration` instead.
    member provisioned_memory : ::Int32, "provisionedMemory"

    # The compute configuration of the graph: either a provisioned graph or
    # a graph session.
    member compute_configuration : AWS::NeptuneGraph::ComputeConfiguration::Type, "computeConfiguration", converter: AWS::NeptuneGraph::ComputeConfiguration

    # The graph endpoint.
    member endpoint : ::String, "endpoint"

    # If `true`, the graph has a public endpoint, otherwise not.
    member public_connectivity : ::Bool, "publicConnectivity"

    # The vector-search configuration for the graph, which specifies the
    # vector dimension to use in the vector index, if any.
    member vector_search_configuration : AWS::NeptuneGraph::VectorSearchConfiguration, "vectorSearchConfiguration"

    # The number of replicas for the graph.
    member replica_count : ::Int32, "replicaCount"

    # The ID of the KMS key used to encrypt and decrypt graph data.
    member kms_key_identifier : ::String, "kmsKeyIdentifier"

    # The ID of the snapshot from which the graph was created, if any.
    member source_snapshot_id : ::String, "sourceSnapshotId"

    # If `true`, deletion protection is enabled for the graph.
    member deletion_protection : ::Bool, "deletionProtection"

    # The build number of the graph.
    member build_number : ::String, "buildNumber"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the problem.
    member message : ::String, "message"

    # The reason that the resource could not be validated.
    member reason : (AWS::NeptuneGraph::ValidationExceptionReason | ::String), "reason", converter: AWS::NeptuneGraph::Converters::ValidationExceptionReason

    define_shape_methods
  end

  # A resource could not be validated.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::NeptuneGraph::ValidationExceptionReason, ValidationExceptionReason,
    {ConstraintViolation, "CONSTRAINT_VIOLATION", ""},
    {IllegalArgument, "ILLEGAL_ARGUMENT", ""},
    {MalformedQuery, "MALFORMED_QUERY", ""},
    {QueryCancelled, "QUERY_CANCELLED", ""},
    {QueryTooLarge, "QUERY_TOO_LARGE", ""},
    {UnsupportedOperation, "UNSUPPORTED_OPERATION", ""},
    {BadRequest, "BAD_REQUEST", ""},
  )

  # Specifies the number of dimensions for vector embeddings loaded into the
  # graph. Max = 65535
  class VectorSearchConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The number of dimensions.
    member dimension : ::Int32, "dimension", required: true

    define_shape_methods
  end
end
