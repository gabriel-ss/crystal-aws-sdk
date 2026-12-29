require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::DocDBElastic
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An error message explaining why access was denied.
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception that occurs when there are not sufficient permissions to
  # perform an action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  class ApplyPendingMaintenanceActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon DocumentDB Amazon Resource Name (ARN) of the resource to
    # which the pending maintenance action applies.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The pending maintenance action to apply to the resource.
    #
    # Valid actions are:
    #
    # - `ENGINE_UPDATE`
    # - `ENGINE_UPGRADE`
    # - `SECURITY_UPDATE`
    # - `OS_UPDATE`
    # - `MASTER_USER_PASSWORD_UPDATE`
    member apply_action : ::String, "applyAction", required: true

    # **Required.**
    # A value that specifies the type of opt-in request, or undoes an opt-in
    # request. An opt-in request of type `IMMEDIATE` can't be undone.
    member opt_in_type : (AWS::DocDBElastic::OptInType | ::String), "optInType", converter: AWS::DocDBElastic::Converters::OptInType, required: true

    # A specific date to apply the pending maintenance action. Required if
    # opt-in-type is `APPLY_ON`. Format: `yyyy/MM/dd HH:mm-yyyy/MM/dd HH:mm`
    member apply_on : ::String, "applyOn"

    define_shape_methods
  end

  class ApplyPendingMaintenanceActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output of the pending maintenance action being applied.
    member resource_pending_maintenance_action : AWS::DocDBElastic::ResourcePendingMaintenanceAction, "resourcePendingMaintenanceAction", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DocDBElastic::Auth, Auth,
    {PlainText, "PLAIN_TEXT", ""},
    {SecretArn, "SECRET_ARN", ""},
  )

  # Returns information about a specific elastic cluster.
  class Cluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the elastic cluster.
    member cluster_name : ::String, "clusterName", required: true

    # **Required.**
    # The ARN identifier of the elastic cluster.
    member cluster_arn : ::String, "clusterArn", required: true

    # **Required.**
    # The status of the elastic cluster.
    member status : (AWS::DocDBElastic::Status | ::String), "status", converter: AWS::DocDBElastic::Converters::Status, required: true

    # **Required.**
    # The URL used to connect to the elastic cluster.
    member cluster_endpoint : ::String, "clusterEndpoint", required: true

    # **Required.**
    # The time when the elastic cluster was created in Universal Coordinated
    # Time (UTC).
    member create_time : ::String, "createTime", required: true

    # **Required.**
    # The name of the elastic cluster administrator.
    member admin_user_name : ::String, "adminUserName", required: true

    # **Required.**
    # The authentication type for the elastic cluster.
    member auth_type : (AWS::DocDBElastic::Auth | ::String), "authType", converter: AWS::DocDBElastic::Converters::Auth, required: true

    # **Required.**
    # The number of vCPUs assigned to each elastic cluster shard. Maximum is
    # 64. Allowed values are 2, 4, 8, 16, 32, 64.
    member shard_capacity : ::Int32, "shardCapacity", required: true

    # **Required.**
    # The number of shards assigned to the elastic cluster. Maximum is 32.
    member shard_count : ::Int32, "shardCount", required: true

    # **Required.**
    # A list of EC2 VPC security groups associated with thie elastic
    # cluster.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds", required: true

    # **Required.**
    # The Amazon EC2 subnet IDs for the elastic cluster.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # The weekly time range during which system maintenance can occur, in
    # Universal Coordinated Time (UTC).
    #
    # *Format*: `ddd:hh24:mi-ddd:hh24:mi`
    member preferred_maintenance_window : ::String, "preferredMaintenanceWindow", required: true

    # **Required.**
    # The KMS key identifier to use to encrypt the elastic cluster.
    member kms_key_id : ::String, "kmsKeyId", required: true

    # The total number of shards in the cluster.
    member shards : ::Array(AWS::DocDBElastic::Shard), "shards"

    # The number of days for which automatic snapshots are retained.
    member backup_retention_period : ::Int32, "backupRetentionPeriod"

    # The daily time range during which automated backups are created if
    # automated backups are enabled, as determined by
    # `backupRetentionPeriod`.
    member preferred_backup_window : ::String, "preferredBackupWindow"

    # The number of replica instances applying to all shards in the cluster.
    # A `shardInstanceCount` value of 1 means there is one writer instance,
    # and any additional instances are replicas that can be used for reads
    # and to improve availability.
    member shard_instance_count : ::Int32, "shardInstanceCount"

    define_shape_methods
  end

  # A list of Amazon DocumentDB elastic clusters.
  class ClusterInList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the elastic cluster.
    member cluster_name : ::String, "clusterName", required: true

    # **Required.**
    # The ARN identifier of the elastic cluster.
    member cluster_arn : ::String, "clusterArn", required: true

    # **Required.**
    # The status of the elastic cluster.
    member status : (AWS::DocDBElastic::Status | ::String), "status", converter: AWS::DocDBElastic::Converters::Status, required: true

    define_shape_methods
  end

  # Returns information about a specific elastic cluster snapshot.
  class ClusterSnapshot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon EC2 subnet IDs for the elastic cluster.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # The name of the elastic cluster snapshot.
    member snapshot_name : ::String, "snapshotName", required: true

    # **Required.**
    # The ARN identifier of the elastic cluster snapshot.
    member snapshot_arn : ::String, "snapshotArn", required: true

    # **Required.**
    # The time when the elastic cluster snapshot was created in Universal
    # Coordinated Time (UTC).
    member snapshot_creation_time : ::String, "snapshotCreationTime", required: true

    # **Required.**
    # The ARN identifier of the elastic cluster.
    member cluster_arn : ::String, "clusterArn", required: true

    # **Required.**
    # The time when the elastic cluster was created in Universal Coordinated
    # Time (UTC).
    member cluster_creation_time : ::String, "clusterCreationTime", required: true

    # **Required.**
    # The status of the elastic cluster snapshot.
    member status : (AWS::DocDBElastic::Status | ::String), "status", converter: AWS::DocDBElastic::Converters::Status, required: true

    # **Required.**
    # A list of EC2 VPC security groups to associate with the elastic
    # cluster.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds", required: true

    # **Required.**
    # The name of the elastic cluster administrator.
    member admin_user_name : ::String, "adminUserName", required: true

    # **Required.**
    # The KMS key identifier is the Amazon Resource Name (ARN) for the KMS
    # encryption key. If you are creating a cluster using the same Amazon
    # account that owns this KMS encryption key, you can use the KMS key
    # alias instead of the ARN as the KMS encryption key. If an encryption
    # key is not specified here, Amazon DocumentDB uses the default
    # encryption key that KMS creates for your account. Your account has a
    # different default encryption key for each Amazon Region.
    member kms_key_id : ::String, "kmsKeyId", required: true

    # The type of cluster snapshots to be returned. You can specify one of
    # the following values:
    #
    # - `automated` - Return all cluster snapshots that Amazon DocumentDB
    #   has automatically created for your Amazon Web Services account.
    # - `manual` - Return all cluster snapshots that you have manually
    #   created for your Amazon Web Services account.
    member snapshot_type : (AWS::DocDBElastic::SnapshotType | ::String), "snapshotType", converter: AWS::DocDBElastic::Converters::SnapshotType

    define_shape_methods
  end

  # A list of elastic cluster snapshots.
  class ClusterSnapshotInList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the elastic cluster snapshot.
    member snapshot_name : ::String, "snapshotName", required: true

    # **Required.**
    # The ARN identifier of the elastic cluster snapshot.
    member snapshot_arn : ::String, "snapshotArn", required: true

    # **Required.**
    # The ARN identifier of the elastic cluster.
    member cluster_arn : ::String, "clusterArn", required: true

    # **Required.**
    # The status of the elastic cluster snapshot.
    member status : (AWS::DocDBElastic::Status | ::String), "status", converter: AWS::DocDBElastic::Converters::Status, required: true

    # **Required.**
    # The time when the elastic cluster snapshot was created in Universal
    # Coordinated Time (UTC).
    member snapshot_creation_time : ::String, "snapshotCreationTime", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource where there was an access conflict.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource where there was an access conflict.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # There was an access conflict.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CopyClusterSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) identifier of the elastic cluster
    # snapshot.
    member snapshot_arn : ::String, "snapshotArn", ignore_serialize: true, required: true, http: {location: :label, wire: "snapshotArn"}

    # **Required.**
    # The identifier of the new elastic cluster snapshot to create from the
    # source cluster snapshot. This parameter is not case sensitive.
    #
    # Constraints:
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens.
    # - The first character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    #
    # Example: `elastic-cluster-snapshot-5`
    member target_snapshot_name : ::String, "targetSnapshotName", required: true

    # The Amazon Web Services KMS key ID for an encrypted elastic cluster
    # snapshot. The Amazon Web Services KMS key ID is the Amazon Resource
    # Name (ARN), Amazon Web Services KMS key identifier, or the Amazon Web
    # Services KMS key alias for the Amazon Web Services KMS encryption key.
    #
    # If you copy an encrypted elastic cluster snapshot from your Amazon Web
    # Services account, you can specify a value for `KmsKeyId` to encrypt
    # the copy with a new Amazon Web ServicesS KMS encryption key. If you
    # don't specify a value for `KmsKeyId`, then the copy of the elastic
    # cluster snapshot is encrypted with the same `AWS` KMS key as the
    # source elastic cluster snapshot.
    #
    # To copy an encrypted elastic cluster snapshot to another Amazon Web
    # Services region, set `KmsKeyId` to the Amazon Web Services KMS key ID
    # that you want to use to encrypt the copy of the elastic cluster
    # snapshot in the destination region. Amazon Web Services KMS encryption
    # keys are specific to the Amazon Web Services region that they are
    # created in, and you can't use encryption keys from one Amazon Web
    # Services region in another Amazon Web Services region.
    #
    # If you copy an unencrypted elastic cluster snapshot and specify a
    # value for the `KmsKeyId` parameter, an error is returned.
    member kms_key_id : ::String, "kmsKeyId"

    # Set to `true` to copy all tags from the source cluster snapshot to the
    # target elastic cluster snapshot. The default is `false`.
    member copy_tags : ::Bool, "copyTags"

    # The tags to be assigned to the elastic cluster snapshot.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CopyClusterSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member snapshot : AWS::DocDBElastic::ClusterSnapshot, "snapshot", required: true

    define_shape_methods
  end

  class CreateClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the new elastic cluster. This parameter is stored as a
    # lowercase string.
    #
    # *Constraints*:
    #
    # - Must contain from 1 to 63 letters, numbers, or hyphens.
    # - The first character must be a letter.
    # - Cannot end with a hyphen or contain two consecutive hyphens.
    #
    # *Example*: `my-cluster`
    member cluster_name : ::String, "clusterName", required: true

    # **Required.**
    # The authentication type used to determine where to fetch the password
    # used for accessing the elastic cluster. Valid types are `PLAIN_TEXT`
    # or `SECRET_ARN`.
    member auth_type : (AWS::DocDBElastic::Auth | ::String), "authType", converter: AWS::DocDBElastic::Converters::Auth, required: true

    # **Required.**
    # The name of the Amazon DocumentDB elastic clusters administrator.
    #
    # *Constraints*:
    #
    # - Must be from 1 to 63 letters or numbers.
    # - The first character must be a letter.
    # - Cannot be a reserved word.
    member admin_user_name : ::String, "adminUserName", required: true

    # **Required.**
    # The password for the Amazon DocumentDB elastic clusters administrator.
    # The password can contain any printable ASCII characters.
    #
    # *Constraints*:
    #
    # - Must contain from 8 to 100 characters.
    # - Cannot contain a forward slash (/), double quote ("), or the "at"
    #   symbol (@).
    member admin_user_password : ::String, "adminUserPassword", required: true

    # **Required.**
    # The number of vCPUs assigned to each elastic cluster shard. Maximum is
    # 64. Allowed values are 2, 4, 8, 16, 32, 64.
    member shard_capacity : ::Int32, "shardCapacity", required: true

    # **Required.**
    # The number of shards assigned to the elastic cluster. Maximum is 32.
    member shard_count : ::Int32, "shardCount", required: true

    # A list of EC2 VPC security groups to associate with the new elastic
    # cluster.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds"

    # The Amazon EC2 subnet IDs for the new elastic cluster.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The KMS key identifier to use to encrypt the new elastic cluster.
    #
    # The KMS key identifier is the Amazon Resource Name (ARN) for the KMS
    # encryption key. If you are creating a cluster using the same Amazon
    # account that owns this KMS encryption key, you can use the KMS key
    # alias instead of the ARN as the KMS encryption key.
    #
    # If an encryption key is not specified, Amazon DocumentDB uses the
    # default encryption key that KMS creates for your account. Your account
    # has a different default encryption key for each Amazon Region.
    member kms_key_id : ::String, "kmsKeyId"

    # The client token for the elastic cluster.
    member client_token : ::String, "clientToken"

    # The weekly time range during which system maintenance can occur, in
    # Universal Coordinated Time (UTC).
    #
    # *Format*: `ddd:hh24:mi-ddd:hh24:mi`
    #
    # *Default*: a 30-minute window selected at random from an 8-hour block
    # of time for each Amazon Web Services Region, occurring on a random day
    # of the week.
    #
    # *Valid days*: Mon, Tue, Wed, Thu, Fri, Sat, Sun
    #
    # *Constraints*: Minimum 30-minute window.
    member preferred_maintenance_window : ::String, "preferredMaintenanceWindow"

    # The tags to be assigned to the new elastic cluster.
    member tags : ::Hash(::String, ::String), "tags"

    # The number of days for which automatic snapshots are retained.
    member backup_retention_period : ::Int32, "backupRetentionPeriod"

    # The daily time range during which automated backups are created if
    # automated backups are enabled, as determined by the
    # `backupRetentionPeriod`.
    member preferred_backup_window : ::String, "preferredBackupWindow"

    # The number of replica instances applying to all shards in the elastic
    # cluster. A `shardInstanceCount` value of 1 means there is one writer
    # instance, and any additional instances are replicas that can be used
    # for reads and to improve availability.
    member shard_instance_count : ::Int32, "shardInstanceCount"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster_name="
      @cluster_name.inspect(io)
      io << ", auth_type="
      @auth_type.inspect(io)
      io << ", admin_user_name="
      @admin_user_name.inspect(io)
      io << ", admin_user_password="
      io << "[REDACTED]"
      io << ", shard_capacity="
      @shard_capacity.inspect(io)
      io << ", shard_count="
      @shard_count.inspect(io)
      io << ", vpc_security_group_ids="
      @vpc_security_group_ids.inspect(io)
      io << ", subnet_ids="
      @subnet_ids.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", preferred_maintenance_window="
      @preferred_maintenance_window.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", backup_retention_period="
      @backup_retention_period.inspect(io)
      io << ", preferred_backup_window="
      @preferred_backup_window.inspect(io)
      io << ", shard_instance_count="
      @shard_instance_count.inspect(io)
      io << ">"
    end
  end

  class CreateClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The new elastic cluster that has been created.
    member cluster : AWS::DocDBElastic::Cluster, "cluster", required: true

    define_shape_methods
  end

  class CreateClusterSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN identifier of the elastic cluster of which you want to create
    # a snapshot.
    member cluster_arn : ::String, "clusterArn", required: true

    # **Required.**
    # The name of the new elastic cluster snapshot.
    member snapshot_name : ::String, "snapshotName", required: true

    # The tags to be assigned to the new elastic cluster snapshot.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateClusterSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns information about the new elastic cluster snapshot.
    member snapshot : AWS::DocDBElastic::ClusterSnapshot, "snapshot", required: true

    define_shape_methods
  end

  class DeleteClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN identifier of the elastic cluster that is to be deleted.
    member cluster_arn : ::String, "clusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterArn"}

    define_shape_methods
  end

  class DeleteClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns information about the newly deleted elastic cluster.
    member cluster : AWS::DocDBElastic::Cluster, "cluster", required: true

    define_shape_methods
  end

  class DeleteClusterSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN identifier of the elastic cluster snapshot that is to be
    # deleted.
    member snapshot_arn : ::String, "snapshotArn", ignore_serialize: true, required: true, http: {location: :label, wire: "snapshotArn"}

    define_shape_methods
  end

  class DeleteClusterSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns information about the newly deleted elastic cluster snapshot.
    member snapshot : AWS::DocDBElastic::ClusterSnapshot, "snapshot", required: true

    define_shape_methods
  end

  class GetClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN identifier of the elastic cluster.
    member cluster_arn : ::String, "clusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterArn"}

    define_shape_methods
  end

  class GetClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns information about a specific elastic cluster.
    member cluster : AWS::DocDBElastic::Cluster, "cluster", required: true

    define_shape_methods
  end

  class GetClusterSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN identifier of the elastic cluster snapshot.
    member snapshot_arn : ::String, "snapshotArn", ignore_serialize: true, required: true, http: {location: :label, wire: "snapshotArn"}

    define_shape_methods
  end

  class GetClusterSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns information about a specific elastic cluster snapshot.
    member snapshot : AWS::DocDBElastic::ClusterSnapshot, "snapshot", required: true

    define_shape_methods
  end

  class GetPendingMaintenanceActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Retrieves pending maintenance actions for a specific Amazon Resource
    # Name (ARN).
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class GetPendingMaintenanceActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provides information about a pending maintenance action for a
    # resource.
    member resource_pending_maintenance_action : AWS::DocDBElastic::ResourcePendingMaintenanceAction, "resourcePendingMaintenanceAction", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # There was an internal server error.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListClusterSnapshotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN identifier of the elastic cluster.
    member cluster_arn : ::String, "clusterArn", ignore_serialize: true, http: {location: :query, wire: "clusterArn"}

    # A pagination token provided by a previous request. If this parameter
    # is specified, the response includes only records beyond this token, up
    # to the value specified by `max-results`.
    #
    # If there is no more data in the responce, the `nextToken` will not be
    # returned.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of elastic cluster snapshot results to receive in
    # the response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The type of cluster snapshots to be returned. You can specify one of
    # the following values:
    #
    # - `automated` - Return all cluster snapshots that Amazon DocumentDB
    #   has automatically created for your Amazon Web Services account.
    # - `manual` - Return all cluster snapshots that you have manually
    #   created for your Amazon Web Services account.
    member snapshot_type : ::String, "snapshotType", ignore_serialize: true, http: {location: :query, wire: "snapshotType"}

    define_shape_methods
  end

  class ListClusterSnapshotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of snapshots for a specified elastic cluster.
    member snapshots : ::Array(AWS::DocDBElastic::ClusterSnapshotInList), "snapshots"

    # A pagination token provided by a previous request. If this parameter
    # is specified, the response includes only records beyond this token, up
    # to the value specified by `max-results`.
    #
    # If there is no more data in the responce, the `nextToken` will not be
    # returned.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListClustersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A pagination token provided by a previous request. If this parameter
    # is specified, the response includes only records beyond this token, up
    # to the value specified by `max-results`.
    #
    # If there is no more data in the responce, the `nextToken` will not be
    # returned.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of elastic cluster snapshot results to receive in
    # the response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListClustersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of Amazon DocumentDB elastic clusters.
    member clusters : ::Array(AWS::DocDBElastic::ClusterInList), "clusters"

    # A pagination token provided by a previous request. If this parameter
    # is specified, the response includes only records beyond this token, up
    # to the value specified by `max-results`.
    #
    # If there is no more data in the responce, the `nextToken` will not be
    # returned.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPendingMaintenanceActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional pagination token provided by a previous request. If this
    # parameter is specified, the response includes only records beyond the
    # marker, up to the value specified by `maxResults`.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to include in the response. If more
    # records exist than the specified `maxResults` value, a pagination
    # token (marker) is included in the response so that the remaining
    # results can be retrieved.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListPendingMaintenanceActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provides information about a pending maintenance action for a
    # resource.
    member resource_pending_maintenance_actions : ::Array(AWS::DocDBElastic::ResourcePendingMaintenanceAction), "resourcePendingMaintenanceActions", required: true

    # An optional pagination token provided by a previous request. If this
    # parameter is displayed, the responses will include only records beyond
    # the marker, up to the value specified by `maxResults`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN identifier of the elastic cluster resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags for the specified elastic cluster resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DocDBElastic::OptInType, OptInType,
    {Immediate, "IMMEDIATE", ""},
    {NextMaintenance, "NEXT_MAINTENANCE", ""},
    {ApplyOn, "APPLY_ON", ""},
    {UndoOptIn, "UNDO_OPT_IN", ""},
  )

  # Retrieves the details of maintenance actions that are pending.
  class PendingMaintenanceActionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Displays the specific action of a pending maintenance action.
    member action : ::String, "action", required: true

    # Displays the date of the maintenance window when the action is
    # applied. The maintenance action is applied to the resource during its
    # first maintenance window after this date. If this date is specified,
    # any `NEXT_MAINTENANCE` `optInType` requests are ignored.
    member auto_applied_after_date : ::String, "autoAppliedAfterDate"

    # Displays the date when the maintenance action is automatically
    # applied. The maintenance action is applied to the resource on this
    # date regardless of the maintenance window for the resource. If this
    # date is specified, any `IMMEDIATE` `optInType` requests are ignored.
    member forced_apply_date : ::String, "forcedApplyDate"

    # Displays the type of `optInType` request that has been received for
    # the resource.
    member opt_in_status : ::String, "optInStatus"

    # Displays the effective date when the pending maintenance action is
    # applied to the resource.
    member current_apply_date : ::String, "currentApplyDate"

    # Displays a description providing more detail about the maintenance
    # action.
    member description : ::String, "description"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An error message describing the failure.
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource that could not be located.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource that could not be found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The specified resource could not be located.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Provides information about a pending maintenance action for a resource.
  class ResourcePendingMaintenanceAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon DocumentDB Amazon Resource Name (ARN) of the resource to
    # which the pending maintenance action applies.
    member resource_arn : ::String, "resourceArn"

    # Provides information about a pending maintenance action for a
    # resource.
    member pending_maintenance_action_details : ::Array(AWS::DocDBElastic::PendingMaintenanceActionDetails), "pendingMaintenanceActionDetails"

    define_shape_methods
  end

  class RestoreClusterFromSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the elastic cluster.
    member cluster_name : ::String, "clusterName", required: true

    # **Required.**
    # The ARN identifier of the elastic cluster snapshot.
    member snapshot_arn : ::String, "snapshotArn", ignore_serialize: true, required: true, http: {location: :label, wire: "snapshotArn"}

    # A list of EC2 VPC security groups to associate with the elastic
    # cluster.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds"

    # The Amazon EC2 subnet IDs for the elastic cluster.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The KMS key identifier to use to encrypt the new Amazon DocumentDB
    # elastic clusters cluster.
    #
    # The KMS key identifier is the Amazon Resource Name (ARN) for the KMS
    # encryption key. If you are creating a cluster using the same Amazon
    # account that owns this KMS encryption key, you can use the KMS key
    # alias instead of the ARN as the KMS encryption key.
    #
    # If an encryption key is not specified here, Amazon DocumentDB uses the
    # default encryption key that KMS creates for your account. Your account
    # has a different default encryption key for each Amazon Region.
    member kms_key_id : ::String, "kmsKeyId"

    # A list of the tag names to be assigned to the restored elastic
    # cluster, in the form of an array of key-value pairs in which the key
    # is the tag name and the value is the key value.
    member tags : ::Hash(::String, ::String), "tags"

    # The capacity of each shard in the new restored elastic cluster.
    member shard_capacity : ::Int32, "shardCapacity"

    # The number of replica instances applying to all shards in the elastic
    # cluster. A `shardInstanceCount` value of 1 means there is one writer
    # instance, and any additional instances are replicas that can be used
    # for reads and to improve availability.
    member shard_instance_count : ::Int32, "shardInstanceCount"

    define_shape_methods
  end

  class RestoreClusterFromSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns information about a the restored elastic cluster.
    member cluster : AWS::DocDBElastic::Cluster, "cluster", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The service quota for the action was exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The name of the shard.
  class Shard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the shard.
    member shard_id : ::String, "shardId", required: true

    # **Required.**
    # The time when the shard was created in Universal Coordinated Time
    # (UTC).
    member create_time : ::String, "createTime", required: true

    # **Required.**
    # The current status of the shard.
    member status : (AWS::DocDBElastic::Status | ::String), "status", converter: AWS::DocDBElastic::Converters::Status, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DocDBElastic::SnapshotType, SnapshotType,
    {Manual, "MANUAL", ""},
    {Automated, "AUTOMATED", ""},
  )

  class StartClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN identifier of the elastic cluster.
    member cluster_arn : ::String, "clusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterArn"}

    define_shape_methods
  end

  class StartClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member cluster : AWS::DocDBElastic::Cluster, "cluster", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DocDBElastic::Status, Status,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
    {VpcEndpointLimitExceeded, "VPC_ENDPOINT_LIMIT_EXCEEDED", ""},
    {IpAddressLimitExceeded, "IP_ADDRESS_LIMIT_EXCEEDED", ""},
    {InvalidSecurityGroupId, "INVALID_SECURITY_GROUP_ID", ""},
    {InvalidSubnetId, "INVALID_SUBNET_ID", ""},
    {InaccessibleEncryptionCreds, "INACCESSIBLE_ENCRYPTION_CREDS", ""},
    {InaccessibleSecretArn, "INACCESSIBLE_SECRET_ARN", ""},
    {InaccessibleVpcEndpoint, "INACCESSIBLE_VPC_ENDPOINT", ""},
    {IncompatibleNetwork, "INCOMPATIBLE_NETWORK", ""},
    {Merging, "MERGING", ""},
    {Modifying, "MODIFYING", ""},
    {Splitting, "SPLITTING", ""},
    {Copying, "COPYING", ""},
    {Starting, "STARTING", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {Maintenance, "MAINTENANCE", ""},
    {InaccessibleEncryptionCredentialsRecoverable, "INACCESSIBLE_ENCRYPTION_CREDENTIALS_RECOVERABLE", ""},
  )

  class StopClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN identifier of the elastic cluster.
    member cluster_arn : ::String, "clusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterArn"}

    define_shape_methods
  end

  class StopClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member cluster : AWS::DocDBElastic::Cluster, "cluster", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN identifier of the elastic cluster resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags that are assigned to the elastic cluster resource.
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
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The number of seconds to wait before retrying the operation.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # ThrottlingException will be thrown when request was denied due to
  # request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN identifier of the elastic cluster resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tag keys to be removed from the elastic cluster resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN identifier of the elastic cluster.
    member cluster_arn : ::String, "clusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "clusterArn"}

    # The authentication type used to determine where to fetch the password
    # used for accessing the elastic cluster. Valid types are `PLAIN_TEXT`
    # or `SECRET_ARN`.
    member auth_type : (AWS::DocDBElastic::Auth | ::String), "authType", converter: AWS::DocDBElastic::Converters::Auth

    # The number of vCPUs assigned to each elastic cluster shard. Maximum is
    # 64. Allowed values are 2, 4, 8, 16, 32, 64.
    member shard_capacity : ::Int32, "shardCapacity"

    # The number of shards assigned to the elastic cluster. Maximum is 32.
    member shard_count : ::Int32, "shardCount"

    # A list of EC2 VPC security groups to associate with the elastic
    # cluster.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds"

    # The Amazon EC2 subnet IDs for the elastic cluster.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The password associated with the elastic cluster administrator. This
    # password can contain any printable ASCII character except forward
    # slash (/), double quote ("), or the "at" symbol (@).
    #
    # *Constraints*: Must contain from 8 to 100 characters.
    member admin_user_password : ::String, "adminUserPassword"

    # The client token for the elastic cluster.
    member client_token : ::String, "clientToken"

    # The weekly time range during which system maintenance can occur, in
    # Universal Coordinated Time (UTC).
    #
    # *Format*: `ddd:hh24:mi-ddd:hh24:mi`
    #
    # *Default*: a 30-minute window selected at random from an 8-hour block
    # of time for each Amazon Web Services Region, occurring on a random day
    # of the week.
    #
    # *Valid days*: Mon, Tue, Wed, Thu, Fri, Sat, Sun
    #
    # *Constraints*: Minimum 30-minute window.
    member preferred_maintenance_window : ::String, "preferredMaintenanceWindow"

    # The number of days for which automatic snapshots are retained.
    member backup_retention_period : ::Int32, "backupRetentionPeriod"

    # The daily time range during which automated backups are created if
    # automated backups are enabled, as determined by the
    # `backupRetentionPeriod`.
    member preferred_backup_window : ::String, "preferredBackupWindow"

    # The number of replica instances applying to all shards in the elastic
    # cluster. A `shardInstanceCount` value of 1 means there is one writer
    # instance, and any additional instances are replicas that can be used
    # for reads and to improve availability.
    member shard_instance_count : ::Int32, "shardInstanceCount"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster_arn="
      @cluster_arn.inspect(io)
      io << ", auth_type="
      @auth_type.inspect(io)
      io << ", shard_capacity="
      @shard_capacity.inspect(io)
      io << ", shard_count="
      @shard_count.inspect(io)
      io << ", vpc_security_group_ids="
      @vpc_security_group_ids.inspect(io)
      io << ", subnet_ids="
      @subnet_ids.inspect(io)
      io << ", admin_user_password="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", preferred_maintenance_window="
      @preferred_maintenance_window.inspect(io)
      io << ", backup_retention_period="
      @backup_retention_period.inspect(io)
      io << ", preferred_backup_window="
      @preferred_backup_window.inspect(io)
      io << ", shard_instance_count="
      @shard_instance_count.inspect(io)
      io << ">"
    end
  end

  class UpdateClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns information about the updated elastic cluster.
    member cluster : AWS::DocDBElastic::Cluster, "cluster", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An error message describing the validation exception.
    member message : ::String, "message"

    # **Required.**
    # The reason why the validation exception occurred (one of
    # `unknownOperation`, `cannotParse`, `fieldValidationFailed`, or
    # `other`).
    member reason : (AWS::DocDBElastic::ValidationExceptionReason | ::String), "reason", converter: AWS::DocDBElastic::Converters::ValidationExceptionReason

    # A list of the fields in which the validation exception occurred.
    member field_list : ::Array(AWS::DocDBElastic::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # A structure defining a validation exception.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # A specific field in which a given validation exception occurred.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field where the validation exception occurred.
    member name : ::String, "name", required: true

    # **Required.**
    # An error message describing the validation exception in this field.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DocDBElastic::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )
end
