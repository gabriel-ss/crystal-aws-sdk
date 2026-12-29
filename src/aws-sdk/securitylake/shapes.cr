require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SecurityLake
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # A coded string to provide more information about the access denied
    # exception. You can use the error code to check the exception type.
    member error_code : ::String, "errorCode"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action. Access denied
  # errors appear when Amazon Security Lake explicitly or implicitly denies
  # an authorization request. An explicit denial occurs when a policy
  # contains a Deny statement for the specific Amazon Web Services action.
  # An implicit denial occurs when there is no applicable Deny statement and
  # also no applicable Allow statement.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SecurityLake::AccessType, AccessType,
    {Lakeformation, "LAKEFORMATION", ""},
    {S3, "S3", ""},
  )

  # The Amazon Web Services identity.
  class AwsIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services identity principal.
    member principal : ::String, "principal", required: true

    # **Required.**
    # The external ID used to establish trust relationship with the Amazon
    # Web Services identity.
    member external_id : ::String, "externalId", required: true

    define_shape_methods
  end

  # To add a natively-supported Amazon Web Services service as a log source,
  # use these parameters to specify the configuration settings for the log
  # source.
  class AwsLogSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify the Regions where you want to enable Security Lake.
    member regions : ::Array(::String), "regions", required: true

    # **Required.**
    # The name for a Amazon Web Services source.
    member source_name : (AWS::SecurityLake::AwsLogSourceName | ::String), "sourceName", converter: AWS::SecurityLake::Converters::AwsLogSourceName, required: true

    # Specify the Amazon Web Services account information where you want to
    # enable Security Lake.
    member accounts : ::Array(::String), "accounts"

    # The version for a Amazon Web Services source.
    member source_version : ::String, "sourceVersion", default: "latest"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SecurityLake::AwsLogSourceName, AwsLogSourceName,
    {Route53, "ROUTE53", ""},
    {VpcFlow, "VPC_FLOW", ""},
    {ShFindings, "SH_FINDINGS", ""},
    {CloudTrailMgmt, "CLOUD_TRAIL_MGMT", ""},
    {LambdaExecution, "LAMBDA_EXECUTION", ""},
    {S3Data, "S3_DATA", ""},
    {EksAudit, "EKS_AUDIT", ""},
    {Waf, "WAF", ""},
  )

  # Amazon Security Lake can collect logs and events from natively-supported
  # Amazon Web Services services.
  class AwsLogSourceResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name for a Amazon Web Services source. This must be a Regionally
    # unique value.
    member source_name : (AWS::SecurityLake::AwsLogSourceName | ::String), "sourceName", converter: AWS::SecurityLake::Converters::AwsLogSourceName

    # The version for a Amazon Web Services source. This must be a
    # Regionally unique value.
    member source_version : ::String, "sourceVersion"

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request is malformed or contains an error such as an invalid
  # parameter value or a missing required parameter.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The resource name.
    member resource_name : ::String, "resourceName"

    # The resource type.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # Occurs when a conflict with a previous successful write is detected.
  # This generally occurs when the previous write did not have time to
  # propagate to the host serving the current request. A retry (with
  # appropriate backoff logic) is the recommended response to this
  # exception.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateAwsLogSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify the natively-supported Amazon Web Services service to add as a
    # source in Security Lake.
    member sources : ::Array(AWS::SecurityLake::AwsLogSourceConfiguration), "sources", required: true

    define_shape_methods
  end

  class CreateAwsLogSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists all accounts in which enabling a natively supported Amazon Web
    # Services service as a Security Lake source failed. The failure
    # occurred as these accounts are not part of an organization.
    member failed : ::Array(::String), "failed"

    define_shape_methods
  end

  class CreateCustomLogSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify the name for a third-party custom source. This must be a
    # Regionally unique value. The `sourceName` you enter here, is used in
    # the `LogProviderRole` name which follows the convention
    # `AmazonSecurityLake-Provider-{name of the custom source}-{region}`.
    # You must use a `CustomLogSource` name that is shorter than or equal to
    # 20 characters. This ensures that the `LogProviderRole` name is below
    # the 64 character limit.
    member source_name : ::String, "sourceName", required: true

    # Specify the source version for the third-party custom source, to limit
    # log collection to a specific version of custom data source.
    member source_version : ::String, "sourceVersion"

    # The Open Cybersecurity Schema Framework (OCSF) event classes which
    # describes the type of data that the custom source will send to
    # Security Lake. For the list of supported event classes, see the
    # [Amazon Security Lake User
    # Guide](https://docs.aws.amazon.com/security-lake/latest/userguide/adding-custom-sources.html#ocsf-eventclass).
    member event_classes : ::Array(::String), "eventClasses"

    # **Required.**
    # The configuration used for the third-party custom source.
    member configuration : AWS::SecurityLake::CustomLogSourceConfiguration, "configuration", required: true

    define_shape_methods
  end

  class CreateCustomLogSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The third-party custom source that was created.
    member source : AWS::SecurityLake::CustomLogSourceResource, "source"

    define_shape_methods
  end

  class CreateDataLakeExceptionSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The subscription protocol to which exception notifications are posted.
    member subscription_protocol : ::String, "subscriptionProtocol", required: true

    # **Required.**
    # The Amazon Web Services account where you want to receive exception
    # notifications.
    member notification_endpoint : ::String, "notificationEndpoint", required: true

    # The expiration period and time-to-live (TTL). It is the duration of
    # time until which the exception message remains.
    member exception_time_to_live : ::Int64, "exceptionTimeToLive"

    define_shape_methods
  end

  class CreateDataLakeExceptionSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateDataLakeOrganizationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enable Security Lake with the specified configuration settings, to
    # begin collecting security data for new accounts in your organization.
    member auto_enable_new_account : ::Array(AWS::SecurityLake::DataLakeAutoEnableNewAccountConfiguration), "autoEnableNewAccount"

    define_shape_methods
  end

  class CreateDataLakeOrganizationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateDataLakeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify the Region or Regions that will contribute data to the rollup
    # region.
    member configurations : ::Array(AWS::SecurityLake::DataLakeConfiguration), "configurations", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) used to create and update the Glue
    # table. This table contains partitions generated by the ingestion and
    # normalization of Amazon Web Services log sources and custom sources.
    member meta_store_manager_role_arn : ::String, "metaStoreManagerRoleArn", required: true

    # An array of objects, one for each tag to associate with the data lake
    # configuration. For each tag, you must specify both a tag key and a tag
    # value. A tag value cannot be null, but it can be an empty string.
    member tags : ::Array(AWS::SecurityLake::Tag), "tags"

    define_shape_methods
  end

  class CreateDataLakeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The created Security Lake configuration object.
    member data_lakes : ::Array(AWS::SecurityLake::DataLakeResource), "dataLakes"

    define_shape_methods
  end

  class CreateSubscriberNotificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The subscriber ID for the notification subscription.
    member subscriber_id : ::String, "subscriberId", ignore_serialize: true, required: true, http: {location: :label, wire: "subscriberId"}

    # **Required.**
    # Specify the configuration using which you want to create the
    # subscriber notification.
    member configuration : AWS::SecurityLake::NotificationConfiguration::Type, "configuration", converter: AWS::SecurityLake::NotificationConfiguration, required: true

    define_shape_methods
  end

  class CreateSubscriberNotificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The subscriber endpoint to which exception messages are posted.
    member subscriber_endpoint : ::String, "subscriberEndpoint"

    define_shape_methods
  end

  class CreateSubscriberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services identity used to access your data.
    member subscriber_identity : AWS::SecurityLake::AwsIdentity, "subscriberIdentity", required: true

    # **Required.**
    # The name of your Security Lake subscriber account.
    member subscriber_name : ::String, "subscriberName", required: true

    # The description for your subscriber account in Security Lake.
    member subscriber_description : ::String, "subscriberDescription"

    # **Required.**
    # The supported Amazon Web Services services from which logs and events
    # are collected. Security Lake supports log and event collection for
    # natively supported Amazon Web Services services.
    member sources : ::Array(AWS::SecurityLake::LogSourceResource::Type), "sources", converter: AWS::SecurityLake::LogSourceResource::JSONArrayConverter, required: true

    # The Amazon S3 or Lake Formation access type.
    member access_types : ::Array((AWS::SecurityLake::AccessType | ::String)), "accessTypes", converter: ::JSON::ArrayConverter(AWS::SecurityLake::Converters::AccessType)

    # An array of objects, one for each tag to associate with the
    # subscriber. For each tag, you must specify both a tag key and a tag
    # value. A tag value cannot be null, but it can be an empty string.
    member tags : ::Array(AWS::SecurityLake::Tag), "tags"

    define_shape_methods
  end

  class CreateSubscriberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Retrieve information about the subscriber created using the
    # `CreateSubscriber` API.
    member subscriber : AWS::SecurityLake::SubscriberResource, "subscriber"

    define_shape_methods
  end

  # The attributes of a third-party custom source.
  class CustomLogSourceAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the Glue crawler.
    member crawler_arn : ::String, "crawlerArn"

    # The ARN of the Glue database where results are written, such as:
    # `arn:aws:daylight:us-east-1::database/sometable/*`.
    member database_arn : ::String, "databaseArn"

    # The ARN of the Glue table.
    member table_arn : ::String, "tableArn"

    define_shape_methods
  end

  # The configuration used for the third-party custom source.
  class CustomLogSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration used for the Glue Crawler for a third-party custom
    # source.
    member crawler_configuration : AWS::SecurityLake::CustomLogSourceCrawlerConfiguration, "crawlerConfiguration", required: true

    # **Required.**
    # The identity of the log provider for the third-party custom source.
    member provider_identity : AWS::SecurityLake::AwsIdentity, "providerIdentity", required: true

    define_shape_methods
  end

  # The configuration used for the Glue Crawler for a third-party custom
  # source.
  class CustomLogSourceCrawlerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role to be used by the Glue crawler. The recommended IAM
    # policies are:
    #
    # - The managed policy `AWSGlueServiceRole`
    # - A custom policy granting access to your Amazon S3 Data Lake
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  # The details of the log provider for a third-party custom source.
  class CustomLogSourceProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the IAM role to be used by the entity putting logs into
    # your custom source partition. Security Lake will apply the correct
    # access policies to this role, but you must first manually create the
    # trust policy for this role. The IAM role name must start with the text
    # 'Security Lake'. The IAM role must trust the `logProviderAccountId` to
    # assume the role.
    member role_arn : ::String, "roleArn"

    # The location of the partition in the Amazon S3 bucket for Security
    # Lake.
    member location : ::String, "location"

    define_shape_methods
  end

  # Amazon Security Lake can collect logs and events from third-party custom
  # sources.
  class CustomLogSourceResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name for a third-party custom source. This must be a Regionally
    # unique value.
    member source_name : ::String, "sourceName"

    # The version for a third-party custom source. This must be a Regionally
    # unique value.
    member source_version : ::String, "sourceVersion"

    # The details of the log provider for a third-party custom source.
    member provider : AWS::SecurityLake::CustomLogSourceProvider, "provider"

    # The attributes of a third-party custom source.
    member attributes : AWS::SecurityLake::CustomLogSourceAttributes, "attributes"

    define_shape_methods
  end

  # Automatically enable new organization accounts as member accounts from
  # an Amazon Security Lake administrator account.
  class DataLakeAutoEnableNewAccountConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Regions where Security Lake is automatically
    # enabled.
    member region : ::String, "region", required: true

    # **Required.**
    # The Amazon Web Services sources that are automatically enabled in
    # Security Lake.
    member sources : ::Array(AWS::SecurityLake::AwsLogSourceResource), "sources", required: true

    define_shape_methods
  end

  # Provides details of Amazon Security Lake object.
  class DataLakeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Regions where Security Lake is automatically
    # enabled.
    member region : ::String, "region", required: true

    # Provides encryption details of Amazon Security Lake object.
    member encryption_configuration : AWS::SecurityLake::DataLakeEncryptionConfiguration, "encryptionConfiguration"

    # Provides lifecycle details of Amazon Security Lake object.
    member lifecycle_configuration : AWS::SecurityLake::DataLakeLifecycleConfiguration, "lifecycleConfiguration"

    # Provides replication details of Amazon Security Lake object.
    member replication_configuration : AWS::SecurityLake::DataLakeReplicationConfiguration, "replicationConfiguration"

    define_shape_methods
  end

  # Provides encryption details of Amazon Security Lake object.
  class DataLakeEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier of KMS encryption key used by Amazon Security Lake to
    # encrypt the Security Lake object.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  # The details for an Amazon Security Lake exception.
  class DataLakeException
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services Regions where the exception occurred.
    member region : ::String, "region"

    # The underlying exception of a Security Lake exception.
    member exception : ::String, "exception"

    # List of all remediation steps for a Security Lake exception.
    member remediation : ::String, "remediation"

    # This error can occur if you configure the wrong timestamp format, or
    # if the subset of entries used for validation had errors or missing
    # values.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Provides lifecycle details of Amazon Security Lake object.
  class DataLakeLifecycleConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Provides data expiration details of Amazon Security Lake object.
    member expiration : AWS::SecurityLake::DataLakeLifecycleExpiration, "expiration"

    # Provides data storage transition details of Amazon Security Lake
    # object.
    member transitions : ::Array(AWS::SecurityLake::DataLakeLifecycleTransition), "transitions"

    define_shape_methods
  end

  # Provide expiration lifecycle details of Amazon Security Lake object.
  class DataLakeLifecycleExpiration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Number of days before data expires in the Amazon Security Lake object.
    member days : ::Int32, "days"

    define_shape_methods
  end

  # Provide transition lifecycle details of Amazon Security Lake object.
  class DataLakeLifecycleTransition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The range of storage classes that you can choose from based on the
    # data access, resiliency, and cost requirements of your workloads.
    member storage_class : ::String, "storageClass"

    # Number of days before data transitions to a different S3 Storage Class
    # in the Amazon Security Lake object.
    member days : ::Int32, "days"

    define_shape_methods
  end

  # Provides replication details for objects stored in the Amazon Security
  # Lake data lake.
  class DataLakeReplicationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies one or more centralized rollup Regions. The Amazon Web
    # Services Region specified in the `region` parameter of the
    # [`CreateDataLake`](https://docs.aws.amazon.com/security-lake/latest/APIReference/API_CreateDataLake.html)
    # or
    # [`UpdateDataLake`](https://docs.aws.amazon.com/security-lake/latest/APIReference/API_UpdateDataLake.html)
    # operations contributes data to the rollup Region or Regions specified
    # in this parameter.
    #
    # Replication enables automatic, asynchronous copying of objects across
    # Amazon S3 buckets. S3 buckets that are configured for object
    # replication can be owned by the same Amazon Web Services account or by
    # different accounts. You can replicate objects to a single destination
    # bucket or to multiple destination buckets. The destination buckets can
    # be in different Regions or within the same Region as the source
    # bucket.
    member regions : ::Array(::String), "regions"

    # Replication settings for the Amazon S3 buckets. This parameter uses
    # the Identity and Access Management (IAM) role you created that is
    # managed by Security Lake, to ensure the replication setting is
    # correct.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  # Provides details of Amazon Security Lake object.
  class DataLakeResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) created by you to provide to the
    # subscriber. For more information about ARNs and how to use them in
    # policies, see the [Amazon Security Lake User
    # Guide](https://docs.aws.amazon.com/security-lake/latest/userguide/subscriber-management.html).
    member data_lake_arn : ::String, "dataLakeArn", required: true

    # **Required.**
    # The Amazon Web Services Regions where Security Lake is enabled.
    member region : ::String, "region", required: true

    # The ARN for the Amazon Security Lake Amazon S3 bucket.
    member s3_bucket_arn : ::String, "s3BucketArn"

    # Provides encryption details of Amazon Security Lake object.
    member encryption_configuration : AWS::SecurityLake::DataLakeEncryptionConfiguration, "encryptionConfiguration"

    # Provides lifecycle details of Amazon Security Lake object.
    member lifecycle_configuration : AWS::SecurityLake::DataLakeLifecycleConfiguration, "lifecycleConfiguration"

    # Provides replication details of Amazon Security Lake object.
    member replication_configuration : AWS::SecurityLake::DataLakeReplicationConfiguration, "replicationConfiguration"

    # Retrieves the status of the `CreateDatalake` API call for an account
    # in Amazon Security Lake.
    member create_status : (AWS::SecurityLake::DataLakeStatus | ::String), "createStatus", converter: AWS::SecurityLake::Converters::DataLakeStatus

    # The status of the last `UpdateDataLake`or `DeleteDataLake` API
    # request.
    member update_status : AWS::SecurityLake::DataLakeUpdateStatus, "updateStatus"

    define_shape_methods
  end

  # Amazon Security Lake collects logs and events from supported Amazon Web
  # Services services and custom sources. For the list of supported Amazon
  # Web Services services, see the [Amazon Security Lake User
  # Guide](https://docs.aws.amazon.com/security-lake/latest/userguide/internal-sources.html).
  class DataLakeSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Security Lake account for which logs are collected.
    member account : ::String, "account"

    # The supported Amazon Web Services services from which logs and events
    # are collected. Amazon Security Lake supports log and event collection
    # for natively supported Amazon Web Services services.
    member source_name : ::String, "sourceName"

    # The Open Cybersecurity Schema Framework (OCSF) event classes describes
    # the type of data that the custom source will send to Security Lake.
    # For the list of supported event classes, see [Supported OCSF Event
    # classes](https://docs.aws.amazon.com/security-lake/latest/userguide/adding-custom-sources.html#ocsf-eventclass.html)
    # in the Amazon Security Lake User Guide.
    member event_classes : ::Array(::String), "eventClasses"

    # The log status for the Security Lake account.
    member source_statuses : ::Array(AWS::SecurityLake::DataLakeSourceStatus), "sourceStatuses"

    define_shape_methods
  end

  # Retrieves the Logs status for the Amazon Security Lake account.
  class DataLakeSourceStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Defines path the stored logs are available which has information on
    # your systems, applications, and services.
    member resource : ::String, "resource"

    # The health status of services, including error codes and patterns.
    member status : (AWS::SecurityLake::SourceCollectionStatus | ::String), "status", converter: AWS::SecurityLake::Converters::SourceCollectionStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SecurityLake::DataLakeStatus, DataLakeStatus,
    {Initialized, "INITIALIZED", ""},
    {Pending, "PENDING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # The details of the last `UpdateDataLake` or `DeleteDataLake` API request
  # which failed.
  class DataLakeUpdateException
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reason for the exception of the last `UpdateDataLake`or
    # `DeleteDataLake` API request.
    member reason : ::String, "reason"

    # The reason code for the exception of the last `UpdateDataLake` or
    # `DeleteDataLake` API request.
    member code : ::String, "code"

    define_shape_methods
  end

  # The status of the last `UpdateDataLake` or `DeleteDataLake` API request.
  # This is set to Completed after the configuration is updated, or removed
  # if deletion of the data lake is successful.
  class DataLakeUpdateStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID for the last `UpdateDataLake` or `DeleteDataLake` API
    # request.
    member request_id : ::String, "requestId"

    # The status of the last `UpdateDataLake` or `DeleteDataLake` API
    # request that was requested.
    member status : (AWS::SecurityLake::DataLakeStatus | ::String), "status", converter: AWS::SecurityLake::Converters::DataLakeStatus

    # The details of the last `UpdateDataLake`or `DeleteDataLake` API
    # request which failed.
    member exception : AWS::SecurityLake::DataLakeUpdateException, "exception"

    define_shape_methods
  end

  class DeleteAwsLogSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify the natively-supported Amazon Web Services service to remove
    # as a source in Security Lake.
    member sources : ::Array(AWS::SecurityLake::AwsLogSourceConfiguration), "sources", required: true

    define_shape_methods
  end

  class DeleteAwsLogSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Deletion of the Amazon Web Services sources failed as the account is
    # not a part of the organization.
    member failed : ::Array(::String), "failed"

    define_shape_methods
  end

  class DeleteCustomLogSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source name of custom log source that you want to delete.
    member source_name : ::String, "sourceName", ignore_serialize: true, required: true, http: {location: :label, wire: "sourceName"}

    # The source version for the third-party custom source. You can limit
    # the custom source removal to the specified source version.
    member source_version : ::String, "sourceVersion", ignore_serialize: true, http: {location: :query, wire: "sourceVersion"}

    define_shape_methods
  end

  class DeleteCustomLogSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDataLakeExceptionSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DeleteDataLakeExceptionSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDataLakeOrganizationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Turns off automatic enablement of Security Lake for member accounts
    # that are added to an organization.
    member auto_enable_new_account : ::Array(AWS::SecurityLake::DataLakeAutoEnableNewAccountConfiguration), "autoEnableNewAccount"

    define_shape_methods
  end

  class DeleteDataLakeOrganizationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDataLakeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of Regions where Security Lake is enabled.
    member regions : ::Array(::String), "regions", required: true

    define_shape_methods
  end

  class DeleteDataLakeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSubscriberNotificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Security Lake subscriber account.
    member subscriber_id : ::String, "subscriberId", ignore_serialize: true, required: true, http: {location: :label, wire: "subscriberId"}

    define_shape_methods
  end

  class DeleteSubscriberNotificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSubscriberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A value created by Security Lake that uniquely identifies your
    # `DeleteSubscriber` API request.
    member subscriber_id : ::String, "subscriberId", ignore_serialize: true, required: true, http: {location: :label, wire: "subscriberId"}

    define_shape_methods
  end

  class DeleteSubscriberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeregisterDataLakeDelegatedAdministratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DeregisterDataLakeDelegatedAdministratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetDataLakeExceptionSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetDataLakeExceptionSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The subscription protocol to which exception notifications are posted.
    member subscription_protocol : ::String, "subscriptionProtocol"

    # The Amazon Web Services account where you receive exception
    # notifications.
    member notification_endpoint : ::String, "notificationEndpoint"

    # The expiration period and time-to-live (TTL). It is the duration of
    # time until which the exception message remains.
    member exception_time_to_live : ::Int64, "exceptionTimeToLive"

    define_shape_methods
  end

  class GetDataLakeOrganizationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetDataLakeOrganizationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration used for new accounts in Security Lake.
    member auto_enable_new_account : ::Array(AWS::SecurityLake::DataLakeAutoEnableNewAccountConfiguration), "autoEnableNewAccount"

    define_shape_methods
  end

  class GetDataLakeSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Web Services account ID for which a static snapshot of the
    # current Amazon Web Services Region, including enabled accounts and log
    # sources, is retrieved.
    member accounts : ::Array(::String), "accounts"

    # The maximum limit of accounts for which the static snapshot of the
    # current Region, including enabled accounts and log sources, is
    # retrieved.
    member max_results : ::Int32, "maxResults"

    # Lists if there are more results available. The value of nextToken is a
    # unique pagination token for each page. Repeat the call using the
    # returned token to retrieve the next page. Keep all other arguments
    # unchanged.
    #
    # Each pagination token expires after 24 hours. Using an expired
    # pagination token will return an HTTP 400 InvalidToken error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetDataLakeSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) created by you to provide to the
    # subscriber. For more information about ARNs and how to use them in
    # policies, see the [Amazon Security Lake User
    # Guide](https://docs.aws.amazon.com/security-lake/latest/userguide/subscriber-management.html).
    member data_lake_arn : ::String, "dataLakeArn"

    # The list of enabled accounts and enabled sources.
    member data_lake_sources : ::Array(AWS::SecurityLake::DataLakeSource), "dataLakeSources"

    # Lists if there are more results available. The value of nextToken is a
    # unique pagination token for each page. Repeat the call using the
    # returned token to retrieve the next page. Keep all other arguments
    # unchanged.
    #
    # Each pagination token expires after 24 hours. Using an expired
    # pagination token will return an HTTP 400 InvalidToken error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetSubscriberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A value created by Amazon Security Lake that uniquely identifies your
    # `GetSubscriber` API request.
    member subscriber_id : ::String, "subscriberId", ignore_serialize: true, required: true, http: {location: :label, wire: "subscriberId"}

    define_shape_methods
  end

  class GetSubscriberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The subscriber information for the specified subscriber ID.
    member subscriber : AWS::SecurityLake::SubscriberResource, "subscriber"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SecurityLake::HttpMethod, HttpMethod,
    {Post, "POST", ""},
    {Put, "PUT", ""},
  )

  # The configurations used for HTTPS subscriber notification.
  class HttpsNotificationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The subscription endpoint in Security Lake. If you prefer notification
    # with an HTTPs endpoint, populate this field.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the EventBridge API destinations IAM
    # role that you created. For more information about ARNs and how to use
    # them in policies, see [Managing data
    # access](https://docs.aws.amazon.com//security-lake/latest/userguide/subscriber-data-access.html)
    # and [Amazon Web Services Managed
    # Policies](https://docs.aws.amazon.com/security-lake/latest/userguide/security-iam-awsmanpol.html)
    # in the *Amazon Security Lake User Guide*.
    member target_role_arn : ::String, "targetRoleArn", required: true

    # The key name for the notification subscription.
    member authorization_api_key_name : ::String, "authorizationApiKeyName"

    # The key value for the notification subscription.
    member authorization_api_key_value : ::String, "authorizationApiKeyValue"

    # The HTTPS method used for the notification subscription.
    member http_method : (AWS::SecurityLake::HttpMethod | ::String), "httpMethod", converter: AWS::SecurityLake::Converters::HttpMethod

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Internal service exceptions are sometimes caused by transient issues.
  # Before you start troubleshooting, perform the operation again.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListDataLakeExceptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Web Services Regions from which exceptions are retrieved.
    member regions : ::Array(::String), "regions"

    # Lists the maximum number of failures in Security Lake.
    member max_results : ::Int32, "maxResults"

    # Lists if there are more results available. The value of nextToken is a
    # unique pagination token for each page. Repeat the call using the
    # returned token to retrieve the next page. Keep all other arguments
    # unchanged.
    #
    # Each pagination token expires after 24 hours. Using an expired
    # pagination token will return an HTTP 400 InvalidToken error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDataLakeExceptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the failures that cannot be retried.
    member exceptions : ::Array(AWS::SecurityLake::DataLakeException), "exceptions"

    # Lists if there are more results available. The value of nextToken is a
    # unique pagination token for each page. Repeat the call using the
    # returned token to retrieve the next page. Keep all other arguments
    # unchanged.
    #
    # Each pagination token expires after 24 hours. Using an expired
    # pagination token will return an HTTP 400 InvalidToken error.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDataLakesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of Regions where Security Lake is enabled.
    member regions : ::Array(::String), "regions", ignore_serialize: true, http: {location: :query, wire: "regions", list: true}

    define_shape_methods
  end

  class ListDataLakesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Retrieves the Security Lake configuration object.
    member data_lakes : ::Array(AWS::SecurityLake::DataLakeResource), "dataLakes"

    define_shape_methods
  end

  class ListLogSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of Amazon Web Services accounts for which log sources are
    # displayed.
    member accounts : ::Array(::String), "accounts"

    # The list of Regions for which log sources are displayed.
    member regions : ::Array(::String), "regions"

    # The list of sources for which log sources are displayed.
    member sources : ::Array(AWS::SecurityLake::LogSourceResource::Type), "sources", converter: AWS::SecurityLake::LogSourceResource::JSONArrayConverter

    # The maximum number of accounts for which the log sources are
    # displayed.
    member max_results : ::Int32, "maxResults"

    # If nextToken is returned, there are more results available. You can
    # repeat the call using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLogSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of log sources in your organization that send data to the
    # data lake.
    member sources : ::Array(AWS::SecurityLake::LogSource), "sources"

    # If nextToken is returned, there are more results available. You can
    # repeat the call using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSubscribersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If nextToken is returned, there are more results available. You can
    # repeat the call using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of accounts for which the configuration is
    # displayed.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListSubscribersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The subscribers available for the specified Security Lake account ID.
    member subscribers : ::Array(AWS::SecurityLake::SubscriberResource), "subscribers"

    # If nextToken is returned, there are more results available. You can
    # repeat the call using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Security Lake resource
    # for which you want to retrieve the tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each tag (key and value) that’s
    # associated with the Amazon Security Lake resource.
    member tags : ::Array(AWS::SecurityLake::Tag), "tags"

    define_shape_methods
  end

  # Amazon Security Lake can collect logs and events from natively-supported
  # Amazon Web Services services and custom sources.
  class LogSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specify the account from which you want to collect logs.
    member account : ::String, "account"

    # Specify the Regions from which you want to collect logs.
    member region : ::String, "region"

    # Specify the sources from which you want to collect logs.
    member sources : ::Array(AWS::SecurityLake::LogSourceResource::Type), "sources", converter: AWS::SecurityLake::LogSourceResource::JSONArrayConverter

    define_shape_methods
  end

  # The supported source types from which logs and events are collected in
  # Amazon Security Lake. For a list of supported Amazon Web Services
  # services, see the [Amazon Security Lake User
  # Guide](https://docs.aws.amazon.com/security-lake/latest/userguide/internal-sources.html).
  module LogSourceResource
    module Readers
      define_variant_readers(
        {as_aws_log_source, Variants::AwsLogSource, AWS::SecurityLake::AwsLogSourceResource},
        {as_custom_log_source, Variants::CustomLogSource, AWS::SecurityLake::CustomLogSourceResource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Amazon Security Lake supports log and event collection for natively
      # supported Amazon Web Services services. For more information, see the
      # [Amazon Security Lake User
      # Guide](https://docs.aws.amazon.com/security-lake/latest/userguide/internal-sources.html).
      class AwsLogSource
        getter value : AWS::SecurityLake::AwsLogSourceResource

        def initialize(@value : AWS::SecurityLake::AwsLogSourceResource)
        end

        include Readers
        override_variant_reader(as_aws_log_source, AWS::SecurityLake::AwsLogSourceResource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityLake::AwsLogSourceResource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Amazon Security Lake supports custom source types. For more
      # information, see the [Amazon Security Lake User
      # Guide](https://docs.aws.amazon.com/security-lake/latest/userguide/custom-sources.html).
      class CustomLogSource
        getter value : AWS::SecurityLake::CustomLogSourceResource

        def initialize(@value : AWS::SecurityLake::CustomLogSourceResource)
        end

        include Readers
        override_variant_reader(as_custom_log_source, AWS::SecurityLake::CustomLogSourceResource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityLake::CustomLogSourceResource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AwsLogSource | Variants::CustomLogSource | Unknown

    define_variant_factories(
      {aws_log_source, AwsLogSource, AWS::SecurityLake::AwsLogSourceResource},
      {custom_log_source, CustomLogSource, AWS::SecurityLake::CustomLogSourceResource},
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
                 when "awsLogSource"    then Variants::AwsLogSource.new(pull)
                 when "customLogSource" then Variants::CustomLogSource.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "LogSourceResource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "LogSourceResource",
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
              in Variants::AwsLogSource    then "awsLogSource"
              in Variants::CustomLogSource then "customLogSource"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SecurityLake::LogSourceResource::Unknown"))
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
        pull.read_array { arr << ::AWS::SecurityLake::LogSourceResource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SecurityLake::LogSourceResource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SecurityLake::LogSourceResource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SecurityLake::LogSourceResource.to_json(__v, json) } }
        end
      end
    end
  end

  # Specify the configurations you want to use for subscriber notification to
  # notify the subscriber when new data is written to the data lake for
  # sources that the subscriber consumes in Security Lake.
  module NotificationConfiguration
    module Readers
      define_variant_readers(
        {as_sqs_notification_configuration, Variants::SqsNotificationConfiguration, AWS::SecurityLake::SqsNotificationConfiguration},
        {as_https_notification_configuration, Variants::HttpsNotificationConfiguration, AWS::SecurityLake::HttpsNotificationConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configurations for SQS subscriber notification.
      class SqsNotificationConfiguration
        getter value : AWS::SecurityLake::SqsNotificationConfiguration

        def initialize(@value : AWS::SecurityLake::SqsNotificationConfiguration)
        end

        include Readers
        override_variant_reader(as_sqs_notification_configuration, AWS::SecurityLake::SqsNotificationConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityLake::SqsNotificationConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configurations used for HTTPS subscriber notification.
      class HttpsNotificationConfiguration
        getter value : AWS::SecurityLake::HttpsNotificationConfiguration

        def initialize(@value : AWS::SecurityLake::HttpsNotificationConfiguration)
        end

        include Readers
        override_variant_reader(as_https_notification_configuration, AWS::SecurityLake::HttpsNotificationConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SecurityLake::HttpsNotificationConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SqsNotificationConfiguration | Variants::HttpsNotificationConfiguration | Unknown

    define_variant_factories(
      {sqs_notification_configuration, SqsNotificationConfiguration, AWS::SecurityLake::SqsNotificationConfiguration},
      {https_notification_configuration, HttpsNotificationConfiguration, AWS::SecurityLake::HttpsNotificationConfiguration},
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
                 when "sqsNotificationConfiguration"   then Variants::SqsNotificationConfiguration.new(pull)
                 when "httpsNotificationConfiguration" then Variants::HttpsNotificationConfiguration.new(pull)
                 else                                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "NotificationConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "NotificationConfiguration",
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
              in Variants::SqsNotificationConfiguration   then "sqsNotificationConfiguration"
              in Variants::HttpsNotificationConfiguration then "httpsNotificationConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SecurityLake::NotificationConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::SecurityLake::NotificationConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SecurityLake::NotificationConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SecurityLake::NotificationConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SecurityLake::NotificationConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  class RegisterDataLakeDelegatedAdministratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services account ID of the Security Lake delegated
    # administrator.
    member account_id : ::String, "accountId", required: true

    define_shape_methods
  end

  class RegisterDataLakeDelegatedAdministratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The name of the resource that could not be found.
    member resource_name : ::String, "resourceName"

    # The type of the resource that could not be found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The resource could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SecurityLake::SourceCollectionStatus, SourceCollectionStatus,
    {Collecting, "COLLECTING", ""},
    {Misconfigured, "MISCONFIGURED", ""},
    {NotCollecting, "NOT_COLLECTING", ""},
  )

  # The configurations used for EventBridge subscriber notification.
  class SqsNotificationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Provides details about the Amazon Security Lake account subscription.
  # Subscribers are notified of new objects for a source as the data is
  # written to your Amazon S3 bucket for Security Lake.
  class SubscriberResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The subscriber ID of the Amazon Security Lake subscriber account.
    member subscriber_id : ::String, "subscriberId", required: true

    # **Required.**
    # The subscriber ARN of the Amazon Security Lake subscriber account.
    member subscriber_arn : ::String, "subscriberArn", required: true

    # **Required.**
    # The Amazon Web Services identity used to access your data.
    member subscriber_identity : AWS::SecurityLake::AwsIdentity, "subscriberIdentity", required: true

    # **Required.**
    # The name of your Amazon Security Lake subscriber account.
    member subscriber_name : ::String, "subscriberName", required: true

    # **Required.**
    # Amazon Security Lake supports log and event collection for natively
    # supported Amazon Web Services services. For more information, see the
    # [Amazon Security Lake User
    # Guide](https://docs.aws.amazon.com/security-lake/latest/userguide/source-management.html).
    member sources : ::Array(AWS::SecurityLake::LogSourceResource::Type), "sources", converter: AWS::SecurityLake::LogSourceResource::JSONArrayConverter, required: true

    # The subscriber descriptions for a subscriber account. The description
    # for a subscriber includes `subscriberName`, `accountID`, `externalID`,
    # and `subscriberId`.
    member subscriber_description : ::String, "subscriberDescription"

    # You can choose to notify subscribers of new objects with an Amazon
    # Simple Queue Service (Amazon SQS) queue or through messaging to an
    # HTTPS endpoint provided by the subscriber.
    #
    # Subscribers can consume data by directly querying Lake Formation
    # tables in your Amazon S3 bucket through services like Amazon Athena.
    # This subscription type is defined as `LAKEFORMATION`.
    member access_types : ::Array((AWS::SecurityLake::AccessType | ::String)), "accessTypes", converter: ::JSON::ArrayConverter(AWS::SecurityLake::Converters::AccessType)

    # The Amazon Resource Name (ARN) specifying the role of the subscriber.
    member role_arn : ::String, "roleArn"

    # The ARN for the Amazon S3 bucket.
    member s3_bucket_arn : ::String, "s3BucketArn"

    # The subscriber endpoint to which exception messages are posted.
    member subscriber_endpoint : ::String, "subscriberEndpoint"

    # The subscriber status of the Amazon Security Lake subscriber account.
    member subscriber_status : (AWS::SecurityLake::SubscriberStatus | ::String), "subscriberStatus", converter: AWS::SecurityLake::Converters::SubscriberStatus

    # The Amazon Resource Name (ARN) which uniquely defines the Amazon Web
    # Services RAM resource share. Before accepting the RAM resource share
    # invitation, you can view details related to the RAM resource share.
    #
    # This field is available only for Lake Formation subscribers created
    # after March 8, 2023.
    member resource_share_arn : ::String, "resourceShareArn"

    # The name of the resource share.
    member resource_share_name : ::String, "resourceShareName"

    # The date and time when the subscriber was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time when the subscriber was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SecurityLake::SubscriberStatus, SubscriberStatus,
    {Active, "ACTIVE", ""},
    {Deactivated, "DEACTIVATED", ""},
    {Pending, "PENDING", ""},
    {Ready, "READY", ""},
  )

  # A *tag* is a label that you can define and associate with Amazon Web
  # Services resources, including certain types of Amazon Security Lake
  # resources. Tags can help you identify, categorize, and manage resources
  # in different ways, such as by owner, environment, or other criteria. You
  # can associate tags with the following types of Security Lake resources:
  # subscribers, and the data lake configuration for your Amazon Web
  # Services account in individual Amazon Web Services Regions.
  #
  # A resource can have up to 50 tags. Each tag consists of a required *tag
  # key* and an associated *tag value*. A *tag key* is a general label that
  # acts as a category for a more specific tag value. Each tag key must be
  # unique and it can have only one tag value. A *tag value* acts as a
  # descriptor for a tag key. Tag keys and values are case sensitive. They
  # can contain letters, numbers, spaces, or the following symbols: _ . : /
  # = + @ -
  #
  # For more information, see [Tagging Amazon Security Lake
  # resources](https://docs.aws.amazon.com/security-lake/latest/userguide/tagging-resources.html)
  # in the *Amazon Security Lake User Guide*.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tag. This is a general label that acts as a category
    # for a more specific tag value (`value`).
    member key : ::String, "key", required: true

    # **Required.**
    # The value that’s associated with the specified tag key (`key`). This
    # value acts as a descriptor for the tag key. A tag value cannot be
    # null, but it can be an empty string.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Security Lake resource to
    # add or update the tags for.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # An array of objects, one for each tag (key and value) to associate
    # with the Amazon Security Lake resource. For each tag, you must specify
    # both a tag key and a tag value. A tag value cannot be null, but it can
    # be an empty string.
    member tags : ::Array(AWS::SecurityLake::Tag), "tags", required: true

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

    member message : ::String, "message"

    # The code for the service in Service Quotas.
    member service_code : ::String, "serviceCode"

    # That the rate of requests to Security Lake is exceeding the request
    # quotas for your Amazon Web Services account.
    member quota_code : ::String, "quotaCode"

    # Retry the request after the specified time.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The limit on the number of requests per second was exceeded.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Security Lake resource to
    # remove one or more tags from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of one or more tag keys. For each value in the list, specify
    # the tag key for a tag to remove from the Amazon Security Lake
    # resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDataLakeExceptionSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The subscription protocol to which exception messages are posted.
    member subscription_protocol : ::String, "subscriptionProtocol", required: true

    # **Required.**
    # The account that is subscribed to receive exception notifications.
    member notification_endpoint : ::String, "notificationEndpoint", required: true

    # The time-to-live (TTL) for the exception message to remain. It is the
    # duration of time until which the exception message remains.
    member exception_time_to_live : ::Int64, "exceptionTimeToLive"

    define_shape_methods
  end

  class UpdateDataLakeExceptionSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDataLakeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the Region or Regions that will contribute data to the
    # rollup region.
    member configurations : ::Array(AWS::SecurityLake::DataLakeConfiguration), "configurations", required: true

    # The Amazon Resource Name (ARN) used to create and update the Glue
    # table. This table contains partitions generated by the ingestion and
    # normalization of Amazon Web Services log sources and custom sources.
    member meta_store_manager_role_arn : ::String, "metaStoreManagerRoleArn"

    define_shape_methods
  end

  class UpdateDataLakeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The created Security Lake configuration object.
    member data_lakes : ::Array(AWS::SecurityLake::DataLakeResource), "dataLakes"

    define_shape_methods
  end

  class UpdateSubscriberNotificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The subscription ID for which the subscription notification is
    # specified.
    member subscriber_id : ::String, "subscriberId", ignore_serialize: true, required: true, http: {location: :label, wire: "subscriberId"}

    # **Required.**
    # The configuration for subscriber notification.
    member configuration : AWS::SecurityLake::NotificationConfiguration::Type, "configuration", converter: AWS::SecurityLake::NotificationConfiguration, required: true

    define_shape_methods
  end

  class UpdateSubscriberNotificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The subscriber endpoint to which exception messages are posted.
    member subscriber_endpoint : ::String, "subscriberEndpoint"

    define_shape_methods
  end

  class UpdateSubscriberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A value created by Security Lake that uniquely identifies your
    # subscription.
    member subscriber_id : ::String, "subscriberId", ignore_serialize: true, required: true, http: {location: :label, wire: "subscriberId"}

    # The Amazon Web Services identity used to access your data.
    member subscriber_identity : AWS::SecurityLake::AwsIdentity, "subscriberIdentity"

    # The name of the Security Lake account subscriber.
    member subscriber_name : ::String, "subscriberName"

    # The description of the Security Lake account subscriber.
    member subscriber_description : ::String, "subscriberDescription"

    # The supported Amazon Web Services services from which logs and events
    # are collected. For the list of supported Amazon Web Services services,
    # see the [Amazon Security Lake User
    # Guide](https://docs.aws.amazon.com/security-lake/latest/userguide/internal-sources.html).
    member sources : ::Array(AWS::SecurityLake::LogSourceResource::Type), "sources", converter: AWS::SecurityLake::LogSourceResource::JSONArrayConverter

    define_shape_methods
  end

  class UpdateSubscriberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated subscriber information.
    member subscriber : AWS::SecurityLake::SubscriberResource, "subscriber"

    define_shape_methods
  end
end
