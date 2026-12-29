require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Rbin
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("rbin", config, sdk_id: "rbin")
    end

    # Creates a Recycle Bin retention rule. You can create two types of
    # retention rules:
    #
    # - **Tag-level retention rules** - These retention rules use resource
    #   tags to identify the resources to protect. For each retention rule,
    #   you specify one or more tag key and value pairs. Resources (of the
    #   specified type) that have at least one of these tag key and value
    #   pairs are automatically retained in the Recycle Bin upon deletion.
    #   Use this type of retention rule to protect specific resources in
    #   your account based on their tags.
    # - **Region-level retention rules** - These retention rules, by
    #   default, apply to all of the resources (of the specified type) in
    #   the Region, even if the resources are not tagged. However, you can
    #   specify exclusion tags to exclude resources that have specific tags.
    #   Use this type of retention rule to protect all resources of a
    #   specific type in a Region.
    #
    # For more information, see [Create Recycle Bin retention
    # rules](https://docs.aws.amazon.com/ebs/latest/userguide/recycle-bin.html)
    # in the *Amazon EBS User Guide*.
    rest_operation create_rule, "CreateRule", ::AWS::Rbin::CreateRuleRequest, ::AWS::Rbin::CreateRuleResponse, "POST", "/rules",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ServiceQuotaExceededException, ValidationException]

    # Deletes a Recycle Bin retention rule. For more information, see
    # [Delete Recycle Bin retention
    # rules](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/recycle-bin-working-with-rules.html#recycle-bin-delete-rule)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    rest_operation delete_rule, "DeleteRule", ::AWS::Rbin::DeleteRuleRequest, ::AWS::Rbin::DeleteRuleResponse, "DELETE", "/rules/{Identifier}", path_shape: "DeleteRuleRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets information about a Recycle Bin retention rule.
    rest_operation get_rule, "GetRule", ::AWS::Rbin::GetRuleRequest, ::AWS::Rbin::GetRuleResponse, "GET", "/rules/{Identifier}", path_shape: "GetRuleRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the Recycle Bin retention rules in the Region.
    rest_operation list_rules, "ListRules", ::AWS::Rbin::ListRulesRequest, ::AWS::Rbin::ListRulesResponse, "POST", "/list-rules",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Lists the tags assigned to a retention rule.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Rbin::ListTagsForResourceRequest, ::AWS::Rbin::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Locks a Region-level retention rule. A locked retention rule can't be
    # modified or deleted.
    #
    # **Note:**
    #
    # You can't lock tag-level retention rules, or Region-level retention
    # rules that have exclusion tags.
    rest_operation lock_rule, "LockRule", ::AWS::Rbin::LockRuleRequest, ::AWS::Rbin::LockRuleResponse, "PATCH", "/rules/{Identifier}/lock", path_shape: "LockRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Assigns tags to the specified retention rule.
    rest_operation tag_resource, "TagResource", ::AWS::Rbin::TagResourceRequest, ::AWS::Rbin::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Unlocks a retention rule. After a retention rule is unlocked, it can
    # be modified or deleted only after the unlock delay period expires.
    rest_operation unlock_rule, "UnlockRule", ::AWS::Rbin::UnlockRuleRequest, ::AWS::Rbin::UnlockRuleResponse, "PATCH", "/rules/{Identifier}/unlock", path_shape: "UnlockRuleRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Unassigns a tag from a retention rule.
    rest_operation untag_resource, "UntagResource", ::AWS::Rbin::UntagResourceRequest, ::AWS::Rbin::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates an existing Recycle Bin retention rule. You can update a
    # retention rule's description, resource tags, and retention period at
    # any time after creation. You can't update a retention rule's resource
    # type after creation. For more information, see [Update Recycle Bin
    # retention
    # rules](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/recycle-bin-working-with-rules.html#recycle-bin-update-rule)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    rest_operation update_rule, "UpdateRule", ::AWS::Rbin::UpdateRuleRequest, ::AWS::Rbin::UpdateRuleResponse, "PATCH", "/rules/{Identifier}", path_shape: "UpdateRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    def list_rules_pages(input : ListRulesRequest) : ::Iterator(ListRulesResponse)
      Paginators::ListRules.new(self, input)
    end

    define_kwargs_overload(:list_rules_pages, ListRulesRequest, ::Iterator(ListRulesResponse))

    def list_rules_each_item(input : ListRulesRequest) : ::Iterator(RuleSummary)
      list_rules_pages(input).flat_map do |page|
        page.rules || ::Array(RuleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rules_each_item, ListRulesRequest, ::Iterator(RuleSummary))
    OPERATIONS = {
      {name: :create_rule, input: CreateRuleRequest, output: CreateRuleResponse, kind: :request},
      {name: :delete_rule, input: DeleteRuleRequest, output: DeleteRuleResponse, kind: :request},
      {name: :get_rule, input: GetRuleRequest, output: GetRuleResponse, kind: :request},
      {name: :list_rules, input: ListRulesRequest, output: ListRulesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :lock_rule, input: LockRuleRequest, output: LockRuleResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :unlock_rule, input: UnlockRuleRequest, output: UnlockRuleResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_rule, input: UpdateRuleRequest, output: UpdateRuleResponse, kind: :request},
    }
  end
end
