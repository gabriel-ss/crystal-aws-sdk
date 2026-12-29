require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AIOps
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "aiops", sdk_id: "AIOps")
    end

    # Displays the tags associated with a CloudWatch investigations
    # resource. Currently, investigation groups support tagging.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::AIOps::ListTagsForResourceRequest, ::AWS::AIOps::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ForbiddenException]

    # Assigns one or more tags (key-value pairs) to the specified resource.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to scope user permissions by granting a user permission to
    # access or change only resources with certain tag values.
    #
    # Tags don't have any semantic meaning to Amazon Web Services and are
    # interpreted strictly as strings of characters.
    #
    # You can associate as many as 50 tags with a resource.
    rest_operation tag_resource, "TagResource", ::AWS::AIOps::TagResourceRequest, ::AWS::AIOps::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ForbiddenException]

    # Removes one or more tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::AIOps::UntagResourceRequest, ::AWS::AIOps::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ForbiddenException]

    # Creates an *investigation group* in your account. Creating an
    # investigation group is a one-time setup task for each Region in your
    # account. It is a necessary task to be able to perform investigations.
    #
    # Settings in the investigation group help you centrally manage the
    # common properties of your investigations, such as the following:
    #
    # - Who can access the investigations
    # - Whether investigation data is encrypted with a customer managed Key
    #   Management Service key.
    # - How long investigations and their data are retained by default.
    #
    # Currently, you can have one investigation group in each Region in your
    # account. Each investigation in a Region is a part of the investigation
    # group in that Region
    #
    # To create an investigation group and set up CloudWatch investigations,
    # you must be signed in to an IAM principal that has either the
    # `AIOpsConsoleAdminPolicy` or the `AdministratorAccess` IAM policy
    # attached, or to an account that has similar permissions.
    #
    # **Important:**
    #
    # You can configure CloudWatch alarms to start investigations and add
    # events to investigations. If you create your investigation group with
    # `CreateInvestigationGroup` and you want to enable alarms to do this,
    # you must use `PutInvestigationGroupPolicy` to create a resource policy
    # that grants this permission to CloudWatch alarms.
    #
    # For more information about configuring CloudWatch alarms, see [Using
    # Amazon CloudWatch
    # alarms](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/AlarmThatSendsEmail.html)
    rest_operation create_investigation_group, "CreateInvestigationGroup", ::AWS::AIOps::CreateInvestigationGroupRequest, ::AWS::AIOps::CreateInvestigationGroupResponse, "POST", "/investigationGroups",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException, ForbiddenException]

    # Returns the configuration information for the specified investigation
    # group.
    rest_operation get_investigation_group, "GetInvestigationGroup", ::AWS::AIOps::GetInvestigationGroupRequest, ::AWS::AIOps::GetInvestigationGroupResponse, "GET", "/investigationGroups/{identifier}", path_shape: "GetInvestigationGroupRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ConflictException, ForbiddenException, ValidationException]

    # Updates the configuration of the specified investigation group.
    rest_operation update_investigation_group, "UpdateInvestigationGroup", ::AWS::AIOps::UpdateInvestigationGroupRequest, ::AWS::AIOps::UpdateInvestigationGroupResponse, "PATCH", "/investigationGroups/{identifier}", path_shape: "UpdateInvestigationGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ForbiddenException]

    # Deletes the specified investigation group from your account. You can
    # currently have one investigation group per Region in your account.
    # After you delete an investigation group, you can later create a new
    # investigation group in the same Region.
    rest_operation delete_investigation_group, "DeleteInvestigationGroup", ::AWS::AIOps::DeleteInvestigationGroupRequest, nil, "DELETE", "/investigationGroups/{identifier}", return_type: Nil, path_shape: "DeleteInvestigationGroupRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ConflictException, ForbiddenException, ValidationException]

    # Returns the ARN and name of each investigation group in the account.
    rest_operation list_investigation_groups, "ListInvestigationGroups", ::AWS::AIOps::ListInvestigationGroupsRequest, ::AWS::AIOps::ListInvestigationGroupsResponse, "GET", "/investigationGroups",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ConflictException, ForbiddenException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns the JSON of the IAM resource policy associated with the
    # specified investigation group in a string. For example,
    # `{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"aiops.alarms.cloudwatch.amazonaws.com\"},\"Action\":[\"aiops:CreateInvestigation\",\"aiops:CreateInvestigationEvent\"],\"Resource\":\"*\",\"Condition\":{\"StringEquals\":{\"aws:SourceAccount\":\"111122223333\"},\"ArnLike\":{\"aws:SourceArn\":\"arn:aws:cloudwatch:us-east-1:111122223333:alarm:*\"}}}]}`.
    rest_operation get_investigation_group_policy, "GetInvestigationGroupPolicy", ::AWS::AIOps::GetInvestigationGroupPolicyRequest, ::AWS::AIOps::GetInvestigationGroupPolicyResponse, "GET", "/investigationGroups/{identifier}/policy", path_shape: "GetInvestigationGroupPolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ForbiddenException]

    # Removes the IAM resource policy from being associated with the
    # investigation group that you specify.
    rest_operation delete_investigation_group_policy, "DeleteInvestigationGroupPolicy", ::AWS::AIOps::DeleteInvestigationGroupPolicyRequest, ::AWS::AIOps::DeleteInvestigationGroupPolicyResponse, "DELETE", "/investigationGroups/{identifier}/policy", path_shape: "DeleteInvestigationGroupPolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ForbiddenException]

    # Creates an IAM resource policy and assigns it to the specified
    # investigation group.
    #
    # If you create your investigation group with `CreateInvestigationGroup`
    # and you want to enable CloudWatch alarms to create investigations and
    # add events to investigations, you must use this operation to create a
    # policy similar to this example.
    #
    # `{ "Version": "2008-10-17", "Statement": [ { "Effect": "Allow",
    # "Principal": { "Service": "aiops.alarms.cloudwatch.amazonaws.com" },
    # "Action": [ "aiops:CreateInvestigation",
    # "aiops:CreateInvestigationEvent" ], "Resource": "*", "Condition": {
    # "StringEquals": { "aws:SourceAccount": "account-id" }, "ArnLike": {
    # "aws:SourceArn": "arn:aws:cloudwatch:region:account-id:alarm:*" } } }
    # ] }`
    rest_operation put_investigation_group_policy, "PutInvestigationGroupPolicy", ::AWS::AIOps::PutInvestigationGroupPolicyRequest, ::AWS::AIOps::PutInvestigationGroupPolicyResponse, "POST", "/investigationGroups/{identifier}/policy", path_shape: "PutInvestigationGroupPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ForbiddenException]

    def list_investigation_groups_pages(input : ListInvestigationGroupsRequest) : ::Iterator(ListInvestigationGroupsResponse)
      Paginators::ListInvestigationGroups.new(self, input)
    end

    define_kwargs_overload(:list_investigation_groups_pages, ListInvestigationGroupsRequest, ::Iterator(ListInvestigationGroupsResponse))

    def list_investigation_groups_each_item(input : ListInvestigationGroupsRequest) : ::Iterator(ListInvestigationGroupsModel)
      list_investigation_groups_pages(input).flat_map do |page|
        page.investigation_groups || ::Array(ListInvestigationGroupsModel?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_investigation_groups_each_item, ListInvestigationGroupsRequest, ::Iterator(ListInvestigationGroupsModel))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_investigation_group, input: CreateInvestigationGroupRequest, output: CreateInvestigationGroupResponse, kind: :request},
      {name: :get_investigation_group, input: GetInvestigationGroupRequest, output: GetInvestigationGroupResponse, kind: :request},
      {name: :update_investigation_group, input: UpdateInvestigationGroupRequest, output: UpdateInvestigationGroupResponse, kind: :request},
      {name: :delete_investigation_group, input: DeleteInvestigationGroupRequest, output: Nil, kind: :request},
      {name: :list_investigation_groups, input: ListInvestigationGroupsRequest, output: ListInvestigationGroupsResponse, kind: :request},
      {name: :get_investigation_group_policy, input: GetInvestigationGroupPolicyRequest, output: GetInvestigationGroupPolicyResponse, kind: :request},
      {name: :delete_investigation_group_policy, input: DeleteInvestigationGroupPolicyRequest, output: DeleteInvestigationGroupPolicyResponse, kind: :request},
      {name: :put_investigation_group_policy, input: PutInvestigationGroupPolicyRequest, output: PutInvestigationGroupPolicyResponse, kind: :request},
    }
  end
end
