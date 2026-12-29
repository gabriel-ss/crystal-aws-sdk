require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::RedshiftServerless
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "code"

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # An object that represents the custom domain name association.
  class Association
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The custom domain name’s certificate Amazon resource name (ARN).
    member custom_domain_certificate_arn : ::String, "customDomainCertificateArn"

    # The expiration time for the certificate.
    member custom_domain_certificate_expiry_time : ::Time, "customDomainCertificateExpiryTime", converter: AWS::JSON::DateTimeStringConverter

    # The custom domain name associated with the workgroup.
    member custom_domain_name : ::String, "customDomainName"

    # The name of the workgroup associated with the database.
    member workgroup_name : ::String, "workgroupName"

    define_shape_methods
  end

  # An array of key-value pairs to set for advanced control over Amazon
  # Redshift Serverless.
  class ConfigParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key of the parameter. The options are `auto_mv`, `datestyle`,
    # `enable_case_sensitive_identifier`, `enable_large_strings_opt_in`,
    # `enable_user_activity_logging`, `query_group`, `search_path`,
    # `require_ssl`, `use_fips_ssl`, and either `wlm_json_configuration` or
    # query monitoring metrics that let you define performance boundaries.
    # You can either specify individual query monitoring metrics (such as
    # `max_scan_row_count`, `max_query_execution_time`) or use
    # `wlm_json_configuration` to define query queues with rules, but not
    # both. If you're using `wlm_json_configuration`, the maximum size of
    # `parameterValue` is 8000 characters. For more information about query
    # monitoring rules and available metrics, see [Query monitoring metrics
    # for Amazon Redshift
    # Serverless](https://docs.aws.amazon.com/redshift/latest/dg/cm-c-wlm-query-monitoring-rules.html#cm-c-wlm-query-monitoring-metrics-serverless).
    member parameter_key : ::String, "parameterKey"

    # The value of the parameter to set.
    member parameter_value : ::String, "parameterValue"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The submitted action has conflicts.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class ConvertRecoveryPointToSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the recovery point.
    member recovery_point_id : ::String, "recoveryPointId", required: true

    # **Required.**
    # The name of the snapshot.
    member snapshot_name : ::String, "snapshotName", required: true

    # How long to retain the snapshot.
    member retention_period : ::Int32, "retentionPeriod"

    # An array of [Tag
    # objects](https://docs.aws.amazon.com/redshift-serverless/latest/APIReference/API_Tag.html)
    # to associate with the created snapshot.
    member tags : ::Array(AWS::RedshiftServerless::Tag), "tags"

    define_shape_methods
  end

  class ConvertRecoveryPointToSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The snapshot converted from the recovery point.
    member snapshot : AWS::RedshiftServerless::Snapshot, "snapshot"

    define_shape_methods
  end

  class CreateCustomDomainAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workgroup associated with the database.
    member workgroup_name : ::String, "workgroupName", required: true

    # **Required.**
    # The custom domain name to associate with the workgroup.
    member custom_domain_name : ::String, "customDomainName", required: true

    # **Required.**
    # The custom domain name’s certificate Amazon resource name (ARN).
    member custom_domain_certificate_arn : ::String, "customDomainCertificateArn", required: true

    define_shape_methods
  end

  class CreateCustomDomainAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The custom domain name to associate with the workgroup.
    member custom_domain_name : ::String, "customDomainName"

    # The name of the workgroup associated with the database.
    member workgroup_name : ::String, "workgroupName"

    # The custom domain name’s certificate Amazon resource name (ARN).
    member custom_domain_certificate_arn : ::String, "customDomainCertificateArn"

    # The expiration time for the certificate.
    member custom_domain_certificate_expiry_time : ::Time, "customDomainCertificateExpiryTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class CreateEndpointAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the VPC endpoint. An endpoint name must contain 1-30
    # characters. Valid characters are A-Z, a-z, 0-9, and hyphen(-). The
    # first character must be a letter. The name can't contain two
    # consecutive hyphens or end with a hyphen.
    member endpoint_name : ::String, "endpointName", required: true

    # **Required.**
    # The unique identifers of subnets from which Amazon Redshift Serverless
    # chooses one to deploy a VPC endpoint.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # The name of the workgroup to associate with the VPC endpoint.
    member workgroup_name : ::String, "workgroupName", required: true

    # The unique identifiers of the security group that defines the ports,
    # protocols, and sources for inbound traffic that you are authorizing
    # into your endpoint.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds"

    # The owner Amazon Web Services account for the Amazon Redshift
    # Serverless workgroup.
    member owner_account : ::String, "ownerAccount"

    define_shape_methods
  end

  class CreateEndpointAccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The created VPC endpoint.
    member endpoint : AWS::RedshiftServerless::EndpointAccess, "endpoint"

    define_shape_methods
  end

  class CreateNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the namespace.
    member namespace_name : ::String, "namespaceName", required: true

    # The username of the administrator for the first database created in
    # the namespace.
    member admin_username : ::String, "adminUsername"

    # The password of the administrator for the first database created in
    # the namespace.
    #
    # You can't use `adminUserPassword` if `manageAdminPassword` is true.
    member admin_user_password : ::String, "adminUserPassword"

    # The name of the first database created in the namespace.
    member db_name : ::String, "dbName"

    # The ID of the Amazon Web Services Key Management Service key used to
    # encrypt your data.
    member kms_key_id : ::String, "kmsKeyId"

    # The Amazon Resource Name (ARN) of the IAM role to set as a default in
    # the namespace.
    member default_iam_role_arn : ::String, "defaultIamRoleArn"

    # A list of IAM roles to associate with the namespace.
    member iam_roles : ::Array(::String), "iamRoles"

    # The types of logs the namespace can export. Available export types are
    # `userlog`, `connectionlog`, and `useractivitylog`.
    member log_exports : ::Array((AWS::RedshiftServerless::LogExport | ::String)), "logExports", converter: ::JSON::ArrayConverter(AWS::RedshiftServerless::Converters::LogExport)

    # A list of tag instances.
    member tags : ::Array(AWS::RedshiftServerless::Tag), "tags"

    # If `true`, Amazon Redshift uses Secrets Manager to manage the
    # namespace's admin credentials. You can't use `adminUserPassword` if
    # `manageAdminPassword` is true. If `manageAdminPassword` is false or
    # not set, Amazon Redshift uses `adminUserPassword` for the admin user
    # account's password.
    member manage_admin_password : ::Bool, "manageAdminPassword"

    # The ID of the Key Management Service (KMS) key used to encrypt and
    # store the namespace's admin credentials secret. You can only use this
    # parameter if `manageAdminPassword` is true.
    member admin_password_secret_kms_key_id : ::String, "adminPasswordSecretKmsKeyId"

    # The ARN for the Redshift application that integrates with IAM Identity
    # Center.
    member redshift_idc_application_arn : ::String, "redshiftIdcApplicationArn"

    # The identity configuration for the namespace.
    member identity_configuration : AWS::RedshiftServerless::IdentityConfiguration, "identityConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " namespace_name="
      @namespace_name.inspect(io)
      io << ", admin_username="
      io << "[REDACTED]"
      io << ", admin_user_password="
      io << "[REDACTED]"
      io << ", db_name="
      @db_name.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", default_iam_role_arn="
      @default_iam_role_arn.inspect(io)
      io << ", iam_roles="
      @iam_roles.inspect(io)
      io << ", log_exports="
      @log_exports.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", manage_admin_password="
      @manage_admin_password.inspect(io)
      io << ", admin_password_secret_kms_key_id="
      @admin_password_secret_kms_key_id.inspect(io)
      io << ", redshift_idc_application_arn="
      @redshift_idc_application_arn.inspect(io)
      io << ", identity_configuration="
      @identity_configuration.inspect(io)
      io << ">"
    end
  end

  class CreateNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The created namespace object.
    member namespace : AWS::RedshiftServerless::Namespace, "namespace"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " namespace="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateReservationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of Redshift Processing Units (RPUs) to reserve.
    member capacity : ::Int32, "capacity", required: true

    # **Required.**
    # The ID of the offering associated with the reservation. The offering
    # determines the payment schedule for the reservation.
    member offering_id : ::String, "offeringId", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. This token must be a valid UUIDv4 value. For
    # more information about idempotency, see [Making retries safe with
    # idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateReservationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reservation object that the `CreateReservation` action created.
    member reservation : AWS::RedshiftServerless::Reservation, "reservation"

    define_shape_methods
  end

  class CreateRoleAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the default endpoint. Only
    # `express-default` is supported, and it must be in the same Amazon Web
    # Services account as the caller. The ARN format is
    # `arn:aws-partition:redshift-serverless:region:account-id:workgroup/express/express-default`,
    # for example
    # `arn:aws:redshift-serverless:us-east-1:111122223333:workgroup/express/express-default`.
    member target_arn : ::String, "targetArn", required: true

    # **Required.**
    # The case-sensitive system-defined role to associate the principal
    # with. Valid values are `sys:superuser`, `sys:operator`, `sys:dba`,
    # `sys:secadmin`, and `sys:monitor`. On the express configuration,
    # `sys:operator`, `sys:dba`, and `sys:superuser` give the same
    # permissions.
    member role_type : ::String, "roleType", required: true

    # **Required.**
    # The IAM role or IAM user to associate with the role type, specified by
    # its ARN. The principal must exist and must be in the same Amazon Web
    # Services account as the caller.
    member principal : AWS::RedshiftServerless::PrincipalInput::Type, "principal", converter: AWS::RedshiftServerless::PrincipalInput, required: true

    define_shape_methods
  end

  class CreateRoleAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the default endpoint.
    member target_arn : ::String, "targetArn"

    # The system-defined role the principal is associated with.
    member role_type : ::String, "roleType"

    # The associated principal, including its resolved unique ID.
    member principal : AWS::RedshiftServerless::PrincipalOutput::Type, "principal", converter: AWS::RedshiftServerless::PrincipalOutput

    define_shape_methods
  end

  class CreateScheduledActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scheduled action.
    member scheduled_action_name : ::String, "scheduledActionName", required: true

    # **Required.**
    member target_action : AWS::RedshiftServerless::TargetAction::Type, "targetAction", converter: AWS::RedshiftServerless::TargetAction, required: true

    # **Required.**
    # The schedule for a one-time (at timestamp format) or recurring (cron
    # format) scheduled action. Schedule invocations must be separated by at
    # least one hour. Times are in UTC.
    #
    # - Format of at timestamp is `yyyy-mm-ddThh:mm:ss`. For example,
    #   `2016-03-04T17:27:00`.
    # - Format of cron expression is `(Minutes Hours Day-of-month Month
    #   Day-of-week Year)`. For example, `"(0 10 ? * MON *)"`. For more
    #   information, see [Cron
    #   Expressions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/events/ScheduledEvents.html#CronExpressions)
    #   in the *Amazon CloudWatch Events User Guide*.
    member schedule : AWS::RedshiftServerless::Schedule::Type, "schedule", converter: AWS::RedshiftServerless::Schedule, required: true

    # **Required.**
    # The ARN of the IAM role to assume to run the scheduled action. This
    # IAM role must have permission to run the Amazon Redshift Serverless
    # API operation in the scheduled action. This IAM role must allow the
    # Amazon Redshift scheduler to schedule creating snapshots. (Principal
    # scheduler.redshift.amazonaws.com) to assume permissions on your
    # behalf. For more information about the IAM role to use with the Amazon
    # Redshift scheduler, see [Using Identity-Based Policies for Amazon
    # Redshift](https://docs.aws.amazon.com/redshift/latest/mgmt/redshift-iam-access-control-identity-based.html)
    # in the Amazon Redshift Management Guide
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The name of the namespace for which to create a scheduled action.
    member namespace_name : ::String, "namespaceName", required: true

    # Indicates whether the schedule is enabled. If false, the scheduled
    # action does not trigger. For more information about `state` of the
    # scheduled action, see
    # [ScheduledAction](https://docs.aws.amazon.com/redshift-serverless/latest/APIReference/API_ScheduledAction.html).
    member enabled : ::Bool, "enabled"

    # The description of the scheduled action.
    member scheduled_action_description : ::String, "scheduledActionDescription"

    # The start time in UTC when the schedule is active. Before this time,
    # the scheduled action does not trigger.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time in UTC when the schedule is no longer active. After this
    # time, the scheduled action does not trigger.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateScheduledActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned `ScheduledAction` object that describes the properties of
    # a scheduled action.
    member scheduled_action : AWS::RedshiftServerless::ScheduledActionResponse, "scheduledAction"

    define_shape_methods
  end

  class CreateSnapshotCopyConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the namespace to copy snapshots from.
    member namespace_name : ::String, "namespaceName", required: true

    # **Required.**
    # The destination Amazon Web Services Region that you want to copy
    # snapshots to.
    member destination_region : ::String, "destinationRegion", required: true

    # The retention period of the snapshots that you copy to the destination
    # Amazon Web Services Region.
    member snapshot_retention_period : ::Int32, "snapshotRetentionPeriod"

    # The KMS key to use to encrypt your snapshots in the destination Amazon
    # Web Services Region.
    member destination_kms_key_id : ::String, "destinationKmsKeyId"

    define_shape_methods
  end

  class CreateSnapshotCopyConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The snapshot copy configuration object that is returned.
    member snapshot_copy_configuration : AWS::RedshiftServerless::SnapshotCopyConfiguration, "snapshotCopyConfiguration", required: true

    define_shape_methods
  end

  class CreateSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The namespace to create a snapshot for.
    member namespace_name : ::String, "namespaceName", required: true

    # **Required.**
    # The name of the snapshot.
    member snapshot_name : ::String, "snapshotName", required: true

    # How long to retain the created snapshot.
    member retention_period : ::Int32, "retentionPeriod"

    # An array of [Tag
    # objects](https://docs.aws.amazon.com/redshift-serverless/latest/APIReference/API_Tag.html)
    # to associate with the snapshot.
    member tags : ::Array(AWS::RedshiftServerless::Tag), "tags"

    define_shape_methods
  end

  class CreateSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The created snapshot object.
    member snapshot : AWS::RedshiftServerless::Snapshot, "snapshot"

    define_shape_methods
  end

  # The parameters that you can use to configure a [scheduled
  # action](https://docs.aws.amazon.com/redshift-serverless/latest/APIReference/API_CreateScheduledAction.html)
  # to create a snapshot. For more information about creating a scheduled
  # action, see
  # [CreateScheduledAction](https://docs.aws.amazon.com/redshift-serverless/latest/APIReference/API_CreateScheduledAction.html).
  class CreateSnapshotScheduleActionParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the namespace for which you want to configure a scheduled
    # action to create a snapshot.
    member namespace_name : ::String, "namespaceName", required: true

    # **Required.**
    # A string prefix that is attached to the name of the snapshot created
    # by the scheduled action. The final name of the snapshot is the string
    # prefix appended by the date and time of when the snapshot was created.
    member snapshot_name_prefix : ::String, "snapshotNamePrefix", required: true

    # The retention period of the snapshot created by the scheduled action.
    member retention_period : ::Int32, "retentionPeriod"

    # An array of [Tag
    # objects](https://docs.aws.amazon.com/redshift-serverless/latest/APIReference/API_Tag.html)
    # to associate with the snapshot.
    member tags : ::Array(AWS::RedshiftServerless::Tag), "tags"

    define_shape_methods
  end

  class CreateUsageLimitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Redshift Serverless
    # resource to create the usage limit for.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The type of Amazon Redshift Serverless usage to create a usage limit
    # for.
    member usage_type : (AWS::RedshiftServerless::UsageLimitUsageType | ::String), "usageType", converter: AWS::RedshiftServerless::Converters::UsageLimitUsageType, required: true

    # **Required.**
    # The limit amount. If time-based, this amount is in Redshift Processing
    # Units (RPU) consumed per hour. If data-based, this amount is in
    # terabytes (TB) of data transferred between Regions in cross-account
    # sharing. The value must be a positive number.
    member amount : ::Int64, "amount", required: true

    # The time period that the amount applies to. A weekly period begins on
    # Sunday. The default is monthly.
    member period : (AWS::RedshiftServerless::UsageLimitPeriod | ::String), "period", converter: AWS::RedshiftServerless::Converters::UsageLimitPeriod

    # The action that Amazon Redshift Serverless takes when the limit is
    # reached. The default is log.
    member breach_action : (AWS::RedshiftServerless::UsageLimitBreachAction | ::String), "breachAction", converter: AWS::RedshiftServerless::Converters::UsageLimitBreachAction

    define_shape_methods
  end

  class CreateUsageLimitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned usage limit object.
    member usage_limit : AWS::RedshiftServerless::UsageLimit, "usageLimit"

    define_shape_methods
  end

  class CreateWorkgroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the created workgroup.
    member workgroup_name : ::String, "workgroupName", required: true

    # **Required.**
    # The name of the namespace to associate with the workgroup.
    member namespace_name : ::String, "namespaceName", required: true

    # The base data warehouse capacity of the workgroup in Redshift
    # Processing Units (RPUs).
    member base_capacity : ::Int32, "baseCapacity"

    # The value that specifies whether to turn on enhanced virtual private
    # cloud (VPC) routing, which forces Amazon Redshift Serverless to route
    # traffic through your VPC instead of over the internet.
    member enhanced_vpc_routing : ::Bool, "enhancedVpcRouting"

    # An array of parameters to set for advanced control over a database.
    # The options are `auto_mv`, `datestyle`,
    # `enable_case_sensitive_identifier`, `enable_large_strings_opt_in`,
    # `enable_user_activity_logging`, `query_group`, `search_path`,
    # `require_ssl`, `use_fips_ssl`, and either `wlm_json_configuration` or
    # query monitoring metrics that let you define performance boundaries.
    # You can either specify individual query monitoring metrics (such as
    # `max_scan_row_count`, `max_query_execution_time`) or use
    # `wlm_json_configuration` to define query queues with rules, but not
    # both. If you're using `wlm_json_configuration`, the maximum size of
    # `parameterValue` is 8000 characters. For more information about query
    # monitoring rules and available metrics, see [Query monitoring metrics
    # for Amazon Redshift
    # Serverless](https://docs.aws.amazon.com/redshift/latest/dg/cm-c-wlm-query-monitoring-rules.html#cm-c-wlm-query-monitoring-metrics-serverless).
    member config_parameters : ::Array(AWS::RedshiftServerless::ConfigParameter), "configParameters"

    # An array of security group IDs to associate with the workgroup.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # An array of VPC subnet IDs to associate with the workgroup.
    member subnet_ids : ::Array(::String), "subnetIds"

    # A value that specifies whether the workgroup can be accessed from a
    # public network.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # A array of tag instances.
    member tags : ::Array(AWS::RedshiftServerless::Tag), "tags"

    # The custom port to use when connecting to a workgroup. Valid port
    # ranges are 5431-5455 and 8191-8215. The default is 5439.
    member port : ::Int32, "port"

    # The maximum data-warehouse capacity Amazon Redshift Serverless uses to
    # serve queries. The max capacity is specified in RPUs.
    member max_capacity : ::Int32, "maxCapacity"

    # An object that represents the price performance target settings for
    # the workgroup.
    member price_performance_target : AWS::RedshiftServerless::PerformanceTarget, "pricePerformanceTarget"

    # The IP address type that the workgroup supports. Possible values are
    # `ipv4` and `dualstack`.
    member ip_address_type : ::String, "ipAddressType"

    # An optional parameter for the name of the track for the workgroup. If
    # you don't provide a track name, the workgroup is assigned to the
    # `current` track.
    member track_name : ::String, "trackName"

    # If `true`, allocates additional compute resources for running
    # automatic optimization operations.
    #
    # Default: false
    member extra_compute_for_automatic_optimization : ::Bool, "extraComputeForAutomaticOptimization"

    define_shape_methods
  end

  class CreateWorkgroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The created workgroup object.
    member workgroup : AWS::RedshiftServerless::Workgroup, "workgroup"

    define_shape_methods
  end

  class DeleteCustomDomainAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workgroup associated with the database.
    member workgroup_name : ::String, "workgroupName", required: true

    # **Required.**
    # The custom domain name associated with the workgroup.
    member custom_domain_name : ::String, "customDomainName", required: true

    define_shape_methods
  end

  class DeleteCustomDomainAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteEndpointAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the VPC endpoint to delete.
    member endpoint_name : ::String, "endpointName", required: true

    define_shape_methods
  end

  class DeleteEndpointAccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deleted VPC endpoint.
    member endpoint : AWS::RedshiftServerless::EndpointAccess, "endpoint"

    define_shape_methods
  end

  class DeleteNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the namespace to delete.
    member namespace_name : ::String, "namespaceName", required: true

    # The name of the snapshot to be created before the namespace is
    # deleted.
    member final_snapshot_name : ::String, "finalSnapshotName"

    # How long to retain the final snapshot.
    member final_snapshot_retention_period : ::Int32, "finalSnapshotRetentionPeriod"

    define_shape_methods
  end

  class DeleteNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The deleted namespace object.
    member namespace : AWS::RedshiftServerless::Namespace, "namespace", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " namespace="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the policy to delete.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRoleAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the default endpoint. Only
    # `express-default` is supported, and it must be in the same Amazon Web
    # Services account as the caller. The ARN format is
    # `arn:aws-partition:redshift-serverless:region:account-id:workgroup/express/express-default`,
    # for example
    # `arn:aws:redshift-serverless:us-east-1:111122223333:workgroup/express/express-default`.
    member target_arn : ::String, "targetArn", required: true

    # **Required.**
    # The case-sensitive system-defined role to remove the principal from.
    # Valid values are `sys:superuser`, `sys:operator`, `sys:dba`,
    # `sys:secadmin`, and `sys:monitor`.
    member role_type : ::String, "roleType", required: true

    # **Required.**
    # The IAM role or IAM user to remove from the role type. Specify the ARN
    # used to create the association. The IAM principal doesn't need to
    # exist when you delete the association.
    member principal : AWS::RedshiftServerless::PrincipalInput::Type, "principal", converter: AWS::RedshiftServerless::PrincipalInput, required: true

    define_shape_methods
  end

  class DeleteRoleAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the default endpoint.
    member target_arn : ::String, "targetArn"

    # The system-defined role specified in the request.
    member role_type : ::String, "roleType"

    # The principal from the request. If the request removed an existing
    # association, the response includes its resolved unique ID. If no
    # association existed, the response omits the resolved unique ID.
    member principal : AWS::RedshiftServerless::PrincipalOutput::Type, "principal", converter: AWS::RedshiftServerless::PrincipalOutput

    define_shape_methods
  end

  class DeleteScheduledActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scheduled action to delete.
    member scheduled_action_name : ::String, "scheduledActionName", required: true

    define_shape_methods
  end

  class DeleteScheduledActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deleted scheduled action object.
    member scheduled_action : AWS::RedshiftServerless::ScheduledActionResponse, "scheduledAction"

    define_shape_methods
  end

  class DeleteSnapshotCopyConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the snapshot copy configuration to delete.
    member snapshot_copy_configuration_id : ::String, "snapshotCopyConfigurationId", required: true

    define_shape_methods
  end

  class DeleteSnapshotCopyConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The deleted snapshot copy configuration object.
    member snapshot_copy_configuration : AWS::RedshiftServerless::SnapshotCopyConfiguration, "snapshotCopyConfiguration", required: true

    define_shape_methods
  end

  class DeleteSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the snapshot to be deleted.
    member snapshot_name : ::String, "snapshotName", required: true

    define_shape_methods
  end

  class DeleteSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deleted snapshot object.
    member snapshot : AWS::RedshiftServerless::Snapshot, "snapshot"

    define_shape_methods
  end

  class DeleteUsageLimitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the usage limit to delete.
    member usage_limit_id : ::String, "usageLimitId", required: true

    define_shape_methods
  end

  class DeleteUsageLimitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deleted usage limit object.
    member usage_limit : AWS::RedshiftServerless::UsageLimit, "usageLimit"

    define_shape_methods
  end

  class DeleteWorkgroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workgroup to be deleted.
    member workgroup_name : ::String, "workgroupName", required: true

    define_shape_methods
  end

  class DeleteWorkgroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The deleted workgroup object.
    member workgroup : AWS::RedshiftServerless::Workgroup, "workgroup", required: true

    define_shape_methods
  end

  struct DryRunExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the request was successful, but dry run
  # was enabled so no action was taken.
  class DryRunException < ServiceError
    json_error DryRunExceptionPayload, message: message, message_key: "message"
  end

  # The VPC endpoint object.
  class Endpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DNS address of the VPC endpoint.
    member address : ::String, "address"

    # The port that Amazon Redshift Serverless listens on.
    member port : ::Int32, "port"

    # An array of `VpcEndpoint` objects.
    member vpc_endpoints : ::Array(AWS::RedshiftServerless::VpcEndpoint), "vpcEndpoints"

    define_shape_methods
  end

  # Information about an Amazon Redshift Serverless VPC endpoint.
  class EndpointAccess
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the VPC endpoint.
    member endpoint_name : ::String, "endpointName"

    # The status of the VPC endpoint.
    member endpoint_status : ::String, "endpointStatus"

    # The name of the workgroup associated with the endpoint.
    member workgroup_name : ::String, "workgroupName"

    # The time that the endpoint was created.
    member endpoint_create_time : ::Time, "endpointCreateTime", converter: AWS::JSON::DateTimeStringConverter

    # The port number on which Amazon Redshift Serverless accepts incoming
    # connections.
    member port : ::Int32, "port"

    # The DNS address of the endpoint.
    member address : ::String, "address"

    # The unique identifier of subnets where Amazon Redshift Serverless
    # choose to deploy the VPC endpoint.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The security groups associated with the endpoint.
    member vpc_security_groups : ::Array(AWS::RedshiftServerless::VpcSecurityGroupMembership), "vpcSecurityGroups"

    # The connection endpoint for connecting to Amazon Redshift Serverless.
    member vpc_endpoint : AWS::RedshiftServerless::VpcEndpoint, "vpcEndpoint"

    # The Amazon Resource Name (ARN) of the VPC endpoint.
    member endpoint_arn : ::String, "endpointArn"

    define_shape_methods
  end

  # The configuration of Amazon Redshift Serverless with express
  # configuration.
  class ExpressConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the default endpoint, in the form
    # `arn:aws-partition:redshift-serverless:region:account-id:workgroup/express/express-default`.
    member workgroup_arn : ::String, "workgroupArn"

    # The name of the default endpoint. The value is always
    # `express-default`.
    member workgroup_name : ::String, "workgroupName"

    # An array of parameters that are set for Amazon Redshift Serverless
    # with express configuration. The response includes default values for
    # parameters that you haven't set. Query monitoring rule parameters such
    # as `max_join_row_count` are not returned when they are not set or are
    # set to `-1`. The exception is `max_query_execution_time`, which
    # defaults to `14400`.
    member config_parameters : ::Array(AWS::RedshiftServerless::ConfigParameter), "configParameters"

    # The maximum capacity that Amazon Redshift Serverless with express
    # configuration uses to serve queries, in Redshift Processing Units
    # (RPUs). The response omits this field when no maximum capacity is set.
    # In that case, capacity scales up to 512 RPUs.
    member max_capacity : ::Int32, "maxCapacity"

    # The service-managed regional endpoint that you run queries against, in
    # the form
    # `express-default.express.region.redshift-serverless.amazonaws.com`.
    # The port is always `5439`.
    member endpoint : AWS::RedshiftServerless::Endpoint, "endpoint"

    # The name of the database. The value is always `dev`.
    member db_name : ::String, "dbName"

    # The logging configuration of Amazon Redshift Serverless with express
    # configuration: the audit logs exported to Amazon CloudWatch and the
    # status of publishing system tables to Amazon S3 Tables.
    member logging_configuration : AWS::RedshiftServerless::LoggingConfigurationStatus, "loggingConfiguration"

    define_shape_methods
  end

  # Granularity for S3 Table scoping in Express.
  ::AWS::Core.define_aws_enum(::AWS::RedshiftServerless::ExpressS3TableGranularity, ExpressS3TableGranularity,
    {Workgroup, "workgroup", ""},
    {Account, "account", ""},
  )

  # Describes the state of publishing system tables to Amazon S3 Tables for
  # Amazon Redshift Serverless with express configuration.
  class ExpressS3TablePublishStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system tables currently being published.
    member s3_tables : ::Array(::String), "s3Tables"

    # The identifier of the namespace in the S3 table bucket that holds the
    # published tables.
    member s3_table_namespace : ::String, "s3TableNamespace"

    # The scope currently in effect: `workgroup` (Amazon Redshift Serverless
    # with express configuration) or `account` (the Amazon Web Services
    # account).
    member s3_table_granularity : (AWS::RedshiftServerless::ExpressS3TableGranularity | ::String), "s3TableGranularity", converter: AWS::RedshiftServerless::Converters::ExpressS3TableGranularity

    # `true` when every current and future system table is published, rather
    # than an explicit list of tables.
    member enabled_all : ::Bool, "enabledAll"

    # A map of system table name to the time that table last received data,
    # as an ISO-8601 timestamp. A table that hasn't been ingested yet is
    # absent from the map. Use it to judge data freshness.
    member last_ingestion_times : ::Hash(::String, ::String), "lastIngestionTimes"

    define_shape_methods
  end

  class GetCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the database to get temporary authorization to log on to.
    #
    # Constraints:
    #
    # - Must be 1 to 64 alphanumeric characters or hyphens.
    # - Must contain only uppercase or lowercase letters, numbers,
    #   underscore, plus sign, period (dot), at symbol (@), or hyphen.
    # - The first character must be a letter.
    # - Must not contain a colon ( : ) or slash ( / ).
    # - Cannot be a reserved word. A list of reserved words can be found in
    #   [Reserved
    #   Words](https://docs.aws.amazon.com/redshift/latest/dg/r_pg_keywords.html)
    #   in the Amazon Redshift Database Developer Guide
    member db_name : ::String, "dbName"

    # The number of seconds until the returned temporary password expires.
    # The minimum is 900 seconds, and the maximum is 3600 seconds.
    member duration_seconds : ::Int32, "durationSeconds"

    # The name of the workgroup associated with the database.
    member workgroup_name : ::String, "workgroupName"

    # The custom domain name associated with the workgroup. The custom
    # domain name or the workgroup name must be included in the request.
    member custom_domain_name : ::String, "customDomainName"

    define_shape_methods
  end

  class GetCredentialsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A database user name that is authorized to log on to the database
    # `DbName` using the password `DbPassword`. If the specified `DbUser`
    # exists in the database, the new user name has the same database
    # privileges as the the user named in `DbUser`. By default, the user is
    # added to PUBLIC.
    member db_user : ::String, "dbUser"

    # A temporary password that authorizes the user name returned by
    # `DbUser` to log on to the database `DbName`.
    member db_password : ::String, "dbPassword"

    # The date and time the password in `DbPassword` expires.
    member expiration : ::Time, "expiration", converter: AWS::JSON::EpochSecondsConverter

    # The date and time of when the `DbUser` and `DbPassword` authorization
    # refreshes.
    member next_refresh_time : ::Time, "nextRefreshTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " db_user="
      io << "[REDACTED]"
      io << ", db_password="
      io << "[REDACTED]"
      io << ", expiration="
      @expiration.inspect(io)
      io << ", next_refresh_time="
      @next_refresh_time.inspect(io)
      io << ">"
    end
  end

  class GetCustomDomainAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The custom domain name associated with the workgroup.
    member custom_domain_name : ::String, "customDomainName", required: true

    # **Required.**
    # The name of the workgroup associated with the database.
    member workgroup_name : ::String, "workgroupName", required: true

    define_shape_methods
  end

  class GetCustomDomainAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The custom domain name associated with the workgroup.
    member custom_domain_name : ::String, "customDomainName"

    # The name of the workgroup associated with the database.
    member workgroup_name : ::String, "workgroupName"

    # The custom domain name’s certificate Amazon resource name (ARN).
    member custom_domain_certificate_arn : ::String, "customDomainCertificateArn"

    # The expiration time for the certificate.
    member custom_domain_certificate_expiry_time : ::Time, "customDomainCertificateExpiryTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetEndpointAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the VPC endpoint to return information for.
    member endpoint_name : ::String, "endpointName", required: true

    define_shape_methods
  end

  class GetEndpointAccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned VPC endpoint.
    member endpoint : AWS::RedshiftServerless::EndpointAccess, "endpoint"

    define_shape_methods
  end

  class GetExpressConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetExpressConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration of Amazon Redshift Serverless with express
    # configuration.
    member express_configuration : AWS::RedshiftServerless::ExpressConfiguration, "expressConfiguration", required: true

    define_shape_methods
  end

  class GetIdentityCenterAuthTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of workgroup names for which to generate the Identity Center
    # authentication token.
    #
    # Constraints:
    #
    # - Must contain between 1 and 20 workgroup names.
    # - Each workgroup name must be a valid Amazon Redshift Serverless
    #   workgroup identifier.
    # - All specified workgroups must have Identity Center integration
    #   enabled.
    member workgroup_names : ::Array(::String), "workgroupNames", required: true

    define_shape_methods
  end

  class GetIdentityCenterAuthTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Identity Center authentication token that can be used to access
    # data in the specified workgroups.
    #
    # This token contains the Identity Center identity information and is
    # encrypted for secure transmission.
    member token : ::String, "token"

    # The date and time when the Identity Center authentication token
    # expires.
    #
    # After this time, a new token must be requested for continued access.
    member expiration_time : ::Time, "expirationTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " token="
      io << "[REDACTED]"
      io << ", expiration_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the namespace to retrieve information for.
    member namespace_name : ::String, "namespaceName", required: true

    define_shape_methods
  end

  class GetNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The returned namespace object.
    member namespace : AWS::RedshiftServerless::Namespace, "namespace", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " namespace="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetRecoveryPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the recovery point to return information for.
    member recovery_point_id : ::String, "recoveryPointId", required: true

    define_shape_methods
  end

  class GetRecoveryPointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned recovery point object.
    member recovery_point : AWS::RedshiftServerless::RecoveryPoint, "recoveryPoint"

    define_shape_methods
  end

  class GetReservationOfferingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the offering..
    member offering_id : ::String, "offeringId", required: true

    define_shape_methods
  end

  class GetReservationOfferingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The returned reservation offering. The offering determines the payment
    # schedule for the reservation.
    member reservation_offering : AWS::RedshiftServerless::ReservationOffering, "reservationOffering", required: true

    define_shape_methods
  end

  class GetReservationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the reservation to retrieve.
    member reservation_id : ::String, "reservationId", required: true

    define_shape_methods
  end

  class GetReservationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The returned reservation object.
    member reservation : AWS::RedshiftServerless::Reservation, "reservation", required: true

    define_shape_methods
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to return.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned resource policy.
    member resource_policy : AWS::RedshiftServerless::ResourcePolicy, "resourcePolicy"

    define_shape_methods
  end

  class GetScheduledActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scheduled action.
    member scheduled_action_name : ::String, "scheduledActionName", required: true

    define_shape_methods
  end

  class GetScheduledActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned scheduled action object.
    member scheduled_action : AWS::RedshiftServerless::ScheduledActionResponse, "scheduledAction"

    define_shape_methods
  end

  class GetSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the snapshot to return.
    member snapshot_name : ::String, "snapshotName"

    # The owner Amazon Web Services account of a snapshot shared with
    # another user.
    member owner_account : ::String, "ownerAccount"

    # The Amazon Resource Name (ARN) of the snapshot to return.
    member snapshot_arn : ::String, "snapshotArn"

    define_shape_methods
  end

  class GetSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned snapshot object.
    member snapshot : AWS::RedshiftServerless::Snapshot, "snapshot"

    define_shape_methods
  end

  class GetTableRestoreStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the `RestoreTableFromSnapshot` request to return status for.
    member table_restore_request_id : ::String, "tableRestoreRequestId", required: true

    define_shape_methods
  end

  class GetTableRestoreStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned `TableRestoreStatus` object that contains information
    # about the status of your `RestoreTableFromSnapshot` request.
    member table_restore_status : AWS::RedshiftServerless::TableRestoreStatus, "tableRestoreStatus"

    define_shape_methods
  end

  class GetTrackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the track of which its version is fetched.
    member track_name : ::String, "trackName", required: true

    define_shape_methods
  end

  class GetTrackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version of the specified track.
    member track : AWS::RedshiftServerless::ServerlessTrack, "track"

    define_shape_methods
  end

  class GetUsageLimitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the usage limit to return information for.
    member usage_limit_id : ::String, "usageLimitId", required: true

    define_shape_methods
  end

  class GetUsageLimitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned usage limit object.
    member usage_limit : AWS::RedshiftServerless::UsageLimit, "usageLimit"

    define_shape_methods
  end

  class GetWorkgroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workgroup to return information for.
    member workgroup_name : ::String, "workgroupName", required: true

    define_shape_methods
  end

  class GetWorkgroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The returned workgroup object.
    member workgroup : AWS::RedshiftServerless::Workgroup, "workgroup", required: true

    define_shape_methods
  end

  # An IAM role or IAM user, identified by its ARN.
  class IamPrincipalInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM role or IAM user. The principal must be in the same
    # account as the caller.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  # An IAM role or IAM user in a role association.
  class IamPrincipalOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM role or IAM user.
    member arn : ::String, "arn", required: true

    # The unique ID that IAM assigned to the principal. Amazon Redshift
    # looks up this ID from the principal ARN when it creates the
    # association. Role IDs begin with `AROA`, and user IDs begin with
    # `AIDA`. The association is tied to this ID. A deleted and recreated
    # IAM principal with the same ARN doesn't inherit the previous
    # principal's association. The response omits this field when an
    # idempotent `DeleteRoleAssociation` request finds no existing
    # association.
    member resolved_unique_id : ::String, "resolvedUniqueId"

    define_shape_methods
  end

  # The identity configuration of a namespace.
  class IdentityConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identity federation setting for the namespace, which controls how
    # a TIP for IAM federated user's login is handled.
    member identity_federation : AWS::RedshiftServerless::IdentityFederationSetting, "identityFederation"

    # The system roles federation setting for the namespace, which controls
    # the Amazon Redshift system-defined roles that an identity provider
    # (IdP) group can grant.
    member system_roles_federation : AWS::RedshiftServerless::SystemRolesFederationSetting, "systemRolesFederation"

    define_shape_methods
  end

  # The identity federation mode, which determines how a TIP for IAM
  # federated user's login is handled.
  #
  # Valid values are:
  #
  # - `DEFAULT` – Preserves existing IAM role-based access and records the
  #   IAM federated user's subject in
  #   [STL_CONNECTION_LOG](https://docs.aws.amazon.com/redshift/latest/dg/r_STL_CONNECTION_LOG.html).
  #   If the IAM role has no database user, the federated user logs in as
  #   the database user with the same name, which is created if it doesn't
  #   exist. The login fails if that database user exists but is not enabled
  #   for federation. Does not associate IdP groups with database roles.
  # - `FEDERATED` – Logs the IAM federated user in as the database user
  #   with the same name, or creates that user if none exists. Does not
  #   associate IdP groups with database roles.
  # - `FEDERATED_WITH_GROUPS` – Everything in `FEDERATED`. In addition,
  #   associates each IdP group with the existing database role with the
  #   same name. Associates a group with a system-defined role only if the
  #   system roles federation setting allows it.
  ::AWS::Core.define_aws_enum(::AWS::RedshiftServerless::IdentityFederationMode, IdentityFederationMode,
    {Default, "DEFAULT", ""},
    {Federated, "FEDERATED", ""},
    {FederatedWithGroups, "FEDERATED_WITH_GROUPS", ""},
  )

  # The identity federation setting for a namespace, which controls how a
  # TIP for IAM federated user's login is handled, and whether it is
  # inherited from the account.
  class IdentityFederationSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identity federation mode for the namespace, which determines how a
    # TIP for IAM federated user's login is handled.
    #
    # Valid values are:
    #
    # - `DEFAULT` – Preserves existing IAM role-based access and records
    #   the IAM federated user's subject in
    #   [STL_CONNECTION_LOG](https://docs.aws.amazon.com/redshift/latest/dg/r_STL_CONNECTION_LOG.html).
    #   If the IAM role has no database user, the federated user logs in as
    #   the database user with the same name, which is created if it doesn't
    #   exist. The login fails if that database user exists but is not
    #   enabled for federation. Does not associate IdP groups with database
    #   roles.
    # - `FEDERATED` – Logs the IAM federated user in as the database user
    #   with the same name, or creates that user if none exists. Does not
    #   associate IdP groups with database roles.
    # - `FEDERATED_WITH_GROUPS` – Everything in `FEDERATED`. In addition,
    #   associates each IdP group with the existing database role with the
    #   same name. Associates a group with a system-defined role only if the
    #   system roles federation setting allows it.
    member mode : (AWS::RedshiftServerless::IdentityFederationMode | ::String), "mode", converter: AWS::RedshiftServerless::Converters::IdentityFederationMode

    # Whether the identity federation mode is inherited from the account. If
    # `false`, the account-level mode is overridden for this namespace.
    member inherited : ::Bool, "inherited"

    define_shape_methods
  end

  struct InsufficientCapacityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # There is an insufficient capacity to perform the action.
  class InsufficientCapacityException < ServiceError
    json_error InsufficientCapacityExceptionPayload, message: message, message_key: "message"
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error, exception
  # or failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidPaginationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The provided pagination token is invalid.
  class InvalidPaginationException < ServiceError
    json_error InvalidPaginationExceptionPayload, message: message, message_key: "message"
  end

  struct Ipv6CidrBlockNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # There are no subnets in your VPC with associated IPv6 CIDR blocks. To
  # use dual-stack mode, associate an IPv6 CIDR block with each subnet in
  # your VPC.
  class Ipv6CidrBlockNotFoundException < ServiceError
    json_error Ipv6CidrBlockNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::RedshiftServerless::LakehouseIdcRegistration, LakehouseIdcRegistration,
    {Associate, "Associate", ""},
    {Disassociate, "Disassociate", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::RedshiftServerless::LakehouseRegistration, LakehouseRegistration,
    {Register, "Register", ""},
    {Deregister, "Deregister", ""},
  )

  class ListCustomDomainAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to display the next page of results.
    member max_results : ::Int32, "maxResults"

    # The custom domain name associated with the workgroup.
    member custom_domain_name : ::String, "customDomainName"

    # The custom domain name’s certificate Amazon resource name (ARN).
    member custom_domain_certificate_arn : ::String, "customDomainCertificateArn"

    define_shape_methods
  end

  class ListCustomDomainAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    # A list of Association objects.
    member associations : ::Array(AWS::RedshiftServerless::Association), "associations"

    define_shape_methods
  end

  class ListEndpointAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If your initial `ListEndpointAccess` operation returns a `nextToken`,
    # you can include the returned `nextToken` in following
    # `ListEndpointAccess` operations, which returns results in the next
    # page.
    member next_token : ::String, "nextToken"

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to display the next page of results.
    member max_results : ::Int32, "maxResults"

    # The name of the workgroup associated with the VPC endpoint to return.
    member workgroup_name : ::String, "workgroupName"

    # The unique identifier of the virtual private cloud with access to
    # Amazon Redshift Serverless.
    member vpc_id : ::String, "vpcId"

    # The owner Amazon Web Services account for the Amazon Redshift
    # Serverless workgroup.
    member owner_account : ::String, "ownerAccount"

    define_shape_methods
  end

  class ListEndpointAccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The returned VPC endpoints.
    member endpoints : ::Array(AWS::RedshiftServerless::EndpointAccess), "endpoints", required: true

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListManagedWorkgroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the managed workgroup in the Glue
    # Data Catalog.
    member source_arn : ::String, "sourceArn"

    # If your initial ListManagedWorkgroups operation returns a nextToken,
    # you can include the returned nextToken in following
    # ListManagedWorkgroups operations, which returns results in the next
    # page.
    member next_token : ::String, "nextToken"

    # An optional parameter that specifies the maximum number of results to
    # return. You can use nextToken to display the next page of results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListManagedWorkgroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If nextToken is returned, there are more results available. The value
    # of nextToken is a unique pagination token for each page. To retrieve
    # the next page, make the call again using the returned token.
    member next_token : ::String, "nextToken"

    # The returned array of managed workgroups.
    member managed_workgroups : ::Array(AWS::RedshiftServerless::ManagedWorkgroupListItem), "managedWorkgroups"

    define_shape_methods
  end

  class ListNamespacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If your initial `ListNamespaces` operation returns a `nextToken`, you
    # can include the returned `nextToken` in following `ListNamespaces`
    # operations, which returns results in the next page.
    member next_token : ::String, "nextToken"

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to display the next page of results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListNamespacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of returned namespaces.
    member namespaces : ::Array(AWS::RedshiftServerless::Namespace), "namespaces", required: true

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " namespaces="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListRecoveryPointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If your initial `ListRecoveryPoints` operation returns a `nextToken`,
    # you can include the returned `nextToken` in following
    # `ListRecoveryPoints` operations, which returns results in the next
    # page.
    member next_token : ::String, "nextToken"

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to display the next page of results.
    member max_results : ::Int32, "maxResults"

    # The time when the recovery point's creation was initiated.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when creation of the recovery point finished.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of the namespace to list recovery points for.
    member namespace_name : ::String, "namespaceName"

    # The Amazon Resource Name (ARN) of the namespace from which to list
    # recovery points.
    member namespace_arn : ::String, "namespaceArn"

    define_shape_methods
  end

  class ListRecoveryPointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned recovery point objects.
    member recovery_points : ::Array(AWS::RedshiftServerless::RecoveryPoint), "recoveryPoints"

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListReservationOfferingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "nextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListReservationOfferingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The returned list of reservation offerings.
    member reservation_offerings_list : ::Array(AWS::RedshiftServerless::ReservationOffering), "reservationOfferingsList", required: true

    # The token to use when requesting the next set of items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListReservationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "nextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListReservationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The serverless reservations returned by the request.
    member reservations_list : ::Array(AWS::RedshiftServerless::Reservation), "reservationsList", required: true

    # The token to use when requesting the next set of items.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRoleAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the default endpoint. Only
    # `express-default` is supported, and it must be in the same Amazon Web
    # Services account as the caller. The ARN format is
    # `arn:aws-partition:redshift-serverless:region:account-id:workgroup/express/express-default`,
    # for example
    # `arn:aws:redshift-serverless:us-east-1:111122223333:workgroup/express/express-default`.
    member target_arn : ::String, "targetArn", required: true

    # The case-sensitive system-defined role to list principals for. Valid
    # values are `sys:superuser`, `sys:operator`, `sys:dba`, `sys:secadmin`,
    # and `sys:monitor`. When omitted, returns all existing role
    # associations for the target, grouped by role type.
    member role_type : ::String, "roleType"

    define_shape_methods
  end

  class ListRoleAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The existing role associations, grouped by role type. The list is
    # empty when no associations match the request.
    member role_associations : ::Array(AWS::RedshiftServerless::RoleAssociationEntry), "roleAssociations", required: true

    # The Amazon Resource Name (ARN) of the default endpoint.
    member target_arn : ::String, "targetArn"

    define_shape_methods
  end

  class ListScheduledActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    # An optional parameter that specifies the maximum number of results to
    # return. Use `nextToken` to display the next page of results.
    member max_results : ::Int32, "maxResults"

    # The name of namespace associated with the scheduled action to
    # retrieve.
    member namespace_name : ::String, "namespaceName"

    define_shape_methods
  end

  class ListScheduledActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If nextToken is returned, there are more results available. The value
    # of nextToken is a unique pagination token for each page. Make the call
    # again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    # All of the returned scheduled action association objects.
    member scheduled_actions : ::Array(AWS::RedshiftServerless::ScheduledActionAssociation), "scheduledActions"

    define_shape_methods
  end

  class ListSnapshotCopyConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The namespace from which to list all snapshot copy configurations.
    member namespace_name : ::String, "namespaceName"

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to display the next page of results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListSnapshotCopyConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # All of the returned snapshot copy configurations.
    member snapshot_copy_configurations : ::Array(AWS::RedshiftServerless::SnapshotCopyConfiguration), "snapshotCopyConfigurations", required: true

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSnapshotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to display the next page of results.
    member max_results : ::Int32, "maxResults"

    # The namespace from which to list all snapshots.
    member namespace_name : ::String, "namespaceName"

    # The Amazon Resource Name (ARN) of the namespace from which to list all
    # snapshots.
    member namespace_arn : ::String, "namespaceArn"

    # The owner Amazon Web Services account of the snapshot.
    member owner_account : ::String, "ownerAccount"

    # The time when the creation of the snapshot was initiated.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp showing when the snapshot creation finished.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class ListSnapshotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    # All of the returned snapshot objects.
    member snapshots : ::Array(AWS::RedshiftServerless::Snapshot), "snapshots"

    define_shape_methods
  end

  class ListTableRestoreStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If your initial `ListTableRestoreStatus` operation returns a
    # nextToken, you can include the returned `nextToken` in following
    # `ListTableRestoreStatus` operations. This will return results on the
    # next page.
    member next_token : ::String, "nextToken"

    # An optional parameter that specifies the maximum number of results to
    # return. You can use nextToken to display the next page of results.
    member max_results : ::Int32, "maxResults"

    # The namespace from which to list all of the statuses of
    # `RestoreTableFromSnapshot` operations .
    member namespace_name : ::String, "namespaceName"

    # The workgroup from which to list all of the statuses of
    # `RestoreTableFromSnapshot` operations.
    member workgroup_name : ::String, "workgroupName"

    define_shape_methods
  end

  class ListTableRestoreStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If your initial `ListTableRestoreStatus` operation returns a
    # `nextToken`, you can include the returned `nextToken` in following
    # `ListTableRestoreStatus` operations. This will returns results on the
    # next page.
    member next_token : ::String, "nextToken"

    # The array of returned `TableRestoreStatus` objects.
    member table_restore_statuses : ::Array(AWS::RedshiftServerless::TableRestoreStatus), "tableRestoreStatuses"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to list tags for.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map of the key-value pairs assigned to the resource.
    member tags : ::Array(AWS::RedshiftServerless::Tag), "tags"

    define_shape_methods
  end

  class ListTracksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If your initial `ListTracksRequest` operation returns a `nextToken`,
    # you can include the returned `nextToken` in following
    # `ListTracksRequest` operations, which returns results in the next
    # page.
    member next_token : ::String, "nextToken"

    # The maximum number of response records to return in each call. If the
    # number of remaining response records exceeds the specified MaxRecords
    # value, a value is returned in a marker field of the response. You can
    # retrieve the next set of records by retrying the command with the
    # returned marker value.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListTracksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned tracks.
    member tracks : ::Array(AWS::RedshiftServerless::ServerlessTrack), "tracks"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListUsageLimitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) associated with the resource whose
    # usage limits you want to list.
    member resource_arn : ::String, "resourceArn"

    # The Amazon Redshift Serverless feature whose limits you want to see.
    member usage_type : (AWS::RedshiftServerless::UsageLimitUsageType | ::String), "usageType", converter: AWS::RedshiftServerless::Converters::UsageLimitUsageType

    # If your initial `ListUsageLimits` operation returns a `nextToken`, you
    # can include the returned `nextToken` in following `ListUsageLimits`
    # operations, which returns results in the next page.
    member next_token : ::String, "nextToken"

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results. The
    # default is 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListUsageLimitsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of returned usage limit objects.
    member usage_limits : ::Array(AWS::RedshiftServerless::UsageLimit), "usageLimits"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkgroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If your initial ListWorkgroups operation returns a `nextToken`, you
    # can include the returned `nextToken` in following ListNamespaces
    # operations, which returns results in the next page.
    member next_token : ::String, "nextToken"

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to display the next page of results.
    member max_results : ::Int32, "maxResults"

    # The owner Amazon Web Services account for the Amazon Redshift
    # Serverless workgroup.
    member owner_account : ::String, "ownerAccount"

    define_shape_methods
  end

  class ListWorkgroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The returned array of workgroups.
    member workgroups : ::Array(AWS::RedshiftServerless::Workgroup), "workgroups", required: true

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. To
    # retrieve the next page, make the call again using the returned token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Destination type for log publishing.
  ::AWS::Core.define_aws_enum(::AWS::RedshiftServerless::LogDestinationType, LogDestinationType,
    {S3Table, "s3table", ""},
    {Cloudwatch, "cloudwatch", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::RedshiftServerless::LogExport, LogExport,
    {UserActivityLog, "useractivitylog", ""},
    {UserLog, "userlog", ""},
    {ConnectionLog, "connectionlog", ""},
  )

  # Specifies a change to the logging configuration of Amazon Redshift
  # Serverless with express configuration. `logDestinationType` selects the
  # destination. When it is `s3table`, the S3 Tables members apply. Omit
  # `logExports` in this case. When it is `cloudwatch` or omitted,
  # `logExports` is required. Omit the S3 Tables members in this case.
  class LoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The types of logs to export to Amazon CloudWatch. Available export
    # types are `userlog`, `connectionlog`, and `useractivitylog`. Specify
    # an empty list to stop exporting logs. Required when
    # `logDestinationType` is `cloudwatch` or omitted. Can't be specified
    # when `logDestinationType` is `s3table`.
    member log_exports : ::Array((AWS::RedshiftServerless::LogExport | ::String)), "logExports", converter: ::JSON::ArrayConverter(AWS::RedshiftServerless::Converters::LogExport)

    # The destination for the log data. Valid values:
    #
    # - `cloudwatch` - Exports audit logs to Amazon CloudWatch. This is the
    #   default.
    # - `s3table` - Publishes system tables to Amazon S3 Tables.
    member log_destination_type : (AWS::RedshiftServerless::LogDestinationType | ::String), "logDestinationType", converter: AWS::RedshiftServerless::Converters::LogDestinationType

    # Whether to enable or disable publishing system tables to Amazon S3
    # Tables. Valid values are `Enable` and `Disable`, and they are
    # case-sensitive. When omitted, defaults to `Enable`. Valid only when
    # `logDestinationType` is `s3table`.
    member s3_table_action : (AWS::RedshiftServerless::S3TableAction | ::String), "s3TableAction", converter: AWS::RedshiftServerless::Converters::S3TableAction

    # The system tables to publish (on enable) or to stop publishing (on
    # disable). Each value is either a system table view name that begins
    # with `sys_` or the keyword `all`, in lowercase. Omitting this field,
    # passing an empty list, or including `all` each select every current
    # and future system table. Each name must be 1-128 characters, and the
    # list can contain up to 256 names. Valid only when `logDestinationType`
    # is `s3table`.
    member s3_table_names : ::Array(::String), "s3TableNames"

    # The identifier of the Key Management Service key used to encrypt the
    # published Amazon S3 Tables data. When omitted, the data is encrypted
    # with SSE-S3 (Amazon S3 managed keys). Valid only when
    # `logDestinationType` is `s3table`.
    member s3_table_kms_key_id : ::String, "s3TableKmsKeyId"

    # The scope of the Amazon S3 Tables destination. Valid only when
    # `logDestinationType` is `s3table`. Valid values are case-sensitive:
    #
    # - `workgroup` - Scopes the published tables to Amazon Redshift
    #   Serverless with express configuration. This is the default.
    # - `account` - Scopes the published tables to the Amazon Web Services
    #   account.
    member s3_table_granularity : (AWS::RedshiftServerless::ExpressS3TableGranularity | ::String), "s3TableGranularity", converter: AWS::RedshiftServerless::Converters::ExpressS3TableGranularity

    define_shape_methods
  end

  # The current logging configuration of Amazon Redshift Serverless with
  # express configuration.
  class LoggingConfigurationStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The types of logs exported to Amazon CloudWatch for Amazon Redshift
    # Serverless with express configuration. An empty list means no logs are
    # exported.
    member log_exports : ::Array((AWS::RedshiftServerless::LogExport | ::String)), "logExports", converter: ::JSON::ArrayConverter(AWS::RedshiftServerless::Converters::LogExport)

    # The current status of publishing system tables to Amazon S3 Tables.
    # This field is present only when publishing to S3 Tables is configured.
    # An `UpdateExpressConfiguration` response includes it only when the
    # request enables publishing to S3 Tables. To read the status after any
    # other update, call `GetExpressConfiguration`.
    member s3_table_publish_status : AWS::RedshiftServerless::ExpressS3TablePublishStatus, "s3TablePublishStatus"

    define_shape_methods
  end

  # A collection of Amazon Redshift compute resources managed by Glue.
  class ManagedWorkgroupListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the managed workgroup.
    member managed_workgroup_name : ::String, "managedWorkgroupName"

    # The unique identifier of the managed workgroup.
    member managed_workgroup_id : ::String, "managedWorkgroupId"

    # The Amazon Resource Name (ARN) for the managed workgroup in the Glue
    # Data Catalog.
    member source_arn : ::String, "sourceArn"

    # The status of the managed workgroup.
    member status : (AWS::RedshiftServerless::ManagedWorkgroupStatus | ::String), "status", converter: AWS::RedshiftServerless::Converters::ManagedWorkgroupStatus

    # The creation date of the managed workgroup.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RedshiftServerless::ManagedWorkgroupStatus, ManagedWorkgroupStatus,
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Modifying, "MODIFYING", ""},
    {Available, "AVAILABLE", ""},
    {NotAvailable, "NOT_AVAILABLE", ""},
  )

  # A collection of database objects and users.
  class Namespace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) associated with a namespace.
    member namespace_arn : ::String, "namespaceArn"

    # The unique identifier of a namespace.
    member namespace_id : ::String, "namespaceId"

    # The name of the namespace. Must be between 3-64 alphanumeric
    # characters in lowercase, and it cannot be a reserved word. A list of
    # reserved words can be found in [Reserved
    # Words](https://docs.aws.amazon.com/redshift/latest/dg/r_pg_keywords.html)
    # in the Amazon Redshift Database Developer Guide.
    member namespace_name : ::String, "namespaceName"

    # The username of the administrator for the first database created in
    # the namespace.
    member admin_username : ::String, "adminUsername"

    # The name of the first database created in the namespace.
    member db_name : ::String, "dbName"

    # The ID of the Amazon Web Services Key Management Service key used to
    # encrypt your data.
    member kms_key_id : ::String, "kmsKeyId"

    # The Amazon Resource Name (ARN) of the IAM role to set as a default in
    # the namespace.
    member default_iam_role_arn : ::String, "defaultIamRoleArn"

    # A list of IAM roles to associate with the namespace.
    member iam_roles : ::Array(::String), "iamRoles"

    # The types of logs the namespace can export. Available export types are
    # User log, Connection log, and User activity log.
    member log_exports : ::Array((AWS::RedshiftServerless::LogExport | ::String)), "logExports", converter: ::JSON::ArrayConverter(AWS::RedshiftServerless::Converters::LogExport)

    # The status of the namespace.
    member status : (AWS::RedshiftServerless::NamespaceStatus | ::String), "status", converter: AWS::RedshiftServerless::Converters::NamespaceStatus

    # The date of when the namespace was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::DateTimeStringConverter

    # The Amazon Resource Name (ARN) for the namespace's admin user
    # credentials secret.
    member admin_password_secret_arn : ::String, "adminPasswordSecretArn"

    # The ID of the Key Management Service (KMS) key used to encrypt and
    # store the namespace's admin credentials secret.
    member admin_password_secret_kms_key_id : ::String, "adminPasswordSecretKmsKeyId"

    # The status of the lakehouse registration for the namespace. Indicates
    # whether the namespace is successfully registered with Amazon Redshift
    # federated permissions.
    member lakehouse_registration_status : ::String, "lakehouseRegistrationStatus"

    # The Amazon Resource Name (ARN) of the Glue Data Catalog associated
    # with the namespace enabled with Amazon Redshift federated permissions.
    member catalog_arn : ::String, "catalogArn"

    # The current Amazon S3 Tables log-publishing status for the namespace.
    # Not returned when S3 Tables publishing has never been configured for
    # the namespace.
    member s3_table_publish_status : AWS::RedshiftServerless::S3TablePublishStatus, "s3TablePublishStatus"

    # The identity configuration of the namespace.
    member identity_configuration : AWS::RedshiftServerless::IdentityConfiguration, "identityConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " namespace_arn="
      @namespace_arn.inspect(io)
      io << ", namespace_id="
      @namespace_id.inspect(io)
      io << ", namespace_name="
      @namespace_name.inspect(io)
      io << ", admin_username="
      io << "[REDACTED]"
      io << ", db_name="
      @db_name.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", default_iam_role_arn="
      @default_iam_role_arn.inspect(io)
      io << ", iam_roles="
      @iam_roles.inspect(io)
      io << ", log_exports="
      @log_exports.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ", admin_password_secret_arn="
      @admin_password_secret_arn.inspect(io)
      io << ", admin_password_secret_kms_key_id="
      @admin_password_secret_kms_key_id.inspect(io)
      io << ", lakehouse_registration_status="
      @lakehouse_registration_status.inspect(io)
      io << ", catalog_arn="
      @catalog_arn.inspect(io)
      io << ", s3_table_publish_status="
      @s3_table_publish_status.inspect(io)
      io << ", identity_configuration="
      @identity_configuration.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::RedshiftServerless::NamespaceStatus, NamespaceStatus,
    {Available, "AVAILABLE", ""},
    {Modifying, "MODIFYING", ""},
    {Deleting, "DELETING", ""},
  )

  # Contains information about a network interface in an Amazon Redshift
  # Serverless managed VPC endpoint.
  class NetworkInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the network interface.
    member network_interface_id : ::String, "networkInterfaceId"

    # The unique identifier of the subnet.
    member subnet_id : ::String, "subnetId"

    # The IPv4 address of the network interface within the subnet.
    member private_ip_address : ::String, "privateIpAddress"

    # The availability Zone.
    member availability_zone : ::String, "availabilityZone"

    # The IPv6 address of the network interface within the subnet.
    member ipv6_address : ::String, "ipv6Address"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RedshiftServerless::OfferingType, OfferingType,
    {AllUpfront, "ALL_UPFRONT", ""},
    {NoUpfront, "NO_UPFRONT", ""},
  )

  # An object that represents the price performance target settings for the
  # workgroup.
  class PerformanceTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether the price performance target is enabled for the workgroup.
    member status : (AWS::RedshiftServerless::PerformanceTargetStatus | ::String), "status", converter: AWS::RedshiftServerless::Converters::PerformanceTargetStatus

    # The target price performance level for the workgroup. Valid values
    # include 1, 25, 50, 75, and 100. These correspond to the price
    # performance levels LOW_COST, ECONOMICAL, BALANCED, RESOURCEFUL, and
    # HIGH_PERFORMANCE.
    member level : ::Int32, "level"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RedshiftServerless::PerformanceTargetStatus, PerformanceTargetStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # An identity principal to associate with or remove from a role type. Only
  # IAM principals are supported.
  module PrincipalInput
    module Readers
      define_variant_readers(
        {as_iam, Variants::Iam, AWS::RedshiftServerless::IamPrincipalInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An IAM role or IAM user.
      class Iam
        getter value : AWS::RedshiftServerless::IamPrincipalInput

        def initialize(@value : AWS::RedshiftServerless::IamPrincipalInput)
        end

        include Readers
        override_variant_reader(as_iam, AWS::RedshiftServerless::IamPrincipalInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RedshiftServerless::IamPrincipalInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Iam | Unknown

    define_variant_factories(
      {iam, Iam, AWS::RedshiftServerless::IamPrincipalInput},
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
                 when "iam" then Variants::Iam.new(pull)
                 else            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PrincipalInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PrincipalInput",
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
              in Variants::Iam then "iam"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RedshiftServerless::PrincipalInput::Unknown"))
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
        pull.read_array { arr << ::AWS::RedshiftServerless::PrincipalInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RedshiftServerless::PrincipalInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RedshiftServerless::PrincipalInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RedshiftServerless::PrincipalInput.to_json(__v, json) } }
        end
      end
    end
  end

  # An identity principal returned in a role association.
  module PrincipalOutput
    module Readers
      define_variant_readers(
        {as_iam, Variants::Iam, AWS::RedshiftServerless::IamPrincipalOutput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An IAM role or IAM user.
      class Iam
        getter value : AWS::RedshiftServerless::IamPrincipalOutput

        def initialize(@value : AWS::RedshiftServerless::IamPrincipalOutput)
        end

        include Readers
        override_variant_reader(as_iam, AWS::RedshiftServerless::IamPrincipalOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RedshiftServerless::IamPrincipalOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Iam | Unknown

    define_variant_factories(
      {iam, Iam, AWS::RedshiftServerless::IamPrincipalOutput},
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
                 when "iam" then Variants::Iam.new(pull)
                 else            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PrincipalOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PrincipalOutput",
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
              in Variants::Iam then "iam"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RedshiftServerless::PrincipalOutput::Unknown"))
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
        pull.read_array { arr << ::AWS::RedshiftServerless::PrincipalOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RedshiftServerless::PrincipalOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RedshiftServerless::PrincipalOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RedshiftServerless::PrincipalOutput.to_json(__v, json) } }
        end
      end
    end
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the account to create or update a
    # resource policy for.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The policy to create or update. For example, the following policy
    # grants a user authorization to restore a snapshot.
    #
    # `"{\"Version\": \"2012-10-17\", \"Statement\" : [{ \"Sid\":
    # \"AllowUserRestoreFromSnapshot\", \"Principal\":{\"AWS\":
    # [\"739247239426\"]}, \"Action\":
    # [\"redshift-serverless:RestoreFromSnapshot\"] , \"Effect\": \"Allow\"
    # }]}"`
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policy that was created or updated.
    member resource_policy : AWS::RedshiftServerless::ResourcePolicy, "resourcePolicy"

    define_shape_methods
  end

  # The automatically created recovery point of a namespace. Recovery points
  # are created every 30 minutes and kept for 24 hours.
  class RecoveryPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the recovery point.
    member recovery_point_id : ::String, "recoveryPointId"

    # The time the recovery point is created.
    member recovery_point_create_time : ::Time, "recoveryPointCreateTime", converter: AWS::JSON::DateTimeStringConverter

    # The total size of the data in the recovery point in megabytes.
    member total_size_in_mega_bytes : ::Float64, "totalSizeInMegaBytes", converter: AWS::JSON::Float64Converter

    # The name of the namespace the recovery point is associated with.
    member namespace_name : ::String, "namespaceName"

    # The name of the workgroup the recovery point is associated with.
    member workgroup_name : ::String, "workgroupName"

    # The Amazon Resource Name (ARN) of the namespace the recovery point is
    # associated with.
    member namespace_arn : ::String, "namespaceArn"

    define_shape_methods
  end

  # Represents an Amazon Redshift Serverless reservation, which gives you
  # the option to commit to a specified number of Redshift Processing Units
  # (RPUs) for a year at a discount from Serverless on-demand (OD) rates.
  class Reservation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier that uniquely identifies the serverless reservation.
    member reservation_id : ::String, "reservationId"

    # The Amazon Resource Name (ARN) that uniquely identifies the serverless
    # reservation.
    member reservation_arn : ::String, "reservationArn"

    # The start date for the serverless reservation. This is the date you
    # created the reservation.
    member start_date : ::Time, "startDate", converter: AWS::JSON::DateTimeStringConverter

    # The end date for the serverless reservation. This date is one year
    # after the start date that you specify.
    member end_date : ::Time, "endDate", converter: AWS::JSON::DateTimeStringConverter

    # The number of Redshift Processing Units (RPUs) to reserve.
    member capacity : ::Int32, "capacity", default: 0

    # The type of offering for the reservation. The offering class
    # determines the payment schedule for the reservation.
    member offering : AWS::RedshiftServerless::ReservationOffering, "offering"

    # The status of the reservation. Possible values include the following:
    #
    # - `payment-pending`
    # - `active`
    # - `payment-failed`
    # - `retired`
    member status : ::String, "status"

    define_shape_methods
  end

  # The class of offering for the reservation. The offering class determines
  # the payment schedule for the reservation.
  class ReservationOffering
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The offering identifier.
    member offering_id : ::String, "offeringId"

    # The duration, in seconds, for which the reservation reserves the RPUs.
    member duration : ::Int32, "duration", default: 0

    # The up-front price you are charged for the reservation.
    member upfront_charge : ::Float64, "upfrontCharge", default: 0.0, converter: AWS::JSON::Float64Converter

    # The rate you are charged for each hour the reservation is active.
    member hourly_charge : ::Float64, "hourlyCharge", default: 0.0, converter: AWS::JSON::Float64Converter

    # The currency code for the offering.
    member currency_code : ::String, "currencyCode"

    # Determines the payment schedule for the reservation.
    member offering_type : (AWS::RedshiftServerless::OfferingType | ::String), "offeringType", converter: AWS::RedshiftServerless::Converters::OfferingType

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The name of the resource that could not be found.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # The resource could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The resource policy object. Currently, you can use policies to share
  # snapshots across Amazon Web Services accounts.
  class ResourcePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the policy.
    member resource_arn : ::String, "resourceArn"

    # The resource policy.
    member policy : ::String, "policy"

    define_shape_methods
  end

  class RestoreFromRecoveryPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the recovery point to restore from.
    member recovery_point_id : ::String, "recoveryPointId", required: true

    # **Required.**
    # The name of the namespace to restore data into.
    member namespace_name : ::String, "namespaceName", required: true

    # **Required.**
    # The name of the workgroup used to restore data.
    member workgroup_name : ::String, "workgroupName", required: true

    # If `true`, maintain existing data sharing, zero-ETL and S3 event
    # integrations when restoring. Otherwise, integrations will not be
    # maintained after the restore operation. Integrations are only
    # maintained when restored to the same serverless namespace.
    #
    # Default: true
    member maintain_integration : ::Bool, "maintainIntegration"

    define_shape_methods
  end

  class RestoreFromRecoveryPointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the recovery point used for the restore.
    member recovery_point_id : ::String, "recoveryPointId"

    # The namespace that data was restored into.
    member namespace : AWS::RedshiftServerless::Namespace, "namespace"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recovery_point_id="
      @recovery_point_id.inspect(io)
      io << ", namespace="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RestoreFromSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the namespace to restore the snapshot to.
    member namespace_name : ::String, "namespaceName", required: true

    # **Required.**
    # The name of the workgroup used to restore the snapshot.
    member workgroup_name : ::String, "workgroupName", required: true

    # The name of the snapshot to restore from. Must not be specified at the
    # same time as `snapshotArn`.
    member snapshot_name : ::String, "snapshotName"

    # The Amazon Resource Name (ARN) of the snapshot to restore from.
    # Required if restoring from a provisioned cluster to Amazon Redshift
    # Serverless. Must not be specified at the same time as `snapshotName`.
    #
    # The format of the ARN is
    # arn:aws:redshift:<region>:<account_id>:snapshot:<cluster_identifier>/<snapshot_identifier>.
    member snapshot_arn : ::String, "snapshotArn"

    # The Amazon Web Services account that owns the snapshot.
    member owner_account : ::String, "ownerAccount"

    # If `true`, Amazon Redshift uses Secrets Manager to manage the restored
    # snapshot's admin credentials. If `MmanageAdminPassword` is false or
    # not set, Amazon Redshift uses the admin credentials that the namespace
    # or cluster had at the time the snapshot was taken.
    member manage_admin_password : ::Bool, "manageAdminPassword"

    # The ID of the Key Management Service (KMS) key used to encrypt and
    # store the namespace's admin credentials secret.
    member admin_password_secret_kms_key_id : ::String, "adminPasswordSecretKmsKeyId"

    # If `true`, maintain existing data sharing, zero-ETL and S3 event
    # integrations when restoring. Otherwise, integrations will not be
    # maintained after the restore operation. Integrations are only
    # maintained when restored to the same serverless namespace.
    #
    # Default: true
    member maintain_integration : ::Bool, "maintainIntegration"

    define_shape_methods
  end

  class RestoreFromSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the snapshot used to restore the namespace.
    member snapshot_name : ::String, "snapshotName"

    # The owner Amazon Web Services; account of the snapshot that was
    # restored.
    member owner_account : ::String, "ownerAccount"

    member namespace : AWS::RedshiftServerless::Namespace, "namespace"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " snapshot_name="
      @snapshot_name.inspect(io)
      io << ", owner_account="
      @owner_account.inspect(io)
      io << ", namespace="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RestoreTableFromRecoveryPointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Namespace of the recovery point to restore from.
    member namespace_name : ::String, "namespaceName", required: true

    # **Required.**
    # The workgroup to restore the table to.
    member workgroup_name : ::String, "workgroupName", required: true

    # **Required.**
    # The ID of the recovery point to restore the table from.
    member recovery_point_id : ::String, "recoveryPointId", required: true

    # **Required.**
    # The name of the source database that contains the table being
    # restored.
    member source_database_name : ::String, "sourceDatabaseName", required: true

    # The name of the source schema that contains the table being restored.
    member source_schema_name : ::String, "sourceSchemaName"

    # **Required.**
    # The name of the source table being restored.
    member source_table_name : ::String, "sourceTableName", required: true

    # The name of the database to restore the table to.
    member target_database_name : ::String, "targetDatabaseName"

    # The name of the schema to restore the table to.
    member target_schema_name : ::String, "targetSchemaName"

    # **Required.**
    # The name of the table to create from the restore operation.
    member new_table_name : ::String, "newTableName", required: true

    # Indicates whether name identifiers for database, schema, and table are
    # case sensitive. If true, the names are case sensitive. If false, the
    # names are not case sensitive. The default is false.
    member activate_case_sensitive_identifier : ::Bool, "activateCaseSensitiveIdentifier"

    define_shape_methods
  end

  class RestoreTableFromRecoveryPointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member table_restore_status : AWS::RedshiftServerless::TableRestoreStatus, "tableRestoreStatus"

    define_shape_methods
  end

  class RestoreTableFromSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The namespace of the snapshot to restore from.
    member namespace_name : ::String, "namespaceName", required: true

    # **Required.**
    # The workgroup to restore the table to.
    member workgroup_name : ::String, "workgroupName", required: true

    # **Required.**
    # The name of the snapshot to restore the table from.
    member snapshot_name : ::String, "snapshotName", required: true

    # **Required.**
    # The name of the source database that contains the table being
    # restored.
    member source_database_name : ::String, "sourceDatabaseName", required: true

    # The name of the source schema that contains the table being restored.
    member source_schema_name : ::String, "sourceSchemaName"

    # **Required.**
    # The name of the source table being restored.
    member source_table_name : ::String, "sourceTableName", required: true

    # The name of the database to restore the table to.
    member target_database_name : ::String, "targetDatabaseName"

    # The name of the schema to restore the table to.
    member target_schema_name : ::String, "targetSchemaName"

    # **Required.**
    # The name of the table to create from the restore operation.
    member new_table_name : ::String, "newTableName", required: true

    # Indicates whether name identifiers for database, schema, and table are
    # case sensitive. If true, the names are case sensitive. If false, the
    # names are not case sensitive. The default is false.
    member activate_case_sensitive_identifier : ::Bool, "activateCaseSensitiveIdentifier"

    define_shape_methods
  end

  class RestoreTableFromSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The TableRestoreStatus object that contains the status of the restore
    # operation.
    member table_restore_status : AWS::RedshiftServerless::TableRestoreStatus, "tableRestoreStatus"

    define_shape_methods
  end

  # A system-defined role and the principals associated with it.
  class RoleAssociationEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-defined role.
    member role_type : ::String, "roleType", required: true

    # **Required.**
    # The principals associated with the role type.
    member principals : ::Array(AWS::RedshiftServerless::PrincipalOutput::Type), "principals", converter: AWS::RedshiftServerless::PrincipalOutput::JSONArrayConverter, required: true

    define_shape_methods
  end

  # Action to perform for S3 Table log publishing.
  ::AWS::Core.define_aws_enum(::AWS::RedshiftServerless::S3TableAction, S3TableAction,
    {Enable, "Enable", ""},
    {Disable, "Disable", ""},
  )

  # Granularity for S3 Table scoping in serverless.
  ::AWS::Core.define_aws_enum(::AWS::RedshiftServerless::S3TableGranularity, S3TableGranularity,
    {Namespace, "namespace", ""},
    {Account, "account", ""},
  )

  # Describes the state of Amazon S3 Tables system-table log publishing for
  # a namespace.
  class S3TablePublishStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system tables currently being published.
    member s3_tables : ::Array(::String), "s3Tables"

    # The identifier of the namespace in the S3 table bucket that holds the
    # published tables.
    member s3_table_namespace : ::String, "s3TableNamespace"

    # The scope currently in effect. Values are `namespace` or `account`.
    member s3_table_granularity : (AWS::RedshiftServerless::S3TableGranularity | ::String), "s3TableGranularity", converter: AWS::RedshiftServerless::Converters::S3TableGranularity

    # `true` when the namespace is enrolled in every current and future
    # system table rather than an explicit list of tables.
    member enabled_all : ::Bool, "enabledAll"

    # A map of system table name to the time that table last received data,
    # as an ISO-8601 timestamp. A table that has not yet been ingested is
    # absent from the map. Use it to judge data freshness.
    member last_ingestion_times : ::Hash(::String, ::String), "lastIngestionTimes"

    define_shape_methods
  end

  # The schedule of when Amazon Redshift Serverless should run the scheduled
  # action.
  module Schedule
    module Readers
      define_variant_readers(
        {as_at, Variants::At, ::Time},
        {as_cron, Variants::Cron, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The timestamp of when Amazon Redshift Serverless should run the
      # scheduled action. Timestamp is in UTC. Format of at expression is
      # `yyyy-mm-ddThh:mm:ss`. For example, `2016-03-04T17:27:00`.
      class At
        getter value : ::Time

        def initialize(@value : ::Time)
        end

        include Readers
        override_variant_reader(as_at, ::Time)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::EpochSecondsConverter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::EpochSecondsConverter.to_json(value, json)
        end
      end

      # The cron expression to use to schedule a recurring scheduled action.
      # Schedule invocations must be separated by at least one hour. Times are
      # in UTC.
      #
      # Format of cron expressions is `(Minutes Hours Day-of-month Month
      # Day-of-week Year)`. For example, `"(0 10 ? * MON *)"`. For more
      # information, see [Cron
      # Expressions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/events/ScheduledEvents.html#CronExpressions)
      # in the *Amazon CloudWatch Events User Guide*.
      class Cron
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_cron, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::At | Variants::Cron | Unknown

    define_variant_factories(
      {at, At, ::Time},
      {cron, Cron, ::String},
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
                 when "at"   then Variants::At.new(pull)
                 when "cron" then Variants::Cron.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Schedule",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Schedule",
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
              in Variants::At   then "at"
              in Variants::Cron then "cron"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RedshiftServerless::Schedule::Unknown"))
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
        pull.read_array { arr << ::AWS::RedshiftServerless::Schedule.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RedshiftServerless::Schedule.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RedshiftServerless::Schedule.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RedshiftServerless::Schedule.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains names of objects associated with a scheduled action.
  class ScheduledActionAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of associated Amazon Redshift Serverless namespace.
    member namespace_name : ::String, "namespaceName"

    # Name of associated scheduled action.
    member scheduled_action_name : ::String, "scheduledActionName"

    define_shape_methods
  end

  # The returned scheduled action object.
  class ScheduledActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the scheduled action.
    member scheduled_action_name : ::String, "scheduledActionName"

    # The schedule for a one-time (at timestamp format) or recurring (cron
    # format) scheduled action. Schedule invocations must be separated by at
    # least one hour. Times are in UTC.
    #
    # - Format of at timestamp is `yyyy-mm-ddThh:mm:ss`. For example,
    #   `2016-03-04T17:27:00`.
    # - Format of cron expression is `(Minutes Hours Day-of-month Month
    #   Day-of-week Year)`. For example, `"(0 10 ? * MON *)"`. For more
    #   information, see [Cron
    #   Expressions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/events/ScheduledEvents.html#CronExpressions)
    #   in the *Amazon CloudWatch Events User Guide*.
    member schedule : AWS::RedshiftServerless::Schedule::Type, "schedule", converter: AWS::RedshiftServerless::Schedule

    # The description of the scheduled action.
    member scheduled_action_description : ::String, "scheduledActionDescription"

    # An array of timestamps of when the next scheduled actions will
    # trigger.
    member next_invocations : ::Array(::Time), "nextInvocations", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter)

    # The ARN of the IAM role to assume to run the scheduled action. This
    # IAM role must have permission to run the Amazon Redshift Serverless
    # API operation in the scheduled action. This IAM role must allow the
    # Amazon Redshift scheduler to schedule creating snapshots. (Principal
    # scheduler.redshift.amazonaws.com) to assume permissions on your
    # behalf. For more information about the IAM role to use with the Amazon
    # Redshift scheduler, see [Using Identity-Based Policies for Amazon
    # Redshift](https://docs.aws.amazon.com/redshift/latest/mgmt/redshift-iam-access-control-identity-based.html)
    # in the Amazon Redshift Management Guide
    member role_arn : ::String, "roleArn"

    # The state of the scheduled action.
    member state : (AWS::RedshiftServerless::State | ::String), "state", converter: AWS::RedshiftServerless::Converters::State

    # The start time in UTC when the schedule is active. Before this time,
    # the scheduled action does not trigger.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time of
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    member target_action : AWS::RedshiftServerless::TargetAction::Type, "targetAction", converter: AWS::RedshiftServerless::TargetAction

    # The end time in UTC when the schedule is no longer active. After this
    # time, the scheduled action does not trigger.
    member namespace_name : ::String, "namespaceName"

    # The uuid of the scheduled action.
    member scheduled_action_uuid : ::String, "scheduledActionUuid"

    define_shape_methods
  end

  # Defines a track that determines which Amazon Redshift version to apply
  # after a new version is released. If the value for `ServerlessTrack` is
  # `current`, the workgroup is updated to the most recently certified
  # release. If the value is `trailing`, the workgroup is updated to the
  # previously certified release.
  class ServerlessTrack
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the track. Valid values are `current` and `trailing`.
    member track_name : ::String, "trackName"

    # The workgroup version number for the workgroup release.
    member workgroup_version : ::String, "workgroupVersion"

    # An array of `UpdateTarget` objects to update with the track.
    member update_targets : ::Array(AWS::RedshiftServerless::UpdateTarget), "updateTargets"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The service limit was exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # A snapshot object that contains databases.
  class Snapshot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the namepsace.
    member namespace_name : ::String, "namespaceName"

    # The Amazon Resource Name (ARN) of the namespace the snapshot was
    # created from.
    member namespace_arn : ::String, "namespaceArn"

    # The name of the snapshot.
    member snapshot_name : ::String, "snapshotName"

    # The timestamp of when the snapshot was created.
    member snapshot_create_time : ::Time, "snapshotCreateTime", converter: AWS::JSON::DateTimeStringConverter

    # The username of the database within a snapshot.
    member admin_username : ::String, "adminUsername"

    # The status of the snapshot.
    member status : (AWS::RedshiftServerless::SnapshotStatus | ::String), "status", converter: AWS::RedshiftServerless::Converters::SnapshotStatus

    # The unique identifier of the KMS key used to encrypt the snapshot.
    member kms_key_id : ::String, "kmsKeyId"

    # The owner Amazon Web Services; account of the snapshot.
    member owner_account : ::String, "ownerAccount"

    # The total size, in megabytes, of how big the snapshot is.
    member total_backup_size_in_mega_bytes : ::Float64, "totalBackupSizeInMegaBytes", converter: AWS::JSON::Float64Converter

    # The size of the incremental backup in megabytes.
    member actual_incremental_backup_size_in_mega_bytes : ::Float64, "actualIncrementalBackupSizeInMegaBytes", converter: AWS::JSON::Float64Converter

    # The size in megabytes of the data that has been backed up to a
    # snapshot.
    member backup_progress_in_mega_bytes : ::Float64, "backupProgressInMegaBytes", converter: AWS::JSON::Float64Converter

    # The rate at which data is backed up into a snapshot in megabytes per
    # second.
    member current_backup_rate_in_mega_bytes_per_second : ::Float64, "currentBackupRateInMegaBytesPerSecond", converter: AWS::JSON::Float64Converter

    # The estimated amount of seconds until the snapshot completes backup.
    member estimated_seconds_to_completion : ::Int64, "estimatedSecondsToCompletion"

    # The amount of time it took to back up data into a snapshot.
    member elapsed_time_in_seconds : ::Int64, "elapsedTimeInSeconds"

    # The period of time, in days, of how long the snapshot is retained.
    member snapshot_retention_period : ::Int32, "snapshotRetentionPeriod"

    # The amount of days until the snapshot is deleted.
    member snapshot_remaining_days : ::Int32, "snapshotRemainingDays"

    # The timestamp of when data within the snapshot started getting
    # retained.
    member snapshot_retention_start_time : ::Time, "snapshotRetentionStartTime", converter: AWS::JSON::DateTimeStringConverter

    # The Amazon Resource Name (ARN) of the snapshot.
    member snapshot_arn : ::String, "snapshotArn"

    # All of the Amazon Web Services accounts that have access to restore a
    # snapshot to a namespace.
    member accounts_with_restore_access : ::Array(::String), "accountsWithRestoreAccess"

    # All of the Amazon Web Services accounts that have access to restore a
    # snapshot to a provisioned cluster.
    member accounts_with_provisioned_restore_access : ::Array(::String), "accountsWithProvisionedRestoreAccess"

    # The Amazon Resource Name (ARN) for the namespace's admin user
    # credentials secret.
    member admin_password_secret_arn : ::String, "adminPasswordSecretArn"

    # The ID of the Key Management Service (KMS) key used to encrypt and
    # store the namespace's admin credentials secret.
    member admin_password_secret_kms_key_id : ::String, "adminPasswordSecretKmsKeyId"

    define_shape_methods
  end

  # The object that you configure to copy snapshots from one namespace to a
  # namespace in another Amazon Web Services Region.
  class SnapshotCopyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the snapshot copy configuration object.
    member snapshot_copy_configuration_id : ::String, "snapshotCopyConfigurationId"

    # The ARN of the snapshot copy configuration object.
    member snapshot_copy_configuration_arn : ::String, "snapshotCopyConfigurationArn"

    # The name of the namespace to copy snapshots from in the source Amazon
    # Web Services Region.
    member namespace_name : ::String, "namespaceName"

    # The destination Amazon Web Services Region to copy snapshots to.
    member destination_region : ::String, "destinationRegion"

    # The retention period of snapshots that are copied to the destination
    # Amazon Web Services Region.
    member snapshot_retention_period : ::Int32, "snapshotRetentionPeriod"

    # The ID of the KMS key to use to encrypt your snapshots in the
    # destination Amazon Web Services Region.
    member destination_kms_key_id : ::String, "destinationKmsKeyId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RedshiftServerless::SnapshotStatus, SnapshotStatus,
    {Available, "AVAILABLE", ""},
    {Creating, "CREATING", ""},
    {Deleted, "DELETED", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
    {Copying, "COPYING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::RedshiftServerless::State, State,
    {Active, "ACTIVE", ""},
    {Disabled, "DISABLED", ""},
  )

  # The system roles federation setting for a namespace, which controls the
  # Amazon Redshift system-defined roles that an identity provider (IdP)
  # group can grant to a TIP for IAM federated user with groups, and whether
  # it is inherited from the account.
  class SystemRolesFederationSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Redshift system-defined roles that an IdP group can grant
    # to a TIP for IAM federated user with groups. An empty list means no
    # system-defined roles. For the available roles, see [System-defined
    # roles](https://docs.aws.amazon.com/redshift/latest/dg/r_roles-default.html)
    # in the Amazon Redshift Database Developer Guide.
    member roles : ::Array(::String), "roles"

    # Whether the system roles federation setting is inherited from the
    # account. If `false`, the account-level setting is overridden for this
    # namespace.
    member inherited : ::Bool, "inherited"

    define_shape_methods
  end

  # Contains information about a table restore request.
  class TableRestoreStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the RestoreTableFromSnapshot request.
    member table_restore_request_id : ::String, "tableRestoreRequestId"

    # A value that describes the current state of the table restore request.
    # Possible values are `SUCCEEDED`, `FAILED`, `CANCELED`, `PENDING`, and
    # `IN_PROGRESS`.
    member status : ::String, "status"

    # A message that explains the returned status. For example, if the
    # status of the operation is `FAILED`, the message explains why the
    # operation failed.
    member message : ::String, "message"

    # The time that the table restore request was made, in Universal
    # Coordinated Time (UTC).
    member request_time : ::Time, "requestTime", converter: AWS::JSON::EpochSecondsConverter

    # The namespace of the table being restored from.
    member namespace_name : ::String, "namespaceName"

    # The name of the workgroup being restored from.
    member workgroup_name : ::String, "workgroupName"

    # The name of the snapshot being restored from.
    member snapshot_name : ::String, "snapshotName"

    # The amount of data restored to the new table so far, in megabytes
    # (MB).
    member progress_in_mega_bytes : ::Int64, "progressInMegaBytes"

    # The total amount of data to restore to the new table, in megabytes
    # (MB).
    member total_data_in_mega_bytes : ::Int64, "totalDataInMegaBytes"

    # The name of the source database being restored from.
    member source_database_name : ::String, "sourceDatabaseName"

    # The name of the source schema being restored from.
    member source_schema_name : ::String, "sourceSchemaName"

    # The name of the source table being restored from.
    member source_table_name : ::String, "sourceTableName"

    # The name of the database to restore to.
    member target_database_name : ::String, "targetDatabaseName"

    # The name of the schema to restore to.
    member target_schema_name : ::String, "targetSchemaName"

    # The name of the table to create from the restore operation.
    member new_table_name : ::String, "newTableName"

    # The ID of the recovery point being restored from.
    member recovery_point_id : ::String, "recoveryPointId"

    define_shape_methods
  end

  # A map of key-value pairs.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key to use in the tag.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the tag.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to tag.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The map of the key-value pairs used to tag the resource.
    member tags : ::Array(AWS::RedshiftServerless::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A JSON format string of the Amazon Redshift Serverless API operation with
  # input parameters. The following is an example of a target action.
  #
  # `"{"CreateSnapshot": {"NamespaceName": "sampleNamespace","SnapshotName":
  # "sampleSnapshot", "retentionPeriod": "1"}}"`
  module TargetAction
    module Readers
      define_variant_readers(
        {as_create_snapshot, Variants::CreateSnapshot, AWS::RedshiftServerless::CreateSnapshotScheduleActionParameters},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class CreateSnapshot
        getter value : AWS::RedshiftServerless::CreateSnapshotScheduleActionParameters

        def initialize(@value : AWS::RedshiftServerless::CreateSnapshotScheduleActionParameters)
        end

        include Readers
        override_variant_reader(as_create_snapshot, AWS::RedshiftServerless::CreateSnapshotScheduleActionParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RedshiftServerless::CreateSnapshotScheduleActionParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CreateSnapshot | Unknown

    define_variant_factories(
      {create_snapshot, CreateSnapshot, AWS::RedshiftServerless::CreateSnapshotScheduleActionParameters},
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
                 when "createSnapshot" then Variants::CreateSnapshot.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TargetAction",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TargetAction",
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
              in Variants::CreateSnapshot then "createSnapshot"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RedshiftServerless::TargetAction::Unknown"))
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
        pull.read_array { arr << ::AWS::RedshiftServerless::TargetAction.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RedshiftServerless::TargetAction.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RedshiftServerless::TargetAction.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RedshiftServerless::TargetAction.to_json(__v, json) } }
        end
      end
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "code"

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The name of the resource that exceeded the number of tags allowed for
    # a resource.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # The request exceeded the number of tags allowed for a resource.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to remove tags from.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tag or set of tags to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateCustomDomainAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workgroup associated with the database.
    member workgroup_name : ::String, "workgroupName", required: true

    # **Required.**
    # The custom domain name associated with the workgroup.
    member custom_domain_name : ::String, "customDomainName", required: true

    # **Required.**
    # The custom domain name’s certificate Amazon resource name (ARN).
    # This is optional.
    member custom_domain_certificate_arn : ::String, "customDomainCertificateArn", required: true

    define_shape_methods
  end

  class UpdateCustomDomainAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The custom domain name associated with the workgroup.
    member custom_domain_name : ::String, "customDomainName"

    # The name of the workgroup associated with the database.
    member workgroup_name : ::String, "workgroupName"

    # The custom domain name’s certificate Amazon resource name (ARN).
    member custom_domain_certificate_arn : ::String, "customDomainCertificateArn"

    # The expiration time for the certificate.
    member custom_domain_certificate_expiry_time : ::Time, "customDomainCertificateExpiryTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class UpdateEndpointAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the VPC endpoint to update.
    member endpoint_name : ::String, "endpointName", required: true

    # The list of VPC security groups associated with the endpoint after the
    # endpoint is modified.
    member vpc_security_group_ids : ::Array(::String), "vpcSecurityGroupIds"

    define_shape_methods
  end

  class UpdateEndpointAccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated VPC endpoint.
    member endpoint : AWS::RedshiftServerless::EndpointAccess, "endpoint"

    define_shape_methods
  end

  class UpdateExpressConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of parameters to set for advanced control over a database.
    # The update merges with the current parameters: a parameter that you
    # leave out of the request keeps its current value. You can set the
    # following parameters:
    #
    # - `datestyle`, `enable_case_sensitive_identifier`,
    #   `enable_large_strings_opt_in`, `enable_user_activity_logging`,
    #   `query_group`, `search_path`, and `use_fips_ssl`.
    # - Query monitoring rules. To remove a rule, set its value to `-1`.
    #   Setting `max_query_execution_time` to `-1` also removes its default
    #   limit. The rules and their valid ranges are as follows:
    #   `max_io_skew` – 0–99
    # - `max_join_row_count` – 0–999,999,999,999,999
    # - `max_nested_loop_join_row_count` – 0–999,999,999,999,999
    # - `max_query_blocks_read` – 0–1,048,575 (1 MB blocks)
    # - `max_query_execution_time` – 0–86,399 seconds (default `14400`)
    # - `max_query_queue_time` – 0–86,399 seconds
    # - `max_query_temp_blocks_to_disk` – 0–319,815,679 (1 MB blocks)
    # - `max_return_row_count` – 0–999,999,999,999,999
    # - `max_scan_row_count` – 0–999,999,999,999,999
    #
    # The following parameters, which Amazon Redshift Serverless supports,
    # aren't supported on the express configuration:
    # `wlm_json_configuration`, `require_ssl`, `max_query_cpu_time`,
    # `max_query_cpu_usage_percent`, and `max_cpu_skew`. TLS is always
    # required.
    member config_parameters : ::Array(AWS::RedshiftServerless::ConfigParameter), "configParameters"

    # The maximum capacity that Amazon Redshift Serverless with express
    # configuration uses to serve queries, in Redshift Processing Units
    # (RPUs). Valid values are 64–1024, in multiples of 8. To remove a
    # previously set maximum capacity, specify `-1`. Without a maximum
    # capacity, capacity scales up to 512 RPUs.
    member max_capacity : ::Int32, "maxCapacity"

    # The logging configuration to update: either the audit logs exported to
    # Amazon CloudWatch, or publishing system tables to Amazon S3 Tables.
    # You can change only one of the two in a single request.
    member logging_configuration : AWS::RedshiftServerless::LoggingConfiguration, "loggingConfiguration"

    define_shape_methods
  end

  class UpdateExpressConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated configuration of Amazon Redshift Serverless with express
    # configuration.
    member express_configuration : AWS::RedshiftServerless::ExpressConfiguration, "expressConfiguration", required: true

    define_shape_methods
  end

  class UpdateLakehouseConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the namespace whose lakehouse configuration you want to
    # modify.
    member namespace_name : ::String, "namespaceName", required: true

    # Specifies whether to register or deregister the namespace with Amazon
    # Redshift federated permissions. Valid values are `Register` or
    # `Deregister`.
    member lakehouse_registration : (AWS::RedshiftServerless::LakehouseRegistration | ::String), "lakehouseRegistration", converter: AWS::RedshiftServerless::Converters::LakehouseRegistration

    # The name of the Glue Data Catalog that will be associated with the
    # namespace enabled with Amazon Redshift federated permissions.
    #
    # Pattern: `^[a-z0-9_-]*[a-z]+[a-z0-9_-]*$`
    member catalog_name : ::String, "catalogName"

    # Modifies the Amazon Web Services IAM Identity Center trusted identity
    # propagation on a namespace enabled with Amazon Redshift federated
    # permissions. Valid values are `Associate` or `Disassociate`.
    member lakehouse_idc_registration : (AWS::RedshiftServerless::LakehouseIdcRegistration | ::String), "lakehouseIdcRegistration", converter: AWS::RedshiftServerless::Converters::LakehouseIdcRegistration

    # The Amazon Resource Name (ARN) of the IAM Identity Center application
    # used for enabling Amazon Web Services IAM Identity Center trusted
    # identity propagation on a namespace enabled with Amazon Redshift
    # federated permissions.
    member lakehouse_idc_application_arn : ::String, "lakehouseIdcApplicationArn"

    # A boolean value that, if `true`, validates the request without
    # actually updating the lakehouse configuration. Use this to check for
    # errors before making changes.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  class UpdateLakehouseConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the namespace.
    member namespace_name : ::String, "namespaceName"

    # The Amazon Resource Name (ARN) of the IAM Identity Center application
    # used for enabling Amazon Web Services IAM Identity Center trusted
    # identity propagation.
    member lakehouse_idc_application_arn : ::String, "lakehouseIdcApplicationArn"

    # The current status of the lakehouse registration. Indicates whether
    # the namespace is successfully registered with Amazon Redshift
    # federated permissions.
    member lakehouse_registration_status : ::String, "lakehouseRegistrationStatus"

    # The Amazon Resource Name (ARN) of the Glue Data Catalog associated
    # with the lakehouse configuration.
    member catalog_arn : ::String, "catalogArn"

    define_shape_methods
  end

  class UpdateNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the namespace to update. You can't update the name of a
    # namespace once it is created.
    member namespace_name : ::String, "namespaceName", required: true

    # The password of the administrator for the first database created in
    # the namespace. This parameter must be updated together with
    # `adminUsername`.
    #
    # You can't use `adminUserPassword` if `manageAdminPassword` is true.
    #
    # If your admin user account is locked, this operation also unlocks your
    # account and resets the failed-login counter. This option is available
    # only when account lockout security is enabled for the namespace.
    member admin_user_password : ::String, "adminUserPassword"

    # The username of the administrator for the first database created in
    # the namespace. This parameter must be updated together with
    # `adminUserPassword`.
    member admin_username : ::String, "adminUsername"

    # The ID of the Amazon Web Services Key Management Service key used to
    # encrypt your data.
    member kms_key_id : ::String, "kmsKeyId"

    # The Amazon Resource Name (ARN) of the IAM role to set as a default in
    # the namespace. This parameter must be updated together with
    # `iamRoles`.
    member default_iam_role_arn : ::String, "defaultIamRoleArn"

    # A list of IAM roles to associate with the namespace. This parameter
    # must be updated together with `defaultIamRoleArn`.
    member iam_roles : ::Array(::String), "iamRoles"

    # The types of logs the namespace can export. The export types are
    # `userlog`, `connectionlog`, and `useractivitylog`.
    member log_exports : ::Array((AWS::RedshiftServerless::LogExport | ::String)), "logExports", converter: ::JSON::ArrayConverter(AWS::RedshiftServerless::Converters::LogExport)

    # If `true`, Amazon Redshift uses Secrets Manager to manage the
    # namespace's admin credentials. You can't use `adminUserPassword` if
    # `manageAdminPassword` is true. If `manageAdminPassword` is false or
    # not set, Amazon Redshift uses `adminUserPassword` for the admin user
    # account's password.
    member manage_admin_password : ::Bool, "manageAdminPassword"

    # The ID of the Key Management Service (KMS) key used to encrypt and
    # store the namespace's admin credentials secret. You can only use this
    # parameter if `manageAdminPassword` is true.
    member admin_password_secret_kms_key_id : ::String, "adminPasswordSecretKmsKeyId"

    # The destination for the log data. Valid values are `s3table` and
    # `cloudwatch`.
    #
    # Set this to `s3table` to manage Amazon S3 Tables system-table
    # publishing for the namespace.
    member log_destination_type : (AWS::RedshiftServerless::LogDestinationType | ::String), "logDestinationType", converter: AWS::RedshiftServerless::Converters::LogDestinationType

    # Whether to enable or disable Amazon S3 Tables publishing. Valid values
    # are `Enable` and `Disable`, matched case-insensitively.
    #
    # When omitted, defaults to `Enable`. Valid only when
    # `logDestinationType` is `s3table`.
    member s3_table_action : (AWS::RedshiftServerless::S3TableAction | ::String), "s3TableAction", converter: AWS::RedshiftServerless::Converters::S3TableAction

    # The system tables to publish (on enable) or to stop publishing (on
    # disable). Each value is either a system table view name that begins
    # with `sys_` or the keyword `all`.
    #
    # Omitting this parameter, passing an empty list, or including `all`
    # each select every current and future system table. Each name must be
    # 1-128 characters, and the list can contain up to 256 names.
    #
    # Valid only when `logDestinationType` is `s3table`.
    member s3_table_names : ::Array(::String), "s3TableNames"

    # The identifier of the Key Management Service key used to encrypt the
    # published Amazon S3 Tables data. When omitted, the data is encrypted
    # with SSE-S3 (Amazon S3 managed keys).
    #
    # Valid only when `logDestinationType` is `s3table`.
    member s3_table_kms_key_id : ::String, "s3TableKmsKeyId"

    # The scope of the Amazon S3 Tables destination. Valid values are
    # `namespace` and `account`, matched case-insensitively. `namespace`
    # scopes the published tables to this namespace; `account` scopes them
    # to the Amazon Web Services account.
    #
    # Required when enabling. Omitting this parameter or passing a blank
    # value fails with `ValidationException`. Valid only when
    # `logDestinationType` is `s3table`.
    member s3_table_granularity : (AWS::RedshiftServerless::S3TableGranularity | ::String), "s3TableGranularity", converter: AWS::RedshiftServerless::Converters::S3TableGranularity

    # The identity configuration for the namespace.
    member identity_configuration : AWS::RedshiftServerless::IdentityConfiguration, "identityConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " namespace_name="
      @namespace_name.inspect(io)
      io << ", admin_user_password="
      io << "[REDACTED]"
      io << ", admin_username="
      io << "[REDACTED]"
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", default_iam_role_arn="
      @default_iam_role_arn.inspect(io)
      io << ", iam_roles="
      @iam_roles.inspect(io)
      io << ", log_exports="
      @log_exports.inspect(io)
      io << ", manage_admin_password="
      @manage_admin_password.inspect(io)
      io << ", admin_password_secret_kms_key_id="
      @admin_password_secret_kms_key_id.inspect(io)
      io << ", log_destination_type="
      @log_destination_type.inspect(io)
      io << ", s3_table_action="
      @s3_table_action.inspect(io)
      io << ", s3_table_names="
      @s3_table_names.inspect(io)
      io << ", s3_table_kms_key_id="
      @s3_table_kms_key_id.inspect(io)
      io << ", s3_table_granularity="
      @s3_table_granularity.inspect(io)
      io << ", identity_configuration="
      @identity_configuration.inspect(io)
      io << ">"
    end
  end

  class UpdateNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of tag instances.
    member namespace : AWS::RedshiftServerless::Namespace, "namespace", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " namespace="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateScheduledActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scheduled action to update to.
    member scheduled_action_name : ::String, "scheduledActionName", required: true

    member target_action : AWS::RedshiftServerless::TargetAction::Type, "targetAction", converter: AWS::RedshiftServerless::TargetAction

    # The schedule for a one-time (at timestamp format) or recurring (cron
    # format) scheduled action. Schedule invocations must be separated by at
    # least one hour. Times are in UTC.
    #
    # - Format of at timestamp is `yyyy-mm-ddThh:mm:ss`. For example,
    #   `2016-03-04T17:27:00`.
    # - Format of cron expression is `(Minutes Hours Day-of-month Month
    #   Day-of-week Year)`. For example, `"(0 10 ? * MON *)"`. For more
    #   information, see [Cron
    #   Expressions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/events/ScheduledEvents.html#CronExpressions)
    #   in the *Amazon CloudWatch Events User Guide*.
    member schedule : AWS::RedshiftServerless::Schedule::Type, "schedule", converter: AWS::RedshiftServerless::Schedule

    # The ARN of the IAM role to assume to run the scheduled action. This
    # IAM role must have permission to run the Amazon Redshift Serverless
    # API operation in the scheduled action. This IAM role must allow the
    # Amazon Redshift scheduler to schedule creating snapshots (Principal
    # scheduler.redshift.amazonaws.com) to assume permissions on your
    # behalf. For more information about the IAM role to use with the Amazon
    # Redshift scheduler, see [Using Identity-Based Policies for Amazon
    # Redshift](https://docs.aws.amazon.com/redshift/latest/mgmt/redshift-iam-access-control-identity-based.html)
    # in the Amazon Redshift Management Guide
    member role_arn : ::String, "roleArn"

    # Specifies whether to enable the scheduled action.
    member enabled : ::Bool, "enabled"

    # The descripion of the scheduled action to update to.
    member scheduled_action_description : ::String, "scheduledActionDescription"

    # The start time in UTC of the scheduled action to update to.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time in UTC of the scheduled action to update.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateScheduledActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ScheduledAction object that was updated.
    member scheduled_action : AWS::RedshiftServerless::ScheduledActionResponse, "scheduledAction"

    define_shape_methods
  end

  class UpdateSnapshotCopyConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the snapshot copy configuration to update.
    member snapshot_copy_configuration_id : ::String, "snapshotCopyConfigurationId", required: true

    # The new retention period of how long to keep a snapshot in the
    # destination Amazon Web Services Region.
    member snapshot_retention_period : ::Int32, "snapshotRetentionPeriod"

    define_shape_methods
  end

  class UpdateSnapshotCopyConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated snapshot copy configuration object.
    member snapshot_copy_configuration : AWS::RedshiftServerless::SnapshotCopyConfiguration, "snapshotCopyConfiguration", required: true

    define_shape_methods
  end

  class UpdateSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the snapshot.
    member snapshot_name : ::String, "snapshotName", required: true

    # The new retention period of the snapshot.
    member retention_period : ::Int32, "retentionPeriod"

    define_shape_methods
  end

  class UpdateSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated snapshot object.
    member snapshot : AWS::RedshiftServerless::Snapshot, "snapshot"

    define_shape_methods
  end

  # A track that you can switch the current track to.
  class UpdateTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the new track.
    member track_name : ::String, "trackName"

    # The workgroup version for the new track.
    member workgroup_version : ::String, "workgroupVersion"

    define_shape_methods
  end

  class UpdateUsageLimitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the usage limit to update.
    member usage_limit_id : ::String, "usageLimitId", required: true

    # The new limit amount. If time-based, this amount is in Redshift
    # Processing Units (RPU) consumed per hour. If data-based, this amount
    # is in terabytes (TB) of data transferred between Regions in
    # cross-account sharing. The value must be a positive number.
    member amount : ::Int64, "amount"

    # The new action that Amazon Redshift Serverless takes when the limit is
    # reached.
    member breach_action : (AWS::RedshiftServerless::UsageLimitBreachAction | ::String), "breachAction", converter: AWS::RedshiftServerless::Converters::UsageLimitBreachAction

    define_shape_methods
  end

  class UpdateUsageLimitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated usage limit object.
    member usage_limit : AWS::RedshiftServerless::UsageLimit, "usageLimit"

    define_shape_methods
  end

  class UpdateWorkgroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workgroup to update. You can't update the name of a
    # workgroup once it is created.
    member workgroup_name : ::String, "workgroupName", required: true

    # The new base data warehouse capacity in Redshift Processing Units
    # (RPUs).
    member base_capacity : ::Int32, "baseCapacity"

    # The value that specifies whether to turn on enhanced virtual private
    # cloud (VPC) routing, which forces Amazon Redshift Serverless to route
    # traffic through your VPC.
    member enhanced_vpc_routing : ::Bool, "enhancedVpcRouting"

    # An array of parameters to set for advanced control over a database.
    # The options are `auto_mv`, `datestyle`,
    # `enable_case_sensitive_identifier`, `enable_large_strings_opt_in`,
    # `enable_user_activity_logging`, `query_group`, `search_path`,
    # `require_ssl`, `use_fips_ssl`, and either `wlm_json_configuration` or
    # query monitoring metrics that let you define performance boundaries.
    # You can either specify individual query monitoring metrics (such as
    # `max_scan_row_count`, `max_query_execution_time`) or use
    # `wlm_json_configuration` to define query queues with rules, but not
    # both. If you're using `wlm_json_configuration`, the maximum size of
    # `parameterValue` is 8000 characters. For more information about query
    # monitoring rules and available metrics, see [Query monitoring metrics
    # for Amazon Redshift
    # Serverless](https://docs.aws.amazon.com/redshift/latest/dg/cm-c-wlm-query-monitoring-rules.html#cm-c-wlm-query-monitoring-metrics-serverless).
    member config_parameters : ::Array(AWS::RedshiftServerless::ConfigParameter), "configParameters"

    # A value that specifies whether the workgroup can be accessible from a
    # public network.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # An array of VPC subnet IDs to associate with the workgroup.
    member subnet_ids : ::Array(::String), "subnetIds"

    # An array of security group IDs to associate with the workgroup.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The custom port to use when connecting to a workgroup. Valid port
    # ranges are 5431-5455 and 8191-8215. The default is 5439.
    member port : ::Int32, "port"

    # The maximum data-warehouse capacity Amazon Redshift Serverless uses to
    # serve queries. The max capacity is specified in RPUs.
    member max_capacity : ::Int32, "maxCapacity"

    # The IP address type that the workgroup supports. Possible values are
    # `ipv4` and `dualstack`.
    member ip_address_type : ::String, "ipAddressType"

    # An object that represents the price performance target settings for
    # the workgroup.
    member price_performance_target : AWS::RedshiftServerless::PerformanceTarget, "pricePerformanceTarget"

    # An optional parameter for the name of the track for the workgroup. If
    # you don't provide a track name, the workgroup is assigned to the
    # `current` track.
    member track_name : ::String, "trackName"

    # If `true`, allocates additional compute resources for running
    # automatic optimization operations.
    #
    # Default: false
    member extra_compute_for_automatic_optimization : ::Bool, "extraComputeForAutomaticOptimization"

    define_shape_methods
  end

  class UpdateWorkgroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated workgroup object.
    member workgroup : AWS::RedshiftServerless::Workgroup, "workgroup", required: true

    define_shape_methods
  end

  # The usage limit object.
  class UsageLimit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the usage limit.
    member usage_limit_id : ::String, "usageLimitId"

    # The Amazon Resource Name (ARN) of the resource associated with the
    # usage limit.
    member usage_limit_arn : ::String, "usageLimitArn"

    # The Amazon Resource Name (ARN) that identifies the Amazon Redshift
    # Serverless resource.
    member resource_arn : ::String, "resourceArn"

    # The Amazon Redshift Serverless feature to limit.
    member usage_type : (AWS::RedshiftServerless::UsageLimitUsageType | ::String), "usageType", converter: AWS::RedshiftServerless::Converters::UsageLimitUsageType

    # The limit amount. If time-based, this amount is in RPUs consumed per
    # hour. If data-based, this amount is in terabytes (TB). The value must
    # be a positive number.
    member amount : ::Int64, "amount"

    # The time period that the amount applies to. A weekly period begins on
    # Sunday. The default is monthly.
    member period : (AWS::RedshiftServerless::UsageLimitPeriod | ::String), "period", converter: AWS::RedshiftServerless::Converters::UsageLimitPeriod

    # The action that Amazon Redshift Serverless takes when the limit is
    # reached.
    member breach_action : (AWS::RedshiftServerless::UsageLimitBreachAction | ::String), "breachAction", converter: AWS::RedshiftServerless::Converters::UsageLimitBreachAction

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RedshiftServerless::UsageLimitBreachAction, UsageLimitBreachAction,
    {Log, "log", ""},
    {EmitMetric, "emit-metric", ""},
    {Deactivate, "deactivate", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::RedshiftServerless::UsageLimitPeriod, UsageLimitPeriod,
    {Daily, "daily", ""},
    {Weekly, "weekly", ""},
    {Monthly, "monthly", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::RedshiftServerless::UsageLimitUsageType, UsageLimitUsageType,
    {ServerlessCompute, "serverless-compute", ""},
    {CrossRegionDatasharing, "cross-region-datasharing", ""},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The input failed to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The connection endpoint for connecting to Amazon Redshift Serverless
  # through the proxy.
  class VpcEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The connection endpoint ID for connecting to Amazon Redshift
    # Serverless.
    member vpc_endpoint_id : ::String, "vpcEndpointId"

    # The VPC identifier that the endpoint is associated with.
    member vpc_id : ::String, "vpcId"

    # One or more network interfaces of the endpoint. Also known as an
    # interface endpoint.
    member network_interfaces : ::Array(AWS::RedshiftServerless::NetworkInterface), "networkInterfaces"

    define_shape_methods
  end

  # Describes the members of a VPC security group.
  class VpcSecurityGroupMembership
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the VPC security group.
    member vpc_security_group_id : ::String, "vpcSecurityGroupId"

    # The status of the VPC security group.
    member status : ::String, "status"

    define_shape_methods
  end

  # The collection of computing resources from which an endpoint is created.
  class Workgroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the workgroup.
    member workgroup_id : ::String, "workgroupId"

    # The Amazon Resource Name (ARN) that links to the workgroup.
    member workgroup_arn : ::String, "workgroupArn"

    # The name of the workgroup.
    member workgroup_name : ::String, "workgroupName"

    # The namespace the workgroup is associated with.
    member namespace_name : ::String, "namespaceName"

    # The base data warehouse capacity of the workgroup in Redshift
    # Processing Units (RPUs).
    member base_capacity : ::Int32, "baseCapacity"

    # The value that specifies whether to enable enhanced virtual private
    # cloud (VPC) routing, which forces Amazon Redshift Serverless to route
    # traffic through your VPC.
    member enhanced_vpc_routing : ::Bool, "enhancedVpcRouting"

    # An array of parameters to set for advanced control over a database.
    # The options are `auto_mv`, `datestyle`,
    # `enable_case_sensitive_identifier`, `enable_large_strings_opt_in`,
    # `enable_user_activity_logging`, `query_group`, `search_path`,
    # `require_ssl`, `use_fips_ssl`, and either `wlm_json_configuration` or
    # query monitoring metrics that let you define performance boundaries.
    # You can either specify individual query monitoring metrics (such as
    # `max_scan_row_count`, `max_query_execution_time`) or use
    # `wlm_json_configuration` to define query queues with rules, but not
    # both. If you're using `wlm_json_configuration`, the maximum size of
    # `parameterValue` is 8000 characters. For more information about query
    # monitoring rules and available metrics, see [Query monitoring metrics
    # for Amazon Redshift
    # Serverless](https://docs.aws.amazon.com/redshift/latest/dg/cm-c-wlm-query-monitoring-rules.html#cm-c-wlm-query-monitoring-metrics-serverless).
    member config_parameters : ::Array(AWS::RedshiftServerless::ConfigParameter), "configParameters"

    # An array of security group IDs to associate with the workgroup.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # An array of subnet IDs the workgroup is associated with.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The status of the workgroup.
    member status : (AWS::RedshiftServerless::WorkgroupStatus | ::String), "status", converter: AWS::RedshiftServerless::Converters::WorkgroupStatus

    # The endpoint that is created from the workgroup.
    member endpoint : AWS::RedshiftServerless::Endpoint, "endpoint"

    # A value that specifies whether the workgroup can be accessible from a
    # public network.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # The creation date of the workgroup.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::DateTimeStringConverter

    # The custom port to use when connecting to a workgroup. Valid port
    # ranges are 5431-5455 and 8191-8215. The default is 5439.
    member port : ::Int32, "port"

    # The custom domain name associated with the workgroup.
    member custom_domain_name : ::String, "customDomainName"

    # The custom domain name’s certificate Amazon resource name (ARN).
    member custom_domain_certificate_arn : ::String, "customDomainCertificateArn"

    # The expiration time for the certificate.
    member custom_domain_certificate_expiry_time : ::Time, "customDomainCertificateExpiryTime", converter: AWS::JSON::DateTimeStringConverter

    # The Amazon Redshift Serverless version of your workgroup. For more
    # information about Amazon Redshift Serverless versions, see[Cluster
    # versions for Amazon
    # Redshift](https://docs.aws.amazon.com/redshift/latest/mgmt/cluster-versions.html).
    member workgroup_version : ::String, "workgroupVersion"

    # The patch version of your Amazon Redshift Serverless workgroup. For
    # more information about patch versions, see [Cluster versions for
    # Amazon
    # Redshift](https://docs.aws.amazon.com/redshift/latest/mgmt/cluster-versions.html).
    member patch_version : ::String, "patchVersion"

    # The maximum data-warehouse capacity Amazon Redshift Serverless uses to
    # serve queries. The max capacity is specified in RPUs.
    member max_capacity : ::Int32, "maxCapacity"

    # A list of VPCs. Each entry is the unique identifier of a virtual
    # private cloud with access to Amazon Redshift Serverless. If all of the
    # VPCs for the grantee are allowed, it shows an asterisk.
    member cross_account_vpcs : ::Array(::String), "crossAccountVpcs"

    # The IP address type that the workgroup supports. Possible values are
    # `ipv4` and `dualstack`.
    member ip_address_type : ::String, "ipAddressType"

    # An object that represents the price performance target settings for
    # the workgroup.
    member price_performance_target : AWS::RedshiftServerless::PerformanceTarget, "pricePerformanceTarget"

    # The name of the track for the workgroup.
    member track_name : ::String, "trackName"

    # The name for the track that you want to assign to the workgroup. When
    # the track changes, the workgroup is switched to the latest workgroup
    # release available for the track. At this point, the track name is
    # applied.
    member pending_track_name : ::String, "pendingTrackName"

    # A boolean value that, if `true`, indicates that the workgroup
    # allocates additional compute resources to run automatic optimization
    # operations.
    #
    # Default: false
    member extra_compute_for_automatic_optimization : ::Bool, "extraComputeForAutomaticOptimization"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RedshiftServerless::WorkgroupStatus, WorkgroupStatus,
    {Creating, "CREATING", ""},
    {Available, "AVAILABLE", ""},
    {Modifying, "MODIFYING", ""},
    {Deleting, "DELETING", ""},
  )
end
