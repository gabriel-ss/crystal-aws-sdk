require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::BillingConductor
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "billingconductor", sdk_id: "billingconductor")
    end

    # Retrieves the margin summary report, which includes the Amazon Web
    # Services cost and charged amount (pro forma cost) by Amazon Web
    # Services service for a specific billing group.
    rest_operation get_billing_group_cost_report, "GetBillingGroupCostReport", ::AWS::BillingConductor::GetBillingGroupCostReportRequest, ::AWS::BillingConductor::GetBillingGroupCostReportResponse, "POST", "/get-billing-group-cost-report",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the auto billing group creation preference for a billing
    # transfer.
    rest_operation get_billing_transfer_preference, "GetBillingTransferPreference", ::AWS::BillingConductor::GetBillingTransferPreferenceRequest, ::AWS::BillingConductor::GetBillingTransferPreferenceResponse, "POST", "/get-billing-transfer-preference",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This is a paginated call to list linked accounts that are linked to
    # the payer account for the specified time period. If no information is
    # provided, the current billing period is used. The response will
    # optionally include the billing group that's associated with the linked
    # account.
    rest_operation list_account_associations, "ListAccountAssociations", ::AWS::BillingConductor::ListAccountAssociationsRequest, ::AWS::BillingConductor::ListAccountAssociationsResponse, "POST", "/list-account-associations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # A paginated call to retrieve a summary report of actual Amazon Web
    # Services charges and the calculated Amazon Web Services charges based
    # on the associated pricing plan of a billing group.
    rest_operation list_billing_group_cost_reports, "ListBillingGroupCostReports", ::AWS::BillingConductor::ListBillingGroupCostReportsRequest, ::AWS::BillingConductor::ListBillingGroupCostReportsResponse, "POST", "/list-billing-group-cost-reports",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # A list the tags for a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::BillingConductor::ListTagsForResourceRequest, ::AWS::BillingConductor::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates the specified tags to a resource with the specified
    # `resourceArn`. If existing tags on a resource are not specified in the
    # request parameters, they are not changed.
    rest_operation tag_resource, "TagResource", ::AWS::BillingConductor::TagResourceRequest, ::AWS::BillingConductor::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes specified tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::BillingConductor::UntagResourceRequest, ::AWS::BillingConductor::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Sets the auto billing group creation preference for a billing
    # transfer. When the preference is enabled, Billing Conductor
    # automatically creates an indirect billing transfer billing group in
    # your account, with the pricing plan that you specify, for each account
    # that transfers its bill to the bill source account of this billing
    # transfer. The preference applies only to billing groups that are
    # created after you enable it.
    #
    # Enabling the preference requires the `iam:CreateServiceLinkedRole`
    # permission. While a pricing plan is specified in an enabled
    # preference, you can't delete that pricing plan.
    rest_operation update_billing_transfer_preference, "UpdateBillingTransferPreference", ::AWS::BillingConductor::UpdateBillingTransferPreferenceRequest, ::AWS::BillingConductor::UpdateBillingTransferPreferenceResponse, "PUT", "/update-billing-transfer-preference",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a billing group that resembles a consolidated billing family
    # that Amazon Web Services charges, based off of the predefined pricing
    # plan computation.
    rest_operation create_billing_group, "CreateBillingGroup", ::AWS::BillingConductor::CreateBillingGroupRequest, ::AWS::BillingConductor::CreateBillingGroupResponse, "POST", "/create-billing-group",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceLimitExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # This updates an existing billing group.
    rest_operation update_billing_group, "UpdateBillingGroup", ::AWS::BillingConductor::UpdateBillingGroupRequest, ::AWS::BillingConductor::UpdateBillingGroupResponse, "POST", "/update-billing-group",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a billing group.
    rest_operation delete_billing_group, "DeleteBillingGroup", ::AWS::BillingConductor::DeleteBillingGroupRequest, ::AWS::BillingConductor::DeleteBillingGroupResponse, "POST", "/delete-billing-group",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # A paginated call to retrieve a list of billing groups for the given
    # billing period. If you don't provide a billing group, the current
    # billing period is used.
    rest_operation list_billing_groups, "ListBillingGroups", ::AWS::BillingConductor::ListBillingGroupsRequest, ::AWS::BillingConductor::ListBillingGroupsResponse, "POST", "/list-billing-groups",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Connects an array of account IDs in a consolidated billing family to a
    # predefined billing group. The account IDs must be a part of the
    # consolidated billing family during the current month, and not already
    # associated with another billing group. The maximum number of accounts
    # that can be associated in one call is 30.
    rest_operation associate_accounts, "AssociateAccounts", ::AWS::BillingConductor::AssociateAccountsRequest, ::AWS::BillingConductor::AssociateAccountsResponse, "POST", "/associate-accounts",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceLimitExceededException, ThrottlingException, ValidationException]

    # Removes the specified list of account IDs from the given billing
    # group.
    rest_operation disassociate_accounts, "DisassociateAccounts", ::AWS::BillingConductor::DisassociateAccountsRequest, ::AWS::BillingConductor::DisassociateAccountsResponse, "POST", "/disassociate-accounts",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a custom line item that can be used to create a one-time fixed
    # charge that can be applied to a single billing group for the current
    # or previous billing period. The one-time fixed charge is either a fee
    # or discount.
    rest_operation create_custom_line_item, "CreateCustomLineItem", ::AWS::BillingConductor::CreateCustomLineItemRequest, ::AWS::BillingConductor::CreateCustomLineItemResponse, "POST", "/create-custom-line-item",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceLimitExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Update an existing custom line item in the current or previous billing
    # period.
    rest_operation update_custom_line_item, "UpdateCustomLineItem", ::AWS::BillingConductor::UpdateCustomLineItemRequest, ::AWS::BillingConductor::UpdateCustomLineItemResponse, "POST", "/update-custom-line-item",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes the custom line item identified by the given ARN in the
    # current, or previous billing period.
    rest_operation delete_custom_line_item, "DeleteCustomLineItem", ::AWS::BillingConductor::DeleteCustomLineItemRequest, ::AWS::BillingConductor::DeleteCustomLineItemResponse, "POST", "/delete-custom-line-item",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # A paginated call to get a list of all custom line items (FFLIs) for
    # the given billing period. If you don't provide a billing period, the
    # current billing period is used.
    rest_operation list_custom_line_items, "ListCustomLineItems", ::AWS::BillingConductor::ListCustomLineItemsRequest, ::AWS::BillingConductor::ListCustomLineItemsResponse, "POST", "/list-custom-line-items",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Associates a batch of resources to a percentage custom line item.
    rest_operation batch_associate_resources_to_custom_line_item, "BatchAssociateResourcesToCustomLineItem", ::AWS::BillingConductor::BatchAssociateResourcesToCustomLineItemRequest, ::AWS::BillingConductor::BatchAssociateResourcesToCustomLineItemResponse, "PUT", "/batch-associate-resources-to-custom-line-item",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceLimitExceededException, ThrottlingException, ValidationException]

    # Disassociates a batch of resources from a percentage custom line item.
    rest_operation batch_disassociate_resources_from_custom_line_item, "BatchDisassociateResourcesFromCustomLineItem", ::AWS::BillingConductor::BatchDisassociateResourcesFromCustomLineItemRequest, ::AWS::BillingConductor::BatchDisassociateResourcesFromCustomLineItemResponse, "PUT", "/batch-disassociate-resources-from-custom-line-item",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # A paginated call to get a list of all custom line item versions.
    rest_operation list_custom_line_item_versions, "ListCustomLineItemVersions", ::AWS::BillingConductor::ListCustomLineItemVersionsRequest, ::AWS::BillingConductor::ListCustomLineItemVersionsResponse, "POST", "/list-custom-line-item-versions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # List the resources that are associated to a custom line item.
    rest_operation list_resources_associated_to_custom_line_item, "ListResourcesAssociatedToCustomLineItem", ::AWS::BillingConductor::ListResourcesAssociatedToCustomLineItemRequest, ::AWS::BillingConductor::ListResourcesAssociatedToCustomLineItemResponse, "POST", "/list-resources-associated-to-custom-line-item",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a pricing plan that is used for computing Amazon Web Services
    # charges for billing groups.
    rest_operation create_pricing_plan, "CreatePricingPlan", ::AWS::BillingConductor::CreatePricingPlanRequest, ::AWS::BillingConductor::CreatePricingPlanResponse, "POST", "/create-pricing-plan",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceLimitExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # This updates an existing pricing plan.
    rest_operation update_pricing_plan, "UpdatePricingPlan", ::AWS::BillingConductor::UpdatePricingPlanRequest, ::AWS::BillingConductor::UpdatePricingPlanResponse, "PUT", "/update-pricing-plan",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a pricing plan. The pricing plan must not be associated with
    # any billing groups to delete successfully.
    rest_operation delete_pricing_plan, "DeletePricingPlan", ::AWS::BillingConductor::DeletePricingPlanRequest, ::AWS::BillingConductor::DeletePricingPlanResponse, "POST", "/delete-pricing-plan",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # A paginated call to get pricing plans for the given billing period. If
    # you don't provide a billing period, the current billing period is
    # used.
    rest_operation list_pricing_plans, "ListPricingPlans", ::AWS::BillingConductor::ListPricingPlansRequest, ::AWS::BillingConductor::ListPricingPlansResponse, "POST", "/list-pricing-plans",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Connects an array of `PricingRuleArns` to a defined `PricingPlan`. The
    # maximum number `PricingRuleArn` that can be associated in one call is
    # 30.
    rest_operation associate_pricing_rules, "AssociatePricingRules", ::AWS::BillingConductor::AssociatePricingRulesRequest, ::AWS::BillingConductor::AssociatePricingRulesResponse, "PUT", "/associate-pricing-rules",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceLimitExceededException, ThrottlingException, ValidationException]

    # Disassociates a list of pricing rules from a pricing plan.
    rest_operation disassociate_pricing_rules, "DisassociatePricingRules", ::AWS::BillingConductor::DisassociatePricingRulesRequest, ::AWS::BillingConductor::DisassociatePricingRulesResponse, "PUT", "/disassociate-pricing-rules",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # A list of the pricing plans that are associated with a pricing rule.
    rest_operation list_pricing_plans_associated_with_pricing_rule, "ListPricingPlansAssociatedWithPricingRule", ::AWS::BillingConductor::ListPricingPlansAssociatedWithPricingRuleRequest, ::AWS::BillingConductor::ListPricingPlansAssociatedWithPricingRuleResponse, "POST", "/list-pricing-plans-associated-with-pricing-rule",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a pricing rule can be associated to a pricing plan, or a set
    # of pricing plans.
    rest_operation create_pricing_rule, "CreatePricingRule", ::AWS::BillingConductor::CreatePricingRuleRequest, ::AWS::BillingConductor::CreatePricingRuleResponse, "POST", "/create-pricing-rule",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceLimitExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Updates an existing pricing rule.
    rest_operation update_pricing_rule, "UpdatePricingRule", ::AWS::BillingConductor::UpdatePricingRuleRequest, ::AWS::BillingConductor::UpdatePricingRuleResponse, "PUT", "/update-pricing-rule",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes the pricing rule that's identified by the input Amazon
    # Resource Name (ARN).
    rest_operation delete_pricing_rule, "DeletePricingRule", ::AWS::BillingConductor::DeletePricingRuleRequest, ::AWS::BillingConductor::DeletePricingRuleResponse, "POST", "/delete-pricing-rule",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Describes a pricing rule that can be associated to a pricing plan, or
    # set of pricing plans.
    rest_operation list_pricing_rules, "ListPricingRules", ::AWS::BillingConductor::ListPricingRulesRequest, ::AWS::BillingConductor::ListPricingRulesResponse, "POST", "/list-pricing-rules",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the pricing rules that are associated with a pricing plan.
    rest_operation list_pricing_rules_associated_to_pricing_plan, "ListPricingRulesAssociatedToPricingPlan", ::AWS::BillingConductor::ListPricingRulesAssociatedToPricingPlanRequest, ::AWS::BillingConductor::ListPricingRulesAssociatedToPricingPlanResponse, "POST", "/list-pricing-rules-associated-to-pricing-plan",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def get_billing_group_cost_report_pages(input : GetBillingGroupCostReportRequest) : ::Iterator(GetBillingGroupCostReportResponse)
      Paginators::GetBillingGroupCostReport.new(self, input)
    end

    define_kwargs_overload(:get_billing_group_cost_report_pages, GetBillingGroupCostReportRequest, ::Iterator(GetBillingGroupCostReportResponse))

    def get_billing_group_cost_report_each_item(input : GetBillingGroupCostReportRequest) : ::Iterator(BillingGroupCostReportResultElement)
      get_billing_group_cost_report_pages(input).flat_map do |page|
        page.billing_group_cost_report_results || ::Array(BillingGroupCostReportResultElement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_billing_group_cost_report_each_item, GetBillingGroupCostReportRequest, ::Iterator(BillingGroupCostReportResultElement))

    def list_account_associations_pages(input : ListAccountAssociationsRequest) : ::Iterator(ListAccountAssociationsResponse)
      Paginators::ListAccountAssociations.new(self, input)
    end

    define_kwargs_overload(:list_account_associations_pages, ListAccountAssociationsRequest, ::Iterator(ListAccountAssociationsResponse))

    def list_account_associations_each_item(input : ListAccountAssociationsRequest) : ::Iterator(AccountAssociationsListElement)
      list_account_associations_pages(input).flat_map do |page|
        page.linked_accounts || ::Array(AccountAssociationsListElement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_account_associations_each_item, ListAccountAssociationsRequest, ::Iterator(AccountAssociationsListElement))

    def list_billing_group_cost_reports_pages(input : ListBillingGroupCostReportsRequest) : ::Iterator(ListBillingGroupCostReportsResponse)
      Paginators::ListBillingGroupCostReports.new(self, input)
    end

    define_kwargs_overload(:list_billing_group_cost_reports_pages, ListBillingGroupCostReportsRequest, ::Iterator(ListBillingGroupCostReportsResponse))

    def list_billing_group_cost_reports_each_item(input : ListBillingGroupCostReportsRequest) : ::Iterator(BillingGroupCostReportElement)
      list_billing_group_cost_reports_pages(input).flat_map do |page|
        page.billing_group_cost_reports || ::Array(BillingGroupCostReportElement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_billing_group_cost_reports_each_item, ListBillingGroupCostReportsRequest, ::Iterator(BillingGroupCostReportElement))

    def list_billing_groups_pages(input : ListBillingGroupsRequest) : ::Iterator(ListBillingGroupsResponse)
      Paginators::ListBillingGroups.new(self, input)
    end

    define_kwargs_overload(:list_billing_groups_pages, ListBillingGroupsRequest, ::Iterator(ListBillingGroupsResponse))

    def list_billing_groups_each_item(input : ListBillingGroupsRequest) : ::Iterator(BillingGroupListElement)
      list_billing_groups_pages(input).flat_map do |page|
        page.billing_groups || ::Array(BillingGroupListElement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_billing_groups_each_item, ListBillingGroupsRequest, ::Iterator(BillingGroupListElement))

    def list_custom_line_items_pages(input : ListCustomLineItemsRequest) : ::Iterator(ListCustomLineItemsResponse)
      Paginators::ListCustomLineItems.new(self, input)
    end

    define_kwargs_overload(:list_custom_line_items_pages, ListCustomLineItemsRequest, ::Iterator(ListCustomLineItemsResponse))

    def list_custom_line_items_each_item(input : ListCustomLineItemsRequest) : ::Iterator(CustomLineItemListElement)
      list_custom_line_items_pages(input).flat_map do |page|
        page.custom_line_items || ::Array(CustomLineItemListElement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_line_items_each_item, ListCustomLineItemsRequest, ::Iterator(CustomLineItemListElement))

    def list_custom_line_item_versions_pages(input : ListCustomLineItemVersionsRequest) : ::Iterator(ListCustomLineItemVersionsResponse)
      Paginators::ListCustomLineItemVersions.new(self, input)
    end

    define_kwargs_overload(:list_custom_line_item_versions_pages, ListCustomLineItemVersionsRequest, ::Iterator(ListCustomLineItemVersionsResponse))

    def list_custom_line_item_versions_each_item(input : ListCustomLineItemVersionsRequest) : ::Iterator(CustomLineItemVersionListElement)
      list_custom_line_item_versions_pages(input).flat_map do |page|
        page.custom_line_item_versions || ::Array(CustomLineItemVersionListElement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_line_item_versions_each_item, ListCustomLineItemVersionsRequest, ::Iterator(CustomLineItemVersionListElement))

    def list_resources_associated_to_custom_line_item_pages(input : ListResourcesAssociatedToCustomLineItemRequest) : ::Iterator(ListResourcesAssociatedToCustomLineItemResponse)
      Paginators::ListResourcesAssociatedToCustomLineItem.new(self, input)
    end

    define_kwargs_overload(:list_resources_associated_to_custom_line_item_pages, ListResourcesAssociatedToCustomLineItemRequest, ::Iterator(ListResourcesAssociatedToCustomLineItemResponse))

    def list_resources_associated_to_custom_line_item_each_item(input : ListResourcesAssociatedToCustomLineItemRequest) : ::Iterator(ListResourcesAssociatedToCustomLineItemResponseElement)
      list_resources_associated_to_custom_line_item_pages(input).flat_map do |page|
        page.associated_resources || ::Array(ListResourcesAssociatedToCustomLineItemResponseElement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resources_associated_to_custom_line_item_each_item, ListResourcesAssociatedToCustomLineItemRequest, ::Iterator(ListResourcesAssociatedToCustomLineItemResponseElement))

    def list_pricing_plans_pages(input : ListPricingPlansRequest) : ::Iterator(ListPricingPlansResponse)
      Paginators::ListPricingPlans.new(self, input)
    end

    define_kwargs_overload(:list_pricing_plans_pages, ListPricingPlansRequest, ::Iterator(ListPricingPlansResponse))

    def list_pricing_plans_each_item(input : ListPricingPlansRequest) : ::Iterator(PricingPlanListElement)
      list_pricing_plans_pages(input).flat_map do |page|
        page.pricing_plans || ::Array(PricingPlanListElement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pricing_plans_each_item, ListPricingPlansRequest, ::Iterator(PricingPlanListElement))

    def list_pricing_plans_associated_with_pricing_rule_pages(input : ListPricingPlansAssociatedWithPricingRuleRequest) : ::Iterator(ListPricingPlansAssociatedWithPricingRuleResponse)
      Paginators::ListPricingPlansAssociatedWithPricingRule.new(self, input)
    end

    define_kwargs_overload(:list_pricing_plans_associated_with_pricing_rule_pages, ListPricingPlansAssociatedWithPricingRuleRequest, ::Iterator(ListPricingPlansAssociatedWithPricingRuleResponse))

    def list_pricing_plans_associated_with_pricing_rule_each_item(input : ListPricingPlansAssociatedWithPricingRuleRequest) : ::Iterator(::String)
      list_pricing_plans_associated_with_pricing_rule_pages(input).flat_map do |page|
        page.pricing_plan_arns || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pricing_plans_associated_with_pricing_rule_each_item, ListPricingPlansAssociatedWithPricingRuleRequest, ::Iterator(::String))

    def list_pricing_rules_pages(input : ListPricingRulesRequest) : ::Iterator(ListPricingRulesResponse)
      Paginators::ListPricingRules.new(self, input)
    end

    define_kwargs_overload(:list_pricing_rules_pages, ListPricingRulesRequest, ::Iterator(ListPricingRulesResponse))

    def list_pricing_rules_each_item(input : ListPricingRulesRequest) : ::Iterator(PricingRuleListElement)
      list_pricing_rules_pages(input).flat_map do |page|
        page.pricing_rules || ::Array(PricingRuleListElement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pricing_rules_each_item, ListPricingRulesRequest, ::Iterator(PricingRuleListElement))

    def list_pricing_rules_associated_to_pricing_plan_pages(input : ListPricingRulesAssociatedToPricingPlanRequest) : ::Iterator(ListPricingRulesAssociatedToPricingPlanResponse)
      Paginators::ListPricingRulesAssociatedToPricingPlan.new(self, input)
    end

    define_kwargs_overload(:list_pricing_rules_associated_to_pricing_plan_pages, ListPricingRulesAssociatedToPricingPlanRequest, ::Iterator(ListPricingRulesAssociatedToPricingPlanResponse))

    def list_pricing_rules_associated_to_pricing_plan_each_item(input : ListPricingRulesAssociatedToPricingPlanRequest) : ::Iterator(::String)
      list_pricing_rules_associated_to_pricing_plan_pages(input).flat_map do |page|
        page.pricing_rule_arns || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pricing_rules_associated_to_pricing_plan_each_item, ListPricingRulesAssociatedToPricingPlanRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :get_billing_group_cost_report, input: GetBillingGroupCostReportRequest, output: GetBillingGroupCostReportResponse, kind: :request},
      {name: :get_billing_transfer_preference, input: GetBillingTransferPreferenceRequest, output: GetBillingTransferPreferenceResponse, kind: :request},
      {name: :list_account_associations, input: ListAccountAssociationsRequest, output: ListAccountAssociationsResponse, kind: :request},
      {name: :list_billing_group_cost_reports, input: ListBillingGroupCostReportsRequest, output: ListBillingGroupCostReportsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_billing_transfer_preference, input: UpdateBillingTransferPreferenceRequest, output: UpdateBillingTransferPreferenceResponse, kind: :request},
      {name: :create_billing_group, input: CreateBillingGroupRequest, output: CreateBillingGroupResponse, kind: :request},
      {name: :update_billing_group, input: UpdateBillingGroupRequest, output: UpdateBillingGroupResponse, kind: :request},
      {name: :delete_billing_group, input: DeleteBillingGroupRequest, output: DeleteBillingGroupResponse, kind: :request},
      {name: :list_billing_groups, input: ListBillingGroupsRequest, output: ListBillingGroupsResponse, kind: :request},
      {name: :associate_accounts, input: AssociateAccountsRequest, output: AssociateAccountsResponse, kind: :request},
      {name: :disassociate_accounts, input: DisassociateAccountsRequest, output: DisassociateAccountsResponse, kind: :request},
      {name: :create_custom_line_item, input: CreateCustomLineItemRequest, output: CreateCustomLineItemResponse, kind: :request},
      {name: :update_custom_line_item, input: UpdateCustomLineItemRequest, output: UpdateCustomLineItemResponse, kind: :request},
      {name: :delete_custom_line_item, input: DeleteCustomLineItemRequest, output: DeleteCustomLineItemResponse, kind: :request},
      {name: :list_custom_line_items, input: ListCustomLineItemsRequest, output: ListCustomLineItemsResponse, kind: :request},
      {name: :batch_associate_resources_to_custom_line_item, input: BatchAssociateResourcesToCustomLineItemRequest, output: BatchAssociateResourcesToCustomLineItemResponse, kind: :request},
      {name: :batch_disassociate_resources_from_custom_line_item, input: BatchDisassociateResourcesFromCustomLineItemRequest, output: BatchDisassociateResourcesFromCustomLineItemResponse, kind: :request},
      {name: :list_custom_line_item_versions, input: ListCustomLineItemVersionsRequest, output: ListCustomLineItemVersionsResponse, kind: :request},
      {name: :list_resources_associated_to_custom_line_item, input: ListResourcesAssociatedToCustomLineItemRequest, output: ListResourcesAssociatedToCustomLineItemResponse, kind: :request},
      {name: :create_pricing_plan, input: CreatePricingPlanRequest, output: CreatePricingPlanResponse, kind: :request},
      {name: :update_pricing_plan, input: UpdatePricingPlanRequest, output: UpdatePricingPlanResponse, kind: :request},
      {name: :delete_pricing_plan, input: DeletePricingPlanRequest, output: DeletePricingPlanResponse, kind: :request},
      {name: :list_pricing_plans, input: ListPricingPlansRequest, output: ListPricingPlansResponse, kind: :request},
      {name: :associate_pricing_rules, input: AssociatePricingRulesRequest, output: AssociatePricingRulesResponse, kind: :request},
      {name: :disassociate_pricing_rules, input: DisassociatePricingRulesRequest, output: DisassociatePricingRulesResponse, kind: :request},
      {name: :list_pricing_plans_associated_with_pricing_rule, input: ListPricingPlansAssociatedWithPricingRuleRequest, output: ListPricingPlansAssociatedWithPricingRuleResponse, kind: :request},
      {name: :create_pricing_rule, input: CreatePricingRuleRequest, output: CreatePricingRuleResponse, kind: :request},
      {name: :update_pricing_rule, input: UpdatePricingRuleRequest, output: UpdatePricingRuleResponse, kind: :request},
      {name: :delete_pricing_rule, input: DeletePricingRuleRequest, output: DeletePricingRuleResponse, kind: :request},
      {name: :list_pricing_rules, input: ListPricingRulesRequest, output: ListPricingRulesResponse, kind: :request},
      {name: :list_pricing_rules_associated_to_pricing_plan, input: ListPricingRulesAssociatedToPricingPlanRequest, output: ListPricingRulesAssociatedToPricingPlanResponse, kind: :request},
    }
  end
end
