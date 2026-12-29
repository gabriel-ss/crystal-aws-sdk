require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ResourceGroupsTaggingAPI
  # Information that shows whether a resource is compliant with the
  # effective tag policy, including details on any noncompliant tag keys.
  class ComplianceDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # These tag keys on the resource are noncompliant with the effective tag
    # policy.
    member noncompliant_keys : ::Array(::String), "NoncompliantKeys"

    # These are keys defined in the effective policy that are on the
    # resource with either incorrect case treatment or noncompliant values.
    member keys_with_noncompliant_values : ::Array(::String), "KeysWithNoncompliantValues"

    # These tag keys are defined as required in the
    # `report_required_tag_for` block of the effective tag policy, but are
    # missing from the resource.
    member missing_tag_keys : ::Array(::String), "MissingTagKeys"

    # Whether a resource is compliant with the effective tag policy.
    member compliance_status : ::Bool, "ComplianceStatus"

    define_shape_methods
  end

  struct ConcurrentModificationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed because the target of the operation is currently
  # being modified by a different request. Try again later.
  class ConcurrentModificationException < ServiceError
    cbor_error ConcurrentModificationExceptionPayload, message: message
  end

  struct ConstraintViolationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed because performing the operation would violate a
  # constraint.
  #
  # Some of the reasons in the following list might not apply to this
  # specific operation.
  #
  # - You must meet the prerequisites for using tag policies. For
  #   information, see [Prerequisites and
  #   permissions](https://docs.aws.amazon.com/tag-editor/latest/userguide/tag-policies-orgs.html#tag-policies-prereqs)
  #   in the *Tagging Amazon Web Services resources and Tag Editor* user
  #   guide.
  # - You must enable the tag policies service principal
  #   (`tagpolicies.tag.amazonaws.com`) to integrate with Organizations For
  #   information, see
  #   [EnableAWSServiceAccess](https://docs.aws.amazon.com/organizations/latest/APIReference/API_EnableAWSServiceAccess.html).
  # - You must have a tag policy attached to the organization root, an OU,
  #   or an account.
  class ConstraintViolationException < ServiceError
    cbor_error ConstraintViolationExceptionPayload, message: message
  end

  class DescribeReportCreationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeReportCreationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Reports the status of the operation.
    #
    # The operation status can be one of the following:
    #
    # - `RUNNING` - Report creation is in progress.
    # - `SUCCEEDED` - Report creation is complete. You can open the report
    #   from the Amazon S3 bucket that you specified when you ran
    #   `StartReportCreation`.
    # - `FAILED` - Report creation timed out or the Amazon S3 bucket is not
    #   accessible.
    # - `NO REPORT` - No report was generated in the last 90 days.
    member status : ::String, "Status"

    # The path to the Amazon S3 bucket where the report was stored on
    # creation.
    member s3_location : ::String, "S3Location"

    # The date and time that the report was started.
    member start_date : ::String, "StartDate"

    # Details of the common errors that all operations return.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResourceGroupsTaggingAPI::ErrorCode, ErrorCode,
    {InternalServiceException, "InternalServiceException", ""},
    {InvalidParameterException, "InvalidParameterException", ""},
  )

  # Information about the errors that are returned for each failed resource.
  # This information can include `InternalServiceException` and
  # `InvalidParameterException` errors. It can also include any valid error
  # code returned by the Amazon Web Services service that hosts the resource
  # that the ARN key represents.
  #
  # The following are common error codes that you might receive from other
  # Amazon Web Services services:
  #
  # - **InternalServiceException** – This can mean that the Resource
  #   Groups Tagging API didn't receive a response from another Amazon Web
  #   Services service. It can also mean that the resource type in the
  #   request is not supported by the Resource Groups Tagging API. In these
  #   cases, it's safe to retry the request and then call
  #   [GetResources](https://docs.aws.amazon.com/resourcegroupstagging/latest/APIReference/API_GetResources.html)
  #   to verify the changes.
  # - **AccessDeniedException** – This can mean that you need permission
  #   to call the tagging operations in the Amazon Web Services service that
  #   contains the resource. For example, to use the Resource Groups Tagging
  #   API to tag a Amazon CloudWatch alarm resource, you need permission to
  #   call both
  #   [`TagResources`](https://docs.aws.amazon.com/resourcegroupstagging/latest/APIReference/API_TagResources.html)
  #   *and*
  #   [`TagResource`](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_TagResource.html)
  #   in the CloudWatch API.
  #
  # For more information on errors that are generated from other Amazon Web
  # Services services, see the documentation for that service.
  class FailureInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The HTTP status code of the common error.
    member status_code : ::Int32, "StatusCode", default: 0

    # The code of the common error. Valid values include
    # `InternalServiceException`, `InvalidParameterException`, and any valid
    # error code returned by the Amazon Web Services service that hosts the
    # resource that you want to tag.
    member error_code : (AWS::ResourceGroupsTaggingAPI::ErrorCode | ::String), "ErrorCode", converter: AWS::ResourceGroupsTaggingAPI::Converters::ErrorCode

    # The message of the common error.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class GetComplianceSummaryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies target identifiers (usually, specific account IDs) to limit
    # the output by. If you use this parameter, the count of returned
    # noncompliant resources includes only resources with the specified
    # target IDs.
    member target_id_filters : ::Array(::String), "TargetIdFilters"

    # Specifies a list of Amazon Web Services Regions to limit the output
    # to. If you use this parameter, the count of returned noncompliant
    # resources includes only resources in the specified Regions.
    member region_filters : ::Array(::String), "RegionFilters"

    # Specifies that you want the response to include information for only
    # resources of the specified types. The format of each resource type is
    # `service[:resourceType]`. For example, specifying a resource type of
    # `ec2` returns all Amazon EC2 resources (which includes EC2 instances).
    # Specifying a resource type of `ec2:instance` returns only EC2
    # instances.
    #
    # The string for each service name and resource type is the same as that
    # embedded in a resource's Amazon Resource Name (ARN). Consult the
    # *[Amazon Web Services General
    # Reference](https://docs.aws.amazon.com/general/latest/gr/)* for the
    # following:
    #
    # - For a list of service name strings, see [Amazon Web Services Service
    #   Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#genref-aws-service-namespaces).
    # - For resource type strings, see [Example
    #   ARNs](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#arns-syntax).
    # - For more information about ARNs, see [Amazon Resource Names (ARNs)
    #   and Amazon Web Services Service
    #   Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    #
    # **Note:**
    #
    # For the list of services whose resources you can tag using the
    # Resource Groups Tagging API, see [Services that support the Resource
    # Groups Tagging
    # API](https://docs.aws.amazon.com/resourcegroupstagging/latest/APIReference/supported-services.html).
    # If an Amazon Web Services service isn't listed on that page, you might
    # still be able to tag that service's resources by using that service's
    # native tagging operations instead of using Resource Groups Tagging API
    # operations. All tagged resources, whether the tagging used the
    # Resource Groups Tagging API or not, are returned by the `Get*`
    # operation.
    #
    # You can specify multiple resource types by using a comma separated
    # array. The array can include up to 100 items. Note that the length
    # constraint requirement applies to each resource type filter.
    member resource_type_filters : ::Array(::String), "ResourceTypeFilters"

    # Specifies that you want the response to include information for only
    # resources that have tags with the specified tag keys. If you use this
    # parameter, the count of returned noncompliant resources includes only
    # resources that have the specified tag keys.
    member tag_key_filters : ::Array(::String), "TagKeyFilters"

    # Specifies a list of attributes to group the counts of noncompliant
    # resources by. If supplied, the counts are sorted by those attributes.
    member group_by : ::Array((AWS::ResourceGroupsTaggingAPI::GroupByAttribute | ::String)), "GroupBy", converter: ::JSON::ArrayConverter(AWS::ResourceGroupsTaggingAPI::Converters::GroupByAttribute)

    # Specifies the maximum number of results to be returned in each page. A
    # query can return fewer than this maximum, even if there are more
    # results still to return. You should always check the `PaginationToken`
    # response value to see if there are more results. You can specify a
    # minimum of 1 and a maximum value of 100.
    member max_results : ::Int32, "MaxResults"

    # Specifies a `PaginationToken` response value from a previous request
    # to indicate that you want the next page of results. Leave this
    # parameter empty in your initial request.
    member pagination_token : ::String, "PaginationToken"

    define_shape_methods
  end

  class GetComplianceSummaryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A table that shows counts of noncompliant resources.
    member summary_list : ::Array(AWS::ResourceGroupsTaggingAPI::Summary), "SummaryList"

    # A string that indicates that there is more data available than this
    # response contains. To receive the next part of the response, specify
    # this response value as the `PaginationToken` value in the request for
    # the next page.
    member pagination_token : ::String, "PaginationToken"

    define_shape_methods
  end

  class GetResourcesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies a `PaginationToken` response value from a previous request
    # to indicate that you want the next page of results. Leave this
    # parameter empty in your initial request.
    member pagination_token : ::String, "PaginationToken"

    # Specifies a list of TagFilters (keys and values) to restrict the
    # output to only those resources that have tags with the specified keys
    # and, if included, the specified values. Each `TagFilter` must contain
    # a key with values optional. A request can include up to 50 keys, and
    # each key can include up to 20 values.
    #
    # You can't specify both this parameter and the `ResourceArnList`
    # parameter in the same request. If you do, you get an `Invalid
    # Parameter` exception.
    #
    # Note the following when deciding how to use TagFilters:
    #
    # - If you *don't* specify a `TagFilter`, the response includes all
    #   resources that are currently tagged or ever had a tag. Resources
    #   that were previously tagged, *but do not currently* have tags, are
    #   shown with an empty tag set, like this: `"Tags": []`.
    # - If you specify more than one filter in a single request, the
    #   response returns only those resources that satisfy all filters.
    # - If you specify a filter that contains more than one value for a key,
    #   the response returns resources that match *any* of the specified
    #   values for that key.
    # - If you don't specify a value for a key, the response returns all
    #   resources that are tagged with that key, with any or no value. For
    #   example, for the following filters: `filter1= {key1,{value1}}`,
    #   `filter2={key2,{value2,value3,value4}}`, `filter3= {key3}`:
    #   `GetResources({filter1})` returns resources tagged with
    #   `key1=value1`
    # - `GetResources({filter2})` returns resources tagged with
    #   `key2=value2` or `key2=value3` or `key2=value4`
    # - `GetResources({filter3})` returns resources tagged with any tag with
    #   the key `key3`, and with any or no value
    # - `GetResources({filter1,filter2,filter3})` returns resources tagged
    #   with `(key1=value1) and (key2=value2 or key2=value3 or key2=value4)
    #   and (key3, any or no value)`
    member tag_filters : ::Array(AWS::ResourceGroupsTaggingAPI::TagFilter), "TagFilters"

    # Specifies the maximum number of results to be returned in each page. A
    # query can return fewer than this maximum, even if there are more
    # results still to return. You should always check the `PaginationToken`
    # response value to see if there are more results. You can specify a
    # minimum of 1 and a maximum value of 100.
    member resources_per_page : ::Int32, "ResourcesPerPage"

    # Amazon Web Services recommends using `ResourcesPerPage` instead of
    # this parameter.
    #
    # A limit that restricts the number of tags (key and value pairs)
    # returned by `GetResources` in paginated output. A resource with no
    # tags is counted as having one tag (one key and value pair).
    #
    # `GetResources` does not split a resource and its associated tags
    # across pages. If the specified `TagsPerPage` would cause such a break,
    # a `PaginationToken` is returned in place of the affected resource and
    # its tags. Use that token in another request to get the remaining data.
    # For example, if you specify a `TagsPerPage` of `100` and the account
    # has 22 resources with 10 tags each (meaning that each resource has 10
    # key and value pairs), the output will consist of three pages. The
    # first page displays the first 10 resources, each with its 10 tags. The
    # second page displays the next 10 resources, each with its 10 tags. The
    # third page displays the remaining 2 resources, each with its 10 tags.
    #
    # You can set `TagsPerPage` to a minimum of 100 items up to a maximum of
    # 500 items.
    member tags_per_page : ::Int32, "TagsPerPage"

    # Specifies the resource types that you want included in the response.
    # The format of each resource type is `service[:resourceType]`. For
    # example, specifying a service of `ec2` returns all Amazon EC2
    # resources (which includes EC2 instances). Specifying a resource type
    # of `ec2:instance` returns only EC2 instances.
    #
    # You can't specify both this parameter and the `ResourceArnList`
    # parameter in the same request. If you do, you get an `Invalid
    # Parameter` exception.
    #
    # The string for each service name and resource type is the same as that
    # embedded in a resource's Amazon Resource Name (ARN).
    #
    # **Note:**
    #
    # For the list of services whose resources you can tag using the
    # Resource Groups Tagging API, see [Services that support the Resource
    # Groups Tagging
    # API](https://docs.aws.amazon.com/resourcegroupstagging/latest/APIReference/supported-services.html).
    # If an Amazon Web Services service isn't listed on that page, you might
    # still be able to tag that service's resources by using that service's
    # native tagging operations instead of using Resource Groups Tagging API
    # operations. All tagged resources, whether the tagging used the
    # Resource Groups Tagging API or not, are returned by the `Get*`
    # operation.
    #
    # You can specify multiple resource types by using an array. The array
    # can include up to 100 items. Note that the length constraint
    # requirement applies to each resource type filter. For example, the
    # following string would limit the response to only Amazon EC2
    # instances, Amazon S3 buckets, or any Audit Manager resource:
    #
    # `ec2:instance,s3:bucket,auditmanager`
    member resource_type_filters : ::Array(::String), "ResourceTypeFilters"

    # Specifies whether to include details regarding the compliance with the
    # effective tag policy. Set this to `true` to determine whether
    # resources are compliant with the tag policy and to get details.
    member include_compliance_details : ::Bool, "IncludeComplianceDetails"

    # Specifies whether to exclude resources that are compliant with the tag
    # policy. Set this to `true` if you are interested in retrieving
    # information on noncompliant resources only.
    #
    # You can use this parameter only if the `IncludeComplianceDetails`
    # parameter is also set to `true`.
    member exclude_compliant_resources : ::Bool, "ExcludeCompliantResources"

    # Specifies a list of ARNs of resources for which you want to retrieve
    # tag data.
    #
    # You can't specify both this parameter and the `ResourceTypeFilters`
    # parameter in the same request. If you do, you get an `Invalid
    # Parameter` exception.
    #
    # You can't specify both this parameter and the `TagFilters` parameter
    # in the same request. If you do, you get an `Invalid Parameter`
    # exception.
    #
    # You can't specify both this parameter and any of the pagination
    # parameters (`ResourcesPerPage`, `TagsPerPage`, `PaginationToken`) in
    # the same request. If you do, you get an `Invalid Parameter` exception.
    #
    # If a resource specified by this parameter doesn't exist, it doesn't
    # generate an error; it simply isn't included in the response.
    #
    # An ARN (Amazon Resource Name) uniquely identifies a resource. For more
    # information, see [Amazon Resource Names (ARNs) and Amazon Web Services
    # Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member resource_arn_list : ::Array(::String), "ResourceARNList"

    define_shape_methods
  end

  class GetResourcesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A string that indicates that there is more data available than this
    # response contains. To receive the next part of the response, specify
    # this response value as the `PaginationToken` value in the request for
    # the next page.
    member pagination_token : ::String, "PaginationToken"

    # A list of resource ARNs and the tags (keys and values) associated with
    # each.
    member resource_tag_mapping_list : ::Array(AWS::ResourceGroupsTaggingAPI::ResourceTagMapping), "ResourceTagMappingList"

    define_shape_methods
  end

  class GetTagKeysRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies a `PaginationToken` response value from a previous request
    # to indicate that you want the next page of results. Leave this
    # parameter empty in your initial request.
    member pagination_token : ::String, "PaginationToken"

    define_shape_methods
  end

  class GetTagKeysResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A string that indicates that there is more data available than this
    # response contains. To receive the next part of the response, specify
    # this response value as the `PaginationToken` value in the request for
    # the next page.
    member pagination_token : ::String, "PaginationToken"

    # A list of all tag keys in the Amazon Web Services account.
    member tag_keys : ::Array(::String), "TagKeys"

    define_shape_methods
  end

  class GetTagValuesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies a `PaginationToken` response value from a previous request
    # to indicate that you want the next page of results. Leave this
    # parameter empty in your initial request.
    member pagination_token : ::String, "PaginationToken"

    # **Required.**
    # Specifies the tag key for which you want to list all existing values
    # that are currently used in the specified Amazon Web Services Region
    # for the calling account.
    member key : ::String, "Key", required: true

    define_shape_methods
  end

  class GetTagValuesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A string that indicates that there is more data available than this
    # response contains. To receive the next part of the response, specify
    # this response value as the `PaginationToken` value in the request for
    # the next page.
    member pagination_token : ::String, "PaginationToken"

    # A list of all tag values for the specified key currently used in the
    # specified Amazon Web Services Region for the calling account.
    member tag_values : ::Array(::String), "TagValues"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResourceGroupsTaggingAPI::GroupByAttribute, GroupByAttribute,
    {TargetId, "TARGET_ID", ""},
    {Region, "REGION", ""},
    {ResourceType, "RESOURCE_TYPE", ""},
  )

  struct InternalServiceExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request processing failed because of an unknown error, exception, or
  # failure. You can retry the request.
  class InternalServiceException < ServiceError
    cbor_error InternalServiceExceptionPayload, message: message
  end

  struct InvalidParameterExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed because of one of the following reasons:
  #
  # - A required parameter is missing.
  # - A provided string parameter is malformed.
  # - An provided parameter value is out of range.
  # - The target ID is invalid, unsupported, or doesn't exist.
  # - You can't access the Amazon S3 bucket for report storage. For more
  #   information, see [Amazon S3 bucket policy for report
  #   storage](https://docs.aws.amazon.com/tag-editor/latest/userguide/tag-policies-orgs.html#bucket-policy)
  #   in the *Tagging Amazon Web Services resources and Tag Editor* user
  #   guide.
  # - The partition specified in an ARN parameter in the request doesn't
  #   match the partition where you invoked the operation. The partition is
  #   specified by the second field of the ARN.
  class InvalidParameterException < ServiceError
    cbor_error InvalidParameterExceptionPayload, message: message
  end

  class ListRequiredTagsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A token for requesting another page of required tags if the
    # `NextToken` response element indicates that more required tags are
    # available. Use the value of the returned `NextToken` element in your
    # request until the token comes back as null. Pass null if this is the
    # first call.
    member next_token : ::String, "NextToken"

    # The maximum number of required tags.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListRequiredTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The required tags.
    member required_tags : ::Array(AWS::ResourceGroupsTaggingAPI::RequiredTag), "RequiredTags"

    # A token for requesting another page of required tags if the
    # `NextToken` response element indicates that more required tags are
    # available. Use the value of the returned `NextToken` element in your
    # request until the token comes back as null. Pass null if this is the
    # first call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct PaginationTokenExpiredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed because the specified `PaginationToken` has expired.
  # A `PaginationToken` is valid for a maximum of 15 minutes.
  class PaginationTokenExpiredException < ServiceError
    cbor_error PaginationTokenExpiredExceptionPayload, message: message
  end

  # Information that describes the required tags for a given resource type.
  class RequiredTag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the resource type for the required tag keys.
    member resource_type : ::String, "ResourceType"

    # Describes the CloudFormation resource type assigned the required tag
    # keys.
    member cloud_formation_resource_types : ::Array(::String), "CloudFormationResourceTypes"

    # These tag keys are marked as `required` in the
    # `report_required_tag_for` block of the effective tag policy.
    member reporting_tag_keys : ::Array(::String), "ReportingTagKeys"

    define_shape_methods
  end

  # A list of resource ARNs and the tags (keys and values) that are
  # associated with each.
  class ResourceTagMapping
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the resource.
    member resource_arn : ::String, "ResourceARN"

    # The tags that have been applied to one or more Amazon Web Services
    # resources.
    member tags : ::Array(AWS::ResourceGroupsTaggingAPI::Tag), "Tags"

    # Information that shows whether a resource is compliant with the
    # effective tag policy, including details on any noncompliant tag keys.
    member compliance_details : AWS::ResourceGroupsTaggingAPI::ComplianceDetails, "ComplianceDetails"

    define_shape_methods
  end

  class StartReportCreationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Amazon S3 bucket where the report will be stored; for
    # example:
    #
    # `amzn-s3-demo-bucket`
    #
    # For more information on S3 bucket requirements, including an example
    # bucket policy, see the example Amazon S3 bucket policy on this page.
    member s3_bucket : ::String, "S3Bucket", required: true

    define_shape_methods
  end

  class StartReportCreationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # A count of noncompliant resources.
  class Summary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The timestamp that shows when this summary was generated in this
    # Region.
    member last_updated : ::String, "LastUpdated"

    # The account identifier or the root identifier of the organization. If
    # you don't know the root ID, you can call the Organizations
    # [ListRoots](https://docs.aws.amazon.com/organizations/latest/APIReference/API_ListRoots.html)
    # API.
    member target_id : ::String, "TargetId"

    # Whether the target is an account, an OU, or the organization root.
    member target_id_type : (AWS::ResourceGroupsTaggingAPI::TargetIdType | ::String), "TargetIdType", converter: AWS::ResourceGroupsTaggingAPI::Converters::TargetIdType

    # The Amazon Web Services Region that the summary applies to.
    member region : ::String, "Region"

    # The Amazon Web Services resource type.
    member resource_type : ::String, "ResourceType"

    # The count of noncompliant resources.
    member non_compliant_resources : ::Int64, "NonCompliantResources", default: 0_i64

    define_shape_methods
  end

  # The metadata that you apply to Amazon Web Services resources to help you
  # categorize and organize them. Each tag consists of a key and a value,
  # both of which you define. For more information, see [Tagging Amazon Web
  # Services
  # Resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html)
  # in the *Amazon Web Services General Reference*.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # One part of a key-value pair that makes up a tag. A key is a general
    # label that acts like a category for more specific tag values.
    member key : ::String, "Key", required: true

    # **Required.**
    # One part of a key-value pair that make up a tag. A value acts as a
    # descriptor within a tag category (key). The value can be empty or
    # null.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # A list of tags (keys and values) that are used to specify the associated
  # resources.
  class TagFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # One part of a key-value pair that makes up a tag. A key is a general
    # label that acts like a category for more specific tag values.
    member key : ::String, "Key"

    # One part of a key-value pair that make up a tag. A value acts as a
    # descriptor within a tag category (key). The value can be empty or
    # null.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  class TagResourcesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the list of ARNs of the resources that you want to apply
    # tags to.
    #
    # An ARN (Amazon Resource Name) uniquely identifies a resource. For more
    # information, see [Amazon Resource Names (ARNs) and Amazon Web Services
    # Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member resource_arn_list : ::Array(::String), "ResourceARNList", required: true

    # **Required.**
    # Specifies a list of tags that you want to add to the specified
    # resources. A tag consists of a key and a value that you define.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourcesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A map containing a key-value pair for each failed item that couldn't
    # be tagged. The key is the ARN of the failed resource. The value is a
    # `FailureInfo` object that contains an error code, a status code, and
    # an error message. If there are no errors, the `FailedResourcesMap` is
    # empty.
    member failed_resources_map : ::Hash(::String, AWS::ResourceGroupsTaggingAPI::FailureInfo), "FailedResourcesMap"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResourceGroupsTaggingAPI::TargetIdType, TargetIdType,
    {Account, "ACCOUNT", ""},
    {Ou, "OU", ""},
    {Root, "ROOT", ""},
  )

  struct ThrottledExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed because it exceeded the allowed frequency of
  # submitted requests.
  class ThrottledException < ServiceError
    cbor_error ThrottledExceptionPayload, message: message
  end

  class UntagResourcesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies a list of ARNs of the resources that you want to remove tags
    # from.
    #
    # An ARN (Amazon Resource Name) uniquely identifies a resource. For more
    # information, see [Amazon Resource Names (ARNs) and Amazon Web Services
    # Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member resource_arn_list : ::Array(::String), "ResourceARNList", required: true

    # **Required.**
    # Specifies a list of tag keys that you want to remove from the
    # specified resources.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourcesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A map containing a key-value pair for each failed item that couldn't
    # be untagged. The key is the ARN of the failed resource. The value is a
    # `FailureInfo` object that contains an error code, a status code, and
    # an error message. If there are no errors, the `FailedResourcesMap` is
    # empty.
    member failed_resources_map : ::Hash(::String, AWS::ResourceGroupsTaggingAPI::FailureInfo), "FailedResourcesMap"

    define_shape_methods
  end
end
