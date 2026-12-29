require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Lightsail
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "code"

    member docs : ::String, "docs"

    member message : ::String, "message"

    member tip : ::String, "tip"

    define_shape_methods
  end

  # Lightsail throws this exception when the user cannot be authenticated or
  # uses invalid credentials to access a resource.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::AccessDirection, AccessDirection,
    {Inbound, "inbound", ""},
    {Outbound, "outbound", ""},
  )

  # Describes an access key for an Amazon Lightsail bucket.
  #
  # Access keys grant full programmatic access to the specified bucket and
  # its objects. You can have a maximum of two access keys per bucket. Use
  # the
  # [CreateBucketAccessKey](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_CreateBucketAccessKey.html)
  # action to create an access key for a specific bucket. For more
  # information about access keys, see [Creating access keys for a bucket in
  # Amazon
  # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-creating-bucket-access-keys)
  # in the *Amazon Lightsail Developer Guide*.
  #
  # **Important:**
  #
  # The `secretAccessKey` value is returned only in response to the
  # `CreateBucketAccessKey` action. You can get a secret access key only
  # when you first create an access key; you cannot get the secret access
  # key later. If you lose the secret access key, you must create a new
  # access key.
  class AccessKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the access key.
    member access_key_id : ::String, "accessKeyId"

    # The secret access key used to sign requests.
    #
    # You should store the secret access key in a safe location. We
    # recommend that you delete the access key if the secret access key is
    # compromised.
    member secret_access_key : ::String, "secretAccessKey"

    # The status of the access key.
    #
    # A status of `Active` means that the key is valid, while `Inactive`
    # means it is not.
    member status : (AWS::Lightsail::StatusType | ::String), "status", converter: AWS::Lightsail::Converters::StatusType

    # The timestamp when the access key was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # An object that describes the last time the access key was used.
    #
    # **Note:**
    #
    # This object does not include data in the response of a
    # [CreateBucketAccessKey](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_CreateBucketAccessKey.html)
    # action. If the access key has not been used, the `region` and
    # `serviceName` values are `N/A`, and the `lastUsedDate` value is null.
    member last_used : AWS::Lightsail::AccessKeyLastUsed, "lastUsed"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_key_id="
      io << "[REDACTED]"
      io << ", secret_access_key="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_used="
      @last_used.inspect(io)
      io << ">"
    end
  end

  # Describes the last time an access key was used.
  #
  # **Note:**
  #
  # This object does not include data in the response of a
  # [CreateBucketAccessKey](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_CreateBucketAccessKey.html)
  # action.
  class AccessKeyLastUsed
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time when the access key was most recently used.
    #
    # This value is null if the access key has not been used.
    member last_used_date : ::Time, "lastUsedDate", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where this access key was most recently
    # used.
    #
    # This value is `N/A` if the access key has not been used.
    member region : ::String, "region"

    # The name of the Amazon Web Services service with which this access key
    # was most recently used.
    #
    # This value is `N/A` if the access key has not been used.
    member service_name : ::String, "serviceName"

    define_shape_methods
  end

  # Describes the anonymous access permissions for an Amazon Lightsail
  # bucket and its objects.
  #
  # For more information about bucket access permissions, see [Understanding
  # bucket permissions in Amazon
  # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-understanding-bucket-permissions)
  # in the
  #
  # *Amazon Lightsail Developer Guide*.
  class AccessRules
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the anonymous access to all objects in a bucket.
    #
    # The following options can be specified:
    #
    # - `public` - Sets all objects in the bucket to public (read-only),
    #   making them readable by anyone in the world. If the `getObject`
    #   value is set to `public`, then all objects in the bucket default to
    #   public regardless of the `allowPublicOverrides` value.
    # - `private` - Sets all objects in the bucket to private, making them
    #   readable only by you or anyone you give access to. If the
    #   `getObject` value is set to `private`, and the
    #   `allowPublicOverrides` value is set to `true`, then all objects in
    #   the bucket default to private unless they are configured with a
    #   `public-read` ACL. Individual objects with a `public-read` ACL are
    #   readable by anyone in the world.
    member get_object : (AWS::Lightsail::AccessType | ::String), "getObject", converter: AWS::Lightsail::Converters::AccessType

    # A Boolean value that indicates whether the access control list (ACL)
    # permissions that are applied to individual objects override the
    # `getObject` option that is currently specified.
    #
    # When this is true, you can use the
    # [PutObjectAcl](https://docs.aws.amazon.com/AmazonS3/latest/API/API_PutObjectAcl.html)
    # Amazon S3 API action to set individual objects to public (read-only)
    # using the `public-read` ACL, or to private using the `private` ACL.
    member allow_public_overrides : ::Bool, "allowPublicOverrides"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::AccessType, AccessType,
    {Public, "public", ""},
    {Private, "private", ""},
  )

  # Describes the synchronization status of the Amazon Simple Storage
  # Service (Amazon S3) account-level block public access (BPA) feature for
  # your Lightsail buckets.
  #
  # The account-level BPA feature of Amazon S3 provides centralized controls
  # to limit public access to all Amazon S3 buckets in an account. BPA can
  # make all Amazon S3 buckets in an Amazon Web Services account private
  # regardless of the individual bucket and object permissions that are
  # configured. Lightsail buckets take into account the Amazon S3
  # account-level BPA configuration when allowing or denying public access.
  # To do this, Lightsail periodically fetches the account-level BPA
  # configuration from Amazon S3. When the account-level BPA status is
  # `InSync`, the Amazon S3 account-level BPA configuration is synchronized
  # and it applies to your Lightsail buckets. For more information about
  # Amazon Simple Storage Service account-level BPA and how it affects
  # Lightsail buckets, see [Block public access for buckets in Amazon
  # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-block-public-access-for-buckets)
  # in the *Amazon Lightsail Developer Guide*.
  class AccountLevelBpaSync
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the account-level BPA synchronization.
    #
    # The following statuses are possible:
    #
    # - `InSync` - Account-level BPA is synchronized. The Amazon S3
    #   account-level BPA configuration applies to your Lightsail buckets.
    # - `NeverSynced` - Synchronization has not yet happened. The Amazon S3
    #   account-level BPA configuration does not apply to your Lightsail
    #   buckets.
    # - `Failed` - Synchronization failed. The Amazon S3 account-level BPA
    #   configuration does not apply to your Lightsail buckets.
    # - `Defaulted` - Synchronization failed and account-level BPA for your
    #   Lightsail buckets is defaulted to *active*.
    #
    # **Note:**
    #
    # You might need to complete further actions if the status is `Failed`
    # or `Defaulted`. The `message` parameter provides more information for
    # those statuses.
    member status : (AWS::Lightsail::AccountLevelBpaSyncStatus | ::String), "status", converter: AWS::Lightsail::Converters::AccountLevelBpaSyncStatus

    # The timestamp of when the account-level BPA configuration was last
    # synchronized. This value is null when the account-level BPA
    # configuration has not been synchronized.
    member last_synced_at : ::Time, "lastSyncedAt", converter: AWS::JSON::EpochSecondsConverter

    # A message that provides a reason for a `Failed` or `Defaulted`
    # synchronization status.
    #
    # The following messages are possible:
    #
    # - `SYNC_ON_HOLD` - The synchronization has not yet happened. This
    #   status message occurs immediately after you create your first
    #   Lightsail bucket. This status message should change after the first
    #   synchronization happens, approximately 1 hour after the first bucket
    #   is created.
    # - `DEFAULTED_FOR_SLR_MISSING` - The synchronization failed because the
    #   required service-linked role is missing from your Amazon Web
    #   Services account. The account-level BPA configuration for your
    #   Lightsail buckets is defaulted to *active* until the synchronization
    #   can occur. This means that all your buckets are private and not
    #   publicly accessible. For more information about how to create the
    #   required service-linked role to allow synchronization, see [Using
    #   Service-Linked Roles for Amazon
    #   Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-using-service-linked-roles)
    #   in the *Amazon Lightsail Developer Guide*.
    # - `DEFAULTED_FOR_SLR_MISSING_ON_HOLD` - The synchronization failed
    #   because the required service-linked role is missing from your Amazon
    #   Web Services account. Account-level BPA is not yet configured for
    #   your Lightsail buckets. Therefore, only the bucket access
    #   permissions and individual object access permissions apply to your
    #   Lightsail buckets. For more information about how to create the
    #   required service-linked role to allow synchronization, see [Using
    #   Service-Linked Roles for Amazon
    #   Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-using-service-linked-roles)
    #   in the *Amazon Lightsail Developer Guide*.
    # - `Unknown` - The reason that synchronization failed is unknown.
    #   Contact Amazon Web Services Support for more information.
    member message : (AWS::Lightsail::BPAStatusMessage | ::String), "message", converter: AWS::Lightsail::Converters::BPAStatusMessage

    # A Boolean value that indicates whether account-level block public
    # access is affecting your Lightsail buckets.
    member bpa_impacts_lightsail : ::Bool, "bpaImpactsLightsail"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::AccountLevelBpaSyncStatus, AccountLevelBpaSyncStatus,
    {InSync, "InSync", ""},
    {Failed, "Failed", ""},
    {NeverSynced, "NeverSynced", ""},
    {Defaulted, "Defaulted", ""},
  )

  struct AccountSetupInProgressExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "code"

    member docs : ::String, "docs"

    member message : ::String, "message"

    member tip : ::String, "tip"

    define_shape_methods
  end

  # Lightsail throws this exception when an account is still in the setup in
  # progress state.
  class AccountSetupInProgressException < ServiceError
    json_error AccountSetupInProgressExceptionPayload, message: message, message_key: "message"
  end

  # Describes an add-on that is enabled for an Amazon Lightsail resource.
  class AddOn
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the add-on.
    member name : ::String, "name"

    # The status of the add-on.
    member status : ::String, "status"

    # The daily time when an automatic snapshot is created.
    #
    # The time shown is in `HH:00` format, and in Coordinated Universal Time
    # (UTC).
    #
    # The snapshot is automatically created between the time shown and up to
    # 45 minutes after.
    member snapshot_time_of_day : ::String, "snapshotTimeOfDay"

    # The next daily time an automatic snapshot will be created.
    #
    # The time shown is in `HH:00` format, and in Coordinated Universal Time
    # (UTC).
    #
    # The snapshot is automatically created between the time shown and up to
    # 45 minutes after.
    member next_snapshot_time_of_day : ::String, "nextSnapshotTimeOfDay"

    # The trigger threshold of the action.
    #
    # **Important:**
    #
    # This add-on only applies to Lightsail for Research resources.
    member threshold : ::String, "threshold"

    # The amount of idle time in minutes after which your virtual computer
    # will automatically stop.
    #
    # **Important:**
    #
    # This add-on only applies to Lightsail for Research resources.
    member duration : ::String, "duration"

    define_shape_methods
  end

  # Describes a request to enable, modify, or disable an add-on for an
  # Amazon Lightsail resource.
  #
  # **Note:**
  #
  # An additional cost may be associated with enabling add-ons. For more
  # information, see the [Lightsail pricing
  # page](https://aws.amazon.com/lightsail/pricing/).
  class AddOnRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The add-on type.
    member add_on_type : (AWS::Lightsail::AddOnType | ::String), "addOnType", converter: AWS::Lightsail::Converters::AddOnType, required: true

    # An object that represents additional parameters when enabling or
    # modifying the automatic snapshot add-on.
    member auto_snapshot_add_on_request : AWS::Lightsail::AutoSnapshotAddOnRequest, "autoSnapshotAddOnRequest"

    # An object that represents additional parameters when enabling or
    # modifying the `StopInstanceOnIdle` add-on.
    #
    # **Important:**
    #
    # This object only applies to Lightsail for Research resources.
    member stop_instance_on_idle_request : AWS::Lightsail::StopInstanceOnIdleRequest, "stopInstanceOnIdleRequest"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::AddOnType, AddOnType,
    {AutoSnapshot, "AutoSnapshot", ""},
    {StopInstanceOnIdle, "StopInstanceOnIdle", ""},
  )

  # Describes an alarm.
  #
  # An alarm is a way to monitor your Lightsail resource metrics. For more
  # information, see [Alarms in Amazon
  # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-alarms).
  class Alarm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the alarm.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the alarm.
    member arn : ::String, "arn"

    # The timestamp when the alarm was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # An object that lists information about the location of the alarm.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The Lightsail resource type of the alarm.
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The support code. Include this code in your email to support when you
    # have questions about your Lightsail alarm. This code enables our
    # support team to look up your Lightsail information more easily.
    member support_code : ::String, "supportCode"

    # An object that lists information about the resource monitored by the
    # alarm.
    member monitored_resource_info : AWS::Lightsail::MonitoredResourceInfo, "monitoredResourceInfo"

    # The arithmetic operation used when comparing the specified statistic
    # and threshold.
    member comparison_operator : (AWS::Lightsail::ComparisonOperator | ::String), "comparisonOperator", converter: AWS::Lightsail::Converters::ComparisonOperator

    # The number of periods over which data is compared to the specified
    # threshold.
    member evaluation_periods : ::Int32, "evaluationPeriods"

    # The period, in seconds, over which the statistic is applied.
    member period : ::Int32, "period"

    # The value against which the specified statistic is compared.
    member threshold : ::Float64, "threshold", converter: AWS::JSON::Float64Converter

    # The number of data points that must not within the specified threshold
    # to trigger the alarm.
    member datapoints_to_alarm : ::Int32, "datapointsToAlarm"

    # Specifies how the alarm handles missing data points.
    #
    # An alarm can treat missing data in the following ways:
    #
    # - `breaching` - Assume the missing data is not within the threshold.
    #   Missing data counts towards the number of times the metric is not
    #   within the threshold.
    # - `notBreaching` - Assume the missing data is within the threshold.
    #   Missing data does not count towards the number of times the metric
    #   is not within the threshold.
    # - `ignore` - Ignore the missing data. Maintains the current alarm
    #   state.
    # - `missing` - Missing data is treated as missing.
    member treat_missing_data : (AWS::Lightsail::TreatMissingData | ::String), "treatMissingData", converter: AWS::Lightsail::Converters::TreatMissingData

    # The statistic for the metric associated with the alarm.
    #
    # The following statistics are available:
    #
    # - `Minimum` - The lowest value observed during the specified period.
    #   Use this value to determine low volumes of activity for your
    #   application.
    # - `Maximum` - The highest value observed during the specified period.
    #   Use this value to determine high volumes of activity for your
    #   application.
    # - `Sum` - All values submitted for the matching metric added together.
    #   You can use this statistic to determine the total volume of a
    #   metric.
    # - `Average` - The value of Sum / SampleCount during the specified
    #   period. By comparing this statistic with the Minimum and Maximum
    #   values, you can determine the full scope of a metric and how close
    #   the average use is to the Minimum and Maximum values. This
    #   comparison helps you to know when to increase or decrease your
    #   resources.
    # - `SampleCount` - The count, or number, of data points used for the
    #   statistical calculation.
    member statistic : (AWS::Lightsail::MetricStatistic | ::String), "statistic", converter: AWS::Lightsail::Converters::MetricStatistic

    # The name of the metric associated with the alarm.
    member metric_name : (AWS::Lightsail::MetricName | ::String), "metricName", converter: AWS::Lightsail::Converters::MetricName

    # The current state of the alarm.
    #
    # An alarm has the following possible states:
    #
    # - `ALARM` - The metric is outside of the defined threshold.
    # - `INSUFFICIENT_DATA` - The alarm has just started, the metric is not
    #   available, or not enough data is available for the metric to
    #   determine the alarm state.
    # - `OK` - The metric is within the defined threshold.
    member state : (AWS::Lightsail::AlarmState | ::String), "state", converter: AWS::Lightsail::Converters::AlarmState

    # The unit of the metric associated with the alarm.
    member unit : (AWS::Lightsail::MetricUnit | ::String), "unit", converter: AWS::Lightsail::Converters::MetricUnit

    # The contact protocols for the alarm, such as `Email`, `SMS` (text
    # messaging), or both.
    member contact_protocols : ::Array((AWS::Lightsail::ContactProtocol | ::String)), "contactProtocols", converter: ::JSON::ArrayConverter(AWS::Lightsail::Converters::ContactProtocol)

    # The alarm states that trigger a notification.
    member notification_triggers : ::Array((AWS::Lightsail::AlarmState | ::String)), "notificationTriggers", converter: ::JSON::ArrayConverter(AWS::Lightsail::Converters::AlarmState)

    # Indicates whether the alarm is enabled.
    member notification_enabled : ::Bool, "notificationEnabled"

    # The tag keys and optional values for the resource. For more
    # information about tags in Lightsail, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::AlarmState, AlarmState,
    {Ok, "OK", ""},
    {Alarm, "ALARM", ""},
    {InsufficientData, "INSUFFICIENT_DATA", ""},
  )

  class AllocateStaticIpRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the static IP address.
    member static_ip_name : ::String, "staticIpName", required: true

    define_shape_methods
  end

  class AllocateStaticIpResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::AppCategory, AppCategory,
    {Lfr, "LfR", ""},
  )

  class AttachCertificateToDistributionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the distribution that the certificate will be attached to.
    #
    # Use the `GetDistributions` action to get a list of distribution names
    # that you can specify.
    member distribution_name : ::String, "distributionName", required: true

    # **Required.**
    # The name of the certificate to attach to a distribution.
    #
    # Only certificates with a status of `ISSUED` can be attached to a
    # distribution.
    #
    # Use the `GetCertificates` action to get a list of certificate names
    # that you can specify.
    #
    # **Note:**
    #
    # This is the name of the certificate resource type and is used only to
    # reference the certificate in other API actions. It can be different
    # than the domain name of the certificate. For example, your certificate
    # name might be `WordPress-Blog-Certificate` and the domain name of the
    # certificate might be `example.com`.
    member certificate_name : ::String, "certificateName", required: true

    define_shape_methods
  end

  class AttachCertificateToDistributionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the result of the action, such as the status
    # of the request, the timestamp of the request, and the resources
    # affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  class AttachDiskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique Lightsail disk name (`my-disk`).
    member disk_name : ::String, "diskName", required: true

    # **Required.**
    # The name of the Lightsail instance where you want to utilize the
    # storage disk.
    member instance_name : ::String, "instanceName", required: true

    # **Required.**
    # The disk path to expose to the instance (`/dev/xvdf`).
    member disk_path : ::String, "diskPath", required: true

    # A Boolean value used to determine the automatic mounting of a storage
    # volume to a virtual computer. The default value is `False`.
    #
    # **Important:**
    #
    # This value only applies to Lightsail for Research resources.
    member auto_mounting : ::Bool, "autoMounting"

    define_shape_methods
  end

  class AttachDiskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class AttachInstancesToLoadBalancerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "loadBalancerName", required: true

    # **Required.**
    # An array of strings representing the instance name(s) you want to
    # attach to your load balancer.
    #
    # An instance must be `running` before you can attach it to your load
    # balancer.
    #
    # There are no additional limits on the number of instances you can
    # attach to your load balancer, aside from the limit of Lightsail
    # instances you can create in your account (20).
    member instance_names : ::Array(::String), "instanceNames", required: true

    define_shape_methods
  end

  class AttachInstancesToLoadBalancerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class AttachLoadBalancerTlsCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the load balancer to which you want to associate the
    # SSL/TLS certificate.
    member load_balancer_name : ::String, "loadBalancerName", required: true

    # **Required.**
    # The name of your SSL/TLS certificate.
    member certificate_name : ::String, "certificateName", required: true

    define_shape_methods
  end

  class AttachLoadBalancerTlsCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    #
    # These SSL/TLS certificates are only usable by Lightsail load
    # balancers. You can't get the certificate and use it for another
    # purpose.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class AttachStaticIpRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the static IP.
    member static_ip_name : ::String, "staticIpName", required: true

    # **Required.**
    # The instance name to which you want to attach the static IP address.
    member instance_name : ::String, "instanceName", required: true

    define_shape_methods
  end

  class AttachStaticIpResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  # Describes a block storage disk that is attached to an instance, and is
  # included in an automatic snapshot.
  class AttachedDisk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The path of the disk (`/dev/xvdf`).
    member path : ::String, "path"

    # The size of the disk in GB.
    member size_in_gb : ::Int32, "sizeInGb"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::AutoMountStatus, AutoMountStatus,
    {Failed, "Failed", ""},
    {Pending, "Pending", ""},
    {Mounted, "Mounted", ""},
    {NotMounted, "NotMounted", ""},
  )

  # Describes a request to enable or modify the automatic snapshot add-on
  # for an Amazon Lightsail instance or disk.
  #
  # When you modify the automatic snapshot time for a resource, it is
  # typically effective immediately except under the following conditions:
  #
  # - If an automatic snapshot has been created for the current day, and you
  #   change the snapshot time to a later time of day, then the new snapshot
  #   time will be effective the following day. This ensures that two
  #   snapshots are not created for the current day.
  # - If an automatic snapshot has not yet been created for the current day,
  #   and you change the snapshot time to an earlier time of day, then the
  #   new snapshot time will be effective the following day and a snapshot
  #   is automatically created at the previously set time for the current
  #   day. This ensures that a snapshot is created for the current day.
  # - If an automatic snapshot has not yet been created for the current day,
  #   and you change the snapshot time to a time that is within 30 minutes
  #   from your current time, then the new snapshot time will be effective
  #   the following day and a snapshot is automatically created at the
  #   previously set time for the current day. This ensures that a snapshot
  #   is created for the current day, because 30 minutes is required between
  #   your current time and the new snapshot time that you specify.
  # - If an automatic snapshot is scheduled to be created within 30 minutes
  #   from your current time and you change the snapshot time, then the new
  #   snapshot time will be effective the following day and a snapshot is
  #   automatically created at the previously set time for the current day.
  #   This ensures that a snapshot is created for the current day, because
  #   30 minutes is required between your current time and the new snapshot
  #   time that you specify.
  class AutoSnapshotAddOnRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The daily time when an automatic snapshot will be created.
    #
    # Constraints:
    #
    # - Must be in `HH:00` format, and in an hourly increment.
    # - Specified in Coordinated Universal Time (UTC).
    # - The snapshot will be automatically created between the time
    #   specified and up to 45 minutes after.
    member snapshot_time_of_day : ::String, "snapshotTimeOfDay"

    define_shape_methods
  end

  # Describes an automatic snapshot.
  class AutoSnapshotDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date of the automatic snapshot in `YYYY-MM-DD` format.
    member date : ::String, "date"

    # The timestamp when the automatic snapshot was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The status of the automatic snapshot.
    member status : (AWS::Lightsail::AutoSnapshotStatus | ::String), "status", converter: AWS::Lightsail::Converters::AutoSnapshotStatus

    # An array of objects that describe the block storage disks attached to
    # the instance when the automatic snapshot was created.
    member from_attached_disks : ::Array(AWS::Lightsail::AttachedDisk), "fromAttachedDisks"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::AutoSnapshotStatus, AutoSnapshotStatus,
    {Success, "Success", ""},
    {Failed, "Failed", ""},
    {InProgress, "InProgress", ""},
    {NotFound, "NotFound", ""},
  )

  # Describes an Availability Zone. This is returned only as part of a
  # `GetRegions` request.
  class AvailabilityZone
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Availability Zone. The format is `us-east-2a`
    # (case-sensitive).
    member zone_name : ::String, "zoneName"

    # The state of the Availability Zone.
    member state : ::String, "state"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::BPAStatusMessage, BPAStatusMessage,
    {DefaultedForSlrMissing, "DEFAULTED_FOR_SLR_MISSING", ""},
    {SyncOnHold, "SYNC_ON_HOLD", ""},
    {DefaultedForSlrMissingOnHold, "DEFAULTED_FOR_SLR_MISSING_ON_HOLD", ""},
    {Unknown, "Unknown", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::BehaviorEnum, BehaviorEnum,
    {DontCacheSetting, "dont-cache", ""},
    {CacheSetting, "cache", ""},
  )

  # Describes a blueprint (a virtual private server image).
  class Blueprint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for the virtual private server image (`app_wordpress_x_x` or
    # `app_lamp_x_x`).
    member blueprint_id : ::String, "blueprintId"

    # The friendly name of the blueprint (`Amazon Linux`).
    member name : ::String, "name"

    # The group name of the blueprint (`amazon-linux`).
    member group : ::String, "group"

    # The type of the blueprint (`os` or `app`).
    member type_ : (AWS::Lightsail::BlueprintType | ::String), "type", converter: AWS::Lightsail::Converters::BlueprintType

    # The description of the blueprint.
    member description : ::String, "description"

    # A Boolean value indicating whether the blueprint is active. Inactive
    # blueprints are listed to support customers with existing instances but
    # are not necessarily available for launch of new instances. Blueprints
    # are marked inactive when they become outdated due to operating system
    # updates or new application releases.
    member is_active : ::Bool, "isActive"

    # The minimum bundle power required to run this blueprint. For example,
    # you need a bundle with a power value of 500 or more to create an
    # instance that uses a blueprint with a minimum power value of 500. `0`
    # indicates that the blueprint runs on all instance sizes.
    member min_power : ::Int32, "minPower"

    # The version number of the operating system, application, or stack (
    # `2016.03.0`).
    member version : ::String, "version"

    # The version code.
    member version_code : ::String, "versionCode"

    # The product URL to learn more about the image or blueprint.
    member product_url : ::String, "productUrl"

    # The end-user license agreement URL for the image or blueprint.
    member license_url : ::String, "licenseUrl"

    # The operating system platform (either Linux/Unix-based or Windows
    # Server-based) of the blueprint.
    member platform : (AWS::Lightsail::InstancePlatform | ::String), "platform", converter: AWS::Lightsail::Converters::InstancePlatform

    # Virtual computer blueprints that are supported by Lightsail for
    # Research.
    #
    # **Important:**
    #
    # This parameter only applies to Lightsail for Research resources.
    member app_category : (AWS::Lightsail::AppCategory | ::String), "appCategory", converter: AWS::Lightsail::Converters::AppCategory

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::BlueprintType, BlueprintType,
    {Os, "os", ""},
    {App, "app", ""},
  )

  # Describes an Amazon Lightsail bucket.
  class Bucket
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Lightsail resource type of the bucket.
    member resource_type : ::String, "resourceType"

    # An object that describes the access rules of the bucket.
    member access_rules : AWS::Lightsail::AccessRules, "accessRules"

    # The Amazon Resource Name (ARN) of the bucket.
    member arn : ::String, "arn"

    # The ID of the bundle currently applied to the bucket.
    #
    # A bucket bundle specifies the monthly cost, storage space, and data
    # transfer quota for a bucket.
    #
    # Use the
    # [UpdateBucketBundle](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_UpdateBucketBundle.html)
    # action to change the bundle of a bucket.
    member bundle_id : ::String, "bundleId"

    # The timestamp when the distribution was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The URL of the bucket.
    member url : ::String, "url"

    # An object that describes the location of the bucket, such as the
    # Amazon Web Services Region and Availability Zone.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The name of the bucket.
    member name : ::String, "name"

    # The support code for a bucket. Include this code in your email to
    # support when you have questions about a Lightsail bucket. This code
    # enables our support team to look up your Lightsail information more
    # easily.
    member support_code : ::String, "supportCode"

    # The tag keys and optional values for the bucket. For more information,
    # see [Tags in Amazon
    # Lightsail](https://lightsail.aws.amazon.com/ls/docs/en/articles/amazon-lightsail-tags)
    # in the *Amazon Lightsail Developer Guide*.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # Indicates whether object versioning is enabled for the bucket.
    #
    # The following options can be configured:
    #
    # - `Enabled` - Object versioning is enabled.
    # - `Suspended` - Object versioning was previously enabled but is
    #   currently suspended. Existing object versions are retained.
    # - `NeverEnabled` - Object versioning has never been enabled.
    member object_versioning : ::String, "objectVersioning"

    # Indicates whether the bundle that is currently applied to a bucket can
    # be changed to another bundle.
    #
    # You can update a bucket's bundle only one time within a monthly Amazon
    # Web Services billing cycle.
    #
    # Use the
    # [UpdateBucketBundle](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_UpdateBucketBundle.html)
    # action to change a bucket's bundle.
    member able_to_update_bundle : ::Bool, "ableToUpdateBundle"

    # An array of strings that specify the Amazon Web Services account IDs
    # that have read-only access to the bucket.
    member readonly_access_accounts : ::Array(::String), "readonlyAccessAccounts"

    # An array of objects that describe Lightsail instances that have access
    # to the bucket.
    #
    # Use the
    # [SetResourceAccessForBucket](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_SetResourceAccessForBucket.html)
    # action to update the instances that have access to a bucket.
    member resources_receiving_access : ::Array(AWS::Lightsail::ResourceReceivingAccess), "resourcesReceivingAccess"

    # An object that describes the state of the bucket.
    member state : AWS::Lightsail::BucketState, "state"

    # An object that describes the access log configuration for the bucket.
    member access_log_config : AWS::Lightsail::BucketAccessLogConfig, "accessLogConfig"

    # An array of cross-origin resource sharing (CORS) rules that identify
    # origins and the HTTP methods that can be executed on your bucket. This
    # field is only included in the response when CORS configuration is
    # requested or when updating CORS configuration. For more information,
    # see [Configuring cross-origin resource sharing
    # (CORS)](https://docs.aws.amazon.com/lightsail/latest/userguide/configure-cors.html).
    member cors : AWS::Lightsail::BucketCorsConfig, "cors"

    define_shape_methods
  end

  # Describes the access log configuration for a bucket in the Amazon
  # Lightsail object storage service.
  #
  # For more information about bucket access logs, see [Logging bucket
  # requests using access logging in Amazon
  # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-bucket-access-logs)
  # in the *Amazon Lightsail Developer Guide*.
  class BucketAccessLogConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A Boolean value that indicates whether bucket access logging is
    # enabled for the bucket.
    member enabled : ::Bool, "enabled", required: true

    # The name of the bucket where the access logs are saved. The
    # destination can be a Lightsail bucket in the same account, and in the
    # same Amazon Web Services Region as the source bucket.
    #
    # **Note:**
    #
    # This parameter is required when enabling the access log for a bucket,
    # and should be omitted when disabling the access log.
    member destination : ::String, "destination"

    # The optional object prefix for the bucket access log.
    #
    # The prefix is an optional addition to the object key that organizes
    # your access log files in the destination bucket. For example, if you
    # specify a `logs/` prefix, then each log object will begin with the
    # `logs/` prefix in its key (for example,
    # `logs/2021-11-01-21-32-16-E568B2907131C0C0`).
    #
    # **Note:**
    #
    # This parameter can be optionally specified when enabling the access
    # log for a bucket, and should be omitted when disabling the access log.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # Describes the specifications of a bundle that can be applied to an
  # Amazon Lightsail bucket.
  #
  # A bucket bundle specifies the monthly cost, storage space, and data
  # transfer quota for a bucket.
  class BucketBundle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the bundle.
    member bundle_id : ::String, "bundleId"

    # The name of the bundle.
    member name : ::String, "name"

    # The monthly price of the bundle, in US dollars.
    member price : ::Float32, "price", converter: AWS::JSON::Float32Converter

    # The storage size of the bundle, in GB.
    member storage_per_month_in_gb : ::Int32, "storagePerMonthInGb"

    # The monthly network transfer quota of the bundle.
    member transfer_per_month_in_gb : ::Int32, "transferPerMonthInGb"

    # Indicates whether the bundle is active. Use for a new or existing
    # bucket.
    member is_active : ::Bool, "isActive"

    define_shape_methods
  end

  # Describes the cross-origin resource sharing (CORS) configuration for a
  # Lightsail bucket. CORS defines a way for client web applications that
  # are loaded in one domain to interact with resources in a different
  # domain. For more information, see [Configuring cross-origin resource
  # sharing
  # (CORS)](https://docs.aws.amazon.com/lightsail/latest/userguide/configure-cors.html).
  class BucketCorsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A set of origins and methods (cross-origin access that you want to
    # allow). You can add up to 20 rules to the configuration. The total
    # size is limited to 64 KB.
    member rules : ::Array(AWS::Lightsail::BucketCorsRule), "rules"

    define_shape_methods
  end

  # Describes a cross-origin resource sharing (CORS) rule for a Lightsail
  # bucket. CORS rules specify which origins are allowed to access the
  # bucket, which HTTP methods are allowed, and other access control
  # information. For more information, see [Configuring cross-origin
  # resource sharing
  # (CORS)](https://docs.aws.amazon.com/lightsail/latest/userguide/configure-cors.html).
  class BucketCorsRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTP methods that are allowed when accessing the bucket from the
    # specified origin. Each CORS rule must identify at least one origin and
    # one method.
    #
    # You can use the following HTTP methods:
    #
    # - `GET` - Retrieves data from the server, such as downloading files or
    #   viewing content.
    # - `PUT` - Uploads or replaces data on the server, such as uploading
    #   new files.
    # - `POST` - Sends data to the server for processing, such as submitting
    #   forms or creating new resources.
    # - `DELETE` - Removes data from the server, such as deleting files or
    #   resources.
    # - `HEAD` - Retrieves only the headers from the server without the
    #   actual content, useful for checking if a resource exists.
    member allowed_methods : ::Array(::String), "allowedMethods", required: true

    # **Required.**
    # One or more origins you want customers to be able to access the bucket
    # from. Each CORS rule must identify at least one origin and one method.
    member allowed_origins : ::Array(::String), "allowedOrigins", required: true

    # A unique identifier for the CORS rule. The ID value can be up to 255
    # characters long. The IDs help you find a rule in the configuration.
    member id : ::String, "id"

    # Headers that are specified in the `Access-Control-Request-Headers`
    # header. These headers are allowed in a preflight `OPTIONS` request. In
    # response to any preflight `OPTIONS` request, Amazon S3 returns any
    # requested headers that are allowed.
    member allowed_headers : ::Array(::String), "allowedHeaders"

    # One or more headers in the response that you want customers to be able
    # to access from their applications (for example, from a JavaScript
    # `XMLHttpRequest` object).
    member expose_headers : ::Array(::String), "exposeHeaders"

    # The time in seconds that your browser is to cache the preflight
    # response for the specified resource. A CORS rule can have only one
    # `maxAgeSeconds` element.
    member max_age_seconds : ::Int32, "maxAgeSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::BucketMetricName, BucketMetricName,
    {BucketSizeBytes, "BucketSizeBytes", ""},
    {NumberOfObjects, "NumberOfObjects", ""},
  )

  # Describes the state of an Amazon Lightsail bucket.
  class BucketState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state code of the bucket.
    #
    # The following codes are possible:
    #
    # - `OK` - The bucket is in a running state.
    # - `Unknown` - Creation of the bucket might have timed-out. You might
    #   want to delete the bucket and create a new one.
    member code : ::String, "code"

    # A message that describes the state of the bucket.
    member message : ::String, "message"

    define_shape_methods
  end

  # Describes a bundle, which is a set of specs describing your virtual
  # private server (or *instance*).
  class Bundle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The price in US dollars (`5.0`) of the bundle.
    member price : ::Float32, "price", converter: AWS::JSON::Float32Converter

    # The number of vCPUs included in the bundle (`2`).
    member cpu_count : ::Int32, "cpuCount"

    # The size of the SSD (`30`).
    member disk_size_in_gb : ::Int32, "diskSizeInGb"

    # The bundle ID (`micro_x_x`).
    member bundle_id : ::String, "bundleId"

    # The instance type (`micro`).
    member instance_type : ::String, "instanceType"

    # A Boolean value indicating whether the bundle is active.
    member is_active : ::Bool, "isActive"

    # A friendly name for the bundle (`Micro`).
    member name : ::String, "name"

    # A numeric value that represents the power of the bundle (`500`). You
    # can use the bundle's power value in conjunction with a blueprint's
    # minimum power value to determine whether the blueprint will run on the
    # bundle. For example, you need a bundle with a power value of 500 or
    # more to create an instance that uses a blueprint with a minimum power
    # value of 500.
    member power : ::Int32, "power"

    # The amount of RAM in GB (`2.0`).
    member ram_size_in_gb : ::Float32, "ramSizeInGb", converter: AWS::JSON::Float32Converter

    # The data transfer rate per month in GB (`2000`).
    member transfer_per_month_in_gb : ::Int32, "transferPerMonthInGb"

    # The operating system platform (Linux/Unix-based or Windows
    # Server-based) that the bundle supports. You can only launch a
    # `WINDOWS` bundle on a blueprint that supports the `WINDOWS` platform.
    # `LINUX_UNIX` blueprints require a `LINUX_UNIX` bundle.
    member supported_platforms : ::Array((AWS::Lightsail::InstancePlatform | ::String)), "supportedPlatforms", converter: ::JSON::ArrayConverter(AWS::Lightsail::Converters::InstancePlatform)

    # Virtual computer blueprints that are supported by a Lightsail for
    # Research bundle.
    #
    # **Important:**
    #
    # This parameter only applies to Lightsail for Research resources.
    member supported_app_categories : ::Array((AWS::Lightsail::AppCategory | ::String)), "supportedAppCategories", converter: ::JSON::ArrayConverter(AWS::Lightsail::Converters::AppCategory)

    # An integer that indicates the public ipv4 address count included in
    # the bundle, the value is either 0 or 1.
    member public_ipv4_address_count : ::Int32, "publicIpv4AddressCount"

    define_shape_methods
  end

  # Describes the default cache behavior of an Amazon Lightsail content
  # delivery network (CDN) distribution.
  class CacheBehavior
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cache behavior of the distribution.
    #
    # The following cache behaviors can be specified:
    #
    # - **`cache`** - This option is best for static sites. When specified,
    #   your distribution caches and serves your entire website as static
    #   content. This behavior is ideal for websites with static content
    #   that doesn't change depending on who views it, or for websites that
    #   don't use cookies, headers, or query strings to personalize content.
    # - **`dont-cache`** - This option is best for sites that serve a mix of
    #   static and dynamic content. When specified, your distribution caches
    #   and serve only the content that is specified in the distribution's
    #   `CacheBehaviorPerPath` parameter. This behavior is ideal for
    #   websites or web applications that use cookies, headers, and query
    #   strings to personalize content for individual users.
    member behavior : (AWS::Lightsail::BehaviorEnum | ::String), "behavior", converter: AWS::Lightsail::Converters::BehaviorEnum

    define_shape_methods
  end

  # Describes the per-path cache behavior of an Amazon Lightsail content
  # delivery network (CDN) distribution.
  #
  # A per-path cache behavior is used to override, or add an exception to,
  # the default cache behavior of a distribution. For example, if the
  # `cacheBehavior` is set to `cache`, then a per-path cache behavior can be
  # used to specify a directory, file, or file type that your distribution
  # will cache. Alternately, if the distribution's `cacheBehavior` is
  # `dont-cache`, then a per-path cache behavior can be used to specify a
  # directory, file, or file type that your distribution will not cache.
  class CacheBehaviorPerPath
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The path to a directory or file to cached, or not cache. Use an
    # asterisk symbol to specify wildcard directories (`path/to/assets/*`),
    # and file types (`*.html, *jpg, *js`). Directories and file paths are
    # case-sensitive.
    #
    # Examples:
    #
    # - Specify the following to cache all files in the document root of an
    #   Apache web server running on a Lightsail instance. `var/www/html/`
    # - Specify the following file to cache only the index page in the
    #   document root of an Apache web server. `var/www/html/index.html`
    # - Specify the following to cache only the .html files in the document
    #   root of an Apache web server. `var/www/html/*.html`
    # - Specify the following to cache only the .jpg, .png, and .gif files
    #   in the images sub-directory of the document root of an Apache web
    #   server. `var/www/html/images/*.jpg` `var/www/html/images/*.png`
    #   `var/www/html/images/*.gif` Specify the following to cache all files
    #   in the images sub-directory of the document root of an Apache web
    #   server. `var/www/html/images/`
    member path : ::String, "path"

    # The cache behavior for the specified path.
    #
    # You can specify one of the following per-path cache behaviors:
    #
    # - **`cache`** - This behavior caches the specified path.
    # - **`dont-cache`** - This behavior doesn't cache the specified path.
    member behavior : (AWS::Lightsail::BehaviorEnum | ::String), "behavior", converter: AWS::Lightsail::Converters::BehaviorEnum

    define_shape_methods
  end

  # Describes the cache settings of an Amazon Lightsail content delivery
  # network (CDN) distribution.
  #
  # These settings apply only to your distribution's `cacheBehaviors`
  # (including the `defaultCacheBehavior`) that have a `behavior` of
  # `cache`.
  class CacheSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default amount of time that objects stay in the distribution's
    # cache before the distribution forwards another request to the origin
    # to determine whether the content has been updated.
    #
    # **Note:**
    #
    # The value specified applies only when the origin does not add HTTP
    # headers such as `Cache-Control max-age`, `Cache-Control s-maxage`, and
    # `Expires` to objects.
    member default_ttl : ::Int64, "defaultTTL"

    # The minimum amount of time that objects stay in the distribution's
    # cache before the distribution forwards another request to the origin
    # to determine whether the object has been updated.
    #
    # A value of `0` must be specified for `minimumTTL` if the distribution
    # is configured to forward all headers to the origin.
    member minimum_ttl : ::Int64, "minimumTTL"

    # The maximum amount of time that objects stay in the distribution's
    # cache before the distribution forwards another request to the origin
    # to determine whether the object has been updated.
    #
    # The value specified applies only when the origin adds HTTP headers
    # such as `Cache-Control max-age`, `Cache-Control s-maxage`, and
    # `Expires` to objects.
    member maximum_ttl : ::Int64, "maximumTTL"

    # The HTTP methods that are processed and forwarded to the
    # distribution's origin.
    #
    # You can specify the following options:
    #
    # - `GET,HEAD` - The distribution forwards the `GET` and `HEAD` methods.
    # - `GET,HEAD,OPTIONS` - The distribution forwards the `GET`, `HEAD`,
    #   and `OPTIONS` methods.
    # - `GET,HEAD,OPTIONS,PUT,PATCH,POST,DELETE` - The distribution forwards
    #   the `GET`, `HEAD`, `OPTIONS`, `PUT`, `PATCH`, `POST`, and `DELETE`
    #   methods.
    #
    # If you specify the third option, you might need to restrict access to
    # your distribution's origin so users can't perform operations that you
    # don't want them to. For example, you might not want users to have
    # permission to delete objects from your origin.
    member allowed_http_methods : ::String, "allowedHTTPMethods"

    # The HTTP method responses that are cached by your distribution.
    #
    # You can specify the following options:
    #
    # - `GET,HEAD` - The distribution caches responses to the `GET` and
    #   `HEAD` methods.
    # - `GET,HEAD,OPTIONS` - The distribution caches responses to the `GET`,
    #   `HEAD`, and `OPTIONS` methods.
    member cached_http_methods : ::String, "cachedHTTPMethods"

    # An object that describes the cookies that are forwarded to the origin.
    # Your content is cached based on the cookies that are forwarded.
    member forwarded_cookies : AWS::Lightsail::CookieObject, "forwardedCookies"

    # An object that describes the headers that are forwarded to the origin.
    # Your content is cached based on the headers that are forwarded.
    member forwarded_headers : AWS::Lightsail::HeaderObject, "forwardedHeaders"

    # An object that describes the query strings that are forwarded to the
    # origin. Your content is cached based on the query strings that are
    # forwarded.
    member forwarded_query_strings : AWS::Lightsail::QueryStringObject, "forwardedQueryStrings"

    define_shape_methods
  end

  # Describes the full details of an Amazon Lightsail SSL/TLS certificate.
  #
  # **Note:**
  #
  # To get a summary of a certificate, use the `GetCertificates` action and
  # omit `includeCertificateDetails` from your request. The response will
  # include only the certificate Amazon Resource Name (ARN), certificate
  # name, domain name, and tags.
  class Certificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the certificate.
    member arn : ::String, "arn"

    # The name of the certificate (`my-certificate`).
    member name : ::String, "name"

    # The domain name of the certificate.
    member domain_name : ::String, "domainName"

    # The validation status of the certificate.
    member status : (AWS::Lightsail::CertificateStatus | ::String), "status", converter: AWS::Lightsail::Converters::CertificateStatus

    # The serial number of the certificate.
    member serial_number : ::String, "serialNumber"

    # An array of strings that specify the alternate domains
    # (`example2.com`) and subdomains (`blog.example.com`) of the
    # certificate.
    member subject_alternative_names : ::Array(::String), "subjectAlternativeNames"

    # An array of objects that describe the domain validation records of the
    # certificate.
    member domain_validation_records : ::Array(AWS::Lightsail::DomainValidationRecord), "domainValidationRecords"

    # The validation failure reason, if any, of the certificate.
    #
    # The following failure reasons are possible:
    #
    # - **`NO_AVAILABLE_CONTACTS`** - This failure applies to email
    #   validation, which is not available for Lightsail certificates.
    # - **`ADDITIONAL_VERIFICATION_REQUIRED`** - Lightsail requires
    #   additional information to process this certificate request. This can
    #   happen as a fraud-protection measure, such as when the domain ranks
    #   within the Alexa top 1000 websites. To provide the required
    #   information, use the [Amazon Web Services Support
    #   Center](https://console.aws.amazon.com/support/home) to contact
    #   Amazon Web Services Support. You cannot request a certificate for
    #   Amazon-owned domain names such as those ending in amazonaws.com,
    #   cloudfront.net, or elasticbeanstalk.com.
    # - **`DOMAIN_NOT_ALLOWED`** - One or more of the domain names in the
    #   certificate request was reported as an unsafe domain by
    #   [VirusTotal](https://www.virustotal.com/gui/home/url). To correct
    #   the problem, search for your domain name on the
    #   [VirusTotal](https://www.virustotal.com/gui/home/url) website. If
    #   your domain is reported as suspicious, see [Google Help for Hacked
    #   Websites](https://developers.google.com/web/fundamentals/security/hacked)
    #   to learn what you can do. If you believe that the result is a false
    #   positive, notify the organization that is reporting the domain.
    #   VirusTotal is an aggregate of several antivirus and URL scanners and
    #   cannot remove your domain from a block list itself. After you
    #   correct the problem and the VirusTotal registry has been updated,
    #   request a new certificate. If you see this error and your domain is
    #   not included in the VirusTotal list, visit the [Amazon Web Services
    #   Support Center](https://console.aws.amazon.com/support/home) and
    #   create a case.
    # - **`INVALID_PUBLIC_DOMAIN`** - One or more of the domain names in the
    #   certificate request is not valid. Typically, this is because a
    #   domain name in the request is not a valid top-level domain. Try to
    #   request a certificate again, correcting any spelling errors or typos
    #   that were in the failed request, and ensure that all domain names in
    #   the request are for valid top-level domains. For example, you cannot
    #   request a certificate for `example.invalidpublicdomain` because
    #   `invalidpublicdomain` is not a valid top-level domain.
    # - **`OTHER`** - Typically, this failure occurs when there is a
    #   typographical error in one or more of the domain names in the
    #   certificate request. Try to request a certificate again, correcting
    #   any spelling errors or typos that were in the failed request.
    member request_failure_reason : ::String, "requestFailureReason"

    # The number of Lightsail resources that the certificate is attached to.
    member in_use_resource_count : ::Int32, "inUseResourceCount", default: 0

    # The algorithm used to generate the key pair (the public and private
    # key) of the certificate.
    member key_algorithm : ::String, "keyAlgorithm"

    # The timestamp when the certificate was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the certificate was issued.
    member issued_at : ::Time, "issuedAt", converter: AWS::JSON::EpochSecondsConverter

    # The certificate authority that issued the certificate.
    member issuer_ca : ::String, "issuerCA"

    # The timestamp when the certificate is first valid.
    member not_before : ::Time, "notBefore", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the certificate expires.
    member not_after : ::Time, "notAfter", converter: AWS::JSON::EpochSecondsConverter

    # The renewal eligibility of the certificate.
    member eligible_to_renew : ::String, "eligibleToRenew"

    # An object that describes the status of the certificate renewal managed
    # by Lightsail.
    member renewal_summary : AWS::Lightsail::RenewalSummary, "renewalSummary"

    # The timestamp when the certificate was revoked. This value is present
    # only when the certificate status is `REVOKED`.
    member revoked_at : ::Time, "revokedAt", converter: AWS::JSON::EpochSecondsConverter

    # The reason the certificate was revoked. This value is present only
    # when the certificate status is `REVOKED`.
    member revocation_reason : ::String, "revocationReason"

    # The tag keys and optional values for the resource. For more
    # information about tags in Lightsail, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # The support code. Include this code in your email to support when you
    # have questions about your Lightsail certificate. This code enables our
    # support team to look up your Lightsail information more easily.
    member support_code : ::String, "supportCode"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::CertificateDomainValidationStatus, CertificateDomainValidationStatus,
    {PendingValidation, "PENDING_VALIDATION", ""},
    {Failed, "FAILED", ""},
    {Success, "SUCCESS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::CertificateProvider, CertificateProvider,
    {LetsEncrypt, "LetsEncrypt", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::CertificateStatus, CertificateStatus,
    {PendingValidation, "PENDING_VALIDATION", ""},
    {Issued, "ISSUED", ""},
    {Inactive, "INACTIVE", ""},
    {Expired, "EXPIRED", ""},
    {ValidationTimedOut, "VALIDATION_TIMED_OUT", ""},
    {Revoked, "REVOKED", ""},
    {Failed, "FAILED", ""},
  )

  # Describes an Amazon Lightsail SSL/TLS certificate.
  class CertificateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the certificate.
    member certificate_arn : ::String, "certificateArn"

    # The name of the certificate.
    member certificate_name : ::String, "certificateName"

    # The domain name of the certificate.
    member domain_name : ::String, "domainName"

    # An object that describes a certificate in detail.
    member certificate_detail : AWS::Lightsail::Certificate, "certificateDetail"

    # The tag keys and optional values for the resource. For more
    # information about tags in Lightsail, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    define_shape_methods
  end

  class CheckSubdomainAvailabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The subdomain to check (for example, `mysite` or `blog.mysite`).
    #
    # A subdomain can contain one or two labels separated by a period (`.`).
    # Each label must start and end with a lowercase letter or a number, and
    # can contain only lowercase letters, numbers, and hyphens (`-`). The
    # name can be up to 39 characters long, including periods. Labels that
    # start with `xn--` aren't supported, and some names are reserved.
    #
    # Specify only the subdomain. A web address, such as
    # `mysite.amazonlightsail.com`, isn't accepted.
    member subdomain_name : ::String, "subdomainName", required: true

    # Specifies whether to reserve the subdomain for your account if it's
    # available. A reservation holds the subdomain for 15 minutes so that
    # other accounts can't create it. Checking the subdomain again doesn't
    # extend the reservation.
    #
    # For a nested subdomain, such as `blog.mysite`, the top-level subdomain
    # (`mysite`) is reserved.
    #
    # You can have up to 5 active reservations at a time.
    member reserve : ::Bool, "reserve"

    define_shape_methods
  end

  class CheckSubdomainAvailabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A Boolean value that indicates whether the subdomain is available to
    # create.
    member available : ::Bool, "available"

    # The timestamp when the reservation of the subdomain expires.
    #
    # The expiry is returned only when your account holds an active
    # reservation for the subdomain.
    member reservation_expires_at : ::Time, "reservationExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The subdomain that was checked.
    member subdomain_name : ::String, "subdomainName"

    define_shape_methods
  end

  class CloseInstancePublicPortsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object to describe the ports to close for the specified instance.
    member port_info : AWS::Lightsail::PortInfo, "portInfo", required: true

    # **Required.**
    # The name of the instance for which to close ports.
    member instance_name : ::String, "instanceName", required: true

    define_shape_methods
  end

  class CloseInstancePublicPortsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the result of the action, such as the status
    # of the request, the timestamp of the request, and the resources
    # affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  # Describes a CloudFormation stack record created as a result of the
  # `create cloud formation stack` action.
  #
  # A CloudFormation stack record provides information about the AWS
  # CloudFormation stack used to create a new Amazon Elastic Compute Cloud
  # instance from an exported Lightsail instance snapshot.
  class CloudFormationStackRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the CloudFormation stack record. It starts with
    # `CloudFormationStackRecord` followed by a GUID.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the CloudFormation stack record.
    member arn : ::String, "arn"

    # The date when the CloudFormation stack record was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # A list of objects describing the Availability Zone and Amazon Web
    # Services Region of the CloudFormation stack record.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The Lightsail resource type (`CloudFormationStackRecord`).
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The current state of the CloudFormation stack record.
    member state : (AWS::Lightsail::RecordState | ::String), "state", converter: AWS::Lightsail::Converters::RecordState

    # A list of objects describing the source of the CloudFormation stack
    # record.
    member source_info : ::Array(AWS::Lightsail::CloudFormationStackRecordSourceInfo), "sourceInfo"

    # A list of objects describing the destination service, which is AWS
    # CloudFormation, and the Amazon Resource Name (ARN) of the AWS
    # CloudFormation stack.
    member destination_info : AWS::Lightsail::DestinationInfo, "destinationInfo"

    define_shape_methods
  end

  # Describes the source of a CloudFormation stack record (i.e., the export
  # snapshot record).
  class CloudFormationStackRecordSourceInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Lightsail resource type (`ExportSnapshotRecord`).
    member resource_type : (AWS::Lightsail::CloudFormationStackRecordSourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::CloudFormationStackRecordSourceType

    # The name of the record.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the export snapshot record.
    member arn : ::String, "arn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::CloudFormationStackRecordSourceType, CloudFormationStackRecordSourceType,
    {ExportSnapshotRecord, "ExportSnapshotRecord", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::ComparisonOperator, ComparisonOperator,
    {GreaterThanOrEqualToThreshold, "GreaterThanOrEqualToThreshold", ""},
    {GreaterThanThreshold, "GreaterThanThreshold", ""},
    {LessThanThreshold, "LessThanThreshold", ""},
    {LessThanOrEqualToThreshold, "LessThanOrEqualToThreshold", ""},
  )

  # Describes a contact method.
  #
  # A contact method is a way to send you notifications. For more
  # information, see [Notifications in Amazon
  # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-notifications).
  class ContactMethod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The destination of the contact method, such as an email address or a
    # mobile phone number.
    member contact_endpoint : ::String, "contactEndpoint"

    # The current status of the contact method.
    #
    # A contact method has the following possible status:
    #
    # - `PendingVerification` - The contact method has not yet been
    #   verified, and the verification has not yet expired.
    # - `Valid` - The contact method has been verified.
    # - `InValid` - An attempt was made to verify the contact method, but
    #   the verification has expired.
    member status : (AWS::Lightsail::ContactMethodStatus | ::String), "status", converter: AWS::Lightsail::Converters::ContactMethodStatus

    # The protocol of the contact method, such as email or SMS (text
    # messaging).
    member protocol : (AWS::Lightsail::ContactProtocol | ::String), "protocol", converter: AWS::Lightsail::Converters::ContactProtocol

    # The name of the contact method.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the contact method.
    member arn : ::String, "arn"

    # The timestamp when the contact method was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # An object that describes the location of the contact method, such as
    # the Amazon Web Services Region and Availability Zone.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The Lightsail resource type of the contact method.
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The support code. Include this code in your email to support when you
    # have questions about your Lightsail contact method. This code enables
    # our support team to look up your Lightsail information more easily.
    member support_code : ::String, "supportCode"

    # The tag keys and optional values for the resource. For more
    # information about tags in Lightsail, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::ContactMethodStatus, ContactMethodStatus,
    {PendingVerification, "PendingVerification", ""},
    {Valid, "Valid", ""},
    {Invalid, "Invalid", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::ContactMethodVerificationProtocol, ContactMethodVerificationProtocol,
    {Email, "Email", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::ContactProtocol, ContactProtocol,
    {Email, "Email", ""},
    {Sms, "SMS", ""},
  )

  # Describes the settings of a container that will be launched, or that is
  # launched, to an Amazon Lightsail container service.
  class Container
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the image used for the container.
    #
    # Container images sourced from your Lightsail container service, that
    # are registered and stored on your service, start with a colon (`:`).
    # For example, if your container service name is `container-service-1`,
    # the container image label is `mystaticsite`, and you want to use the
    # third (`3`) version of the registered container image, then you should
    # specify `:container-service-1.mystaticsite.3`. To use the latest
    # version of a container image, specify `latest` instead of a version
    # number (for example, `:container-service-1.mystaticsite.latest`).
    # Lightsail will automatically use the highest numbered version of the
    # registered container image.
    #
    # Container images sourced from a public registry like Docker Hub don't
    # start with a colon. For example, `nginx:latest` or `nginx`.
    #
    # **Important:**
    #
    # The container image must be built for the `linux/amd64` platform,
    # because Amazon Lightsail container services run on the `x86_64`
    # architecture. An image built for another platform fails to start, and
    # the deployment fails.
    member image : ::String, "image"

    # The launch command for the container.
    member command : ::Array(::String), "command"

    # The environment variables of the container.
    member environment : ::Hash(::String, ::String), "environment"

    # The open firewall ports of the container.
    member ports : ::Hash(::String, (AWS::Lightsail::ContainerServiceProtocol | ::String)), "ports", converter: ::JSON::HashValueConverter(AWS::Lightsail::Converters::ContainerServiceProtocol)

    define_shape_methods
  end

  # Describes a container image that is registered to an Amazon Lightsail
  # container service.
  class ContainerImage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the container image.
    member image : ::String, "image"

    # The digest of the container image.
    member digest : ::String, "digest"

    # The timestamp when the container image was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes an Amazon Lightsail container service.
  class ContainerService
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the container service.
    member container_service_name : ::String, "containerServiceName"

    # The Amazon Resource Name (ARN) of the container service.
    member arn : ::String, "arn"

    # The timestamp when the container service was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # An object that describes the location of the container service, such
    # as the Amazon Web Services Region and Availability Zone.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The Lightsail resource type of the container service.
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The tag keys and optional values for the resource. For more
    # information about tags in Lightsail, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # The power specification of the container service.
    #
    # The power specifies the amount of RAM, the number of vCPUs, and the
    # base price of the container service.
    member power : (AWS::Lightsail::ContainerServicePowerName | ::String), "power", converter: AWS::Lightsail::Converters::ContainerServicePowerName

    # The ID of the power of the container service.
    member power_id : ::String, "powerId"

    # The current state of the container service.
    #
    # The following container service states are possible:
    #
    # - `PENDING` - The container service is being created.
    # - `READY` - The container service is running but it does not have an
    #   active container deployment.
    # - `DEPLOYING` - The container service is launching a container
    #   deployment.
    # - `RUNNING` - The container service is running and it has an active
    #   container deployment.
    # - `UPDATING` - The container service capacity or its custom domains
    #   are being updated.
    # - `DELETING` - The container service is being deleted.
    # - `DISABLED` - The container service is disabled, and its active
    #   deployment and containers, if any, are shut down.
    member state : (AWS::Lightsail::ContainerServiceState | ::String), "state", converter: AWS::Lightsail::Converters::ContainerServiceState

    # An object that describes the current state of the container service.
    #
    # **Note:**
    #
    # The state detail is populated only when a container service is in a
    # `PENDING`, `DEPLOYING`, or `UPDATING` state.
    member state_detail : AWS::Lightsail::ContainerServiceStateDetail, "stateDetail"

    # The scale specification of the container service.
    #
    # The scale specifies the allocated compute nodes of the container
    # service.
    member scale : ::Int32, "scale"

    # An object that describes the current container deployment of the
    # container service.
    member current_deployment : AWS::Lightsail::ContainerServiceDeployment, "currentDeployment"

    # An object that describes the next deployment of the container service.
    #
    # This value is `null` when there is no deployment in a `pending` state.
    member next_deployment : AWS::Lightsail::ContainerServiceDeployment, "nextDeployment"

    # A Boolean value indicating whether the container service is disabled.
    member is_disabled : ::Bool, "isDisabled"

    # The principal ARN of the container service.
    #
    # The principal ARN can be used to create a trust relationship between
    # your standard Amazon Web Services account and your Lightsail container
    # service. This allows you to give your service permission to access
    # resources in your standard Amazon Web Services account.
    member principal_arn : ::String, "principalArn"

    # The private domain name of the container service.
    #
    # The private domain name is accessible only by other resources within
    # the default virtual private cloud (VPC) of your Lightsail account.
    member private_domain_name : ::String, "privateDomainName"

    # The public domain name of the container service, such as `example.com`
    # and `www.example.com`.
    #
    # You can specify up to four public domain names for a container
    # service. The domain names that you specify are used when you create a
    # deployment with a container configured as the public endpoint of your
    # container service.
    #
    # If you don't specify public domain names, then you can use the default
    # domain of the container service.
    #
    # **Important:**
    #
    # You must create and validate an SSL/TLS certificate before you can use
    # public domain names with your container service. Use the
    # `CreateCertificate` action to create a certificate for the public
    # domain names you want to use with your container service.
    #
    # See `CreateContainerService` or `UpdateContainerService` for
    # information about how to specify public domain names for your
    # Lightsail container service.
    member public_domain_names : ::Hash(::String, ::Array(::String)), "publicDomainNames"

    # The publicly accessible URL of the container service.
    #
    # If no public endpoint is specified in the `currentDeployment`, this
    # URL returns a 404 response.
    member url : ::String, "url"

    # An object that describes the configuration for the container service
    # to access private container image repositories, such as Amazon Elastic
    # Container Registry (Amazon ECR) private repositories.
    #
    # For more information, see [Configuring access to an Amazon ECR private
    # repository for an Amazon Lightsail container
    # service](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-container-service-ecr-private-repo-access)
    # in the *Amazon Lightsail Developer Guide*.
    member private_registry_access : AWS::Lightsail::PrivateRegistryAccess, "privateRegistryAccess"

    define_shape_methods
  end

  # Describes a container deployment configuration of an Amazon Lightsail
  # container service.
  #
  # A deployment specifies the settings, such as the ports and launch
  # command, of containers that are deployed to your container service.
  class ContainerServiceDeployment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version number of the deployment.
    member version : ::Int32, "version"

    # The state of the deployment.
    #
    # A deployment can be in one of the following states:
    #
    # - `ACTIVATING` - The deployment is being created.
    # - `ACTIVE` - The deployment was successfully created, and it's
    #   currently running on the container service. The container service
    #   can have only one deployment in an active state at a time.
    # - `INACTIVE` - The deployment was previously successfully created, but
    #   it is not currently running on the container service.
    # - `FAILED` - The deployment failed. Use the `GetContainerLog` action
    #   to view the log events for the containers in the deployment to try
    #   to determine the reason for the failure.
    member state : (AWS::Lightsail::ContainerServiceDeploymentState | ::String), "state", converter: AWS::Lightsail::Converters::ContainerServiceDeploymentState

    # An object that describes the configuration for the containers of the
    # deployment.
    member containers : ::Hash(::String, AWS::Lightsail::Container), "containers"

    # An object that describes the endpoint of the deployment.
    member public_endpoint : AWS::Lightsail::ContainerServiceEndpoint, "publicEndpoint"

    # The timestamp when the deployment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes a container deployment configuration of an Amazon Lightsail
  # container service.
  #
  # A deployment specifies the settings, such as the ports and launch
  # command, of containers that are deployed to your container service.
  class ContainerServiceDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the configuration for the containers of the
    # deployment.
    member containers : ::Hash(::String, AWS::Lightsail::Container), "containers"

    # An object that describes the endpoint of the deployment.
    member public_endpoint : AWS::Lightsail::EndpointRequest, "publicEndpoint"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::ContainerServiceDeploymentState, ContainerServiceDeploymentState,
    {Activating, "ACTIVATING", ""},
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Failed, "FAILED", ""},
  )

  # Describes the activation status of the role that you can use to grant an
  # Amazon Lightsail container service access to Amazon Elastic Container
  # Registry (Amazon ECR) private repositories.
  #
  # When activated, Lightsail creates an Identity and Access Management
  # (IAM) role for the specified Lightsail container service. You can use
  # the ARN of the role to create a trust relationship between your
  # Lightsail container service and an Amazon ECR private repository in your
  # Amazon Web Services account. This allows your container service to pull
  # images from Amazon ECR private repositories. For more information, see
  # [Configuring access to an Amazon ECR private repository for an Amazon
  # Lightsail container
  # service](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-container-service-ecr-private-repo-access)
  # in the *Amazon Lightsail Developer Guide*.
  class ContainerServiceECRImagePullerRole
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A Boolean value that indicates whether the role is activated.
    member is_active : ::Bool, "isActive"

    # The Amazon Resource Name (ARN) of the role, if it is activated.
    member principal_arn : ::String, "principalArn"

    define_shape_methods
  end

  # Describes a request to activate or deactivate the role that you can use
  # to grant an Amazon Lightsail container service access to Amazon Elastic
  # Container Registry (Amazon ECR) private repositories.
  #
  # When activated, Lightsail creates an Identity and Access Management
  # (IAM) role for the specified Lightsail container service. You can use
  # the ARN of the role to create a trust relationship between your
  # Lightsail container service and an Amazon ECR private repository in your
  # Amazon Web Services account. This allows your container service to pull
  # images from Amazon ECR private repositories. For more information, see
  # [Configuring access to an Amazon ECR private repository for an Amazon
  # Lightsail container
  # service](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-container-service-ecr-private-repo-access)
  # in the *Amazon Lightsail Developer Guide*.
  class ContainerServiceECRImagePullerRoleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A Boolean value that indicates whether to activate the role.
    member is_active : ::Bool, "isActive"

    define_shape_methods
  end

  # Describes the public endpoint configuration of a deployment of an Amazon
  # Lightsail container service.
  class ContainerServiceEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the container entry of the deployment that the endpoint
    # configuration applies to.
    member container_name : ::String, "containerName"

    # The port of the specified container to which traffic is forwarded to.
    member container_port : ::Int32, "containerPort"

    # An object that describes the health check configuration of the
    # container.
    member health_check : AWS::Lightsail::ContainerServiceHealthCheckConfig, "healthCheck"

    define_shape_methods
  end

  # Describes the health check configuration of an Amazon Lightsail
  # container service.
  class ContainerServiceHealthCheckConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of consecutive health checks successes required before
    # moving the container to the `Healthy` state. The default value is `2`.
    member healthy_threshold : ::Int32, "healthyThreshold"

    # The number of consecutive health check failures required before moving
    # the container to the `Unhealthy` state. The default value is `2`.
    member unhealthy_threshold : ::Int32, "unhealthyThreshold"

    # The amount of time, in seconds, during which no response means a
    # failed health check. You can specify between 2 and 60 seconds. The
    # default value is `2`.
    member timeout_seconds : ::Int32, "timeoutSeconds"

    # The approximate interval, in seconds, between health checks of an
    # individual container. You can specify between 5 and 300 seconds. The
    # default value is `5`.
    member interval_seconds : ::Int32, "intervalSeconds"

    # The path on the container on which to perform the health check. The
    # default value is `/`.
    member path : ::String, "path"

    # The HTTP codes to use when checking for a successful response from a
    # container. You can specify values between `200` and `499`. You can
    # specify multiple values (for example, `200,202`) or a range of values
    # (for example, `200-299`).
    member success_codes : ::String, "successCodes"

    define_shape_methods
  end

  # Describes the log events of a container of an Amazon Lightsail container
  # service.
  class ContainerServiceLogEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp when the container service log event was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The message of the container service log event.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::ContainerServiceMetricName, ContainerServiceMetricName,
    {CpuUtilization, "CPUUtilization", ""},
    {MemoryUtilization, "MemoryUtilization", ""},
  )

  # Describes the powers that can be specified for an Amazon Lightsail
  # container service.
  #
  # The power specifies the amount of RAM, the number of vCPUs, and the base
  # price of the container service.
  class ContainerServicePower
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the power (`nano-1`).
    member power_id : ::String, "powerId"

    # The monthly price of the power in USD.
    member price : ::Float32, "price", converter: AWS::JSON::Float32Converter

    # The number of vCPUs included in the power.
    member cpu_count : ::Float32, "cpuCount", converter: AWS::JSON::Float32Converter

    # The amount of RAM (in GB) of the power.
    member ram_size_in_gb : ::Float32, "ramSizeInGb", converter: AWS::JSON::Float32Converter

    # The friendly name of the power (`nano`).
    member name : ::String, "name"

    # A Boolean value indicating whether the power is active and can be
    # specified for container services.
    member is_active : ::Bool, "isActive"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::ContainerServicePowerName, ContainerServicePowerName,
    {Nano, "nano", ""},
    {Micro, "micro", ""},
    {Small, "small", ""},
    {Medium, "medium", ""},
    {Large, "large", ""},
    {Xlarge, "xlarge", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::ContainerServiceProtocol, ContainerServiceProtocol,
    {Http, "HTTP", ""},
    {Https, "HTTPS", ""},
    {Tcp, "TCP", ""},
    {Udp, "UDP", ""},
  )

  # Describes the sign-in credentials for the container image registry of an
  # Amazon Lightsail account.
  class ContainerServiceRegistryLogin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The container service registry username to use to push container
    # images to the container image registry of a Lightsail account.
    member username : ::String, "username"

    # The container service registry password to use to push container
    # images to the container image registry of a Lightsail account
    member password : ::String, "password"

    # The timestamp of when the container image registry sign-in credentials
    # expire.
    #
    # The log in credentials expire 12 hours after they are created, at
    # which point you will need to create a new set of log in credentials
    # using the `CreateContainerServiceRegistryLogin` action.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The address to use to push container images to the container image
    # registry of a Lightsail account.
    member registry : ::String, "registry"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      @username.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ", registry="
      @registry.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::ContainerServiceState, ContainerServiceState,
    {Pending, "PENDING", ""},
    {Ready, "READY", ""},
    {Running, "RUNNING", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Disabled, "DISABLED", ""},
    {Deploying, "DEPLOYING", ""},
  )

  # Describes the current state of a container service.
  class ContainerServiceStateDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state code of the container service.
    #
    # The following state codes are possible:
    #
    # - The following state codes are possible if your container service is
    #   in a `DEPLOYING` or `UPDATING` state: `CREATING_SYSTEM_RESOURCES` -
    #   The system resources for your container service are being created.
    # - `CREATING_NETWORK_INFRASTRUCTURE` - The network infrastructure for
    #   your container service are being created.
    # - `PROVISIONING_CERTIFICATE` - The SSL/TLS certificate for your
    #   container service is being created.
    # - `PROVISIONING_SERVICE` - Your container service is being
    #   provisioned.
    # - `CREATING_DEPLOYMENT` - Your deployment is being created on your
    #   container service.
    # - `EVALUATING_HEALTH_CHECK` - The health of your deployment is being
    #   evaluated.
    # - `ACTIVATING_DEPLOYMENT` - Your deployment is being activated.
    #
    # The following state codes are possible if your container service is in
    # a `PENDING` state:
    #
    # - `CERTIFICATE_LIMIT_EXCEEDED` - The SSL/TLS certificate required for
    #   your container service exceeds the maximum number of certificates
    #   allowed for your account.
    # - `UNKNOWN_ERROR` - An error was experienced when your container
    #   service was being created.
    member code : (AWS::Lightsail::ContainerServiceStateDetailCode | ::String), "code", converter: AWS::Lightsail::Converters::ContainerServiceStateDetailCode

    # A message that provides more information for the state code.
    #
    # **Note:**
    #
    # The state detail is populated only when a container service is in a
    # `PENDING`, `DEPLOYING`, or `UPDATING` state.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::ContainerServiceStateDetailCode, ContainerServiceStateDetailCode,
    {CreatingSystemResources, "CREATING_SYSTEM_RESOURCES", ""},
    {CreatingNetworkInfrastructure, "CREATING_NETWORK_INFRASTRUCTURE", ""},
    {ProvisioningCertificate, "PROVISIONING_CERTIFICATE", ""},
    {ProvisioningService, "PROVISIONING_SERVICE", ""},
    {CreatingDeployment, "CREATING_DEPLOYMENT", ""},
    {EvaluatingHealthCheck, "EVALUATING_HEALTH_CHECK", ""},
    {ActivatingDeployment, "ACTIVATING_DEPLOYMENT", ""},
    {CertificateLimitExceeded, "CERTIFICATE_LIMIT_EXCEEDED", ""},
    {UnknownError, "UNKNOWN_ERROR", ""},
  )

  class ContainerServicesListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe one or more container services.
    member container_services : ::Array(AWS::Lightsail::ContainerService), "containerServices"

    define_shape_methods
  end

  # Describes whether an Amazon Lightsail content delivery network (CDN)
  # distribution forwards cookies to the origin and, if so, which ones.
  #
  # For the cookies that you specify, your distribution caches separate
  # versions of the specified content based on the cookie values in viewer
  # requests.
  class CookieObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies which cookies to forward to the distribution's origin for a
    # cache behavior: `all`, `none`, or `allow-list` to forward only the
    # cookies specified in the `cookiesAllowList` parameter.
    member option : (AWS::Lightsail::ForwardValues | ::String), "option", converter: AWS::Lightsail::Converters::ForwardValues

    # The specific cookies to forward to your distribution's origin.
    member cookies_allow_list : ::Array(::String), "cookiesAllowList"

    define_shape_methods
  end

  class CopySnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the source manual snapshot to copy.
    #
    # Constraint:
    #
    # - Define this parameter only when copying a manual snapshot as another
    #   manual snapshot.
    member source_snapshot_name : ::String, "sourceSnapshotName"

    # The name of the source instance or disk from which the source
    # automatic snapshot was created.
    #
    # Constraint:
    #
    # - Define this parameter only when copying an automatic snapshot as a
    #   manual snapshot. For more information, see the [Amazon Lightsail
    #   Developer
    #   Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-keeping-automatic-snapshots).
    member source_resource_name : ::String, "sourceResourceName"

    # The date of the source automatic snapshot to copy. Use the `get auto
    # snapshots` operation to identify the dates of the available automatic
    # snapshots.
    #
    # Constraints:
    #
    # - Must be specified in `YYYY-MM-DD` format.
    # - This parameter cannot be defined together with the `use latest
    #   restorable auto snapshot` parameter. The `restore date` and `use
    #   latest restorable auto snapshot` parameters are mutually exclusive.
    # - Define this parameter only when copying an automatic snapshot as a
    #   manual snapshot. For more information, see the [Amazon Lightsail
    #   Developer
    #   Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-keeping-automatic-snapshots).
    member restore_date : ::String, "restoreDate"

    # A Boolean value to indicate whether to use the latest available
    # automatic snapshot of the specified source instance or disk.
    #
    # Constraints:
    #
    # - This parameter cannot be defined together with the `restore date`
    #   parameter. The `use latest restorable auto snapshot` and `restore
    #   date` parameters are mutually exclusive.
    # - Define this parameter only when copying an automatic snapshot as a
    #   manual snapshot. For more information, see the [Amazon Lightsail
    #   Developer
    #   Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-keeping-automatic-snapshots).
    member use_latest_restorable_auto_snapshot : ::Bool, "useLatestRestorableAutoSnapshot"

    # **Required.**
    # The name of the new manual snapshot to be created as a copy.
    member target_snapshot_name : ::String, "targetSnapshotName", required: true

    # **Required.**
    # The Amazon Web Services Region where the source manual or automatic
    # snapshot is located.
    member source_region : (AWS::Lightsail::RegionName | ::String), "sourceRegion", converter: AWS::Lightsail::Converters::RegionName, required: true

    define_shape_methods
  end

  class CopySnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  # Describes the estimated cost for resources in your Lightsail for
  # Research account.
  class CostEstimate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The types of usage that are included in the estimate, such as costs,
    # usage, or data transfer.
    member usage_type : ::String, "usageType"

    # The cost estimate result that's associated with a time period.
    member results_by_time : ::Array(AWS::Lightsail::EstimateByTime), "resultsByTime"

    define_shape_methods
  end

  class CreateBucketAccessKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the bucket that the new access key will belong to, and
    # grant access to.
    member bucket_name : ::String, "bucketName", required: true

    define_shape_methods
  end

  class CreateBucketAccessKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the access key that is created.
    member access_key : AWS::Lightsail::AccessKey, "accessKey"

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_key="
      io << "[REDACTED]"
      io << ", operations="
      @operations.inspect(io)
      io << ">"
    end
  end

  class CreateBucketRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the bucket.
    #
    # For more information about bucket names, see [Bucket naming rules in
    # Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/bucket-naming-rules-in-amazon-lightsail)
    # in the *Amazon Lightsail Developer Guide*.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # The ID of the bundle to use for the bucket.
    #
    # A bucket bundle specifies the monthly cost, storage space, and data
    # transfer quota for a bucket.
    #
    # Use the
    # [GetBucketBundles](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetBucketBundles.html)
    # action to get a list of bundle IDs that you can specify.
    #
    # Use the
    # [UpdateBucketBundle](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_UpdateBucketBundle.html)
    # action to change the bundle after the bucket is created.
    member bundle_id : ::String, "bundleId", required: true

    # The tag keys and optional values to add to the bucket during creation.
    #
    # Use the
    # [TagResource](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_TagResource.html)
    # action to tag the bucket after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # A Boolean value that indicates whether to enable versioning of objects
    # in the bucket.
    #
    # For more information about versioning, see [Enabling and suspending
    # object versioning in a bucket in Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-managing-bucket-object-versioning)
    # in the *Amazon Lightsail Developer Guide*.
    member enable_object_versioning : ::Bool, "enableObjectVersioning"

    define_shape_methods
  end

  class CreateBucketResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the bucket that is created.
    member bucket : AWS::Lightsail::Bucket, "bucket"

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class CreateCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the certificate.
    member certificate_name : ::String, "certificateName", required: true

    # **Required.**
    # The domain name (`example.com`) for the certificate.
    member domain_name : ::String, "domainName", required: true

    # An array of strings that specify the alternate domains
    # (`example2.com`) and subdomains (`blog.example.com`) for the
    # certificate.
    #
    # You can specify a maximum of nine alternate domains (in addition to
    # the primary domain name).
    #
    # Wildcard domain entries (`*.example.com`) are not supported.
    member subject_alternative_names : ::Array(::String), "subjectAlternativeNames"

    # The tag keys and optional values to add to the certificate during
    # create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    define_shape_methods
  end

  class CreateCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the certificate created.
    member certificate : AWS::Lightsail::CertificateSummary, "certificate"

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class CreateCloudFormationStackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of parameters that will be used to create the new Amazon EC2
    # instance. You can only pass one instance entry at a time in this
    # array. You will get an invalid parameter error if you pass more than
    # one instance entry in this array.
    member instances : ::Array(AWS::Lightsail::InstanceEntry), "instances", required: true

    define_shape_methods
  end

  class CreateCloudFormationStackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class CreateContactMethodRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The protocol of the contact method, such as `Email` or `SMS` (text
    # messaging).
    #
    # The `SMS` protocol is supported only in the following Amazon Web
    # Services Regions.
    #
    # - US East (N. Virginia) (`us-east-1`)
    # - US West (Oregon) (`us-west-2`)
    # - Europe (Ireland) (`eu-west-1`)
    # - Asia Pacific (Tokyo) (`ap-northeast-1`)
    # - Asia Pacific (Singapore) (`ap-southeast-1`)
    # - Asia Pacific (Sydney) (`ap-southeast-2`)
    #
    # For a list of countries/regions where SMS text messages can be sent,
    # and the latest Amazon Web Services Regions where SMS text messaging is
    # supported, see [Supported Regions and
    # Countries](https://docs.aws.amazon.com/sns/latest/dg/sns-supported-regions-countries.html)
    # in the *Amazon SNS Developer Guide*.
    #
    # For more information about notifications in Amazon Lightsail, see
    # [Notifications in Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-notifications).
    member protocol : (AWS::Lightsail::ContactProtocol | ::String), "protocol", converter: AWS::Lightsail::Converters::ContactProtocol, required: true

    # **Required.**
    # The destination of the contact method, such as an email address or a
    # mobile phone number.
    #
    # Use the E.164 format when specifying a mobile phone number. E.164 is a
    # standard for the phone number structure used for international
    # telecommunication. Phone numbers that follow this format can have a
    # maximum of 15 digits, and they are prefixed with the plus character
    # (+) and the country code. For example, a U.S. phone number in E.164
    # format would be specified as +1XXX5550100. For more information, see
    # [E.164](https://en.wikipedia.org/wiki/E.164) on *Wikipedia*.
    member contact_endpoint : ::String, "contactEndpoint", required: true

    # The tag keys and optional values to add to the contact method during
    # create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    define_shape_methods
  end

  class CreateContactMethodResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class CreateContainerServiceDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container service for which to create the deployment.
    member service_name : ::String, "serviceName", required: true

    # An object that describes the settings of the containers that will be
    # launched on the container service.
    member containers : ::Hash(::String, AWS::Lightsail::Container), "containers"

    # An object that describes the settings of the public endpoint for the
    # container service.
    member public_endpoint : AWS::Lightsail::EndpointRequest, "publicEndpoint"

    define_shape_methods
  end

  class CreateContainerServiceDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes a container service.
    member container_service : AWS::Lightsail::ContainerService, "containerService"

    define_shape_methods
  end

  class CreateContainerServiceRegistryLoginRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateContainerServiceRegistryLoginResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the log in information for the container
    # service registry of your Lightsail account.
    member registry_login : AWS::Lightsail::ContainerServiceRegistryLogin, "registryLogin"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registry_login="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateContainerServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the container service.
    #
    # The name that you specify for your container service will make up part
    # of its default domain. The default domain of a container service is
    # typically `https://...cs.amazonlightsail.com`. If the name of your
    # container service is `container-service-1`, and it's located in the US
    # East (Ohio) Amazon Web Services Region (`us-east-2`), then the domain
    # for your container service will be like the following example:
    # `https://container-service-1.ur4EXAMPLE2uq.us-east-2.cs.amazonlightsail.com`
    #
    # The following are the requirements for container service names:
    #
    # - Must be unique within each Amazon Web Services Region in your
    #   Lightsail account.
    # - Must contain 1 to 63 characters.
    # - Must contain only alphanumeric characters and hyphens.
    # - A hyphen (-) can separate words but cannot be at the start or end of
    #   the name.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The power specification for the container service.
    #
    # The power specifies the amount of memory, vCPUs, and base monthly cost
    # of each node of the container service. The `power` and `scale` of a
    # container service makes up its configured capacity. To determine the
    # monthly price of your container service, multiply the base price of
    # the `power` with the `scale` (the number of nodes) of the service.
    #
    # Use the `GetContainerServicePowers` action to get a list of power
    # options that you can specify using this parameter, and their base
    # monthly cost.
    member power : (AWS::Lightsail::ContainerServicePowerName | ::String), "power", converter: AWS::Lightsail::Converters::ContainerServicePowerName, required: true

    # **Required.**
    # The scale specification for the container service.
    #
    # The scale specifies the allocated compute nodes of the container
    # service. The `power` and `scale` of a container service makes up its
    # configured capacity. To determine the monthly price of your container
    # service, multiply the base price of the `power` with the `scale` (the
    # number of nodes) of the service.
    member scale : ::Int32, "scale", required: true

    # The tag keys and optional values to add to the container service
    # during create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    #
    # For more information about tags in Lightsail, see the [Amazon
    # Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # The public domain names to use with the container service, such as
    # `example.com` and `www.example.com`.
    #
    # You can specify up to four public domain names for a container
    # service. The domain names that you specify are used when you create a
    # deployment with a container configured as the public endpoint of your
    # container service.
    #
    # If you don't specify public domain names, then you can use the default
    # domain of the container service.
    #
    # **Important:**
    #
    # You must create and validate an SSL/TLS certificate before you can use
    # public domain names with your container service. Use the
    # `CreateCertificate` action to create a certificate for the public
    # domain names you want to use with your container service.
    #
    # You can specify public domain names using a string to array map as
    # shown in the example later on this page.
    member public_domain_names : ::Hash(::String, ::Array(::String)), "publicDomainNames"

    # An object that describes a deployment for the container service.
    #
    # A deployment specifies the containers that will be launched on the
    # container service and their settings, such as the ports to open, the
    # environment variables to apply, and the launch command to run. It also
    # specifies the container that will serve as the public endpoint of the
    # deployment and its settings, such as the HTTP or HTTPS port to use,
    # and the health check configuration.
    member deployment : AWS::Lightsail::ContainerServiceDeploymentRequest, "deployment"

    # An object to describe the configuration for the container service to
    # access private container image repositories, such as Amazon Elastic
    # Container Registry (Amazon ECR) private repositories.
    #
    # For more information, see [Configuring access to an Amazon ECR private
    # repository for an Amazon Lightsail container
    # service](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-container-service-ecr-private-repo-access)
    # in the *Amazon Lightsail Developer Guide*.
    member private_registry_access : AWS::Lightsail::PrivateRegistryAccessRequest, "privateRegistryAccess"

    define_shape_methods
  end

  class CreateContainerServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes a container service.
    member container_service : AWS::Lightsail::ContainerService, "containerService"

    define_shape_methods
  end

  class CreateDiskFromSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique Lightsail disk name (`my-disk`).
    member disk_name : ::String, "diskName", required: true

    # The name of the disk snapshot (`my-snapshot`) from which to create the
    # new storage disk.
    #
    # Constraint:
    #
    # - This parameter cannot be defined together with the `source disk
    #   name` parameter. The `disk snapshot name` and `source disk name`
    #   parameters are mutually exclusive.
    member disk_snapshot_name : ::String, "diskSnapshotName"

    # **Required.**
    # The Availability Zone where you want to create the disk
    # (`us-east-2a`). Choose the same Availability Zone as the Lightsail
    # instance where you want to create the disk.
    #
    # Use the GetRegions operation to list the Availability Zones where
    # Lightsail is currently available.
    member availability_zone : ::String, "availabilityZone", required: true

    # **Required.**
    # The size of the disk in GB (`32`).
    member size_in_gb : ::Int32, "sizeInGb", required: true

    # The tag keys and optional values to add to the resource during create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # An array of objects that represent the add-ons to enable for the new
    # disk.
    member add_ons : ::Array(AWS::Lightsail::AddOnRequest), "addOns"

    # The name of the source disk from which the source automatic snapshot
    # was created.
    #
    # Constraints:
    #
    # - This parameter cannot be defined together with the `disk snapshot
    #   name` parameter. The `source disk name` and `disk snapshot name`
    #   parameters are mutually exclusive.
    # - Define this parameter only when creating a new disk from an
    #   automatic snapshot. For more information, see the [Amazon Lightsail
    #   Developer
    #   Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configuring-automatic-snapshots).
    member source_disk_name : ::String, "sourceDiskName"

    # The date of the automatic snapshot to use for the new disk. Use the
    # `get auto snapshots` operation to identify the dates of the available
    # automatic snapshots.
    #
    # Constraints:
    #
    # - Must be specified in `YYYY-MM-DD` format.
    # - This parameter cannot be defined together with the `use latest
    #   restorable auto snapshot` parameter. The `restore date` and `use
    #   latest restorable auto snapshot` parameters are mutually exclusive.
    # - Define this parameter only when creating a new disk from an
    #   automatic snapshot. For more information, see the [Amazon Lightsail
    #   Developer
    #   Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configuring-automatic-snapshots).
    member restore_date : ::String, "restoreDate"

    # A Boolean value to indicate whether to use the latest available
    # automatic snapshot.
    #
    # Constraints:
    #
    # - This parameter cannot be defined together with the `restore date`
    #   parameter. The `use latest restorable auto snapshot` and `restore
    #   date` parameters are mutually exclusive.
    # - Define this parameter only when creating a new disk from an
    #   automatic snapshot. For more information, see the [Amazon Lightsail
    #   Developer
    #   Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configuring-automatic-snapshots).
    member use_latest_restorable_auto_snapshot : ::Bool, "useLatestRestorableAutoSnapshot"

    define_shape_methods
  end

  class CreateDiskFromSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class CreateDiskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique Lightsail disk name (`my-disk`).
    member disk_name : ::String, "diskName", required: true

    # **Required.**
    # The Availability Zone where you want to create the disk
    # (`us-east-2a`). Use the same Availability Zone as the Lightsail
    # instance to which you want to attach the disk.
    #
    # Use the `get regions` operation to list the Availability Zones where
    # Lightsail is currently available.
    member availability_zone : ::String, "availabilityZone", required: true

    # **Required.**
    # The size of the disk in GB (`32`).
    member size_in_gb : ::Int32, "sizeInGb", required: true

    # The tag keys and optional values to add to the resource during create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # An array of objects that represent the add-ons to enable for the new
    # disk.
    member add_ons : ::Array(AWS::Lightsail::AddOnRequest), "addOns"

    define_shape_methods
  end

  class CreateDiskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class CreateDiskSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the source disk (`Disk-Virginia-1`).
    #
    # **Note:**
    #
    # This parameter cannot be defined together with the `instance name`
    # parameter. The `disk name` and `instance name` parameters are mutually
    # exclusive.
    member disk_name : ::String, "diskName"

    # **Required.**
    # The name of the destination disk snapshot (`my-disk-snapshot`) based
    # on the source disk.
    member disk_snapshot_name : ::String, "diskSnapshotName", required: true

    # The unique name of the source instance
    # (`Amazon_Linux-512MB-Virginia-1`). When this is defined, a snapshot of
    # the instance's system volume is created.
    #
    # **Note:**
    #
    # This parameter cannot be defined together with the `disk name`
    # parameter. The `instance name` and `disk name` parameters are mutually
    # exclusive.
    member instance_name : ::String, "instanceName"

    # The tag keys and optional values to add to the resource during create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    define_shape_methods
  end

  class CreateDiskSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class CreateDistributionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the distribution.
    member distribution_name : ::String, "distributionName", required: true

    # **Required.**
    # An object that describes the origin resource for the distribution,
    # such as a Lightsail instance, bucket, or load balancer.
    #
    # The distribution pulls, caches, and serves content from the origin.
    member origin : AWS::Lightsail::InputOrigin, "origin", required: true

    # **Required.**
    # An object that describes the default cache behavior for the
    # distribution.
    member default_cache_behavior : AWS::Lightsail::CacheBehavior, "defaultCacheBehavior", required: true

    # An object that describes the cache behavior settings for the
    # distribution.
    member cache_behavior_settings : AWS::Lightsail::CacheSettings, "cacheBehaviorSettings"

    # An array of objects that describe the per-path cache behavior for the
    # distribution.
    member cache_behaviors : ::Array(AWS::Lightsail::CacheBehaviorPerPath), "cacheBehaviors"

    # **Required.**
    # The bundle ID to use for the distribution.
    #
    # A distribution bundle describes the specifications of your
    # distribution, such as the monthly cost and monthly network transfer
    # quota.
    #
    # Use the `GetDistributionBundles` action to get a list of distribution
    # bundle IDs that you can specify.
    member bundle_id : ::String, "bundleId", required: true

    # The IP address type for the distribution.
    #
    # The possible values are `ipv4` for IPv4 only, and `dualstack` for IPv4
    # and IPv6.
    #
    # The default value is `dualstack`.
    member ip_address_type : (AWS::Lightsail::IpAddressType | ::String), "ipAddressType", converter: AWS::Lightsail::Converters::IpAddressType

    # The tag keys and optional values to add to the distribution during
    # create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # The name of the SSL/TLS certificate that you want to attach to the
    # distribution.
    #
    # Use the
    # [GetCertificates](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetCertificates.html)
    # action to get a list of certificate names that you can specify.
    member certificate_name : ::String, "certificateName"

    # The minimum TLS protocol version for the SSL/TLS certificate.
    member viewer_minimum_tls_protocol_version : (AWS::Lightsail::ViewerMinimumTlsProtocolVersionEnum | ::String), "viewerMinimumTlsProtocolVersion", converter: AWS::Lightsail::Converters::ViewerMinimumTlsProtocolVersionEnum

    # Specifies whether to enable private origin access for the
    # distribution. With private origin access, the distribution can serve
    # objects that aren't publicly accessible from a Lightsail bucket.
    #
    # Lightsail grants the distribution permission to read the bucket's
    # objects. Enabling private origin access doesn't change the bucket's
    # access settings, and you can still retrieve publicly accessible
    # objects directly from the bucket's endpoint.
    #
    # **Note:**
    #
    # You can enable private origin access only when the distribution's
    # origin is a Lightsail bucket. If the origin is another resource type,
    # the request fails.
    member enable_private_origin_access : ::Bool, "enablePrivateOriginAccess"

    # The object (for example, `index.html`) that the distribution returns
    # when a viewer requests the root URL of the distribution (`/`) instead
    # of a specific object. The object that you specify must be available
    # from the origin.
    member default_root_object : ::String, "defaultRootObject"

    # An array of objects that describe the custom error responses for the
    # distribution. With a custom error response, you can specify the page
    # to return when the origin responds with a given HTTP error code. You
    # can also specify the HTTP status code to send to the viewer.
    member custom_error_responses : ::Array(AWS::Lightsail::DistributionCustomErrorResponse), "customErrorResponses"

    # Specifies whether to enable Web Application Firewall (WAF) for the
    # distribution. WAF inspects viewer requests and blocks requests that
    # match the WAF rule groups that you enable.
    #
    # When you enable WAF without specifying the `wafRules` parameter, the
    # distribution has no WAF rule groups enabled and doesn't block any
    # requests.
    #
    # **Note:**
    #
    # WAF is available only for distributions that use the `medium_1_0` or
    # `large_1_0` bundle.
    member enable_waf : ::Bool, "enableWaf"

    # An array of objects that describe the WAF rule groups to enable for
    # the distribution.
    #
    # The WAF rule groups that you can specify depend on the bundle of the
    # distribution:
    #
    # - `medium_1_0` – Supports the `AWSManagedRulesCommonRuleSet`,
    #   `AWSManagedRulesKnownBadInputsRuleSet`, and
    #   `AWSManagedRulesAnonymousIpList` rule groups.
    # - `large_1_0` – Supports the rule groups for `medium_1_0`, plus
    #   `AWSManagedRulesAdminProtectionRuleSet`,
    #   `AWSManagedRulesSQLiRuleSet`, `AWSManagedRulesLinuxRuleSet`,
    #   `AWSManagedRulesUnixRuleSet`, `AWSManagedRulesWindowsRuleSet`,
    #   `AWSManagedRulesPHPRuleSet`, `AWSManagedRulesWordPressRuleSet`,
    #   `AWSManagedRulesAmazonIpReputationList`,
    #   `AWSManagedRulesATPRuleSet`, `AWSManagedRulesACFPRuleSet`, and
    #   `AWSManagedRulesBotControlRuleSet` rule groups.
    member waf_rules : ::Array(AWS::Lightsail::WafRule), "wafRules"

    # The Lightsail subdomain to create and associate with the distribution
    # (for example, `mysite`, for the web address
    # `mysite.amazonlightsail.com`).
    #
    # After the distribution is deployed, Lightsail creates the subdomain
    # and associates it with the distribution. If Lightsail can't create or
    # associate the subdomain, it still creates the distribution, but the
    # `CreateDistribution` operation fails and the `state` of the
    # distribution's `subdomain` is `Error`. To check the status, use the
    # `subdomain` parameter of the distribution.
    member subdomain_name : ::String, "subdomainName"

    define_shape_methods
  end

  class CreateDistributionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the distribution created.
    member distribution : AWS::Lightsail::LightsailDistribution, "distribution"

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  class CreateDomainEntryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The domain name (`example.com`) for which you want to create the
    # domain entry.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # An array of key-value pairs containing information about the domain
    # entry request.
    member domain_entry : AWS::Lightsail::DomainEntry, "domainEntry", required: true

    define_shape_methods
  end

  class CreateDomainEntryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  class CreateDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The domain name to manage (`example.com`).
    member domain_name : ::String, "domainName", required: true

    # The tag keys and optional values to add to the resource during create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    define_shape_methods
  end

  class CreateDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  class CreateGUISessionAccessDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource name.
    member resource_name : ::String, "resourceName", required: true

    define_shape_methods
  end

  class CreateGUISessionAccessDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource name.
    member resource_name : ::String, "resourceName"

    # The status of the operation.
    member status : (AWS::Lightsail::Status | ::String), "status", converter: AWS::Lightsail::Converters::Status

    # The percentage of completion for the operation.
    member percentage_complete : ::Int32, "percentageComplete"

    # The reason the operation failed.
    member failure_reason : ::String, "failureReason"

    # Returns information about the specified Amazon DCV GUI session.
    member sessions : ::Array(AWS::Lightsail::Session), "sessions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_name="
      @resource_name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", percentage_complete="
      @percentage_complete.inspect(io)
      io << ", failure_reason="
      @failure_reason.inspect(io)
      io << ", sessions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateInstanceSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for your new snapshot.
    member instance_snapshot_name : ::String, "instanceSnapshotName", required: true

    # **Required.**
    # The Lightsail instance on which to base your snapshot.
    member instance_name : ::String, "instanceName", required: true

    # The tag keys and optional values to add to the resource during create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    define_shape_methods
  end

  class CreateInstanceSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class CreateInstancesFromSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The names for your new instances.
    member instance_names : ::Array(::String), "instanceNames", required: true

    # An object containing information about one or more disk mappings.
    member attached_disk_mapping : ::Hash(::String, ::Array(AWS::Lightsail::DiskMap)), "attachedDiskMapping"

    # **Required.**
    # The Availability Zone where you want to create your instances. Use the
    # following formatting: `us-east-2a` (case sensitive). You can get a
    # list of Availability Zones by using the [get
    # regions](http://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetRegions.html)
    # operation. Be sure to add the `include Availability Zones` parameter
    # to your request.
    member availability_zone : ::String, "availabilityZone", required: true

    # The name of the instance snapshot on which you are basing your new
    # instances. Use the get instance snapshots operation to return
    # information about your existing snapshots.
    #
    # Constraint:
    #
    # - This parameter cannot be defined together with the `source instance
    #   name` parameter. The `instance snapshot name` and `source instance
    #   name` parameters are mutually exclusive.
    member instance_snapshot_name : ::String, "instanceSnapshotName"

    # **Required.**
    # The bundle of specification information for your virtual private
    # server (or *instance*), including the pricing plan (`micro_x_x`).
    member bundle_id : ::String, "bundleId", required: true

    # You can create a launch script that configures a server with
    # additional user data. For example, `apt-get -y update`.
    #
    # **Note:**
    #
    # Depending on the machine image you choose, the command to get software
    # on your instance varies. Amazon Linux and CentOS use `yum`, Debian and
    # Ubuntu use `apt-get`, and FreeBSD uses `pkg`. For a complete list, see
    # the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/compare-options-choose-lightsail-instance-image).
    member user_data : ::String, "userData"

    # The name for your key pair.
    member key_pair_name : ::String, "keyPairName"

    # The tag keys and optional values to add to the resource during create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # An array of objects representing the add-ons to enable for the new
    # instance.
    member add_ons : ::Array(AWS::Lightsail::AddOnRequest), "addOns"

    # The IP address type for the instance.
    #
    # The possible values are `ipv4` for IPv4 only, `ipv6` for IPv6 only,
    # and `dualstack` for IPv4 and IPv6.
    #
    # The default value is `dualstack`.
    member ip_address_type : (AWS::Lightsail::IpAddressType | ::String), "ipAddressType", converter: AWS::Lightsail::Converters::IpAddressType

    # The name of the source instance from which the source automatic
    # snapshot was created.
    #
    # Constraints:
    #
    # - This parameter cannot be defined together with the `instance
    #   snapshot name` parameter. The `source instance name` and `instance
    #   snapshot name` parameters are mutually exclusive.
    # - Define this parameter only when creating a new instance from an
    #   automatic snapshot. For more information, see the [Amazon Lightsail
    #   Developer
    #   Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configuring-automatic-snapshots).
    member source_instance_name : ::String, "sourceInstanceName"

    # The date of the automatic snapshot to use for the new instance. Use
    # the `get auto snapshots` operation to identify the dates of the
    # available automatic snapshots.
    #
    # Constraints:
    #
    # - Must be specified in `YYYY-MM-DD` format.
    # - This parameter cannot be defined together with the `use latest
    #   restorable auto snapshot` parameter. The `restore date` and `use
    #   latest restorable auto snapshot` parameters are mutually exclusive.
    # - Define this parameter only when creating a new instance from an
    #   automatic snapshot. For more information, see the [Amazon Lightsail
    #   Developer
    #   Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configuring-automatic-snapshots).
    member restore_date : ::String, "restoreDate"

    # A Boolean value to indicate whether to use the latest available
    # automatic snapshot.
    #
    # Constraints:
    #
    # - This parameter cannot be defined together with the `restore date`
    #   parameter. The `use latest restorable auto snapshot` and `restore
    #   date` parameters are mutually exclusive.
    # - Define this parameter only when creating a new instance from an
    #   automatic snapshot. For more information, see the [Amazon Lightsail
    #   Developer
    #   Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configuring-automatic-snapshots).
    member use_latest_restorable_auto_snapshot : ::Bool, "useLatestRestorableAutoSnapshot"

    define_shape_methods
  end

  class CreateInstancesFromSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class CreateInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The names to use for your new Lightsail instances. Separate multiple
    # values using quotation marks and commas, for example:
    # `["MyFirstInstance","MySecondInstance"]`
    member instance_names : ::Array(::String), "instanceNames", required: true

    # **Required.**
    # The Availability Zone in which to create your instance. Use the
    # following format: `us-east-2a` (case sensitive). You can get a list of
    # Availability Zones by using the [get
    # regions](http://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetRegions.html)
    # operation. Be sure to add the `include Availability Zones` parameter
    # to your request.
    member availability_zone : ::String, "availabilityZone", required: true

    # **Deprecated.**
    #
    # (Discontinued) The name for your custom image.
    #
    # **Note:**
    #
    # In releases prior to June 12, 2017, this parameter was ignored by the
    # API. It is now discontinued.
    member custom_image_name : ::String, "customImageName"

    # **Required.**
    # The ID for a virtual private server image (`app_wordpress_x_x` or
    # `app_lamp_x_x`). Use the `get blueprints` operation to return a list
    # of available images (or *blueprints*).
    #
    # **Note:**
    #
    # Use active blueprints when creating new instances. Inactive blueprints
    # are listed to support customers with existing instances and are not
    # necessarily available to create new instances. Blueprints are marked
    # inactive when they become outdated due to operating system updates or
    # new application releases.
    member blueprint_id : ::String, "blueprintId", required: true

    # **Required.**
    # The bundle of specification information for your virtual private
    # server (or *instance*), including the pricing plan (`medium_x_x`).
    member bundle_id : ::String, "bundleId", required: true

    # A launch script you can create that configures a server with
    # additional user data. For example, you might want to run `apt-get -y
    # update`.
    #
    # **Note:**
    #
    # Depending on the machine image you choose, the command to get software
    # on your instance varies. Amazon Linux and CentOS use `yum`, Debian and
    # Ubuntu use `apt-get`, and FreeBSD uses `pkg`. For a complete list, see
    # the [Amazon Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/compare-options-choose-lightsail-instance-image).
    member user_data : ::String, "userData"

    # The name of your key pair.
    member key_pair_name : ::String, "keyPairName"

    # The tag keys and optional values to add to the resource during create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # An array of objects representing the add-ons to enable for the new
    # instance.
    member add_ons : ::Array(AWS::Lightsail::AddOnRequest), "addOns"

    # The IP address type for the instance.
    #
    # The possible values are `ipv4` for IPv4 only, `ipv6` for IPv6 only,
    # and `dualstack` for IPv4 and IPv6.
    #
    # The default value is `dualstack`.
    member ip_address_type : (AWS::Lightsail::IpAddressType | ::String), "ipAddressType", converter: AWS::Lightsail::Converters::IpAddressType

    define_shape_methods
  end

  class CreateInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class CreateKeyPairRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for your new key pair.
    member key_pair_name : ::String, "keyPairName", required: true

    # The tag keys and optional values to add to the resource during create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    define_shape_methods
  end

  class CreateKeyPairResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key-value pairs containing information about the new key
    # pair you just created.
    member key_pair : AWS::Lightsail::KeyPair, "keyPair"

    # A base64-encoded public key of the `ssh-rsa` type.
    member public_key_base64 : ::String, "publicKeyBase64"

    # A base64-encoded RSA private key.
    member private_key_base64 : ::String, "privateKeyBase64"

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_pair="
      @key_pair.inspect(io)
      io << ", public_key_base64="
      @public_key_base64.inspect(io)
      io << ", private_key_base64="
      io << "[REDACTED]"
      io << ", operation="
      @operation.inspect(io)
      io << ">"
    end
  end

  class CreateLoadBalancerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your load balancer.
    member load_balancer_name : ::String, "loadBalancerName", required: true

    # **Required.**
    # The instance port where you're creating your load balancer.
    member instance_port : ::Int32, "instancePort", required: true

    # The path you provided to perform the load balancer health check. If
    # you didn't specify a health check path, Lightsail uses the root path
    # of your website (`"/"`).
    #
    # You may want to specify a custom health check path other than the root
    # of your application if your home page loads slowly or has a lot of
    # media or scripting on it.
    member health_check_path : ::String, "healthCheckPath"

    # The name of the SSL/TLS certificate.
    #
    # If you specify `certificateName`, then `certificateDomainName` is
    # required (and vice-versa).
    member certificate_name : ::String, "certificateName"

    # The domain name with which your certificate is associated
    # (`example.com`).
    #
    # If you specify `certificateDomainName`, then `certificateName` is
    # required (and vice-versa).
    member certificate_domain_name : ::String, "certificateDomainName"

    # The optional alternative domains and subdomains to use with your
    # SSL/TLS certificate (`www.example.com`, `example.com`,
    # `m.example.com`, `blog.example.com`).
    member certificate_alternative_names : ::Array(::String), "certificateAlternativeNames"

    # The tag keys and optional values to add to the resource during create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # The IP address type for the load balancer.
    #
    # The possible values are `ipv4` for IPv4 only, `ipv6` for IPv6 only,
    # and `dualstack` for IPv4 and IPv6.
    #
    # The default value is `dualstack`.
    member ip_address_type : (AWS::Lightsail::IpAddressType | ::String), "ipAddressType", converter: AWS::Lightsail::Converters::IpAddressType

    # The name of the TLS policy to apply to the load balancer.
    #
    # Use the
    # [GetLoadBalancerTlsPolicies](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetLoadBalancerTlsPolicies.html)
    # action to get a list of TLS policy names that you can specify.
    #
    # For more information about load balancer TLS policies, see
    # [Configuring TLS security policies on your Amazon Lightsail load
    # balancers](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configure-load-balancer-tls-security-policy)
    # in the *Amazon Lightsail Developer Guide*.
    member tls_policy_name : ::String, "tlsPolicyName"

    define_shape_methods
  end

  class CreateLoadBalancerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class CreateLoadBalancerTlsCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The load balancer name where you want to create the SSL/TLS
    # certificate.
    member load_balancer_name : ::String, "loadBalancerName", required: true

    # **Required.**
    # The SSL/TLS certificate name.
    #
    # You can have up to 10 certificates in your account at one time. Each
    # Lightsail load balancer can have up to 2 certificates associated with
    # it at one time. There is also an overall limit to the number of
    # certificates that can be issue in a 365-day period. For more
    # information, see
    # [Limits](http://docs.aws.amazon.com/acm/latest/userguide/acm-limits.html).
    member certificate_name : ::String, "certificateName", required: true

    # **Required.**
    # The domain name (`example.com`) for your SSL/TLS certificate.
    member certificate_domain_name : ::String, "certificateDomainName", required: true

    # An array of strings listing alternative domains and subdomains for
    # your SSL/TLS certificate. Lightsail will de-dupe the names for you.
    # You can have a maximum of 9 alternative names (in addition to the 1
    # primary domain). We do not support wildcards (`*.example.com`).
    member certificate_alternative_names : ::Array(::String), "certificateAlternativeNames"

    # The tag keys and optional values to add to the resource during create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    define_shape_methods
  end

  class CreateLoadBalancerTlsCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class CreateRelationalDatabaseFromSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name to use for your new Lightsail database resource.
    #
    # Constraints:
    #
    # - Must contain from 2 to 255 alphanumeric characters, or hyphens.
    # - The first and last character must be a letter or number.
    member relational_database_name : ::String, "relationalDatabaseName", required: true

    # The Availability Zone in which to create your new database. Use the
    # `us-east-2a` case-sensitive format.
    #
    # You can get a list of Availability Zones by using the `get regions`
    # operation. Be sure to add the `include relational database
    # Availability Zones` parameter to your request.
    member availability_zone : ::String, "availabilityZone"

    # Specifies the accessibility options for your new database. A value of
    # `true` specifies a database that is available to resources outside of
    # your Lightsail account. A value of `false` specifies a database that
    # is available only to your Lightsail resources in the same region as
    # your database.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # The name of the database snapshot from which to create your new
    # database.
    member relational_database_snapshot_name : ::String, "relationalDatabaseSnapshotName"

    # The bundle ID for your new database. A bundle describes the
    # performance specifications for your database.
    #
    # You can get a list of database bundle IDs by using the `get relational
    # database bundles` operation.
    #
    # When creating a new database from a snapshot, you cannot choose a
    # bundle that is smaller than the bundle of the source database.
    member relational_database_bundle_id : ::String, "relationalDatabaseBundleId"

    # The name of the source database.
    member source_relational_database_name : ::String, "sourceRelationalDatabaseName"

    # The date and time to restore your database from.
    #
    # Constraints:
    #
    # - Must be before the latest restorable time for the database.
    # - Cannot be specified if the `use latest restorable time` parameter is
    #   `true`.
    # - Specified in Coordinated Universal Time (UTC).
    # - Specified in the Unix time format. For example, if you wish to use a
    #   restore time of October 1, 2018, at 8 PM UTC, then you input
    #   `1538424000` as the restore time.
    member restore_time : ::Time, "restoreTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies whether your database is restored from the latest backup
    # time. A value of `true` restores from the latest backup time.
    #
    # Default: `false`
    #
    # Constraints: Cannot be specified if the `restore time` parameter is
    # provided.
    member use_latest_restorable_time : ::Bool, "useLatestRestorableTime"

    # The tag keys and optional values to add to the resource during create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    define_shape_methods
  end

  class CreateRelationalDatabaseFromSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class CreateRelationalDatabaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name to use for your new Lightsail database resource.
    #
    # Constraints:
    #
    # - Must contain from 2 to 255 alphanumeric characters, or hyphens.
    # - The first and last character must be a letter or number.
    member relational_database_name : ::String, "relationalDatabaseName", required: true

    # The Availability Zone in which to create your new database. Use the
    # `us-east-2a` case-sensitive format.
    #
    # You can get a list of Availability Zones by using the `get regions`
    # operation. Be sure to add the `include relational database
    # Availability Zones` parameter to your request.
    member availability_zone : ::String, "availabilityZone"

    # **Required.**
    # The blueprint ID for your new database. A blueprint describes the
    # major engine version of a database.
    #
    # You can get a list of database blueprints IDs by using the `get
    # relational database blueprints` operation.
    member relational_database_blueprint_id : ::String, "relationalDatabaseBlueprintId", required: true

    # **Required.**
    # The bundle ID for your new database. A bundle describes the
    # performance specifications for your database.
    #
    # You can get a list of database bundle IDs by using the `get relational
    # database bundles` operation.
    member relational_database_bundle_id : ::String, "relationalDatabaseBundleId", required: true

    # **Required.**
    # The meaning of this parameter differs according to the database engine
    # you use.
    #
    # **MySQL**
    #
    # The name of the database to create when the Lightsail database
    # resource is created. If this parameter isn't specified, no database is
    # created in the database resource.
    #
    # Constraints:
    #
    # - Must contain 1 to 64 letters or numbers.
    # - Must begin with a letter. Subsequent characters can be letters,
    #   underscores, or digits (0- 9).
    # - Can't be a word reserved by the specified database engine. For more
    #   information about reserved words in MySQL, see the Keywords and
    #   Reserved Words articles for [MySQL
    #   5.6](https://dev.mysql.com/doc/refman/5.6/en/keywords.html), [MySQL
    #   5.7](https://dev.mysql.com/doc/refman/5.7/en/keywords.html), and
    #   [MySQL 8.0](https://dev.mysql.com/doc/refman/8.0/en/keywords.html).
    #
    # **PostgreSQL**
    #
    # The name of the database to create when the Lightsail database
    # resource is created. If this parameter isn't specified, a database
    # named `postgres` is created in the database resource.
    #
    # Constraints:
    #
    # - Must contain 1 to 63 letters or numbers.
    # - Must begin with a letter. Subsequent characters can be letters,
    #   underscores, or digits (0- 9).
    # - Can't be a word reserved by the specified database engine. For more
    #   information about reserved words in PostgreSQL, see the SQL Key
    #   Words articles for [PostgreSQL
    #   9.6](https://www.postgresql.org/docs/9.6/sql-keywords-appendix.html),
    #   [PostgreSQL
    #   10](https://www.postgresql.org/docs/10/sql-keywords-appendix.html),
    #   [PostgreSQL
    #   11](https://www.postgresql.org/docs/11/sql-keywords-appendix.html),
    #   and [PostgreSQL
    #   12](https://www.postgresql.org/docs/12/sql-keywords-appendix.html).
    member master_database_name : ::String, "masterDatabaseName", required: true

    # **Required.**
    # The name for the master user.
    #
    # **MySQL**
    #
    # Constraints:
    #
    # - Required for MySQL.
    # - Must be 1 to 16 letters or numbers. Can contain underscores.
    # - First character must be a letter.
    # - Can't be a reserved word for the chosen database engine. For more
    #   information about reserved words in MySQL 5.6 or 5.7, see the
    #   Keywords and Reserved Words articles for [MySQL
    #   5.6](https://dev.mysql.com/doc/refman/5.6/en/keywords.html), [MySQL
    #   5.7](https://dev.mysql.com/doc/refman/5.7/en/keywords.html), or
    #   [MySQL 8.0](https://dev.mysql.com/doc/refman/8.0/en/keywords.html).
    #
    # **PostgreSQL**
    #
    # Constraints:
    #
    # - Required for PostgreSQL.
    # - Must be 1 to 63 letters or numbers. Can contain underscores.
    # - First character must be a letter.
    # - Can't be a reserved word for the chosen database engine. For more
    #   information about reserved words in MySQL 5.6 or 5.7, see the
    #   Keywords and Reserved Words articles for [PostgreSQL
    #   9.6](https://www.postgresql.org/docs/9.6/sql-keywords-appendix.html),
    #   [PostgreSQL
    #   10](https://www.postgresql.org/docs/10/sql-keywords-appendix.html),
    #   [PostgreSQL
    #   11](https://www.postgresql.org/docs/11/sql-keywords-appendix.html),
    #   and [PostgreSQL
    #   12](https://www.postgresql.org/docs/12/sql-keywords-appendix.html).
    member master_username : ::String, "masterUsername", required: true

    # The password for the master user. The password can include any
    # printable ASCII character except "/", """, or "@". It cannot contain
    # spaces.
    #
    # **MySQL**
    #
    # Constraints: Must contain from 8 to 41 characters.
    #
    # **PostgreSQL**
    #
    # Constraints: Must contain from 8 to 128 characters.
    member master_user_password : ::String, "masterUserPassword"

    # The daily time range during which automated backups are created for
    # your new database if automated backups are enabled.
    #
    # The default is a 30-minute window selected at random from an 8-hour
    # block of time for each AWS Region. For more information about the
    # preferred backup window time blocks for each region, see the [Working
    # With
    # Backups](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_WorkingWithAutomatedBackups.html#USER_WorkingWithAutomatedBackups.BackupWindow)
    # guide in the Amazon Relational Database Service documentation.
    #
    # Constraints:
    #
    # - Must be in the `hh24:mi-hh24:mi` format. Example: `16:00-16:30`
    # - Specified in Coordinated Universal Time (UTC).
    # - Must not conflict with the preferred maintenance window.
    # - Must be at least 30 minutes.
    member preferred_backup_window : ::String, "preferredBackupWindow"

    # The weekly time range during which system maintenance can occur on
    # your new database.
    #
    # The default is a 30-minute window selected at random from an 8-hour
    # block of time for each AWS Region, occurring on a random day of the
    # week.
    #
    # Constraints:
    #
    # - Must be in the `ddd:hh24:mi-ddd:hh24:mi` format.
    # - Valid days: Mon, Tue, Wed, Thu, Fri, Sat, Sun.
    # - Must be at least 30 minutes.
    # - Specified in Coordinated Universal Time (UTC).
    # - Example: `Tue:17:00-Tue:17:30`
    member preferred_maintenance_window : ::String, "preferredMaintenanceWindow"

    # Specifies the accessibility options for your new database. A value of
    # `true` specifies a database that is available to resources outside of
    # your Lightsail account. A value of `false` specifies a database that
    # is available only to your Lightsail resources in the same region as
    # your database.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # The tag keys and optional values to add to the resource during create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " relational_database_name="
      @relational_database_name.inspect(io)
      io << ", availability_zone="
      @availability_zone.inspect(io)
      io << ", relational_database_blueprint_id="
      @relational_database_blueprint_id.inspect(io)
      io << ", relational_database_bundle_id="
      @relational_database_bundle_id.inspect(io)
      io << ", master_database_name="
      @master_database_name.inspect(io)
      io << ", master_username="
      @master_username.inspect(io)
      io << ", master_user_password="
      io << "[REDACTED]"
      io << ", preferred_backup_window="
      @preferred_backup_window.inspect(io)
      io << ", preferred_maintenance_window="
      @preferred_maintenance_window.inspect(io)
      io << ", publicly_accessible="
      @publicly_accessible.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateRelationalDatabaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class CreateRelationalDatabaseSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the database on which to base your new snapshot.
    member relational_database_name : ::String, "relationalDatabaseName", required: true

    # **Required.**
    # The name for your new database snapshot.
    #
    # Constraints:
    #
    # - Must contain from 2 to 255 alphanumeric characters, or hyphens.
    # - The first and last character must be a letter or number.
    member relational_database_snapshot_name : ::String, "relationalDatabaseSnapshotName", required: true

    # The tag keys and optional values to add to the resource during create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    define_shape_methods
  end

  class CreateRelationalDatabaseSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class CreateSubdomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The subdomain to create (for example, `mysite` or `blog.mysite`).
    #
    # A subdomain can contain one or two labels separated by a period (`.`).
    # Each label must start and end with a lowercase letter or a number, and
    # can contain only lowercase letters, numbers, and hyphens (`-`). The
    # name can be up to 39 characters long, including periods. Labels that
    # start with `xn--` aren't supported, and some names are reserved.
    #
    # Specify only the subdomain. A web address, such as
    # `mysite.amazonlightsail.com`, isn't accepted.
    #
    # To create a nested subdomain, you must own the top-level subdomain or
    # be able to create it.
    member subdomain_name : ::String, "subdomainName", required: true

    # The tag keys and optional values to add to the subdomain during
    # create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    define_shape_methods
  end

  class CreateSubdomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the subdomain that was created.
    member subdomain : AWS::Lightsail::Subdomain, "subdomain"

    # An object that describes the result of the action, such as the status
    # of the request, the timestamp of the request, and the resources
    # affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::Currency, Currency,
    {Usd, "USD", ""},
  )

  class DeleteAlarmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the alarm to delete.
    member alarm_name : ::String, "alarmName", required: true

    define_shape_methods
  end

  class DeleteAlarmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class DeleteAutoSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the source instance or disk from which to delete the
    # automatic snapshot.
    member resource_name : ::String, "resourceName", required: true

    # **Required.**
    # The date of the automatic snapshot to delete in `YYYY-MM-DD` format.
    # Use the `get auto snapshots` operation to get the available automatic
    # snapshots for a resource.
    member date : ::String, "date", required: true

    define_shape_methods
  end

  class DeleteAutoSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class DeleteBucketAccessKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the bucket that the access key belongs to.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # The ID of the access key to delete.
    #
    # Use the
    # [GetBucketAccessKeys](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetBucketAccessKeys.html)
    # action to get a list of access key IDs that you can specify.
    member access_key_id : ::String, "accessKeyId", required: true

    define_shape_methods
  end

  class DeleteBucketAccessKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class DeleteBucketRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the bucket to delete.
    #
    # Use the
    # [GetBuckets](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetBuckets.html)
    # action to get a list of bucket names that you can specify.
    member bucket_name : ::String, "bucketName", required: true

    # A Boolean value that indicates whether to force delete the bucket.
    #
    # You must force delete the bucket if it has one of the following
    # conditions:
    #
    # - The bucket is the origin of a distribution.
    # - The bucket has instances that were granted access to it using the
    #   [SetResourceAccessForBucket](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_SetResourceAccessForBucket.html)
    #   action.
    # - The bucket has objects.
    # - The bucket has access keys.
    #
    # **Important:**
    #
    # Force deleting a bucket might impact other resources that rely on the
    # bucket, such as instances, distributions, or software that use the
    # issued access keys.
    member force_delete : ::Bool, "forceDelete"

    define_shape_methods
  end

  class DeleteBucketResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class DeleteCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the certificate to delete.
    #
    # Use the `GetCertificates` action to get a list of certificate names
    # that you can specify.
    member certificate_name : ::String, "certificateName", required: true

    define_shape_methods
  end

  class DeleteCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class DeleteContactMethodRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The protocol that will be deleted, such as `Email` or `SMS` (text
    # messaging).
    #
    # **Note:**
    #
    # To delete an `Email` and an `SMS` contact method if you added both,
    # you must run separate `DeleteContactMethod` actions to delete each
    # protocol.
    member protocol : (AWS::Lightsail::ContactProtocol | ::String), "protocol", converter: AWS::Lightsail::Converters::ContactProtocol, required: true

    define_shape_methods
  end

  class DeleteContactMethodResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class DeleteContainerImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container service for which to delete a registered
    # container image.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The name of the container image to delete from the container service.
    #
    # Use the `GetContainerImages` action to get the name of the container
    # images that are registered to a container service.
    #
    # **Note:**
    #
    # Container images sourced from your Lightsail container service, that
    # are registered and stored on your service, start with a colon (`:`).
    # For example, `:container-service-1.mystaticwebsite.1`. Container
    # images sourced from a public registry like Docker Hub don't start with
    # a colon. For example, `nginx:latest` or `nginx`.
    member image : ::String, "image", required: true

    define_shape_methods
  end

  class DeleteContainerImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteContainerServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container service to delete.
    member service_name : ::String, "serviceName", required: true

    define_shape_methods
  end

  class DeleteContainerServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDiskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the disk you want to delete (`my-disk`).
    member disk_name : ::String, "diskName", required: true

    # A Boolean value to indicate whether to delete all add-ons for the
    # disk.
    member force_delete_add_ons : ::Bool, "forceDeleteAddOns"

    define_shape_methods
  end

  class DeleteDiskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class DeleteDiskSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the disk snapshot you want to delete (`my-disk-snapshot`).
    member disk_snapshot_name : ::String, "diskSnapshotName", required: true

    define_shape_methods
  end

  class DeleteDiskSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class DeleteDistributionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the distribution to delete.
    #
    # Use the `GetDistributions` action to get a list of distribution names
    # that you can specify.
    member distribution_name : ::String, "distributionName"

    define_shape_methods
  end

  class DeleteDistributionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the result of the action, such as the status
    # of the request, the timestamp of the request, and the resources
    # affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  class DeleteDomainEntryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain entry to delete.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # An array of key-value pairs containing information about your domain
    # entries.
    member domain_entry : AWS::Lightsail::DomainEntry, "domainEntry", required: true

    define_shape_methods
  end

  class DeleteDomainEntryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  class DeleteDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The specific domain name to delete.
    member domain_name : ::String, "domainName", required: true

    define_shape_methods
  end

  class DeleteDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  class DeleteInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the instance to delete.
    member instance_name : ::String, "instanceName", required: true

    # A Boolean value to indicate whether to delete all add-ons for the
    # instance.
    member force_delete_add_ons : ::Bool, "forceDeleteAddOns"

    define_shape_methods
  end

  class DeleteInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class DeleteInstanceSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the snapshot to delete.
    member instance_snapshot_name : ::String, "instanceSnapshotName", required: true

    define_shape_methods
  end

  class DeleteInstanceSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class DeleteKeyPairRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the key pair to delete.
    member key_pair_name : ::String, "keyPairName", required: true

    # The RSA fingerprint of the Lightsail default key pair to delete.
    #
    # **Note:**
    #
    # The `expectedFingerprint` parameter is required only when specifying
    # to delete a Lightsail default key pair.
    member expected_fingerprint : ::String, "expectedFingerprint"

    define_shape_methods
  end

  class DeleteKeyPairResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  class DeleteKnownHostKeysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the instance for which you want to reset the host key or
    # certificate.
    member instance_name : ::String, "instanceName", required: true

    define_shape_methods
  end

  class DeleteKnownHostKeysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class DeleteLoadBalancerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the load balancer you want to delete.
    member load_balancer_name : ::String, "loadBalancerName", required: true

    define_shape_methods
  end

  class DeleteLoadBalancerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class DeleteLoadBalancerTlsCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The load balancer name.
    member load_balancer_name : ::String, "loadBalancerName", required: true

    # **Required.**
    # The SSL/TLS certificate name.
    member certificate_name : ::String, "certificateName", required: true

    # When `true`, forces the deletion of an SSL/TLS certificate.
    #
    # There can be two certificates associated with a Lightsail load
    # balancer: the primary and the backup. The `force` parameter is
    # required when the primary SSL/TLS certificate is in use by an instance
    # attached to the load balancer.
    member force : ::Bool, "force"

    define_shape_methods
  end

  class DeleteLoadBalancerTlsCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class DeleteRelationalDatabaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the database that you are deleting.
    member relational_database_name : ::String, "relationalDatabaseName", required: true

    # Determines whether a final database snapshot is created before your
    # database is deleted. If `true` is specified, no database snapshot is
    # created. If `false` is specified, a database snapshot is created
    # before your database is deleted.
    #
    # You must specify the `final relational database snapshot name`
    # parameter if the `skip final snapshot` parameter is `false`.
    #
    # Default: `false`
    member skip_final_snapshot : ::Bool, "skipFinalSnapshot"

    # The name of the database snapshot created if `skip final snapshot` is
    # `false`, which is the default value for that parameter.
    #
    # **Note:**
    #
    # Specifying this parameter and also specifying the `skip final
    # snapshot` parameter to `true` results in an error.
    #
    # Constraints:
    #
    # - Must contain from 2 to 255 alphanumeric characters, or hyphens.
    # - The first and last character must be a letter or number.
    member final_relational_database_snapshot_name : ::String, "finalRelationalDatabaseSnapshotName"

    define_shape_methods
  end

  class DeleteRelationalDatabaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class DeleteRelationalDatabaseSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the database snapshot that you are deleting.
    member relational_database_snapshot_name : ::String, "relationalDatabaseSnapshotName", required: true

    define_shape_methods
  end

  class DeleteRelationalDatabaseSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class DeleteSubdomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The subdomain to delete (for example, `mysite` or `blog.mysite`), not
    # its web address.
    member subdomain_name : ::String, "subdomainName", required: true

    define_shape_methods
  end

  class DeleteSubdomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the top-level subdomain in the `IMPLICIT`
    # state.
    #
    # This parameter is returned only when you delete a top-level subdomain
    # that has nested subdomains.
    member subdomain : AWS::Lightsail::Subdomain, "subdomain"

    # An object that describes the result of the action, such as the status
    # of the request, the timestamp of the request, and the resources
    # affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  # Describes the destination of a record.
  class DestinationInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the resource created at the destination.
    member id : ::String, "id"

    # The destination service of the record.
    member service : ::String, "service"

    define_shape_methods
  end

  class DetachCertificateFromDistributionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the distribution from which to detach the certificate.
    #
    # Use the `GetDistributions` action to get a list of distribution names
    # that you can specify.
    member distribution_name : ::String, "distributionName", required: true

    define_shape_methods
  end

  class DetachCertificateFromDistributionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the result of the action, such as the status
    # of the request, the timestamp of the request, and the resources
    # affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  class DetachDiskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the disk you want to detach from your instance
    # (`my-disk`).
    member disk_name : ::String, "diskName", required: true

    define_shape_methods
  end

  class DetachDiskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class DetachInstancesFromLoadBalancerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Lightsail load balancer.
    member load_balancer_name : ::String, "loadBalancerName", required: true

    # **Required.**
    # An array of strings containing the names of the instances you want to
    # detach from the load balancer.
    member instance_names : ::Array(::String), "instanceNames", required: true

    define_shape_methods
  end

  class DetachInstancesFromLoadBalancerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class DetachStaticIpRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the static IP to detach from the instance.
    member static_ip_name : ::String, "staticIpName", required: true

    define_shape_methods
  end

  class DetachStaticIpResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class DisableAddOnRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The add-on type to disable.
    member add_on_type : (AWS::Lightsail::AddOnType | ::String), "addOnType", converter: AWS::Lightsail::Converters::AddOnType, required: true

    # **Required.**
    # The name of the source resource for which to disable the add-on.
    member resource_name : ::String, "resourceName", required: true

    define_shape_methods
  end

  class DisableAddOnResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  # Describes a block storage disk.
  class Disk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the disk.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the disk.
    member arn : ::String, "arn"

    # The support code. Include this code in your email to support when you
    # have questions about an instance or another resource in Lightsail.
    # This code enables our support team to look up your Lightsail
    # information more easily.
    member support_code : ::String, "supportCode"

    # The date when the disk was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The AWS Region and Availability Zone where the disk is located.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The Lightsail resource type (`Disk`).
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The tag keys and optional values for the resource. For more
    # information about tags in Lightsail, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # An array of objects representing the add-ons enabled on the disk.
    member add_ons : ::Array(AWS::Lightsail::AddOn), "addOns"

    # The size of the disk in GB.
    member size_in_gb : ::Int32, "sizeInGb"

    # A Boolean value indicating whether this disk is a system disk (has an
    # operating system loaded on it).
    member is_system_disk : ::Bool, "isSystemDisk"

    # The input/output operations per second (IOPS) of the disk.
    member iops : ::Int32, "iops"

    # The disk path.
    member path : ::String, "path"

    # Describes the status of the disk.
    member state : (AWS::Lightsail::DiskState | ::String), "state", converter: AWS::Lightsail::Converters::DiskState

    # The resources to which the disk is attached.
    member attached_to : ::String, "attachedTo"

    # A Boolean value indicating whether the disk is attached.
    member is_attached : ::Bool, "isAttached"

    # **Deprecated.**
    #
    # (Discontinued) The attachment state of the disk.
    #
    # **Note:**
    #
    # In releases prior to November 14, 2017, this parameter returned
    # `attached` for system disks in the API response. It is now
    # discontinued, but still included in the response. Use `isAttached`
    # instead.
    member attachment_state : ::String, "attachmentState"

    # **Deprecated.**
    #
    # (Discontinued) The number of GB in use by the disk.
    #
    # **Note:**
    #
    # In releases prior to November 14, 2017, this parameter was not
    # included in the API response. It is now discontinued.
    member gb_in_use : ::Int32, "gbInUse"

    # The status of automatically mounting a storage disk to a virtual
    # computer.
    #
    # **Important:**
    #
    # This parameter only applies to Lightsail for Research resources.
    member auto_mount_status : (AWS::Lightsail::AutoMountStatus | ::String), "autoMountStatus", converter: AWS::Lightsail::Converters::AutoMountStatus

    define_shape_methods
  end

  # Describes a disk.
  class DiskInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The disk name.
    member name : ::String, "name"

    # The disk path.
    member path : ::String, "path"

    # The size of the disk in GB (`32`).
    member size_in_gb : ::Int32, "sizeInGb"

    # A Boolean value indicating whether this disk is a system disk (has an
    # operating system loaded on it).
    member is_system_disk : ::Bool, "isSystemDisk"

    define_shape_methods
  end

  # Describes a block storage disk mapping.
  class DiskMap
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The original disk path exposed to the instance (for example,
    # `/dev/sdh`).
    member original_disk_path : ::String, "originalDiskPath"

    # The new disk name (`my-new-disk`).
    member new_disk_name : ::String, "newDiskName"

    define_shape_methods
  end

  # Describes a block storage disk snapshot.
  class DiskSnapshot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the disk snapshot (`my-disk-snapshot`).
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the disk snapshot.
    member arn : ::String, "arn"

    # The support code. Include this code in your email to support when you
    # have questions about an instance or another resource in Lightsail.
    # This code enables our support team to look up your Lightsail
    # information more easily.
    member support_code : ::String, "supportCode"

    # The date when the disk snapshot was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The AWS Region and Availability Zone where the disk snapshot was
    # created.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The Lightsail resource type (`DiskSnapshot`).
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The tag keys and optional values for the resource. For more
    # information about tags in Lightsail, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # The size of the disk in GB.
    member size_in_gb : ::Int32, "sizeInGb"

    # The status of the disk snapshot operation.
    member state : (AWS::Lightsail::DiskSnapshotState | ::String), "state", converter: AWS::Lightsail::Converters::DiskSnapshotState

    # The progress of the snapshot.
    member progress : ::String, "progress"

    # The unique name of the source disk from which the disk snapshot was
    # created.
    member from_disk_name : ::String, "fromDiskName"

    # The Amazon Resource Name (ARN) of the source disk from which the disk
    # snapshot was created.
    member from_disk_arn : ::String, "fromDiskArn"

    # The unique name of the source instance from which the disk (system
    # volume) snapshot was created.
    member from_instance_name : ::String, "fromInstanceName"

    # The Amazon Resource Name (ARN) of the source instance from which the
    # disk (system volume) snapshot was created.
    member from_instance_arn : ::String, "fromInstanceArn"

    # A Boolean value indicating whether the snapshot was created from an
    # automatic snapshot.
    member is_from_auto_snapshot : ::Bool, "isFromAutoSnapshot"

    # The full size of the disk snapshot, in bytes. This is the total amount
    # of data stored for the snapshot, including the data that it references
    # from earlier snapshots of the same disk.
    #
    # **Important:**
    #
    # This is **not** the incremental size of the snapshot. This is the full
    # snapshot size and represents the size of all the blocks that were
    # written to the source volume at the time the snapshot was created.
    #
    # This value is not returned while the snapshot is being created.
    member full_snapshot_size_in_bytes : ::Int64, "fullSnapshotSizeInBytes"

    define_shape_methods
  end

  # Describes a disk snapshot.
  class DiskSnapshotInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The size of the disk in GB (`32`).
    member size_in_gb : ::Int32, "sizeInGb"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::DiskSnapshotState, DiskSnapshotState,
    {Pending, "pending", ""},
    {Completed, "completed", ""},
    {Error, "error", ""},
    {Unknown, "unknown", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::DiskState, DiskState,
    {Pending, "pending", ""},
    {Error, "error", ""},
    {Available, "available", ""},
    {InUse, "in-use", ""},
    {Unknown, "unknown", ""},
  )

  # Describes the specifications of a distribution bundle.
  class DistributionBundle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the bundle.
    member bundle_id : ::String, "bundleId"

    # The name of the distribution bundle.
    member name : ::String, "name"

    # The monthly price, in US dollars, of the bundle.
    member price : ::Float32, "price", converter: AWS::JSON::Float32Converter

    # The monthly network transfer quota of the bundle.
    member transfer_per_month_in_gb : ::Int32, "transferPerMonthInGb"

    # Indicates whether the bundle is active, and can be specified for a new
    # or existing distribution.
    member is_active : ::Bool, "isActive"

    define_shape_methods
  end

  # Describes a custom error response for a Lightsail distribution. A custom
  # error response specifies the page that the distribution returns to the
  # viewer. It also specifies the HTTP status code that the distribution
  # sends when the origin responds with a given HTTP error code.
  class DistributionCustomErrorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The HTTP error code from the origin that triggers the custom error
    # response (for example, `403` or `404`).
    member error_code : ::Int32, "errorCode"

    # The HTTP status code that the distribution returns to the viewer for
    # the custom error response.
    member response_code : ::String, "responseCode"

    # The path to the custom error page that the distribution returns to the
    # viewer (for example, `/404.html`). The path must begin with a forward
    # slash (`/`) and reference an object that is available from the origin.
    member response_page_path : ::String, "responsePagePath"

    # The minimum time, in seconds, that the distribution caches the custom
    # error response before requesting the object again from the origin. If
    # you don't specify a value, the default is `10` seconds.
    member error_caching_min_ttl : ::Int64, "errorCachingMinTTL"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::DistributionMetricName, DistributionMetricName,
    {Requests, "Requests", ""},
    {BytesDownloaded, "BytesDownloaded", ""},
    {BytesUploaded, "BytesUploaded", ""},
    {TotalErrorRate, "TotalErrorRate", ""},
    {Http4xxErrorRate, "Http4xxErrorRate", ""},
    {Http5xxErrorRate, "Http5xxErrorRate", ""},
    {WafAllowedRequests, "WafAllowedRequests", ""},
    {WafBlockedRequests, "WafBlockedRequests", ""},
  )

  # Describes the creation state of the canonical name (CNAME) records that
  # are automatically added by Amazon Lightsail to the DNS of a domain to
  # validate domain ownership for an SSL/TLS certificate.
  #
  # When you create an SSL/TLS certificate for a Lightsail resource, you
  # must add a set of CNAME records to the DNS of the domains for the
  # certificate to validate that you own the domains. Lightsail can
  # automatically add the CNAME records to the DNS of the domain if the DNS
  # zone for the domain exists within your Lightsail account. If automatic
  # record addition fails, or if you manage the DNS of your domain using a
  # third-party service, then you must manually add the CNAME records to the
  # DNS of your domain. For more information, see [Verify an SSL/TLS
  # certificate in Amazon
  # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/verify-tls-ssl-certificate-using-dns-cname-https)
  # in the *Amazon Lightsail Developer Guide*.
  class DnsRecordCreationState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status code for the automated DNS record creation.
    #
    # Following are the possible values:
    #
    # - `SUCCEEDED` - The validation records were successfully added to the
    #   domain.
    # - `STARTED` - The automatic DNS record creation has started.
    # - `FAILED` - The validation records failed to be added to the domain.
    member code : (AWS::Lightsail::DnsRecordCreationStateCode | ::String), "code", converter: AWS::Lightsail::Converters::DnsRecordCreationStateCode

    # The message that describes the reason for the status code.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::DnsRecordCreationStateCode, DnsRecordCreationStateCode,
    {Succeeded, "SUCCEEDED", ""},
    {Started, "STARTED", ""},
    {Failed, "FAILED", ""},
  )

  # Describes a domain where you are storing recordsets.
  class Domain
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the domain.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the domain recordset
    # (`arn:aws:lightsail:global:123456789101:Domain/824cede0-abc7-4f84-8dbc-12345EXAMPLE`).
    member arn : ::String, "arn"

    # The support code. Include this code in your email to support when you
    # have questions about an instance or another resource in Lightsail.
    # This code enables our support team to look up your Lightsail
    # information more easily.
    member support_code : ::String, "supportCode"

    # The date when the domain recordset was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The AWS Region and Availability Zones where the domain recordset was
    # created.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The resource type.
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The tag keys and optional values for the resource. For more
    # information about tags in Lightsail, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # An array of key-value pairs containing information about the domain
    # entries.
    member domain_entries : ::Array(AWS::Lightsail::DomainEntry), "domainEntries"

    # An object that describes the state of the Route 53 domain delegation
    # to a Lightsail DNS zone.
    member registered_domain_delegation_info : AWS::Lightsail::RegisteredDomainDelegationInfo, "registeredDomainDelegationInfo"

    define_shape_methods
  end

  # Describes a domain recordset entry.
  class DomainEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the domain recordset entry.
    member id : ::String, "id"

    # The name of the domain.
    member name : ::String, "name"

    # The target IP address (`192.0.2.0`), or AWS name server
    # (`ns-111.awsdns-22.com.`).
    #
    # For Lightsail load balancers, the value looks like
    # `ab1234c56789c6b86aba6fb203d443bc-123456789.us-east-2.elb.amazonaws.com`.
    # For Lightsail distributions, the value looks like
    # `exampled1182ne.cloudfront.net`. For Lightsail container services, the
    # value looks like
    # `container-service-1.example23scljs.us-west-2.cs.amazonlightsail.com`.
    # Be sure to also set `isAlias` to `true` when setting up an A record
    # for a Lightsail load balancer, distribution, or container service.
    member target : ::String, "target"

    # When `true`, specifies whether the domain entry is an alias used by
    # the Lightsail load balancer, Lightsail container service, Lightsail
    # content delivery network (CDN) distribution, or another Amazon Web
    # Services resource. You can include an alias (A type) record in your
    # request, which points to the DNS name of a load balancer, container
    # service, CDN distribution, or other Amazon Web Services resource and
    # routes traffic to that resource.
    member is_alias : ::Bool, "isAlias"

    # The type of domain entry, such as address for IPv4 (A), address for
    # IPv6 (AAAA), canonical name (CNAME), mail exchanger (MX), name server
    # (NS), start of authority (SOA), service locator (SRV), or text (TXT).
    #
    # The following domain entry types can be used:
    #
    # - `A`
    # - `AAAA`
    # - `CNAME`
    # - `MX`
    # - `NS`
    # - `SOA`
    # - `SRV`
    # - `TXT`
    member type_ : ::String, "type"

    # **Deprecated.**
    #
    # (Discontinued) The options for the domain entry.
    #
    # **Note:**
    #
    # In releases prior to November 29, 2017, this parameter was not
    # included in the API response. It is now discontinued.
    member options : ::Hash(::String, ::String), "options"

    define_shape_methods
  end

  # Describes the domain name system (DNS) records that you must add to the
  # DNS of your registered domain to validate ownership for an Amazon
  # Lightsail SSL/TLS certificate.
  class DomainValidationRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The domain name of the certificate validation record. For example,
    # `example.com` or `www.example.com`.
    member domain_name : ::String, "domainName"

    # An object that describes the DNS records to add to your domain's DNS
    # to validate it for the certificate.
    member resource_record : AWS::Lightsail::ResourceRecord, "resourceRecord"

    # An object that describes the state of the canonical name (CNAME)
    # records that are automatically added by Lightsail to the DNS of the
    # domain to validate domain ownership.
    member dns_record_creation_state : AWS::Lightsail::DnsRecordCreationState, "dnsRecordCreationState"

    # The validation status of the record.
    member validation_status : (AWS::Lightsail::CertificateDomainValidationStatus | ::String), "validationStatus", converter: AWS::Lightsail::Converters::CertificateDomainValidationStatus

    define_shape_methods
  end

  class DownloadDefaultKeyPairRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DownloadDefaultKeyPairResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A base64-encoded public key of the `ssh-rsa` type.
    member public_key_base64 : ::String, "publicKeyBase64"

    # A base64-encoded RSA private key.
    member private_key_base64 : ::String, "privateKeyBase64"

    # The timestamp when the default key pair was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " public_key_base64="
      @public_key_base64.inspect(io)
      io << ", private_key_base64="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ">"
    end
  end

  class EnableAddOnRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the source resource for which to enable or modify the
    # add-on.
    member resource_name : ::String, "resourceName", required: true

    # **Required.**
    # An array of strings representing the add-on to enable or modify.
    member add_on_request : AWS::Lightsail::AddOnRequest, "addOnRequest", required: true

    define_shape_methods
  end

  class EnableAddOnResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  # Describes the settings of a public endpoint for an Amazon Lightsail
  # container service.
  class EndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container for the endpoint.
    member container_name : ::String, "containerName", required: true

    # **Required.**
    # The port of the container to which traffic is forwarded to.
    member container_port : ::Int32, "containerPort", required: true

    # An object that describes the health check configuration of the
    # container.
    member health_check : AWS::Lightsail::ContainerServiceHealthCheckConfig, "healthCheck"

    define_shape_methods
  end

  # An estimate that's associated with a time period.
  class EstimateByTime
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The amount of cost or usage that's measured for the cost estimate.
    member usage_cost : ::Float64, "usageCost", converter: AWS::JSON::Float64Converter

    # The unit of measurement that's used for the cost estimate.
    member pricing_unit : (AWS::Lightsail::PricingUnit | ::String), "pricingUnit", converter: AWS::Lightsail::Converters::PricingUnit

    # The number of pricing units used to calculate the total number of
    # hours. For example, 1 unit equals 1 hour.
    member unit : ::Float64, "unit", converter: AWS::JSON::Float64Converter

    # The currency of the estimate in USD.
    member currency : (AWS::Lightsail::Currency | ::String), "currency", converter: AWS::Lightsail::Converters::Currency

    # The period of time, in days, that an estimate covers. The period has a
    # start date and an end date. The start date must come before the end
    # date.
    member time_period : AWS::Lightsail::TimePeriod, "timePeriod"

    define_shape_methods
  end

  # Describes an export snapshot record.
  class ExportSnapshotRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The export snapshot record name.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the export snapshot record.
    member arn : ::String, "arn"

    # The date when the export snapshot record was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The AWS Region and Availability Zone where the export snapshot record
    # is located.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The Lightsail resource type (`ExportSnapshotRecord`).
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The state of the export snapshot record.
    member state : (AWS::Lightsail::RecordState | ::String), "state", converter: AWS::Lightsail::Converters::RecordState

    # A list of objects describing the source of the export snapshot record.
    member source_info : AWS::Lightsail::ExportSnapshotRecordSourceInfo, "sourceInfo"

    # A list of objects describing the destination of the export snapshot
    # record.
    member destination_info : AWS::Lightsail::DestinationInfo, "destinationInfo"

    define_shape_methods
  end

  # Describes the source of an export snapshot record.
  class ExportSnapshotRecordSourceInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Lightsail resource type (`InstanceSnapshot` or `DiskSnapshot`).
    member resource_type : (AWS::Lightsail::ExportSnapshotRecordSourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ExportSnapshotRecordSourceType

    # The date when the source instance or disk snapshot was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The name of the source instance or disk snapshot.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the source instance or disk
    # snapshot.
    member arn : ::String, "arn"

    # The name of the snapshot's source instance or disk.
    member from_resource_name : ::String, "fromResourceName"

    # The Amazon Resource Name (ARN) of the snapshot's source instance or
    # disk.
    member from_resource_arn : ::String, "fromResourceArn"

    # A list of objects describing an instance snapshot.
    member instance_snapshot_info : AWS::Lightsail::InstanceSnapshotInfo, "instanceSnapshotInfo"

    # A list of objects describing a disk snapshot.
    member disk_snapshot_info : AWS::Lightsail::DiskSnapshotInfo, "diskSnapshotInfo"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::ExportSnapshotRecordSourceType, ExportSnapshotRecordSourceType,
    {InstanceSnapshot, "InstanceSnapshot", ""},
    {DiskSnapshot, "DiskSnapshot", ""},
  )

  class ExportSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the instance or disk snapshot to be exported to Amazon
    # EC2.
    member source_snapshot_name : ::String, "sourceSnapshotName", required: true

    define_shape_methods
  end

  class ExportSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::ForwardValues, ForwardValues,
    {None, "none", ""},
    {AllowList, "allow-list", ""},
    {All, "all", ""},
  )

  class GetActiveNamesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetActiveNames` request. If
    # your results are paginated, the response will return a next page token
    # that you can specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetActiveNamesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of active names returned by the get active names request.
    member active_names : ::Array(::String), "activeNames"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another `GetActiveNames`
    # request and specify the next page token using the `pageToken`
    # parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetAlarmsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the alarm.
    #
    # Specify an alarm name to return information about a specific alarm.
    member alarm_name : ::String, "alarmName"

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetAlarms` request. If your
    # results are paginated, the response will return a next page token that
    # you can specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    # The name of the Lightsail resource being monitored by the alarm.
    #
    # Specify a monitored resource name to return information about all
    # alarms for a specific resource.
    member monitored_resource_name : ::String, "monitoredResourceName"

    define_shape_methods
  end

  class GetAlarmsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the alarms.
    member alarms : ::Array(AWS::Lightsail::Alarm), "alarms"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another `GetAlarms` request
    # and specify the next page token using the `pageToken` parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetAutoSnapshotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the source instance or disk from which to get automatic
    # snapshot information.
    member resource_name : ::String, "resourceName", required: true

    define_shape_methods
  end

  class GetAutoSnapshotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the source instance or disk for the automatic snapshots.
    member resource_name : ::String, "resourceName"

    # The resource type of the automatic snapshot. The possible values are
    # `Instance`, and `Disk`.
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # An array of objects that describe the automatic snapshots that are
    # available for the specified source instance or disk.
    member auto_snapshots : ::Array(AWS::Lightsail::AutoSnapshotDetails), "autoSnapshots"

    define_shape_methods
  end

  class GetBlueprintsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A Boolean value that indicates whether to include inactive
    # (unavailable) blueprints in the response of your request.
    member include_inactive : ::Bool, "includeInactive"

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetBlueprints` request. If
    # your results are paginated, the response will return a next page token
    # that you can specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    # Returns a list of blueprints that are specific to Lightsail for
    # Research.
    #
    # **Important:**
    #
    # You must use this parameter to view Lightsail for Research blueprints.
    member app_category : (AWS::Lightsail::AppCategory | ::String), "appCategory", converter: AWS::Lightsail::Converters::AppCategory

    define_shape_methods
  end

  class GetBlueprintsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key-value pairs that contains information about the
    # available blueprints.
    member blueprints : ::Array(AWS::Lightsail::Blueprint), "blueprints"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another `GetBlueprints`
    # request and specify the next page token using the `pageToken`
    # parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetBucketAccessKeysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the bucket for which to return access keys.
    member bucket_name : ::String, "bucketName", required: true

    define_shape_methods
  end

  class GetBucketAccessKeysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the access keys for the specified bucket.
    member access_keys : ::Array(AWS::Lightsail::AccessKey), "accessKeys"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetBucketBundlesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A Boolean value that indicates whether to include inactive
    # (unavailable) bundles in the response of your request.
    member include_inactive : ::Bool, "includeInactive"

    define_shape_methods
  end

  class GetBucketBundlesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes bucket bundles.
    member bundles : ::Array(AWS::Lightsail::BucketBundle), "bundles"

    define_shape_methods
  end

  class GetBucketMetricDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the bucket for which to get metric data.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # The metric for which you want to return information.
    #
    # Valid bucket metric names are listed below, along with the most useful
    # statistics to include in your request, and the published unit value.
    #
    # **Note:**
    #
    # These bucket metrics are reported once per day.
    #
    # - **`BucketSizeBytes`** - The amount of data in bytes stored in a
    #   bucket. This value is calculated by summing the size of all objects
    #   in the bucket (including object versions), including the size of all
    #   parts for all incomplete multipart uploads to the bucket.
    #   Statistics: The most useful statistic is `Maximum`. Unit: The
    #   published unit is `Bytes`.
    # - **`NumberOfObjects`** - The total number of objects stored in a
    #   bucket. This value is calculated by counting all objects in the
    #   bucket (including object versions) and the total number of parts for
    #   all incomplete multipart uploads to the bucket. Statistics: The most
    #   useful statistic is `Average`. Unit: The published unit is `Count`.
    member metric_name : (AWS::Lightsail::BucketMetricName | ::String), "metricName", converter: AWS::Lightsail::Converters::BucketMetricName, required: true

    # **Required.**
    # The timestamp indicating the earliest data to be returned.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp indicating the latest data to be returned.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The granularity, in seconds, of the returned data points.
    #
    # **Note:**
    #
    # Bucket storage metrics are reported once per day. Therefore, you
    # should specify a period of 86400 seconds, which is the number of
    # seconds in a day.
    member period : ::Int32, "period", required: true

    # **Required.**
    # The statistic for the metric.
    #
    # The following statistics are available:
    #
    # - `Minimum` - The lowest value observed during the specified period.
    #   Use this value to determine low volumes of activity for your
    #   application.
    # - `Maximum` - The highest value observed during the specified period.
    #   Use this value to determine high volumes of activity for your
    #   application.
    # - `Sum` - The sum of all values submitted for the matching metric. You
    #   can use this statistic to determine the total volume of a metric.
    # - `Average` - The value of `Sum` / `SampleCount` during the specified
    #   period. By comparing this statistic with the `Minimum` and `Maximum`
    #   values, you can determine the full scope of a metric and how close
    #   the average use is to the `Minimum` and `Maximum` values. This
    #   comparison helps you to know when to increase or decrease your
    #   resources.
    # - `SampleCount` - The count, or number, of data points used for the
    #   statistical calculation.
    member statistics : ::Array((AWS::Lightsail::MetricStatistic | ::String)), "statistics", converter: ::JSON::ArrayConverter(AWS::Lightsail::Converters::MetricStatistic), required: true

    # **Required.**
    # The unit for the metric data request.
    #
    # Valid units depend on the metric data being requested. For the valid
    # units with each available metric, see the `metricName` parameter.
    member unit : (AWS::Lightsail::MetricUnit | ::String), "unit", converter: AWS::Lightsail::Converters::MetricUnit, required: true

    define_shape_methods
  end

  class GetBucketMetricDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the metric returned.
    member metric_name : (AWS::Lightsail::BucketMetricName | ::String), "metricName", converter: AWS::Lightsail::Converters::BucketMetricName

    # An array of objects that describe the metric data returned.
    member metric_data : ::Array(AWS::Lightsail::MetricDatapoint), "metricData"

    define_shape_methods
  end

  class GetBucketsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the bucket for which to return information.
    #
    # When omitted, the response includes all of your buckets in the Amazon
    # Web Services Region where the request is made.
    member bucket_name : ::String, "bucketName"

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetBuckets` request. If your
    # results are paginated, the response will return a next page token that
    # you can specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    # A Boolean value that indicates whether to include Lightsail instances
    # that were given access to the bucket using the
    # [SetResourceAccessForBucket](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_SetResourceAccessForBucket.html)
    # action.
    member include_connected_resources : ::Bool, "includeConnectedResources"

    # A Boolean value that indicates whether to include Lightsail bucket
    # CORS configuration in the response. For more information, see
    # [Configuring cross-origin resource sharing
    # (CORS)](https://docs.aws.amazon.com/lightsail/latest/userguide/configure-cors.html).
    #
    # **Note:**
    #
    # This parameter is only supported when getting a single bucket with
    # `bucketName` specified. The default value for this parameter is
    # `False`.
    member include_cors : ::Bool, "includeCors"

    define_shape_methods
  end

  class GetBucketsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe buckets.
    member buckets : ::Array(AWS::Lightsail::Bucket), "buckets"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another `GetBuckets` request
    # and specify the next page token using the `pageToken` parameter.
    member next_page_token : ::String, "nextPageToken"

    # An object that describes the synchronization status of the Amazon S3
    # account-level block public access feature for your Lightsail buckets.
    #
    # For more information about this feature and how it affects Lightsail
    # buckets, see [Block public access for buckets in Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-block-public-access-for-buckets).
    member account_level_bpa_sync : AWS::Lightsail::AccountLevelBpaSync, "accountLevelBpaSync"

    define_shape_methods
  end

  class GetBundlesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A Boolean value that indicates whether to include inactive
    # (unavailable) bundles in the response of your request.
    member include_inactive : ::Bool, "includeInactive"

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetBundles` request. If your
    # results are paginated, the response will return a next page token that
    # you can specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    # Returns a list of bundles that are specific to Lightsail for Research.
    #
    # **Important:**
    #
    # You must use this parameter to view Lightsail for Research bundles.
    member app_category : (AWS::Lightsail::AppCategory | ::String), "appCategory", converter: AWS::Lightsail::Converters::AppCategory

    define_shape_methods
  end

  class GetBundlesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key-value pairs that contains information about the
    # available bundles.
    member bundles : ::Array(AWS::Lightsail::Bundle), "bundles"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another `GetBundles` request
    # and specify the next page token using the `pageToken` parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetCertificatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the certificates for which to return information.
    #
    # For example, specify `ISSUED` to return only certificates with an
    # `ISSUED` status.
    #
    # When omitted, the response includes all of your certificates in the
    # Amazon Web Services Region where the request is made, regardless of
    # their current status.
    member certificate_statuses : ::Array((AWS::Lightsail::CertificateStatus | ::String)), "certificateStatuses", converter: ::JSON::ArrayConverter(AWS::Lightsail::Converters::CertificateStatus)

    # Indicates whether to include detailed information about the
    # certificates in the response.
    #
    # When omitted, the response includes only the certificate names, Amazon
    # Resource Names (ARNs), domain names, and tags.
    member include_certificate_details : ::Bool, "includeCertificateDetails"

    # The name for the certificate for which to return information.
    #
    # When omitted, the response includes all of your certificates in the
    # Amazon Web Services Region where the request is made.
    member certificate_name : ::String, "certificateName"

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetCertificates` request. If
    # your results are paginated, the response will return a next page token
    # that you can specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetCertificatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes certificates.
    member certificates : ::Array(AWS::Lightsail::CertificateSummary), "certificates"

    # If `NextPageToken` is returned there are more results available. The
    # value of `NextPageToken` is a unique pagination token for each page.
    # Make the call again using the returned token to retrieve the next
    # page. Keep all other arguments unchanged.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetCloudFormationStackRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetClouFormationStackRecords`
    # request. If your results are paginated, the response will return a
    # next page token that you can specify as the page token in a subsequent
    # request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetCloudFormationStackRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects describing the CloudFormation stack records.
    member cloud_formation_stack_records : ::Array(AWS::Lightsail::CloudFormationStackRecord), "cloudFormationStackRecords"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another
    # `GetCloudFormationStackRecords` request and specify the next page
    # token using the `pageToken` parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetContactMethodsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The protocols used to send notifications, such as `Email`, or `SMS`
    # (text messaging).
    #
    # Specify a protocol in your request to return information about a
    # specific contact method protocol.
    member protocols : ::Array((AWS::Lightsail::ContactProtocol | ::String)), "protocols", converter: ::JSON::ArrayConverter(AWS::Lightsail::Converters::ContactProtocol)

    define_shape_methods
  end

  class GetContactMethodsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the contact methods.
    member contact_methods : ::Array(AWS::Lightsail::ContactMethod), "contactMethods"

    define_shape_methods
  end

  class GetContainerAPIMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetContainerAPIMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Metadata about Lightsail containers, such as the current version of
    # the Lightsail Control (lightsailctl) plugin.
    member metadata : ::Array(::Hash(::String, ::String)), "metadata"

    define_shape_methods
  end

  class GetContainerImagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container service for which to return registered
    # container images.
    member service_name : ::String, "serviceName", required: true

    define_shape_methods
  end

  class GetContainerImagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe container images that are registered
    # to the container service.
    member container_images : ::Array(AWS::Lightsail::ContainerImage), "containerImages"

    define_shape_methods
  end

  class GetContainerLogRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container service for which to get a container log.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The name of the container that is either running or previously ran on
    # the container service for which to return a log.
    member container_name : ::String, "containerName", required: true

    # The start of the time interval for which to get log data.
    #
    # Constraints:
    #
    # - Specified in Coordinated Universal Time (UTC).
    # - Specified in the Unix time format. For example, if you wish to use a
    #   start time of October 1, 2018, at 8 PM UTC, specify `1538424000` as
    #   the start time.
    #
    # You can convert a human-friendly time to Unix time format using a
    # converter like [Epoch converter](https://www.epochconverter.com/).
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The end of the time interval for which to get log data.
    #
    # Constraints:
    #
    # - Specified in Coordinated Universal Time (UTC).
    # - Specified in the Unix time format. For example, if you wish to use
    #   an end time of October 1, 2018, at 9 PM UTC, specify `1538427600` as
    #   the end time.
    #
    # You can convert a human-friendly time to Unix time format using a
    # converter like [Epoch converter](https://www.epochconverter.com/).
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The pattern to use to filter the returned log events to a specific
    # term.
    #
    # The following are a few examples of filter patterns that you can
    # specify:
    #
    # - To return all log events, specify a filter pattern of `""`.
    # - To exclude log events that contain the `ERROR` term, and return all
    #   other log events, specify a filter pattern of `"-ERROR"`.
    # - To return log events that contain the `ERROR` term, specify a filter
    #   pattern of `"ERROR"`.
    # - To return log events that contain both the `ERROR` and `Exception`
    #   terms, specify a filter pattern of `"ERROR Exception"`.
    # - To return log events that contain the `ERROR` *or* the `Exception`
    #   term, specify a filter pattern of `"?ERROR ?Exception"`.
    member filter_pattern : ::String, "filterPattern"

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetContainerLog` request. If
    # your results are paginated, the response will return a next page token
    # that you can specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetContainerLogResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the log events of a container.
    member log_events : ::Array(AWS::Lightsail::ContainerServiceLogEvent), "logEvents"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another `GetContainerLog`
    # request and specify the next page token using the `pageToken`
    # parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetContainerServiceDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container service for which to return deployments.
    member service_name : ::String, "serviceName", required: true

    define_shape_methods
  end

  class GetContainerServiceDeploymentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe deployments for a container service.
    member deployments : ::Array(AWS::Lightsail::ContainerServiceDeployment), "deployments"

    define_shape_methods
  end

  class GetContainerServiceMetricDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container service for which to get metric data.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The metric for which you want to return information.
    #
    # Valid container service metric names are listed below, along with the
    # most useful statistics to include in your request, and the published
    # unit value.
    #
    # - `CPUUtilization` - The average percentage of compute units that are
    #   currently in use across all nodes of the container service. This
    #   metric identifies the processing power required to run containers on
    #   each node of the container service. Statistics: The most useful
    #   statistics are `Maximum` and `Average`. Unit: The published unit is
    #   `Percent`.
    # - `MemoryUtilization` - The average percentage of available memory
    #   that is currently in use across all nodes of the container service.
    #   This metric identifies the memory required to run containers on each
    #   node of the container service. Statistics: The most useful
    #   statistics are `Maximum` and `Average`. Unit: The published unit is
    #   `Percent`.
    member metric_name : (AWS::Lightsail::ContainerServiceMetricName | ::String), "metricName", converter: AWS::Lightsail::Converters::ContainerServiceMetricName, required: true

    # **Required.**
    # The start time of the time period.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end time of the time period.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The granularity, in seconds, of the returned data points.
    #
    # All container service metric data is available in 5-minute (300
    # seconds) granularity.
    member period : ::Int32, "period", required: true

    # **Required.**
    # The statistic for the metric.
    #
    # The following statistics are available:
    #
    # - `Minimum` - The lowest value observed during the specified period.
    #   Use this value to determine low volumes of activity for your
    #   application.
    # - `Maximum` - The highest value observed during the specified period.
    #   Use this value to determine high volumes of activity for your
    #   application.
    # - `Sum` - All values submitted for the matching metric added together.
    #   You can use this statistic to determine the total volume of a
    #   metric.
    # - `Average` - The value of `Sum` / `SampleCount` during the specified
    #   period. By comparing this statistic with the `Minimum` and `Maximum`
    #   values, you can determine the full scope of a metric and how close
    #   the average use is to the `Minimum` and `Maximum` values. This
    #   comparison helps you to know when to increase or decrease your
    #   resources.
    # - `SampleCount` - The count, or number, of data points used for the
    #   statistical calculation.
    member statistics : ::Array((AWS::Lightsail::MetricStatistic | ::String)), "statistics", converter: ::JSON::ArrayConverter(AWS::Lightsail::Converters::MetricStatistic), required: true

    define_shape_methods
  end

  class GetContainerServiceMetricDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the metric returned.
    member metric_name : (AWS::Lightsail::ContainerServiceMetricName | ::String), "metricName", converter: AWS::Lightsail::Converters::ContainerServiceMetricName

    # An array of objects that describe the metric data returned.
    member metric_data : ::Array(AWS::Lightsail::MetricDatapoint), "metricData"

    define_shape_methods
  end

  class GetContainerServicePowersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetContainerServicePowersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the powers that can be specified for
    # a container service.
    member powers : ::Array(AWS::Lightsail::ContainerServicePower), "powers"

    define_shape_methods
  end

  class GetContainerServicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the container service for which to return information.
    #
    # When omitted, the response includes all of your container services in
    # the Amazon Web Services Region where the request is made.
    member service_name : ::String, "serviceName"

    define_shape_methods
  end

  class GetCostEstimateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource name.
    member resource_name : ::String, "resourceName", required: true

    # **Required.**
    # The cost estimate start time.
    #
    # Constraints:
    #
    # - Specified in Coordinated Universal Time (UTC).
    # - Specified in the Unix time format. For example, if you want to use a
    #   start time of October 1, 2018, at 8 PM UTC, specify `1538424000` as
    #   the start time.
    #
    # You can convert a human-friendly time to Unix time format using a
    # converter like [Epoch converter](https://www.epochconverter.com/).
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The cost estimate end time.
    #
    # Constraints:
    #
    # - Specified in Coordinated Universal Time (UTC).
    # - Specified in the Unix time format. For example, if you want to use
    #   an end time of October 1, 2018, at 9 PM UTC, specify `1538427600` as
    #   the end time.
    #
    # You can convert a human-friendly time to Unix time format using a
    # converter like [Epoch converter](https://www.epochconverter.com/).
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class GetCostEstimateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the estimate's forecasted cost or usage.
    member resources_budget_estimate : ::Array(AWS::Lightsail::ResourceBudgetEstimate), "resourcesBudgetEstimate"

    define_shape_methods
  end

  class GetDiskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the disk (`my-disk`).
    member disk_name : ::String, "diskName", required: true

    define_shape_methods
  end

  class GetDiskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object containing information about the disk.
    member disk : AWS::Lightsail::Disk, "disk"

    define_shape_methods
  end

  class GetDiskSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the disk snapshot (`my-disk-snapshot`).
    member disk_snapshot_name : ::String, "diskSnapshotName", required: true

    define_shape_methods
  end

  class GetDiskSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object containing information about the disk snapshot.
    member disk_snapshot : AWS::Lightsail::DiskSnapshot, "diskSnapshot"

    define_shape_methods
  end

  class GetDiskSnapshotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetDiskSnapshots` request. If
    # your results are paginated, the response will return a next page token
    # that you can specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetDiskSnapshotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects containing information about all block storage
    # disk snapshots.
    member disk_snapshots : ::Array(AWS::Lightsail::DiskSnapshot), "diskSnapshots"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another `GetDiskSnapshots`
    # request and specify the next page token using the `pageToken`
    # parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetDisksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetDisks` request. If your
    # results are paginated, the response will return a next page token that
    # you can specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetDisksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects containing information about all block storage
    # disks.
    member disks : ::Array(AWS::Lightsail::Disk), "disks"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another `GetDisks` request
    # and specify the next page token using the `pageToken` parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetDistributionBundlesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetDistributionBundlesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes a distribution bundle.
    member bundles : ::Array(AWS::Lightsail::DistributionBundle), "bundles"

    define_shape_methods
  end

  class GetDistributionLatestCacheResetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the distribution for which to return the timestamp of the
    # last cache reset.
    #
    # Use the `GetDistributions` action to get a list of distribution names
    # that you can specify.
    #
    # When omitted, the response includes the latest cache reset timestamp
    # of all your distributions.
    member distribution_name : ::String, "distributionName"

    define_shape_methods
  end

  class GetDistributionLatestCacheResetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the last cache reset.
    member status : ::String, "status"

    # The timestamp of the last cache reset (`1479734909.17`) in Unix time
    # format.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetDistributionMetricDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the distribution for which to get metric data.
    #
    # Use the `GetDistributions` action to get a list of distribution names
    # that you can specify.
    member distribution_name : ::String, "distributionName", required: true

    # **Required.**
    # The metric for which you want to return information.
    #
    # Valid distribution metric names are listed below, along with the most
    # useful `statistics` to include in your request, and the published
    # `unit` value.
    #
    # - **`Requests`** - The total number of viewer requests received by
    #   your Lightsail distribution, for all HTTP methods, and for both HTTP
    #   and HTTPS requests. `Statistics`: The most useful statistic is
    #   `Sum`. `Unit`: The published unit is `None`.
    # - **`BytesDownloaded`** - The number of bytes downloaded by viewers
    #   for GET, HEAD, and OPTIONS requests. `Statistics`: The most useful
    #   statistic is `Sum`. `Unit`: The published unit is `None`.
    # - **`BytesUploaded`** - The number of bytes uploaded to your origin by
    #   your Lightsail distribution, using POST and PUT requests.
    #   `Statistics`: The most useful statistic is `Sum`. `Unit`: The
    #   published unit is `None`.
    # - **`TotalErrorRate`** - The percentage of all viewer requests for
    #   which the response's HTTP status code was 4xx or 5xx. `Statistics`:
    #   The most useful statistic is `Average`. `Unit`: The published unit
    #   is `Percent`.
    # - **`4xxErrorRate`** - The percentage of all viewer requests for which
    #   the response's HTTP status cod was 4xx. In these cases, the client
    #   or client viewer may have made an error. For example, a status code
    #   of 404 (Not Found) means that the client requested an object that
    #   could not be found. `Statistics`: The most useful statistic is
    #   `Average`. `Unit`: The published unit is `Percent`.
    # - **`5xxErrorRate`** - The percentage of all viewer requests for which
    #   the response's HTTP status code was 5xx. In these cases, the origin
    #   server did not satisfy the requests. For example, a status code of
    #   503 (Service Unavailable) means that the origin server is currently
    #   unavailable. `Statistics`: The most useful statistic is `Average`.
    #   `Unit`: The published unit is `Percent`.
    # - **`WafAllowedRequests`** - The number of viewer requests that Web
    #   Application Firewall (WAF) allowed. This metric is available only
    #   when WAF is enabled for the distribution. `Statistics`: The most
    #   useful statistic is `Sum`. `Unit`: The published unit is `None`.
    # - **`WafBlockedRequests`** - The number of viewer requests that WAF
    #   blocked. This metric is available only when WAF is enabled for the
    #   distribution. `Statistics`: The most useful statistic is `Sum`.
    #   `Unit`: The published unit is `None`.
    member metric_name : (AWS::Lightsail::DistributionMetricName | ::String), "metricName", converter: AWS::Lightsail::Converters::DistributionMetricName, required: true

    # **Required.**
    # The start of the time interval for which to get metric data.
    #
    # Constraints:
    #
    # - Specified in Coordinated Universal Time (UTC).
    # - Specified in the Unix time format. For example, if you wish to use a
    #   start time of October 1, 2018, at 8 PM UTC, specify `1538424000` as
    #   the start time.
    #
    # You can convert a human-friendly time to Unix time format using a
    # converter like [Epoch converter](https://www.epochconverter.com/).
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time interval for which to get metric data.
    #
    # Constraints:
    #
    # - Specified in Coordinated Universal Time (UTC).
    # - Specified in the Unix time format. For example, if you wish to use
    #   an end time of October 1, 2018, at 9 PM UTC, specify `1538427600` as
    #   the end time.
    #
    # You can convert a human-friendly time to Unix time format using a
    # converter like [Epoch converter](https://www.epochconverter.com/).
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The granularity, in seconds, for the metric data points that will be
    # returned.
    member period : ::Int32, "period", required: true

    # **Required.**
    # The unit for the metric data request.
    #
    # Valid units depend on the metric data being requested. For the valid
    # units with each available metric, see the `metricName` parameter.
    member unit : (AWS::Lightsail::MetricUnit | ::String), "unit", converter: AWS::Lightsail::Converters::MetricUnit, required: true

    # **Required.**
    # The statistic for the metric.
    #
    # The following statistics are available:
    #
    # - `Minimum` - The lowest value observed during the specified period.
    #   Use this value to determine low volumes of activity for your
    #   application.
    # - `Maximum` - The highest value observed during the specified period.
    #   Use this value to determine high volumes of activity for your
    #   application.
    # - `Sum` - All values submitted for the matching metric added together.
    #   You can use this statistic to determine the total volume of a
    #   metric.
    # - `Average` - The value of Sum / SampleCount during the specified
    #   period. By comparing this statistic with the Minimum and Maximum
    #   values, you can determine the full scope of a metric and how close
    #   the average use is to the Minimum and Maximum values. This
    #   comparison helps you to know when to increase or decrease your
    #   resources.
    # - `SampleCount` - The count, or number, of data points used for the
    #   statistical calculation.
    member statistics : ::Array((AWS::Lightsail::MetricStatistic | ::String)), "statistics", converter: ::JSON::ArrayConverter(AWS::Lightsail::Converters::MetricStatistic), required: true

    define_shape_methods
  end

  class GetDistributionMetricDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the metric returned.
    member metric_name : (AWS::Lightsail::DistributionMetricName | ::String), "metricName", converter: AWS::Lightsail::Converters::DistributionMetricName

    # An array of objects that describe the metric data returned.
    member metric_data : ::Array(AWS::Lightsail::MetricDatapoint), "metricData"

    define_shape_methods
  end

  class GetDistributionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the distribution for which to return information.
    #
    # When omitted, the response includes all of your distributions in the
    # Amazon Web Services Region where the request is made.
    member distribution_name : ::String, "distributionName"

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetDistributions` request. If
    # your results are paginated, the response will return a next page token
    # that you can specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetDistributionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe your distributions.
    member distributions : ::Array(AWS::Lightsail::LightsailDistribution), "distributions"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another `GetDistributions`
    # request and specify the next page token using the `pageToken`
    # parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The domain name for which your want to return information about.
    member domain_name : ::String, "domainName", required: true

    define_shape_methods
  end

  class GetDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key-value pairs containing information about your get
    # domain request.
    member domain : AWS::Lightsail::Domain, "domain"

    define_shape_methods
  end

  class GetDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetDomains` request. If your
    # results are paginated, the response will return a next page token that
    # you can specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key-value pairs containing information about each of the
    # domain entries in the user's account.
    member domains : ::Array(AWS::Lightsail::Domain), "domains"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another `GetDomains` request
    # and specify the next page token using the `pageToken` parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetExportSnapshotRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetExportSnapshotRecords`
    # request. If your results are paginated, the response will return a
    # next page token that you can specify as the page token in a subsequent
    # request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetExportSnapshotRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects describing the export snapshot records.
    member export_snapshot_records : ::Array(AWS::Lightsail::ExportSnapshotRecord), "exportSnapshotRecords"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another
    # `GetExportSnapshotRecords` request and specify the next page token
    # using the `pageToken` parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetInstanceAccessDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the instance to access.
    member instance_name : ::String, "instanceName", required: true

    # The protocol to use to connect to your instance. Defaults to `ssh`.
    member protocol : (AWS::Lightsail::InstanceAccessProtocol | ::String), "protocol", converter: AWS::Lightsail::Converters::InstanceAccessProtocol

    define_shape_methods
  end

  class GetInstanceAccessDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key-value pairs containing information about a get
    # instance access request.
    member access_details : AWS::Lightsail::InstanceAccessDetails, "accessDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetInstanceMetricDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the instance for which you want to get metrics data.
    member instance_name : ::String, "instanceName", required: true

    # **Required.**
    # The metric for which you want to return information.
    #
    # Valid instance metric names are listed below, along with the most
    # useful `statistics` to include in your request, and the published
    # `unit` value.
    #
    # - **`BurstCapacityPercentage`** - The percentage of CPU performance
    #   available for your instance to burst above its baseline. Your
    #   instance continuously accrues and consumes burst capacity. Burst
    #   capacity stops accruing when your instance's
    #   `BurstCapacityPercentage` reaches 100%. For more information, see
    #   [Viewing instance burst capacity in Amazon
    #   Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-viewing-instance-burst-capacity).
    #   `Statistics`: The most useful statistics are `Maximum` and
    #   `Average`. `Unit`: The published unit is `Percent`.
    # - **`BurstCapacityTime`** - The available amount of time for your
    #   instance to burst at 100% CPU utilization. Your instance
    #   continuously accrues and consumes burst capacity. Burst capacity
    #   time stops accruing when your instance's `BurstCapacityPercentage`
    #   metric reaches 100%. Burst capacity time is consumed at the full
    #   rate only when your instance operates at 100% CPU utilization. For
    #   example, if your instance operates at 50% CPU utilization in the
    #   burstable zone for a 5-minute period, then it consumes CPU burst
    #   capacity minutes at a 50% rate in that period. Your instance
    #   consumed 2 minutes and 30 seconds of CPU burst capacity minutes in
    #   the 5-minute period. For more information, see [Viewing instance
    #   burst capacity in Amazon
    #   Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-viewing-instance-burst-capacity).
    #   `Statistics`: The most useful statistics are `Maximum` and
    #   `Average`. `Unit`: The published unit is `Seconds`.
    # - **`CPUUtilization`** - The percentage of allocated compute units
    #   that are currently in use on the instance. This metric identifies
    #   the processing power to run the applications on the instance. Tools
    #   in your operating system can show a lower percentage than Lightsail
    #   when the instance is not allocated a full processor core.
    #   `Statistics`: The most useful statistics are `Maximum` and
    #   `Average`. `Unit`: The published unit is `Percent`.
    # - **`NetworkIn`** - The number of bytes received on all network
    #   interfaces by the instance. This metric identifies the volume of
    #   incoming network traffic to the instance. The number reported is the
    #   number of bytes received during the period. Because this metric is
    #   reported in 5-minute intervals, divide the reported number by 300 to
    #   find Bytes/second. `Statistics`: The most useful statistic is `Sum`.
    #   `Unit`: The published unit is `Bytes`.
    # - **`NetworkOut`** - The number of bytes sent out on all network
    #   interfaces by the instance. This metric identifies the volume of
    #   outgoing network traffic from the instance. The number reported is
    #   the number of bytes sent during the period. Because this metric is
    #   reported in 5-minute intervals, divide the reported number by 300 to
    #   find Bytes/second. `Statistics`: The most useful statistic is `Sum`.
    #   `Unit`: The published unit is `Bytes`.
    # - **`StatusCheckFailed`** - Reports whether the instance passed or
    #   failed both the instance status check and the system status check.
    #   This metric can be either 0 (passed) or 1 (failed). This metric data
    #   is available in 1-minute (60 seconds) granularity. `Statistics`: The
    #   most useful statistic is `Sum`. `Unit`: The published unit is
    #   `Count`.
    # - **`StatusCheckFailed_Instance`** - Reports whether the instance
    #   passed or failed the instance status check. This metric can be
    #   either 0 (passed) or 1 (failed). This metric data is available in
    #   1-minute (60 seconds) granularity. `Statistics`: The most useful
    #   statistic is `Sum`. `Unit`: The published unit is `Count`.
    # - **`StatusCheckFailed_System`** - Reports whether the instance passed
    #   or failed the system status check. This metric can be either 0
    #   (passed) or 1 (failed). This metric data is available in 1-minute
    #   (60 seconds) granularity. `Statistics`: The most useful statistic is
    #   `Sum`. `Unit`: The published unit is `Count`.
    # - **`MetadataNoToken`** - Reports the number of times that the
    #   instance metadata service was successfully accessed without a token.
    #   This metric determines if there are any processes accessing instance
    #   metadata by using Instance Metadata Service Version 1, which doesn't
    #   use a token. If all requests use token-backed sessions, such as
    #   Instance Metadata Service Version 2, then the value is 0.
    #   `Statistics`: The most useful statistic is `Sum`. `Unit`: The
    #   published unit is `Count`.
    # - **`DiskReadOps`** - The number of read operations completed on the
    #   system disk of the instance during the period. This metric doesn't
    #   include activity on additional disks that you attach to the
    #   instance. `Statistics`: The most useful statistic is `Sum`. `Unit`:
    #   The published unit is `Count`.
    # - **`DiskWriteOps`** - The number of write operations completed on the
    #   system disk of the instance during the period. This metric doesn't
    #   include activity on additional disks that you attach to the
    #   instance. `Statistics`: The most useful statistic is `Sum`. `Unit`:
    #   The published unit is `Count`.
    # - **`DiskReadBytes`** - The number of bytes read from the system disk
    #   of the instance during the period. This metric doesn't include
    #   activity on additional disks that you attach to the instance.
    #   `Statistics`: The most useful statistic is `Sum`. `Unit`: The
    #   published unit is `Bytes`.
    # - **`DiskWriteBytes`** - The number of bytes written to the system
    #   disk of the instance during the period. This metric doesn't include
    #   activity on additional disks that you attach to the instance.
    #   `Statistics`: The most useful statistic is `Sum`. `Unit`: The
    #   published unit is `Bytes`.
    # - **`DiskTotalReadTime`** - The total number of seconds spent by all
    #   read operations that completed on the system disk of the instance
    #   during the period. This metric doesn't include activity on
    #   additional disks that you attach to the instance. `Statistics`: The
    #   most useful statistic is `Average`. `Unit`: The published unit is
    #   `Seconds`.
    # - **`DiskTotalWriteTime`** - The total number of seconds spent by all
    #   write operations that completed on the system disk of the instance
    #   during the period. This metric doesn't include activity on
    #   additional disks that you attach to the instance. `Statistics`: The
    #   most useful statistic is `Average`. `Unit`: The published unit is
    #   `Seconds`.
    # - **`DiskQueueLength`** - The number of read and write requests that
    #   are waiting to access the system disk of the instance. This metric
    #   doesn't include activity on additional disks that you attach to the
    #   instance. `Statistics`: The most useful statistic is `Average`.
    #   `Unit`: The published unit is `Count`.
    #
    # For more information about system disk performance metrics, see [View
    # system disk performance metrics for your Lightsail
    # instance](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-viewing-instance-disk-performance-metrics).
    member metric_name : (AWS::Lightsail::InstanceMetricName | ::String), "metricName", converter: AWS::Lightsail::Converters::InstanceMetricName, required: true

    # **Required.**
    # The granularity, in seconds, of the returned data points.
    #
    # The `StatusCheckFailed`, `StatusCheckFailed_Instance`, and
    # `StatusCheckFailed_System` instance metric data is available in
    # 1-minute (60 seconds) granularity. All other instance metric data is
    # available in 5-minute (300 seconds) granularity.
    member period : ::Int32, "period", required: true

    # **Required.**
    # The start time of the time period.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end time of the time period.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The unit for the metric data request. Valid units depend on the metric
    # data being requested. For the valid units to specify with each
    # available metric, see the `metricName` parameter.
    member unit : (AWS::Lightsail::MetricUnit | ::String), "unit", converter: AWS::Lightsail::Converters::MetricUnit, required: true

    # **Required.**
    # The statistic for the metric.
    #
    # The following statistics are available:
    #
    # - `Minimum` - The lowest value observed during the specified period.
    #   Use this value to determine low volumes of activity for your
    #   application.
    # - `Maximum` - The highest value observed during the specified period.
    #   Use this value to determine high volumes of activity for your
    #   application.
    # - `Sum` - All values submitted for the matching metric added together.
    #   You can use this statistic to determine the total volume of a
    #   metric.
    # - `Average` - The value of Sum / SampleCount during the specified
    #   period. By comparing this statistic with the Minimum and Maximum
    #   values, you can determine the full scope of a metric and how close
    #   the average use is to the Minimum and Maximum values. This
    #   comparison helps you to know when to increase or decrease your
    #   resources.
    # - `SampleCount` - The count, or number, of data points used for the
    #   statistical calculation.
    member statistics : ::Array((AWS::Lightsail::MetricStatistic | ::String)), "statistics", converter: ::JSON::ArrayConverter(AWS::Lightsail::Converters::MetricStatistic), required: true

    define_shape_methods
  end

  class GetInstanceMetricDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the metric returned.
    member metric_name : (AWS::Lightsail::InstanceMetricName | ::String), "metricName", converter: AWS::Lightsail::Converters::InstanceMetricName

    # An array of objects that describe the metric data returned.
    member metric_data : ::Array(AWS::Lightsail::MetricDatapoint), "metricData"

    define_shape_methods
  end

  class GetInstancePortStatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the instance for which to return firewall port states.
    member instance_name : ::String, "instanceName", required: true

    define_shape_methods
  end

  class GetInstancePortStatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the firewall port states for the
    # specified instance.
    member port_states : ::Array(AWS::Lightsail::InstancePortState), "portStates"

    define_shape_methods
  end

  class GetInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the instance.
    member instance_name : ::String, "instanceName", required: true

    # Specifies whether to include the instance health status checks in the
    # response of your request.
    #
    # When set to `true`, the response includes the `instanceStatus` and
    # `systemStatus` of the instance. When omitted or set to `false`, the
    # response doesn't include them.
    member include_health_status : ::Bool, "includeHealthStatus"

    define_shape_methods
  end

  class GetInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key-value pairs containing information about the specified
    # instance.
    member instance : AWS::Lightsail::Instance, "instance"

    define_shape_methods
  end

  class GetInstanceSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the snapshot for which you are requesting information.
    member instance_snapshot_name : ::String, "instanceSnapshotName", required: true

    define_shape_methods
  end

  class GetInstanceSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key-value pairs containing information about the results
    # of your get instance snapshot request.
    member instance_snapshot : AWS::Lightsail::InstanceSnapshot, "instanceSnapshot"

    define_shape_methods
  end

  class GetInstanceSnapshotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetInstanceSnapshots`
    # request. If your results are paginated, the response will return a
    # next page token that you can specify as the page token in a subsequent
    # request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetInstanceSnapshotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key-value pairs containing information about the results
    # of your get instance snapshots request.
    member instance_snapshots : ::Array(AWS::Lightsail::InstanceSnapshot), "instanceSnapshots"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another
    # `GetInstanceSnapshots` request and specify the next page token using
    # the `pageToken` parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetInstanceStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the instance to get state information about.
    member instance_name : ::String, "instanceName", required: true

    define_shape_methods
  end

  class GetInstanceStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the instance.
    member state : AWS::Lightsail::InstanceState, "state"

    define_shape_methods
  end

  class GetInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetInstances` request. If
    # your results are paginated, the response will return a next page token
    # that you can specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    # Specifies whether to include the instance health status checks of each
    # instance in the response of your request.
    #
    # When set to `true`, the response includes the `instanceStatus` and
    # `systemStatus` of each instance. When omitted or set to `false`, the
    # response doesn't include them.
    member include_health_status : ::Bool, "includeHealthStatus"

    define_shape_methods
  end

  class GetInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key-value pairs containing information about your
    # instances.
    member instances : ::Array(AWS::Lightsail::Instance), "instances"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another `GetInstances`
    # request and specify the next page token using the `pageToken`
    # parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetKeyPairRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the key pair for which you are requesting information.
    member key_pair_name : ::String, "keyPairName", required: true

    define_shape_methods
  end

  class GetKeyPairResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key-value pairs containing information about the key pair.
    member key_pair : AWS::Lightsail::KeyPair, "keyPair"

    define_shape_methods
  end

  class GetKeyPairsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetKeyPairs` request. If your
    # results are paginated, the response will return a next page token that
    # you can specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    # A Boolean value that indicates whether to include the default key pair
    # in the response of your request.
    member include_default_key_pair : ::Bool, "includeDefaultKeyPair"

    define_shape_methods
  end

  class GetKeyPairsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key-value pairs containing information about the key
    # pairs.
    member key_pairs : ::Array(AWS::Lightsail::KeyPair), "keyPairs"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another `GetKeyPairs` request
    # and specify the next page token using the `pageToken` parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetLoadBalancerMetricDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "loadBalancerName", required: true

    # **Required.**
    # The metric for which you want to return information.
    #
    # Valid load balancer metric names are listed below, along with the most
    # useful `statistics` to include in your request, and the published
    # `unit` value.
    #
    # - **`ClientTLSNegotiationErrorCount`** - The number of TLS connections
    #   initiated by the client that did not establish a session with the
    #   load balancer due to a TLS error generated by the load balancer.
    #   Possible causes include a mismatch of ciphers or protocols.
    #   `Statistics`: The most useful statistic is `Sum`. `Unit`: The
    #   published unit is `Count`.
    # - **`HealthyHostCount`** - The number of target instances that are
    #   considered healthy. `Statistics`: The most useful statistic are
    #   `Average`, `Minimum`, and `Maximum`. `Unit`: The published unit is
    #   `Count`.
    # - **`HTTPCode_Instance_2XX_Count`** - The number of HTTP 2XX response
    #   codes generated by the target instances. This does not include any
    #   response codes generated by the load balancer. `Statistics`: The
    #   most useful statistic is `Sum`. Note that `Minimum`, `Maximum`, and
    #   `Average` all return `1`. `Unit`: The published unit is `Count`.
    # - **`HTTPCode_Instance_3XX_Count`** - The number of HTTP 3XX response
    #   codes generated by the target instances. This does not include any
    #   response codes generated by the load balancer. `Statistics`: The
    #   most useful statistic is `Sum`. Note that `Minimum`, `Maximum`, and
    #   `Average` all return `1`. `Unit`: The published unit is `Count`.
    # - **`HTTPCode_Instance_4XX_Count`** - The number of HTTP 4XX response
    #   codes generated by the target instances. This does not include any
    #   response codes generated by the load balancer. `Statistics`: The
    #   most useful statistic is `Sum`. Note that `Minimum`, `Maximum`, and
    #   `Average` all return `1`. `Unit`: The published unit is `Count`.
    # - **`HTTPCode_Instance_5XX_Count`** - The number of HTTP 5XX response
    #   codes generated by the target instances. This does not include any
    #   response codes generated by the load balancer. `Statistics`: The
    #   most useful statistic is `Sum`. Note that `Minimum`, `Maximum`, and
    #   `Average` all return `1`. `Unit`: The published unit is `Count`.
    # - **`HTTPCode_LB_4XX_Count`** - The number of HTTP 4XX client error
    #   codes that originated from the load balancer. Client errors are
    #   generated when requests are malformed or incomplete. These requests
    #   were not received by the target instance. This count does not
    #   include response codes generated by the target instances.
    #   `Statistics`: The most useful statistic is `Sum`. Note that
    #   `Minimum`, `Maximum`, and `Average` all return `1`. `Unit`: The
    #   published unit is `Count`.
    # - **`HTTPCode_LB_5XX_Count`** - The number of HTTP 5XX server error
    #   codes that originated from the load balancer. This does not include
    #   any response codes generated by the target instance. This metric is
    #   reported if there are no healthy instances attached to the load
    #   balancer, or if the request rate exceeds the capacity of the
    #   instances (spillover) or the load balancer. `Statistics`: The most
    #   useful statistic is `Sum`. Note that `Minimum`, `Maximum`, and
    #   `Average` all return `1`. `Unit`: The published unit is `Count`.
    # - **`InstanceResponseTime`** - The time elapsed, in seconds, after the
    #   request leaves the load balancer until a response from the target
    #   instance is received. `Statistics`: The most useful statistic is
    #   `Average`. `Unit`: The published unit is `Seconds`.
    # - **`RejectedConnectionCount`** - The number of connections that were
    #   rejected because the load balancer had reached its maximum number of
    #   connections. `Statistics`: The most useful statistic is `Sum`.
    #   `Unit`: The published unit is `Count`.
    # - **`RequestCount`** - The number of requests processed over IPv4.
    #   This count includes only the requests with a response generated by a
    #   target instance of the load balancer. `Statistics`: The most useful
    #   statistic is `Sum`. Note that `Minimum`, `Maximum`, and `Average`
    #   all return `1`. `Unit`: The published unit is `Count`.
    # - **`UnhealthyHostCount`** - The number of target instances that are
    #   considered unhealthy. `Statistics`: The most useful statistic are
    #   `Average`, `Minimum`, and `Maximum`. `Unit`: The published unit is
    #   `Count`.
    member metric_name : (AWS::Lightsail::LoadBalancerMetricName | ::String), "metricName", converter: AWS::Lightsail::Converters::LoadBalancerMetricName, required: true

    # **Required.**
    # The granularity, in seconds, of the returned data points.
    member period : ::Int32, "period", required: true

    # **Required.**
    # The start time of the period.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end time of the period.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The unit for the metric data request. Valid units depend on the metric
    # data being requested. For the valid units with each available metric,
    # see the `metricName` parameter.
    member unit : (AWS::Lightsail::MetricUnit | ::String), "unit", converter: AWS::Lightsail::Converters::MetricUnit, required: true

    # **Required.**
    # The statistic for the metric.
    #
    # The following statistics are available:
    #
    # - `Minimum` - The lowest value observed during the specified period.
    #   Use this value to determine low volumes of activity for your
    #   application.
    # - `Maximum` - The highest value observed during the specified period.
    #   Use this value to determine high volumes of activity for your
    #   application.
    # - `Sum` - All values submitted for the matching metric added together.
    #   You can use this statistic to determine the total volume of a
    #   metric.
    # - `Average` - The value of Sum / SampleCount during the specified
    #   period. By comparing this statistic with the Minimum and Maximum
    #   values, you can determine the full scope of a metric and how close
    #   the average use is to the Minimum and Maximum values. This
    #   comparison helps you to know when to increase or decrease your
    #   resources.
    # - `SampleCount` - The count, or number, of data points used for the
    #   statistical calculation.
    member statistics : ::Array((AWS::Lightsail::MetricStatistic | ::String)), "statistics", converter: ::JSON::ArrayConverter(AWS::Lightsail::Converters::MetricStatistic), required: true

    define_shape_methods
  end

  class GetLoadBalancerMetricDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the metric returned.
    member metric_name : (AWS::Lightsail::LoadBalancerMetricName | ::String), "metricName", converter: AWS::Lightsail::Converters::LoadBalancerMetricName

    # An array of objects that describe the metric data returned.
    member metric_data : ::Array(AWS::Lightsail::MetricDatapoint), "metricData"

    define_shape_methods
  end

  class GetLoadBalancerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the load balancer.
    member load_balancer_name : ::String, "loadBalancerName", required: true

    define_shape_methods
  end

  class GetLoadBalancerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object containing information about your load balancer.
    member load_balancer : AWS::Lightsail::LoadBalancer, "loadBalancer"

    define_shape_methods
  end

  class GetLoadBalancerTlsCertificatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the load balancer you associated with your SSL/TLS
    # certificate.
    member load_balancer_name : ::String, "loadBalancerName", required: true

    define_shape_methods
  end

  class GetLoadBalancerTlsCertificatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of LoadBalancerTlsCertificate objects describing your SSL/TLS
    # certificates.
    member tls_certificates : ::Array(AWS::Lightsail::LoadBalancerTlsCertificate), "tlsCertificates"

    define_shape_methods
  end

  class GetLoadBalancerTlsPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetLoadBalancerTlsPolicies`
    # request. If your results are paginated, the response will return a
    # next page token that you can specify as the page token in a subsequent
    # request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetLoadBalancerTlsPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the TLS security policies that are
    # available.
    member tls_policies : ::Array(AWS::Lightsail::LoadBalancerTlsPolicy), "tlsPolicies"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another
    # `GetLoadBalancerTlsPolicies` request and specify the next page token
    # using the `pageToken` parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetLoadBalancersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetLoadBalancers` request. If
    # your results are paginated, the response will return a next page token
    # that you can specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetLoadBalancersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of LoadBalancer objects describing your load balancers.
    member load_balancers : ::Array(AWS::Lightsail::LoadBalancer), "loadBalancers"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another `GetLoadBalancers`
    # request and specify the next page token using the `pageToken`
    # parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetOperationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A GUID used to identify the operation.
    member operation_id : ::String, "operationId", required: true

    define_shape_methods
  end

  class GetOperationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  class GetOperationsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the resource for which you are requesting information.
    member resource_name : ::String, "resourceName", required: true

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetOperationsForResource`
    # request. If your results are paginated, the response will return a
    # next page token that you can specify as the page token in a subsequent
    # request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetOperationsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    # **Deprecated.**
    #
    # (Discontinued) Returns the number of pages of results that remain.
    #
    # **Note:**
    #
    # In releases prior to June 12, 2017, this parameter returned `null` by
    # the API. It is now discontinued, and the API returns the `next page
    # token` parameter instead.
    member next_page_count : ::String, "nextPageCount"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another
    # `GetOperationsForResource` request and specify the next page token
    # using the `pageToken` parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetOperationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetOperations` request. If
    # your results are paginated, the response will return a next page token
    # that you can specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetOperationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another `GetOperations`
    # request and specify the next page token using the `pageToken`
    # parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the profile.
    #
    # The following profile types are possible:
    #
    # - `Lightsailor` – The account is not enrolled in the Lightsail
    #   partner program.
    # - `LightsailPartner` – The account is enrolled in the Lightsail
    #   partner program.
    member profile_type : (AWS::Lightsail::ProfileType | ::String), "profileType", converter: AWS::Lightsail::Converters::ProfileType, required: true

    # An object that describes the partner membership of the account, such
    # as the tier of the membership, its status, and when the account was
    # enrolled.
    #
    # This parameter is returned only for accounts that have a `profileType`
    # of `LightsailPartner`.
    member partner : AWS::Lightsail::PartnerInfo, "partner"

    define_shape_methods
  end

  class GetRegionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A Boolean value indicating whether to also include Availability Zones
    # in your get regions request. Availability Zones are indicated with a
    # letter: `us-east-2a`.
    member include_availability_zones : ::Bool, "includeAvailabilityZones"

    # A Boolean value indicating whether to also include Availability Zones
    # for databases in your get regions request. Availability Zones are
    # indicated with a letter (`us-east-2a`).
    member include_relational_database_availability_zones : ::Bool, "includeRelationalDatabaseAvailabilityZones"

    define_shape_methods
  end

  class GetRegionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key-value pairs containing information about your get
    # regions request.
    member regions : ::Array(AWS::Lightsail::Region), "regions"

    define_shape_methods
  end

  class GetRelationalDatabaseBlueprintsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial
    # `GetRelationalDatabaseBlueprints` request. If your results are
    # paginated, the response will return a next page token that you can
    # specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetRelationalDatabaseBlueprintsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object describing the result of your get relational database
    # blueprints request.
    member blueprints : ::Array(AWS::Lightsail::RelationalDatabaseBlueprint), "blueprints"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another
    # `GetRelationalDatabaseBlueprints` request and specify the next page
    # token using the `pageToken` parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetRelationalDatabaseBundlesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetRelationalDatabaseBundles`
    # request. If your results are paginated, the response will return a
    # next page token that you can specify as the page token in a subsequent
    # request.
    member page_token : ::String, "pageToken"

    # A Boolean value that indicates whether to include inactive
    # (unavailable) bundles in the response of your request.
    member include_inactive : ::Bool, "includeInactive"

    define_shape_methods
  end

  class GetRelationalDatabaseBundlesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object describing the result of your get relational database
    # bundles request.
    member bundles : ::Array(AWS::Lightsail::RelationalDatabaseBundle), "bundles"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another
    # `GetRelationalDatabaseBundles` request and specify the next page token
    # using the `pageToken` parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetRelationalDatabaseEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the database from which to get events.
    member relational_database_name : ::String, "relationalDatabaseName", required: true

    # The number of minutes in the past from which to retrieve events. For
    # example, to get all events from the past 2 hours, enter 120.
    #
    # Default: `60`
    #
    # The minimum is 1 and the maximum is 14 days (20160 minutes).
    member duration_in_minutes : ::Int32, "durationInMinutes"

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetRelationalDatabaseEvents`
    # request. If your results are paginated, the response will return a
    # next page token that you can specify as the page token in a subsequent
    # request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetRelationalDatabaseEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object describing the result of your get relational database events
    # request.
    member relational_database_events : ::Array(AWS::Lightsail::RelationalDatabaseEvent), "relationalDatabaseEvents"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another
    # `GetRelationalDatabaseEvents` request and specify the next page token
    # using the `pageToken` parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetRelationalDatabaseLogEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your database for which to get log events.
    member relational_database_name : ::String, "relationalDatabaseName", required: true

    # **Required.**
    # The name of the log stream.
    #
    # Use the `get relational database log streams` operation to get a list
    # of available log streams.
    member log_stream_name : ::String, "logStreamName", required: true

    # The start of the time interval from which to get log events.
    #
    # Constraints:
    #
    # - Specified in Coordinated Universal Time (UTC).
    # - Specified in the Unix time format. For example, if you wish to use a
    #   start time of October 1, 2018, at 8 PM UTC, then you input
    #   `1538424000` as the start time.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The end of the time interval from which to get log events.
    #
    # Constraints:
    #
    # - Specified in Coordinated Universal Time (UTC).
    # - Specified in the Unix time format. For example, if you wish to use
    #   an end time of October 1, 2018, at 8 PM UTC, then you input
    #   `1538424000` as the end time.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # Parameter to specify if the log should start from head or tail. If
    # `true` is specified, the log event starts from the head of the log. If
    # `false` is specified, the log event starts from the tail of the log.
    #
    # **Note:**
    #
    # For PostgreSQL, the default value of `false` is the only option
    # available.
    member start_from_head : ::Bool, "startFromHead"

    # The token to advance to the next or previous page of results from your
    # request.
    #
    # To get a page token, perform an initial
    # `GetRelationalDatabaseLogEvents` request. If your results are
    # paginated, the response will return a next forward token and/or next
    # backward token that you can specify as the page token in a subsequent
    # request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetRelationalDatabaseLogEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object describing the result of your get relational database log
    # events request.
    member resource_log_events : ::Array(AWS::Lightsail::LogEvent), "resourceLogEvents"

    # A token used for advancing to the previous page of results from your
    # get relational database log events request.
    member next_backward_token : ::String, "nextBackwardToken"

    # A token used for advancing to the next page of results from your get
    # relational database log events request.
    member next_forward_token : ::String, "nextForwardToken"

    define_shape_methods
  end

  class GetRelationalDatabaseLogStreamsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your database for which to get log streams.
    member relational_database_name : ::String, "relationalDatabaseName", required: true

    define_shape_methods
  end

  class GetRelationalDatabaseLogStreamsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object describing the result of your get relational database log
    # streams request.
    member log_streams : ::Array(::String), "logStreams"

    define_shape_methods
  end

  class GetRelationalDatabaseMasterUserPasswordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your database for which to get the master user password.
    member relational_database_name : ::String, "relationalDatabaseName", required: true

    # The password version to return.
    #
    # Specifying `CURRENT` or `PREVIOUS` returns the current or previous
    # passwords respectively. Specifying `PENDING` returns the newest
    # version of the password that will rotate to `CURRENT`. After the
    # `PENDING` password rotates to `CURRENT`, the `PENDING` password is no
    # longer available.
    #
    # Default: `CURRENT`
    member password_version : (AWS::Lightsail::RelationalDatabasePasswordVersion | ::String), "passwordVersion", converter: AWS::Lightsail::Converters::RelationalDatabasePasswordVersion

    define_shape_methods
  end

  class GetRelationalDatabaseMasterUserPasswordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The master user password for the `password version` specified.
    member master_user_password : ::String, "masterUserPassword"

    # The timestamp when the specified version of the master user password
    # was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " master_user_password="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ">"
    end
  end

  class GetRelationalDatabaseMetricDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your database from which to get metric data.
    member relational_database_name : ::String, "relationalDatabaseName", required: true

    # **Required.**
    # The metric for which you want to return information.
    #
    # Valid relational database metric names are listed below, along with
    # the most useful `statistics` to include in your request, and the
    # published `unit` value. All relational database metric data is
    # available in 1-minute (60 seconds) granularity.
    #
    # - **`CPUUtilization`** - The percentage of CPU utilization currently
    #   in use on the database. `Statistics`: The most useful statistics are
    #   `Maximum` and `Average`. `Unit`: The published unit is `Percent`.
    # - **`DatabaseConnections`** - The number of database connections in
    #   use. `Statistics`: The most useful statistics are `Maximum` and
    #   `Sum`. `Unit`: The published unit is `Count`.
    # - **`DiskQueueDepth`** - The number of outstanding IOs (read/write
    #   requests) that are waiting to access the disk. `Statistics`: The
    #   most useful statistic is `Sum`. `Unit`: The published unit is
    #   `Count`.
    # - **`FreeStorageSpace`** - The amount of available storage space.
    #   `Statistics`: The most useful statistic is `Sum`. `Unit`: The
    #   published unit is `Bytes`.
    # - **`NetworkReceiveThroughput`** - The incoming (Receive) network
    #   traffic on the database, including both customer database traffic
    #   and AWS traffic used for monitoring and replication. `Statistics`:
    #   The most useful statistic is `Average`. `Unit`: The published unit
    #   is `Bytes/Second`.
    # - **`NetworkTransmitThroughput`** - The outgoing (Transmit) network
    #   traffic on the database, including both customer database traffic
    #   and AWS traffic used for monitoring and replication. `Statistics`:
    #   The most useful statistic is `Average`. `Unit`: The published unit
    #   is `Bytes/Second`.
    member metric_name : (AWS::Lightsail::RelationalDatabaseMetricName | ::String), "metricName", converter: AWS::Lightsail::Converters::RelationalDatabaseMetricName, required: true

    # **Required.**
    # The granularity, in seconds, of the returned data points.
    #
    # All relational database metric data is available in 1-minute (60
    # seconds) granularity.
    member period : ::Int32, "period", required: true

    # **Required.**
    # The start of the time interval from which to get metric data.
    #
    # Constraints:
    #
    # - Specified in Coordinated Universal Time (UTC).
    # - Specified in the Unix time format. For example, if you wish to use a
    #   start time of October 1, 2018, at 8 PM UTC, then you input
    #   `1538424000` as the start time.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the time interval from which to get metric data.
    #
    # Constraints:
    #
    # - Specified in Coordinated Universal Time (UTC).
    # - Specified in the Unix time format. For example, if you wish to use
    #   an end time of October 1, 2018, at 8 PM UTC, then you input
    #   `1538424000` as the end time.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The unit for the metric data request. Valid units depend on the metric
    # data being requested. For the valid units with each available metric,
    # see the `metricName` parameter.
    member unit : (AWS::Lightsail::MetricUnit | ::String), "unit", converter: AWS::Lightsail::Converters::MetricUnit, required: true

    # **Required.**
    # The statistic for the metric.
    #
    # The following statistics are available:
    #
    # - `Minimum` - The lowest value observed during the specified period.
    #   Use this value to determine low volumes of activity for your
    #   application.
    # - `Maximum` - The highest value observed during the specified period.
    #   Use this value to determine high volumes of activity for your
    #   application.
    # - `Sum` - All values submitted for the matching metric added together.
    #   You can use this statistic to determine the total volume of a
    #   metric.
    # - `Average` - The value of Sum / SampleCount during the specified
    #   period. By comparing this statistic with the Minimum and Maximum
    #   values, you can determine the full scope of a metric and how close
    #   the average use is to the Minimum and Maximum values. This
    #   comparison helps you to know when to increase or decrease your
    #   resources.
    # - `SampleCount` - The count, or number, of data points used for the
    #   statistical calculation.
    member statistics : ::Array((AWS::Lightsail::MetricStatistic | ::String)), "statistics", converter: ::JSON::ArrayConverter(AWS::Lightsail::Converters::MetricStatistic), required: true

    define_shape_methods
  end

  class GetRelationalDatabaseMetricDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the metric returned.
    member metric_name : (AWS::Lightsail::RelationalDatabaseMetricName | ::String), "metricName", converter: AWS::Lightsail::Converters::RelationalDatabaseMetricName

    # An array of objects that describe the metric data returned.
    member metric_data : ::Array(AWS::Lightsail::MetricDatapoint), "metricData"

    define_shape_methods
  end

  class GetRelationalDatabaseParametersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your database for which to get parameters.
    member relational_database_name : ::String, "relationalDatabaseName", required: true

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial
    # `GetRelationalDatabaseParameters` request. If your results are
    # paginated, the response will return a next page token that you can
    # specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetRelationalDatabaseParametersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object describing the result of your get relational database
    # parameters request.
    member parameters : ::Array(AWS::Lightsail::RelationalDatabaseParameter), "parameters"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another
    # `GetRelationalDatabaseParameters` request and specify the next page
    # token using the `pageToken` parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetRelationalDatabaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the database that you are looking up.
    member relational_database_name : ::String, "relationalDatabaseName", required: true

    define_shape_methods
  end

  class GetRelationalDatabaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object describing the specified database.
    member relational_database : AWS::Lightsail::RelationalDatabase, "relationalDatabase"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " relational_database="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetRelationalDatabaseSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the database snapshot for which to get information.
    member relational_database_snapshot_name : ::String, "relationalDatabaseSnapshotName", required: true

    define_shape_methods
  end

  class GetRelationalDatabaseSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object describing the specified database snapshot.
    member relational_database_snapshot : AWS::Lightsail::RelationalDatabaseSnapshot, "relationalDatabaseSnapshot"

    define_shape_methods
  end

  class GetRelationalDatabaseSnapshotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial
    # `GetRelationalDatabaseSnapshots` request. If your results are
    # paginated, the response will return a next page token that you can
    # specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetRelationalDatabaseSnapshotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object describing the result of your get relational database
    # snapshots request.
    member relational_database_snapshots : ::Array(AWS::Lightsail::RelationalDatabaseSnapshot), "relationalDatabaseSnapshots"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another
    # `GetRelationalDatabaseSnapshots` request and specify the next page
    # token using the `pageToken` parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetRelationalDatabasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetRelationalDatabases`
    # request. If your results are paginated, the response will return a
    # next page token that you can specify as the page token in a subsequent
    # request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetRelationalDatabasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object describing the result of your get relational databases
    # request.
    member relational_databases : ::Array(AWS::Lightsail::RelationalDatabase), "relationalDatabases"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another
    # `GetRelationalDatabases` request and specify the next page token using
    # the `pageToken` parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " relational_databases="
      io << "[REDACTED]"
      io << ", next_page_token="
      @next_page_token.inspect(io)
      io << ">"
    end
  end

  class GetSetupHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the resource for which you are requesting information.
    member resource_name : ::String, "resourceName", required: true

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetSetupHistory` request. If
    # your results are paginated, the response will return a next page token
    # that you can specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetSetupHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The historical information that's returned.
    member setup_history : ::Array(AWS::Lightsail::SetupHistory), "setupHistory"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another `GetSetupHistory`
    # request and specify the next page token using the pageToken parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetStaticIpRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the static IP in Lightsail.
    member static_ip_name : ::String, "staticIpName", required: true

    define_shape_methods
  end

  class GetStaticIpResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key-value pairs containing information about the requested
    # static IP.
    member static_ip : AWS::Lightsail::StaticIp, "staticIp"

    define_shape_methods
  end

  class GetStaticIpsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetStaticIps` request. If
    # your results are paginated, the response will return a next page token
    # that you can specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetStaticIpsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key-value pairs containing information about your get
    # static IPs request.
    member static_ips : ::Array(AWS::Lightsail::StaticIp), "staticIps"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another `GetStaticIps`
    # request and specify the next page token using the `pageToken`
    # parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  class GetSubdomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The subdomain for which to return information (for example, `mysite`
    # or `blog.mysite`), not its web address.
    #
    # When omitted, the response includes all of your subdomains.
    #
    # You can't specify this parameter together with the `pageToken`
    # parameter.
    member subdomain_name : ::String, "subdomainName"

    # The token to advance to the next page of results from your request.
    #
    # To get a page token, perform an initial `GetSubdomains` request. If
    # your results are paginated, the response will return a next page token
    # that you can specify as the page token in a subsequent request.
    member page_token : ::String, "pageToken"

    define_shape_methods
  end

  class GetSubdomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe your subdomains.
    member subdomains : ::Array(AWS::Lightsail::Subdomain), "subdomains"

    # The token to advance to the next page of results from your request.
    #
    # A next page token is not returned if there are no more results to
    # display.
    #
    # To get the next page of results, perform another `GetSubdomains`
    # request and specify the next page token using the `pageToken`
    # parameter.
    member next_page_token : ::String, "nextPageToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::HeaderEnum, HeaderEnum,
    {Accept, "Accept", ""},
    {AcceptCharset, "Accept-Charset", ""},
    {AcceptDatetime, "Accept-Datetime", ""},
    {AcceptEncoding, "Accept-Encoding", ""},
    {AcceptLanguage, "Accept-Language", ""},
    {Authorization, "Authorization", ""},
    {CloudFrontForwardedProto, "CloudFront-Forwarded-Proto", ""},
    {CloudFrontIsDesktopViewer, "CloudFront-Is-Desktop-Viewer", ""},
    {CloudFrontIsMobileViewer, "CloudFront-Is-Mobile-Viewer", ""},
    {CloudFrontIsSmartTvViewer, "CloudFront-Is-SmartTV-Viewer", ""},
    {CloudFrontIsTabletViewer, "CloudFront-Is-Tablet-Viewer", ""},
    {CloudFrontViewerCountry, "CloudFront-Viewer-Country", ""},
    {Host, "Host", ""},
    {Origin, "Origin", ""},
    {Referer, "Referer", ""},
  )

  # Describes the request headers that a Lightsail distribution bases
  # caching on.
  #
  # For the headers that you specify, your distribution caches separate
  # versions of the specified content based on the header values in viewer
  # requests. For example, suppose viewer requests for `logo.jpg` contain a
  # custom `product` header that has a value of either `acme` or `apex`, and
  # you configure your distribution to cache your content based on values in
  # the `product` header. Your distribution forwards the `product` header to
  # the origin and caches the response from the origin once for each header
  # value.
  class HeaderObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The headers that you want your distribution to forward to your origin
    # and base caching on.
    #
    # You can configure your distribution to do one of the following:
    #
    # - **`all`** - Forward all headers to your origin.
    # - **`none`** - Forward only the default headers.
    # - **`allow-list`** - Forward only the headers you specify using the
    #   `headersAllowList` parameter.
    member option : (AWS::Lightsail::ForwardValues | ::String), "option", converter: AWS::Lightsail::Converters::ForwardValues

    # The specific headers to forward to your distribution's origin.
    member headers_allow_list : ::Array((AWS::Lightsail::HeaderEnum | ::String)), "headersAllowList", converter: ::JSON::ArrayConverter(AWS::Lightsail::Converters::HeaderEnum)

    define_shape_methods
  end

  # Describes the public SSH host keys or the RDP certificate.
  class HostKeyAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SSH host key algorithm or the RDP certificate format.
    #
    # For SSH host keys, the algorithm may be `ssh-rsa`,
    # `ecdsa-sha2-nistp256`, `ssh-ed25519`, etc. For RDP certificates, the
    # algorithm is always `x509-cert`.
    member algorithm : ::String, "algorithm"

    # The public SSH host key or the RDP certificate.
    member public_key : ::String, "publicKey"

    # The time that the SSH host key or RDP certificate was recorded by
    # Lightsail.
    member witnessed_at : ::Time, "witnessedAt", converter: AWS::JSON::EpochSecondsConverter

    # The SHA-1 fingerprint of the returned SSH host key or RDP certificate.
    #
    # - Example of an SHA-1 SSH fingerprint:
    #   `SHA1:1CHH6FaAaXjtFOsR/t83vf91SR0`
    # - Example of an SHA-1 RDP fingerprint:
    #   `af:34:51:fe:09:f0:e0:da:b8:4e:56:ca:60:c2:10:ff:38:06:db:45`
    member fingerprint_sha1 : ::String, "fingerprintSHA1"

    # The SHA-256 fingerprint of the returned SSH host key or RDP
    # certificate.
    #
    # - Example of an SHA-256 SSH fingerprint:
    #   `SHA256:KTsMnRBh1IhD17HpdfsbzeGA4jOijm5tyXsMjKVbB8o`
    # - Example of an SHA-256 RDP fingerprint:
    #   `03:9b:36:9f:4b:de:4e:61:70:fc:7c:c9:78:e7:d2:1a:1c:25:a8:0c:91:f6:7c:e4:d6:a0:85:c8:b4:53:99:68`
    member fingerprint_sha256 : ::String, "fingerprintSHA256"

    # The returned RDP certificate is valid after this point in time.
    #
    # This value is listed only for RDP certificates.
    member not_valid_before : ::Time, "notValidBefore", converter: AWS::JSON::EpochSecondsConverter

    # The returned RDP certificate is not valid after this point in time.
    #
    # This value is listed only for RDP certificates.
    member not_valid_after : ::Time, "notValidAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::HttpEndpoint, HttpEndpoint,
    {Disabled, "disabled", ""},
    {Enabled, "enabled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::HttpProtocolIpv6, HttpProtocolIpv6,
    {Disabled, "disabled", ""},
    {Enabled, "enabled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::HttpTokens, HttpTokens,
    {Optional, "optional", ""},
    {Required, "required", ""},
  )

  class ImportKeyPairRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the key pair for which you want to import the public key.
    member key_pair_name : ::String, "keyPairName", required: true

    # **Required.**
    # A base64-encoded public key of the `ssh-rsa` type.
    member public_key_base64 : ::String, "publicKeyBase64", required: true

    define_shape_methods
  end

  class ImportKeyPairResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  # Describes the origin resource of an Amazon Lightsail content delivery
  # network (CDN) distribution.
  #
  # An origin can be a Lightsail instance, bucket, container service, or
  # load balancer. A distribution pulls content from an origin, caches it,
  # and serves it to viewers via a worldwide network of edge servers.
  class InputOrigin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the origin resource.
    member name : ::String, "name"

    # The AWS Region name of the origin resource.
    member region_name : (AWS::Lightsail::RegionName | ::String), "regionName", converter: AWS::Lightsail::Converters::RegionName

    # The protocol that your Amazon Lightsail distribution uses when
    # establishing a connection with your origin to pull content.
    member protocol_policy : (AWS::Lightsail::OriginProtocolPolicyEnum | ::String), "protocolPolicy", converter: AWS::Lightsail::Converters::OriginProtocolPolicyEnum

    # The amount of time, in seconds, that the distribution waits for a
    # response after forwarding a request to the origin. The minimum timeout
    # is 1 second, the maximum is 60 seconds, and the default (if you don't
    # specify otherwise) is 30 seconds.
    member response_timeout : ::Int32, "responseTimeout"

    # The IP address type that the distribution uses when connecting to the
    # origin.
    #
    # The possible values are `ipv4` for IPv4 only, `ipv6` for IPv6 only,
    # and `dualstack` for IPv4 and IPv6.
    member ip_address_type : (AWS::Lightsail::OriginIpAddressTypeEnum | ::String), "ipAddressType", converter: AWS::Lightsail::Converters::OriginIpAddressTypeEnum

    define_shape_methods
  end

  # Describes an instance (a virtual private server).
  class Instance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name the user gave the instance (`Amazon_Linux_2023-1`).
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the instance
    # (`arn:aws:lightsail:us-east-2:123456789101:Instance/244ad76f-8aad-4741-809f-12345EXAMPLE`).
    member arn : ::String, "arn"

    # The support code. Include this code in your email to support when you
    # have questions about an instance or another resource in Lightsail.
    # This code enables our support team to look up your Lightsail
    # information more easily.
    member support_code : ::String, "supportCode"

    # The timestamp when the instance was created (`1479734909.17`) in Unix
    # time format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The region name and Availability Zone where the instance is located.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The type of resource (usually `Instance`).
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The tag keys and optional values for the resource. For more
    # information about tags in Lightsail, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # The blueprint ID (`amazon_linux_2023`).
    member blueprint_id : ::String, "blueprintId"

    # The friendly name of the blueprint (`Amazon Linux 2023`).
    member blueprint_name : ::String, "blueprintName"

    # The bundle for the instance (`micro_x_x`).
    member bundle_id : ::String, "bundleId"

    # An array of objects representing the add-ons enabled on the instance.
    member add_ons : ::Array(AWS::Lightsail::AddOn), "addOns"

    # A Boolean value indicating whether this instance has a static IP
    # assigned to it.
    member is_static_ip : ::Bool, "isStaticIp"

    # The private IP address of the instance.
    member private_ip_address : ::String, "privateIpAddress"

    # The public IP address of the instance.
    member public_ip_address : ::String, "publicIpAddress"

    # The IPv6 addresses of the instance.
    member ipv6_addresses : ::Array(::String), "ipv6Addresses"

    # The IP address type of the instance.
    #
    # The possible values are `ipv4` for IPv4 only, `ipv6` for IPv6 only,
    # and `dualstack` for IPv4 and IPv6.
    member ip_address_type : (AWS::Lightsail::IpAddressType | ::String), "ipAddressType", converter: AWS::Lightsail::Converters::IpAddressType

    # The size of the vCPU and the amount of RAM for the instance.
    member hardware : AWS::Lightsail::InstanceHardware, "hardware"

    # Information about the public ports and monthly data transfer rates for
    # the instance.
    member networking : AWS::Lightsail::InstanceNetworking, "networking"

    # The status code and the state (`running`) for the instance.
    member state : AWS::Lightsail::InstanceState, "state"

    # The user name for connecting to the instance (`ec2-user`).
    member username : ::String, "username"

    # The name of the SSH key being used to connect to the instance
    # (`LightsailDefaultKeyPair`).
    member ssh_key_name : ::String, "sshKeyName"

    # The metadata options for the Amazon Lightsail instance.
    member metadata_options : AWS::Lightsail::InstanceMetadataOptions, "metadataOptions"

    # Reports impaired functionality that stems from issues internal to the
    # instance, such as impaired reachability.
    #
    # This value is returned only when you set `includeHealthStatus` to
    # `true` in your request.
    member instance_status : AWS::Lightsail::InstanceHealthStatus, "instanceStatus"

    # Reports impaired functionality that stems from issues related to the
    # systems that support an instance, such as hardware failures and
    # network connectivity problems.
    #
    # This value is returned only when you set `includeHealthStatus` to
    # `true` in your request.
    member system_status : AWS::Lightsail::InstanceHealthStatus, "systemStatus"

    define_shape_methods
  end

  # The parameters for gaining temporary access to one of your Amazon
  # Lightsail instances.
  class InstanceAccessDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # For SSH access, the public key to use when accessing your instance For
    # OpenSSH clients (command line SSH), you should save this value to
    # `tempkey-cert.pub`.
    member cert_key : ::String, "certKey"

    # For SSH access, the date on which the temporary keys expire.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The public IP address of the Amazon Lightsail instance.
    member ip_address : ::String, "ipAddress"

    # The IPv6 address of the Amazon Lightsail instance.
    member ipv6_addresses : ::Array(::String), "ipv6Addresses"

    # For RDP access, the password for your Amazon Lightsail instance.
    # Password will be an empty string if the password for your new instance
    # is not ready yet. When you create an instance, it can take up to 15
    # minutes for the instance to be ready.
    #
    # **Note:**
    #
    # If you create an instance using any key pair other than the default
    # (`LightsailDefaultKeyPair`), `password` will always be an empty
    # string.
    #
    # If you change the Administrator password on the instance, Lightsail
    # will continue to return the original password value. When accessing
    # the instance using RDP, you need to manually enter the Administrator
    # password after changing it from the default.
    member password : ::String, "password"

    # For a Windows Server-based instance, an object with the data you can
    # use to retrieve your password. This is only needed if `password` is
    # empty and the instance is not new (and therefore the password is not
    # ready yet). When you create an instance, it can take up to 15 minutes
    # for the instance to be ready.
    member password_data : AWS::Lightsail::PasswordData, "passwordData"

    # For SSH access, the temporary private key. For OpenSSH clients
    # (command line SSH), you should save this value to `tempkey`).
    member private_key : ::String, "privateKey"

    # The protocol for these Amazon Lightsail instance access details.
    member protocol : (AWS::Lightsail::InstanceAccessProtocol | ::String), "protocol", converter: AWS::Lightsail::Converters::InstanceAccessProtocol

    # The name of this Amazon Lightsail instance.
    member instance_name : ::String, "instanceName"

    # The user name to use when logging in to the Amazon Lightsail instance.
    member username : ::String, "username"

    # Describes the public SSH host keys or the RDP certificate.
    member host_keys : ::Array(AWS::Lightsail::HostKeyAttributes), "hostKeys"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cert_key="
      @cert_key.inspect(io)
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ", ip_address="
      @ip_address.inspect(io)
      io << ", ipv6_addresses="
      @ipv6_addresses.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", password_data="
      io << "[REDACTED]"
      io << ", private_key="
      io << "[REDACTED]"
      io << ", protocol="
      @protocol.inspect(io)
      io << ", instance_name="
      @instance_name.inspect(io)
      io << ", username="
      @username.inspect(io)
      io << ", host_keys="
      @host_keys.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::InstanceAccessProtocol, InstanceAccessProtocol,
    {Ssh, "ssh", ""},
    {Rdp, "rdp", ""},
  )

  # Describes the attributes to update on a Lightsail instance when it
  # starts.
  class InstanceAttributeUpdates
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the bundle to update the instance to.
    #
    # Specify one of the following values for the bundle ID:
    #
    # - **`auto`** – Updates an instance that runs on a
    #   previous-generation bundle to the newer-generation equivalent of
    #   that bundle. For example, specify `auto` to update an instance that
    #   runs on `small_2_0` to `small_3_0`.
    # - **Newer-generation bundle ID** – Updates an instance that runs on
    #   a previous-generation bundle to the specified bundle. For example,
    #   specify `small_3_0` to update an instance that runs on `small_2_0`
    #   to `small_3_0`.
    # - **Original bundle ID** – Updates an instance to the
    #   previous-generation bundle that it ran on before an earlier update.
    #   For example, specify `small_2_0` to return an instance that runs on
    #   `small_3_0` to `small_2_0`.
    #
    # **Note:**
    #
    # The instance must be in the `stopped` state to update its bundle.
    #
    # There is no additional cost to update an instance to a
    # newer-generation bundle.
    member bundle_id : ::String, "bundleId"

    define_shape_methods
  end

  # Describes the Amazon Elastic Compute Cloud instance and related
  # resources to be created using the `create cloud formation stack`
  # operation.
  class InstanceEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the export snapshot record, which contains the exported
    # Lightsail instance snapshot that will be used as the source of the new
    # Amazon EC2 instance.
    #
    # Use the `get export snapshot records` operation to get a list of
    # export snapshot records that you can use to create a CloudFormation
    # stack.
    member source_name : ::String, "sourceName", required: true

    # **Required.**
    # The instance type (`t2.micro`) to use for the new Amazon EC2 instance.
    member instance_type : ::String, "instanceType", required: true

    # **Required.**
    # The port configuration to use for the new Amazon EC2 instance.
    #
    # The following configuration options are available:
    #
    # - `DEFAULT` - Use the default firewall settings from the Lightsail
    #   instance blueprint. If this is specified, then IPv4 and IPv6 will be
    #   configured for the new instance that is created in Amazon EC2.
    # - `INSTANCE` - Use the configured firewall settings from the source
    #   Lightsail instance. If this is specified, the new instance that is
    #   created in Amazon EC2 will be configured to match the configuration
    #   of the source Lightsail instance. For example, if the source
    #   instance is configured for dual-stack (IPv4 and IPv6), then IPv4 and
    #   IPv6 will be configured for the new instance that is created in
    #   Amazon EC2. If the source instance is configured for IPv4 only, then
    #   only IPv4 will be configured for the new instance that is created in
    #   Amazon EC2.
    # - `NONE` - Use the default Amazon EC2 security group. If this is
    #   specified, then only IPv4 will be configured for the new instance
    #   that is created in Amazon EC2.
    # - `CLOSED` - All ports closed. If this is specified, then only IPv4
    #   will be configured for the new instance that is created in Amazon
    #   EC2.
    #
    # **Note:**
    #
    # If you configured `lightsail-connect` as a `cidrListAliases` on your
    # instance, or if you chose to allow the Lightsail browser-based SSH or
    # RDP clients to connect to your instance, that configuration is not
    # carried over to your new Amazon EC2 instance.
    member port_info_source : (AWS::Lightsail::PortInfoSourceType | ::String), "portInfoSource", converter: AWS::Lightsail::Converters::PortInfoSourceType, required: true

    # **Required.**
    # The Availability Zone for the new Amazon EC2 instance.
    member availability_zone : ::String, "availabilityZone", required: true

    # A launch script you can create that configures a server with
    # additional user data. For example, you might want to run `apt-get -y
    # update`.
    #
    # **Note:**
    #
    # Depending on the machine image you choose, the command to get software
    # on your instance varies. Amazon Linux and CentOS use `yum`, Debian and
    # Ubuntu use `apt-get`, and FreeBSD uses `pkg`.
    member user_data : ::String, "userData"

    define_shape_methods
  end

  # Describes the hardware for the instance.
  class InstanceHardware
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of vCPUs the instance has.
    member cpu_count : ::Int32, "cpuCount"

    # The disks attached to the instance.
    member disks : ::Array(AWS::Lightsail::Disk), "disks"

    # The amount of RAM in GB on the instance (`1.0`).
    member ram_size_in_gb : ::Float32, "ramSizeInGb", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::InstanceHealthReason, InstanceHealthReason,
    {LbRegistrationInProgress, "Lb.RegistrationInProgress", ""},
    {LbInitialHealthChecking, "Lb.InitialHealthChecking", ""},
    {LbInternalError, "Lb.InternalError", ""},
    {InstanceResponseCodeMismatch, "Instance.ResponseCodeMismatch", ""},
    {InstanceTimeout, "Instance.Timeout", ""},
    {InstanceFailedHealthChecks, "Instance.FailedHealthChecks", ""},
    {InstanceNotRegistered, "Instance.NotRegistered", ""},
    {InstanceNotInUse, "Instance.NotInUse", ""},
    {InstanceDeregistrationInProgress, "Instance.DeregistrationInProgress", ""},
    {InstanceInvalidState, "Instance.InvalidState", ""},
    {InstanceIpUnusable, "Instance.IpUnusable", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::InstanceHealthState, InstanceHealthState,
    {Initial, "initial", ""},
    {Healthy, "healthy", ""},
    {Unhealthy, "unhealthy", ""},
    {Unused, "unused", ""},
    {Draining, "draining", ""},
    {Unavailable, "unavailable", ""},
  )

  # Describes the status of an Amazon Lightsail instance.
  class InstanceHealthStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status.
    #
    # The following values are possible:
    #
    # - `ok` - All checks are passing. The instance is reachable.
    # - `impaired` - One or more checks have failed.
    # - `initializing` - The instance was recently started, and the checks
    #   are in progress.
    # - `insufficient-data` - There isn't enough data yet to determine the
    #   result.
    # - `not-applicable` - The check doesn't apply because the instance
    #   isn't running.
    member status : (AWS::Lightsail::InstanceHealthStatusValue | ::String), "status", converter: AWS::Lightsail::Converters::InstanceHealthStatusValue

    # The system instance health or instance health.
    member details : ::Array(AWS::Lightsail::InstanceHealthStatusDetail), "details"

    define_shape_methods
  end

  # Describes the instance status.
  class InstanceHealthStatusDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of instance status. The only possible value is
    # `reachability`.
    member name : (AWS::Lightsail::InstanceHealthStatusDetailName | ::String), "name", converter: AWS::Lightsail::Converters::InstanceHealthStatusDetailName

    # The status.
    #
    # The following values are possible:
    #
    # - `passed` - The check passed.
    # - `failed` - The check failed.
    # - `initializing` - The check is in progress.
    # - `insufficient-data` - There isn't enough data yet to determine the
    #   result.
    member status : (AWS::Lightsail::InstanceHealthStatusDetailValue | ::String), "status", converter: AWS::Lightsail::Converters::InstanceHealthStatusDetailValue

    # The time when a status check failed. For an instance that was launched
    # and impaired, this is the time when the instance was launched.
    member impaired_since : ::Time, "impairedSince", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::InstanceHealthStatusDetailName, InstanceHealthStatusDetailName,
    {Reachability, "reachability", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::InstanceHealthStatusDetailValue, InstanceHealthStatusDetailValue,
    {Passed, "passed", ""},
    {Failed, "failed", ""},
    {InsufficientData, "insufficient-data", ""},
    {Initializing, "initializing", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::InstanceHealthStatusValue, InstanceHealthStatusValue,
    {Ok, "ok", ""},
    {Impaired, "impaired", ""},
    {Initializing, "initializing", ""},
    {InsufficientData, "insufficient-data", ""},
    {NotApplicable, "not-applicable", ""},
  )

  # Describes information about the health of the instance.
  class InstanceHealthSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Lightsail instance for which you are requesting health
    # check data.
    member instance_name : ::String, "instanceName"

    # Describes the overall instance health. Valid values are below.
    member instance_health : (AWS::Lightsail::InstanceHealthState | ::String), "instanceHealth", converter: AWS::Lightsail::Converters::InstanceHealthState

    # More information about the instance health. If the `instanceHealth` is
    # `healthy`, then an `instanceHealthReason` value is not provided.
    #
    # If **`instanceHealth`** is `initial`, the **`instanceHealthReason`**
    # value can be one of the following:
    #
    # - **`Lb.RegistrationInProgress`** - The target instance is in the
    #   process of being registered with the load balancer.
    # - **`Lb.InitialHealthChecking`** - The Lightsail load balancer is
    #   still sending the target instance the minimum number of health
    #   checks required to determine its health status.
    #
    # If **`instanceHealth`** is `unhealthy`, the **`instanceHealthReason`**
    # value can be one of the following:
    #
    # - **`Instance.ResponseCodeMismatch`** - The health checks did not
    #   return an expected HTTP code.
    # - **`Instance.Timeout`** - The health check requests timed out.
    # - **`Instance.FailedHealthChecks`** - The health checks failed because
    #   the connection to the target instance timed out, the target instance
    #   response was malformed, or the target instance failed the health
    #   check for an unknown reason.
    # - **`Lb.InternalError`** - The health checks failed due to an internal
    #   error.
    #
    # If **`instanceHealth`** is `unused`, the **`instanceHealthReason`**
    # value can be one of the following:
    #
    # - **`Instance.NotRegistered`** - The target instance is not registered
    #   with the target group.
    # - **`Instance.NotInUse`** - The target group is not used by any load
    #   balancer, or the target instance is in an Availability Zone that is
    #   not enabled for its load balancer.
    # - **`Instance.IpUnusable`** - The target IP address is reserved for
    #   use by a Lightsail load balancer.
    # - **`Instance.InvalidState`** - The target is in the stopped or
    #   terminated state.
    #
    # If **`instanceHealth`** is `draining`, the **`instanceHealthReason`**
    # value can be one of the following:
    #
    # - **`Instance.DeregistrationInProgress`** - The target instance is in
    #   the process of being deregistered and the deregistration delay
    #   period has not expired.
    member instance_health_reason : (AWS::Lightsail::InstanceHealthReason | ::String), "instanceHealthReason", converter: AWS::Lightsail::Converters::InstanceHealthReason

    define_shape_methods
  end

  # The metadata options for the instance.
  class InstanceMetadataOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the metadata option changes.
    #
    # The following states are possible:
    #
    # - `pending` - The metadata options are being updated. The instance is
    #   not yet ready to process metadata traffic with the new selection.
    # - `applied` - The metadata options have been successfully applied to
    #   the instance.
    member state : (AWS::Lightsail::InstanceMetadataState | ::String), "state", converter: AWS::Lightsail::Converters::InstanceMetadataState

    # The state of token usage for your instance metadata requests.
    #
    # If the state is `optional`, you can choose whether to retrieve
    # instance metadata with a signed token header on your request. If you
    # retrieve the IAM role credentials without a token, the version 1.0
    # role credentials are returned. If you retrieve the IAM role
    # credentials by using a valid signed token, the version 2.0 role
    # credentials are returned.
    #
    # If the state is `required`, you must send a signed token header with
    # all instance metadata retrieval requests. In this state, retrieving
    # the IAM role credential always returns the version 2.0 credentials.
    # The version 1.0 credentials are not available.
    #
    # **Important:**
    #
    # Not all instance blueprints in Lightsail support version 2.0
    # credentials. Use the `MetadataNoToken` instance metric to track the
    # number of calls to the instance metadata service that are using
    # version 1.0 credentials. For more information, see [Viewing instance
    # metrics in Amazon
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-viewing-instance-health-metrics)
    # in the *Amazon Lightsail Developer Guide*.
    member http_tokens : (AWS::Lightsail::HttpTokens | ::String), "httpTokens", converter: AWS::Lightsail::Converters::HttpTokens

    # Indicates whether the HTTP metadata endpoint on your instances is
    # enabled or disabled.
    #
    # If the value is `disabled`, you cannot access your instance metadata.
    member http_endpoint : (AWS::Lightsail::HttpEndpoint | ::String), "httpEndpoint", converter: AWS::Lightsail::Converters::HttpEndpoint

    # The desired HTTP PUT response hop limit for instance metadata
    # requests. A larger number means that the instance metadata requests
    # can travel farther.
    member http_put_response_hop_limit : ::Int32, "httpPutResponseHopLimit"

    # Indicates whether the IPv6 endpoint for the instance metadata service
    # is enabled or disabled.
    member http_protocol_ipv6 : (AWS::Lightsail::HttpProtocolIpv6 | ::String), "httpProtocolIpv6", converter: AWS::Lightsail::Converters::HttpProtocolIpv6

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::InstanceMetadataState, InstanceMetadataState,
    {Pending, "pending", ""},
    {Applied, "applied", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::InstanceMetricName, InstanceMetricName,
    {CpuUtilization, "CPUUtilization", ""},
    {NetworkIn, "NetworkIn", ""},
    {NetworkOut, "NetworkOut", ""},
    {StatusCheckFailed, "StatusCheckFailed", ""},
    {StatusCheckFailedInstance, "StatusCheckFailed_Instance", ""},
    {StatusCheckFailedSystem, "StatusCheckFailed_System", ""},
    {BurstCapacityTime, "BurstCapacityTime", ""},
    {BurstCapacityPercentage, "BurstCapacityPercentage", ""},
    {MetadataNoToken, "MetadataNoToken", ""},
    {DiskReadOps, "DiskReadOps", ""},
    {DiskWriteOps, "DiskWriteOps", ""},
    {DiskReadBytes, "DiskReadBytes", ""},
    {DiskWriteBytes, "DiskWriteBytes", ""},
    {DiskTotalReadTime, "DiskTotalReadTime", ""},
    {DiskTotalWriteTime, "DiskTotalWriteTime", ""},
    {DiskQueueLength, "DiskQueueLength", ""},
  )

  # Describes monthly data transfer rates and port information for an
  # instance.
  class InstanceNetworking
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The amount of data in GB allocated for monthly data transfers.
    member monthly_transfer : AWS::Lightsail::MonthlyTransfer, "monthlyTransfer"

    # An array of key-value pairs containing information about the ports on
    # the instance.
    member ports : ::Array(AWS::Lightsail::InstancePortInfo), "ports"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::InstancePlatform, InstancePlatform,
    {LinuxUnix, "LINUX_UNIX", ""},
    {Windows, "WINDOWS", ""},
  )

  # Describes information about ports for an Amazon Lightsail instance.
  class InstancePortInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The first port in a range of open ports on an instance.
    #
    # Allowed ports:
    #
    # - TCP and UDP - `0` to `65535`
    # - ICMP - The ICMP type for IPv4 addresses. For example, specify `8` as
    #   the `fromPort` (ICMP type), and `-1` as the `toPort` (ICMP code), to
    #   enable ICMP Ping. For more information, see [Control
    #   Messages](https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol#Control_messages)
    #   on *Wikipedia*.
    # - ICMPv6 - The ICMP type for IPv6 addresses. For example, specify
    #   `128` as the `fromPort` (ICMPv6 type), and `0` as `toPort` (ICMPv6
    #   code). For more information, see [Internet Control Message Protocol
    #   for
    #   IPv6](https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol_for_IPv6).
    member from_port : ::Int32, "fromPort", default: 0

    # The last port in a range of open ports on an instance.
    #
    # Allowed ports:
    #
    # - TCP and UDP - `0` to `65535`
    # - ICMP - The ICMP code for IPv4 addresses. For example, specify `8` as
    #   the `fromPort` (ICMP type), and `-1` as the `toPort` (ICMP code), to
    #   enable ICMP Ping. For more information, see [Control
    #   Messages](https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol#Control_messages)
    #   on *Wikipedia*.
    # - ICMPv6 - The ICMP code for IPv6 addresses. For example, specify
    #   `128` as the `fromPort` (ICMPv6 type), and `0` as `toPort` (ICMPv6
    #   code). For more information, see [Internet Control Message Protocol
    #   for
    #   IPv6](https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol_for_IPv6).
    member to_port : ::Int32, "toPort", default: 0

    # The IP protocol name.
    #
    # The name can be one of the following:
    #
    # - `tcp` - Transmission Control Protocol (TCP) provides reliable,
    #   ordered, and error-checked delivery of streamed data between
    #   applications running on hosts communicating by an IP network. If you
    #   have an application that doesn't require reliable data stream
    #   service, use UDP instead.
    # - `all` - All transport layer protocol types. For more general
    #   information, see [Transport
    #   layer](https://en.wikipedia.org/wiki/Transport_layer) on
    #   *Wikipedia*.
    # - `udp` - With User Datagram Protocol (UDP), computer applications can
    #   send messages (or datagrams) to other hosts on an Internet Protocol
    #   (IP) network. Prior communications are not required to set up
    #   transmission channels or data paths. Applications that don't require
    #   reliable data stream service can use UDP, which provides a
    #   connectionless datagram service that emphasizes reduced latency over
    #   reliability. If you do require reliable data stream service, use TCP
    #   instead.
    # - `icmp` - Internet Control Message Protocol (ICMP) is used to send
    #   error messages and operational information indicating success or
    #   failure when communicating with an instance. For example, an error
    #   is indicated when an instance could not be reached. When you specify
    #   `icmp` as the `protocol`, you must specify the ICMP type using the
    #   `fromPort` parameter, and ICMP code using the `toPort` parameter.
    # - `icmp6` - Internet Control Message Protocol (ICMP) for IPv6. When
    #   you specify `icmp6` as the `protocol`, you must specify the ICMP
    #   type using the `fromPort` parameter, and ICMP code using the
    #   `toPort` parameter.
    member protocol : (AWS::Lightsail::NetworkProtocol | ::String), "protocol", converter: AWS::Lightsail::Converters::NetworkProtocol

    # The location from which access is allowed. For example, `Anywhere
    # (0.0.0.0/0)`, or `Custom` if a specific IP address or range of IP
    # addresses is allowed.
    member access_from : ::String, "accessFrom"

    # The type of access (`Public` or `Private`).
    member access_type : (AWS::Lightsail::PortAccessType | ::String), "accessType", converter: AWS::Lightsail::Converters::PortAccessType

    # The common name of the port information.
    member common_name : ::String, "commonName"

    # The access direction (`inbound` or `outbound`).
    #
    # **Note:**
    #
    # Lightsail currently supports only `inbound` access direction.
    member access_direction : (AWS::Lightsail::AccessDirection | ::String), "accessDirection", converter: AWS::Lightsail::Converters::AccessDirection

    # The IPv4 address, or range of IPv4 addresses (in CIDR notation) that
    # are allowed to connect to an instance through the ports, and the
    # protocol.
    #
    # **Note:**
    #
    # The `ipv6Cidrs` parameter lists the IPv6 addresses that are allowed to
    # connect to an instance.
    #
    # For more information about CIDR block notation, see [Classless
    # Inter-Domain
    # Routing](https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing#CIDR_notation)
    # on *Wikipedia*.
    member cidrs : ::Array(::String), "cidrs"

    # The IPv6 address, or range of IPv6 addresses (in CIDR notation) that
    # are allowed to connect to an instance through the ports, and the
    # protocol. Only devices with an IPv6 address can connect to an instance
    # through IPv6; otherwise, IPv4 should be used.
    #
    # **Note:**
    #
    # The `cidrs` parameter lists the IPv4 addresses that are allowed to
    # connect to an instance.
    #
    # For more information about CIDR block notation, see [Classless
    # Inter-Domain
    # Routing](https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing#CIDR_notation)
    # on *Wikipedia*.
    member ipv6_cidrs : ::Array(::String), "ipv6Cidrs"

    # An alias that defines access for a preconfigured range of IP
    # addresses.
    #
    # The only alias currently supported is `lightsail-connect`, which
    # allows IP addresses of the browser-based RDP/SSH client in the
    # Lightsail console to connect to your instance.
    member cidr_list_aliases : ::Array(::String), "cidrListAliases"

    define_shape_methods
  end

  # Describes open ports on an instance, the IP addresses allowed to connect
  # to the instance through the ports, and the protocol.
  class InstancePortState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The first port in a range of open ports on an instance.
    #
    # Allowed ports:
    #
    # - TCP and UDP - `0` to `65535`
    # - ICMP - The ICMP type for IPv4 addresses. For example, specify `8` as
    #   the `fromPort` (ICMP type), and `-1` as the `toPort` (ICMP code), to
    #   enable ICMP Ping. For more information, see [Control
    #   Messages](https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol#Control_messages)
    #   on *Wikipedia*.
    # - ICMPv6 - The ICMP type for IPv6 addresses. For example, specify
    #   `128` as the `fromPort` (ICMPv6 type), and `0` as `toPort` (ICMPv6
    #   code). For more information, see [Internet Control Message Protocol
    #   for
    #   IPv6](https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol_for_IPv6).
    member from_port : ::Int32, "fromPort", default: 0

    # The last port in a range of open ports on an instance.
    #
    # Allowed ports:
    #
    # - TCP and UDP - `0` to `65535`
    # - ICMP - The ICMP code for IPv4 addresses. For example, specify `8` as
    #   the `fromPort` (ICMP type), and `-1` as the `toPort` (ICMP code), to
    #   enable ICMP Ping. For more information, see [Control
    #   Messages](https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol#Control_messages)
    #   on *Wikipedia*.
    # - ICMPv6 - The ICMP code for IPv6 addresses. For example, specify
    #   `128` as the `fromPort` (ICMPv6 type), and `0` as `toPort` (ICMPv6
    #   code). For more information, see [Internet Control Message Protocol
    #   for
    #   IPv6](https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol_for_IPv6).
    member to_port : ::Int32, "toPort", default: 0

    # The IP protocol name.
    #
    # The name can be one of the following:
    #
    # - `tcp` - Transmission Control Protocol (TCP) provides reliable,
    #   ordered, and error-checked delivery of streamed data between
    #   applications running on hosts communicating by an IP network. If you
    #   have an application that doesn't require reliable data stream
    #   service, use UDP instead.
    # - `all` - All transport layer protocol types. For more general
    #   information, see [Transport
    #   layer](https://en.wikipedia.org/wiki/Transport_layer) on
    #   *Wikipedia*.
    # - `udp` - With User Datagram Protocol (UDP), computer applications can
    #   send messages (or datagrams) to other hosts on an Internet Protocol
    #   (IP) network. Prior communications are not required to set up
    #   transmission channels or data paths. Applications that don't require
    #   reliable data stream service can use UDP, which provides a
    #   connectionless datagram service that emphasizes reduced latency over
    #   reliability. If you do require reliable data stream service, use TCP
    #   instead.
    # - `icmp` - Internet Control Message Protocol (ICMP) is used to send
    #   error messages and operational information indicating success or
    #   failure when communicating with an instance. For example, an error
    #   is indicated when an instance could not be reached. When you specify
    #   `icmp` as the `protocol`, you must specify the ICMP type using the
    #   `fromPort` parameter, and ICMP code using the `toPort` parameter.
    # - `icmp6` - Internet Control Message Protocol (ICMP) for IPv6. When
    #   you specify `icmp6` as the `protocol`, you must specify the ICMP
    #   type using the `fromPort` parameter, and ICMP code using the
    #   `toPort` parameter.
    member protocol : (AWS::Lightsail::NetworkProtocol | ::String), "protocol", converter: AWS::Lightsail::Converters::NetworkProtocol

    # Specifies whether the instance port is `open` or `closed`.
    #
    # **Note:**
    #
    # The port state for Lightsail instances is always `open`.
    member state : (AWS::Lightsail::PortState | ::String), "state", converter: AWS::Lightsail::Converters::PortState

    # The IPv4 address, or range of IPv4 addresses (in CIDR notation) that
    # are allowed to connect to an instance through the ports, and the
    # protocol.
    #
    # **Note:**
    #
    # The `ipv6Cidrs` parameter lists the IPv6 addresses that are allowed to
    # connect to an instance.
    #
    # For more information about CIDR block notation, see [Classless
    # Inter-Domain
    # Routing](https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing#CIDR_notation)
    # on *Wikipedia*.
    member cidrs : ::Array(::String), "cidrs"

    # The IPv6 address, or range of IPv6 addresses (in CIDR notation) that
    # are allowed to connect to an instance through the ports, and the
    # protocol. Only devices with an IPv6 address can connect to an instance
    # through IPv6; otherwise, IPv4 should be used.
    #
    # **Note:**
    #
    # The `cidrs` parameter lists the IPv4 addresses that are allowed to
    # connect to an instance.
    #
    # For more information about CIDR block notation, see [Classless
    # Inter-Domain
    # Routing](https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing#CIDR_notation)
    # on *Wikipedia*.
    member ipv6_cidrs : ::Array(::String), "ipv6Cidrs"

    # An alias that defines access for a preconfigured range of IP
    # addresses.
    #
    # The only alias currently supported is `lightsail-connect`, which
    # allows IP addresses of the browser-based RDP/SSH client in the
    # Lightsail console to connect to your instance.
    member cidr_list_aliases : ::Array(::String), "cidrListAliases"

    define_shape_methods
  end

  # Describes an instance snapshot.
  class InstanceSnapshot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the snapshot.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the snapshot
    # (`arn:aws:lightsail:us-east-2:123456789101:InstanceSnapshot/d23b5706-3322-4d83-81e5-12345EXAMPLE`).
    member arn : ::String, "arn"

    # The support code. Include this code in your email to support when you
    # have questions about an instance or another resource in Lightsail.
    # This code enables our support team to look up your Lightsail
    # information more easily.
    member support_code : ::String, "supportCode"

    # The timestamp when the snapshot was created (`1479907467.024`).
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The region name and Availability Zone where you created the snapshot.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The type of resource (usually `InstanceSnapshot`).
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The tag keys and optional values for the resource. For more
    # information about tags in Lightsail, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # The state the snapshot is in.
    member state : (AWS::Lightsail::InstanceSnapshotState | ::String), "state", converter: AWS::Lightsail::Converters::InstanceSnapshotState

    # The progress of the snapshot.
    #
    # **Note:**
    #
    # This is populated only for disk snapshots, and is `null` for instance
    # snapshots.
    member progress : ::String, "progress"

    # An array of disk objects containing information about all block
    # storage disks.
    member from_attached_disks : ::Array(AWS::Lightsail::Disk), "fromAttachedDisks"

    # The instance from which the snapshot was created.
    member from_instance_name : ::String, "fromInstanceName"

    # The Amazon Resource Name (ARN) of the instance from which the snapshot
    # was created
    # (`arn:aws:lightsail:us-east-2:123456789101:Instance/64b8404c-ccb1-430b-8daf-12345EXAMPLE`).
    member from_instance_arn : ::String, "fromInstanceArn"

    # The blueprint ID from which you created the snapshot
    # (`amazon_linux_2023`). A blueprint is a virtual private server (or
    # *instance*) image used to create instances quickly.
    member from_blueprint_id : ::String, "fromBlueprintId"

    # The bundle ID from which you created the snapshot (`micro_x_x`).
    member from_bundle_id : ::String, "fromBundleId"

    # A Boolean value indicating whether the snapshot was created from an
    # automatic snapshot.
    member is_from_auto_snapshot : ::Bool, "isFromAutoSnapshot"

    # The size in GB of the SSD.
    member size_in_gb : ::Int32, "sizeInGb"

    # The full size of the instance snapshot, in bytes. This is the sum of
    # the full snapshot sizes of the instance's system disk and any attached
    # disks included in the snapshot. Each full snapshot size includes the
    # data that the snapshot references from earlier snapshots of the same
    # disk.
    #
    # **Important:**
    #
    # This is **not** the incremental size of the snapshot. This is the full
    # snapshot size and represents the size of all the blocks that were
    # written to the source volume at the time the snapshot was created.
    #
    # This value is not returned while the snapshot is being created.
    member full_snapshot_size_in_bytes : ::Int64, "fullSnapshotSizeInBytes"

    define_shape_methods
  end

  # Describes an instance snapshot.
  class InstanceSnapshotInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The bundle ID from which the source instance was created
    # (`micro_x_x`).
    member from_bundle_id : ::String, "fromBundleId"

    # The blueprint ID from which the source instance (`amazon_linux_2023`).
    member from_blueprint_id : ::String, "fromBlueprintId"

    # A list of objects describing the disks that were attached to the
    # source instance.
    member from_disk_info : ::Array(AWS::Lightsail::DiskInfo), "fromDiskInfo"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::InstanceSnapshotState, InstanceSnapshotState,
    {Pending, "pending", ""},
    {Error, "error", ""},
    {Available, "available", ""},
  )

  # Describes the virtual private server (or *instance*) status.
  class InstanceState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status code for the instance.
    member code : ::Int32, "code"

    # The state of the instance (`running` or `pending`).
    member name : ::String, "name"

    define_shape_methods
  end

  struct InvalidInputExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "code"

    member docs : ::String, "docs"

    member message : ::String, "message"

    member tip : ::String, "tip"

    define_shape_methods
  end

  # Lightsail throws this exception when user input does not conform to the
  # validation rules of an input field.
  #
  # **Note:**
  #
  # Domain and distribution APIs are only available in the N. Virginia
  # (`us-east-1`) Amazon Web Services Region. Please set your Amazon Web
  # Services Region configuration to `us-east-1` to create, view, or edit
  # these resources.
  class InvalidInputException < ServiceError
    json_error InvalidInputExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::IpAddressType, IpAddressType,
    {Dualstack, "dualstack", ""},
    {Ipv4, "ipv4", ""},
    {Ipv6, "ipv6", ""},
  )

  class IsVpcPeeredRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class IsVpcPeeredResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns `true` if the Lightsail VPC is peered; otherwise, `false`.
    member is_peered : ::Bool, "isPeered"

    define_shape_methods
  end

  # Describes an SSH key pair.
  class KeyPair
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The friendly name of the SSH key pair.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the key pair
    # (`arn:aws:lightsail:us-east-2:123456789101:KeyPair/05859e3d-331d-48ba-9034-12345EXAMPLE`).
    member arn : ::String, "arn"

    # The support code. Include this code in your email to support when you
    # have questions about an instance or another resource in Lightsail.
    # This code enables our support team to look up your Lightsail
    # information more easily.
    member support_code : ::String, "supportCode"

    # The timestamp when the key pair was created (`1479816991.349`).
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The region name and Availability Zone where the key pair was created.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The resource type (usually `KeyPair`).
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The tag keys and optional values for the resource. For more
    # information about tags in Lightsail, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # The RSA fingerprint of the key pair.
    member fingerprint : ::String, "fingerprint"

    define_shape_methods
  end

  # Describes an Amazon Lightsail content delivery network (CDN)
  # distribution.
  class LightsailDistribution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the distribution.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the distribution.
    member arn : ::String, "arn"

    # The support code. Include this code in your email to support when you
    # have questions about your Lightsail distribution. This code enables
    # our support team to look up your Lightsail information more easily.
    member support_code : ::String, "supportCode"

    # The timestamp when the distribution was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # An object that describes the location of the distribution, such as the
    # Amazon Web Services Region and Availability Zone.
    #
    # **Note:**
    #
    # Lightsail distributions are global resources that can reference an
    # origin in any Amazon Web Services Region, and distribute its content
    # globally. However, all distributions are located in the `us-east-1`
    # Region.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The Lightsail resource type (`Distribution`).
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The alternate domain names of the distribution.
    member alternative_domain_names : ::Array(::String), "alternativeDomainNames"

    # The status of the distribution.
    member status : ::String, "status"

    # Indicates whether the distribution is enabled.
    member is_enabled : ::Bool, "isEnabled"

    # The domain name of the distribution.
    member domain_name : ::String, "domainName"

    # The ID of the bundle currently applied to the distribution.
    member bundle_id : ::String, "bundleId"

    # The name of the SSL/TLS certificate attached to the distribution, if
    # any.
    member certificate_name : ::String, "certificateName"

    # An object that describes the origin resource of the distribution, such
    # as a Lightsail instance, bucket, or load balancer.
    #
    # The distribution pulls, caches, and serves content from the origin.
    member origin : AWS::Lightsail::Origin, "origin"

    # The public DNS of the origin.
    member origin_public_dns : ::String, "originPublicDNS"

    # An object that describes the default cache behavior of the
    # distribution.
    member default_cache_behavior : AWS::Lightsail::CacheBehavior, "defaultCacheBehavior"

    # An object that describes the cache behavior settings of the
    # distribution.
    member cache_behavior_settings : AWS::Lightsail::CacheSettings, "cacheBehaviorSettings"

    # An array of objects that describe the per-path cache behavior of the
    # distribution.
    member cache_behaviors : ::Array(AWS::Lightsail::CacheBehaviorPerPath), "cacheBehaviors"

    # Indicates whether the bundle that is currently applied to your
    # distribution, specified using the `distributionName` parameter, can be
    # changed to another bundle.
    #
    # Use the `UpdateDistributionBundle` action to change your
    # distribution's bundle.
    member able_to_update_bundle : ::Bool, "ableToUpdateBundle"

    # The IP address type of the distribution.
    #
    # The possible values are `ipv4` for IPv4 only, and `dualstack` for IPv4
    # and IPv6.
    member ip_address_type : (AWS::Lightsail::IpAddressType | ::String), "ipAddressType", converter: AWS::Lightsail::Converters::IpAddressType

    # The tag keys and optional values for the resource. For more
    # information about tags in Lightsail, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # The minimum TLS protocol version that the distribution can use to
    # communicate with viewers.
    member viewer_minimum_tls_protocol_version : ::String, "viewerMinimumTlsProtocolVersion"

    # The object (for example, `index.html`) that the distribution returns
    # when a viewer requests the root URL of the distribution (`/`) instead
    # of a specific object.
    #
    # This value is returned only when you specify `distributionName` in
    # your `GetDistributions` request. It isn't included in the response
    # when you list all of your distributions.
    member default_root_object : ::String, "defaultRootObject"

    # An array of objects that describe the custom error responses
    # configured for the distribution.
    #
    # This value is returned only when you specify `distributionName` in
    # your `GetDistributions` request. It isn't included in the response
    # when you list all of your distributions.
    member custom_error_responses : ::Array(AWS::Lightsail::DistributionCustomErrorResponse), "customErrorResponses"

    # An object that describes the Web Application Firewall (WAF)
    # configuration of the distribution.
    member waf : AWS::Lightsail::WafConfig, "waf"

    # An object that describes the Lightsail subdomain that's associated
    # with the distribution, or is being associated with it.
    member subdomain : AWS::Lightsail::LightsailDistributionSubdomain, "subdomain"

    define_shape_methods
  end

  # Describes the Lightsail subdomain of a distribution. The distribution is
  # reachable at the subdomain's web address, which is the subdomain
  # followed by `amazonlightsail.com`.
  class LightsailDistributionSubdomain
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The subdomain (for example, `mysite`), not its web address.
    member name : ::String, "name", required: true

    # **Required.**
    # The state of the subdomain for the distribution.
    #
    # The following states are possible:
    #
    # - `Creating` – The subdomain is being created.
    # - `Attaching` – The subdomain is being associated with the
    #   distribution.
    # - `Attached` – The subdomain is associated with the distribution.
    # - `Error` – The subdomain couldn't be created or associated with the
    #   distribution. For more information, see the `errorCode` and
    #   `errorDetails` parameters.
    member state : (AWS::Lightsail::LightsailDistributionSubdomainStateEnum | ::String), "state", converter: AWS::Lightsail::Converters::LightsailDistributionSubdomainStateEnum, required: true

    # The error code that describes why the subdomain is in the `Error`
    # state.
    member error_code : ::String, "errorCode"

    # The details of the error that caused the subdomain to be in the
    # `Error` state.
    member error_details : ::String, "errorDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::LightsailDistributionSubdomainStateEnum, LightsailDistributionSubdomainStateEnum,
    {Creating, "Creating", ""},
    {Attaching, "Attaching", ""},
    {Attached, "Attached", ""},
    {Error, "Error", ""},
  )

  # Describes a load balancer.
  class LoadBalancer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the load balancer (`my-load-balancer`).
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the load balancer.
    member arn : ::String, "arn"

    # The support code. Include this code in your email to support when you
    # have questions about your Lightsail load balancer. This code enables
    # our support team to look up your Lightsail information more easily.
    member support_code : ::String, "supportCode"

    # The date when your load balancer was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The AWS Region where your load balancer was created (`us-east-2a`).
    # Lightsail automatically creates your load balancer across Availability
    # Zones.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The resource type (`LoadBalancer`.
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The tag keys and optional values for the resource. For more
    # information about tags in Lightsail, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # The DNS name of your Lightsail load balancer.
    member dns_name : ::String, "dnsName"

    # The status of your load balancer. Valid values are below.
    member state : (AWS::Lightsail::LoadBalancerState | ::String), "state", converter: AWS::Lightsail::Converters::LoadBalancerState

    # The protocol you have enabled for your load balancer. Valid values are
    # below.
    #
    # You can't just have `HTTP_HTTPS`, but you can have just `HTTP`.
    member protocol : (AWS::Lightsail::LoadBalancerProtocol | ::String), "protocol", converter: AWS::Lightsail::Converters::LoadBalancerProtocol

    # An array of public port settings for your load balancer. For HTTP, use
    # port 80. For HTTPS, use port 443.
    member public_ports : ::Array(::Int32), "publicPorts"

    # The path you specified to perform your health checks. If no path is
    # specified, the load balancer tries to make a request to the default
    # (root) page.
    member health_check_path : ::String, "healthCheckPath"

    # The port where the load balancer will direct traffic to your Lightsail
    # instances. For HTTP traffic, it's port 80. For HTTPS traffic, it's
    # port 443.
    member instance_port : ::Int32, "instancePort"

    # An array of InstanceHealthSummary objects describing the health of the
    # load balancer.
    member instance_health_summary : ::Array(AWS::Lightsail::InstanceHealthSummary), "instanceHealthSummary"

    # An array of LoadBalancerTlsCertificateSummary objects that provide
    # additional information about the SSL/TLS certificates. For example, if
    # `true`, the certificate is attached to the load balancer.
    member tls_certificate_summaries : ::Array(AWS::Lightsail::LoadBalancerTlsCertificateSummary), "tlsCertificateSummaries"

    # A string to string map of the configuration options for your load
    # balancer. Valid values are listed below.
    member configuration_options : ::Hash((AWS::Lightsail::LoadBalancerAttributeName | ::String), ::String), "configurationOptions", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Lightsail::LoadBalancerAttributeName, AWS::JSON::IdentityConverter(::String))

    # The IP address type of the load balancer.
    #
    # The possible values are `ipv4` for IPv4 only, `ipv6` for IPv6 only,
    # and `dualstack` for IPv4 and IPv6.
    member ip_address_type : (AWS::Lightsail::IpAddressType | ::String), "ipAddressType", converter: AWS::Lightsail::Converters::IpAddressType

    # A Boolean value that indicates whether HTTPS redirection is enabled
    # for the load balancer.
    member https_redirection_enabled : ::Bool, "httpsRedirectionEnabled"

    # The name of the TLS security policy for the load balancer.
    member tls_policy_name : ::String, "tlsPolicyName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::LoadBalancerAttributeName, LoadBalancerAttributeName,
    {HealthCheckPath, "HealthCheckPath", ""},
    {SessionStickinessEnabled, "SessionStickinessEnabled", ""},
    {SessionStickinessLbCookieDurationSeconds, "SessionStickiness_LB_CookieDurationSeconds", ""},
    {HttpsRedirectionEnabled, "HttpsRedirectionEnabled", ""},
    {TlsPolicyName, "TlsPolicyName", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::LoadBalancerMetricName, LoadBalancerMetricName,
    {ClientTlsNegotiationErrorCount, "ClientTLSNegotiationErrorCount", ""},
    {HealthyHostCount, "HealthyHostCount", ""},
    {UnhealthyHostCount, "UnhealthyHostCount", ""},
    {HttpCodeLb4XxCount, "HTTPCode_LB_4XX_Count", ""},
    {HttpCodeLb5XxCount, "HTTPCode_LB_5XX_Count", ""},
    {HttpCodeInstance2XxCount, "HTTPCode_Instance_2XX_Count", ""},
    {HttpCodeInstance3XxCount, "HTTPCode_Instance_3XX_Count", ""},
    {HttpCodeInstance4XxCount, "HTTPCode_Instance_4XX_Count", ""},
    {HttpCodeInstance5XxCount, "HTTPCode_Instance_5XX_Count", ""},
    {InstanceResponseTime, "InstanceResponseTime", ""},
    {RejectedConnectionCount, "RejectedConnectionCount", ""},
    {RequestCount, "RequestCount", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::LoadBalancerProtocol, LoadBalancerProtocol,
    {HttpHttps, "HTTP_HTTPS", ""},
    {Http, "HTTP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::LoadBalancerState, LoadBalancerState,
    {Active, "active", ""},
    {Provisioning, "provisioning", ""},
    {ActiveImpaired, "active_impaired", ""},
    {Failed, "failed", ""},
    {Unknown, "unknown", ""},
  )

  # Describes a load balancer SSL/TLS certificate.
  #
  # TLS is just an updated, more secure version of Secure Socket Layer
  # (SSL).
  class LoadBalancerTlsCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the SSL/TLS certificate (`my-certificate`).
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the SSL/TLS certificate.
    member arn : ::String, "arn"

    # The support code. Include this code in your email to support when you
    # have questions about your Lightsail load balancer or SSL/TLS
    # certificate. This code enables our support team to look up your
    # Lightsail information more easily.
    member support_code : ::String, "supportCode"

    # The time when you created your SSL/TLS certificate.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region and Availability Zone where you created
    # your certificate.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The resource type (`LoadBalancerTlsCertificate`).
    #
    # - **`Instance`** - A Lightsail instance (a virtual private server)
    # - **`StaticIp`** - A static IP address
    # - **`KeyPair`** - The key pair used to connect to a Lightsail instance
    # - **`InstanceSnapshot`** - A Lightsail instance snapshot
    # - **`Domain`** - A DNS zone
    # - **`PeeredVpc`** - A peered VPC
    # - **`LoadBalancer`** - A Lightsail load balancer
    # - **`LoadBalancerTlsCertificate`** - An SSL/TLS certificate associated
    #   with a Lightsail load balancer
    # - **`Disk`** - A Lightsail block storage disk
    # - **`DiskSnapshot`** - A block storage disk snapshot
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The tag keys and optional values for the resource. For more
    # information about tags in Lightsail, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # The load balancer name where your SSL/TLS certificate is attached.
    member load_balancer_name : ::String, "loadBalancerName"

    # When `true`, the SSL/TLS certificate is attached to the Lightsail load
    # balancer.
    member is_attached : ::Bool, "isAttached"

    # The validation status of the SSL/TLS certificate. Valid values are
    # below.
    member status : (AWS::Lightsail::LoadBalancerTlsCertificateStatus | ::String), "status", converter: AWS::Lightsail::Converters::LoadBalancerTlsCertificateStatus

    # The domain name for your SSL/TLS certificate.
    member domain_name : ::String, "domainName"

    # An array of LoadBalancerTlsCertificateDomainValidationRecord objects
    # describing the records.
    member domain_validation_records : ::Array(AWS::Lightsail::LoadBalancerTlsCertificateDomainValidationRecord), "domainValidationRecords"

    # The validation failure reason, if any, of the certificate.
    #
    # The following failure reasons are possible:
    #
    # - **`NO_AVAILABLE_CONTACTS`** - This failure applies to email
    #   validation, which is not available for Lightsail certificates.
    # - **`ADDITIONAL_VERIFICATION_REQUIRED`** - Lightsail requires
    #   additional information to process this certificate request. This can
    #   happen as a fraud-protection measure, such as when the domain ranks
    #   within the Alexa top 1000 websites. To provide the required
    #   information, use the [AWS Support
    #   Center](https://console.aws.amazon.com/support/home) to contact AWS
    #   Support. You cannot request a certificate for Amazon-owned domain
    #   names such as those ending in amazonaws.com, cloudfront.net, or
    #   elasticbeanstalk.com.
    # - **`DOMAIN_NOT_ALLOWED`** - One or more of the domain names in the
    #   certificate request was reported as an unsafe domain by
    #   [VirusTotal](https://www.virustotal.com/gui/home/url). To correct
    #   the problem, search for your domain name on the
    #   [VirusTotal](https://www.virustotal.com/gui/home/url) website. If
    #   your domain is reported as suspicious, see [Google Help for Hacked
    #   Websites](https://developers.google.com/web/fundamentals/security/hacked)
    #   to learn what you can do. If you believe that the result is a false
    #   positive, notify the organization that is reporting the domain.
    #   VirusTotal is an aggregate of several antivirus and URL scanners and
    #   cannot remove your domain from a block list itself. After you
    #   correct the problem and the VirusTotal registry has been updated,
    #   request a new certificate. If you see this error and your domain is
    #   not included in the VirusTotal list, visit the [AWS Support
    #   Center](https://console.aws.amazon.com/support/home) and create a
    #   case.
    # - **`INVALID_PUBLIC_DOMAIN`** - One or more of the domain names in the
    #   certificate request is not valid. Typically, this is because a
    #   domain name in the request is not a valid top-level domain. Try to
    #   request a certificate again, correcting any spelling errors or typos
    #   that were in the failed request, and ensure that all domain names in
    #   the request are for valid top-level domains. For example, you cannot
    #   request a certificate for `example.invalidpublicdomain` because
    #   `invalidpublicdomain` is not a valid top-level domain.
    # - **`OTHER`** - Typically, this failure occurs when there is a
    #   typographical error in one or more of the domain names in the
    #   certificate request. Try to request a certificate again, correcting
    #   any spelling errors or typos that were in the failed request.
    member failure_reason : (AWS::Lightsail::LoadBalancerTlsCertificateFailureReason | ::String), "failureReason", converter: AWS::Lightsail::Converters::LoadBalancerTlsCertificateFailureReason

    # The time when the SSL/TLS certificate was issued.
    member issued_at : ::Time, "issuedAt", converter: AWS::JSON::EpochSecondsConverter

    # The issuer of the certificate.
    member issuer : ::String, "issuer"

    # The algorithm used to generate the key pair (the public and private
    # key).
    member key_algorithm : ::String, "keyAlgorithm"

    # The timestamp when the SSL/TLS certificate expires.
    member not_after : ::Time, "notAfter", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the SSL/TLS certificate is first valid.
    member not_before : ::Time, "notBefore", converter: AWS::JSON::EpochSecondsConverter

    # An object that describes the status of the certificate renewal managed
    # by Lightsail.
    member renewal_summary : AWS::Lightsail::LoadBalancerTlsCertificateRenewalSummary, "renewalSummary"

    # The reason the certificate was revoked. This value is present only
    # when the certificate status is `REVOKED`.
    member revocation_reason : (AWS::Lightsail::LoadBalancerTlsCertificateRevocationReason | ::String), "revocationReason", converter: AWS::Lightsail::Converters::LoadBalancerTlsCertificateRevocationReason

    # The timestamp when the certificate was revoked. This value is present
    # only when the certificate status is `REVOKED`.
    member revoked_at : ::Time, "revokedAt", converter: AWS::JSON::EpochSecondsConverter

    # The serial number of the certificate.
    member serial : ::String, "serial"

    # The algorithm that was used to sign the certificate.
    member signature_algorithm : ::String, "signatureAlgorithm"

    # The name of the entity that is associated with the public key
    # contained in the certificate.
    member subject : ::String, "subject"

    # An array of strings that specify the alternate domains
    # (`example2.com`) and subdomains (`blog.example.com`) for the
    # certificate.
    member subject_alternative_names : ::Array(::String), "subjectAlternativeNames"

    define_shape_methods
  end

  # An object that describes the state of the canonical name (CNAME) records
  # that are automatically added by Lightsail to the DNS of the domain to
  # validate domain ownership.
  class LoadBalancerTlsCertificateDnsRecordCreationState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status code for the automated DNS record creation.
    #
    # Following are the possible values:
    #
    # - `SUCCEEDED` - The validation records were successfully added.
    # - `STARTED` - The automatic DNS record creation has started.
    # - `FAILED` - The validation record addition failed.
    member code : (AWS::Lightsail::LoadBalancerTlsCertificateDnsRecordCreationStateCode | ::String), "code", converter: AWS::Lightsail::Converters::LoadBalancerTlsCertificateDnsRecordCreationStateCode

    # The message that describes the reason for the status code.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::LoadBalancerTlsCertificateDnsRecordCreationStateCode, LoadBalancerTlsCertificateDnsRecordCreationStateCode,
    {Succeeded, "SUCCEEDED", ""},
    {Started, "STARTED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::LoadBalancerTlsCertificateDomainStatus, LoadBalancerTlsCertificateDomainStatus,
    {PendingValidation, "PENDING_VALIDATION", ""},
    {Failed, "FAILED", ""},
    {Success, "SUCCESS", ""},
  )

  # Contains information about the domain names on an SSL/TLS certificate
  # that you will use to validate domain ownership.
  class LoadBalancerTlsCertificateDomainValidationOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The fully qualified domain name in the certificate request.
    member domain_name : ::String, "domainName"

    # The status of the domain validation. Valid values are listed below.
    member validation_status : (AWS::Lightsail::LoadBalancerTlsCertificateDomainStatus | ::String), "validationStatus", converter: AWS::Lightsail::Converters::LoadBalancerTlsCertificateDomainStatus

    define_shape_methods
  end

  # Describes the validation record of each domain name in the SSL/TLS
  # certificate.
  class LoadBalancerTlsCertificateDomainValidationRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A fully qualified domain name in the certificate. For example,
    # `example.com`.
    member name : ::String, "name"

    # The type of validation record. For example, `CNAME` for domain
    # validation.
    member type_ : ::String, "type"

    # The value for that type.
    member value : ::String, "value"

    # The validation status. Valid values are listed below.
    member validation_status : (AWS::Lightsail::LoadBalancerTlsCertificateDomainStatus | ::String), "validationStatus", converter: AWS::Lightsail::Converters::LoadBalancerTlsCertificateDomainStatus

    # The domain name against which your SSL/TLS certificate was validated.
    member domain_name : ::String, "domainName"

    # An object that describes the state of the canonical name (CNAME)
    # records that are automatically added by Lightsail to the DNS of a
    # domain to validate domain ownership.
    member dns_record_creation_state : AWS::Lightsail::LoadBalancerTlsCertificateDnsRecordCreationState, "dnsRecordCreationState"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::LoadBalancerTlsCertificateFailureReason, LoadBalancerTlsCertificateFailureReason,
    {NoAvailableContacts, "NO_AVAILABLE_CONTACTS", ""},
    {AdditionalVerificationRequired, "ADDITIONAL_VERIFICATION_REQUIRED", ""},
    {DomainNotAllowed, "DOMAIN_NOT_ALLOWED", ""},
    {InvalidPublicDomain, "INVALID_PUBLIC_DOMAIN", ""},
    {Other, "OTHER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::LoadBalancerTlsCertificateRenewalStatus, LoadBalancerTlsCertificateRenewalStatus,
    {PendingAutoRenewal, "PENDING_AUTO_RENEWAL", ""},
    {PendingValidation, "PENDING_VALIDATION", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
  )

  # Contains information about the status of Lightsail's managed renewal for
  # the certificate.
  #
  # The renewal status of the certificate.
  #
  # The following renewal status are possible:
  #
  # - **`PendingAutoRenewal`** - Lightsail is attempting to automatically
  #   validate the domain names in the certificate. No further action is
  #   required.
  # - **`PendingValidation`** - Lightsail couldn't automatically validate
  #   one or more domain names in the certificate. You must take action to
  #   validate these domain names or the certificate won't be renewed. If
  #   you used DNS validation, check to make sure your certificate's domain
  #   validation records exist in your domain's DNS, and that your
  #   certificate remains in use.
  # - **`Success`** - All domain names in the certificate are validated, and
  #   Lightsail renewed the certificate. No further action is required.
  # - **`Failed`** - One or more domain names were not validated before the
  #   certificate expired, and Lightsail did not renew the certificate. You
  #   can request a new certificate using the `CreateCertificate` action.
  class LoadBalancerTlsCertificateRenewalSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The renewal status of the certificate.
    #
    # The following renewal status are possible:
    #
    # - **`PendingAutoRenewal`** - Lightsail is attempting to automatically
    #   validate the domain names of the certificate. No further action is
    #   required.
    # - **`PendingValidation`** - Lightsail couldn't automatically validate
    #   one or more domain names of the certificate. You must take action to
    #   validate these domain names or the certificate won't be renewed.
    #   Check to make sure your certificate's domain validation records
    #   exist in your domain's DNS, and that your certificate remains in
    #   use.
    # - **`Success`** - All domain names in the certificate are validated,
    #   and Lightsail renewed the certificate. No further action is
    #   required.
    # - **`Failed`** - One or more domain names were not validated before
    #   the certificate expired, and Lightsail did not renew the
    #   certificate. You can request a new certificate using the
    #   `CreateCertificate` action.
    member renewal_status : (AWS::Lightsail::LoadBalancerTlsCertificateRenewalStatus | ::String), "renewalStatus", converter: AWS::Lightsail::Converters::LoadBalancerTlsCertificateRenewalStatus

    # Contains information about the validation of each domain name in the
    # certificate, as it pertains to Lightsail's managed renewal. This is
    # different from the initial validation that occurs as a result of the
    # RequestCertificate request.
    member domain_validation_options : ::Array(AWS::Lightsail::LoadBalancerTlsCertificateDomainValidationOption), "domainValidationOptions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::LoadBalancerTlsCertificateRevocationReason, LoadBalancerTlsCertificateRevocationReason,
    {Unspecified, "UNSPECIFIED", ""},
    {KeyCompromise, "KEY_COMPROMISE", ""},
    {CaCompromise, "CA_COMPROMISE", ""},
    {AffiliationChanged, "AFFILIATION_CHANGED", ""},
    {Superceded, "SUPERCEDED", ""},
    {CessationOfOperation, "CESSATION_OF_OPERATION", ""},
    {CertificateHold, "CERTIFICATE_HOLD", ""},
    {RemoveFromCrl, "REMOVE_FROM_CRL", ""},
    {PrivilegeWithdrawn, "PRIVILEGE_WITHDRAWN", ""},
    {AaCompromise, "A_A_COMPROMISE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::LoadBalancerTlsCertificateStatus, LoadBalancerTlsCertificateStatus,
    {PendingValidation, "PENDING_VALIDATION", ""},
    {Issued, "ISSUED", ""},
    {Inactive, "INACTIVE", ""},
    {Expired, "EXPIRED", ""},
    {ValidationTimedOut, "VALIDATION_TIMED_OUT", ""},
    {Revoked, "REVOKED", ""},
    {Failed, "FAILED", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # Provides a summary of SSL/TLS certificate metadata.
  class LoadBalancerTlsCertificateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the SSL/TLS certificate.
    member name : ::String, "name"

    # When `true`, the SSL/TLS certificate is attached to the Lightsail load
    # balancer.
    member is_attached : ::Bool, "isAttached"

    define_shape_methods
  end

  # Describes the TLS security policies that are available for Lightsail
  # load balancers.
  #
  # For more information about load balancer TLS security policies, see
  # [Configuring TLS security policies on your Amazon Lightsail load
  # balancers](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-configure-load-balancer-tls-security-policy)
  # in the *Amazon Lightsail Developer Guide*.
  class LoadBalancerTlsPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the TLS security policy.
    member name : ::String, "name"

    # A Boolean value that indicates whether the TLS security policy is the
    # default.
    member is_default : ::Bool, "isDefault"

    # The description of the TLS security policy.
    member description : ::String, "description"

    # The protocols used in a given TLS security policy.
    member protocols : ::Array(::String), "protocols"

    # The ciphers used by the TLS security policy.
    #
    # The ciphers are listed in order of preference.
    member ciphers : ::Array(::String), "ciphers"

    define_shape_methods
  end

  # Describes a database log event.
  class LogEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp when the database log event was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The message of the database log event.
    member message : ::String, "message"

    define_shape_methods
  end

  # Describes the metric data point.
  class MetricDatapoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The average.
    member average : ::Float64, "average", converter: AWS::JSON::Float64Converter

    # The maximum.
    member maximum : ::Float64, "maximum", converter: AWS::JSON::Float64Converter

    # The minimum.
    member minimum : ::Float64, "minimum", converter: AWS::JSON::Float64Converter

    # The sample count.
    member sample_count : ::Float64, "sampleCount", converter: AWS::JSON::Float64Converter

    # The sum.
    member sum : ::Float64, "sum", converter: AWS::JSON::Float64Converter

    # The timestamp (`1479816991.349`).
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter

    # The unit.
    member unit : (AWS::Lightsail::MetricUnit | ::String), "unit", converter: AWS::Lightsail::Converters::MetricUnit

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::MetricName, MetricName,
    {CpuUtilization, "CPUUtilization", ""},
    {NetworkIn, "NetworkIn", ""},
    {NetworkOut, "NetworkOut", ""},
    {StatusCheckFailed, "StatusCheckFailed", ""},
    {StatusCheckFailedInstance, "StatusCheckFailed_Instance", ""},
    {StatusCheckFailedSystem, "StatusCheckFailed_System", ""},
    {ClientTlsNegotiationErrorCount, "ClientTLSNegotiationErrorCount", ""},
    {HealthyHostCount, "HealthyHostCount", ""},
    {UnhealthyHostCount, "UnhealthyHostCount", ""},
    {HttpCodeLb4XxCount, "HTTPCode_LB_4XX_Count", ""},
    {HttpCodeLb5XxCount, "HTTPCode_LB_5XX_Count", ""},
    {HttpCodeInstance2XxCount, "HTTPCode_Instance_2XX_Count", ""},
    {HttpCodeInstance3XxCount, "HTTPCode_Instance_3XX_Count", ""},
    {HttpCodeInstance4XxCount, "HTTPCode_Instance_4XX_Count", ""},
    {HttpCodeInstance5XxCount, "HTTPCode_Instance_5XX_Count", ""},
    {InstanceResponseTime, "InstanceResponseTime", ""},
    {RejectedConnectionCount, "RejectedConnectionCount", ""},
    {RequestCount, "RequestCount", ""},
    {DatabaseConnections, "DatabaseConnections", ""},
    {DiskQueueDepth, "DiskQueueDepth", ""},
    {FreeStorageSpace, "FreeStorageSpace", ""},
    {NetworkReceiveThroughput, "NetworkReceiveThroughput", ""},
    {NetworkTransmitThroughput, "NetworkTransmitThroughput", ""},
    {FreeableMemory, "FreeableMemory", ""},
    {SwapUsage, "SwapUsage", ""},
    {BurstCapacityTime, "BurstCapacityTime", ""},
    {BurstCapacityPercentage, "BurstCapacityPercentage", ""},
    {DiskReadOps, "DiskReadOps", ""},
    {DiskWriteOps, "DiskWriteOps", ""},
    {DiskReadBytes, "DiskReadBytes", ""},
    {DiskWriteBytes, "DiskWriteBytes", ""},
    {DiskTotalReadTime, "DiskTotalReadTime", ""},
    {DiskTotalWriteTime, "DiskTotalWriteTime", ""},
    {DiskQueueLength, "DiskQueueLength", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::MetricStatistic, MetricStatistic,
    {Minimum, "Minimum", ""},
    {Maximum, "Maximum", ""},
    {Sum, "Sum", ""},
    {Average, "Average", ""},
    {SampleCount, "SampleCount", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::MetricUnit, MetricUnit,
    {Seconds, "Seconds", ""},
    {Microseconds, "Microseconds", ""},
    {Milliseconds, "Milliseconds", ""},
    {Bytes, "Bytes", ""},
    {Kilobytes, "Kilobytes", ""},
    {Megabytes, "Megabytes", ""},
    {Gigabytes, "Gigabytes", ""},
    {Terabytes, "Terabytes", ""},
    {Bits, "Bits", ""},
    {Kilobits, "Kilobits", ""},
    {Megabits, "Megabits", ""},
    {Gigabits, "Gigabits", ""},
    {Terabits, "Terabits", ""},
    {Percent, "Percent", ""},
    {Count, "Count", ""},
    {BytesSecond, "Bytes/Second", ""},
    {KilobytesSecond, "Kilobytes/Second", ""},
    {MegabytesSecond, "Megabytes/Second", ""},
    {GigabytesSecond, "Gigabytes/Second", ""},
    {TerabytesSecond, "Terabytes/Second", ""},
    {BitsSecond, "Bits/Second", ""},
    {KilobitsSecond, "Kilobits/Second", ""},
    {MegabitsSecond, "Megabits/Second", ""},
    {GigabitsSecond, "Gigabits/Second", ""},
    {TerabitsSecond, "Terabits/Second", ""},
    {CountSecond, "Count/Second", ""},
    {None, "None", ""},
  )

  # Describes resource being monitored by an alarm.
  #
  # An alarm is a way to monitor your Amazon Lightsail resource metrics. For
  # more information, see [Alarms in Amazon
  # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-alarms).
  class MonitoredResourceInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the resource being monitored.
    member arn : ::String, "arn"

    # The name of the Lightsail resource being monitored.
    member name : ::String, "name"

    # The Lightsail resource type of the resource being monitored.
    #
    # Instances, load balancers, and relational databases are the only
    # Lightsail resources that can currently be monitored by alarms.
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    define_shape_methods
  end

  # Describes the monthly data transfer in and out of your virtual private
  # server (or *instance*).
  class MonthlyTransfer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The amount allocated per month (in GB).
    member gb_per_month_allocated : ::Int32, "gbPerMonthAllocated"

    define_shape_methods
  end

  # Describes the state of the name server records update made by Amazon
  # Lightsail to an Amazon Route 53 registered domain.
  #
  # For more information, see [DNS in Amazon
  # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/understanding-dns-in-amazon-lightsail)
  # in the *Amazon Lightsail Developer Guide*.
  class NameServersUpdateState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status code for the name servers update.
    #
    # Following are the possible values:
    #
    # - `SUCCEEDED` - The name server records were successfully updated.
    # - `PENDING` - The name server record update is in progress.
    # - `FAILED` - The name server record update failed.
    # - `STARTED` - The automatic name server record update started.
    member code : (AWS::Lightsail::NameServersUpdateStateCode | ::String), "code", converter: AWS::Lightsail::Converters::NameServersUpdateStateCode

    # The message that describes the reason for the status code.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::NameServersUpdateStateCode, NameServersUpdateStateCode,
    {Succeeded, "SUCCEEDED", ""},
    {Pending, "PENDING", ""},
    {Failed, "FAILED", ""},
    {Started, "STARTED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::NetworkProtocol, NetworkProtocol,
    {Tcp, "tcp", ""},
    {All, "all", ""},
    {Udp, "udp", ""},
    {Icmp, "icmp", ""},
    {Icmpv6, "icmpv6", ""},
  )

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "code"

    member docs : ::String, "docs"

    member message : ::String, "message"

    member tip : ::String, "tip"

    define_shape_methods
  end

  # Lightsail throws this exception when it cannot find a resource.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  class OpenInstancePublicPortsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object to describe the ports to open for the specified instance.
    member port_info : AWS::Lightsail::PortInfo, "portInfo", required: true

    # **Required.**
    # The name of the instance for which to open ports.
    member instance_name : ::String, "instanceName", required: true

    define_shape_methods
  end

  class OpenInstancePublicPortsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  # Describes the API operation.
  class Operation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the operation.
    member id : ::String, "id"

    # The resource name.
    member resource_name : ::String, "resourceName"

    # The resource type.
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The timestamp when the operation was initialized (`1479816991.349`).
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region and Availability Zone.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # A Boolean value indicating whether the operation is terminal.
    member is_terminal : ::Bool, "isTerminal"

    # Details about the operation (`Debian-1GB-Ohio-1`).
    member operation_details : ::String, "operationDetails"

    # The type of operation.
    member operation_type : (AWS::Lightsail::OperationType | ::String), "operationType", converter: AWS::Lightsail::Converters::OperationType

    # The status of the operation.
    member status : (AWS::Lightsail::OperationStatus | ::String), "status", converter: AWS::Lightsail::Converters::OperationStatus

    # The timestamp when the status was changed (`1479816991.349`).
    member status_changed_at : ::Time, "statusChangedAt", converter: AWS::JSON::EpochSecondsConverter

    # The error code.
    member error_code : ::String, "errorCode"

    # The error details.
    member error_details : ::String, "errorDetails"

    define_shape_methods
  end

  struct OperationFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "code"

    member docs : ::String, "docs"

    member message : ::String, "message"

    member tip : ::String, "tip"

    define_shape_methods
  end

  # Lightsail throws this exception when an operation fails to execute.
  class OperationFailureException < ServiceError
    json_error OperationFailureExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::OperationStatus, OperationStatus,
    {NotStarted, "NotStarted", ""},
    {Started, "Started", ""},
    {Failed, "Failed", ""},
    {Completed, "Completed", ""},
    {Succeeded, "Succeeded", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::OperationType, OperationType,
    {DeleteKnownHostKeys, "DeleteKnownHostKeys", ""},
    {DeleteInstance, "DeleteInstance", ""},
    {CreateInstance, "CreateInstance", ""},
    {StopInstance, "StopInstance", ""},
    {StartInstance, "StartInstance", ""},
    {RebootInstance, "RebootInstance", ""},
    {OpenInstancePublicPorts, "OpenInstancePublicPorts", ""},
    {PutInstancePublicPorts, "PutInstancePublicPorts", ""},
    {CloseInstancePublicPorts, "CloseInstancePublicPorts", ""},
    {AllocateStaticIp, "AllocateStaticIp", ""},
    {ReleaseStaticIp, "ReleaseStaticIp", ""},
    {AttachStaticIp, "AttachStaticIp", ""},
    {DetachStaticIp, "DetachStaticIp", ""},
    {UpdateDomainEntry, "UpdateDomainEntry", ""},
    {DeleteDomainEntry, "DeleteDomainEntry", ""},
    {CreateDomain, "CreateDomain", ""},
    {DeleteDomain, "DeleteDomain", ""},
    {CreateInstanceSnapshot, "CreateInstanceSnapshot", ""},
    {DeleteInstanceSnapshot, "DeleteInstanceSnapshot", ""},
    {CreateInstancesFromSnapshot, "CreateInstancesFromSnapshot", ""},
    {CreateLoadBalancer, "CreateLoadBalancer", ""},
    {DeleteLoadBalancer, "DeleteLoadBalancer", ""},
    {AttachInstancesToLoadBalancer, "AttachInstancesToLoadBalancer", ""},
    {DetachInstancesFromLoadBalancer, "DetachInstancesFromLoadBalancer", ""},
    {UpdateLoadBalancerAttribute, "UpdateLoadBalancerAttribute", ""},
    {CreateLoadBalancerTlsCertificate, "CreateLoadBalancerTlsCertificate", ""},
    {DeleteLoadBalancerTlsCertificate, "DeleteLoadBalancerTlsCertificate", ""},
    {AttachLoadBalancerTlsCertificate, "AttachLoadBalancerTlsCertificate", ""},
    {CreateDisk, "CreateDisk", ""},
    {DeleteDisk, "DeleteDisk", ""},
    {AttachDisk, "AttachDisk", ""},
    {DetachDisk, "DetachDisk", ""},
    {CreateDiskSnapshot, "CreateDiskSnapshot", ""},
    {DeleteDiskSnapshot, "DeleteDiskSnapshot", ""},
    {CreateDiskFromSnapshot, "CreateDiskFromSnapshot", ""},
    {CreateRelationalDatabase, "CreateRelationalDatabase", ""},
    {UpdateRelationalDatabase, "UpdateRelationalDatabase", ""},
    {DeleteRelationalDatabase, "DeleteRelationalDatabase", ""},
    {CreateRelationalDatabaseFromSnapshot, "CreateRelationalDatabaseFromSnapshot", ""},
    {CreateRelationalDatabaseSnapshot, "CreateRelationalDatabaseSnapshot", ""},
    {DeleteRelationalDatabaseSnapshot, "DeleteRelationalDatabaseSnapshot", ""},
    {UpdateRelationalDatabaseParameters, "UpdateRelationalDatabaseParameters", ""},
    {StartRelationalDatabase, "StartRelationalDatabase", ""},
    {RebootRelationalDatabase, "RebootRelationalDatabase", ""},
    {StopRelationalDatabase, "StopRelationalDatabase", ""},
    {EnableAddOn, "EnableAddOn", ""},
    {DisableAddOn, "DisableAddOn", ""},
    {PutAlarm, "PutAlarm", ""},
    {GetAlarms, "GetAlarms", ""},
    {DeleteAlarm, "DeleteAlarm", ""},
    {TestAlarm, "TestAlarm", ""},
    {CreateContactMethod, "CreateContactMethod", ""},
    {GetContactMethods, "GetContactMethods", ""},
    {SendContactMethodVerification, "SendContactMethodVerification", ""},
    {DeleteContactMethod, "DeleteContactMethod", ""},
    {CreateDistribution, "CreateDistribution", ""},
    {UpdateDistribution, "UpdateDistribution", ""},
    {DeleteDistribution, "DeleteDistribution", ""},
    {ResetDistributionCache, "ResetDistributionCache", ""},
    {AttachCertificateToDistribution, "AttachCertificateToDistribution", ""},
    {DetachCertificateFromDistribution, "DetachCertificateFromDistribution", ""},
    {UpdateDistributionBundle, "UpdateDistributionBundle", ""},
    {SetIpAddressType, "SetIpAddressType", ""},
    {CreateCertificate, "CreateCertificate", ""},
    {DeleteCertificate, "DeleteCertificate", ""},
    {CreateContainerService, "CreateContainerService", ""},
    {UpdateContainerService, "UpdateContainerService", ""},
    {DeleteContainerService, "DeleteContainerService", ""},
    {CreateContainerServiceDeployment, "CreateContainerServiceDeployment", ""},
    {CreateContainerServiceRegistryLogin, "CreateContainerServiceRegistryLogin", ""},
    {RegisterContainerImage, "RegisterContainerImage", ""},
    {DeleteContainerImage, "DeleteContainerImage", ""},
    {CreateBucket, "CreateBucket", ""},
    {DeleteBucket, "DeleteBucket", ""},
    {CreateBucketAccessKey, "CreateBucketAccessKey", ""},
    {DeleteBucketAccessKey, "DeleteBucketAccessKey", ""},
    {UpdateBucketBundle, "UpdateBucketBundle", ""},
    {UpdateBucket, "UpdateBucket", ""},
    {SetResourceAccessForBucket, "SetResourceAccessForBucket", ""},
    {UpdateInstanceMetadataOptions, "UpdateInstanceMetadataOptions", ""},
    {StartGuiSession, "StartGUISession", ""},
    {StopGuiSession, "StopGUISession", ""},
    {SetupInstanceHttps, "SetupInstanceHttps", ""},
    {GetProfile, "GetProfile", ""},
    {CreateSubdomain, "CreateSubdomain", ""},
    {UpdateSubdomainAssociation, "UpdateSubdomainAssociation", ""},
    {DeleteSubdomain, "DeleteSubdomain", ""},
  )

  # Describes the origin resource of an Amazon Lightsail content delivery
  # network (CDN) distribution.
  #
  # An origin can be a Lightsail instance, bucket, or load balancer. A
  # distribution pulls content from an origin, caches it, and serves it to
  # viewers via a worldwide network of edge servers.
  class Origin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the origin resource.
    member name : ::String, "name"

    # The resource type of the origin resource (*Instance*).
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The AWS Region name of the origin resource.
    member region_name : (AWS::Lightsail::RegionName | ::String), "regionName", converter: AWS::Lightsail::Converters::RegionName

    # The protocol that your Amazon Lightsail distribution uses when
    # establishing a connection with your origin to pull content.
    member protocol_policy : (AWS::Lightsail::OriginProtocolPolicyEnum | ::String), "protocolPolicy", converter: AWS::Lightsail::Converters::OriginProtocolPolicyEnum

    # The amount of time, in seconds, that the distribution waits for a
    # response after forwarding a request to the origin. The minimum timeout
    # is 1 second, the maximum is 60 seconds, and the default (if you don't
    # specify otherwise) is 30 seconds.
    member response_timeout : ::Int32, "responseTimeout"

    # The IP address type that the distribution uses when connecting to the
    # origin.
    #
    # The possible values are `ipv4` for IPv4 only, `ipv6` for IPv6 only,
    # and `dualstack` for IPv4 and IPv6.
    member ip_address_type : (AWS::Lightsail::OriginIpAddressTypeEnum | ::String), "ipAddressType", converter: AWS::Lightsail::Converters::OriginIpAddressTypeEnum

    # Specifies whether private origin access is enabled for the
    # distribution's origin. With private origin access, the distribution
    # can serve objects that aren't publicly accessible from a Lightsail
    # bucket.
    #
    # This applies when you set the bucket's `getObject` access rule to
    # `private`. It also applies when you set `getObject` to `public` but
    # set individual objects to private.
    member is_private_origin_access_enabled : ::Bool, "isPrivateOriginAccessEnabled"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::OriginIpAddressTypeEnum, OriginIpAddressTypeEnum,
    {Ipv4, "ipv4", ""},
    {Ipv6, "ipv6", ""},
    {Dualstack, "dualstack", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::OriginProtocolPolicyEnum, OriginProtocolPolicyEnum,
    {HttpOnly, "http-only", ""},
    {HttpsOnly, "https-only", ""},
  )

  # An object that contains information about the Lightsail partner program
  # membership of an Amazon Lightsail account.
  class PartnerInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamp when the account was enrolled in the Lightsail partner
    # program.
    member enrolled_at : ::Time, "enrolledAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the partner membership.
    #
    # The following statuses are possible:
    #
    # - `Active` – The membership is active, and the benefits of the
    #   current tier are available to the account.
    # - `Suspended` – The membership is suspended, and the benefits of the
    #   tier are not available to the account.
    member status : (AWS::Lightsail::PartnerStatus | ::String), "status", converter: AWS::Lightsail::Converters::PartnerStatus, required: true

    # The tier of the partner membership.
    member tier_name : (AWS::Lightsail::TierName | ::String), "tierName", converter: AWS::Lightsail::Converters::TierName

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::PartnerStatus, PartnerStatus,
    {Active, "Active", ""},
    {Suspended, "Suspended", ""},
  )

  # The password data for the Windows Server-based instance, including the
  # ciphertext and the key pair name.
  class PasswordData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The encrypted password. Ciphertext will be an empty string if access
    # to your new instance is not ready yet. When you create an instance, it
    # can take up to 15 minutes for the instance to be ready.
    #
    # **Note:**
    #
    # If you use the default key pair (`LightsailDefaultKeyPair`), the
    # decrypted password will be available in the password field.
    #
    # If you are using a custom key pair, you need to use your own means of
    # decryption.
    #
    # If you change the Administrator password on the instance, Lightsail
    # will continue to return the original ciphertext value. When accessing
    # the instance using RDP, you need to manually enter the Administrator
    # password after changing it from the default.
    member ciphertext : ::String, "ciphertext"

    # The name of the key pair that you used when creating your instance. If
    # no key pair name was specified when creating the instance, Lightsail
    # uses the default key pair (`LightsailDefaultKeyPair`).
    #
    # If you are using a custom key pair, you need to use your own means of
    # decrypting your password using the `ciphertext`. Lightsail creates the
    # ciphertext by encrypting your password with the public key part of
    # this key pair.
    member key_pair_name : ::String, "keyPairName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ciphertext="
      io << "[REDACTED]"
      io << ", key_pair_name="
      @key_pair_name.inspect(io)
      io << ">"
    end
  end

  class PeerVpcRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PeerVpcResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  # Describes a pending database maintenance action.
  class PendingMaintenanceAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of pending database maintenance action.
    member action : ::String, "action"

    # Additional detail about the pending database maintenance action.
    member description : ::String, "description"

    # The effective date of the pending database maintenance action.
    member current_apply_date : ::Time, "currentApplyDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes a pending database value modification.
  class PendingModifiedRelationalDatabaseValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The password for the master user of the database.
    member master_user_password : ::String, "masterUserPassword"

    # The database engine version.
    member engine_version : ::String, "engineVersion"

    # A Boolean value indicating whether automated backup retention is
    # enabled.
    member backup_retention_enabled : ::Bool, "backupRetentionEnabled"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " master_user_password="
      io << "[REDACTED]"
      io << ", engine_version="
      @engine_version.inspect(io)
      io << ", backup_retention_enabled="
      @backup_retention_enabled.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::PortAccessType, PortAccessType,
    {Public, "Public", ""},
    {Private, "Private", ""},
  )

  # Describes ports to open on an instance, the IP addresses allowed to
  # connect to the instance through the ports, and the protocol.
  class PortInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The first port in a range of open ports on an instance.
    #
    # Allowed ports:
    #
    # - TCP and UDP - `0` to `65535`
    # - ICMP - The ICMP type for IPv4 addresses. For example, specify `8` as
    #   the `fromPort` (ICMP type), and `-1` as the `toPort` (ICMP code), to
    #   enable ICMP Ping. For more information, see [Control
    #   Messages](https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol#Control_messages)
    #   on *Wikipedia*.
    # - ICMPv6 - The ICMP type for IPv6 addresses. For example, specify
    #   `128` as the `fromPort` (ICMPv6 type), and `0` as `toPort` (ICMPv6
    #   code). For more information, see [Internet Control Message Protocol
    #   for
    #   IPv6](https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol_for_IPv6).
    member from_port : ::Int32, "fromPort", default: 0

    # The last port in a range of open ports on an instance.
    #
    # Allowed ports:
    #
    # - TCP and UDP - `0` to `65535`
    # - ICMP - The ICMP code for IPv4 addresses. For example, specify `8` as
    #   the `fromPort` (ICMP type), and `-1` as the `toPort` (ICMP code), to
    #   enable ICMP Ping. For more information, see [Control
    #   Messages](https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol#Control_messages)
    #   on *Wikipedia*.
    # - ICMPv6 - The ICMP code for IPv6 addresses. For example, specify
    #   `128` as the `fromPort` (ICMPv6 type), and `0` as `toPort` (ICMPv6
    #   code). For more information, see [Internet Control Message Protocol
    #   for
    #   IPv6](https://en.wikipedia.org/wiki/Internet_Control_Message_Protocol_for_IPv6).
    member to_port : ::Int32, "toPort", default: 0

    # The IP protocol name.
    #
    # The name can be one of the following:
    #
    # - `tcp` - Transmission Control Protocol (TCP) provides reliable,
    #   ordered, and error-checked delivery of streamed data between
    #   applications running on hosts communicating by an IP network. If you
    #   have an application that doesn't require reliable data stream
    #   service, use UDP instead.
    # - `all` - All transport layer protocol types. For more general
    #   information, see [Transport
    #   layer](https://en.wikipedia.org/wiki/Transport_layer) on
    #   *Wikipedia*.
    # - `udp` - With User Datagram Protocol (UDP), computer applications can
    #   send messages (or datagrams) to other hosts on an Internet Protocol
    #   (IP) network. Prior communications are not required to set up
    #   transmission channels or data paths. Applications that don't require
    #   reliable data stream service can use UDP, which provides a
    #   connectionless datagram service that emphasizes reduced latency over
    #   reliability. If you do require reliable data stream service, use TCP
    #   instead.
    # - `icmp` - Internet Control Message Protocol (ICMP) is used to send
    #   error messages and operational information indicating success or
    #   failure when communicating with an instance. For example, an error
    #   is indicated when an instance could not be reached. When you specify
    #   `icmp` as the `protocol`, you must specify the ICMP type using the
    #   `fromPort` parameter, and ICMP code using the `toPort` parameter.
    # - `icmp6` - Internet Control Message Protocol (ICMP) for IPv6. When
    #   you specify `icmp6` as the `protocol`, you must specify the ICMP
    #   type using the `fromPort` parameter, and ICMP code using the
    #   `toPort` parameter.
    member protocol : (AWS::Lightsail::NetworkProtocol | ::String), "protocol", converter: AWS::Lightsail::Converters::NetworkProtocol

    # The IPv4 address, or range of IPv4 addresses (in CIDR notation) that
    # are allowed to connect to an instance through the ports, and the
    # protocol.
    #
    # **Note:**
    #
    # The `ipv6Cidrs` parameter lists the IPv6 addresses that are allowed to
    # connect to an instance.
    #
    # Examples:
    #
    # - To allow the IP address `192.0.2.44`, specify `192.0.2.44` or
    #   `192.0.2.44/32`.
    # - To allow the IP addresses `192.0.2.0` to `192.0.2.255`, specify
    #   `192.0.2.0/24`.
    #
    # For more information about CIDR block notation, see [Classless
    # Inter-Domain
    # Routing](https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing#CIDR_notation)
    # on *Wikipedia*.
    member cidrs : ::Array(::String), "cidrs"

    # The IPv6 address, or range of IPv6 addresses (in CIDR notation) that
    # are allowed to connect to an instance through the ports, and the
    # protocol. Only devices with an IPv6 address can connect to an instance
    # through IPv6; otherwise, IPv4 should be used.
    #
    # **Note:**
    #
    # The `cidrs` parameter lists the IPv4 addresses that are allowed to
    # connect to an instance.
    #
    # For more information about CIDR block notation, see [Classless
    # Inter-Domain
    # Routing](https://en.wikipedia.org/wiki/Classless_Inter-Domain_Routing#CIDR_notation)
    # on *Wikipedia*.
    member ipv6_cidrs : ::Array(::String), "ipv6Cidrs"

    # An alias that defines access for a preconfigured range of IP
    # addresses.
    #
    # The only alias currently supported is `lightsail-connect`, which
    # allows IP addresses of the browser-based RDP/SSH client in the
    # Lightsail console to connect to your instance.
    member cidr_list_aliases : ::Array(::String), "cidrListAliases"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::PortInfoSourceType, PortInfoSourceType,
    {Default, "DEFAULT", ""},
    {Instance, "INSTANCE", ""},
    {None, "NONE", ""},
    {Closed, "CLOSED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::PortState, PortState,
    {Open, "open", ""},
    {Closed, "closed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::PricingUnit, PricingUnit,
    {Gb, "GB", ""},
    {Hrs, "Hrs", ""},
    {GbMo, "GB-Mo", ""},
    {Bundles, "Bundles", ""},
    {Queries, "Queries", ""},
  )

  # Describes the configuration for an Amazon Lightsail container service to
  # access private container image repositories, such as Amazon Elastic
  # Container Registry (Amazon ECR) private repositories.
  #
  # For more information, see [Configuring access to an Amazon ECR private
  # repository for an Amazon Lightsail container
  # service](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-container-service-ecr-private-repo-access)
  # in the *Amazon Lightsail Developer Guide*.
  class PrivateRegistryAccess
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the activation status of the role that you
    # can use to grant a Lightsail container service access to Amazon ECR
    # private repositories. If the role is activated, the Amazon Resource
    # Name (ARN) of the role is also listed.
    member ecr_image_puller_role : AWS::Lightsail::ContainerServiceECRImagePullerRole, "ecrImagePullerRole"

    define_shape_methods
  end

  # Describes a request to configure an Amazon Lightsail container service
  # to access private container image repositories, such as Amazon Elastic
  # Container Registry (Amazon ECR) private repositories.
  #
  # For more information, see [Configuring access to an Amazon ECR private
  # repository for an Amazon Lightsail container
  # service](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-container-service-ecr-private-repo-access)
  # in the *Amazon Lightsail Developer Guide*.
  class PrivateRegistryAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object to describe a request to activate or deactivate the role
    # that you can use to grant an Amazon Lightsail container service access
    # to Amazon Elastic Container Registry (Amazon ECR) private
    # repositories.
    member ecr_image_puller_role : AWS::Lightsail::ContainerServiceECRImagePullerRoleRequest, "ecrImagePullerRole"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::ProfileType, ProfileType,
    {Lightsailor, "Lightsailor", ""},
    {LightsailPartner, "LightsailPartner", ""},
  )

  class PutAlarmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the alarm. Specify the name of an existing alarm to
    # update, and overwrite the previous configuration of the alarm.
    member alarm_name : ::String, "alarmName", required: true

    # **Required.**
    # The name of the metric to associate with the alarm.
    #
    # You can configure up to two alarms per metric.
    #
    # The following metrics are available for each resource type:
    #
    # - **Instances**: `BurstCapacityPercentage`, `BurstCapacityTime`,
    #   `CPUUtilization`, `NetworkIn`, `NetworkOut`, `StatusCheckFailed`,
    #   `StatusCheckFailed_Instance`, `StatusCheckFailed_System`,
    #   `DiskReadOps`, `DiskWriteOps`, `DiskReadBytes`, `DiskWriteBytes`,
    #   `DiskTotalReadTime`, `DiskTotalWriteTime`, and `DiskQueueLength`.
    # - **Load balancers**: `ClientTLSNegotiationErrorCount`,
    #   `HealthyHostCount`, `UnhealthyHostCount`, `HTTPCode_LB_4XX_Count`,
    #   `HTTPCode_LB_5XX_Count`, `HTTPCode_Instance_2XX_Count`,
    #   `HTTPCode_Instance_3XX_Count`, `HTTPCode_Instance_4XX_Count`,
    #   `HTTPCode_Instance_5XX_Count`, `InstanceResponseTime`,
    #   `RejectedConnectionCount`, and `RequestCount`.
    # - **Relational databases**: `CPUUtilization`, `DatabaseConnections`,
    #   `DiskQueueDepth`, `FreeStorageSpace`, `NetworkReceiveThroughput`,
    #   and `NetworkTransmitThroughput`.
    #
    # For more information about these metrics, see [Metrics available in
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-resource-health-metrics#available-metrics).
    member metric_name : (AWS::Lightsail::MetricName | ::String), "metricName", converter: AWS::Lightsail::Converters::MetricName, required: true

    # **Required.**
    # The name of the Lightsail resource that will be monitored.
    #
    # Instances, load balancers, and relational databases are the only
    # Lightsail resources that can currently be monitored by alarms.
    member monitored_resource_name : ::String, "monitoredResourceName", required: true

    # **Required.**
    # The arithmetic operation to use when comparing the specified statistic
    # to the threshold. The specified statistic value is used as the first
    # operand.
    member comparison_operator : (AWS::Lightsail::ComparisonOperator | ::String), "comparisonOperator", converter: AWS::Lightsail::Converters::ComparisonOperator, required: true

    # **Required.**
    # The value against which the specified statistic is compared.
    member threshold : ::Float64, "threshold", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The number of most recent periods over which data is compared to the
    # specified threshold. If you are setting an "M out of N" alarm, this
    # value (`evaluationPeriods`) is the N.
    #
    # If you are setting an alarm that requires that a number of consecutive
    # data points be breaching to trigger the alarm, this value specifies
    # the rolling period of time in which data points are evaluated.
    #
    # Each evaluation period is five minutes long. For example, specify an
    # evaluation period of 24 to evaluate a metric over a rolling period of
    # two hours.
    #
    # You can specify a minimum valuation period of 1 (5 minutes), and a
    # maximum evaluation period of 288 (24 hours).
    member evaluation_periods : ::Int32, "evaluationPeriods", required: true

    # The number of data points that must be not within the specified
    # threshold to trigger the alarm. If you are setting an "M out of N"
    # alarm, this value (`datapointsToAlarm`) is the M.
    member datapoints_to_alarm : ::Int32, "datapointsToAlarm"

    # Sets how this alarm will handle missing data points.
    #
    # An alarm can treat missing data in the following ways:
    #
    # - `breaching` - Assume the missing data is not within the threshold.
    #   Missing data counts towards the number of times the metric is not
    #   within the threshold.
    # - `notBreaching` - Assume the missing data is within the threshold.
    #   Missing data does not count towards the number of times the metric
    #   is not within the threshold.
    # - `ignore` - Ignore the missing data. Maintains the current alarm
    #   state.
    # - `missing` - Missing data is treated as missing.
    #
    # If `treatMissingData` is not specified, the default behavior of
    # `missing` is used.
    member treat_missing_data : (AWS::Lightsail::TreatMissingData | ::String), "treatMissingData", converter: AWS::Lightsail::Converters::TreatMissingData

    # The contact protocols to use for the alarm, such as `Email`, `SMS`
    # (text messaging), or both.
    #
    # A notification is sent via the specified contact protocol if
    # notifications are enabled for the alarm, and when the alarm is
    # triggered.
    #
    # A notification is not sent if a contact protocol is not specified, if
    # the specified contact protocol is not configured in the Amazon Web
    # Services Region, or if notifications are not enabled for the alarm
    # using the `notificationEnabled` paramater.
    #
    # Use the `CreateContactMethod` action to configure a contact protocol
    # in an Amazon Web Services Region.
    member contact_protocols : ::Array((AWS::Lightsail::ContactProtocol | ::String)), "contactProtocols", converter: ::JSON::ArrayConverter(AWS::Lightsail::Converters::ContactProtocol)

    # The alarm states that trigger a notification.
    #
    # An alarm has the following possible states:
    #
    # - `ALARM` - The metric is outside of the defined threshold.
    # - `INSUFFICIENT_DATA` - The alarm has just started, the metric is not
    #   available, or not enough data is available for the metric to
    #   determine the alarm state.
    # - `OK` - The metric is within the defined threshold.
    #
    # When you specify a notification trigger, the `ALARM` state must be
    # specified. The `INSUFFICIENT_DATA` and `OK` states can be specified in
    # addition to the `ALARM` state.
    #
    # - If you specify `OK` as an alarm trigger, a notification is sent when
    #   the alarm switches from an `ALARM` or `INSUFFICIENT_DATA` alarm
    #   state to an `OK` state. This can be thought of as an *all clear*
    #   alarm notification.
    # - If you specify `INSUFFICIENT_DATA` as the alarm trigger, a
    #   notification is sent when the alarm switches from an `OK` or `ALARM`
    #   alarm state to an `INSUFFICIENT_DATA` state.
    #
    # The notification trigger defaults to `ALARM` if you don't specify this
    # parameter.
    member notification_triggers : ::Array((AWS::Lightsail::AlarmState | ::String)), "notificationTriggers", converter: ::JSON::ArrayConverter(AWS::Lightsail::Converters::AlarmState)

    # Indicates whether the alarm is enabled.
    #
    # Notifications are enabled by default if you don't specify this
    # parameter.
    member notification_enabled : ::Bool, "notificationEnabled"

    # The tag keys and optional values to add to the alarm during create.
    #
    # Use the `TagResource` action to tag a resource after it's created.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    define_shape_methods
  end

  class PutAlarmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class PutInstancePublicPortsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of objects to describe the ports to open for the specified
    # instance.
    member port_infos : ::Array(AWS::Lightsail::PortInfo), "portInfos", required: true

    # **Required.**
    # The name of the instance for which to open ports.
    member instance_name : ::String, "instanceName", required: true

    define_shape_methods
  end

  class PutInstancePublicPortsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  # Describes the query string parameters that an Amazon Lightsail content
  # delivery network (CDN) distribution to bases caching on.
  #
  # For the query strings that you specify, your distribution caches
  # separate versions of the specified content based on the query string
  # values in viewer requests.
  class QueryStringObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether the distribution forwards and caches based on query
    # strings.
    member option : ::Bool, "option"

    # The specific query strings that the distribution forwards to the
    # origin.
    #
    # Your distribution will cache content based on the specified query
    # strings.
    #
    # If the `option` parameter is true, then your distribution forwards all
    # query strings, regardless of what you specify using the
    # `queryStringsAllowList` parameter.
    member query_strings_allow_list : ::Array(::String), "queryStringsAllowList"

    define_shape_methods
  end

  # Describes the deletion state of an Amazon Route 53 hosted zone for a
  # domain that is being automatically delegated to an Amazon Lightsail DNS
  # zone.
  class R53HostedZoneDeletionState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status code for the deletion state.
    #
    # Following are the possible values:
    #
    # - `SUCCEEDED` - The hosted zone was successfully deleted.
    # - `PENDING` - The hosted zone deletion is in progress.
    # - `FAILED` - The hosted zone deletion failed.
    # - `STARTED` - The hosted zone deletion started.
    member code : (AWS::Lightsail::R53HostedZoneDeletionStateCode | ::String), "code", converter: AWS::Lightsail::Converters::R53HostedZoneDeletionStateCode

    # The message that describes the reason for the status code.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::R53HostedZoneDeletionStateCode, R53HostedZoneDeletionStateCode,
    {Succeeded, "SUCCEEDED", ""},
    {Pending, "PENDING", ""},
    {Failed, "FAILED", ""},
    {Started, "STARTED", ""},
  )

  class RebootInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the instance to reboot.
    member instance_name : ::String, "instanceName", required: true

    define_shape_methods
  end

  class RebootInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class RebootRelationalDatabaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your database to reboot.
    member relational_database_name : ::String, "relationalDatabaseName", required: true

    define_shape_methods
  end

  class RebootRelationalDatabaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::RecordState, RecordState,
    {Started, "Started", ""},
    {Succeeded, "Succeeded", ""},
    {Failed, "Failed", ""},
  )

  # Describes the Amazon Web Services Region.
  class Region
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The continent code (`NA`, meaning North America).
    member continent_code : ::String, "continentCode"

    # The description of the Amazon Web Services Region (`This region is
    # recommended to serve users in the eastern United States and eastern
    # Canada`).
    member description : ::String, "description"

    # The display name (`Ohio`).
    member display_name : ::String, "displayName"

    # The region name (`us-east-2`).
    member name : (AWS::Lightsail::RegionName | ::String), "name", converter: AWS::Lightsail::Converters::RegionName

    # The Availability Zones. Follows the format `us-east-2a`
    # (case-sensitive).
    member availability_zones : ::Array(AWS::Lightsail::AvailabilityZone), "availabilityZones"

    # The Availability Zones for databases. Follows the format `us-east-2a`
    # (case-sensitive).
    member relational_database_availability_zones : ::Array(AWS::Lightsail::AvailabilityZone), "relationalDatabaseAvailabilityZones"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::RegionName, RegionName,
    {UsEast1, "us-east-1", ""},
    {UsEast2, "us-east-2", ""},
    {UsWest1, "us-west-1", ""},
    {UsWest2, "us-west-2", ""},
    {EuWest1, "eu-west-1", ""},
    {EuWest2, "eu-west-2", ""},
    {EuWest3, "eu-west-3", ""},
    {EuCentral1, "eu-central-1", ""},
    {EuNorth1, "eu-north-1", ""},
    {EuSouth2, "eu-south-2", ""},
    {CaCentral1, "ca-central-1", ""},
    {ApEast1, "ap-east-1", ""},
    {ApSouth1, "ap-south-1", ""},
    {ApSoutheast1, "ap-southeast-1", ""},
    {ApSoutheast2, "ap-southeast-2", ""},
    {ApNortheast1, "ap-northeast-1", ""},
    {ApNortheast2, "ap-northeast-2", ""},
    {ApSoutheast3, "ap-southeast-3", ""},
    {ApSoutheast5, "ap-southeast-5", ""},
    {SaEast1, "sa-east-1", ""},
  )

  struct RegionSetupInProgressExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "code"

    # [Regions and Availability Zones for
    # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/understanding-regions-and-availability-zones-in-amazon-lightsail.html)
    member docs : ::String, "docs"

    member message : ::String, "message"

    # Opt-in Regions typically take a few minutes to finish setting up
    # before you can work with them. Wait a few minutes and try again.
    member tip : ::String, "tip"

    define_shape_methods
  end

  # Lightsail throws this exception when an operation is performed on
  # resources in an opt-in Region that is currently being set up.
  class RegionSetupInProgressException < ServiceError
    json_error RegionSetupInProgressExceptionPayload, message: message, message_key: "message"
  end

  class RegisterContainerImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container service for which to register a container
    # image.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The label for the container image when it's registered to the
    # container service.
    #
    # Use a descriptive label that you can use to track the different
    # versions of your registered container images.
    #
    # Use the `GetContainerImages` action to return the container images
    # registered to a Lightsail container service. The label is the portion
    # of the following image name example:
    #
    # - `:container-service-1..1`
    #
    # If the name of your container service is `mycontainerservice`, and the
    # label that you specify is `mystaticwebsite`, then the name of the
    # registered container image will be
    # `:mycontainerservice.mystaticwebsite.1`.
    #
    # The number at the end of these image name examples represents the
    # version of the registered container image. If you push and register
    # another container image to the same Lightsail container service, with
    # the same label, then the version number for the new registered
    # container image will be `2`. If you push and register another
    # container image, the version number will be `3`, and so on.
    member label : ::String, "label", required: true

    # **Required.**
    # The digest of the container image to be registered.
    member digest : ::String, "digest", required: true

    define_shape_methods
  end

  class RegisterContainerImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes a container image that is registered to a
    # Lightsail container service
    member container_image : AWS::Lightsail::ContainerImage, "containerImage"

    define_shape_methods
  end

  # Describes the delegation state of an Amazon Route 53 registered domain
  # to Amazon Lightsail.
  #
  # When you delegate an Amazon Route 53 registered domain to Lightsail,
  # you can manage the DNS of the domain using a Lightsail DNS zone. You no
  # longer use the Route 53 hosted zone to manage the DNS of the domain. To
  # delegate the domain, Lightsail automatically updates the domain's name
  # servers in Route 53 to the name servers of the Lightsail DNS zone.
  # Then, Lightsail automatically deletes the Route 53 hosted zone for the
  # domain.
  #
  # All of the following conditions must be true for automatic domain
  # delegation to be successful:
  #
  # - The registered domain must be in the same Amazon Web Services account
  #   as the Lightsail account making the request.
  # - The user or entity making the request must have permission to manage
  #   domains in Route 53.
  # - The Route 53 hosted zone for the domain must be empty. It cannot
  #   contain DNS records other than start of authority (SOA) and name
  #   server records.
  #
  # If automatic domain delegation fails, or if you manage the DNS of your
  # domain using a service other than Route 53, then you must manually add
  # the Lightsail DNS zone name servers to your domain in order to delegate
  # management of its DNS to Lightsail. For more information, see [Creating
  # a DNS zone to manage your domain’s records in Amazon
  # Lightsail](https://docs.aws.amazon.com/lightsail/latest/userguide/lightsail-how-to-create-dns-entry)
  # in the *Amazon Lightsail Developer Guide*.
  class RegisteredDomainDelegationInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the state of the name server records that are
    # automatically added to the Route 53 domain by Lightsail.
    member name_servers_update_state : AWS::Lightsail::NameServersUpdateState, "nameServersUpdateState"

    # Describes the deletion state of an Amazon Route 53 hosted zone for a
    # domain that is being automatically delegated to an Amazon Lightsail
    # DNS zone.
    member r53_hosted_zone_deletion_state : AWS::Lightsail::R53HostedZoneDeletionState, "r53HostedZoneDeletionState"

    define_shape_methods
  end

  # Describes a database.
  class RelationalDatabase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of the database resource in Lightsail.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the database.
    member arn : ::String, "arn"

    # The support code for the database. Include this code in your email to
    # support when you have questions about a database in Lightsail. This
    # code enables our support team to look up your Lightsail information
    # more easily.
    member support_code : ::String, "supportCode"

    # The timestamp when the database was created. Formatted in Unix time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Region name and Availability Zone where the database is located.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The Lightsail resource type for the database (for example,
    # `RelationalDatabase`).
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The tag keys and optional values for the resource. For more
    # information about tags in Lightsail, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # The blueprint ID for the database. A blueprint describes the major
    # engine version of a database.
    member relational_database_blueprint_id : ::String, "relationalDatabaseBlueprintId"

    # The bundle ID for the database. A bundle describes the performance
    # specifications for your database.
    member relational_database_bundle_id : ::String, "relationalDatabaseBundleId"

    # The name of the master database created when the Lightsail database
    # resource is created.
    member master_database_name : ::String, "masterDatabaseName"

    # Describes the hardware of the database.
    member hardware : AWS::Lightsail::RelationalDatabaseHardware, "hardware"

    # Describes the current state of the database.
    member state : ::String, "state"

    # Describes the secondary Availability Zone of a high availability
    # database.
    #
    # The secondary database is used for failover support of a high
    # availability database.
    member secondary_availability_zone : ::String, "secondaryAvailabilityZone"

    # A Boolean value indicating whether automated backup retention is
    # enabled for the database.
    member backup_retention_enabled : ::Bool, "backupRetentionEnabled"

    # Describes pending database value modifications.
    member pending_modified_values : AWS::Lightsail::PendingModifiedRelationalDatabaseValues, "pendingModifiedValues"

    # The database software (for example, `MySQL`).
    member engine : ::String, "engine"

    # The database engine version (for example, `5.7.23`).
    member engine_version : ::String, "engineVersion"

    # The latest point in time to which the database can be restored.
    # Formatted in Unix time.
    member latest_restorable_time : ::Time, "latestRestorableTime", converter: AWS::JSON::EpochSecondsConverter

    # The master user name of the database.
    member master_username : ::String, "masterUsername"

    # The status of parameter updates for the database.
    member parameter_apply_status : ::String, "parameterApplyStatus"

    # The daily time range during which automated backups are created for
    # the database (for example, `16:00-16:30`).
    member preferred_backup_window : ::String, "preferredBackupWindow"

    # The weekly time range during which system maintenance can occur on the
    # database.
    #
    # In the format `ddd:hh24:mi-ddd:hh24:mi`. For example,
    # `Tue:17:00-Tue:17:30`.
    member preferred_maintenance_window : ::String, "preferredMaintenanceWindow"

    # A Boolean value indicating whether the database is publicly
    # accessible.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # The master endpoint for the database.
    member master_endpoint : AWS::Lightsail::RelationalDatabaseEndpoint, "masterEndpoint"

    # Describes the pending maintenance actions for the database.
    member pending_maintenance_actions : ::Array(AWS::Lightsail::PendingMaintenanceAction), "pendingMaintenanceActions"

    # The certificate associated with the database.
    member ca_certificate_identifier : ::String, "caCertificateIdentifier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", support_code="
      @support_code.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", location="
      @location.inspect(io)
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", relational_database_blueprint_id="
      @relational_database_blueprint_id.inspect(io)
      io << ", relational_database_bundle_id="
      @relational_database_bundle_id.inspect(io)
      io << ", master_database_name="
      @master_database_name.inspect(io)
      io << ", hardware="
      @hardware.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", secondary_availability_zone="
      @secondary_availability_zone.inspect(io)
      io << ", backup_retention_enabled="
      @backup_retention_enabled.inspect(io)
      io << ", pending_modified_values="
      io << "[REDACTED]"
      io << ", engine="
      @engine.inspect(io)
      io << ", engine_version="
      @engine_version.inspect(io)
      io << ", latest_restorable_time="
      @latest_restorable_time.inspect(io)
      io << ", master_username="
      @master_username.inspect(io)
      io << ", parameter_apply_status="
      @parameter_apply_status.inspect(io)
      io << ", preferred_backup_window="
      @preferred_backup_window.inspect(io)
      io << ", preferred_maintenance_window="
      @preferred_maintenance_window.inspect(io)
      io << ", publicly_accessible="
      @publicly_accessible.inspect(io)
      io << ", master_endpoint="
      @master_endpoint.inspect(io)
      io << ", pending_maintenance_actions="
      @pending_maintenance_actions.inspect(io)
      io << ", ca_certificate_identifier="
      @ca_certificate_identifier.inspect(io)
      io << ">"
    end
  end

  # Describes a database image, or blueprint. A blueprint describes the
  # major engine version of a database.
  class RelationalDatabaseBlueprint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for the database blueprint.
    member blueprint_id : ::String, "blueprintId"

    # The database software of the database blueprint (for example,
    # `MySQL`).
    member engine : (AWS::Lightsail::RelationalDatabaseEngine | ::String), "engine", converter: AWS::Lightsail::Converters::RelationalDatabaseEngine

    # The database engine version for the database blueprint (for example,
    # `5.7.23`).
    member engine_version : ::String, "engineVersion"

    # The description of the database engine for the database blueprint.
    member engine_description : ::String, "engineDescription"

    # The description of the database engine version for the database
    # blueprint.
    member engine_version_description : ::String, "engineVersionDescription"

    # A Boolean value indicating whether the engine version is the default
    # for the database blueprint.
    member is_engine_default : ::Bool, "isEngineDefault"

    define_shape_methods
  end

  # Describes a database bundle. A bundle describes the performance
  # specifications of the database.
  class RelationalDatabaseBundle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for the database bundle.
    member bundle_id : ::String, "bundleId"

    # The name for the database bundle.
    member name : ::String, "name"

    # The cost of the database bundle in US currency.
    member price : ::Float32, "price", converter: AWS::JSON::Float32Converter

    # The amount of RAM in GB (for example, `2.0`) for the database bundle.
    member ram_size_in_gb : ::Float32, "ramSizeInGb", converter: AWS::JSON::Float32Converter

    # The size of the disk for the database bundle.
    member disk_size_in_gb : ::Int32, "diskSizeInGb"

    # The data transfer rate per month in GB for the database bundle.
    member transfer_per_month_in_gb : ::Int32, "transferPerMonthInGb"

    # The number of virtual CPUs (vCPUs) for the database bundle.
    member cpu_count : ::Int32, "cpuCount"

    # A Boolean value indicating whether the database bundle is encrypted.
    member is_encrypted : ::Bool, "isEncrypted"

    # A Boolean value indicating whether the database bundle is active.
    member is_active : ::Bool, "isActive"

    define_shape_methods
  end

  # Describes an endpoint for a database.
  class RelationalDatabaseEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the port that the database is listening on.
    member port : ::Int32, "port"

    # Specifies the DNS address of the database.
    member address : ::String, "address"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::RelationalDatabaseEngine, RelationalDatabaseEngine,
    {Mysql, "mysql", ""},
  )

  # Describes an event for a database.
  class RelationalDatabaseEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The database that the database event relates to.
    member resource : ::String, "resource"

    # The timestamp when the database event was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The message of the database event.
    member message : ::String, "message"

    # The category that the database event belongs to.
    member event_categories : ::Array(::String), "eventCategories"

    define_shape_methods
  end

  # Describes the hardware of a database.
  class RelationalDatabaseHardware
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of vCPUs for the database.
    member cpu_count : ::Int32, "cpuCount"

    # The size of the disk for the database.
    member disk_size_in_gb : ::Int32, "diskSizeInGb"

    # The amount of RAM in GB for the database.
    member ram_size_in_gb : ::Float32, "ramSizeInGb", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::RelationalDatabaseMetricName, RelationalDatabaseMetricName,
    {CpuUtilization, "CPUUtilization", ""},
    {DatabaseConnections, "DatabaseConnections", ""},
    {DiskQueueDepth, "DiskQueueDepth", ""},
    {FreeStorageSpace, "FreeStorageSpace", ""},
    {NetworkReceiveThroughput, "NetworkReceiveThroughput", ""},
    {NetworkTransmitThroughput, "NetworkTransmitThroughput", ""},
    {FreeableMemory, "FreeableMemory", ""},
    {SwapUsage, "SwapUsage", ""},
  )

  # Describes the parameters of a database.
  class RelationalDatabaseParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the valid range of values for the parameter.
    member allowed_values : ::String, "allowedValues"

    # Indicates when parameter updates are applied.
    #
    # Can be `immediate` or `pending-reboot`.
    member apply_method : ::String, "applyMethod"

    # Specifies the engine-specific parameter type.
    member apply_type : ::String, "applyType"

    # Specifies the valid data type for the parameter.
    member data_type : ::String, "dataType"

    # Provides a description of the parameter.
    member description : ::String, "description"

    # A Boolean value indicating whether the parameter can be modified.
    member is_modifiable : ::Bool, "isModifiable"

    # Specifies the name of the parameter.
    member parameter_name : ::String, "parameterName"

    # Specifies the value of the parameter.
    member parameter_value : ::String, "parameterValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::RelationalDatabasePasswordVersion, RelationalDatabasePasswordVersion,
    {Current, "CURRENT", ""},
    {Previous, "PREVIOUS", ""},
    {Pending, "PENDING", ""},
  )

  # Describes a database snapshot.
  class RelationalDatabaseSnapshot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the database snapshot.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the database snapshot.
    member arn : ::String, "arn"

    # The support code for the database snapshot. Include this code in your
    # email to support when you have questions about a database snapshot in
    # Lightsail. This code enables our support team to look up your
    # Lightsail information more easily.
    member support_code : ::String, "supportCode"

    # The timestamp when the database snapshot was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Region name and Availability Zone where the database snapshot is
    # located.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The Lightsail resource type.
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The tag keys and optional values for the resource. For more
    # information about tags in Lightsail, see the [Amazon Lightsail
    # Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    # The software of the database snapshot (for example, `MySQL`)
    member engine : ::String, "engine"

    # The database engine version for the database snapshot (for example,
    # `5.7.23`).
    member engine_version : ::String, "engineVersion"

    # The size of the disk in GB (for example, `32`) for the database
    # snapshot.
    member size_in_gb : ::Int32, "sizeInGb"

    # The state of the database snapshot.
    member state : ::String, "state"

    # The name of the source database from which the database snapshot was
    # created.
    member from_relational_database_name : ::String, "fromRelationalDatabaseName"

    # The Amazon Resource Name (ARN) of the database from which the database
    # snapshot was created.
    member from_relational_database_arn : ::String, "fromRelationalDatabaseArn"

    # The bundle ID of the database from which the database snapshot was
    # created.
    member from_relational_database_bundle_id : ::String, "fromRelationalDatabaseBundleId"

    # The blueprint ID of the database from which the database snapshot was
    # created. A blueprint describes the major engine version of a database.
    member from_relational_database_blueprint_id : ::String, "fromRelationalDatabaseBlueprintId"

    define_shape_methods
  end

  class ReleaseStaticIpRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the static IP to delete.
    member static_ip_name : ::String, "staticIpName", required: true

    define_shape_methods
  end

  class ReleaseStaticIpResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::RenewalStatus, RenewalStatus,
    {PendingAutoRenewal, "PendingAutoRenewal", ""},
    {PendingValidation, "PendingValidation", ""},
    {Success, "Success", ""},
    {Failed, "Failed", ""},
  )

  # Describes the status of a SSL/TLS certificate renewal managed by Amazon
  # Lightsail.
  class RenewalSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the domain validation records of the
    # certificate.
    member domain_validation_records : ::Array(AWS::Lightsail::DomainValidationRecord), "domainValidationRecords"

    # The renewal status of the certificate.
    #
    # The following renewal status are possible:
    #
    # - **`PendingAutoRenewal`** - Lightsail is attempting to automatically
    #   validate the domain names of the certificate. No further action is
    #   required.
    # - **`PendingValidation`** - Lightsail couldn't automatically validate
    #   one or more domain names of the certificate. You must take action to
    #   validate these domain names or the certificate won't be renewed.
    #   Check to make sure your certificate's domain validation records
    #   exist in your domain's DNS, and that your certificate remains in
    #   use.
    # - **`Success`** - All domain names in the certificate are validated,
    #   and Lightsail renewed the certificate. No further action is
    #   required.
    # - **`Failed`** - One or more domain names were not validated before
    #   the certificate expired, and Lightsail did not renew the
    #   certificate. You can request a new certificate using the
    #   `CreateCertificate` action.
    member renewal_status : (AWS::Lightsail::RenewalStatus | ::String), "renewalStatus", converter: AWS::Lightsail::Converters::RenewalStatus

    # The reason for the renewal status of the certificate.
    member renewal_status_reason : ::String, "renewalStatusReason"

    # The timestamp when the certificate was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class ResetDistributionCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the distribution for which to reset cache.
    #
    # Use the `GetDistributions` action to get a list of distribution names
    # that you can specify.
    member distribution_name : ::String, "distributionName"

    define_shape_methods
  end

  class ResetDistributionCacheResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the reset cache request.
    member status : ::String, "status"

    # The timestamp of the reset cache request (`1479734909.17`) in Unix
    # time format.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::ResourceBucketAccess, ResourceBucketAccess,
    {Allow, "allow", ""},
    {Deny, "deny", ""},
  )

  # Describes the estimated cost or usage that a budget tracks.
  class ResourceBudgetEstimate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource name.
    member resource_name : ::String, "resourceName"

    # The type of resource the budget will track.
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The cost estimate for the specified budget.
    member cost_estimates : ::Array(AWS::Lightsail::CostEstimate), "costEstimates"

    # The estimate start time.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The estimate end time.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes the resource location.
  class ResourceLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Availability Zone. Follows the format `us-east-2a`
    # (case-sensitive).
    member availability_zone : ::String, "availabilityZone"

    # The Amazon Web Services Region name.
    member region_name : (AWS::Lightsail::RegionName | ::String), "regionName", converter: AWS::Lightsail::Converters::RegionName

    define_shape_methods
  end

  # Describes an Amazon Lightsail instance that has access to a Lightsail
  # bucket.
  class ResourceReceivingAccess
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Lightsail instance.
    member name : ::String, "name"

    # The Lightsail resource type (for example, `Instance`).
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # Describes the domain name system (DNS) records to add to your domain's
  # DNS to validate it for an Amazon Lightsail certificate.
  class ResourceRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the record.
    member name : ::String, "name"

    # The DNS record type.
    member type_ : ::String, "type"

    # The value for the DNS record.
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::ResourceType, ResourceType,
    {ContainerService, "ContainerService", ""},
    {Instance, "Instance", ""},
    {StaticIp, "StaticIp", ""},
    {KeyPair, "KeyPair", ""},
    {InstanceSnapshot, "InstanceSnapshot", ""},
    {Domain, "Domain", ""},
    {PeeredVpc, "PeeredVpc", ""},
    {LoadBalancer, "LoadBalancer", ""},
    {LoadBalancerTlsCertificate, "LoadBalancerTlsCertificate", ""},
    {Disk, "Disk", ""},
    {DiskSnapshot, "DiskSnapshot", ""},
    {RelationalDatabase, "RelationalDatabase", ""},
    {RelationalDatabaseSnapshot, "RelationalDatabaseSnapshot", ""},
    {ExportSnapshotRecord, "ExportSnapshotRecord", ""},
    {CloudFormationStackRecord, "CloudFormationStackRecord", ""},
    {Alarm, "Alarm", ""},
    {ContactMethod, "ContactMethod", ""},
    {Distribution, "Distribution", ""},
    {Certificate, "Certificate", ""},
    {Bucket, "Bucket", ""},
    {Subdomain, "Subdomain", ""},
  )

  class SendContactMethodVerificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The protocol to verify, such as `Email` or `SMS` (text messaging).
    member protocol : (AWS::Lightsail::ContactMethodVerificationProtocol | ::String), "protocol", converter: AWS::Lightsail::Converters::ContactMethodVerificationProtocol, required: true

    define_shape_methods
  end

  class SendContactMethodVerificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  struct ServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "code"

    member docs : ::String, "docs"

    member message : ::String, "message"

    member tip : ::String, "tip"

    define_shape_methods
  end

  # A general service exception.
  class ServiceException < ServiceError
    json_error ServiceExceptionPayload, message: message, message_key: "message"
  end

  # Describes a web-based, remote graphical user interface (GUI), Amazon DCV
  # session. The session is used to access a virtual computer’s operating
  # system or application.
  class Session
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The session name.
    member name : ::String, "name"

    # The session URL.
    member url : ::String, "url"

    # When true, this Boolean value indicates the primary session for the
    # specified resource.
    member is_primary : ::Bool, "isPrimary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", url="
      io << "[REDACTED]"
      io << ", is_primary="
      @is_primary.inspect(io)
      io << ">"
    end
  end

  class SetIpAddressTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource type.
    #
    # The resource values are `Distribution`, `Instance`, and
    # `LoadBalancer`.
    #
    # **Note:**
    #
    # Distribution-related APIs are available only in the N. Virginia
    # (`us-east-1`) Amazon Web Services Region. Set your Amazon Web Services
    # Region configuration to `us-east-1` to create, view, or edit
    # distributions.
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType, required: true

    # **Required.**
    # The name of the resource for which to set the IP address type.
    member resource_name : ::String, "resourceName", required: true

    # **Required.**
    # The IP address type to set for the specified resource.
    #
    # The possible values are `ipv4` for IPv4 only, `ipv6` for IPv6 only,
    # and `dualstack` for IPv4 and IPv6.
    member ip_address_type : (AWS::Lightsail::IpAddressType | ::String), "ipAddressType", converter: AWS::Lightsail::Converters::IpAddressType, required: true

    # Required parameter to accept the instance bundle update when changing
    # to, and from, IPv6-only.
    #
    # **Note:**
    #
    # An instance bundle will change when switching from `dual-stack` or
    # `ipv4`, to `ipv6`. It also changes when switching from `ipv6`, to
    # `dual-stack` or `ipv4`.
    #
    # You must include this parameter in the command to update the bundle.
    # For example, if you switch from `dual-stack` to `ipv6`, the bundle
    # will be updated, and billing for the IPv6-only instance bundle begins
    # immediately.
    member accept_bundle_update : ::Bool, "acceptBundleUpdate"

    define_shape_methods
  end

  class SetIpAddressTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class SetResourceAccessForBucketRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Lightsail instance for which to set bucket access. The
    # instance must be in a running or stopped state.
    member resource_name : ::String, "resourceName", required: true

    # **Required.**
    # The name of the bucket for which to set access to another Lightsail
    # resource.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # The access setting.
    #
    # The following access settings are available:
    #
    # - `allow` - Allows access to the bucket and its objects.
    # - `deny` - Denies access to the bucket and its objects. Use this
    #   setting to remove access for a resource previously set to `allow`.
    member access : (AWS::Lightsail::ResourceBucketAccess | ::String), "access", converter: AWS::Lightsail::Converters::ResourceBucketAccess, required: true

    define_shape_methods
  end

  class SetResourceAccessForBucketResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  # Returns details about the commands that were run.
  class SetupExecutionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The command that was executed.
    member command : ::String, "command"

    # The timestamp for when the request was run.
    member date_time : ::Time, "dateTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of the target resource.
    member name : ::String, "name"

    # The status of the `SetupInstanceHttps` request.
    member status : (AWS::Lightsail::SetupStatus | ::String), "status", converter: AWS::Lightsail::Converters::SetupStatus

    # The text written by the command to stderr.
    member standard_error : ::String, "standardError"

    # The text written by the command to stdout.
    member standard_output : ::String, "standardOutput"

    # The current version of the script..
    member version : ::String, "version"

    define_shape_methods
  end

  # Returns a list of the commands that were ran on the target resource.
  #
  # The status of each command is also returned.
  class SetupHistory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A GUID that's used to identify the operation.
    member operation_id : ::String, "operationId"

    # Information about the specified request.
    member request : AWS::Lightsail::SetupRequest, "request"

    # The target resource name for the request.
    member resource : AWS::Lightsail::SetupHistoryResource, "resource"

    # Describes the full details of the request.
    member execution_details : ::Array(AWS::Lightsail::SetupExecutionDetails), "executionDetails"

    # The status of the request.
    member status : (AWS::Lightsail::SetupStatus | ::String), "status", converter: AWS::Lightsail::Converters::SetupStatus

    define_shape_methods
  end

  # The Lightsail resource that `SetupHistory` was ran on.
  class SetupHistoryResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Lightsail resource.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the Lightsail resource.
    member arn : ::String, "arn"

    # The timestamp for when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    member location : AWS::Lightsail::ResourceLocation, "location"

    # The Lightsail resource type. For example, `Instance`.
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    define_shape_methods
  end

  class SetupInstanceHttpsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Lightsail instance.
    member instance_name : ::String, "instanceName", required: true

    # **Required.**
    # The contact method for SSL/TLS certificate renewal alerts. You can
    # enter one email address.
    member email_address : ::String, "emailAddress", required: true

    # **Required.**
    # The name of the domain and subdomains that were specified for the
    # SSL/TLS certificate.
    member domain_names : ::Array(::String), "domainNames", required: true

    # **Required.**
    # The certificate authority that issues the SSL/TLS certificate.
    member certificate_provider : (AWS::Lightsail::CertificateProvider | ::String), "certificateProvider", converter: AWS::Lightsail::Converters::CertificateProvider, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_name="
      @instance_name.inspect(io)
      io << ", email_address="
      io << "[REDACTED]"
      io << ", domain_names="
      @domain_names.inspect(io)
      io << ", certificate_provider="
      @certificate_provider.inspect(io)
      io << ">"
    end
  end

  class SetupInstanceHttpsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The available API operations for `SetupInstanceHttps`.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  # Returns information that was submitted during the `SetupInstanceHttps`
  # request. Email information is redacted for privacy.
  class SetupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Lightsail instance.
    member instance_name : ::String, "instanceName"

    # The name of the domain and subdomains that the SSL/TLS certificate
    # secures.
    member domain_names : ::Array(::String), "domainNames"

    # The Certificate Authority (CA) that issues the SSL/TLS certificate.
    member certificate_provider : (AWS::Lightsail::CertificateProvider | ::String), "certificateProvider", converter: AWS::Lightsail::Converters::CertificateProvider

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::SetupStatus, SetupStatus,
    {Succeeded, "succeeded", ""},
    {Failed, "failed", ""},
    {InProgress, "inProgress", ""},
  )

  class StartGUISessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource name.
    member resource_name : ::String, "resourceName", required: true

    define_shape_methods
  end

  class StartGUISessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The available API operations.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class StartInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the instance (a virtual private server) to start.
    member instance_name : ::String, "instanceName", required: true

    # An object that describes the attributes to update on the instance
    # before it starts.
    member attribute_updates : AWS::Lightsail::InstanceAttributeUpdates, "attributeUpdates"

    define_shape_methods
  end

  class StartInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class StartRelationalDatabaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your database to start.
    member relational_database_name : ::String, "relationalDatabaseName", required: true

    define_shape_methods
  end

  class StartRelationalDatabaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  # Describes a static IP.
  class StaticIp
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the static IP (`StaticIP-Ohio-EXAMPLE`).
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the static IP
    # (`arn:aws:lightsail:us-east-2:123456789101:StaticIp/9cbb4a9e-f8e3-4dfe-b57e-12345EXAMPLE`).
    member arn : ::String, "arn"

    # The support code. Include this code in your email to support when you
    # have questions about an instance or another resource in Lightsail.
    # This code enables our support team to look up your Lightsail
    # information more easily.
    member support_code : ::String, "supportCode"

    # The timestamp when the static IP was created (`1479735304.222`).
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The region and Availability Zone where the static IP was created.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The resource type (usually `StaticIp`).
    member resource_type : (AWS::Lightsail::ResourceType | ::String), "resourceType", converter: AWS::Lightsail::Converters::ResourceType

    # The static IP address.
    member ip_address : ::String, "ipAddress"

    # The instance where the static IP is attached
    # (`Amazon_Linux-1GB-Ohio-1`).
    member attached_to : ::String, "attachedTo"

    # A Boolean value indicating whether the static IP is attached.
    member is_attached : ::Bool, "isAttached"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::Status, Status,
    {StartExpired, "startExpired", ""},
    {NotStarted, "notStarted", ""},
    {Started, "started", ""},
    {Starting, "starting", ""},
    {Stopped, "stopped", ""},
    {Stopping, "stopping", ""},
    {SettingUpInstance, "settingUpInstance", ""},
    {FailedInstanceCreation, "failedInstanceCreation", ""},
    {FailedStartingGuiSession, "failedStartingGUISession", ""},
    {FailedStoppingGuiSession, "failedStoppingGUISession", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::StatusType, StatusType,
    {Active, "Active", ""},
    {Inactive, "Inactive", ""},
  )

  class StopGUISessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource name.
    member resource_name : ::String, "resourceName", required: true

    define_shape_methods
  end

  class StopGUISessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The available API operations.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  # Describes a request to create or edit the `StopInstanceOnIdle` add-on.
  #
  # **Important:**
  #
  # This add-on only applies to Lightsail for Research resources.
  class StopInstanceOnIdleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value to compare with the duration.
    member threshold : ::String, "threshold"

    # The amount of idle time in minutes after which your virtual computer
    # will automatically stop.
    member duration : ::String, "duration"

    define_shape_methods
  end

  class StopInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the instance (a virtual private server) to stop.
    member instance_name : ::String, "instanceName", required: true

    # When set to `True`, forces a Lightsail instance that is stuck in a
    # `stopping` state to stop.
    #
    # **Important:**
    #
    # Only use the `force` parameter if your instance is stuck in the
    # `stopping` state. In any other state, your instance should stop
    # normally without adding this parameter to your API request.
    member force : ::Bool, "force"

    define_shape_methods
  end

  class StopInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class StopRelationalDatabaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your database to stop.
    member relational_database_name : ::String, "relationalDatabaseName", required: true

    # The name of your new database snapshot to be created before stopping
    # your database.
    member relational_database_snapshot_name : ::String, "relationalDatabaseSnapshotName"

    define_shape_methods
  end

  class StopRelationalDatabaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  # Describes a Lightsail subdomain. A subdomain is the name that you
  # choose, such as `mysite` or `blog.mysite`. Its web address is the
  # subdomain followed by `amazonlightsail.com`, such as
  # `blog.mysite.amazonlightsail.com`. You can associate a subdomain with a
  # Lightsail resource to make the resource reachable at the web address.
  class Subdomain
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The subdomain (for example, `mysite` or `blog.mysite`). To get the web
    # address, use the `fqdn` parameter.
    member subdomain_name : ::String, "subdomainName"

    # The Amazon Resource Name (ARN) of the subdomain.
    #
    # If you create a subdomain with a depth of 2, such as `blog.mysite`,
    # without first creating the subdomain with a depth of 1 (`mysite`),
    # Lightsail holds `mysite` for your account in the `IMPLICIT` state. It
    # doesn't have an ARN until you create a subdomain with that name.
    member arn : ::String, "arn"

    # The web address of the subdomain, which is the subdomain followed by
    # `amazonlightsail.com` (for example,
    # `blog.mysite.amazonlightsail.com`).
    member fqdn : ::String, "fqdn"

    # The number of labels in the subdomain. A top-level subdomain, such as
    # `mysite`, has a depth of `1`. A nested subdomain, such as
    # `blog.mysite`, has a depth of `2`.
    member depth : ::Int32, "depth"

    # The state of the subdomain.
    #
    # The following states are possible:
    #
    # - `CREATING` – The subdomain is being created.
    # - `CREATE_FAILED` – The subdomain couldn't be created. Delete the
    #   subdomain, and then create it again if the name is still available.
    # - `UNATTACHED` – The subdomain is ready, and isn't associated with a
    #   resource.
    # - `ATTACHING` – The subdomain is being associated with a resource.
    # - `ATTACHED` – The subdomain is associated with a resource, and
    #   routes traffic to it.
    # - `DETACHING` – The subdomain is being disassociated from a
    #   resource.
    # - `TRANSFERRING` – The subdomain is being moved from one resource to
    #   another resource.
    # - `IMPLICIT` – The subdomain is the parent of one or more nested
    #   subdomains that you created, but you didn't create the parent
    #   subdomain itself. You can't associate or delete a subdomain in this
    #   state. To use it, create it with the `CreateSubdomain` action.
    member state : (AWS::Lightsail::SubdomainState | ::String), "state", converter: AWS::Lightsail::Converters::SubdomainState

    # An object that describes the resource that the subdomain is associated
    # with.
    #
    # When the subdomain is in the `TRANSFERRING` state, this is the
    # resource that the subdomain is being moved from.
    member attached_resource : AWS::Lightsail::SubdomainAttachableResource, "attachedResource"

    # An object that describes the resource that the subdomain is being
    # associated with.
    #
    # This parameter is returned only when the subdomain is in the
    # `ATTACHING` or `TRANSFERRING` state.
    member attaching_resource : AWS::Lightsail::SubdomainAttachableResource, "attachingResource"

    # An object that describes the location of the subdomain, such as the
    # AWS Region.
    member location : AWS::Lightsail::ResourceLocation, "location"

    # The timestamp when the subdomain was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The web address of the parent subdomain (for example,
    # `mysite.amazonlightsail.com` for `blog.mysite`).
    #
    # This parameter isn't returned for a subdomain with a depth of 1.
    member parent_fqdn : ::String, "parentFqdn"

    # An array of objects that describe the nested subdomains of the
    # subdomain.
    #
    # This parameter is returned only by the `GetSubdomains` action when you
    # don't specify a subdomain.
    member children : ::Array(AWS::Lightsail::Subdomain), "children"

    # The tag keys and optional values for the subdomain. For more
    # information about tags in Lightsail, see the [Lightsail Developer
    # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
    #
    # This parameter is returned only by the `GetSubdomains` action when you
    # specify a subdomain.
    member tags : ::Array(AWS::Lightsail::Tag), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::SubdomainAssociationAction, SubdomainAssociationAction,
    {Associate, "ASSOCIATE", ""},
    {Disassociate, "DISASSOCIATE", ""},
    {Transfer, "TRANSFER", ""},
  )

  # Describes a Lightsail resource that a subdomain is associated with, or
  # is being associated with.
  class SubdomainAttachableResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the resource.
    member arn : ::String, "arn"

    # The name of the resource.
    member name : ::String, "name"

    # The timestamp when the subdomain was associated with the resource.
    member attached_at : ::Time, "attachedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::SubdomainState, SubdomainState,
    {Creating, "CREATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Unattached, "UNATTACHED", ""},
    {Attaching, "ATTACHING", ""},
    {Attached, "ATTACHED", ""},
    {Detaching, "DETACHING", ""},
    {Transferring, "TRANSFERRING", ""},
    {Implicit, "IMPLICIT", ""},
  )

  # Describes a tag key and optional value assigned to an Amazon Lightsail
  # resource.
  #
  # For more information about tags in Lightsail, see the [Amazon Lightsail
  # Developer
  # Guide](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-tags).
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key of the tag.
    #
    # Constraints: Tag keys accept a maximum of 128 letters, numbers, spaces
    # in UTF-8, or the following characters: + - = . _ : / @
    member key : ::String, "key"

    # The value of the tag.
    #
    # Constraints: Tag values accept a maximum of 256 letters, numbers,
    # spaces in UTF-8, or the following characters: + - = . _ : / @
    member value : ::String, "value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the resource to which you are adding tags.
    member resource_name : ::String, "resourceName", required: true

    # The Amazon Resource Name (ARN) of the resource to which you want to
    # add a tag.
    member resource_arn : ::String, "resourceArn"

    # **Required.**
    # The tag key and optional value.
    member tags : ::Array(AWS::Lightsail::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class TestAlarmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the alarm to test.
    member alarm_name : ::String, "alarmName", required: true

    # **Required.**
    # The alarm state to test.
    #
    # An alarm has the following possible states that can be tested:
    #
    # - `ALARM` - The metric is outside of the defined threshold.
    # - `INSUFFICIENT_DATA` - The alarm has just started, the metric is not
    #   available, or not enough data is available for the metric to
    #   determine the alarm state.
    # - `OK` - The metric is within the defined threshold.
    member state : (AWS::Lightsail::AlarmState | ::String), "state", converter: AWS::Lightsail::Converters::AlarmState, required: true

    define_shape_methods
  end

  class TestAlarmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::TierName, TierName,
    {Essential, "Essential", ""},
    {Growth, "Growth", ""},
    {Accelerate, "Accelerate", ""},
    {Premier, "Premier", ""},
  )

  # Sets the start date and end date for retrieving a cost estimate. The
  # start date is inclusive, but the end date is exclusive. For example, if
  # `start` is `2017-01-01` and `end` is `2017-05-01`, then the cost and
  # usage data is retrieved from `2017-01-01` up to and including
  # `2017-04-30` but not including `2017-05-01`.
  class TimePeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The beginning of the time period. The start date is inclusive. For
    # example, if `start` is `2017-01-01`, Lightsail for Research retrieves
    # cost and usage data starting at `2017-01-01` up to the end date. The
    # start date must be equal to or no later than the current date to avoid
    # a validation error.
    member start : ::Time, "start", converter: AWS::JSON::EpochSecondsConverter

    # The end of the time period. The end date is exclusive. For example, if
    # `end` is `2017-05-01`, Lightsail for Research retrieves cost and usage
    # data from the start date up to, but not including, `2017-05-01`.
    member end_ : ::Time, "end", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::TreatMissingData, TreatMissingData,
    {Breaching, "breaching", ""},
    {NotBreaching, "notBreaching", ""},
    {Ignore, "ignore", ""},
    {Missing, "missing", ""},
  )

  struct UnauthenticatedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "code"

    member docs : ::String, "docs"

    member message : ::String, "message"

    member tip : ::String, "tip"

    define_shape_methods
  end

  # Lightsail throws this exception when the user has not been
  # authenticated.
  class UnauthenticatedException < ServiceError
    json_error UnauthenticatedExceptionPayload, message: message, message_key: "message"
  end

  class UnpeerVpcRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UnpeerVpcResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the resource from which you are removing a tag.
    member resource_name : ::String, "resourceName", required: true

    # The Amazon Resource Name (ARN) of the resource from which you want to
    # remove a tag.
    member resource_arn : ::String, "resourceArn"

    # **Required.**
    # The tag keys to delete from the specified resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class UpdateBucketBundleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the bucket for which to update the bundle.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # The ID of the new bundle to apply to the bucket.
    #
    # Use the
    # [GetBucketBundles](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetBucketBundles.html)
    # action to get a list of bundle IDs that you can specify.
    member bundle_id : ::String, "bundleId", required: true

    define_shape_methods
  end

  class UpdateBucketBundleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class UpdateBucketRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the bucket to update.
    member bucket_name : ::String, "bucketName", required: true

    # An object that sets the public accessibility of objects in the
    # specified bucket.
    member access_rules : AWS::Lightsail::AccessRules, "accessRules"

    # Specifies whether to enable or suspend versioning of objects in the
    # bucket.
    #
    # The following options can be specified:
    #
    # - `Enabled` - Enables versioning of objects in the specified bucket.
    # - `Suspended` - Suspends versioning of objects in the specified
    #   bucket. Existing object versions are retained.
    member versioning : ::String, "versioning"

    # An array of strings to specify the Amazon Web Services account IDs
    # that can access the bucket.
    #
    # You can give a maximum of 10 Amazon Web Services accounts access to a
    # bucket.
    member readonly_access_accounts : ::Array(::String), "readonlyAccessAccounts"

    # An object that describes the access log configuration for the bucket.
    member access_log_config : AWS::Lightsail::BucketAccessLogConfig, "accessLogConfig"

    # Sets the cross-origin resource sharing (CORS) configuration for your
    # bucket. If a CORS configuration exists, it is replaced with the
    # specified configuration. For AWS CLI operations, this parameter can
    # also be passed as a file. For more information, see [Configuring
    # cross-origin resource sharing
    # (CORS)](https://docs.aws.amazon.com/lightsail/latest/userguide/configure-cors.html).
    #
    # **Note:**
    #
    # CORS information is only returned in a response when you update the
    # CORS policy.
    member cors : AWS::Lightsail::BucketCorsConfig, "cors"

    define_shape_methods
  end

  class UpdateBucketResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the bucket that is updated.
    member bucket : AWS::Lightsail::Bucket, "bucket"

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class UpdateContainerServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container service to update.
    member service_name : ::String, "serviceName", required: true

    # The power for the container service.
    #
    # The power specifies the amount of memory, vCPUs, and base monthly cost
    # of each node of the container service. The `power` and `scale` of a
    # container service makes up its configured capacity. To determine the
    # monthly price of your container service, multiply the base price of
    # the `power` with the `scale` (the number of nodes) of the service.
    #
    # Use the `GetContainerServicePowers` action to view the specifications
    # of each power option.
    member power : (AWS::Lightsail::ContainerServicePowerName | ::String), "power", converter: AWS::Lightsail::Converters::ContainerServicePowerName

    # The scale for the container service.
    #
    # The scale specifies the allocated compute nodes of the container
    # service. The `power` and `scale` of a container service makes up its
    # configured capacity. To determine the monthly price of your container
    # service, multiply the base price of the `power` with the `scale` (the
    # number of nodes) of the service.
    member scale : ::Int32, "scale"

    # A Boolean value to indicate whether the container service is disabled.
    member is_disabled : ::Bool, "isDisabled"

    # The public domain names to use with the container service, such as
    # `example.com` and `www.example.com`.
    #
    # You can specify up to four public domain names for a container
    # service. The domain names that you specify are used when you create a
    # deployment with a container configured as the public endpoint of your
    # container service.
    #
    # If you don't specify public domain names, then you can use the default
    # domain of the container service.
    #
    # **Important:**
    #
    # You must create and validate an SSL/TLS certificate before you can use
    # public domain names with your container service. Use the
    # `CreateCertificate` action to create a certificate for the public
    # domain names you want to use with your container service.
    #
    # You can specify public domain names using a string to array map as
    # shown in the example later on this page.
    member public_domain_names : ::Hash(::String, ::Array(::String)), "publicDomainNames"

    # An object to describe the configuration for the container service to
    # access private container image repositories, such as Amazon Elastic
    # Container Registry (Amazon ECR) private repositories.
    #
    # For more information, see [Configuring access to an Amazon ECR private
    # repository for an Amazon Lightsail container
    # service](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-container-service-ecr-private-repo-access)
    # in the *Amazon Lightsail Developer Guide*.
    member private_registry_access : AWS::Lightsail::PrivateRegistryAccessRequest, "privateRegistryAccess"

    define_shape_methods
  end

  class UpdateContainerServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes a container service.
    member container_service : AWS::Lightsail::ContainerService, "containerService"

    define_shape_methods
  end

  class UpdateDistributionBundleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the distribution for which to update the bundle.
    #
    # Use the `GetDistributions` action to get a list of distribution names
    # that you can specify.
    member distribution_name : ::String, "distributionName"

    # The bundle ID of the new bundle to apply to your distribution.
    #
    # Use the `GetDistributionBundles` action to get a list of distribution
    # bundle IDs that you can specify.
    member bundle_id : ::String, "bundleId"

    define_shape_methods
  end

  class UpdateDistributionBundleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the result of the action, such as the status
    # of the request, the timestamp of the request, and the resources
    # affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  class UpdateDistributionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the distribution to update.
    #
    # Use the `GetDistributions` action to get a list of distribution names
    # that you can specify.
    member distribution_name : ::String, "distributionName", required: true

    # An object that describes the origin resource for the distribution,
    # such as a Lightsail instance, bucket, or load balancer.
    #
    # The distribution pulls, caches, and serves content from the origin.
    member origin : AWS::Lightsail::InputOrigin, "origin"

    # An object that describes the default cache behavior for the
    # distribution.
    member default_cache_behavior : AWS::Lightsail::CacheBehavior, "defaultCacheBehavior"

    # An object that describes the cache behavior settings for the
    # distribution.
    #
    # **Note:**
    #
    # The `cacheBehaviorSettings` specified in your
    # `UpdateDistributionRequest` will replace your distribution's existing
    # settings.
    member cache_behavior_settings : AWS::Lightsail::CacheSettings, "cacheBehaviorSettings"

    # An array of objects that describe the per-path cache behavior for the
    # distribution.
    member cache_behaviors : ::Array(AWS::Lightsail::CacheBehaviorPerPath), "cacheBehaviors"

    # Indicates whether to enable the distribution.
    member is_enabled : ::Bool, "isEnabled"

    # Use this parameter to update the minimum TLS protocol version for the
    # SSL/TLS certificate that's attached to the distribution.
    member viewer_minimum_tls_protocol_version : (AWS::Lightsail::ViewerMinimumTlsProtocolVersionEnum | ::String), "viewerMinimumTlsProtocolVersion", converter: AWS::Lightsail::Converters::ViewerMinimumTlsProtocolVersionEnum

    # The name of the SSL/TLS certificate that you want to attach to the
    # distribution.
    #
    # Only certificates with a status of `ISSUED` can be attached to a
    # distribution.
    #
    # Use the
    # [GetCertificates](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetCertificates.html)
    # action to get a list of certificate names that you can specify.
    member certificate_name : ::String, "certificateName"

    # Indicates whether the default SSL/TLS certificate is attached to the
    # distribution. The default value is `true`. When `true`, the
    # distribution uses the default domain name such as
    # `d111111abcdef8.cloudfront.net`.
    #
    # Set this value to `false` to attach a new certificate to the
    # distribution.
    member use_default_certificate : ::Bool, "useDefaultCertificate"

    # Specifies whether to enable private origin access for the
    # distribution. With private origin access, the distribution can serve
    # objects that aren't publicly accessible from a Lightsail bucket.
    #
    # Lightsail grants the distribution permission to read the bucket's
    # objects. Enabling private origin access doesn't change the bucket's
    # access settings, and you can still retrieve publicly accessible
    # objects directly from the bucket's endpoint.
    #
    # **Note:**
    #
    # When you include this parameter, you must also include the `origin`
    # parameter with the resource name, even if the origin is not changing.
    #
    # You can enable private origin access only when the distribution's
    # origin is a Lightsail bucket. If the origin is another resource type,
    # the request fails.
    member enable_private_origin_access : ::Bool, "enablePrivateOriginAccess"

    # The object (for example, `index.html`) that the distribution returns
    # when a viewer requests the root URL of the distribution (`/`) instead
    # of a specific object. The object that you specify must be available
    # from the origin.
    member default_root_object : ::String, "defaultRootObject"

    # An array of objects that describe the custom error responses for the
    # distribution. With a custom error response, you can specify the page
    # to return when the origin responds with a given HTTP error code. You
    # can also specify the HTTP status code to send to the viewer.
    member custom_error_responses : ::Array(AWS::Lightsail::DistributionCustomErrorResponse), "customErrorResponses"

    # Specifies whether to enable Web Application Firewall (WAF) for the
    # distribution. WAF inspects viewer requests and blocks requests that
    # match the WAF rule groups that you enable.
    #
    # When you enable WAF without specifying the `wafRules` parameter, the
    # distribution has no WAF rule groups enabled and doesn't block any
    # requests.
    #
    # **Note:**
    #
    # WAF is available only for distributions that use the `medium_1_0` or
    # `large_1_0` bundle.
    #
    # Setting this parameter to `false` disables WAF for the distribution
    # and removes its WAF rule groups. You must enable the WAF rule groups
    # again if you enable WAF again.
    member enable_waf : ::Bool, "enableWaf"

    # An array of objects that describe the WAF rule groups to enable for
    # the distribution.
    #
    # The array that you specify replaces the existing WAF rule groups of
    # the distribution. To keep a WAF rule group enabled, include it in the
    # array. To disable all WAF rule groups, specify an empty array.
    #
    # You can specify this parameter only when WAF is enabled for the
    # distribution.
    #
    # The WAF rule groups that you can specify depend on the bundle of the
    # distribution:
    #
    # - `medium_1_0` – Supports the `AWSManagedRulesCommonRuleSet`,
    #   `AWSManagedRulesKnownBadInputsRuleSet`, and
    #   `AWSManagedRulesAnonymousIpList` rule groups.
    # - `large_1_0` – Supports the rule groups for `medium_1_0`, plus
    #   `AWSManagedRulesAdminProtectionRuleSet`,
    #   `AWSManagedRulesSQLiRuleSet`, `AWSManagedRulesLinuxRuleSet`,
    #   `AWSManagedRulesUnixRuleSet`, `AWSManagedRulesWindowsRuleSet`,
    #   `AWSManagedRulesPHPRuleSet`, `AWSManagedRulesWordPressRuleSet`,
    #   `AWSManagedRulesAmazonIpReputationList`,
    #   `AWSManagedRulesATPRuleSet`, `AWSManagedRulesACFPRuleSet`, and
    #   `AWSManagedRulesBotControlRuleSet` rule groups.
    member waf_rules : ::Array(AWS::Lightsail::WafRule), "wafRules"

    define_shape_methods
  end

  class UpdateDistributionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  class UpdateDomainEntryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain recordset to update.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # An array of key-value pairs containing information about the domain
    # entry.
    member domain_entry : AWS::Lightsail::DomainEntry, "domainEntry", required: true

    define_shape_methods
  end

  class UpdateDomainEntryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class UpdateInstanceMetadataOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the instance for which to update metadata parameters.
    member instance_name : ::String, "instanceName", required: true

    # The state of token usage for your instance metadata requests. If the
    # parameter is not specified in the request, the default state is
    # `optional`.
    #
    # If the state is `optional`, you can choose whether to retrieve
    # instance metadata with a signed token header on your request. If you
    # retrieve the IAM role credentials without a token, the version 1.0
    # role credentials are returned. If you retrieve the IAM role
    # credentials by using a valid signed token, the version 2.0 role
    # credentials are returned.
    #
    # If the state is `required`, you must send a signed token header with
    # all instance metadata retrieval requests. In this state, retrieving
    # the IAM role credential always returns the version 2.0 credentials.
    # The version 1.0 credentials are not available.
    member http_tokens : (AWS::Lightsail::HttpTokens | ::String), "httpTokens", converter: AWS::Lightsail::Converters::HttpTokens

    # Enables or disables the HTTP metadata endpoint on your instances. If
    # this parameter is not specified, the existing state is maintained.
    #
    # If you specify a value of `disabled`, you cannot access your instance
    # metadata.
    member http_endpoint : (AWS::Lightsail::HttpEndpoint | ::String), "httpEndpoint", converter: AWS::Lightsail::Converters::HttpEndpoint

    # The desired HTTP PUT response hop limit for instance metadata
    # requests. A larger number means that the instance metadata requests
    # can travel farther. If no parameter is specified, the existing state
    # is maintained.
    member http_put_response_hop_limit : ::Int32, "httpPutResponseHopLimit"

    # Enables or disables the IPv6 endpoint for the instance metadata
    # service. This setting applies only when the HTTP metadata endpoint is
    # enabled.
    #
    # **Note:**
    #
    # This parameter is available only for instances in the Europe
    # (Stockholm) Amazon Web Services Region (`eu-north-1`).
    member http_protocol_ipv6 : (AWS::Lightsail::HttpProtocolIpv6 | ::String), "httpProtocolIpv6", converter: AWS::Lightsail::Converters::HttpProtocolIpv6

    define_shape_methods
  end

  class UpdateInstanceMetadataOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  class UpdateLoadBalancerAttributeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the load balancer that you want to modify
    # (`my-load-balancer`.
    member load_balancer_name : ::String, "loadBalancerName", required: true

    # **Required.**
    # The name of the attribute you want to update.
    member attribute_name : (AWS::Lightsail::LoadBalancerAttributeName | ::String), "attributeName", converter: AWS::Lightsail::Converters::LoadBalancerAttributeName, required: true

    # **Required.**
    # The value that you want to specify for the attribute name.
    #
    # The following values are supported depending on what you specify for
    # the `attributeName` request parameter:
    #
    # - If you specify `HealthCheckPath` for the `attributeName` request
    #   parameter, then the `attributeValue` request parameter must be the
    #   path to ping on the target (for example, `/weather/us/wa/seattle`).
    # - If you specify `SessionStickinessEnabled` for the `attributeName`
    #   request parameter, then the `attributeValue` request parameter must
    #   be `true` to activate session stickiness or `false` to deactivate
    #   session stickiness.
    # - If you specify `SessionStickiness_LB_CookieDurationSeconds` for the
    #   `attributeName` request parameter, then the `attributeValue` request
    #   parameter must be an interger that represents the cookie duration in
    #   seconds.
    # - If you specify `HttpsRedirectionEnabled` for the `attributeName`
    #   request parameter, then the `attributeValue` request parameter must
    #   be `true` to activate HTTP to HTTPS redirection or `false` to
    #   deactivate HTTP to HTTPS redirection.
    # - If you specify `TlsPolicyName` for the `attributeName` request
    #   parameter, then the `attributeValue` request parameter must be the
    #   name of the TLS policy. Use the
    #   [GetLoadBalancerTlsPolicies](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetLoadBalancerTlsPolicies.html)
    #   action to get a list of TLS policy names that you can specify.
    member attribute_value : ::String, "attributeValue", required: true

    define_shape_methods
  end

  class UpdateLoadBalancerAttributeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class UpdateRelationalDatabaseParametersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your database for which to update parameters.
    member relational_database_name : ::String, "relationalDatabaseName", required: true

    # **Required.**
    # The database parameters to update.
    member parameters : ::Array(AWS::Lightsail::RelationalDatabaseParameter), "parameters", required: true

    define_shape_methods
  end

  class UpdateRelationalDatabaseParametersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class UpdateRelationalDatabaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your Lightsail database resource to update.
    member relational_database_name : ::String, "relationalDatabaseName", required: true

    # The password for the master user. The password can include any
    # printable ASCII character except "/", """, or "@".
    #
    # My**SQL**
    #
    # Constraints: Must contain from 8 to 41 characters.
    #
    # **PostgreSQL**
    #
    # Constraints: Must contain from 8 to 128 characters.
    member master_user_password : ::String, "masterUserPassword"

    # When `true`, the master user password is changed to a new strong
    # password generated by Lightsail.
    #
    # Use the `get relational database master user password` operation to
    # get the new password.
    member rotate_master_user_password : ::Bool, "rotateMasterUserPassword"

    # The daily time range during which automated backups are created for
    # your database if automated backups are enabled.
    #
    # Constraints:
    #
    # - Must be in the `hh24:mi-hh24:mi` format. Example: `16:00-16:30`
    # - Specified in Coordinated Universal Time (UTC).
    # - Must not conflict with the preferred maintenance window.
    # - Must be at least 30 minutes.
    member preferred_backup_window : ::String, "preferredBackupWindow"

    # The weekly time range during which system maintenance can occur on
    # your database.
    #
    # The default is a 30-minute window selected at random from an 8-hour
    # block of time for each Amazon Web Services Region, occurring on a
    # random day of the week.
    #
    # Constraints:
    #
    # - Must be in the `ddd:hh24:mi-ddd:hh24:mi` format.
    # - Valid days: Mon, Tue, Wed, Thu, Fri, Sat, Sun.
    # - Must be at least 30 minutes.
    # - Specified in Coordinated Universal Time (UTC).
    # - Example: `Tue:17:00-Tue:17:30`
    member preferred_maintenance_window : ::String, "preferredMaintenanceWindow"

    # When `true`, enables automated backup retention for your database.
    #
    # Updates are applied during the next maintenance window because this
    # can result in an outage.
    member enable_backup_retention : ::Bool, "enableBackupRetention"

    # When `true`, disables automated backup retention for your database.
    #
    # Disabling backup retention deletes all automated database backups.
    # Before disabling this, you may want to create a snapshot of your
    # database using the `create relational database snapshot` operation.
    #
    # Updates are applied during the next maintenance window because this
    # can result in an outage.
    member disable_backup_retention : ::Bool, "disableBackupRetention"

    # Specifies the accessibility options for your database. A value of
    # `true` specifies a database that is available to resources outside of
    # your Lightsail account. A value of `false` specifies a database that
    # is available only to your Lightsail resources in the same region as
    # your database.
    member publicly_accessible : ::Bool, "publiclyAccessible"

    # When `true`, applies changes immediately. When `false`, applies
    # changes during the preferred maintenance window. Some changes may
    # cause an outage.
    #
    # Default: `false`
    member apply_immediately : ::Bool, "applyImmediately"

    # Indicates the certificate that needs to be associated with the
    # database.
    member ca_certificate_identifier : ::String, "caCertificateIdentifier"

    # This parameter is used to update the major version of the database.
    # Enter the `blueprintId` for the major version that you want to update
    # to.
    #
    # Use the
    # [GetRelationalDatabaseBlueprints](https://docs.aws.amazon.com/lightsail/2016-11-28/api-reference/API_GetRelationalDatabaseBlueprints.html)
    # action to get a list of available blueprint IDs.
    member relational_database_blueprint_id : ::String, "relationalDatabaseBlueprintId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " relational_database_name="
      @relational_database_name.inspect(io)
      io << ", master_user_password="
      io << "[REDACTED]"
      io << ", rotate_master_user_password="
      @rotate_master_user_password.inspect(io)
      io << ", preferred_backup_window="
      @preferred_backup_window.inspect(io)
      io << ", preferred_maintenance_window="
      @preferred_maintenance_window.inspect(io)
      io << ", enable_backup_retention="
      @enable_backup_retention.inspect(io)
      io << ", disable_backup_retention="
      @disable_backup_retention.inspect(io)
      io << ", publicly_accessible="
      @publicly_accessible.inspect(io)
      io << ", apply_immediately="
      @apply_immediately.inspect(io)
      io << ", ca_certificate_identifier="
      @ca_certificate_identifier.inspect(io)
      io << ", relational_database_blueprint_id="
      @relational_database_blueprint_id.inspect(io)
      io << ">"
    end
  end

  class UpdateRelationalDatabaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that describe the result of the action, such as
    # the status of the request, the timestamp of the request, and the
    # resources affected by the request.
    member operations : ::Array(AWS::Lightsail::Operation), "operations"

    define_shape_methods
  end

  class UpdateSubdomainAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The subdomain to update (for example, `mysite` or `blog.mysite`), not
    # its web address.
    member subdomain_name : ::String, "subdomainName", required: true

    # **Required.**
    # The association change to make.
    #
    # The following actions are possible:
    #
    # - `ASSOCIATE` – Associates the subdomain with the resource that you
    #   specify in the `targetResourceArn` parameter. The subdomain must be
    #   in the `UNATTACHED` state.
    # - `DISASSOCIATE` – Disassociates the subdomain from its current
    #   resource. The subdomain must be in the `ATTACHED` state.
    # - `TRANSFER` – Moves the subdomain from its current resource to the
    #   resource that you specify in the `targetResourceArn` parameter. The
    #   subdomain must be in the `ATTACHED` state. You can transfer each
    #   subdomain only once in a 24-hour period.
    member action : (AWS::Lightsail::SubdomainAssociationAction | ::String), "action", converter: AWS::Lightsail::Converters::SubdomainAssociationAction, required: true

    # The Amazon Resource Name (ARN) of the resource to associate the
    # subdomain with. The resource must be in your account.
    #
    # This parameter is required when the `action` is `ASSOCIATE` or
    # `TRANSFER`. It's ignored when the `action` is `DISASSOCIATE`.
    member target_resource_arn : ::String, "targetResourceArn"

    define_shape_methods
  end

  class UpdateSubdomainAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the subdomain that was updated.
    member subdomain : AWS::Lightsail::Subdomain, "subdomain"

    # An object that describes the result of the action, such as the status
    # of the request, the timestamp of the request, and the resources
    # affected by the request.
    member operation : AWS::Lightsail::Operation, "operation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::ViewerMinimumTlsProtocolVersionEnum, ViewerMinimumTlsProtocolVersionEnum,
    {TlSv112016, "TLSv1.1_2016", ""},
    {TlSv122018, "TLSv1.2_2018", ""},
    {TlSv122019, "TLSv1.2_2019", ""},
    {TlSv122021, "TLSv1.2_2021", ""},
  )

  # Describes the configuration of the account creation fraud prevention Web
  # Application Firewall (WAF) rule group. The rule group inspects account
  # creation requests to your application.
  class WafAcfpConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content type of the request body of account creation requests.
    #
    # The following content types are possible:
    #
    # - `JSON` – The request body is in JSON format.
    # - `FORM_ENCODED` – The request body is form encoded.
    member payload_type : (AWS::Lightsail::WafPayloadTypeEnum | ::String), "payloadType", converter: AWS::Lightsail::Converters::WafPayloadTypeEnum

    # The path of the endpoint that accepts completed account creation forms
    # (for example, `/signup/submit`). This endpoint must accept `POST`
    # requests.
    #
    # Constraints:
    #
    # - Must start with a forward slash (`/`).
    # - Must contain from 1 to 256 characters.
    member creation_path : ::String, "creationPath"

    # The path of the page that displays the account creation form (for
    # example, `/signup`).
    #
    # Constraints:
    #
    # - Must start with a forward slash (`/`).
    # - Must contain from 1 to 256 characters.
    member registration_page_path : ::String, "registrationPagePath"

    # An object that describes the HTTP status codes that your application
    # returns for successful and failed account creation attempts.
    member response_inspection : AWS::Lightsail::WafResponseInspection, "responseInspection"

    define_shape_methods
  end

  # Describes the configuration of the account takeover prevention Web
  # Application Firewall (WAF) rule group. The rule group inspects login
  # requests to the login path of your application.
  class WafAtpConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The path of the login endpoint of your application (for example,
    # `/login`). Login paths that start with the path that you specify are a
    # match.
    #
    # Constraints:
    #
    # - Must start with a forward slash (`/`).
    # - Must contain from 1 to 256 characters.
    member login_path : ::String, "loginPath"

    # The content type of the request body of login requests.
    #
    # The following content types are possible:
    #
    # - `JSON` – The request body is in JSON format.
    # - `FORM_ENCODED` – The request body is form encoded.
    member payload_type : (AWS::Lightsail::WafPayloadTypeEnum | ::String), "payloadType", converter: AWS::Lightsail::Converters::WafPayloadTypeEnum

    # The name of the field in the request body that contains the username
    # (for example, `/username` for `JSON` or `username` for
    # `FORM_ENCODED`).
    #
    # Constraints:
    #
    # - For a `JSON` payload, must be a JSON pointer that starts with a
    #   forward slash (`/`).
    # - Must contain from 1 to 512 characters.
    member username_field : ::String, "usernameField"

    # The name of the field in the request body that contains the password
    # (for example, `/password` for `JSON` or `password` for
    # `FORM_ENCODED`).
    #
    # Constraints:
    #
    # - For a `JSON` payload, must be a JSON pointer that starts with a
    #   forward slash (`/`).
    # - Must contain from 1 to 512 characters.
    member password_field : ::String, "passwordField"

    # An object that describes the HTTP status codes that your application
    # returns for successful and failed login attempts.
    member response_inspection : AWS::Lightsail::WafResponseInspection, "responseInspection"

    define_shape_methods
  end

  # Describes the configuration of the bot control Web Application Firewall
  # (WAF) rule group.
  class WafBotControlConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The inspection level of the bot control rule group.
    #
    # The following inspection levels are possible:
    #
    # - `COMMON` – Detects a variety of bots that identify themselves,
    #   such as web scraping frameworks, search engines, and automated
    #   browsers.
    # - `TARGETED` – Includes the `COMMON` protections, and adds detection
    #   for sophisticated bots that don't identify themselves. This level
    #   uses rate limiting, CAPTCHA, and background browser challenges.
    member inspection_level : (AWS::Lightsail::WafInspectionLevelEnum | ::String), "inspectionLevel", converter: AWS::Lightsail::Converters::WafInspectionLevelEnum

    define_shape_methods
  end

  # Describes the Web Application Firewall (WAF) configuration of a
  # Lightsail distribution.
  class WafConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether WAF is enabled for the distribution.
    member is_waf_enabled : ::Bool, "isWafEnabled"

    # An array of objects that describe the WAF rule groups enabled for the
    # distribution.
    member waf_rules : ::Array(AWS::Lightsail::WafRule), "wafRules"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::WafInspectionLevelEnum, WafInspectionLevelEnum,
    {Common, "COMMON", ""},
    {Targeted, "TARGETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Lightsail::WafPayloadTypeEnum, WafPayloadTypeEnum,
    {Json, "JSON", ""},
    {FormEncoded, "FORM_ENCODED", ""},
  )

  # Describes the HTTP status codes that your application returns to
  # indicate successful and failed attempts. The Web Application Firewall
  # (WAF) rule group uses these status codes to track successful and failed
  # attempts.
  class WafResponseInspection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The HTTP status codes that indicate a successful attempt (for example,
    # `200`).
    #
    # Constraints:
    #
    # - Must contain from 1 to 10 status codes.
    # - Each status code must be from `0` to `999`.
    # - Can't contain a status code that is also in `failureCodes`.
    member success_codes : ::Array(::Int32), "successCodes"

    # The HTTP status codes that indicate a failed attempt (for example,
    # `401`).
    #
    # Constraints:
    #
    # - Must contain from 1 to 10 status codes.
    # - Each status code must be from `0` to `999`.
    # - Can't contain a status code that is also in `successCodes`.
    member failure_codes : ::Array(::Int32), "failureCodes"

    define_shape_methods
  end

  # Describes a Web Application Firewall (WAF) rule group for a Lightsail
  # distribution. A WAF rule group is a set of rules managed by AWS. The
  # rules inspect viewer requests and block requests that match them.
  class WafRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the WAF rule group (for example,
    # `AWSManagedRulesCommonRuleSet`).
    #
    # For the WAF rule groups that you can specify for each bundle, see the
    # `wafRules` parameter of the `CreateDistribution` action.
    member name : ::String, "name", required: true

    # An object that describes the configuration of the account takeover
    # prevention rule group.
    #
    # Constraints:
    #
    # - Define this parameter only when the `name` is
    #   `AWSManagedRulesATPRuleSet`.
    # - This parameter is required when the `name` is
    #   `AWSManagedRulesATPRuleSet`.
    member atp_config : AWS::Lightsail::WafAtpConfig, "atpConfig"

    # An object that describes the configuration of the account creation
    # fraud prevention rule group.
    #
    # Constraints:
    #
    # - Define this parameter only when the `name` is
    #   `AWSManagedRulesACFPRuleSet`.
    # - This parameter is required when the `name` is
    #   `AWSManagedRulesACFPRuleSet`.
    member acfp_config : AWS::Lightsail::WafAcfpConfig, "acfpConfig"

    # An object that describes the configuration of the bot control rule
    # group.
    #
    # Constraints:
    #
    # - Define this parameter only when the `name` is
    #   `AWSManagedRulesBotControlRuleSet`.
    # - This parameter is required when the `name` is
    #   `AWSManagedRulesBotControlRuleSet`.
    member bot_control_config : AWS::Lightsail::WafBotControlConfig, "botControlConfig"

    define_shape_methods
  end
end
