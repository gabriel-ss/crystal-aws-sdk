require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::ComputeOptimizerAutomation
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("ComputeOptimizerAutomationService", "aco-automation", config, sdk_id: "Compute Optimizer Automation")
    end

    # Associates one or more member accounts with your organization's
    # management account, enabling centralized implementation of
    # optimization actions across those accounts. Once associated, the
    # management account (or a delegated administrator) can apply
    # recommended actions to the member account. When you associate a member
    # account, its organization rule mode is automatically set to "Any
    # allowed," which permits the management account to create Automation
    # rules that automatically apply actions to that account. If the member
    # account has not previously enabled the Automation feature, the
    # association process automatically enables it.
    #
    # Requests that include an account to which an organization enrollment
    # configuration applies are rejected.
    #
    # **Note:**
    #
    # Only the management account or a delegated administrator can perform
    # this action.
    cbor_operation associate_accounts, "AssociateAccounts", ::AWS::ComputeOptimizerAutomation::AssociateAccountsRequest, ::AWS::ComputeOptimizerAutomation::AssociateAccountsResponse,
      errors: [AccessDeniedException, ForbiddenException, IdempotencyTokenInUseException, IdempotentParameterMismatchException, InternalServerException, InvalidParameterValueException, NotManagementAccountException, OptInRequiredException, ServiceUnavailableException, ThrottlingException],
      idempotency_token: true

    # Creates a new automation rule to apply recommended actions to
    # resources based on specified criteria.
    cbor_operation create_automation_rule, "CreateAutomationRule", ::AWS::ComputeOptimizerAutomation::CreateAutomationRuleRequest, ::AWS::ComputeOptimizerAutomation::CreateAutomationRuleResponse,
      errors: [AccessDeniedException, ForbiddenException, IdempotencyTokenInUseException, IdempotentParameterMismatchException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ResourceNotFoundException, ServiceQuotaExceededException, ServiceUnavailableException, ThrottlingException],
      idempotency_token: true

    # Deletes an existing automation rule.
    cbor_operation delete_automation_rule, "DeleteAutomationRule", ::AWS::ComputeOptimizerAutomation::DeleteAutomationRuleRequest, ::AWS::ComputeOptimizerAutomation::DeleteAutomationRuleResponse,
      errors: [AccessDeniedException, ForbiddenException, IdempotencyTokenInUseException, IdempotentParameterMismatchException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException],
      idempotency_token: true

    # Deletes the specified configuration types from an organization
    # enrollment configuration. After deletion, Automation stays enabled for
    # affected accounts and earlier account associations aren't restored.
    # Affected accounts inherit the organization rule mode from the closest
    # parent that has an organization enrollment configuration, or get None
    # allowed if no parent has one.
    #
    # **Note:**
    #
    # Only the management account or a delegated administrator can perform
    # this action.
    cbor_operation delete_organization_enrollment_configuration, "DeleteOrganizationEnrollmentConfiguration", ::AWS::ComputeOptimizerAutomation::DeleteOrganizationEnrollmentConfigurationRequest, ::AWS::ComputeOptimizerAutomation::DeleteOrganizationEnrollmentConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, ForbiddenException, IdempotencyTokenInUseException, IdempotentParameterMismatchException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ServiceUnavailableException, ThrottlingException],
      idempotency_token: true

    # Disassociates member accounts from your organization's management
    # account, removing centralized automation capabilities. Once
    # disassociated, organization rules no longer apply to the member
    # account, and the management account (or delegated administrator) can't
    # create automation rules for that account.
    #
    # Requests that include an account to which an organization enrollment
    # configuration applies are rejected.
    #
    # **Note:**
    #
    # Only the management account or a delegated administrator can perform
    # this action.
    cbor_operation disassociate_accounts, "DisassociateAccounts", ::AWS::ComputeOptimizerAutomation::DisassociateAccountsRequest, ::AWS::ComputeOptimizerAutomation::DisassociateAccountsResponse,
      errors: [AccessDeniedException, ForbiddenException, IdempotencyTokenInUseException, IdempotentParameterMismatchException, InternalServerException, InvalidParameterValueException, NotManagementAccountException, OptInRequiredException, ServiceUnavailableException, ThrottlingException],
      idempotency_token: true

    # Retrieves details about a specific automation event.
    cbor_operation get_automation_event, "GetAutomationEvent", ::AWS::ComputeOptimizerAutomation::GetAutomationEventRequest, ::AWS::ComputeOptimizerAutomation::GetAutomationEventResponse,
      errors: [AccessDeniedException, ForbiddenException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Retrieves details about a specific automation rule.
    cbor_operation get_automation_rule, "GetAutomationRule", ::AWS::ComputeOptimizerAutomation::GetAutomationRuleRequest, ::AWS::ComputeOptimizerAutomation::GetAutomationRuleResponse,
      errors: [AccessDeniedException, ForbiddenException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Retrieves the current enrollment configuration for Compute Optimizer
    # Automation.
    cbor_operation get_enrollment_configuration, "GetEnrollmentConfiguration", ::AWS::ComputeOptimizerAutomation::GetEnrollmentConfigurationRequest, ::AWS::ComputeOptimizerAutomation::GetEnrollmentConfigurationResponse,
      errors: [AccessDeniedException, ForbiddenException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Lists the accounts in your organization that are enrolled in Compute
    # Optimizer and whether they have enabled Automation.
    #
    # **Note:**
    #
    # Only the management account or a delegated administrator can perform
    # this action.
    cbor_operation list_accounts, "ListAccounts", ::AWS::ComputeOptimizerAutomation::ListAccountsRequest, ::AWS::ComputeOptimizerAutomation::ListAccountsResponse,
      errors: [AccessDeniedException, ForbiddenException, InternalServerException, InvalidParameterValueException, NotManagementAccountException, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Lists automation events based on specified filters. You can retrieve
    # events that were created within the past year.
    cbor_operation list_automation_events, "ListAutomationEvents", ::AWS::ComputeOptimizerAutomation::ListAutomationEventsRequest, ::AWS::ComputeOptimizerAutomation::ListAutomationEventsResponse,
      errors: [AccessDeniedException, ForbiddenException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Lists the steps for a specific automation event. You can only list
    # steps for events created within the past year.
    cbor_operation list_automation_event_steps, "ListAutomationEventSteps", ::AWS::ComputeOptimizerAutomation::ListAutomationEventStepsRequest, ::AWS::ComputeOptimizerAutomation::ListAutomationEventStepsResponse,
      errors: [AccessDeniedException, ForbiddenException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Provides a summary of automation events based on specified filters.
    # Only events created within the past year will be included in the
    # summary.
    cbor_operation list_automation_event_summaries, "ListAutomationEventSummaries", ::AWS::ComputeOptimizerAutomation::ListAutomationEventSummariesRequest, ::AWS::ComputeOptimizerAutomation::ListAutomationEventSummariesResponse,
      errors: [AccessDeniedException, ForbiddenException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Returns a preview of the recommended actions that match your
    # Automation rule's configuration and criteria.
    cbor_operation list_automation_rule_preview, "ListAutomationRulePreview", ::AWS::ComputeOptimizerAutomation::ListAutomationRulePreviewRequest, ::AWS::ComputeOptimizerAutomation::ListAutomationRulePreviewResponse,
      errors: [AccessDeniedException, ForbiddenException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Returns a summary of the recommended actions that match your rule
    # preview configuration and criteria.
    cbor_operation list_automation_rule_preview_summaries, "ListAutomationRulePreviewSummaries", ::AWS::ComputeOptimizerAutomation::ListAutomationRulePreviewSummariesRequest, ::AWS::ComputeOptimizerAutomation::ListAutomationRulePreviewSummariesResponse,
      errors: [AccessDeniedException, ForbiddenException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Lists the automation rules that match specified filters.
    cbor_operation list_automation_rules, "ListAutomationRules", ::AWS::ComputeOptimizerAutomation::ListAutomationRulesRequest, ::AWS::ComputeOptimizerAutomation::ListAutomationRulesResponse,
      errors: [AccessDeniedException, ForbiddenException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Lists the organization root and organizational units (OUs), including
    # whether an applicable organization enrollment configuration enables
    # Automation for member accounts and the effective organization rule
    # mode for each root or OU.
    #
    # **Note:**
    #
    # Only the management account or a delegated administrator can perform
    # this action.
    cbor_operation list_organizational_units, "ListOrganizationalUnits", ::AWS::ComputeOptimizerAutomation::ListOrganizationalUnitsRequest, ::AWS::ComputeOptimizerAutomation::ListOrganizationalUnitsResponse,
      errors: [AccessDeniedException, ForbiddenException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Lists the organization enrollment configurations that are stored
    # directly on accounts, organizational units (OUs), and the organization
    # root.
    #
    # **Note:**
    #
    # Only the management account or a delegated administrator can perform
    # this action.
    cbor_operation list_organization_enrollment_configurations, "ListOrganizationEnrollmentConfigurations", ::AWS::ComputeOptimizerAutomation::ListOrganizationEnrollmentConfigurationsRequest, ::AWS::ComputeOptimizerAutomation::ListOrganizationEnrollmentConfigurationsResponse,
      errors: [AccessDeniedException, ForbiddenException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Lists the recommended actions that match the specified filters.
    #
    # **Note:**
    #
    # Management accounts and delegated administrators can retrieve
    # recommended actions for member accounts that are associated using
    # `AssociateAccounts` or have an applicable organization enrollment
    # configuration with `organizationRuleMode` set to `AnyAllowed`.
    cbor_operation list_recommended_actions, "ListRecommendedActions", ::AWS::ComputeOptimizerAutomation::ListRecommendedActionsRequest, ::AWS::ComputeOptimizerAutomation::ListRecommendedActionsResponse,
      errors: [AccessDeniedException, ForbiddenException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Provides a summary of recommended actions based on specified filters.
    #
    # **Note:**
    #
    # Management accounts and delegated administrators can retrieve
    # recommended action summaries for member accounts that are associated
    # using `AssociateAccounts` or have an applicable organization
    # enrollment configuration with `organizationRuleMode` set to
    # `AnyAllowed`.
    cbor_operation list_recommended_action_summaries, "ListRecommendedActionSummaries", ::AWS::ComputeOptimizerAutomation::ListRecommendedActionSummariesRequest, ::AWS::ComputeOptimizerAutomation::ListRecommendedActionSummariesResponse,
      errors: [AccessDeniedException, ForbiddenException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Lists the tags for a specified resource.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ComputeOptimizerAutomation::ListTagsForResourceRequest, ::AWS::ComputeOptimizerAutomation::ListTagsForResourceResponse,
      errors: [AccessDeniedException, ForbiddenException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Creates or updates an organization enrollment configuration. The
    # organization enrollment configuration sets the organization rule mode
    # on the specified account, organizational unit (OU), or organization
    # root and enables Automation for affected member accounts that have
    # opted in to Compute Optimizer, including accounts that join later.
    # Changes on an OU or the organization root can take up to 5 minutes.
    # Organization enrollment configurations take precedence over settings
    # made by `AssociateAccounts` and `DisassociateAccounts`. You must
    # specify at least one configuration in the request.
    #
    # **Note:**
    #
    # Only the management account or a delegated administrator can perform
    # this action.
    #
    # Organization enrollment configurations can't be created for the
    # management account.
    cbor_operation put_organization_enrollment_configuration, "PutOrganizationEnrollmentConfiguration", ::AWS::ComputeOptimizerAutomation::PutOrganizationEnrollmentConfigurationRequest, ::AWS::ComputeOptimizerAutomation::PutOrganizationEnrollmentConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, ForbiddenException, IdempotencyTokenInUseException, IdempotentParameterMismatchException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ServiceUnavailableException, ThrottlingException],
      idempotency_token: true

    # Initiates a rollback for a completed automation event.
    #
    # **Note:**
    #
    # Management accounts and delegated administrators can initiate a
    # rollback for events belonging to member accounts that are associated
    # using `AssociateAccounts` or have an applicable organization
    # enrollment configuration with `organizationRuleMode` set to
    # `AnyAllowed`.
    cbor_operation rollback_automation_event, "RollbackAutomationEvent", ::AWS::ComputeOptimizerAutomation::RollbackAutomationEventRequest, ::AWS::ComputeOptimizerAutomation::RollbackAutomationEventResponse,
      errors: [AccessDeniedException, ForbiddenException, IdempotencyTokenInUseException, IdempotentParameterMismatchException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException],
      idempotency_token: true

    # Initiates a one-time, on-demand automation for the specified
    # recommended action.
    #
    # **Note:**
    #
    # Management accounts and delegated administrators can initiate
    # recommended actions for member accounts that are associated using
    # `AssociateAccounts` or have an applicable organization enrollment
    # configuration with `organizationRuleMode` set to `AnyAllowed`.
    cbor_operation start_automation_event, "StartAutomationEvent", ::AWS::ComputeOptimizerAutomation::StartAutomationEventRequest, ::AWS::ComputeOptimizerAutomation::StartAutomationEventResponse,
      errors: [AccessDeniedException, ForbiddenException, IdempotencyTokenInUseException, IdempotentParameterMismatchException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ResourceNotFoundException, ServiceQuotaExceededException, ServiceUnavailableException, ThrottlingException],
      idempotency_token: true

    # Adds tags to the specified resource.
    cbor_operation tag_resource, "TagResource", ::AWS::ComputeOptimizerAutomation::TagResourceRequest, ::AWS::ComputeOptimizerAutomation::TagResourceResponse,
      errors: [AccessDeniedException, ForbiddenException, IdempotencyTokenInUseException, IdempotentParameterMismatchException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException],
      idempotency_token: true

    # Removes tags from the specified resource.
    cbor_operation untag_resource, "UntagResource", ::AWS::ComputeOptimizerAutomation::UntagResourceRequest, ::AWS::ComputeOptimizerAutomation::UntagResourceResponse,
      errors: [AccessDeniedException, ForbiddenException, IdempotencyTokenInUseException, IdempotentParameterMismatchException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException],
      idempotency_token: true

    # Updates an existing automation rule.
    cbor_operation update_automation_rule, "UpdateAutomationRule", ::AWS::ComputeOptimizerAutomation::UpdateAutomationRuleRequest, ::AWS::ComputeOptimizerAutomation::UpdateAutomationRuleResponse,
      errors: [AccessDeniedException, ForbiddenException, IdempotencyTokenInUseException, IdempotentParameterMismatchException, InternalServerException, InvalidParameterValueException, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException],
      idempotency_token: true

    # Updates your account’s Compute Optimizer Automation enrollment
    # configuration.
    cbor_operation update_enrollment_configuration, "UpdateEnrollmentConfiguration", ::AWS::ComputeOptimizerAutomation::UpdateEnrollmentConfigurationRequest, ::AWS::ComputeOptimizerAutomation::UpdateEnrollmentConfigurationResponse,
      errors: [AccessDeniedException, ForbiddenException, IdempotencyTokenInUseException, IdempotentParameterMismatchException, InternalServerException, InvalidParameterValueException, NotManagementAccountException, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException],
      idempotency_token: true

    def list_accounts_pages(input : ListAccountsRequest) : ::Iterator(ListAccountsResponse)
      Paginators::ListAccounts.new(self, input)
    end

    define_kwargs_overload(:list_accounts_pages, ListAccountsRequest, ::Iterator(ListAccountsResponse))

    def list_accounts_each_item(input : ListAccountsRequest) : ::Iterator(AccountInfo)
      list_accounts_pages(input).flat_map do |page|
        page.accounts || ::Array(AccountInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_accounts_each_item, ListAccountsRequest, ::Iterator(AccountInfo))

    def list_automation_events_pages(input : ListAutomationEventsRequest) : ::Iterator(ListAutomationEventsResponse)
      Paginators::ListAutomationEvents.new(self, input)
    end

    define_kwargs_overload(:list_automation_events_pages, ListAutomationEventsRequest, ::Iterator(ListAutomationEventsResponse))

    def list_automation_events_each_item(input : ListAutomationEventsRequest) : ::Iterator(AutomationEvent)
      list_automation_events_pages(input).flat_map do |page|
        page.automation_events || ::Array(AutomationEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_automation_events_each_item, ListAutomationEventsRequest, ::Iterator(AutomationEvent))

    def list_automation_event_steps_pages(input : ListAutomationEventStepsRequest) : ::Iterator(ListAutomationEventStepsResponse)
      Paginators::ListAutomationEventSteps.new(self, input)
    end

    define_kwargs_overload(:list_automation_event_steps_pages, ListAutomationEventStepsRequest, ::Iterator(ListAutomationEventStepsResponse))

    def list_automation_event_steps_each_item(input : ListAutomationEventStepsRequest) : ::Iterator(AutomationEventStep)
      list_automation_event_steps_pages(input).flat_map do |page|
        page.automation_event_steps || ::Array(AutomationEventStep?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_automation_event_steps_each_item, ListAutomationEventStepsRequest, ::Iterator(AutomationEventStep))

    def list_automation_event_summaries_pages(input : ListAutomationEventSummariesRequest) : ::Iterator(ListAutomationEventSummariesResponse)
      Paginators::ListAutomationEventSummaries.new(self, input)
    end

    define_kwargs_overload(:list_automation_event_summaries_pages, ListAutomationEventSummariesRequest, ::Iterator(ListAutomationEventSummariesResponse))

    def list_automation_event_summaries_each_item(input : ListAutomationEventSummariesRequest) : ::Iterator(AutomationEventSummary)
      list_automation_event_summaries_pages(input).flat_map do |page|
        page.automation_event_summaries || ::Array(AutomationEventSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_automation_event_summaries_each_item, ListAutomationEventSummariesRequest, ::Iterator(AutomationEventSummary))

    def list_automation_rule_preview_pages(input : ListAutomationRulePreviewRequest) : ::Iterator(ListAutomationRulePreviewResponse)
      Paginators::ListAutomationRulePreview.new(self, input)
    end

    define_kwargs_overload(:list_automation_rule_preview_pages, ListAutomationRulePreviewRequest, ::Iterator(ListAutomationRulePreviewResponse))

    def list_automation_rule_preview_each_item(input : ListAutomationRulePreviewRequest) : ::Iterator(PreviewResult)
      list_automation_rule_preview_pages(input).flat_map do |page|
        page.preview_results || ::Array(PreviewResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_automation_rule_preview_each_item, ListAutomationRulePreviewRequest, ::Iterator(PreviewResult))

    def list_automation_rule_preview_summaries_pages(input : ListAutomationRulePreviewSummariesRequest) : ::Iterator(ListAutomationRulePreviewSummariesResponse)
      Paginators::ListAutomationRulePreviewSummaries.new(self, input)
    end

    define_kwargs_overload(:list_automation_rule_preview_summaries_pages, ListAutomationRulePreviewSummariesRequest, ::Iterator(ListAutomationRulePreviewSummariesResponse))

    def list_automation_rule_preview_summaries_each_item(input : ListAutomationRulePreviewSummariesRequest) : ::Iterator(PreviewResultSummary)
      list_automation_rule_preview_summaries_pages(input).flat_map do |page|
        page.preview_result_summaries || ::Array(PreviewResultSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_automation_rule_preview_summaries_each_item, ListAutomationRulePreviewSummariesRequest, ::Iterator(PreviewResultSummary))

    def list_automation_rules_pages(input : ListAutomationRulesRequest) : ::Iterator(ListAutomationRulesResponse)
      Paginators::ListAutomationRules.new(self, input)
    end

    define_kwargs_overload(:list_automation_rules_pages, ListAutomationRulesRequest, ::Iterator(ListAutomationRulesResponse))

    def list_automation_rules_each_item(input : ListAutomationRulesRequest) : ::Iterator(AutomationRule)
      list_automation_rules_pages(input).flat_map do |page|
        page.automation_rules || ::Array(AutomationRule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_automation_rules_each_item, ListAutomationRulesRequest, ::Iterator(AutomationRule))

    def list_organizational_units_pages(input : ListOrganizationalUnitsRequest) : ::Iterator(ListOrganizationalUnitsResponse)
      Paginators::ListOrganizationalUnits.new(self, input)
    end

    define_kwargs_overload(:list_organizational_units_pages, ListOrganizationalUnitsRequest, ::Iterator(ListOrganizationalUnitsResponse))

    def list_organizational_units_each_item(input : ListOrganizationalUnitsRequest) : ::Iterator(OrganizationalUnitInfo)
      list_organizational_units_pages(input).flat_map do |page|
        page.organizational_units || ::Array(OrganizationalUnitInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_organizational_units_each_item, ListOrganizationalUnitsRequest, ::Iterator(OrganizationalUnitInfo))

    def list_organization_enrollment_configurations_pages(input : ListOrganizationEnrollmentConfigurationsRequest) : ::Iterator(ListOrganizationEnrollmentConfigurationsResponse)
      Paginators::ListOrganizationEnrollmentConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_organization_enrollment_configurations_pages, ListOrganizationEnrollmentConfigurationsRequest, ::Iterator(ListOrganizationEnrollmentConfigurationsResponse))

    def list_organization_enrollment_configurations_each_item(input : ListOrganizationEnrollmentConfigurationsRequest) : ::Iterator(OrganizationEnrollmentConfiguration)
      list_organization_enrollment_configurations_pages(input).flat_map do |page|
        page.organization_enrollment_configurations || ::Array(OrganizationEnrollmentConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_organization_enrollment_configurations_each_item, ListOrganizationEnrollmentConfigurationsRequest, ::Iterator(OrganizationEnrollmentConfiguration))

    def list_recommended_actions_pages(input : ListRecommendedActionsRequest) : ::Iterator(ListRecommendedActionsResponse)
      Paginators::ListRecommendedActions.new(self, input)
    end

    define_kwargs_overload(:list_recommended_actions_pages, ListRecommendedActionsRequest, ::Iterator(ListRecommendedActionsResponse))

    def list_recommended_actions_each_item(input : ListRecommendedActionsRequest) : ::Iterator(RecommendedAction)
      list_recommended_actions_pages(input).flat_map do |page|
        page.recommended_actions || ::Array(RecommendedAction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommended_actions_each_item, ListRecommendedActionsRequest, ::Iterator(RecommendedAction))

    def list_recommended_action_summaries_pages(input : ListRecommendedActionSummariesRequest) : ::Iterator(ListRecommendedActionSummariesResponse)
      Paginators::ListRecommendedActionSummaries.new(self, input)
    end

    define_kwargs_overload(:list_recommended_action_summaries_pages, ListRecommendedActionSummariesRequest, ::Iterator(ListRecommendedActionSummariesResponse))

    def list_recommended_action_summaries_each_item(input : ListRecommendedActionSummariesRequest) : ::Iterator(RecommendedActionSummary)
      list_recommended_action_summaries_pages(input).flat_map do |page|
        page.recommended_action_summaries || ::Array(RecommendedActionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommended_action_summaries_each_item, ListRecommendedActionSummariesRequest, ::Iterator(RecommendedActionSummary))
    OPERATIONS = {
      {name: :associate_accounts, input: AssociateAccountsRequest, output: AssociateAccountsResponse, kind: :request},
      {name: :create_automation_rule, input: CreateAutomationRuleRequest, output: CreateAutomationRuleResponse, kind: :request},
      {name: :delete_automation_rule, input: DeleteAutomationRuleRequest, output: DeleteAutomationRuleResponse, kind: :request},
      {name: :delete_organization_enrollment_configuration, input: DeleteOrganizationEnrollmentConfigurationRequest, output: DeleteOrganizationEnrollmentConfigurationResponse, kind: :request},
      {name: :disassociate_accounts, input: DisassociateAccountsRequest, output: DisassociateAccountsResponse, kind: :request},
      {name: :get_automation_event, input: GetAutomationEventRequest, output: GetAutomationEventResponse, kind: :request},
      {name: :get_automation_rule, input: GetAutomationRuleRequest, output: GetAutomationRuleResponse, kind: :request},
      {name: :get_enrollment_configuration, input: GetEnrollmentConfigurationRequest, output: GetEnrollmentConfigurationResponse, kind: :request},
      {name: :list_accounts, input: ListAccountsRequest, output: ListAccountsResponse, kind: :request},
      {name: :list_automation_events, input: ListAutomationEventsRequest, output: ListAutomationEventsResponse, kind: :request},
      {name: :list_automation_event_steps, input: ListAutomationEventStepsRequest, output: ListAutomationEventStepsResponse, kind: :request},
      {name: :list_automation_event_summaries, input: ListAutomationEventSummariesRequest, output: ListAutomationEventSummariesResponse, kind: :request},
      {name: :list_automation_rule_preview, input: ListAutomationRulePreviewRequest, output: ListAutomationRulePreviewResponse, kind: :request},
      {name: :list_automation_rule_preview_summaries, input: ListAutomationRulePreviewSummariesRequest, output: ListAutomationRulePreviewSummariesResponse, kind: :request},
      {name: :list_automation_rules, input: ListAutomationRulesRequest, output: ListAutomationRulesResponse, kind: :request},
      {name: :list_organizational_units, input: ListOrganizationalUnitsRequest, output: ListOrganizationalUnitsResponse, kind: :request},
      {name: :list_organization_enrollment_configurations, input: ListOrganizationEnrollmentConfigurationsRequest, output: ListOrganizationEnrollmentConfigurationsResponse, kind: :request},
      {name: :list_recommended_actions, input: ListRecommendedActionsRequest, output: ListRecommendedActionsResponse, kind: :request},
      {name: :list_recommended_action_summaries, input: ListRecommendedActionSummariesRequest, output: ListRecommendedActionSummariesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_organization_enrollment_configuration, input: PutOrganizationEnrollmentConfigurationRequest, output: PutOrganizationEnrollmentConfigurationResponse, kind: :request},
      {name: :rollback_automation_event, input: RollbackAutomationEventRequest, output: RollbackAutomationEventResponse, kind: :request},
      {name: :start_automation_event, input: StartAutomationEventRequest, output: StartAutomationEventResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_automation_rule, input: UpdateAutomationRuleRequest, output: UpdateAutomationRuleResponse, kind: :request},
      {name: :update_enrollment_configuration, input: UpdateEnrollmentConfigurationRequest, output: UpdateEnrollmentConfigurationResponse, kind: :request},
    }
  end
end
