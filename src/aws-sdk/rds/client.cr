require "../core/clients/query"
require "../core/codecs/http_field"
require "../core/codecs/query"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::RDS
  class Client
    include QueryClient

    def initialize(config = Config.default)
      super("rds", "2014-10-31", config, sdk_id: "RDS")
    end

    # Adds an Aurora DB cluster to a DB cluster group.
    #
    # The DB cluster must use the same database engine as the DB cluster
    # group. The DB cluster's maintenance window can't overlap the backup
    # window of the DB cluster group, and its backup retention period must
    # be at least the backup retention period of the DB cluster group.
    query_operation add_db_cluster_to_db_cluster_group, "AddDBClusterToDBClusterGroup", ::AWS::RDS::AddDBClusterToDBClusterGroupMessage, nil, return_type: Nil,
      errors: [{DBClusterGroupMemberQuotaExceededFault, "DBClusterGroupMemberQuotaExceeded", "DBClusterGroupMemberQuotaExceededFault"}, {DBClusterGroupNotFoundFault, "DBClusterGroupNotFound", "DBClusterGroupNotFoundFault"}, DBClusterNotFoundFault, {InvalidDBClusterGroupStateFault, "InvalidDBClusterGroupState", "InvalidDBClusterGroupStateFault"}, InvalidDBClusterStateFault]

    # Associates an Identity and Access Management (IAM) role with a DB
    # cluster.
    query_operation add_role_to_db_cluster, "AddRoleToDBCluster", ::AWS::RDS::AddRoleToDBClusterMessage, nil, return_type: Nil,
      errors: [DBClusterNotFoundFault, {DBClusterRoleAlreadyExistsFault, "DBClusterRoleAlreadyExists", "DBClusterRoleAlreadyExistsFault"}, {DBClusterRoleQuotaExceededFault, "DBClusterRoleQuotaExceeded", "DBClusterRoleQuotaExceededFault"}, InvalidDBClusterStateFault]

    # Associates an Amazon Web Services Identity and Access Management (IAM)
    # role with a DB instance.
    #
    # **Note:**
    #
    # To add a role to a DB instance, the status of the DB instance must be
    # `available`.
    #
    # This command doesn't apply to RDS Custom.
    query_operation add_role_to_db_instance, "AddRoleToDBInstance", ::AWS::RDS::AddRoleToDBInstanceMessage, nil, return_type: Nil,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBInstanceRoleAlreadyExistsFault, "DBInstanceRoleAlreadyExists", "DBInstanceRoleAlreadyExistsFault"}, {DBInstanceRoleQuotaExceededFault, "DBInstanceRoleQuotaExceeded", "DBInstanceRoleQuotaExceededFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}]

    # Adds a source identifier to an existing RDS event notification
    # subscription.
    query_operation add_source_identifier_to_subscription, "AddSourceIdentifierToSubscription", ::AWS::RDS::AddSourceIdentifierToSubscriptionMessage, ::AWS::RDS::AddSourceIdentifierToSubscriptionResponse,
      errors: [{SourceNotFoundFault, "SourceNotFound", "SourceNotFoundFault"}, {SubscriptionNotFoundFault, "SubscriptionNotFound", "SubscriptionNotFoundFault"}]

    # Adds metadata tags to an Amazon RDS resource. These tags can also be
    # used with cost allocation reporting to track cost associated with
    # Amazon RDS resources, or used in a Condition statement in an IAM
    # policy for Amazon RDS.
    #
    # For an overview on tagging your relational database resources, see
    # [Tagging Amazon RDS
    # Resources](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Tagging.html)
    # or [Tagging Amazon Aurora and Amazon RDS
    # Resources](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_Tagging.html).
    query_operation add_tags_to_resource, "AddTagsToResource", ::AWS::RDS::AddTagsToResourceMessage, nil, return_type: Nil,
      errors: [BlueGreenDeploymentNotFoundFault, {BranchNotFoundFault, "BranchNotFound", "BranchNotFoundFault"}, DataGroupNotFoundFault, {DBCapacityReservationNotFoundFault, "DBCapacityReservationNotFound", "DBCapacityReservationNotFoundFault"}, {DBClusterGroupAutomatedBackupNotFoundFault, "DBClusterGroupAutomatedBackupNotFound", "DBClusterGroupAutomatedBackupNotFoundFault"}, {DBClusterGroupNotFoundFault, "DBClusterGroupNotFound", "DBClusterGroupNotFoundFault"}, {DBClusterGroupSnapshotNotFoundFault, "DBClusterGroupSnapshotNotFound", "DBClusterGroupSnapshotNotFoundFault"}, DBClusterNotFoundFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, DBProxyEndpointNotFoundFault, DBProxyNotFoundFault, DBProxyTargetGroupNotFoundFault, {DBShardGroupNotFoundFault, "DBShardGroupNotFound", "DBShardGroupNotFoundFault"}, {DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}, DBSnapshotTenantDatabaseNotFoundFault, IntegrationNotFoundFault, InvalidDBClusterEndpointStateFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, {TenantDatabaseNotFoundFault, "TenantDatabaseNotFound", "TenantDatabaseNotFoundFault"}]

    # Applies a pending maintenance action to a resource (for example, to a
    # DB instance).
    query_operation apply_pending_maintenance_action, "ApplyPendingMaintenanceAction", ::AWS::RDS::ApplyPendingMaintenanceActionMessage, ::AWS::RDS::ApplyPendingMaintenanceActionResponse,
      errors: [{InvalidDBClusterGroupStateFault, "InvalidDBClusterGroupState", "InvalidDBClusterGroupStateFault"}, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, ResourceNotFoundFault]

    # Enables ingress to a DBSecurityGroup using one of two forms of
    # authorization. First, EC2 or VPC security groups can be added to the
    # DBSecurityGroup if the application using the database is running on
    # EC2 or VPC instances. Second, IP ranges are available if the
    # application accessing your database is running on the internet.
    # Required parameters for this API are one of CIDR range,
    # EC2SecurityGroupId for VPC, or (EC2SecurityGroupOwnerId and either
    # EC2SecurityGroupName or EC2SecurityGroupId for non-VPC).
    #
    # You can't authorize ingress from an EC2 security group in one Amazon
    # Web Services Region to an Amazon RDS DB instance in another. You can't
    # authorize ingress from a VPC security group in one VPC to an Amazon
    # RDS DB instance in another.
    #
    # For an overview of CIDR ranges, go to the [Wikipedia
    # Tutorial](http://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing).
    #
    # **Note:**
    #
    # EC2-Classic was retired on August 15, 2022. If you haven't migrated
    # from EC2-Classic to a VPC, we recommend that you migrate as soon as
    # possible. For more information, see [Migrate from EC2-Classic to a
    # VPC](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/vpc-migrate.html)
    # in the *Amazon EC2 User Guide*, the blog [EC2-Classic Networking is
    # Retiring – Here’s How to
    # Prepare](http://aws.amazon.com/blogs/aws/ec2-classic-is-retiring-heres-how-to-prepare/),
    # and [Moving a DB instance not in a VPC into a
    # VPC](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_VPC.Non-VPC2VPC.html)
    # in the *Amazon RDS User Guide*.
    query_operation authorize_db_security_group_ingress, "AuthorizeDBSecurityGroupIngress", ::AWS::RDS::AuthorizeDBSecurityGroupIngressMessage, ::AWS::RDS::AuthorizeDBSecurityGroupIngressResponse,
      errors: [{AuthorizationAlreadyExistsFault, "AuthorizationAlreadyExists", "AuthorizationAlreadyExistsFault"}, {AuthorizationQuotaExceededFault, "AuthorizationQuotaExceeded", "AuthorizationQuotaExceededFault"}, {DBSecurityGroupNotFoundFault, "DBSecurityGroupNotFound", "DBSecurityGroupNotFoundFault"}, {InvalidDBSecurityGroupStateFault, "InvalidDBSecurityGroupState", "InvalidDBSecurityGroupStateFault"}]

    # Backtracks a DB cluster to a specific time, without creating a new DB
    # cluster.
    #
    # For more information on backtracking, see [Backtracking an Aurora DB
    # Cluster](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/AuroraMySQL.Managing.Backtrack.html)
    # in the *Amazon Aurora User Guide*.
    #
    # **Note:**
    #
    # This action applies only to Aurora MySQL DB clusters.
    query_operation backtrack_db_cluster, "BacktrackDBCluster", ::AWS::RDS::BacktrackDBClusterMessage, ::AWS::RDS::DBClusterBacktrack,
      errors: [DBClusterNotFoundFault, InvalidDBClusterStateFault]

    # Cancels a DB capacity reservation. Amazon RDS changes the state of the
    # reservation to `cancelled` and stops reporting available capacity for
    # it. Amazon RDS then releases the reserved capacity.
    #
    # A DB instance that uses the reservation keeps running. It continues on
    # unreserved capacity, and Amazon RDS doesn't stop it or modify it.
    # However, Amazon RDS no longer reserves capacity for the DB instance.
    # If Amazon RDS later moves the DB instance to different hardware, for
    # example during hardware maintenance, that move can fail when the
    # Amazon Web Services Region has insufficient capacity for the DB
    # instance class.
    #
    # You can't cancel a reservation in the `active` state during a capacity
    # commitment. The response of `DescribeDBCapacityReservations` reports
    # the end of the commitment in `CommitmentInfo`.
    #
    # Constraints:
    #
    # - The reservation must be in the `active`, `assessing`, or `delayed`
    #   state.
    # - The reservation must not be past its end date.
    query_operation cancel_db_capacity_reservation, "CancelDBCapacityReservation", ::AWS::RDS::CancelDBCapacityReservationRequest, ::AWS::RDS::CancelDBCapacityReservationResponse,
      errors: [{DBCapacityReservationNotFoundFault, "DBCapacityReservationNotFound", "DBCapacityReservationNotFoundFault"}, {InvalidDBCapacityReservationStateFault, "InvalidDBCapacityReservationState", "InvalidDBCapacityReservationStateFault"}]

    # Cancels an export task in progress that is exporting a snapshot or
    # cluster to Amazon S3. Any data that has already been written to the S3
    # bucket isn't removed.
    query_operation cancel_export_task, "CancelExportTask", ::AWS::RDS::CancelExportTaskMessage, ::AWS::RDS::ExportTask,
      errors: [{ExportTaskNotFoundFault, "ExportTaskNotFound", "ExportTaskNotFoundFault"}, InvalidExportTaskStateFault]

    # Copies the specified DB cluster parameter group.
    #
    # **Note:**
    #
    # You can't copy a default DB cluster parameter group. Instead, create a
    # new custom DB cluster parameter group, which copies the default
    # parameters and values for the specified DB cluster parameter group
    # family.
    query_operation copy_db_cluster_parameter_group, "CopyDBClusterParameterGroup", ::AWS::RDS::CopyDBClusterParameterGroupMessage, ::AWS::RDS::CopyDBClusterParameterGroupResponse,
      errors: [{DBParameterGroupAlreadyExistsFault, "DBParameterGroupAlreadyExists", "DBParameterGroupAlreadyExistsFault"}, {DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {DBParameterGroupQuotaExceededFault, "DBParameterGroupQuotaExceeded", "DBParameterGroupQuotaExceededFault"}]

    # Copies a snapshot of a DB cluster.
    #
    # To copy a DB cluster snapshot from a shared manual DB cluster
    # snapshot, `SourceDBClusterSnapshotIdentifier` must be the Amazon
    # Resource Name (ARN) of the shared DB cluster snapshot.
    #
    # You can copy an encrypted DB cluster snapshot from another Amazon Web
    # Services Region. In that case, the Amazon Web Services Region where
    # you call the `CopyDBClusterSnapshot` operation is the destination
    # Amazon Web Services Region for the encrypted DB cluster snapshot to be
    # copied to. To copy an encrypted DB cluster snapshot from another
    # Amazon Web Services Region, you must provide the following values:
    #
    # - `KmsKeyId` - The Amazon Web Services Key Management System (Amazon
    #   Web Services KMS) key identifier for the key to use to encrypt the
    #   copy of the DB cluster snapshot in the destination Amazon Web
    #   Services Region.
    # - `TargetDBClusterSnapshotIdentifier` - The identifier for the new
    #   copy of the DB cluster snapshot in the destination Amazon Web
    #   Services Region.
    # - `SourceDBClusterSnapshotIdentifier` - The DB cluster snapshot
    #   identifier for the encrypted DB cluster snapshot to be copied. This
    #   identifier must be in the ARN format for the source Amazon Web
    #   Services Region and is the same value as the
    #   `SourceDBClusterSnapshotIdentifier` in the presigned URL.
    #
    # To cancel the copy operation once it is in progress, delete the target
    # DB cluster snapshot identified by `TargetDBClusterSnapshotIdentifier`
    # while that DB cluster snapshot is in "copying" status.
    #
    # For more information on copying encrypted Amazon Aurora DB cluster
    # snapshots from one Amazon Web Services Region to another, see [Copying
    # a
    # Snapshot](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_CopySnapshot.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on Amazon Aurora DB clusters, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on Multi-AZ DB clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide*.
    query_operation copy_db_cluster_snapshot, "CopyDBClusterSnapshot", ::AWS::RDS::CopyDBClusterSnapshotMessage, ::AWS::RDS::CopyDBClusterSnapshotResponse,
      errors: [DBClusterSnapshotAlreadyExistsFault, DBClusterSnapshotNotFoundFault, InvalidDBClusterSnapshotStateFault, InvalidDBClusterStateFault, KMSKeyNotAccessibleFault, {SnapshotQuotaExceededFault, "SnapshotQuotaExceeded", "SnapshotQuotaExceededFault"}]

    # Copies the specified DB parameter group.
    #
    # **Note:**
    #
    # You can't copy a default DB parameter group. Instead, create a new
    # custom DB parameter group, which copies the default parameters and
    # values for the specified DB parameter group family.
    query_operation copy_db_parameter_group, "CopyDBParameterGroup", ::AWS::RDS::CopyDBParameterGroupMessage, ::AWS::RDS::CopyDBParameterGroupResponse,
      errors: [{DBParameterGroupAlreadyExistsFault, "DBParameterGroupAlreadyExists", "DBParameterGroupAlreadyExistsFault"}, {DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {DBParameterGroupQuotaExceededFault, "DBParameterGroupQuotaExceeded", "DBParameterGroupQuotaExceededFault"}]

    # Copies the specified DB snapshot. The source DB snapshot must be in
    # the `available` state.
    #
    # You can copy a snapshot from one Amazon Web Services Region to
    # another. In that case, the Amazon Web Services Region where you call
    # the `CopyDBSnapshot` operation is the destination Amazon Web Services
    # Region for the DB snapshot copy.
    #
    # This command doesn't apply to RDS Custom.
    #
    # For more information about copying snapshots, see [Copying a DB
    # Snapshot](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_CopySnapshot.html#USER_CopyDBSnapshot)
    # in the *Amazon RDS User Guide*.
    query_operation copy_db_snapshot, "CopyDBSnapshot", ::AWS::RDS::CopyDBSnapshotMessage, ::AWS::RDS::CopyDBSnapshotResponse,
      errors: [{CustomAvailabilityZoneNotFoundFault, "CustomAvailabilityZoneNotFound", "CustomAvailabilityZoneNotFoundFault"}, {DBSnapshotAlreadyExistsFault, "DBSnapshotAlreadyExists", "DBSnapshotAlreadyExistsFault"}, {DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}, {InvalidDBSnapshotStateFault, "InvalidDBSnapshotState", "InvalidDBSnapshotStateFault"}, KMSKeyNotAccessibleFault, {SnapshotQuotaExceededFault, "SnapshotQuotaExceeded", "SnapshotQuotaExceededFault"}]

    # Copies the specified option group.
    query_operation copy_option_group, "CopyOptionGroup", ::AWS::RDS::CopyOptionGroupMessage, ::AWS::RDS::CopyOptionGroupResponse,
      errors: [OptionGroupAlreadyExistsFault, OptionGroupNotFoundFault, OptionGroupQuotaExceededFault],
      traits: {response_contains_sensitive: true}

    # Creates a blue/green deployment.
    #
    # A blue/green deployment creates a staging environment that copies the
    # production environment. In a blue/green deployment, the blue
    # environment is the current production environment. The green
    # environment is the staging environment, and it stays in sync with the
    # current production environment.
    #
    # You can make changes to the databases in the green environment without
    # affecting production workloads. For example, you can upgrade the major
    # or minor DB engine version, change database parameters, or make schema
    # changes in the staging environment. You can thoroughly test changes in
    # the green environment. When ready, you can switch over the
    # environments to promote the green environment to be the new production
    # environment. The switchover typically takes under a minute.
    #
    # For more information, see [Using Amazon RDS Blue/Green Deployments for
    # database
    # updates](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/blue-green-deployments.html)
    # in the *Amazon RDS User Guide* and [Using Amazon RDS Blue/Green
    # Deployments for database
    # updates](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/blue-green-deployments.html)
    # in the *Amazon Aurora User Guide*.
    query_operation create_blue_green_deployment, "CreateBlueGreenDeployment", ::AWS::RDS::CreateBlueGreenDeploymentRequest, ::AWS::RDS::CreateBlueGreenDeploymentResponse,
      errors: [BlueGreenDeploymentAlreadyExistsFault, DBClusterNotFoundFault, {DBClusterParameterGroupNotFoundFault, "DBClusterParameterGroupNotFound", "DBClusterParameterGroupNotFoundFault"}, DBClusterQuotaExceededFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {InstanceQuotaExceededFault, "InstanceQuotaExceeded", "InstanceQuotaExceededFault"}, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, SourceClusterNotSupportedFault, SourceDatabaseNotSupportedFault, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}]

    # Creates a branch of an Amazon Aurora PostgreSQL DB cluster, called the
    # root DB cluster of the branch. Amazon Relational Database Service
    # (Amazon RDS) creates the branch as an isolated, writable copy of the
    # DB cluster with its own endpoint, for development and testing.
    #
    # Every branch has a time to live (TTL). When the TTL ends, Amazon RDS
    # deletes the branch.
    #
    # A DB cluster can have up to 50 branches, or up to 10 branches for a
    # free plan account. Branches that are being deleted count toward this
    # quota. For the quota on branches per account, see [Quotas for Amazon
    # Aurora](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_Limits.html)
    # in the *Amazon Aurora User Guide*.
    #
    # CreateBranch returns the branch with the status `creating`.
    query_operation create_branch, "CreateBranch", ::AWS::RDS::CreateBranchMessage, ::AWS::RDS::CreateBranchResponse,
      errors: [{BranchAlreadyExistsFault, "BranchAlreadyExists", "BranchAlreadyExistsFault"}, {BranchNotFoundFault, "BranchNotFound", "BranchNotFoundFault"}, {BranchQuotaExceededFault, "BranchQuotaExceeded", "BranchQuotaExceededFault"}, DBClusterNotFoundFault, {InsufficientCapacityFault, "InsufficientCapacity", "InsufficientCapacityFault"}, {InvalidBranchSourceFault, "InvalidBranchSource", "InvalidBranchSourceFault"}, {InvalidBranchStateFault, "InvalidBranchState", "InvalidBranchStateFault"}, InvalidDBClusterStateFault, InvalidVPCNetworkStateFault]

    # Creates a custom DB engine version (CEV).
    query_operation create_custom_db_engine_version, "CreateCustomDBEngineVersion", ::AWS::RDS::CreateCustomDBEngineVersionMessage, ::AWS::RDS::DBEngineVersion,
      errors: [CreateCustomDBEngineVersionFault, CustomDBEngineVersionAlreadyExistsFault, CustomDBEngineVersionNotFoundFault, CustomDBEngineVersionQuotaExceededFault, Ec2ImagePropertiesNotSupportedFault, InvalidCustomDBEngineVersionStateFault, KMSKeyNotAccessibleFault]

    # Creates a data group in an Aurora DB cluster. A data group is a
    # container for one or more databases in an Aurora DB cluster that you
    # manage as a single unit.
    #
    # Creating a data group is asynchronous. The data group has the status
    # `creating` until it becomes `active`.
    query_operation create_data_group, "CreateDataGroup", ::AWS::RDS::CreateDataGroupMessage, ::AWS::RDS::CreateDataGroupResponse,
      errors: [DataGroupEndpointAlreadyExistsFault, DataGroupEndpointNameRequiredFault, DataGroupEndpointQuotaExceededFault, DataGroupNameInUseFault, DataGroupQuotaExceededFault, DBClusterNotFoundFault, InvalidDBClusterStateFault, KMSKeyNotAccessibleFault]

    # Creates a DB capacity reservation. A DB capacity reservation reserves
    # compute and memory capacity for DB instances of one DB instance class
    # and one database engine. Amazon RDS reserves that capacity in each
    # Availability Zone that you specify.
    #
    # Amazon RDS reserves the same amount of capacity in every Availability
    # Zone in the request. You set that amount with
    # `CapacityPerAvailabilityZone`, and you set the Availability Zones with
    # `AvailabilityZones`. The total reserved capacity is
    # `CapacityPerAvailabilityZone` multiplied by the number of Availability
    # Zones.
    #
    # Specify `StartDate` and `CommitmentDuration` together to create a
    # future-dated reservation. A future-dated reservation reserves capacity
    # for a period that starts later. Amazon RDS holds that capacity for the
    # length of the commitment.
    #
    # A future-dated reservation has the following additional constraints:
    #
    # - `DBInstanceClass` must be a `db.c`, `db.m`, `db.r`, `db.t`, or
    #   `db.x` DB instance class. The letter after `db.` gives the DB
    #   instance class family. For example, `db.x2g.xlarge` qualifies, and
    #   `db.z1d.xlarge` doesn't.
    # - If `DBInstanceClass` is a `db.m` or `db.r` DB instance class, it
    #   must be from generation 7 or later. The digit after the family
    #   letter gives the generation. For example, `db.m7g.xlarge` qualifies,
    #   and `db.m5.xlarge` doesn't. A `db.c`, `db.t`, or `db.x` DB instance
    #   class has no generation requirement.
    # - The reserved capacity must total at least 32 vCPUs in each
    #   Availability Zone. Multiply `CapacityPerAvailabilityZone` by the
    #   number of vCPUs of the DB instance class. The product must be 32 or
    #   more.
    # - `CommitmentDuration` must be at least 14 days. For a `db.x` DB
    #   instance class, it must be at least 84 days.
    # - `StartDate` must be from 5 to 120 days in the future.
    #
    # Therefore, a DB instance class with 2 vCPUs needs a
    # `CapacityPerAvailabilityZone` of 16 or more, a class with 4 vCPUs
    # needs 8 or more, a class with 8 vCPUs needs 4 or more, and a class
    # with 16 vCPUs needs 2 or more. For the number of vCPUs of each DB
    # instance class, see [DB instance
    # classes](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.DBInstanceClass.html)
    # in the *Amazon RDS User Guide*.
    #
    # **Note:**
    #
    # You can't modify a future-dated reservation before it starts. You
    # can't cancel a future-dated reservation in the `scheduled` state. You
    # can't cancel a reservation in the `active` state during its capacity
    # commitment. Therefore, you can't cancel a future-dated reservation
    # from the time that Amazon RDS schedules it until the commitment ends.
    query_operation create_db_capacity_reservation, "CreateDBCapacityReservation", ::AWS::RDS::CreateDBCapacityReservationRequest, ::AWS::RDS::CreateDBCapacityReservationResponse,
      errors: [{DBCapacityReservationAlreadyExistsFault, "DBCapacityReservationAlreadyExists", "DBCapacityReservationAlreadyExistsFault"}, {DBCapacityReservationUnsupportedFault, "DBCapacityReservationUnsupported", "DBCapacityReservationUnsupportedFault"}, {InstanceQuotaExceededFault, "InstanceQuotaExceeded", "InstanceQuotaExceededFault"}, {InsufficientDBInstanceCapacityFault, "InsufficientDBInstanceCapacity", "InsufficientDBInstanceCapacityFault"}]

    # Creates a new Amazon Aurora DB cluster or Multi-AZ DB cluster.
    #
    # If you create an Aurora DB cluster, the request creates an empty
    # cluster. You must explicitly create the writer instance for your DB
    # cluster using the
    # [CreateDBInstance](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_CreateDBInstance.html)
    # operation. If you create a Multi-AZ DB cluster, the request creates a
    # writer and two reader DB instances for you, each in a different
    # Availability Zone.
    #
    # You can use the `ReplicationSourceIdentifier` parameter to create an
    # Amazon Aurora DB cluster as a read replica of another DB cluster or
    # Amazon RDS for MySQL or PostgreSQL DB instance. For more information
    # about Amazon Aurora, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # You can also use the `ReplicationSourceIdentifier` parameter to create
    # a Multi-AZ DB cluster read replica with an RDS for MySQL or PostgreSQL
    # DB instance as the source. For more information about Multi-AZ DB
    # clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide*.
    #
    # You can use the `WithExpressConfiguration` parameter to create an
    # Aurora DB Cluster with express configuration and create cluster in
    # seconds. Express configuration provides a cluster with a writer
    # instance and feature specific values set to all other input parameters
    # of this API.
    #
    # To create an Aurora PostgreSQL DB cluster without VPC networking, see
    # `EnableVPCNetworking`.
    #
    # You can use the `AssociatedRoles` parameter to associate one or more
    # Amazon Web Services Identity and Access Management (IAM) roles with an
    # Aurora DB cluster. Each associated role lets the DB cluster access
    # other Amazon Web Services on your behalf, such as Amazon S3 for data
    # import and export, or Amazon Web Services Lambda for invoking
    # functions.
    query_operation create_db_cluster, "CreateDBCluster", ::AWS::RDS::CreateDBClusterMessage, ::AWS::RDS::CreateDBClusterResponse,
      errors: [DBClusterAlreadyExistsFault, DBClusterNotFoundFault, {DBClusterParameterGroupNotFoundFault, "DBClusterParameterGroupNotFound", "DBClusterParameterGroupNotFoundFault"}, DBClusterQuotaExceededFault, {DBClusterRoleQuotaExceededFault, "DBClusterRoleQuotaExceeded", "DBClusterRoleQuotaExceededFault"}, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, DBSubnetGroupDoesNotCoverEnoughAZs, DBSubnetGroupNotFoundFault, DomainNotFoundFault, GlobalClusterNotFoundFault, {InsufficientDBInstanceCapacityFault, "InsufficientDBInstanceCapacity", "InsufficientDBInstanceCapacityFault"}, {InsufficientStorageClusterCapacityFault, "InsufficientStorageClusterCapacity", "InsufficientStorageClusterCapacityFault"}, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, InvalidDBSubnetGroupFault, InvalidDBSubnetGroupStateFault, InvalidGlobalClusterStateFault, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, NetworkTypeNotSupported, OptionGroupNotFoundFault, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}, {StorageTypeNotSupportedFault, "StorageTypeNotSupported", "StorageTypeNotSupportedFault"}, VpcEncryptionControlViolationException],
      traits: {response_contains_sensitive: true}

    # Creates a new custom endpoint and associates it with an Amazon Aurora
    # DB cluster.
    #
    # **Note:**
    #
    # This action applies only to Aurora DB clusters.
    query_operation create_db_cluster_endpoint, "CreateDBClusterEndpoint", ::AWS::RDS::CreateDBClusterEndpointMessage, ::AWS::RDS::DBClusterEndpoint,
      errors: [DBClusterEndpointAlreadyExistsFault, DBClusterEndpointQuotaExceededFault, DBClusterNotFoundFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}]

    # Creates a DB cluster group. A DB cluster group is a set of Aurora DB
    # clusters that Amazon RDS backs up, restores, and upgrades together.
    # After you create a DB cluster group, use
    # `AddDBClusterToDBClusterGroup` to add DB clusters to it.
    query_operation create_db_cluster_group, "CreateDBClusterGroup", ::AWS::RDS::CreateDBClusterGroupMessage, ::AWS::RDS::CreateDBClusterGroupResponse,
      errors: [{DBClusterGroupAlreadyExistsFault, "DBClusterGroupAlreadyExists", "DBClusterGroupAlreadyExistsFault"}, {DBClusterGroupQuotaExceededFault, "DBClusterGroupQuotaExceeded", "DBClusterGroupQuotaExceededFault"}, InsufficientAvailableIPsInSubnetFault, InvalidSubnet]

    # Creates a snapshot of a DB cluster group. The snapshot contains a
    # consistent snapshot of each member DB cluster.
    query_operation create_db_cluster_group_snapshot, "CreateDBClusterGroupSnapshot", ::AWS::RDS::CreateDBClusterGroupSnapshotMessage, ::AWS::RDS::CreateDBClusterGroupSnapshotResponse,
      errors: [{DBClusterGroupNotFoundFault, "DBClusterGroupNotFound", "DBClusterGroupNotFoundFault"}, {DBClusterGroupSnapshotAlreadyExistsFault, "DBClusterGroupSnapshotAlreadyExists", "DBClusterGroupSnapshotAlreadyExistsFault"}, {DBClusterGroupSnapshotQuotaExceededFault, "DBClusterGroupSnapshotQuotaExceeded", "DBClusterGroupSnapshotQuotaExceededFault"}, {InvalidDBClusterGroupStateFault, "InvalidDBClusterGroupState", "InvalidDBClusterGroupStateFault"}]

    # Creates a new DB cluster parameter group.
    #
    # Parameters in a DB cluster parameter group apply to all of the
    # instances in a DB cluster.
    #
    # A DB cluster parameter group is initially created with the default
    # parameters for the database engine used by instances in the DB
    # cluster. To provide custom values for any of the parameters, you must
    # modify the group after creating it using
    # `ModifyDBClusterParameterGroup`. Once you've created a DB cluster
    # parameter group, you need to associate it with your DB cluster using
    # `ModifyDBCluster`.
    #
    # When you associate a new DB cluster parameter group with a running
    # Aurora DB cluster, reboot the DB instances in the DB cluster without
    # failover for the new DB cluster parameter group and associated
    # settings to take effect.
    #
    # When you associate a new DB cluster parameter group with a running
    # Multi-AZ DB cluster, reboot the DB cluster without failover for the
    # new DB cluster parameter group and associated settings to take effect.
    #
    # **Important:**
    #
    # After you create a DB cluster parameter group, you should wait at
    # least 5 minutes before creating your first DB cluster that uses that
    # DB cluster parameter group as the default parameter group. This allows
    # Amazon RDS to fully complete the create action before the DB cluster
    # parameter group is used as the default for a new DB cluster. This is
    # especially important for parameters that are critical when creating
    # the default database for a DB cluster, such as the character set for
    # the default database defined by the `character_set_database`
    # parameter. You can use the *Parameter Groups* option of the [Amazon
    # RDS console](https://console.aws.amazon.com/rds/) or the
    # `DescribeDBClusterParameters` operation to verify that your DB cluster
    # parameter group has been created or modified.
    #
    # For more information on Amazon Aurora, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on Multi-AZ DB clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide*.
    query_operation create_db_cluster_parameter_group, "CreateDBClusterParameterGroup", ::AWS::RDS::CreateDBClusterParameterGroupMessage, ::AWS::RDS::CreateDBClusterParameterGroupResponse,
      errors: [{DBParameterGroupAlreadyExistsFault, "DBParameterGroupAlreadyExists", "DBParameterGroupAlreadyExistsFault"}, {DBParameterGroupQuotaExceededFault, "DBParameterGroupQuotaExceeded", "DBParameterGroupQuotaExceededFault"}]

    # Creates a snapshot of a DB cluster.
    #
    # For more information on Amazon Aurora, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on Multi-AZ DB clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide*.
    query_operation create_db_cluster_snapshot, "CreateDBClusterSnapshot", ::AWS::RDS::CreateDBClusterSnapshotMessage, ::AWS::RDS::CreateDBClusterSnapshotResponse,
      errors: [DBClusterNotFoundFault, DBClusterSnapshotAlreadyExistsFault, InvalidDBClusterSnapshotStateFault, InvalidDBClusterStateFault, {SnapshotQuotaExceededFault, "SnapshotQuotaExceeded", "SnapshotQuotaExceededFault"}]

    # Creates a new DB instance.
    #
    # The new DB instance can be an RDS DB instance, or it can be a DB
    # instance in an Aurora DB cluster. For an Aurora DB cluster, you can
    # call this operation multiple times to add more than one DB instance to
    # the cluster.
    #
    # For more information about creating an RDS DB instance, see [Creating
    # an Amazon RDS DB
    # instance](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_CreateDBInstance.html)
    # in the *Amazon RDS User Guide*.
    #
    # For more information about creating a DB instance in an Aurora DB
    # cluster, see [Creating an Amazon Aurora DB
    # cluster](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Aurora.CreateInstance.html)
    # in the *Amazon Aurora User Guide*.
    query_operation create_db_instance, "CreateDBInstance", ::AWS::RDS::CreateDBInstanceMessage, ::AWS::RDS::CreateDBInstanceResponse,
      errors: [{AuthorizationNotFoundFault, "AuthorizationNotFound", "AuthorizationNotFoundFault"}, BackupPolicyNotFoundFault, {CertificateNotFoundFault, "CertificateNotFound", "CertificateNotFoundFault"}, {DBCapacityReservationNotFoundFault, "DBCapacityReservationNotFound", "DBCapacityReservationNotFoundFault"}, DBClusterNotFoundFault, {DBInstanceAlreadyExistsFault, "DBInstanceAlreadyExists", "DBInstanceAlreadyExistsFault"}, {DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {DBSecurityGroupNotFoundFault, "DBSecurityGroupNotFound", "DBSecurityGroupNotFoundFault"}, DBSubnetGroupDoesNotCoverEnoughAZs, DBSubnetGroupNotFoundFault, DomainNotFoundFault, {InstanceQuotaExceededFault, "InstanceQuotaExceeded", "InstanceQuotaExceededFault"}, {InsufficientDBInstanceCapacityFault, "InsufficientDBInstanceCapacity", "InsufficientDBInstanceCapacityFault"}, {InvalidDBCapacityReservationStateFault, "InvalidDBCapacityReservationState", "InvalidDBCapacityReservationStateFault"}, InvalidDBClusterStateFault, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, NetworkTypeNotSupported, OptionGroupNotFoundFault, ProvisionedIopsNotAvailableInAZFault, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}, {StorageTypeNotSupportedFault, "StorageTypeNotSupported", "StorageTypeNotSupportedFault"}, {TenantDatabaseQuotaExceededFault, "TenantDatabaseQuotaExceeded", "TenantDatabaseQuotaExceededFault"}, VpcEncryptionControlViolationException],
      traits: {response_contains_sensitive: true}

    # Creates a new DB instance that acts as a read replica for an existing
    # source DB instance or Multi-AZ DB cluster. You can create a read
    # replica for a DB instance running Db2, MariaDB, MySQL, Oracle,
    # PostgreSQL, or SQL Server. You can create a read replica for a
    # Multi-AZ DB cluster running MySQL or PostgreSQL. For more information,
    # see [Working with read
    # replicas](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_ReadRepl.html)
    # and [Migrating from a Multi-AZ DB cluster to a DB instance using a
    # read
    # replica](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html#multi-az-db-clusters-migrating-to-instance-with-read-replica)
    # in the *Amazon RDS User Guide*.
    #
    # Amazon Aurora doesn't support this operation. To create a DB instance
    # for an Aurora DB cluster, use the `CreateDBInstance` operation.
    #
    # RDS creates read replicas with backups disabled. All other attributes
    # (including DB security groups and DB parameter groups) are inherited
    # from the source DB instance or cluster, except as specified.
    #
    # **Important:**
    #
    # Your source DB instance or cluster must have backup retention enabled.
    query_operation create_db_instance_read_replica, "CreateDBInstanceReadReplica", ::AWS::RDS::CreateDBInstanceReadReplicaMessage, ::AWS::RDS::CreateDBInstanceReadReplicaResponse,
      errors: [{CertificateNotFoundFault, "CertificateNotFound", "CertificateNotFoundFault"}, {DBCapacityReservationNotFoundFault, "DBCapacityReservationNotFound", "DBCapacityReservationNotFoundFault"}, DBClusterNotFoundFault, {DBInstanceAlreadyExistsFault, "DBInstanceAlreadyExists", "DBInstanceAlreadyExistsFault"}, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {DBSecurityGroupNotFoundFault, "DBSecurityGroupNotFound", "DBSecurityGroupNotFoundFault"}, DBSubnetGroupDoesNotCoverEnoughAZs, DBSubnetGroupNotAllowedFault, DBSubnetGroupNotFoundFault, DomainNotFoundFault, {InstanceQuotaExceededFault, "InstanceQuotaExceeded", "InstanceQuotaExceededFault"}, {InsufficientDBInstanceCapacityFault, "InsufficientDBInstanceCapacity", "InsufficientDBInstanceCapacityFault"}, {InvalidDBCapacityReservationStateFault, "InvalidDBCapacityReservationState", "InvalidDBCapacityReservationStateFault"}, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, InvalidDBSubnetGroupFault, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, NetworkTypeNotSupported, OptionGroupNotFoundFault, ProvisionedIopsNotAvailableInAZFault, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}, {StorageTypeNotSupportedFault, "StorageTypeNotSupported", "StorageTypeNotSupportedFault"}, {TenantDatabaseQuotaExceededFault, "TenantDatabaseQuotaExceeded", "TenantDatabaseQuotaExceededFault"}, VpcEncryptionControlViolationException],
      traits: {response_contains_sensitive: true}

    # Creates a new DB parameter group.
    #
    # A DB parameter group is initially created with the default parameters
    # for the database engine used by the DB instance. To provide custom
    # values for any of the parameters, you must modify the group after
    # creating it using `ModifyDBParameterGroup`. Once you've created a DB
    # parameter group, you need to associate it with your DB instance using
    # `ModifyDBInstance`. When you associate a new DB parameter group with a
    # running DB instance, you need to reboot the DB instance without
    # failover for the new DB parameter group and associated settings to
    # take effect.
    #
    # This command doesn't apply to RDS Custom.
    query_operation create_db_parameter_group, "CreateDBParameterGroup", ::AWS::RDS::CreateDBParameterGroupMessage, ::AWS::RDS::CreateDBParameterGroupResponse,
      errors: [{DBParameterGroupAlreadyExistsFault, "DBParameterGroupAlreadyExists", "DBParameterGroupAlreadyExistsFault"}, {DBParameterGroupQuotaExceededFault, "DBParameterGroupQuotaExceeded", "DBParameterGroupQuotaExceededFault"}]

    # Creates a new DB proxy.
    query_operation create_db_proxy, "CreateDBProxy", ::AWS::RDS::CreateDBProxyRequest, ::AWS::RDS::CreateDBProxyResponse,
      errors: [DBProxyAlreadyExistsFault, DBProxyQuotaExceededFault, InvalidSubnet]

    # Creates a `DBProxyEndpoint`. Only applies to proxies that are
    # associated with Aurora DB clusters. You can use DB proxy endpoints to
    # specify read/write or read-only access to the DB cluster. You can also
    # use DB proxy endpoints to access a DB proxy through a different VPC
    # than the proxy's default VPC.
    query_operation create_db_proxy_endpoint, "CreateDBProxyEndpoint", ::AWS::RDS::CreateDBProxyEndpointRequest, ::AWS::RDS::CreateDBProxyEndpointResponse,
      errors: [DBProxyEndpointAlreadyExistsFault, DBProxyEndpointQuotaExceededFault, DBProxyNotFoundFault, InvalidDBProxyStateFault, InvalidSubnet]

    # Creates a new DB security group. DB security groups control access to
    # a DB instance.
    #
    # A DB security group controls access to EC2-Classic DB instances that
    # are not in a VPC.
    #
    # **Note:**
    #
    # EC2-Classic was retired on August 15, 2022. If you haven't migrated
    # from EC2-Classic to a VPC, we recommend that you migrate as soon as
    # possible. For more information, see [Migrate from EC2-Classic to a
    # VPC](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/vpc-migrate.html)
    # in the *Amazon EC2 User Guide*, the blog [EC2-Classic Networking is
    # Retiring – Here’s How to
    # Prepare](http://aws.amazon.com/blogs/aws/ec2-classic-is-retiring-heres-how-to-prepare/),
    # and [Moving a DB instance not in a VPC into a
    # VPC](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_VPC.Non-VPC2VPC.html)
    # in the *Amazon RDS User Guide*.
    query_operation create_db_security_group, "CreateDBSecurityGroup", ::AWS::RDS::CreateDBSecurityGroupMessage, ::AWS::RDS::CreateDBSecurityGroupResponse,
      errors: [{DBSecurityGroupAlreadyExistsFault, "DBSecurityGroupAlreadyExists", "DBSecurityGroupAlreadyExistsFault"}, {DBSecurityGroupNotSupportedFault, "DBSecurityGroupNotSupported", "DBSecurityGroupNotSupportedFault"}, {DBSecurityGroupQuotaExceededFault, "QuotaExceeded.DBSecurityGroup", "DBSecurityGroupQuotaExceededFault"}]

    # Creates a new DB shard group for Aurora Limitless Database. You must
    # enable Aurora Limitless Database to create a DB shard group.
    #
    # Valid for: Aurora DB clusters only
    query_operation create_db_shard_group, "CreateDBShardGroup", ::AWS::RDS::CreateDBShardGroupMessage, ::AWS::RDS::DBShardGroup,
      errors: [DBClusterNotFoundFault, {DBShardGroupAlreadyExistsFault, "DBShardGroupAlreadyExists", "DBShardGroupAlreadyExistsFault"}, InvalidDBClusterStateFault, InvalidVPCNetworkStateFault, MaxDBShardGroupLimitReached, NetworkTypeNotSupported, {UnsupportedDBEngineVersionFault, "UnsupportedDBEngineVersion", "UnsupportedDBEngineVersionFault"}]

    # Creates a snapshot of a DB instance. The source DB instance must be in
    # the `available` or `storage-optimization` state.
    query_operation create_db_snapshot, "CreateDBSnapshot", ::AWS::RDS::CreateDBSnapshotMessage, ::AWS::RDS::CreateDBSnapshotResponse,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBSnapshotAlreadyExistsFault, "DBSnapshotAlreadyExists", "DBSnapshotAlreadyExistsFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, {SnapshotQuotaExceededFault, "SnapshotQuotaExceeded", "SnapshotQuotaExceededFault"}]

    # Creates a new DB subnet group. DB subnet groups must contain at least
    # one subnet in at least two AZs in the Amazon Web Services Region.
    query_operation create_db_subnet_group, "CreateDBSubnetGroup", ::AWS::RDS::CreateDBSubnetGroupMessage, ::AWS::RDS::CreateDBSubnetGroupResponse,
      errors: [{DBSubnetGroupAlreadyExistsFault, "DBSubnetGroupAlreadyExists", "DBSubnetGroupAlreadyExistsFault"}, DBSubnetGroupDoesNotCoverEnoughAZs, {DBSubnetGroupQuotaExceededFault, "DBSubnetGroupQuotaExceeded", "DBSubnetGroupQuotaExceededFault"}, DBSubnetQuotaExceededFault, InvalidSubnet]

    # Creates an RDS event notification subscription. This operation
    # requires a topic Amazon Resource Name (ARN) created by either the RDS
    # console, the SNS console, or the SNS API. To obtain an ARN with SNS,
    # you must create a topic in Amazon SNS and subscribe to the topic. The
    # ARN is displayed in the SNS console.
    #
    # You can specify the type of source (`SourceType`) that you want to be
    # notified of and provide a list of RDS sources (`SourceIds`) that
    # triggers the events. You can also provide a list of event categories
    # (`EventCategories`) for events that you want to be notified of. For
    # example, you can specify `SourceType` = `db-instance`, `SourceIds` =
    # `mydbinstance1`, `mydbinstance2` and `EventCategories` =
    # `Availability`, `Backup`.
    #
    # If you specify both the `SourceType` and `SourceIds`, such as
    # `SourceType` = `db-instance` and `SourceIds` = `myDBInstance1`, you
    # are notified of all the `db-instance` events for the specified source.
    # If you specify a `SourceType` but do not specify `SourceIds`, you
    # receive notice of the events for that source type for all your RDS
    # sources. If you don't specify either the SourceType or the
    # `SourceIds`, you are notified of events generated from all RDS sources
    # belonging to your customer account.
    #
    # For more information about subscribing to an event for RDS DB engines,
    # see [Subscribing to Amazon RDS event
    # notification](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Events.Subscribing.html)
    # in the *Amazon RDS User Guide*.
    #
    # For more information about subscribing to an event for Aurora DB
    # engines, see [Subscribing to Amazon RDS event
    # notification](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_Events.Subscribing.html)
    # in the *Amazon Aurora User Guide*.
    query_operation create_event_subscription, "CreateEventSubscription", ::AWS::RDS::CreateEventSubscriptionMessage, ::AWS::RDS::CreateEventSubscriptionResponse,
      errors: [{EventSubscriptionQuotaExceededFault, "EventSubscriptionQuotaExceeded", "EventSubscriptionQuotaExceededFault"}, {SNSInvalidTopicFault, "SNSInvalidTopic", "SNSInvalidTopicFault"}, {SNSNoAuthorizationFault, "SNSNoAuthorization", "SNSNoAuthorizationFault"}, {SNSTopicArnNotFoundFault, "SNSTopicArnNotFound", "SNSTopicArnNotFoundFault"}, {SourceNotFoundFault, "SourceNotFound", "SourceNotFoundFault"}, {SubscriptionAlreadyExistFault, "SubscriptionAlreadyExist", "SubscriptionAlreadyExistFault"}, {SubscriptionCategoryNotFoundFault, "SubscriptionCategoryNotFound", "SubscriptionCategoryNotFoundFault"}]

    # Creates an Aurora global database spread across multiple Amazon Web
    # Services Regions. The global database contains a single primary
    # cluster with read-write capability, and a read-only secondary cluster
    # that receives data from the primary cluster through high-speed
    # replication performed by the Aurora storage subsystem.
    #
    # You can create a global database that is initially empty, and then
    # create the primary and secondary DB clusters in the global database.
    # Or you can specify an existing Aurora cluster during the create
    # operation, and this cluster becomes the primary cluster of the global
    # database.
    #
    # **Note:**
    #
    # This operation applies only to Aurora DB clusters.
    query_operation create_global_cluster, "CreateGlobalCluster", ::AWS::RDS::CreateGlobalClusterMessage, ::AWS::RDS::CreateGlobalClusterResponse,
      errors: [DBClusterNotFoundFault, GlobalClusterAlreadyExistsFault, GlobalClusterQuotaExceededFault, InvalidDBClusterStateFault, {InvalidDBShardGroupStateFault, "InvalidDBShardGroupState", "InvalidDBShardGroupStateFault"}, ResourceNotFoundFault]

    # Creates a zero-ETL integration with Amazon Redshift.
    query_operation create_integration, "CreateIntegration", ::AWS::RDS::CreateIntegrationMessage, ::AWS::RDS::Integration,
      errors: [DBClusterNotFoundFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, IntegrationAlreadyExistsFault, IntegrationConflictOperationFault, IntegrationQuotaExceededFault, KMSKeyNotAccessibleFault]

    # Creates a new option group. You can create up to 20 option groups.
    #
    # This command doesn't apply to RDS Custom.
    query_operation create_option_group, "CreateOptionGroup", ::AWS::RDS::CreateOptionGroupMessage, ::AWS::RDS::CreateOptionGroupResponse,
      errors: [OptionGroupAlreadyExistsFault, OptionGroupQuotaExceededFault],
      traits: {response_contains_sensitive: true}

    # Creates a tenant database in a DB instance that uses the multi-tenant
    # configuration. Only RDS for Oracle container database (CDB) instances
    # are supported.
    query_operation create_tenant_database, "CreateTenantDatabase", ::AWS::RDS::CreateTenantDatabaseMessage, ::AWS::RDS::CreateTenantDatabaseResponse,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, KMSKeyNotAccessibleFault, {TenantDatabaseAlreadyExistsFault, "TenantDatabaseAlreadyExists", "TenantDatabaseAlreadyExistsFault"}, {TenantDatabaseQuotaExceededFault, "TenantDatabaseQuotaExceeded", "TenantDatabaseQuotaExceededFault"}],
      traits: {response_contains_sensitive: true}

    # Deletes a blue/green deployment.
    #
    # For more information, see [Using Amazon RDS Blue/Green Deployments for
    # database
    # updates](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/blue-green-deployments.html)
    # in the *Amazon RDS User Guide* and [Using Amazon RDS Blue/Green
    # Deployments for database
    # updates](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/blue-green-deployments.html)
    # in the *Amazon Aurora User Guide*.
    query_operation delete_blue_green_deployment, "DeleteBlueGreenDeployment", ::AWS::RDS::DeleteBlueGreenDeploymentRequest, ::AWS::RDS::DeleteBlueGreenDeploymentResponse,
      errors: [BlueGreenDeploymentNotFoundFault, InvalidBlueGreenDeploymentStateFault]

    # Deletes a branch. Amazon RDS sets the status of the branch to
    # `deleting` and deletes it asynchronously.
    #
    # You can't delete a branch that other branches were created from.
    # Delete those branches first.
    query_operation delete_branch, "DeleteBranch", ::AWS::RDS::DeleteBranchMessage, ::AWS::RDS::DeleteBranchResponse,
      errors: [{BranchNotFoundFault, "BranchNotFound", "BranchNotFoundFault"}, DBClusterNotFoundFault, {InvalidBranchStateFault, "InvalidBranchState", "InvalidBranchStateFault"}]

    # Deletes a custom engine version. To run this command, make sure you
    # meet the following prerequisites:
    #
    # - The CEV must not be the default for RDS Custom. If it is, change the
    #   default before running this command.
    # - The CEV must not be associated with an RDS Custom DB instance, RDS
    #   Custom instance snapshot, or automated backup of your RDS Custom
    #   instance.
    #
    # Typically, deletion takes a few minutes.
    #
    # **Note:**
    #
    # The MediaImport service that imports files from Amazon S3 to create
    # CEVs isn't integrated with Amazon Web Services CloudTrail. If you turn
    # on data logging for Amazon RDS in CloudTrail, calls to the
    # `DeleteCustomDbEngineVersion` event aren't logged. However, you might
    # see calls from the API gateway that accesses your Amazon S3 bucket.
    # These calls originate from the MediaImport service for the
    # `DeleteCustomDbEngineVersion` event.
    #
    # For more information, see [Deleting a
    # CEV](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/custom-cev.html#custom-cev.delete)
    # in the *Amazon RDS User Guide*.
    query_operation delete_custom_db_engine_version, "DeleteCustomDBEngineVersion", ::AWS::RDS::DeleteCustomDBEngineVersionMessage, ::AWS::RDS::DBEngineVersion,
      errors: [CustomDBEngineVersionNotFoundFault, InvalidCustomDBEngineVersionStateFault]

    # Deletes a data group. Before you delete a data group, drop the
    # databases in it.
    #
    # You can delete a data group only when its status is `active`,
    # `create-failed`, or `inaccessible-encryption-credentials`.
    query_operation delete_data_group, "DeleteDataGroup", ::AWS::RDS::DeleteDataGroupMessage, ::AWS::RDS::DeleteDataGroupResponse,
      errors: [DataGroupNotFoundFault, InvalidDataGroupStateFault, InvalidDBClusterStateFault]

    # The DeleteDBCluster action deletes a previously provisioned DB
    # cluster. When you delete a DB cluster, all automated backups for that
    # DB cluster are deleted and can't be recovered. Manual DB cluster
    # snapshots of the specified DB cluster are not deleted.
    #
    # If you're deleting a Multi-AZ DB cluster with read replicas, all
    # cluster members are terminated and read replicas are promoted to
    # standalone instances.
    #
    # To delete an Amazon Aurora DB cluster and all of its DB instances in a
    # single call, set `DeleteDBInstances` to `true`. Otherwise, delete each
    # DB instance in the DB cluster before you delete the DB cluster.
    #
    # For more information on Amazon Aurora, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on Multi-AZ DB clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide*.
    query_operation delete_db_cluster, "DeleteDBCluster", ::AWS::RDS::DeleteDBClusterMessage, ::AWS::RDS::DeleteDBClusterResponse,
      errors: [DBClusterAutomatedBackupQuotaExceededFault, DBClusterNotFoundFault, DBClusterSnapshotAlreadyExistsFault, InvalidDBClusterSnapshotStateFault, InvalidDBClusterStateFault, InvalidGlobalClusterStateFault, KMSKeyNotAccessibleFault, {SnapshotQuotaExceededFault, "SnapshotQuotaExceeded", "SnapshotQuotaExceededFault"}],
      traits: {response_contains_sensitive: true}

    # Deletes automated backups using the `DbClusterResourceId` value of the
    # source DB cluster or the Amazon Resource Name (ARN) of the automated
    # backups.
    query_operation delete_db_cluster_automated_backup, "DeleteDBClusterAutomatedBackup", ::AWS::RDS::DeleteDBClusterAutomatedBackupMessage, ::AWS::RDS::DeleteDBClusterAutomatedBackupResponse,
      errors: [DBClusterAutomatedBackupNotFoundFault, InvalidDBClusterAutomatedBackupStateFault]

    # Deletes a custom endpoint and removes it from an Amazon Aurora DB
    # cluster.
    #
    # **Note:**
    #
    # This action only applies to Aurora DB clusters.
    query_operation delete_db_cluster_endpoint, "DeleteDBClusterEndpoint", ::AWS::RDS::DeleteDBClusterEndpointMessage, ::AWS::RDS::DBClusterEndpoint,
      errors: [DBClusterEndpointNotFoundFault, InvalidDBClusterEndpointStateFault, InvalidDBClusterStateFault]

    # Deletes a DB cluster group. You can't delete a DB cluster group that
    # has deletion protection enabled.
    #
    # Remove all DB clusters from the DB cluster group with
    # `RemoveDBClusterFromDBClusterGroup` before you delete it.
    query_operation delete_db_cluster_group, "DeleteDBClusterGroup", ::AWS::RDS::DeleteDBClusterGroupMessage, ::AWS::RDS::DeleteDBClusterGroupResponse,
      errors: [{DBClusterGroupNotFoundFault, "DBClusterGroupNotFound", "DBClusterGroupNotFoundFault"}, {InvalidDBClusterGroupStateFault, "InvalidDBClusterGroupState", "InvalidDBClusterGroupStateFault"}]

    # Deletes the automated backups of a DB cluster group.
    query_operation delete_db_cluster_group_automated_backup, "DeleteDBClusterGroupAutomatedBackup", ::AWS::RDS::DeleteDBClusterGroupAutomatedBackupMessage, ::AWS::RDS::DeleteDBClusterGroupAutomatedBackupResponse,
      errors: [{DBClusterGroupAutomatedBackupNotFoundFault, "DBClusterGroupAutomatedBackupNotFound", "DBClusterGroupAutomatedBackupNotFoundFault"}, {InvalidDBClusterGroupAutomatedBackupStateFault, "InvalidDBClusterGroupAutomatedBackupState", "InvalidDBClusterGroupAutomatedBackupStateFault"}]

    # Deletes a DB cluster group snapshot.
    query_operation delete_db_cluster_group_snapshot, "DeleteDBClusterGroupSnapshot", ::AWS::RDS::DeleteDBClusterGroupSnapshotMessage, ::AWS::RDS::DeleteDBClusterGroupSnapshotResponse,
      errors: [{DBClusterGroupSnapshotNotFoundFault, "DBClusterGroupSnapshotNotFound", "DBClusterGroupSnapshotNotFoundFault"}, {InvalidDBClusterGroupSnapshotStateFault, "InvalidDBClusterGroupSnapshotState", "InvalidDBClusterGroupSnapshotStateFault"}]

    # Deletes a specified DB cluster parameter group. The DB cluster
    # parameter group to be deleted can't be associated with any DB
    # clusters.
    #
    # For more information on Amazon Aurora, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on Multi-AZ DB clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide*.
    query_operation delete_db_cluster_parameter_group, "DeleteDBClusterParameterGroup", ::AWS::RDS::DeleteDBClusterParameterGroupMessage, nil, return_type: Nil,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {InvalidDBParameterGroupStateFault, "InvalidDBParameterGroupState", "InvalidDBParameterGroupStateFault"}]

    # Deletes a DB cluster snapshot. If the snapshot is being copied, the
    # copy operation is terminated.
    #
    # **Note:**
    #
    # The DB cluster snapshot must be in the `available` state to be
    # deleted.
    #
    # For more information on Amazon Aurora, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on Multi-AZ DB clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide*.
    query_operation delete_db_cluster_snapshot, "DeleteDBClusterSnapshot", ::AWS::RDS::DeleteDBClusterSnapshotMessage, ::AWS::RDS::DeleteDBClusterSnapshotResponse,
      errors: [DBClusterSnapshotNotFoundFault, InvalidDBClusterSnapshotStateFault]

    # Deletes a previously provisioned DB instance. When you delete a DB
    # instance, all automated backups for that instance are deleted and
    # can't be recovered. However, manual DB snapshots of the DB instance
    # aren't deleted.
    #
    # If you request a final DB snapshot, the status of the Amazon RDS DB
    # instance is `deleting` until the DB snapshot is created. This
    # operation can't be canceled or reverted after it begins. To monitor
    # the status of this operation, use `DescribeDBInstance`.
    #
    # When a DB instance is in a failure state and has a status of `failed`,
    # `incompatible-restore`, or `incompatible-network`, you can only delete
    # it when you skip creation of the final snapshot with the
    # `SkipFinalSnapshot` parameter.
    #
    # If the specified DB instance is part of an Amazon Aurora DB cluster,
    # you can't delete the DB instance if both of the following conditions
    # are true:
    #
    # - The DB cluster is a read replica of another Amazon Aurora DB
    #   cluster.
    # - The DB instance is the only instance in the DB cluster.
    #
    # To delete a DB instance in this case, first use the
    # `PromoteReadReplicaDBCluster` operation to promote the DB cluster so
    # that it's no longer a read replica. After the promotion completes, use
    # the `DeleteDBInstance` operation to delete the final instance in the
    # DB cluster.
    #
    # **Important:**
    #
    # For RDS Custom DB instances, deleting the DB instance permanently
    # deletes the EC2 instance and the associated EBS volumes. Make sure
    # that you don't terminate or delete these resources before you delete
    # the DB instance. Otherwise, deleting the DB instance and creation of
    # the final snapshot might fail.
    query_operation delete_db_instance, "DeleteDBInstance", ::AWS::RDS::DeleteDBInstanceMessage, ::AWS::RDS::DeleteDBInstanceResponse,
      errors: [{DBInstanceAutomatedBackupQuotaExceededFault, "DBInstanceAutomatedBackupQuotaExceeded", "DBInstanceAutomatedBackupQuotaExceededFault"}, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBSnapshotAlreadyExistsFault, "DBSnapshotAlreadyExists", "DBSnapshotAlreadyExistsFault"}, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, KMSKeyNotAccessibleFault, {SnapshotQuotaExceededFault, "SnapshotQuotaExceeded", "SnapshotQuotaExceededFault"}],
      traits: {response_contains_sensitive: true}

    # Deletes automated backups using the `DbiResourceId` value of the
    # source DB instance or the Amazon Resource Name (ARN) of the automated
    # backups.
    query_operation delete_db_instance_automated_backup, "DeleteDBInstanceAutomatedBackup", ::AWS::RDS::DeleteDBInstanceAutomatedBackupMessage, ::AWS::RDS::DeleteDBInstanceAutomatedBackupResponse,
      errors: [{DBInstanceAutomatedBackupNotFoundFault, "DBInstanceAutomatedBackupNotFound", "DBInstanceAutomatedBackupNotFoundFault"}, {InvalidDBInstanceAutomatedBackupStateFault, "InvalidDBInstanceAutomatedBackupState", "InvalidDBInstanceAutomatedBackupStateFault"}]

    # Deletes a specified DB parameter group. The DB parameter group to be
    # deleted can't be associated with any DB instances.
    query_operation delete_db_parameter_group, "DeleteDBParameterGroup", ::AWS::RDS::DeleteDBParameterGroupMessage, nil, return_type: Nil,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {InvalidDBParameterGroupStateFault, "InvalidDBParameterGroupState", "InvalidDBParameterGroupStateFault"}]

    # Deletes an existing DB proxy.
    query_operation delete_db_proxy, "DeleteDBProxy", ::AWS::RDS::DeleteDBProxyRequest, ::AWS::RDS::DeleteDBProxyResponse,
      errors: [DBProxyNotFoundFault, InvalidDBProxyStateFault]

    # Deletes a `DBProxyEndpoint`. Doing so removes the ability to access
    # the DB proxy using the endpoint that you defined. The endpoint that
    # you delete might have provided capabilities such as read/write or
    # read-only operations, or using a different VPC than the DB proxy's
    # default VPC.
    query_operation delete_db_proxy_endpoint, "DeleteDBProxyEndpoint", ::AWS::RDS::DeleteDBProxyEndpointRequest, ::AWS::RDS::DeleteDBProxyEndpointResponse,
      errors: [DBProxyEndpointNotFoundFault, InvalidDBProxyEndpointStateFault]

    # Deletes a DB security group.
    #
    # The specified DB security group must not be associated with any DB
    # instances.
    #
    # **Note:**
    #
    # EC2-Classic was retired on August 15, 2022. If you haven't migrated
    # from EC2-Classic to a VPC, we recommend that you migrate as soon as
    # possible. For more information, see [Migrate from EC2-Classic to a
    # VPC](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/vpc-migrate.html)
    # in the *Amazon EC2 User Guide*, the blog [EC2-Classic Networking is
    # Retiring – Here’s How to
    # Prepare](http://aws.amazon.com/blogs/aws/ec2-classic-is-retiring-heres-how-to-prepare/),
    # and [Moving a DB instance not in a VPC into a
    # VPC](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_VPC.Non-VPC2VPC.html)
    # in the *Amazon RDS User Guide*.
    query_operation delete_db_security_group, "DeleteDBSecurityGroup", ::AWS::RDS::DeleteDBSecurityGroupMessage, nil, return_type: Nil,
      errors: [{DBSecurityGroupNotFoundFault, "DBSecurityGroupNotFound", "DBSecurityGroupNotFoundFault"}, {InvalidDBSecurityGroupStateFault, "InvalidDBSecurityGroupState", "InvalidDBSecurityGroupStateFault"}]

    # Deletes an Aurora Limitless Database DB shard group.
    query_operation delete_db_shard_group, "DeleteDBShardGroup", ::AWS::RDS::DeleteDBShardGroupMessage, ::AWS::RDS::DBShardGroup,
      errors: [{DBShardGroupNotFoundFault, "DBShardGroupNotFound", "DBShardGroupNotFoundFault"}, InvalidDBClusterStateFault, {InvalidDBShardGroupStateFault, "InvalidDBShardGroupState", "InvalidDBShardGroupStateFault"}]

    # Deletes a DB snapshot. If the snapshot is being copied, the copy
    # operation is terminated.
    #
    # **Note:**
    #
    # The DB snapshot must be in the `available` state to be deleted.
    query_operation delete_db_snapshot, "DeleteDBSnapshot", ::AWS::RDS::DeleteDBSnapshotMessage, ::AWS::RDS::DeleteDBSnapshotResponse,
      errors: [{DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}, {InvalidDBSnapshotStateFault, "InvalidDBSnapshotState", "InvalidDBSnapshotStateFault"}]

    # Deletes a DB subnet group.
    #
    # **Note:**
    #
    # The specified database subnet group must not be associated with any DB
    # instances.
    query_operation delete_db_subnet_group, "DeleteDBSubnetGroup", ::AWS::RDS::DeleteDBSubnetGroupMessage, nil, return_type: Nil,
      errors: [DBSubnetGroupNotFoundFault, InvalidDBSubnetGroupStateFault, InvalidDBSubnetStateFault]

    # Deletes an RDS event notification subscription.
    query_operation delete_event_subscription, "DeleteEventSubscription", ::AWS::RDS::DeleteEventSubscriptionMessage, ::AWS::RDS::DeleteEventSubscriptionResponse,
      errors: [{InvalidEventSubscriptionStateFault, "InvalidEventSubscriptionState", "InvalidEventSubscriptionStateFault"}, {SubscriptionNotFoundFault, "SubscriptionNotFound", "SubscriptionNotFoundFault"}]

    # Deletes a global database cluster. The primary and secondary clusters
    # must already be detached or destroyed first.
    #
    # **Note:**
    #
    # This action only applies to Aurora DB clusters.
    query_operation delete_global_cluster, "DeleteGlobalCluster", ::AWS::RDS::DeleteGlobalClusterMessage, ::AWS::RDS::DeleteGlobalClusterResponse,
      errors: [GlobalClusterNotFoundFault, InvalidGlobalClusterStateFault]

    # Deletes a zero-ETL integration with Amazon Redshift.
    query_operation delete_integration, "DeleteIntegration", ::AWS::RDS::DeleteIntegrationMessage, ::AWS::RDS::Integration,
      errors: [IntegrationConflictOperationFault, IntegrationNotFoundFault, InvalidIntegrationStateFault]

    # Deletes an existing option group.
    query_operation delete_option_group, "DeleteOptionGroup", ::AWS::RDS::DeleteOptionGroupMessage, nil, return_type: Nil,
      errors: [InvalidOptionGroupStateFault, OptionGroupNotFoundFault]

    # Deletes a tenant database from your DB instance. This command only
    # applies to RDS for Oracle container database (CDB) instances.
    #
    # You can't delete a tenant database when it is the only tenant in the
    # DB instance.
    query_operation delete_tenant_database, "DeleteTenantDatabase", ::AWS::RDS::DeleteTenantDatabaseMessage, ::AWS::RDS::DeleteTenantDatabaseResponse,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBSnapshotAlreadyExistsFault, "DBSnapshotAlreadyExists", "DBSnapshotAlreadyExistsFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, {TenantDatabaseNotFoundFault, "TenantDatabaseNotFound", "TenantDatabaseNotFoundFault"}],
      traits: {response_contains_sensitive: true}

    # Remove the association between one or more `DBProxyTarget` data
    # structures and a `DBProxyTargetGroup`.
    query_operation deregister_db_proxy_targets, "DeregisterDBProxyTargets", ::AWS::RDS::DeregisterDBProxyTargetsRequest, ::AWS::RDS::DeregisterDBProxyTargetsResponse,
      errors: [DBProxyNotFoundFault, DBProxyTargetGroupNotFoundFault, DBProxyTargetNotFoundFault, InvalidDBProxyStateFault]

    # Lists all of the attributes for a customer account. The attributes
    # include Amazon RDS quotas for the account, such as the number of DB
    # instances allowed. The description for a quota includes the quota
    # name, current usage toward that quota, and the quota's maximum value.
    #
    # This command doesn't take any parameters.
    query_operation describe_account_attributes, "DescribeAccountAttributes", ::AWS::RDS::DescribeAccountAttributesMessage, ::AWS::RDS::AccountAttributesMessage

    # Describes one or more blue/green deployments.
    #
    # For more information, see [Using Amazon RDS Blue/Green Deployments for
    # database
    # updates](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/blue-green-deployments.html)
    # in the *Amazon RDS User Guide* and [Using Amazon RDS Blue/Green
    # Deployments for database
    # updates](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/blue-green-deployments.html)
    # in the *Amazon Aurora User Guide*.
    query_operation describe_blue_green_deployments, "DescribeBlueGreenDeployments", ::AWS::RDS::DescribeBlueGreenDeploymentsRequest, ::AWS::RDS::DescribeBlueGreenDeploymentsResponse,
      errors: [BlueGreenDeploymentNotFoundFault]

    # Describes branches. You can describe one branch, the branches of a DB
    # cluster, or all of your branches in the Amazon Web Services Region.
    #
    # Results are paginated. If more results are available, the response
    # includes a `Marker`. To get the next page, call `DescribeBranches`
    # again with that `Marker`.
    query_operation describe_branches, "DescribeBranches", ::AWS::RDS::DescribeBranchesMessage, ::AWS::RDS::DescribeBranchesResponse,
      errors: [{BranchNotFoundFault, "BranchNotFound", "BranchNotFoundFault"}, DBClusterNotFoundFault]

    # Lists the set of certificate authority (CA) certificates provided by
    # Amazon RDS for this Amazon Web Services account.
    #
    # For more information, see [Using SSL/TLS to encrypt a connection to a
    # DB
    # instance](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.SSL.html)
    # in the *Amazon RDS User Guide* and [Using SSL/TLS to encrypt a
    # connection to a DB
    # cluster](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.SSL.html)
    # in the *Amazon Aurora User Guide*.
    query_operation describe_certificates, "DescribeCertificates", ::AWS::RDS::DescribeCertificatesMessage, ::AWS::RDS::CertificateMessage,
      errors: [{CertificateNotFoundFault, "CertificateNotFound", "CertificateNotFoundFault"}]

    # Returns the times to which you can restore a data group.
    #
    # Specify `DataGroupIdentifier` to return the restore windows of a data
    # group. To return only the restore window that contains a specific
    # time, also specify `RestoreToTime`. Or specify
    # `DBClusterAutomatedBackupsArn` and `RestoreToTime` to return the data
    # groups that an automated backup contains at that time.
    query_operation describe_data_group_restore_windows, "DescribeDataGroupRestoreWindows", ::AWS::RDS::DescribeDataGroupRestoreWindowsMessage, ::AWS::RDS::DescribeDataGroupRestoreWindowsResponse,
      errors: [DataGroupRestoreWindowNotFoundFault, DBClusterAutomatedBackupNotFoundFault]

    # Returns information about data groups.
    query_operation describe_data_groups, "DescribeDataGroups", ::AWS::RDS::DescribeDataGroupsMessage, ::AWS::RDS::DescribeDataGroupsResponse,
      errors: [DataGroupNotFoundFault, DBClusterNotFoundFault]

    # Describes one or more DB capacity reservations. A DB capacity
    # reservation reserves capacity for Amazon RDS DB instances in one or
    # more Availability Zones.
    #
    # If you don't specify a `DBCapacityReservationIdentifier`, this
    # operation returns information about all DB capacity reservations for
    # your Amazon Web Services account.
    #
    # This operation supports pagination.
    query_operation describe_db_capacity_reservations, "DescribeDBCapacityReservations", ::AWS::RDS::DescribeDBCapacityReservationsRequest, ::AWS::RDS::DescribeDBCapacityReservationsResponse,
      errors: [{DBCapacityReservationNotFoundFault, "DBCapacityReservationNotFound", "DBCapacityReservationNotFoundFault"}]

    # Displays backups for both current and deleted DB clusters. For
    # example, use this operation to find details about automated backups
    # for previously deleted clusters. Current clusters are returned for
    # both the `DescribeDBClusterAutomatedBackups` and `DescribeDBClusters`
    # operations.
    #
    # All parameters are optional.
    query_operation describe_db_cluster_automated_backups, "DescribeDBClusterAutomatedBackups", ::AWS::RDS::DescribeDBClusterAutomatedBackupsMessage, ::AWS::RDS::DBClusterAutomatedBackupMessage,
      errors: [DBClusterAutomatedBackupNotFoundFault]

    # Returns information about backtracks for a DB cluster.
    #
    # For more information on Amazon Aurora, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # **Note:**
    #
    # This action only applies to Aurora MySQL DB clusters.
    query_operation describe_db_cluster_backtracks, "DescribeDBClusterBacktracks", ::AWS::RDS::DescribeDBClusterBacktracksMessage, ::AWS::RDS::DBClusterBacktrackMessage,
      errors: [DBClusterBacktrackNotFoundFault, DBClusterNotFoundFault]

    # Returns information about endpoints for an Amazon Aurora DB cluster.
    #
    # **Note:**
    #
    # This action only applies to Aurora DB clusters.
    query_operation describe_db_cluster_endpoints, "DescribeDBClusterEndpoints", ::AWS::RDS::DescribeDBClusterEndpointsMessage, ::AWS::RDS::DBClusterEndpointMessage,
      errors: [DBClusterNotFoundFault]

    # Returns the DB clusters that were members of a DB cluster group at a
    # specified point in time, from the automated backups of the DB cluster
    # group, and the time interval during which each DB cluster was a
    # member. Use this operation to find the DB clusters that you can
    # restore to that point in time.
    #
    # You must specify `RestoreToTime`, and either
    # `DBClusterGroupIdentifier` or `DBClusterGroupResourceId`.
    query_operation describe_db_cluster_group_automated_backup_members, "DescribeDBClusterGroupAutomatedBackupMembers", ::AWS::RDS::DescribeDBClusterGroupAutomatedBackupMembersMessage, ::AWS::RDS::DescribeDBClusterGroupAutomatedBackupMembersResponse,
      errors: [{DBClusterGroupAutomatedBackupNotFoundFault, "DBClusterGroupAutomatedBackupNotFound", "DBClusterGroupAutomatedBackupNotFoundFault"}]

    # Returns the automated backups of DB cluster groups, including retained
    # automated backups of deleted DB cluster groups.
    query_operation describe_db_cluster_group_automated_backups, "DescribeDBClusterGroupAutomatedBackups", ::AWS::RDS::DescribeDBClusterGroupAutomatedBackupsMessage, ::AWS::RDS::DescribeDBClusterGroupAutomatedBackupsResponse,
      errors: [{DBClusterGroupAutomatedBackupNotFoundFault, "DBClusterGroupAutomatedBackupNotFound", "DBClusterGroupAutomatedBackupNotFoundFault"}]

    # Returns information about DB cluster groups.
    query_operation describe_db_cluster_groups, "DescribeDBClusterGroups", ::AWS::RDS::DescribeDBClusterGroupsMessage, ::AWS::RDS::DescribeDBClusterGroupsResponse,
      errors: [{DBClusterGroupNotFoundFault, "DBClusterGroupNotFound", "DBClusterGroupNotFoundFault"}]

    # Returns information about DB cluster group snapshots.
    query_operation describe_db_cluster_group_snapshots, "DescribeDBClusterGroupSnapshots", ::AWS::RDS::DescribeDBClusterGroupSnapshotsMessage, ::AWS::RDS::DescribeDBClusterGroupSnapshotsResponse,
      errors: [{DBClusterGroupSnapshotNotFoundFault, "DBClusterGroupSnapshotNotFound", "DBClusterGroupSnapshotNotFoundFault"}]

    # Returns a list of `DBClusterParameterGroup` descriptions. If a
    # `DBClusterParameterGroupName` parameter is specified, the list will
    # contain only the description of the specified DB cluster parameter
    # group.
    #
    # For more information on Amazon Aurora, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on Multi-AZ DB clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide*.
    query_operation describe_db_cluster_parameter_groups, "DescribeDBClusterParameterGroups", ::AWS::RDS::DescribeDBClusterParameterGroupsMessage, ::AWS::RDS::DBClusterParameterGroupsMessage,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}]

    # Returns the detailed parameter list for a particular DB cluster
    # parameter group.
    #
    # For more information on Amazon Aurora, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on Multi-AZ DB clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide*.
    query_operation describe_db_cluster_parameters, "DescribeDBClusterParameters", ::AWS::RDS::DescribeDBClusterParametersMessage, ::AWS::RDS::DBClusterParameterGroupDetails,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}]

    # Describes existing Amazon Aurora DB clusters and Multi-AZ DB clusters.
    # This API supports pagination.
    #
    # For more information on Amazon Aurora DB clusters, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on Multi-AZ DB clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide*.
    #
    # This operation can also return information for Amazon Neptune DB
    # instances and Amazon DocumentDB instances.
    query_operation describe_db_clusters, "DescribeDBClusters", ::AWS::RDS::DescribeDBClustersMessage, ::AWS::RDS::DBClusterMessage,
      errors: [DBClusterNotFoundFault],
      traits: {response_contains_sensitive: true}

    # Returns a list of DB cluster snapshot attribute names and values for a
    # manual DB cluster snapshot.
    #
    # When sharing snapshots with other Amazon Web Services accounts,
    # `DescribeDBClusterSnapshotAttributes` returns the `restore` attribute
    # and a list of IDs for the Amazon Web Services accounts that are
    # authorized to copy or restore the manual DB cluster snapshot. If `all`
    # is included in the list of values for the `restore` attribute, then
    # the manual DB cluster snapshot is public and can be copied or restored
    # by all Amazon Web Services accounts.
    #
    # To add or remove access for an Amazon Web Services account to copy or
    # restore a manual DB cluster snapshot, or to make the manual DB cluster
    # snapshot public or private, use the `ModifyDBClusterSnapshotAttribute`
    # API action.
    query_operation describe_db_cluster_snapshot_attributes, "DescribeDBClusterSnapshotAttributes", ::AWS::RDS::DescribeDBClusterSnapshotAttributesMessage, ::AWS::RDS::DescribeDBClusterSnapshotAttributesResponse,
      errors: [DBClusterSnapshotNotFoundFault]

    # Returns information about the data groups in DB cluster snapshots.
    query_operation describe_db_cluster_snapshot_data_groups, "DescribeDBClusterSnapshotDataGroups", ::AWS::RDS::DescribeDBClusterSnapshotDataGroupsMessage, ::AWS::RDS::DescribeDBClusterSnapshotDataGroupsResponse,
      errors: [DBClusterSnapshotDataGroupNotFoundFault, DBClusterSnapshotNotFoundFault]

    # Returns information about DB cluster snapshots. This API action
    # supports pagination.
    #
    # For more information on Amazon Aurora DB clusters, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on Multi-AZ DB clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide*.
    query_operation describe_db_cluster_snapshots, "DescribeDBClusterSnapshots", ::AWS::RDS::DescribeDBClusterSnapshotsMessage, ::AWS::RDS::DBClusterSnapshotMessage,
      errors: [DBClusterSnapshotNotFoundFault]

    # Describes the properties of specific versions of DB engines.
    query_operation describe_db_engine_versions, "DescribeDBEngineVersions", ::AWS::RDS::DescribeDBEngineVersionsMessage, ::AWS::RDS::DBEngineVersionMessage

    # Displays backups for both current and deleted instances. For example,
    # use this operation to find details about automated backups for
    # previously deleted instances. Current instances with retention periods
    # greater than zero (0) are returned for both the
    # `DescribeDBInstanceAutomatedBackups` and `DescribeDBInstances`
    # operations.
    #
    # All parameters are optional.
    query_operation describe_db_instance_automated_backups, "DescribeDBInstanceAutomatedBackups", ::AWS::RDS::DescribeDBInstanceAutomatedBackupsMessage, ::AWS::RDS::DBInstanceAutomatedBackupMessage,
      errors: [{DBInstanceAutomatedBackupNotFoundFault, "DBInstanceAutomatedBackupNotFound", "DBInstanceAutomatedBackupNotFoundFault"}]

    # Describes provisioned RDS instances. This API supports pagination.
    #
    # **Note:**
    #
    # This operation can also return information for Amazon Neptune DB
    # instances and Amazon DocumentDB instances.
    query_operation describe_db_instances, "DescribeDBInstances", ::AWS::RDS::DescribeDBInstancesMessage, ::AWS::RDS::DBInstanceMessage,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}],
      traits: {response_contains_sensitive: true}

    # Returns a list of DB log files for the DB instance.
    #
    # This command doesn't apply to RDS Custom.
    query_operation describe_db_log_files, "DescribeDBLogFiles", ::AWS::RDS::DescribeDBLogFilesMessage, ::AWS::RDS::DescribeDBLogFilesResponse,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBInstanceNotReadyFault, "DBInstanceNotReady", "DBInstanceNotReadyFault"}]

    # Describes the properties of specific major versions of DB engines.
    query_operation describe_db_major_engine_versions, "DescribeDBMajorEngineVersions", ::AWS::RDS::DescribeDBMajorEngineVersionsRequest, ::AWS::RDS::DescribeDBMajorEngineVersionsResponse

    # Returns a list of `DBParameterGroup` descriptions. If a
    # `DBParameterGroupName` is specified, the list will contain only the
    # description of the specified DB parameter group.
    query_operation describe_db_parameter_groups, "DescribeDBParameterGroups", ::AWS::RDS::DescribeDBParameterGroupsMessage, ::AWS::RDS::DBParameterGroupsMessage,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}]

    # Returns the detailed parameter list for a particular DB parameter
    # group.
    query_operation describe_db_parameters, "DescribeDBParameters", ::AWS::RDS::DescribeDBParametersMessage, ::AWS::RDS::DBParameterGroupDetails,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}]

    # Returns information about DB proxies.
    query_operation describe_db_proxies, "DescribeDBProxies", ::AWS::RDS::DescribeDBProxiesRequest, ::AWS::RDS::DescribeDBProxiesResponse,
      errors: [DBProxyNotFoundFault]

    # Returns information about DB proxy endpoints.
    query_operation describe_db_proxy_endpoints, "DescribeDBProxyEndpoints", ::AWS::RDS::DescribeDBProxyEndpointsRequest, ::AWS::RDS::DescribeDBProxyEndpointsResponse,
      errors: [DBProxyEndpointNotFoundFault, DBProxyNotFoundFault]

    # Returns information about DB proxy target groups, represented by
    # `DBProxyTargetGroup` data structures.
    query_operation describe_db_proxy_target_groups, "DescribeDBProxyTargetGroups", ::AWS::RDS::DescribeDBProxyTargetGroupsRequest, ::AWS::RDS::DescribeDBProxyTargetGroupsResponse,
      errors: [DBProxyNotFoundFault, DBProxyTargetGroupNotFoundFault, InvalidDBProxyStateFault],
      traits: {response_contains_sensitive: true}

    # Returns information about `DBProxyTarget` objects. This API supports
    # pagination.
    query_operation describe_db_proxy_targets, "DescribeDBProxyTargets", ::AWS::RDS::DescribeDBProxyTargetsRequest, ::AWS::RDS::DescribeDBProxyTargetsResponse,
      errors: [DBProxyNotFoundFault, DBProxyTargetGroupNotFoundFault, DBProxyTargetNotFoundFault, InvalidDBProxyStateFault]

    # Describes the recommendations to resolve the issues for your DB
    # instances, DB clusters, and DB parameter groups.
    query_operation describe_db_recommendations, "DescribeDBRecommendations", ::AWS::RDS::DescribeDBRecommendationsMessage, ::AWS::RDS::DBRecommendationsMessage

    # Returns a list of `DBSecurityGroup` descriptions. If a
    # `DBSecurityGroupName` is specified, the list will contain only the
    # descriptions of the specified DB security group.
    #
    # **Note:**
    #
    # EC2-Classic was retired on August 15, 2022. If you haven't migrated
    # from EC2-Classic to a VPC, we recommend that you migrate as soon as
    # possible. For more information, see [Migrate from EC2-Classic to a
    # VPC](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/vpc-migrate.html)
    # in the *Amazon EC2 User Guide*, the blog [EC2-Classic Networking is
    # Retiring – Here’s How to
    # Prepare](http://aws.amazon.com/blogs/aws/ec2-classic-is-retiring-heres-how-to-prepare/),
    # and [Moving a DB instance not in a VPC into a
    # VPC](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_VPC.Non-VPC2VPC.html)
    # in the *Amazon RDS User Guide*.
    query_operation describe_db_security_groups, "DescribeDBSecurityGroups", ::AWS::RDS::DescribeDBSecurityGroupsMessage, ::AWS::RDS::DBSecurityGroupMessage,
      errors: [{DBSecurityGroupNotFoundFault, "DBSecurityGroupNotFound", "DBSecurityGroupNotFoundFault"}]

    # Describes existing Aurora Limitless Database DB shard groups.
    query_operation describe_db_shard_groups, "DescribeDBShardGroups", ::AWS::RDS::DescribeDBShardGroupsMessage, ::AWS::RDS::DescribeDBShardGroupsResponse,
      errors: [DBClusterNotFoundFault, {DBShardGroupNotFoundFault, "DBShardGroupNotFound", "DBShardGroupNotFoundFault"}]

    # Returns a list of DB snapshot attribute names and values for a manual
    # DB snapshot.
    #
    # When sharing snapshots with other Amazon Web Services accounts,
    # `DescribeDBSnapshotAttributes` returns the `restore` attribute and a
    # list of IDs for the Amazon Web Services accounts that are authorized
    # to copy or restore the manual DB snapshot. If `all` is included in the
    # list of values for the `restore` attribute, then the manual DB
    # snapshot is public and can be copied or restored by all Amazon Web
    # Services accounts.
    #
    # To add or remove access for an Amazon Web Services account to copy or
    # restore a manual DB snapshot, or to make the manual DB snapshot public
    # or private, use the `ModifyDBSnapshotAttribute` API action.
    query_operation describe_db_snapshot_attributes, "DescribeDBSnapshotAttributes", ::AWS::RDS::DescribeDBSnapshotAttributesMessage, ::AWS::RDS::DescribeDBSnapshotAttributesResponse,
      errors: [{DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}]

    # Returns information about DB snapshots. This API action supports
    # pagination.
    query_operation describe_db_snapshots, "DescribeDBSnapshots", ::AWS::RDS::DescribeDBSnapshotsMessage, ::AWS::RDS::DBSnapshotMessage,
      errors: [{DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}]

    # Describes the tenant databases that exist in a DB snapshot. This
    # command only applies to RDS for Oracle DB instances in the
    # multi-tenant configuration.
    #
    # You can use this command to inspect the tenant databases within a
    # snapshot before restoring it. You can't directly interact with the
    # tenant databases in a DB snapshot. If you restore a snapshot that was
    # taken from DB instance using the multi-tenant configuration, you
    # restore all its tenant databases.
    query_operation describe_db_snapshot_tenant_databases, "DescribeDBSnapshotTenantDatabases", ::AWS::RDS::DescribeDBSnapshotTenantDatabasesMessage, ::AWS::RDS::DBSnapshotTenantDatabasesMessage,
      errors: [{DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}]

    # Returns a list of DBSubnetGroup descriptions. If a DBSubnetGroupName
    # is specified, the list will contain only the descriptions of the
    # specified DBSubnetGroup.
    #
    # For an overview of CIDR ranges, go to the [Wikipedia
    # Tutorial](http://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing).
    query_operation describe_db_subnet_groups, "DescribeDBSubnetGroups", ::AWS::RDS::DescribeDBSubnetGroupsMessage, ::AWS::RDS::DBSubnetGroupMessage,
      errors: [DBSubnetGroupNotFoundFault]

    # Returns the default engine and system parameter information for the
    # cluster database engine.
    #
    # For more information on Amazon Aurora, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    query_operation describe_engine_default_cluster_parameters, "DescribeEngineDefaultClusterParameters", ::AWS::RDS::DescribeEngineDefaultClusterParametersMessage, ::AWS::RDS::DescribeEngineDefaultClusterParametersResponse

    # Returns the default engine and system parameter information for the
    # specified database engine.
    query_operation describe_engine_default_parameters, "DescribeEngineDefaultParameters", ::AWS::RDS::DescribeEngineDefaultParametersMessage, ::AWS::RDS::DescribeEngineDefaultParametersResponse

    # Displays a list of categories for all event source types, or, if
    # specified, for a specified source type. You can also see this list in
    # the "Amazon RDS event categories and event messages" section of the
    # [Amazon RDS User
    # Guide](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Events.Messages.html)
    # or the [Amazon Aurora User
    # Guide](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_Events.Messages.html).
    query_operation describe_event_categories, "DescribeEventCategories", ::AWS::RDS::DescribeEventCategoriesMessage, ::AWS::RDS::EventCategoriesMessage

    # Returns events related to DB instances, DB clusters, DB parameter
    # groups, DB security groups, DB snapshots, DB cluster snapshots, and
    # RDS Proxies for the past 14 days. Events specific to a particular DB
    # instance, DB cluster, DB parameter group, DB security group, DB
    # snapshot, DB cluster snapshot group, or RDS Proxy can be obtained by
    # providing the name as a parameter.
    #
    # For more information on working with events, see [Monitoring Amazon
    # RDS
    # events](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/working-with-events.html)
    # in the *Amazon RDS User Guide* and [Monitoring Amazon Aurora
    # events](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/working-with-events.html)
    # in the *Amazon Aurora User Guide*.
    #
    # **Note:**
    #
    # By default, RDS returns events that were generated in the past hour.
    query_operation describe_events, "DescribeEvents", ::AWS::RDS::DescribeEventsMessage, ::AWS::RDS::EventsMessage

    # Lists all the subscription descriptions for a customer account. The
    # description for a subscription includes `SubscriptionName`,
    # `SNSTopicARN`, `CustomerID`, `SourceType`, `SourceID`, `CreationTime`,
    # and `Status`.
    #
    # If you specify a `SubscriptionName`, lists the description for that
    # subscription.
    query_operation describe_event_subscriptions, "DescribeEventSubscriptions", ::AWS::RDS::DescribeEventSubscriptionsMessage, ::AWS::RDS::EventSubscriptionsMessage,
      errors: [{SubscriptionNotFoundFault, "SubscriptionNotFound", "SubscriptionNotFoundFault"}]

    # Returns information about a snapshot or cluster export to Amazon S3.
    # This API operation supports pagination.
    query_operation describe_export_tasks, "DescribeExportTasks", ::AWS::RDS::DescribeExportTasksMessage, ::AWS::RDS::ExportTasksMessage,
      errors: [{ExportTaskNotFoundFault, "ExportTaskNotFound", "ExportTaskNotFoundFault"}]

    # Returns information about Aurora global database clusters. This API
    # supports pagination.
    #
    # For more information on Amazon Aurora, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # **Note:**
    #
    # This action only applies to Aurora DB clusters.
    query_operation describe_global_clusters, "DescribeGlobalClusters", ::AWS::RDS::DescribeGlobalClustersMessage, ::AWS::RDS::GlobalClustersMessage,
      errors: [GlobalClusterNotFoundFault]

    # Describe one or more zero-ETL integrations with Amazon Redshift.
    query_operation describe_integrations, "DescribeIntegrations", ::AWS::RDS::DescribeIntegrationsMessage, ::AWS::RDS::DescribeIntegrationsResponse,
      errors: [IntegrationNotFoundFault]

    # Describes all available options for the specified engine.
    query_operation describe_option_group_options, "DescribeOptionGroupOptions", ::AWS::RDS::DescribeOptionGroupOptionsMessage, ::AWS::RDS::OptionGroupOptionsMessage

    # Describes the available option groups.
    query_operation describe_option_groups, "DescribeOptionGroups", ::AWS::RDS::DescribeOptionGroupsMessage, ::AWS::RDS::OptionGroups,
      errors: [OptionGroupNotFoundFault],
      traits: {response_contains_sensitive: true}

    # Describes the orderable DB instance options for a specified DB engine.
    query_operation describe_orderable_db_instance_options, "DescribeOrderableDBInstanceOptions", ::AWS::RDS::DescribeOrderableDBInstanceOptionsMessage, ::AWS::RDS::OrderableDBInstanceOptionsMessage

    # Returns a list of resources (for example, DB instances) that have at
    # least one pending maintenance action.
    #
    # This API follows an eventual consistency model. This means that the
    # result of the `DescribePendingMaintenanceActions` command might not be
    # immediately visible to all subsequent RDS commands. Keep this in mind
    # when you use `DescribePendingMaintenanceActions` immediately after
    # using a previous API command such as `ApplyPendingMaintenanceActions`.
    query_operation describe_pending_maintenance_actions, "DescribePendingMaintenanceActions", ::AWS::RDS::DescribePendingMaintenanceActionsMessage, ::AWS::RDS::PendingMaintenanceActionsMessage,
      errors: [ResourceNotFoundFault]

    # Returns information about reserved DB instances for this account, or
    # about a specified reserved DB instance.
    query_operation describe_reserved_db_instances, "DescribeReservedDBInstances", ::AWS::RDS::DescribeReservedDBInstancesMessage, ::AWS::RDS::ReservedDBInstanceMessage,
      errors: [{ReservedDBInstanceNotFoundFault, "ReservedDBInstanceNotFound", "ReservedDBInstanceNotFoundFault"}]

    # Lists available reserved DB instance offerings.
    query_operation describe_reserved_db_instances_offerings, "DescribeReservedDBInstancesOfferings", ::AWS::RDS::DescribeReservedDBInstancesOfferingsMessage, ::AWS::RDS::ReservedDBInstancesOfferingMessage,
      errors: [{ReservedDBInstancesOfferingNotFoundFault, "ReservedDBInstancesOfferingNotFound", "ReservedDBInstancesOfferingNotFoundFault"}]

    # Describes the properties of specific platform versions for Aurora
    # Serverless v2.
    query_operation describe_serverless_v2_platform_versions, "DescribeServerlessV2PlatformVersions", ::AWS::RDS::DescribeServerlessV2PlatformVersionsMessage, ::AWS::RDS::ServerlessV2PlatformVersionsMessage

    # Returns a list of the source Amazon Web Services Regions where the
    # current Amazon Web Services Region can create a read replica, copy a
    # DB snapshot from, or replicate automated backups from.
    #
    # Use this operation to determine whether cross-Region features are
    # supported between other Regions and your current Region. This
    # operation supports pagination.
    #
    # To return information about the Regions that are enabled for your
    # account, or all Regions, use the EC2 operation `DescribeRegions`. For
    # more information, see
    # [DescribeRegions](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeRegions.html)
    # in the *Amazon EC2 API Reference*.
    query_operation describe_source_regions, "DescribeSourceRegions", ::AWS::RDS::DescribeSourceRegionsMessage, ::AWS::RDS::SourceRegionMessage

    # Describes the tenant databases in a DB instance that uses the
    # multi-tenant configuration. Only RDS for Oracle CDB instances are
    # supported.
    query_operation describe_tenant_databases, "DescribeTenantDatabases", ::AWS::RDS::DescribeTenantDatabasesMessage, ::AWS::RDS::TenantDatabasesMessage,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}],
      traits: {response_contains_sensitive: true}

    # You can call `DescribeValidDBInstanceModifications` to learn what
    # modifications you can make to your DB instance. You can use this
    # information when you call `ModifyDBInstance`.
    #
    # This command doesn't apply to RDS Custom.
    query_operation describe_valid_db_instance_modifications, "DescribeValidDBInstanceModifications", ::AWS::RDS::DescribeValidDBInstanceModificationsMessage, ::AWS::RDS::DescribeValidDBInstanceModificationsResponse,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}]

    # Disables the HTTP endpoint for the specified DB cluster. Disabling
    # this endpoint disables RDS Data API.
    #
    # For more information, see [Using RDS Data
    # API](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/data-api.html)
    # in the *Amazon Aurora User Guide*.
    #
    # **Note:**
    #
    # This operation applies only to Aurora Serverless v2 and provisioned DB
    # clusters. To disable the HTTP endpoint for Aurora Serverless v1 DB
    # clusters, use the `EnableHttpEndpoint` parameter of the
    # `ModifyDBCluster` operation.
    query_operation disable_http_endpoint, "DisableHttpEndpoint", ::AWS::RDS::DisableHttpEndpointRequest, ::AWS::RDS::DisableHttpEndpointResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # Downloads all or a portion of the specified log file, up to 1 MB in
    # size.
    #
    # This command doesn't apply to RDS Custom.
    #
    # **Note:**
    #
    # This operation uses resources on database instances. Because of this,
    # we recommend publishing database logs to CloudWatch and then using the
    # GetLogEvents operation. For more information, see
    # [GetLogEvents](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_GetLogEvents.html)
    # in the *Amazon CloudWatch Logs API Reference*.
    query_operation download_db_log_file_portion, "DownloadDBLogFilePortion", ::AWS::RDS::DownloadDBLogFilePortionMessage, ::AWS::RDS::DownloadDBLogFilePortionDetails,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBInstanceNotReadyFault, "DBInstanceNotReady", "DBInstanceNotReadyFault"}, DBLogFileNotFoundFault],
      traits: {response_contains_sensitive: true}

    # Enables the HTTP endpoint for the DB cluster. By default, the HTTP
    # endpoint isn't enabled.
    #
    # When enabled, this endpoint provides a connectionless web service API
    # (RDS Data API) for running SQL queries on the Aurora DB cluster. You
    # can also query your database from inside the RDS console with the RDS
    # query editor.
    #
    # For more information, see [Using RDS Data
    # API](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/data-api.html)
    # in the *Amazon Aurora User Guide*.
    #
    # **Note:**
    #
    # This operation applies only to Aurora Serverless v2 and provisioned DB
    # clusters. To enable the HTTP endpoint for Aurora Serverless v1 DB
    # clusters, use the `EnableHttpEndpoint` parameter of the
    # `ModifyDBCluster` operation.
    query_operation enable_http_endpoint, "EnableHttpEndpoint", ::AWS::RDS::EnableHttpEndpointRequest, ::AWS::RDS::EnableHttpEndpointResponse,
      errors: [InvalidResourceStateFault, ResourceNotFoundFault]

    # Forces a failover for a DB cluster.
    #
    # For an Aurora DB cluster, failover for a DB cluster promotes one of
    # the Aurora Replicas (read-only instances) in the DB cluster to be the
    # primary DB instance (the cluster writer).
    #
    # For a Multi-AZ DB cluster, after RDS terminates the primary DB
    # instance, the internal monitoring system detects that the primary DB
    # instance is unhealthy and promotes a readable standby (read-only
    # instances) in the DB cluster to be the primary DB instance (the
    # cluster writer). Failover times are typically less than 35 seconds.
    #
    # An Amazon Aurora DB cluster automatically fails over to an Aurora
    # Replica, if one exists, when the primary DB instance fails. A Multi-AZ
    # DB cluster automatically fails over to a readable standby DB instance
    # when the primary DB instance fails.
    #
    # To simulate a failure of a primary instance for testing, you can force
    # a failover. Because each instance in a DB cluster has its own endpoint
    # address, make sure to clean up and re-establish any existing
    # connections that use those endpoint addresses when the failover is
    # complete.
    #
    # For more information on Amazon Aurora DB clusters, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on Multi-AZ DB clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide*.
    query_operation failover_db_cluster, "FailoverDBCluster", ::AWS::RDS::FailoverDBClusterMessage, ::AWS::RDS::FailoverDBClusterResponse,
      errors: [DBClusterNotFoundFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}],
      traits: {response_contains_sensitive: true}

    # Promotes the specified secondary DB cluster to be the primary DB
    # cluster in the global database cluster to fail over or switch over a
    # global database. Switchover operations were previously called "managed
    # planned failovers."
    #
    # **Note:**
    #
    # Although this operation can be used either to fail over or to switch
    # over a global database cluster, its intended use is for global
    # database failover. To switch over a global database cluster, we
    # recommend that you use the SwitchoverGlobalCluster operation instead.
    #
    # How you use this operation depends on whether you are failing over or
    # switching over your global database cluster:
    #
    # - Failing over - Specify the `AllowDataLoss` parameter and don't
    #   specify the `Switchover` parameter.
    # - Switching over - Specify the `Switchover` parameter or omit it, but
    #   don't specify the `AllowDataLoss` parameter.
    #
    # **About failing over and switching over**
    #
    # While failing over and switching over a global database cluster both
    # change the primary DB cluster, you use these operations for different
    # reasons:
    #
    # - *Failing over* - Use this operation to respond to an unplanned
    #   event, such as a Regional disaster in the primary Region. Failing
    #   over can result in a loss of write transaction data that wasn't
    #   replicated to the chosen secondary before the failover event
    #   occurred. However, the recovery process that promotes a DB instance
    #   on the chosen seconday DB cluster to be the primary writer DB
    #   instance guarantees that the data is in a transactionally consistent
    #   state. For more information about failing over an Amazon Aurora
    #   global database, see [Performing managed failovers for Aurora global
    #   databases](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-global-database-disaster-recovery.html#aurora-global-database-failover.managed-unplanned)
    #   in the *Amazon Aurora User Guide*.
    # - *Switching over* - Use this operation on a healthy global database
    #   cluster for planned events, such as Regional rotation or to fail
    #   back to the original primary DB cluster after a failover operation.
    #   With this operation, there is no data loss. For more information
    #   about switching over an Amazon Aurora global database, see
    #   [Performing switchovers for Aurora global
    #   databases](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-global-database-disaster-recovery.html#aurora-global-database-disaster-recovery.managed-failover)
    #   in the *Amazon Aurora User Guide*.
    query_operation failover_global_cluster, "FailoverGlobalCluster", ::AWS::RDS::FailoverGlobalClusterMessage, ::AWS::RDS::FailoverGlobalClusterResponse,
      errors: [DBClusterNotFoundFault, GlobalClusterNotFoundFault, InvalidDBClusterStateFault, InvalidGlobalClusterStateFault]

    # Lists all tags on an Amazon RDS resource.
    #
    # For an overview on tagging an Amazon RDS resource, see [Tagging Amazon
    # RDS
    # Resources](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Tagging.html)
    # in the *Amazon RDS User Guide* or [Tagging Amazon Aurora and Amazon
    # RDS
    # Resources](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_Tagging.html)
    # in the *Amazon Aurora User Guide*.
    query_operation list_tags_for_resource, "ListTagsForResource", ::AWS::RDS::ListTagsForResourceMessage, ::AWS::RDS::TagListMessage,
      errors: [BlueGreenDeploymentNotFoundFault, {BranchNotFoundFault, "BranchNotFound", "BranchNotFoundFault"}, DataGroupNotFoundFault, {DBCapacityReservationNotFoundFault, "DBCapacityReservationNotFound", "DBCapacityReservationNotFoundFault"}, {DBClusterGroupAutomatedBackupNotFoundFault, "DBClusterGroupAutomatedBackupNotFound", "DBClusterGroupAutomatedBackupNotFoundFault"}, {DBClusterGroupNotFoundFault, "DBClusterGroupNotFound", "DBClusterGroupNotFoundFault"}, {DBClusterGroupSnapshotNotFoundFault, "DBClusterGroupSnapshotNotFound", "DBClusterGroupSnapshotNotFoundFault"}, DBClusterNotFoundFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, DBProxyEndpointNotFoundFault, DBProxyNotFoundFault, DBProxyTargetGroupNotFoundFault, {DBShardGroupNotFoundFault, "DBShardGroupNotFound", "DBShardGroupNotFoundFault"}, {DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}, DBSnapshotTenantDatabaseNotFoundFault, IntegrationNotFoundFault, {TenantDatabaseNotFoundFault, "TenantDatabaseNotFound", "TenantDatabaseNotFoundFault"}]

    # Changes the audit policy state of a database activity stream to either
    # locked (default) or unlocked. A locked policy is read-only, whereas an
    # unlocked policy is read/write. If your activity stream is started and
    # locked, you can unlock it, customize your audit policy, and then lock
    # your activity stream. Restarting the activity stream isn't required.
    # For more information, see [Modifying a database activity
    # stream](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/DBActivityStreams.Modifying.html)
    # in the *Amazon RDS User Guide*.
    #
    # This operation is supported for RDS for Oracle and Microsoft SQL
    # Server.
    query_operation modify_activity_stream, "ModifyActivityStream", ::AWS::RDS::ModifyActivityStreamRequest, ::AWS::RDS::ModifyActivityStreamResponse,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, ResourceNotFoundFault]

    # Override the system-default Secure Sockets Layer/Transport Layer
    # Security (SSL/TLS) certificate for Amazon RDS for new DB instances, or
    # remove the override.
    #
    # By using this operation, you can specify an RDS-approved SSL/TLS
    # certificate for new DB instances that is different from the default
    # certificate provided by RDS. You can also use this operation to remove
    # the override, so that new DB instances use the default certificate
    # provided by RDS.
    #
    # You might need to override the default certificate in the following
    # situations:
    #
    # - You already migrated your applications to support the latest
    #   certificate authority (CA) certificate, but the new CA certificate
    #   is not yet the RDS default CA certificate for the specified Amazon
    #   Web Services Region.
    # - RDS has already moved to a new default CA certificate for the
    #   specified Amazon Web Services Region, but you are still in the
    #   process of supporting the new CA certificate. In this case, you
    #   temporarily need additional time to finish your application changes.
    #
    # For more information about rotating your SSL/TLS certificate for RDS
    # DB engines, see [Rotating Your SSL/TLS
    # Certificate](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.SSL-certificate-rotation.html)
    # in the *Amazon RDS User Guide*.
    #
    # For more information about rotating your SSL/TLS certificate for
    # Aurora DB engines, see [Rotating Your SSL/TLS
    # Certificate](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.SSL-certificate-rotation.html)
    # in the *Amazon Aurora User Guide*.
    query_operation modify_certificates, "ModifyCertificates", ::AWS::RDS::ModifyCertificatesMessage, ::AWS::RDS::ModifyCertificatesResponse,
      errors: [{CertificateNotFoundFault, "CertificateNotFound", "CertificateNotFoundFault"}]

    # Set the capacity of an Aurora Serverless v1 DB cluster to a specific
    # value.
    #
    # Aurora Serverless v1 scales seamlessly based on the workload on the DB
    # cluster. In some cases, the capacity might not scale fast enough to
    # meet a sudden change in workload, such as a large number of new
    # transactions. Call `ModifyCurrentDBClusterCapacity` to set the
    # capacity explicitly.
    #
    # After this call sets the DB cluster capacity, Aurora Serverless v1 can
    # automatically scale the DB cluster based on the cooldown period for
    # scaling up and the cooldown period for scaling down.
    #
    # For more information about Aurora Serverless v1, see [Using Amazon
    # Aurora Serverless
    # v1](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-serverless.html)
    # in the *Amazon Aurora User Guide*.
    #
    # **Important:**
    #
    # If you call `ModifyCurrentDBClusterCapacity` with the default
    # `TimeoutAction`, connections that prevent Aurora Serverless v1 from
    # finding a scaling point might be dropped. For more information about
    # scaling points, see [Autoscaling for Aurora Serverless
    # v1](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-serverless.how-it-works.html#aurora-serverless.how-it-works.auto-scaling)
    # in the *Amazon Aurora User Guide*.
    #
    # **Note:**
    #
    # This operation only applies to Aurora Serverless v1 DB clusters.
    query_operation modify_current_db_cluster_capacity, "ModifyCurrentDBClusterCapacity", ::AWS::RDS::ModifyCurrentDBClusterCapacityMessage, ::AWS::RDS::DBClusterCapacityInfo,
      errors: [DBClusterNotFoundFault, InvalidDBClusterCapacityFault, InvalidDBClusterStateFault]

    # Modifies the status of a custom engine version (CEV). You can find
    # CEVs to modify by calling `DescribeDBEngineVersions`.
    #
    # **Note:**
    #
    # The MediaImport service that imports files from Amazon S3 to create
    # CEVs isn't integrated with Amazon Web Services CloudTrail. If you turn
    # on data logging for Amazon RDS in CloudTrail, calls to the
    # `ModifyCustomDbEngineVersion` event aren't logged. However, you might
    # see calls from the API gateway that accesses your Amazon S3 bucket.
    # These calls originate from the MediaImport service for the
    # `ModifyCustomDbEngineVersion` event.
    #
    # For more information, see [Modifying CEV
    # status](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/custom-cev.html#custom-cev.modify)
    # in the *Amazon RDS User Guide*.
    query_operation modify_custom_db_engine_version, "ModifyCustomDBEngineVersion", ::AWS::RDS::ModifyCustomDBEngineVersionMessage, ::AWS::RDS::DBEngineVersion,
      errors: [CustomDBEngineVersionNotFoundFault, InvalidCustomDBEngineVersionStateFault]

    # Modifies the settings of a data group. You can enable the data group
    # endpoint, rename it, or disable it.
    #
    # You can modify a data group only when its status is `active`. To move
    # a data group to another DB cluster, use `MoveDataGroup`.
    query_operation modify_data_group, "ModifyDataGroup", ::AWS::RDS::ModifyDataGroupMessage, ::AWS::RDS::ModifyDataGroupResponse,
      errors: [DataGroupEndpointAlreadyExistsFault, DataGroupEndpointNameRequiredFault, DataGroupEndpointQuotaExceededFault, DataGroupNotFoundFault, DBClusterNotFoundFault, InvalidDataGroupStateFault, InvalidDBClusterStateFault]

    # Modifies a DB capacity reservation. You can change the reserved
    # capacity in each Availability Zone of the reservation, and you can
    # change the end date of the reservation. You can't change the
    # Availability Zones of an existing reservation.
    #
    # The reservation must be in the `active` state. A future-dated
    # reservation that hasn't started isn't modifiable, and neither is a
    # reservation that Amazon RDS is already modifying.
    #
    # You must specify `CapacityPerAvailabilityZone`, `EndDateType`, or
    # `EndDate`. A request that specifies none of the three changes nothing,
    # and Amazon RDS rejects it.
    query_operation modify_db_capacity_reservation, "ModifyDBCapacityReservation", ::AWS::RDS::ModifyDBCapacityReservationRequest, ::AWS::RDS::ModifyDBCapacityReservationResponse,
      errors: [{DBCapacityReservationNotFoundFault, "DBCapacityReservationNotFound", "DBCapacityReservationNotFoundFault"}, {InstanceQuotaExceededFault, "InstanceQuotaExceeded", "InstanceQuotaExceededFault"}, {InsufficientDBInstanceCapacityFault, "InsufficientDBInstanceCapacity", "InsufficientDBInstanceCapacityFault"}, {InvalidDBCapacityReservationStateFault, "InvalidDBCapacityReservationState", "InvalidDBCapacityReservationStateFault"}]

    # Modifies the settings of an Amazon Aurora DB cluster or a Multi-AZ DB
    # cluster. You can change one or more settings by specifying these
    # parameters and the new values in the request.
    #
    # To change the VPC networking configuration of an Aurora PostgreSQL DB
    # cluster, see `EnableVPCNetworking`. To move an Aurora MySQL or Aurora
    # PostgreSQL DB cluster to a different DB subnet group, in the same VPC
    # or a different VPC, see `DBSubnetGroupName`.
    #
    # For more information on Amazon Aurora DB clusters, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on Multi-AZ DB clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide*.
    query_operation modify_db_cluster, "ModifyDBCluster", ::AWS::RDS::ModifyDBClusterMessage, ::AWS::RDS::ModifyDBClusterResponse,
      errors: [DBClusterAlreadyExistsFault, DBClusterNotFoundFault, {DBClusterParameterGroupNotFoundFault, "DBClusterParameterGroupNotFound", "DBClusterParameterGroupNotFoundFault"}, {DBInstanceAlreadyExistsFault, "DBInstanceAlreadyExists", "DBInstanceAlreadyExistsFault"}, {DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, DBSubnetGroupNotFoundFault, DomainNotFoundFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, {InvalidDBSecurityGroupStateFault, "InvalidDBSecurityGroupState", "InvalidDBSecurityGroupStateFault"}, InvalidDBSubnetGroupStateFault, InvalidGlobalClusterStateFault, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, NetworkTypeNotSupported, OptionGroupNotFoundFault, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}, StorageTypeNotAvailableFault, {StorageTypeNotSupportedFault, "StorageTypeNotSupported", "StorageTypeNotSupportedFault"}, VpcEncryptionControlViolationException],
      traits: {response_contains_sensitive: true}

    # Modifies the properties of an endpoint in an Amazon Aurora DB cluster.
    #
    # **Note:**
    #
    # This operation only applies to Aurora DB clusters.
    query_operation modify_db_cluster_endpoint, "ModifyDBClusterEndpoint", ::AWS::RDS::ModifyDBClusterEndpointMessage, ::AWS::RDS::DBClusterEndpoint,
      errors: [DBClusterEndpointNotFoundFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, InvalidDBClusterEndpointStateFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}]

    # Modifies the settings of a DB cluster group.
    query_operation modify_db_cluster_group, "ModifyDBClusterGroup", ::AWS::RDS::ModifyDBClusterGroupMessage, ::AWS::RDS::ModifyDBClusterGroupResponse,
      errors: [{DBClusterGroupAlreadyExistsFault, "DBClusterGroupAlreadyExists", "DBClusterGroupAlreadyExistsFault"}, {DBClusterGroupNotFoundFault, "DBClusterGroupNotFound", "DBClusterGroupNotFoundFault"}, InsufficientAvailableIPsInSubnetFault, {InvalidDBClusterGroupStateFault, "InvalidDBClusterGroupState", "InvalidDBClusterGroupStateFault"}, InvalidSubnet]

    # Modifies the parameters of a DB cluster parameter group. To modify
    # more than one parameter, submit a list of the following:
    # `ParameterName`, `ParameterValue`, and `ApplyMethod`. A maximum of 20
    # parameters can be modified in a single request.
    #
    # **Important:**
    #
    # There are two types of parameters - dynamic parameters and static
    # parameters. Changes to dynamic parameters are applied to the DB
    # cluster immediately without a reboot. Changes to static parameters are
    # applied only after the DB cluster is rebooted, which can be done using
    # `RebootDBCluster` operation. You can use the *Parameter Groups* option
    # of the [Amazon RDS console](https://console.aws.amazon.com/rds/) or
    # the `DescribeDBClusterParameters` operation to verify that your DB
    # cluster parameter group has been created or modified.
    #
    # For more information on Amazon Aurora DB clusters, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on Multi-AZ DB clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide.*
    query_operation modify_db_cluster_parameter_group, "ModifyDBClusterParameterGroup", ::AWS::RDS::ModifyDBClusterParameterGroupMessage, ::AWS::RDS::DBClusterParameterGroupNameMessage,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {InvalidDBParameterGroupStateFault, "InvalidDBParameterGroupState", "InvalidDBParameterGroupStateFault"}]

    # Adds an attribute and values to, or removes an attribute and values
    # from, a manual DB cluster snapshot.
    #
    # To share a manual DB cluster snapshot with other Amazon Web Services
    # accounts, specify `restore` as the `AttributeName` and use the
    # `ValuesToAdd` parameter to add a list of IDs of the Amazon Web
    # Services accounts that are authorized to restore the manual DB cluster
    # snapshot. Use the value `all` to make the manual DB cluster snapshot
    # public, which means that it can be copied or restored by all Amazon
    # Web Services accounts.
    #
    # **Note:**
    #
    # Don't add the `all` value for any manual DB cluster snapshots that
    # contain private information that you don't want available to all
    # Amazon Web Services accounts.
    #
    # If a manual DB cluster snapshot is encrypted, it can be shared, but
    # only by specifying a list of authorized Amazon Web Services account
    # IDs for the `ValuesToAdd` parameter. You can't use `all` as a value
    # for that parameter in this case.
    #
    # To view which Amazon Web Services accounts have access to copy or
    # restore a manual DB cluster snapshot, or whether a manual DB cluster
    # snapshot is public or private, use the
    # DescribeDBClusterSnapshotAttributes API operation. The accounts are
    # returned as values for the `restore` attribute.
    query_operation modify_db_cluster_snapshot_attribute, "ModifyDBClusterSnapshotAttribute", ::AWS::RDS::ModifyDBClusterSnapshotAttributeMessage, ::AWS::RDS::ModifyDBClusterSnapshotAttributeResponse,
      errors: [DBClusterSnapshotNotFoundFault, InvalidDBClusterSnapshotStateFault, {SharedSnapshotQuotaExceededFault, "SharedSnapshotQuotaExceeded", "SharedSnapshotQuotaExceededFault"}]

    # Modifies settings for a DB instance. You can change one or more
    # database configuration parameters by specifying these parameters and
    # the new values in the request. To learn what modifications you can
    # make to your DB instance, call `DescribeValidDBInstanceModifications`
    # before you call `ModifyDBInstance`.
    query_operation modify_db_instance, "ModifyDBInstance", ::AWS::RDS::ModifyDBInstanceMessage, ::AWS::RDS::ModifyDBInstanceResponse,
      errors: [{AuthorizationNotFoundFault, "AuthorizationNotFound", "AuthorizationNotFoundFault"}, BackupPolicyNotFoundFault, {CertificateNotFoundFault, "CertificateNotFound", "CertificateNotFoundFault"}, {DBCapacityReservationNotFoundFault, "DBCapacityReservationNotFound", "DBCapacityReservationNotFoundFault"}, {DBInstanceAlreadyExistsFault, "DBInstanceAlreadyExists", "DBInstanceAlreadyExistsFault"}, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {DBSecurityGroupNotFoundFault, "DBSecurityGroupNotFound", "DBSecurityGroupNotFoundFault"}, {DBUpgradeDependencyFailureFault, "DBUpgradeDependencyFailure", "DBUpgradeDependencyFailureFault"}, DomainNotFoundFault, {InsufficientDBInstanceCapacityFault, "InsufficientDBInstanceCapacity", "InsufficientDBInstanceCapacityFault"}, {InvalidDBCapacityReservationStateFault, "InvalidDBCapacityReservationState", "InvalidDBCapacityReservationStateFault"}, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, {InvalidDBSecurityGroupStateFault, "InvalidDBSecurityGroupState", "InvalidDBSecurityGroupStateFault"}, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, NetworkTypeNotSupported, OptionGroupNotFoundFault, ProvisionedIopsNotAvailableInAZFault, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}, {StorageTypeNotSupportedFault, "StorageTypeNotSupported", "StorageTypeNotSupportedFault"}, {TenantDatabaseQuotaExceededFault, "TenantDatabaseQuotaExceeded", "TenantDatabaseQuotaExceededFault"}, VpcEncryptionControlViolationException],
      traits: {response_contains_sensitive: true}

    # Modifies the parameters of a DB parameter group. To modify more than
    # one parameter, submit a list of the following: `ParameterName`,
    # `ParameterValue`, and `ApplyMethod`. A maximum of 20 parameters can be
    # modified in a single request.
    #
    # **Important:**
    #
    # After you modify a DB parameter group, you should wait at least 5
    # minutes before creating your first DB instance that uses that DB
    # parameter group as the default parameter group. This allows Amazon RDS
    # to fully complete the modify operation before the parameter group is
    # used as the default for a new DB instance. This is especially
    # important for parameters that are critical when creating the default
    # database for a DB instance, such as the character set for the default
    # database defined by the `character_set_database` parameter. You can
    # use the *Parameter Groups* option of the [Amazon RDS
    # console](https://console.aws.amazon.com/rds/) or the
    # *DescribeDBParameters* command to verify that your DB parameter group
    # has been created or modified.
    query_operation modify_db_parameter_group, "ModifyDBParameterGroup", ::AWS::RDS::ModifyDBParameterGroupMessage, ::AWS::RDS::DBParameterGroupNameMessage,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {InvalidDBParameterGroupStateFault, "InvalidDBParameterGroupState", "InvalidDBParameterGroupStateFault"}]

    # Changes the settings for an existing DB proxy.
    query_operation modify_db_proxy, "ModifyDBProxy", ::AWS::RDS::ModifyDBProxyRequest, ::AWS::RDS::ModifyDBProxyResponse,
      errors: [DBProxyAlreadyExistsFault, DBProxyNotFoundFault, InvalidDBProxyStateFault]

    # Changes the settings for an existing DB proxy endpoint.
    query_operation modify_db_proxy_endpoint, "ModifyDBProxyEndpoint", ::AWS::RDS::ModifyDBProxyEndpointRequest, ::AWS::RDS::ModifyDBProxyEndpointResponse,
      errors: [DBProxyEndpointAlreadyExistsFault, DBProxyEndpointNotFoundFault, InvalidDBProxyEndpointStateFault, InvalidDBProxyStateFault]

    # Modifies the properties of a `DBProxyTargetGroup`.
    query_operation modify_db_proxy_target_group, "ModifyDBProxyTargetGroup", ::AWS::RDS::ModifyDBProxyTargetGroupRequest, ::AWS::RDS::ModifyDBProxyTargetGroupResponse,
      errors: [DBProxyNotFoundFault, DBProxyTargetGroupNotFoundFault, InvalidDBProxyStateFault],
      traits: {response_contains_sensitive: true}

    # Updates the recommendation status and recommended action status for
    # the specified recommendation.
    query_operation modify_db_recommendation, "ModifyDBRecommendation", ::AWS::RDS::ModifyDBRecommendationMessage, ::AWS::RDS::DBRecommendationMessage

    # Modifies the settings of an Aurora Limitless Database DB shard group.
    # You can change one or more settings by specifying these parameters and
    # the new values in the request.
    query_operation modify_db_shard_group, "ModifyDBShardGroup", ::AWS::RDS::ModifyDBShardGroupMessage, ::AWS::RDS::DBShardGroup,
      errors: [{DBShardGroupAlreadyExistsFault, "DBShardGroupAlreadyExists", "DBShardGroupAlreadyExistsFault"}, {DBShardGroupNotFoundFault, "DBShardGroupNotFound", "DBShardGroupNotFoundFault"}, InvalidDBClusterStateFault]

    # Updates a manual DB snapshot with a new engine version. The snapshot
    # can be encrypted or unencrypted, but not shared or public.
    #
    # Amazon RDS supports upgrading DB snapshots for MariaDB, MySQL,
    # PostgreSQL, and Oracle. This operation doesn't apply to RDS Custom or
    # RDS for Db2.
    query_operation modify_db_snapshot, "ModifyDBSnapshot", ::AWS::RDS::ModifyDBSnapshotMessage, ::AWS::RDS::ModifyDBSnapshotResponse,
      errors: [{DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}, {InvalidDBSnapshotStateFault, "InvalidDBSnapshotState", "InvalidDBSnapshotStateFault"}, KMSKeyNotAccessibleFault]

    # Adds an attribute and values to, or removes an attribute and values
    # from, a manual DB snapshot.
    #
    # To share a manual DB snapshot with other Amazon Web Services accounts,
    # specify `restore` as the `AttributeName` and use the `ValuesToAdd`
    # parameter to add a list of IDs of the Amazon Web Services accounts
    # that are authorized to restore the manual DB snapshot. Uses the value
    # `all` to make the manual DB snapshot public, which means it can be
    # copied or restored by all Amazon Web Services accounts.
    #
    # **Note:**
    #
    # Don't add the `all` value for any manual DB snapshots that contain
    # private information that you don't want available to all Amazon Web
    # Services accounts.
    #
    # If the manual DB snapshot is encrypted, it can be shared, but only by
    # specifying a list of authorized Amazon Web Services account IDs for
    # the `ValuesToAdd` parameter. You can't use `all` as a value for that
    # parameter in this case.
    #
    # To view which Amazon Web Services accounts have access to copy or
    # restore a manual DB snapshot, or whether a manual DB snapshot public
    # or private, use the DescribeDBSnapshotAttributes API operation. The
    # accounts are returned as values for the `restore` attribute.
    query_operation modify_db_snapshot_attribute, "ModifyDBSnapshotAttribute", ::AWS::RDS::ModifyDBSnapshotAttributeMessage, ::AWS::RDS::ModifyDBSnapshotAttributeResponse,
      errors: [{DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}, {InvalidDBSnapshotStateFault, "InvalidDBSnapshotState", "InvalidDBSnapshotStateFault"}, {SharedSnapshotQuotaExceededFault, "SharedSnapshotQuotaExceeded", "SharedSnapshotQuotaExceededFault"}]

    # Modifies an existing DB subnet group. DB subnet groups must contain at
    # least one subnet in at least two AZs in the Amazon Web Services
    # Region.
    query_operation modify_db_subnet_group, "ModifyDBSubnetGroup", ::AWS::RDS::ModifyDBSubnetGroupMessage, ::AWS::RDS::ModifyDBSubnetGroupResponse,
      errors: [DBSubnetGroupDoesNotCoverEnoughAZs, DBSubnetGroupNotFoundFault, DBSubnetQuotaExceededFault, InvalidDBSubnetGroupStateFault, InvalidSubnet, SubnetAlreadyInUse]

    # Modifies an existing RDS event notification subscription. You can't
    # modify the source identifiers using this call. To change source
    # identifiers for a subscription, use the
    # `AddSourceIdentifierToSubscription` and
    # `RemoveSourceIdentifierFromSubscription` calls.
    #
    # You can see a list of the event categories for a given source type
    # (`SourceType`) in
    # [Events](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Events.html)
    # in the *Amazon RDS User Guide* or by using the
    # `DescribeEventCategories` operation.
    query_operation modify_event_subscription, "ModifyEventSubscription", ::AWS::RDS::ModifyEventSubscriptionMessage, ::AWS::RDS::ModifyEventSubscriptionResponse,
      errors: [{EventSubscriptionQuotaExceededFault, "EventSubscriptionQuotaExceeded", "EventSubscriptionQuotaExceededFault"}, {SNSInvalidTopicFault, "SNSInvalidTopic", "SNSInvalidTopicFault"}, {SNSNoAuthorizationFault, "SNSNoAuthorization", "SNSNoAuthorizationFault"}, {SNSTopicArnNotFoundFault, "SNSTopicArnNotFound", "SNSTopicArnNotFoundFault"}, {SubscriptionCategoryNotFoundFault, "SubscriptionCategoryNotFound", "SubscriptionCategoryNotFoundFault"}, {SubscriptionNotFoundFault, "SubscriptionNotFound", "SubscriptionNotFoundFault"}]

    # Modifies a setting for an Amazon Aurora global database cluster. You
    # can change one or more database configuration parameters by specifying
    # these parameters and the new values in the request. For more
    # information on Amazon Aurora, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # **Note:**
    #
    # This operation only applies to Aurora global database clusters.
    query_operation modify_global_cluster, "ModifyGlobalCluster", ::AWS::RDS::ModifyGlobalClusterMessage, ::AWS::RDS::ModifyGlobalClusterResponse,
      errors: [GlobalClusterAlreadyExistsFault, GlobalClusterNotFoundFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, InvalidGlobalClusterStateFault]

    # Modifies a zero-ETL integration with Amazon Redshift.
    query_operation modify_integration, "ModifyIntegration", ::AWS::RDS::ModifyIntegrationMessage, ::AWS::RDS::Integration,
      errors: [IntegrationConflictOperationFault, IntegrationNotFoundFault, InvalidIntegrationStateFault]

    # Modifies an existing option group.
    query_operation modify_option_group, "ModifyOptionGroup", ::AWS::RDS::ModifyOptionGroupMessage, ::AWS::RDS::ModifyOptionGroupResponse,
      errors: [InvalidOptionGroupStateFault, OptionGroupNotFoundFault],
      traits: {response_contains_sensitive: true}

    # Modifies an existing tenant database in a DB instance. You can change
    # the tenant database name or the master user password. This operation
    # is supported only for RDS for Oracle CDB instances using the
    # multi-tenant configuration.
    query_operation modify_tenant_database, "ModifyTenantDatabase", ::AWS::RDS::ModifyTenantDatabaseMessage, ::AWS::RDS::ModifyTenantDatabaseResponse,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, KMSKeyNotAccessibleFault, {TenantDatabaseAlreadyExistsFault, "TenantDatabaseAlreadyExists", "TenantDatabaseAlreadyExistsFault"}, {TenantDatabaseNotFoundFault, "TenantDatabaseNotFound", "TenantDatabaseNotFoundFault"}],
      traits: {response_contains_sensitive: true}

    # Runs one step of moving a data group from its DB cluster to another
    # Aurora DB cluster in the same Amazon Web Services account and Amazon
    # Web Services Region.
    #
    # A move has two steps. First, run `prepare-move`. When the data group
    # status is `ready-to-move`, run `execute-move` with the same target DB
    # cluster to complete the move. To cancel a move before you execute it,
    # run `cancel-move`.
    query_operation move_data_group, "MoveDataGroup", ::AWS::RDS::MoveDataGroupMessage, ::AWS::RDS::MoveDataGroupResponse,
      errors: [DataGroupEndpointQuotaExceededFault, DataGroupNameInUseFault, DataGroupNotFoundFault, DataGroupQuotaExceededFault, DBClusterNotFoundFault, InvalidDataGroupStateFault, InvalidDBClusterStateFault, KMSKeyNotAccessibleFault]

    # Promotes a read replica DB instance to a standalone DB instance.
    #
    # **Note:**
    #
    # - Backup duration is a function of the amount of changes to the
    #   database since the previous backup. If you plan to promote a read
    #   replica to a standalone instance, we recommend that you enable
    #   backups and complete at least one backup prior to promotion. In
    #   addition, a read replica cannot be promoted to a standalone instance
    #   when it is in the `backing-up` status. If you have enabled backups
    #   on your read replica, configure the automated backup window so that
    #   daily backups do not interfere with read replica promotion.
    # - This command doesn't apply to Aurora MySQL, Aurora PostgreSQL, or
    #   RDS Custom.
    query_operation promote_read_replica, "PromoteReadReplica", ::AWS::RDS::PromoteReadReplicaMessage, ::AWS::RDS::PromoteReadReplicaResponse,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}],
      traits: {response_contains_sensitive: true}

    # Promotes a read replica DB cluster to a standalone DB cluster.
    query_operation promote_read_replica_db_cluster, "PromoteReadReplicaDBCluster", ::AWS::RDS::PromoteReadReplicaDBClusterMessage, ::AWS::RDS::PromoteReadReplicaDBClusterResponse,
      errors: [DBClusterNotFoundFault, InvalidDBClusterStateFault],
      traits: {response_contains_sensitive: true}

    # Purchases a reserved DB instance offering.
    query_operation purchase_reserved_db_instances_offering, "PurchaseReservedDBInstancesOffering", ::AWS::RDS::PurchaseReservedDBInstancesOfferingMessage, ::AWS::RDS::PurchaseReservedDBInstancesOfferingResponse,
      errors: [{ReservedDBInstanceAlreadyExistsFault, "ReservedDBInstanceAlreadyExists", "ReservedDBInstanceAlreadyExistsFault"}, {ReservedDBInstanceQuotaExceededFault, "ReservedDBInstanceQuotaExceeded", "ReservedDBInstanceQuotaExceededFault"}, {ReservedDBInstancesOfferingNotFoundFault, "ReservedDBInstancesOfferingNotFound", "ReservedDBInstancesOfferingNotFoundFault"}]

    # You might need to reboot your DB cluster, usually for maintenance
    # reasons. For example, if you make certain modifications, or if you
    # change the DB cluster parameter group associated with the DB cluster,
    # reboot the DB cluster for the changes to take effect.
    #
    # Rebooting a DB cluster restarts the database engine service. Rebooting
    # a DB cluster results in a momentary outage, during which the DB
    # cluster status is set to rebooting.
    #
    # Use this operation only for a non-Aurora Multi-AZ DB cluster.
    #
    # For more information on Multi-AZ DB clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide.*
    query_operation reboot_db_cluster, "RebootDBCluster", ::AWS::RDS::RebootDBClusterMessage, ::AWS::RDS::RebootDBClusterResponse,
      errors: [DBClusterNotFoundFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}],
      traits: {response_contains_sensitive: true}

    # You might need to reboot your DB instance, usually for maintenance
    # reasons. For example, if you make certain modifications, or if you
    # change the DB parameter group associated with the DB instance, you
    # must reboot the instance for the changes to take effect.
    #
    # Rebooting a DB instance restarts the database engine service.
    # Rebooting a DB instance results in a momentary outage, during which
    # the DB instance status is set to rebooting.
    #
    # For more information about rebooting, see [Rebooting a DB
    # Instance](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_RebootInstance.html)
    # in the *Amazon RDS User Guide.*
    #
    # This command doesn't apply to RDS Custom.
    #
    # If your DB instance is part of a Multi-AZ DB cluster, you can reboot
    # the DB cluster with the `RebootDBCluster` operation.
    query_operation reboot_db_instance, "RebootDBInstance", ::AWS::RDS::RebootDBInstanceMessage, ::AWS::RDS::RebootDBInstanceResponse,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, KMSKeyNotAccessibleFault],
      traits: {response_contains_sensitive: true}

    # You might need to reboot your DB shard group, usually for maintenance
    # reasons. For example, if you make certain modifications, reboot the DB
    # shard group for the changes to take effect.
    #
    # This operation applies only to Aurora Limitless Database DBb shard
    # groups.
    query_operation reboot_db_shard_group, "RebootDBShardGroup", ::AWS::RDS::RebootDBShardGroupMessage, ::AWS::RDS::DBShardGroup,
      errors: [{DBShardGroupNotFoundFault, "DBShardGroupNotFound", "DBShardGroupNotFoundFault"}, {InvalidDBShardGroupStateFault, "InvalidDBShardGroupState", "InvalidDBShardGroupStateFault"}]

    # Associate one or more `DBProxyTarget` data structures with a
    # `DBProxyTargetGroup`.
    query_operation register_db_proxy_targets, "RegisterDBProxyTargets", ::AWS::RDS::RegisterDBProxyTargetsRequest, ::AWS::RDS::RegisterDBProxyTargetsResponse,
      errors: [DBClusterNotFoundFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, DBProxyNotFoundFault, DBProxyTargetAlreadyRegisteredFault, DBProxyTargetGroupNotFoundFault, InsufficientAvailableIPsInSubnetFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, InvalidDBProxyStateFault]

    # Removes a DB cluster from a DB cluster group. The DB cluster continues
    # to run as a standalone DB cluster.
    query_operation remove_db_cluster_from_db_cluster_group, "RemoveDBClusterFromDBClusterGroup", ::AWS::RDS::RemoveDBClusterFromDBClusterGroupMessage, nil, return_type: Nil,
      errors: [{DBClusterGroupNotFoundFault, "DBClusterGroupNotFound", "DBClusterGroupNotFoundFault"}, DBClusterNotFoundFault, {InvalidDBClusterGroupStateFault, "InvalidDBClusterGroupState", "InvalidDBClusterGroupStateFault"}, InvalidDBClusterStateFault]

    # Detaches an Aurora secondary cluster from an Aurora global database
    # cluster. The cluster becomes a standalone cluster with read-write
    # capability instead of being read-only and receiving data from a
    # primary cluster in a different Region.
    #
    # **Note:**
    #
    # This operation only applies to Aurora DB clusters.
    query_operation remove_from_global_cluster, "RemoveFromGlobalCluster", ::AWS::RDS::RemoveFromGlobalClusterMessage, ::AWS::RDS::RemoveFromGlobalClusterResponse,
      errors: [DBClusterNotFoundFault, GlobalClusterNotFoundFault, InvalidDBClusterStateFault, InvalidGlobalClusterStateFault]

    # Removes the asssociation of an Amazon Web Services Identity and Access
    # Management (IAM) role from a DB cluster.
    #
    # For more information on Amazon Aurora DB clusters, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on Multi-AZ DB clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide.*
    query_operation remove_role_from_db_cluster, "RemoveRoleFromDBCluster", ::AWS::RDS::RemoveRoleFromDBClusterMessage, nil, return_type: Nil,
      errors: [DBClusterNotFoundFault, {DBClusterRoleNotFoundFault, "DBClusterRoleNotFound", "DBClusterRoleNotFoundFault"}, InvalidDBClusterStateFault]

    # Disassociates an Amazon Web Services Identity and Access Management
    # (IAM) role from a DB instance.
    query_operation remove_role_from_db_instance, "RemoveRoleFromDBInstance", ::AWS::RDS::RemoveRoleFromDBInstanceMessage, nil, return_type: Nil,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBInstanceRoleNotFoundFault, "DBInstanceRoleNotFound", "DBInstanceRoleNotFoundFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}]

    # Removes a source identifier from an existing RDS event notification
    # subscription.
    query_operation remove_source_identifier_from_subscription, "RemoveSourceIdentifierFromSubscription", ::AWS::RDS::RemoveSourceIdentifierFromSubscriptionMessage, ::AWS::RDS::RemoveSourceIdentifierFromSubscriptionResponse,
      errors: [{SourceNotFoundFault, "SourceNotFound", "SourceNotFoundFault"}, {SubscriptionNotFoundFault, "SubscriptionNotFound", "SubscriptionNotFoundFault"}]

    # Removes metadata tags from an Amazon RDS resource.
    #
    # For an overview on tagging an Amazon RDS resource, see [Tagging Amazon
    # RDS
    # Resources](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Tagging.html)
    # in the *Amazon RDS User Guide* or [Tagging Amazon Aurora and Amazon
    # RDS
    # Resources](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/USER_Tagging.html)
    # in the *Amazon Aurora User Guide*.
    query_operation remove_tags_from_resource, "RemoveTagsFromResource", ::AWS::RDS::RemoveTagsFromResourceMessage, nil, return_type: Nil,
      errors: [BlueGreenDeploymentNotFoundFault, {BranchNotFoundFault, "BranchNotFound", "BranchNotFoundFault"}, DataGroupNotFoundFault, {DBCapacityReservationNotFoundFault, "DBCapacityReservationNotFound", "DBCapacityReservationNotFoundFault"}, {DBClusterGroupAutomatedBackupNotFoundFault, "DBClusterGroupAutomatedBackupNotFound", "DBClusterGroupAutomatedBackupNotFoundFault"}, {DBClusterGroupNotFoundFault, "DBClusterGroupNotFound", "DBClusterGroupNotFoundFault"}, {DBClusterGroupSnapshotNotFoundFault, "DBClusterGroupSnapshotNotFound", "DBClusterGroupSnapshotNotFoundFault"}, DBClusterNotFoundFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, DBProxyEndpointNotFoundFault, DBProxyNotFoundFault, DBProxyTargetGroupNotFoundFault, {DBShardGroupNotFoundFault, "DBShardGroupNotFound", "DBShardGroupNotFoundFault"}, {DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}, DBSnapshotTenantDatabaseNotFoundFault, IntegrationNotFoundFault, InvalidDBClusterEndpointStateFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, {TenantDatabaseNotFoundFault, "TenantDatabaseNotFound", "TenantDatabaseNotFoundFault"}]

    # Modifies the parameters of a DB cluster parameter group to the default
    # value. To reset specific parameters submit a list of the following:
    # `ParameterName` and `ApplyMethod`. To reset the entire DB cluster
    # parameter group, specify the `DBClusterParameterGroupName` and
    # `ResetAllParameters` parameters.
    #
    # When resetting the entire group, dynamic parameters are updated
    # immediately and static parameters are set to `pending-reboot` to take
    # effect on the next DB instance restart or `RebootDBInstance` request.
    # You must call `RebootDBInstance` for every DB instance in your DB
    # cluster that you want the updated static parameter to apply to.
    #
    # For more information on Amazon Aurora DB clusters, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on Multi-AZ DB clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide.*
    query_operation reset_db_cluster_parameter_group, "ResetDBClusterParameterGroup", ::AWS::RDS::ResetDBClusterParameterGroupMessage, ::AWS::RDS::DBClusterParameterGroupNameMessage,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {InvalidDBParameterGroupStateFault, "InvalidDBParameterGroupState", "InvalidDBParameterGroupStateFault"}]

    # Modifies the parameters of a DB parameter group to the engine/system
    # default value. To reset specific parameters, provide a list of the
    # following: `ParameterName` and `ApplyMethod`. To reset the entire DB
    # parameter group, specify the `DBParameterGroup` name and
    # `ResetAllParameters` parameters. When resetting the entire group,
    # dynamic parameters are updated immediately and static parameters are
    # set to `pending-reboot` to take effect on the next DB instance restart
    # or `RebootDBInstance` request.
    query_operation reset_db_parameter_group, "ResetDBParameterGroup", ::AWS::RDS::ResetDBParameterGroupMessage, ::AWS::RDS::DBParameterGroupNameMessage,
      errors: [{DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {InvalidDBParameterGroupStateFault, "InvalidDBParameterGroupState", "InvalidDBParameterGroupStateFault"}]

    # Creates an Amazon Aurora DB cluster from MySQL data stored in an
    # Amazon S3 bucket. Amazon RDS must be authorized to access the Amazon
    # S3 bucket and the data must be created using the Percona XtraBackup
    # utility as described in [Migrating Data from MySQL by Using an Amazon
    # S3
    # Bucket](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/AuroraMySQL.Migrating.ExtMySQL.html#AuroraMySQL.Migrating.ExtMySQL.S3)
    # in the *Amazon Aurora User Guide*.
    #
    # **Note:**
    #
    # This operation only restores the DB cluster, not the DB instances for
    # that DB cluster. You must invoke the `CreateDBInstance` operation to
    # create DB instances for the restored DB cluster, specifying the
    # identifier of the restored DB cluster in `DBClusterIdentifier`. You
    # can create DB instances only after the `RestoreDBClusterFromS3`
    # operation has completed and the DB cluster is available.
    #
    # For more information on Amazon Aurora, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # **Note:**
    #
    # This operation only applies to Aurora DB clusters. The source DB
    # engine must be MySQL.
    #
    # You can use the `AssociatedRoles` parameter to associate one or more
    # Amazon Web Services Identity and Access Management (IAM) roles with
    # the Aurora DB cluster when you restore it from Amazon S3.
    query_operation restore_db_cluster_from_s3, "RestoreDBClusterFromS3", ::AWS::RDS::RestoreDBClusterFromS3Message, ::AWS::RDS::RestoreDBClusterFromS3Response,
      errors: [DBClusterAlreadyExistsFault, DBClusterNotFoundFault, {DBClusterParameterGroupNotFoundFault, "DBClusterParameterGroupNotFound", "DBClusterParameterGroupNotFoundFault"}, DBClusterQuotaExceededFault, {DBClusterRoleQuotaExceededFault, "DBClusterRoleQuotaExceeded", "DBClusterRoleQuotaExceededFault"}, DBSubnetGroupNotFoundFault, DomainNotFoundFault, {InsufficientStorageClusterCapacityFault, "InsufficientStorageClusterCapacity", "InsufficientStorageClusterCapacityFault"}, InvalidDBClusterStateFault, InvalidDBSubnetGroupStateFault, InvalidS3BucketFault, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, NetworkTypeNotSupported, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}, {StorageTypeNotSupportedFault, "StorageTypeNotSupported", "StorageTypeNotSupportedFault"}],
      traits: {response_contains_sensitive: true}

    # Creates a new DB cluster from a DB snapshot or DB cluster snapshot.
    #
    # The target DB cluster is created from the source snapshot with a
    # default configuration. If you don't specify a security group, the new
    # DB cluster is associated with the default security group.
    #
    # You can use the `EnableVPCNetworking` and
    # `EnableInternetAccessGateway` parameters together to restore an Aurora
    # PostgreSQL cluster without VPC networking and with internet-based
    # connectivity. These two parameters must always be specified together.
    # Set `EnableVPCNetworking` to `false` to disable the VPC network
    # interface (ENI) for the cluster. `EnableInternetAccessGateway` enables
    # internet-based connectivity through an internet access gateway. IAM
    # database authentication is required and must be enabled using
    # `EnableIAMDatabaseAuthentication`. Once the cluster is restored, you
    # need to modify the DB cluster to update `MasterUserAuthenticationType`
    # to `iam-db-auth`.
    #
    # You can use the `AssociatedRoles` parameter to associate one or more
    # Amazon Web Services Identity and Access Management (IAM) roles with an
    # Aurora DB cluster when you restore it from a snapshot.
    #
    # **Note:**
    #
    # This operation only restores the DB cluster, not the DB instances for
    # that DB cluster. You must invoke the `CreateDBInstance` operation to
    # create DB instances for the restored DB cluster, specifying the
    # identifier of the restored DB cluster in `DBClusterIdentifier`. You
    # can create DB instances only after the `RestoreDBClusterFromSnapshot`
    # operation has completed and the DB cluster is available.
    #
    # For more information on Amazon Aurora DB clusters, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on Multi-AZ DB clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide.*
    query_operation restore_db_cluster_from_snapshot, "RestoreDBClusterFromSnapshot", ::AWS::RDS::RestoreDBClusterFromSnapshotMessage, ::AWS::RDS::RestoreDBClusterFromSnapshotResponse,
      errors: [DBClusterAlreadyExistsFault, {DBClusterParameterGroupNotFoundFault, "DBClusterParameterGroupNotFound", "DBClusterParameterGroupNotFoundFault"}, DBClusterQuotaExceededFault, {DBClusterRoleQuotaExceededFault, "DBClusterRoleQuotaExceeded", "DBClusterRoleQuotaExceededFault"}, DBClusterSnapshotNotFoundFault, {DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}, DBSubnetGroupDoesNotCoverEnoughAZs, DBSubnetGroupNotFoundFault, DomainNotFoundFault, InsufficientDBClusterCapacityFault, {InsufficientDBInstanceCapacityFault, "InsufficientDBInstanceCapacity", "InsufficientDBInstanceCapacityFault"}, {InsufficientStorageClusterCapacityFault, "InsufficientStorageClusterCapacity", "InsufficientStorageClusterCapacityFault"}, InvalidDBClusterSnapshotStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, {InvalidDBSnapshotStateFault, "InvalidDBSnapshotState", "InvalidDBSnapshotStateFault"}, InvalidRestoreFault, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, NetworkTypeNotSupported, OptionGroupNotFoundFault, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}, {StorageTypeNotSupportedFault, "StorageTypeNotSupported", "StorageTypeNotSupportedFault"}, VpcEncryptionControlViolationException],
      traits: {response_contains_sensitive: true}

    # Creates a new DB cluster group from a DB cluster group snapshot.
    # Amazon RDS creates a DB cluster for each member DB cluster in the
    # snapshot. The restored DB clusters have no DB instances. Add DB
    # instances to them with `CreateDBInstance`.
    query_operation restore_db_cluster_group_from_snapshot, "RestoreDBClusterGroupFromSnapshot", ::AWS::RDS::RestoreDBClusterGroupFromSnapshotMessage, ::AWS::RDS::RestoreDBClusterGroupFromSnapshotResponse,
      errors: [DBClusterAlreadyExistsFault, {DBClusterGroupAlreadyExistsFault, "DBClusterGroupAlreadyExists", "DBClusterGroupAlreadyExistsFault"}, {DBClusterGroupQuotaExceededFault, "DBClusterGroupQuotaExceeded", "DBClusterGroupQuotaExceededFault"}, {DBClusterGroupSnapshotNotFoundFault, "DBClusterGroupSnapshotNotFound", "DBClusterGroupSnapshotNotFoundFault"}, DBClusterQuotaExceededFault, DBSubnetGroupNotFoundFault, InsufficientAvailableIPsInSubnetFault, {InvalidDBClusterGroupSnapshotStateFault, "InvalidDBClusterGroupSnapshotState", "InvalidDBClusterGroupSnapshotStateFault"}, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault]

    # Restores a DB cluster group to a specified point in time. Amazon RDS
    # creates a new DB cluster group and a new DB cluster for each DB
    # cluster that was a member of the source DB cluster group at that time.
    # The source DB cluster group is not affected. The restored DB clusters
    # have no DB instances. Add DB instances to them with
    # `CreateDBInstance`.
    query_operation restore_db_cluster_group_to_point_in_time, "RestoreDBClusterGroupToPointInTime", ::AWS::RDS::RestoreDBClusterGroupToPointInTimeMessage, ::AWS::RDS::RestoreDBClusterGroupToPointInTimeResponse,
      errors: [DBClusterAlreadyExistsFault, {DBClusterGroupAlreadyExistsFault, "DBClusterGroupAlreadyExists", "DBClusterGroupAlreadyExistsFault"}, {DBClusterGroupAutomatedBackupNotFoundFault, "DBClusterGroupAutomatedBackupNotFound", "DBClusterGroupAutomatedBackupNotFoundFault"}, {DBClusterGroupNotFoundFault, "DBClusterGroupNotFound", "DBClusterGroupNotFoundFault"}, {DBClusterGroupQuotaExceededFault, "DBClusterGroupQuotaExceeded", "DBClusterGroupQuotaExceededFault"}, DBClusterQuotaExceededFault, DBSubnetGroupNotFoundFault, InsufficientAvailableIPsInSubnetFault, {InvalidDBClusterGroupStateFault, "InvalidDBClusterGroupState", "InvalidDBClusterGroupStateFault"}, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault]

    # Restores a DB cluster to an arbitrary point in time. Users can restore
    # to any point in time before `LatestRestorableTime` for up to
    # `BackupRetentionPeriod` days. The target DB cluster is created from
    # the source DB cluster with the same configuration as the original DB
    # cluster, except that the new DB cluster is created with the default DB
    # security group. Unless the `RestoreType` is set to `copy-on-write`,
    # the restore may occur in a different Availability Zone (AZ) from the
    # original DB cluster. The AZ where RDS restores the DB cluster depends
    # on the AZs in the specified subnet group.
    #
    # You can use the `EnableVPCNetworking` and
    # `EnableInternetAccessGateway` parameters together to restore an Aurora
    # PostgreSQL cluster without VPC networking and with internet-based
    # connectivity. These two parameters must always be specified together.
    # Set `EnableVPCNetworking` to `false` to disable the VPC network
    # interface (ENI) for the cluster. `EnableInternetAccessGateway` enables
    # internet-based connectivity through an internet access gateway. IAM
    # database authentication is required and must be enabled using
    # `EnableIAMDatabaseAuthentication`. Once the cluster is restored, you
    # need to modify the DB cluster to update `MasterUserAuthenticationType`
    # to `iam-db-auth`.
    #
    # You can use the `AssociatedRoles` parameter to associate one or more
    # Amazon Web Services Identity and Access Management (IAM) roles with an
    # Aurora DB cluster when you restore it to a point in time.
    #
    # **Note:**
    #
    # For Aurora, this operation only restores the DB cluster, not the DB
    # instances for that DB cluster. You must invoke the `CreateDBInstance`
    # operation to create DB instances for the restored DB cluster,
    # specifying the identifier of the restored DB cluster in
    # `DBClusterIdentifier`. You can create DB instances only after the
    # `RestoreDBClusterToPointInTime` operation has completed and the DB
    # cluster is available.
    #
    # For more information on Amazon Aurora DB clusters, see [What is Amazon
    # Aurora?](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/CHAP_AuroraOverview.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on Multi-AZ DB clusters, see [Multi-AZ DB cluster
    # deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/multi-az-db-clusters-concepts.html)
    # in the *Amazon RDS User Guide.*
    query_operation restore_db_cluster_to_point_in_time, "RestoreDBClusterToPointInTime", ::AWS::RDS::RestoreDBClusterToPointInTimeMessage, ::AWS::RDS::RestoreDBClusterToPointInTimeResponse,
      errors: [DBClusterAlreadyExistsFault, DBClusterAutomatedBackupNotFoundFault, DBClusterNotFoundFault, {DBClusterParameterGroupNotFoundFault, "DBClusterParameterGroupNotFound", "DBClusterParameterGroupNotFoundFault"}, DBClusterQuotaExceededFault, {DBClusterRoleQuotaExceededFault, "DBClusterRoleQuotaExceeded", "DBClusterRoleQuotaExceededFault"}, DBClusterSnapshotNotFoundFault, DBSubnetGroupNotFoundFault, DomainNotFoundFault, InsufficientDBClusterCapacityFault, {InsufficientDBInstanceCapacityFault, "InsufficientDBInstanceCapacity", "InsufficientDBInstanceCapacityFault"}, {InsufficientStorageClusterCapacityFault, "InsufficientStorageClusterCapacity", "InsufficientStorageClusterCapacityFault"}, InvalidDBClusterSnapshotStateFault, InvalidDBClusterStateFault, {InvalidDBSnapshotStateFault, "InvalidDBSnapshotState", "InvalidDBSnapshotStateFault"}, InvalidRestoreFault, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, NetworkTypeNotSupported, OptionGroupNotFoundFault, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}, {StorageTypeNotSupportedFault, "StorageTypeNotSupported", "StorageTypeNotSupportedFault"}, VpcEncryptionControlViolationException],
      traits: {response_contains_sensitive: true}

    # Creates a new DB instance from a DB snapshot. The target database is
    # created from the source database restore point with most of the
    # source's original configuration, including the default security group
    # and DB parameter group. By default, the new DB instance is created as
    # a Single-AZ deployment, except when the instance is a SQL Server
    # instance that has an option group associated with mirroring. In this
    # case, the instance becomes a Multi-AZ deployment, not a Single-AZ
    # deployment.
    #
    # If you want to replace your original DB instance with the new,
    # restored DB instance, then rename your original DB instance before you
    # call the `RestoreDBInstanceFromDBSnapshot` operation. RDS doesn't
    # allow two DB instances with the same name. After you have renamed your
    # original DB instance with a different identifier, then you can pass
    # the original name of the DB instance as the `DBInstanceIdentifier` in
    # the call to the `RestoreDBInstanceFromDBSnapshot` operation. The
    # result is that you replace the original DB instance with the DB
    # instance created from the snapshot.
    #
    # If you are restoring from a shared manual DB snapshot, the
    # `DBSnapshotIdentifier` must be the ARN of the shared DB snapshot.
    #
    # To restore from a DB snapshot with an unsupported engine version, you
    # must first upgrade the engine version of the snapshot. For more
    # information about upgrading a RDS for MySQL DB snapshot engine
    # version, see [Upgrading a MySQL DB snapshot engine
    # version](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/mysql-upgrade-snapshot.html).
    # For more information about upgrading a RDS for PostgreSQL DB snapshot
    # engine version, [Upgrading a PostgreSQL DB snapshot engine
    # version](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBSnapshot.PostgreSQL.html).
    #
    # **Note:**
    #
    # This command doesn't apply to Aurora MySQL and Aurora PostgreSQL. For
    # Aurora, use `RestoreDBClusterFromSnapshot`.
    query_operation restore_db_instance_from_db_snapshot, "RestoreDBInstanceFromDBSnapshot", ::AWS::RDS::RestoreDBInstanceFromDBSnapshotMessage, ::AWS::RDS::RestoreDBInstanceFromDBSnapshotResponse,
      errors: [{AuthorizationNotFoundFault, "AuthorizationNotFound", "AuthorizationNotFoundFault"}, BackupPolicyNotFoundFault, {CertificateNotFoundFault, "CertificateNotFound", "CertificateNotFoundFault"}, {DBCapacityReservationNotFoundFault, "DBCapacityReservationNotFound", "DBCapacityReservationNotFoundFault"}, DBClusterSnapshotNotFoundFault, {DBInstanceAlreadyExistsFault, "DBInstanceAlreadyExists", "DBInstanceAlreadyExistsFault"}, {DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {DBSecurityGroupNotFoundFault, "DBSecurityGroupNotFound", "DBSecurityGroupNotFoundFault"}, {DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}, DBSubnetGroupDoesNotCoverEnoughAZs, DBSubnetGroupNotFoundFault, DomainNotFoundFault, {InstanceQuotaExceededFault, "InstanceQuotaExceeded", "InstanceQuotaExceededFault"}, {InsufficientDBInstanceCapacityFault, "InsufficientDBInstanceCapacity", "InsufficientDBInstanceCapacityFault"}, {InvalidDBCapacityReservationStateFault, "InvalidDBCapacityReservationState", "InvalidDBCapacityReservationStateFault"}, {InvalidDBSnapshotStateFault, "InvalidDBSnapshotState", "InvalidDBSnapshotStateFault"}, InvalidRestoreFault, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, NetworkTypeNotSupported, OptionGroupNotFoundFault, ProvisionedIopsNotAvailableInAZFault, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}, {StorageTypeNotSupportedFault, "StorageTypeNotSupported", "StorageTypeNotSupportedFault"}, {TenantDatabaseQuotaExceededFault, "TenantDatabaseQuotaExceeded", "TenantDatabaseQuotaExceededFault"}, VpcEncryptionControlViolationException],
      traits: {response_contains_sensitive: true}

    # Amazon Relational Database Service (Amazon RDS) supports importing
    # MySQL databases by using backup files. You can create a backup of your
    # on-premises database, store it on Amazon Simple Storage Service
    # (Amazon S3), and then restore the backup file onto a new Amazon RDS DB
    # instance running MySQL. For more information, see [Restoring a backup
    # into an Amazon RDS for MySQL DB
    # instance](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/MySQL.Procedural.Importing.html)
    # in the *Amazon RDS User Guide.*
    #
    # This operation doesn't apply to RDS Custom.
    query_operation restore_db_instance_from_s3, "RestoreDBInstanceFromS3", ::AWS::RDS::RestoreDBInstanceFromS3Message, ::AWS::RDS::RestoreDBInstanceFromS3Response,
      errors: [{AuthorizationNotFoundFault, "AuthorizationNotFound", "AuthorizationNotFoundFault"}, BackupPolicyNotFoundFault, {CertificateNotFoundFault, "CertificateNotFound", "CertificateNotFoundFault"}, {DBCapacityReservationNotFoundFault, "DBCapacityReservationNotFound", "DBCapacityReservationNotFoundFault"}, {DBInstanceAlreadyExistsFault, "DBInstanceAlreadyExists", "DBInstanceAlreadyExistsFault"}, {DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {DBSecurityGroupNotFoundFault, "DBSecurityGroupNotFound", "DBSecurityGroupNotFoundFault"}, DBSubnetGroupDoesNotCoverEnoughAZs, DBSubnetGroupNotFoundFault, {InstanceQuotaExceededFault, "InstanceQuotaExceeded", "InstanceQuotaExceededFault"}, {InsufficientDBInstanceCapacityFault, "InsufficientDBInstanceCapacity", "InsufficientDBInstanceCapacityFault"}, {InvalidDBCapacityReservationStateFault, "InvalidDBCapacityReservationState", "InvalidDBCapacityReservationStateFault"}, InvalidS3BucketFault, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, NetworkTypeNotSupported, OptionGroupNotFoundFault, ProvisionedIopsNotAvailableInAZFault, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}, {StorageTypeNotSupportedFault, "StorageTypeNotSupported", "StorageTypeNotSupportedFault"}, VpcEncryptionControlViolationException],
      traits: {response_contains_sensitive: true}

    # Restores a DB instance to an arbitrary point in time. You can restore
    # to any point in time before the time identified by the
    # `LatestRestorableTime` property. You can restore to a point up to the
    # number of days specified by the `BackupRetentionPeriod` property.
    #
    # The target database is created with most of the original
    # configuration, but in a system-selected Availability Zone, with the
    # default security group, the default subnet group, and the default DB
    # parameter group. By default, the new DB instance is created as a
    # single-AZ deployment except when the instance is a SQL Server instance
    # that has an option group that is associated with mirroring; in this
    # case, the instance becomes a mirrored deployment and not a single-AZ
    # deployment.
    #
    # **Note:**
    #
    # This operation doesn't apply to Aurora MySQL and Aurora PostgreSQL.
    # For Aurora, use `RestoreDBClusterToPointInTime`.
    query_operation restore_db_instance_to_point_in_time, "RestoreDBInstanceToPointInTime", ::AWS::RDS::RestoreDBInstanceToPointInTimeMessage, ::AWS::RDS::RestoreDBInstanceToPointInTimeResponse,
      errors: [{AuthorizationNotFoundFault, "AuthorizationNotFound", "AuthorizationNotFoundFault"}, BackupPolicyNotFoundFault, {CertificateNotFoundFault, "CertificateNotFound", "CertificateNotFoundFault"}, {DBCapacityReservationNotFoundFault, "DBCapacityReservationNotFound", "DBCapacityReservationNotFoundFault"}, {DBInstanceAlreadyExistsFault, "DBInstanceAlreadyExists", "DBInstanceAlreadyExistsFault"}, {DBInstanceAutomatedBackupNotFoundFault, "DBInstanceAutomatedBackupNotFound", "DBInstanceAutomatedBackupNotFoundFault"}, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBParameterGroupNotFoundFault, "DBParameterGroupNotFound", "DBParameterGroupNotFoundFault"}, {DBSecurityGroupNotFoundFault, "DBSecurityGroupNotFound", "DBSecurityGroupNotFoundFault"}, DBSubnetGroupDoesNotCoverEnoughAZs, DBSubnetGroupNotFoundFault, DomainNotFoundFault, {InstanceQuotaExceededFault, "InstanceQuotaExceeded", "InstanceQuotaExceededFault"}, {InsufficientDBInstanceCapacityFault, "InsufficientDBInstanceCapacity", "InsufficientDBInstanceCapacityFault"}, {InvalidDBCapacityReservationStateFault, "InvalidDBCapacityReservationState", "InvalidDBCapacityReservationStateFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, InvalidRestoreFault, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, NetworkTypeNotSupported, OptionGroupNotFoundFault, {PointInTimeRestoreNotEnabledFault, "PointInTimeRestoreNotEnabled", "PointInTimeRestoreNotEnabledFault"}, ProvisionedIopsNotAvailableInAZFault, {StorageQuotaExceededFault, "StorageQuotaExceeded", "StorageQuotaExceededFault"}, {StorageTypeNotSupportedFault, "StorageTypeNotSupported", "StorageTypeNotSupportedFault"}, {TenantDatabaseQuotaExceededFault, "TenantDatabaseQuotaExceeded", "TenantDatabaseQuotaExceededFault"}, VpcEncryptionControlViolationException],
      traits: {response_contains_sensitive: true}

    # Resynchronizes the data in an integration with an Amazon S3 Tables
    # target. You can resynchronize all tables in the integration, or
    # specify individual tables to resynchronize.
    query_operation resync_integration, "ResyncIntegration", ::AWS::RDS::ResyncIntegrationMessage, ::AWS::RDS::Integration,
      errors: [IntegrationConflictOperationFault, IntegrationNotFoundFault, InvalidIntegrationStateFault]

    # Revokes ingress from a DBSecurityGroup for previously authorized IP
    # ranges or EC2 or VPC security groups. Required parameters for this API
    # are one of CIDRIP, EC2SecurityGroupId for VPC, or
    # (EC2SecurityGroupOwnerId and either EC2SecurityGroupName or
    # EC2SecurityGroupId).
    #
    # **Note:**
    #
    # EC2-Classic was retired on August 15, 2022. If you haven't migrated
    # from EC2-Classic to a VPC, we recommend that you migrate as soon as
    # possible. For more information, see [Migrate from EC2-Classic to a
    # VPC](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/vpc-migrate.html)
    # in the *Amazon EC2 User Guide*, the blog [EC2-Classic Networking is
    # Retiring – Here’s How to
    # Prepare](http://aws.amazon.com/blogs/aws/ec2-classic-is-retiring-heres-how-to-prepare/),
    # and [Moving a DB instance not in a VPC into a
    # VPC](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_VPC.Non-VPC2VPC.html)
    # in the *Amazon RDS User Guide*.
    query_operation revoke_db_security_group_ingress, "RevokeDBSecurityGroupIngress", ::AWS::RDS::RevokeDBSecurityGroupIngressMessage, ::AWS::RDS::RevokeDBSecurityGroupIngressResponse,
      errors: [{AuthorizationNotFoundFault, "AuthorizationNotFound", "AuthorizationNotFoundFault"}, {DBSecurityGroupNotFoundFault, "DBSecurityGroupNotFound", "DBSecurityGroupNotFoundFault"}, {InvalidDBSecurityGroupStateFault, "InvalidDBSecurityGroupState", "InvalidDBSecurityGroupStateFault"}]

    # Starts a database activity stream to monitor activity on the database.
    # For more information, see [Monitoring Amazon Aurora with Database
    # Activity
    # Streams](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/DBActivityStreams.html)
    # in the *Amazon Aurora User Guide* or [Monitoring Amazon RDS with
    # Database Activity
    # Streams](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/DBActivityStreams.html)
    # in the *Amazon RDS User Guide*.
    query_operation start_activity_stream, "StartActivityStream", ::AWS::RDS::StartActivityStreamRequest, ::AWS::RDS::StartActivityStreamResponse,
      errors: [DBClusterNotFoundFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, KMSKeyNotAccessibleFault, ResourceNotFoundFault]

    # Starts an Amazon Aurora DB cluster that was stopped using the Amazon
    # Web Services console, the stop-db-cluster CLI command, or the
    # `StopDBCluster` operation.
    #
    # For more information, see [Stopping and Starting an Aurora
    # Cluster](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-cluster-stop-start.html)
    # in the *Amazon Aurora User Guide*.
    #
    # **Note:**
    #
    # This operation only applies to Aurora DB clusters.
    query_operation start_db_cluster, "StartDBCluster", ::AWS::RDS::StartDBClusterMessage, ::AWS::RDS::StartDBClusterResponse,
      errors: [DBClusterNotFoundFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, {InvalidDBShardGroupStateFault, "InvalidDBShardGroupState", "InvalidDBShardGroupStateFault"}, KMSKeyNotAccessibleFault, VpcEncryptionControlViolationException],
      traits: {response_contains_sensitive: true}

    # Starts an Amazon RDS DB instance that was stopped using the Amazon Web
    # Services console, the stop-db-instance CLI command, or the
    # `StopDBInstance` operation.
    #
    # For more information, see [Starting an Amazon RDS DB instance That Was
    # Previously
    # Stopped](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_StartInstance.html)
    # in the *Amazon RDS User Guide.*
    #
    # **Note:**
    #
    # This command doesn't apply to RDS Custom, Aurora MySQL, and Aurora
    # PostgreSQL. For Aurora DB clusters, use `StartDBCluster` instead.
    query_operation start_db_instance, "StartDBInstance", ::AWS::RDS::StartDBInstanceMessage, ::AWS::RDS::StartDBInstanceResponse,
      errors: [{AuthorizationNotFoundFault, "AuthorizationNotFound", "AuthorizationNotFoundFault"}, {DBCapacityReservationNotFoundFault, "DBCapacityReservationNotFound", "DBCapacityReservationNotFoundFault"}, DBClusterNotFoundFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, DBSubnetGroupDoesNotCoverEnoughAZs, DBSubnetGroupNotFoundFault, {InsufficientDBInstanceCapacityFault, "InsufficientDBInstanceCapacity", "InsufficientDBInstanceCapacityFault"}, {InvalidDBCapacityReservationStateFault, "InvalidDBCapacityReservationState", "InvalidDBCapacityReservationStateFault"}, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, InvalidSubnet, InvalidVPCNetworkStateFault, KMSKeyNotAccessibleFault, VpcEncryptionControlViolationException],
      traits: {response_contains_sensitive: true}

    # Enables replication of automated backups to a different Amazon Web
    # Services Region.
    #
    # This command doesn't apply to RDS Custom.
    #
    # For more information, see [Replicating Automated Backups to Another
    # Amazon Web Services
    # Region](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_ReplicateBackups.html)
    # in the *Amazon RDS User Guide.*
    query_operation start_db_instance_automated_backups_replication, "StartDBInstanceAutomatedBackupsReplication", ::AWS::RDS::StartDBInstanceAutomatedBackupsReplicationMessage, ::AWS::RDS::StartDBInstanceAutomatedBackupsReplicationResponse,
      errors: [{DBInstanceAutomatedBackupQuotaExceededFault, "DBInstanceAutomatedBackupQuotaExceeded", "DBInstanceAutomatedBackupQuotaExceededFault"}, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {InvalidDBInstanceAutomatedBackupStateFault, "InvalidDBInstanceAutomatedBackupState", "InvalidDBInstanceAutomatedBackupStateFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, KMSKeyNotAccessibleFault, {StorageTypeNotSupportedFault, "StorageTypeNotSupported", "StorageTypeNotSupportedFault"}]

    # Starts an export of DB snapshot or DB cluster data to Amazon S3. The
    # provided IAM role must have access to the S3 bucket.
    #
    # You can't export snapshot data from RDS Custom DB instances. For more
    # information, see [Supported Regions and DB engines for exporting
    # snapshots to S3 in Amazon
    # RDS](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.RDS_Fea_Regions_DB-eng.Feature.ExportSnapshotToS3.html).
    #
    # For more information on exporting DB snapshot data, see [Exporting DB
    # snapshot data to Amazon
    # S3](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_ExportSnapshot.html)
    # in the *Amazon RDS User Guide* or [Exporting DB cluster snapshot data
    # to Amazon
    # S3](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-export-snapshot.html)
    # in the *Amazon Aurora User Guide*.
    #
    # For more information on exporting DB cluster data, see [Exporting DB
    # cluster data to Amazon
    # S3](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/export-cluster-data.html)
    # in the *Amazon Aurora User Guide*.
    query_operation start_export_task, "StartExportTask", ::AWS::RDS::StartExportTaskMessage, ::AWS::RDS::ExportTask,
      errors: [DBClusterNotFoundFault, DBClusterSnapshotNotFoundFault, {DBSnapshotNotFoundFault, "DBSnapshotNotFound", "DBSnapshotNotFoundFault"}, {ExportTaskAlreadyExistsFault, "ExportTaskAlreadyExists", "ExportTaskAlreadyExistsFault"}, {IamRoleMissingPermissionsFault, "IamRoleMissingPermissions", "IamRoleMissingPermissionsFault"}, {IamRoleNotFoundFault, "IamRoleNotFound", "IamRoleNotFoundFault"}, {InvalidExportOnlyFault, "InvalidExportOnly", "InvalidExportOnlyFault"}, {InvalidExportSourceStateFault, "InvalidExportSourceState", "InvalidExportSourceStateFault"}, InvalidS3BucketFault, KMSKeyNotAccessibleFault]

    # Stops a database activity stream that was started using the Amazon Web
    # Services console, the `start-activity-stream` CLI command, or the
    # `StartActivityStream` operation.
    #
    # For more information, see [Monitoring Amazon Aurora with Database
    # Activity
    # Streams](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/DBActivityStreams.html)
    # in the *Amazon Aurora User Guide* or [Monitoring Amazon RDS with
    # Database Activity
    # Streams](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/DBActivityStreams.html)
    # in the *Amazon RDS User Guide*.
    query_operation stop_activity_stream, "StopActivityStream", ::AWS::RDS::StopActivityStreamRequest, ::AWS::RDS::StopActivityStreamResponse,
      errors: [DBClusterNotFoundFault, {DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, ResourceNotFoundFault]

    # Stops an Amazon Aurora DB cluster. When you stop a DB cluster, Aurora
    # retains the DB cluster's metadata, including its endpoints and DB
    # parameter groups. Aurora also retains the transaction logs so you can
    # do a point-in-time restore if necessary.
    #
    # For more information, see [Stopping and Starting an Aurora
    # Cluster](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-cluster-stop-start.html)
    # in the *Amazon Aurora User Guide*.
    #
    # **Note:**
    #
    # This operation only applies to Aurora DB clusters.
    query_operation stop_db_cluster, "StopDBCluster", ::AWS::RDS::StopDBClusterMessage, ::AWS::RDS::StopDBClusterResponse,
      errors: [DBClusterNotFoundFault, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, {InvalidDBShardGroupStateFault, "InvalidDBShardGroupState", "InvalidDBShardGroupStateFault"}],
      traits: {response_contains_sensitive: true}

    # Stops an Amazon RDS DB instance temporarily. When you stop a DB
    # instance, Amazon RDS retains the DB instance's metadata, including its
    # endpoint, DB parameter group, and option group membership. Amazon RDS
    # also retains the transaction logs so you can do a point-in-time
    # restore if necessary. The instance restarts automatically after 7
    # days.
    #
    # For more information, see [Stopping an Amazon RDS DB Instance
    # Temporarily](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_StopInstance.html)
    # in the *Amazon RDS User Guide.*
    #
    # **Note:**
    #
    # This command doesn't apply to RDS Custom, Aurora MySQL, and Aurora
    # PostgreSQL. For Aurora clusters, use `StopDBCluster` instead.
    query_operation stop_db_instance, "StopDBInstance", ::AWS::RDS::StopDBInstanceMessage, ::AWS::RDS::StopDBInstanceResponse,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {DBSnapshotAlreadyExistsFault, "DBSnapshotAlreadyExists", "DBSnapshotAlreadyExistsFault"}, {InvalidDBCapacityReservationStateFault, "InvalidDBCapacityReservationState", "InvalidDBCapacityReservationStateFault"}, InvalidDBClusterStateFault, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}, {SnapshotQuotaExceededFault, "SnapshotQuotaExceeded", "SnapshotQuotaExceededFault"}],
      traits: {response_contains_sensitive: true}

    # Stops automated backup replication for a DB instance.
    #
    # This command doesn't apply to RDS Custom, Aurora MySQL, and Aurora
    # PostgreSQL.
    #
    # For more information, see [Replicating Automated Backups to Another
    # Amazon Web Services
    # Region](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_ReplicateBackups.html)
    # in the *Amazon RDS User Guide.*
    query_operation stop_db_instance_automated_backups_replication, "StopDBInstanceAutomatedBackupsReplication", ::AWS::RDS::StopDBInstanceAutomatedBackupsReplicationMessage, ::AWS::RDS::StopDBInstanceAutomatedBackupsReplicationResponse,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}]

    # Switches over a blue/green deployment.
    #
    # Before you switch over, production traffic is routed to the databases
    # in the blue environment. After you switch over, production traffic is
    # routed to the databases in the green environment.
    #
    # For more information, see [Using Amazon RDS Blue/Green Deployments for
    # database
    # updates](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/blue-green-deployments.html)
    # in the *Amazon RDS User Guide* and [Using Amazon RDS Blue/Green
    # Deployments for database
    # updates](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/blue-green-deployments.html)
    # in the *Amazon Aurora User Guide*.
    query_operation switchover_blue_green_deployment, "SwitchoverBlueGreenDeployment", ::AWS::RDS::SwitchoverBlueGreenDeploymentRequest, ::AWS::RDS::SwitchoverBlueGreenDeploymentResponse,
      errors: [BlueGreenDeploymentNotFoundFault, InvalidBlueGreenDeploymentStateFault]

    # Switches over the specified secondary DB cluster to be the new primary
    # DB cluster in the global database cluster. Switchover operations were
    # previously called "managed planned failovers."
    #
    # Aurora promotes the specified secondary cluster to assume full
    # read/write capabilities and demotes the current primary cluster to a
    # secondary (read-only) cluster, maintaining the orginal replication
    # topology. All secondary clusters are synchronized with the primary at
    # the beginning of the process so the new primary continues operations
    # for the Aurora global database without losing any data. Your database
    # is unavailable for a short time while the primary and selected
    # secondary clusters are assuming their new roles. For more information
    # about switching over an Aurora global database, see [Performing
    # switchovers for Amazon Aurora global
    # databases](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-global-database-disaster-recovery.html#aurora-global-database-disaster-recovery.managed-failover)
    # in the *Amazon Aurora User Guide*.
    #
    # **Note:**
    #
    # This operation is intended for controlled environments, for operations
    # such as "regional rotation" or to fall back to the original primary
    # after a global database failover.
    query_operation switchover_global_cluster, "SwitchoverGlobalCluster", ::AWS::RDS::SwitchoverGlobalClusterMessage, ::AWS::RDS::SwitchoverGlobalClusterResponse,
      errors: [DBClusterNotFoundFault, GlobalClusterNotFoundFault, InvalidDBClusterStateFault, InvalidGlobalClusterStateFault]

    # Switches over an Oracle standby database in an Oracle Data Guard
    # environment, making it the new primary database. Issue this command in
    # the Region that hosts the current standby database.
    query_operation switchover_read_replica, "SwitchoverReadReplica", ::AWS::RDS::SwitchoverReadReplicaMessage, ::AWS::RDS::SwitchoverReadReplicaResponse,
      errors: [{DBInstanceNotFoundFault, "DBInstanceNotFound", "DBInstanceNotFoundFault"}, {InvalidDBInstanceStateFault, "InvalidDBInstanceState", "InvalidDBInstanceStateFault"}],
      traits: {response_contains_sensitive: true}

    def describe_blue_green_deployments_pages(input : DescribeBlueGreenDeploymentsRequest) : ::Iterator(DescribeBlueGreenDeploymentsResponse)
      Paginators::DescribeBlueGreenDeployments.new(self, input)
    end

    define_kwargs_overload(:describe_blue_green_deployments_pages, DescribeBlueGreenDeploymentsRequest, ::Iterator(DescribeBlueGreenDeploymentsResponse))

    def describe_blue_green_deployments_each_item(input : DescribeBlueGreenDeploymentsRequest) : ::Iterator(BlueGreenDeployment)
      describe_blue_green_deployments_pages(input).flat_map do |page|
        page.blue_green_deployments || ::Array(BlueGreenDeployment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_blue_green_deployments_each_item, DescribeBlueGreenDeploymentsRequest, ::Iterator(BlueGreenDeployment))

    def describe_branches_pages(input : DescribeBranchesMessage) : ::Iterator(DescribeBranchesResponse)
      Paginators::DescribeBranches.new(self, input)
    end

    define_kwargs_overload(:describe_branches_pages, DescribeBranchesMessage, ::Iterator(DescribeBranchesResponse))

    def describe_branches_each_item(input : DescribeBranchesMessage) : ::Iterator(Branch)
      describe_branches_pages(input).flat_map do |page|
        page.branches || ::Array(Branch?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_branches_each_item, DescribeBranchesMessage, ::Iterator(Branch))

    def describe_certificates_pages(input : DescribeCertificatesMessage) : ::Iterator(CertificateMessage)
      Paginators::DescribeCertificates.new(self, input)
    end

    define_kwargs_overload(:describe_certificates_pages, DescribeCertificatesMessage, ::Iterator(CertificateMessage))

    def describe_certificates_each_item(input : DescribeCertificatesMessage) : ::Iterator(Certificate)
      describe_certificates_pages(input).flat_map do |page|
        page.certificates || ::Array(Certificate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_certificates_each_item, DescribeCertificatesMessage, ::Iterator(Certificate))

    def describe_data_group_restore_windows_pages(input : DescribeDataGroupRestoreWindowsMessage) : ::Iterator(DescribeDataGroupRestoreWindowsResponse)
      Paginators::DescribeDataGroupRestoreWindows.new(self, input)
    end

    define_kwargs_overload(:describe_data_group_restore_windows_pages, DescribeDataGroupRestoreWindowsMessage, ::Iterator(DescribeDataGroupRestoreWindowsResponse))

    def describe_data_group_restore_windows_each_item(input : DescribeDataGroupRestoreWindowsMessage) : ::Iterator(DataGroupRestoreWindow)
      describe_data_group_restore_windows_pages(input).flat_map do |page|
        page.data_group_restore_windows || ::Array(DataGroupRestoreWindow?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_data_group_restore_windows_each_item, DescribeDataGroupRestoreWindowsMessage, ::Iterator(DataGroupRestoreWindow))

    def describe_data_groups_pages(input : DescribeDataGroupsMessage) : ::Iterator(DescribeDataGroupsResponse)
      Paginators::DescribeDataGroups.new(self, input)
    end

    define_kwargs_overload(:describe_data_groups_pages, DescribeDataGroupsMessage, ::Iterator(DescribeDataGroupsResponse))

    def describe_data_groups_each_item(input : DescribeDataGroupsMessage) : ::Iterator(DataGroup)
      describe_data_groups_pages(input).flat_map do |page|
        page.data_groups || ::Array(DataGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_data_groups_each_item, DescribeDataGroupsMessage, ::Iterator(DataGroup))

    def describe_db_capacity_reservations_pages(input : DescribeDBCapacityReservationsRequest) : ::Iterator(DescribeDBCapacityReservationsResponse)
      Paginators::DescribeDBCapacityReservations.new(self, input)
    end

    define_kwargs_overload(:describe_db_capacity_reservations_pages, DescribeDBCapacityReservationsRequest, ::Iterator(DescribeDBCapacityReservationsResponse))

    def describe_db_capacity_reservations_each_item(input : DescribeDBCapacityReservationsRequest) : ::Iterator(DBCapacityReservation)
      describe_db_capacity_reservations_pages(input).flat_map do |page|
        page.db_capacity_reservations || ::Array(DBCapacityReservation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_capacity_reservations_each_item, DescribeDBCapacityReservationsRequest, ::Iterator(DBCapacityReservation))

    def describe_db_cluster_automated_backups_pages(input : DescribeDBClusterAutomatedBackupsMessage) : ::Iterator(DBClusterAutomatedBackupMessage)
      Paginators::DescribeDBClusterAutomatedBackups.new(self, input)
    end

    define_kwargs_overload(:describe_db_cluster_automated_backups_pages, DescribeDBClusterAutomatedBackupsMessage, ::Iterator(DBClusterAutomatedBackupMessage))

    def describe_db_cluster_automated_backups_each_item(input : DescribeDBClusterAutomatedBackupsMessage) : ::Iterator(DBClusterAutomatedBackup)
      describe_db_cluster_automated_backups_pages(input).flat_map do |page|
        page.db_cluster_automated_backups || ::Array(DBClusterAutomatedBackup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_cluster_automated_backups_each_item, DescribeDBClusterAutomatedBackupsMessage, ::Iterator(DBClusterAutomatedBackup))

    def describe_db_cluster_backtracks_pages(input : DescribeDBClusterBacktracksMessage) : ::Iterator(DBClusterBacktrackMessage)
      Paginators::DescribeDBClusterBacktracks.new(self, input)
    end

    define_kwargs_overload(:describe_db_cluster_backtracks_pages, DescribeDBClusterBacktracksMessage, ::Iterator(DBClusterBacktrackMessage))

    def describe_db_cluster_backtracks_each_item(input : DescribeDBClusterBacktracksMessage) : ::Iterator(DBClusterBacktrack)
      describe_db_cluster_backtracks_pages(input).flat_map do |page|
        page.db_cluster_backtracks || ::Array(DBClusterBacktrack?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_cluster_backtracks_each_item, DescribeDBClusterBacktracksMessage, ::Iterator(DBClusterBacktrack))

    def describe_db_cluster_endpoints_pages(input : DescribeDBClusterEndpointsMessage) : ::Iterator(DBClusterEndpointMessage)
      Paginators::DescribeDBClusterEndpoints.new(self, input)
    end

    define_kwargs_overload(:describe_db_cluster_endpoints_pages, DescribeDBClusterEndpointsMessage, ::Iterator(DBClusterEndpointMessage))

    def describe_db_cluster_endpoints_each_item(input : DescribeDBClusterEndpointsMessage) : ::Iterator(DBClusterEndpoint)
      describe_db_cluster_endpoints_pages(input).flat_map do |page|
        page.db_cluster_endpoints || ::Array(DBClusterEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_cluster_endpoints_each_item, DescribeDBClusterEndpointsMessage, ::Iterator(DBClusterEndpoint))

    def describe_db_cluster_group_automated_backup_members_pages(input : DescribeDBClusterGroupAutomatedBackupMembersMessage) : ::Iterator(DescribeDBClusterGroupAutomatedBackupMembersResponse)
      Paginators::DescribeDBClusterGroupAutomatedBackupMembers.new(self, input)
    end

    define_kwargs_overload(:describe_db_cluster_group_automated_backup_members_pages, DescribeDBClusterGroupAutomatedBackupMembersMessage, ::Iterator(DescribeDBClusterGroupAutomatedBackupMembersResponse))

    def describe_db_cluster_group_automated_backup_members_each_item(input : DescribeDBClusterGroupAutomatedBackupMembersMessage) : ::Iterator(DBClusterGroupAutomatedBackupMember)
      describe_db_cluster_group_automated_backup_members_pages(input).flat_map do |page|
        page.db_cluster_group_automated_backup_members || ::Array(DBClusterGroupAutomatedBackupMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_cluster_group_automated_backup_members_each_item, DescribeDBClusterGroupAutomatedBackupMembersMessage, ::Iterator(DBClusterGroupAutomatedBackupMember))

    def describe_db_cluster_group_automated_backups_pages(input : DescribeDBClusterGroupAutomatedBackupsMessage) : ::Iterator(DescribeDBClusterGroupAutomatedBackupsResponse)
      Paginators::DescribeDBClusterGroupAutomatedBackups.new(self, input)
    end

    define_kwargs_overload(:describe_db_cluster_group_automated_backups_pages, DescribeDBClusterGroupAutomatedBackupsMessage, ::Iterator(DescribeDBClusterGroupAutomatedBackupsResponse))

    def describe_db_cluster_group_automated_backups_each_item(input : DescribeDBClusterGroupAutomatedBackupsMessage) : ::Iterator(DBClusterGroupAutomatedBackup)
      describe_db_cluster_group_automated_backups_pages(input).flat_map do |page|
        page.db_cluster_group_automated_backups || ::Array(DBClusterGroupAutomatedBackup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_cluster_group_automated_backups_each_item, DescribeDBClusterGroupAutomatedBackupsMessage, ::Iterator(DBClusterGroupAutomatedBackup))

    def describe_db_cluster_groups_pages(input : DescribeDBClusterGroupsMessage) : ::Iterator(DescribeDBClusterGroupsResponse)
      Paginators::DescribeDBClusterGroups.new(self, input)
    end

    define_kwargs_overload(:describe_db_cluster_groups_pages, DescribeDBClusterGroupsMessage, ::Iterator(DescribeDBClusterGroupsResponse))

    def describe_db_cluster_groups_each_item(input : DescribeDBClusterGroupsMessage) : ::Iterator(DBClusterGroup)
      describe_db_cluster_groups_pages(input).flat_map do |page|
        page.db_cluster_groups || ::Array(DBClusterGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_cluster_groups_each_item, DescribeDBClusterGroupsMessage, ::Iterator(DBClusterGroup))

    def describe_db_cluster_group_snapshots_pages(input : DescribeDBClusterGroupSnapshotsMessage) : ::Iterator(DescribeDBClusterGroupSnapshotsResponse)
      Paginators::DescribeDBClusterGroupSnapshots.new(self, input)
    end

    define_kwargs_overload(:describe_db_cluster_group_snapshots_pages, DescribeDBClusterGroupSnapshotsMessage, ::Iterator(DescribeDBClusterGroupSnapshotsResponse))

    def describe_db_cluster_group_snapshots_each_item(input : DescribeDBClusterGroupSnapshotsMessage) : ::Iterator(DBClusterGroupSnapshot)
      describe_db_cluster_group_snapshots_pages(input).flat_map do |page|
        page.db_cluster_group_snapshots || ::Array(DBClusterGroupSnapshot?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_cluster_group_snapshots_each_item, DescribeDBClusterGroupSnapshotsMessage, ::Iterator(DBClusterGroupSnapshot))

    def describe_db_cluster_parameter_groups_pages(input : DescribeDBClusterParameterGroupsMessage) : ::Iterator(DBClusterParameterGroupsMessage)
      Paginators::DescribeDBClusterParameterGroups.new(self, input)
    end

    define_kwargs_overload(:describe_db_cluster_parameter_groups_pages, DescribeDBClusterParameterGroupsMessage, ::Iterator(DBClusterParameterGroupsMessage))

    def describe_db_cluster_parameter_groups_each_item(input : DescribeDBClusterParameterGroupsMessage) : ::Iterator(DBClusterParameterGroup)
      describe_db_cluster_parameter_groups_pages(input).flat_map do |page|
        page.db_cluster_parameter_groups || ::Array(DBClusterParameterGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_cluster_parameter_groups_each_item, DescribeDBClusterParameterGroupsMessage, ::Iterator(DBClusterParameterGroup))

    def describe_db_cluster_parameters_pages(input : DescribeDBClusterParametersMessage) : ::Iterator(DBClusterParameterGroupDetails)
      Paginators::DescribeDBClusterParameters.new(self, input)
    end

    define_kwargs_overload(:describe_db_cluster_parameters_pages, DescribeDBClusterParametersMessage, ::Iterator(DBClusterParameterGroupDetails))

    def describe_db_cluster_parameters_each_item(input : DescribeDBClusterParametersMessage) : ::Iterator(Parameter)
      describe_db_cluster_parameters_pages(input).flat_map do |page|
        page.parameters || ::Array(Parameter?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_cluster_parameters_each_item, DescribeDBClusterParametersMessage, ::Iterator(Parameter))

    def describe_db_clusters_pages(input : DescribeDBClustersMessage) : ::Iterator(DBClusterMessage)
      Paginators::DescribeDBClusters.new(self, input)
    end

    define_kwargs_overload(:describe_db_clusters_pages, DescribeDBClustersMessage, ::Iterator(DBClusterMessage))

    def describe_db_clusters_each_item(input : DescribeDBClustersMessage) : ::Iterator(DBCluster)
      describe_db_clusters_pages(input).flat_map do |page|
        page.db_clusters || ::Array(DBCluster?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_clusters_each_item, DescribeDBClustersMessage, ::Iterator(DBCluster))

    def describe_db_cluster_snapshot_data_groups_pages(input : DescribeDBClusterSnapshotDataGroupsMessage) : ::Iterator(DescribeDBClusterSnapshotDataGroupsResponse)
      Paginators::DescribeDBClusterSnapshotDataGroups.new(self, input)
    end

    define_kwargs_overload(:describe_db_cluster_snapshot_data_groups_pages, DescribeDBClusterSnapshotDataGroupsMessage, ::Iterator(DescribeDBClusterSnapshotDataGroupsResponse))

    def describe_db_cluster_snapshot_data_groups_each_item(input : DescribeDBClusterSnapshotDataGroupsMessage) : ::Iterator(DBClusterSnapshotDataGroup)
      describe_db_cluster_snapshot_data_groups_pages(input).flat_map do |page|
        page.db_cluster_snapshot_data_groups || ::Array(DBClusterSnapshotDataGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_cluster_snapshot_data_groups_each_item, DescribeDBClusterSnapshotDataGroupsMessage, ::Iterator(DBClusterSnapshotDataGroup))

    def describe_db_cluster_snapshots_pages(input : DescribeDBClusterSnapshotsMessage) : ::Iterator(DBClusterSnapshotMessage)
      Paginators::DescribeDBClusterSnapshots.new(self, input)
    end

    define_kwargs_overload(:describe_db_cluster_snapshots_pages, DescribeDBClusterSnapshotsMessage, ::Iterator(DBClusterSnapshotMessage))

    def describe_db_cluster_snapshots_each_item(input : DescribeDBClusterSnapshotsMessage) : ::Iterator(DBClusterSnapshot)
      describe_db_cluster_snapshots_pages(input).flat_map do |page|
        page.db_cluster_snapshots || ::Array(DBClusterSnapshot?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_cluster_snapshots_each_item, DescribeDBClusterSnapshotsMessage, ::Iterator(DBClusterSnapshot))

    def describe_db_engine_versions_pages(input : DescribeDBEngineVersionsMessage) : ::Iterator(DBEngineVersionMessage)
      Paginators::DescribeDBEngineVersions.new(self, input)
    end

    define_kwargs_overload(:describe_db_engine_versions_pages, DescribeDBEngineVersionsMessage, ::Iterator(DBEngineVersionMessage))

    def describe_db_engine_versions_each_item(input : DescribeDBEngineVersionsMessage) : ::Iterator(DBEngineVersion)
      describe_db_engine_versions_pages(input).flat_map do |page|
        page.db_engine_versions || ::Array(DBEngineVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_engine_versions_each_item, DescribeDBEngineVersionsMessage, ::Iterator(DBEngineVersion))

    def describe_db_instance_automated_backups_pages(input : DescribeDBInstanceAutomatedBackupsMessage) : ::Iterator(DBInstanceAutomatedBackupMessage)
      Paginators::DescribeDBInstanceAutomatedBackups.new(self, input)
    end

    define_kwargs_overload(:describe_db_instance_automated_backups_pages, DescribeDBInstanceAutomatedBackupsMessage, ::Iterator(DBInstanceAutomatedBackupMessage))

    def describe_db_instance_automated_backups_each_item(input : DescribeDBInstanceAutomatedBackupsMessage) : ::Iterator(DBInstanceAutomatedBackup)
      describe_db_instance_automated_backups_pages(input).flat_map do |page|
        page.db_instance_automated_backups || ::Array(DBInstanceAutomatedBackup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_instance_automated_backups_each_item, DescribeDBInstanceAutomatedBackupsMessage, ::Iterator(DBInstanceAutomatedBackup))

    def describe_db_instances_pages(input : DescribeDBInstancesMessage) : ::Iterator(DBInstanceMessage)
      Paginators::DescribeDBInstances.new(self, input)
    end

    define_kwargs_overload(:describe_db_instances_pages, DescribeDBInstancesMessage, ::Iterator(DBInstanceMessage))

    def describe_db_instances_each_item(input : DescribeDBInstancesMessage) : ::Iterator(DBInstance)
      describe_db_instances_pages(input).flat_map do |page|
        page.db_instances || ::Array(DBInstance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_instances_each_item, DescribeDBInstancesMessage, ::Iterator(DBInstance))

    def describe_db_log_files_pages(input : DescribeDBLogFilesMessage) : ::Iterator(DescribeDBLogFilesResponse)
      Paginators::DescribeDBLogFiles.new(self, input)
    end

    define_kwargs_overload(:describe_db_log_files_pages, DescribeDBLogFilesMessage, ::Iterator(DescribeDBLogFilesResponse))

    def describe_db_log_files_each_item(input : DescribeDBLogFilesMessage) : ::Iterator(DescribeDBLogFilesDetails)
      describe_db_log_files_pages(input).flat_map do |page|
        page.describe_db_log_files || ::Array(DescribeDBLogFilesDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_log_files_each_item, DescribeDBLogFilesMessage, ::Iterator(DescribeDBLogFilesDetails))

    def describe_db_major_engine_versions_pages(input : DescribeDBMajorEngineVersionsRequest) : ::Iterator(DescribeDBMajorEngineVersionsResponse)
      Paginators::DescribeDBMajorEngineVersions.new(self, input)
    end

    define_kwargs_overload(:describe_db_major_engine_versions_pages, DescribeDBMajorEngineVersionsRequest, ::Iterator(DescribeDBMajorEngineVersionsResponse))

    def describe_db_major_engine_versions_each_item(input : DescribeDBMajorEngineVersionsRequest) : ::Iterator(DBMajorEngineVersion)
      describe_db_major_engine_versions_pages(input).flat_map do |page|
        page.db_major_engine_versions || ::Array(DBMajorEngineVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_major_engine_versions_each_item, DescribeDBMajorEngineVersionsRequest, ::Iterator(DBMajorEngineVersion))

    def describe_db_parameter_groups_pages(input : DescribeDBParameterGroupsMessage) : ::Iterator(DBParameterGroupsMessage)
      Paginators::DescribeDBParameterGroups.new(self, input)
    end

    define_kwargs_overload(:describe_db_parameter_groups_pages, DescribeDBParameterGroupsMessage, ::Iterator(DBParameterGroupsMessage))

    def describe_db_parameter_groups_each_item(input : DescribeDBParameterGroupsMessage) : ::Iterator(DBParameterGroup)
      describe_db_parameter_groups_pages(input).flat_map do |page|
        page.db_parameter_groups || ::Array(DBParameterGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_parameter_groups_each_item, DescribeDBParameterGroupsMessage, ::Iterator(DBParameterGroup))

    def describe_db_parameters_pages(input : DescribeDBParametersMessage) : ::Iterator(DBParameterGroupDetails)
      Paginators::DescribeDBParameters.new(self, input)
    end

    define_kwargs_overload(:describe_db_parameters_pages, DescribeDBParametersMessage, ::Iterator(DBParameterGroupDetails))

    def describe_db_parameters_each_item(input : DescribeDBParametersMessage) : ::Iterator(Parameter)
      describe_db_parameters_pages(input).flat_map do |page|
        page.parameters || ::Array(Parameter?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_parameters_each_item, DescribeDBParametersMessage, ::Iterator(Parameter))

    def describe_db_proxies_pages(input : DescribeDBProxiesRequest) : ::Iterator(DescribeDBProxiesResponse)
      Paginators::DescribeDBProxies.new(self, input)
    end

    define_kwargs_overload(:describe_db_proxies_pages, DescribeDBProxiesRequest, ::Iterator(DescribeDBProxiesResponse))

    def describe_db_proxies_each_item(input : DescribeDBProxiesRequest) : ::Iterator(DBProxy)
      describe_db_proxies_pages(input).flat_map do |page|
        page.db_proxies || ::Array(DBProxy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_proxies_each_item, DescribeDBProxiesRequest, ::Iterator(DBProxy))

    def describe_db_proxy_endpoints_pages(input : DescribeDBProxyEndpointsRequest) : ::Iterator(DescribeDBProxyEndpointsResponse)
      Paginators::DescribeDBProxyEndpoints.new(self, input)
    end

    define_kwargs_overload(:describe_db_proxy_endpoints_pages, DescribeDBProxyEndpointsRequest, ::Iterator(DescribeDBProxyEndpointsResponse))

    def describe_db_proxy_endpoints_each_item(input : DescribeDBProxyEndpointsRequest) : ::Iterator(DBProxyEndpoint)
      describe_db_proxy_endpoints_pages(input).flat_map do |page|
        page.db_proxy_endpoints || ::Array(DBProxyEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_proxy_endpoints_each_item, DescribeDBProxyEndpointsRequest, ::Iterator(DBProxyEndpoint))

    def describe_db_proxy_target_groups_pages(input : DescribeDBProxyTargetGroupsRequest) : ::Iterator(DescribeDBProxyTargetGroupsResponse)
      Paginators::DescribeDBProxyTargetGroups.new(self, input)
    end

    define_kwargs_overload(:describe_db_proxy_target_groups_pages, DescribeDBProxyTargetGroupsRequest, ::Iterator(DescribeDBProxyTargetGroupsResponse))

    def describe_db_proxy_target_groups_each_item(input : DescribeDBProxyTargetGroupsRequest) : ::Iterator(DBProxyTargetGroup)
      describe_db_proxy_target_groups_pages(input).flat_map do |page|
        page.target_groups || ::Array(DBProxyTargetGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_proxy_target_groups_each_item, DescribeDBProxyTargetGroupsRequest, ::Iterator(DBProxyTargetGroup))

    def describe_db_proxy_targets_pages(input : DescribeDBProxyTargetsRequest) : ::Iterator(DescribeDBProxyTargetsResponse)
      Paginators::DescribeDBProxyTargets.new(self, input)
    end

    define_kwargs_overload(:describe_db_proxy_targets_pages, DescribeDBProxyTargetsRequest, ::Iterator(DescribeDBProxyTargetsResponse))

    def describe_db_proxy_targets_each_item(input : DescribeDBProxyTargetsRequest) : ::Iterator(DBProxyTarget)
      describe_db_proxy_targets_pages(input).flat_map do |page|
        page.targets || ::Array(DBProxyTarget?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_proxy_targets_each_item, DescribeDBProxyTargetsRequest, ::Iterator(DBProxyTarget))

    def describe_db_recommendations_pages(input : DescribeDBRecommendationsMessage) : ::Iterator(DBRecommendationsMessage)
      Paginators::DescribeDBRecommendations.new(self, input)
    end

    define_kwargs_overload(:describe_db_recommendations_pages, DescribeDBRecommendationsMessage, ::Iterator(DBRecommendationsMessage))

    def describe_db_recommendations_each_item(input : DescribeDBRecommendationsMessage) : ::Iterator(DBRecommendation)
      describe_db_recommendations_pages(input).flat_map do |page|
        page.db_recommendations || ::Array(DBRecommendation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_recommendations_each_item, DescribeDBRecommendationsMessage, ::Iterator(DBRecommendation))

    def describe_db_security_groups_pages(input : DescribeDBSecurityGroupsMessage) : ::Iterator(DBSecurityGroupMessage)
      Paginators::DescribeDBSecurityGroups.new(self, input)
    end

    define_kwargs_overload(:describe_db_security_groups_pages, DescribeDBSecurityGroupsMessage, ::Iterator(DBSecurityGroupMessage))

    def describe_db_security_groups_each_item(input : DescribeDBSecurityGroupsMessage) : ::Iterator(DBSecurityGroup)
      describe_db_security_groups_pages(input).flat_map do |page|
        page.db_security_groups || ::Array(DBSecurityGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_security_groups_each_item, DescribeDBSecurityGroupsMessage, ::Iterator(DBSecurityGroup))

    def describe_db_snapshots_pages(input : DescribeDBSnapshotsMessage) : ::Iterator(DBSnapshotMessage)
      Paginators::DescribeDBSnapshots.new(self, input)
    end

    define_kwargs_overload(:describe_db_snapshots_pages, DescribeDBSnapshotsMessage, ::Iterator(DBSnapshotMessage))

    def describe_db_snapshots_each_item(input : DescribeDBSnapshotsMessage) : ::Iterator(DBSnapshot)
      describe_db_snapshots_pages(input).flat_map do |page|
        page.db_snapshots || ::Array(DBSnapshot?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_snapshots_each_item, DescribeDBSnapshotsMessage, ::Iterator(DBSnapshot))

    def describe_db_snapshot_tenant_databases_pages(input : DescribeDBSnapshotTenantDatabasesMessage) : ::Iterator(DBSnapshotTenantDatabasesMessage)
      Paginators::DescribeDBSnapshotTenantDatabases.new(self, input)
    end

    define_kwargs_overload(:describe_db_snapshot_tenant_databases_pages, DescribeDBSnapshotTenantDatabasesMessage, ::Iterator(DBSnapshotTenantDatabasesMessage))

    def describe_db_snapshot_tenant_databases_each_item(input : DescribeDBSnapshotTenantDatabasesMessage) : ::Iterator(DBSnapshotTenantDatabase)
      describe_db_snapshot_tenant_databases_pages(input).flat_map do |page|
        page.db_snapshot_tenant_databases || ::Array(DBSnapshotTenantDatabase?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_snapshot_tenant_databases_each_item, DescribeDBSnapshotTenantDatabasesMessage, ::Iterator(DBSnapshotTenantDatabase))

    def describe_db_subnet_groups_pages(input : DescribeDBSubnetGroupsMessage) : ::Iterator(DBSubnetGroupMessage)
      Paginators::DescribeDBSubnetGroups.new(self, input)
    end

    define_kwargs_overload(:describe_db_subnet_groups_pages, DescribeDBSubnetGroupsMessage, ::Iterator(DBSubnetGroupMessage))

    def describe_db_subnet_groups_each_item(input : DescribeDBSubnetGroupsMessage) : ::Iterator(DBSubnetGroup)
      describe_db_subnet_groups_pages(input).flat_map do |page|
        page.db_subnet_groups || ::Array(DBSubnetGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_db_subnet_groups_each_item, DescribeDBSubnetGroupsMessage, ::Iterator(DBSubnetGroup))

    def describe_engine_default_cluster_parameters_pages(input : DescribeEngineDefaultClusterParametersMessage) : ::Iterator(DescribeEngineDefaultClusterParametersResponse)
      Paginators::DescribeEngineDefaultClusterParameters.new(self, input)
    end

    define_kwargs_overload(:describe_engine_default_cluster_parameters_pages, DescribeEngineDefaultClusterParametersMessage, ::Iterator(DescribeEngineDefaultClusterParametersResponse))

    def describe_engine_default_cluster_parameters_each_item(input : DescribeEngineDefaultClusterParametersMessage) : ::Iterator(Parameter)
      describe_engine_default_cluster_parameters_pages(input).flat_map do |page|
        page.engine_defaults.try(&.parameters) || ::Array(Parameter?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_engine_default_cluster_parameters_each_item, DescribeEngineDefaultClusterParametersMessage, ::Iterator(Parameter))

    def describe_engine_default_parameters_pages(input : DescribeEngineDefaultParametersMessage) : ::Iterator(DescribeEngineDefaultParametersResponse)
      Paginators::DescribeEngineDefaultParameters.new(self, input)
    end

    define_kwargs_overload(:describe_engine_default_parameters_pages, DescribeEngineDefaultParametersMessage, ::Iterator(DescribeEngineDefaultParametersResponse))

    def describe_engine_default_parameters_each_item(input : DescribeEngineDefaultParametersMessage) : ::Iterator(Parameter)
      describe_engine_default_parameters_pages(input).flat_map do |page|
        page.engine_defaults.try(&.parameters) || ::Array(Parameter?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_engine_default_parameters_each_item, DescribeEngineDefaultParametersMessage, ::Iterator(Parameter))

    def describe_events_pages(input : DescribeEventsMessage) : ::Iterator(EventsMessage)
      Paginators::DescribeEvents.new(self, input)
    end

    define_kwargs_overload(:describe_events_pages, DescribeEventsMessage, ::Iterator(EventsMessage))

    def describe_events_each_item(input : DescribeEventsMessage) : ::Iterator(Event)
      describe_events_pages(input).flat_map do |page|
        page.events || ::Array(Event?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_events_each_item, DescribeEventsMessage, ::Iterator(Event))

    def describe_event_subscriptions_pages(input : DescribeEventSubscriptionsMessage) : ::Iterator(EventSubscriptionsMessage)
      Paginators::DescribeEventSubscriptions.new(self, input)
    end

    define_kwargs_overload(:describe_event_subscriptions_pages, DescribeEventSubscriptionsMessage, ::Iterator(EventSubscriptionsMessage))

    def describe_event_subscriptions_each_item(input : DescribeEventSubscriptionsMessage) : ::Iterator(EventSubscription)
      describe_event_subscriptions_pages(input).flat_map do |page|
        page.event_subscriptions_list || ::Array(EventSubscription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_event_subscriptions_each_item, DescribeEventSubscriptionsMessage, ::Iterator(EventSubscription))

    def describe_export_tasks_pages(input : DescribeExportTasksMessage) : ::Iterator(ExportTasksMessage)
      Paginators::DescribeExportTasks.new(self, input)
    end

    define_kwargs_overload(:describe_export_tasks_pages, DescribeExportTasksMessage, ::Iterator(ExportTasksMessage))

    def describe_export_tasks_each_item(input : DescribeExportTasksMessage) : ::Iterator(ExportTask)
      describe_export_tasks_pages(input).flat_map do |page|
        page.export_tasks || ::Array(ExportTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_export_tasks_each_item, DescribeExportTasksMessage, ::Iterator(ExportTask))

    def describe_global_clusters_pages(input : DescribeGlobalClustersMessage) : ::Iterator(GlobalClustersMessage)
      Paginators::DescribeGlobalClusters.new(self, input)
    end

    define_kwargs_overload(:describe_global_clusters_pages, DescribeGlobalClustersMessage, ::Iterator(GlobalClustersMessage))

    def describe_global_clusters_each_item(input : DescribeGlobalClustersMessage) : ::Iterator(GlobalCluster)
      describe_global_clusters_pages(input).flat_map do |page|
        page.global_clusters || ::Array(GlobalCluster?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_global_clusters_each_item, DescribeGlobalClustersMessage, ::Iterator(GlobalCluster))

    def describe_integrations_pages(input : DescribeIntegrationsMessage) : ::Iterator(DescribeIntegrationsResponse)
      Paginators::DescribeIntegrations.new(self, input)
    end

    define_kwargs_overload(:describe_integrations_pages, DescribeIntegrationsMessage, ::Iterator(DescribeIntegrationsResponse))

    def describe_integrations_each_item(input : DescribeIntegrationsMessage) : ::Iterator(Integration)
      describe_integrations_pages(input).flat_map do |page|
        page.integrations || ::Array(Integration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_integrations_each_item, DescribeIntegrationsMessage, ::Iterator(Integration))

    def describe_option_group_options_pages(input : DescribeOptionGroupOptionsMessage) : ::Iterator(OptionGroupOptionsMessage)
      Paginators::DescribeOptionGroupOptions.new(self, input)
    end

    define_kwargs_overload(:describe_option_group_options_pages, DescribeOptionGroupOptionsMessage, ::Iterator(OptionGroupOptionsMessage))

    def describe_option_group_options_each_item(input : DescribeOptionGroupOptionsMessage) : ::Iterator(OptionGroupOption)
      describe_option_group_options_pages(input).flat_map do |page|
        page.option_group_options || ::Array(OptionGroupOption?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_option_group_options_each_item, DescribeOptionGroupOptionsMessage, ::Iterator(OptionGroupOption))

    def describe_option_groups_pages(input : DescribeOptionGroupsMessage) : ::Iterator(OptionGroups)
      Paginators::DescribeOptionGroups.new(self, input)
    end

    define_kwargs_overload(:describe_option_groups_pages, DescribeOptionGroupsMessage, ::Iterator(OptionGroups))

    def describe_option_groups_each_item(input : DescribeOptionGroupsMessage) : ::Iterator(OptionGroup)
      describe_option_groups_pages(input).flat_map do |page|
        page.option_groups_list || ::Array(OptionGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_option_groups_each_item, DescribeOptionGroupsMessage, ::Iterator(OptionGroup))

    def describe_orderable_db_instance_options_pages(input : DescribeOrderableDBInstanceOptionsMessage) : ::Iterator(OrderableDBInstanceOptionsMessage)
      Paginators::DescribeOrderableDBInstanceOptions.new(self, input)
    end

    define_kwargs_overload(:describe_orderable_db_instance_options_pages, DescribeOrderableDBInstanceOptionsMessage, ::Iterator(OrderableDBInstanceOptionsMessage))

    def describe_orderable_db_instance_options_each_item(input : DescribeOrderableDBInstanceOptionsMessage) : ::Iterator(OrderableDBInstanceOption)
      describe_orderable_db_instance_options_pages(input).flat_map do |page|
        page.orderable_db_instance_options || ::Array(OrderableDBInstanceOption?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_orderable_db_instance_options_each_item, DescribeOrderableDBInstanceOptionsMessage, ::Iterator(OrderableDBInstanceOption))

    def describe_pending_maintenance_actions_pages(input : DescribePendingMaintenanceActionsMessage) : ::Iterator(PendingMaintenanceActionsMessage)
      Paginators::DescribePendingMaintenanceActions.new(self, input)
    end

    define_kwargs_overload(:describe_pending_maintenance_actions_pages, DescribePendingMaintenanceActionsMessage, ::Iterator(PendingMaintenanceActionsMessage))

    def describe_pending_maintenance_actions_each_item(input : DescribePendingMaintenanceActionsMessage) : ::Iterator(ResourcePendingMaintenanceActions)
      describe_pending_maintenance_actions_pages(input).flat_map do |page|
        page.pending_maintenance_actions || ::Array(ResourcePendingMaintenanceActions?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_pending_maintenance_actions_each_item, DescribePendingMaintenanceActionsMessage, ::Iterator(ResourcePendingMaintenanceActions))

    def describe_reserved_db_instances_pages(input : DescribeReservedDBInstancesMessage) : ::Iterator(ReservedDBInstanceMessage)
      Paginators::DescribeReservedDBInstances.new(self, input)
    end

    define_kwargs_overload(:describe_reserved_db_instances_pages, DescribeReservedDBInstancesMessage, ::Iterator(ReservedDBInstanceMessage))

    def describe_reserved_db_instances_each_item(input : DescribeReservedDBInstancesMessage) : ::Iterator(ReservedDBInstance)
      describe_reserved_db_instances_pages(input).flat_map do |page|
        page.reserved_db_instances || ::Array(ReservedDBInstance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_reserved_db_instances_each_item, DescribeReservedDBInstancesMessage, ::Iterator(ReservedDBInstance))

    def describe_reserved_db_instances_offerings_pages(input : DescribeReservedDBInstancesOfferingsMessage) : ::Iterator(ReservedDBInstancesOfferingMessage)
      Paginators::DescribeReservedDBInstancesOfferings.new(self, input)
    end

    define_kwargs_overload(:describe_reserved_db_instances_offerings_pages, DescribeReservedDBInstancesOfferingsMessage, ::Iterator(ReservedDBInstancesOfferingMessage))

    def describe_reserved_db_instances_offerings_each_item(input : DescribeReservedDBInstancesOfferingsMessage) : ::Iterator(ReservedDBInstancesOffering)
      describe_reserved_db_instances_offerings_pages(input).flat_map do |page|
        page.reserved_db_instances_offerings || ::Array(ReservedDBInstancesOffering?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_reserved_db_instances_offerings_each_item, DescribeReservedDBInstancesOfferingsMessage, ::Iterator(ReservedDBInstancesOffering))

    def describe_serverless_v2_platform_versions_pages(input : DescribeServerlessV2PlatformVersionsMessage) : ::Iterator(ServerlessV2PlatformVersionsMessage)
      Paginators::DescribeServerlessV2PlatformVersions.new(self, input)
    end

    define_kwargs_overload(:describe_serverless_v2_platform_versions_pages, DescribeServerlessV2PlatformVersionsMessage, ::Iterator(ServerlessV2PlatformVersionsMessage))

    def describe_serverless_v2_platform_versions_each_item(input : DescribeServerlessV2PlatformVersionsMessage) : ::Iterator(ServerlessV2PlatformVersionInfo)
      describe_serverless_v2_platform_versions_pages(input).flat_map do |page|
        page.serverless_v2_platform_versions || ::Array(ServerlessV2PlatformVersionInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_serverless_v2_platform_versions_each_item, DescribeServerlessV2PlatformVersionsMessage, ::Iterator(ServerlessV2PlatformVersionInfo))

    def describe_source_regions_pages(input : DescribeSourceRegionsMessage) : ::Iterator(SourceRegionMessage)
      Paginators::DescribeSourceRegions.new(self, input)
    end

    define_kwargs_overload(:describe_source_regions_pages, DescribeSourceRegionsMessage, ::Iterator(SourceRegionMessage))

    def describe_source_regions_each_item(input : DescribeSourceRegionsMessage) : ::Iterator(SourceRegion)
      describe_source_regions_pages(input).flat_map do |page|
        page.source_regions || ::Array(SourceRegion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_source_regions_each_item, DescribeSourceRegionsMessage, ::Iterator(SourceRegion))

    def describe_tenant_databases_pages(input : DescribeTenantDatabasesMessage) : ::Iterator(TenantDatabasesMessage)
      Paginators::DescribeTenantDatabases.new(self, input)
    end

    define_kwargs_overload(:describe_tenant_databases_pages, DescribeTenantDatabasesMessage, ::Iterator(TenantDatabasesMessage))

    def describe_tenant_databases_each_item(input : DescribeTenantDatabasesMessage) : ::Iterator(TenantDatabase)
      describe_tenant_databases_pages(input).flat_map do |page|
        page.tenant_databases || ::Array(TenantDatabase?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_tenant_databases_each_item, DescribeTenantDatabasesMessage, ::Iterator(TenantDatabase))

    def download_db_log_file_portion_pages(input : DownloadDBLogFilePortionMessage) : ::Iterator(DownloadDBLogFilePortionDetails)
      Paginators::DownloadDBLogFilePortion.new(self, input)
    end

    define_kwargs_overload(:download_db_log_file_portion_pages, DownloadDBLogFilePortionMessage, ::Iterator(DownloadDBLogFilePortionDetails))

    def wait_until_branch_available(input : DescribeBranchesMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeBranchesResponse
      AWS::Waiters.poll(
        waiter_name: "BranchAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 60.seconds,
      ) do
        __output : DescribeBranchesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_branches(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.branches).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.branches).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.branches).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.branches).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "insufficient-capacity" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.branches).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "incompatible-network" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeBranchesResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_branch_available, DescribeBranchesMessage, DescribeBranchesResponse)

    def wait_until_branch_deleted(input : DescribeBranchesMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeBranchesResponse?
      AWS::Waiters.poll(
        waiter_name: "BranchDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 60.seconds,
      ) do
        __output : DescribeBranchesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_branches(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.branches)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l == __cmp_r } }) == true))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && (__error_code == "BranchNotFoundFault" || __error_code == "BranchNotFound")))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeBranchesResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_branch_deleted, DescribeBranchesMessage, DescribeBranchesResponse?)

    def wait_until_data_group_active(input : DescribeDataGroupsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeDataGroupsResponse
      AWS::Waiters.poll(
        waiter_name: "DataGroupActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : DescribeDataGroupsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_data_groups(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.data_groups).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "active" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.data_groups).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "create-failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.data_groups).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "inaccessible-encryption-credentials" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.data_groups).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleting" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeDataGroupsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_data_group_active, DescribeDataGroupsMessage, DescribeDataGroupsResponse)

    def wait_until_data_group_deleted(input : DescribeDataGroupsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeDataGroupsResponse?
      AWS::Waiters.poll(
        waiter_name: "DataGroupDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : DescribeDataGroupsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_data_groups(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.data_groups)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l == __cmp_r } }) == true))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "DataGroupNotFoundFault"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeDataGroupsResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_data_group_deleted, DescribeDataGroupsMessage, DescribeDataGroupsResponse?)

    def wait_until_db_cluster_available(input : DescribeDBClustersMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DBClusterMessage
      AWS::Waiters.poll(
        waiter_name: "DBClusterAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : DBClusterMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_db_clusters(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_clusters).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_clusters).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_clusters).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_clusters).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_clusters).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "incompatible-restore" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_clusters).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "incompatible-parameters" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DBClusterMessage)
    end

    define_kwargs_overload_for_waiter(:wait_until_db_cluster_available, DescribeDBClustersMessage, DBClusterMessage)

    def wait_until_db_cluster_deleted(input : DescribeDBClustersMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DBClusterMessage?
      AWS::Waiters.poll(
        waiter_name: "DBClusterDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : DBClusterMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_db_clusters(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.db_clusters)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l == __cmp_r } }) == true))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "DBClusterNotFoundFault"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_clusters).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "creating" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_clusters).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "modifying" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_clusters).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "rebooting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_clusters).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "resetting-master-credentials" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DBClusterMessage?)
    end

    define_kwargs_overload_for_waiter(:wait_until_db_cluster_deleted, DescribeDBClustersMessage, DBClusterMessage?)

    def wait_until_db_cluster_snapshot_available(input : DescribeDBClusterSnapshotsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DBClusterSnapshotMessage
      AWS::Waiters.poll(
        waiter_name: "DBClusterSnapshotAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : DBClusterSnapshotMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_db_cluster_snapshots(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_cluster_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_cluster_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_cluster_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_cluster_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_cluster_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "incompatible-restore" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_cluster_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "incompatible-parameters" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DBClusterSnapshotMessage)
    end

    define_kwargs_overload_for_waiter(:wait_until_db_cluster_snapshot_available, DescribeDBClusterSnapshotsMessage, DBClusterSnapshotMessage)

    def wait_until_db_cluster_snapshot_deleted(input : DescribeDBClusterSnapshotsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DBClusterSnapshotMessage?
      AWS::Waiters.poll(
        waiter_name: "DBClusterSnapshotDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : DBClusterSnapshotMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_db_cluster_snapshots(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.db_cluster_snapshots)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l == __cmp_r } }) == true))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "DBClusterSnapshotNotFoundFault"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_cluster_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "creating" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_cluster_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "modifying" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_cluster_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "rebooting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_cluster_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "resetting-master-credentials" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DBClusterSnapshotMessage?)
    end

    define_kwargs_overload_for_waiter(:wait_until_db_cluster_snapshot_deleted, DescribeDBClusterSnapshotsMessage, DBClusterSnapshotMessage?)

    def wait_until_db_instance_available(input : DescribeDBInstancesMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DBInstanceMessage
      AWS::Waiters.poll(
        waiter_name: "DBInstanceAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : DBInstanceMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_db_instances(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "incompatible-restore" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "incompatible-parameters" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DBInstanceMessage)
    end

    define_kwargs_overload_for_waiter(:wait_until_db_instance_available, DescribeDBInstancesMessage, DBInstanceMessage)

    def wait_until_db_instance_deleted(input : DescribeDBInstancesMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DBInstanceMessage?
      AWS::Waiters.poll(
        waiter_name: "DBInstanceDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : DBInstanceMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_db_instances(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.db_instances)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l == __cmp_r } }) == true))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && (__error_code == "DBInstanceNotFound" || __error_code == "DBInstanceNotFoundFault")))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "creating" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "modifying" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "rebooting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_instances).try(&.map { |__el| __el.try(&.db_instance_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "resetting-master-credentials" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DBInstanceMessage?)
    end

    define_kwargs_overload_for_waiter(:wait_until_db_instance_deleted, DescribeDBInstancesMessage, DBInstanceMessage?)

    def wait_until_db_snapshot_available(input : DescribeDBSnapshotsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DBSnapshotMessage
      AWS::Waiters.poll(
        waiter_name: "DBSnapshotAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : DBSnapshotMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_db_snapshots(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "incompatible-restore" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "incompatible-parameters" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DBSnapshotMessage)
    end

    define_kwargs_overload_for_waiter(:wait_until_db_snapshot_available, DescribeDBSnapshotsMessage, DBSnapshotMessage)

    def wait_until_db_snapshot_deleted(input : DescribeDBSnapshotsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DBSnapshotMessage?
      AWS::Waiters.poll(
        waiter_name: "DBSnapshotDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : DBSnapshotMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_db_snapshots(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.db_snapshots)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l == __cmp_r } }) == true))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && (__error_code == "DBSnapshotNotFound" || __error_code == "DBSnapshotNotFoundFault")))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "creating" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "modifying" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "rebooting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.db_snapshots).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "resetting-master-credentials" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DBSnapshotMessage?)
    end

    define_kwargs_overload_for_waiter(:wait_until_db_snapshot_deleted, DescribeDBSnapshotsMessage, DBSnapshotMessage?)

    def wait_until_tenant_database_available(input : DescribeTenantDatabasesMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : TenantDatabasesMessage
      AWS::Waiters.poll(
        waiter_name: "TenantDatabaseAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : TenantDatabasesMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_tenant_databases(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.tenant_databases).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.tenant_databases).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "deleted" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.tenant_databases).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "incompatible-parameters" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.tenant_databases).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "incompatible-restore" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(TenantDatabasesMessage)
    end

    define_kwargs_overload_for_waiter(:wait_until_tenant_database_available, DescribeTenantDatabasesMessage, TenantDatabasesMessage)

    def wait_until_tenant_database_deleted(input : DescribeTenantDatabasesMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : TenantDatabasesMessage?
      AWS::Waiters.poll(
        waiter_name: "TenantDatabaseDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : TenantDatabasesMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_tenant_databases(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((((__o.try(&.tenant_databases)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l == __cmp_r } }) == true))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && (__error_code == "DBInstanceNotFoundFault" || __error_code == "DBInstanceNotFound")))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(TenantDatabasesMessage?)
    end

    define_kwargs_overload_for_waiter(:wait_until_tenant_database_deleted, DescribeTenantDatabasesMessage, TenantDatabasesMessage?)
    OPERATIONS = {
      {name: :add_db_cluster_to_db_cluster_group, input: AddDBClusterToDBClusterGroupMessage, output: Nil, kind: :request},
      {name: :add_role_to_db_cluster, input: AddRoleToDBClusterMessage, output: Nil, kind: :request},
      {name: :add_role_to_db_instance, input: AddRoleToDBInstanceMessage, output: Nil, kind: :request},
      {name: :add_source_identifier_to_subscription, input: AddSourceIdentifierToSubscriptionMessage, output: AddSourceIdentifierToSubscriptionResponse, kind: :request},
      {name: :add_tags_to_resource, input: AddTagsToResourceMessage, output: Nil, kind: :request},
      {name: :apply_pending_maintenance_action, input: ApplyPendingMaintenanceActionMessage, output: ApplyPendingMaintenanceActionResponse, kind: :request},
      {name: :authorize_db_security_group_ingress, input: AuthorizeDBSecurityGroupIngressMessage, output: AuthorizeDBSecurityGroupIngressResponse, kind: :request},
      {name: :backtrack_db_cluster, input: BacktrackDBClusterMessage, output: DBClusterBacktrack, kind: :request},
      {name: :cancel_db_capacity_reservation, input: CancelDBCapacityReservationRequest, output: CancelDBCapacityReservationResponse, kind: :request},
      {name: :cancel_export_task, input: CancelExportTaskMessage, output: ExportTask, kind: :request},
      {name: :copy_db_cluster_parameter_group, input: CopyDBClusterParameterGroupMessage, output: CopyDBClusterParameterGroupResponse, kind: :request},
      {name: :copy_db_cluster_snapshot, input: CopyDBClusterSnapshotMessage, output: CopyDBClusterSnapshotResponse, kind: :request},
      {name: :copy_db_parameter_group, input: CopyDBParameterGroupMessage, output: CopyDBParameterGroupResponse, kind: :request},
      {name: :copy_db_snapshot, input: CopyDBSnapshotMessage, output: CopyDBSnapshotResponse, kind: :request},
      {name: :copy_option_group, input: CopyOptionGroupMessage, output: CopyOptionGroupResponse, kind: :request},
      {name: :create_blue_green_deployment, input: CreateBlueGreenDeploymentRequest, output: CreateBlueGreenDeploymentResponse, kind: :request},
      {name: :create_branch, input: CreateBranchMessage, output: CreateBranchResponse, kind: :request},
      {name: :create_custom_db_engine_version, input: CreateCustomDBEngineVersionMessage, output: DBEngineVersion, kind: :request},
      {name: :create_data_group, input: CreateDataGroupMessage, output: CreateDataGroupResponse, kind: :request},
      {name: :create_db_capacity_reservation, input: CreateDBCapacityReservationRequest, output: CreateDBCapacityReservationResponse, kind: :request},
      {name: :create_db_cluster, input: CreateDBClusterMessage, output: CreateDBClusterResponse, kind: :request},
      {name: :create_db_cluster_endpoint, input: CreateDBClusterEndpointMessage, output: DBClusterEndpoint, kind: :request},
      {name: :create_db_cluster_group, input: CreateDBClusterGroupMessage, output: CreateDBClusterGroupResponse, kind: :request},
      {name: :create_db_cluster_group_snapshot, input: CreateDBClusterGroupSnapshotMessage, output: CreateDBClusterGroupSnapshotResponse, kind: :request},
      {name: :create_db_cluster_parameter_group, input: CreateDBClusterParameterGroupMessage, output: CreateDBClusterParameterGroupResponse, kind: :request},
      {name: :create_db_cluster_snapshot, input: CreateDBClusterSnapshotMessage, output: CreateDBClusterSnapshotResponse, kind: :request},
      {name: :create_db_instance, input: CreateDBInstanceMessage, output: CreateDBInstanceResponse, kind: :request},
      {name: :create_db_instance_read_replica, input: CreateDBInstanceReadReplicaMessage, output: CreateDBInstanceReadReplicaResponse, kind: :request},
      {name: :create_db_parameter_group, input: CreateDBParameterGroupMessage, output: CreateDBParameterGroupResponse, kind: :request},
      {name: :create_db_proxy, input: CreateDBProxyRequest, output: CreateDBProxyResponse, kind: :request},
      {name: :create_db_proxy_endpoint, input: CreateDBProxyEndpointRequest, output: CreateDBProxyEndpointResponse, kind: :request},
      {name: :create_db_security_group, input: CreateDBSecurityGroupMessage, output: CreateDBSecurityGroupResponse, kind: :request},
      {name: :create_db_shard_group, input: CreateDBShardGroupMessage, output: DBShardGroup, kind: :request},
      {name: :create_db_snapshot, input: CreateDBSnapshotMessage, output: CreateDBSnapshotResponse, kind: :request},
      {name: :create_db_subnet_group, input: CreateDBSubnetGroupMessage, output: CreateDBSubnetGroupResponse, kind: :request},
      {name: :create_event_subscription, input: CreateEventSubscriptionMessage, output: CreateEventSubscriptionResponse, kind: :request},
      {name: :create_global_cluster, input: CreateGlobalClusterMessage, output: CreateGlobalClusterResponse, kind: :request},
      {name: :create_integration, input: CreateIntegrationMessage, output: Integration, kind: :request},
      {name: :create_option_group, input: CreateOptionGroupMessage, output: CreateOptionGroupResponse, kind: :request},
      {name: :create_tenant_database, input: CreateTenantDatabaseMessage, output: CreateTenantDatabaseResponse, kind: :request},
      {name: :delete_blue_green_deployment, input: DeleteBlueGreenDeploymentRequest, output: DeleteBlueGreenDeploymentResponse, kind: :request},
      {name: :delete_branch, input: DeleteBranchMessage, output: DeleteBranchResponse, kind: :request},
      {name: :delete_custom_db_engine_version, input: DeleteCustomDBEngineVersionMessage, output: DBEngineVersion, kind: :request},
      {name: :delete_data_group, input: DeleteDataGroupMessage, output: DeleteDataGroupResponse, kind: :request},
      {name: :delete_db_cluster, input: DeleteDBClusterMessage, output: DeleteDBClusterResponse, kind: :request},
      {name: :delete_db_cluster_automated_backup, input: DeleteDBClusterAutomatedBackupMessage, output: DeleteDBClusterAutomatedBackupResponse, kind: :request},
      {name: :delete_db_cluster_endpoint, input: DeleteDBClusterEndpointMessage, output: DBClusterEndpoint, kind: :request},
      {name: :delete_db_cluster_group, input: DeleteDBClusterGroupMessage, output: DeleteDBClusterGroupResponse, kind: :request},
      {name: :delete_db_cluster_group_automated_backup, input: DeleteDBClusterGroupAutomatedBackupMessage, output: DeleteDBClusterGroupAutomatedBackupResponse, kind: :request},
      {name: :delete_db_cluster_group_snapshot, input: DeleteDBClusterGroupSnapshotMessage, output: DeleteDBClusterGroupSnapshotResponse, kind: :request},
      {name: :delete_db_cluster_parameter_group, input: DeleteDBClusterParameterGroupMessage, output: Nil, kind: :request},
      {name: :delete_db_cluster_snapshot, input: DeleteDBClusterSnapshotMessage, output: DeleteDBClusterSnapshotResponse, kind: :request},
      {name: :delete_db_instance, input: DeleteDBInstanceMessage, output: DeleteDBInstanceResponse, kind: :request},
      {name: :delete_db_instance_automated_backup, input: DeleteDBInstanceAutomatedBackupMessage, output: DeleteDBInstanceAutomatedBackupResponse, kind: :request},
      {name: :delete_db_parameter_group, input: DeleteDBParameterGroupMessage, output: Nil, kind: :request},
      {name: :delete_db_proxy, input: DeleteDBProxyRequest, output: DeleteDBProxyResponse, kind: :request},
      {name: :delete_db_proxy_endpoint, input: DeleteDBProxyEndpointRequest, output: DeleteDBProxyEndpointResponse, kind: :request},
      {name: :delete_db_security_group, input: DeleteDBSecurityGroupMessage, output: Nil, kind: :request},
      {name: :delete_db_shard_group, input: DeleteDBShardGroupMessage, output: DBShardGroup, kind: :request},
      {name: :delete_db_snapshot, input: DeleteDBSnapshotMessage, output: DeleteDBSnapshotResponse, kind: :request},
      {name: :delete_db_subnet_group, input: DeleteDBSubnetGroupMessage, output: Nil, kind: :request},
      {name: :delete_event_subscription, input: DeleteEventSubscriptionMessage, output: DeleteEventSubscriptionResponse, kind: :request},
      {name: :delete_global_cluster, input: DeleteGlobalClusterMessage, output: DeleteGlobalClusterResponse, kind: :request},
      {name: :delete_integration, input: DeleteIntegrationMessage, output: Integration, kind: :request},
      {name: :delete_option_group, input: DeleteOptionGroupMessage, output: Nil, kind: :request},
      {name: :delete_tenant_database, input: DeleteTenantDatabaseMessage, output: DeleteTenantDatabaseResponse, kind: :request},
      {name: :deregister_db_proxy_targets, input: DeregisterDBProxyTargetsRequest, output: DeregisterDBProxyTargetsResponse, kind: :request},
      {name: :describe_account_attributes, input: DescribeAccountAttributesMessage, output: AccountAttributesMessage, kind: :request},
      {name: :describe_blue_green_deployments, input: DescribeBlueGreenDeploymentsRequest, output: DescribeBlueGreenDeploymentsResponse, kind: :request},
      {name: :describe_branches, input: DescribeBranchesMessage, output: DescribeBranchesResponse, kind: :request},
      {name: :describe_certificates, input: DescribeCertificatesMessage, output: CertificateMessage, kind: :request},
      {name: :describe_data_group_restore_windows, input: DescribeDataGroupRestoreWindowsMessage, output: DescribeDataGroupRestoreWindowsResponse, kind: :request},
      {name: :describe_data_groups, input: DescribeDataGroupsMessage, output: DescribeDataGroupsResponse, kind: :request},
      {name: :describe_db_capacity_reservations, input: DescribeDBCapacityReservationsRequest, output: DescribeDBCapacityReservationsResponse, kind: :request},
      {name: :describe_db_cluster_automated_backups, input: DescribeDBClusterAutomatedBackupsMessage, output: DBClusterAutomatedBackupMessage, kind: :request},
      {name: :describe_db_cluster_backtracks, input: DescribeDBClusterBacktracksMessage, output: DBClusterBacktrackMessage, kind: :request},
      {name: :describe_db_cluster_endpoints, input: DescribeDBClusterEndpointsMessage, output: DBClusterEndpointMessage, kind: :request},
      {name: :describe_db_cluster_group_automated_backup_members, input: DescribeDBClusterGroupAutomatedBackupMembersMessage, output: DescribeDBClusterGroupAutomatedBackupMembersResponse, kind: :request},
      {name: :describe_db_cluster_group_automated_backups, input: DescribeDBClusterGroupAutomatedBackupsMessage, output: DescribeDBClusterGroupAutomatedBackupsResponse, kind: :request},
      {name: :describe_db_cluster_groups, input: DescribeDBClusterGroupsMessage, output: DescribeDBClusterGroupsResponse, kind: :request},
      {name: :describe_db_cluster_group_snapshots, input: DescribeDBClusterGroupSnapshotsMessage, output: DescribeDBClusterGroupSnapshotsResponse, kind: :request},
      {name: :describe_db_cluster_parameter_groups, input: DescribeDBClusterParameterGroupsMessage, output: DBClusterParameterGroupsMessage, kind: :request},
      {name: :describe_db_cluster_parameters, input: DescribeDBClusterParametersMessage, output: DBClusterParameterGroupDetails, kind: :request},
      {name: :describe_db_clusters, input: DescribeDBClustersMessage, output: DBClusterMessage, kind: :request},
      {name: :describe_db_cluster_snapshot_attributes, input: DescribeDBClusterSnapshotAttributesMessage, output: DescribeDBClusterSnapshotAttributesResponse, kind: :request},
      {name: :describe_db_cluster_snapshot_data_groups, input: DescribeDBClusterSnapshotDataGroupsMessage, output: DescribeDBClusterSnapshotDataGroupsResponse, kind: :request},
      {name: :describe_db_cluster_snapshots, input: DescribeDBClusterSnapshotsMessage, output: DBClusterSnapshotMessage, kind: :request},
      {name: :describe_db_engine_versions, input: DescribeDBEngineVersionsMessage, output: DBEngineVersionMessage, kind: :request},
      {name: :describe_db_instance_automated_backups, input: DescribeDBInstanceAutomatedBackupsMessage, output: DBInstanceAutomatedBackupMessage, kind: :request},
      {name: :describe_db_instances, input: DescribeDBInstancesMessage, output: DBInstanceMessage, kind: :request},
      {name: :describe_db_log_files, input: DescribeDBLogFilesMessage, output: DescribeDBLogFilesResponse, kind: :request},
      {name: :describe_db_major_engine_versions, input: DescribeDBMajorEngineVersionsRequest, output: DescribeDBMajorEngineVersionsResponse, kind: :request},
      {name: :describe_db_parameter_groups, input: DescribeDBParameterGroupsMessage, output: DBParameterGroupsMessage, kind: :request},
      {name: :describe_db_parameters, input: DescribeDBParametersMessage, output: DBParameterGroupDetails, kind: :request},
      {name: :describe_db_proxies, input: DescribeDBProxiesRequest, output: DescribeDBProxiesResponse, kind: :request},
      {name: :describe_db_proxy_endpoints, input: DescribeDBProxyEndpointsRequest, output: DescribeDBProxyEndpointsResponse, kind: :request},
      {name: :describe_db_proxy_target_groups, input: DescribeDBProxyTargetGroupsRequest, output: DescribeDBProxyTargetGroupsResponse, kind: :request},
      {name: :describe_db_proxy_targets, input: DescribeDBProxyTargetsRequest, output: DescribeDBProxyTargetsResponse, kind: :request},
      {name: :describe_db_recommendations, input: DescribeDBRecommendationsMessage, output: DBRecommendationsMessage, kind: :request},
      {name: :describe_db_security_groups, input: DescribeDBSecurityGroupsMessage, output: DBSecurityGroupMessage, kind: :request},
      {name: :describe_db_shard_groups, input: DescribeDBShardGroupsMessage, output: DescribeDBShardGroupsResponse, kind: :request},
      {name: :describe_db_snapshot_attributes, input: DescribeDBSnapshotAttributesMessage, output: DescribeDBSnapshotAttributesResponse, kind: :request},
      {name: :describe_db_snapshots, input: DescribeDBSnapshotsMessage, output: DBSnapshotMessage, kind: :request},
      {name: :describe_db_snapshot_tenant_databases, input: DescribeDBSnapshotTenantDatabasesMessage, output: DBSnapshotTenantDatabasesMessage, kind: :request},
      {name: :describe_db_subnet_groups, input: DescribeDBSubnetGroupsMessage, output: DBSubnetGroupMessage, kind: :request},
      {name: :describe_engine_default_cluster_parameters, input: DescribeEngineDefaultClusterParametersMessage, output: DescribeEngineDefaultClusterParametersResponse, kind: :request},
      {name: :describe_engine_default_parameters, input: DescribeEngineDefaultParametersMessage, output: DescribeEngineDefaultParametersResponse, kind: :request},
      {name: :describe_event_categories, input: DescribeEventCategoriesMessage, output: EventCategoriesMessage, kind: :request},
      {name: :describe_events, input: DescribeEventsMessage, output: EventsMessage, kind: :request},
      {name: :describe_event_subscriptions, input: DescribeEventSubscriptionsMessage, output: EventSubscriptionsMessage, kind: :request},
      {name: :describe_export_tasks, input: DescribeExportTasksMessage, output: ExportTasksMessage, kind: :request},
      {name: :describe_global_clusters, input: DescribeGlobalClustersMessage, output: GlobalClustersMessage, kind: :request},
      {name: :describe_integrations, input: DescribeIntegrationsMessage, output: DescribeIntegrationsResponse, kind: :request},
      {name: :describe_option_group_options, input: DescribeOptionGroupOptionsMessage, output: OptionGroupOptionsMessage, kind: :request},
      {name: :describe_option_groups, input: DescribeOptionGroupsMessage, output: OptionGroups, kind: :request},
      {name: :describe_orderable_db_instance_options, input: DescribeOrderableDBInstanceOptionsMessage, output: OrderableDBInstanceOptionsMessage, kind: :request},
      {name: :describe_pending_maintenance_actions, input: DescribePendingMaintenanceActionsMessage, output: PendingMaintenanceActionsMessage, kind: :request},
      {name: :describe_reserved_db_instances, input: DescribeReservedDBInstancesMessage, output: ReservedDBInstanceMessage, kind: :request},
      {name: :describe_reserved_db_instances_offerings, input: DescribeReservedDBInstancesOfferingsMessage, output: ReservedDBInstancesOfferingMessage, kind: :request},
      {name: :describe_serverless_v2_platform_versions, input: DescribeServerlessV2PlatformVersionsMessage, output: ServerlessV2PlatformVersionsMessage, kind: :request},
      {name: :describe_source_regions, input: DescribeSourceRegionsMessage, output: SourceRegionMessage, kind: :request},
      {name: :describe_tenant_databases, input: DescribeTenantDatabasesMessage, output: TenantDatabasesMessage, kind: :request},
      {name: :describe_valid_db_instance_modifications, input: DescribeValidDBInstanceModificationsMessage, output: DescribeValidDBInstanceModificationsResponse, kind: :request},
      {name: :disable_http_endpoint, input: DisableHttpEndpointRequest, output: DisableHttpEndpointResponse, kind: :request},
      {name: :download_db_log_file_portion, input: DownloadDBLogFilePortionMessage, output: DownloadDBLogFilePortionDetails, kind: :request},
      {name: :enable_http_endpoint, input: EnableHttpEndpointRequest, output: EnableHttpEndpointResponse, kind: :request},
      {name: :failover_db_cluster, input: FailoverDBClusterMessage, output: FailoverDBClusterResponse, kind: :request},
      {name: :failover_global_cluster, input: FailoverGlobalClusterMessage, output: FailoverGlobalClusterResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceMessage, output: TagListMessage, kind: :request},
      {name: :modify_activity_stream, input: ModifyActivityStreamRequest, output: ModifyActivityStreamResponse, kind: :request},
      {name: :modify_certificates, input: ModifyCertificatesMessage, output: ModifyCertificatesResponse, kind: :request},
      {name: :modify_current_db_cluster_capacity, input: ModifyCurrentDBClusterCapacityMessage, output: DBClusterCapacityInfo, kind: :request},
      {name: :modify_custom_db_engine_version, input: ModifyCustomDBEngineVersionMessage, output: DBEngineVersion, kind: :request},
      {name: :modify_data_group, input: ModifyDataGroupMessage, output: ModifyDataGroupResponse, kind: :request},
      {name: :modify_db_capacity_reservation, input: ModifyDBCapacityReservationRequest, output: ModifyDBCapacityReservationResponse, kind: :request},
      {name: :modify_db_cluster, input: ModifyDBClusterMessage, output: ModifyDBClusterResponse, kind: :request},
      {name: :modify_db_cluster_endpoint, input: ModifyDBClusterEndpointMessage, output: DBClusterEndpoint, kind: :request},
      {name: :modify_db_cluster_group, input: ModifyDBClusterGroupMessage, output: ModifyDBClusterGroupResponse, kind: :request},
      {name: :modify_db_cluster_parameter_group, input: ModifyDBClusterParameterGroupMessage, output: DBClusterParameterGroupNameMessage, kind: :request},
      {name: :modify_db_cluster_snapshot_attribute, input: ModifyDBClusterSnapshotAttributeMessage, output: ModifyDBClusterSnapshotAttributeResponse, kind: :request},
      {name: :modify_db_instance, input: ModifyDBInstanceMessage, output: ModifyDBInstanceResponse, kind: :request},
      {name: :modify_db_parameter_group, input: ModifyDBParameterGroupMessage, output: DBParameterGroupNameMessage, kind: :request},
      {name: :modify_db_proxy, input: ModifyDBProxyRequest, output: ModifyDBProxyResponse, kind: :request},
      {name: :modify_db_proxy_endpoint, input: ModifyDBProxyEndpointRequest, output: ModifyDBProxyEndpointResponse, kind: :request},
      {name: :modify_db_proxy_target_group, input: ModifyDBProxyTargetGroupRequest, output: ModifyDBProxyTargetGroupResponse, kind: :request},
      {name: :modify_db_recommendation, input: ModifyDBRecommendationMessage, output: DBRecommendationMessage, kind: :request},
      {name: :modify_db_shard_group, input: ModifyDBShardGroupMessage, output: DBShardGroup, kind: :request},
      {name: :modify_db_snapshot, input: ModifyDBSnapshotMessage, output: ModifyDBSnapshotResponse, kind: :request},
      {name: :modify_db_snapshot_attribute, input: ModifyDBSnapshotAttributeMessage, output: ModifyDBSnapshotAttributeResponse, kind: :request},
      {name: :modify_db_subnet_group, input: ModifyDBSubnetGroupMessage, output: ModifyDBSubnetGroupResponse, kind: :request},
      {name: :modify_event_subscription, input: ModifyEventSubscriptionMessage, output: ModifyEventSubscriptionResponse, kind: :request},
      {name: :modify_global_cluster, input: ModifyGlobalClusterMessage, output: ModifyGlobalClusterResponse, kind: :request},
      {name: :modify_integration, input: ModifyIntegrationMessage, output: Integration, kind: :request},
      {name: :modify_option_group, input: ModifyOptionGroupMessage, output: ModifyOptionGroupResponse, kind: :request},
      {name: :modify_tenant_database, input: ModifyTenantDatabaseMessage, output: ModifyTenantDatabaseResponse, kind: :request},
      {name: :move_data_group, input: MoveDataGroupMessage, output: MoveDataGroupResponse, kind: :request},
      {name: :promote_read_replica, input: PromoteReadReplicaMessage, output: PromoteReadReplicaResponse, kind: :request},
      {name: :promote_read_replica_db_cluster, input: PromoteReadReplicaDBClusterMessage, output: PromoteReadReplicaDBClusterResponse, kind: :request},
      {name: :purchase_reserved_db_instances_offering, input: PurchaseReservedDBInstancesOfferingMessage, output: PurchaseReservedDBInstancesOfferingResponse, kind: :request},
      {name: :reboot_db_cluster, input: RebootDBClusterMessage, output: RebootDBClusterResponse, kind: :request},
      {name: :reboot_db_instance, input: RebootDBInstanceMessage, output: RebootDBInstanceResponse, kind: :request},
      {name: :reboot_db_shard_group, input: RebootDBShardGroupMessage, output: DBShardGroup, kind: :request},
      {name: :register_db_proxy_targets, input: RegisterDBProxyTargetsRequest, output: RegisterDBProxyTargetsResponse, kind: :request},
      {name: :remove_db_cluster_from_db_cluster_group, input: RemoveDBClusterFromDBClusterGroupMessage, output: Nil, kind: :request},
      {name: :remove_from_global_cluster, input: RemoveFromGlobalClusterMessage, output: RemoveFromGlobalClusterResponse, kind: :request},
      {name: :remove_role_from_db_cluster, input: RemoveRoleFromDBClusterMessage, output: Nil, kind: :request},
      {name: :remove_role_from_db_instance, input: RemoveRoleFromDBInstanceMessage, output: Nil, kind: :request},
      {name: :remove_source_identifier_from_subscription, input: RemoveSourceIdentifierFromSubscriptionMessage, output: RemoveSourceIdentifierFromSubscriptionResponse, kind: :request},
      {name: :remove_tags_from_resource, input: RemoveTagsFromResourceMessage, output: Nil, kind: :request},
      {name: :reset_db_cluster_parameter_group, input: ResetDBClusterParameterGroupMessage, output: DBClusterParameterGroupNameMessage, kind: :request},
      {name: :reset_db_parameter_group, input: ResetDBParameterGroupMessage, output: DBParameterGroupNameMessage, kind: :request},
      {name: :restore_db_cluster_from_s3, input: RestoreDBClusterFromS3Message, output: RestoreDBClusterFromS3Response, kind: :request},
      {name: :restore_db_cluster_from_snapshot, input: RestoreDBClusterFromSnapshotMessage, output: RestoreDBClusterFromSnapshotResponse, kind: :request},
      {name: :restore_db_cluster_group_from_snapshot, input: RestoreDBClusterGroupFromSnapshotMessage, output: RestoreDBClusterGroupFromSnapshotResponse, kind: :request},
      {name: :restore_db_cluster_group_to_point_in_time, input: RestoreDBClusterGroupToPointInTimeMessage, output: RestoreDBClusterGroupToPointInTimeResponse, kind: :request},
      {name: :restore_db_cluster_to_point_in_time, input: RestoreDBClusterToPointInTimeMessage, output: RestoreDBClusterToPointInTimeResponse, kind: :request},
      {name: :restore_db_instance_from_db_snapshot, input: RestoreDBInstanceFromDBSnapshotMessage, output: RestoreDBInstanceFromDBSnapshotResponse, kind: :request},
      {name: :restore_db_instance_from_s3, input: RestoreDBInstanceFromS3Message, output: RestoreDBInstanceFromS3Response, kind: :request},
      {name: :restore_db_instance_to_point_in_time, input: RestoreDBInstanceToPointInTimeMessage, output: RestoreDBInstanceToPointInTimeResponse, kind: :request},
      {name: :resync_integration, input: ResyncIntegrationMessage, output: Integration, kind: :request},
      {name: :revoke_db_security_group_ingress, input: RevokeDBSecurityGroupIngressMessage, output: RevokeDBSecurityGroupIngressResponse, kind: :request},
      {name: :start_activity_stream, input: StartActivityStreamRequest, output: StartActivityStreamResponse, kind: :request},
      {name: :start_db_cluster, input: StartDBClusterMessage, output: StartDBClusterResponse, kind: :request},
      {name: :start_db_instance, input: StartDBInstanceMessage, output: StartDBInstanceResponse, kind: :request},
      {name: :start_db_instance_automated_backups_replication, input: StartDBInstanceAutomatedBackupsReplicationMessage, output: StartDBInstanceAutomatedBackupsReplicationResponse, kind: :request},
      {name: :start_export_task, input: StartExportTaskMessage, output: ExportTask, kind: :request},
      {name: :stop_activity_stream, input: StopActivityStreamRequest, output: StopActivityStreamResponse, kind: :request},
      {name: :stop_db_cluster, input: StopDBClusterMessage, output: StopDBClusterResponse, kind: :request},
      {name: :stop_db_instance, input: StopDBInstanceMessage, output: StopDBInstanceResponse, kind: :request},
      {name: :stop_db_instance_automated_backups_replication, input: StopDBInstanceAutomatedBackupsReplicationMessage, output: StopDBInstanceAutomatedBackupsReplicationResponse, kind: :request},
      {name: :switchover_blue_green_deployment, input: SwitchoverBlueGreenDeploymentRequest, output: SwitchoverBlueGreenDeploymentResponse, kind: :request},
      {name: :switchover_global_cluster, input: SwitchoverGlobalClusterMessage, output: SwitchoverGlobalClusterResponse, kind: :request},
      {name: :switchover_read_replica, input: SwitchoverReadReplicaMessage, output: SwitchoverReadReplicaResponse, kind: :request},
    }
  end
end
