require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ConfigService
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("StarlingDoveService", "config", "1.1", config, sdk_id: "Config Service")
    end

    # Adds all resource types specified in the `ResourceTypes` list to the
    # [RecordingGroup](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html)
    # of specified configuration recorder and includes those resource types
    # when recording.
    #
    # For this operation, the specified configuration recorder must use a
    # [RecordingStrategy](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingStrategy.html)
    # that is either `INCLUSION_BY_RESOURCE_TYPES` or
    # `EXCLUSION_BY_RESOURCE_TYPES`.
    json_operation associate_resource_types, "AssociateResourceTypes", ::AWS::ConfigService::AssociateResourceTypesRequest, ::AWS::ConfigService::AssociateResourceTypesResponse,
      errors: [ConflictException, NoSuchConfigurationRecorderException, ValidationException]

    # Returns the current configuration items for resources that are present
    # in your Config aggregator. The operation also returns a list of
    # resources that are not processed in the current request. 			If there
    # are no unprocessed resources, the operation returns an empty
    # `unprocessedResourceIdentifiers` list.
    #
    # **Note:**
    #
    # - The API does not return results for deleted resources.
    # - The API does not return tags and relationships.
    json_operation batch_get_aggregate_resource_config, "BatchGetAggregateResourceConfig", ::AWS::ConfigService::BatchGetAggregateResourceConfigRequest, ::AWS::ConfigService::BatchGetAggregateResourceConfigResponse,
      errors: [NoSuchConfigurationAggregatorException, ValidationException]

    # Returns the `BaseConfigurationItem` for one or more requested
    # resources. 			The operation also returns a list of resources that are
    # 			not processed in the current request. If there are no unprocessed
    # 			resources, the operation returns an empty unprocessedResourceKeys
    # 			list.
    #
    # **Note:**
    #
    # - The API does not return results for deleted resources.
    # - The API does not return any tags for the requested resources. This
    #   information is filtered out of the supplementaryConfiguration
    #   section of the API response.
    json_operation batch_get_resource_config, "BatchGetResourceConfig", ::AWS::ConfigService::BatchGetResourceConfigRequest, ::AWS::ConfigService::BatchGetResourceConfigResponse,
      errors: [NoAvailableConfigurationRecorderException, ValidationException]

    # Deletes the authorization granted to the specified 			configuration
    # aggregator account in a specified region.
    json_operation delete_aggregation_authorization, "DeleteAggregationAuthorization", ::AWS::ConfigService::DeleteAggregationAuthorizationRequest, nil, return_type: Nil,
      errors: [InvalidParameterValueException]

    # Deletes the specified Config rule and all of its evaluation
    # 			results.
    #
    # Config sets the state of a rule to `DELETING` 			until the deletion is
    # complete. You cannot update a rule while it is 			in this state. If
    # you make a `PutConfigRule` or 				`DeleteConfigRule` request for the
    # rule, you will 			receive a `ResourceInUseException`.
    #
    # You can check the state of a rule by using the
    # 				`DescribeConfigRules` request.
    #
    # **Note:**
    #
    # **Recommendation: Consider excluding the
    # `AWS::Config::ResourceCompliance` resource type from recording before
    # deleting rules**
    #
    # Deleting rules creates configuration items (CIs) for
    # `AWS::Config::ResourceCompliance` 				that can affect your costs for
    # the configuration recorder. If you are deleting rules which evaluate a
    # large number of resource types, 				this can lead to a spike in the
    # number of CIs recorded.
    #
    # To avoid the associated costs, you can opt to disable recording
    # 				for the `AWS::Config::ResourceCompliance` resource type before
    # deleting rules, and re-enable recording after the rules have been
    # deleted.
    #
    # However, since deleting rules is an asynchronous process, it might
    # take an hour or more to complete. During the time 				when recording
    # is disabled for `AWS::Config::ResourceCompliance`, rule evaluations
    # will not be recorded in the associated resource’s history.
    json_operation delete_config_rule, "DeleteConfigRule", ::AWS::ConfigService::DeleteConfigRuleRequest, nil, return_type: Nil,
      errors: [NoSuchConfigRuleException, ResourceInUseException]

    # Deletes the specified configuration aggregator and the 			aggregated
    # data associated with the aggregator.
    json_operation delete_configuration_aggregator, "DeleteConfigurationAggregator", ::AWS::ConfigService::DeleteConfigurationAggregatorRequest, nil, return_type: Nil,
      errors: [NoSuchConfigurationAggregatorException]

    # Deletes the customer managed configuration recorder.
    #
    # This operation does not delete the configuration information that
    # 			was previously recorded. You will be able to access the previously
    # 			recorded information by using the
    # 			[GetResourceConfigHistory](https://docs.aws.amazon.com/config/latest/APIReference/API_GetResourceConfigHistory.html)
    # operation, but you will not 			be able to access this information in
    # the Config console until 			you have created a new customer managed
    # configuration recorder.
    json_operation delete_configuration_recorder, "DeleteConfigurationRecorder", ::AWS::ConfigService::DeleteConfigurationRecorderRequest, nil, return_type: Nil,
      errors: [NoSuchConfigurationRecorderException, UnmodifiableEntityException]

    # Deletes the specified conformance pack and all the Config rules,
    # remediation actions, and all evaluation results within that
    # 			conformance pack.
    #
    # Config sets the conformance pack to `DELETE_IN_PROGRESS` until the
    # deletion is complete. 			You cannot update a conformance pack while it
    # is in this state.
    #
    # **Note:**
    #
    # **Recommendation: Consider excluding the
    # `AWS::Config::ResourceCompliance` resource type from recording before
    # deleting rules**
    #
    # Deleting rules creates configuration items (CIs) for
    # `AWS::Config::ResourceCompliance` 				that can affect your costs for
    # the configuration recorder. If you are deleting rules which evaluate a
    # large number of resource types, 				this can lead to a spike in the
    # number of CIs recorded.
    #
    # To avoid the associated costs, you can opt to disable recording
    # 				for the `AWS::Config::ResourceCompliance` resource type before
    # deleting rules, and re-enable recording after the rules have been
    # deleted.
    #
    # However, since deleting rules is an asynchronous process, it might
    # take an hour or more to complete. During the time 				when recording
    # is disabled for `AWS::Config::ResourceCompliance`, rule evaluations
    # will not be recorded in the associated resource’s history.
    json_operation delete_conformance_pack, "DeleteConformancePack", ::AWS::ConfigService::DeleteConformancePackRequest, nil, return_type: Nil,
      errors: [NoSuchConformancePackException, ResourceInUseException]

    # Deletes the specified connector.
    json_operation delete_connector, "DeleteConnector", ::AWS::ConfigService::DeleteConnectorRequest, nil, return_type: Nil,
      errors: [ResourceNotFoundException, ValidationException]

    # Deletes the delivery channel.
    #
    # Before you can delete the delivery channel, you must stop the customer
    # managed configuration recorder. You can use the
    # StopConfigurationRecorder operation to stop the customer managed
    # configuration recorder.
    json_operation delete_delivery_channel, "DeleteDeliveryChannel", ::AWS::ConfigService::DeleteDeliveryChannelRequest, nil, return_type: Nil,
      errors: [LastDeliveryChannelDeleteFailedException, NoSuchDeliveryChannelException]

    # Deletes the evaluation results for the specified Config 			rule. You
    # can specify one Config rule per request. After you 			delete the
    # evaluation results, you can call the StartConfigRulesEvaluation API to
    # start evaluating 			your Amazon Web Services resources against the
    # rule.
    json_operation delete_evaluation_results, "DeleteEvaluationResults", ::AWS::ConfigService::DeleteEvaluationResultsRequest, ::AWS::ConfigService::DeleteEvaluationResultsResponse,
      errors: [NoSuchConfigRuleException, ResourceInUseException]

    # Deletes the specified organization Config rule and all of its
    # evaluation results from all member accounts in that organization.
    #
    # Only a management account and a delegated administrator account can
    # delete an organization Config rule. 		When calling this API with a
    # delegated administrator, you must ensure Organizations
    # 			`ListDelegatedAdministrator` permissions are added.
    #
    # Config sets the state of a rule to DELETE_IN_PROGRESS until the
    # deletion is complete. 			You cannot update a rule while it is in this
    # state.
    #
    # **Note:**
    #
    # **Recommendation: Consider excluding the
    # `AWS::Config::ResourceCompliance` resource type from recording before
    # deleting rules**
    #
    # Deleting rules creates configuration items (CIs) for
    # `AWS::Config::ResourceCompliance` 				that can affect your costs for
    # the configuration recorder. If you are deleting rules which evaluate a
    # large number of resource types, 				this can lead to a spike in the
    # number of CIs recorded.
    #
    # To avoid the associated costs, you can opt to disable recording
    # 				for the `AWS::Config::ResourceCompliance` resource type before
    # deleting rules, and re-enable recording after the rules have been
    # deleted.
    #
    # However, since deleting rules is an asynchronous process, it might
    # take an hour or more to complete. During the time 				when recording
    # is disabled for `AWS::Config::ResourceCompliance`, rule evaluations
    # will not be recorded in the associated resource’s history.
    json_operation delete_organization_config_rule, "DeleteOrganizationConfigRule", ::AWS::ConfigService::DeleteOrganizationConfigRuleRequest, nil, return_type: Nil,
      errors: [NoSuchOrganizationConfigRuleException, OrganizationAccessDeniedException, ResourceInUseException]

    # Deletes the specified organization conformance pack and all of the
    # Config rules and remediation actions from 			all member accounts in
    # that organization.
    #
    # Only a management account or a delegated administrator account can
    # delete an organization conformance pack. 	When calling this API with a
    # delegated administrator, you must ensure Organizations
    # 		`ListDelegatedAdministrator` permissions are added.
    #
    # Config sets the state of a conformance pack to DELETE_IN_PROGRESS
    # until the deletion is complete. 				You cannot update a conformance
    # pack while it is in this state.
    #
    # **Note:**
    #
    # **Recommendation: Consider excluding the
    # `AWS::Config::ResourceCompliance` resource type from recording before
    # deleting rules**
    #
    # Deleting rules creates configuration items (CIs) for
    # `AWS::Config::ResourceCompliance` 				that can affect your costs for
    # the configuration recorder. If you are deleting rules which evaluate a
    # large number of resource types, 				this can lead to a spike in the
    # number of CIs recorded.
    #
    # To avoid the associated costs, you can opt to disable recording
    # 				for the `AWS::Config::ResourceCompliance` resource type before
    # deleting rules, and re-enable recording after the rules have been
    # deleted.
    #
    # However, since deleting rules is an asynchronous process, it might
    # take an hour or more to complete. During the time 				when recording
    # is disabled for `AWS::Config::ResourceCompliance`, rule evaluations
    # will not be recorded in the associated resource’s history.
    json_operation delete_organization_conformance_pack, "DeleteOrganizationConformancePack", ::AWS::ConfigService::DeleteOrganizationConformancePackRequest, nil, return_type: Nil,
      errors: [NoSuchOrganizationConformancePackException, OrganizationAccessDeniedException, ResourceInUseException]

    # Deletes pending authorization requests for a specified 			aggregator
    # account in a specified region.
    json_operation delete_pending_aggregation_request, "DeletePendingAggregationRequest", ::AWS::ConfigService::DeletePendingAggregationRequestRequest, nil, return_type: Nil,
      errors: [InvalidParameterValueException]

    # Deletes the remediation configuration.
    json_operation delete_remediation_configuration, "DeleteRemediationConfiguration", ::AWS::ConfigService::DeleteRemediationConfigurationRequest, ::AWS::ConfigService::DeleteRemediationConfigurationResponse,
      errors: [InsufficientPermissionsException, InvalidParameterValueException, NoSuchRemediationConfigurationException, RemediationInProgressException]

    # Deletes one or more remediation exceptions mentioned in the resource
    # keys.
    #
    # **Note:**
    #
    # Config generates a remediation exception when a problem occurs
    # executing a remediation action to a specific resource. 			Remediation
    # exceptions blocks auto-remediation until the exception is cleared.
    json_operation delete_remediation_exceptions, "DeleteRemediationExceptions", ::AWS::ConfigService::DeleteRemediationExceptionsRequest, ::AWS::ConfigService::DeleteRemediationExceptionsResponse,
      errors: [NoSuchRemediationExceptionException]

    # Records the configuration state for a custom resource that has been
    # deleted. This API records a new ConfigurationItem with a
    # ResourceDeleted status. You can retrieve the ConfigurationItems
    # recorded for this resource in your Config History.
    json_operation delete_resource_config, "DeleteResourceConfig", ::AWS::ConfigService::DeleteResourceConfigRequest, nil, return_type: Nil,
      errors: [NoRunningConfigurationRecorderException, ValidationException]

    # Deletes the retention configuration.
    json_operation delete_retention_configuration, "DeleteRetentionConfiguration", ::AWS::ConfigService::DeleteRetentionConfigurationRequest, nil, return_type: Nil,
      errors: [InvalidParameterValueException, NoSuchRetentionConfigurationException]

    # Deletes an existing service-linked configuration recorder.
    #
    # This operation does not delete the configuration information that was
    # previously recorded. You will be able to access the previously
    # 			recorded information by using the
    # 			[GetResourceConfigHistory](https://docs.aws.amazon.com/config/latest/APIReference/API_GetResourceConfigHistory.html)
    # operation, but you will not 			be able to access this information in
    # the Config console until 			you have created a new service-linked
    # configuration recorder for the same service.
    #
    # **Note:**
    #
    # **The recording scope determines if you receive configuration items**
    #
    # The recording scope is set by the service that is linked to the
    # configuration recorder and determines whether you receive
    # configuration items (CIs) in the delivery channel. If the recording
    # scope is internal, you will not receive CIs in the delivery channel.
    json_operation delete_service_linked_configuration_recorder, "DeleteServiceLinkedConfigurationRecorder", ::AWS::ConfigService::DeleteServiceLinkedConfigurationRecorderRequest, ::AWS::ConfigService::DeleteServiceLinkedConfigurationRecorderResponse,
      errors: [ConflictException, NoSuchConfigurationRecorderException, ValidationException]

    # Deletes the stored query for a single Amazon Web Services account and
    # a single Amazon Web Services Region.
    json_operation delete_stored_query, "DeleteStoredQuery", ::AWS::ConfigService::DeleteStoredQueryRequest, ::AWS::ConfigService::DeleteStoredQueryResponse,
      errors: [ResourceNotFoundException, ValidationException]

    # Schedules delivery of a configuration snapshot to the Amazon S3
    # 			bucket in the specified delivery channel. After the delivery has
    # 			started, Config sends the following notifications using an
    # 			Amazon SNS topic that you have specified.
    #
    # - Notification of the start of the delivery.
    # - Notification of the completion of the delivery, if the delivery was
    #   successfully completed.
    # - Notification of delivery failure, if the delivery failed.
    json_operation deliver_config_snapshot, "DeliverConfigSnapshot", ::AWS::ConfigService::DeliverConfigSnapshotRequest, ::AWS::ConfigService::DeliverConfigSnapshotResponse,
      errors: [NoAvailableConfigurationRecorderException, NoRunningConfigurationRecorderException, NoSuchDeliveryChannelException]

    # Returns a list of compliant and noncompliant rules with the 			number
    # of resources for compliant and noncompliant rules. Does not display
    # rules that do not have compliance results.
    #
    # **Note:**
    #
    # The results can return an empty result page, but if you 				have a
    # `nextToken`, the results are displayed on the next 				page.
    json_operation describe_aggregate_compliance_by_config_rules, "DescribeAggregateComplianceByConfigRules", ::AWS::ConfigService::DescribeAggregateComplianceByConfigRulesRequest, ::AWS::ConfigService::DescribeAggregateComplianceByConfigRulesResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, NoSuchConfigurationAggregatorException, ValidationException]

    # Returns a list of the existing and deleted conformance packs and their
    # associated compliance status with the count of compliant and
    # noncompliant Config rules within each 			conformance pack. Also
    # returns the total rule count which includes compliant rules,
    # noncompliant rules, and rules that cannot be evaluated due to
    # insufficient data.
    #
    # **Note:**
    #
    # The results can return an empty result page, but if you have a
    # `nextToken`, the results are displayed on the next page.
    json_operation describe_aggregate_compliance_by_conformance_packs, "DescribeAggregateComplianceByConformancePacks", ::AWS::ConfigService::DescribeAggregateComplianceByConformancePacksRequest, ::AWS::ConfigService::DescribeAggregateComplianceByConformancePacksResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, NoSuchConfigurationAggregatorException, ValidationException]

    # Returns a list of authorizations granted to various aggregator
    # 			accounts and regions.
    json_operation describe_aggregation_authorizations, "DescribeAggregationAuthorizations", ::AWS::ConfigService::DescribeAggregationAuthorizationsRequest, ::AWS::ConfigService::DescribeAggregationAuthorizationsResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, InvalidParameterValueException]

    # Indicates whether the specified Config rules are compliant. 			If a
    # rule is noncompliant, this operation returns the number of Amazon Web
    # Services 			resources that do not comply with the rule.
    #
    # A rule is compliant if all of the evaluated resources comply 			with
    # it. It is noncompliant if any of these resources do not 			comply.
    #
    # If Config has no current evaluation results for the rule, 			it
    # returns `INSUFFICIENT_DATA`. This result might 			indicate one of the
    # following conditions:
    #
    # - Config has never invoked an evaluation for the rule. To check
    #   whether it has, use the `DescribeConfigRuleEvaluationStatus` action
    #   to get the `LastSuccessfulInvocationTime` and
    #   `LastFailedInvocationTime`.
    # - The rule's Lambda function is failing to send evaluation results to
    #   Config. Verify that the role you assigned to your configuration
    #   recorder includes the `config:PutEvaluations` permission. If the
    #   rule is a custom rule, verify that the Lambda execution role
    #   includes the `config:PutEvaluations` permission.
    # - The rule's Lambda function has returned `NOT_APPLICABLE` for all
    #   evaluation results. This can occur if the resources were deleted or
    #   removed from the rule's scope.
    json_operation describe_compliance_by_config_rule, "DescribeComplianceByConfigRule", ::AWS::ConfigService::DescribeComplianceByConfigRuleRequest, ::AWS::ConfigService::DescribeComplianceByConfigRuleResponse,
      errors: [InvalidNextTokenException, InvalidParameterValueException, NoSuchConfigRuleException]

    # Indicates whether the specified Amazon Web Services resources are
    # compliant. If 			a resource is noncompliant, this operation returns
    # the number of Config rules that the resource does not comply with.
    #
    # A resource is compliant if it complies with all the Config 			rules
    # that evaluate it. It is noncompliant if it does not comply 			with one
    # or more of these rules.
    #
    # If Config has no current evaluation results for the 			resource, it
    # returns `INSUFFICIENT_DATA`. This result 			might indicate one of the
    # following conditions about the rules that 			evaluate the resource:
    #
    # - Config has never invoked an evaluation for the rule. To check
    #   whether it has, use the `DescribeConfigRuleEvaluationStatus` action
    #   to get the `LastSuccessfulInvocationTime` and
    #   `LastFailedInvocationTime`.
    # - The rule's Lambda function is failing to send evaluation results to
    #   Config. Verify that the role that you assigned to your configuration
    #   recorder includes the `config:PutEvaluations` permission. If the
    #   rule is a custom rule, verify that the Lambda execution role
    #   includes the `config:PutEvaluations` permission.
    # - The rule's Lambda function has returned `NOT_APPLICABLE` for all
    #   evaluation results. This can occur if the resources were deleted or
    #   removed from the rule's scope.
    json_operation describe_compliance_by_resource, "DescribeComplianceByResource", ::AWS::ConfigService::DescribeComplianceByResourceRequest, ::AWS::ConfigService::DescribeComplianceByResourceResponse,
      errors: [InvalidNextTokenException, InvalidParameterValueException]

    # Returns status information for each of your Config managed rules. The
    # status includes information such as the last time Config invoked the
    # rule, the last time Config failed to invoke 			the rule, and the
    # related error for the last failure.
    json_operation describe_config_rule_evaluation_status, "DescribeConfigRuleEvaluationStatus", ::AWS::ConfigService::DescribeConfigRuleEvaluationStatusRequest, ::AWS::ConfigService::DescribeConfigRuleEvaluationStatusResponse,
      errors: [InvalidNextTokenException, InvalidParameterValueException, NoSuchConfigRuleException]

    # Returns details about your Config rules.
    json_operation describe_config_rules, "DescribeConfigRules", ::AWS::ConfigService::DescribeConfigRulesRequest, ::AWS::ConfigService::DescribeConfigRulesResponse,
      errors: [InvalidNextTokenException, InvalidParameterValueException, NoSuchConfigRuleException]

    # Returns the details of one or more configuration aggregators. 			If
    # the configuration aggregator is not specified, this operation
    # 			returns the details for all the configuration aggregators
    # associated 			with the account.
    json_operation describe_configuration_aggregators, "DescribeConfigurationAggregators", ::AWS::ConfigService::DescribeConfigurationAggregatorsRequest, ::AWS::ConfigService::DescribeConfigurationAggregatorsResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, InvalidParameterValueException, NoSuchConfigurationAggregatorException]

    # Returns status information for sources within an aggregator. 			The
    # status includes information about the last time Config verified
    # authorization between the source account and an aggregator account. In
    # case of a failure, the status contains the related error code or
    # message.
    json_operation describe_configuration_aggregator_sources_status, "DescribeConfigurationAggregatorSourcesStatus", ::AWS::ConfigService::DescribeConfigurationAggregatorSourcesStatusRequest, ::AWS::ConfigService::DescribeConfigurationAggregatorSourcesStatusResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, InvalidParameterValueException, NoSuchConfigurationAggregatorException]

    # Returns details for the configuration recorder you specify.
    #
    # If a configuration recorder is not specified, this operation returns
    # details for the customer managed configuration recorder configured for
    # the 			account, if applicable.
    #
    # **Note:**
    #
    # When making a request to this operation, you can only specify one
    # configuration recorder.
    json_operation describe_configuration_recorders, "DescribeConfigurationRecorders", ::AWS::ConfigService::DescribeConfigurationRecordersRequest, ::AWS::ConfigService::DescribeConfigurationRecordersResponse,
      errors: [NoSuchConfigurationRecorderException, ValidationException]

    # Returns the current status of the configuration 			recorder you
    # specify as well as the status of the last recording event for the
    # configuration recorders.
    #
    # For a detailed status of recording events over time, add your Config
    # events to Amazon CloudWatch metrics and use CloudWatch metrics.
    #
    # If a configuration recorder is not specified, this operation returns
    # the status for the customer managed configuration recorder configured
    # for the 			account, if applicable.
    #
    # **Note:**
    #
    # When making a request to this operation, you can only specify one
    # configuration recorder.
    json_operation describe_configuration_recorder_status, "DescribeConfigurationRecorderStatus", ::AWS::ConfigService::DescribeConfigurationRecorderStatusRequest, ::AWS::ConfigService::DescribeConfigurationRecorderStatusResponse,
      errors: [NoSuchConfigurationRecorderException, ValidationException]

    # Returns compliance details for each rule in that conformance pack.
    #
    # **Note:**
    #
    # You must provide exact rule names.
    json_operation describe_conformance_pack_compliance, "DescribeConformancePackCompliance", ::AWS::ConfigService::DescribeConformancePackComplianceRequest, ::AWS::ConfigService::DescribeConformancePackComplianceResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, InvalidParameterValueException, NoSuchConfigRuleInConformancePackException, NoSuchConformancePackException]

    # Returns a list of one or more conformance packs.
    json_operation describe_conformance_packs, "DescribeConformancePacks", ::AWS::ConfigService::DescribeConformancePacksRequest, ::AWS::ConfigService::DescribeConformancePacksResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, InvalidParameterValueException, NoSuchConformancePackException]

    # Provides one or more conformance packs deployment status.
    #
    # **Note:**
    #
    # If there are no conformance packs then you will see an empty result.
    json_operation describe_conformance_pack_status, "DescribeConformancePackStatus", ::AWS::ConfigService::DescribeConformancePackStatusRequest, ::AWS::ConfigService::DescribeConformancePackStatusResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, InvalidParameterValueException]

    # Returns details about the specified delivery channel. If a 			delivery
    # channel is not specified, this operation returns the details 			of all
    # delivery channels associated with the account.
    #
    # **Note:**
    #
    # Currently, you can specify only one delivery channel per 				region in
    # your account.
    json_operation describe_delivery_channels, "DescribeDeliveryChannels", ::AWS::ConfigService::DescribeDeliveryChannelsRequest, ::AWS::ConfigService::DescribeDeliveryChannelsResponse,
      errors: [NoSuchDeliveryChannelException]

    # Returns the current status of the specified delivery channel. 			If a
    # delivery channel is not specified, this operation returns the
    # 			current status of all delivery channels associated with the
    # 			account.
    #
    # **Note:**
    #
    # Currently, you can specify only one delivery channel per 				region in
    # your account.
    json_operation describe_delivery_channel_status, "DescribeDeliveryChannelStatus", ::AWS::ConfigService::DescribeDeliveryChannelStatusRequest, ::AWS::ConfigService::DescribeDeliveryChannelStatusResponse,
      errors: [NoSuchDeliveryChannelException]

    # Returns a list of organization Config rules.
    #
    # **Note:**
    #
    # When you specify the limit and the next token, you receive a paginated
    # response.
    #
    # Limit and next token are not applicable if you specify organization
    # Config rule names. 			It is only applicable, when you request all the
    # organization Config rules.
    #
    # *For accounts within an organization*
    #
    # If you deploy an organizational rule or conformance pack in an
    # organization 				administrator account, and then establish a delegated
    # administrator and deploy an 				organizational rule or conformance
    # pack in the delegated administrator account, you 				won't be able to
    # see the organizational rule or conformance pack in the organization
    # 				administrator account from the delegated administrator account or
    # see the organizational 				rule or conformance pack in the delegated
    # administrator account from organization 				administrator account. The
    # `DescribeOrganizationConfigRules` and
    # 				`DescribeOrganizationConformancePacks` APIs can only see and
    # interact with 				the organization-related resource that were deployed
    # from within the account calling 				those APIs.
    json_operation describe_organization_config_rules, "DescribeOrganizationConfigRules", ::AWS::ConfigService::DescribeOrganizationConfigRulesRequest, ::AWS::ConfigService::DescribeOrganizationConfigRulesResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, NoSuchOrganizationConfigRuleException, OrganizationAccessDeniedException]

    # Provides organization Config rule deployment status for an
    # organization.
    #
    # **Note:**
    #
    # The status is not considered successful until organization Config rule
    # is successfully deployed in all the member 			accounts with an
    # exception of excluded accounts.
    #
    # When you specify the limit and the next token, you receive a paginated
    # response. 			Limit and next token are not applicable if you specify
    # organization Config rule names. 			It is only applicable, when you
    # request all the organization Config rules.
    json_operation describe_organization_config_rule_statuses, "DescribeOrganizationConfigRuleStatuses", ::AWS::ConfigService::DescribeOrganizationConfigRuleStatusesRequest, ::AWS::ConfigService::DescribeOrganizationConfigRuleStatusesResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, NoSuchOrganizationConfigRuleException, OrganizationAccessDeniedException]

    # Returns a list of organization conformance packs.
    #
    # **Note:**
    #
    # When you specify the limit and the next token, you receive a paginated
    # response.
    #
    # Limit and next token are not applicable if you specify organization
    # conformance packs names. They are only applicable, 			when you request
    # all the organization conformance packs.
    #
    # *For accounts within an organization*
    #
    # If you deploy an organizational rule or conformance pack in an
    # organization 				administrator account, and then establish a delegated
    # administrator and deploy an 				organizational rule or conformance
    # pack in the delegated administrator account, you 				won't be able to
    # see the organizational rule or conformance pack in the organization
    # 				administrator account from the delegated administrator account or
    # see the organizational 				rule or conformance pack in the delegated
    # administrator account from organization 				administrator account. The
    # `DescribeOrganizationConfigRules` and
    # 				`DescribeOrganizationConformancePacks` APIs can only see and
    # interact with 				the organization-related resource that were deployed
    # from within the account calling 				those APIs.
    json_operation describe_organization_conformance_packs, "DescribeOrganizationConformancePacks", ::AWS::ConfigService::DescribeOrganizationConformancePacksRequest, ::AWS::ConfigService::DescribeOrganizationConformancePacksResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, NoSuchOrganizationConformancePackException, OrganizationAccessDeniedException]

    # Provides organization conformance pack deployment status for an
    # organization.
    #
    # **Note:**
    #
    # The status is not considered successful until organization conformance
    # pack is successfully 				deployed in all the member accounts with an
    # exception of excluded accounts.
    #
    # When you specify the limit and the next token, you receive a paginated
    # response. 				Limit and next token are not applicable if you specify
    # organization conformance pack names. 				They are only applicable,
    # when you request all the organization conformance packs.
    json_operation describe_organization_conformance_pack_statuses, "DescribeOrganizationConformancePackStatuses", ::AWS::ConfigService::DescribeOrganizationConformancePackStatusesRequest, ::AWS::ConfigService::DescribeOrganizationConformancePackStatusesResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, NoSuchOrganizationConformancePackException, OrganizationAccessDeniedException]

    # Returns a list of all pending aggregation requests.
    json_operation describe_pending_aggregation_requests, "DescribePendingAggregationRequests", ::AWS::ConfigService::DescribePendingAggregationRequestsRequest, ::AWS::ConfigService::DescribePendingAggregationRequestsResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, InvalidParameterValueException]

    # Returns the details of one or more remediation configurations.
    json_operation describe_remediation_configurations, "DescribeRemediationConfigurations", ::AWS::ConfigService::DescribeRemediationConfigurationsRequest, ::AWS::ConfigService::DescribeRemediationConfigurationsResponse

    # Returns the details of one or more remediation exceptions. A detailed
    # view of a remediation exception for a set of resources that includes
    # an explanation of an exception and the time when the exception will be
    # deleted. 			When you specify the limit and the next token, you receive
    # a paginated response.
    #
    # **Note:**
    #
    # Config generates a remediation exception when a problem occurs
    # executing a remediation action to a specific resource. 				Remediation
    # exceptions blocks auto-remediation until the exception is cleared.
    #
    # When you specify the limit and the next token, you receive a paginated
    # response.
    #
    # Limit and next token are not applicable if you request resources in
    # batch. It is only applicable, when you request all resources.
    json_operation describe_remediation_exceptions, "DescribeRemediationExceptions", ::AWS::ConfigService::DescribeRemediationExceptionsRequest, ::AWS::ConfigService::DescribeRemediationExceptionsResponse,
      errors: [InvalidNextTokenException, InvalidParameterValueException]

    # Provides a detailed view of a Remediation Execution for a set of
    # resources including state, timestamps for when steps for the
    # remediation execution occur, and any error messages for steps that
    # have failed. 			When you specify the limit and the next token, you
    # receive a paginated response.
    json_operation describe_remediation_execution_status, "DescribeRemediationExecutionStatus", ::AWS::ConfigService::DescribeRemediationExecutionStatusRequest, ::AWS::ConfigService::DescribeRemediationExecutionStatusResponse,
      errors: [InvalidNextTokenException, InvalidParameterValueException, NoSuchRemediationConfigurationException]

    # Returns the details of one or more retention configurations. If 			the
    # retention configuration name is not specified, this operation
    # 			returns the details for all the retention configurations for that
    # 			account.
    #
    # **Note:**
    #
    # Currently, Config supports only one retention 				configuration per
    # region in your account.
    json_operation describe_retention_configurations, "DescribeRetentionConfigurations", ::AWS::ConfigService::DescribeRetentionConfigurationsRequest, ::AWS::ConfigService::DescribeRetentionConfigurationsResponse,
      errors: [InvalidNextTokenException, InvalidParameterValueException, NoSuchRetentionConfigurationException]

    # Removes all resource types specified in the `ResourceTypes` list from
    # the
    # [RecordingGroup](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html)
    # of configuration recorder and excludes these resource types when
    # recording.
    #
    # For this operation, the configuration recorder must use a
    # [RecordingStrategy](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingStrategy.html)
    # that is either `INCLUSION_BY_RESOURCE_TYPES` or
    # `EXCLUSION_BY_RESOURCE_TYPES`.
    json_operation disassociate_resource_types, "DisassociateResourceTypes", ::AWS::ConfigService::DisassociateResourceTypesRequest, ::AWS::ConfigService::DisassociateResourceTypesResponse,
      errors: [ConflictException, NoSuchConfigurationRecorderException, ValidationException]

    # Returns the evaluation results for the specified Config 			rule for a
    # specific resource in a rule. The results indicate which 			Amazon Web
    # Services resources were evaluated by the rule, when each resource was
    # 			last evaluated, and whether each resource complies with the rule.
    #
    # **Note:**
    #
    # The results can return an empty result page. But if you 				have a
    # `nextToken`, the results are displayed on the next 				page.
    json_operation get_aggregate_compliance_details_by_config_rule, "GetAggregateComplianceDetailsByConfigRule", ::AWS::ConfigService::GetAggregateComplianceDetailsByConfigRuleRequest, ::AWS::ConfigService::GetAggregateComplianceDetailsByConfigRuleResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, NoSuchConfigurationAggregatorException, ValidationException]

    # Returns the number of compliant and noncompliant rules for one 			or
    # more accounts and regions in an aggregator.
    #
    # **Note:**
    #
    # The results can return an empty result page, but if you 				have a
    # nextToken, the results are displayed on the next 				page.
    json_operation get_aggregate_config_rule_compliance_summary, "GetAggregateConfigRuleComplianceSummary", ::AWS::ConfigService::GetAggregateConfigRuleComplianceSummaryRequest, ::AWS::ConfigService::GetAggregateConfigRuleComplianceSummaryResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, NoSuchConfigurationAggregatorException, ValidationException]

    # Returns the count of compliant and noncompliant conformance packs
    # across all Amazon Web Services accounts and Amazon Web Services
    # Regions in an aggregator. You can filter based on Amazon Web Services
    # account ID or Amazon Web Services Region.
    #
    # **Note:**
    #
    # The results can return an empty result page, but if you have a
    # nextToken, the results are displayed on the next page.
    json_operation get_aggregate_conformance_pack_compliance_summary, "GetAggregateConformancePackComplianceSummary", ::AWS::ConfigService::GetAggregateConformancePackComplianceSummaryRequest, ::AWS::ConfigService::GetAggregateConformancePackComplianceSummaryResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, NoSuchConfigurationAggregatorException, ValidationException]

    # Returns the resource counts across accounts and regions that are
    # present in your Config aggregator. You can request the resource counts
    # by providing filters and GroupByKey.
    #
    # For example, if the input contains accountID 12345678910 and region
    # us-east-1 in filters, the API returns the count of resources in
    # account ID 12345678910 and region us-east-1. 			If the input contains
    # ACCOUNT_ID as a GroupByKey, the API returns resource counts for all
    # source accounts that are present in your aggregator.
    json_operation get_aggregate_discovered_resource_counts, "GetAggregateDiscoveredResourceCounts", ::AWS::ConfigService::GetAggregateDiscoveredResourceCountsRequest, ::AWS::ConfigService::GetAggregateDiscoveredResourceCountsResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, NoSuchConfigurationAggregatorException, ValidationException]

    # Returns configuration item that is aggregated for your specific
    # resource in a specific source account and region.
    #
    # **Note:**
    #
    # The API does not return results for deleted resources.
    json_operation get_aggregate_resource_config, "GetAggregateResourceConfig", ::AWS::ConfigService::GetAggregateResourceConfigRequest, ::AWS::ConfigService::GetAggregateResourceConfigResponse,
      errors: [NoSuchConfigurationAggregatorException, OversizedConfigurationItemException, ResourceNotDiscoveredException, ValidationException]

    # Returns the evaluation results for the specified Config 			rule. The
    # results indicate which Amazon Web Services resources were evaluated by
    # the 			rule, when each resource was last evaluated, and whether each
    # 			resource complies with the rule.
    json_operation get_compliance_details_by_config_rule, "GetComplianceDetailsByConfigRule", ::AWS::ConfigService::GetComplianceDetailsByConfigRuleRequest, ::AWS::ConfigService::GetComplianceDetailsByConfigRuleResponse,
      errors: [InvalidNextTokenException, InvalidParameterValueException, NoSuchConfigRuleException]

    # Returns the evaluation results for the specified Amazon Web Services
    # resource. 			The results indicate which Config rules were used to
    # evaluate 			the resource, when each rule was last invoked, and whether
    # the resource 			complies with each rule.
    json_operation get_compliance_details_by_resource, "GetComplianceDetailsByResource", ::AWS::ConfigService::GetComplianceDetailsByResourceRequest, ::AWS::ConfigService::GetComplianceDetailsByResourceResponse,
      errors: [InvalidParameterValueException]

    # Returns the number of Config rules that are compliant and
    # 			noncompliant, up to a maximum of 25 for each.
    json_operation get_compliance_summary_by_config_rule, "GetComplianceSummaryByConfigRule", nil, ::AWS::ConfigService::GetComplianceSummaryByConfigRuleResponse

    # Returns the number of resources that are compliant and the 			number
    # that are noncompliant. You can specify one or more resource 			types
    # to get these numbers for each resource type. The maximum 			number
    # returned is 100.
    json_operation get_compliance_summary_by_resource_type, "GetComplianceSummaryByResourceType", ::AWS::ConfigService::GetComplianceSummaryByResourceTypeRequest, ::AWS::ConfigService::GetComplianceSummaryByResourceTypeResponse,
      errors: [InvalidParameterValueException]

    # Returns compliance details of a conformance pack for all Amazon Web
    # Services resources that are monitered by conformance pack.
    json_operation get_conformance_pack_compliance_details, "GetConformancePackComplianceDetails", ::AWS::ConfigService::GetConformancePackComplianceDetailsRequest, ::AWS::ConfigService::GetConformancePackComplianceDetailsResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, InvalidParameterValueException, NoSuchConfigRuleInConformancePackException, NoSuchConformancePackException]

    # Returns compliance details for the conformance pack based on the
    # cumulative compliance results of all the rules in that conformance
    # pack.
    json_operation get_conformance_pack_compliance_summary, "GetConformancePackComplianceSummary", ::AWS::ConfigService::GetConformancePackComplianceSummaryRequest, ::AWS::ConfigService::GetConformancePackComplianceSummaryResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, NoSuchConformancePackException]

    # Returns the details of the specified connector.
    json_operation get_connector, "GetConnector", ::AWS::ConfigService::GetConnectorRequest, ::AWS::ConfigService::GetConnectorResponse,
      errors: [ResourceNotFoundException, ValidationException]

    # Returns the policy definition containing the logic for your Config
    # Custom Policy rule.
    json_operation get_custom_rule_policy, "GetCustomRulePolicy", ::AWS::ConfigService::GetCustomRulePolicyRequest, ::AWS::ConfigService::GetCustomRulePolicyResponse,
      errors: [NoSuchConfigRuleException]

    # Returns the resource types, the number of each resource type, 			and
    # the total number of resources that Config is recording in 			this
    # region for your Amazon Web Services account.
    #
    # **Example**
    #
    # - Config is recording three resource types in the US East (Ohio)
    #   Region for your account: 25 EC2 instances, 20 IAM users, and 15 S3
    #   buckets.
    # - You make a call to the `GetDiscoveredResourceCounts` action and
    #   specify that you want all resource types.
    # - Config returns the following: - The resource types (EC2 instances,
    #   IAM users, and S3 buckets). - The number of each resource type (25,
    #   20, and 15). - The total number of all resources (60).
    #
    # The response is paginated. By default, Config lists 100
    # 				ResourceCount objects on each page. You can 			customize this
    # number with the `limit` parameter. The 			response includes a
    # `nextToken` string. To get the next 			page of results, run the
    # request again and specify the string for 			the `nextToken` parameter.
    #
    # **Note:**
    #
    # If you make a call to the GetDiscoveredResourceCounts action, you
    # might 				not immediately receive resource counts in the following
    # 				situations:
    #
    # - You are a new Config customer.
    # - You just enabled resource recording.
    #
    # It might take a few minutes for Config to record and 				count your
    # resources. Wait a few minutes and then retry the
    # 					GetDiscoveredResourceCounts action.
    json_operation get_discovered_resource_counts, "GetDiscoveredResourceCounts", ::AWS::ConfigService::GetDiscoveredResourceCountsRequest, ::AWS::ConfigService::GetDiscoveredResourceCountsResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, ValidationException]

    # Returns detailed status for each member account within an organization
    # for a given organization Config rule.
    json_operation get_organization_config_rule_detailed_status, "GetOrganizationConfigRuleDetailedStatus", ::AWS::ConfigService::GetOrganizationConfigRuleDetailedStatusRequest, ::AWS::ConfigService::GetOrganizationConfigRuleDetailedStatusResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, NoSuchOrganizationConfigRuleException, OrganizationAccessDeniedException]

    # Returns detailed status for each member account within an organization
    # for a given organization conformance pack.
    json_operation get_organization_conformance_pack_detailed_status, "GetOrganizationConformancePackDetailedStatus", ::AWS::ConfigService::GetOrganizationConformancePackDetailedStatusRequest, ::AWS::ConfigService::GetOrganizationConformancePackDetailedStatusResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, NoSuchOrganizationConformancePackException, OrganizationAccessDeniedException]

    # Returns the policy definition containing the logic for your
    # organization Config Custom Policy rule.
    json_operation get_organization_custom_rule_policy, "GetOrganizationCustomRulePolicy", ::AWS::ConfigService::GetOrganizationCustomRulePolicyRequest, ::AWS::ConfigService::GetOrganizationCustomRulePolicyResponse,
      errors: [NoSuchOrganizationConfigRuleException, OrganizationAccessDeniedException]

    # **Important:**
    #
    # For accurate reporting on the compliance status, you must record the
    # `AWS::Config::ResourceCompliance` resource type.
    #
    # For more information, see [Recording Amazon Web Services
    # Resources](https://docs.aws.amazon.com/config/latest/developerguide/select-resources.html)
    # in the *Config Resources Developer Guide*.
    #
    # Returns a list of configurations items (CIs) for the specified
    # resource.
    #
    # **Contents**
    #
    # The list contains details about each state of the resource 			during
    # the specified time interval. If you specified a retention 			period to
    # retain your CIs between a 			minimum of 30 days and a maximum of 7
    # years (2557 days), Config 			returns the CIs for the specified
    # 			retention period.
    #
    # **Pagination**
    #
    # The response is paginated. By default, Config returns a 			limit of 10
    # configuration items per page. You can customize this 			number with
    # the `limit` parameter. The response includes 			a `nextToken` string.
    # To get the next page of results, 			run the request again and specify
    # the string for the 				`nextToken` parameter.
    #
    # **Note:**
    #
    # Each call to the API is limited to span a duration of seven 				days.
    # It is likely that the number of records returned is 				smaller than
    # the specified `limit`. In such cases, 				you can make another call,
    # using the 				`nextToken`.
    json_operation get_resource_config_history, "GetResourceConfigHistory", ::AWS::ConfigService::GetResourceConfigHistoryRequest, ::AWS::ConfigService::GetResourceConfigHistoryResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, InvalidTimeRangeException, NoAvailableConfigurationRecorderException, ResourceNotDiscoveredException, ValidationException]

    # Returns a summary of resource evaluation for the specified resource
    # evaluation ID from the proactive rules that were run. 			The results
    # indicate which evaluation context was used to evaluate the rules,
    # which resource details were evaluated, 			the evaluation mode that was
    # run, and whether the resource details comply with the configuration of
    # the proactive rules.
    #
    # **Note:**
    #
    # To see additional information about the evaluation result, such as
    # which rule flagged a resource as NON_COMPLIANT, use the
    # [GetComplianceDetailsByResource](https://docs.aws.amazon.com/config/latest/APIReference/API_GetComplianceDetailsByResource.html)
    # API. 			For more information, see the
    # [Examples](https://docs.aws.amazon.com/config/latest/APIReference/API_GetResourceEvaluationSummary.html#API_GetResourceEvaluationSummary_Examples)
    # section.
    json_operation get_resource_evaluation_summary, "GetResourceEvaluationSummary", ::AWS::ConfigService::GetResourceEvaluationSummaryRequest, ::AWS::ConfigService::GetResourceEvaluationSummaryResponse,
      errors: [ResourceNotFoundException]

    # Returns the details of a specific stored query.
    json_operation get_stored_query, "GetStoredQuery", ::AWS::ConfigService::GetStoredQueryRequest, ::AWS::ConfigService::GetStoredQueryResponse,
      errors: [ResourceNotFoundException, ValidationException]

    # Accepts a resource type and returns a list of resource identifiers
    # that are aggregated for a specific resource type across accounts and
    # regions. 			A resource identifier includes the resource type, ID, (if
    # available) the custom resource name, source account, and source
    # region. 			You can narrow the results to include only resources that
    # have specific resource IDs, or a resource name, or source account ID,
    # or source region.
    #
    # For example, if the input consists of accountID 12345678910 and the
    # region is us-east-1 for resource type `AWS::EC2::Instance` then the
    # API returns all the EC2 instance identifiers of accountID 12345678910
    # and region us-east-1.
    json_operation list_aggregate_discovered_resources, "ListAggregateDiscoveredResources", ::AWS::ConfigService::ListAggregateDiscoveredResourcesRequest, ::AWS::ConfigService::ListAggregateDiscoveredResourcesResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, NoSuchConfigurationAggregatorException, ValidationException]

    # Returns a list of configuration recorders depending on the filters you
    # specify.
    json_operation list_configuration_recorders, "ListConfigurationRecorders", ::AWS::ConfigService::ListConfigurationRecordersRequest, ::AWS::ConfigService::ListConfigurationRecordersResponse,
      errors: [ValidationException]

    # Returns a list of conformance pack compliance scores. 			A compliance
    # score is the percentage of the number of compliant rule-resource
    # combinations in a conformance pack compared to the number of total
    # possible rule-resource combinations in the conformance pack. 			This
    # metric provides you with a high-level view of the compliance state of
    # your conformance packs. You can use it to identify, investigate, and
    # understand 			the level of compliance in your conformance packs.
    #
    # **Note:**
    #
    # Conformance packs with no evaluation results will have a compliance
    # score of `INSUFFICIENT_DATA`.
    json_operation list_conformance_pack_compliance_scores, "ListConformancePackComplianceScores", ::AWS::ConfigService::ListConformancePackComplianceScoresRequest, ::AWS::ConfigService::ListConformancePackComplianceScoresResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, InvalidParameterValueException]

    # Returns a list of connectors depending on the filters you specify.
    json_operation list_connectors, "ListConnectors", ::AWS::ConfigService::ListConnectorsRequest, ::AWS::ConfigService::ListConnectorsResponse,
      errors: [ValidationException]

    # Returns a list of resource 			resource identifiers for the specified
    # resource types for the resources of that type. A *resource identifier*
    # 			includes the resource type, ID, and (if available) the custom
    # 			resource name.
    #
    # The results consist of resources that Config has 			*discovered*,
    # including those that Config is not currently 			recording. You can
    # narrow the results to include only resources that 			have specific
    # resource IDs or a resource name.
    #
    # **Note:**
    #
    # You can specify either resource IDs or a resource name, but 				not
    # both, in the same request.
    #
    # **Important:**
    #
    # *CloudFormation stack recording behavior in Config*
    #
    # When a CloudFormation stack fails to create (for example, it enters
    # the `ROLLBACK_FAILED` state), 				Config does not record a
    # configuration item (CI) for that stack. Configuration items are only
    # recorded for stacks that reach 				the following states:
    #
    # - `CREATE_COMPLETE`
    # - `UPDATE_COMPLETE`
    # - `UPDATE_ROLLBACK_COMPLETE`
    # - `UPDATE_ROLLBACK_FAILED`
    # - `DELETE_FAILED`
    # - `DELETE_COMPLETE`
    #
    # Because no CI is created for a failed stack creation, you won't see
    # configuration history 				for that stack in Config, even after the
    # stack is deleted. This helps make sure that Config only 				tracks
    # resources that were successfully provisioned.
    json_operation list_discovered_resources, "ListDiscoveredResources", ::AWS::ConfigService::ListDiscoveredResourcesRequest, ::AWS::ConfigService::ListDiscoveredResourcesResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, NoAvailableConfigurationRecorderException, ValidationException]

    # Returns a list of proactive resource evaluations.
    json_operation list_resource_evaluations, "ListResourceEvaluations", ::AWS::ConfigService::ListResourceEvaluationsRequest, ::AWS::ConfigService::ListResourceEvaluationsResponse,
      errors: [InvalidNextTokenException, InvalidParameterValueException, InvalidTimeRangeException]

    # Lists the stored queries for a single Amazon Web Services account and
    # a single Amazon Web Services Region. The default is 100.
    json_operation list_stored_queries, "ListStoredQueries", ::AWS::ConfigService::ListStoredQueriesRequest, ::AWS::ConfigService::ListStoredQueriesResponse,
      errors: [InvalidNextTokenException, ValidationException]

    # List the tags for Config resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ConfigService::ListTagsForResourceRequest, ::AWS::ConfigService::ListTagsForResourceResponse,
      errors: [InvalidLimitException, InvalidNextTokenException, ResourceNotFoundException, ValidationException]

    # Authorizes the aggregator account and region to collect data 			from
    # the source account and region.
    #
    # **Note:**
    #
    # **Tags are added at creation and cannot be updated with this
    # operation**
    #
    # `PutAggregationAuthorization` is an idempotent API. Subsequent
    # requests won’t create a duplicate resource if one was already
    # created. If a following request has different `tags` values, 			Config
    # will ignore these differences and treat it as an idempotent request of
    # the previous. In this case, `tags` will not be updated, even if they
    # are different.
    #
    # Use
    # [TagResource](https://docs.aws.amazon.com/config/latest/APIReference/API_TagResource.html)
    # and
    # [UntagResource](https://docs.aws.amazon.com/config/latest/APIReference/API_UntagResource.html)
    # to update tags after creation.
    json_operation put_aggregation_authorization, "PutAggregationAuthorization", ::AWS::ConfigService::PutAggregationAuthorizationRequest, ::AWS::ConfigService::PutAggregationAuthorizationResponse,
      errors: [InvalidParameterValueException]

    # Adds or updates an Config rule to evaluate if your 			Amazon Web
    # Services resources comply with your desired configurations. For
    # information on how many Config rules you can have per account, 			see
    # [Service
    # Limits](https://docs.aws.amazon.com/config/latest/developerguide/configlimits.html)
    # in the *Config Developer Guide*.
    #
    # There are two types of rules: *Config Managed Rules* and *Config
    # Custom Rules*. 			You can use `PutConfigRule` to create both Config
    # Managed Rules and Config Custom Rules.
    #
    # Config Managed Rules are predefined, 			customizable rules created by
    # Config. For a list of managed rules, see 			[List of Config
    # 				Managed
    # Rules](https://docs.aws.amazon.com/config/latest/developerguide/managed-rules-by-aws-config.html).
    # If you are adding an Config managed rule, you must specify the
    # 			rule's identifier for the `SourceIdentifier` key.
    #
    # Config Custom Rules are rules that you create from scratch. There are
    # two ways to create Config custom rules: with Lambda functions
    # 			([Lambda Developer
    # Guide](https://docs.aws.amazon.com/config/latest/developerguide/gettingstarted-concepts.html#gettingstarted-concepts-function))
    # and with Guard ([Guard GitHub
    # 					Repository](https://github.com/aws-cloudformation/cloudformation-guard)),
    # a policy-as-code language.
    #
    # 			Config custom rules created with Lambda 			are called *Config
    # Custom Lambda Rules* and Config custom rules created with 			Guard are
    # called *Config Custom Policy Rules*.
    #
    # If you are adding a new Config Custom Lambda rule, 			you first need
    # to create an Lambda function that the rule invokes to evaluate 			your
    # resources. When you use `PutConfigRule` to add a Custom Lambda rule to
    # Config, you must specify the Amazon Resource 			Name (ARN) that Lambda
    # assigns to the function. You specify the ARN 			in the
    # `SourceIdentifier` key. This key is part of the 			`Source` object,
    # which is part of the 			`ConfigRule` object.
    #
    # For any new Config rule that you add, specify the 				`ConfigRuleName`
    # in the `ConfigRule` 			object. Do not specify the `ConfigRuleArn` or
    # the 			`ConfigRuleId`. These values are generated by Config for new
    # rules.
    #
    # If you are updating a rule that you added previously, you can
    # 			specify the rule by `ConfigRuleName`, 				`ConfigRuleId`, or
    # `ConfigRuleArn` in the 				`ConfigRule` data type that you use in this
    # 			request.
    #
    # For more information about developing and using Config 			rules, see
    # [Evaluating Resources with Config
    # Rules](https://docs.aws.amazon.com/config/latest/developerguide/evaluate-config.html)
    # 			in the *Config Developer Guide*.
    #
    # **Note:**
    #
    # **Tags are added at creation and cannot be updated with this
    # operation**
    #
    # `PutConfigRule` is an idempotent API. Subsequent requests won’t
    # create a duplicate resource if one was already created. If a following
    # request has different `tags` values, 			Config will ignore these
    # differences and treat it as an idempotent request of the previous. In
    # this case, `tags` will not be updated, even if they are different.
    #
    # Use
    # [TagResource](https://docs.aws.amazon.com/config/latest/APIReference/API_TagResource.html)
    # and
    # [UntagResource](https://docs.aws.amazon.com/config/latest/APIReference/API_UntagResource.html)
    # to update tags after creation.
    json_operation put_config_rule, "PutConfigRule", ::AWS::ConfigService::PutConfigRuleRequest, nil, return_type: Nil,
      errors: [InsufficientPermissionsException, InvalidParameterValueException, MaxNumberOfConfigRulesExceededException, NoAvailableConfigurationRecorderException, ResourceInUseException]

    # Creates and updates the configuration aggregator with the 			selected
    # source accounts and regions. The source account can be 			individual
    # account(s) or an organization.
    #
    # `accountIds` that are passed will be replaced with existing accounts.
    # 			If you want to add additional accounts into the aggregator, call
    # `DescribeConfigurationAggregators` to get the previous accounts and
    # then append new ones.
    #
    # **Note:**
    #
    # Config should be enabled in source accounts and regions 				you want
    # to aggregate.
    #
    # If your source type is an organization, you must be signed in to the
    # management account or a registered delegated administrator and all the
    # features must be enabled in your organization. 				If the caller is a
    # management account, Config calls `EnableAwsServiceAccess` API to
    # enable integration between Config and Organizations. 				If the caller
    # is a registered delegated administrator, Config calls
    # `ListDelegatedAdministrators` API to verify whether the caller is a
    # valid delegated administrator.
    #
    # To register a delegated administrator, see [Register a Delegated
    # Administrator](https://docs.aws.amazon.com/config/latest/developerguide/set-up-aggregator-cli.html#register-a-delegated-administrator-cli)
    # in the *Config developer guide*.
    #
    # **Note:**
    #
    # **Tags are added at creation and cannot be updated with this
    # operation**
    #
    # `PutConfigurationAggregator` is an idempotent API. Subsequent requests
    # won’t create a duplicate resource if one was already created. If a
    # following request has different `tags` values, 			Config will ignore
    # these differences and treat it as an idempotent request of the
    # previous. In this case, `tags` will not be updated, even if they are
    # different.
    #
    # Use
    # [TagResource](https://docs.aws.amazon.com/config/latest/APIReference/API_TagResource.html)
    # and
    # [UntagResource](https://docs.aws.amazon.com/config/latest/APIReference/API_UntagResource.html)
    # to update tags after creation.
    json_operation put_configuration_aggregator, "PutConfigurationAggregator", ::AWS::ConfigService::PutConfigurationAggregatorRequest, ::AWS::ConfigService::PutConfigurationAggregatorResponse,
      errors: [InvalidParameterValueException, InvalidRoleException, LimitExceededException, NoAvailableOrganizationException, OrganizationAccessDeniedException, OrganizationAllFeaturesNotEnabledException]

    # Creates or updates the customer managed configuration recorder.
    #
    # You can use this operation to create a new customer managed
    # configuration recorder or to update the `roleARN` and the
    # `recordingGroup` for an existing customer managed configuration
    # recorder.
    #
    # To start the customer managed configuration recorder and begin
    # recording configuration changes for the resource types you specify,
    # 			use the
    # [StartConfigurationRecorder](https://docs.aws.amazon.com/config/latest/APIReference/API_StartConfigurationRecorder.html)
    # operation.
    #
    # For more information, see [Working with the Configuration
    # Recorder](https://docs.aws.amazon.com/config/latest/developerguide/stop-start-recorder.html)
    # in the *Config Developer Guide*.
    #
    # **Note:**
    #
    # **One customer managed configuration recorder per account per Region**
    #
    # You can create only one customer managed configuration recorder for
    # each account for each Amazon Web Services Region.
    #
    # **Default is to record all supported resource types, excluding the
    # global IAM resource types**
    #
    # If you have not specified values for the `recordingGroup` field, the
    # default for the customer managed configuration recorder is to record
    # all supported resource 				types, excluding the global IAM resource
    # types: `AWS::IAM::Group`, `AWS::IAM::Policy`, `AWS::IAM::Role`, and
    # `AWS::IAM::User`.
    #
    # **Tags are added at creation and cannot be updated**
    #
    # `PutConfigurationRecorder` is an idempotent API. Subsequent requests
    # won’t create a duplicate resource if one was already created. If a
    # following request has different tags values, 				Config will ignore
    # these differences and treat it as an idempotent request of the
    # previous. In this case, tags will not be updated, even if they are
    # different.
    #
    # Use
    # [TagResource](https://docs.aws.amazon.com/config/latest/APIReference/API_TagResource.html)
    # and
    # [UntagResource](https://docs.aws.amazon.com/config/latest/APIReference/API_UntagResource.html)
    # to update tags after creation.
    json_operation put_configuration_recorder, "PutConfigurationRecorder", ::AWS::ConfigService::PutConfigurationRecorderRequest, nil, return_type: Nil,
      errors: [InvalidConfigurationRecorderNameException, InvalidRecordingGroupException, InvalidRoleException, MaxNumberOfConfigurationRecordersExceededException, UnmodifiableEntityException, ValidationException]

    # Creates or updates a conformance pack. A conformance pack is a
    # collection of Config rules that can be easily deployed in an account
    # and a region and across an organization. 			For information on how
    # many conformance packs you can have per account, 			see [Service
    # Limits](https://docs.aws.amazon.com/config/latest/developerguide/configlimits.html)
    # in the *Config Developer Guide*.
    #
    # **Important:**
    #
    # When you use `PutConformancePack` to deploy conformance packs in your
    # account, 				the operation can create Config rules and remediation
    # actions without 				requiring `config:PutConfigRule` or
    # 					`config:PutRemediationConfigurations` permissions in your account
    # IAM 				policies.
    #
    # This API uses the `AWSServiceRoleForConfigConforms` service-linked
    # role in your 				account to create conformance pack resources. This
    # service-linked role includes the 				permissions to create Config
    # rules and remediation configurations, even 				if your account IAM
    # policies explicitly deny these actions.
    #
    # This API creates a service-linked role
    # `AWSServiceRoleForConfigConforms` in your account. 		The
    # service-linked role is created only when the role does not exist in
    # your account.
    #
    # **Note:**
    #
    # For custom conformance packs, you must specify only one of
    # `TemplateS3Uri`, `TemplateBody`, `TemplateSSMDocumentDetails`.
    #
    # For managed conformance packs, you must specify `Source`. Do not
    # specify `TemplateS3Uri`, `TemplateBody`, `TemplateSSMDocumentDetails`,
    # `DeliveryS3Bucket`, or `DeliveryS3KeyPrefix`.
    #
    # **Note:**
    #
    # **Tags are added at creation and cannot be updated with this
    # operation**
    #
    # `PutConformancePack` is an idempotent API. Subsequent requests won't
    # create a duplicate resource if one was already created. If a following
    # request has different `tags` values, 			Config will ignore these
    # differences and treat it as an idempotent request of the previous. In
    # this case, `tags` will not be updated, even if they are different.
    #
    # Use
    # [TagResource](https://docs.aws.amazon.com/config/latest/APIReference/API_TagResource.html)
    # and
    # [UntagResource](https://docs.aws.amazon.com/config/latest/APIReference/API_UntagResource.html)
    # to update tags after creation.
    json_operation put_conformance_pack, "PutConformancePack", ::AWS::ConfigService::PutConformancePackRequest, ::AWS::ConfigService::PutConformancePackResponse,
      errors: [ConformancePackTemplateValidationException, InsufficientPermissionsException, InvalidParameterValueException, MaxNumberOfConformancePacksExceededException, ResourceInUseException]

    # Creates a connector that specifies the connection between a
    # third-party cloud service provider and Config.
    #
    # A connector is required to create a service-linked configuration
    # recorder for a third-party cloud service provider using the
    # [PutThirdPartyServiceLinkedConfigurationRecorder](https://docs.aws.amazon.com/config/latest/APIReference/API_PutThirdPartyServiceLinkedConfigurationRecorder.html)
    # operation.
    #
    # This API creates a service-linked role
    # `AWSServiceRoleForConfigThirdParty` in your account. The
    # service-linked role is created only when the role does not exist in
    # your account.
    #
    # **Note:**
    #
    # **Connectors cannot be updated**
    #
    # To update the connector configuration, you must delete all associated
    # configuration recorders, delete the connector, and recreate it with
    # the updated configuration.
    #
    # **Note:**
    #
    # **Tags are added at creation and cannot be updated with this
    # operation**
    #
    # Use
    # [TagResource](https://docs.aws.amazon.com/config/latest/APIReference/API_TagResource.html)
    # and
    # [UntagResource](https://docs.aws.amazon.com/config/latest/APIReference/API_UntagResource.html)
    # to update tags after creation.
    json_operation put_connector, "PutConnector", ::AWS::ConfigService::PutConnectorRequest, ::AWS::ConfigService::PutConnectorResponse,
      errors: [ConflictException, InsufficientPermissionsException, MaxNumberOfConnectorsExceededException, ValidationException]

    # Creates or updates a delivery channel to deliver configuration
    # 			information and other compliance information.
    #
    # You can use this operation to create a new delivery channel or to
    # update the Amazon S3 bucket and the 			Amazon SNS topic of an existing
    # delivery channel.
    #
    # For more information, see [Working with the Delivery
    # Channel](https://docs.aws.amazon.com/config/latest/developerguide/manage-delivery-channel.html)
    # in the *Config Developer Guide.*
    #
    # **Note:**
    #
    # **One delivery channel per account per Region**
    #
    # You can have only one delivery channel for each account for each
    # Amazon Web Services Region.
    json_operation put_delivery_channel, "PutDeliveryChannel", ::AWS::ConfigService::PutDeliveryChannelRequest, nil, return_type: Nil,
      errors: [InsufficientDeliveryPolicyException, InvalidDeliveryChannelNameException, InvalidS3KeyPrefixException, InvalidS3KmsKeyArnException, InvalidSNSTopicARNException, MaxNumberOfDeliveryChannelsExceededException, NoAvailableConfigurationRecorderException, NoSuchBucketException]

    # Used by an Lambda function to deliver evaluation results to 			Config.
    # This operation is required in every Lambda function 			that is invoked
    # by an Config rule.
    json_operation put_evaluations, "PutEvaluations", ::AWS::ConfigService::PutEvaluationsRequest, ::AWS::ConfigService::PutEvaluationsResponse,
      errors: [InvalidParameterValueException, InvalidResultTokenException, NoSuchConfigRuleException]

    # Add or updates the evaluations for process checks. 			This API checks
    # if the rule is a process check when the name of the Config rule is
    # provided.
    json_operation put_external_evaluation, "PutExternalEvaluation", ::AWS::ConfigService::PutExternalEvaluationRequest, ::AWS::ConfigService::PutExternalEvaluationResponse,
      errors: [InvalidParameterValueException, NoSuchConfigRuleException]

    # Adds or updates an Config rule for your entire organization to
    # evaluate if your Amazon Web Services resources comply with your
    # 			desired configurations. For information on how many organization
    # Config rules you can have per account, 			see [Service
    # Limits](https://docs.aws.amazon.com/config/latest/developerguide/configlimits.html)
    # in the *Config Developer Guide*.
    #
    # Only a management account and a delegated administrator can create or
    # update an organization Config rule. 		When calling this API with a
    # delegated administrator, you must ensure Organizations
    # 		`ListDelegatedAdministrator` permissions are added. An organization
    # can have up to 3 delegated administrators.
    #
    # This API enables organization service access through the
    # `EnableAWSServiceAccess` action and creates a service-linked 			role
    # `AWSServiceRoleForConfigMultiAccountSetup` in the management or
    # delegated administrator account of your organization. 			The
    # service-linked role is created only when the role does not exist in
    # the caller account. 			Config verifies the existence of role with
    # `GetRole` action.
    #
    # To use this API with delegated administrator, register a delegated
    # administrator by calling Amazon Web Services Organization
    # 			`register-delegated-administrator` for
    # `config-multiaccountsetup.amazonaws.com`.
    #
    # There are two types of rules: *Config Managed Rules* and *Config
    # Custom Rules*. 			You can use `PutOrganizationConfigRule` to create
    # both Config Managed Rules and Config Custom Rules.
    #
    # Config Managed Rules are predefined, 			customizable rules created by
    # Config. For a list of managed rules, see 			[List of Config
    # 				Managed
    # Rules](https://docs.aws.amazon.com/config/latest/developerguide/managed-rules-by-aws-config.html).
    # If you are adding an Config managed rule, you must specify the rule's
    # identifier for the `RuleIdentifier` key.
    #
    # Config Custom Rules are rules that you create from scratch. There are
    # two ways to create Config custom rules: with Lambda functions
    # 			([Lambda Developer
    # Guide](https://docs.aws.amazon.com/config/latest/developerguide/gettingstarted-concepts.html#gettingstarted-concepts-function))
    # and with Guard ([Guard GitHub
    # 					Repository](https://github.com/aws-cloudformation/cloudformation-guard)),
    # a policy-as-code language.
    #
    # 			Config custom rules created with Lambda 			are called *Config
    # Custom Lambda Rules* and Config custom rules created with 			Guard are
    # called *Config Custom Policy Rules*.
    #
    # If you are adding a new Config Custom Lambda rule, you first need to
    # create an Lambda function in the management account or a delegated
    # 		administrator that the rule invokes to evaluate your resources. You
    # also need to create an IAM role in the managed account that can be
    # assumed by the Lambda function. 		When you use
    # `PutOrganizationConfigRule` to add a Custom Lambda rule to Config, you
    # must 			specify the Amazon Resource Name (ARN) that Lambda assigns to
    # the function.
    #
    # **Note:**
    #
    # Prerequisite: Ensure you call `EnableAllFeatures` API to enable all
    # features in an organization.
    #
    # Make sure to specify one of either
    # `OrganizationCustomPolicyRuleMetadata` for Custom Policy rules,
    # `OrganizationCustomRuleMetadata` for Custom Lambda rules, or
    # `OrganizationManagedRuleMetadata` for managed rules.
    json_operation put_organization_config_rule, "PutOrganizationConfigRule", ::AWS::ConfigService::PutOrganizationConfigRuleRequest, ::AWS::ConfigService::PutOrganizationConfigRuleResponse,
      errors: [InsufficientPermissionsException, InvalidParameterValueException, MaxNumberOfOrganizationConfigRulesExceededException, NoAvailableOrganizationException, OrganizationAccessDeniedException, OrganizationAllFeaturesNotEnabledException, ResourceInUseException, ValidationException]

    # Deploys conformance packs across member accounts in an Amazon Web
    # Services Organization. For information on how many organization
    # conformance packs and how many Config rules you can have per account,
    # 			see [Service
    # Limits](https://docs.aws.amazon.com/config/latest/developerguide/configlimits.html)
    # in the *Config Developer Guide*.
    #
    # Only a management account and a delegated administrator can call this
    # API. 			When calling this API with a delegated administrator, you must
    # ensure Organizations 			`ListDelegatedAdministrator` permissions are
    # added. An organization can have up to 3 delegated administrators.
    #
    # **Important:**
    #
    # When you use `PutOrganizationConformancePack` to deploy conformance
    # packs across 				member accounts, the operation can create Config
    # rules and remediation 				actions without requiring
    # `config:PutConfigRule` or 					`config:PutRemediationConfigurations`
    # permissions in member account 				IAM policies.
    #
    # This API uses the `AWSServiceRoleForConfigConforms` service-linked
    # role in each 				member account to create conformance pack resources.
    # This service-linked role 				includes the permissions to create Config
    # rules and remediation 				configurations, even if member account IAM
    # policies explicitly deny these 				actions.
    #
    # This API enables organization service access for
    # `config-multiaccountsetup.amazonaws.com` 			through the
    # `EnableAWSServiceAccess` action and creates a 			service-linked role
    # `AWSServiceRoleForConfigMultiAccountSetup` in the management or
    # delegated administrator account of your organization. 			The
    # service-linked role is created only when the role does not exist in
    # the caller account. 			To use this API with delegated administrator,
    # register a delegated administrator by calling Amazon Web Services
    # Organization 			`register-delegate-admin` for
    # `config-multiaccountsetup.amazonaws.com`.
    #
    # **Note:**
    #
    # Prerequisite: Ensure you call `EnableAllFeatures` API to enable all
    # features in an organization.
    #
    # You must specify either the `TemplateS3Uri` or the `TemplateBody`
    # parameter, but not both. 			If you provide both Config uses the
    # `TemplateS3Uri` parameter and ignores the `TemplateBody` parameter.
    #
    # Config sets the state of a conformance pack to CREATE_IN_PROGRESS and
    # UPDATE_IN_PROGRESS until the conformance pack is created or updated.
    # 				You cannot update a conformance pack while it is in this state.
    json_operation put_organization_conformance_pack, "PutOrganizationConformancePack", ::AWS::ConfigService::PutOrganizationConformancePackRequest, ::AWS::ConfigService::PutOrganizationConformancePackResponse,
      errors: [InsufficientPermissionsException, MaxNumberOfOrganizationConformancePacksExceededException, NoAvailableOrganizationException, OrganizationAccessDeniedException, OrganizationAllFeaturesNotEnabledException, OrganizationConformancePackTemplateValidationException, ResourceInUseException, ValidationException]

    # Adds or updates the remediation configuration with a specific Config
    # rule with the 			selected target or action. 			The API creates the
    # `RemediationConfiguration` object for the Config rule. 		The Config
    # rule must already exist for you to add a remediation configuration.
    # 		The target (SSM document) must exist and have permissions to use the
    # target.
    #
    # **Note:**
    #
    # **Be aware of backward incompatible changes**
    #
    # If you make backward incompatible changes to the SSM document, 			you
    # must call this again to ensure the remediations can run.
    #
    # This API does not support adding remediation configurations for
    # service-linked Config Rules such as Organization Config rules, 				the
    # rules deployed by conformance packs, and rules deployed by Amazon Web
    # Services Security Hub.
    #
    # **Note:**
    #
    # **Required fields**
    #
    # For manual remediation configuration, you need to provide a value for
    # `automationAssumeRole` or use a value in the `assumeRole`field to
    # remediate your resources. The SSM automation document can use either
    # as long as it maps to a valid parameter.
    #
    # However, for automatic remediation configuration, the only valid
    # `assumeRole` field value is `AutomationAssumeRole` and you need to
    # provide a value for `AutomationAssumeRole` to remediate your
    # resources.
    #
    # **Note:**
    #
    # **Auto remediation can be initiated even for compliant resources**
    #
    # If you enable auto remediation for a specific Config rule using the
    # [PutRemediationConfigurations](https://docs.aws.amazon.com/config/latest/APIReference/emAPI_PutRemediationConfigurations.html)
    # API or the Config console, 				it initiates the remediation process
    # for all non-compliant resources for that specific rule. 				The auto
    # remediation process relies on the compliance data snapshot which is
    # captured on a periodic basis. 				Any non-compliant resource that is
    # updated between the snapshot schedule will continue to be remediated
    # based on the last known compliance data snapshot.
    #
    # This means that in some cases auto remediation can be initiated even
    # for compliant resources, since the bootstrap processor uses a database
    # that can have stale evaluation results based on the last known
    # compliance data snapshot.
    json_operation put_remediation_configurations, "PutRemediationConfigurations", ::AWS::ConfigService::PutRemediationConfigurationsRequest, ::AWS::ConfigService::PutRemediationConfigurationsResponse,
      errors: [InsufficientPermissionsException, InvalidParameterValueException]

    # A remediation exception is when a specified resource is no longer
    # considered for auto-remediation. 			This API adds a new exception or
    # updates an existing exception for a specified resource with a
    # specified Config rule.
    #
    # **Note:**
    #
    # **Exceptions block auto remediation**
    #
    # Config generates a remediation exception when a problem occurs running
    # a remediation action for a specified resource. 			Remediation
    # exceptions blocks auto-remediation until the exception is cleared.
    #
    # **Note:**
    #
    # **Manual remediation is recommended when placing an exception**
    #
    # When placing an exception on an Amazon Web Services resource, it is
    # recommended that remediation is set as manual remediation until 			the
    # given Config rule for the specified resource evaluates the resource as
    # `NON_COMPLIANT`. 			Once the resource has been evaluated as
    # `NON_COMPLIANT`, you can add remediation exceptions and change the
    # remediation type back from Manual to Auto if you want to use
    # auto-remediation. 			Otherwise, using auto-remediation before a
    # `NON_COMPLIANT` evaluation result can delete resources before the
    # exception is applied.
    #
    # **Note:**
    #
    # **Exceptions can only be performed on non-compliant resources**
    #
    # Placing an exception can only be performed on resources that are
    # `NON_COMPLIANT`. 			If you use this API for `COMPLIANT` resources or
    # resources that are `NOT_APPLICABLE`, a remediation exception will not
    # be generated. 			For more information on the conditions that initiate
    # the possible Config evaluation results, 			see [Concepts | Config
    # Rules](https://docs.aws.amazon.com/config/latest/developerguide/config-concepts.html#aws-config-rules)
    # in the *Config Developer Guide*.
    #
    # **Note:**
    #
    # **Exceptions cannot be placed on service-linked remediation actions**
    #
    # You cannot place an exception on service-linked remediation actions,
    # such as remediation actions put by an organizational conformance pack.
    #
    # **Note:**
    #
    # **Auto remediation can be initiated even for compliant resources**
    #
    # If you enable auto remediation for a specific Config rule using the
    # [PutRemediationConfigurations](https://docs.aws.amazon.com/config/latest/APIReference/emAPI_PutRemediationConfigurations.html)
    # API or the Config console, 				it initiates the remediation process
    # for all non-compliant resources for that specific rule. 				The auto
    # remediation process relies on the compliance data snapshot which is
    # captured on a periodic basis. 				Any non-compliant resource that is
    # updated between the snapshot schedule will continue to be remediated
    # based on the last known compliance data snapshot.
    #
    # This means that in some cases auto remediation can be initiated even
    # for compliant resources, since the bootstrap processor uses a database
    # that can have stale evaluation results based on the last known
    # compliance data snapshot.
    json_operation put_remediation_exceptions, "PutRemediationExceptions", ::AWS::ConfigService::PutRemediationExceptionsRequest, ::AWS::ConfigService::PutRemediationExceptionsResponse,
      errors: [InsufficientPermissionsException, InvalidParameterValueException]

    # Records the configuration state for the resource provided in the
    # request.
    #
    # 			The configuration state of a resource is represented in Config as
    # Configuration Items. 			Once this API records the configuration item,
    # you can retrieve the list of configuration items for the custom
    # resource type using existing Config APIs.
    #
    # **Note:**
    #
    # The custom resource type must be registered with CloudFormation. This
    # API accepts the configuration item registered with CloudFormation.
    #
    # When you call this API, Config only stores configuration state of the
    # resource provided in the request. This API does not change or
    # remediate the configuration of the resource.
    #
    # Write-only schema properites are not recorded as part of the published
    # configuration item.
    json_operation put_resource_config, "PutResourceConfig", ::AWS::ConfigService::PutResourceConfigRequest, nil, return_type: Nil,
      errors: [InsufficientPermissionsException, MaxActiveResourcesExceededException, NoRunningConfigurationRecorderException, ValidationException]

    # Creates and updates the retention configuration with details 			about
    # retention period (number of days) that Config stores your
    # 			historical information. The API creates the
    # 				`RetentionConfiguration` object and names the object 			as
    # **default**. When you have a 				`RetentionConfiguration` object named
    # **default**, calling the API modifies the 			default object.
    #
    # **Note:**
    #
    # Currently, Config supports only one retention 				configuration per
    # region in your account.
    json_operation put_retention_configuration, "PutRetentionConfiguration", ::AWS::ConfigService::PutRetentionConfigurationRequest, ::AWS::ConfigService::PutRetentionConfigurationResponse,
      errors: [InvalidParameterValueException, MaxNumberOfRetentionConfigurationsExceededException]

    # Creates a service-linked configuration recorder that is linked to a
    # specific Amazon Web Services service based on the `ServicePrincipal`
    # you specify.
    #
    # The configuration recorder's `name`, `recordingGroup`,
    # `recordingMode`, and `recordingScope` is set by the service that is
    # linked to the configuration recorder.
    #
    # For more information and a list of supported services/service
    # principals, see [Working with the Configuration
    # Recorder](https://docs.aws.amazon.com/config/latest/developerguide/stop-start-recorder.html)
    # in the *Config Developer Guide*.
    #
    # This API creates a service-linked role `AWSServiceRoleForConfig` in
    # your account. The service-linked role is created only when the role
    # does not exist in your account.
    #
    # **Note:**
    #
    # **The recording scope determines if you receive configuration items**
    #
    # The recording scope is set by the service that is linked to the
    # configuration recorder and determines whether you receive
    # configuration items (CIs) in the delivery channel. If the recording
    # scope is internal, you will not receive CIs in the delivery channel.
    #
    # **Tags are added at creation and cannot be updated with this
    # operation**
    #
    # Use
    # [TagResource](https://docs.aws.amazon.com/config/latest/APIReference/API_TagResource.html)
    # and
    # [UntagResource](https://docs.aws.amazon.com/config/latest/APIReference/API_UntagResource.html)
    # to update tags after creation.
    json_operation put_service_linked_configuration_recorder, "PutServiceLinkedConfigurationRecorder", ::AWS::ConfigService::PutServiceLinkedConfigurationRecorderRequest, ::AWS::ConfigService::PutServiceLinkedConfigurationRecorderResponse,
      errors: [ConflictException, InsufficientPermissionsException, LimitExceededException, ValidationException]

    # Saves a new query or updates an existing saved query. The `QueryName`
    # must be unique for a single Amazon Web Services account and a single
    # Amazon Web Services Region. 			You can create upto 300 queries in a
    # single Amazon Web Services account and a single Amazon Web Services
    # Region.
    #
    # **Note:**
    #
    # **Tags are added at creation and cannot be updated**
    #
    # `PutStoredQuery` is an idempotent API. Subsequent requests won’t
    # create a duplicate resource if one was already created. If a following
    # request has different `tags` values, 			Config will ignore these
    # differences and treat it as an idempotent request of the previous. In
    # this case, `tags` will not be updated, even if they are different.
    json_operation put_stored_query, "PutStoredQuery", ::AWS::ConfigService::PutStoredQueryRequest, ::AWS::ConfigService::PutStoredQueryResponse,
      errors: [ResourceConcurrentModificationException, TooManyTagsException, ValidationException]

    # Creates or updates a service-linked configuration recorder that is
    # linked to a third-party cloud service provider based on the
    # `ConnectorArn` you specify.
    #
    # The configuration recorder's `name`, `recordingGroup`,
    # `recordingMode`, and `recordingScope` is set by the service that is
    # linked to the configuration recorder.
    #
    # If a service-linked configuration recorder already exists for the
    # specified service principal and connector, calling this operation
    # again updates the `ScopeConfiguration`.
    #
    # **Note:**
    #
    # **This operation can only be called by the Amazon Web Services service
    # linked to the configuration recorder**
    #
    # Customers cannot call this operation directly. Only the linked Amazon
    # Web Services service can create or update the service-linked
    # configuration recorder.
    #
    # **Note:**
    #
    # **Tags are added at creation and cannot be updated with this
    # operation**
    #
    # Use
    # [TagResource](https://docs.aws.amazon.com/config/latest/APIReference/API_TagResource.html)
    # and
    # [UntagResource](https://docs.aws.amazon.com/config/latest/APIReference/API_UntagResource.html)
    # to update tags after creation.
    json_operation put_third_party_service_linked_configuration_recorder, "PutThirdPartyServiceLinkedConfigurationRecorder", ::AWS::ConfigService::PutThirdPartyServiceLinkedConfigurationRecorderRequest, ::AWS::ConfigService::PutThirdPartyServiceLinkedConfigurationRecorderResponse,
      errors: [ConflictException, InsufficientPermissionsException, ValidationException]

    # Accepts a structured query language (SQL) SELECT command and an
    # aggregator to query configuration state of Amazon Web Services
    # resources across multiple accounts and regions, 			performs the
    # corresponding search, and returns resource configurations matching the
    # properties.
    #
    # For more information about query components, see the 			[Query
    # Components](https://docs.aws.amazon.com/config/latest/developerguide/query-components.html)
    # section in the *Config Developer Guide*.
    #
    # **Note:**
    #
    # If you run an aggregation query (i.e., using `GROUP BY` or using
    # aggregate functions such as `COUNT`; e.g., `SELECT resourceId,
    # COUNT(*) WHERE resourceType = 'AWS::IAM::Role' GROUP BY resourceId`)
    # 				and do not specify the `MaxResults` or the `Limit` query
    # parameters, the default page size is set to 500.
    #
    # If you run a non-aggregation query (i.e., not using `GROUP BY` or
    # aggregate function; e.g., `SELECT * WHERE resourceType =
    # 'AWS::IAM::Role'`) 				and do not specify the `MaxResults` or the
    # `Limit` query parameters, the default page size is set to 25.
    json_operation select_aggregate_resource_config, "SelectAggregateResourceConfig", ::AWS::ConfigService::SelectAggregateResourceConfigRequest, ::AWS::ConfigService::SelectAggregateResourceConfigResponse,
      errors: [InvalidExpressionException, InvalidLimitException, InvalidNextTokenException, NoSuchConfigurationAggregatorException]

    # Accepts a structured query language (SQL) `SELECT` command, performs
    # the corresponding search, and returns resource configurations matching
    # the properties.
    #
    # For more information about query components, see the 			[Query
    # Components](https://docs.aws.amazon.com/config/latest/developerguide/query-components.html)
    # section in the *Config Developer Guide*.
    json_operation select_resource_config, "SelectResourceConfig", ::AWS::ConfigService::SelectResourceConfigRequest, ::AWS::ConfigService::SelectResourceConfigResponse,
      errors: [InvalidExpressionException, InvalidLimitException, InvalidNextTokenException]

    # Runs an on-demand evaluation for the specified Config rules 			against
    # the last known configuration state of the resources. Use
    # 				`StartConfigRulesEvaluation` when you want to test 			that a rule
    # you updated is working as expected. 				`StartConfigRulesEvaluation`
    # does not re-record the 			latest configuration state for your
    # resources. It re-runs an 			evaluation against the last known state of
    # your resources.
    #
    # You can specify up to 25 Config rules per request.
    #
    # An existing `StartConfigRulesEvaluation` call for 			the specified
    # rules must complete before you can call the API again. 			If you chose
    # to have Config stream to an Amazon SNS topic, you 			will receive a
    # `ConfigRuleEvaluationStarted` notification 			when the evaluation
    # starts.
    #
    # **Note:**
    #
    # You don't need to call the 					`StartConfigRulesEvaluation` API to
    # run an 				evaluation for a new rule. When you create a rule, Config
    # 				evaluates your resources against the rule automatically.
    #
    # The `StartConfigRulesEvaluation` API is useful if 			you want to run
    # on-demand evaluations, such as the following 			example:
    #
    # - You have a custom rule that evaluates your IAM resources every 24
    #   hours.
    # - You update your Lambda function to add additional conditions to your
    #   rule.
    # - Instead of waiting for the next periodic evaluation, you call the
    #   `StartConfigRulesEvaluation` API.
    # - Config invokes your Lambda function and evaluates your IAM
    #   resources.
    # - Your custom rule will still run periodic evaluations every 24 hours.
    json_operation start_config_rules_evaluation, "StartConfigRulesEvaluation", ::AWS::ConfigService::StartConfigRulesEvaluationRequest, ::AWS::ConfigService::StartConfigRulesEvaluationResponse,
      errors: [InvalidParameterValueException, LimitExceededException, NoSuchConfigRuleException, ResourceInUseException]

    # Starts the customer managed configuration recorder. The customer
    # managed configuration recorder will begin recording configuration
    # changes for the resource types you specify.
    #
    # You must have created a delivery channel to 			successfully start the
    # customer managed configuration recorder. You can use the
    # [PutDeliveryChannel](https://docs.aws.amazon.com/config/latest/APIReference/API_PutDeliveryChannel.html)
    # operation to create a delivery channel.
    json_operation start_configuration_recorder, "StartConfigurationRecorder", ::AWS::ConfigService::StartConfigurationRecorderRequest, nil, return_type: Nil,
      errors: [NoAvailableDeliveryChannelException, NoSuchConfigurationRecorderException, UnmodifiableEntityException]

    # Runs an on-demand remediation for the specified Config rules against
    # the last known remediation configuration. It runs an execution against
    # the current state of your resources. Remediation execution is
    # asynchronous.
    #
    # You can specify up to 100 resource keys per request. An existing
    # StartRemediationExecution call for the specified resource keys must
    # complete before you can call the API again.
    json_operation start_remediation_execution, "StartRemediationExecution", ::AWS::ConfigService::StartRemediationExecutionRequest, ::AWS::ConfigService::StartRemediationExecutionResponse,
      errors: [InsufficientPermissionsException, InvalidParameterValueException, NoSuchRemediationConfigurationException]

    # Runs an on-demand evaluation for the specified resource to determine
    # whether the resource details will comply with configured Config rules.
    # 			You can also use it for evaluation purposes. Config recommends
    # using an evaluation context. It runs an execution against the resource
    # details with all 			of the Config rules in your account that match
    # with the specified proactive mode and resource type.
    #
    # **Note:**
    #
    # Ensure you have the `cloudformation:DescribeType` role setup to
    # validate the resource type schema.
    #
    # You can find the 				[Resource type
    # schema](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-schema.html)
    # in "*Amazon Web Services public extensions*" within the CloudFormation
    # registry or with the following CLI commmand: 			`aws cloudformation
    # describe-type --type-name "AWS::S3::Bucket" --type RESOURCE`.
    #
    # For more information, see [Managing extensions through the
    # CloudFormation
    # registry](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry.html#registry-view)
    # 			and [Amazon Web Services resource and property types
    # reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html)
    # in the CloudFormation User Guide.
    json_operation start_resource_evaluation, "StartResourceEvaluation", ::AWS::ConfigService::StartResourceEvaluationRequest, ::AWS::ConfigService::StartResourceEvaluationResponse,
      errors: [IdempotentParameterMismatch, InvalidParameterValueException]

    # Stops the customer managed configuration recorder. The customer
    # managed configuration recorder will stop recording configuration
    # changes for the resource types you have specified.
    json_operation stop_configuration_recorder, "StopConfigurationRecorder", ::AWS::ConfigService::StopConfigurationRecorderRequest, nil, return_type: Nil,
      errors: [NoSuchConfigurationRecorderException, UnmodifiableEntityException]

    # Associates the specified tags to a resource with the specified
    # `ResourceArn`. If existing tags on a resource are not specified in the
    # request parameters, they are not changed. 			If existing tags are
    # specified, however, then their values will be updated. When a resource
    # is deleted, the tags associated with that resource are deleted as
    # well.
    json_operation tag_resource, "TagResource", ::AWS::ConfigService::TagResourceRequest, nil, return_type: Nil,
      errors: [ResourceNotFoundException, TooManyTagsException, ValidationException]

    # Deletes specified tags from a resource.
    json_operation untag_resource, "UntagResource", ::AWS::ConfigService::UntagResourceRequest, nil, return_type: Nil,
      errors: [ResourceNotFoundException, ValidationException]

    def describe_aggregate_compliance_by_config_rules_pages(input : DescribeAggregateComplianceByConfigRulesRequest) : ::Iterator(DescribeAggregateComplianceByConfigRulesResponse)
      Paginators::DescribeAggregateComplianceByConfigRules.new(self, input)
    end

    define_kwargs_overload(:describe_aggregate_compliance_by_config_rules_pages, DescribeAggregateComplianceByConfigRulesRequest, ::Iterator(DescribeAggregateComplianceByConfigRulesResponse))

    def describe_aggregate_compliance_by_config_rules_each_item(input : DescribeAggregateComplianceByConfigRulesRequest) : ::Iterator(AggregateComplianceByConfigRule)
      describe_aggregate_compliance_by_config_rules_pages(input).flat_map do |page|
        page.aggregate_compliance_by_config_rules || ::Array(AggregateComplianceByConfigRule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_aggregate_compliance_by_config_rules_each_item, DescribeAggregateComplianceByConfigRulesRequest, ::Iterator(AggregateComplianceByConfigRule))

    def describe_aggregate_compliance_by_conformance_packs_pages(input : DescribeAggregateComplianceByConformancePacksRequest) : ::Iterator(DescribeAggregateComplianceByConformancePacksResponse)
      Paginators::DescribeAggregateComplianceByConformancePacks.new(self, input)
    end

    define_kwargs_overload(:describe_aggregate_compliance_by_conformance_packs_pages, DescribeAggregateComplianceByConformancePacksRequest, ::Iterator(DescribeAggregateComplianceByConformancePacksResponse))

    def describe_aggregate_compliance_by_conformance_packs_each_item(input : DescribeAggregateComplianceByConformancePacksRequest) : ::Iterator(AggregateComplianceByConformancePack)
      describe_aggregate_compliance_by_conformance_packs_pages(input).flat_map do |page|
        page.aggregate_compliance_by_conformance_packs || ::Array(AggregateComplianceByConformancePack?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_aggregate_compliance_by_conformance_packs_each_item, DescribeAggregateComplianceByConformancePacksRequest, ::Iterator(AggregateComplianceByConformancePack))

    def describe_aggregation_authorizations_pages(input : DescribeAggregationAuthorizationsRequest) : ::Iterator(DescribeAggregationAuthorizationsResponse)
      Paginators::DescribeAggregationAuthorizations.new(self, input)
    end

    define_kwargs_overload(:describe_aggregation_authorizations_pages, DescribeAggregationAuthorizationsRequest, ::Iterator(DescribeAggregationAuthorizationsResponse))

    def describe_aggregation_authorizations_each_item(input : DescribeAggregationAuthorizationsRequest) : ::Iterator(AggregationAuthorization)
      describe_aggregation_authorizations_pages(input).flat_map do |page|
        page.aggregation_authorizations || ::Array(AggregationAuthorization?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_aggregation_authorizations_each_item, DescribeAggregationAuthorizationsRequest, ::Iterator(AggregationAuthorization))

    def describe_compliance_by_config_rule_pages(input : DescribeComplianceByConfigRuleRequest) : ::Iterator(DescribeComplianceByConfigRuleResponse)
      Paginators::DescribeComplianceByConfigRule.new(self, input)
    end

    define_kwargs_overload(:describe_compliance_by_config_rule_pages, DescribeComplianceByConfigRuleRequest, ::Iterator(DescribeComplianceByConfigRuleResponse))

    def describe_compliance_by_config_rule_each_item(input : DescribeComplianceByConfigRuleRequest) : ::Iterator(ComplianceByConfigRule)
      describe_compliance_by_config_rule_pages(input).flat_map do |page|
        page.compliance_by_config_rules || ::Array(ComplianceByConfigRule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_compliance_by_config_rule_each_item, DescribeComplianceByConfigRuleRequest, ::Iterator(ComplianceByConfigRule))

    def describe_compliance_by_resource_pages(input : DescribeComplianceByResourceRequest) : ::Iterator(DescribeComplianceByResourceResponse)
      Paginators::DescribeComplianceByResource.new(self, input)
    end

    define_kwargs_overload(:describe_compliance_by_resource_pages, DescribeComplianceByResourceRequest, ::Iterator(DescribeComplianceByResourceResponse))

    def describe_compliance_by_resource_each_item(input : DescribeComplianceByResourceRequest) : ::Iterator(ComplianceByResource)
      describe_compliance_by_resource_pages(input).flat_map do |page|
        page.compliance_by_resources || ::Array(ComplianceByResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_compliance_by_resource_each_item, DescribeComplianceByResourceRequest, ::Iterator(ComplianceByResource))

    def describe_config_rule_evaluation_status_pages(input : DescribeConfigRuleEvaluationStatusRequest) : ::Iterator(DescribeConfigRuleEvaluationStatusResponse)
      Paginators::DescribeConfigRuleEvaluationStatus.new(self, input)
    end

    define_kwargs_overload(:describe_config_rule_evaluation_status_pages, DescribeConfigRuleEvaluationStatusRequest, ::Iterator(DescribeConfigRuleEvaluationStatusResponse))

    def describe_config_rule_evaluation_status_each_item(input : DescribeConfigRuleEvaluationStatusRequest) : ::Iterator(ConfigRuleEvaluationStatus)
      describe_config_rule_evaluation_status_pages(input).flat_map do |page|
        page.config_rules_evaluation_status || ::Array(ConfigRuleEvaluationStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_config_rule_evaluation_status_each_item, DescribeConfigRuleEvaluationStatusRequest, ::Iterator(ConfigRuleEvaluationStatus))

    def describe_config_rules_pages(input : DescribeConfigRulesRequest) : ::Iterator(DescribeConfigRulesResponse)
      Paginators::DescribeConfigRules.new(self, input)
    end

    define_kwargs_overload(:describe_config_rules_pages, DescribeConfigRulesRequest, ::Iterator(DescribeConfigRulesResponse))

    def describe_config_rules_each_item(input : DescribeConfigRulesRequest) : ::Iterator(ConfigRule)
      describe_config_rules_pages(input).flat_map do |page|
        page.config_rules || ::Array(ConfigRule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_config_rules_each_item, DescribeConfigRulesRequest, ::Iterator(ConfigRule))

    def describe_configuration_aggregators_pages(input : DescribeConfigurationAggregatorsRequest) : ::Iterator(DescribeConfigurationAggregatorsResponse)
      Paginators::DescribeConfigurationAggregators.new(self, input)
    end

    define_kwargs_overload(:describe_configuration_aggregators_pages, DescribeConfigurationAggregatorsRequest, ::Iterator(DescribeConfigurationAggregatorsResponse))

    def describe_configuration_aggregators_each_item(input : DescribeConfigurationAggregatorsRequest) : ::Iterator(ConfigurationAggregator)
      describe_configuration_aggregators_pages(input).flat_map do |page|
        page.configuration_aggregators || ::Array(ConfigurationAggregator?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_configuration_aggregators_each_item, DescribeConfigurationAggregatorsRequest, ::Iterator(ConfigurationAggregator))

    def describe_configuration_aggregator_sources_status_pages(input : DescribeConfigurationAggregatorSourcesStatusRequest) : ::Iterator(DescribeConfigurationAggregatorSourcesStatusResponse)
      Paginators::DescribeConfigurationAggregatorSourcesStatus.new(self, input)
    end

    define_kwargs_overload(:describe_configuration_aggregator_sources_status_pages, DescribeConfigurationAggregatorSourcesStatusRequest, ::Iterator(DescribeConfigurationAggregatorSourcesStatusResponse))

    def describe_configuration_aggregator_sources_status_each_item(input : DescribeConfigurationAggregatorSourcesStatusRequest) : ::Iterator(AggregatedSourceStatus)
      describe_configuration_aggregator_sources_status_pages(input).flat_map do |page|
        page.aggregated_source_status_list || ::Array(AggregatedSourceStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_configuration_aggregator_sources_status_each_item, DescribeConfigurationAggregatorSourcesStatusRequest, ::Iterator(AggregatedSourceStatus))

    def describe_conformance_pack_compliance_pages(input : DescribeConformancePackComplianceRequest) : ::Iterator(DescribeConformancePackComplianceResponse)
      Paginators::DescribeConformancePackCompliance.new(self, input)
    end

    define_kwargs_overload(:describe_conformance_pack_compliance_pages, DescribeConformancePackComplianceRequest, ::Iterator(DescribeConformancePackComplianceResponse))

    def describe_conformance_pack_compliance_each_item(input : DescribeConformancePackComplianceRequest) : ::Iterator(ConformancePackRuleCompliance)
      describe_conformance_pack_compliance_pages(input).flat_map do |page|
        page.conformance_pack_rule_compliance_list || ::Array(ConformancePackRuleCompliance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_conformance_pack_compliance_each_item, DescribeConformancePackComplianceRequest, ::Iterator(ConformancePackRuleCompliance))

    def describe_conformance_packs_pages(input : DescribeConformancePacksRequest) : ::Iterator(DescribeConformancePacksResponse)
      Paginators::DescribeConformancePacks.new(self, input)
    end

    define_kwargs_overload(:describe_conformance_packs_pages, DescribeConformancePacksRequest, ::Iterator(DescribeConformancePacksResponse))

    def describe_conformance_packs_each_item(input : DescribeConformancePacksRequest) : ::Iterator(ConformancePackDetail)
      describe_conformance_packs_pages(input).flat_map do |page|
        page.conformance_pack_details || ::Array(ConformancePackDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_conformance_packs_each_item, DescribeConformancePacksRequest, ::Iterator(ConformancePackDetail))

    def describe_conformance_pack_status_pages(input : DescribeConformancePackStatusRequest) : ::Iterator(DescribeConformancePackStatusResponse)
      Paginators::DescribeConformancePackStatus.new(self, input)
    end

    define_kwargs_overload(:describe_conformance_pack_status_pages, DescribeConformancePackStatusRequest, ::Iterator(DescribeConformancePackStatusResponse))

    def describe_conformance_pack_status_each_item(input : DescribeConformancePackStatusRequest) : ::Iterator(ConformancePackStatusDetail)
      describe_conformance_pack_status_pages(input).flat_map do |page|
        page.conformance_pack_status_details || ::Array(ConformancePackStatusDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_conformance_pack_status_each_item, DescribeConformancePackStatusRequest, ::Iterator(ConformancePackStatusDetail))

    def describe_organization_config_rules_pages(input : DescribeOrganizationConfigRulesRequest) : ::Iterator(DescribeOrganizationConfigRulesResponse)
      Paginators::DescribeOrganizationConfigRules.new(self, input)
    end

    define_kwargs_overload(:describe_organization_config_rules_pages, DescribeOrganizationConfigRulesRequest, ::Iterator(DescribeOrganizationConfigRulesResponse))

    def describe_organization_config_rules_each_item(input : DescribeOrganizationConfigRulesRequest) : ::Iterator(OrganizationConfigRule)
      describe_organization_config_rules_pages(input).flat_map do |page|
        page.organization_config_rules || ::Array(OrganizationConfigRule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_organization_config_rules_each_item, DescribeOrganizationConfigRulesRequest, ::Iterator(OrganizationConfigRule))

    def describe_organization_config_rule_statuses_pages(input : DescribeOrganizationConfigRuleStatusesRequest) : ::Iterator(DescribeOrganizationConfigRuleStatusesResponse)
      Paginators::DescribeOrganizationConfigRuleStatuses.new(self, input)
    end

    define_kwargs_overload(:describe_organization_config_rule_statuses_pages, DescribeOrganizationConfigRuleStatusesRequest, ::Iterator(DescribeOrganizationConfigRuleStatusesResponse))

    def describe_organization_config_rule_statuses_each_item(input : DescribeOrganizationConfigRuleStatusesRequest) : ::Iterator(OrganizationConfigRuleStatus)
      describe_organization_config_rule_statuses_pages(input).flat_map do |page|
        page.organization_config_rule_statuses || ::Array(OrganizationConfigRuleStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_organization_config_rule_statuses_each_item, DescribeOrganizationConfigRuleStatusesRequest, ::Iterator(OrganizationConfigRuleStatus))

    def describe_organization_conformance_packs_pages(input : DescribeOrganizationConformancePacksRequest) : ::Iterator(DescribeOrganizationConformancePacksResponse)
      Paginators::DescribeOrganizationConformancePacks.new(self, input)
    end

    define_kwargs_overload(:describe_organization_conformance_packs_pages, DescribeOrganizationConformancePacksRequest, ::Iterator(DescribeOrganizationConformancePacksResponse))

    def describe_organization_conformance_packs_each_item(input : DescribeOrganizationConformancePacksRequest) : ::Iterator(OrganizationConformancePack)
      describe_organization_conformance_packs_pages(input).flat_map do |page|
        page.organization_conformance_packs || ::Array(OrganizationConformancePack?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_organization_conformance_packs_each_item, DescribeOrganizationConformancePacksRequest, ::Iterator(OrganizationConformancePack))

    def describe_organization_conformance_pack_statuses_pages(input : DescribeOrganizationConformancePackStatusesRequest) : ::Iterator(DescribeOrganizationConformancePackStatusesResponse)
      Paginators::DescribeOrganizationConformancePackStatuses.new(self, input)
    end

    define_kwargs_overload(:describe_organization_conformance_pack_statuses_pages, DescribeOrganizationConformancePackStatusesRequest, ::Iterator(DescribeOrganizationConformancePackStatusesResponse))

    def describe_organization_conformance_pack_statuses_each_item(input : DescribeOrganizationConformancePackStatusesRequest) : ::Iterator(OrganizationConformancePackStatus)
      describe_organization_conformance_pack_statuses_pages(input).flat_map do |page|
        page.organization_conformance_pack_statuses || ::Array(OrganizationConformancePackStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_organization_conformance_pack_statuses_each_item, DescribeOrganizationConformancePackStatusesRequest, ::Iterator(OrganizationConformancePackStatus))

    def describe_pending_aggregation_requests_pages(input : DescribePendingAggregationRequestsRequest) : ::Iterator(DescribePendingAggregationRequestsResponse)
      Paginators::DescribePendingAggregationRequests.new(self, input)
    end

    define_kwargs_overload(:describe_pending_aggregation_requests_pages, DescribePendingAggregationRequestsRequest, ::Iterator(DescribePendingAggregationRequestsResponse))

    def describe_pending_aggregation_requests_each_item(input : DescribePendingAggregationRequestsRequest) : ::Iterator(PendingAggregationRequest)
      describe_pending_aggregation_requests_pages(input).flat_map do |page|
        page.pending_aggregation_requests || ::Array(PendingAggregationRequest?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_pending_aggregation_requests_each_item, DescribePendingAggregationRequestsRequest, ::Iterator(PendingAggregationRequest))

    def describe_remediation_exceptions_pages(input : DescribeRemediationExceptionsRequest) : ::Iterator(DescribeRemediationExceptionsResponse)
      Paginators::DescribeRemediationExceptions.new(self, input)
    end

    define_kwargs_overload(:describe_remediation_exceptions_pages, DescribeRemediationExceptionsRequest, ::Iterator(DescribeRemediationExceptionsResponse))

    def describe_remediation_exceptions_each_item(input : DescribeRemediationExceptionsRequest) : ::Iterator(RemediationException)
      describe_remediation_exceptions_pages(input).flat_map do |page|
        page.remediation_exceptions || ::Array(RemediationException?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_remediation_exceptions_each_item, DescribeRemediationExceptionsRequest, ::Iterator(RemediationException))

    def describe_remediation_execution_status_pages(input : DescribeRemediationExecutionStatusRequest) : ::Iterator(DescribeRemediationExecutionStatusResponse)
      Paginators::DescribeRemediationExecutionStatus.new(self, input)
    end

    define_kwargs_overload(:describe_remediation_execution_status_pages, DescribeRemediationExecutionStatusRequest, ::Iterator(DescribeRemediationExecutionStatusResponse))

    def describe_remediation_execution_status_each_item(input : DescribeRemediationExecutionStatusRequest) : ::Iterator(RemediationExecutionStatus)
      describe_remediation_execution_status_pages(input).flat_map do |page|
        page.remediation_execution_statuses || ::Array(RemediationExecutionStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_remediation_execution_status_each_item, DescribeRemediationExecutionStatusRequest, ::Iterator(RemediationExecutionStatus))

    def describe_retention_configurations_pages(input : DescribeRetentionConfigurationsRequest) : ::Iterator(DescribeRetentionConfigurationsResponse)
      Paginators::DescribeRetentionConfigurations.new(self, input)
    end

    define_kwargs_overload(:describe_retention_configurations_pages, DescribeRetentionConfigurationsRequest, ::Iterator(DescribeRetentionConfigurationsResponse))

    def describe_retention_configurations_each_item(input : DescribeRetentionConfigurationsRequest) : ::Iterator(RetentionConfiguration)
      describe_retention_configurations_pages(input).flat_map do |page|
        page.retention_configurations || ::Array(RetentionConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_retention_configurations_each_item, DescribeRetentionConfigurationsRequest, ::Iterator(RetentionConfiguration))

    def get_aggregate_compliance_details_by_config_rule_pages(input : GetAggregateComplianceDetailsByConfigRuleRequest) : ::Iterator(GetAggregateComplianceDetailsByConfigRuleResponse)
      Paginators::GetAggregateComplianceDetailsByConfigRule.new(self, input)
    end

    define_kwargs_overload(:get_aggregate_compliance_details_by_config_rule_pages, GetAggregateComplianceDetailsByConfigRuleRequest, ::Iterator(GetAggregateComplianceDetailsByConfigRuleResponse))

    def get_aggregate_compliance_details_by_config_rule_each_item(input : GetAggregateComplianceDetailsByConfigRuleRequest) : ::Iterator(AggregateEvaluationResult)
      get_aggregate_compliance_details_by_config_rule_pages(input).flat_map do |page|
        page.aggregate_evaluation_results || ::Array(AggregateEvaluationResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_aggregate_compliance_details_by_config_rule_each_item, GetAggregateComplianceDetailsByConfigRuleRequest, ::Iterator(AggregateEvaluationResult))

    def get_aggregate_config_rule_compliance_summary_pages(input : GetAggregateConfigRuleComplianceSummaryRequest) : ::Iterator(GetAggregateConfigRuleComplianceSummaryResponse)
      Paginators::GetAggregateConfigRuleComplianceSummary.new(self, input)
    end

    define_kwargs_overload(:get_aggregate_config_rule_compliance_summary_pages, GetAggregateConfigRuleComplianceSummaryRequest, ::Iterator(GetAggregateConfigRuleComplianceSummaryResponse))

    def get_aggregate_config_rule_compliance_summary_each_item(input : GetAggregateConfigRuleComplianceSummaryRequest) : ::Iterator(AggregateComplianceCount)
      get_aggregate_config_rule_compliance_summary_pages(input).flat_map do |page|
        page.aggregate_compliance_counts || ::Array(AggregateComplianceCount?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_aggregate_config_rule_compliance_summary_each_item, GetAggregateConfigRuleComplianceSummaryRequest, ::Iterator(AggregateComplianceCount))

    def get_aggregate_conformance_pack_compliance_summary_pages(input : GetAggregateConformancePackComplianceSummaryRequest) : ::Iterator(GetAggregateConformancePackComplianceSummaryResponse)
      Paginators::GetAggregateConformancePackComplianceSummary.new(self, input)
    end

    define_kwargs_overload(:get_aggregate_conformance_pack_compliance_summary_pages, GetAggregateConformancePackComplianceSummaryRequest, ::Iterator(GetAggregateConformancePackComplianceSummaryResponse))

    def get_aggregate_conformance_pack_compliance_summary_each_item(input : GetAggregateConformancePackComplianceSummaryRequest) : ::Iterator(AggregateConformancePackComplianceSummary)
      get_aggregate_conformance_pack_compliance_summary_pages(input).flat_map do |page|
        page.aggregate_conformance_pack_compliance_summaries || ::Array(AggregateConformancePackComplianceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_aggregate_conformance_pack_compliance_summary_each_item, GetAggregateConformancePackComplianceSummaryRequest, ::Iterator(AggregateConformancePackComplianceSummary))

    def get_aggregate_discovered_resource_counts_pages(input : GetAggregateDiscoveredResourceCountsRequest) : ::Iterator(GetAggregateDiscoveredResourceCountsResponse)
      Paginators::GetAggregateDiscoveredResourceCounts.new(self, input)
    end

    define_kwargs_overload(:get_aggregate_discovered_resource_counts_pages, GetAggregateDiscoveredResourceCountsRequest, ::Iterator(GetAggregateDiscoveredResourceCountsResponse))

    def get_aggregate_discovered_resource_counts_each_item(input : GetAggregateDiscoveredResourceCountsRequest) : ::Iterator(GroupedResourceCount)
      get_aggregate_discovered_resource_counts_pages(input).flat_map do |page|
        page.grouped_resource_counts || ::Array(GroupedResourceCount?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_aggregate_discovered_resource_counts_each_item, GetAggregateDiscoveredResourceCountsRequest, ::Iterator(GroupedResourceCount))

    def get_compliance_details_by_config_rule_pages(input : GetComplianceDetailsByConfigRuleRequest) : ::Iterator(GetComplianceDetailsByConfigRuleResponse)
      Paginators::GetComplianceDetailsByConfigRule.new(self, input)
    end

    define_kwargs_overload(:get_compliance_details_by_config_rule_pages, GetComplianceDetailsByConfigRuleRequest, ::Iterator(GetComplianceDetailsByConfigRuleResponse))

    def get_compliance_details_by_config_rule_each_item(input : GetComplianceDetailsByConfigRuleRequest) : ::Iterator(EvaluationResult)
      get_compliance_details_by_config_rule_pages(input).flat_map do |page|
        page.evaluation_results || ::Array(EvaluationResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_compliance_details_by_config_rule_each_item, GetComplianceDetailsByConfigRuleRequest, ::Iterator(EvaluationResult))

    def get_compliance_details_by_resource_pages(input : GetComplianceDetailsByResourceRequest) : ::Iterator(GetComplianceDetailsByResourceResponse)
      Paginators::GetComplianceDetailsByResource.new(self, input)
    end

    define_kwargs_overload(:get_compliance_details_by_resource_pages, GetComplianceDetailsByResourceRequest, ::Iterator(GetComplianceDetailsByResourceResponse))

    def get_compliance_details_by_resource_each_item(input : GetComplianceDetailsByResourceRequest) : ::Iterator(EvaluationResult)
      get_compliance_details_by_resource_pages(input).flat_map do |page|
        page.evaluation_results || ::Array(EvaluationResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_compliance_details_by_resource_each_item, GetComplianceDetailsByResourceRequest, ::Iterator(EvaluationResult))

    def get_conformance_pack_compliance_details_pages(input : GetConformancePackComplianceDetailsRequest) : ::Iterator(GetConformancePackComplianceDetailsResponse)
      Paginators::GetConformancePackComplianceDetails.new(self, input)
    end

    define_kwargs_overload(:get_conformance_pack_compliance_details_pages, GetConformancePackComplianceDetailsRequest, ::Iterator(GetConformancePackComplianceDetailsResponse))

    def get_conformance_pack_compliance_details_each_item(input : GetConformancePackComplianceDetailsRequest) : ::Iterator(ConformancePackEvaluationResult)
      get_conformance_pack_compliance_details_pages(input).flat_map do |page|
        page.conformance_pack_rule_evaluation_results || ::Array(ConformancePackEvaluationResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_conformance_pack_compliance_details_each_item, GetConformancePackComplianceDetailsRequest, ::Iterator(ConformancePackEvaluationResult))

    def get_conformance_pack_compliance_summary_pages(input : GetConformancePackComplianceSummaryRequest) : ::Iterator(GetConformancePackComplianceSummaryResponse)
      Paginators::GetConformancePackComplianceSummary.new(self, input)
    end

    define_kwargs_overload(:get_conformance_pack_compliance_summary_pages, GetConformancePackComplianceSummaryRequest, ::Iterator(GetConformancePackComplianceSummaryResponse))

    def get_conformance_pack_compliance_summary_each_item(input : GetConformancePackComplianceSummaryRequest) : ::Iterator(ConformancePackComplianceSummary)
      get_conformance_pack_compliance_summary_pages(input).flat_map do |page|
        page.conformance_pack_compliance_summary_list || ::Array(ConformancePackComplianceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_conformance_pack_compliance_summary_each_item, GetConformancePackComplianceSummaryRequest, ::Iterator(ConformancePackComplianceSummary))

    def get_discovered_resource_counts_pages(input : GetDiscoveredResourceCountsRequest) : ::Iterator(GetDiscoveredResourceCountsResponse)
      Paginators::GetDiscoveredResourceCounts.new(self, input)
    end

    define_kwargs_overload(:get_discovered_resource_counts_pages, GetDiscoveredResourceCountsRequest, ::Iterator(GetDiscoveredResourceCountsResponse))

    def get_discovered_resource_counts_each_item(input : GetDiscoveredResourceCountsRequest) : ::Iterator(ResourceCount)
      get_discovered_resource_counts_pages(input).flat_map do |page|
        page.resource_counts || ::Array(ResourceCount?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_discovered_resource_counts_each_item, GetDiscoveredResourceCountsRequest, ::Iterator(ResourceCount))

    def get_organization_config_rule_detailed_status_pages(input : GetOrganizationConfigRuleDetailedStatusRequest) : ::Iterator(GetOrganizationConfigRuleDetailedStatusResponse)
      Paginators::GetOrganizationConfigRuleDetailedStatus.new(self, input)
    end

    define_kwargs_overload(:get_organization_config_rule_detailed_status_pages, GetOrganizationConfigRuleDetailedStatusRequest, ::Iterator(GetOrganizationConfigRuleDetailedStatusResponse))

    def get_organization_config_rule_detailed_status_each_item(input : GetOrganizationConfigRuleDetailedStatusRequest) : ::Iterator(MemberAccountStatus)
      get_organization_config_rule_detailed_status_pages(input).flat_map do |page|
        page.organization_config_rule_detailed_status || ::Array(MemberAccountStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_organization_config_rule_detailed_status_each_item, GetOrganizationConfigRuleDetailedStatusRequest, ::Iterator(MemberAccountStatus))

    def get_organization_conformance_pack_detailed_status_pages(input : GetOrganizationConformancePackDetailedStatusRequest) : ::Iterator(GetOrganizationConformancePackDetailedStatusResponse)
      Paginators::GetOrganizationConformancePackDetailedStatus.new(self, input)
    end

    define_kwargs_overload(:get_organization_conformance_pack_detailed_status_pages, GetOrganizationConformancePackDetailedStatusRequest, ::Iterator(GetOrganizationConformancePackDetailedStatusResponse))

    def get_organization_conformance_pack_detailed_status_each_item(input : GetOrganizationConformancePackDetailedStatusRequest) : ::Iterator(OrganizationConformancePackDetailedStatus)
      get_organization_conformance_pack_detailed_status_pages(input).flat_map do |page|
        page.organization_conformance_pack_detailed_statuses || ::Array(OrganizationConformancePackDetailedStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_organization_conformance_pack_detailed_status_each_item, GetOrganizationConformancePackDetailedStatusRequest, ::Iterator(OrganizationConformancePackDetailedStatus))

    def get_resource_config_history_pages(input : GetResourceConfigHistoryRequest) : ::Iterator(GetResourceConfigHistoryResponse)
      Paginators::GetResourceConfigHistory.new(self, input)
    end

    define_kwargs_overload(:get_resource_config_history_pages, GetResourceConfigHistoryRequest, ::Iterator(GetResourceConfigHistoryResponse))

    def get_resource_config_history_each_item(input : GetResourceConfigHistoryRequest) : ::Iterator(ConfigurationItem)
      get_resource_config_history_pages(input).flat_map do |page|
        page.configuration_items || ::Array(ConfigurationItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_resource_config_history_each_item, GetResourceConfigHistoryRequest, ::Iterator(ConfigurationItem))

    def list_aggregate_discovered_resources_pages(input : ListAggregateDiscoveredResourcesRequest) : ::Iterator(ListAggregateDiscoveredResourcesResponse)
      Paginators::ListAggregateDiscoveredResources.new(self, input)
    end

    define_kwargs_overload(:list_aggregate_discovered_resources_pages, ListAggregateDiscoveredResourcesRequest, ::Iterator(ListAggregateDiscoveredResourcesResponse))

    def list_aggregate_discovered_resources_each_item(input : ListAggregateDiscoveredResourcesRequest) : ::Iterator(AggregateResourceIdentifier)
      list_aggregate_discovered_resources_pages(input).flat_map do |page|
        page.resource_identifiers || ::Array(AggregateResourceIdentifier?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_aggregate_discovered_resources_each_item, ListAggregateDiscoveredResourcesRequest, ::Iterator(AggregateResourceIdentifier))

    def list_configuration_recorders_pages(input : ListConfigurationRecordersRequest) : ::Iterator(ListConfigurationRecordersResponse)
      Paginators::ListConfigurationRecorders.new(self, input)
    end

    define_kwargs_overload(:list_configuration_recorders_pages, ListConfigurationRecordersRequest, ::Iterator(ListConfigurationRecordersResponse))

    def list_configuration_recorders_each_item(input : ListConfigurationRecordersRequest) : ::Iterator(ConfigurationRecorderSummary)
      list_configuration_recorders_pages(input).flat_map do |page|
        page.configuration_recorder_summaries || ::Array(ConfigurationRecorderSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configuration_recorders_each_item, ListConfigurationRecordersRequest, ::Iterator(ConfigurationRecorderSummary))

    def list_conformance_pack_compliance_scores_pages(input : ListConformancePackComplianceScoresRequest) : ::Iterator(ListConformancePackComplianceScoresResponse)
      Paginators::ListConformancePackComplianceScores.new(self, input)
    end

    define_kwargs_overload(:list_conformance_pack_compliance_scores_pages, ListConformancePackComplianceScoresRequest, ::Iterator(ListConformancePackComplianceScoresResponse))

    def list_conformance_pack_compliance_scores_each_item(input : ListConformancePackComplianceScoresRequest) : ::Iterator(ConformancePackComplianceScore)
      list_conformance_pack_compliance_scores_pages(input).flat_map do |page|
        page.conformance_pack_compliance_scores || ::Array(ConformancePackComplianceScore?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_conformance_pack_compliance_scores_each_item, ListConformancePackComplianceScoresRequest, ::Iterator(ConformancePackComplianceScore))

    def list_connectors_pages(input : ListConnectorsRequest) : ::Iterator(ListConnectorsResponse)
      Paginators::ListConnectors.new(self, input)
    end

    define_kwargs_overload(:list_connectors_pages, ListConnectorsRequest, ::Iterator(ListConnectorsResponse))

    def list_connectors_each_item(input : ListConnectorsRequest) : ::Iterator(ConnectorSummary)
      list_connectors_pages(input).flat_map do |page|
        page.connector_summaries || ::Array(ConnectorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connectors_each_item, ListConnectorsRequest, ::Iterator(ConnectorSummary))

    def list_discovered_resources_pages(input : ListDiscoveredResourcesRequest) : ::Iterator(ListDiscoveredResourcesResponse)
      Paginators::ListDiscoveredResources.new(self, input)
    end

    define_kwargs_overload(:list_discovered_resources_pages, ListDiscoveredResourcesRequest, ::Iterator(ListDiscoveredResourcesResponse))

    def list_discovered_resources_each_item(input : ListDiscoveredResourcesRequest) : ::Iterator(ResourceIdentifier)
      list_discovered_resources_pages(input).flat_map do |page|
        page.resource_identifiers || ::Array(ResourceIdentifier?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_discovered_resources_each_item, ListDiscoveredResourcesRequest, ::Iterator(ResourceIdentifier))

    def list_resource_evaluations_pages(input : ListResourceEvaluationsRequest) : ::Iterator(ListResourceEvaluationsResponse)
      Paginators::ListResourceEvaluations.new(self, input)
    end

    define_kwargs_overload(:list_resource_evaluations_pages, ListResourceEvaluationsRequest, ::Iterator(ListResourceEvaluationsResponse))

    def list_resource_evaluations_each_item(input : ListResourceEvaluationsRequest) : ::Iterator(ResourceEvaluation)
      list_resource_evaluations_pages(input).flat_map do |page|
        page.resource_evaluations || ::Array(ResourceEvaluation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_evaluations_each_item, ListResourceEvaluationsRequest, ::Iterator(ResourceEvaluation))

    def list_stored_queries_pages(input : ListStoredQueriesRequest) : ::Iterator(ListStoredQueriesResponse)
      Paginators::ListStoredQueries.new(self, input)
    end

    define_kwargs_overload(:list_stored_queries_pages, ListStoredQueriesRequest, ::Iterator(ListStoredQueriesResponse))

    def list_stored_queries_each_item(input : ListStoredQueriesRequest) : ::Iterator(StoredQueryMetadata)
      list_stored_queries_pages(input).flat_map do |page|
        page.stored_query_metadata || ::Array(StoredQueryMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stored_queries_each_item, ListStoredQueriesRequest, ::Iterator(StoredQueryMetadata))

    def list_tags_for_resource_pages(input : ListTagsForResourceRequest) : ::Iterator(ListTagsForResourceResponse)
      Paginators::ListTagsForResource.new(self, input)
    end

    define_kwargs_overload(:list_tags_for_resource_pages, ListTagsForResourceRequest, ::Iterator(ListTagsForResourceResponse))

    def list_tags_for_resource_each_item(input : ListTagsForResourceRequest) : ::Iterator(Tag)
      list_tags_for_resource_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_for_resource_each_item, ListTagsForResourceRequest, ::Iterator(Tag))

    def select_aggregate_resource_config_pages(input : SelectAggregateResourceConfigRequest) : ::Iterator(SelectAggregateResourceConfigResponse)
      Paginators::SelectAggregateResourceConfig.new(self, input)
    end

    define_kwargs_overload(:select_aggregate_resource_config_pages, SelectAggregateResourceConfigRequest, ::Iterator(SelectAggregateResourceConfigResponse))

    def select_aggregate_resource_config_each_item(input : SelectAggregateResourceConfigRequest) : ::Iterator(::String)
      select_aggregate_resource_config_pages(input).flat_map do |page|
        page.results || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:select_aggregate_resource_config_each_item, SelectAggregateResourceConfigRequest, ::Iterator(::String))

    def select_resource_config_pages(input : SelectResourceConfigRequest) : ::Iterator(SelectResourceConfigResponse)
      Paginators::SelectResourceConfig.new(self, input)
    end

    define_kwargs_overload(:select_resource_config_pages, SelectResourceConfigRequest, ::Iterator(SelectResourceConfigResponse))

    def select_resource_config_each_item(input : SelectResourceConfigRequest) : ::Iterator(::String)
      select_resource_config_pages(input).flat_map do |page|
        page.results || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:select_resource_config_each_item, SelectResourceConfigRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :associate_resource_types, input: AssociateResourceTypesRequest, output: AssociateResourceTypesResponse, kind: :request},
      {name: :batch_get_aggregate_resource_config, input: BatchGetAggregateResourceConfigRequest, output: BatchGetAggregateResourceConfigResponse, kind: :request},
      {name: :batch_get_resource_config, input: BatchGetResourceConfigRequest, output: BatchGetResourceConfigResponse, kind: :request},
      {name: :delete_aggregation_authorization, input: DeleteAggregationAuthorizationRequest, output: Nil, kind: :request},
      {name: :delete_config_rule, input: DeleteConfigRuleRequest, output: Nil, kind: :request},
      {name: :delete_configuration_aggregator, input: DeleteConfigurationAggregatorRequest, output: Nil, kind: :request},
      {name: :delete_configuration_recorder, input: DeleteConfigurationRecorderRequest, output: Nil, kind: :request},
      {name: :delete_conformance_pack, input: DeleteConformancePackRequest, output: Nil, kind: :request},
      {name: :delete_connector, input: DeleteConnectorRequest, output: Nil, kind: :request},
      {name: :delete_delivery_channel, input: DeleteDeliveryChannelRequest, output: Nil, kind: :request},
      {name: :delete_evaluation_results, input: DeleteEvaluationResultsRequest, output: DeleteEvaluationResultsResponse, kind: :request},
      {name: :delete_organization_config_rule, input: DeleteOrganizationConfigRuleRequest, output: Nil, kind: :request},
      {name: :delete_organization_conformance_pack, input: DeleteOrganizationConformancePackRequest, output: Nil, kind: :request},
      {name: :delete_pending_aggregation_request, input: DeletePendingAggregationRequestRequest, output: Nil, kind: :request},
      {name: :delete_remediation_configuration, input: DeleteRemediationConfigurationRequest, output: DeleteRemediationConfigurationResponse, kind: :request},
      {name: :delete_remediation_exceptions, input: DeleteRemediationExceptionsRequest, output: DeleteRemediationExceptionsResponse, kind: :request},
      {name: :delete_resource_config, input: DeleteResourceConfigRequest, output: Nil, kind: :request},
      {name: :delete_retention_configuration, input: DeleteRetentionConfigurationRequest, output: Nil, kind: :request},
      {name: :delete_service_linked_configuration_recorder, input: DeleteServiceLinkedConfigurationRecorderRequest, output: DeleteServiceLinkedConfigurationRecorderResponse, kind: :request},
      {name: :delete_stored_query, input: DeleteStoredQueryRequest, output: DeleteStoredQueryResponse, kind: :request},
      {name: :deliver_config_snapshot, input: DeliverConfigSnapshotRequest, output: DeliverConfigSnapshotResponse, kind: :request},
      {name: :describe_aggregate_compliance_by_config_rules, input: DescribeAggregateComplianceByConfigRulesRequest, output: DescribeAggregateComplianceByConfigRulesResponse, kind: :request},
      {name: :describe_aggregate_compliance_by_conformance_packs, input: DescribeAggregateComplianceByConformancePacksRequest, output: DescribeAggregateComplianceByConformancePacksResponse, kind: :request},
      {name: :describe_aggregation_authorizations, input: DescribeAggregationAuthorizationsRequest, output: DescribeAggregationAuthorizationsResponse, kind: :request},
      {name: :describe_compliance_by_config_rule, input: DescribeComplianceByConfigRuleRequest, output: DescribeComplianceByConfigRuleResponse, kind: :request},
      {name: :describe_compliance_by_resource, input: DescribeComplianceByResourceRequest, output: DescribeComplianceByResourceResponse, kind: :request},
      {name: :describe_config_rule_evaluation_status, input: DescribeConfigRuleEvaluationStatusRequest, output: DescribeConfigRuleEvaluationStatusResponse, kind: :request},
      {name: :describe_config_rules, input: DescribeConfigRulesRequest, output: DescribeConfigRulesResponse, kind: :request},
      {name: :describe_configuration_aggregators, input: DescribeConfigurationAggregatorsRequest, output: DescribeConfigurationAggregatorsResponse, kind: :request},
      {name: :describe_configuration_aggregator_sources_status, input: DescribeConfigurationAggregatorSourcesStatusRequest, output: DescribeConfigurationAggregatorSourcesStatusResponse, kind: :request},
      {name: :describe_configuration_recorders, input: DescribeConfigurationRecordersRequest, output: DescribeConfigurationRecordersResponse, kind: :request},
      {name: :describe_configuration_recorder_status, input: DescribeConfigurationRecorderStatusRequest, output: DescribeConfigurationRecorderStatusResponse, kind: :request},
      {name: :describe_conformance_pack_compliance, input: DescribeConformancePackComplianceRequest, output: DescribeConformancePackComplianceResponse, kind: :request},
      {name: :describe_conformance_packs, input: DescribeConformancePacksRequest, output: DescribeConformancePacksResponse, kind: :request},
      {name: :describe_conformance_pack_status, input: DescribeConformancePackStatusRequest, output: DescribeConformancePackStatusResponse, kind: :request},
      {name: :describe_delivery_channels, input: DescribeDeliveryChannelsRequest, output: DescribeDeliveryChannelsResponse, kind: :request},
      {name: :describe_delivery_channel_status, input: DescribeDeliveryChannelStatusRequest, output: DescribeDeliveryChannelStatusResponse, kind: :request},
      {name: :describe_organization_config_rules, input: DescribeOrganizationConfigRulesRequest, output: DescribeOrganizationConfigRulesResponse, kind: :request},
      {name: :describe_organization_config_rule_statuses, input: DescribeOrganizationConfigRuleStatusesRequest, output: DescribeOrganizationConfigRuleStatusesResponse, kind: :request},
      {name: :describe_organization_conformance_packs, input: DescribeOrganizationConformancePacksRequest, output: DescribeOrganizationConformancePacksResponse, kind: :request},
      {name: :describe_organization_conformance_pack_statuses, input: DescribeOrganizationConformancePackStatusesRequest, output: DescribeOrganizationConformancePackStatusesResponse, kind: :request},
      {name: :describe_pending_aggregation_requests, input: DescribePendingAggregationRequestsRequest, output: DescribePendingAggregationRequestsResponse, kind: :request},
      {name: :describe_remediation_configurations, input: DescribeRemediationConfigurationsRequest, output: DescribeRemediationConfigurationsResponse, kind: :request},
      {name: :describe_remediation_exceptions, input: DescribeRemediationExceptionsRequest, output: DescribeRemediationExceptionsResponse, kind: :request},
      {name: :describe_remediation_execution_status, input: DescribeRemediationExecutionStatusRequest, output: DescribeRemediationExecutionStatusResponse, kind: :request},
      {name: :describe_retention_configurations, input: DescribeRetentionConfigurationsRequest, output: DescribeRetentionConfigurationsResponse, kind: :request},
      {name: :disassociate_resource_types, input: DisassociateResourceTypesRequest, output: DisassociateResourceTypesResponse, kind: :request},
      {name: :get_aggregate_compliance_details_by_config_rule, input: GetAggregateComplianceDetailsByConfigRuleRequest, output: GetAggregateComplianceDetailsByConfigRuleResponse, kind: :request},
      {name: :get_aggregate_config_rule_compliance_summary, input: GetAggregateConfigRuleComplianceSummaryRequest, output: GetAggregateConfigRuleComplianceSummaryResponse, kind: :request},
      {name: :get_aggregate_conformance_pack_compliance_summary, input: GetAggregateConformancePackComplianceSummaryRequest, output: GetAggregateConformancePackComplianceSummaryResponse, kind: :request},
      {name: :get_aggregate_discovered_resource_counts, input: GetAggregateDiscoveredResourceCountsRequest, output: GetAggregateDiscoveredResourceCountsResponse, kind: :request},
      {name: :get_aggregate_resource_config, input: GetAggregateResourceConfigRequest, output: GetAggregateResourceConfigResponse, kind: :request},
      {name: :get_compliance_details_by_config_rule, input: GetComplianceDetailsByConfigRuleRequest, output: GetComplianceDetailsByConfigRuleResponse, kind: :request},
      {name: :get_compliance_details_by_resource, input: GetComplianceDetailsByResourceRequest, output: GetComplianceDetailsByResourceResponse, kind: :request},
      {name: :get_compliance_summary_by_config_rule, input: ::Nil, output: GetComplianceSummaryByConfigRuleResponse, kind: :unit_input},
      {name: :get_compliance_summary_by_resource_type, input: GetComplianceSummaryByResourceTypeRequest, output: GetComplianceSummaryByResourceTypeResponse, kind: :request},
      {name: :get_conformance_pack_compliance_details, input: GetConformancePackComplianceDetailsRequest, output: GetConformancePackComplianceDetailsResponse, kind: :request},
      {name: :get_conformance_pack_compliance_summary, input: GetConformancePackComplianceSummaryRequest, output: GetConformancePackComplianceSummaryResponse, kind: :request},
      {name: :get_connector, input: GetConnectorRequest, output: GetConnectorResponse, kind: :request},
      {name: :get_custom_rule_policy, input: GetCustomRulePolicyRequest, output: GetCustomRulePolicyResponse, kind: :request},
      {name: :get_discovered_resource_counts, input: GetDiscoveredResourceCountsRequest, output: GetDiscoveredResourceCountsResponse, kind: :request},
      {name: :get_organization_config_rule_detailed_status, input: GetOrganizationConfigRuleDetailedStatusRequest, output: GetOrganizationConfigRuleDetailedStatusResponse, kind: :request},
      {name: :get_organization_conformance_pack_detailed_status, input: GetOrganizationConformancePackDetailedStatusRequest, output: GetOrganizationConformancePackDetailedStatusResponse, kind: :request},
      {name: :get_organization_custom_rule_policy, input: GetOrganizationCustomRulePolicyRequest, output: GetOrganizationCustomRulePolicyResponse, kind: :request},
      {name: :get_resource_config_history, input: GetResourceConfigHistoryRequest, output: GetResourceConfigHistoryResponse, kind: :request},
      {name: :get_resource_evaluation_summary, input: GetResourceEvaluationSummaryRequest, output: GetResourceEvaluationSummaryResponse, kind: :request},
      {name: :get_stored_query, input: GetStoredQueryRequest, output: GetStoredQueryResponse, kind: :request},
      {name: :list_aggregate_discovered_resources, input: ListAggregateDiscoveredResourcesRequest, output: ListAggregateDiscoveredResourcesResponse, kind: :request},
      {name: :list_configuration_recorders, input: ListConfigurationRecordersRequest, output: ListConfigurationRecordersResponse, kind: :request},
      {name: :list_conformance_pack_compliance_scores, input: ListConformancePackComplianceScoresRequest, output: ListConformancePackComplianceScoresResponse, kind: :request},
      {name: :list_connectors, input: ListConnectorsRequest, output: ListConnectorsResponse, kind: :request},
      {name: :list_discovered_resources, input: ListDiscoveredResourcesRequest, output: ListDiscoveredResourcesResponse, kind: :request},
      {name: :list_resource_evaluations, input: ListResourceEvaluationsRequest, output: ListResourceEvaluationsResponse, kind: :request},
      {name: :list_stored_queries, input: ListStoredQueriesRequest, output: ListStoredQueriesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_aggregation_authorization, input: PutAggregationAuthorizationRequest, output: PutAggregationAuthorizationResponse, kind: :request},
      {name: :put_config_rule, input: PutConfigRuleRequest, output: Nil, kind: :request},
      {name: :put_configuration_aggregator, input: PutConfigurationAggregatorRequest, output: PutConfigurationAggregatorResponse, kind: :request},
      {name: :put_configuration_recorder, input: PutConfigurationRecorderRequest, output: Nil, kind: :request},
      {name: :put_conformance_pack, input: PutConformancePackRequest, output: PutConformancePackResponse, kind: :request},
      {name: :put_connector, input: PutConnectorRequest, output: PutConnectorResponse, kind: :request},
      {name: :put_delivery_channel, input: PutDeliveryChannelRequest, output: Nil, kind: :request},
      {name: :put_evaluations, input: PutEvaluationsRequest, output: PutEvaluationsResponse, kind: :request},
      {name: :put_external_evaluation, input: PutExternalEvaluationRequest, output: PutExternalEvaluationResponse, kind: :request},
      {name: :put_organization_config_rule, input: PutOrganizationConfigRuleRequest, output: PutOrganizationConfigRuleResponse, kind: :request},
      {name: :put_organization_conformance_pack, input: PutOrganizationConformancePackRequest, output: PutOrganizationConformancePackResponse, kind: :request},
      {name: :put_remediation_configurations, input: PutRemediationConfigurationsRequest, output: PutRemediationConfigurationsResponse, kind: :request},
      {name: :put_remediation_exceptions, input: PutRemediationExceptionsRequest, output: PutRemediationExceptionsResponse, kind: :request},
      {name: :put_resource_config, input: PutResourceConfigRequest, output: Nil, kind: :request},
      {name: :put_retention_configuration, input: PutRetentionConfigurationRequest, output: PutRetentionConfigurationResponse, kind: :request},
      {name: :put_service_linked_configuration_recorder, input: PutServiceLinkedConfigurationRecorderRequest, output: PutServiceLinkedConfigurationRecorderResponse, kind: :request},
      {name: :put_stored_query, input: PutStoredQueryRequest, output: PutStoredQueryResponse, kind: :request},
      {name: :put_third_party_service_linked_configuration_recorder, input: PutThirdPartyServiceLinkedConfigurationRecorderRequest, output: PutThirdPartyServiceLinkedConfigurationRecorderResponse, kind: :request},
      {name: :select_aggregate_resource_config, input: SelectAggregateResourceConfigRequest, output: SelectAggregateResourceConfigResponse, kind: :request},
      {name: :select_resource_config, input: SelectResourceConfigRequest, output: SelectResourceConfigResponse, kind: :request},
      {name: :start_config_rules_evaluation, input: StartConfigRulesEvaluationRequest, output: StartConfigRulesEvaluationResponse, kind: :request},
      {name: :start_configuration_recorder, input: StartConfigurationRecorderRequest, output: Nil, kind: :request},
      {name: :start_remediation_execution, input: StartRemediationExecutionRequest, output: StartRemediationExecutionResponse, kind: :request},
      {name: :start_resource_evaluation, input: StartResourceEvaluationRequest, output: StartResourceEvaluationResponse, kind: :request},
      {name: :stop_configuration_recorder, input: StopConfigurationRecorderRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
    }
  end
end
