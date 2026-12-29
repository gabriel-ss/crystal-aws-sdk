require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SecurityHub
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("securityhub", config, sdk_id: "SecurityHub")
    end

    # **Note:**
    #
    # We recommend using Organizations instead of Security Hub CSPM
    # invitations to manage your member accounts. For information, see
    # [Managing Security Hub CSPM administrator and member accounts with
    # Organizations](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-accounts-orgs.html)
    # in the *Security Hub CSPM User Guide*.
    #
    # Accepts the invitation to be a member account and be monitored by the
    # Security Hub CSPM administrator account that the invitation was sent
    # from.
    #
    # This operation is only used by member accounts that are not added
    # through Organizations.
    #
    # When the member account accepts the invitation, permission is granted
    # to the administrator account to view findings generated in the member
    # account.
    rest_operation accept_administrator_invitation, "AcceptAdministratorInvitation", ::AWS::SecurityHub::AcceptAdministratorInvitationRequest, ::AWS::SecurityHub::AcceptAdministratorInvitationResponse, "POST", "/administrator",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # **Deprecated.** This API has been deprecated, use
    # AcceptAdministratorInvitation API instead.
    #
    # This method is deprecated. Instead, use
    # `AcceptAdministratorInvitation`.
    #
    # The Security Hub CSPM console continues to use `AcceptInvitation`. It
    # will eventually change to use `AcceptAdministratorInvitation`. Any IAM
    # policies that specifically control access to this function must
    # continue to use `AcceptInvitation`. You should also add
    # `AcceptAdministratorInvitation` to your policies to ensure that the
    # correct permissions are in place after the console begins to use
    # `AcceptAdministratorInvitation`.
    #
    # Accepts the invitation to be a member account and be monitored by the
    # Security Hub CSPM administrator account that the invitation was sent
    # from.
    #
    # This operation is only used by member accounts that are not added
    # through Organizations.
    #
    # When the member account accepts the invitation, permission is granted
    # to the administrator account to view findings generated in the member
    # account.
    @[Deprecated("This API has been deprecated, use AcceptAdministratorInvitation API instead.")]
    rest_operation accept_invitation, "AcceptInvitation", ::AWS::SecurityHub::AcceptInvitationRequest, ::AWS::SecurityHub::AcceptInvitationResponse, "POST", "/master",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Deletes one or more automation rules.
    rest_operation batch_delete_automation_rules, "BatchDeleteAutomationRules", ::AWS::SecurityHub::BatchDeleteAutomationRulesRequest, ::AWS::SecurityHub::BatchDeleteAutomationRulesResponse, "POST", "/automationrules/delete",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Disables the standards specified by the provided
    # `StandardsSubscriptionArns`.
    #
    # For more information, see [Security
    # Standards](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-standards.html)
    # section of the *Security Hub CSPM User Guide*.
    rest_operation batch_disable_standards, "BatchDisableStandards", ::AWS::SecurityHub::BatchDisableStandardsRequest, ::AWS::SecurityHub::BatchDisableStandardsResponse, "POST", "/standards/deregister",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Enables the standards specified by the provided `StandardsArn`. To
    # obtain the ARN for a standard, use the `DescribeStandards` operation.
    #
    # For more information, see the [Security
    # Standards](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-standards.html)
    # section of the *Security Hub CSPM User Guide*.
    rest_operation batch_enable_standards, "BatchEnableStandards", ::AWS::SecurityHub::BatchEnableStandardsRequest, ::AWS::SecurityHub::BatchEnableStandardsResponse, "POST", "/standards/register",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Retrieves a list of details for automation rules based on rule Amazon
    # Resource Names (ARNs).
    rest_operation batch_get_automation_rules, "BatchGetAutomationRules", ::AWS::SecurityHub::BatchGetAutomationRulesRequest, ::AWS::SecurityHub::BatchGetAutomationRulesResponse, "POST", "/automationrules/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Returns associations between an Security Hub CSPM configuration and a
    # batch of target accounts, organizational units, or the root. Only the
    # Security Hub CSPM delegated administrator can invoke this operation
    # from the home Region. A configuration can refer to a configuration
    # policy or to a self-managed configuration.
    rest_operation batch_get_configuration_policy_associations, "BatchGetConfigurationPolicyAssociations", ::AWS::SecurityHub::BatchGetConfigurationPolicyAssociationsRequest, ::AWS::SecurityHub::BatchGetConfigurationPolicyAssociationsResponse, "POST", "/configurationPolicyAssociation/batchget",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Provides details about a batch of security controls for the current
    # Amazon Web Services account and Amazon Web Services Region.
    rest_operation batch_get_security_controls, "BatchGetSecurityControls", ::AWS::SecurityHub::BatchGetSecurityControlsRequest, ::AWS::SecurityHub::BatchGetSecurityControlsResponse, "POST", "/securityControls/batchGet",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # For a batch of security controls and standards, identifies whether
    # each control is currently enabled or disabled in a standard.
    #
    # Calls to this operation return a `RESOURCE_NOT_FOUND_EXCEPTION` error
    # when the standard subscription for the association has a
    # `NOT_READY_FOR_UPDATES` value for `StandardsControlsUpdatable`.
    rest_operation batch_get_standards_control_associations, "BatchGetStandardsControlAssociations", ::AWS::SecurityHub::BatchGetStandardsControlAssociationsRequest, ::AWS::SecurityHub::BatchGetStandardsControlAssociationsResponse, "POST", "/associations/batchGet",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Imports security findings generated by a finding provider into
    # Security Hub CSPM. This action is requested by the finding provider to
    # import its findings into Security Hub CSPM.
    #
    # `BatchImportFindings` must be called by one of the following:
    #
    # - The Amazon Web Services account that is associated with a finding if
    #   you are using the [default product
    #   ARN](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-custom-providers.html#securityhub-custom-providers-bfi-reqs)
    #   or are a partner sending findings from within a customer's Amazon
    #   Web Services account. In these cases, the identifier of the account
    #   that you are calling `BatchImportFindings` from needs to be the same
    #   as the `AwsAccountId` attribute for the finding.
    # - An Amazon Web Services account that Security Hub CSPM has
    #   allow-listed for an official partner integration. In this case, you
    #   can call `BatchImportFindings` from the allow-listed account and
    #   send findings from different customer accounts in the same batch.
    #
    # The maximum allowed size for a finding is 240 Kb. An error is returned
    # for any finding larger than 240 Kb.
    #
    # After a finding is created, `BatchImportFindings` cannot be used to
    # update the following finding fields and objects, which Security Hub
    # CSPM customers use to manage their investigation workflow.
    #
    # - `Note`
    # - `UserDefinedFields`
    # - `VerificationState`
    # - `Workflow`
    #
    # Finding providers also should not use `BatchImportFindings` to update
    # the following attributes.
    #
    # - `Confidence`
    # - `Criticality`
    # - `RelatedFindings`
    # - `Severity`
    # - `Types`
    #
    # Instead, finding providers use `FindingProviderFields` to provide
    # values for these attributes.
    rest_operation batch_import_findings, "BatchImportFindings", ::AWS::SecurityHub::BatchImportFindingsRequest, ::AWS::SecurityHub::BatchImportFindingsResponse, "POST", "/findings/import",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Updates one or more automation rules based on rule Amazon Resource
    # Names (ARNs) and input parameters.
    rest_operation batch_update_automation_rules, "BatchUpdateAutomationRules", ::AWS::SecurityHub::BatchUpdateAutomationRulesRequest, ::AWS::SecurityHub::BatchUpdateAutomationRulesResponse, "PATCH", "/automationrules/update",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Used by Security Hub CSPM customers to update information about their
    # investigation into one or more findings. Requested by administrator
    # accounts or member accounts. Administrator accounts can update
    # findings for their account and their member accounts. A member account
    # can update findings only for their own account. Administrator and
    # member accounts can use this operation to update the following fields
    # and objects for one or more findings:
    #
    # - `Confidence`
    # - `Criticality`
    # - `Note`
    # - `RelatedFindings`
    # - `Severity`
    # - `Types`
    # - `UserDefinedFields`
    # - `VerificationState`
    # - `Workflow`
    #
    # If you use this operation to update a finding, your updates don’t
    # affect the value for the `UpdatedAt` field of the finding. Also note
    # that it can take several minutes for Security Hub CSPM to process your
    # request and update each finding specified in the request.
    #
    # You can configure IAM policies to restrict access to fields and field
    # values. For example, you might not want member accounts to be able to
    # suppress findings or change the finding severity. For more information
    # see [Configuring access to
    # BatchUpdateFindings](https://docs.aws.amazon.com/securityhub/latest/userguide/finding-update-batchupdatefindings.html#batchupdatefindings-configure-access)
    # in the *Security Hub CSPM User Guide*.
    rest_operation batch_update_findings, "BatchUpdateFindings", ::AWS::SecurityHub::BatchUpdateFindingsRequest, ::AWS::SecurityHub::BatchUpdateFindingsResponse, "PATCH", "/findings/batchupdate",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Updates information about a customer's investigation into a finding.
    # Delegated administrator accounts can update findings for their account
    # and their member accounts. Member accounts can update findings for
    # their own account.
    #
    # `BatchUpdateFindings` and `BatchUpdateFindingsV2` both use
    # `securityhub:BatchUpdateFindings` in the `Action` element of an IAM
    # policy statement. You must have permission to perform the
    # `securityhub:BatchUpdateFindings` action. You can configure IAM
    # policies to restrict access to specific finding fields or field values
    # by using the `securityhub:OCSFSyntaxPath/` condition key, where is one
    # of the following supported fields: `SeverityId`, `StatusId`, or
    # `Comment`.
    #
    # To prevent a user from updating a specific field, use a `Null`
    # condition with `securityhub:OCSFSyntaxPath/` set to `"false"`. To
    # prevent a user from setting a field to a specific value, use a
    # `StringEquals` condition with `securityhub:OCSFSyntaxPath/` set to the
    # disallowed value or list of values.
    #
    # Updates from `BatchUpdateFindingsV2` don't affect the value of
    # `finding_info.modified_time`, `finding_info.modified_time_dt`, `time`,
    # or `time_dt` for a finding.
    rest_operation batch_update_findings_v2, "BatchUpdateFindingsV2", ::AWS::SecurityHub::BatchUpdateFindingsV2Request, ::AWS::SecurityHub::BatchUpdateFindingsV2Response, "PATCH", "/findingsv2/batchupdatev2",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # For a batch of security controls and standards, this operation updates
    # the enablement status of a control in a standard.
    rest_operation batch_update_standards_control_associations, "BatchUpdateStandardsControlAssociations", ::AWS::SecurityHub::BatchUpdateStandardsControlAssociationsRequest, ::AWS::SecurityHub::BatchUpdateStandardsControlAssociationsResponse, "PATCH", "/associations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Cancels a findings export job that is in progress. Security Hub
    # transitions a running job to the `CANCELLED` state and returns the
    # `ExportJobId` and its new `Status`. Canceling a job that is already in
    # the `CANCELLED` state succeeds and returns the same result, so you can
    # safely retry a cancel request.
    #
    # You can't cancel an export job that has already reached a terminal
    # `SUCCEEDED` or `FAILED` state; in that case, this operation returns a
    # `ConflictException`. If no export job matches the `ExportJobId` that
    # you provide, this operation returns a `ResourceNotFoundException`.
    #
    # The `Status` value returned by this operation reflects the
    # cancellation immediately, even though the job can take a short time to
    # stop completely.
    rest_operation cancel_export_job_v2, "CancelExportJobV2", ::AWS::SecurityHub::CancelExportJobV2Request, ::AWS::SecurityHub::CancelExportJobV2Response, "POST", "/exportjobsv2/{ExportJobId}/cancel", path_shape: "CancelExportJobV2Request",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a custom action target in Security Hub CSPM.
    #
    # You can use custom actions on findings and insights in Security Hub
    # CSPM to trigger target actions in Amazon CloudWatch Events.
    rest_operation create_action_target, "CreateActionTarget", ::AWS::SecurityHub::CreateActionTargetRequest, ::AWS::SecurityHub::CreateActionTargetResponse, "POST", "/actionTargets",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceConflictException]

    # Enables aggregation across Amazon Web Services Regions.
    rest_operation create_aggregator_v2, "CreateAggregatorV2", ::AWS::SecurityHub::CreateAggregatorV2Request, ::AWS::SecurityHub::CreateAggregatorV2Response, "POST", "/aggregatorv2/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates an automation rule based on input parameters.
    rest_operation create_automation_rule, "CreateAutomationRule", ::AWS::SecurityHub::CreateAutomationRuleRequest, ::AWS::SecurityHub::CreateAutomationRuleResponse, "POST", "/automationrules/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Creates a V2 automation rule.
    rest_operation create_automation_rule_v2, "CreateAutomationRuleV2", ::AWS::SecurityHub::CreateAutomationRuleV2Request, ::AWS::SecurityHub::CreateAutomationRuleV2Response, "POST", "/automationrulesv2/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a configuration policy with the defined configuration. Only
    # the Security Hub CSPM delegated administrator can invoke this
    # operation from the home Region.
    rest_operation create_configuration_policy, "CreateConfigurationPolicy", ::AWS::SecurityHub::CreateConfigurationPolicyRequest, ::AWS::SecurityHub::CreateConfigurationPolicyResponse, "POST", "/configurationPolicy/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceConflictException]

    # Creates a connector to a third-party cloud provider in Security Hub
    # CSPM. A connector establishes a connection between Security Hub CSPM
    # and a third-party cloud provider, enabling Security Hub CSPM to ingest
    # security findings and resource data from the connected environment.
    rest_operation create_connector, "CreateConnector", ::AWS::SecurityHub::CreateConnectorRequest, ::AWS::SecurityHub::CreateConnectorResponse, "POST", "/connectors",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidAccessException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Grants permission to create a connectorV2 based on input parameters.
    #
    # To create an Azure connector, the Security Hub Essentials plan must be
    # enabled for your account. Otherwise, this operation returns an
    # `AccessDeniedException`.
    rest_operation create_connector_v2, "CreateConnectorV2", ::AWS::SecurityHub::CreateConnectorV2Request, ::AWS::SecurityHub::CreateConnectorV2Response, "POST", "/connectorsv2",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # **Note:**
    #
    # The *aggregation Region* is now called the *home Region*.
    #
    # Used to enable cross-Region aggregation. This operation can be invoked
    # from the home Region only.
    #
    # For information about how cross-Region aggregation works, see
    # [Understanding cross-Region aggregation in Security Hub
    # CSPM](https://docs.aws.amazon.com/securityhub/latest/userguide/finding-aggregation.html)
    # in the *Security Hub CSPM User Guide*.
    rest_operation create_finding_aggregator, "CreateFindingAggregator", ::AWS::SecurityHub::CreateFindingAggregatorRequest, ::AWS::SecurityHub::CreateFindingAggregatorResponse, "POST", "/findingAggregator/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Creates a custom insight in Security Hub CSPM. An insight is a
    # consolidation of findings that relate to a security issue that
    # requires attention or remediation.
    #
    # To group the related findings in the insight, use the
    # `GroupByAttribute`.
    rest_operation create_insight, "CreateInsight", ::AWS::SecurityHub::CreateInsightRequest, ::AWS::SecurityHub::CreateInsightResponse, "POST", "/insights",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceConflictException]

    # Creates a member association in Security Hub CSPM between the
    # specified accounts and the account used to make the request, which is
    # the administrator account. If you are integrated with Organizations,
    # then the administrator account is designated by the organization
    # management account.
    #
    # `CreateMembers` is always used to add accounts that are not
    # organization members.
    #
    # For accounts that are managed using Organizations, `CreateMembers` is
    # only used in the following cases:
    #
    # - Security Hub CSPM is not configured to automatically add new
    #   organization accounts.
    # - The account was disassociated or deleted in Security Hub CSPM.
    #
    # This action can only be used by an account that has Security Hub CSPM
    # enabled. To enable Security Hub CSPM, you can use the
    # `EnableSecurityHub` operation.
    #
    # For accounts that are not organization members, you create the account
    # association and then send an invitation to the member account. To send
    # the invitation, you use the `InviteMembers` operation. If the account
    # owner accepts the invitation, the account becomes a member account in
    # Security Hub CSPM.
    #
    # Accounts that are managed using Organizations don't receive an
    # invitation. They automatically become a member account in Security Hub
    # CSPM.
    #
    # - If the organization account does not have Security Hub CSPM enabled,
    #   then Security Hub CSPM and the default standards are automatically
    #   enabled. Note that Security Hub CSPM cannot be enabled automatically
    #   for the organization management account. The organization management
    #   account must enable Security Hub CSPM before the administrator
    #   account enables it as a member account.
    # - For organization accounts that already have Security Hub CSPM
    #   enabled, Security Hub CSPM does not make any other changes to those
    #   accounts. It does not change their enabled standards or controls.
    #
    # A permissions policy is added that permits the administrator account
    # to view the findings generated in the member account.
    #
    # To remove the association between the administrator and member
    # accounts, use the `DisassociateFromMasterAccount` or
    # `DisassociateMembers` operation.
    rest_operation create_members, "CreateMembers", ::AWS::SecurityHub::CreateMembersRequest, ::AWS::SecurityHub::CreateMembersResponse, "POST", "/members",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceConflictException]

    # Creates a provider deployment. A provider deployment is a
    # configuration that you can deploy to the accounts in your
    # organization. It deploys one capability of an Extended plan product.
    #
    # Only the Security Hub delegated administrator account can call this
    # operation. For more information, see [Deploying Extended plan products
    # with auto
    # deployment](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-v2-extended-plan-deployment.html)
    # in the *Security Hub User Guide*.
    rest_operation create_provider_deployment, "CreateProviderDeployment", ::AWS::SecurityHub::CreateProviderDeploymentRequest, ::AWS::SecurityHub::CreateProviderDeploymentResponse, "POST", "/providerdeployments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a provider tenant for an Extended plan product. A provider
    # tenant registers your organization with the provider of the product.
    # Security Hub sends the tenant data to the provider, and the provider
    # provisions your tenant.
    #
    # Only the Security Hub delegated administrator account can call this
    # operation. Your organization can have only one tenant for each
    # product. For more information, see [Deploying Extended plan products
    # with auto
    # deployment](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-v2-extended-plan-deployment.html)
    # in the *Security Hub User Guide*.
    rest_operation create_provider_tenant, "CreateProviderTenant", ::AWS::SecurityHub::CreateProviderTenantRequest, ::AWS::SecurityHub::CreateProviderTenantResponse, "POST", "/providertenants",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Grants permission to create a ticket in the chosen ITSM based on
    # finding information for the provided finding metadata UID.
    rest_operation create_ticket_v2, "CreateTicketV2", ::AWS::SecurityHub::CreateTicketV2Request, ::AWS::SecurityHub::CreateTicketV2Response, "POST", "/ticketsv2",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # **Note:**
    #
    # We recommend using Organizations instead of Security Hub CSPM
    # invitations to manage your member accounts. For information, see
    # [Managing Security Hub CSPM administrator and member accounts with
    # Organizations](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-accounts-orgs.html)
    # in the *Security Hub CSPM User Guide*.
    #
    # Declines invitations to become a Security Hub CSPM member account.
    #
    # A prospective member account uses this operation to decline an
    # invitation to become a member.
    #
    # Only member accounts that aren't part of an Amazon Web Services
    # organization should use this operation. Organization accounts don't
    # receive invitations.
    rest_operation decline_invitations, "DeclineInvitations", ::AWS::SecurityHub::DeclineInvitationsRequest, ::AWS::SecurityHub::DeclineInvitationsResponse, "POST", "/invitations/decline",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, ResourceNotFoundException]

    # Deletes a custom action target from Security Hub CSPM.
    #
    # Deleting a custom action target does not affect any findings or
    # insights that were already sent to Amazon CloudWatch Events using the
    # custom action.
    rest_operation delete_action_target, "DeleteActionTarget", ::AWS::SecurityHub::DeleteActionTargetRequest, ::AWS::SecurityHub::DeleteActionTargetResponse, "DELETE", "/actionTargets/{ActionTargetArn+}", path_shape: "DeleteActionTargetRequest",
      errors: [InternalException, InvalidAccessException, InvalidInputException, ResourceNotFoundException]

    # Deletes the Aggregator V2.
    rest_operation delete_aggregator_v2, "DeleteAggregatorV2", ::AWS::SecurityHub::DeleteAggregatorV2Request, ::AWS::SecurityHub::DeleteAggregatorV2Response, "DELETE", "/aggregatorv2/delete/{AggregatorV2Arn+}", path_shape: "DeleteAggregatorV2Request",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a V2 automation rule.
    rest_operation delete_automation_rule_v2, "DeleteAutomationRuleV2", ::AWS::SecurityHub::DeleteAutomationRuleV2Request, ::AWS::SecurityHub::DeleteAutomationRuleV2Response, "DELETE", "/automationrulesv2/{Identifier}", path_shape: "DeleteAutomationRuleV2Request",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a configuration policy. Only the Security Hub CSPM delegated
    # administrator can invoke this operation from the home Region. For the
    # deletion to succeed, you must first disassociate a configuration
    # policy from target accounts, organizational units, or the root by
    # invoking the `StartConfigurationPolicyDisassociation` operation.
    rest_operation delete_configuration_policy, "DeleteConfigurationPolicy", ::AWS::SecurityHub::DeleteConfigurationPolicyRequest, ::AWS::SecurityHub::DeleteConfigurationPolicyResponse, "DELETE", "/configurationPolicy/{Identifier}", path_shape: "DeleteConfigurationPolicyRequest",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceConflictException, ResourceNotFoundException]

    # Deletes a CSPM connector. When you delete a connector, Security Hub
    # CSPM stops ingesting findings and resource data from the connected
    # cloud provider environment.
    rest_operation delete_connector, "DeleteConnector", ::AWS::SecurityHub::DeleteConnectorRequest, ::AWS::SecurityHub::DeleteConnectorResponse, "DELETE", "/connectors/{ConnectorId+}", path_shape: "DeleteConnectorRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidAccessException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Grants permission to delete a connectorV2.
    rest_operation delete_connector_v2, "DeleteConnectorV2", ::AWS::SecurityHub::DeleteConnectorV2Request, ::AWS::SecurityHub::DeleteConnectorV2Response, "DELETE", "/connectorsv2/{ConnectorId+}", path_shape: "DeleteConnectorV2Request",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Note:**
    #
    # The *aggregation Region* is now called the *home Region*.
    #
    # Deletes a finding aggregator. When you delete the finding aggregator,
    # you stop cross-Region aggregation. Finding replication stops occurring
    # from the linked Regions to the home Region.
    #
    # When you stop cross-Region aggregation, findings that were already
    # replicated and sent to the home Region are still visible from the home
    # Region. However, new findings and finding updates are no longer
    # replicated and sent to the home Region.
    rest_operation delete_finding_aggregator, "DeleteFindingAggregator", ::AWS::SecurityHub::DeleteFindingAggregatorRequest, ::AWS::SecurityHub::DeleteFindingAggregatorResponse, "DELETE", "/findingAggregator/delete/{FindingAggregatorArn+}", path_shape: "DeleteFindingAggregatorRequest",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Deletes the insight specified by the `InsightArn`.
    rest_operation delete_insight, "DeleteInsight", ::AWS::SecurityHub::DeleteInsightRequest, ::AWS::SecurityHub::DeleteInsightResponse, "DELETE", "/insights/{InsightArn+}", path_shape: "DeleteInsightRequest",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # **Note:**
    #
    # We recommend using Organizations instead of Security Hub CSPM
    # invitations to manage your member accounts. For information, see
    # [Managing Security Hub CSPM administrator and member accounts with
    # Organizations](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-accounts-orgs.html)
    # in the *Security Hub CSPM User Guide*.
    #
    # Deletes invitations to become a Security Hub CSPM member account.
    #
    # A Security Hub CSPM administrator account can use this operation to
    # delete invitations sent to one or more prospective member accounts.
    #
    # This operation is only used to delete invitations that are sent to
    # prospective member accounts that aren't part of an Amazon Web Services
    # organization. Organization accounts don't receive invitations.
    rest_operation delete_invitations, "DeleteInvitations", ::AWS::SecurityHub::DeleteInvitationsRequest, ::AWS::SecurityHub::DeleteInvitationsResponse, "POST", "/invitations/delete",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Deletes the specified member accounts from Security Hub CSPM.
    #
    # You can invoke this API only to delete accounts that became members
    # through invitation. You can't invoke this API to delete accounts that
    # belong to an Organizations organization.
    rest_operation delete_members, "DeleteMembers", ::AWS::SecurityHub::DeleteMembersRequest, ::AWS::SecurityHub::DeleteMembersResponse, "POST", "/members/delete",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Deletes a provider deployment and the resources that it deployed to
    # the accounts in your organization. The deletion runs asynchronously.
    # To check the progress, call `GetProviderDeployment`.
    #
    # Only the Security Hub delegated administrator account can call this
    # operation. You can't delete a deployment if its status is `DEPLOYING`
    # or `DELETING`. If you started the deployment before, you also can't
    # delete it if its status is `CAPABILITY_PROVISIONING_IN_PROGRESS`. For
    # more information, see [Deleting a
    # deployment](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-v2-extended-plan-deployment-delete.html#securityhub-v2-extended-plan-deployment-delete-deployment)
    # in the *Security Hub User Guide*.
    rest_operation delete_provider_deployment, "DeleteProviderDeployment", ::AWS::SecurityHub::DeleteProviderDeploymentRequest, ::AWS::SecurityHub::DeleteProviderDeploymentResponse, "DELETE", "/providerdeployments/{DeploymentId}", path_shape: "DeleteProviderDeploymentRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a provider tenant. Security Hub tells the provider to remove
    # your sign-up. Delete all provider deployments of the tenant before you
    # delete the tenant.
    #
    # Only the Security Hub delegated administrator account can call this
    # operation. You can't delete a tenant if its status is
    # `PROVIDER_PROVISIONING_IN_PROGRESS`. For more information, see
    # [Deleting a
    # tenant](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-v2-extended-plan-deployment-delete.html#securityhub-v2-extended-plan-deployment-delete-tenant)
    # in the *Security Hub User Guide*.
    rest_operation delete_provider_tenant, "DeleteProviderTenant", ::AWS::SecurityHub::DeleteProviderTenantRequest, ::AWS::SecurityHub::DeleteProviderTenantResponse, "DELETE", "/providertenants/{TenantId}", path_shape: "DeleteProviderTenantRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Returns a list of the custom action targets in Security Hub CSPM in
    # your account.
    rest_operation describe_action_targets, "DescribeActionTargets", ::AWS::SecurityHub::DescribeActionTargetsRequest, ::AWS::SecurityHub::DescribeActionTargetsResponse, "POST", "/actionTargets/get",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, ResourceNotFoundException]

    # Returns details about the Hub resource in your account, including the
    # `HubArn` and the time when you enabled Security Hub CSPM.
    rest_operation describe_hub, "DescribeHub", ::AWS::SecurityHub::DescribeHubRequest, ::AWS::SecurityHub::DescribeHubResponse, "GET", "/accounts",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Returns information about the way your organization is configured in
    # Security Hub CSPM. Only the Security Hub CSPM administrator account
    # can invoke this operation.
    rest_operation describe_organization_configuration, "DescribeOrganizationConfiguration", ::AWS::SecurityHub::DescribeOrganizationConfigurationRequest, ::AWS::SecurityHub::DescribeOrganizationConfigurationResponse, "GET", "/organization/configuration",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Returns information about product integrations in Security Hub CSPM.
    #
    # You can optionally provide an integration ARN. If you provide an
    # integration ARN, then the results only include that integration.
    #
    # If you don't provide an integration ARN, then the results include all
    # of the available product integrations.
    rest_operation describe_products, "DescribeProducts", ::AWS::SecurityHub::DescribeProductsRequest, ::AWS::SecurityHub::DescribeProductsResponse, "GET", "/products",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Gets information about the product integration.
    rest_operation describe_products_v2, "DescribeProductsV2", ::AWS::SecurityHub::DescribeProductsV2Request, ::AWS::SecurityHub::DescribeProductsV2Response, "GET", "/productsV2",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Returns details about the service resource in your account.
    rest_operation describe_security_hub_v2, "DescribeSecurityHubV2", ::AWS::SecurityHub::DescribeSecurityHubV2Request, ::AWS::SecurityHub::DescribeSecurityHubV2Response, "GET", "/hubv2",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of the available standards in Security Hub CSPM.
    #
    # For each standard, the results include the standard ARN, the name, and
    # a description.
    rest_operation describe_standards, "DescribeStandards", ::AWS::SecurityHub::DescribeStandardsRequest, ::AWS::SecurityHub::DescribeStandardsResponse, "GET", "/standards",
      errors: [InternalException, InvalidAccessException, InvalidInputException]

    # Returns a list of security standards controls.
    #
    # For each control, the results include information about whether it is
    # currently enabled, the severity, and a link to remediation
    # information.
    #
    # This operation returns an empty list for standard subscriptions where
    # `StandardsControlsUpdatable` has value `NOT_READY_FOR_UPDATES`.
    rest_operation describe_standards_controls, "DescribeStandardsControls", ::AWS::SecurityHub::DescribeStandardsControlsRequest, ::AWS::SecurityHub::DescribeStandardsControlsResponse, "GET", "/standards/controls/{StandardsSubscriptionArn+}", path_shape: "DescribeStandardsControlsRequest",
      errors: [InternalException, InvalidAccessException, InvalidInputException, ResourceNotFoundException]

    # Disables the integration of the specified product with Security Hub
    # CSPM. After the integration is disabled, findings from that product
    # are no longer sent to Security Hub CSPM.
    rest_operation disable_import_findings_for_product, "DisableImportFindingsForProduct", ::AWS::SecurityHub::DisableImportFindingsForProductRequest, ::AWS::SecurityHub::DisableImportFindingsForProductResponse, "DELETE", "/productSubscriptions/{ProductSubscriptionArn+}", path_shape: "DisableImportFindingsForProductRequest",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Disables a Security Hub CSPM administrator account. Can only be called
    # by the organization management account.
    rest_operation disable_organization_admin_account, "DisableOrganizationAdminAccount", ::AWS::SecurityHub::DisableOrganizationAdminAccountRequest, ::AWS::SecurityHub::DisableOrganizationAdminAccountResponse, "POST", "/organization/admin/disable",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Disables Security Hub CSPM in your account only in the current Amazon
    # Web Services Region. To disable Security Hub CSPM in all Regions, you
    # must submit one request per Region where you have enabled Security Hub
    # CSPM.
    #
    # You can't disable Security Hub CSPM in an account that is currently
    # the Security Hub CSPM administrator.
    #
    # When you disable Security Hub CSPM, your existing findings and
    # insights and any Security Hub CSPM configuration settings are deleted
    # after 90 days and cannot be recovered. Any standards that were enabled
    # are disabled, and your administrator and member account associations
    # are removed.
    #
    # If you want to save your existing findings, you must export them
    # before you disable Security Hub CSPM.
    rest_operation disable_security_hub, "DisableSecurityHub", ::AWS::SecurityHub::DisableSecurityHubRequest, ::AWS::SecurityHub::DisableSecurityHubResponse, "DELETE", "/accounts",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, LimitExceededException, ResourceNotFoundException]

    # Disables an opt-in feature for the calling account in the current
    # Amazon Web Services Region. The operation is idempotent. If the
    # feature is already disabled, no changes are made. You cannot disable a
    # feature that is managed by an organization policy.
    rest_operation disable_security_hub_feature_v2, "DisableSecurityHubFeatureV2", ::AWS::SecurityHub::DisableSecurityHubFeatureV2Request, ::AWS::SecurityHub::DisableSecurityHubFeatureV2Response, "DELETE", "/hubv2/feature/{FeatureName}", path_shape: "DisableSecurityHubFeatureV2Request",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disable the service for the current Amazon Web Services Region or
    # specified Amazon Web Services Region. Disabling the service also
    # disables all opt-in features that are currently enabled in that
    # Region.
    rest_operation disable_security_hub_v2, "DisableSecurityHubV2", ::AWS::SecurityHub::DisableSecurityHubV2Request, ::AWS::SecurityHub::DisableSecurityHubV2Response, "DELETE", "/hubv2",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Disassociates the current Security Hub CSPM member account from the
    # associated administrator account.
    #
    # This operation is only used by accounts that are not part of an
    # organization. For organization accounts, only the administrator
    # account can disassociate a member account.
    rest_operation disassociate_from_administrator_account, "DisassociateFromAdministratorAccount", ::AWS::SecurityHub::DisassociateFromAdministratorAccountRequest, ::AWS::SecurityHub::DisassociateFromAdministratorAccountResponse, "POST", "/administrator/disassociate",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # **Deprecated.** This API has been deprecated, use
    # DisassociateFromAdministratorAccount API instead.
    #
    # This method is deprecated. Instead, use
    # `DisassociateFromAdministratorAccount`.
    #
    # The Security Hub CSPM console continues to use
    # `DisassociateFromMasterAccount`. It will eventually change to use
    # `DisassociateFromAdministratorAccount`. Any IAM policies that
    # specifically control access to this function must continue to use
    # `DisassociateFromMasterAccount`. You should also add
    # `DisassociateFromAdministratorAccount` to your policies to ensure that
    # the correct permissions are in place after the console begins to use
    # `DisassociateFromAdministratorAccount`.
    #
    # Disassociates the current Security Hub CSPM member account from the
    # associated administrator account.
    #
    # This operation is only used by accounts that are not part of an
    # organization. For organization accounts, only the administrator
    # account can disassociate a member account.
    @[Deprecated("This API has been deprecated, use DisassociateFromAdministratorAccount API instead.")]
    rest_operation disassociate_from_master_account, "DisassociateFromMasterAccount", ::AWS::SecurityHub::DisassociateFromMasterAccountRequest, ::AWS::SecurityHub::DisassociateFromMasterAccountResponse, "POST", "/master/disassociate",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Disassociates the specified member accounts from the associated
    # administrator account.
    #
    # Can be used to disassociate both accounts that are managed using
    # Organizations and accounts that were invited manually.
    rest_operation disassociate_members, "DisassociateMembers", ::AWS::SecurityHub::DisassociateMembersRequest, ::AWS::SecurityHub::DisassociateMembersResponse, "POST", "/members/disassociate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Enables the integration of a partner product with Security Hub CSPM.
    # Integrated products send findings to Security Hub CSPM.
    #
    # When you enable a product integration, a permissions policy that
    # grants permission for the product to send findings to Security Hub
    # CSPM is applied.
    rest_operation enable_import_findings_for_product, "EnableImportFindingsForProduct", ::AWS::SecurityHub::EnableImportFindingsForProductRequest, ::AWS::SecurityHub::EnableImportFindingsForProductResponse, "POST", "/productSubscriptions",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceConflictException]

    # Designates the Security Hub CSPM administrator account for an
    # organization. Can only be called by the organization management
    # account.
    rest_operation enable_organization_admin_account, "EnableOrganizationAdminAccount", ::AWS::SecurityHub::EnableOrganizationAdminAccountRequest, ::AWS::SecurityHub::EnableOrganizationAdminAccountResponse, "POST", "/organization/admin/enable",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Enables Security Hub CSPM for your account in the current Region or
    # the Region you specify in the request.
    #
    # When you enable Security Hub CSPM, you grant to Security Hub CSPM the
    # permissions necessary to gather findings from other services that are
    # integrated with Security Hub CSPM.
    #
    # When you use the `EnableSecurityHub` operation to enable Security Hub
    # CSPM, you also automatically enable the following standards:
    #
    # - Center for Internet Security (CIS) Amazon Web Services Foundations
    #   Benchmark v1.2.0
    # - Amazon Web Services Foundational Security Best Practices
    #
    # Other standards are not automatically enabled.
    #
    # To opt out of automatically enabled standards, set
    # `EnableDefaultStandards` to `false`.
    #
    # After you enable Security Hub CSPM, to enable a standard, use the
    # `BatchEnableStandards` operation. To disable a standard, use the
    # `BatchDisableStandards` operation.
    #
    # To learn more, see the [setup
    # information](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-settingup.html)
    # in the *Security Hub CSPM User Guide*.
    rest_operation enable_security_hub, "EnableSecurityHub", ::AWS::SecurityHub::EnableSecurityHubRequest, ::AWS::SecurityHub::EnableSecurityHubResponse, "POST", "/accounts",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, LimitExceededException, ResourceConflictException]

    # Enables an opt-in feature for the calling account in the current
    # Amazon Web Services Region. The service must be enabled before you can
    # enable a feature. The operation is idempotent. If the feature is
    # already enabled, no changes are made. You cannot enable a feature that
    # is managed by an organization policy.
    rest_operation enable_security_hub_feature_v2, "EnableSecurityHubFeatureV2", ::AWS::SecurityHub::EnableSecurityHubFeatureV2Request, ::AWS::SecurityHub::EnableSecurityHubFeatureV2Response, "POST", "/hubv2/feature/{FeatureName}", path_shape: "EnableSecurityHubFeatureV2Request",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Enables the service in account for the current Amazon Web Services
    # Region or specified Amazon Web Services Region.
    rest_operation enable_security_hub_v2, "EnableSecurityHubV2", ::AWS::SecurityHub::EnableSecurityHubV2Request, ::AWS::SecurityHub::EnableSecurityHubV2Response, "POST", "/hubv2",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Begins the recommended policy generation to remediate a Security Hub
    # finding. `GenerateRecommendedPolicyV2` only supports findings for
    # unused permissions.
    #
    # If the Security Hub Essentials plan isn't enabled for your account, or
    # for the account that owns the finding, this operation returns an
    # `AccessDeniedException`.
    rest_operation generate_recommended_policy_v2, "GenerateRecommendedPolicyV2", ::AWS::SecurityHub::GenerateRecommendedPolicyV2Request, ::AWS::SecurityHub::GenerateRecommendedPolicyV2Response, "POST", "/recommendedPolicyV2/{MetadataUid}", path_shape: "GenerateRecommendedPolicyV2Request",
      errors: [AccessDeniedException, InternalServerException, InvalidInputException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Provides the details for the Security Hub CSPM administrator account
    # for the current member account.
    #
    # Can be used by both member accounts that are managed using
    # Organizations and accounts that were invited manually.
    rest_operation get_administrator_account, "GetAdministratorAccount", ::AWS::SecurityHub::GetAdministratorAccountRequest, ::AWS::SecurityHub::GetAdministratorAccountResponse, "GET", "/administrator",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Returns the configuration of the specified Aggregator V2.
    rest_operation get_aggregator_v2, "GetAggregatorV2", ::AWS::SecurityHub::GetAggregatorV2Request, ::AWS::SecurityHub::GetAggregatorV2Response, "GET", "/aggregatorv2/get/{AggregatorV2Arn+}", path_shape: "GetAggregatorV2Request",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns an automation rule for the V2 service.
    rest_operation get_automation_rule_v2, "GetAutomationRuleV2", ::AWS::SecurityHub::GetAutomationRuleV2Request, ::AWS::SecurityHub::GetAutomationRuleV2Response, "GET", "/automationrulesv2/{Identifier}", path_shape: "GetAutomationRuleV2Request",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Provides information about a configuration policy. Only the Security
    # Hub CSPM delegated administrator can invoke this operation from the
    # home Region.
    rest_operation get_configuration_policy, "GetConfigurationPolicy", ::AWS::SecurityHub::GetConfigurationPolicyRequest, ::AWS::SecurityHub::GetConfigurationPolicyResponse, "GET", "/configurationPolicy/get/{Identifier}", path_shape: "GetConfigurationPolicyRequest",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Returns the association between a configuration and a target account,
    # organizational unit, or the root. The configuration can be a
    # configuration policy or self-managed behavior. Only the Security Hub
    # CSPM delegated administrator can invoke this operation from the home
    # Region.
    rest_operation get_configuration_policy_association, "GetConfigurationPolicyAssociation", ::AWS::SecurityHub::GetConfigurationPolicyAssociationRequest, ::AWS::SecurityHub::GetConfigurationPolicyAssociationResponse, "POST", "/configurationPolicyAssociation/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Retrieves details for a CSPM connector based on the connector ID.
    rest_operation get_connector, "GetConnector", ::AWS::SecurityHub::GetConnectorRequest, ::AWS::SecurityHub::GetConnectorResponse, "GET", "/connectors/{ConnectorId+}", path_shape: "GetConnectorRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidAccessException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Grants permission to retrieve details for a connectorV2 based on
    # connector id.
    rest_operation get_connector_v2, "GetConnectorV2", ::AWS::SecurityHub::GetConnectorV2Request, ::AWS::SecurityHub::GetConnectorV2Response, "GET", "/connectorsv2/{ConnectorId+}", path_shape: "GetConnectorV2Request",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of the standards that are currently enabled.
    rest_operation get_enabled_standards, "GetEnabledStandards", ::AWS::SecurityHub::GetEnabledStandardsRequest, ::AWS::SecurityHub::GetEnabledStandardsResponse, "POST", "/standards/get",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Returns the details of a single findings export job, including its
    # current `Status`, the `Destination` it writes to, the
    # `OutputConfiguration` it was started with, and its `StartedAt` and
    # `EndedAt` timestamps. Use this operation to poll an export job that
    # you started with `StartExportJobV2` until it reaches a terminal state
    # (`SUCCEEDED`, `FAILED`, or `CANCELLED`).
    #
    # If the job failed, the response includes a `FailureCode` and
    # `FailureMessage` that describe the reason. Input values such as
    # `Scopes` and `Filters` are echoed back as they were submitted, with
    # relative date ranges returned unresolved. If no export job matches the
    # `ExportJobId` that you provide, this operation returns a
    # `ResourceNotFoundException`.
    rest_operation get_export_job_v2, "GetExportJobV2", ::AWS::SecurityHub::GetExportJobV2Request, ::AWS::SecurityHub::GetExportJobV2Response, "GET", "/exportjobsv2/{ExportJobId}", path_shape: "GetExportJobV2Request",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Note:**
    #
    # The *aggregation Region* is now called the *home Region*.
    #
    # Returns the current configuration in the calling account for
    # cross-Region aggregation. A finding aggregator is a resource that
    # establishes the home Region and any linked Regions.
    rest_operation get_finding_aggregator, "GetFindingAggregator", ::AWS::SecurityHub::GetFindingAggregatorRequest, ::AWS::SecurityHub::GetFindingAggregatorResponse, "GET", "/findingAggregator/get/{FindingAggregatorArn+}", path_shape: "GetFindingAggregatorRequest",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Returns the history of a Security Hub CSPM finding. The history
    # includes changes made to any fields in the Amazon Web Services
    # Security Finding Format (ASFF) except top-level timestamp fields, such
    # as the `CreatedAt` and `UpdatedAt` fields.
    #
    # This operation might return fewer results than the maximum number of
    # results (`MaxResults`) specified in a request, even when more results
    # are available. If this occurs, the response includes a `NextToken`
    # value, which you should use to retrieve the next set of results in the
    # response. The presence of a `NextToken` value in a response doesn't
    # necessarily indicate that the results are incomplete. However, you
    # should continue to specify a `NextToken` value until you receive a
    # response that doesn't include this value.
    rest_operation get_finding_history, "GetFindingHistory", ::AWS::SecurityHub::GetFindingHistoryRequest, ::AWS::SecurityHub::GetFindingHistoryResponse, "POST", "/findingHistory/get",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Returns a list of findings that match the specified criteria.
    #
    # If cross-Region aggregation is enabled, then when you call
    # `GetFindings` from the home Region, the results include all of the
    # matching findings from both the home Region and linked Regions.
    rest_operation get_findings, "GetFindings", ::AWS::SecurityHub::GetFindingsRequest, ::AWS::SecurityHub::GetFindingsResponse, "POST", "/findings",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Returns aggregated statistical data about findings.
    #
    # You can use the `Scopes` parameter to define the data boundary for the
    # query. Currently, `Scopes` supports `AwsOrganizations`, which lets you
    # aggregate findings from your entire organization or from specific
    # organizational units. Only the delegated administrator account can use
    # `Scopes`.
    #
    # `GetFindingStatisticsV2` uses `securityhub:GetAdhocInsightResults` in
    # the `Action` element of an IAM policy statement. You must have
    # permission to perform the `securityhub:GetAdhocInsightResults` action.
    rest_operation get_finding_statistics_v2, "GetFindingStatisticsV2", ::AWS::SecurityHub::GetFindingStatisticsV2Request, ::AWS::SecurityHub::GetFindingStatisticsV2Response, "POST", "/findingsv2/statistics",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, OrganizationalUnitNotFoundException, OrganizationNotFoundException, ThrottlingException, ValidationException]

    # Returns findings trend data based on the specified criteria. This
    # operation helps you analyze patterns and changes in findings over
    # time.
    rest_operation get_findings_trends_v2, "GetFindingsTrendsV2", ::AWS::SecurityHub::GetFindingsTrendsV2Request, ::AWS::SecurityHub::GetFindingsTrendsV2Response, "POST", "/findingsTrendsv2",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a list of findings that match the specified criteria.
    #
    # You can use the `Scopes` parameter to define the data boundary for the
    # query. Currently, `Scopes` supports `AwsOrganizations`, which lets you
    # retrieve findings from your entire organization or from specific
    # organizational units. Only the delegated administrator account can use
    # `Scopes`.
    #
    # You can use the `Filters` parameter to refine results based on finding
    # attributes. You can use `Scopes` and `Filters` independently or
    # together. When both are provided, `Scopes` narrows the data set first,
    # and then `Filters` refines results within that scoped data set.
    #
    # `GetFindings` and `GetFindingsV2` both use `securityhub:GetFindings`
    # in the `Action` element of an IAM policy statement. You must have
    # permission to perform the `securityhub:GetFindings` action.
    rest_operation get_findings_v2, "GetFindingsV2", ::AWS::SecurityHub::GetFindingsV2Request, ::AWS::SecurityHub::GetFindingsV2Response, "POST", "/findingsv2",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, OrganizationalUnitNotFoundException, OrganizationNotFoundException, ThrottlingException, ValidationException]

    # Lists the results of the Security Hub CSPM insight specified by the
    # insight ARN.
    rest_operation get_insight_results, "GetInsightResults", ::AWS::SecurityHub::GetInsightResultsRequest, ::AWS::SecurityHub::GetInsightResultsResponse, "GET", "/insights/results/{InsightArn+}", path_shape: "GetInsightResultsRequest",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Lists and describes insights for the specified insight ARNs.
    rest_operation get_insights, "GetInsights", ::AWS::SecurityHub::GetInsightsRequest, ::AWS::SecurityHub::GetInsightsResponse, "POST", "/insights/get",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # **Note:**
    #
    # We recommend using Organizations instead of Security Hub CSPM
    # invitations to manage your member accounts. For information, see
    # [Managing Security Hub CSPM administrator and member accounts with
    # Organizations](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-accounts-orgs.html)
    # in the *Security Hub CSPM User Guide*.
    #
    # Returns the count of all Security Hub CSPM membership invitations that
    # were sent to the calling member account, not including the currently
    # accepted invitation.
    rest_operation get_invitations_count, "GetInvitationsCount", ::AWS::SecurityHub::GetInvitationsCountRequest, ::AWS::SecurityHub::GetInvitationsCountResponse, "GET", "/invitations/count",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # **Deprecated.** This API has been deprecated, use
    # GetAdministratorAccount API instead.
    #
    # This method is deprecated. Instead, use `GetAdministratorAccount`.
    #
    # The Security Hub CSPM console continues to use `GetMasterAccount`. It
    # will eventually change to use `GetAdministratorAccount`. Any IAM
    # policies that specifically control access to this function must
    # continue to use `GetMasterAccount`. You should also add
    # `GetAdministratorAccount` to your policies to ensure that the correct
    # permissions are in place after the console begins to use
    # `GetAdministratorAccount`.
    #
    # Provides the details for the Security Hub CSPM administrator account
    # for the current member account.
    #
    # Can be used by both member accounts that are managed using
    # Organizations and accounts that were invited manually.
    @[Deprecated("This API has been deprecated, use GetAdministratorAccount API instead.")]
    rest_operation get_master_account, "GetMasterAccount", ::AWS::SecurityHub::GetMasterAccountRequest, ::AWS::SecurityHub::GetMasterAccountResponse, "GET", "/master",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Returns the details for the Security Hub CSPM member accounts for the
    # specified account IDs.
    #
    # An administrator account can be either the delegated Security Hub CSPM
    # administrator account for an organization or an administrator account
    # that enabled Security Hub CSPM manually.
    #
    # The results include both member accounts that are managed using
    # Organizations and accounts that were invited manually.
    rest_operation get_members, "GetMembers", ::AWS::SecurityHub::GetMembersRequest, ::AWS::SecurityHub::GetMembersResponse, "POST", "/members/get",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Returns the details of a provider deployment, including its status.
    # Only the Security Hub delegated administrator account that owns the
    # deployment can call this operation. For the meaning of each status,
    # see [Deployment
    # statuses](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-v2-extended-plan-deployment-monitor.html#securityhub-v2-extended-plan-deployment-status)
    # in the *Security Hub User Guide*.
    rest_operation get_provider_deployment, "GetProviderDeployment", ::AWS::SecurityHub::GetProviderDeploymentRequest, ::AWS::SecurityHub::GetProviderDeploymentResponse, "GET", "/providerdeployments/{DeploymentId}", path_shape: "GetProviderDeploymentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the details of a provider tenant, including the tenant data.
    #
    # The Security Hub delegated administrator account that owns the tenant
    # can call this operation. The provider of the product can also call it
    # through the tenant access role. For more information, see
    # [Prerequisites for auto deployment of Extended plan
    # products](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-v2-extended-plan-deployment-prereqs.html)
    # in the *Security Hub User Guide*.
    #
    # If the customer managed key that encrypts the tenant data is disabled,
    # scheduled for deletion, or deleted, this operation returns a
    # `ConflictException`. For how to restore access, see [Key
    # availability](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-v2-extended-plan-deployment-key-policy.html#securityhub-v2-extended-plan-deployment-key-policy-availability)
    # in the *Security Hub User Guide*.
    rest_operation get_provider_tenant, "GetProviderTenant", ::AWS::SecurityHub::GetProviderTenantRequest, ::AWS::SecurityHub::GetProviderTenantResponse, "GET", "/providertenants/{TenantId}", path_shape: "GetProviderTenantRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves the recommended policy to remediate a Security Hub finding.
    # `GetRecommendedPolicyV2` only supports findings for unused
    # permissions.
    #
    # If the Security Hub Essentials plan isn't enabled for your account, or
    # for the account that owns the finding, this operation returns an
    # `AccessDeniedException`.
    rest_operation get_recommended_policy_v2, "GetRecommendedPolicyV2", ::AWS::SecurityHub::GetRecommendedPolicyV2Request, ::AWS::SecurityHub::GetRecommendedPolicyV2Response, "GET", "/recommendedPolicyV2/{MetadataUid}", path_shape: "GetRecommendedPolicyV2Request",
      errors: [AccessDeniedException, InternalServerException, InvalidInputException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves remediation targets for the account, or for all member
    # accounts if the caller is the delegated administrator. Results are
    # sorted by priority, highest first, and are paginated. Use `TargetUid`
    # or `MetadataUid` to scope the request to a single target or finding.
    #
    # If the Security Hub Essentials plan isn't enabled for your account,
    # this operation returns an `AccessDeniedException`. It also returns an
    # `AccessDeniedException` if you specify a `TargetUid` that belongs to
    # an account without the Essentials plan. If you're the delegated
    # administrator, the results don't include member accounts that don't
    # have the Essentials plan enabled.
    rest_operation get_remediations_v2, "GetRemediationsV2", ::AWS::SecurityHub::GetRemediationsV2Request, ::AWS::SecurityHub::GetRemediationsV2Response, "POST", "/GetRemediationsV2",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves statistical information about Amazon Web Services resources
    # and their associated security findings.
    #
    # You can use the `Scopes` parameter to define the data boundary for the
    # query. Currently, `Scopes` supports `AwsOrganizations`, which lets you
    # aggregate resources from your entire organization or from specific
    # organizational units. Only the delegated administrator account can use
    # `Scopes`.
    #
    # If you set `GroupByField` to `ResourceSubCategory`,
    # `ResourceInfo.AIDetails.HostResourceType`, or
    # `ResourceInfo.AIDetails.CanonicalId`, you must include a
    # `ResourceCategory` string filter with comparison set to `EQUALS` and
    # value `AI/ML` in the corresponding `ResourceGroupByRule`.
    #
    # If the Security Hub Essentials plan isn't enabled for your account,
    # this operation returns an `AccessDeniedException`.
    rest_operation get_resources_statistics_v2, "GetResourcesStatisticsV2", ::AWS::SecurityHub::GetResourcesStatisticsV2Request, ::AWS::SecurityHub::GetResourcesStatisticsV2Response, "POST", "/resourcesv2/statistics",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, OrganizationalUnitNotFoundException, OrganizationNotFoundException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns resource trend data based on the specified criteria. This
    # operation helps you analyze patterns and changes in resource
    # compliance over time.
    #
    # If the Security Hub Essentials plan isn't enabled for your account,
    # this operation returns an `AccessDeniedException`.
    rest_operation get_resources_trends_v2, "GetResourcesTrendsV2", ::AWS::SecurityHub::GetResourcesTrendsV2Request, ::AWS::SecurityHub::GetResourcesTrendsV2Response, "POST", "/resourcesTrendsv2",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a list of resources.
    #
    # You can use the `Scopes` parameter to define the data boundary for the
    # query. Currently, `Scopes` supports `AwsOrganizations`, which lets you
    # retrieve resources from your entire organization or from specific
    # organizational units. Only the delegated administrator account can use
    # `Scopes`.
    #
    # You can use the `Filters` parameter to refine results based on
    # resource attributes. You can use `Scopes` and `Filters` independently
    # or together. When both are provided, `Scopes` narrows the data set
    # first, and then `Filters` refines results within that scoped data set.
    #
    # For AI/ML resources, the response includes the `ResourceSubCategory`
    # field. For self-hosted AI resources and their host resources, the
    # response also includes `ResourceInfo` with AI-specific details.
    # Self-hosted AI resources use a `ResourceType` with the
    # `SelfHosted::AI::` prefix, such as `SelfHosted::AI::Model`,
    # `SelfHosted::AI::Agent`, `SelfHosted::AI::InferenceEndpoint`, and
    # `SelfHosted::AI::ExternalEndpoint`.
    #
    # If you filter by `ResourceSubCategory`, you must also include a
    # `ResourceCategory` string filter with comparison set to `EQUALS` and
    # value `AI/ML` in the same request.
    #
    # If the Security Hub Essentials plan isn't enabled for your account,
    # this operation returns an `AccessDeniedException`.
    rest_operation get_resources_v2, "GetResourcesV2", ::AWS::SecurityHub::GetResourcesV2Request, ::AWS::SecurityHub::GetResourcesV2Response, "POST", "/resourcesv2",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, OrganizationalUnitNotFoundException, OrganizationNotFoundException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the definition of a security control. The definition
    # includes the control title, description, Region availability,
    # parameter definitions, and other details.
    rest_operation get_security_control_definition, "GetSecurityControlDefinition", ::AWS::SecurityHub::GetSecurityControlDefinitionRequest, ::AWS::SecurityHub::GetSecurityControlDefinitionResponse, "GET", "/securityControl/definition",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Returns a list of resources that contain a specific software package.
    # You identify the package with `PackageName` and `PackageType`. To
    # narrow the results to one version of the package, include
    # `PackageVersion`.
    #
    # You can use the `Scopes` parameter to define the data boundary for the
    # query. Currently, `Scopes` supports `AwsOrganizations`. With
    # `AwsOrganizations`, you can retrieve resources from your entire
    # organization or from specific organizational units. Only the delegated
    # administrator account can use `Scopes`.
    #
    # You can use the `Filters` parameter to further refine results based on
    # resource attributes, such as `ResourceType` or `Region`.
    #
    # This operation returns paginated results. To retrieve additional
    # results, use the `NextToken` value from the previous response.
    #
    # If the Security Hub Essentials plan isn't enabled for your account,
    # this operation returns an `AccessDeniedException`.
    rest_operation get_software_resources_v2, "GetSoftwareResourcesV2", ::AWS::SecurityHub::GetSoftwareResourcesV2Request, ::AWS::SecurityHub::GetSoftwareResourcesV2Response, "POST", "/softwarev2/resources",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, OrganizationalUnitNotFoundException, OrganizationNotFoundException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves aggregated counts of software packages installed on your
    # resources, grouped by a field that you specify. For example, you can
    # return the most common package types or the accounts with the most
    # installed packages.
    #
    # Each count is the number of package-to-resource pairs that match the
    # grouping value. A package installed on three resources contributes
    # three to the count.
    #
    # You can use the `Scopes` parameter to define the data boundary for the
    # query. Currently, `Scopes` supports `AwsOrganizations`. With
    # `AwsOrganizations`, you can aggregate software from your entire
    # organization or from specific organizational units. Only the delegated
    # administrator account can use `Scopes`.
    #
    # This operation doesn't paginate. Use `MaxStatisticResults` to control
    # how many grouping values are returned.
    #
    # If the Security Hub Essentials plan isn't enabled for your account,
    # this operation returns an `AccessDeniedException`.
    rest_operation get_software_statistics_v2, "GetSoftwareStatisticsV2", ::AWS::SecurityHub::GetSoftwareStatisticsV2Request, ::AWS::SecurityHub::GetSoftwareStatisticsV2Response, "POST", "/softwarev2/statistics",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, OrganizationalUnitNotFoundException, OrganizationNotFoundException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of software packages installed on your resources. Each
    # result identifies a package by name, version, and type, and includes
    # the number of resources that contain that package.
    #
    # You can use the `Scopes` parameter to define the data boundary for the
    # query. Currently, `Scopes` supports `AwsOrganizations`. With
    # `AwsOrganizations`, you can retrieve software from your entire
    # organization or from specific organizational units. Only the delegated
    # administrator account can use `Scopes`.
    #
    # You can use the `Filters` parameter to refine results based on package
    # and resource attributes. You can use `Scopes` and `Filters`
    # independently or together. When both are provided, `Scopes` narrows
    # the data set first, and then `Filters` refines results within that
    # scoped data set.
    #
    # To list the resources that contain a specific package, use
    # `GetSoftwareResourcesV2`. To get counts of software grouped by a
    # field, use `GetSoftwareStatisticsV2`.
    #
    # This operation returns paginated results. To retrieve additional
    # results, use the `NextToken` value from the previous response.
    #
    # If the Security Hub Essentials plan isn't enabled for your account,
    # this operation returns an `AccessDeniedException`.
    rest_operation get_software_v2, "GetSoftwareV2", ::AWS::SecurityHub::GetSoftwareV2Request, ::AWS::SecurityHub::GetSoftwareV2Response, "POST", "/softwarev2",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, OrganizationalUnitNotFoundException, OrganizationNotFoundException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Note:**
    #
    # We recommend using Organizations instead of Security Hub CSPM
    # invitations to manage your member accounts. For information, see
    # [Managing Security Hub CSPM administrator and member accounts with
    # Organizations](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-accounts-orgs.html)
    # in the *Security Hub CSPM User Guide*.
    #
    # Invites other Amazon Web Services accounts to become member accounts
    # for the Security Hub CSPM administrator account that the invitation is
    # sent from.
    #
    # This operation is only used to invite accounts that don't belong to an
    # Amazon Web Services organization. Organization accounts don't receive
    # invitations.
    #
    # Before you can use this action to invite a member, you must first use
    # the `CreateMembers` action to create the member account in Security
    # Hub CSPM.
    #
    # When the account owner enables Security Hub CSPM and accepts the
    # invitation to become a member account, the administrator account can
    # view the findings generated in the member account.
    rest_operation invite_members, "InviteMembers", ::AWS::SecurityHub::InviteMembersRequest, ::AWS::SecurityHub::InviteMembersResponse, "POST", "/members/invite",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Retrieves a list of V2 aggregators.
    rest_operation list_aggregators_v2, "ListAggregatorsV2", ::AWS::SecurityHub::ListAggregatorsV2Request, ::AWS::SecurityHub::ListAggregatorsV2Response, "GET", "/aggregatorv2/list",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # A list of automation rules and their metadata for the calling account.
    rest_operation list_automation_rules, "ListAutomationRules", ::AWS::SecurityHub::ListAutomationRulesRequest, ::AWS::SecurityHub::ListAutomationRulesResponse, "GET", "/automationrules/list",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Returns a list of automation rules and metadata for the calling
    # account.
    rest_operation list_automation_rules_v2, "ListAutomationRulesV2", ::AWS::SecurityHub::ListAutomationRulesV2Request, ::AWS::SecurityHub::ListAutomationRulesV2Response, "GET", "/automationrulesv2/list",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the configuration policies that the Security Hub CSPM delegated
    # administrator has created for your organization. Only the delegated
    # administrator can invoke this operation from the home Region.
    rest_operation list_configuration_policies, "ListConfigurationPolicies", ::AWS::SecurityHub::ListConfigurationPoliciesRequest, ::AWS::SecurityHub::ListConfigurationPoliciesResponse, "GET", "/configurationPolicy/list",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Provides information about the associations for your configuration
    # policies and self-managed behavior. Only the Security Hub CSPM
    # delegated administrator can invoke this operation from the home
    # Region.
    rest_operation list_configuration_policy_associations, "ListConfigurationPolicyAssociations", ::AWS::SecurityHub::ListConfigurationPolicyAssociationsRequest, ::AWS::SecurityHub::ListConfigurationPolicyAssociationsResponse, "POST", "/configurationPolicyAssociation/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Lists the CSPM connectors and their metadata for the calling account.
    rest_operation list_connectors, "ListConnectors", ::AWS::SecurityHub::ListConnectorsRequest, ::AWS::SecurityHub::ListConnectorsResponse, "GET", "/connectors",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidAccessException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Grants permission to retrieve a list of connectorsV2 and their
    # metadata for the calling account.
    rest_operation list_connectors_v2, "ListConnectorsV2", ::AWS::SecurityHub::ListConnectorsV2Request, ::AWS::SecurityHub::ListConnectorsV2Response, "GET", "/connectorsv2",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all findings-generating solutions (products) that you are
    # subscribed to receive findings from in Security Hub CSPM.
    rest_operation list_enabled_products_for_import, "ListEnabledProductsForImport", ::AWS::SecurityHub::ListEnabledProductsForImportRequest, ::AWS::SecurityHub::ListEnabledProductsForImportResponse, "GET", "/productSubscriptions",
      errors: [InternalException, InvalidAccessException, LimitExceededException]

    # Returns the findings export jobs in your account as a paginated list
    # of `ExportSummary` objects. You can filter the results by job `Status`
    # or `DataType`.
    #
    # To page through the results, use the `MaxResults` and `NextToken`
    # parameters. If the response includes a `NextToken` value, pass it in a
    # subsequent request to retrieve the next page of results.
    #
    # Each `ExportSummary` reports the output `Format` of the job but not
    # its full `OutputConfiguration`. To retrieve the filters and selected
    # fields that a job was started with, call `GetExportJobV2`.
    rest_operation list_export_jobs_v2, "ListExportJobsV2", ::AWS::SecurityHub::ListExportJobsV2Request, ::AWS::SecurityHub::ListExportJobsV2Response, "GET", "/exportjobsv2",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves the exposure findings tied to a specific remediation target.
    # Results are sorted by previous severity, highest first, and are
    # paginated.
    #
    # If the Security Hub Essentials plan isn't enabled for your account, or
    # for the account that owns the remediation target, this operation
    # returns an `AccessDeniedException`.
    rest_operation list_exposures_by_remediation_v2, "ListExposuresByRemediationV2", ::AWS::SecurityHub::ListExposuresByRemediationV2Request, ::AWS::SecurityHub::ListExposuresByRemediationV2Response, "POST", "/ListExposuresByRemediationV2",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # If cross-Region aggregation is enabled, then `ListFindingAggregators`
    # returns the Amazon Resource Name (ARN) of the finding aggregator. You
    # can run this operation from any Amazon Web Services Region.
    rest_operation list_finding_aggregators, "ListFindingAggregators", ::AWS::SecurityHub::ListFindingAggregatorsRequest, ::AWS::SecurityHub::ListFindingAggregatorsResponse, "GET", "/findingAggregator/list",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Lists the free trial status of Security Hub features. A delegated
    # Security Hub administrator can list the status for accounts in its
    # organization. Any other account can list the status only for itself.
    # Free trial status remains available after a feature is disabled.
    rest_operation list_free_trial_statuses_v2, "ListFreeTrialStatusesV2", ::AWS::SecurityHub::ListFreeTrialStatusesV2Request, ::AWS::SecurityHub::ListFreeTrialStatusesV2Response, "POST", "/freetrial/statusv2/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Note:**
    #
    # We recommend using Organizations instead of Security Hub CSPM
    # invitations to manage your member accounts. For information, see
    # [Managing Security Hub CSPM administrator and member accounts with
    # Organizations](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-accounts-orgs.html)
    # in the *Security Hub CSPM User Guide*.
    #
    # Lists all Security Hub CSPM membership invitations that were sent to
    # the calling account.
    #
    # Only accounts that are managed by invitation can use this operation.
    # Accounts that are managed using the integration with Organizations
    # don't receive invitations.
    rest_operation list_invitations, "ListInvitations", ::AWS::SecurityHub::ListInvitationsRequest, ::AWS::SecurityHub::ListInvitationsResponse, "GET", "/invitations",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Lists details about all member accounts for the current Security Hub
    # CSPM administrator account.
    #
    # The results include both member accounts that belong to an
    # organization and member accounts that were invited manually.
    rest_operation list_members, "ListMembers", ::AWS::SecurityHub::ListMembersRequest, ::AWS::SecurityHub::ListMembersResponse, "GET", "/members",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Lists the Security Hub CSPM administrator accounts. Can only be called
    # by the organization management account.
    rest_operation list_organization_admin_accounts, "ListOrganizationAdminAccounts", ::AWS::SecurityHub::ListOrganizationAdminAccountsRequest, ::AWS::SecurityHub::ListOrganizationAdminAccountsResponse, "GET", "/organization/admin",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Returns a list of the provider deployments in your account. The
    # results don't include deleted deployments. Only the Security Hub
    # delegated administrator account can call this operation.
    rest_operation list_provider_deployments, "ListProviderDeployments", ::AWS::SecurityHub::ListProviderDeploymentsRequest, ::AWS::SecurityHub::ListProviderDeploymentsResponse, "GET", "/providerdeployments",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a list of the provider tenants in your account. The results
    # don't include deleted tenants. Only the Security Hub delegated
    # administrator account can call this operation.
    rest_operation list_provider_tenants, "ListProviderTenants", ::AWS::SecurityHub::ListProviderTenantsRequest, ::AWS::SecurityHub::ListProviderTenantsResponse, "GET", "/providertenants",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists all of the security controls that apply to a specified standard.
    rest_operation list_security_control_definitions, "ListSecurityControlDefinitions", ::AWS::SecurityHub::ListSecurityControlDefinitionsRequest, ::AWS::SecurityHub::ListSecurityControlDefinitionsResponse, "GET", "/securityControls/definitions",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Specifies whether a control is currently enabled or disabled in each
    # enabled standard in the calling account.
    #
    # This operation omits standards control associations for standard
    # subscriptions where `StandardsControlsUpdatable` has value
    # `NOT_READY_FOR_UPDATES`.
    rest_operation list_standards_control_associations, "ListStandardsControlAssociations", ::AWS::SecurityHub::ListStandardsControlAssociationsRequest, ::AWS::SecurityHub::ListStandardsControlAssociationsResponse, "GET", "/associations",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException]

    # Returns a list of tags associated with a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SecurityHub::ListTagsForResourceRequest, ::AWS::SecurityHub::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalException, InvalidInputException, ResourceNotFoundException]

    # Reports the status of a provisioning request to Security Hub, and
    # sends the provider parameters. Security Hub sends a provisioning
    # request to the provider for a provider tenant or a provider
    # deployment. Call this operation to respond to it.
    #
    # Only the provider of an Extended plan product can call this operation,
    # from its registered Amazon Web Services account.
    rest_operation put_provider_parameters, "PutProviderParameters", ::AWS::SecurityHub::PutProviderParametersRequest, ::AWS::SecurityHub::PutProviderParametersResponse, "POST", "/providerparameters/{MessageId}", path_shape: "PutProviderParametersRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Grants permission to complete the authorization based on input
    # parameters.
    rest_operation register_connector_v2, "RegisterConnectorV2", ::AWS::SecurityHub::RegisterConnectorV2Request, ::AWS::SecurityHub::RegisterConnectorV2Response, "POST", "/connectorsv2/register",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates a target account, organizational unit, or the root with a
    # specified configuration. The target can be associated with a
    # configuration policy or self-managed behavior. Only the Security Hub
    # CSPM delegated administrator can invoke this operation from the home
    # Region.
    rest_operation start_configuration_policy_association, "StartConfigurationPolicyAssociation", ::AWS::SecurityHub::StartConfigurationPolicyAssociationRequest, ::AWS::SecurityHub::StartConfigurationPolicyAssociationResponse, "POST", "/configurationPolicyAssociation/associate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Disassociates a target account, organizational unit, or the root from
    # a specified configuration. When you disassociate a configuration from
    # its target, the target inherits the configuration of the closest
    # parent. If there’s no configuration to inherit, the target retains
    # its settings but becomes a self-managed account. A target can be
    # disassociated from a configuration policy or self-managed behavior.
    # Only the Security Hub CSPM delegated administrator can invoke this
    # operation from the home Region.
    rest_operation start_configuration_policy_disassociation, "StartConfigurationPolicyDisassociation", ::AWS::SecurityHub::StartConfigurationPolicyDisassociationRequest, ::AWS::SecurityHub::StartConfigurationPolicyDisassociationResponse, "POST", "/configurationPolicyAssociation/disassociate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Starts an ad hoc export job that writes Security Hub findings to an
    # Amazon Simple Storage Service (Amazon S3) bucket that you own. Because
    # the export runs asynchronously, this operation returns only the
    # `ExportJobId` of the new job; it doesn't wait for the export to
    # finish. Use `GetExportJobV2` to poll the job, and `ListExportJobsV2`
    # to view the export jobs in your account.
    #
    # Security Hub allows only one export job in the `RUNNING` state per
    # account at a time. If an export job is already running, this operation
    # returns a `ServiceQuotaExceededException`. Wait for the running job to
    # finish, or cancel it with `CancelExportJobV2`, before you start a new
    # one.
    #
    # Specify the destination bucket and Amazon Web Services Key Management
    # Service (Amazon Web Services KMS) key in the `Destination` parameter,
    # and the output format (`CSV` or `OCSF_JSON`), optional filters, and
    # field selection in the `OutputConfiguration` parameter. Before you
    # call this operation, you must grant Security Hub permission to write
    # to your bucket and use your Amazon Web Services KMS key by adding the
    # bucket policy and key policy statements shown in the Examples section.
    #
    # Two identities use your Amazon Web Services KMS key, and each needs
    # its own permission. Security Hub uses the key when it writes the
    # export objects to your bucket. The IAM principal that calls
    # `StartExportJobV2` must also have `kms:GenerateDataKey` and
    # `kms:Decrypt` permissions on the key. The Examples section shows both
    # grants.
    #
    # A delegated administrator can use the optional `Scopes` parameter to
    # export findings for specific organizations or organizational units
    # (OUs).
    #
    # To make the request idempotent, provide a `ClientToken`. If you retry
    # a `StartExportJobV2` request with the same `ClientToken` and the same
    # request parameters, Security Hub returns the `ExportJobId` of the
    # original job instead of starting a new one. If you reuse a
    # `ClientToken` with different request parameters, this operation
    # returns a `ConflictException`.
    rest_operation start_export_job_v2, "StartExportJobV2", ::AWS::SecurityHub::StartExportJobV2Request, ::AWS::SecurityHub::StartExportJobV2Response, "POST", "/exportjobsv2",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, OrganizationalUnitNotFoundException, OrganizationNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Starts a provider deployment. Security Hub assumes the deployment
    # invoker role, and then creates or updates an CloudFormation stack from
    # the template of the provider. The deployment runs asynchronously. Use
    # `GetProviderDeployment` to monitor the status.
    #
    # Only the Security Hub delegated administrator account can call this
    # operation. You can start a deployment if its status is
    # `PENDING_DEPLOYMENT`, `DEPLOYED`, or `DEPLOY_FAILED`. Start a
    # deployment that is `DEPLOYED` to run it again with the current
    # provider parameters. For more information, see [Deploying Extended
    # plan products with auto
    # deployment](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-v2-extended-plan-deployment.html)
    # in the *Security Hub User Guide*.
    rest_operation start_provider_deployment, "StartProviderDeployment", ::AWS::SecurityHub::StartProviderDeploymentRequest, ::AWS::SecurityHub::StartProviderDeploymentResponse, "POST", "/providerdeployments/{DeploymentId}/start", path_shape: "StartProviderDeploymentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Adds one or more tags to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::SecurityHub::TagResourceRequest, ::AWS::SecurityHub::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidInputException, ResourceNotFoundException]

    # Removes one or more tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::SecurityHub::UntagResourceRequest, ::AWS::SecurityHub::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalException, InvalidInputException, ResourceNotFoundException]

    # Updates the name and description of a custom action target in Security
    # Hub CSPM.
    rest_operation update_action_target, "UpdateActionTarget", ::AWS::SecurityHub::UpdateActionTargetRequest, ::AWS::SecurityHub::UpdateActionTargetResponse, "PATCH", "/actionTargets/{ActionTargetArn+}", path_shape: "UpdateActionTargetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, ResourceNotFoundException]

    # Udpates the configuration for the Aggregator V2.
    rest_operation update_aggregator_v2, "UpdateAggregatorV2", ::AWS::SecurityHub::UpdateAggregatorV2Request, ::AWS::SecurityHub::UpdateAggregatorV2Response, "PATCH", "/aggregatorv2/update/{AggregatorV2Arn+}", path_shape: "UpdateAggregatorV2Request",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a V2 automation rule.
    rest_operation update_automation_rule_v2, "UpdateAutomationRuleV2", ::AWS::SecurityHub::UpdateAutomationRuleV2Request, ::AWS::SecurityHub::UpdateAutomationRuleV2Response, "PATCH", "/automationrulesv2/{Identifier}", path_shape: "UpdateAutomationRuleV2Request",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a configuration policy. Only the Security Hub CSPM delegated
    # administrator can invoke this operation from the home Region.
    rest_operation update_configuration_policy, "UpdateConfigurationPolicy", ::AWS::SecurityHub::UpdateConfigurationPolicyRequest, ::AWS::SecurityHub::UpdateConfigurationPolicyResponse, "PATCH", "/configurationPolicy/{Identifier}", path_shape: "UpdateConfigurationPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceConflictException, ResourceNotFoundException]

    # Updates a CSPM connector's configuration, such as the scope or regions
    # for the connected cloud provider.
    rest_operation update_connector, "UpdateConnector", ::AWS::SecurityHub::UpdateConnectorRequest, ::AWS::SecurityHub::UpdateConnectorResponse, "PATCH", "/connectors/{ConnectorId+}", path_shape: "UpdateConnectorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidAccessException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Grants permission to update a connectorV2 based on its id and input
    # parameters.
    #
    # To update an Azure connector, the Security Hub Essentials plan must be
    # enabled for your account. Otherwise, this operation returns an
    # `AccessDeniedException`.
    rest_operation update_connector_v2, "UpdateConnectorV2", ::AWS::SecurityHub::UpdateConnectorV2Request, ::AWS::SecurityHub::UpdateConnectorV2Response, "PATCH", "/connectorsv2/{ConnectorId+}", path_shape: "UpdateConnectorV2Request",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Note:**
    #
    # The *aggregation Region* is now called the *home Region*.
    #
    # Updates cross-Region aggregation settings. You can use this operation
    # to update the Region linking mode and the list of included or excluded
    # Amazon Web Services Regions. However, you can't use this operation to
    # change the home Region.
    #
    # You can invoke this operation from the current home Region only.
    rest_operation update_finding_aggregator, "UpdateFindingAggregator", ::AWS::SecurityHub::UpdateFindingAggregatorRequest, ::AWS::SecurityHub::UpdateFindingAggregatorResponse, "PATCH", "/findingAggregator/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # `UpdateFindings` is a deprecated operation. Instead of
    # `UpdateFindings`, use the `BatchUpdateFindings` operation.
    #
    # The `UpdateFindings` operation updates the `Note` and `RecordState` of
    # the Security Hub CSPM aggregated findings that the filter attributes
    # specify. Any member account that can view the finding can also see the
    # update to the finding.
    #
    # Finding updates made with `UpdateFindings` aren't persisted if the
    # same finding is later updated by the finding provider through the
    # `BatchImportFindings` operation. In addition, Security Hub CSPM
    # doesn't record updates made with `UpdateFindings` in the finding
    # history.
    rest_operation update_findings, "UpdateFindings", ::AWS::SecurityHub::UpdateFindingsRequest, ::AWS::SecurityHub::UpdateFindingsResponse, "PATCH", "/findings",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Updates the Security Hub CSPM insight identified by the specified
    # insight ARN.
    rest_operation update_insight, "UpdateInsight", ::AWS::SecurityHub::UpdateInsightRequest, ::AWS::SecurityHub::UpdateInsightResponse, "PATCH", "/insights/{InsightArn+}", path_shape: "UpdateInsightRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Updates the configuration of your organization in Security Hub CSPM.
    # Only the Security Hub CSPM administrator account can invoke this
    # operation.
    rest_operation update_organization_configuration, "UpdateOrganizationConfiguration", ::AWS::SecurityHub::UpdateOrganizationConfigurationRequest, ::AWS::SecurityHub::UpdateOrganizationConfigurationResponse, "POST", "/organization/configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceConflictException, ResourceNotFoundException]

    # Updates a provider deployment. Specify only the parameters that you
    # want to change. The update doesn't change the resources in your
    # accounts. The changes apply the next time the deployment starts, when
    # you call `StartProviderDeployment` or when Security Hub starts it
    # automatically.
    #
    # Only the Security Hub delegated administrator account can call this
    # operation. You can't update a deployment if its status is
    # `CAPABILITY_PROVISIONING_IN_PROGRESS`, `DEPLOYING`, `DELETING`, or
    # `DELETE_FAILED`. For more information, see [Updating a
    # deployment](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-v2-extended-plan-deployment-update.html#securityhub-v2-extended-plan-deployment-setup-update)
    # in the *Security Hub User Guide*.
    rest_operation update_provider_deployment, "UpdateProviderDeployment", ::AWS::SecurityHub::UpdateProviderDeploymentRequest, ::AWS::SecurityHub::UpdateProviderDeploymentResponse, "PATCH", "/providerdeployments/{DeploymentId}", path_shape: "UpdateProviderDeploymentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Updates a provider tenant. Use this operation to change the key that
    # Security Hub uses to encrypt your tenant data, or to try again after
    # the tenant status is `PROVIDER_PROVISIONING_FAILED`. You can't change
    # the tenant data.
    #
    # Only the Security Hub delegated administrator account can call this
    # operation. You can update a tenant only if its status is
    # `PROVIDER_PROVISIONING_COMPLETED` or `PROVIDER_PROVISIONING_FAILED`.
    # For more information, see [Encryption at rest for Extended plan tenant
    # data](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-v2-extended-plan-deployment-key-policy.html)
    # in the *Security Hub User Guide*.
    #
    # If the customer managed key that currently encrypts the tenant data is
    # disabled, scheduled for deletion, or deleted, this operation returns a
    # `ConflictException`. For how to restore access, see [Key
    # availability](https://docs.aws.amazon.com/securityhub/latest/userguide/securityhub-v2-extended-plan-deployment-key-policy.html#securityhub-v2-extended-plan-deployment-key-policy-availability)
    # in the *Security Hub User Guide*.
    rest_operation update_provider_tenant, "UpdateProviderTenant", ::AWS::SecurityHub::UpdateProviderTenantRequest, ::AWS::SecurityHub::UpdateProviderTenantResponse, "PATCH", "/providertenants/{TenantId}", path_shape: "UpdateProviderTenantRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Updates the properties of a security control.
    rest_operation update_security_control, "UpdateSecurityControl", ::AWS::SecurityHub::UpdateSecurityControlRequest, ::AWS::SecurityHub::UpdateSecurityControlResponse, "PATCH", "/securityControl/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceInUseException, ResourceNotFoundException]

    # Updates configuration options for Security Hub CSPM.
    rest_operation update_security_hub_configuration, "UpdateSecurityHubConfiguration", ::AWS::SecurityHub::UpdateSecurityHubConfigurationRequest, ::AWS::SecurityHub::UpdateSecurityHubConfigurationResponse, "PATCH", "/accounts",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Changes the Security Hub plan for your account in the current Amazon
    # Web Services Region. To change the plan, you must first enable
    # Security Hub by calling `EnableSecurityHubV2`.
    #
    # The operation is idempotent: if the account already uses the plan that
    # you specify, no change is made. If another request changes the plan at
    # the same time, the request fails with a `ConflictException`, and you
    # can retry it. After a successful request, `DescribeSecurityHubV2` can
    # take a short time to return the new plan.
    #
    # If an organization policy sets a plan for your account in the current
    # Amazon Web Services Region, you must specify that same plan. To use a
    # different plan, update the organization policy.
    #
    # Some opt-in features, such as `NETWORK_SCANNING`, are available only
    # with the `SECURITYHUB_ESSENTIALS` plan. When you change the plan to
    # `SECURITYHUB`, Security Hub disables these features first, which
    # requires permission to call the `DisableSecurityHubFeatureV2`
    # operation; if a feature can't be disabled, for example because an
    # organization policy manages it, the request fails with a
    # `ConflictException` and the plan doesn't change.
    rest_operation update_security_hub_v2, "UpdateSecurityHubV2", ::AWS::SecurityHub::UpdateSecurityHubV2Request, ::AWS::SecurityHub::UpdateSecurityHubV2Response, "PATCH", "/hubv2",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Used to control whether an individual security standard control is
    # enabled or disabled.
    #
    # Calls to this operation return a `RESOURCE_NOT_FOUND_EXCEPTION` error
    # when the standard subscription for the control has
    # `StandardsControlsUpdatable` value `NOT_READY_FOR_UPDATES`.
    rest_operation update_standards_control, "UpdateStandardsControl", ::AWS::SecurityHub::UpdateStandardsControlRequest, ::AWS::SecurityHub::UpdateStandardsControlResponse, "PATCH", "/standards/control/{StandardsControlArn+}", path_shape: "UpdateStandardsControlRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalException, InvalidAccessException, InvalidInputException, ResourceNotFoundException]

    def describe_action_targets_pages(input : DescribeActionTargetsRequest) : ::Iterator(DescribeActionTargetsResponse)
      Paginators::DescribeActionTargets.new(self, input)
    end

    define_kwargs_overload(:describe_action_targets_pages, DescribeActionTargetsRequest, ::Iterator(DescribeActionTargetsResponse))

    def describe_action_targets_each_item(input : DescribeActionTargetsRequest) : ::Iterator(ActionTarget)
      describe_action_targets_pages(input).flat_map do |page|
        page.action_targets || ::Array(ActionTarget?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_action_targets_each_item, DescribeActionTargetsRequest, ::Iterator(ActionTarget))

    def describe_products_pages(input : DescribeProductsRequest) : ::Iterator(DescribeProductsResponse)
      Paginators::DescribeProducts.new(self, input)
    end

    define_kwargs_overload(:describe_products_pages, DescribeProductsRequest, ::Iterator(DescribeProductsResponse))

    def describe_products_each_item(input : DescribeProductsRequest) : ::Iterator(Product)
      describe_products_pages(input).flat_map do |page|
        page.products || ::Array(Product?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_products_each_item, DescribeProductsRequest, ::Iterator(Product))

    def describe_products_v2_pages(input : DescribeProductsV2Request) : ::Iterator(DescribeProductsV2Response)
      Paginators::DescribeProductsV2.new(self, input)
    end

    define_kwargs_overload(:describe_products_v2_pages, DescribeProductsV2Request, ::Iterator(DescribeProductsV2Response))

    def describe_products_v2_each_item(input : DescribeProductsV2Request) : ::Iterator(ProductV2)
      describe_products_v2_pages(input).flat_map do |page|
        page.products_v2 || ::Array(ProductV2?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_products_v2_each_item, DescribeProductsV2Request, ::Iterator(ProductV2))

    def describe_standards_pages(input : DescribeStandardsRequest) : ::Iterator(DescribeStandardsResponse)
      Paginators::DescribeStandards.new(self, input)
    end

    define_kwargs_overload(:describe_standards_pages, DescribeStandardsRequest, ::Iterator(DescribeStandardsResponse))

    def describe_standards_each_item(input : DescribeStandardsRequest) : ::Iterator(Standard)
      describe_standards_pages(input).flat_map do |page|
        page.standards || ::Array(Standard?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_standards_each_item, DescribeStandardsRequest, ::Iterator(Standard))

    def describe_standards_controls_pages(input : DescribeStandardsControlsRequest) : ::Iterator(DescribeStandardsControlsResponse)
      Paginators::DescribeStandardsControls.new(self, input)
    end

    define_kwargs_overload(:describe_standards_controls_pages, DescribeStandardsControlsRequest, ::Iterator(DescribeStandardsControlsResponse))

    def describe_standards_controls_each_item(input : DescribeStandardsControlsRequest) : ::Iterator(StandardsControl)
      describe_standards_controls_pages(input).flat_map do |page|
        page.controls || ::Array(StandardsControl?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_standards_controls_each_item, DescribeStandardsControlsRequest, ::Iterator(StandardsControl))

    def get_enabled_standards_pages(input : GetEnabledStandardsRequest) : ::Iterator(GetEnabledStandardsResponse)
      Paginators::GetEnabledStandards.new(self, input)
    end

    define_kwargs_overload(:get_enabled_standards_pages, GetEnabledStandardsRequest, ::Iterator(GetEnabledStandardsResponse))

    def get_enabled_standards_each_item(input : GetEnabledStandardsRequest) : ::Iterator(StandardsSubscription)
      get_enabled_standards_pages(input).flat_map do |page|
        page.standards_subscriptions || ::Array(StandardsSubscription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_enabled_standards_each_item, GetEnabledStandardsRequest, ::Iterator(StandardsSubscription))

    def get_finding_history_pages(input : GetFindingHistoryRequest) : ::Iterator(GetFindingHistoryResponse)
      Paginators::GetFindingHistory.new(self, input)
    end

    define_kwargs_overload(:get_finding_history_pages, GetFindingHistoryRequest, ::Iterator(GetFindingHistoryResponse))

    def get_finding_history_each_item(input : GetFindingHistoryRequest) : ::Iterator(FindingHistoryRecord)
      get_finding_history_pages(input).flat_map do |page|
        page.records || ::Array(FindingHistoryRecord?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_finding_history_each_item, GetFindingHistoryRequest, ::Iterator(FindingHistoryRecord))

    def get_findings_pages(input : GetFindingsRequest) : ::Iterator(GetFindingsResponse)
      Paginators::GetFindings.new(self, input)
    end

    define_kwargs_overload(:get_findings_pages, GetFindingsRequest, ::Iterator(GetFindingsResponse))

    def get_findings_each_item(input : GetFindingsRequest) : ::Iterator(AwsSecurityFinding)
      get_findings_pages(input).flat_map do |page|
        page.findings || ::Array(AwsSecurityFinding?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_findings_each_item, GetFindingsRequest, ::Iterator(AwsSecurityFinding))

    def get_findings_trends_v2_pages(input : GetFindingsTrendsV2Request) : ::Iterator(GetFindingsTrendsV2Response)
      Paginators::GetFindingsTrendsV2.new(self, input)
    end

    define_kwargs_overload(:get_findings_trends_v2_pages, GetFindingsTrendsV2Request, ::Iterator(GetFindingsTrendsV2Response))

    def get_findings_trends_v2_each_item(input : GetFindingsTrendsV2Request) : ::Iterator(TrendsMetricsResult)
      get_findings_trends_v2_pages(input).flat_map do |page|
        page.trends_metrics || ::Array(TrendsMetricsResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_findings_trends_v2_each_item, GetFindingsTrendsV2Request, ::Iterator(TrendsMetricsResult))

    def get_findings_v2_pages(input : GetFindingsV2Request) : ::Iterator(GetFindingsV2Response)
      Paginators::GetFindingsV2.new(self, input)
    end

    define_kwargs_overload(:get_findings_v2_pages, GetFindingsV2Request, ::Iterator(GetFindingsV2Response))

    def get_findings_v2_each_item(input : GetFindingsV2Request) : ::Iterator(::AWS::Document)
      get_findings_v2_pages(input).flat_map do |page|
        page.findings || ::Array(::AWS::Document?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_findings_v2_each_item, GetFindingsV2Request, ::Iterator(::AWS::Document))

    def get_insights_pages(input : GetInsightsRequest) : ::Iterator(GetInsightsResponse)
      Paginators::GetInsights.new(self, input)
    end

    define_kwargs_overload(:get_insights_pages, GetInsightsRequest, ::Iterator(GetInsightsResponse))

    def get_insights_each_item(input : GetInsightsRequest) : ::Iterator(Insight)
      get_insights_pages(input).flat_map do |page|
        page.insights || ::Array(Insight?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_insights_each_item, GetInsightsRequest, ::Iterator(Insight))

    def get_recommended_policy_v2_pages(input : GetRecommendedPolicyV2Request) : ::Iterator(GetRecommendedPolicyV2Response)
      Paginators::GetRecommendedPolicyV2.new(self, input)
    end

    define_kwargs_overload(:get_recommended_policy_v2_pages, GetRecommendedPolicyV2Request, ::Iterator(GetRecommendedPolicyV2Response))

    def get_recommended_policy_v2_each_item(input : GetRecommendedPolicyV2Request) : ::Iterator(RecommendationStep::Type)
      get_recommended_policy_v2_pages(input).flat_map do |page|
        page.recommendation_steps || ::Array(RecommendationStep::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_recommended_policy_v2_each_item, GetRecommendedPolicyV2Request, ::Iterator(RecommendationStep::Type))

    def get_remediations_v2_pages(input : GetRemediationsV2Request) : ::Iterator(GetRemediationsV2Response)
      Paginators::GetRemediationsV2.new(self, input)
    end

    define_kwargs_overload(:get_remediations_v2_pages, GetRemediationsV2Request, ::Iterator(GetRemediationsV2Response))

    def get_remediations_v2_each_item(input : GetRemediationsV2Request) : ::Iterator(RemediationV2Item)
      get_remediations_v2_pages(input).flat_map do |page|
        page.items || ::Array(RemediationV2Item?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_remediations_v2_each_item, GetRemediationsV2Request, ::Iterator(RemediationV2Item))

    def get_resources_trends_v2_pages(input : GetResourcesTrendsV2Request) : ::Iterator(GetResourcesTrendsV2Response)
      Paginators::GetResourcesTrendsV2.new(self, input)
    end

    define_kwargs_overload(:get_resources_trends_v2_pages, GetResourcesTrendsV2Request, ::Iterator(GetResourcesTrendsV2Response))

    def get_resources_trends_v2_each_item(input : GetResourcesTrendsV2Request) : ::Iterator(ResourcesTrendsMetricsResult)
      get_resources_trends_v2_pages(input).flat_map do |page|
        page.trends_metrics || ::Array(ResourcesTrendsMetricsResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_resources_trends_v2_each_item, GetResourcesTrendsV2Request, ::Iterator(ResourcesTrendsMetricsResult))

    def get_resources_v2_pages(input : GetResourcesV2Request) : ::Iterator(GetResourcesV2Response)
      Paginators::GetResourcesV2.new(self, input)
    end

    define_kwargs_overload(:get_resources_v2_pages, GetResourcesV2Request, ::Iterator(GetResourcesV2Response))

    def get_resources_v2_each_item(input : GetResourcesV2Request) : ::Iterator(ResourceResult)
      get_resources_v2_pages(input).flat_map do |page|
        page.resources || ::Array(ResourceResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_resources_v2_each_item, GetResourcesV2Request, ::Iterator(ResourceResult))

    def get_software_resources_v2_pages(input : GetSoftwareResourcesV2Request) : ::Iterator(GetSoftwareResourcesV2Response)
      Paginators::GetSoftwareResourcesV2.new(self, input)
    end

    define_kwargs_overload(:get_software_resources_v2_pages, GetSoftwareResourcesV2Request, ::Iterator(GetSoftwareResourcesV2Response))

    def get_software_resources_v2_each_item(input : GetSoftwareResourcesV2Request) : ::Iterator(SoftwareResourceResult)
      get_software_resources_v2_pages(input).flat_map do |page|
        page.software_resources || ::Array(SoftwareResourceResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_software_resources_v2_each_item, GetSoftwareResourcesV2Request, ::Iterator(SoftwareResourceResult))

    def get_software_v2_pages(input : GetSoftwareV2Request) : ::Iterator(GetSoftwareV2Response)
      Paginators::GetSoftwareV2.new(self, input)
    end

    define_kwargs_overload(:get_software_v2_pages, GetSoftwareV2Request, ::Iterator(GetSoftwareV2Response))

    def get_software_v2_each_item(input : GetSoftwareV2Request) : ::Iterator(SoftwareResult)
      get_software_v2_pages(input).flat_map do |page|
        page.software || ::Array(SoftwareResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_software_v2_each_item, GetSoftwareV2Request, ::Iterator(SoftwareResult))

    def list_aggregators_v2_pages(input : ListAggregatorsV2Request) : ::Iterator(ListAggregatorsV2Response)
      Paginators::ListAggregatorsV2.new(self, input)
    end

    define_kwargs_overload(:list_aggregators_v2_pages, ListAggregatorsV2Request, ::Iterator(ListAggregatorsV2Response))

    def list_aggregators_v2_each_item(input : ListAggregatorsV2Request) : ::Iterator(AggregatorV2)
      list_aggregators_v2_pages(input).flat_map do |page|
        page.aggregators_v2 || ::Array(AggregatorV2?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_aggregators_v2_each_item, ListAggregatorsV2Request, ::Iterator(AggregatorV2))

    def list_configuration_policies_pages(input : ListConfigurationPoliciesRequest) : ::Iterator(ListConfigurationPoliciesResponse)
      Paginators::ListConfigurationPolicies.new(self, input)
    end

    define_kwargs_overload(:list_configuration_policies_pages, ListConfigurationPoliciesRequest, ::Iterator(ListConfigurationPoliciesResponse))

    def list_configuration_policies_each_item(input : ListConfigurationPoliciesRequest) : ::Iterator(ConfigurationPolicySummary)
      list_configuration_policies_pages(input).flat_map do |page|
        page.configuration_policy_summaries || ::Array(ConfigurationPolicySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configuration_policies_each_item, ListConfigurationPoliciesRequest, ::Iterator(ConfigurationPolicySummary))

    def list_configuration_policy_associations_pages(input : ListConfigurationPolicyAssociationsRequest) : ::Iterator(ListConfigurationPolicyAssociationsResponse)
      Paginators::ListConfigurationPolicyAssociations.new(self, input)
    end

    define_kwargs_overload(:list_configuration_policy_associations_pages, ListConfigurationPolicyAssociationsRequest, ::Iterator(ListConfigurationPolicyAssociationsResponse))

    def list_configuration_policy_associations_each_item(input : ListConfigurationPolicyAssociationsRequest) : ::Iterator(ConfigurationPolicyAssociationSummary)
      list_configuration_policy_associations_pages(input).flat_map do |page|
        page.configuration_policy_association_summaries || ::Array(ConfigurationPolicyAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configuration_policy_associations_each_item, ListConfigurationPolicyAssociationsRequest, ::Iterator(ConfigurationPolicyAssociationSummary))

    def list_enabled_products_for_import_pages(input : ListEnabledProductsForImportRequest) : ::Iterator(ListEnabledProductsForImportResponse)
      Paginators::ListEnabledProductsForImport.new(self, input)
    end

    define_kwargs_overload(:list_enabled_products_for_import_pages, ListEnabledProductsForImportRequest, ::Iterator(ListEnabledProductsForImportResponse))

    def list_enabled_products_for_import_each_item(input : ListEnabledProductsForImportRequest) : ::Iterator(::String)
      list_enabled_products_for_import_pages(input).flat_map do |page|
        page.product_subscriptions || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_enabled_products_for_import_each_item, ListEnabledProductsForImportRequest, ::Iterator(::String))

    def list_export_jobs_v2_pages(input : ListExportJobsV2Request) : ::Iterator(ListExportJobsV2Response)
      Paginators::ListExportJobsV2.new(self, input)
    end

    define_kwargs_overload(:list_export_jobs_v2_pages, ListExportJobsV2Request, ::Iterator(ListExportJobsV2Response))

    def list_export_jobs_v2_each_item(input : ListExportJobsV2Request) : ::Iterator(ExportSummary)
      list_export_jobs_v2_pages(input).flat_map do |page|
        page.items || ::Array(ExportSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_export_jobs_v2_each_item, ListExportJobsV2Request, ::Iterator(ExportSummary))

    def list_exposures_by_remediation_v2_pages(input : ListExposuresByRemediationV2Request) : ::Iterator(ListExposuresByRemediationV2Response)
      Paginators::ListExposuresByRemediationV2.new(self, input)
    end

    define_kwargs_overload(:list_exposures_by_remediation_v2_pages, ListExposuresByRemediationV2Request, ::Iterator(ListExposuresByRemediationV2Response))

    def list_exposures_by_remediation_v2_each_item(input : ListExposuresByRemediationV2Request) : ::Iterator(ExposureFinding)
      list_exposures_by_remediation_v2_pages(input).flat_map do |page|
        page.items || ::Array(ExposureFinding?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_exposures_by_remediation_v2_each_item, ListExposuresByRemediationV2Request, ::Iterator(ExposureFinding))

    def list_finding_aggregators_pages(input : ListFindingAggregatorsRequest) : ::Iterator(ListFindingAggregatorsResponse)
      Paginators::ListFindingAggregators.new(self, input)
    end

    define_kwargs_overload(:list_finding_aggregators_pages, ListFindingAggregatorsRequest, ::Iterator(ListFindingAggregatorsResponse))

    def list_finding_aggregators_each_item(input : ListFindingAggregatorsRequest) : ::Iterator(FindingAggregator)
      list_finding_aggregators_pages(input).flat_map do |page|
        page.finding_aggregators || ::Array(FindingAggregator?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_finding_aggregators_each_item, ListFindingAggregatorsRequest, ::Iterator(FindingAggregator))

    def list_free_trial_statuses_v2_pages(input : ListFreeTrialStatusesV2Request) : ::Iterator(ListFreeTrialStatusesV2Response)
      Paginators::ListFreeTrialStatusesV2.new(self, input)
    end

    define_kwargs_overload(:list_free_trial_statuses_v2_pages, ListFreeTrialStatusesV2Request, ::Iterator(ListFreeTrialStatusesV2Response))

    def list_free_trial_statuses_v2_each_item(input : ListFreeTrialStatusesV2Request) : ::Iterator(AccountFreeTrialStatus)
      list_free_trial_statuses_v2_pages(input).flat_map do |page|
        page.account_free_trial_statuses || ::Array(AccountFreeTrialStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_free_trial_statuses_v2_each_item, ListFreeTrialStatusesV2Request, ::Iterator(AccountFreeTrialStatus))

    def list_invitations_pages(input : ListInvitationsRequest) : ::Iterator(ListInvitationsResponse)
      Paginators::ListInvitations.new(self, input)
    end

    define_kwargs_overload(:list_invitations_pages, ListInvitationsRequest, ::Iterator(ListInvitationsResponse))

    def list_invitations_each_item(input : ListInvitationsRequest) : ::Iterator(Invitation)
      list_invitations_pages(input).flat_map do |page|
        page.invitations || ::Array(Invitation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_invitations_each_item, ListInvitationsRequest, ::Iterator(Invitation))

    def list_members_pages(input : ListMembersRequest) : ::Iterator(ListMembersResponse)
      Paginators::ListMembers.new(self, input)
    end

    define_kwargs_overload(:list_members_pages, ListMembersRequest, ::Iterator(ListMembersResponse))

    def list_members_each_item(input : ListMembersRequest) : ::Iterator(Member)
      list_members_pages(input).flat_map do |page|
        page.members || ::Array(Member?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_members_each_item, ListMembersRequest, ::Iterator(Member))

    def list_organization_admin_accounts_pages(input : ListOrganizationAdminAccountsRequest) : ::Iterator(ListOrganizationAdminAccountsResponse)
      Paginators::ListOrganizationAdminAccounts.new(self, input)
    end

    define_kwargs_overload(:list_organization_admin_accounts_pages, ListOrganizationAdminAccountsRequest, ::Iterator(ListOrganizationAdminAccountsResponse))

    def list_organization_admin_accounts_each_item(input : ListOrganizationAdminAccountsRequest) : ::Iterator(AdminAccount)
      list_organization_admin_accounts_pages(input).flat_map do |page|
        page.admin_accounts || ::Array(AdminAccount?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_organization_admin_accounts_each_item, ListOrganizationAdminAccountsRequest, ::Iterator(AdminAccount))

    def list_provider_deployments_pages(input : ListProviderDeploymentsRequest) : ::Iterator(ListProviderDeploymentsResponse)
      Paginators::ListProviderDeployments.new(self, input)
    end

    define_kwargs_overload(:list_provider_deployments_pages, ListProviderDeploymentsRequest, ::Iterator(ListProviderDeploymentsResponse))

    def list_provider_deployments_each_item(input : ListProviderDeploymentsRequest) : ::Iterator(ProviderDeploymentSummary)
      list_provider_deployments_pages(input).flat_map do |page|
        page.provider_deployments || ::Array(ProviderDeploymentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_provider_deployments_each_item, ListProviderDeploymentsRequest, ::Iterator(ProviderDeploymentSummary))

    def list_provider_tenants_pages(input : ListProviderTenantsRequest) : ::Iterator(ListProviderTenantsResponse)
      Paginators::ListProviderTenants.new(self, input)
    end

    define_kwargs_overload(:list_provider_tenants_pages, ListProviderTenantsRequest, ::Iterator(ListProviderTenantsResponse))

    def list_provider_tenants_each_item(input : ListProviderTenantsRequest) : ::Iterator(ProviderTenantSummary)
      list_provider_tenants_pages(input).flat_map do |page|
        page.provider_tenants || ::Array(ProviderTenantSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_provider_tenants_each_item, ListProviderTenantsRequest, ::Iterator(ProviderTenantSummary))

    def list_security_control_definitions_pages(input : ListSecurityControlDefinitionsRequest) : ::Iterator(ListSecurityControlDefinitionsResponse)
      Paginators::ListSecurityControlDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_security_control_definitions_pages, ListSecurityControlDefinitionsRequest, ::Iterator(ListSecurityControlDefinitionsResponse))

    def list_security_control_definitions_each_item(input : ListSecurityControlDefinitionsRequest) : ::Iterator(SecurityControlDefinition)
      list_security_control_definitions_pages(input).flat_map do |page|
        page.security_control_definitions || ::Array(SecurityControlDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_security_control_definitions_each_item, ListSecurityControlDefinitionsRequest, ::Iterator(SecurityControlDefinition))

    def list_standards_control_associations_pages(input : ListStandardsControlAssociationsRequest) : ::Iterator(ListStandardsControlAssociationsResponse)
      Paginators::ListStandardsControlAssociations.new(self, input)
    end

    define_kwargs_overload(:list_standards_control_associations_pages, ListStandardsControlAssociationsRequest, ::Iterator(ListStandardsControlAssociationsResponse))

    def list_standards_control_associations_each_item(input : ListStandardsControlAssociationsRequest) : ::Iterator(StandardsControlAssociationSummary)
      list_standards_control_associations_pages(input).flat_map do |page|
        page.standards_control_association_summaries || ::Array(StandardsControlAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_standards_control_associations_each_item, ListStandardsControlAssociationsRequest, ::Iterator(StandardsControlAssociationSummary))
    OPERATIONS = {
      {name: :accept_administrator_invitation, input: AcceptAdministratorInvitationRequest, output: AcceptAdministratorInvitationResponse, kind: :request},
      {name: :accept_invitation, input: AcceptInvitationRequest, output: AcceptInvitationResponse, kind: :request},
      {name: :batch_delete_automation_rules, input: BatchDeleteAutomationRulesRequest, output: BatchDeleteAutomationRulesResponse, kind: :request},
      {name: :batch_disable_standards, input: BatchDisableStandardsRequest, output: BatchDisableStandardsResponse, kind: :request},
      {name: :batch_enable_standards, input: BatchEnableStandardsRequest, output: BatchEnableStandardsResponse, kind: :request},
      {name: :batch_get_automation_rules, input: BatchGetAutomationRulesRequest, output: BatchGetAutomationRulesResponse, kind: :request},
      {name: :batch_get_configuration_policy_associations, input: BatchGetConfigurationPolicyAssociationsRequest, output: BatchGetConfigurationPolicyAssociationsResponse, kind: :request},
      {name: :batch_get_security_controls, input: BatchGetSecurityControlsRequest, output: BatchGetSecurityControlsResponse, kind: :request},
      {name: :batch_get_standards_control_associations, input: BatchGetStandardsControlAssociationsRequest, output: BatchGetStandardsControlAssociationsResponse, kind: :request},
      {name: :batch_import_findings, input: BatchImportFindingsRequest, output: BatchImportFindingsResponse, kind: :request},
      {name: :batch_update_automation_rules, input: BatchUpdateAutomationRulesRequest, output: BatchUpdateAutomationRulesResponse, kind: :request},
      {name: :batch_update_findings, input: BatchUpdateFindingsRequest, output: BatchUpdateFindingsResponse, kind: :request},
      {name: :batch_update_findings_v2, input: BatchUpdateFindingsV2Request, output: BatchUpdateFindingsV2Response, kind: :request},
      {name: :batch_update_standards_control_associations, input: BatchUpdateStandardsControlAssociationsRequest, output: BatchUpdateStandardsControlAssociationsResponse, kind: :request},
      {name: :cancel_export_job_v2, input: CancelExportJobV2Request, output: CancelExportJobV2Response, kind: :request},
      {name: :create_action_target, input: CreateActionTargetRequest, output: CreateActionTargetResponse, kind: :request},
      {name: :create_aggregator_v2, input: CreateAggregatorV2Request, output: CreateAggregatorV2Response, kind: :request},
      {name: :create_automation_rule, input: CreateAutomationRuleRequest, output: CreateAutomationRuleResponse, kind: :request},
      {name: :create_automation_rule_v2, input: CreateAutomationRuleV2Request, output: CreateAutomationRuleV2Response, kind: :request},
      {name: :create_configuration_policy, input: CreateConfigurationPolicyRequest, output: CreateConfigurationPolicyResponse, kind: :request},
      {name: :create_connector, input: CreateConnectorRequest, output: CreateConnectorResponse, kind: :request},
      {name: :create_connector_v2, input: CreateConnectorV2Request, output: CreateConnectorV2Response, kind: :request},
      {name: :create_finding_aggregator, input: CreateFindingAggregatorRequest, output: CreateFindingAggregatorResponse, kind: :request},
      {name: :create_insight, input: CreateInsightRequest, output: CreateInsightResponse, kind: :request},
      {name: :create_members, input: CreateMembersRequest, output: CreateMembersResponse, kind: :request},
      {name: :create_provider_deployment, input: CreateProviderDeploymentRequest, output: CreateProviderDeploymentResponse, kind: :request},
      {name: :create_provider_tenant, input: CreateProviderTenantRequest, output: CreateProviderTenantResponse, kind: :request},
      {name: :create_ticket_v2, input: CreateTicketV2Request, output: CreateTicketV2Response, kind: :request},
      {name: :decline_invitations, input: DeclineInvitationsRequest, output: DeclineInvitationsResponse, kind: :request},
      {name: :delete_action_target, input: DeleteActionTargetRequest, output: DeleteActionTargetResponse, kind: :request},
      {name: :delete_aggregator_v2, input: DeleteAggregatorV2Request, output: DeleteAggregatorV2Response, kind: :request},
      {name: :delete_automation_rule_v2, input: DeleteAutomationRuleV2Request, output: DeleteAutomationRuleV2Response, kind: :request},
      {name: :delete_configuration_policy, input: DeleteConfigurationPolicyRequest, output: DeleteConfigurationPolicyResponse, kind: :request},
      {name: :delete_connector, input: DeleteConnectorRequest, output: DeleteConnectorResponse, kind: :request},
      {name: :delete_connector_v2, input: DeleteConnectorV2Request, output: DeleteConnectorV2Response, kind: :request},
      {name: :delete_finding_aggregator, input: DeleteFindingAggregatorRequest, output: DeleteFindingAggregatorResponse, kind: :request},
      {name: :delete_insight, input: DeleteInsightRequest, output: DeleteInsightResponse, kind: :request},
      {name: :delete_invitations, input: DeleteInvitationsRequest, output: DeleteInvitationsResponse, kind: :request},
      {name: :delete_members, input: DeleteMembersRequest, output: DeleteMembersResponse, kind: :request},
      {name: :delete_provider_deployment, input: DeleteProviderDeploymentRequest, output: DeleteProviderDeploymentResponse, kind: :request},
      {name: :delete_provider_tenant, input: DeleteProviderTenantRequest, output: DeleteProviderTenantResponse, kind: :request},
      {name: :describe_action_targets, input: DescribeActionTargetsRequest, output: DescribeActionTargetsResponse, kind: :request},
      {name: :describe_hub, input: DescribeHubRequest, output: DescribeHubResponse, kind: :request},
      {name: :describe_organization_configuration, input: DescribeOrganizationConfigurationRequest, output: DescribeOrganizationConfigurationResponse, kind: :request},
      {name: :describe_products, input: DescribeProductsRequest, output: DescribeProductsResponse, kind: :request},
      {name: :describe_products_v2, input: DescribeProductsV2Request, output: DescribeProductsV2Response, kind: :request},
      {name: :describe_security_hub_v2, input: DescribeSecurityHubV2Request, output: DescribeSecurityHubV2Response, kind: :request},
      {name: :describe_standards, input: DescribeStandardsRequest, output: DescribeStandardsResponse, kind: :request},
      {name: :describe_standards_controls, input: DescribeStandardsControlsRequest, output: DescribeStandardsControlsResponse, kind: :request},
      {name: :disable_import_findings_for_product, input: DisableImportFindingsForProductRequest, output: DisableImportFindingsForProductResponse, kind: :request},
      {name: :disable_organization_admin_account, input: DisableOrganizationAdminAccountRequest, output: DisableOrganizationAdminAccountResponse, kind: :request},
      {name: :disable_security_hub, input: DisableSecurityHubRequest, output: DisableSecurityHubResponse, kind: :request},
      {name: :disable_security_hub_feature_v2, input: DisableSecurityHubFeatureV2Request, output: DisableSecurityHubFeatureV2Response, kind: :request},
      {name: :disable_security_hub_v2, input: DisableSecurityHubV2Request, output: DisableSecurityHubV2Response, kind: :request},
      {name: :disassociate_from_administrator_account, input: DisassociateFromAdministratorAccountRequest, output: DisassociateFromAdministratorAccountResponse, kind: :request},
      {name: :disassociate_from_master_account, input: DisassociateFromMasterAccountRequest, output: DisassociateFromMasterAccountResponse, kind: :request},
      {name: :disassociate_members, input: DisassociateMembersRequest, output: DisassociateMembersResponse, kind: :request},
      {name: :enable_import_findings_for_product, input: EnableImportFindingsForProductRequest, output: EnableImportFindingsForProductResponse, kind: :request},
      {name: :enable_organization_admin_account, input: EnableOrganizationAdminAccountRequest, output: EnableOrganizationAdminAccountResponse, kind: :request},
      {name: :enable_security_hub, input: EnableSecurityHubRequest, output: EnableSecurityHubResponse, kind: :request},
      {name: :enable_security_hub_feature_v2, input: EnableSecurityHubFeatureV2Request, output: EnableSecurityHubFeatureV2Response, kind: :request},
      {name: :enable_security_hub_v2, input: EnableSecurityHubV2Request, output: EnableSecurityHubV2Response, kind: :request},
      {name: :generate_recommended_policy_v2, input: GenerateRecommendedPolicyV2Request, output: GenerateRecommendedPolicyV2Response, kind: :request},
      {name: :get_administrator_account, input: GetAdministratorAccountRequest, output: GetAdministratorAccountResponse, kind: :request},
      {name: :get_aggregator_v2, input: GetAggregatorV2Request, output: GetAggregatorV2Response, kind: :request},
      {name: :get_automation_rule_v2, input: GetAutomationRuleV2Request, output: GetAutomationRuleV2Response, kind: :request},
      {name: :get_configuration_policy, input: GetConfigurationPolicyRequest, output: GetConfigurationPolicyResponse, kind: :request},
      {name: :get_configuration_policy_association, input: GetConfigurationPolicyAssociationRequest, output: GetConfigurationPolicyAssociationResponse, kind: :request},
      {name: :get_connector, input: GetConnectorRequest, output: GetConnectorResponse, kind: :request},
      {name: :get_connector_v2, input: GetConnectorV2Request, output: GetConnectorV2Response, kind: :request},
      {name: :get_enabled_standards, input: GetEnabledStandardsRequest, output: GetEnabledStandardsResponse, kind: :request},
      {name: :get_export_job_v2, input: GetExportJobV2Request, output: GetExportJobV2Response, kind: :request},
      {name: :get_finding_aggregator, input: GetFindingAggregatorRequest, output: GetFindingAggregatorResponse, kind: :request},
      {name: :get_finding_history, input: GetFindingHistoryRequest, output: GetFindingHistoryResponse, kind: :request},
      {name: :get_findings, input: GetFindingsRequest, output: GetFindingsResponse, kind: :request},
      {name: :get_finding_statistics_v2, input: GetFindingStatisticsV2Request, output: GetFindingStatisticsV2Response, kind: :request},
      {name: :get_findings_trends_v2, input: GetFindingsTrendsV2Request, output: GetFindingsTrendsV2Response, kind: :request},
      {name: :get_findings_v2, input: GetFindingsV2Request, output: GetFindingsV2Response, kind: :request},
      {name: :get_insight_results, input: GetInsightResultsRequest, output: GetInsightResultsResponse, kind: :request},
      {name: :get_insights, input: GetInsightsRequest, output: GetInsightsResponse, kind: :request},
      {name: :get_invitations_count, input: GetInvitationsCountRequest, output: GetInvitationsCountResponse, kind: :request},
      {name: :get_master_account, input: GetMasterAccountRequest, output: GetMasterAccountResponse, kind: :request},
      {name: :get_members, input: GetMembersRequest, output: GetMembersResponse, kind: :request},
      {name: :get_provider_deployment, input: GetProviderDeploymentRequest, output: GetProviderDeploymentResponse, kind: :request},
      {name: :get_provider_tenant, input: GetProviderTenantRequest, output: GetProviderTenantResponse, kind: :request},
      {name: :get_recommended_policy_v2, input: GetRecommendedPolicyV2Request, output: GetRecommendedPolicyV2Response, kind: :request},
      {name: :get_remediations_v2, input: GetRemediationsV2Request, output: GetRemediationsV2Response, kind: :request},
      {name: :get_resources_statistics_v2, input: GetResourcesStatisticsV2Request, output: GetResourcesStatisticsV2Response, kind: :request},
      {name: :get_resources_trends_v2, input: GetResourcesTrendsV2Request, output: GetResourcesTrendsV2Response, kind: :request},
      {name: :get_resources_v2, input: GetResourcesV2Request, output: GetResourcesV2Response, kind: :request},
      {name: :get_security_control_definition, input: GetSecurityControlDefinitionRequest, output: GetSecurityControlDefinitionResponse, kind: :request},
      {name: :get_software_resources_v2, input: GetSoftwareResourcesV2Request, output: GetSoftwareResourcesV2Response, kind: :request},
      {name: :get_software_statistics_v2, input: GetSoftwareStatisticsV2Request, output: GetSoftwareStatisticsV2Response, kind: :request},
      {name: :get_software_v2, input: GetSoftwareV2Request, output: GetSoftwareV2Response, kind: :request},
      {name: :invite_members, input: InviteMembersRequest, output: InviteMembersResponse, kind: :request},
      {name: :list_aggregators_v2, input: ListAggregatorsV2Request, output: ListAggregatorsV2Response, kind: :request},
      {name: :list_automation_rules, input: ListAutomationRulesRequest, output: ListAutomationRulesResponse, kind: :request},
      {name: :list_automation_rules_v2, input: ListAutomationRulesV2Request, output: ListAutomationRulesV2Response, kind: :request},
      {name: :list_configuration_policies, input: ListConfigurationPoliciesRequest, output: ListConfigurationPoliciesResponse, kind: :request},
      {name: :list_configuration_policy_associations, input: ListConfigurationPolicyAssociationsRequest, output: ListConfigurationPolicyAssociationsResponse, kind: :request},
      {name: :list_connectors, input: ListConnectorsRequest, output: ListConnectorsResponse, kind: :request},
      {name: :list_connectors_v2, input: ListConnectorsV2Request, output: ListConnectorsV2Response, kind: :request},
      {name: :list_enabled_products_for_import, input: ListEnabledProductsForImportRequest, output: ListEnabledProductsForImportResponse, kind: :request},
      {name: :list_export_jobs_v2, input: ListExportJobsV2Request, output: ListExportJobsV2Response, kind: :request},
      {name: :list_exposures_by_remediation_v2, input: ListExposuresByRemediationV2Request, output: ListExposuresByRemediationV2Response, kind: :request},
      {name: :list_finding_aggregators, input: ListFindingAggregatorsRequest, output: ListFindingAggregatorsResponse, kind: :request},
      {name: :list_free_trial_statuses_v2, input: ListFreeTrialStatusesV2Request, output: ListFreeTrialStatusesV2Response, kind: :request},
      {name: :list_invitations, input: ListInvitationsRequest, output: ListInvitationsResponse, kind: :request},
      {name: :list_members, input: ListMembersRequest, output: ListMembersResponse, kind: :request},
      {name: :list_organization_admin_accounts, input: ListOrganizationAdminAccountsRequest, output: ListOrganizationAdminAccountsResponse, kind: :request},
      {name: :list_provider_deployments, input: ListProviderDeploymentsRequest, output: ListProviderDeploymentsResponse, kind: :request},
      {name: :list_provider_tenants, input: ListProviderTenantsRequest, output: ListProviderTenantsResponse, kind: :request},
      {name: :list_security_control_definitions, input: ListSecurityControlDefinitionsRequest, output: ListSecurityControlDefinitionsResponse, kind: :request},
      {name: :list_standards_control_associations, input: ListStandardsControlAssociationsRequest, output: ListStandardsControlAssociationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_provider_parameters, input: PutProviderParametersRequest, output: PutProviderParametersResponse, kind: :request},
      {name: :register_connector_v2, input: RegisterConnectorV2Request, output: RegisterConnectorV2Response, kind: :request},
      {name: :start_configuration_policy_association, input: StartConfigurationPolicyAssociationRequest, output: StartConfigurationPolicyAssociationResponse, kind: :request},
      {name: :start_configuration_policy_disassociation, input: StartConfigurationPolicyDisassociationRequest, output: StartConfigurationPolicyDisassociationResponse, kind: :request},
      {name: :start_export_job_v2, input: StartExportJobV2Request, output: StartExportJobV2Response, kind: :request},
      {name: :start_provider_deployment, input: StartProviderDeploymentRequest, output: StartProviderDeploymentResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_action_target, input: UpdateActionTargetRequest, output: UpdateActionTargetResponse, kind: :request},
      {name: :update_aggregator_v2, input: UpdateAggregatorV2Request, output: UpdateAggregatorV2Response, kind: :request},
      {name: :update_automation_rule_v2, input: UpdateAutomationRuleV2Request, output: UpdateAutomationRuleV2Response, kind: :request},
      {name: :update_configuration_policy, input: UpdateConfigurationPolicyRequest, output: UpdateConfigurationPolicyResponse, kind: :request},
      {name: :update_connector, input: UpdateConnectorRequest, output: UpdateConnectorResponse, kind: :request},
      {name: :update_connector_v2, input: UpdateConnectorV2Request, output: UpdateConnectorV2Response, kind: :request},
      {name: :update_finding_aggregator, input: UpdateFindingAggregatorRequest, output: UpdateFindingAggregatorResponse, kind: :request},
      {name: :update_findings, input: UpdateFindingsRequest, output: UpdateFindingsResponse, kind: :request},
      {name: :update_insight, input: UpdateInsightRequest, output: UpdateInsightResponse, kind: :request},
      {name: :update_organization_configuration, input: UpdateOrganizationConfigurationRequest, output: UpdateOrganizationConfigurationResponse, kind: :request},
      {name: :update_provider_deployment, input: UpdateProviderDeploymentRequest, output: UpdateProviderDeploymentResponse, kind: :request},
      {name: :update_provider_tenant, input: UpdateProviderTenantRequest, output: UpdateProviderTenantResponse, kind: :request},
      {name: :update_security_control, input: UpdateSecurityControlRequest, output: UpdateSecurityControlResponse, kind: :request},
      {name: :update_security_hub_configuration, input: UpdateSecurityHubConfigurationRequest, output: UpdateSecurityHubConfigurationResponse, kind: :request},
      {name: :update_security_hub_v2, input: UpdateSecurityHubV2Request, output: UpdateSecurityHubV2Response, kind: :request},
      {name: :update_standards_control, input: UpdateStandardsControlRequest, output: UpdateStandardsControlResponse, kind: :request},
    }
  end
end
