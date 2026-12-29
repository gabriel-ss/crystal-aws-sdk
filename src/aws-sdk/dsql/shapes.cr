require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::DSQL
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Specifies where a new cluster's data comes from. To create a cluster from
  # a source cluster's data at a point in time, specify `pointInTime`. If you
  # don't specify a source, the cluster is created empty.
  module ClusterSource
    module Readers
      define_variant_readers(
        {as_point_in_time, Variants::PointInTime, AWS::DSQL::PointInTimeSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Creates the cluster from a source cluster's data at a point in time.
      class PointInTime
        getter value : AWS::DSQL::PointInTimeSource

        def initialize(@value : AWS::DSQL::PointInTimeSource)
        end

        include Readers
        override_variant_reader(as_point_in_time, AWS::DSQL::PointInTimeSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DSQL::PointInTimeSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PointInTime | Unknown

    define_variant_factories(
      {point_in_time, PointInTime, AWS::DSQL::PointInTimeSource},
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
                 when "pointInTime" then Variants::PointInTime.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ClusterSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ClusterSource",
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
              in Variants::PointInTime then "pointInTime"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DSQL::ClusterSource::Unknown"))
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
        pull.read_array { arr << ::AWS::DSQL::ClusterSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DSQL::ClusterSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DSQL::ClusterSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DSQL::ClusterSource.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about the source that you created a cluster from,
  # including the source cluster's ARN.
  module ClusterSourceDetails
    module Readers
      define_variant_readers(
        {as_point_in_time, Variants::PointInTime, AWS::DSQL::PointInTimeSourceDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The source cluster that the cluster was created from.
      class PointInTime
        getter value : AWS::DSQL::PointInTimeSourceDetails

        def initialize(@value : AWS::DSQL::PointInTimeSourceDetails)
        end

        include Readers
        override_variant_reader(as_point_in_time, AWS::DSQL::PointInTimeSourceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DSQL::PointInTimeSourceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PointInTime | Unknown

    define_variant_factories(
      {point_in_time, PointInTime, AWS::DSQL::PointInTimeSourceDetails},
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
                 when "pointInTime" then Variants::PointInTime.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ClusterSourceDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ClusterSourceDetails",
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
              in Variants::PointInTime then "pointInTime"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DSQL::ClusterSourceDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::DSQL::ClusterSourceDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DSQL::ClusterSourceDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DSQL::ClusterSourceDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DSQL::ClusterSourceDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # The current status of a cluster.
  ::AWS::Core.define_aws_enum(::AWS::DSQL::ClusterStatus, ClusterStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Idle, "IDLE", ""},
    {Inactive, "INACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {Failed, "FAILED", ""},
    {PendingSetup, "PENDING_SETUP", ""},
    {PendingDelete, "PENDING_DELETE", ""},
  )

  # Contains the reason that a cluster is in its current status.
  # *GetCluster* returns it when the status is `FAILED`, for example when a
  # cluster that you create from a source can't be restored.
  class ClusterStatusReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reason code. For what each code means, see [Troubleshooting
    # point-in-time restore
    # failures](https://docs.aws.amazon.com/aurora-dsql/latest/userguide/point-in-time-recovery.html#pitr-restore-failures)
    # in the *Aurora DSQL User Guide*.
    member error : (AWS::DSQL::ClusterStatusReasonCode | ::String), "error", converter: AWS::DSQL::Converters::ClusterStatusReasonCode, required: true

    define_shape_methods
  end

  # The reason that a cluster is in its current status. New codes might be
  # added. The following codes are available:
  #
  # SOURCE_CMK_INACCESSIBLE
  #
  # Aurora DSQL can't access the AWS Key Management Service (AWS KMS) key
  # that encrypts the source cluster.
  #
  # CLUSTER_CMK_INACCESSIBLE
  #
  # Aurora DSQL can't access the AWS KMS key that you specified for the new
  # cluster.
  #
  # REMOTE_CLUSTER_SOURCE_CMK_INACCESSIBLE
  #
  # In a multi-Region cluster, Aurora DSQL can't access the AWS KMS key that
  # encrypts a peer cluster's source cluster.
  #
  # REMOTE_CLUSTER_CMK_INACCESSIBLE
  #
  # In a multi-Region cluster, Aurora DSQL can't access the AWS KMS key that
  # encrypts a peer cluster.
  #
  # SOURCE_TIME_OUT_OF_RANGE
  #
  # The point in time is outside the source cluster's recovery window.
  #
  # REMOTE_CLUSTER_SOURCE_TIME_OUT_OF_RANGE
  #
  # In a multi-Region cluster, the point in time is outside the recovery
  # window of a peer cluster's source cluster.
  #
  # REMOTE_SOURCE_CLUSTER_ID_MISMATCH
  #
  # In a multi-Region cluster, the peer clusters were created from source
  # clusters that aren't peers of each other.
  #
  # REMOTE_SOURCE_TIME_MISMATCH
  #
  # In a multi-Region cluster, the peer clusters were created from different
  # points in time.
  #
  # REMOTE_SOURCE_PRESENCE_MISMATCH
  #
  # In a multi-Region cluster, some peer clusters were created from a source
  # and others weren't.
  #
  # INTERNAL_ERROR
  #
  # An internal error occurred.
  ::AWS::Core.define_aws_enum(::AWS::DSQL::ClusterStatusReasonCode, ClusterStatusReasonCode,
    {SourceCmkInaccessible, "SOURCE_CMK_INACCESSIBLE", "Aurora DSQL can't access the AWS KMS key that encrypts the source cluster."},
    {ClusterCmkInaccessible, "CLUSTER_CMK_INACCESSIBLE", "Aurora DSQL can't access the AWS KMS key that you specified for the new\ncluster."},
    {RemoteClusterSourceCmkInaccessible, "REMOTE_CLUSTER_SOURCE_CMK_INACCESSIBLE", "In a multi-Region cluster, Aurora DSQL can't access the AWS KMS key that\nencrypts a peer cluster's source cluster."},
    {RemoteClusterCmkInaccessible, "REMOTE_CLUSTER_CMK_INACCESSIBLE", "In a multi-Region cluster, Aurora DSQL can't access the AWS KMS key that\nencrypts a peer cluster."},
    {SourceTimeOutOfRange, "SOURCE_TIME_OUT_OF_RANGE", "The point in time is outside the source cluster's recovery window."},
    {RemoteClusterSourceTimeOutOfRange, "REMOTE_CLUSTER_SOURCE_TIME_OUT_OF_RANGE", "In a multi-Region cluster, the point in time is outside the recovery\nwindow of a peer cluster's source cluster."},
    {RemoteSourceClusterIdMismatch, "REMOTE_SOURCE_CLUSTER_ID_MISMATCH", "In a multi-Region cluster, the peer clusters were created from source\nclusters that aren't peers of each other."},
    {RemoteSourceTimeMismatch, "REMOTE_SOURCE_TIME_MISMATCH", "In a multi-Region cluster, the peer clusters were created from different\npoints in time."},
    {RemoteSourcePresenceMismatch, "REMOTE_SOURCE_PRESENCE_MISMATCH", "In a multi-Region cluster, some peer clusters were created from a source\nand others weren't."},
    {InternalError, "INTERNAL_ERROR", "An internal error occurred."},
  )

  # A summary of the properties of a cluster.
  class ClusterSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the cluster.
    member identifier : ::String, "identifier", required: true

    # **Required.**
    # The ARN of the cluster.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # Resource Id
    member resource_id : ::String, "resourceId"

    # Resource Type
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The submitted action has conflicts.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If enabled, you can't delete your cluster. You must first disable this
    # property before you can delete your cluster.
    member deletion_protection_enabled : ::Bool, "deletionProtectionEnabled"

    # The KMS key that encrypts and protects the data on your cluster. You
    # can specify the ARN, ID, or alias of an existing key or have Amazon
    # Web Services create a default key for you.
    member kms_encryption_key : ::String, "kmsEncryptionKey"

    # A map of key and value pairs to use to tag your cluster.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, the subsequent retries with the same
    # client token return the result from the original successful request
    # and they have no additional effect.
    #
    # If you don't specify a client token, the Amazon Web Services SDK
    # automatically generates one.
    member client_token : ::String, "clientToken"

    # Specifies the multi-Region cluster configuration for the new cluster,
    # such as the `multiRegionEnabled` setting, a witness Region, or a set
    # of peer clusters. The members you provide depend on the cluster's
    # topology.
    member multi_region_properties : AWS::DSQL::MultiRegionProperties, "multiRegionProperties"

    # An optional resource-based policy document in JSON format that defines
    # access permissions for the cluster.
    member policy : ::String, "policy"

    # The number of days that you can recover the cluster to an earlier
    # point in time. To opt the cluster out of point-in-time recovery,
    # specify 0.
    #
    # If you don't specify `recoveryPeriodInDays` and you create a new
    # cluster, it defaults to 0. If you create a cluster from a source and
    # don't specify it, the new cluster copies the source cluster's recovery
    # period, unless the new cluster is ephemeral.
    #
    # You can't recover an ephemeral cluster to an earlier point in time. If
    # you specify `ephemeral`, the recovery period is 0, even if you create
    # the cluster from a source cluster that has a recovery period. If you
    # specify `ephemeral` and a `recoveryPeriodInDays` greater than 0, the
    # request fails.
    member recovery_period_in_days : ::Int32, "recoveryPeriodInDays"

    # The data to create the cluster from. To create a cluster from a source
    # cluster's data at a point in time, specify `pointInTime`. If you omit
    # this parameter, the cluster is created empty.
    #
    # Creating a cluster from a source doesn't change the source cluster.
    # The new cluster is `CREATING` until its data is restored. While it is,
    # *GetCluster* returns its progress in `creationProgressPercent`.
    #
    # To create an ephemeral copy of the source cluster, also specify
    # `ephemeral` and `earlyAccess`.
    #
    # To create a multi-Region cluster from a multi-Region source, call
    # *CreateCluster* in each Region with that Region's source cluster and
    # the same point in time, then peer the new clusters. If the Regions
    # don't agree on the source, the clusters fail when they peer, and
    # *GetCluster* returns the reason in `statusReason`.
    member source : AWS::DSQL::ClusterSource::Type, "source", converter: AWS::DSQL::ClusterSource

    # The metric groups to enable for advanced monitoring on the cluster.
    # Advanced monitoring collects detailed database metrics and logs to
    # help you analyze and resolve performance issues. If you omit this
    # parameter, no metric groups are enabled.
    member metric_groups : ::Array(AWS::DSQL::MetricGroupRequest), "metricGroups"

    # An optional field that controls whether to bypass the lockout
    # prevention check. When set to true, this parameter allows you to apply
    # a policy that might lock you out of the cluster. Use with caution.
    member bypass_policy_lockout_safety_check : ::Bool, "bypassPolicyLockoutSafetyCheck"

    # The amount of time that the cluster exists before Aurora DSQL deletes
    # it automatically, as an ISO 8601 duration such as `PT12H` or `P3D`.
    # The maximum is 7 days (`P7D`). If you omit this parameter, the cluster
    # isn't ephemeral.
    #
    # If you specify `ephemeral`, you must also specify at least one feature
    # in `earlyAccess`. You can't create an ephemeral multi-Region cluster,
    # and you can't change how long an ephemeral cluster exists after you
    # create it.
    #
    # You can't recover an ephemeral cluster to an earlier point in time.
    # Its recovery period is 0, even if you create it from a source cluster
    # that has a recovery period. If you specify `ephemeral` and a
    # `recoveryPeriodInDays` greater than 0, the request fails.
    member ephemeral : ::String, "ephemeral"

    # The early-access features to enable for the cluster. Each feature can
    # appear only once. For example:
    #
    # version-upgrades
    #
    # Makes the cluster eligible for a major version upgrade. To upgrade the
    # cluster, use the Aurora DSQL console.
    #
    # preview-versions
    #
    # You can create the cluster on a preview major version. You must
    # specify the preview version in `versions`.
    #
    # Both `version-upgrades` and `preview-versions` require an ephemeral
    # cluster, so you must also specify `ephemeral`:
    #
    # - To create an ephemeral cluster on a preview version, specify
    #   `ephemeral`, `preview-versions` in `earlyAccess`, and one preview
    #   version in `versions`.
    # - To create an ephemeral cluster from a source, specify `ephemeral`
    #   and `version-upgrades` in `earlyAccess`, and omit `versions`. You
    #   can't specify `preview-versions` together with `source`.
    #
    # You can't add or remove early-access features after you create the
    # cluster.
    member early_access : ::Array(::String), "earlyAccess"

    # The major version to create the cluster on. Specify one version. If
    # you omit this parameter, Aurora DSQL chooses the version.
    #
    # To create a cluster on a preview version, such as `MVR.2026.1`, also
    # specify `preview-versions` in `earlyAccess` and a duration in
    # `ephemeral`.
    #
    # You can't specify `versions` together with `source`. A cluster that
    # you create from a source uses the source cluster's version.
    member versions : ::Array(AWS::DSQL::CreateClusterVersionEntry), "versions"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The output of a created cluster.
  class CreateClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the created cluster.
    member identifier : ::String, "identifier", required: true

    # **Required.**
    # The ARN of the created cluster.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the created cluster.
    member status : (AWS::DSQL::ClusterStatus | ::String), "status", converter: AWS::DSQL::Converters::ClusterStatus, required: true

    # **Required.**
    # The time when Aurora DSQL created the cluster.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Whether deletion protection is enabled on this cluster.
    member deletion_protection_enabled : ::Bool, "deletionProtectionEnabled", required: true

    # The multi-Region cluster configuration details that were set during
    # cluster creation
    member multi_region_properties : AWS::DSQL::MultiRegionProperties, "multiRegionProperties"

    # The encryption configuration for the cluster that was specified during
    # the creation process, including the KMS key identifier and encryption
    # state.
    member encryption_details : AWS::DSQL::EncryptionDetails, "encryptionDetails"

    # The connection endpoint for the created cluster.
    member endpoint : ::String, "endpoint"

    # The point-in-time recovery settings of the created cluster.
    member recovery_details : AWS::DSQL::RecoveryDetails, "recoveryDetails"

    # The source cluster that you created the cluster from. Absent if you
    # created an empty cluster.
    member source : AWS::DSQL::ClusterSourceDetails::Type, "source", converter: AWS::DSQL::ClusterSourceDetails

    # The metric groups that you enabled for advanced monitoring on the
    # created cluster.
    member metric_groups : ::Array(AWS::DSQL::MetricGroupResponse), "metricGroups"

    # The major versions of the created cluster, with the action and status
    # of each.
    member versions : ::Array(AWS::DSQL::VersionEntryResponse), "versions"

    # When Aurora DSQL deletes the created cluster automatically. Absent if
    # the cluster isn't ephemeral.
    member ephemeral : AWS::DSQL::EphemeralDetails, "ephemeral"

    # The early-access features that you requested for the created cluster.
    member early_access : ::Array(::String), "earlyAccess"

    define_shape_methods
  end

  # A major version to create a cluster on.
  class CreateClusterVersionEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The major version, such as `MVR.2026.1`.
    member version : ::String, "version", required: true

    define_shape_methods
  end

  class CreateStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster for which to create the stream.
    member cluster_identifier : ::String, "clusterIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterIdentifier"}

    # **Required.**
    # The target destination configuration for the stream. Contains Kinesis
    # stream configuration including stream ARN and IAM role ARN.
    member target_definition : AWS::DSQL::TargetDefinition::Type, "targetDefinition", converter: AWS::DSQL::TargetDefinition, required: true

    # **Required.**
    # The ordering mode for the stream. Determines how change events are
    # ordered when delivered to the target.
    member ordering : (AWS::DSQL::StreamOrdering | ::String), "ordering", converter: AWS::DSQL::Converters::StreamOrdering, required: true

    # **Required.**
    # The format of the stream records.
    member format : (AWS::DSQL::StreamFormat | ::String), "format", converter: AWS::DSQL::Converters::StreamFormat, required: true

    # A map of key and value pairs to use to tag your stream.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, the subsequent retries with the same
    # client token return the result from the original successful request
    # and they have no additional effect.
    #
    # If you don't specify a client token, the Amazon Web Services SDK
    # automatically generates one.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The output of a created stream.
  class CreateStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the cluster for the created stream.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    # **Required.**
    # The ID of the created stream.
    member stream_identifier : ::String, "streamIdentifier", required: true

    # **Required.**
    # The ARN of the created stream.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the created stream.
    member status : (AWS::DSQL::StreamStatus | ::String), "status", converter: AWS::DSQL::Converters::StreamStatus, required: true

    # **Required.**
    # The time when Aurora DSQL created the stream.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The ordering mode of the created stream.
    member ordering : (AWS::DSQL::StreamOrdering | ::String), "ordering", converter: AWS::DSQL::Converters::StreamOrdering, required: true

    # **Required.**
    # The format of the created stream records.
    member format : (AWS::DSQL::StreamFormat | ::String), "format", converter: AWS::DSQL::Converters::StreamFormat, required: true

    define_shape_methods
  end

  class DeleteClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster to delete.
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully. The subsequent retries with the same
    # client token return the result from the original successful request
    # and they have no additional effect.
    #
    # If you don't specify a client token, the Amazon Web Services SDK
    # automatically generates one.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "client-token"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The output from a deleted cluster.
  class DeleteClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the deleted cluster.
    member identifier : ::String, "identifier", required: true

    # **Required.**
    # The ARN of the deleted cluster.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the cluster.
    member status : (AWS::DSQL::ClusterStatus | ::String), "status", converter: AWS::DSQL::Converters::ClusterStatus, required: true

    # **Required.**
    # The time of when the cluster was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class DeleteClusterPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    # The expected version of the policy to delete. This parameter ensures
    # that you're deleting the correct version of the policy and helps
    # prevent accidental deletions.
    member expected_policy_version : ::String, "expectedPolicyVersion", ignore_serialize: true, http: {location: :query, wire: "expected-policy-version"}

    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "client-token"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteClusterPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version of the policy that was deleted.
    member policy_version : ::String, "policyVersion", required: true

    define_shape_methods
  end

  class DeleteStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster containing the stream to delete.
    member cluster_identifier : ::String, "clusterIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterIdentifier"}

    # **Required.**
    # The ID of the stream to delete.
    member stream_identifier : ::String, "streamIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "streamIdentifier"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, the subsequent retries with the same
    # client token return the result from the original successful request
    # and they have no additional effect.
    #
    # If you don't specify a client token, the Amazon Web Services SDK
    # automatically generates one.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "client-token"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The output from a deleted stream.
  class DeleteStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the cluster for the deleted stream.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    # **Required.**
    # The ID of the deleted stream.
    member stream_identifier : ::String, "streamIdentifier", required: true

    # **Required.**
    # The ARN of the deleted stream.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the stream.
    member status : (AWS::DSQL::StreamStatus | ::String), "status", converter: AWS::DSQL::Converters::StreamStatus, required: true

    # **Required.**
    # The time when the stream was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Configuration details about encryption for the cluster including the KMS
  # key ARN, encryption type, and encryption status.
  class EncryptionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of encryption that protects the data on your cluster.
    member encryption_type : (AWS::DSQL::EncryptionType | ::String), "encryptionType", converter: AWS::DSQL::Converters::EncryptionType, required: true

    # **Required.**
    # The status of encryption for the cluster.
    member encryption_status : (AWS::DSQL::EncryptionStatus | ::String), "encryptionStatus", converter: AWS::DSQL::Converters::EncryptionStatus, required: true

    # The ARN of the KMS key that encrypts data in the cluster.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DSQL::EncryptionStatus, EncryptionStatus,
    {Enabled, "ENABLED", ""},
    {Updating, "UPDATING", ""},
    {KmsKeyInaccessible, "KMS_KEY_INACCESSIBLE", ""},
    {Enabling, "ENABLING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DSQL::EncryptionType, EncryptionType,
    {AwsOwnedKmsKey, "AWS_OWNED_KMS_KEY", ""},
    {CustomerManagedKmsKey, "CUSTOMER_MANAGED_KMS_KEY", ""},
  )

  # Contains the details of an ephemeral cluster. An ephemeral cluster is a
  # cluster that Aurora DSQL deletes automatically after a set time.
  class EphemeralDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time when Aurora DSQL deletes the cluster automatically.
    member cluster_will_be_deleted_at : ::Time, "clusterWillBeDeletedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class GetClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster to retrieve.
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    # Specifies whether to return a deleted cluster that you can still
    # recover. If `true`, a deleted cluster is returned with the status
    # `DELETED` until its `recoverableUntil` time. If you omit this
    # parameter or specify `false`, a deleted cluster isn't found.
    member include_deleted : ::Bool, "includeDeleted", ignore_serialize: true, http: {location: :query, wire: "include-deleted"}

    define_shape_methods
  end

  # The output of a cluster.
  class GetClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the retrieved cluster.
    member identifier : ::String, "identifier", required: true

    # **Required.**
    # The ARN of the retrieved cluster.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the retrieved cluster.
    member status : (AWS::DSQL::ClusterStatus | ::String), "status", converter: AWS::DSQL::Converters::ClusterStatus, required: true

    # **Required.**
    # The time of when the cluster was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Whether deletion protection is enabled in this cluster.
    member deletion_protection_enabled : ::Bool, "deletionProtectionEnabled", required: true

    # The last point in time that Aurora DSQL keeps data for the cluster.
    # It's close to the time when you deleted the cluster. Present only when
    # the status is `DELETING` or `DELETED`.
    member deletion_time : ::Time, "deletionTime", converter: AWS::JSON::EpochSecondsConverter

    # The current multi-Region cluster configuration, which includes the
    # peer clusters and, for a cluster that has a witness Region, the
    # witness Region.
    member multi_region_properties : AWS::DSQL::MultiRegionProperties, "multiRegionProperties"

    member tags : ::Hash(::String, ::String), "tags"

    # The current encryption configuration details for the cluster.
    member encryption_details : AWS::DSQL::EncryptionDetails, "encryptionDetails"

    # The connection endpoint for the cluster.
    member endpoint : ::String, "endpoint"

    # The point-in-time recovery settings and recovery window of the
    # cluster.
    member recovery_details : AWS::DSQL::RecoveryDetails, "recoveryDetails"

    # The source cluster that you created the cluster from. Absent if you
    # created an empty cluster.
    member source : AWS::DSQL::ClusterSourceDetails::Type, "source", converter: AWS::DSQL::ClusterSourceDetails

    # The percentage of the cluster's data restored so far when you create
    # the cluster from a source. Present only while a cluster that you
    # create from a source is `CREATING`.
    member creation_progress_percent : ::Int32, "creationProgressPercent"

    # The reason that the cluster is in its current status. Present only
    # when the status is `FAILED`.
    member status_reason : AWS::DSQL::ClusterStatusReason, "statusReason"

    # The metric groups that you enabled for advanced monitoring on the
    # cluster. If you haven't enabled any metric groups, the list is empty.
    member metric_groups : ::Array(AWS::DSQL::MetricGroupResponse), "metricGroups"

    # The major versions of the cluster. Each entry shows the version, the
    # most recent action for it, and the status of that action.
    member versions : ::Array(AWS::DSQL::VersionEntryResponse), "versions"

    # When Aurora DSQL deletes the cluster automatically. Present only on
    # ephemeral clusters.
    member ephemeral : AWS::DSQL::EphemeralDetails, "ephemeral"

    # The early-access features that are in effect on the cluster.
    member early_access : ::Array(::String), "earlyAccess"

    define_shape_methods
  end

  class GetClusterPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster to retrieve the policy from.
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    define_shape_methods
  end

  class GetClusterPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource-based policy document attached to the cluster, returned
    # as a JSON string.
    member policy : ::String, "policy", required: true

    # **Required.**
    # The version of the policy document. This version number is incremented
    # each time the policy is updated.
    member policy_version : ::String, "policyVersion", required: true

    define_shape_methods
  end

  class GetStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster containing the stream to retrieve.
    member cluster_identifier : ::String, "clusterIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterIdentifier"}

    # **Required.**
    # The ID of the stream to retrieve.
    member stream_identifier : ::String, "streamIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "streamIdentifier"}

    define_shape_methods
  end

  # The output of a retrieved stream.
  class GetStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the cluster for the retrieved stream.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    # **Required.**
    # The ID of the retrieved stream.
    member stream_identifier : ::String, "streamIdentifier", required: true

    # **Required.**
    # The ARN of the retrieved stream.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The current status of the retrieved stream.
    member status : (AWS::DSQL::StreamStatus | ::String), "status", converter: AWS::DSQL::Converters::StreamStatus, required: true

    # **Required.**
    # The time when the stream was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The ordering mode of the stream.
    member ordering : (AWS::DSQL::StreamOrdering | ::String), "ordering", converter: AWS::DSQL::Converters::StreamOrdering, required: true

    # **Required.**
    # The format of the stream records.
    member format : (AWS::DSQL::StreamFormat | ::String), "format", converter: AWS::DSQL::Converters::StreamFormat, required: true

    # The target definition for the stream destination.
    member target_definition : AWS::DSQL::TargetDefinition::Type, "targetDefinition", converter: AWS::DSQL::TargetDefinition

    # Stream status reason with error code and timestamp (if applicable).
    member status_reason : AWS::DSQL::StatusReason, "statusReason"

    # A map of tags associated with the stream.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetVpcEndpointServiceNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster to retrieve.
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    define_shape_methods
  end

  class GetVpcEndpointServiceNameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The VPC endpoint service name.
    member service_name : ::String, "serviceName", required: true

    # The VPC connection endpoint for the cluster.
    member cluster_vpc_endpoint : ::String, "clusterVpcEndpoint"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # Retry after seconds.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request processing has failed because of an unknown error, exception
  # or failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  # Kinesis stream target configuration.
  class KinesisTargetDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Kinesis stream.
    member stream_arn : ::String, "streamArn", required: true

    # **Required.**
    # The ARN of the IAM role that grants permission to write to the Kinesis
    # stream. This can be a standard role
    # (`arn:aws:iam::account-id:role/role-name`) or a role with a path
    # prefix (`arn:aws:iam::account-id:role/service-role/role-name`), such
    # as roles auto-created by the console.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  class ListClustersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional parameter that specifies the maximum number of results to
    # return. You can use nextToken to display the next page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # If your initial ListClusters operation returns a nextToken, you can
    # include the returned nextToken in following ListClusters operations,
    # which returns results in the next page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # Specifies whether to include deleted clusters that you can still
    # recover. If `true`, the list includes deleted clusters whose
    # `recoverableUntil` time hasn't passed. If you omit this parameter or
    # specify `false`, deleted clusters aren't listed.
    member include_deleted : ::Bool, "includeDeleted", ignore_serialize: true, http: {location: :query, wire: "include-deleted"}

    define_shape_methods
  end

  class ListClustersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of the returned clusters.
    member clusters : ::Array(AWS::DSQL::ClusterSummary), "clusters", required: true

    # If nextToken is returned, there are more results available. The value
    # of nextToken is a unique pagination token for each page. To retrieve
    # the next page, make the call again using the returned token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStreamsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster for which to list streams.
    member cluster_identifier : ::String, "clusterIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterIdentifier"}

    # An optional parameter that specifies the maximum number of results to
    # return. You can use nextToken to display the next page of results.
    # Default: 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # If your initial ListStreams operation returns a nextToken, you can
    # include the returned nextToken in following ListStreams operations,
    # which returns results in the next page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListStreamsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of the returned streams.
    member streams : ::Array(AWS::DSQL::StreamSummary), "streams", required: true

    # If nextToken is returned, there are more results available. The value
    # of nextToken is a unique pagination token for each page. To retrieve
    # the next page, make the call again using the returned token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource for which you want to list the tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map of key and value pairs that you used to tag your resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The name of an advanced monitoring metric group. Advanced monitoring
  # collects detailed database metrics and logs to help you analyze and
  # resolve performance issues. You choose which metric groups to collect
  # for each cluster.
  #
  # The following metric groups are available:
  #
  # STATEMENT_STATISTICS
  #
  # Shows which SQL statements run most often or take the most time.
  # Collects execution count, execution time, and rows for each statement.
  ::AWS::Core.define_aws_enum(::AWS::DSQL::MetricGroup, MetricGroup,
    {StatementStatistics, "STATEMENT_STATISTICS", "Shows which SQL statements run most often or take the most time. Collects\nexecution count, execution time, and rows for each statement."},
  )

  # A metric group to enable for advanced monitoring.
  class MetricGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the metric group to enable.
    member metric_group : (AWS::DSQL::MetricGroup | ::String), "metricGroup", converter: AWS::DSQL::Converters::MetricGroup, required: true

    define_shape_methods
  end

  # A metric group that you enabled for advanced monitoring on a cluster.
  class MetricGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the metric group that you enabled.
    member metric_group : (AWS::DSQL::MetricGroup | ::String), "metricGroup", converter: AWS::DSQL::Converters::MetricGroup, required: true

    define_shape_methods
  end

  # Defines the structure for multi-Region cluster configurations, including
  # the peer clusters and, for a cluster that has a witness Region, the
  # witness Region.
  class MultiRegionProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Web Services Region that serves as the witness region for a
    # multi-Region cluster. The witness Region helps maintain cluster
    # consistency and quorum.
    #
    # This property applies only to a multi-Region cluster that has two peer
    # Regions and a witness Region. A multi-Region cluster that has three
    # peer Regions has no witness Region and doesn't include this property.
    member witness_region : ::String, "witnessRegion"

    # The Amazon Resource Names (ARNs) of the clusters in the multi-Region
    # cluster, one cluster per Amazon Web Services Region. In a request,
    # specify the ARNs of the peer clusters. *GetCluster* returns the ARNs
    # of all the clusters in the multi-Region cluster, including the cluster
    # that you requested.
    member clusters : ::Array(::String), "clusters"

    # Specifies whether to create the cluster as part of a multi-Region
    # cluster. To create a multi-Region cluster that has three peer Regions
    # and no witness Region, set this property to `true` and omit
    # `witnessRegion`. The cluster stays in the `PENDING_SETUP` state until
    # you peer it with the other clusters by using *UpdateCluster*. For the
    # steps, see [Create a three-Region
    # cluster](https://docs.aws.amazon.com/aurora-dsql/latest/userguide/multi-region-aws-cli.html#creating-three-region-clusters)
    # in the *Aurora DSQL User Guide*.
    #
    # Specify this property only in requests. *GetCluster* doesn't return
    # `multiRegionEnabled`.
    #
    # Aurora DSQL rejects the request in the following cases:
    #
    # - You provide `multiRegionProperties` without `multiRegionEnabled`, a
    #   `witnessRegion`, or `clusters`. To create a single-Region cluster,
    #   omit `multiRegionProperties`.
    # - In *CreateCluster*, you set `multiRegionEnabled` to `false` and also
    #   provide a `witnessRegion` or a non-empty `clusters` list.
    # - In *UpdateCluster*, you set `multiRegionEnabled` to `false`.
    #
    # Removing `multiRegionProperties` doesn't change a multi-Region cluster
    # into a single-Region cluster.
    member multi_region_enabled : ::Bool, "multiRegionEnabled"

    define_shape_methods
  end

  # Specifies the source cluster and the point in its history to create a
  # new cluster from. The point in time must be within the source cluster's
  # recovery window. Creating a cluster from a source doesn't change the
  # source cluster.
  class PointInTimeSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source cluster's ID or ARN. You can specify the source cluster as
    # either of the following:
    #
    # - The source cluster ID.
    # - The source cluster ARN.
    #
    # The source cluster must be in the same partition, Amazon Web Services
    # Region, and account as the new cluster. You can specify a deleted
    # cluster until its `recoverableUntil` time.
    member source_cluster_identifier : ::String, "sourceClusterIdentifier", required: true

    # **Required.**
    # The point in the source cluster's history to create the cluster from.
    member target : AWS::DSQL::PointInTimeTarget::Type, "target", converter: AWS::DSQL::PointInTimeTarget, required: true

    define_shape_methods
  end

  # Contains information about the source cluster that you created a cluster
  # from.
  class PointInTimeSourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the source cluster.
    member source_cluster_arn : ::String, "sourceClusterArn", required: true

    define_shape_methods
  end

  # Specifies a point in a source cluster's history, either as a timestamp to
  # millisecond precision or as a `Timespec` to nanosecond precision. Specify
  # exactly one.
  module PointInTimeTarget
    module Readers
      define_variant_readers(
        {as_timestamp, Variants::Timestamp, ::Time},
        {as_timespec, Variants::Timespec, AWS::DSQL::Timespec},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The point in time, to millisecond precision.
      class Timestamp
        getter value : ::Time

        def initialize(@value : ::Time)
        end

        include Readers
        override_variant_reader(as_timestamp, ::Time)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::EpochSecondsConverter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::EpochSecondsConverter.to_json(value, json)
        end
      end

      # The point in time, to nanosecond precision.
      class Timespec
        getter value : AWS::DSQL::Timespec

        def initialize(@value : AWS::DSQL::Timespec)
        end

        include Readers
        override_variant_reader(as_timespec, AWS::DSQL::Timespec)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DSQL::Timespec.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Timestamp | Variants::Timespec | Unknown

    define_variant_factories(
      {timestamp, Timestamp, ::Time},
      {timespec, Timespec, AWS::DSQL::Timespec},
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
                 when "timestamp" then Variants::Timestamp.new(pull)
                 when "timespec"  then Variants::Timespec.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PointInTimeTarget",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PointInTimeTarget",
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
              in Variants::Timestamp then "timestamp"
              in Variants::Timespec  then "timespec"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DSQL::PointInTimeTarget::Unknown"))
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
        pull.read_array { arr << ::AWS::DSQL::PointInTimeTarget.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DSQL::PointInTimeTarget.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DSQL::PointInTimeTarget.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DSQL::PointInTimeTarget.to_json(__v, json) } }
        end
      end
    end
  end

  class PutClusterPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    # **Required.**
    # The resource-based policy document to attach to the cluster. This
    # should be a valid JSON policy document that defines permissions and
    # conditions.
    member policy : ::String, "policy", required: true

    # A flag that allows you to bypass the policy lockout safety check. When
    # set to true, this parameter allows you to apply a policy that might
    # lock you out of the cluster. Use with caution.
    member bypass_policy_lockout_safety_check : ::Bool, "bypassPolicyLockoutSafetyCheck"

    # The expected version of the current policy. This parameter ensures
    # that you're updating the correct version of the policy and helps
    # prevent concurrent modification conflicts.
    member expected_policy_version : ::String, "expectedPolicyVersion"

    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class PutClusterPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version of the policy after it has been updated or created.
    member policy_version : ::String, "policyVersion", required: true

    define_shape_methods
  end

  # Contains a cluster's point-in-time recovery settings and recovery
  # window. You can recover a cluster to any point from
  # `earliestRecoverableTime` to the current time. For a `DELETING` or
  # `DELETED` cluster, that range ends at `deletionTime`. After you delete a
  # cluster, you can recover it until `recoverableUntil`.
  class RecoveryDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of days that you can recover the cluster to an earlier
    # point in time. A value of 0 means that the cluster is opted out of
    # point-in-time recovery.
    member recovery_period_in_days : ::Int32, "recoveryPeriodInDays", required: true

    # The earliest point in time that you can recover the cluster to. Absent
    # when `recoveryPeriodInDays` is 0, and absent until the cluster first
    # becomes `ACTIVE`.
    member earliest_recoverable_time : ::Time, "earliestRecoverableTime", converter: AWS::JSON::EpochSecondsConverter

    # The time until which you can restore a deleted cluster: its deletion
    # time plus its recovery period. After this time, Aurora DSQL
    # permanently deletes the cluster. Present only when the status is
    # `DELETING` or `DELETED` and the cluster can still be recovered.
    member recoverable_until : ::Time, "recoverableUntil", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The resource ID could not be found.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The resource type could not be found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The resource could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service exception for exceeding a quota.
    member message : ::String, "message"

    # **Required.**
    # The resource ID exceeds a quota.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The resource type exceeds a quota.
    member resource_type : ::String, "resourceType"

    # **Required.**
    # The request exceeds a service quota.
    member service_code : ::String, "serviceCode"

    # **Required.**
    # The service exceeds a quota.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The service limit was exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Stream status reason with error and timestamp.
  class StatusReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code for the stream failure.
    member error : (AWS::DSQL::StreamFailureErrorCode | ::String), "error", converter: AWS::DSQL::Converters::StreamFailureErrorCode, required: true

    # **Required.**
    # The timestamp when the status was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Error codes for stream failures.
  #
  # KINESIS_THROUGHPUT_EXCEEDED
  #
  # The Kinesis stream throughput limit was exceeded.
  #
  # KINESIS_STREAM_NOT_FOUND
  #
  # The specified Kinesis stream was not found.
  #
  # ROLE_ACCESS_DENIED
  #
  # Access was denied for the specified IAM role.
  #
  # KINESIS_ACCESS_DENIED
  #
  # Access to the Kinesis stream was denied.
  #
  # KINESIS_KMS_ACCESS_DENIED
  #
  # Access to the KMS key for the Kinesis stream was denied.
  #
  # KINESIS_OVERSIZE_RECORD
  #
  # A record exceeded the Kinesis stream size limit.
  #
  # CLUSTER_CMK_INACCESSIBLE
  #
  # The cluster's customer-managed key is inaccessible.
  #
  # INTERNAL_ERROR
  #
  # An internal error occurred.
  ::AWS::Core.define_aws_enum(::AWS::DSQL::StreamFailureErrorCode, StreamFailureErrorCode,
    {KinesisThroughputExceeded, "KINESIS_THROUGHPUT_EXCEEDED", ""},
    {KinesisStreamNotFound, "KINESIS_STREAM_NOT_FOUND", ""},
    {RoleAccessDenied, "ROLE_ACCESS_DENIED", ""},
    {KinesisAccessDenied, "KINESIS_ACCESS_DENIED", ""},
    {KinesisKmsAccessDenied, "KINESIS_KMS_ACCESS_DENIED", ""},
    {KinesisOversizeRecord, "KINESIS_OVERSIZE_RECORD", ""},
    {ClusterCmkInaccessible, "CLUSTER_CMK_INACCESSIBLE", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  # Stream record format.
  #
  # JSON
  #
  # Stream records are formatted as JSON.
  ::AWS::Core.define_aws_enum(::AWS::DSQL::StreamFormat, StreamFormat,
    {Json, "JSON", ""},
  )

  # Stream ordering mode.
  #
  # UNORDERED
  #
  # Changes are streamed without ordering guarantees.
  ::AWS::Core.define_aws_enum(::AWS::DSQL::StreamOrdering, StreamOrdering,
    {Unordered, "UNORDERED", ""},
  )

  # The current status of a stream.
  #
  # CREATING
  #
  # The stream is being created.
  #
  # ACTIVE
  #
  # The stream is active and processing changes.
  #
  # DELETING
  #
  # The stream is being deleted.
  #
  # DELETED
  #
  # The stream has been deleted.
  #
  # FAILED
  #
  # The stream has failed.
  #
  # IMPAIRED
  #
  # The stream is impaired and may not be processing changes correctly.
  ::AWS::Core.define_aws_enum(::AWS::DSQL::StreamStatus, StreamStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {Failed, "FAILED", ""},
    {Impaired, "IMPAIRED", ""},
  )

  # Summary information about a stream.
  class StreamSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the cluster.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    # **Required.**
    # The ID of the stream.
    member stream_identifier : ::String, "streamIdentifier", required: true

    # **Required.**
    # The ARN of the stream.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The timestamp when the stream was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the stream.
    member status : (AWS::DSQL::StreamStatus | ::String), "status", converter: AWS::DSQL::Converters::StreamStatus, required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource that you want to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A map of key and value pairs to use to tag your resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # Target definition for stream destination.
  module TargetDefinition
    module Readers
      define_variant_readers(
        {as_kinesis, Variants::Kinesis, AWS::DSQL::KinesisTargetDefinition},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Kinesis stream target configuration.
      class Kinesis
        getter value : AWS::DSQL::KinesisTargetDefinition

        def initialize(@value : AWS::DSQL::KinesisTargetDefinition)
        end

        include Readers
        override_variant_reader(as_kinesis, AWS::DSQL::KinesisTargetDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DSQL::KinesisTargetDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Kinesis | Unknown

    define_variant_factories(
      {kinesis, Kinesis, AWS::DSQL::KinesisTargetDefinition},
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
                 when "kinesis" then Variants::Kinesis.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TargetDefinition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TargetDefinition",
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
              in Variants::Kinesis then "kinesis"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DSQL::TargetDefinition::Unknown"))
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
        pull.read_array { arr << ::AWS::DSQL::TargetDefinition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DSQL::TargetDefinition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DSQL::TargetDefinition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DSQL::TargetDefinition.to_json(__v, json) } }
        end
      end
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The message that the request was denied due to request throttling.
    member message : ::String, "message"

    # The request exceeds a service quota.
    member service_code : ::String, "serviceCode"

    # The request exceeds a request rate quota.
    member quota_code : ::String, "quotaCode"

    # The request exceeds a request rate quota. Retry after seconds.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  # Specifies a point in time to nanosecond precision, as a number of whole
  # seconds since the Unix epoch (1970-01-01T00:00:00Z) plus a number of
  # nanoseconds within that second. Use it when you need finer precision
  # than a timestamp.
  class Timespec
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The number of whole seconds since the Unix epoch
    # (1970-01-01T00:00:00Z). The maximum value is 9999-12-31T23:59:59Z.
    member seconds : ::Int64, "seconds", required: true

    # The number of nanoseconds after `seconds`. The default is 0.
    member nanoseconds : ::Int32, "nanoseconds", default: 0

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource from which to remove tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The array of keys of the tags that you want to remove.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UpdateClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the cluster you want to update.
    member identifier : ::String, "identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "identifier"}

    # Specifies whether to enable deletion protection in your cluster.
    member deletion_protection_enabled : ::Bool, "deletionProtectionEnabled"

    # The KMS key that encrypts and protects the data on your cluster. You
    # can specify the ARN, ID, or alias of an existing key or have Amazon
    # Web Services create a default key for you.
    #
    # To switch to the key owned by Amazon Web Services, specify the
    # reserved value `AWS_OWNED_KMS_KEY`.
    member kms_encryption_key : ::String, "kmsEncryptionKey"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully. The subsequent retries with the same
    # client token return the result from the original successful request
    # and they have no additional effect.
    #
    # If you don't specify a client token, the Amazon Web Services SDK
    # automatically generates one.
    member client_token : ::String, "clientToken"

    # The new multi-Region cluster configuration settings to be applied
    # during an update operation.
    member multi_region_properties : AWS::DSQL::MultiRegionProperties, "multiRegionProperties"

    # The number of days that you can recover the cluster to an earlier
    # point in time. To opt the cluster out of point-in-time recovery,
    # specify 0. If you omit this parameter, the recovery period doesn't
    # change.
    #
    # You can't specify a value greater than 0 for an ephemeral cluster.
    member recovery_period_in_days : ::Int32, "recoveryPeriodInDays"

    # The complete set of metric groups to enable for advanced monitoring on
    # the cluster. This list replaces the current set, so any metric group
    # that you don't include is disabled. To disable all metric groups,
    # specify an empty list (`[]`). If you omit this parameter, the current
    # setting doesn't change.
    #
    # To view the metric groups enabled on a cluster, use *GetCluster*.
    member metric_groups : ::Array(AWS::DSQL::MetricGroupRequest), "metricGroups"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The details of the cluster after it has been updated.
  class UpdateClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the cluster to update.
    member identifier : ::String, "identifier", required: true

    # **Required.**
    # The ARN of the updated cluster.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the updated cluster.
    member status : (AWS::DSQL::ClusterStatus | ::String), "status", converter: AWS::DSQL::Converters::ClusterStatus, required: true

    # **Required.**
    # The time of when the cluster was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The reason for the validation exception.
    member reason : (AWS::DSQL::ValidationExceptionReason | ::String), "reason", converter: AWS::DSQL::Converters::ValidationExceptionReason

    # A list of fields that didn't validate.
    member field_list : ::Array(AWS::DSQL::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input failed to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Stores information about a field passed inside a request that resulted
  # in an validation error.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field.
    member name : ::String, "name", required: true

    # **Required.**
    # A message describing why this field failed validation.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # The reason for the validation exception.
  ::AWS::Core.define_aws_enum(::AWS::DSQL::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {DeletionProtectionEnabled, "deletionProtectionEnabled", ""},
    {Other, "other", ""},
  )

  # The action for a major version of a cluster. The following actions are
  # available:
  #
  # DEFAULT
  #
  # The version accepts connections and is the default for new connections.
  #
  # ALLOW
  #
  # The version accepts connections that request it, but isn't the default.
  #
  # DRAIN
  #
  # The version stops accepting new connections and ends existing
  # connections.
  #
  # CANCEL
  #
  # Aurora DSQL removes the version because the upgrade to it was canceled.
  #
  # DECOMMISSION
  #
  # Aurora DSQL retires the version permanently.
  ::AWS::Core.define_aws_enum(::AWS::DSQL::VersionAction, VersionAction,
    {Default, "DEFAULT", "The version accepts connections and is the default for new connections."},
    {Allow, "ALLOW", "The version accepts connections that request it, but isn't the default."},
    {Drain, "DRAIN", "The version stops accepting new connections and ends existing connections."},
    {Cancel, "CANCEL", "Aurora DSQL removes the version because the upgrade to it was canceled."},
    {Decommission, "DECOMMISSION", "Aurora DSQL retires the version permanently."},
  )

  # A major version of a cluster, with the most recent action for that
  # version and the status of the action.
  class VersionEntryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The major version, such as `MVR.2026.1`.
    member version : ::String, "version", required: true

    # **Required.**
    # The most recent action for the version. The following actions are
    # available:
    #
    # DEFAULT
    #
    # The version accepts connections and is the default for new
    # connections.
    #
    # ALLOW
    #
    # The version accepts connections that request it, but isn't the
    # default.
    #
    # DRAIN
    #
    # The version stops accepting new connections and ends existing
    # connections.
    #
    # CANCEL
    #
    # Aurora DSQL removes the version because the upgrade to it was
    # canceled.
    #
    # DECOMMISSION
    #
    # Aurora DSQL retires the version permanently.
    member action : (AWS::DSQL::VersionAction | ::String), "action", converter: AWS::DSQL::Converters::VersionAction, required: true

    # **Required.**
    # The status of the action. The following statuses are available:
    #
    # IN_PROGRESS
    #
    # The action is in progress.
    #
    # PENDING_MULTI_REGION_SYNC
    #
    # In a multi-Region cluster, the action is waiting for the peer
    # clusters.
    #
    # COMPLETE
    #
    # The action is complete.
    #
    # FAILED
    #
    # The action failed.
    member status : (AWS::DSQL::VersionStatus | ::String), "status", converter: AWS::DSQL::Converters::VersionStatus, required: true

    # More information about the status, such as why the action failed.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # The status of the most recent action for a major version of a cluster.
  # The following statuses are available:
  #
  # IN_PROGRESS
  #
  # The action is in progress.
  #
  # PENDING_MULTI_REGION_SYNC
  #
  # In a multi-Region cluster, the action is waiting for the peer clusters.
  #
  # COMPLETE
  #
  # The action is complete.
  #
  # FAILED
  #
  # The action failed.
  ::AWS::Core.define_aws_enum(::AWS::DSQL::VersionStatus, VersionStatus,
    {InProgress, "IN_PROGRESS", "The action is in progress."},
    {PendingMultiRegionSync, "PENDING_MULTI_REGION_SYNC", "In a multi-Region cluster, the action is waiting for the peer clusters."},
    {Complete, "COMPLETE", "The action is complete."},
    {Failed, "FAILED", "The action failed."},
  )
end
