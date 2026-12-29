require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Kafka
  # Details of an Amazon MSK Cluster.
  class AmazonMskCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of an Amazon MSK cluster.
    member msk_cluster_arn : ::String, "mskClusterArn", required: true

    define_shape_methods
  end

  # Details of an Apache Kafka Cluster.
  class ApacheKafkaCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Apache Kafka cluster.
    member apache_kafka_cluster_id : ::String, "apacheKafkaClusterId", required: true

    # **Required.**
    # The bootstrap broker string of the Apache Kafka cluster.
    member bootstrap_broker_string : ::String, "bootstrapBrokerString", required: true

    define_shape_methods
  end

  # A single finding from an assessment, describing a specific issue or
  # observation.
  class AssessmentFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The category of this finding.
    member category : (AWS::Kafka::FindingCategory | ::String), "category", converter: AWS::Kafka::Converters::FindingCategory, required: true

    # **Required.**
    # A deterministic content-based identifier for this finding. Generated
    # from hash(category + resource + check_type). The same resource with
    # the same problem always produces the same findingId across assessment
    # runs.
    member finding_id : ::String, "findingId", required: true

    # **Required.**
    # Human-readable description of what is wrong, why it matters, and what
    # to do.
    member message : ::String, "message", required: true

    # Guidance for resolving this finding. Absent when no specific
    # remediation applies.
    member remediation : AWS::Kafka::FindingRemediation, "remediation"

    # The specific resource affected (e.g., topic name). Absent for
    # cluster-level findings.
    member resource : ::String, "resource"

    # **Required.**
    # The severity of this finding.
    member severity : (AWS::Kafka::FindingSeverity | ::String), "severity", converter: AWS::Kafka::Converters::FindingSeverity, required: true

    define_shape_methods
  end

  # Summary information about an assessment, returned by ListAssessments.
  class AssessmentInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the assessment.
    member assessment_arn : ::String, "assessmentArn"

    # The type of assessment.
    member assessment_type : (AWS::Kafka::AssessmentType | ::String), "assessmentType", converter: AWS::Kafka::Converters::AssessmentType

    # The Amazon Resource Name (ARN) of the cluster that was assessed.
    member cluster_arn : ::String, "clusterArn"

    # The time when the assessment was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The current status of the assessment.
    member status : (AWS::Kafka::AssessmentStatus | ::String), "status", converter: AWS::Kafka::Converters::AssessmentStatus

    # The tags attached to the assessment.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Type-specific parameters for the assessment. All fields are optional.
  class AssessmentParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The target instance type to assess against (for example,
    # express.m7g.large). Optional: when omitted, the assessment reports a
    # recommended instance type as a CAPACITY finding. Supply it to assess
    # readiness for a specific instance type.
    member target_instance_type : ::String, "targetInstanceType"

    define_shape_methods
  end

  # The lifecycle status of an assessment.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::AssessmentStatus, AssessmentStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
    {Deleting, "DELETING", ""},
  )

  # Summary of assessment findings broken down by category and severity.
  class AssessmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Count of findings grouped by category.
    member by_category : ::Hash(::String, ::Int32), "byCategory"

    # Count of findings grouped by severity.
    member by_severity : ::Hash(::String, ::Int32), "bySeverity"

    # True when the assessment detected more findings than it stores.
    # Resolve the reported findings and re-run the assessment to surface the
    # remaining ones.
    member findings_capped : ::Bool, "findingsCapped"

    # True when the assessment detected at least one ERROR-severity finding.
    # ERROR findings block the migration until resolved.
    member has_blocking_findings : ::Bool, "hasBlockingFindings"

    # The total number of findings detected by the assessment, including any
    # findings beyond the stored-findings cap.
    member total_findings : ::Int32, "totalFindings"

    define_shape_methods
  end

  # The type of assessment to perform.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::AssessmentType, AssessmentType,
    {UpdateBrokerType, "UPDATE_BROKER_TYPE", ""},
  )

  # The authorizer logs configuration for this MSK cluster.
  class AuthorizerLogs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Details of the CloudWatch Logs destination for authorizer logs.
    member cloud_watch_logs : AWS::Kafka::CloudWatchLogs, "cloudWatchLogs"

    # Details of the Kinesis Data Firehose delivery stream that is the
    # destination for authorizer logs.
    member firehose : AWS::Kafka::Firehose, "firehose"

    # Details of the Amazon S3 destination for authorizer logs.
    member s3 : AWS::Kafka::S3, "s3"

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter that caused the error.
    member invalid_parameter : ::String, "invalidParameter"

    # The description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returns information about an error.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # Associates sasl scram secrets to cluster.
  class BatchAssociateScramSecretRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster to be updated.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # List of AWS Secrets Manager secret ARNs.
    member secret_arn_list : ::Array(::String), "secretArnList", required: true

    define_shape_methods
  end

  class BatchAssociateScramSecretResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # List of errors when associating secrets to cluster.
    member unprocessed_scram_secrets : ::Array(AWS::Kafka::UnprocessedScramSecret), "unprocessedScramSecrets"

    define_shape_methods
  end

  # Disassociates sasl scram secrets to cluster.
  class BatchDisassociateScramSecretRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster to be updated.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # List of AWS Secrets Manager secret ARNs.
    member secret_arn_list : ::Array(::String), "secretArnList", required: true

    define_shape_methods
  end

  class BatchDisassociateScramSecretResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # List of errors when disassociating secrets to cluster.
    member unprocessed_scram_secrets : ::Array(AWS::Kafka::UnprocessedScramSecret), "unprocessedScramSecrets"

    define_shape_methods
  end

  # The distribution of broker nodes across Availability Zones. This is an
  # optional parameter. If you don't specify it, Amazon MSK gives it the
  # value DEFAULT. You can also explicitly set this parameter to the value
  # DEFAULT. No other values are currently allowed.
  #
  # Amazon MSK distributes the broker nodes evenly across the Availability
  # Zones that correspond to the subnets you provide when you create the
  # cluster.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::BrokerAZDistribution, BrokerAZDistribution,
    {Default, "DEFAULT", ""},
  )

  # Information regarding UpdateBrokerCount.
  class BrokerCountUpdateInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Kafka Broker IDs of brokers being created.
    member created_broker_ids : ::Array(::Float64), "createdBrokerIds", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Kafka Broker IDs of brokers being deleted.
    member deleted_broker_ids : ::Array(::Float64), "deletedBrokerIds", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    define_shape_methods
  end

  # Specifies the EBS volume upgrade information. The broker identifier must
  # be set to the keyword ALL. This means the changes apply to all the
  # brokers in the cluster.
  class BrokerEBSVolumeInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the broker to update.
    member kafka_broker_node_id : ::String, "kafkaBrokerNodeId", required: true

    # EBS volume provisioned throughput information.
    member provisioned_throughput : AWS::Kafka::ProvisionedThroughput, "provisionedThroughput"

    # Size of the EBS volume to update.
    member volume_size_gb : ::Int32, "volumeSizeGB"

    define_shape_methods
  end

  class BrokerLogs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member cloud_watch_logs : AWS::Kafka::CloudWatchLogs, "cloudWatchLogs"

    member firehose : AWS::Kafka::Firehose, "firehose"

    member s3 : AWS::Kafka::S3, "s3"

    define_shape_methods
  end

  # Describes the setup to be used for Apache Kafka broker nodes in the
  # cluster.
  class BrokerNodeGroupInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The distribution of broker nodes across Availability Zones. This is an
    # optional parameter. If you don't specify it, Amazon MSK gives it the
    # value DEFAULT. You can also explicitly set this parameter to the value
    # DEFAULT. No other values are currently allowed.
    #
    # Amazon MSK distributes the broker nodes evenly across the Availability
    # Zones that correspond to the subnets you provide when you create the
    # cluster.
    member broker_az_distribution : (AWS::Kafka::BrokerAZDistribution | ::String), "brokerAZDistribution", converter: AWS::Kafka::Converters::BrokerAZDistribution

    # **Required.**
    # The list of subnets to connect to in the client virtual private cloud
    # (VPC). AWS creates elastic network interfaces inside these subnets.
    # Client applications use elastic network interfaces to produce and
    # consume data. Client subnets can't occupy the Availability Zone with
    # ID use use1-az3.
    member client_subnets : ::Array(::String), "clientSubnets", required: true

    # **Required.**
    # The type of Amazon EC2 instances to use for Apache Kafka brokers. The
    # following instance types are allowed: kafka.m5.large, kafka.m5.xlarge,
    # kafka.m5.2xlarge, kafka.m5.4xlarge, kafka.m5.12xlarge, and
    # kafka.m5.24xlarge.
    member instance_type : ::String, "instanceType", required: true

    # The AWS security groups to associate with the elastic network
    # interfaces in order to specify who can connect to and communicate with
    # the Amazon MSK cluster. If you don't specify a security group, Amazon
    # MSK uses the default security group associated with the VPC.
    member security_groups : ::Array(::String), "securityGroups"

    # Contains information about storage volumes attached to MSK broker
    # nodes.
    member storage_info : AWS::Kafka::StorageInfo, "storageInfo"

    # Information about the broker access configuration.
    member connectivity_info : AWS::Kafka::ConnectivityInfo, "connectivityInfo"

    # The list of zoneIds for the cluster in the virtual private cloud
    # (VPC).
    member zone_ids : ::Array(::String), "zoneIds"

    define_shape_methods
  end

  # BrokerNodeInfo
  class BrokerNodeInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attached elastic network interface of the broker.
    member attached_eni_id : ::String, "attachedENIId"

    # The ID of the broker.
    member broker_id : ::Float64, "brokerId", converter: AWS::JSON::Float64Converter

    # Whether this broker is a Standard broker or an Express broker. While
    # an UpdateBrokerType operation upgrades a cluster in place from
    # Standard brokers to Express brokers, the cluster contains brokers of
    # both types and this field tells them apart.
    member broker_node_type : (AWS::Kafka::BrokerNodeType | ::String), "brokerNodeType", converter: AWS::Kafka::Converters::BrokerNodeType

    # The client subnet to which this broker node belongs.
    member client_subnet : ::String, "clientSubnet"

    # The virtual private cloud (VPC) of the client.
    member client_vpc_ip_address : ::String, "clientVpcIpAddress"

    # Information about the version of software currently deployed on the
    # Apache Kafka brokers in the cluster.
    member current_broker_software_info : AWS::Kafka::BrokerSoftwareInfo, "currentBrokerSoftwareInfo"

    # Endpoints for accessing the broker.
    member endpoints : ::Array(::String), "endpoints"

    define_shape_methods
  end

  # The broker type of an individual broker node. STANDARD: a Standard
  # broker. EXPRESS: an Express broker. A cluster contains brokers of both
  # types while an UpdateBrokerType operation upgrades it in place from
  # Standard brokers to Express brokers.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::BrokerNodeType, BrokerNodeType,
    {Standard, "STANDARD", ""},
    {Express, "EXPRESS", ""},
  )

  # Information about the current software installed on the cluster.
  class BrokerSoftwareInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the configuration used for the
    # cluster. This field isn't visible in this preview release.
    member configuration_arn : ::String, "configurationArn"

    # The revision of the configuration to use. This field isn't visible in
    # this preview release.
    member configuration_revision : ::Int64, "configurationRevision"

    # The version of Apache Kafka.
    member kafka_version : ::String, "kafkaVersion"

    define_shape_methods
  end

  # Information about the topic reassignment of an UpdateBrokerType
  # operation that upgrades a cluster from Standard brokers to Express
  # brokers. Present only on the operation that initiated the upgrade.
  class BrokerTypeUpgradeInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # How topics are reassigned to the Express brokers.
    member topic_reassignment_mode : (AWS::Kafka::TopicReassignmentMode | ::String), "topicReassignmentMode", converter: AWS::Kafka::Converters::TopicReassignmentMode

    # The Amazon Resource Name (ARN) of the topic reassignment operation
    # that Amazon MSK started for this upgrade. Present once that
    # reassignment has started. Under MANUAL you start reassignments
    # yourself, so Amazon MSK starts none.
    member topic_reassignment_operation_arn : ::String, "topicReassignmentOperationArn"

    define_shape_methods
  end

  # Configuration of the AWS Glue Data Catalog and S3 Tables warehouse used
  # by the Apache Iceberg destination.
  class Catalog
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the federated AWS Glue Data Catalog
    # that projects the S3 Tables bucket. If omitted, MSK derives the
    # catalog ARN from warehouseLocation.
    member catalog_arn : ::String, "catalogArn"

    # The Amazon Resource Name (ARN) of the S3 Tables bucket that backs the
    # Apache Iceberg warehouse.
    member warehouse_location : ::String, "warehouseLocation"

    define_shape_methods
  end

  # The type of destination configured for the channel.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::ChannelDestinationType, ChannelDestinationType,
    {Iceberg, "ICEBERG", ""},
    {S3, "S3", ""},
  )

  # Summary information about a channel returned by ListChannels.
  class ChannelInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the channel.
    member channel_arn : ::String, "channelArn", required: true

    # **Required.**
    # The name of the channel.
    member channel_name : ::String, "channelName", required: true

    # **Required.**
    # The current lifecycle state of the channel.
    member status : (AWS::Kafka::ChannelStatus | ::String), "status", converter: AWS::Kafka::Converters::ChannelStatus, required: true

    # **Required.**
    # The time when the channel was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The type of destination configured for the channel.
    member destination_type : (AWS::Kafka::ChannelDestinationType | ::String), "destinationType", converter: AWS::Kafka::Converters::ChannelDestinationType, required: true

    # The Amazon Resource Name (ARN) of the in-flight cluster operation.
    # Returned only while the channel is in CREATING, UPDATING, or DELETING.
    member cluster_operation_arn : ::String, "clusterOperationArn"

    define_shape_methods
  end

  # Configuration for the destinations to which the channel publishes
  # operational logs.
  class ChannelLoggingInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Details of the CloudWatch Logs destination for Channel logs.
    member cloud_watch_logs : AWS::Kafka::CloudWatchLogs, "cloudWatchLogs"

    # Details of the Kinesis Data Firehose delivery stream that is the
    # destination for Channel logs.
    member firehose : AWS::Kafka::Firehose, "firehose"

    # Details of the Amazon S3 destination for Channel logs.
    member s3 : AWS::Kafka::S3, "s3"

    define_shape_methods
  end

  # Additional context for the current channel state, populated when the
  # channel is in FAILED.
  class ChannelStateInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A short, machine-readable code identifying the failure cause.
    member code : ::String, "code"

    # A human-readable message describing the failure.
    member message : ::String, "message"

    define_shape_methods
  end

  # The lifecycle state of a channel.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::ChannelStatus, ChannelStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Suspending, "SUSPENDING", ""},
    {Suspended, "SUSPENDED", ""},
  )

  # Includes all client authentication information.
  class ClientAuthentication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Details for ClientAuthentication using SASL.
    member sasl : AWS::Kafka::Sasl, "sasl"

    # Details for ClientAuthentication using TLS.
    member tls : AWS::Kafka::Tls, "tls"

    # Contains information about unauthenticated traffic to the cluster.
    member unauthenticated : AWS::Kafka::Unauthenticated, "unauthenticated"

    define_shape_methods
  end

  # Client-broker encryption in transit setting.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::ClientBroker, ClientBroker,
    {Tls, "TLS", ""},
    {TlsPlaintext, "TLS_PLAINTEXT", ""},
    {Plaintext, "PLAINTEXT", ""},
  )

  # The client VPC connection object.
  class ClientVpcConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the auth scheme of Vpc Connection.
    member authentication : ::String, "authentication"

    # Creation time of the Vpc Connection.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # State of the Vpc Connection.
    member state : (AWS::Kafka::VpcConnectionState | ::String), "state", converter: AWS::Kafka::Converters::VpcConnectionState

    # **Required.**
    # The ARN that identifies the Vpc Connection.
    member vpc_connection_arn : ::String, "vpcConnectionArn", required: true

    # The Owner of the Vpc Connection.
    member owner : ::String, "owner"

    define_shape_methods
  end

  class CloudWatchLogs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member enabled : ::Bool, "enabled", required: true

    member log_group : ::String, "logGroup"

    define_shape_methods
  end

  # Returns information about a cluster.
  class Cluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that uniquely identifies a cluster
    # operation.
    member active_operation_arn : ::String, "activeOperationArn"

    # Cluster Type.
    member cluster_type : (AWS::Kafka::ClusterType | ::String), "clusterType", converter: AWS::Kafka::Converters::ClusterType

    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The name of the cluster.
    member cluster_name : ::String, "clusterName"

    # The time when the cluster was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The current version of the MSK cluster.
    member current_version : ::String, "currentVersion"

    # The state of the cluster. The possible states are ACTIVE, CREATING,
    # DELETING, FAILED, HEALING, MAINTENANCE, REBOOTING_BROKER, and
    # UPDATING.
    member state : (AWS::Kafka::ClusterState | ::String), "state", converter: AWS::Kafka::Converters::ClusterState

    # State Info for the Amazon MSK cluster.
    member state_info : AWS::Kafka::StateInfo, "stateInfo"

    # Tags attached to the cluster.
    member tags : ::Hash(::String, ::String), "tags"

    # Information about the provisioned cluster.
    member provisioned : AWS::Kafka::Provisioned, "provisioned"

    # Information about the serverless cluster.
    member serverless : AWS::Kafka::Serverless, "serverless"

    define_shape_methods
  end

  struct ClusterConnectivityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter that caused the error.
    member invalid_parameter : ::String, "invalidParameter"

    # The description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returns information about an error.
  class ClusterConnectivityException < ServiceError
    json_error ClusterConnectivityExceptionPayload, message: message, message_key: "message"
  end

  # Returns information about a cluster.
  class ClusterInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Arn of active cluster operation.
    member active_operation_arn : ::String, "activeOperationArn"

    # Information about the broker nodes.
    member broker_node_group_info : AWS::Kafka::BrokerNodeGroupInfo, "brokerNodeGroupInfo"

    # Contains information about intelligent rebalancing for new MSK
    # Provisioned clusters with Express brokers. By default, intelligent
    # rebalancing status is ACTIVE.
    member rebalancing : AWS::Kafka::Rebalancing, "rebalancing"

    # Includes all client authentication information.
    member client_authentication : AWS::Kafka::ClientAuthentication, "clientAuthentication"

    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The name of the cluster.
    member cluster_name : ::String, "clusterName"

    # The time when the cluster was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # Information about the version of software currently deployed on the
    # Apache Kafka brokers in the cluster.
    member current_broker_software_info : AWS::Kafka::BrokerSoftwareInfo, "currentBrokerSoftwareInfo"

    # The current version of the MSK cluster.
    member current_version : ::String, "currentVersion"

    # Includes all encryption-related information.
    member encryption_info : AWS::Kafka::EncryptionInfo, "encryptionInfo"

    # Specifies which metrics are gathered for the MSK cluster. This
    # property has the following possible values: DEFAULT, PER_BROKER,
    # PER_TOPIC_PER_BROKER, and PER_TOPIC_PER_PARTITION. For a list of the
    # metrics associated with each of these levels of monitoring, see
    # [Monitoring](https://docs.aws.amazon.com/msk/latest/developerguide/monitoring.html).
    member enhanced_monitoring : (AWS::Kafka::EnhancedMonitoring | ::String), "enhancedMonitoring", converter: AWS::Kafka::Converters::EnhancedMonitoring

    # Settings for open monitoring using Prometheus.
    member open_monitoring : AWS::Kafka::OpenMonitoring, "openMonitoring"

    member logging_info : AWS::Kafka::LoggingInfo, "loggingInfo"

    # The number of broker nodes in the cluster.
    member number_of_broker_nodes : ::Int32, "numberOfBrokerNodes"

    # The state of the cluster. The possible states are ACTIVE, CREATING,
    # DELETING, FAILED, HEALING, MAINTENANCE, REBOOTING_BROKER, and
    # UPDATING.
    member state : (AWS::Kafka::ClusterState | ::String), "state", converter: AWS::Kafka::Converters::ClusterState

    member state_info : AWS::Kafka::StateInfo, "stateInfo"

    # Tags attached to the cluster.
    member tags : ::Hash(::String, ::String), "tags"

    # The connection string to use to connect to the Apache ZooKeeper
    # cluster.
    member zookeeper_connect_string : ::String, "zookeeperConnectString"

    # The connection string to use to connect to zookeeper cluster on Tls
    # port.
    member zookeeper_connect_string_tls : ::String, "zookeeperConnectStringTls"

    # This controls storage mode for supported storage tiers.
    member storage_mode : (AWS::Kafka::StorageMode | ::String), "storageMode", converter: AWS::Kafka::Converters::StorageMode

    # Determines if there is an action required from the customer.
    member customer_action_status : (AWS::Kafka::CustomerActionStatus | ::String), "customerActionStatus", converter: AWS::Kafka::Converters::CustomerActionStatus

    define_shape_methods
  end

  # Returns information about a cluster operation.
  class ClusterOperationInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Topic reassignment details of the UpdateBrokerType operation that
    # started an upgrade from Standard brokers to Express brokers.
    member broker_type_upgrade_info : AWS::Kafka::BrokerTypeUpgradeInfo, "brokerTypeUpgradeInfo"

    # The ID of the API request that triggered this operation.
    member client_request_id : ::String, "clientRequestId"

    # ARN of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The time that the operation was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the operation finished.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # Describes the error if the operation fails.
    member error_info : AWS::Kafka::ErrorInfo, "errorInfo"

    # ARN of the cluster operation.
    member operation_arn : ::String, "operationArn"

    # State of the cluster operation.
    member operation_state : ::String, "operationState"

    # Steps completed during the operation.
    member operation_steps : ::Array(AWS::Kafka::ClusterOperationStep), "operationSteps"

    # Type of the cluster operation.
    member operation_type : ::String, "operationType"

    # Information about cluster attributes before a cluster is updated.
    member source_cluster_info : AWS::Kafka::MutableClusterInfo, "sourceClusterInfo"

    # Information about cluster attributes after a cluster is updated.
    member target_cluster_info : AWS::Kafka::MutableClusterInfo, "targetClusterInfo"

    # Description of the VPC connection for CreateVpcConnection and
    # DeleteVpcConnection operations.
    member vpc_connection_info : AWS::Kafka::VpcConnectionInfo, "vpcConnectionInfo"

    define_shape_methods
  end

  # Step taken during a cluster operation.
  class ClusterOperationStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the step and its status.
    member step_info : AWS::Kafka::ClusterOperationStepInfo, "stepInfo"

    # The name of the step.
    member step_name : ::String, "stepName"

    define_shape_methods
  end

  # State information about the operation step.
  class ClusterOperationStepInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The steps current status.
    member step_status : ::String, "stepStatus"

    define_shape_methods
  end

  # Returns information about a cluster operation.
  class ClusterOperationV2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ARN of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # Type of the backend cluster.
    member cluster_type : (AWS::Kafka::ClusterType | ::String), "clusterType", converter: AWS::Kafka::Converters::ClusterType

    # The time at which operation was started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the operation finished.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # If cluster operation failed from an error, it describes the error.
    member error_info : AWS::Kafka::ErrorInfo, "errorInfo"

    # ARN of the cluster operation.
    member operation_arn : ::String, "operationArn"

    # State of the cluster operation.
    member operation_state : ::String, "operationState"

    # Type of the cluster operation.
    member operation_type : ::String, "operationType"

    # Properties of a provisioned cluster.
    member provisioned : AWS::Kafka::ClusterOperationV2Provisioned, "provisioned"

    # Properties of a serverless cluster.
    member serverless : AWS::Kafka::ClusterOperationV2Serverless, "serverless"

    define_shape_methods
  end

  # Returns information about a provisioned cluster operation.
  class ClusterOperationV2Provisioned
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Topic reassignment details of the UpdateBrokerType operation that
    # started an upgrade from Standard brokers to Express brokers.
    member broker_type_upgrade_info : AWS::Kafka::BrokerTypeUpgradeInfo, "brokerTypeUpgradeInfo"

    # Steps completed during the operation.
    member operation_steps : ::Array(AWS::Kafka::ClusterOperationStep), "operationSteps"

    # Information about cluster attributes before a cluster is updated.
    member source_cluster_info : AWS::Kafka::MutableClusterInfo, "sourceClusterInfo"

    # Information about cluster attributes after a cluster is updated.
    member target_cluster_info : AWS::Kafka::MutableClusterInfo, "targetClusterInfo"

    # Description of the VPC connection for CreateVpcConnection and
    # DeleteVpcConnection operations.
    member vpc_connection_info : AWS::Kafka::VpcConnectionInfo, "vpcConnectionInfo"

    define_shape_methods
  end

  # Returns information about a serverless cluster operation.
  class ClusterOperationV2Serverless
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the cluster's attributes before any updates are applied. For
    # example, networkType, which can be either IPv4 or DUAL.
    member source_cluster_info : AWS::Kafka::ServerlessConnectivityInfo, "sourceClusterInfo"

    # Describes the cluster's attributes after any updates are applied. For
    # example, networkType, which can be either IPv4 or DUAL.
    member target_cluster_info : AWS::Kafka::ServerlessConnectivityInfo, "targetClusterInfo"

    # Description of the VPC connection for CreateVpcConnection and
    # DeleteVpcConnection operations.
    member vpc_connection_info : AWS::Kafka::VpcConnectionInfoServerless, "vpcConnectionInfo"

    define_shape_methods
  end

  # Returns information about a cluster operation.
  class ClusterOperationV2Summary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ARN of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # Type of the backend cluster.
    member cluster_type : (AWS::Kafka::ClusterType | ::String), "clusterType", converter: AWS::Kafka::Converters::ClusterType

    # The time at which operation was started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the operation finished.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # ARN of the cluster operation.
    member operation_arn : ::String, "operationArn"

    # State of the cluster operation.
    member operation_state : ::String, "operationState"

    # Type of the cluster operation.
    member operation_type : ::String, "operationType"

    define_shape_methods
  end

  # The state of the Apache Kafka cluster.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::ClusterState, ClusterState,
    {Active, "ACTIVE", ""},
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Healing, "HEALING", ""},
    {Maintenance, "MAINTENANCE", ""},
    {RebootingBroker, "REBOOTING_BROKER", ""},
    {Updating, "UPDATING", ""},
  )

  # The type of cluster.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::ClusterType, ClusterType,
    {Provisioned, "PROVISIONED", ""},
    {Serverless, "SERVERLESS", ""},
  )

  # Contains source Apache Kafka versions and compatible target Apache Kafka
  # versions.
  class CompatibleKafkaVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Apache Kafka version.
    member source_version : ::String, "sourceVersion"

    # A list of Apache Kafka versions.
    member target_versions : ::Array(::String), "targetVersions"

    define_shape_methods
  end

  # Represents an MSK Configuration.
  class Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the configuration.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time when the configuration was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The description of the configuration.
    member description : ::String, "description", required: true

    # **Required.**
    # An array of the versions of Apache Kafka with which you can use this
    # MSK configuration. You can use this configuration for an MSK cluster
    # only if the Apache Kafka version specified for the cluster appears in
    # this array.
    member kafka_versions : ::Array(::String), "kafkaVersions", required: true

    # **Required.**
    # Latest revision of the configuration.
    member latest_revision : AWS::Kafka::ConfigurationRevision, "latestRevision", required: true

    # **Required.**
    # The name of the configuration.
    member name : ::String, "name", required: true

    # **Required.**
    # The state of the configuration. The possible states are ACTIVE,
    # DELETING, and DELETE_FAILED.
    member state : (AWS::Kafka::ConfigurationState | ::String), "state", converter: AWS::Kafka::Converters::ConfigurationState, required: true

    define_shape_methods
  end

  # Specifies the configuration to use for the brokers.
  class ConfigurationInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the configuration to use.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The revision of the configuration to use.
    member revision : ::Int64, "revision", required: true

    define_shape_methods
  end

  # Describes a configuration revision.
  class ConfigurationRevision
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time when the configuration revision was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the configuration revision.
    member description : ::String, "description"

    # **Required.**
    # The revision number.
    member revision : ::Int64, "revision", required: true

    define_shape_methods
  end

  # The state of a configuration.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::ConfigurationState, ConfigurationState,
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter that caused the error.
    member invalid_parameter : ::String, "invalidParameter"

    # The description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returns information about an error.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Information about the broker access configuration.
  class ConnectivityInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Public access control for brokers.
    member public_access : AWS::Kafka::PublicAccess, "publicAccess"

    # VPC connectivity access control for brokers.
    member vpc_connectivity : AWS::Kafka::VpcConnectivity, "vpcConnectivity"

    # The network type of the cluster, which is IPv4 or DUAL. The DUAL
    # network type uses both IPv4 and IPv6 addresses for your cluster and
    # its resources.
    #
    # By default, a cluster uses the IPv4 network type.
    member network_type : (AWS::Kafka::NetworkType | ::String), "networkType", converter: AWS::Kafka::Converters::NetworkType

    define_shape_methods
  end

  # The consumer group offset synchronization mode. With LEGACY, offsets are
  # synchronized when producers write to the source cluster. With ENHANCED,
  # consumer offsets are synchronized regardless of producer location.
  # ENHANCED requires a corresponding replicator that replicates data from
  # the target cluster to the source cluster.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::ConsumerGroupOffsetSyncMode, ConsumerGroupOffsetSyncMode,
    {Legacy, "LEGACY", ""},
    {Enhanced, "ENHANCED", ""},
  )

  # Details about consumer group replication.
  class ConsumerGroupReplication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of regular expression patterns indicating the consumer groups
    # that should not be replicated.
    member consumer_groups_to_exclude : ::Array(::String), "consumerGroupsToExclude"

    # **Required.**
    # List of regular expression patterns indicating the consumer groups to
    # copy.
    member consumer_groups_to_replicate : ::Array(::String), "consumerGroupsToReplicate", required: true

    # Enables synchronization of consumer groups to target cluster.
    member detect_and_copy_new_consumer_groups : ::Bool, "detectAndCopyNewConsumerGroups"

    # Enables synchronization of consumer group offsets to target cluster.
    # The translated offsets will be written to topic __consumer_offsets.
    member synchronise_consumer_group_offsets : ::Bool, "synchroniseConsumerGroupOffsets"

    # The consumer group offset synchronization mode. With LEGACY, offsets
    # are synchronized when producers write to the source cluster. With
    # ENHANCED, consumer offsets are synchronized regardless of producer
    # location. ENHANCED requires a corresponding replicator that replicates
    # data from the target cluster to the source cluster.
    member consumer_group_offset_sync_mode : (AWS::Kafka::ConsumerGroupOffsetSyncMode | ::String), "consumerGroupOffsetSyncMode", converter: AWS::Kafka::Converters::ConsumerGroupOffsetSyncMode

    define_shape_methods
  end

  # Details about consumer group replication.
  class ConsumerGroupReplicationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of regular expression patterns indicating the consumer groups
    # that should not be replicated.
    member consumer_groups_to_exclude : ::Array(::String), "consumerGroupsToExclude", required: true

    # **Required.**
    # List of regular expression patterns indicating the consumer groups to
    # copy.
    member consumer_groups_to_replicate : ::Array(::String), "consumerGroupsToReplicate", required: true

    # **Required.**
    # Enables synchronization of consumer groups to target cluster.
    member detect_and_copy_new_consumer_groups : ::Bool, "detectAndCopyNewConsumerGroups", required: true

    # **Required.**
    # Enables synchronization of consumer group offsets to target cluster.
    # The translated offsets will be written to topic __consumer_offsets.
    member synchronise_consumer_group_offsets : ::Bool, "synchroniseConsumerGroupOffsets", required: true

    define_shape_methods
  end

  struct ControllerMovedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter that caused the error.
    member invalid_parameter : ::String, "invalidParameter"

    # The description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returns information about an error.
  class ControllerMovedException < ServiceError
    json_error ControllerMovedExceptionPayload, message: message, message_key: "message"
  end

  # Controller node information.
  class ControllerNodeInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Endpoints for accessing the Controller.
    member endpoints : ::Array(::String), "endpoints"

    define_shape_methods
  end

  # Creates a new assessment for a cluster. Kicks off an asynchronous scan
  # and returns immediately with an assessment ARN and status.
  class CreateAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional type-specific parameters for the assessment.
    member assessment_parameters : AWS::Kafka::AssessmentParameters, "assessmentParameters"

    # **Required.**
    # The type of assessment to perform.
    member assessment_type : (AWS::Kafka::AssessmentType | ::String), "assessmentType", converter: AWS::Kafka::Converters::AssessmentType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster to assess.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # The tags to attach to the assessment.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Returns information about the created assessment.
  class CreateAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the assessment.
    member assessment_arn : ::String, "assessmentArn"

    # The type of assessment.
    member assessment_type : (AWS::Kafka::AssessmentType | ::String), "assessmentType", converter: AWS::Kafka::Converters::AssessmentType

    # The Amazon Resource Name (ARN) of the cluster being assessed.
    member cluster_arn : ::String, "clusterArn"

    # The time when the assessment was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The current status of the assessment.
    member status : (AWS::Kafka::AssessmentStatus | ::String), "status", converter: AWS::Kafka::Converters::AssessmentStatus

    define_shape_methods
  end

  # Creates a Channel that streams records from an Amazon MSK Express
  # cluster topic to Amazon S3 or Apache Iceberg.
  class CreateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel. Must be unique within the cluster.
    member channel_name : ::String, "channelName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # The encryption configuration applied to the channel.
    member encryption_configuration : AWS::Kafka::EncryptionConfiguration, "encryptionConfiguration"

    # The Apache Iceberg destination for the channel. Mutually exclusive
    # with s3DestinationConfiguration.
    member iceberg_destination_configuration : AWS::Kafka::IcebergDestinationConfiguration, "icebergDestinationConfiguration"

    # The Amazon S3 destination for the channel. Mutually exclusive with
    # icebergDestinationConfiguration.
    member s3_destination_configuration : AWS::Kafka::S3DestinationConfiguration, "s3DestinationConfiguration"

    # The tags attached to the channel.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # The list of topic configurations for the channel. Currently exactly
    # one topic must be specified.
    member topic_configuration_list : ::Array(AWS::Kafka::TopicConfiguration), "topicConfigurationList", required: true

    # The destinations to which the channel publishes operational logs.
    member logging_info : AWS::Kafka::ChannelLoggingInfo, "loggingInfo"

    define_shape_methods
  end

  # Returns the channel ARN and the cluster-operation ARN that tracks the
  # asynchronous create.
  class CreateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the channel.
    member channel_arn : ::String, "channelArn", required: true

    # The Amazon Resource Name (ARN) of the cluster operation.
    member cluster_operation_arn : ::String, "clusterOperationArn"

    define_shape_methods
  end

  class CreateClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Information about the broker nodes in the cluster.
    member broker_node_group_info : AWS::Kafka::BrokerNodeGroupInfo, "brokerNodeGroupInfo", required: true

    # Specifies if intelligent rebalancing should be turned on for the new
    # MSK Provisioned cluster with Express brokers. By default, intelligent
    # rebalancing status is ACTIVE for all new clusters.
    member rebalancing : AWS::Kafka::Rebalancing, "rebalancing"

    # Includes all client authentication related information.
    member client_authentication : AWS::Kafka::ClientAuthentication, "clientAuthentication"

    # **Required.**
    # The name of the cluster.
    member cluster_name : ::String, "clusterName", required: true

    # Represents the configuration that you want MSK to use for the brokers
    # in a cluster.
    member configuration_info : AWS::Kafka::ConfigurationInfo, "configurationInfo"

    # Includes all encryption-related information.
    member encryption_info : AWS::Kafka::EncryptionInfo, "encryptionInfo"

    # Specifies the level of monitoring for the MSK cluster. The possible
    # values are DEFAULT, PER_BROKER, PER_TOPIC_PER_BROKER, and
    # PER_TOPIC_PER_PARTITION.
    member enhanced_monitoring : (AWS::Kafka::EnhancedMonitoring | ::String), "enhancedMonitoring", converter: AWS::Kafka::Converters::EnhancedMonitoring

    # The settings for open monitoring.
    member open_monitoring : AWS::Kafka::OpenMonitoringInfo, "openMonitoring"

    # **Required.**
    # The version of Apache Kafka.
    member kafka_version : ::String, "kafkaVersion", required: true

    member logging_info : AWS::Kafka::LoggingInfo, "loggingInfo"

    # **Required.**
    # The number of broker nodes in the cluster.
    member number_of_broker_nodes : ::Int32, "numberOfBrokerNodes", required: true

    # Create tags when creating the cluster.
    member tags : ::Hash(::String, ::String), "tags"

    # This controls storage mode for supported storage tiers.
    member storage_mode : (AWS::Kafka::StorageMode | ::String), "storageMode", converter: AWS::Kafka::Converters::StorageMode

    define_shape_methods
  end

  class CreateClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The name of the MSK cluster.
    member cluster_name : ::String, "clusterName"

    # The state of the cluster. The possible states are ACTIVE, CREATING,
    # DELETING, FAILED, HEALING, MAINTENANCE, REBOOTING_BROKER, and
    # UPDATING.
    member state : (AWS::Kafka::ClusterState | ::String), "state", converter: AWS::Kafka::Converters::ClusterState

    define_shape_methods
  end

  class CreateClusterV2Request
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the cluster.
    member cluster_name : ::String, "clusterName", required: true

    # A map of tags that you want the cluster to have.
    member tags : ::Hash(::String, ::String), "tags"

    # Information about the provisioned cluster.
    member provisioned : AWS::Kafka::ProvisionedRequest, "provisioned"

    # Information about the serverless cluster.
    member serverless : AWS::Kafka::ServerlessRequest, "serverless"

    define_shape_methods
  end

  class CreateClusterV2Response
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The name of the MSK cluster.
    member cluster_name : ::String, "clusterName"

    # The state of the cluster. The possible states are ACTIVE, CREATING,
    # DELETING, FAILED, HEALING, MAINTENANCE, REBOOTING_BROKER, and
    # UPDATING.
    member state : (AWS::Kafka::ClusterState | ::String), "state", converter: AWS::Kafka::Converters::ClusterState

    # The type of the cluster. The possible states are PROVISIONED or
    # SERVERLESS.
    member cluster_type : (AWS::Kafka::ClusterType | ::String), "clusterType", converter: AWS::Kafka::Converters::ClusterType

    define_shape_methods
  end

  class CreateConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The description of the configuration.
    member description : ::String, "description"

    # The versions of Apache Kafka with which you can use this MSK
    # configuration.
    member kafka_versions : ::Array(::String), "kafkaVersions"

    # **Required.**
    # The name of the configuration.
    member name : ::String, "name", required: true

    # **Required.**
    # Contents of the server.properties file. When using the API, you must
    # ensure that the contents of the file are base64 encoded. When using
    # the AWS Management Console, the SDK, or the AWS CLI, the contents of
    # server.properties can be in plaintext.
    member server_properties : ::Bytes, "serverProperties", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  class CreateConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the configuration.
    member arn : ::String, "arn"

    # The time when the configuration was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # Latest revision of the configuration.
    member latest_revision : AWS::Kafka::ConfigurationRevision, "latestRevision"

    # The name of the configuration.
    member name : ::String, "name"

    # The state of the configuration. The possible states are ACTIVE,
    # DELETING, and DELETE_FAILED.
    member state : (AWS::Kafka::ConfigurationState | ::String), "state", converter: AWS::Kafka::Converters::ConfigurationState

    define_shape_methods
  end

  # Creates a replicator using the specified configuration.
  class CreateReplicatorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A summary description of the replicator.
    member description : ::String, "description"

    # **Required.**
    # Kafka Clusters to use in setting up sources / targets for replication.
    member kafka_clusters : ::Array(AWS::Kafka::KafkaCluster), "kafkaClusters", required: true

    # **Required.**
    # A list of replication configurations, where each configuration targets
    # a given source cluster to target cluster replication flow.
    member replication_info_list : ::Array(AWS::Kafka::ReplicationInfo), "replicationInfoList", required: true

    # **Required.**
    # The name of the replicator. Alpha-numeric characters with '-' are
    # allowed.
    member replicator_name : ::String, "replicatorName", required: true

    # **Required.**
    # The ARN of the IAM role used by the replicator to access resources in
    # the customer's account (e.g source and target clusters)
    member service_execution_role_arn : ::String, "serviceExecutionRoleArn", required: true

    # List of tags to attach to created Replicator.
    member tags : ::Hash(::String, ::String), "tags"

    # Configuration for delivering replicator logs to customer destinations.
    member log_delivery : AWS::Kafka::LogDelivery, "logDelivery"

    define_shape_methods
  end

  class CreateReplicatorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the replicator.
    member replicator_arn : ::String, "replicatorArn"

    # Name of the replicator provided by the customer.
    member replicator_name : ::String, "replicatorName"

    # State of the replicator.
    member replicator_state : (AWS::Kafka::ReplicatorState | ::String), "replicatorState", converter: AWS::Kafka::Converters::ReplicatorState

    define_shape_methods
  end

  class CreateTopicRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # The name of the topic to create.
    member topic_name : ::String, "topicName", required: true

    # **Required.**
    # The number of partitions for the topic.
    member partition_count : ::Int32, "partitionCount", required: true

    # **Required.**
    # The replication factor for the topic.
    member replication_factor : ::Int32, "replicationFactor", required: true

    # Topic configurations encoded as a Base64 string.
    member configs : ::String, "configs"

    define_shape_methods
  end

  class CreateTopicResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the topic.
    member topic_arn : ::String, "topicArn"

    # The name of the topic that was created.
    member topic_name : ::String, "topicName"

    # The status of the topic creation.
    member status : (AWS::Kafka::TopicState | ::String), "status", converter: AWS::Kafka::Converters::TopicState

    define_shape_methods
  end

  class CreateVpcConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The cluster Amazon Resource Name (ARN) for the VPC connection.
    member target_cluster_arn : ::String, "targetClusterArn", required: true

    # **Required.**
    # The authentication type of VPC connection.
    member authentication : ::String, "authentication", required: true

    # **Required.**
    # The VPC ID of VPC connection.
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # The list of client subnets.
    member client_subnets : ::Array(::String), "clientSubnets", required: true

    # **Required.**
    # The list of security groups.
    member security_groups : ::Array(::String), "securityGroups", required: true

    # A map of tags for the VPC connection.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateVpcConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The VPC connection ARN.
    member vpc_connection_arn : ::String, "vpcConnectionArn"

    # The State of Vpc Connection.
    member state : (AWS::Kafka::VpcConnectionState | ::String), "state", converter: AWS::Kafka::Converters::VpcConnectionState

    # The authentication type of VPC connection.
    member authentication : ::String, "authentication"

    # The VPC ID of the VPC connection.
    member vpc_id : ::String, "vpcId"

    # The list of client subnets.
    member client_subnets : ::Array(::String), "clientSubnets"

    # The list of security groups.
    member security_groups : ::Array(::String), "securityGroups"

    # The creation time of VPC connection.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # A map of tags for the VPC connection.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A type of an action required from the customer.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::CustomerActionStatus, CustomerActionStatus,
    {CriticalActionRequired, "CRITICAL_ACTION_REQUIRED", ""},
    {ActionRecommended, "ACTION_RECOMMENDED", ""},
    {None, "NONE", ""},
  )

  # Configuration of the Amazon S3 bucket where records that fail to deliver
  # are stored.
  class DeadLetterQueueS3
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the dead-letter Amazon S3 bucket.
    member bucket_arn : ::String, "bucketArn", required: true

    # An optional prefix prepended to every dead-letter Amazon S3 object
    # key.
    member error_output_prefix : ::String, "errorOutputPrefix"

    # Optional 12-digit AWS account ID expected to own the dead-letter
    # Amazon S3 bucket.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    define_shape_methods
  end

  class DeleteAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the assessment to delete.
    member assessment_arn : ::String, "AssessmentArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AssessmentArn"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    define_shape_methods
  end

  # Returns the result of deleting an assessment.
  class DeleteAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the assessment being deleted.
    member assessment_arn : ::String, "assessmentArn"

    # The current status of the assessment. Will be DELETING.
    member status : (AWS::Kafka::AssessmentStatus | ::String), "status", converter: AWS::Kafka::Converters::AssessmentStatus

    define_shape_methods
  end

  class DeleteChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    define_shape_methods
  end

  # Returns the channel ARN and the cluster-operation ARN that tracks the
  # asynchronous delete.
  class DeleteChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the channel.
    member channel_arn : ::String, "channelArn", required: true

    # The Amazon Resource Name (ARN) of the cluster operation.
    member cluster_operation_arn : ::String, "clusterOperationArn"

    define_shape_methods
  end

  class DeleteClusterPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    define_shape_methods
  end

  class DeleteClusterPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # The current version of the MSK cluster.
    member current_version : ::String, "CurrentVersion", ignore_serialize: true, http: {location: :query, wire: "currentVersion"}

    define_shape_methods
  end

  class DeleteClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The state of the cluster. The possible states are ACTIVE, CREATING,
    # DELETING, FAILED, HEALING, MAINTENANCE, REBOOTING_BROKER, and
    # UPDATING.
    member state : (AWS::Kafka::ClusterState | ::String), "state", converter: AWS::Kafka::Converters::ClusterState

    define_shape_methods
  end

  class DeleteConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an MSK
    # configuration.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class DeleteConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that uniquely identifies an MSK
    # configuration.
    member arn : ::String, "arn"

    # The state of the configuration. The possible states are ACTIVE,
    # DELETING, and DELETE_FAILED.
    member state : (AWS::Kafka::ConfigurationState | ::String), "state", converter: AWS::Kafka::Converters::ConfigurationState

    define_shape_methods
  end

  class DeleteReplicatorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The current version of the replicator.
    member current_version : ::String, "CurrentVersion", ignore_serialize: true, http: {location: :query, wire: "currentVersion"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the replicator to be deleted.
    member replicator_arn : ::String, "ReplicatorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ReplicatorArn"}

    define_shape_methods
  end

  class DeleteReplicatorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the replicator.
    member replicator_arn : ::String, "replicatorArn"

    # The state of the replicator.
    member replicator_state : (AWS::Kafka::ReplicatorState | ::String), "replicatorState", converter: AWS::Kafka::Converters::ReplicatorState

    define_shape_methods
  end

  class DeleteTopicRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # The name of the topic to delete.
    member topic_name : ::String, "TopicName", ignore_serialize: true, required: true, http: {location: :label, wire: "TopicName"}

    define_shape_methods
  end

  class DeleteTopicResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the topic.
    member topic_arn : ::String, "topicArn"

    # The name of the topic that was deleted.
    member topic_name : ::String, "topicName"

    # The status of the topic deletion.
    member status : (AWS::Kafka::TopicState | ::String), "status", converter: AWS::Kafka::Converters::TopicState

    define_shape_methods
  end

  class DeleteVpcConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an MSK VPC
    # connection.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class DeleteVpcConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that uniquely identifies an MSK VPC
    # connection.
    member vpc_connection_arn : ::String, "vpcConnectionArn"

    # The state of the VPC connection.
    member state : (AWS::Kafka::VpcConnectionState | ::String), "state", converter: AWS::Kafka::Converters::VpcConnectionState

    define_shape_methods
  end

  class DescribeAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the assessment.
    member assessment_arn : ::String, "AssessmentArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AssessmentArn"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    define_shape_methods
  end

  # Returns the status and summary of an assessment.
  class DescribeAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the assessment.
    member assessment_arn : ::String, "assessmentArn"

    # The parameters that were provided when creating the assessment.
    member assessment_parameters : AWS::Kafka::AssessmentParameters, "assessmentParameters"

    # The type of assessment.
    member assessment_type : (AWS::Kafka::AssessmentType | ::String), "assessmentType", converter: AWS::Kafka::Converters::AssessmentType

    # The Amazon Resource Name (ARN) of the cluster that was assessed.
    member cluster_arn : ::String, "clusterArn"

    # The time when the assessment completed. Present only when status is
    # COMPLETE or FAILED.
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::DateTimeStringConverter

    # The time when the assessment was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The current status of the assessment.
    member status : (AWS::Kafka::AssessmentStatus | ::String), "status", converter: AWS::Kafka::Converters::AssessmentStatus

    # Additional information about the current status. Present when status
    # is FAILED.
    member status_message : ::String, "statusMessage"

    # Summary of findings by category and severity. Present only when status
    # is COMPLETE.
    member summary : AWS::Kafka::AssessmentSummary, "summary"

    # The tags attached to the assessment.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class DescribeChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    define_shape_methods
  end

  # Contains the current configuration and state of a channel.
  class DescribeChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the channel.
    member channel_arn : ::String, "channelArn", required: true

    # **Required.**
    # The name of the channel.
    member channel_name : ::String, "channelName", required: true

    # The encryption configuration applied to the channel.
    member encryption_configuration : AWS::Kafka::EncryptionConfiguration, "encryptionConfiguration"

    # The Apache Iceberg destination for the channel, if configured.
    member iceberg_destination_configuration : AWS::Kafka::IcebergDestinationConfiguration, "icebergDestinationConfiguration"

    # The Amazon S3 destination for the channel, if configured.
    member s3_destination_configuration : AWS::Kafka::S3DestinationConfiguration, "s3DestinationConfiguration"

    # **Required.**
    # The current lifecycle state of the channel.
    member status : (AWS::Kafka::ChannelStatus | ::String), "status", converter: AWS::Kafka::Converters::ChannelStatus, required: true

    # **Required.**
    # The type of destination configured for the channel.
    member destination_type : (AWS::Kafka::ChannelDestinationType | ::String), "destinationType", converter: AWS::Kafka::Converters::ChannelDestinationType, required: true

    # **Required.**
    # The time when the channel was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The list of topic configurations for the channel.
    member topic_configuration_list : ::Array(AWS::Kafka::TopicConfiguration), "topicConfigurationList", required: true

    # The destinations to which the channel publishes operational logs.
    member logging_info : AWS::Kafka::ChannelLoggingInfo, "loggingInfo"

    # Additional context for the current channel state, populated when the
    # channel is in FAILED.
    member state_info : AWS::Kafka::ChannelStateInfo, "stateInfo"

    # The Amazon Resource Name (ARN) of the in-flight cluster operation.
    # Returned only while the channel is in CREATING, UPDATING, or DELETING.
    member cluster_operation_arn : ::String, "clusterOperationArn"

    # The tags attached to the channel.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class DescribeClusterOperationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the MSK
    # cluster operation.
    member cluster_operation_arn : ::String, "ClusterOperationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterOperationArn"}

    define_shape_methods
  end

  class DescribeClusterOperationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Cluster operation information
    member cluster_operation_info : AWS::Kafka::ClusterOperationInfo, "clusterOperationInfo"

    define_shape_methods
  end

  class DescribeClusterOperationV2Request
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the cluster operation to describe.
    member cluster_operation_arn : ::String, "ClusterOperationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterOperationArn"}

    define_shape_methods
  end

  class DescribeClusterOperationV2Response
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Cluster operation information
    member cluster_operation_info : AWS::Kafka::ClusterOperationV2, "clusterOperationInfo"

    define_shape_methods
  end

  class DescribeClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    define_shape_methods
  end

  class DescribeClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cluster information.
    member cluster_info : AWS::Kafka::ClusterInfo, "clusterInfo"

    define_shape_methods
  end

  class DescribeClusterV2Request
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    define_shape_methods
  end

  class DescribeClusterV2Response
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cluster information.
    member cluster_info : AWS::Kafka::Cluster, "clusterInfo"

    define_shape_methods
  end

  class DescribeConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an MSK
    # configuration and all of its revisions.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class DescribeConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the configuration.
    member arn : ::String, "arn"

    # The time when the configuration was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The description of the configuration.
    member description : ::String, "description"

    # The versions of Apache Kafka with which you can use this MSK
    # configuration.
    member kafka_versions : ::Array(::String), "kafkaVersions"

    # Latest revision of the configuration.
    member latest_revision : AWS::Kafka::ConfigurationRevision, "latestRevision"

    # The name of the configuration.
    member name : ::String, "name"

    # The state of the configuration. The possible states are ACTIVE,
    # DELETING, and DELETE_FAILED.
    member state : (AWS::Kafka::ConfigurationState | ::String), "state", converter: AWS::Kafka::Converters::ConfigurationState

    define_shape_methods
  end

  class DescribeConfigurationRevisionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an MSK
    # configuration and all of its revisions.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # **Required.**
    # A string that uniquely identifies a revision of an MSK configuration.
    member revision : ::Int64, "Revision", ignore_serialize: true, required: true, http: {location: :label, wire: "Revision"}

    define_shape_methods
  end

  class DescribeConfigurationRevisionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the configuration.
    member arn : ::String, "arn"

    # The time when the configuration was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The description of the configuration.
    member description : ::String, "description"

    # The revision number.
    member revision : ::Int64, "revision"

    # Contents of the server.properties file. When using the API, you must
    # ensure that the contents of the file are base64 encoded. When using
    # the AWS Management Console, the SDK, or the AWS CLI, the contents of
    # server.properties can be in plaintext.
    member server_properties : ::Bytes, "serverProperties", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  class DescribeReplicatorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the replicator to be described.
    member replicator_arn : ::String, "ReplicatorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ReplicatorArn"}

    define_shape_methods
  end

  class DescribeReplicatorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when the replicator was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The current version number of the replicator.
    member current_version : ::String, "currentVersion"

    # Whether this resource is a replicator reference.
    member is_replicator_reference : ::Bool, "isReplicatorReference"

    # Kafka Clusters used in setting up sources / targets for replication.
    member kafka_clusters : ::Array(AWS::Kafka::KafkaClusterDescription), "kafkaClusters"

    # A list of replication configurations, where each configuration targets
    # a given source cluster to target cluster replication flow.
    member replication_info_list : ::Array(AWS::Kafka::ReplicationInfoDescription), "replicationInfoList"

    # The Amazon Resource Name (ARN) of the replicator.
    member replicator_arn : ::String, "replicatorArn"

    # The description of the replicator.
    member replicator_description : ::String, "replicatorDescription"

    # The name of the replicator.
    member replicator_name : ::String, "replicatorName"

    # The Amazon Resource Name (ARN) of the replicator resource in the
    # region where the replicator was created.
    member replicator_resource_arn : ::String, "replicatorResourceArn"

    # State of the replicator.
    member replicator_state : (AWS::Kafka::ReplicatorState | ::String), "replicatorState", converter: AWS::Kafka::Converters::ReplicatorState

    # The Amazon Resource Name (ARN) of the IAM role used by the replicator
    # to access resources in the customer's account (e.g source and target
    # clusters)
    member service_execution_role_arn : ::String, "serviceExecutionRoleArn"

    # Details about the state of the replicator.
    member state_info : AWS::Kafka::ReplicationStateInfo, "stateInfo"

    # List of tags attached to the Replicator.
    member tags : ::Hash(::String, ::String), "tags"

    # Configuration for log delivery.
    member log_delivery : AWS::Kafka::LogDelivery, "logDelivery"

    define_shape_methods
  end

  class DescribeTopicPartitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # The Kafka topic name that uniquely identifies the topic.
    member topic_name : ::String, "TopicName", ignore_serialize: true, required: true, http: {location: :label, wire: "TopicName"}

    # The maximum number of results to return in the response. If there are
    # more results, the response includes a NextToken parameter.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The paginated results marker. When the result of the operation is
    # truncated, the call returns NextToken in the response. To get the next
    # batch, provide this token in your next request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class DescribeTopicPartitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of partition information for the topic.
    member partitions : ::Array(AWS::Kafka::TopicPartitionInfo), "partitions"

    # The paginated results marker. When the result of a
    # DescribeTopicPartitions operation is truncated, the call returns
    # NextToken in the response. To get another batch of configurations,
    # provide this token in your next request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeTopicReassignmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the topic reassignment operation.
    member topic_reassignment_operation_arn : ::String, "TopicReassignmentOperationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TopicReassignmentOperationArn"}

    define_shape_methods
  end

  # Returns the status and progress of a topic reassignment operation.
  class DescribeTopicReassignmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # Number of topics fully migrated to the target broker type.
    member completed_topics : ::Int32, "completedTopics"

    # When the operation was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # Error details. Present only when status is FAILED.
    member error_info : AWS::Kafka::ErrorInfo, "errorInfo"

    # Last time the status or progress counters were updated.
    member last_update_time : ::Time, "lastUpdateTime", converter: AWS::JSON::DateTimeStringConverter

    # Number of partitions confirmed on the target broker type.
    member migrated_partitions : ::Int32, "migratedPartitions"

    # The current status of the reassignment operation.
    member status : (AWS::Kafka::TopicReassignmentStatus | ::String), "status", converter: AWS::Kafka::Converters::TopicReassignmentStatus

    # The target broker instance type for this reassignment.
    member target_instance_type : ::String, "targetInstanceType"

    # The Amazon Resource Name (ARN) of the topic reassignment operation.
    member topic_reassignment_operation_arn : ::String, "topicReassignmentOperationArn"

    # The original exclude patterns provided in the request.
    member topics_to_exclude : ::Array(::String), "topicsToExclude"

    # The original include patterns provided in the request.
    member topics_to_include : ::Array(::String), "topicsToInclude"

    # Total number of partitions across all matched topics.
    member total_partitions : ::Int32, "totalPartitions"

    # Total number of topics matching the selector at resolution time.
    member total_topics : ::Int32, "totalTopics"

    define_shape_methods
  end

  class DescribeTopicRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # The Kafka topic name that uniquely identifies the topic.
    member topic_name : ::String, "TopicName", ignore_serialize: true, required: true, http: {location: :label, wire: "TopicName"}

    define_shape_methods
  end

  class DescribeTopicResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the topic.
    member topic_arn : ::String, "topicArn"

    # The Kafka topic name of the topic.
    member topic_name : ::String, "topicName"

    # The replication factor of the topic.
    member replication_factor : ::Int32, "replicationFactor"

    # The partition count of the topic.
    member partition_count : ::Int32, "partitionCount"

    # Topic configurations encoded as a Base64 string.
    member configs : ::String, "configs"

    # The status of the topic.
    member status : (AWS::Kafka::TopicState | ::String), "status", converter: AWS::Kafka::Converters::TopicState

    # The broker IDs hosting replicas of this topic's partitions.
    member replica_ids : ::Array(::Int32), "replicaIds"

    define_shape_methods
  end

  class DescribeVpcConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies a MSK VPC
    # connection.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class DescribeVpcConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that uniquely identifies a MSK VPC
    # connection.
    member vpc_connection_arn : ::String, "vpcConnectionArn"

    # The Amazon Resource Name (ARN) that uniquely identifies an MSK
    # cluster.
    member target_cluster_arn : ::String, "targetClusterArn"

    # The state of VPC connection.
    member state : (AWS::Kafka::VpcConnectionState | ::String), "state", converter: AWS::Kafka::Converters::VpcConnectionState

    # The authentication type of VPC connection.
    member authentication : ::String, "authentication"

    # The VPC Id for the VPC connection.
    member vpc_id : ::String, "vpcId"

    # The list of subnets for the VPC connection.
    member subnets : ::Array(::String), "subnets"

    # The list of security groups for the VPC connection.
    member security_groups : ::Array(::String), "securityGroups"

    # The creation time of the VPC connection.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # A map of tags for the VPC connection.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Configuration of an Apache Iceberg destination table.
  class DestinationTable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the destination namespace (database) in the AWS Glue Data
    # Catalog.
    member destination_database_name : ::String, "destinationDatabaseName"

    # The name of the destination Apache Iceberg table.
    member destination_table_name : ::String, "destinationTableName"

    # The partition specification for the destination table.
    member partition_spec : AWS::Kafka::PartitionSpec, "partitionSpec"

    define_shape_methods
  end

  # Contains information about the EBS storage volumes attached to Apache
  # Kafka broker nodes.
  class EBSStorageInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # EBS volume provisioned throughput information.
    member provisioned_throughput : AWS::Kafka::ProvisionedThroughput, "provisionedThroughput"

    # The size in GiB of the EBS volume for the data drive on each broker
    # node.
    member volume_size : ::Int32, "volumeSize"

    define_shape_methods
  end

  # The data-volume encryption details.
  class EncryptionAtRest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the AWS KMS key for encrypting data at rest. If you don't
    # specify a KMS key, MSK creates one for you and uses it.
    member data_volume_kms_key_id : ::String, "dataVolumeKMSKeyId", required: true

    define_shape_methods
  end

  # The AWS KMS encryption configuration applied to data at rest.
  class EncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS KMS key used to encrypt the
    # data.
    member kms_key_arn : ::String, "kmsKeyArn", required: true

    define_shape_methods
  end

  # The settings for encrypting data in transit.
  class EncryptionInTransit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates the encryption setting for data in transit between clients
    # and brokers. The following are the possible values.
    #
    # TLS means that client-broker communication is enabled with TLS only.
    #
    # TLS_PLAINTEXT means that client-broker communication is enabled for
    # both TLS-encrypted, as well as plaintext data.
    #
    # PLAINTEXT means that client-broker communication is enabled in
    # plaintext only.
    #
    # The default value is TLS_PLAINTEXT.
    member client_broker : (AWS::Kafka::ClientBroker | ::String), "clientBroker", converter: AWS::Kafka::Converters::ClientBroker

    # When set to true, it indicates that data communication among the
    # broker nodes of the cluster is encrypted. When set to false, the
    # communication happens in plaintext.
    #
    # The default value is true.
    member in_cluster : ::Bool, "inCluster"

    define_shape_methods
  end

  # Includes encryption-related information, such as the AWS KMS key used
  # for encrypting data at rest and whether you want MSK to encrypt your
  # data in transit.
  class EncryptionInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The data-volume encryption details.
    member encryption_at_rest : AWS::Kafka::EncryptionAtRest, "encryptionAtRest"

    # The details for encryption in transit.
    member encryption_in_transit : AWS::Kafka::EncryptionInTransit, "encryptionInTransit"

    define_shape_methods
  end

  # Specifies which metrics are gathered for the MSK cluster. This property
  # has the following possible values: DEFAULT, PER_BROKER,
  # PER_TOPIC_PER_BROKER, and PER_TOPIC_PER_PARTITION. For a list of the
  # metrics associated with each of these levels of monitoring, see
  # [Monitoring](https://docs.aws.amazon.com/msk/latest/developerguide/monitoring.html).
  ::AWS::Core.define_aws_enum(::AWS::Kafka::EnhancedMonitoring, EnhancedMonitoring,
    {Default, "DEFAULT", ""},
    {PerBroker, "PER_BROKER", ""},
    {PerTopicPerBroker, "PER_TOPIC_PER_BROKER", ""},
    {PerTopicPerPartition, "PER_TOPIC_PER_PARTITION", ""},
  )

  # Returns information about an error state of the cluster.
  class ErrorInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A number describing the error programmatically.
    member error_code : ::String, "errorCode"

    # An optional field to provide more details about the error.
    member error_string : ::String, "errorString"

    define_shape_methods
  end

  # The category of an assessment finding.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::FindingCategory, FindingCategory,
    {Infrastructure, "INFRASTRUCTURE", ""},
    {BrokerConfiguration, "BROKER_CONFIGURATION", ""},
    {TopicConfiguration, "TOPIC_CONFIGURATION", ""},
    {Capacity, "CAPACITY", ""},
    {Health, "HEALTH", ""},
  )

  # Guidance for resolving a finding.
  class FindingRemediation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The recommended action to resolve this finding.
    member action : ::String, "action"

    # A link to documentation with more detail about this finding and how to
    # resolve it.
    member documentation_url : ::String, "documentationUrl"

    define_shape_methods
  end

  # The severity level of an assessment finding.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::FindingSeverity, FindingSeverity,
    {Error, "ERROR", ""},
    {Warning, "WARNING", ""},
    {Info, "INFO", ""},
  )

  class Firehose
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member delivery_stream : ::String, "deliveryStream"

    # **Required.**
    member enabled : ::Bool, "enabled", required: true

    define_shape_methods
  end

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter that caused the error.
    member invalid_parameter : ::String, "invalidParameter"

    # The description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returns information about an error.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "message"
  end

  class GetBootstrapBrokersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    define_shape_methods
  end

  class GetBootstrapBrokersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string containing one or more hostname:port pairs.
    member bootstrap_broker_string : ::String, "bootstrapBrokerString"

    # A string containing one or more DNS names (or IP) and TLS port pairs.
    member bootstrap_broker_string_tls : ::String, "bootstrapBrokerStringTls"

    # A string containing one or more DNS names (or IP) and Sasl Scram port
    # pairs.
    member bootstrap_broker_string_sasl_scram : ::String, "bootstrapBrokerStringSaslScram"

    # A string that contains one or more DNS names (or IP addresses) and
    # SASL IAM port pairs.
    member bootstrap_broker_string_sasl_iam : ::String, "bootstrapBrokerStringSaslIam"

    # A string containing one or more DNS names (or IP) and TLS port pairs.
    member bootstrap_broker_string_public_tls : ::String, "bootstrapBrokerStringPublicTls"

    # A string containing one or more DNS names (or IP) and Sasl Scram port
    # pairs.
    member bootstrap_broker_string_public_sasl_scram : ::String, "bootstrapBrokerStringPublicSaslScram"

    # A string that contains one or more DNS names (or IP addresses) and
    # SASL IAM port pairs.
    member bootstrap_broker_string_public_sasl_iam : ::String, "bootstrapBrokerStringPublicSaslIam"

    # A string containing one or more DNS names (or IP) and TLS port pairs
    # for VPC connectivity.
    member bootstrap_broker_string_vpc_connectivity_tls : ::String, "bootstrapBrokerStringVpcConnectivityTls"

    # A string containing one or more DNS names (or IP) and SASL/SCRAM port
    # pairs for VPC connectivity.
    member bootstrap_broker_string_vpc_connectivity_sasl_scram : ::String, "bootstrapBrokerStringVpcConnectivitySaslScram"

    # A string containing one or more DNS names (or IP) and SASL/IAM port
    # pairs for VPC connectivity.
    member bootstrap_broker_string_vpc_connectivity_sasl_iam : ::String, "bootstrapBrokerStringVpcConnectivitySaslIam"

    # A string that contains one or more DNS names (or IP) and port pairs
    # for IPv6 connectivity.
    member bootstrap_broker_string_ipv6 : ::String, "bootstrapBrokerStringIpv6"

    # A string that contains one or more DNS names (or IP) and TLS port
    # pairs for IPv6 connectivity.
    member bootstrap_broker_string_tls_ipv6 : ::String, "bootstrapBrokerStringTlsIpv6"

    # A string that contains one or more DNS names (or IP) and SASL SCRAM
    # port pairs for IPv6 connectivity.
    member bootstrap_broker_string_sasl_scram_ipv6 : ::String, "bootstrapBrokerStringSaslScramIpv6"

    # A string that contains one or more DNS names (or IP) and SASL IAM port
    # pairs for IPv6 connectivity.
    member bootstrap_broker_string_sasl_iam_ipv6 : ::String, "bootstrapBrokerStringSaslIamIpv6"

    define_shape_methods
  end

  class GetClusterPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    define_shape_methods
  end

  class GetClusterPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version of cluster policy.
    member current_version : ::String, "currentVersion"

    # The cluster policy.
    member policy : ::String, "policy"

    define_shape_methods
  end

  class GetCompatibleKafkaVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the cluster check.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, http: {location: :query, wire: "clusterArn"}

    define_shape_methods
  end

  class GetCompatibleKafkaVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of CompatibleKafkaVersion objects.
    member compatible_kafka_versions : ::Array(AWS::Kafka::CompatibleKafkaVersion), "compatibleKafkaVersions"

    define_shape_methods
  end

  struct GroupSubscribedToTopicExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter that caused the error.
    member invalid_parameter : ::String, "invalidParameter"

    # The description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returns information about an error.
  class GroupSubscribedToTopicException < ServiceError
    json_error GroupSubscribedToTopicExceptionPayload, message: message, message_key: "message"
  end

  # Details for IAM access control.
  class Iam
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether IAM access control is enabled.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  # Compression codec for Iceberg table data files. Defaults to ZSTD.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::IcebergCompressionType, IcebergCompressionType,
    {Zstd, "ZSTD", ""},
    {Snappy, "SNAPPY", ""},
  )

  # Configuration of an Apache Iceberg destination for a channel.
  class IcebergDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether the destination is append-only. Must be true; updates and
    # deletes are not supported.
    member append_only : ::Bool, "appendOnly", required: true

    # The AWS Glue Data Catalog and S3 Tables warehouse used by the
    # destination.
    member catalog : AWS::Kafka::Catalog, "catalog"

    # The maximum time, in seconds, that records buffer in MSK before being
    # flushed to the destination. Allowed range: 300 to 900. Default: 600.
    member data_freshness_in_seconds : ::Int32, "dataFreshnessInSeconds"

    # **Required.**
    # The Amazon S3 bucket and prefix where MSK writes records that fail to
    # deliver.
    member dead_letter_queue_s3 : AWS::Kafka::DeadLetterQueueS3, "deadLetterQueueS3", required: true

    # **Required.**
    # The destination Iceberg tables. Currently exactly one table must be
    # specified.
    member destination_table_list : ::Array(AWS::Kafka::DestinationTable), "destinationTableList", required: true

    # **Required.**
    # Configuration controlling whether the destination table's schema is
    # evolved to match incoming records.
    member schema_evolution : AWS::Kafka::SchemaEvolution, "schemaEvolution", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that MSK assumes to
    # access the destination table, the AWS Glue Data Catalog, and the
    # dead-letter Amazon S3 bucket.
    member service_execution_role_arn : ::String, "serviceExecutionRoleArn", required: true

    # **Required.**
    # Configuration controlling whether MSK creates the destination table if
    # it does not already exist.
    member table_creation : AWS::Kafka::TableCreation, "tableCreation", required: true

    # The compression codec for Iceberg table data files. Defaults to ZSTD.
    member compression_type : (AWS::Kafka::IcebergCompressionType | ::String), "compressionType", converter: AWS::Kafka::Converters::IcebergCompressionType

    define_shape_methods
  end

  # Update payload for an Apache Iceberg destination.
  class IcebergDestinationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum time, in seconds, that records buffer in MSK before being
    # flushed to the destination. Allowed range: 300 to 900.
    member data_freshness_in_seconds : ::Int32, "dataFreshnessInSeconds", required: true

    define_shape_methods
  end

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter that caused the error.
    member invalid_parameter : ::String, "invalidParameter"

    # The description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returns information about an error.
  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload, message: message, message_key: "message"
  end

  # Indicates whether you want to turn on or turn off the JMX Exporter.
  class JmxExporter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether you want to turn on or turn off the JMX Exporter.
    member enabled_in_broker : ::Bool, "enabledInBroker", required: true

    define_shape_methods
  end

  # Indicates whether you want to turn on or turn off the JMX Exporter.
  class JmxExporterInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether you want to turn on or turn off the JMX Exporter.
    member enabled_in_broker : ::Bool, "enabledInBroker", required: true

    define_shape_methods
  end

  # The algorithm used to sign the STS JWT assertion.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::JwtSigningAlgorithm, JwtSigningAlgorithm,
    {Rs256, "RS256", ""},
    {Es384, "ES384", ""},
  )

  # Information about Kafka Cluster to be used as source / target for
  # replication.
  class KafkaCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Details of an Amazon MSK Cluster.
    member amazon_msk_cluster : AWS::Kafka::AmazonMskCluster, "amazonMskCluster"

    # Details of an Apache Kafka Cluster.
    member apache_kafka_cluster : AWS::Kafka::ApacheKafkaCluster, "apacheKafkaCluster"

    # Details of an Amazon VPC which has network connectivity to the Apache
    # Kafka cluster.
    member vpc_config : AWS::Kafka::KafkaClusterClientVpcConfig, "vpcConfig"

    # Details of the client authentication used by the Apache Kafka cluster.
    member client_authentication : AWS::Kafka::KafkaClusterClientAuthentication, "clientAuthentication"

    # Details of encryption in transit to the Apache Kafka cluster.
    member encryption_in_transit : AWS::Kafka::KafkaClusterEncryptionInTransit, "encryptionInTransit"

    define_shape_methods
  end

  # Details of the client authentication used by the Apache Kafka cluster.
  class KafkaClusterClientAuthentication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Details for SASL/SCRAM client authentication.
    member sasl_scram : AWS::Kafka::KafkaClusterSaslScramAuthentication, "saslScram"

    # Details for mTLS client authentication.
    member mtls : AWS::Kafka::KafkaClusterMTLSAuthentication, "mTLS"

    # Details for SASL/OAUTHBEARER client authentication.
    member sasl_o_auth_bearer : AWS::Kafka::KafkaClusterSaslOAuthBearerAuthentication, "saslOAuthBearer"

    define_shape_methods
  end

  # Details of an Amazon VPC which has network connectivity to the Apache
  # Kafka cluster.
  class KafkaClusterClientVpcConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The security groups to attach to the ENIs for the broker nodes.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # **Required.**
    # The list of subnets in the client VPC to connect to.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    define_shape_methods
  end

  # Information about Kafka Cluster used as source / target for replication.
  class KafkaClusterDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of an Amazon MSK Cluster.
    member amazon_msk_cluster : AWS::Kafka::AmazonMskCluster, "amazonMskCluster"

    # Details of an Apache Kafka Cluster.
    member apache_kafka_cluster : AWS::Kafka::ApacheKafkaCluster, "apacheKafkaCluster"

    # The alias of the Kafka cluster. Used to prefix names of replicated
    # topics.
    member kafka_cluster_alias : ::String, "kafkaClusterAlias"

    # Details of an Amazon VPC which has network connectivity to the Apache
    # Kafka cluster.
    member vpc_config : AWS::Kafka::KafkaClusterClientVpcConfig, "vpcConfig"

    # Details of the client authentication used by the Apache Kafka cluster.
    member client_authentication : AWS::Kafka::KafkaClusterClientAuthentication, "clientAuthentication"

    # Details of encryption in transit to the Apache Kafka cluster.
    member encryption_in_transit : AWS::Kafka::KafkaClusterEncryptionInTransit, "encryptionInTransit"

    define_shape_methods
  end

  # Details of encryption in transit to the Apache Kafka cluster.
  class KafkaClusterEncryptionInTransit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of encryption in transit to the Apache Kafka cluster.
    member encryption_type : (AWS::Kafka::KafkaClusterEncryptionInTransitType | ::String), "encryptionType", converter: AWS::Kafka::Converters::KafkaClusterEncryptionInTransitType, required: true

    # The root CA certificate.
    member root_ca_certificate : ::String, "rootCaCertificate"

    define_shape_methods
  end

  # The type of encryption in transit to the Apache Kafka cluster.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::KafkaClusterEncryptionInTransitType, KafkaClusterEncryptionInTransitType,
    {Tls, "TLS", ""},
  )

  # Details for mTLS client authentication.
  class KafkaClusterMTLSAuthentication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Secrets Manager secret.
    member secret_arn : ::String, "secretArn", required: true

    define_shape_methods
  end

  # Details for SASL/OAUTHBEARER using standard client_credentials grant.
  class KafkaClusterOAuthClientCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Secrets Manager secret
    # containing the OAuth client credentials.
    member token_request_secret_arn : ::String, "tokenRequestSecretArn", required: true

    define_shape_methods
  end

  # Details for SASL/OAUTHBEARER using client credentials grant with JWT
  # client assertion.
  class KafkaClusterOAuthClientCredentialsAssertion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The audience for the JWT client assertion.
    member audience : ::String, "audience", required: true

    # **Required.**
    # The signing algorithm for the JWT client assertion.
    member signing_algorithm : (AWS::Kafka::JwtSigningAlgorithm | ::String), "signingAlgorithm", converter: AWS::Kafka::Converters::JwtSigningAlgorithm, required: true

    # The Amazon Resource Name (ARN) of the Secrets Manager secret
    # containing the signing key.
    member token_request_secret_arn : ::String, "tokenRequestSecretArn"

    define_shape_methods
  end

  # Details for SASL/OAUTHBEARER using JWT Bearer assertion grant.
  class KafkaClusterOAuthIamJwtBearer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The audience for the JWT Bearer assertion.
    member audience : ::String, "audience", required: true

    # **Required.**
    # The signing algorithm for the JWT Bearer assertion.
    member signing_algorithm : (AWS::Kafka::JwtSigningAlgorithm | ::String), "signingAlgorithm", converter: AWS::Kafka::Converters::JwtSigningAlgorithm, required: true

    # The Amazon Resource Name (ARN) of the Secrets Manager secret
    # containing the signing key.
    member token_request_secret_arn : ::String, "tokenRequestSecretArn"

    define_shape_methods
  end

  # Details for SASL/OAUTHBEARER client authentication.
  class KafkaClusterSaslOAuthBearerAuthentication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The HTTPS URL of the OAuth token endpoint that vends OAuth Bearer
    # tokens per RFC 6749.
    member token_endpoint_url : ::String, "tokenEndpointUrl", required: true

    # Details for SASL/OAUTHBEARER using standard client_credentials grant.
    member client_credentials : AWS::Kafka::KafkaClusterOAuthClientCredentials, "clientCredentials"

    # Details for SASL/OAUTHBEARER using JWT Bearer assertion grant (RFC
    # 7523).
    member iam_jwt_bearer : AWS::Kafka::KafkaClusterOAuthIamJwtBearer, "iamJwtBearer"

    # Details for SASL/OAUTHBEARER using client credentials grant with JWT
    # client assertion.
    member client_credentials_assertion : AWS::Kafka::KafkaClusterOAuthClientCredentialsAssertion, "clientCredentialsAssertion"

    # **Required.**
    # How client credentials are sent to the identity provider. Valid values
    # are POST, BASIC, or NONE.
    member token_endpoint_authentication_method : (AWS::Kafka::TokenEndpointAuthenticationMethod | ::String), "tokenEndpointAuthenticationMethod", converter: AWS::Kafka::Converters::TokenEndpointAuthenticationMethod, required: true

    # OAuth scope to request.
    member scope : ::String, "scope"

    # Secrets Manager ARN containing a custom CA certificate for the
    # identity provider.
    member token_endpoint_tls_certificate_arn : ::String, "tokenEndpointTlsCertificateArn"

    define_shape_methods
  end

  # Details for SASL/SCRAM client authentication.
  class KafkaClusterSaslScramAuthentication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SASL/SCRAM authentication mechanism.
    member mechanism : (AWS::Kafka::KafkaClusterSaslScramMechanism | ::String), "mechanism", converter: AWS::Kafka::Converters::KafkaClusterSaslScramMechanism, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Secrets Manager secret.
    member secret_arn : ::String, "secretArn", required: true

    define_shape_methods
  end

  # The SASL/SCRAM authentication mechanism.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::KafkaClusterSaslScramMechanism, KafkaClusterSaslScramMechanism,
    {Sha256, "SHA256", ""},
    {Sha512, "SHA512", ""},
  )

  # Summarized information about Kafka Cluster used as source / target for
  # replication.
  class KafkaClusterSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of an Amazon MSK Cluster.
    member amazon_msk_cluster : AWS::Kafka::AmazonMskCluster, "amazonMskCluster"

    # Details of an Apache Kafka Cluster.
    member apache_kafka_cluster : AWS::Kafka::ApacheKafkaCluster, "apacheKafkaCluster"

    # The alias of the Kafka cluster. Used to prefix names of replicated
    # topics.
    member kafka_cluster_alias : ::String, "kafkaClusterAlias"

    define_shape_methods
  end

  struct KafkaRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter that caused the error.
    member invalid_parameter : ::String, "invalidParameter"

    # The description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returns information about an error.
  class KafkaRequestException < ServiceError
    json_error KafkaRequestExceptionPayload, message: message, message_key: "message"
  end

  struct KafkaTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter that caused the error.
    member invalid_parameter : ::String, "invalidParameter"

    # The description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returns information about an error.
  class KafkaTimeoutException < ServiceError
    json_error KafkaTimeoutExceptionPayload, message: message, message_key: "message"
  end

  class KafkaVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member version : ::String, "version"

    member status : (AWS::Kafka::KafkaVersionStatus | ::String), "status", converter: AWS::Kafka::Converters::KafkaVersionStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kafka::KafkaVersionStatus, KafkaVersionStatus,
    {Active, "ACTIVE", ""},
    {Deprecated, "DEPRECATED", ""},
  )

  class ListAssessmentFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the assessment.
    member assessment_arn : ::String, "AssessmentArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AssessmentArn"}

    # Optional filter. Only return findings matching this category.
    member category : ::String, "Category", ignore_serialize: true, http: {location: :query, wire: "category"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # Maximum number of findings to return. Default 100, maximum 500.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If the response is truncated, it returns a nextToken. Send this in the
    # subsequent request to get the remaining results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Optional filter. Only return findings matching this severity.
    member severity : ::String, "Severity", ignore_serialize: true, http: {location: :query, wire: "severity"}

    define_shape_methods
  end

  # Returns the findings for a completed assessment.
  class ListAssessmentFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of findings from the assessment.
    member findings : ::Array(AWS::Kafka::AssessmentFinding), "findings"

    # If the response is truncated, it returns a nextToken. Send this in the
    # subsequent request to get the remaining results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssessmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional filter. The type of assessment to filter by.
    member assessment_type : ::String, "AssessmentType", ignore_serialize: true, http: {location: :query, wire: "assessmentType"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster to list assessments for.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # Maximum number of assessments to return. Default 25, maximum 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If the response is truncated, it returns a nextToken. Send this in the
    # subsequent request to get the remaining results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Returns a list of assessments.
  class ListAssessmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of assessment summaries.
    member assessments : ::Array(AWS::Kafka::AssessmentInfo), "assessments"

    # If the response is truncated, it returns a nextToken. Send this in the
    # subsequent request to get the remaining results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # Maximum number of channels to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If the response of ListChannels is truncated, it returns a nextToken
    # in the response. This nextToken should be sent in the subsequent
    # request to ListChannels.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Filters results to channels whose topic name matches the specified
    # value.
    member topic_name_filter : ::String, "TopicNameFilter", ignore_serialize: true, http: {location: :query, wire: "topicNameFilter"}

    define_shape_methods
  end

  # Returns the list of channels in the cluster.
  class ListChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of channels in the cluster.
    member channels : ::Array(AWS::Kafka::ChannelInfo), "channels"

    # If the response from ListChannels is truncated, this token is
    # included. Send it as the nextToken parameter on a subsequent
    # ListChannels call to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListClientVpcConnectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # The maximum number of results to return in the response. If there are
    # more results, the response includes a NextToken parameter.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The paginated results marker. When the result of the operation is
    # truncated, the call returns NextToken in the response. To get the next
    # batch, provide this token in your next request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListClientVpcConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of client VPC connections.
    member client_vpc_connections : ::Array(AWS::Kafka::ClientVpcConnection), "clientVpcConnections"

    # The paginated results marker. When the result of a
    # ListClientVpcConnections operation is truncated, the call returns
    # NextToken in the response. To get another batch of configurations,
    # provide this token in your next request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListClusterOperationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # The maximum number of results to return in the response. If there are
    # more results, the response includes a NextToken parameter.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The paginated results marker. When the result of the operation is
    # truncated, the call returns NextToken in the response. To get the next
    # batch, provide this token in your next request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListClusterOperationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of cluster operation information objects.
    member cluster_operation_info_list : ::Array(AWS::Kafka::ClusterOperationInfo), "clusterOperationInfoList"

    # If the response of ListClusterOperations is truncated, it returns a
    # NextToken in the response. This Nexttoken should be sent in the
    # subsequent request to ListClusterOperations.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListClusterOperationsV2Request
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The arn of the cluster whose operations are being requested.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # The maxResults of the query.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The nextToken of the query.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListClusterOperationsV2Response
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of cluster operation information objects.
    member cluster_operation_info_list : ::Array(AWS::Kafka::ClusterOperationV2Summary), "clusterOperationInfoList"

    # If the response of ListClusterOperationsV2 is truncated, it returns a
    # NextToken in the response. This NextToken should be sent in the
    # subsequent request to ListClusterOperationsV2.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListClustersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify a prefix of the name of the clusters that you want to list.
    # The service lists all the clusters whose names start with this prefix.
    member cluster_name_filter : ::String, "ClusterNameFilter", ignore_serialize: true, http: {location: :query, wire: "clusterNameFilter"}

    # The maximum number of results to return in the response. If there are
    # more results, the response includes a NextToken parameter.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The paginated results marker. When the result of the operation is
    # truncated, the call returns NextToken in the response. To get the next
    # batch, provide this token in your next request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListClustersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information on each of the MSK clusters in the response.
    member cluster_info_list : ::Array(AWS::Kafka::ClusterInfo), "clusterInfoList"

    # The paginated results marker. When the result of a ListClusters
    # operation is truncated, the call returns NextToken in the response. To
    # get another batch of clusters, provide this token in your next
    # request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListClustersV2Request
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify a prefix of the names of the clusters that you want to list.
    # The service lists all the clusters whose names start with this prefix.
    member cluster_name_filter : ::String, "ClusterNameFilter", ignore_serialize: true, http: {location: :query, wire: "clusterNameFilter"}

    # Specify either PROVISIONED or SERVERLESS.
    member cluster_type_filter : ::String, "ClusterTypeFilter", ignore_serialize: true, http: {location: :query, wire: "clusterTypeFilter"}

    # The maximum number of results to return in the response. If there are
    # more results, the response includes a NextToken parameter.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The paginated results marker. When the result of the operation is
    # truncated, the call returns NextToken in the response. To get the next
    # batch, provide this token in your next request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListClustersV2Response
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information on each of the MSK clusters in the response.
    member cluster_info_list : ::Array(AWS::Kafka::Cluster), "clusterInfoList"

    # The paginated results marker. When the result of a ListClusters
    # operation is truncated, the call returns NextToken in the response. To
    # get another batch of clusters, provide this token in your next
    # request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConfigurationRevisionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an MSK
    # configuration and all of its revisions.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # The maximum number of results to return in the response. If there are
    # more results, the response includes a NextToken parameter.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The paginated results marker. When the result of the operation is
    # truncated, the call returns NextToken in the response. To get the next
    # batch, provide this token in your next request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListConfigurationRevisionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Paginated results marker.
    member next_token : ::String, "nextToken"

    # List of ConfigurationRevision objects.
    member revisions : ::Array(AWS::Kafka::ConfigurationRevision), "revisions"

    define_shape_methods
  end

  class ListConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in the response. If there are
    # more results, the response includes a NextToken parameter.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The paginated results marker. When the result of the operation is
    # truncated, the call returns NextToken in the response. To get the next
    # batch, provide this token in your next request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of MSK configurations.
    member configurations : ::Array(AWS::Kafka::Configuration), "configurations"

    # The paginated results marker. When the result of a ListConfigurations
    # operation is truncated, the call returns NextToken in the response. To
    # get another batch of configurations, provide this token in your next
    # request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListKafkaVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in the response. If there are
    # more results, the response includes a NextToken parameter.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The paginated results marker. When the result of the operation is
    # truncated, the call returns NextToken in the response. To get the next
    # batch, provide this token in your next request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListKafkaVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member kafka_versions : ::Array(AWS::Kafka::KafkaVersion), "kafkaVersions"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNodesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # The maximum number of results to return in the response. If there are
    # more results, the response includes a NextToken parameter.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The paginated results marker. When the result of the operation is
    # truncated, the call returns NextToken in the response. To get the next
    # batch, provide this token in your next request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListNodesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The paginated results marker. When the result of a ListNodes operation
    # is truncated, the call returns NextToken in the response. To get
    # another batch of nodes, provide this token in your next request.
    member next_token : ::String, "nextToken"

    # List containing a NodeInfo object.
    member node_info_list : ::Array(AWS::Kafka::NodeInfo), "nodeInfoList"

    define_shape_methods
  end

  class ListReplicatorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in the response. If there are
    # more results, the response includes a NextToken parameter.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If the response of ListReplicators is truncated, it returns a
    # NextToken in the response. This NextToken should be sent in the
    # subsequent request to ListReplicators.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Returns replicators starting with given name.
    member replicator_name_filter : ::String, "ReplicatorNameFilter", ignore_serialize: true, http: {location: :query, wire: "replicatorNameFilter"}

    define_shape_methods
  end

  class ListReplicatorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the response of ListReplicators is truncated, it returns a
    # NextToken in the response. This NextToken should be sent in the
    # subsequent request to ListReplicators.
    member next_token : ::String, "nextToken"

    # List containing information of each of the replicators in the account.
    member replicators : ::Array(AWS::Kafka::ReplicatorSummary), "replicators"

    define_shape_methods
  end

  class ListScramSecretsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The arn of the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # The maxResults of the query.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The nextToken of the query.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListScramSecretsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Paginated results marker.
    member next_token : ::String, "nextToken"

    # The list of scram secrets associated with the cluster.
    member secret_arn_list : ::Array(::String), "secretArnList"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the resource
    # that's associated with the tags.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key-value pair for the resource tag.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListTopicReassignmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # Maximum number of reassignment operations to return. Default 50,
    # maximum 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If the response is truncated, it returns a nextToken. Send this in the
    # subsequent request to get the remaining results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Optional filter. Only return reassignments matching these statuses.
    member status_filter : ::String, "StatusFilter", ignore_serialize: true, http: {location: :query, wire: "statusFilter"}

    define_shape_methods
  end

  # Returns a list of topic reassignment operations for a cluster.
  class ListTopicReassignmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the response is truncated, it returns a nextToken. Send this in the
    # subsequent request to get the remaining results.
    member next_token : ::String, "nextToken"

    # A list of topic reassignment operation summaries.
    member reassignments : ::Array(AWS::Kafka::TopicReassignmentInfo), "reassignments"

    define_shape_methods
  end

  class ListTopicsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # The maximum number of results to return in the response. If there are
    # more results, the response includes a NextToken parameter.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The paginated results marker. When the result of the operation is
    # truncated, the call returns NextToken in the response. To get the next
    # batch, provide this token in your next request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Returns topics starting with given name.
    member topic_name_filter : ::String, "TopicNameFilter", ignore_serialize: true, http: {location: :query, wire: "topicNameFilter"}

    define_shape_methods
  end

  class ListTopicsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List containing topics info.
    member topics : ::Array(AWS::Kafka::TopicInfo), "topics"

    # The paginated results marker. When the result of a ListTopics
    # operation is truncated, the call returns NextToken in the response. To
    # get another batch of configurations, provide this token in your next
    # request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListVpcConnectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in the response. If there are
    # more results, the response includes a NextToken parameter.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The paginated results marker. When the result of the operation is
    # truncated, the call returns NextToken in the response. To get the next
    # batch, provide this token in your next request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListVpcConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of VPC connections.
    member vpc_connections : ::Array(AWS::Kafka::VpcConnection), "vpcConnections"

    # The paginated results marker. When the result of a
    # ListClientVpcConnections operation is truncated, the call returns
    # NextToken in the response. To get another batch of configurations,
    # provide this token in your next request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Configuration for log delivery to customer destinations.
  class LogDelivery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration for replicator log delivery.
    member replicator_log_delivery : AWS::Kafka::ReplicatorLogDelivery, "replicatorLogDelivery"

    define_shape_methods
  end

  class LoggingInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # You can configure your MSK cluster to send authorizer logs to
    # different destination types.
    member authorizer_logs : AWS::Kafka::AuthorizerLogs, "authorizerLogs"

    # **Required.**
    member broker_logs : AWS::Kafka::BrokerLogs, "brokerLogs", required: true

    define_shape_methods
  end

  # Information about cluster attributes that can be updated via update
  # APIs.
  class MutableClusterInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the size of the EBS volume and the ID of the associated
    # broker.
    member broker_ebs_volume_info : ::Array(AWS::Kafka::BrokerEBSVolumeInfo), "brokerEBSVolumeInfo"

    # Information about the changes in the configuration of the brokers.
    member configuration_info : AWS::Kafka::ConfigurationInfo, "configurationInfo"

    # The number of broker nodes in the cluster.
    member number_of_broker_nodes : ::Int32, "numberOfBrokerNodes"

    # Specifies which Apache Kafka metrics Amazon MSK gathers and sends to
    # Amazon CloudWatch for this cluster.
    member enhanced_monitoring : (AWS::Kafka::EnhancedMonitoring | ::String), "enhancedMonitoring", converter: AWS::Kafka::Converters::EnhancedMonitoring

    # The settings for open monitoring.
    member open_monitoring : AWS::Kafka::OpenMonitoring, "openMonitoring"

    # Access control settings for zookeeper
    member zookeeper_access : AWS::Kafka::ZookeeperAccess, "zookeeperAccess"

    # The Apache Kafka version.
    member kafka_version : ::String, "kafkaVersion"

    # You can configure your MSK cluster to send broker logs to different
    # destination types. This is a container for the configuration details
    # related to broker logs.
    member logging_info : AWS::Kafka::LoggingInfo, "loggingInfo"

    # Information about the Amazon MSK broker type.
    member instance_type : ::String, "instanceType"

    # Includes all client authentication information.
    member client_authentication : AWS::Kafka::ClientAuthentication, "clientAuthentication"

    # Includes all encryption-related information.
    member encryption_info : AWS::Kafka::EncryptionInfo, "encryptionInfo"

    # Information about the broker access configuration.
    member connectivity_info : AWS::Kafka::ConnectivityInfo, "connectivityInfo"

    # This controls storage mode for supported storage tiers.
    member storage_mode : (AWS::Kafka::StorageMode | ::String), "storageMode", converter: AWS::Kafka::Converters::StorageMode

    # Describes brokers being changed during a broker count update.
    member broker_count_update_info : AWS::Kafka::BrokerCountUpdateInfo, "brokerCountUpdateInfo"

    # Describes the intelligent rebalancing configuration of an MSK
    # Provisioned cluster with Express brokers.
    member rebalancing : AWS::Kafka::Rebalancing, "rebalancing"

    define_shape_methods
  end

  # The network type of the cluster, which is IPv4 or DUAL. The DUAL network
  # type uses both IPv4 and IPv6 addresses for your cluster and its
  # resources.
  #
  # By default, a cluster uses the IPv4 network type.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::NetworkType, NetworkType,
    {Ipv4, "IPV4", ""},
    {Dual, "DUAL", ""},
  )

  # Indicates whether you want to turn on or turn off the Node Exporter.
  class NodeExporter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether you want to turn on or turn off the Node Exporter.
    member enabled_in_broker : ::Bool, "enabledInBroker", required: true

    define_shape_methods
  end

  # Indicates whether you want to turn on or turn off the Node Exporter.
  class NodeExporterInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether you want to turn on or turn off the Node Exporter.
    member enabled_in_broker : ::Bool, "enabledInBroker", required: true

    define_shape_methods
  end

  # The node information object.
  class NodeInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start time.
    member added_to_cluster_time : ::String, "addedToClusterTime"

    # The broker node info.
    member broker_node_info : AWS::Kafka::BrokerNodeInfo, "brokerNodeInfo"

    # The ControllerNodeInfo.
    member controller_node_info : AWS::Kafka::ControllerNodeInfo, "controllerNodeInfo"

    # The instance type.
    member instance_type : ::String, "instanceType"

    # The Amazon Resource Name (ARN) of the node.
    member node_arn : ::String, "nodeARN"

    # The node type.
    member node_type : (AWS::Kafka::NodeType | ::String), "nodeType", converter: AWS::Kafka::Converters::NodeType

    # The ZookeeperNodeInfo.
    member zookeeper_node_info : AWS::Kafka::ZookeeperNodeInfo, "zookeeperNodeInfo"

    define_shape_methods
  end

  # The broker or Zookeeper node.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::NodeType, NodeType,
    {Broker, "BROKER", ""},
  )

  struct NotControllerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter that caused the error.
    member invalid_parameter : ::String, "invalidParameter"

    # The description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returns information about an error.
  class NotControllerException < ServiceError
    json_error NotControllerExceptionPayload, message: message, message_key: "message"
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter that caused the error.
    member invalid_parameter : ::String, "invalidParameter"

    # The description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returns information about an error.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  # JMX and Node monitoring for the MSK cluster.
  class OpenMonitoring
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Prometheus settings.
    member prometheus : AWS::Kafka::Prometheus, "prometheus", required: true

    define_shape_methods
  end

  # JMX and Node monitoring for the MSK cluster.
  class OpenMonitoringInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Prometheus settings.
    member prometheus : AWS::Kafka::PrometheusInfo, "prometheus", required: true

    define_shape_methods
  end

  # A source column used by an Apache Iceberg destination table's partition
  # specification.
  class PartitionSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Source name.
    member source_name : ::String, "sourceName"

    define_shape_methods
  end

  # Partition specification for an Apache Iceberg destination table.
  class PartitionSpec
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The partitioning strategy applied to records written to the table.
    member partition_strategy : (AWS::Kafka::PartitionStrategy | ::String), "partitionStrategy", converter: AWS::Kafka::Converters::PartitionStrategy, required: true

    # The source columns used by the partitioning strategy. For TIME_HOUR,
    # must contain exactly one source column whose value is a timestamp.
    member source_list : ::Array(AWS::Kafka::PartitionSource), "sourceList"

    define_shape_methods
  end

  # The partitioning strategy used to partition records in the destination
  # Apache Iceberg table.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::PartitionStrategy, PartitionStrategy,
    {TimeHour, "TIME_HOUR", ""},
  )

  # Prometheus settings.
  class Prometheus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether you want to turn on or turn off the JMX Exporter.
    member jmx_exporter : AWS::Kafka::JmxExporter, "jmxExporter"

    # Indicates whether you want to turn on or turn off the Node Exporter.
    member node_exporter : AWS::Kafka::NodeExporter, "nodeExporter"

    define_shape_methods
  end

  # Prometheus settings.
  class PrometheusInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether you want to turn on or turn off the JMX Exporter.
    member jmx_exporter : AWS::Kafka::JmxExporterInfo, "jmxExporter"

    # Indicates whether you want to turn on or turn off the Node Exporter.
    member node_exporter : AWS::Kafka::NodeExporterInfo, "nodeExporter"

    define_shape_methods
  end

  # Provisioned cluster.
  class Provisioned
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the brokers.
    member broker_node_group_info : AWS::Kafka::BrokerNodeGroupInfo, "brokerNodeGroupInfo", required: true

    # Specifies whether or not intelligent rebalancing is turned on for a
    # newly created MSK Provisioned cluster with Express brokers.
    # Intelligent rebalancing performs automatic partition balancing
    # operations when you scale your clusters up or down. By default,
    # intelligent rebalancing is ACTIVE for all new Express-based clusters.
    member rebalancing : AWS::Kafka::Rebalancing, "rebalancing"

    # Information about the Apache Kafka version deployed on the brokers.
    member current_broker_software_info : AWS::Kafka::BrokerSoftwareInfo, "currentBrokerSoftwareInfo"

    # Includes all client authentication information.
    member client_authentication : AWS::Kafka::ClientAuthentication, "clientAuthentication"

    # Includes all encryption-related information.
    member encryption_info : AWS::Kafka::EncryptionInfo, "encryptionInfo"

    # Specifies the level of monitoring for the MSK cluster. The possible
    # values are DEFAULT, PER_BROKER, PER_TOPIC_PER_BROKER, and
    # PER_TOPIC_PER_PARTITION.
    member enhanced_monitoring : (AWS::Kafka::EnhancedMonitoring | ::String), "enhancedMonitoring", converter: AWS::Kafka::Converters::EnhancedMonitoring

    # The settings for open monitoring.
    member open_monitoring : AWS::Kafka::OpenMonitoringInfo, "openMonitoring"

    # Log delivery information for the cluster.
    member logging_info : AWS::Kafka::LoggingInfo, "loggingInfo"

    # **Required.**
    # The number of broker nodes in the cluster.
    member number_of_broker_nodes : ::Int32, "numberOfBrokerNodes", required: true

    # The connection string to use to connect to the Apache ZooKeeper
    # cluster.
    member zookeeper_connect_string : ::String, "zookeeperConnectString"

    # The connection string to use to connect to the Apache ZooKeeper
    # cluster on a TLS port.
    member zookeeper_connect_string_tls : ::String, "zookeeperConnectStringTls"

    # This controls storage mode for supported storage tiers.
    member storage_mode : (AWS::Kafka::StorageMode | ::String), "storageMode", converter: AWS::Kafka::Converters::StorageMode

    # Determines if there is an action required from the customer.
    member customer_action_status : (AWS::Kafka::CustomerActionStatus | ::String), "customerActionStatus", converter: AWS::Kafka::Converters::CustomerActionStatus

    define_shape_methods
  end

  # Provisioned cluster request.
  class ProvisionedRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Information about the brokers.
    member broker_node_group_info : AWS::Kafka::BrokerNodeGroupInfo, "brokerNodeGroupInfo", required: true

    # Specifies if intelligent rebalancing is turned on for your MSK
    # Provisioned cluster with Express brokers. For all new Express-based
    # clusters that you create, intelligent rebalancing is turned on by
    # default.
    member rebalancing : AWS::Kafka::Rebalancing, "rebalancing"

    # Includes all client authentication information.
    member client_authentication : AWS::Kafka::ClientAuthentication, "clientAuthentication"

    # Represents the configuration that you want Amazon MSK to use for the
    # brokers in a cluster.
    member configuration_info : AWS::Kafka::ConfigurationInfo, "configurationInfo"

    # Includes all encryption-related information.
    member encryption_info : AWS::Kafka::EncryptionInfo, "encryptionInfo"

    # Specifies the level of monitoring for the MSK cluster. The possible
    # values are DEFAULT, PER_BROKER, PER_TOPIC_PER_BROKER, and
    # PER_TOPIC_PER_PARTITION.
    member enhanced_monitoring : (AWS::Kafka::EnhancedMonitoring | ::String), "enhancedMonitoring", converter: AWS::Kafka::Converters::EnhancedMonitoring

    # The settings for open monitoring.
    member open_monitoring : AWS::Kafka::OpenMonitoringInfo, "openMonitoring"

    # **Required.**
    # The Apache Kafka version that you want for the cluster.
    member kafka_version : ::String, "kafkaVersion", required: true

    # Log delivery information for the cluster.
    member logging_info : AWS::Kafka::LoggingInfo, "loggingInfo"

    # **Required.**
    # The number of broker nodes in the cluster.
    member number_of_broker_nodes : ::Int32, "numberOfBrokerNodes", required: true

    # This controls storage mode for supported storage tiers.
    member storage_mode : (AWS::Kafka::StorageMode | ::String), "storageMode", converter: AWS::Kafka::Converters::StorageMode

    define_shape_methods
  end

  # Contains information about provisioned throughput for EBS storage
  # volumes attached to kafka broker nodes.
  class ProvisionedThroughput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Provisioned throughput is enabled or not.
    member enabled : ::Bool, "enabled"

    # Throughput value of the EBS volumes for the data drive on each kafka
    # broker node in MiB per second.
    member volume_throughput : ::Int32, "volumeThroughput"

    define_shape_methods
  end

  # Public access control for brokers.
  class PublicAccess
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value DISABLED indicates that public access is turned off.
    # SERVICE_PROVIDED_EIPS indicates that public access is turned on.
    member type_ : ::String, "type"

    define_shape_methods
  end

  class PutClusterPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # The policy version.
    member current_version : ::String, "currentVersion"

    # **Required.**
    # The policy.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class PutClusterPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policy version.
    member current_version : ::String, "currentVersion"

    define_shape_methods
  end

  struct ReassignmentInProgressExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter that caused the error.
    member invalid_parameter : ::String, "invalidParameter"

    # The description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returns information about an error.
  class ReassignmentInProgressException < ServiceError
    json_error ReassignmentInProgressExceptionPayload, message: message, message_key: "message"
  end

  # Specifies whether or not intelligent rebalancing is turned on for a
  # newly created MSK Provisioned cluster with Express brokers. Intelligent
  # rebalancing performs automatic partition balancing operations when you
  # scale your clusters up or down. By default, intelligent rebalancing is
  # ACTIVE for all new Express-based clusters.
  class Rebalancing
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Intelligent rebalancing status. The default intelligent rebalancing
    # status is ACTIVE for all new Express-based clusters.
    member status : (AWS::Kafka::RebalancingStatus | ::String), "status", converter: AWS::Kafka::Converters::RebalancingStatus

    define_shape_methods
  end

  # Intelligent rebalancing status. The default intelligent rebalancing
  # status is ACTIVE for all new Express-based clusters.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::RebalancingStatus, RebalancingStatus,
    {Paused, "PAUSED", ""},
    {Active, "ACTIVE", ""},
  )

  # Reboots a node.
  class RebootBrokerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of broker IDs to be rebooted. The reboot-broker operation
    # supports rebooting one broker at a time.
    member broker_ids : ::Array(::String), "brokerIds", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster to be updated.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    define_shape_methods
  end

  class RebootBrokerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The Amazon Resource Name (ARN) of the cluster operation.
    member cluster_operation_arn : ::String, "clusterOperationArn"

    define_shape_methods
  end

  # Configuration that controls how Apache Kafka record values are
  # deserialized for the destination.
  class RecordConverter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The deserialization format applied to Apache Kafka record values.
    member value_converter : (AWS::Kafka::ValueConverter | ::String), "valueConverter", converter: AWS::Kafka::Converters::ValueConverter, required: true

    define_shape_methods
  end

  # Schema configuration that controls how Apache Kafka record values are
  # validated.
  class RecordSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS Glue Schema Registry schema
    # (not registry) used to validate records for the destination Apache
    # Iceberg table.
    member gsr_arn : ::String, "gsrArn", required: true

    define_shape_methods
  end

  class RejectClientVpcConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # The VPC connection ARN.
    member vpc_connection_arn : ::String, "vpcConnectionArn", required: true

    define_shape_methods
  end

  class RejectClientVpcConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies configuration for replication between a source and target
  # Kafka cluster.
  class ReplicationInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configuration relating to consumer group replication.
    member consumer_group_replication : AWS::Kafka::ConsumerGroupReplication, "consumerGroupReplication", required: true

    # The ARN of the source Kafka cluster.
    member source_kafka_cluster_arn : ::String, "sourceKafkaClusterArn"

    # The ID of the source Kafka cluster.
    member source_kafka_cluster_id : ::String, "sourceKafkaClusterId"

    # **Required.**
    # The compression type to use when producing records to target cluster.
    member target_compression_type : (AWS::Kafka::TargetCompressionType | ::String), "targetCompressionType", converter: AWS::Kafka::Converters::TargetCompressionType, required: true

    # The ARN of the target Kafka cluster.
    member target_kafka_cluster_arn : ::String, "targetKafkaClusterArn"

    # The ID of the target Kafka cluster.
    member target_kafka_cluster_id : ::String, "targetKafkaClusterId"

    # **Required.**
    # Configuration relating to topic replication.
    member topic_replication : AWS::Kafka::TopicReplication, "topicReplication", required: true

    define_shape_methods
  end

  # Specifies configuration for replication between a source and target
  # Kafka cluster (sourceKafkaClusterAlias -> targetKafkaClusterAlias)
  class ReplicationInfoDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configuration relating to consumer group replication.
    member consumer_group_replication : AWS::Kafka::ConsumerGroupReplication, "consumerGroupReplication"

    # The alias of the source Kafka cluster.
    member source_kafka_cluster_alias : ::String, "sourceKafkaClusterAlias"

    # The compression type to use when producing records to target cluster.
    member target_compression_type : (AWS::Kafka::TargetCompressionType | ::String), "targetCompressionType", converter: AWS::Kafka::Converters::TargetCompressionType

    # The alias of the target Kafka cluster.
    member target_kafka_cluster_alias : ::String, "targetKafkaClusterAlias"

    # Configuration relating to topic replication.
    member topic_replication : AWS::Kafka::TopicReplication, "topicReplication"

    define_shape_methods
  end

  # Summarized information of replication between clusters.
  class ReplicationInfoSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The alias of the source Kafka cluster.
    member source_kafka_cluster_alias : ::String, "sourceKafkaClusterAlias"

    # The alias of the target Kafka cluster.
    member target_kafka_cluster_alias : ::String, "targetKafkaClusterAlias"

    define_shape_methods
  end

  # Configuration for specifying the position in the topics to start
  # replicating from.
  class ReplicationStartingPosition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of replication starting position.
    member type_ : (AWS::Kafka::ReplicationStartingPositionType | ::String), "type", converter: AWS::Kafka::Converters::ReplicationStartingPositionType

    define_shape_methods
  end

  # The type of replication starting position.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::ReplicationStartingPositionType, ReplicationStartingPositionType,
    {Latest, "LATEST", ""},
    {Earliest, "EARLIEST", ""},
  )

  # Details about the state of a replicator
  class ReplicationStateInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Code that describes the current state of the replicator.
    member code : ::String, "code"

    # Message that describes the state of the replicator.
    member message : ::String, "message"

    define_shape_methods
  end

  # Configuration for specifying replicated topic names should be the same
  # as their corresponding upstream topics or prefixed with source cluster
  # alias.
  class ReplicationTopicNameConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of replicated topic name.
    member type_ : (AWS::Kafka::ReplicationTopicNameConfigurationType | ::String), "type", converter: AWS::Kafka::Converters::ReplicationTopicNameConfigurationType

    define_shape_methods
  end

  # The type of replicated topic name.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::ReplicationTopicNameConfigurationType, ReplicationTopicNameConfigurationType,
    {PrefixedWithSourceClusterAlias, "PREFIXED_WITH_SOURCE_CLUSTER_ALIAS", ""},
    {Identical, "IDENTICAL", ""},
  )

  # Details about delivering logs to CloudWatch Logs.
  class ReplicatorCloudWatchLogs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether log delivery to CloudWatch Logs is enabled.
    member enabled : ::Bool, "enabled", required: true

    # The CloudWatch log group that is the destination for log delivery.
    member log_group : ::String, "logGroup"

    define_shape_methods
  end

  # Details about delivering logs to Firehose.
  class ReplicatorFirehose
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether log delivery to Firehose is enabled.
    member enabled : ::Bool, "enabled", required: true

    # The Firehose delivery stream that is the destination for log delivery.
    member delivery_stream : ::String, "deliveryStream"

    define_shape_methods
  end

  # Configuration for replicator log delivery.
  class ReplicatorLogDelivery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration for CloudWatch Logs delivery.
    member cloud_watch_logs : AWS::Kafka::ReplicatorCloudWatchLogs, "cloudWatchLogs"

    # Configuration for Firehose delivery.
    member firehose : AWS::Kafka::ReplicatorFirehose, "firehose"

    # Configuration for S3 delivery.
    member s3 : AWS::Kafka::ReplicatorS3, "s3"

    define_shape_methods
  end

  # Details about delivering logs to S3.
  class ReplicatorS3
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether log delivery to S3 is enabled.
    member enabled : ::Bool, "enabled", required: true

    # The S3 bucket that is the destination for log delivery.
    member bucket : ::String, "bucket"

    # The S3 prefix that is the destination for log delivery.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # The state of a replicator.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::ReplicatorState, ReplicatorState,
    {Running, "RUNNING", ""},
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # Information about a replicator.
  class ReplicatorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time the replicator was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The current version of the replicator.
    member current_version : ::String, "currentVersion"

    # Whether this resource is a replicator reference.
    member is_replicator_reference : ::Bool, "isReplicatorReference"

    # Kafka Clusters used in setting up sources / targets for replication.
    member kafka_clusters_summary : ::Array(AWS::Kafka::KafkaClusterSummary), "kafkaClustersSummary"

    # A list of summarized information of replications between clusters.
    member replication_info_summary_list : ::Array(AWS::Kafka::ReplicationInfoSummary), "replicationInfoSummaryList"

    # The Amazon Resource Name (ARN) of the replicator.
    member replicator_arn : ::String, "replicatorArn"

    # The name of the replicator.
    member replicator_name : ::String, "replicatorName"

    # The Amazon Resource Name (ARN) of the replicator resource in the
    # region where the replicator was created.
    member replicator_resource_arn : ::String, "replicatorResourceArn"

    # State of the replicator.
    member replicator_state : (AWS::Kafka::ReplicatorState | ::String), "replicatorState", converter: AWS::Kafka::Converters::ReplicatorState

    define_shape_methods
  end

  class S3
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member bucket : ::String, "bucket"

    # **Required.**
    member enabled : ::Bool, "enabled", required: true

    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # The compression codec applied to delivered Amazon S3 objects.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::S3CompressionType, S3CompressionType,
    {None, "NONE", ""},
    {Gzip, "GZIP", ""},
    {Zstd, "ZSTD", ""},
  )

  # Configuration of an Amazon S3 destination for a channel.
  class S3DestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum time, in seconds, that records buffer in MSK before being
    # flushed to the destination. Allowed range: 300 to 900. Default: 600.
    member data_freshness_in_seconds : ::Int32, "dataFreshnessInSeconds"

    # **Required.**
    # The Amazon S3 bucket and prefix where MSK writes records that fail to
    # deliver.
    member dead_letter_queue_s3 : AWS::Kafka::DeadLetterQueueS3, "deadLetterQueueS3", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that MSK assumes to
    # write to the destination Amazon S3 bucket and the dead-letter bucket.
    member service_execution_role_arn : ::String, "serviceExecutionRoleArn", required: true

    # **Required.**
    # The Amazon S3 bucket, prefix, and storage class for delivered records.
    member storage : AWS::Kafka::S3Storage, "storage", required: true

    define_shape_methods
  end

  # Update payload for an Amazon S3 destination.
  class S3DestinationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum time, in seconds, that records buffer in MSK before being
    # flushed to the destination. Allowed range: 300 to 900.
    member data_freshness_in_seconds : ::Int32, "dataFreshnessInSeconds", required: true

    define_shape_methods
  end

  # Storage configuration for an Amazon S3 destination bucket.
  class S3Storage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination Amazon S3 bucket.
    member bucket_arn : ::String, "bucketArn", required: true

    # **Required.**
    # The compression codec applied to delivered Amazon S3 objects.
    member compression_type : (AWS::Kafka::S3CompressionType | ::String), "compressionType", converter: AWS::Kafka::Converters::S3CompressionType, required: true

    # An optional prefix prepended to every Amazon S3 object key written by
    # the channel.
    member output_prefix : ::String, "outputPrefix"

    # An optional template that controls the Amazon S3 object key for each
    # delivered record. Supports the placeholders !{partition-id},
    # !{sequence-number}, and !{kafka-offset}.
    member output_key_template : ::String, "outputKeyTemplate"

    # **Required.**
    # The Amazon S3 storage class for delivered objects.
    member storage_class : (AWS::Kafka::S3StorageClass | ::String), "storageClass", converter: AWS::Kafka::Converters::S3StorageClass, required: true

    # Optional 12-digit AWS account ID expected to own the Amazon S3 bucket.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    define_shape_methods
  end

  # The Amazon S3 storage class applied to delivered objects.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::S3StorageClass, S3StorageClass,
    {Standard, "STANDARD", ""},
    {IntelligentTiering, "INTELLIGENT_TIERING", ""},
    {GlacierIr, "GLACIER_IR", ""},
  )

  # Details for client authentication using SASL.
  class Sasl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Details for SASL/SCRAM client authentication.
    member scram : AWS::Kafka::Scram, "scram"

    # Indicates whether IAM access control is enabled.
    member iam : AWS::Kafka::Iam, "iam"

    define_shape_methods
  end

  # Configuration controlling whether the Apache Iceberg destination table's
  # schema is evolved as incoming records change.
  class SchemaEvolution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether to allow MSK to evolve the destination table's schema. Must be
    # false for the current release.
    member enable_schema_evolution : ::Bool, "enableSchemaEvolution"

    define_shape_methods
  end

  # Details for SASL/SCRAM client authentication.
  class Scram
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # SASL/SCRAM authentication is enabled or not.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  # Serverless cluster.
  class Serverless
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration of the Amazon VPCs for the cluster.
    member vpc_configs : ::Array(AWS::Kafka::VpcConfig), "vpcConfigs", required: true

    # Includes all client authentication information.
    member client_authentication : AWS::Kafka::ServerlessClientAuthentication, "clientAuthentication"

    # Describes the cluster's connectivity information, such as its network
    # type, which is IPv4 or DUAL.
    member connectivity_info : AWS::Kafka::ServerlessConnectivityInfo, "connectivityInfo"

    define_shape_methods
  end

  # Includes all client authentication information.
  class ServerlessClientAuthentication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Details for ClientAuthentication using SASL.
    member sasl : AWS::Kafka::ServerlessSasl, "sasl"

    define_shape_methods
  end

  # Describes the cluster's connectivity information, such as its network
  # type, which is IPv4 or DUAL.
  class ServerlessConnectivityInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The network type of the cluster, which is IPv4 or DUAL. The DUAL
    # network type uses both IPv4 and IPv6 addresses for your cluster and
    # its resources.
    #
    # By default, a cluster uses the IPv4 network type.
    member network_type : (AWS::Kafka::NetworkType | ::String), "networkType", converter: AWS::Kafka::Converters::NetworkType

    define_shape_methods
  end

  # Serverless cluster request.
  class ServerlessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration of the Amazon VPCs for the cluster.
    member vpc_configs : ::Array(AWS::Kafka::VpcConfig), "vpcConfigs", required: true

    # Includes all client authentication information.
    member client_authentication : AWS::Kafka::ServerlessClientAuthentication, "clientAuthentication"

    define_shape_methods
  end

  # Details for client authentication using SASL.
  class ServerlessSasl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether IAM access control is enabled.
    member iam : AWS::Kafka::Iam, "iam"

    define_shape_methods
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter that caused the error.
    member invalid_parameter : ::String, "invalidParameter"

    # The description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returns information about an error.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # Initiates topic partition reassignment between broker types in a
  # mixed-mode cluster.
  class StartTopicReassignmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request with the same
    # client token within 24 hours, the API returns the original response
    # without creating a duplicate operation.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # Instance type of the target brokers. Must exist in the cluster. Use
    # Express instance type (e.g., express.m7g.large) for
    # Standard-to-Express migration. Use Standard instance type (e.g.,
    # kafka.m7g.large) to move topics back to Standard.
    member target_instance_type : ::String, "targetInstanceType", required: true

    # Regex patterns for topics to exclude from reassignment. Evaluated
    # after include patterns.
    member topics_to_exclude : ::Array(::String), "topicsToExclude"

    # **Required.**
    # Regex patterns for topics to reassign. Use ['.*'] for all topics. Max
    # 10 patterns.
    member topics_to_include : ::Array(::String), "topicsToInclude", required: true

    define_shape_methods
  end

  # Returns information about the initiated topic reassignment operation.
  class StartTopicReassignmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The current status of the reassignment operation.
    member status : (AWS::Kafka::TopicReassignmentStatus | ::String), "status", converter: AWS::Kafka::Converters::TopicReassignmentStatus

    # The Amazon Resource Name (ARN) of the topic reassignment operation.
    member topic_reassignment_operation_arn : ::String, "topicReassignmentOperationArn"

    define_shape_methods
  end

  class StateInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "code"

    member message : ::String, "message"

    define_shape_methods
  end

  class StopTopicReassignmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the topic reassignment operation to
    # stop.
    member topic_reassignment_operation_arn : ::String, "TopicReassignmentOperationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TopicReassignmentOperationArn"}

    define_shape_methods
  end

  # Returns the result of stopping a topic reassignment operation.
  class StopTopicReassignmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the operation. Will be STOPPING.
    member status : (AWS::Kafka::TopicReassignmentStatus | ::String), "status", converter: AWS::Kafka::Converters::TopicReassignmentStatus

    # The Amazon Resource Name (ARN) of the topic reassignment operation.
    member topic_reassignment_operation_arn : ::String, "topicReassignmentOperationArn"

    define_shape_methods
  end

  # Contains information about storage volumes attached to MSK broker nodes.
  class StorageInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # EBS volume information.
    member ebs_storage_info : AWS::Kafka::EBSStorageInfo, "ebsStorageInfo"

    define_shape_methods
  end

  # Controls storage mode for various supported storage tiers.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::StorageMode, StorageMode,
    {Local, "LOCAL", ""},
    {Tiered, "TIERED", ""},
  )

  # Configuration controlling whether MSK creates the destination Apache
  # Iceberg table if it does not already exist.
  class TableCreation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether MSK creates the destination table on the customer's behalf.
    # Must be true for the current release.
    member enable_table_creation : ::Bool, "enableTableCreation"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the resource
    # that's associated with the tags.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The key-value pair for the resource tag.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # The type of compression to use producing records to the target cluster.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::TargetCompressionType, TargetCompressionType,
    {None, "NONE", ""},
    {Gzip, "GZIP", ""},
    {Snappy, "SNAPPY", ""},
    {Lz4, "LZ4", ""},
    {Zstd, "ZSTD", ""},
  )

  # Details for client authentication using TLS.
  class Tls
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of ACM Certificate Authority ARNs.
    member certificate_authority_arn_list : ::Array(::String), "certificateAuthorityArnList"

    # Specifies whether you want to turn on or turn off TLS authentication.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  # How client credentials are sent to the identity provider's token
  # endpoint.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::TokenEndpointAuthenticationMethod, TokenEndpointAuthenticationMethod,
    {Post, "POST", ""},
    {Basic, "BASIC", ""},
    {None, "NONE", ""},
  )

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter that caused the error.
    member invalid_parameter : ::String, "invalidParameter"

    # The description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returns information about an error.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  # Configuration of an Apache Kafka topic that feeds a channel.
  class TopicConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configuration that controls how Apache Kafka record values are
    # deserialized for the destination.
    member record_converter : AWS::Kafka::RecordConverter, "recordConverter", required: true

    # The schema used to validate records when the value converter requires
    # one (for example, JSON_SCHEMA_GSR).
    member record_schema : AWS::Kafka::RecordSchema, "recordSchema"

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the topic.
    member topic_arn : ::String, "topicArn", required: true

    define_shape_methods
  end

  struct TopicExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter that caused the error.
    member invalid_parameter : ::String, "invalidParameter"

    # The description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returns information about an error.
  class TopicExistsException < ServiceError
    json_error TopicExistsExceptionPayload, message: message, message_key: "message"
  end

  # Includes identification info about the topic.
  class TopicInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the topic.
    member topic_arn : ::String, "topicArn"

    # Name for a topic.
    member topic_name : ::String, "topicName"

    # Replication factor for a topic.
    member replication_factor : ::Int32, "replicationFactor"

    # Partition count for a topic.
    member partition_count : ::Int32, "partitionCount"

    # Number of out-of-sync replicas for a topic.
    member out_of_sync_replica_count : ::Int32, "outOfSyncReplicaCount"

    # The broker IDs hosting replicas of this topic's partitions.
    member replica_ids : ::Array(::Int32), "replicaIds"

    define_shape_methods
  end

  # Contains information about a topic partition.
  class TopicPartitionInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The partition ID.
    member partition : ::Int32, "partition"

    # The leader broker ID for the partition.
    member leader : ::Int32, "leader"

    # The list of replica broker IDs for the partition.
    member replicas : ::Array(::Int32), "replicas"

    # The list of in-sync replica broker IDs for the partition.
    member isr : ::Array(::Int32), "isr"

    define_shape_methods
  end

  # Controls automatic topic reassignment when entering mixed broker mode.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::TopicReassignment, TopicReassignment,
    {Auto, "AUTO", ""},
    {Manual, "MANUAL", ""},
  )

  # Summary information about a topic reassignment operation.
  class TopicReassignmentInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Number of topics fully migrated.
    member completed_topics : ::Int32, "completedTopics"

    # When the operation was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The current status of the reassignment operation.
    member status : (AWS::Kafka::TopicReassignmentStatus | ::String), "status", converter: AWS::Kafka::Converters::TopicReassignmentStatus

    # The target broker instance type for this reassignment.
    member target_instance_type : ::String, "targetInstanceType"

    # The Amazon Resource Name (ARN) of the topic reassignment operation.
    member topic_reassignment_operation_arn : ::String, "topicReassignmentOperationArn"

    # Total number of topics matching the selector.
    member total_topics : ::Int32, "totalTopics"

    define_shape_methods
  end

  # How topics are reassigned to the target broker type after an
  # UpdateBrokerType operation adds brokers of that type. AUTO: Amazon MSK
  # reassigns all topics. MANUAL: you reassign topics with the
  # StartTopicReassignment operation.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::TopicReassignmentMode, TopicReassignmentMode,
    {Auto, "AUTO", ""},
    {Manual, "MANUAL", ""},
  )

  # The lifecycle status of a topic reassignment operation.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::TopicReassignmentStatus, TopicReassignmentStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Stopping, "STOPPING", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
    {Stopped, "STOPPED", ""},
  )

  # Details about topic replication.
  class TopicReplication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether to periodically configure remote topic ACLs to match their
    # corresponding upstream topics.
    member copy_access_control_lists_for_topics : ::Bool, "copyAccessControlListsForTopics"

    # Whether to periodically configure remote topics to match their
    # corresponding upstream topics.
    member copy_topic_configurations : ::Bool, "copyTopicConfigurations"

    # Whether to periodically check for new topics and partitions.
    member detect_and_copy_new_topics : ::Bool, "detectAndCopyNewTopics"

    # Configuration for specifying the position in the topics to start
    # replicating from.
    member starting_position : AWS::Kafka::ReplicationStartingPosition, "startingPosition"

    # Configuration for specifying replicated topic names should be the same
    # as their corresponding upstream topics or prefixed with source cluster
    # alias.
    member topic_name_configuration : AWS::Kafka::ReplicationTopicNameConfiguration, "topicNameConfiguration"

    # List of regular expression patterns indicating the topics that should
    # not be replicated.
    member topics_to_exclude : ::Array(::String), "topicsToExclude"

    # **Required.**
    # List of regular expression patterns indicating the topics to copy.
    member topics_to_replicate : ::Array(::String), "topicsToReplicate", required: true

    define_shape_methods
  end

  # Details for updating the topic replication of a replicator.
  class TopicReplicationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether to periodically configure remote topic ACLs to match their
    # corresponding upstream topics.
    member copy_access_control_lists_for_topics : ::Bool, "copyAccessControlListsForTopics", required: true

    # **Required.**
    # Whether to periodically configure remote topics to match their
    # corresponding upstream topics.
    member copy_topic_configurations : ::Bool, "copyTopicConfigurations", required: true

    # **Required.**
    # Whether to periodically check for new topics and partitions.
    member detect_and_copy_new_topics : ::Bool, "detectAndCopyNewTopics", required: true

    # **Required.**
    # List of regular expression patterns indicating the topics that should
    # not be replicated.
    member topics_to_exclude : ::Array(::String), "topicsToExclude", required: true

    # **Required.**
    # List of regular expression patterns indicating the topics to copy.
    member topics_to_replicate : ::Array(::String), "topicsToReplicate", required: true

    define_shape_methods
  end

  # The state of a topic request.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::TopicState, TopicState,
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Active, "ACTIVE", ""},
  )

  class Unauthenticated
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether you want to turn on or turn off unauthenticated
    # traffic to your cluster.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter that caused the error.
    member invalid_parameter : ::String, "invalidParameter"

    # The description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returns information about an error.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  struct UnknownTopicOrPartitionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter that caused the error.
    member invalid_parameter : ::String, "invalidParameter"

    # The description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Returns information about an error.
  class UnknownTopicOrPartitionException < ServiceError
    json_error UnknownTopicOrPartitionExceptionPayload, message: message, message_key: "message"
  end

  # Error info for scram secret associate/disassociate failure.
  class UnprocessedScramSecret
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error code for associate/disassociate failure.
    member error_code : ::String, "errorCode"

    # Error message for associate/disassociate failure.
    member error_message : ::String, "errorMessage"

    # AWS Secrets Manager secret ARN.
    member secret_arn : ::String, "secretArn"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the resource
    # that's associated with the tags.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Tag keys must be unique for a given cluster. In addition, the
    # following restrictions apply:
    #
    # - Each tag key must be unique. If you add a tag with a key that's
    #   already in use, your new tag overwrites the existing key-value pair.
    # - You can't start a tag key with aws: because this prefix is reserved
    #   for use by AWS. AWS creates tags that begin with this prefix on your
    #   behalf, but you can't edit or delete them.
    # - Tag keys must be between 1 and 128 Unicode characters in length.
    # - Tag keys must consist of the following characters: Unicode letters,
    #   digits, white space, and the following special characters: _ . / = +
    #   - @.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UpdateBrokerCountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # The version of cluster to update from. A successful operation will
    # then generate a new version.
    member current_version : ::String, "currentVersion", required: true

    # **Required.**
    # The number of broker nodes that you want the cluster to have after
    # this operation completes successfully.
    member target_number_of_broker_nodes : ::Int32, "targetNumberOfBrokerNodes", required: true

    define_shape_methods
  end

  class UpdateBrokerCountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The Amazon Resource Name (ARN) of the cluster operation.
    member cluster_operation_arn : ::String, "clusterOperationArn"

    define_shape_methods
  end

  class UpdateBrokerStorageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # The version of cluster to update from. A successful operation will
    # then generate a new version.
    member current_version : ::String, "currentVersion", required: true

    # **Required.**
    # Describes the target volume size and the ID of the broker to apply the
    # update to.
    member target_broker_ebs_volume_info : ::Array(AWS::Kafka::BrokerEBSVolumeInfo), "targetBrokerEBSVolumeInfo", required: true

    define_shape_methods
  end

  class UpdateBrokerStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The Amazon Resource Name (ARN) of the cluster operation.
    member cluster_operation_arn : ::String, "clusterOperationArn"

    define_shape_methods
  end

  class UpdateBrokerTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # The cluster version that you want to change. After this operation
    # completes successfully, the cluster will have a new version.
    member current_version : ::String, "currentVersion", required: true

    # **Required.**
    # The type of Amazon EC2 instances to use for Kafka brokers. For
    # in-place upgrades to Express, use the composite format to initiate
    # mixed mode, the Express instance type to complete the upgrade, or the
    # Standard instance type to rollback.
    member target_instance_type : ::String, "targetInstanceType", required: true

    # Controls automatic topic reassignment when entering mixed broker mode.
    # When set to AUTO, MSK automatically reassigns all topics to the target
    # broker type after adding new brokers. When set to MANUAL (default),
    # customers manage topic reassignment using the StartTopicReassignment
    # API. Only valid when targetInstanceType is a composite mixed-mode
    # value. Must be set to MANUAL before completing the upgrade or rolling
    # back.
    member topic_reassignment : (AWS::Kafka::TopicReassignment | ::String), "topicReassignment", converter: AWS::Kafka::Converters::TopicReassignment

    define_shape_methods
  end

  class UpdateBrokerTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The Amazon Resource Name (ARN) of the cluster operation.
    member cluster_operation_arn : ::String, "clusterOperationArn"

    define_shape_methods
  end

  # Updates an existing channel's destination configuration. You must update
  # the same destination type the channel was created with; the destination
  # type cannot be changed.
  class UpdateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # Updates fields on an Apache Iceberg destination. Use only when the
    # channel was created with an Iceberg destination.
    member iceberg_destination_update : AWS::Kafka::IcebergDestinationUpdate, "icebergDestinationUpdate"

    # Updates fields on an Amazon S3 destination. Use only when the channel
    # was created with an Amazon S3 destination.
    member s3_destination_update : AWS::Kafka::S3DestinationUpdate, "s3DestinationUpdate"

    define_shape_methods
  end

  # Returns the channel ARN and the cluster-operation ARN that tracks the
  # asynchronous update.
  class UpdateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the channel.
    member channel_arn : ::String, "channelArn", required: true

    # The Amazon Resource Name (ARN) of the cluster operation.
    member cluster_operation_arn : ::String, "clusterOperationArn"

    define_shape_methods
  end

  class UpdateClusterConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # Represents the configuration that you want MSK to use for the brokers
    # in a cluster.
    member configuration_info : AWS::Kafka::ConfigurationInfo, "configurationInfo", required: true

    # **Required.**
    # The version of the cluster that needs to be updated.
    member current_version : ::String, "currentVersion", required: true

    define_shape_methods
  end

  class UpdateClusterConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The Amazon Resource Name (ARN) of the cluster operation.
    member cluster_operation_arn : ::String, "clusterOperationArn"

    define_shape_methods
  end

  class UpdateClusterKafkaVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster to be updated.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # The custom configuration that should be applied on the new version of
    # cluster.
    member configuration_info : AWS::Kafka::ConfigurationInfo, "configurationInfo"

    # **Required.**
    # Current cluster version.
    member current_version : ::String, "currentVersion", required: true

    # **Required.**
    # Target Kafka version.
    member target_kafka_version : ::String, "targetKafkaVersion", required: true

    define_shape_methods
  end

  class UpdateClusterKafkaVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The Amazon Resource Name (ARN) of the cluster operation.
    member cluster_operation_arn : ::String, "clusterOperationArn"

    define_shape_methods
  end

  class UpdateConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the configuration.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # The description of the configuration revision.
    member description : ::String, "description"

    # **Required.**
    # Contents of the server.properties file. When using the API, you must
    # ensure that the contents of the file are base64 encoded. When using
    # the AWS Management Console, the SDK, or the AWS CLI, the contents of
    # server.properties can be in plaintext.
    member server_properties : ::Bytes, "serverProperties", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  class UpdateConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the configuration.
    member arn : ::String, "arn"

    # Latest revision of the configuration.
    member latest_revision : AWS::Kafka::ConfigurationRevision, "latestRevision"

    define_shape_methods
  end

  # Request body for UpdateConnectivity.
  class UpdateConnectivityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the configuration.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # Information about the broker access configuration.
    member connectivity_info : AWS::Kafka::ConnectivityInfo, "connectivityInfo"

    # **Required.**
    # The version of the MSK cluster to update. Cluster versions aren't
    # simple numbers. You can describe an MSK cluster to find its version.
    # When this update operation is successful, it generates a new cluster
    # version.
    member current_version : ::String, "currentVersion", required: true

    # Access control settings for zookeeper
    member zookeeper_access : AWS::Kafka::ZookeeperAccess, "zookeeperAccess"

    define_shape_methods
  end

  class UpdateConnectivityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The Amazon Resource Name (ARN) of the cluster operation.
    member cluster_operation_arn : ::String, "clusterOperationArn"

    define_shape_methods
  end

  # Request body for UpdateMonitoring.
  class UpdateMonitoringRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # The version of the MSK cluster to update. Cluster versions aren't
    # simple numbers. You can describe an MSK cluster to find its version.
    # When this update operation is successful, it generates a new cluster
    # version.
    member current_version : ::String, "currentVersion", required: true

    # Specifies which Apache Kafka metrics Amazon MSK gathers and sends to
    # Amazon CloudWatch for this cluster.
    member enhanced_monitoring : (AWS::Kafka::EnhancedMonitoring | ::String), "enhancedMonitoring", converter: AWS::Kafka::Converters::EnhancedMonitoring

    # The settings for open monitoring.
    member open_monitoring : AWS::Kafka::OpenMonitoringInfo, "openMonitoring"

    member logging_info : AWS::Kafka::LoggingInfo, "loggingInfo"

    define_shape_methods
  end

  class UpdateMonitoringResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The Amazon Resource Name (ARN) of the cluster operation.
    member cluster_operation_arn : ::String, "clusterOperationArn"

    define_shape_methods
  end

  class UpdateRebalancingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # The current version of the cluster.
    member current_version : ::String, "currentVersion", required: true

    # **Required.**
    # Specifies if intelligent rebalancing should be turned on for your
    # cluster. The default intelligent rebalancing status is ACTIVE for all
    # new MSK Provisioned clusters that you create with Express brokers.
    member rebalancing : AWS::Kafka::Rebalancing, "rebalancing", required: true

    define_shape_methods
  end

  class UpdateRebalancingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster whose intelligent
    # rebalancing status you've updated.
    member cluster_arn : ::String, "clusterArn"

    # The Amazon Resource Name (ARN) of the cluster operation.
    member cluster_operation_arn : ::String, "clusterOperationArn"

    define_shape_methods
  end

  # Update information relating to replication between a given source and
  # target Kafka cluster.
  class UpdateReplicationInfoRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Updated consumer group replication information.
    member consumer_group_replication : AWS::Kafka::ConsumerGroupReplicationUpdate, "consumerGroupReplication"

    # **Required.**
    # Current replicator version.
    member current_version : ::String, "currentVersion", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the replicator to be updated.
    member replicator_arn : ::String, "ReplicatorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ReplicatorArn"}

    # The ARN of the source Kafka cluster.
    member source_kafka_cluster_arn : ::String, "sourceKafkaClusterArn"

    # The ID of the source Kafka cluster.
    member source_kafka_cluster_id : ::String, "sourceKafkaClusterId"

    # The ARN of the target Kafka cluster.
    member target_kafka_cluster_arn : ::String, "targetKafkaClusterArn"

    # The ID of the target Kafka cluster.
    member target_kafka_cluster_id : ::String, "targetKafkaClusterId"

    # Updated topic replication information.
    member topic_replication : AWS::Kafka::TopicReplicationUpdate, "topicReplication"

    # Configuration for delivering replicator logs to customer destinations.
    member log_delivery : AWS::Kafka::LogDelivery, "logDelivery"

    define_shape_methods
  end

  class UpdateReplicationInfoResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the replicator.
    member replicator_arn : ::String, "replicatorArn"

    # State of the replicator.
    member replicator_state : (AWS::Kafka::ReplicatorState | ::String), "replicatorState", converter: AWS::Kafka::Converters::ReplicatorState

    define_shape_methods
  end

  class UpdateSecurityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Includes all client authentication related information.
    member client_authentication : AWS::Kafka::ClientAuthentication, "clientAuthentication"

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # The version of the MSK cluster to update. Cluster versions aren't
    # simple numbers. You can describe an MSK cluster to find its version.
    # When this update operation is successful, it generates a new cluster
    # version.
    member current_version : ::String, "currentVersion", required: true

    # Includes all encryption-related information.
    member encryption_info : AWS::Kafka::EncryptionInfo, "encryptionInfo"

    define_shape_methods
  end

  class UpdateSecurityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The Amazon Resource Name (ARN) of the cluster operation.
    member cluster_operation_arn : ::String, "clusterOperationArn"

    define_shape_methods
  end

  # Request object for UpdateStorage api. Its used to update the storage
  # attributes for the cluster.
  class UpdateStorageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster to be updated.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # The version of cluster to update from. A successful operation will
    # then generate a new version.
    member current_version : ::String, "currentVersion", required: true

    # EBS volume provisioned throughput information.
    member provisioned_throughput : AWS::Kafka::ProvisionedThroughput, "provisionedThroughput"

    # Controls storage mode for supported storage tiers.
    member storage_mode : (AWS::Kafka::StorageMode | ::String), "storageMode", converter: AWS::Kafka::Converters::StorageMode

    # size of the EBS volume to update.
    member volume_size_gb : ::Int32, "volumeSizeGB"

    define_shape_methods
  end

  class UpdateStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "clusterArn"

    # The Amazon Resource Name (ARN) of the cluster operation.
    member cluster_operation_arn : ::String, "clusterOperationArn"

    define_shape_methods
  end

  class UpdateTopicRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    # **Required.**
    # The name of the topic to update configuration for.
    member topic_name : ::String, "TopicName", ignore_serialize: true, required: true, http: {location: :label, wire: "TopicName"}

    # The new topic configurations encoded as a Base64 string.
    member configs : ::String, "configs"

    # The new total number of partitions for the topic.
    member partition_count : ::Int32, "partitionCount"

    define_shape_methods
  end

  class UpdateTopicResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the topic.
    member topic_arn : ::String, "topicArn"

    # The name of the topic whose configuration was updated.
    member topic_name : ::String, "topicName"

    # The status of the topic update.
    member status : (AWS::Kafka::TopicState | ::String), "status", converter: AWS::Kafka::Converters::TopicState

    define_shape_methods
  end

  # Description of the requester that calls the API operation.
  class UserIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identity type of the requester that calls the API operation.
    member type_ : (AWS::Kafka::UserIdentityType | ::String), "type", converter: AWS::Kafka::Converters::UserIdentityType

    # A unique identifier for the requester that calls the API operation.
    member principal_id : ::String, "principalId"

    define_shape_methods
  end

  # The identity type of the requester that calls the API operation.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::UserIdentityType, UserIdentityType,
    {Awsaccount, "AWSACCOUNT", ""},
    {Awsservice, "AWSSERVICE", ""},
  )

  # The deserialization format applied to Apache Kafka record values.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::ValueConverter, ValueConverter,
    {ByteArray, "BYTE_ARRAY", ""},
    {Json, "JSON", ""},
    {JsonSchemaGsr, "JSON_SCHEMA_GSR", ""},
    {String, "STRING", ""},
  )

  # The configuration of the Amazon VPCs for the cluster.
  class VpcConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IDs of the subnets associated with the cluster.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # The IDs of the security groups associated with the cluster.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    define_shape_methods
  end

  # The VPC connection object.
  class VpcConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that identifies the Vpc Connection.
    member vpc_connection_arn : ::String, "vpcConnectionArn", required: true

    # **Required.**
    # The ARN that identifies the Cluster which the Vpc Connection belongs
    # to.
    member target_cluster_arn : ::String, "targetClusterArn", required: true

    # Creation time of the Vpc Connection.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # Information about the auth scheme of Vpc Connection.
    member authentication : ::String, "authentication"

    # The vpcId that belongs to the Vpc Connection.
    member vpc_id : ::String, "vpcId"

    # State of the Vpc Connection.
    member state : (AWS::Kafka::VpcConnectionState | ::String), "state", converter: AWS::Kafka::Converters::VpcConnectionState

    define_shape_methods
  end

  # Description of the VPC connection.
  class VpcConnectionInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the VPC connection.
    member vpc_connection_arn : ::String, "vpcConnectionArn"

    # The owner of the VPC Connection.
    member owner : ::String, "owner"

    # Description of the requester that calls the API operation.
    member user_identity : AWS::Kafka::UserIdentity, "userIdentity"

    # The time when Amazon MSK creates the VPC Connnection.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Description of the VPC connection.
  class VpcConnectionInfoServerless
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when Amazon MSK creates the VPC Connnection.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The owner of the VPC Connection.
    member owner : ::String, "owner"

    # Description of the requester that calls the API operation.
    member user_identity : AWS::Kafka::UserIdentity, "userIdentity"

    # The Amazon Resource Name (ARN) of the VPC connection.
    member vpc_connection_arn : ::String, "vpcConnectionArn"

    define_shape_methods
  end

  # The state of a VPC connection.
  ::AWS::Core.define_aws_enum(::AWS::Kafka::VpcConnectionState, VpcConnectionState,
    {Creating, "CREATING", ""},
    {Available, "AVAILABLE", ""},
    {Inactive, "INACTIVE", ""},
    {Deactivating, "DEACTIVATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Rejected, "REJECTED", ""},
    {Rejecting, "REJECTING", ""},
  )

  # VPC connectivity access control for brokers.
  class VpcConnectivity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Includes all client authentication information for VPC connectivity.
    member client_authentication : AWS::Kafka::VpcConnectivityClientAuthentication, "clientAuthentication"

    define_shape_methods
  end

  # Includes all client authentication information for VPC connectivity.
  class VpcConnectivityClientAuthentication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # SASL authentication type details for VPC connectivity.
    member sasl : AWS::Kafka::VpcConnectivitySasl, "sasl"

    # TLS authentication type details for VPC connectivity.
    member tls : AWS::Kafka::VpcConnectivityTls, "tls"

    define_shape_methods
  end

  # Details for IAM access control for VPC connectivity.
  class VpcConnectivityIam
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # SASL/IAM authentication is on or off for VPC connectivity.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  # Details for SASL client authentication for VPC connectivity.
  class VpcConnectivitySasl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Details for SASL/SCRAM client authentication for VPC connectivity.
    member scram : AWS::Kafka::VpcConnectivityScram, "scram"

    # Details for SASL/IAM client authentication for VPC connectivity.
    member iam : AWS::Kafka::VpcConnectivityIam, "iam"

    define_shape_methods
  end

  # Details for SASL/SCRAM client authentication for VPC connectivity.
  class VpcConnectivityScram
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # SASL/SCRAM authentication is on or off for VPC connectivity.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  # Details for TLS client authentication for VPC connectivity.
  class VpcConnectivityTls
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # TLS authentication is on or off for VPC connectivity.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  # Access control settings for zookeeper
  class ZookeeperAccess
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Zookeeper Access was on or off for the cluster
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  # Zookeeper node information.
  class ZookeeperNodeInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attached elastic network interface of the broker.
    member attached_eni_id : ::String, "attachedENIId"

    # The virtual private cloud (VPC) IP address of the client.
    member client_vpc_ip_address : ::String, "clientVpcIpAddress"

    # Endpoints for accessing the ZooKeeper.
    member endpoints : ::Array(::String), "endpoints"

    # The role-specific ID for Zookeeper.
    member zookeeper_id : ::Float64, "zookeeperId", converter: AWS::JSON::Float64Converter

    # The version of Zookeeper.
    member zookeeper_version : ::String, "zookeeperVersion"

    define_shape_methods
  end
end
