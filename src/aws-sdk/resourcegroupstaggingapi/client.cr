require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::ResourceGroupsTaggingAPI
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("ResourceGroupsTaggingAPI_20170126", "tagging", config, sdk_id: "Resource Groups Tagging API")
    end

    # Describes the status of the `StartReportCreation` operation.
    #
    # You can call this operation only from the organization's management
    # account and from the us-east-1 Region.
    cbor_operation describe_report_creation, "DescribeReportCreation", ::AWS::ResourceGroupsTaggingAPI::DescribeReportCreationRequest, ::AWS::ResourceGroupsTaggingAPI::DescribeReportCreationResponse,
      errors: [ConstraintViolationException, InternalServiceException, InvalidParameterException, ThrottledException]

    # Returns a table that shows counts of resources that are noncompliant
    # with their tag policies.
    #
    # For more information on tag policies, see [Tag
    # Policies](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_tag-policies.html)
    # in the *Organizations User Guide.*
    #
    # You can call this operation only from the organization's management
    # account and from the us-east-1 Region.
    #
    # This operation supports pagination, where the response can be sent in
    # multiple pages. You should check the `PaginationToken` response
    # parameter to determine if there are additional results available to
    # return. Repeat the query, passing the `PaginationToken` response
    # parameter value as an input to the next request until you recieve a
    # `null` value. A null value for `PaginationToken` indicates that there
    # are no more results waiting to be returned.
    cbor_operation get_compliance_summary, "GetComplianceSummary", ::AWS::ResourceGroupsTaggingAPI::GetComplianceSummaryRequest, ::AWS::ResourceGroupsTaggingAPI::GetComplianceSummaryResponse,
      errors: [ConstraintViolationException, InternalServiceException, InvalidParameterException, ThrottledException]

    # Returns all the tagged or previously tagged resources that are located
    # in the specified Amazon Web Services Region for the account.
    #
    # Depending on what information you want returned, you can also specify
    # the following:
    #
    # - *Filters* that specify what tags and resource types you want
    #   returned. The response includes all tags that are associated with
    #   the requested resources.
    # - Information about compliance with the account's effective tag
    #   policy. For more information on tag policies, see [Tag
    #   Policies](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_tag-policies.html)
    #   in the *Organizations User Guide.*
    #
    # This operation supports pagination, where the response can be sent in
    # multiple pages. You should check the `PaginationToken` response
    # parameter to determine if there are additional results available to
    # return. Repeat the query, passing the `PaginationToken` response
    # parameter value as an input to the next request until you recieve a
    # `null` value. A null value for `PaginationToken` indicates that there
    # are no more results waiting to be returned.
    #
    # **Note:**
    #
    # `GetResources` does not return untagged resources.
    #
    # To find untagged resources in your account, use Amazon Web Services
    # Resource Explorer with a query that uses `tag:none`. For more
    # information, see [Search query syntax reference for Resource
    # Explorer](https://docs.aws.amazon.com/resource-explorer/latest/userguide/using-search-query-syntax.html).
    cbor_operation get_resources, "GetResources", ::AWS::ResourceGroupsTaggingAPI::GetResourcesRequest, ::AWS::ResourceGroupsTaggingAPI::GetResourcesResponse,
      errors: [InternalServiceException, InvalidParameterException, PaginationTokenExpiredException, ThrottledException]

    # Returns all tag keys currently in use in the specified Amazon Web
    # Services Region for the calling account.
    #
    # This operation supports pagination, where the response can be sent in
    # multiple pages. You should check the `PaginationToken` response
    # parameter to determine if there are additional results available to
    # return. Repeat the query, passing the `PaginationToken` response
    # parameter value as an input to the next request until you recieve a
    # `null` value. A null value for `PaginationToken` indicates that there
    # are no more results waiting to be returned.
    cbor_operation get_tag_keys, "GetTagKeys", ::AWS::ResourceGroupsTaggingAPI::GetTagKeysRequest, ::AWS::ResourceGroupsTaggingAPI::GetTagKeysResponse,
      errors: [InternalServiceException, InvalidParameterException, PaginationTokenExpiredException, ThrottledException]

    # Returns all tag values for the specified key that are used in the
    # specified Amazon Web Services Region for the calling account.
    #
    # This operation supports pagination, where the response can be sent in
    # multiple pages. You should check the `PaginationToken` response
    # parameter to determine if there are additional results available to
    # return. Repeat the query, passing the `PaginationToken` response
    # parameter value as an input to the next request until you recieve a
    # `null` value. A null value for `PaginationToken` indicates that there
    # are no more results waiting to be returned.
    cbor_operation get_tag_values, "GetTagValues", ::AWS::ResourceGroupsTaggingAPI::GetTagValuesRequest, ::AWS::ResourceGroupsTaggingAPI::GetTagValuesResponse,
      errors: [InternalServiceException, InvalidParameterException, PaginationTokenExpiredException, ThrottledException]

    # Lists the required tags for supported resource types in an Amazon Web
    # Services account.
    cbor_operation list_required_tags, "ListRequiredTags", ::AWS::ResourceGroupsTaggingAPI::ListRequiredTagsRequest, ::AWS::ResourceGroupsTaggingAPI::ListRequiredTagsResponse,
      errors: [InternalServiceException, InvalidParameterException, PaginationTokenExpiredException, ThrottledException]

    # Generates a report that lists all tagged resources in the accounts
    # across your organization and tells whether each resource is compliant
    # with the effective tag policy. Compliance data is refreshed daily. The
    # report is generated asynchronously.
    #
    # The generated report is saved to the following location:
    #
    # `s3://amzn-s3-demo-bucket/AwsTagPolicies/o-exampleorgid/YYYY-MM-ddTHH:mm:ssZ/report.csv`
    #
    # For more information about evaluating resource compliance with tag
    # policies, including the required permissions, review [Permissions for
    # evaluating organization-wide
    # compliance](https://docs.aws.amazon.com/tag-editor/latest/userguide/tag-policies-orgs.html#tag-policies-permissions-org)
    # in the *Tagging Amazon Web Services Resources and Tag Editor* user
    # guide.
    #
    # You can call this operation only from the organization's management
    # account and from the us-east-1 Region.
    #
    # If the account associated with the identity used to call
    # `StartReportCreation` is different from the account that owns the
    # Amazon S3 bucket, there must be a bucket policy attached to the bucket
    # to provide access. For more information, review [Amazon S3 bucket
    # policy for report
    # storage](https://docs.aws.amazon.com/tag-editor/latest/userguide/tag-policies-orgs.html#bucket-policy)
    # in the *Tagging Amazon Web Services Resources and Tag Editor* user
    # guide.
    cbor_operation start_report_creation, "StartReportCreation", ::AWS::ResourceGroupsTaggingAPI::StartReportCreationRequest, ::AWS::ResourceGroupsTaggingAPI::StartReportCreationResponse,
      errors: [ConcurrentModificationException, ConstraintViolationException, InternalServiceException, InvalidParameterException, ThrottledException]

    # Applies one or more tags to the specified resources. Note the
    # following:
    #
    # - Not all resources can have tags. For a list of services with
    #   resources that support tagging using this operation, see [Services
    #   that support the Resource Groups Tagging
    #   API](https://docs.aws.amazon.com/resourcegroupstagging/latest/APIReference/supported-services.html).
    #   If the resource doesn't yet support this operation, the resource's
    #   service might support tagging using its own API operations. For more
    #   information, refer to the documentation for that service.
    # - Each resource can have up to 50 tags. For other limits, see [Tag
    #   Naming and Usage
    #   Conventions](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html#tag-conventions)
    #   in the *Amazon Web Services General Reference.*
    # - You can only tag resources that are located in the specified Amazon
    #   Web Services Region for the Amazon Web Services account.
    # - To add tags to a resource, you need the necessary permissions for
    #   the service that the resource belongs to as well as permissions for
    #   adding tags. For more information, see the documentation for each
    #   service.
    # - When you use the [Amazon Web Services Resource Groups Tagging
    #   API](https://docs.aws.amazon.com/resourcegroupstagging/latest/APIReference/overview.html)
    #   to update tags for Amazon Web Services CloudFormation stack sets,
    #   Amazon Web Services calls the [Amazon Web Services CloudFormation
    #   `UpdateStack`](https://docs.aws.amazon.com/AWSCloudFormation/latest/APIReference/API_UpdateStack.html)
    #   operation. This operation may initiate additional resource property
    #   updates in addition to the desired tag updates. To avoid unexpected
    #   resource updates, Amazon Web Services recommends that you only apply
    #   or update tags to your CloudFormation stack sets using Amazon Web
    #   Services CloudFormation.
    #
    # **Important:**
    #
    # Do not store personally identifiable information (PII) or other
    # confidential or sensitive information in tags. We use tags to provide
    # you with billing and administration services. Tags are not intended to
    # be used for private or sensitive data.
    #
    # **Minimum permissions**
    #
    # In addition to the `tag:TagResources` permission required by this
    # operation, you must also have the tagging permission defined by the
    # service that created the resource. For example, to tag an Amazon EC2
    # instance using the `TagResources` operation, you must have both of the
    # following permissions:
    #
    # - `tag:TagResources`
    # - `ec2:CreateTags`
    #
    # **Note:**
    #
    # In addition, some services might have specific requirements for
    # tagging some types of resources. For example, to tag an Amazon S3
    # bucket, you must also have the `s3:GetBucketTagging` permission. If
    # the expected minimum permissions don't work, check the documentation
    # for that service's tagging APIs for more information.
    cbor_operation tag_resources, "TagResources", ::AWS::ResourceGroupsTaggingAPI::TagResourcesRequest, ::AWS::ResourceGroupsTaggingAPI::TagResourcesResponse,
      errors: [InternalServiceException, InvalidParameterException, ThrottledException]

    # Removes the specified tags from the specified resources. When you
    # specify a tag key, the action removes both that key and its associated
    # value. The operation succeeds even if you attempt to remove tags from
    # a resource that were already removed. Note the following:
    #
    # - To remove tags from a resource, you need the necessary permissions
    #   for the service that the resource belongs to as well as permissions
    #   for removing tags. For more information, see the documentation for
    #   the service whose resource you want to untag.
    # - You can only tag resources that are located in the specified Amazon
    #   Web Services Region for the calling Amazon Web Services account.
    #
    # **Minimum permissions**
    #
    # In addition to the `tag:UntagResources` permission required by this
    # operation, you must also have the remove tags permission defined by
    # the service that created the resource. For example, to remove the tags
    # from an Amazon EC2 instance using the `UntagResources` operation, you
    # must have both of the following permissions:
    #
    # - `tag:UntagResources`
    # - `ec2:DeleteTags`
    #
    # **Note:**
    #
    # In addition, some services might have specific requirements for
    # untagging some types of resources. For example, to untag Amazon Web
    # Services Glue Connection, you must also have the `glue:GetConnection`
    # permission. If the expected minimum permissions don't work, check the
    # documentation for that service's tagging APIs for more information.
    cbor_operation untag_resources, "UntagResources", ::AWS::ResourceGroupsTaggingAPI::UntagResourcesRequest, ::AWS::ResourceGroupsTaggingAPI::UntagResourcesResponse,
      errors: [InternalServiceException, InvalidParameterException, ThrottledException]

    def get_compliance_summary_pages(input : GetComplianceSummaryRequest) : ::Iterator(GetComplianceSummaryResponse)
      Paginators::GetComplianceSummary.new(self, input)
    end

    define_kwargs_overload(:get_compliance_summary_pages, GetComplianceSummaryRequest, ::Iterator(GetComplianceSummaryResponse))

    def get_compliance_summary_each_item(input : GetComplianceSummaryRequest) : ::Iterator(Summary)
      get_compliance_summary_pages(input).flat_map do |page|
        page.summary_list || ::Array(Summary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_compliance_summary_each_item, GetComplianceSummaryRequest, ::Iterator(Summary))

    def get_resources_pages(input : GetResourcesRequest) : ::Iterator(GetResourcesResponse)
      Paginators::GetResources.new(self, input)
    end

    define_kwargs_overload(:get_resources_pages, GetResourcesRequest, ::Iterator(GetResourcesResponse))

    def get_resources_each_item(input : GetResourcesRequest) : ::Iterator(ResourceTagMapping)
      get_resources_pages(input).flat_map do |page|
        page.resource_tag_mapping_list || ::Array(ResourceTagMapping?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_resources_each_item, GetResourcesRequest, ::Iterator(ResourceTagMapping))

    def get_tag_keys_pages(input : GetTagKeysRequest) : ::Iterator(GetTagKeysResponse)
      Paginators::GetTagKeys.new(self, input)
    end

    define_kwargs_overload(:get_tag_keys_pages, GetTagKeysRequest, ::Iterator(GetTagKeysResponse))

    def get_tag_keys_each_item(input : GetTagKeysRequest) : ::Iterator(::String)
      get_tag_keys_pages(input).flat_map do |page|
        page.tag_keys || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_tag_keys_each_item, GetTagKeysRequest, ::Iterator(::String))

    def get_tag_values_pages(input : GetTagValuesRequest) : ::Iterator(GetTagValuesResponse)
      Paginators::GetTagValues.new(self, input)
    end

    define_kwargs_overload(:get_tag_values_pages, GetTagValuesRequest, ::Iterator(GetTagValuesResponse))

    def get_tag_values_each_item(input : GetTagValuesRequest) : ::Iterator(::String)
      get_tag_values_pages(input).flat_map do |page|
        page.tag_values || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_tag_values_each_item, GetTagValuesRequest, ::Iterator(::String))

    def list_required_tags_pages(input : ListRequiredTagsRequest) : ::Iterator(ListRequiredTagsResponse)
      Paginators::ListRequiredTags.new(self, input)
    end

    define_kwargs_overload(:list_required_tags_pages, ListRequiredTagsRequest, ::Iterator(ListRequiredTagsResponse))

    def list_required_tags_each_item(input : ListRequiredTagsRequest) : ::Iterator(RequiredTag)
      list_required_tags_pages(input).flat_map do |page|
        page.required_tags || ::Array(RequiredTag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_required_tags_each_item, ListRequiredTagsRequest, ::Iterator(RequiredTag))
    OPERATIONS = {
      {name: :describe_report_creation, input: DescribeReportCreationRequest, output: DescribeReportCreationResponse, kind: :request},
      {name: :get_compliance_summary, input: GetComplianceSummaryRequest, output: GetComplianceSummaryResponse, kind: :request},
      {name: :get_resources, input: GetResourcesRequest, output: GetResourcesResponse, kind: :request},
      {name: :get_tag_keys, input: GetTagKeysRequest, output: GetTagKeysResponse, kind: :request},
      {name: :get_tag_values, input: GetTagValuesRequest, output: GetTagValuesResponse, kind: :request},
      {name: :list_required_tags, input: ListRequiredTagsRequest, output: ListRequiredTagsResponse, kind: :request},
      {name: :start_report_creation, input: StartReportCreationRequest, output: StartReportCreationResponse, kind: :request},
      {name: :tag_resources, input: TagResourcesRequest, output: TagResourcesResponse, kind: :request},
      {name: :untag_resources, input: UntagResourcesRequest, output: UntagResourcesResponse, kind: :request},
    }
  end
end
