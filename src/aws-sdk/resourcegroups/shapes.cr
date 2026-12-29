require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ResourceGroups
  # The Resource Groups settings for this Amazon Web Services account.
  class AccountSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The desired target status of the group lifecycle events feature. If
    member group_lifecycle_events_desired_status : (AWS::ResourceGroups::GroupLifecycleEventsDesiredStatus | ::String), "GroupLifecycleEventsDesiredStatus", converter: AWS::ResourceGroups::Converters::GroupLifecycleEventsDesiredStatus

    # The current status of the group lifecycle events feature.
    member group_lifecycle_events_status : (AWS::ResourceGroups::GroupLifecycleEventsStatus | ::String), "GroupLifecycleEventsStatus", converter: AWS::ResourceGroups::Converters::GroupLifecycleEventsStatus

    # The text of any error message occurs during an attempt to turn group
    # lifecycle events on or off.
    member group_lifecycle_events_status_message : ::String, "GroupLifecycleEventsStatusMessage"

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request includes one or more parameters that violate validation
  # rules.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "Message"
  end

  class CancelTagSyncTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon resource name (ARN) of the tag-sync task.
    member task_arn : ::String, "TaskArn", required: true

    define_shape_methods
  end

  class CreateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the group, which is the identifier of the group in other
    # operations. You can't change the name of a resource group after you
    # create it. A resource group name can consist of letters, numbers,
    # hyphens, periods, and underscores. The name cannot start with `AWS`,
    # `aws`, or any other possible capitalization; these are reserved. A
    # resource group name must be unique within each Amazon Web Services
    # Region in your Amazon Web Services account.
    member name : ::String, "Name", required: true

    # The description of the resource group. Descriptions can consist of
    # letters, numbers, hyphens, underscores, periods, and spaces.
    member description : ::String, "Description"

    # The resource query that determines which Amazon Web Services resources
    # are members of this group. For more information about resource
    # queries, see [Create a tag-based group in Resource
    # Groups](https://docs.aws.amazon.com/ARG/latest/userguide/gettingstarted-query.html#gettingstarted-query-cli-tag).
    #
    # **Note:**
    #
    # A resource group can contain either a `ResourceQuery` or a
    # `Configuration`, but not both.
    member resource_query : AWS::ResourceGroups::ResourceQuery, "ResourceQuery"

    # The tags to add to the group. A tag is key-value pair string.
    member tags : ::Hash(::String, ::String), "Tags"

    # A configuration associates the resource group with an Amazon Web
    # Services service and specifies how the service can interact with the
    # resources in the group. A configuration is an array of
    # GroupConfigurationItem elements. For details about the syntax of
    # service configurations, see [Service configurations for Resource
    # Groups](https://docs.aws.amazon.com/ARG/latest/APIReference/about-slg.html).
    #
    # **Note:**
    #
    # A resource group can contain either a `Configuration` or a
    # `ResourceQuery`, but not both.
    member configuration : ::Array(AWS::ResourceGroups::GroupConfigurationItem), "Configuration"

    # The critical rank of the application group on a scale of 1 to 10, with
    # a rank of 1 being the most critical, and a rank of 10 being least
    # critical.
    member criticality : ::Int32, "Criticality"

    # A name, email address or other identifier for the person or group who
    # is considered as the owner of this application group within your
    # organization.
    member owner : ::String, "Owner"

    # The name of the application group, which you can change at any time.
    member display_name : ::String, "DisplayName"

    define_shape_methods
  end

  class CreateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the resource group.
    member group : AWS::ResourceGroups::Group, "Group"

    # The resource query associated with the group. For more information
    # about resource queries, see [Create a tag-based group in Resource
    # Groups](https://docs.aws.amazon.com/ARG/latest/userguide/gettingstarted-query.html#gettingstarted-query-cli-tag).
    member resource_query : AWS::ResourceGroups::ResourceQuery, "ResourceQuery"

    # The tags associated with the group.
    member tags : ::Hash(::String, ::String), "Tags"

    # The service configuration associated with the resource group. For
    # details about the syntax of a service configuration, see [Service
    # configurations for Resource
    # Groups](https://docs.aws.amazon.com/ARG/latest/APIReference/about-slg.html).
    member group_configuration : AWS::ResourceGroups::GroupConfiguration, "GroupConfiguration"

    define_shape_methods
  end

  class DeleteGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Deprecated.** This field is deprecated, use Group instead.
    #
    # Deprecated - don't use this parameter. Use `Group` instead.
    member group_name : ::String, "GroupName"

    # The name or the Amazon resource name (ARN) of the resource group to
    # delete.
    member group : ::String, "Group"

    define_shape_methods
  end

  class DeleteGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A full description of the deleted resource group.
    member group : AWS::ResourceGroups::Group, "Group"

    define_shape_methods
  end

  # A resource that failed to be added to or removed from a group.
  class FailedResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon resource name (ARN) of the resource that failed to be added
    # or removed.
    member resource_arn : ::String, "ResourceArn"

    # The error message text associated with the failure.
    member error_message : ::String, "ErrorMessage"

    # The error code associated with the failure.
    member error_code : ::String, "ErrorCode"

    define_shape_methods
  end

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The caller isn't authorized to make the request. Check permissions.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "Message"
  end

  class GetAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current settings for the optional features in Resource Groups.
    member account_settings : AWS::ResourceGroups::AccountSettings, "AccountSettings"

    define_shape_methods
  end

  class GetGroupConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name or the Amazon resource name (ARN) of the resource group for
    # which you want to retrive the service configuration.
    member group : ::String, "Group"

    define_shape_methods
  end

  class GetGroupConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that describes the service configuration attached with the
    # specified group. For details about the service configuration syntax,
    # see [Service configurations for Resource
    # Groups](https://docs.aws.amazon.com/ARG/latest/APIReference/about-slg.html).
    member group_configuration : AWS::ResourceGroups::GroupConfiguration, "GroupConfiguration"

    define_shape_methods
  end

  class GetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Deprecated.** This field is deprecated, use Group instead.
    #
    # Deprecated - don't use this parameter. Use `Group` instead.
    member group_name : ::String, "GroupName"

    # The name or the Amazon resource name (ARN) of the resource group to
    # retrieve.
    member group : ::String, "Group"

    define_shape_methods
  end

  class GetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains the metadata details for the specified
    # resource group. Use GetGroupQuery and GetGroupConfiguration to get
    # those additional details of the resource group.
    member group : AWS::ResourceGroups::Group, "Group"

    define_shape_methods
  end

  class GetGroupQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Deprecated.** This field is deprecated, use Group instead.
    #
    # Don't use this parameter. Use `Group` instead.
    member group_name : ::String, "GroupName"

    # The name or the Amazon resource name (ARN) of the resource group to
    # query.
    member group : ::String, "Group"

    define_shape_methods
  end

  class GetGroupQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource query associated with the specified group. For more
    # information about resource queries, see [Create a tag-based group in
    # Resource
    # Groups](https://docs.aws.amazon.com/ARG/latest/userguide/gettingstarted-query.html#gettingstarted-query-cli-tag).
    member group_query : AWS::ResourceGroups::GroupQuery, "GroupQuery"

    define_shape_methods
  end

  class GetTagSyncTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon resource name (ARN) of the tag-sync task.
    member task_arn : ::String, "TaskArn", required: true

    define_shape_methods
  end

  class GetTagSyncTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon resource name (ARN) of the application group.
    member group_arn : ::String, "GroupArn"

    # The name of the application group.
    member group_name : ::String, "GroupName"

    # The Amazon resource name (ARN) of the tag-sync task.
    member task_arn : ::String, "TaskArn"

    # The tag key.
    member tag_key : ::String, "TagKey"

    # The tag value.
    member tag_value : ::String, "TagValue"

    member resource_query : AWS::ResourceGroups::ResourceQuery, "ResourceQuery"

    # The Amazon resource name (ARN) of the role assumed by Resource Groups
    # to tag and untag resources on your behalf.
    #
    # For more information about this role, review [Tag-sync required
    # permissions](https://docs.aws.amazon.com/servicecatalog/latest/arguide/app-tag-sync.html#tag-sync-role).
    member role_arn : ::String, "RoleArn"

    # The status of the tag-sync task.
    #
    # Valid values include:
    #
    # - `ACTIVE` - The tag-sync task is actively managing resources in the
    #   application by adding or removing the `awsApplication` tag from
    #   resources when they are tagged or untagged with the specified tag
    #   key-value pair.
    # - `ERROR` - The tag-sync task is not actively managing resources in
    #   the application. Review the `ErrorMessage` for more information
    #   about resolving the error.
    member status : (AWS::ResourceGroups::TagSyncTaskStatus | ::String), "Status", converter: AWS::ResourceGroups::Converters::TagSyncTaskStatus

    # The specific error message in cases where the tag-sync task status is
    # `ERROR`.
    member error_message : ::String, "ErrorMessage"

    # The timestamp of when the tag-sync task was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon resource name (ARN) of the resource group whose tags you
    # want to retrieve.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class GetTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # TheAmazon resource name (ARN) of the tagged resource group.
    member arn : ::String, "Arn"

    # The tags associated with the specified resource group.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # A resource group that contains Amazon Web Services resources. You can
  # assign resources to the group by associating either of the following
  # elements with the group:
  #
  # - ResourceQuery - Use a resource query to specify a set of tag keys and
  #   values. All resources in the same Amazon Web Services Region and
  #   Amazon Web Services account that have those keys with the same values
  #   are included in the group. You can add a resource query when you
  #   create the group, or later by using the PutGroupConfiguration
  #   operation.
  # - GroupConfiguration - Use a service configuration to associate the
  #   group with an Amazon Web Services service. The configuration specifies
  #   which resource types can be included in the group.
  class Group
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon resource name (ARN) of the resource group.
    member group_arn : ::String, "GroupArn", required: true

    # **Required.**
    # The name of the resource group.
    member name : ::String, "Name", required: true

    # The description of the resource group.
    member description : ::String, "Description"

    # The critical rank of the application group on a scale of 1 to 10, with
    # a rank of 1 being the most critical, and a rank of 10 being least
    # critical.
    member criticality : ::Int32, "Criticality"

    # A name, email address or other identifier for the person or group who
    # is considered as the owner of this application group within your
    # organization.
    member owner : ::String, "Owner"

    # The name of the application group, which you can change at any time.
    member display_name : ::String, "DisplayName"

    # A tag that defines the application group membership. This tag is only
    # supported for application groups.
    member application_tag : ::Hash(::String, ::String), "ApplicationTag"

    define_shape_methods
  end

  # A service configuration associated with a resource group. The
  # configuration options are determined by the Amazon Web Services service
  # that defines the `Type`, and specifies which resources can be included
  # in the group. You can add a service configuration when you create the
  # group by using CreateGroup, or later by using the PutGroupConfiguration
  # operation. For details about group service configuration syntax, see
  # [Service configurations for resource
  # groups](https://docs.aws.amazon.com/ARG/latest/APIReference/about-slg.html).
  class GroupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration currently associated with the group and in effect.
    member configuration : ::Array(AWS::ResourceGroups::GroupConfigurationItem), "Configuration"

    # If present, the new configuration that is in the process of being
    # applied to the group.
    member proposed_configuration : ::Array(AWS::ResourceGroups::GroupConfigurationItem), "ProposedConfiguration"

    # The current status of an attempt to update the group configuration.
    member status : (AWS::ResourceGroups::GroupConfigurationStatus | ::String), "Status", converter: AWS::ResourceGroups::Converters::GroupConfigurationStatus

    # If present, the reason why a request to update the group configuration
    # failed.
    member failure_reason : ::String, "FailureReason"

    define_shape_methods
  end

  # An item in a group configuration. A group service configuration can have
  # one or more items. For details about group service configuration syntax,
  # see [Service configurations for resource
  # groups](https://docs.aws.amazon.com/ARG/latest/APIReference/about-slg.html).
  class GroupConfigurationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the type of group configuration item. Each item must have a
    # unique value for `type`. For the list of types that you can specify
    # for a configuration item, see [Supported resource types and
    # parameters](https://docs.aws.amazon.com/ARG/latest/APIReference/about-slg.html#about-slg-types).
    member type_ : ::String, "Type", required: true

    # A collection of parameters for this group configuration item. For the
    # list of parameters that you can use with each configuration item type,
    # see [Supported resource types and
    # parameters](https://docs.aws.amazon.com/ARG/latest/APIReference/about-slg.html#about-slg-types).
    member parameters : ::Array(AWS::ResourceGroups::GroupConfigurationParameter), "Parameters"

    define_shape_methods
  end

  # A parameter for a group configuration item. For details about group
  # service configuration syntax, see [Service configurations for resource
  # groups](https://docs.aws.amazon.com/ARG/latest/APIReference/about-slg.html).
  class GroupConfigurationParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the group configuration parameter. For the list of
    # parameters that you can use with each configuration item type, see
    # [Supported resource types and
    # parameters](https://docs.aws.amazon.com/ARG/latest/APIReference/about-slg.html#about-slg-types).
    member name : ::String, "Name", required: true

    # The value or values to be used for the specified parameter. For the
    # list of values you can use with each parameter, see [Supported
    # resource types and
    # parameters](https://docs.aws.amazon.com/ARG/latest/APIReference/about-slg.html#about-slg-types).
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResourceGroups::GroupConfigurationStatus, GroupConfigurationStatus,
    {Updating, "UPDATING", ""},
    {UpdateComplete, "UPDATE_COMPLETE", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # A filter collection that you can use to restrict the results from a
  # `List` operation to only those you want to include.
  class GroupFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the filter. Filter names are case-sensitive.
    member name : (AWS::ResourceGroups::GroupFilterName | ::String), "Name", converter: AWS::ResourceGroups::Converters::GroupFilterName, required: true

    # **Required.**
    # One or more filter values. Allowed filter values vary by group filter
    # name, and are case-sensitive.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResourceGroups::GroupFilterName, GroupFilterName,
    {ResourceType, "resource-type", ""},
    {ConfigurationType, "configuration-type", ""},
    {Owner, "owner", ""},
    {DisplayName, "display-name", ""},
    {Criticality, "criticality", ""},
  )

  # The unique identifiers for a resource group.
  class GroupIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource group.
    member group_name : ::String, "GroupName"

    # The Amazon resource name (ARN) of the resource group.
    member group_arn : ::String, "GroupArn"

    # The description of the application group.
    member description : ::String, "Description"

    # The critical rank of the application group on a scale of 1 to 10, with
    # a rank of 1 being the most critical, and a rank of 10 being least
    # critical.
    member criticality : ::Int32, "Criticality"

    # A name, email address or other identifier for the person or group who
    # is considered as the owner of this group within your organization.
    member owner : ::String, "Owner"

    # The name of the application group, which you can change at any time.
    member display_name : ::String, "DisplayName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResourceGroups::GroupLifecycleEventsDesiredStatus, GroupLifecycleEventsDesiredStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ResourceGroups::GroupLifecycleEventsStatus, GroupLifecycleEventsStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Error, "ERROR", ""},
  )

  # A mapping of a query attached to a resource group that determines the
  # Amazon Web Services resources that are members of the group.
  class GroupQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the resource group that is associated with the specified
    # resource query.
    member group_name : ::String, "GroupName", required: true

    # **Required.**
    # The resource query that determines which Amazon Web Services resources
    # are members of the associated resource group.
    member resource_query : AWS::ResourceGroups::ResourceQuery, "ResourceQuery", required: true

    define_shape_methods
  end

  class GroupResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or the Amazon resource name (ARN) of the resource group to
    # add resources to.
    member group : ::String, "Group", required: true

    # **Required.**
    # The list of Amazon resource names (ARNs) of the resources to be added
    # to the group.
    member resource_arns : ::Array(::String), "ResourceArns", required: true

    define_shape_methods
  end

  class GroupResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of Amazon resource names (ARNs) of the resources that this
    # operation successfully added to the group.
    member succeeded : ::Array(::String), "Succeeded"

    # A list of Amazon resource names (ARNs) of any resources that this
    # operation failed to add to the group.
    member failed : ::Array(AWS::ResourceGroups::FailedResource), "Failed"

    # A list of Amazon resource names (ARNs) of any resources that this
    # operation is still in the process adding to the group. These pending
    # additions continue asynchronously. You can check the status of pending
    # additions by using the `ListGroupResources` operation, and checking
    # the `Resources` array in the response and the `Status` field of each
    # object in that array.
    member pending : ::Array(AWS::ResourceGroups::PendingResource), "Pending"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResourceGroups::GroupingStatus, GroupingStatus,
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Skipped, "SKIPPED", ""},
  )

  # The information about a grouping or ungrouping resource action.
  class GroupingStatusesItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon resource name (ARN) of a resource.
    member resource_arn : ::String, "ResourceArn"

    # Describes the resource grouping action with values of `GROUP` or
    # `UNGROUP`.
    member action : (AWS::ResourceGroups::GroupingType | ::String), "Action", converter: AWS::ResourceGroups::Converters::GroupingType

    # Describes the resource grouping status with values of `SUCCESS`,
    # `FAILED`, `IN_PROGRESS`, or `SKIPPED`.
    member status : (AWS::ResourceGroups::GroupingStatus | ::String), "Status", converter: AWS::ResourceGroups::Converters::GroupingStatus

    # A message that explains the `ErrorCode`.
    member error_message : ::String, "ErrorMessage"

    # Specifies the error code that was raised.
    member error_code : ::String, "ErrorCode"

    # A timestamp of when the status was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResourceGroups::GroupingType, GroupingType,
    {Group, "GROUP", ""},
    {Ungroup, "UNGROUP", ""},
  )

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal error occurred while processing the request. Try again
  # later.
  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload, message: message, message_key: "Message"
  end

  class ListGroupResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Deprecated.** This field is deprecated, use Group instead.
    #
    # **Important:**
    #
    # ***Deprecated - don't use this parameter. Use the `Group` request
    # field instead.***
    member group_name : ::String, "GroupName"

    # The name or the Amazon resource name (ARN) of the resource group.
    member group : ::String, "Group"

    # Filters, formatted as ResourceFilter objects, that you want to apply
    # to a `ListGroupResources` operation. Filters the results to include
    # only those of the specified resource types.
    #
    # - `resource-type` - Filter resources by their type. Specify up to five
    #   resource types in the format `AWS::ServiceCode::ResourceType`. For
    #   example, `AWS::EC2::Instance`, or `AWS::S3::Bucket`.
    #
    # When you specify a `resource-type` filter for `ListGroupResources`,
    # Resource Groups validates your filter resource types against the types
    # that are defined in the query associated with the group. For example,
    # if a group contains only S3 buckets because its query specifies only
    # that resource type, but your `resource-type` filter includes EC2
    # instances, AWS Resource Groups does not filter for EC2 instances. In
    # this case, a `ListGroupResources` request returns a
    # `BadRequestException` error with a message similar to the following:
    #
    # `The resource types specified as filters in the request are not
    # valid.`
    #
    # The error includes a list of resource types that failed the validation
    # because they are not part of the query associated with the group. This
    # validation doesn't occur when the group query specifies
    # `AWS::AllSupported`, because a group based on such a query can contain
    # any of the allowed resource types for the query type (tag-based or
    # Amazon CloudFront stack-based queries).
    member filters : ::Array(AWS::ResourceGroups::ResourceFilter), "Filters"

    # The total number of results that you want included on each page of the
    # response. If you do not include this parameter, it defaults to a value
    # that is specific to the operation. If additional items exist beyond
    # the maximum you specify, the `NextToken` response element is present
    # and has a value (is not null). Include that value as the `NextToken`
    # request parameter in the next call to the operation to get the next
    # part of the results. Note that the service might return fewer results
    # than the maximum even when there are more results available. You
    # should check `NextToken` after every operation to ensure that you
    # receive all of the results.
    member max_results : ::Int32, "MaxResults"

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value provided by a previous call's `NextToken` response to indicate
    # where the output should continue from.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A structure returned by the ListGroupResources operation that contains
  # identity and group membership status information for one of the
  # resources in the group.
  class ListGroupResourcesItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member identifier : AWS::ResourceGroups::ResourceIdentifier, "Identifier"

    # A structure that contains the status of this resource's membership in
    # the group.
    #
    # **Note:**
    #
    # This field is present in the response only if the group is of type
    # `AWS::EC2::HostManagement`.
    member status : AWS::ResourceGroups::ResourceStatus, "Status"

    define_shape_methods
  end

  class ListGroupResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of resources from which you can determine each resource's
    # identity, type, and group membership status.
    member resources : ::Array(AWS::ResourceGroups::ListGroupResourcesItem), "Resources"

    # **Deprecated.** This field is deprecated, use Resources instead.
    #
    # **Important:**
    #
    # **Deprecated - don't use this parameter. Use the `Resources` response
    # field instead.**
    member resource_identifiers : ::Array(AWS::ResourceGroups::ResourceIdentifier), "ResourceIdentifiers"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    # A list of `QueryError` objects. Each error contains an `ErrorCode` and
    # `Message`. Possible values for ErrorCode are
    # `CLOUDFORMATION_STACK_INACTIVE`, `CLOUDFORMATION_STACK_NOT_EXISTING`,
    # `CLOUDFORMATION_STACK_UNASSUMABLE_ROLE` and
    # `RESOURCE_TYPE_NOT_SUPPORTED`.
    member query_errors : ::Array(AWS::ResourceGroups::QueryError), "QueryErrors"

    define_shape_methods
  end

  # A filter name and value pair that is used to obtain more specific
  # results from the list of grouping statuses.
  class ListGroupingStatusesFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the filter. Filter names are case-sensitive.
    member name : (AWS::ResourceGroups::ListGroupingStatusesFilterName | ::String), "Name", converter: AWS::ResourceGroups::Converters::ListGroupingStatusesFilterName, required: true

    # **Required.**
    # One or more filter values. Allowed filter values vary by resource
    # filter name, and are case-sensitive.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResourceGroups::ListGroupingStatusesFilterName, ListGroupingStatusesFilterName,
    {Status, "status", ""},
    {ResourceArn, "resource-arn", ""},
  )

  class ListGroupingStatusesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application group identifier, expressed as an Amazon resource name
    # (ARN) or the application group name.
    member group : ::String, "Group", required: true

    # The maximum number of resources and their statuses returned in the
    # response.
    member max_results : ::Int32, "MaxResults"

    # The filter name and value pair that is used to return more specific
    # results from a list of resources.
    member filters : ::Array(AWS::ResourceGroups::ListGroupingStatusesFilter), "Filters"

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value provided by a previous call's `NextToken` response to indicate
    # where the output should continue from.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGroupingStatusesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application group identifier, expressed as an Amazon resource name
    # (ARN) or the application group name.
    member group : ::String, "Group"

    # Returns details about the grouping or ungrouping status of the
    # resources in the specified application group.
    member grouping_statuses : ::Array(AWS::ResourceGroups::GroupingStatusesItem), "GroupingStatuses"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters, formatted as GroupFilter objects, that you want to apply to a
    # `ListGroups` operation.
    #
    # - `resource-type` - Filter the results to include only those resource
    #   groups that have the specified resource type in their
    #   `ResourceTypeFilter`. For example, `AWS::EC2::Instance` would return
    #   any resource group with a `ResourceTypeFilter` that includes
    #   `AWS::EC2::Instance`.
    # - `configuration-type` - Filter the results to include only those
    #   groups that have the specified configuration types attached. The
    #   current supported values are:
    #   `AWS::ResourceGroups::ApplicationGroup`
    # - `AWS::AppRegistry::Application`
    # - `AWS::AppRegistry::ApplicationResourceGroup`
    # - `AWS::CloudFormation::Stack`
    # - `AWS::EC2::CapacityReservationPool`
    # - `AWS::EC2::HostManagement`
    # - `AWS::NetworkFirewall::RuleGroup`
    member filters : ::Array(AWS::ResourceGroups::GroupFilter), "Filters"

    # The total number of results that you want included on each page of the
    # response. If you do not include this parameter, it defaults to a value
    # that is specific to the operation. If additional items exist beyond
    # the maximum you specify, the `NextToken` response element is present
    # and has a value (is not null). Include that value as the `NextToken`
    # request parameter in the next call to the operation to get the next
    # part of the results. Note that the service might return fewer results
    # than the maximum even when there are more results available. You
    # should check `NextToken` after every operation to ensure that you
    # receive all of the results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value provided by a previous call's `NextToken` response to indicate
    # where the output should continue from.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of GroupIdentifier objects. Each identifier is an object that
    # contains both the `Name` and the `GroupArn`.
    member group_identifiers : ::Array(AWS::ResourceGroups::GroupIdentifier), "GroupIdentifiers"

    # **Deprecated.** This field is deprecated, use GroupIdentifiers
    # instead.
    #
    # **Important:**
    #
    # ***Deprecated - don't use this field. Use the `GroupIdentifiers`
    # response field instead.***
    member groups : ::Array(AWS::ResourceGroups::Group), "Groups"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Returns tag-sync tasks filtered by the Amazon resource name (ARN) or
  # name of a specified application group.
  class ListTagSyncTasksFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon resource name (ARN) of the application group.
    member group_arn : ::String, "GroupArn"

    # The name of the application group.
    member group_name : ::String, "GroupName"

    define_shape_methods
  end

  class ListTagSyncTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon resource name (ARN) or name of the application group for
    # which you want to return a list of tag-sync tasks.
    member filters : ::Array(AWS::ResourceGroups::ListTagSyncTasksFilter), "Filters"

    # The maximum number of results to be included in the response.
    member max_results : ::Int32, "MaxResults"

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value provided by a previous call's `NextToken` response to indicate
    # where the output should continue from.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagSyncTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tag-sync tasks and information about each task.
    member tag_sync_tasks : ::Array(AWS::ResourceGroups::TagSyncTaskItem), "TagSyncTasks"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct MethodNotAllowedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request uses an HTTP method that isn't allowed for the specified
  # resource.
  class MethodNotAllowedException < ServiceError
    json_error MethodNotAllowedExceptionPayload, message: message, message_key: "Message"
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more of the specified resources don't exist.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # A structure that identifies a resource that is currently pending
  # addition to the group as a member. Adding a resource to a resource group
  # happens asynchronously as a background task and this one isn't completed
  # yet.
  class PendingResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon resource name (ARN) of the resource that's in a pending
    # state.
    member resource_arn : ::String, "ResourceArn"

    define_shape_methods
  end

  class PutGroupConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name or Amazon resource name (ARN) of the resource group with the
    # configuration that you want to update.
    member group : ::String, "Group"

    # The new configuration to associate with the specified group. A
    # configuration associates the resource group with an Amazon Web
    # Services service and specifies how the service can interact with the
    # resources in the group. A configuration is an array of
    # GroupConfigurationItem elements.
    #
    # For information about the syntax of a service configuration, see
    # [Service configurations for Resource
    # Groups](https://docs.aws.amazon.com/ARG/latest/APIReference/about-slg.html).
    #
    # **Note:**
    #
    # A resource group can contain either a `Configuration` or a
    # `ResourceQuery`, but not both.
    member configuration : ::Array(AWS::ResourceGroups::GroupConfigurationItem), "Configuration"

    define_shape_methods
  end

  class PutGroupConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A two-part error structure that can occur in `ListGroupResources` or
  # `SearchResources`.
  class QueryError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the error code that was raised.
    member error_code : (AWS::ResourceGroups::QueryErrorCode | ::String), "ErrorCode", converter: AWS::ResourceGroups::Converters::QueryErrorCode

    # A message that explains the `ErrorCode`.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResourceGroups::QueryErrorCode, QueryErrorCode,
    {CloudformationStackInactive, "CLOUDFORMATION_STACK_INACTIVE", ""},
    {CloudformationStackNotExisting, "CLOUDFORMATION_STACK_NOT_EXISTING", ""},
    {CloudformationStackUnassumableRole, "CLOUDFORMATION_STACK_UNASSUMABLE_ROLE", ""},
    {ResourceTypeNotSupported, "RESOURCE_TYPE_NOT_SUPPORTED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ResourceGroups::QueryType, QueryType,
    {TagFilters10, "TAG_FILTERS_1_0", ""},
    {CloudformationStack10, "CLOUDFORMATION_STACK_1_0", ""},
  )

  # A filter name and value pair that is used to obtain more specific
  # results from a list of resources.
  class ResourceFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the filter. Filter names are case-sensitive.
    member name : (AWS::ResourceGroups::ResourceFilterName | ::String), "Name", converter: AWS::ResourceGroups::Converters::ResourceFilterName, required: true

    # **Required.**
    # One or more filter values. Allowed filter values vary by resource
    # filter name, and are case-sensitive.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResourceGroups::ResourceFilterName, ResourceFilterName,
    {ResourceType, "resource-type", ""},
  )

  # A structure that contains the ARN of a resource and its resource type.
  class ResourceIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon resource name (ARN) of a resource.
    member resource_arn : ::String, "ResourceArn"

    # The resource type of a resource, such as `AWS::EC2::Instance`.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The query you can use to define a resource group or a search for
  # resources. A `ResourceQuery` specifies both a query `Type` and a `Query`
  # string as JSON string objects. See the examples section for example JSON
  # strings. For more information about creating a resource group with a
  # resource query, see [Build queries and groups in Resource
  # Groups](https://docs.aws.amazon.com/ARG/latest/userguide/gettingstarted-query.html)
  # in the *Resource Groups User Guide*
  #
  # When you combine all of the elements together into a single string, any
  # double quotes that are embedded inside another double quote pair must be
  # escaped by preceding the embedded double quote with a backslash
  # character (\). For example, a complete `ResourceQuery` parameter must be
  # formatted like the following CLI parameter example:
  #
  # `--resource-query
  # '{"Type":"TAG_FILTERS_1_0","Query":"{\"ResourceTypeFilters\":[\"AWS::AllSupported\"],\"TagFilters\":[{\"Key\":\"Stage\",\"Values\":[\"Test\"]}]}"}'`
  #
  # In the preceding example, all of the double quote characters in the
  # value part of the `Query` element must be escaped because the value
  # itself is surrounded by double quotes. For more information, see
  # [Quoting
  # strings](https://docs.aws.amazon.com/cli/latest/userguide/cli-usage-parameters-quoting-strings.html)
  # in the *Command Line Interface User Guide*.
  #
  # For the complete list of resource types that you can use in the array
  # value for `ResourceTypeFilters`, see [Resources you can use with
  # Resource Groups and Tag
  # Editor](https://docs.aws.amazon.com/ARG/latest/userguide/supported-resources.html)
  # in the *Resource Groups User Guide*. For example:
  #
  # `"ResourceTypeFilters":["AWS::S3::Bucket", "AWS::EC2::Instance"]`
  class ResourceQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the query to perform. This can have one of two values:
    #
    # - *`CLOUDFORMATION_STACK_1_0:`* Specifies that you want the group to
    #   contain the members of an CloudFormation stack. The `Query` contains
    #   a `StackIdentifier` element with an Amazon resource name (ARN) for a
    #   CloudFormation stack.
    # - *`TAG_FILTERS_1_0:`* Specifies that you want the group to include
    #   resource that have tags that match the query.
    member type_ : (AWS::ResourceGroups::QueryType | ::String), "Type", converter: AWS::ResourceGroups::Converters::QueryType, required: true

    # **Required.**
    # The query that defines a group or a search. The contents depends on
    # the value of the `Type` element.
    #
    # - `ResourceTypeFilters` – Applies to all `ResourceQuery` objects of
    #   either `Type`. This element contains one of the following two items:
    #   The value `AWS::AllSupported`. This causes the ResourceQuery to
    #   match resources of any resource type that also match the query.
    # - A list (a JSON array) of resource type identifiers that limit the
    #   query to only resources of the specified types. For the complete
    #   list of resource types that you can use in the array value for
    #   `ResourceTypeFilters`, see [Resources you can use with Resource
    #   Groups and Tag
    #   Editor](https://docs.aws.amazon.com/ARG/latest/userguide/supported-resources.html)
    #   in the *Resource Groups User Guide*.
    #
    # Example: `"ResourceTypeFilters": ["AWS::AllSupported"]` or
    # `"ResourceTypeFilters": ["AWS::EC2::Instance", "AWS::S3::Bucket"]`
    #
    # `TagFilters` – applicable only if `Type` = `TAG_FILTERS_1_0`. The
    # `Query` contains a JSON string that represents a collection of simple
    # tag filters. The JSON string uses a syntax similar to the
    # `GetResources` operation, but uses only the `ResourceTypeFilters` and
    # `TagFilters` fields. If you specify more than one tag key, only
    # resources that match all tag keys, and at least one value of each
    # specified tag key, are returned in your query. If you specify more
    # than one value for a tag key, a resource matches the filter if it has
    # a tag key value that matches *any* of the specified values.
    #
    # For example, consider the following sample query for resources that
    # have two tags, `Stage` and `Version`, with two values each:
    #
    # `[{"Stage":["Test","Deploy"]},{"Version":["1","2"]}]`
    #
    # The results of this resource query could include the following.
    #
    # - An Amazon EC2 instance that has the following two tags:
    #   `{"Stage":"Deploy"}`, and `{"Version":"2"}`
    # - An S3 bucket that has the following two tags: `{"Stage":"Test"}`,
    #   and `{"Version":"1"}`
    #
    # The resource query results would *not* include the following items in
    # the results, however.
    #
    # - An Amazon EC2 instance that has only the following tag:
    #   `{"Stage":"Deploy"}`. The instance does not have **all** of the tag
    #   keys specified in the filter, so it is excluded from the results.
    # - An RDS database that has the following two tags:
    #   `{"Stage":"Archived"}` and `{"Version":"4"}` The database has all of
    #   the tag keys, but none of those keys has an associated value that
    #   matches at least one of the specified values in the filter.
    #
    # Example: `"TagFilters": [ { "Key": "Stage", "Values": [ "Gamma",
    # "Beta" ] }`
    #
    # `StackIdentifier` – applicable only if `Type` =
    # `CLOUDFORMATION_STACK_1_0`. The value of this parameter is the Amazon
    # Resource Name (ARN) of the CloudFormation stack whose resources you
    # want included in the group.
    member query : ::String, "Query", required: true

    define_shape_methods
  end

  # A structure that identifies the current group membership status for a
  # resource. Adding a resource to a resource group is performed
  # asynchronously as a background task. A `PENDING` status indicates, for
  # this resource, that the process isn't completed yet.
  class ResourceStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status.
    member name : (AWS::ResourceGroups::ResourceStatusValue | ::String), "Name", converter: AWS::ResourceGroups::Converters::ResourceStatusValue

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResourceGroups::ResourceStatusValue, ResourceStatusValue,
    {Pending, "PENDING", ""},
  )

  class SearchResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The search query, using the same formats that are supported for
    # resource group definition. For more information, see CreateGroup.
    member resource_query : AWS::ResourceGroups::ResourceQuery, "ResourceQuery", required: true

    # The total number of results that you want included on each page of the
    # response. If you do not include this parameter, it defaults to a value
    # that is specific to the operation. If additional items exist beyond
    # the maximum you specify, the `NextToken` response element is present
    # and has a value (is not null). Include that value as the `NextToken`
    # request parameter in the next call to the operation to get the next
    # part of the results. Note that the service might return fewer results
    # than the maximum even when there are more results available. You
    # should check `NextToken` after every operation to ensure that you
    # receive all of the results.
    member max_results : ::Int32, "MaxResults"

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value provided by a previous call's `NextToken` response to indicate
    # where the output should continue from.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class SearchResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARNs and resource types of resources that are members of the group
    # that you specified.
    member resource_identifiers : ::Array(AWS::ResourceGroups::ResourceIdentifier), "ResourceIdentifiers"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    # A list of `QueryError` objects. Each error contains an `ErrorCode` and
    # `Message`.
    #
    # Possible values for `ErrorCode`:
    #
    # - `CLOUDFORMATION_STACK_INACTIVE`
    # - `CLOUDFORMATION_STACK_NOT_EXISTING`
    # - `CLOUDFORMATION_STACK_UNASSUMABLE_ROLE`
    member query_errors : ::Array(AWS::ResourceGroups::QueryError), "QueryErrors"

    define_shape_methods
  end

  class StartTagSyncTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon resource name (ARN) or name of the application group for
    # which you want to create a tag-sync task.
    member group : ::String, "Group", required: true

    # The tag key. Resources tagged with this tag key-value pair will be
    # added to the application. If a resource with this tag is later
    # untagged, the tag-sync task removes the resource from the application.
    #
    # When using the `TagKey` parameter, you must also specify the
    # `TagValue` parameter. If you specify a tag key-value pair, you can't
    # use the `ResourceQuery` parameter.
    member tag_key : ::String, "TagKey"

    # The tag value. Resources tagged with this tag key-value pair will be
    # added to the application. If a resource with this tag is later
    # untagged, the tag-sync task removes the resource from the application.
    #
    # When using the `TagValue` parameter, you must also specify the
    # `TagKey` parameter. If you specify a tag key-value pair, you can't use
    # the `ResourceQuery` parameter.
    member tag_value : ::String, "TagValue"

    # The query you can use to create the tag-sync task. With this method,
    # all resources matching the query are added to the specified
    # application group. A `ResourceQuery` specifies both a query `Type` and
    # a `Query` string as JSON string objects. For more information on
    # defining a resource query for a tag-sync task, see the tag-based query
    # type in [Types of resource group
    # queries](https://docs.aws.amazon.com/ARG/latest/userguide/gettingstarted-query.html#getting_started-query_types)
    # in *Resource Groups User Guide*.
    #
    # When using the `ResourceQuery` parameter, you cannot use the `TagKey`
    # and `TagValue` parameters.
    #
    # When you combine all of the elements together into a single string,
    # any double quotes that are embedded inside another double quote pair
    # must be escaped by preceding the embedded double quote with a
    # backslash character (\). For example, a complete `ResourceQuery`
    # parameter must be formatted like the following CLI parameter example:
    #
    # `--resource-query
    # '{"Type":"TAG_FILTERS_1_0","Query":"{\"ResourceTypeFilters\":[\"AWS::AllSupported\"],\"TagFilters\":[{\"Key\":\"Stage\",\"Values\":[\"Test\"]}]}"}'`
    #
    # In the preceding example, all of the double quote characters in the
    # value part of the `Query` element must be escaped because the value
    # itself is surrounded by double quotes. For more information, see
    # [Quoting
    # strings](https://docs.aws.amazon.com/cli/latest/userguide/cli-usage-parameters-quoting-strings.html)
    # in the *Command Line Interface User Guide*.
    #
    # For the complete list of resource types that you can use in the array
    # value for `ResourceTypeFilters`, see [Resources you can use with
    # Resource Groups and Tag
    # Editor](https://docs.aws.amazon.com/ARG/latest/userguide/supported-resources.html)
    # in the *Resource Groups User Guide*. For example:
    #
    # `"ResourceTypeFilters":["AWS::S3::Bucket", "AWS::EC2::Instance"]`
    member resource_query : AWS::ResourceGroups::ResourceQuery, "ResourceQuery"

    # **Required.**
    # The Amazon resource name (ARN) of the role assumed by the service to
    # tag and untag resources on your behalf.
    member role_arn : ::String, "RoleArn", required: true

    define_shape_methods
  end

  class StartTagSyncTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon resource name (ARN) of the application group for which you
    # want to add or remove resources.
    member group_arn : ::String, "GroupArn"

    # The name of the application group to onboard and sync resources.
    member group_name : ::String, "GroupName"

    # The Amazon resource name (ARN) of the new tag-sync task.
    member task_arn : ::String, "TaskArn"

    # The tag key of the tag-sync task.
    member tag_key : ::String, "TagKey"

    # The tag value of the tag-sync task.
    member tag_value : ::String, "TagValue"

    member resource_query : AWS::ResourceGroups::ResourceQuery, "ResourceQuery"

    # The Amazon resource name (ARN) of the role assumed by the service to
    # tag and untag resources on your behalf.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  class TagRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon resource name (ARN) of the resource group to which to add
    # tags.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # **Required.**
    # The tags to add to the specified resource group. A tag is a
    # string-to-string map of key-value pairs.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon resource name (ARN) of the tagged resource.
    member arn : ::String, "Arn"

    # The tags that have been added to the specified resource group.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # The Amazon resource name (ARN) of the tag-sync task.
  class TagSyncTaskItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon resource name (ARN) of the application group.
    member group_arn : ::String, "GroupArn"

    # The name of the application group.
    member group_name : ::String, "GroupName"

    # The Amazon resource name (ARN) of the tag-sync task.
    member task_arn : ::String, "TaskArn"

    # The tag key.
    member tag_key : ::String, "TagKey"

    # The tag value.
    member tag_value : ::String, "TagValue"

    member resource_query : AWS::ResourceGroups::ResourceQuery, "ResourceQuery"

    # The Amazon resource name (ARN) of the role assumed by the service to
    # tag and untag resources on your behalf.
    member role_arn : ::String, "RoleArn"

    # The status of the tag-sync task.
    #
    # Valid values include:
    #
    # - `ACTIVE` - The tag-sync task is actively managing resources in the
    #   application by adding or removing the `awsApplication` tag from
    #   resources when they are tagged or untagged with the specified tag
    #   key-value pair.
    # - `ERROR` - The tag-sync task is not actively managing resources in
    #   the application. Review the `ErrorMessage` for more information
    #   about resolving the error.
    member status : (AWS::ResourceGroups::TagSyncTaskStatus | ::String), "Status", converter: AWS::ResourceGroups::Converters::TagSyncTaskStatus

    # The specific error message in cases where the tag-sync task status is
    # `Error`.
    member error_message : ::String, "ErrorMessage"

    # The timestamp of when the tag-sync task was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResourceGroups::TagSyncTaskStatus, TagSyncTaskStatus,
    {Active, "ACTIVE", ""},
    {Error, "ERROR", ""},
  )

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You've exceeded throttling limits by making too many requests in a
  # period of time.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "Message"
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was rejected because it doesn't have valid credentials for
  # the target resource.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "Message"
  end

  class UngroupResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or the Amazon resource name (ARN) of the resource group from
    # which to remove the resources.
    member group : ::String, "Group", required: true

    # **Required.**
    # The Amazon resource names (ARNs) of the resources to be removed from
    # the group.
    member resource_arns : ::Array(::String), "ResourceArns", required: true

    define_shape_methods
  end

  class UngroupResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of resources that were successfully removed from the group by
    # this operation.
    member succeeded : ::Array(::String), "Succeeded"

    # A list of any resources that failed to be removed from the group by
    # this operation.
    member failed : ::Array(AWS::ResourceGroups::FailedResource), "Failed"

    # A list of any resources that are still in the process of being removed
    # from the group by this operation. These pending removals continue
    # asynchronously. You can check the status of pending removals by using
    # the `ListGroupResources` operation. After the resource is successfully
    # removed, it no longer appears in the response.
    member pending : ::Array(AWS::ResourceGroups::PendingResource), "Pending"

    define_shape_methods
  end

  class UntagRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon resource name (ARN) of the resource group from which to
    # remove tags. The command removed both the specified keys and any
    # values associated with those keys.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # **Required.**
    # The keys of the tags to be removed.
    member keys : ::Array(::String), "Keys", required: true

    define_shape_methods
  end

  class UntagResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon resource name (ARN) of the resource group from which tags
    # have been removed.
    member arn : ::String, "Arn"

    # The keys of the tags that were removed.
    member keys : ::Array(::String), "Keys"

    define_shape_methods
  end

  class UpdateAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether you want to turn [group lifecycle
    # events](https://docs.aws.amazon.com/ARG/latest/userguide/monitor-groups.html)
    # on or off.
    #
    # You can't turn on group lifecycle events if your resource groups quota
    # is greater than 2,000.
    member group_lifecycle_events_desired_status : (AWS::ResourceGroups::GroupLifecycleEventsDesiredStatus | ::String), "GroupLifecycleEventsDesiredStatus", converter: AWS::ResourceGroups::Converters::GroupLifecycleEventsDesiredStatus

    define_shape_methods
  end

  class UpdateAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that displays the status of the optional features in the
    # account.
    member account_settings : AWS::ResourceGroups::AccountSettings, "AccountSettings"

    define_shape_methods
  end

  class UpdateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Deprecated.** This field is deprecated, use Group instead.
    #
    # Don't use this parameter. Use `Group` instead.
    member group_name : ::String, "GroupName"

    # The name or the ARN of the resource group to update.
    member group : ::String, "Group"

    # The new description that you want to update the resource group with.
    # Descriptions can contain letters, numbers, hyphens, underscores,
    # periods, and spaces.
    member description : ::String, "Description"

    # The critical rank of the application group on a scale of 1 to 10, with
    # a rank of 1 being the most critical, and a rank of 10 being least
    # critical.
    member criticality : ::Int32, "Criticality"

    # A name, email address or other identifier for the person or group who
    # is considered as the owner of this application group within your
    # organization.
    member owner : ::String, "Owner"

    # The name of the application group, which you can change at any time.
    member display_name : ::String, "DisplayName"

    define_shape_methods
  end

  class UpdateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The update description of the resource group.
    member group : AWS::ResourceGroups::Group, "Group"

    define_shape_methods
  end

  class UpdateGroupQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Deprecated.** This field is deprecated, use Group instead.
    #
    # Don't use this parameter. Use `Group` instead.
    member group_name : ::String, "GroupName"

    # The name or the Amazon resource name (ARN) of the resource group to
    # query.
    member group : ::String, "Group"

    # **Required.**
    # The resource query to determine which Amazon Web Services resources
    # are members of this resource group.
    #
    # **Note:**
    #
    # A resource group can contain either a `Configuration` or a
    # `ResourceQuery`, but not both.
    member resource_query : AWS::ResourceGroups::ResourceQuery, "ResourceQuery", required: true

    define_shape_methods
  end

  class UpdateGroupQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated resource query associated with the resource group after
    # the update.
    member group_query : AWS::ResourceGroups::GroupQuery, "GroupQuery"

    define_shape_methods
  end
end
