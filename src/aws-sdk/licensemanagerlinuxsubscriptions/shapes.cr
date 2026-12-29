require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::LicenseManagerLinuxSubscriptions
  class DeregisterSubscriptionProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the subscription provider resource
    # to deregister.
    member subscription_provider_arn : ::String, "SubscriptionProviderArn", required: true

    define_shape_methods
  end

  class DeregisterSubscriptionProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A filter object that is used to return more specific results from a
  # describe operation. Filters can be used to match a set of resources by
  # specific criteria.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of name to filter by.
    member name : ::String, "Name"

    # One or more values for the name to filter by.
    member values : ::Array(::String), "Values"

    # An operator for filtering results.
    member operator : (AWS::LicenseManagerLinuxSubscriptions::Operator | ::String), "Operator", converter: AWS::LicenseManagerLinuxSubscriptions::Converters::Operator

    define_shape_methods
  end

  class GetRegisteredSubscriptionProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the BYOL registration resource to
    # get details for.
    member subscription_provider_arn : ::String, "SubscriptionProviderArn", required: true

    define_shape_methods
  end

  class GetRegisteredSubscriptionProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the BYOL registration resource
    # specified in the request.
    member subscription_provider_arn : ::String, "SubscriptionProviderArn"

    # The subscription provider for the BYOL registration resource specified
    # 			in the request.
    member subscription_provider_source : (AWS::LicenseManagerLinuxSubscriptions::SubscriptionProviderSource | ::String), "SubscriptionProviderSource", converter: AWS::LicenseManagerLinuxSubscriptions::Converters::SubscriptionProviderSource

    # The Amazon Resource Name (ARN) of the third-party access secret stored
    # in Secrets Manager for the BYOL 			registration resource specified in
    # the request.
    member secret_arn : ::String, "SecretArn"

    # The status of the Linux subscription provider access token from the
    # last 			successful subscription data request.
    member subscription_provider_status : (AWS::LicenseManagerLinuxSubscriptions::SubscriptionProviderStatus | ::String), "SubscriptionProviderStatus", converter: AWS::LicenseManagerLinuxSubscriptions::Converters::SubscriptionProviderStatus

    # The detailed message from your subscription provider token status.
    member subscription_provider_status_message : ::String, "SubscriptionProviderStatusMessage"

    # The timestamp from the last time License Manager retrieved
    # subscription details 			from your registered third-party Linux
    # subscription provider.
    member last_successful_data_retrieval_time : ::String, "LastSuccessfulDataRetrievalTime"

    define_shape_methods
  end

  class GetServiceSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetServiceSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists if discovery has been enabled for Linux subscriptions.
    member linux_subscriptions_discovery : (AWS::LicenseManagerLinuxSubscriptions::LinuxSubscriptionsDiscovery | ::String), "LinuxSubscriptionsDiscovery", converter: AWS::LicenseManagerLinuxSubscriptions::Converters::LinuxSubscriptionsDiscovery

    # Lists the settings defined for Linux subscriptions discovery. The
    # settings include if Organizations integration has been enabled, and
    # which Regions data will be aggregated from.
    member linux_subscriptions_discovery_settings : AWS::LicenseManagerLinuxSubscriptions::LinuxSubscriptionsDiscoverySettings, "LinuxSubscriptionsDiscoverySettings"

    # Indicates the status of Linux subscriptions settings being applied.
    member status : (AWS::LicenseManagerLinuxSubscriptions::Status | ::String), "Status", converter: AWS::LicenseManagerLinuxSubscriptions::Converters::Status

    # A message which details the Linux subscriptions service settings
    # current status.
    member status_message : ::Hash(::String, ::String), "StatusMessage"

    # The Region in which License Manager displays the aggregated data for
    # Linux subscriptions.
    member home_regions : ::Array(::String), "HomeRegions"

    define_shape_methods
  end

  # Details discovered information about a running instance using Linux
  # subscriptions.
  class Instance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The AMI ID used to launch the instance.
    member ami_id : ::String, "AmiId"

    # The instance ID of the resource.
    member instance_id : ::String, "InstanceID"

    # The instance type of the resource.
    member instance_type : ::String, "InstanceType"

    # The account ID which owns the instance.
    member account_id : ::String, "AccountID"

    # The status of the instance.
    member status : ::String, "Status"

    # The Region the instance is running in.
    member region : ::String, "Region"

    # The usage operation of the instance. For more information, see For
    # more information, see [Usage operation
    # values](https://docs.aws.amazon.com/license-manager/latest/userguide/linux-subscriptions-usage-operation.html)
    # in the *License Manager User Guide*.
    member usage_operation : ::String, "UsageOperation"

    # The product code for the instance. For more information, see [Usage
    # operation
    # values](https://docs.aws.amazon.com/license-manager/latest/userguide/linux-subscriptions-usage-operation.html)
    # in the *License Manager User Guide* .
    member product_code : ::Array(::String), "ProductCode"

    # The time in which the last discovery updated the instance details.
    member last_updated_time : ::String, "LastUpdatedTime"

    # The name of the license subscription that the instance uses.
    member subscription_name : ::String, "SubscriptionName"

    # The operating system software version that runs on your instance.
    member os_version : ::String, "OsVersion"

    # The timestamp when you registered the third-party Linux subscription
    # 			provider for the subscription that the instance uses.
    member subscription_provider_create_time : ::String, "SubscriptionProviderCreateTime"

    # The timestamp from the last time that the instance synced with the
    # registered 			third-party Linux subscription provider.
    member subscription_provider_update_time : ::String, "SubscriptionProviderUpdateTime"

    # Indicates that you have two different license subscriptions for 			the
    # same software on your instance.
    member dual_subscription : ::String, "DualSubscription"

    # Indicates that your instance uses a BYOL license subscription from
    # 			a third-party Linux subscription provider that you've registered
    # with License Manager.
    member registered_with_subscription_provider : ::String, "RegisteredWithSubscriptionProvider"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An exception occurred with the service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManagerLinuxSubscriptions::LinuxSubscriptionsDiscovery, LinuxSubscriptionsDiscovery,
    {Enabled, "Enabled", "Enabled LinuxSubscriptionsDiscovery"},
    {Disabled, "Disabled", "Disabled LinuxSubscriptionsDiscovery"},
  )

  # Lists the settings defined for discovering Linux subscriptions.
  class LinuxSubscriptionsDiscoverySettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Regions in which to discover data for Linux subscriptions.
    member source_regions : ::Array(::String), "SourceRegions", required: true

    # **Required.**
    # Details if you have enabled resource discovery across your accounts in
    # Organizations.
    member organization_integration : (AWS::LicenseManagerLinuxSubscriptions::OrganizationIntegration | ::String), "OrganizationIntegration", converter: AWS::LicenseManagerLinuxSubscriptions::Converters::OrganizationIntegration, required: true

    define_shape_methods
  end

  # NextToken length limit is half of ddb accepted limit. Increase this
  # limit if parameters in request increases.
  class ListLinuxSubscriptionInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of structures that you can use to filter the results by your
    # specified criteria. 	For example, you can specify `Region` in the
    # `Name`, with the 	`contains` operator to list all subscriptions that
    # match a partial string in the 	`Value`, such as `us-west`.
    #
    # For each filter, you can specify one of the following values for the
    # `Name` key 	to streamline results:
    #
    # - `AccountID`
    # - `AmiID`
    # - `DualSubscription`
    # - `InstanceID`
    # - `InstanceType`
    # - `ProductCode`
    # - `Region`
    # - `Status`
    # - `UsageOperation`
    #
    # For each filter, you can use one of the following `Operator` values to
    # 		define the behavior of the filter:
    #
    # - `contains`
    # - `equals`
    # - `Notequal`
    member filters : ::Array(AWS::LicenseManagerLinuxSubscriptions::Filter), "Filters"

    # The maximum items to return in a request.
    member max_results : ::Int32, "MaxResults"

    # A token to specify where to start paginating. This 	is the nextToken
    # from a previously truncated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLinuxSubscriptionInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array that contains instance objects.
    member instances : ::Array(AWS::LicenseManagerLinuxSubscriptions::Instance), "Instances"

    # The next token used for paginated responses. When this 	field isn't
    # empty, there are additional elements that the service hasn't 	included
    # in this request. Use this token with the next request to retrieve
    # 	additional objects.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # NextToken length limit is half of ddb accepted limit. Increase this
  # limit if parameters in request increases.
  class ListLinuxSubscriptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of structures that you can use to filter the results to those
    # that match one or more sets of key-value pairs that you specify. For
    # example, you can filter by the name of `Subscription` with an optional
    # operator to see subscriptions that match, partially match, or don't
    # match a certain subscription's name.
    #
    # The valid names for this filter are:
    #
    # - `Subscription`
    #
    # The valid Operators for this filter are:
    #
    # - `contains`
    # - `equals`
    # - `Notequal`
    member filters : ::Array(AWS::LicenseManagerLinuxSubscriptions::Filter), "Filters"

    # The maximum items to return in a request.
    member max_results : ::Int32, "MaxResults"

    # A token to specify where to start paginating. This 	is the nextToken
    # from a previously truncated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLinuxSubscriptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array that contains subscription objects.
    member subscriptions : ::Array(AWS::LicenseManagerLinuxSubscriptions::Subscription), "Subscriptions"

    # The next token used for paginated responses. When this 	field isn't
    # empty, there are additional elements that the service hasn't 	included
    # in this request. Use this token with the next request to retrieve
    # 	additional objects.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRegisteredSubscriptionProvidersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To filter your results, specify which subscription providers to return
    # 			in the list.
    member subscription_provider_sources : ::Array((AWS::LicenseManagerLinuxSubscriptions::SubscriptionProviderSource | ::String)), "SubscriptionProviderSources", converter: ::JSON::ArrayConverter(AWS::LicenseManagerLinuxSubscriptions::Converters::SubscriptionProviderSource)

    # The maximum items to return in a request.
    member max_results : ::Int32, "MaxResults"

    # A token to specify where to start paginating. This 	is the nextToken
    # from a previously truncated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRegisteredSubscriptionProvidersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of BYOL registration resources that fit the criteria 			you
    # specified in the request.
    member registered_subscription_providers : ::Array(AWS::LicenseManagerLinuxSubscriptions::RegisteredSubscriptionProvider), "RegisteredSubscriptionProviders"

    # The next token used for paginated responses. When this 	field isn't
    # empty, there are additional elements that the service hasn't 	included
    # in this request. Use this token with the next request to retrieve
    # 	additional objects.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which to list
    # metadata tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metadata tags for the requested resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManagerLinuxSubscriptions::Operator, Operator,
    {Equal, "Equal", "Equal operator"},
    {NotEqual, "NotEqual", "Not equal operator"},
    {Contains, "Contains", "Contains operator"},
  )

  ::AWS::Core.define_aws_enum(::AWS::LicenseManagerLinuxSubscriptions::OrganizationIntegration, OrganizationIntegration,
    {Enabled, "Enabled", "Enabled OrganizationIntegration"},
    {Disabled, "Disabled", "Disabled OrganizationIntegration"},
  )

  class RegisterSubscriptionProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The supported Linux subscription provider to register.
    member subscription_provider_source : (AWS::LicenseManagerLinuxSubscriptions::SubscriptionProviderSource | ::String), "SubscriptionProviderSource", converter: AWS::LicenseManagerLinuxSubscriptions::Converters::SubscriptionProviderSource, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the secret where you've stored your
    # subscription provider's access token. For 			RHEL subscriptions
    # managed through the Red Hat Subscription Manager (RHSM), the secret
    # contains 			your Red Hat Offline token.
    member secret_arn : ::String, "SecretArn", required: true

    # The metadata tags to assign to your registered Linux subscription
    # provider 			resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " subscription_provider_source="
      @subscription_provider_source.inspect(io)
      io << ", secret_arn="
      @secret_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RegisterSubscriptionProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Linux subscription provider that you registered.
    member subscription_provider_source : (AWS::LicenseManagerLinuxSubscriptions::SubscriptionProviderSource | ::String), "SubscriptionProviderSource", converter: AWS::LicenseManagerLinuxSubscriptions::Converters::SubscriptionProviderSource

    # The Amazon Resource Name (ARN) of the Linux subscription provider
    # resource that you registered.
    member subscription_provider_arn : ::String, "SubscriptionProviderArn"

    # Indicates the status of the registration action for the Linux
    # subscription provider 			that you requested.
    member subscription_provider_status : (AWS::LicenseManagerLinuxSubscriptions::SubscriptionProviderStatus | ::String), "SubscriptionProviderStatus", converter: AWS::LicenseManagerLinuxSubscriptions::Converters::SubscriptionProviderStatus

    define_shape_methods
  end

  # A third-party provider for operating system (OS) platform software and
  # license 			subscriptions, such as Red Hat. When you register a
  # third-party Linux subscription 			provider, License Manager can get
  # subscription data from the registered provider.
  class RegisteredSubscriptionProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Linux subscription provider
    # resource that you registered.
    member subscription_provider_arn : ::String, "SubscriptionProviderArn"

    # A supported third-party Linux subscription provider. License Manager
    # currently supports 			Red Hat subscriptions.
    member subscription_provider_source : (AWS::LicenseManagerLinuxSubscriptions::SubscriptionProviderSource | ::String), "SubscriptionProviderSource", converter: AWS::LicenseManagerLinuxSubscriptions::Converters::SubscriptionProviderSource

    # The Amazon Resource Name (ARN) of the Secrets Manager secret that
    # stores your registered Linux subscription provider 			access token.
    # For RHEL account subscriptions, this is the offline token.
    member secret_arn : ::String, "SecretArn"

    # Indicates the status of your registered Linux subscription provider
    # access token 			from the last time License Manager retrieved
    # subscription data. For RHEL account subscriptions, 			this is the
    # status of the offline token.
    member subscription_provider_status : (AWS::LicenseManagerLinuxSubscriptions::SubscriptionProviderStatus | ::String), "SubscriptionProviderStatus", converter: AWS::LicenseManagerLinuxSubscriptions::Converters::SubscriptionProviderStatus

    # A detailed message that's associated with your BYOL subscription
    # 			provider token status.
    member subscription_provider_status_message : ::String, "SubscriptionProviderStatusMessage"

    # The timestamp from the last time that License Manager accessed
    # third-party subscription data 			for your account from your registered
    # Linux subscription provider.
    member last_successful_data_retrieval_time : ::String, "LastSuccessfulDataRetrievalTime"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Unable to find the requested Amazon Web Services resource.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManagerLinuxSubscriptions::Status, Status,
    {InProgress, "InProgress", "InProgress status"},
    {Completed, "Completed", "Completed status"},
    {Successful, "Successful", "Successful status"},
    {Failed, "Failed", "Failed status"},
  )

  # An object which details a discovered Linux subscription.
  class Subscription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the subscription.
    member name : ::String, "Name"

    # The type of subscription. The type can be subscription-included with
    # Amazon EC2, Bring Your Own Subscription model (BYOS), or from the
    # Amazon Web Services Marketplace. Certain subscriptions may use
    # licensing from the Amazon Web Services Marketplace as well as OS
    # licensing from Amazon EC2 or BYOS.
    member type_ : ::String, "Type"

    # The total amount of running instances using this subscription.
    member instance_count : ::Int64, "InstanceCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManagerLinuxSubscriptions::SubscriptionProviderSource, SubscriptionProviderSource,
    {RedHat, "RedHat", "RedHat subscription provider namespace"},
  )

  ::AWS::Core.define_aws_enum(::AWS::LicenseManagerLinuxSubscriptions::SubscriptionProviderStatus, SubscriptionProviderStatus,
    {Active, "ACTIVE", "ACTIVE status"},
    {Invalid, "INVALID", "INVALID status"},
    {Pending, "PENDING", "PENDING status"},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services resource to
    # which to add the specified 			metadata tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The metadata tags to assign to the Amazon Web Services resource. Tags
    # are 			formatted as key value pairs.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services resource to
    # remove the metadata tags from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of metadata tag keys to remove from the requested 			resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tag_keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateServiceSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Describes if the discovery of Linux subscriptions is enabled.
    member linux_subscriptions_discovery : (AWS::LicenseManagerLinuxSubscriptions::LinuxSubscriptionsDiscovery | ::String), "LinuxSubscriptionsDiscovery", converter: AWS::LicenseManagerLinuxSubscriptions::Converters::LinuxSubscriptionsDiscovery, required: true

    # **Required.**
    # The settings defined for Linux subscriptions discovery. The settings
    # include if Organizations integration has been enabled, and which
    # Regions data will be aggregated from.
    member linux_subscriptions_discovery_settings : AWS::LicenseManagerLinuxSubscriptions::LinuxSubscriptionsDiscoverySettings, "LinuxSubscriptionsDiscoverySettings", required: true

    # Describes if updates are allowed to the service settings for Linux
    # subscriptions. If you allow updates, you can aggregate Linux
    # subscription data in more than one home Region.
    member allow_update : ::Bool, "AllowUpdate"

    define_shape_methods
  end

  class UpdateServiceSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists if discovery has been enabled for Linux subscriptions.
    member linux_subscriptions_discovery : (AWS::LicenseManagerLinuxSubscriptions::LinuxSubscriptionsDiscovery | ::String), "LinuxSubscriptionsDiscovery", converter: AWS::LicenseManagerLinuxSubscriptions::Converters::LinuxSubscriptionsDiscovery

    # The settings defined for Linux subscriptions discovery. The settings
    # include if Organizations integration has been enabled, and which
    # Regions data will be aggregated from.
    member linux_subscriptions_discovery_settings : AWS::LicenseManagerLinuxSubscriptions::LinuxSubscriptionsDiscoverySettings, "LinuxSubscriptionsDiscoverySettings"

    # Indicates the status of Linux subscriptions settings being applied.
    member status : (AWS::LicenseManagerLinuxSubscriptions::Status | ::String), "Status", converter: AWS::LicenseManagerLinuxSubscriptions::Converters::Status

    # A message which details the Linux subscriptions service settings
    # current status.
    member status_message : ::Hash(::String, ::String), "StatusMessage"

    # The Region in which License Manager displays the aggregated data for
    # Linux subscriptions.
    member home_regions : ::Array(::String), "HomeRegions"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The provided input is not valid. Try your request again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
