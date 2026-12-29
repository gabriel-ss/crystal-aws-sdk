require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ObservabilityAdmin
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "observabilityadmin", sdk_id: "ObservabilityAdmin")
    end

    # Creates a centralization rule that applies across an Amazon Web
    # Services Organization. This operation can only be called by the
    # organization's management account or a delegated administrator
    # account.
    rest_operation create_centralization_rule_for_organization, "CreateCentralizationRuleForOrganization", ::AWS::ObservabilityAdmin::CreateCentralizationRuleForOrganizationRequest, ::AWS::ObservabilityAdmin::CreateCentralizationRuleForOrganizationResponse, "POST", "/CreateCentralizationRuleForOrganization",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, TooManyRequestsException, ValidationException]

    # Creates a connector to a third-party cloud provider. With a connector,
    # you can discover resources in the provider and collect their
    # telemetry. Currently, Microsoft Azure is the only supported provider.
    rest_operation create_connector, "CreateConnector", ::AWS::ObservabilityAdmin::CreateConnectorRequest, ::AWS::ObservabilityAdmin::CreateConnectorResponse, "POST", "/CreateConnector",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, TooManyRequestsException, ValidationException]

    # Creates a dataset integration for the caller's account in the current
    # region and returns its ARN.
    #
    # To use this operation, you must have permission to access the dataset
    # integration resources through the IAM role specified in the `RoleArn`
    # parameter.
    #
    # If a dataset integration already exists for the account, this
    # operation fails with a `ConflictException`.
    rest_operation create_dataset_integration, "CreateDatasetIntegration", ::AWS::ObservabilityAdmin::CreateDatasetIntegrationRequest, ::AWS::ObservabilityAdmin::CreateDatasetIntegrationResponse, "POST", "/CreateDatasetIntegration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, TooManyRequestsException, ValidationException]

    # Creates an integration between CloudWatch and S3 Tables for analytics.
    # This integration enables querying CloudWatch telemetry data using
    # analytics engines like Amazon Athena, Amazon Redshift, and Apache
    # Spark.
    rest_operation create_s3_table_integration, "CreateS3TableIntegration", ::AWS::ObservabilityAdmin::CreateS3TableIntegrationRequest, ::AWS::ObservabilityAdmin::CreateS3TableIntegrationResponse, "POST", "/CreateS3TableIntegration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, TooManyRequestsException, ValidationException]

    # Creates a telemetry rule that defines how telemetry should be
    # configured for Amazon Web Services resources in your account. The rule
    # specifies which resources should have telemetry enabled and how that
    # telemetry data should be collected based on resource type, telemetry
    # type, and selection criteria.
    rest_operation create_telemetry_rule, "CreateTelemetryRule", ::AWS::ObservabilityAdmin::CreateTelemetryRuleRequest, ::AWS::ObservabilityAdmin::CreateTelemetryRuleResponse, "POST", "/CreateTelemetryRule",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, TooManyRequestsException, ValidationException]

    # Creates a telemetry rule that applies across an Amazon Web Services
    # Organization. This operation can only be called by the organization's
    # management account or a delegated administrator account.
    rest_operation create_telemetry_rule_for_organization, "CreateTelemetryRuleForOrganization", ::AWS::ObservabilityAdmin::CreateTelemetryRuleForOrganizationRequest, ::AWS::ObservabilityAdmin::CreateTelemetryRuleForOrganizationResponse, "POST", "/CreateTelemetryRuleForOrganization",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, TooManyRequestsException, ValidationException]

    # Deletes an organization-wide centralization rule. This operation can
    # only be called by the organization's management account or a delegated
    # administrator account.
    rest_operation delete_centralization_rule_for_organization, "DeleteCentralizationRuleForOrganization", ::AWS::ObservabilityAdmin::DeleteCentralizationRuleForOrganizationRequest, nil, "POST", "/DeleteCentralizationRuleForOrganization", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Deletes a connector and its telemetry manifest.
    rest_operation delete_connector, "DeleteConnector", ::AWS::ObservabilityAdmin::DeleteConnectorRequest, ::AWS::ObservabilityAdmin::DeleteConnectorResponse, "POST", "/DeleteConnector",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, InvalidStateException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Deletes a dataset integration for the caller's account in the current
    # region. This operation is idempotent; if you submit the same delete
    # more than once, each call succeeds.
    rest_operation delete_dataset_integration, "DeleteDatasetIntegration", ::AWS::ObservabilityAdmin::DeleteDatasetIntegrationRequest, nil, "POST", "/DeleteDatasetIntegration", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Deletes an S3 Table integration and its associated data. This
    # operation removes the connection between CloudWatch Observability
    # Admin and S3 Tables.
    rest_operation delete_s3_table_integration, "DeleteS3TableIntegration", ::AWS::ObservabilityAdmin::DeleteS3TableIntegrationRequest, nil, "POST", "/DeleteS3TableIntegration", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, InvalidStateException, ServiceQuotaExceededException, TooManyRequestsException, ValidationException]

    # Deletes a telemetry rule from your account. Any telemetry
    # configurations previously created by the rule will remain but no new
    # resources will be configured by this rule.
    rest_operation delete_telemetry_rule, "DeleteTelemetryRule", ::AWS::ObservabilityAdmin::DeleteTelemetryRuleRequest, nil, "POST", "/DeleteTelemetryRule", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Deletes an organization-wide telemetry rule. This operation can only
    # be called by the organization's management account or a delegated
    # administrator account.
    rest_operation delete_telemetry_rule_for_organization, "DeleteTelemetryRuleForOrganization", ::AWS::ObservabilityAdmin::DeleteTelemetryRuleForOrganizationRequest, nil, "POST", "/DeleteTelemetryRuleForOrganization", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Retrieves the details of a specific organization centralization rule.
    # This operation can only be called by the organization's management
    # account or a delegated administrator account.
    rest_operation get_centralization_rule_for_organization, "GetCentralizationRuleForOrganization", ::AWS::ObservabilityAdmin::GetCentralizationRuleForOrganizationRequest, ::AWS::ObservabilityAdmin::GetCentralizationRuleForOrganizationResponse, "POST", "/GetCentralizationRuleForOrganization",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Retrieves the details of a connector.
    rest_operation get_connector, "GetConnector", ::AWS::ObservabilityAdmin::GetConnectorRequest, ::AWS::ObservabilityAdmin::GetConnectorResponse, "POST", "/GetConnector",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Retrieves the telemetry manifest of a connector and its current
    # version. If the connector has no telemetry manifest, this operation
    # returns a `ResourceNotFoundException`.
    rest_operation get_connector_telemetry_manifest, "GetConnectorTelemetryManifest", ::AWS::ObservabilityAdmin::GetConnectorTelemetryManifestRequest, ::AWS::ObservabilityAdmin::GetConnectorTelemetryManifestResponse, "POST", "/GetConnectorTelemetryManifest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Generates the artifacts that you use to create the infrastructure in
    # your cloud provider that delivers the telemetry declared in the
    # connector's telemetry manifest. This operation doesn't change any
    # resources in your cloud provider or in Amazon Web Services.
    rest_operation get_connector_telemetry_setup, "GetConnectorTelemetrySetup", ::AWS::ObservabilityAdmin::GetConnectorTelemetrySetupRequest, ::AWS::ObservabilityAdmin::GetConnectorTelemetrySetupResponse, "POST", "/GetConnectorTelemetrySetup",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Returns the dataset integration for the caller's account in the
    # current region.
    rest_operation get_dataset_integration, "GetDatasetIntegration", ::AWS::ObservabilityAdmin::GetDatasetIntegrationRequest, ::AWS::ObservabilityAdmin::GetDatasetIntegrationResponse, "POST", "/GetDatasetIntegration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Retrieves information about a specific S3 Table integration, including
    # its configuration, status, and metadata.
    rest_operation get_s3_table_integration, "GetS3TableIntegration", ::AWS::ObservabilityAdmin::GetS3TableIntegrationRequest, ::AWS::ObservabilityAdmin::GetS3TableIntegrationResponse, "POST", "/GetS3TableIntegration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Returns the current status of the resource tags for telemetry feature,
    # which enhances telemetry data with additional resource metadata from
    # Resource Explorer.
    rest_operation get_telemetry_enrichment_status, "GetTelemetryEnrichmentStatus", nil, ::AWS::ObservabilityAdmin::GetTelemetryEnrichmentStatusResponse, "POST", "/GetTelemetryEnrichmentStatus",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException]

    # Returns the current onboarding status of the telemetry config feature,
    # including the status of the feature and reason the feature failed to
    # start or stop.
    rest_operation get_telemetry_evaluation_status, "GetTelemetryEvaluationStatus", nil, ::AWS::ObservabilityAdmin::GetTelemetryEvaluationStatusResponse, "POST", "/GetTelemetryEvaluationStatus",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException]

    # This returns the onboarding status of the telemetry configuration
    # feature for the organization. It can only be called by a Management
    # Account of an Amazon Web Services Organization or an assigned
    # Delegated Admin Account of Amazon CloudWatch telemetry config.
    rest_operation get_telemetry_evaluation_status_for_organization, "GetTelemetryEvaluationStatusForOrganization", nil, ::AWS::ObservabilityAdmin::GetTelemetryEvaluationStatusForOrganizationResponse, "POST", "/GetTelemetryEvaluationStatusForOrganization",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # Retrieves the details of a specific telemetry rule in your account.
    rest_operation get_telemetry_rule, "GetTelemetryRule", ::AWS::ObservabilityAdmin::GetTelemetryRuleRequest, ::AWS::ObservabilityAdmin::GetTelemetryRuleResponse, "POST", "/GetTelemetryRule",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Retrieves the details of a specific organization telemetry rule. This
    # operation can only be called by the organization's management account
    # or a delegated administrator account.
    rest_operation get_telemetry_rule_for_organization, "GetTelemetryRuleForOrganization", ::AWS::ObservabilityAdmin::GetTelemetryRuleForOrganizationRequest, ::AWS::ObservabilityAdmin::GetTelemetryRuleForOrganizationResponse, "POST", "/GetTelemetryRuleForOrganization",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Returns the details of a third-party telemetry enrichment, including
    # its status and source configuration.
    rest_operation get_third_party_telemetry_enrichment, "GetThirdPartyTelemetryEnrichment", ::AWS::ObservabilityAdmin::GetThirdPartyTelemetryEnrichmentRequest, ::AWS::ObservabilityAdmin::GetThirdPartyTelemetryEnrichmentResponse, "POST", "/GetThirdPartyTelemetryEnrichment",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Lists all centralization rules in your organization. This operation
    # can only be called by the organization's management account or a
    # delegated administrator account.
    rest_operation list_centralization_rules_for_organization, "ListCentralizationRulesForOrganization", ::AWS::ObservabilityAdmin::ListCentralizationRulesForOrganizationRequest, ::AWS::ObservabilityAdmin::ListCentralizationRulesForOrganizationResponse, "POST", "/ListCentralizationRulesForOrganization",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # Lists the connectors in the account and Region. This operation returns
    # results in pages. To get the next page, pass the returned `NextToken`
    # in the next call. We recommend that you use pagination to ensure that
    # the operation returns quickly and successfully.
    rest_operation list_connectors, "ListConnectors", ::AWS::ObservabilityAdmin::ListConnectorsRequest, ::AWS::ObservabilityAdmin::ListConnectorsResponse, "POST", "/ListConnectors",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns the dataset integrations in your account.
    rest_operation list_dataset_integrations, "ListDatasetIntegrations", ::AWS::ObservabilityAdmin::ListDatasetIntegrationsRequest, ::AWS::ObservabilityAdmin::ListDatasetIntegrationsResponse, "POST", "/ListDatasetIntegrations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # Lists resources in your cloud provider that the connector can access,
    # such as management groups, subscriptions, resource types, Regions,
    # resources, and Event Hubs. Use the results to build a telemetry
    # manifest. This operation returns results in pages. To get the next
    # page, pass the returned `NextToken` in the next call. We recommend
    # that you use pagination to ensure that the operation returns quickly
    # and successfully.
    rest_operation list_resources_by_connector, "ListResourcesByConnector", ::AWS::ObservabilityAdmin::ListResourcesByConnectorRequest, ::AWS::ObservabilityAdmin::ListResourcesByConnectorResponse, "POST", "/ListResourcesByConnector",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns a list of telemetry configurations for Amazon Web Services
    # resources supported by telemetry config. For more information, see
    # [Auditing CloudWatch telemetry
    # configurations](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/telemetry-config-cloudwatch.html).
    rest_operation list_resource_telemetry, "ListResourceTelemetry", ::AWS::ObservabilityAdmin::ListResourceTelemetryRequest, ::AWS::ObservabilityAdmin::ListResourceTelemetryResponse, "POST", "/ListResourceTelemetry",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # Returns a list of telemetry configurations for Amazon Web Services
    # resources supported by telemetry config in the organization.
    rest_operation list_resource_telemetry_for_organization, "ListResourceTelemetryForOrganization", ::AWS::ObservabilityAdmin::ListResourceTelemetryForOrganizationRequest, ::AWS::ObservabilityAdmin::ListResourceTelemetryForOrganizationResponse, "POST", "/ListResourceTelemetryForOrganization",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # Lists all S3 Table integrations in your account. We recommend using
    # pagination to ensure that the operation returns quickly and
    # successfully.
    rest_operation list_s3_table_integrations, "ListS3TableIntegrations", ::AWS::ObservabilityAdmin::ListS3TableIntegrationsRequest, ::AWS::ObservabilityAdmin::ListS3TableIntegrationsResponse, "POST", "/ListS3TableIntegrations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # Lists all tags attached to the specified resource. Supports telemetry
    # rule resources, telemetry pipeline resources, and third-party
    # telemetry enrichment resources.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ObservabilityAdmin::ListTagsForResourceRequest, ::AWS::ObservabilityAdmin::ListTagsForResourceResponse, "POST", "/ListTagsForResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Lists all telemetry rules in your account. You can filter the results
    # by specifying a rule name prefix.
    rest_operation list_telemetry_rules, "ListTelemetryRules", ::AWS::ObservabilityAdmin::ListTelemetryRulesRequest, ::AWS::ObservabilityAdmin::ListTelemetryRulesResponse, "POST", "/ListTelemetryRules",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # Lists all telemetry rules in your organization. This operation can
    # only be called by the organization's management account or a delegated
    # administrator account.
    rest_operation list_telemetry_rules_for_organization, "ListTelemetryRulesForOrganization", ::AWS::ObservabilityAdmin::ListTelemetryRulesForOrganizationRequest, ::AWS::ObservabilityAdmin::ListTelemetryRulesForOrganizationResponse, "POST", "/ListTelemetryRulesForOrganization",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # Returns a summary of each third-party telemetry enrichment in your
    # account and Region. To get the full configuration of an enrichment,
    # use `GetThirdPartyTelemetryEnrichment`. The results are paginated. To
    # get the next page of results, use `NextToken`.
    rest_operation list_third_party_telemetry_enrichments, "ListThirdPartyTelemetryEnrichments", ::AWS::ObservabilityAdmin::ListThirdPartyTelemetryEnrichmentsRequest, ::AWS::ObservabilityAdmin::ListThirdPartyTelemetryEnrichmentsResponse, "POST", "/ListThirdPartyTelemetryEnrichments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # Creates or replaces the telemetry manifest of a connector. The
    # telemetry manifest declares which resources in your cloud provider to
    # collect telemetry from and which telemetry types to collect. To avoid
    # overwriting changes made by another caller, specify `ExpectedVersion`.
    rest_operation put_connector_telemetry_manifest, "PutConnectorTelemetryManifest", ::AWS::ObservabilityAdmin::PutConnectorTelemetryManifestRequest, ::AWS::ObservabilityAdmin::PutConnectorTelemetryManifestResponse, "POST", "/PutConnectorTelemetryManifest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Enables the resource tags for telemetry feature for your account,
    # which enhances telemetry data with additional resource metadata from
    # Resource Explorer to provide richer context for monitoring and
    # observability.
    rest_operation start_telemetry_enrichment, "StartTelemetryEnrichment", nil, ::AWS::ObservabilityAdmin::StartTelemetryEnrichmentResponse, "POST", "/StartTelemetryEnrichment",
      errors: [AccessDeniedException, ConflictException, InternalServerException, TooManyRequestsException]

    # This action begins onboarding the caller Amazon Web Services account
    # to the telemetry config feature.
    rest_operation start_telemetry_evaluation, "StartTelemetryEvaluation", ::AWS::ObservabilityAdmin::StartTelemetryEvaluationRequest, nil, "POST", "/StartTelemetryEvaluation", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # This actions begins onboarding the organization and all member
    # accounts to the telemetry config feature.
    rest_operation start_telemetry_evaluation_for_organization, "StartTelemetryEvaluationForOrganization", ::AWS::ObservabilityAdmin::StartTelemetryEvaluationForOrganizationRequest, nil, "POST", "/StartTelemetryEvaluationForOrganization", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # Starts a third-party telemetry enrichment. An enrichment adds resource
    # metadata, such as tags, from a third-party telemetry source to the
    # telemetry that CloudWatch receives from the resources of that source.
    #
    # You specify an Amazon Web Services Config connector for your
    # third-party environment, such as a Microsoft Azure tenant. You can use
    # each connector for only one enrichment.
    #
    # To use this operation, you must have the
    # `config:PutThirdPartyServiceLinkedConfigurationRecorder` permission.
    # If the Amazon Web Services Config service-linked role does not exist
    # in your account, you must also have the `iam:CreateServiceLinkedRole`
    # permission.
    rest_operation start_third_party_telemetry_enrichment, "StartThirdPartyTelemetryEnrichment", ::AWS::ObservabilityAdmin::StartThirdPartyTelemetryEnrichmentRequest, ::AWS::ObservabilityAdmin::StartThirdPartyTelemetryEnrichmentResponse, "POST", "/StartThirdPartyTelemetryEnrichment",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, TooManyRequestsException, ValidationException]

    # Disables the resource tags for telemetry feature for your account,
    # stopping the enhancement of telemetry data with additional resource
    # metadata.
    rest_operation stop_telemetry_enrichment, "StopTelemetryEnrichment", nil, ::AWS::ObservabilityAdmin::StopTelemetryEnrichmentResponse, "POST", "/StopTelemetryEnrichment",
      errors: [AccessDeniedException, ConflictException, InternalServerException, TooManyRequestsException]

    # This action begins offboarding the caller Amazon Web Services account
    # from the telemetry config feature.
    rest_operation stop_telemetry_evaluation, "StopTelemetryEvaluation", nil, nil, "POST", "/StopTelemetryEvaluation", return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # This action offboards the Organization of the caller Amazon Web
    # Services account from the telemetry config feature.
    rest_operation stop_telemetry_evaluation_for_organization, "StopTelemetryEvaluationForOrganization", nil, nil, "POST", "/StopTelemetryEvaluationForOrganization", return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # Stops a third-party telemetry enrichment. CloudWatch stops adding
    # resource metadata from the third-party telemetry source to your
    # telemetry.
    #
    # To use this operation, you must have the
    # `config:DeleteServiceLinkedConfigurationRecorder` permission.
    rest_operation stop_third_party_telemetry_enrichment, "StopThirdPartyTelemetryEnrichment", ::AWS::ObservabilityAdmin::StopThirdPartyTelemetryEnrichmentRequest, ::AWS::ObservabilityAdmin::StopThirdPartyTelemetryEnrichmentResponse, "POST", "/StopThirdPartyTelemetryEnrichment",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Adds or updates tags for a resource. Supports telemetry rule
    # resources, telemetry pipeline resources, and third-party telemetry
    # enrichment resources.
    rest_operation tag_resource, "TagResource", ::AWS::ObservabilityAdmin::TagResourceRequest, nil, "POST", "/TagResource", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, TooManyRequestsException, ValidationException]

    # Tests a pipeline configuration with sample records to validate data
    # processing before deployment. This operation helps ensure your
    # pipeline configuration works as expected.
    rest_operation test_telemetry_pipeline, "TestTelemetryPipeline", ::AWS::ObservabilityAdmin::TestTelemetryPipelineRequest, ::AWS::ObservabilityAdmin::TestTelemetryPipelineResponse, "POST", "/TestTelemetryPipeline",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # Removes tags from a resource. Supports telemetry rule resources,
    # telemetry pipeline resources, and third-party telemetry enrichment
    # resources.
    rest_operation untag_resource, "UntagResource", ::AWS::ObservabilityAdmin::UntagResourceRequest, nil, "POST", "/UntagResource", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Updates an existing centralization rule that applies across an Amazon
    # Web Services Organization. This operation can only be called by the
    # organization's management account or a delegated administrator
    # account.
    rest_operation update_centralization_rule_for_organization, "UpdateCentralizationRuleForOrganization", ::AWS::ObservabilityAdmin::UpdateCentralizationRuleForOrganizationRequest, ::AWS::ObservabilityAdmin::UpdateCentralizationRuleForOrganizationResponse, "POST", "/UpdateCentralizationRuleForOrganization",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, TooManyRequestsException, ValidationException]

    # Updates a dataset integration for the caller's account in the current
    # region. This operation is idempotent; if you submit the same update
    # more than once, each call succeeds.
    rest_operation update_dataset_integration, "UpdateDatasetIntegration", ::AWS::ObservabilityAdmin::UpdateDatasetIntegrationRequest, ::AWS::ObservabilityAdmin::UpdateDatasetIntegrationResponse, "POST", "/UpdateDatasetIntegration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Updates an existing telemetry rule in your account. If multiple users
    # attempt to modify the same telemetry rule simultaneously, a
    # ConflictException is returned to provide specific error information
    # for concurrent modification scenarios.
    rest_operation update_telemetry_rule, "UpdateTelemetryRule", ::AWS::ObservabilityAdmin::UpdateTelemetryRuleRequest, ::AWS::ObservabilityAdmin::UpdateTelemetryRuleResponse, "POST", "/UpdateTelemetryRule",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, TooManyRequestsException, ValidationException]

    # Updates an existing telemetry rule that applies across an Amazon Web
    # Services Organization. This operation can only be called by the
    # organization's management account or a delegated administrator
    # account.
    rest_operation update_telemetry_rule_for_organization, "UpdateTelemetryRuleForOrganization", ::AWS::ObservabilityAdmin::UpdateTelemetryRuleForOrganizationRequest, ::AWS::ObservabilityAdmin::UpdateTelemetryRuleForOrganizationResponse, "POST", "/UpdateTelemetryRuleForOrganization",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, TooManyRequestsException, ValidationException]

    # Validates a pipeline configuration without creating the pipeline. This
    # operation checks the configuration for syntax errors and compatibility
    # issues.
    rest_operation validate_telemetry_pipeline_configuration, "ValidateTelemetryPipelineConfiguration", ::AWS::ObservabilityAdmin::ValidateTelemetryPipelineConfigurationRequest, ::AWS::ObservabilityAdmin::ValidateTelemetryPipelineConfigurationResponse, "POST", "/ValidateTelemetryPipelineConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # Creates a telemetry pipeline for processing and transforming telemetry
    # data. The pipeline defines how data flows from sources through
    # processors to destinations, enabling data transformation and
    # delivering capabilities.
    rest_operation create_telemetry_pipeline, "CreateTelemetryPipeline", ::AWS::ObservabilityAdmin::CreateTelemetryPipelineRequest, ::AWS::ObservabilityAdmin::CreateTelemetryPipelineResponse, "POST", "/CreateTelemetryPipeline",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, TooManyRequestsException, ValidationException]

    # Retrieves information about a specific telemetry pipeline, including
    # its configuration, status, and metadata.
    rest_operation get_telemetry_pipeline, "GetTelemetryPipeline", ::AWS::ObservabilityAdmin::GetTelemetryPipelineRequest, ::AWS::ObservabilityAdmin::GetTelemetryPipelineResponse, "POST", "/GetTelemetryPipeline",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Updates the configuration of an existing telemetry pipeline.
    #
    # **Note:**
    #
    # The following attributes cannot be updated after pipeline creation:
    #
    # - **Pipeline name** - The pipeline name is immutable
    # - **Pipeline ARN** - The ARN is automatically generated and cannot be
    #   changed
    # - **Source type** - Once a pipeline is created with a specific source
    #   type (such as S3, CloudWatch Logs, GitHub, or third-party sources),
    #   it cannot be changed to a different source type
    #
    # Processors can be added, removed, or modified. However, some
    # processors are not supported for third-party pipelines and cannot be
    # added through updates.
    #
    # **Source-Specific Update Rules**
    #
    # CloudWatch Logs Sources (Vended and Custom)
    #
    # **Updatable:** `sts_role_arn`
    #
    # **Fixed:** `data_source_name`, `data_source_type`, sink (must remain
    # `@original`)
    #
    # S3 Sources (Crowdstrike, Zscaler, SentinelOne, Custom)
    #
    # **Updatable:** All SQS configuration parameters, `sts_role_arn`, codec
    # settings, compression type, bucket ownership settings, sink log group
    #
    # **Fixed:** `notification_type`, `aws.region`
    #
    # GitHub Audit Logs
    #
    # **Updatable:** All Amazon Web Services Secrets Manager attributes,
    # `scope` (can switch between ORGANIZATION/ENTERPRISE), `organization`
    # or `enterprise` name, `range`, authentication credentials (PAT or
    # GitHub App)
    #
    # Microsoft Sources (Entra ID, Office365, Windows)
    #
    # **Updatable:** All Amazon Web Services Secrets Manager attributes,
    # `tenant_id`, `workspace_id` (Windows only), OAuth2 credentials
    # (`client_id`, `client_secret`)
    #
    # Okta Sources (SSO, Auth0)
    #
    # **Updatable:** All Amazon Web Services Secrets Manager attributes,
    # `domain`, `range`, OAuth2 credentials (`client_id`, `client_secret`)
    #
    # Palo Alto Networks
    #
    # **Updatable:** All Amazon Web Services Secrets Manager attributes,
    # `hostname`, basic authentication credentials (`username`, `password`)
    #
    # ServiceNow CMDB
    #
    # **Updatable:** All Amazon Web Services Secrets Manager attributes,
    # `instance_url`, `range`, OAuth2 credentials (`client_id`,
    # `client_secret`)
    #
    # Wiz CNAPP
    #
    # **Updatable:** All Amazon Web Services Secrets Manager attributes,
    # `region`, `range`, OAuth2 credentials (`client_id`, `client_secret`)
    rest_operation update_telemetry_pipeline, "UpdateTelemetryPipeline", ::AWS::ObservabilityAdmin::UpdateTelemetryPipelineRequest, ::AWS::ObservabilityAdmin::UpdateTelemetryPipelineResponse, "POST", "/UpdateTelemetryPipeline",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Deletes a telemetry pipeline and its associated resources. This
    # operation stops data processing and removes the pipeline
    # configuration.
    rest_operation delete_telemetry_pipeline, "DeleteTelemetryPipeline", ::AWS::ObservabilityAdmin::DeleteTelemetryPipelineRequest, ::AWS::ObservabilityAdmin::DeleteTelemetryPipelineResponse, "POST", "/DeleteTelemetryPipeline",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    # Returns a list of telemetry pipelines in your account. Returns up to
    # 100 results. If more than 100 telemetry pipelines exist, include the
    # `NextToken` value from the response to retrieve the next set of
    # results.
    rest_operation list_telemetry_pipelines, "ListTelemetryPipelines", ::AWS::ObservabilityAdmin::ListTelemetryPipelinesRequest, ::AWS::ObservabilityAdmin::ListTelemetryPipelinesResponse, "POST", "/ListTelemetryPipelines",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException]

    # Starts a refresh of an external-cloud telemetry pipeline. The refresh
    # re-reads the connector's telemetry manifest and re-discovers the
    # sources in scope.
    #
    # The pipeline must be in the `ACTIVE` or `UPDATE_FAILED` state, with no
    # refresh already running. You can use `GetTelemetryPipeline` to track
    # the refresh.
    rest_operation start_telemetry_pipeline_refresh, "StartTelemetryPipelineRefresh", ::AWS::ObservabilityAdmin::StartTelemetryPipelineRefreshRequest, ::AWS::ObservabilityAdmin::StartTelemetryPipelineRefreshResponse, "POST", "/StartTelemetryPipelineRefresh",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException]

    def list_centralization_rules_for_organization_pages(input : ListCentralizationRulesForOrganizationRequest) : ::Iterator(ListCentralizationRulesForOrganizationResponse)
      Paginators::ListCentralizationRulesForOrganization.new(self, input)
    end

    define_kwargs_overload(:list_centralization_rules_for_organization_pages, ListCentralizationRulesForOrganizationRequest, ::Iterator(ListCentralizationRulesForOrganizationResponse))

    def list_centralization_rules_for_organization_each_item(input : ListCentralizationRulesForOrganizationRequest) : ::Iterator(CentralizationRuleSummary)
      list_centralization_rules_for_organization_pages(input).flat_map do |page|
        page.centralization_rule_summaries || ::Array(CentralizationRuleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_centralization_rules_for_organization_each_item, ListCentralizationRulesForOrganizationRequest, ::Iterator(CentralizationRuleSummary))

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

    def list_dataset_integrations_pages(input : ListDatasetIntegrationsRequest) : ::Iterator(ListDatasetIntegrationsResponse)
      Paginators::ListDatasetIntegrations.new(self, input)
    end

    define_kwargs_overload(:list_dataset_integrations_pages, ListDatasetIntegrationsRequest, ::Iterator(ListDatasetIntegrationsResponse))

    def list_dataset_integrations_each_item(input : ListDatasetIntegrationsRequest) : ::Iterator(DatasetIntegrationSummary)
      list_dataset_integrations_pages(input).flat_map do |page|
        page.dataset_integration_summaries || ::Array(DatasetIntegrationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dataset_integrations_each_item, ListDatasetIntegrationsRequest, ::Iterator(DatasetIntegrationSummary))

    def list_resource_telemetry_pages(input : ListResourceTelemetryRequest) : ::Iterator(ListResourceTelemetryResponse)
      Paginators::ListResourceTelemetry.new(self, input)
    end

    define_kwargs_overload(:list_resource_telemetry_pages, ListResourceTelemetryRequest, ::Iterator(ListResourceTelemetryResponse))

    def list_resource_telemetry_each_item(input : ListResourceTelemetryRequest) : ::Iterator(TelemetryConfiguration)
      list_resource_telemetry_pages(input).flat_map do |page|
        page.telemetry_configurations || ::Array(TelemetryConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_telemetry_each_item, ListResourceTelemetryRequest, ::Iterator(TelemetryConfiguration))

    def list_resource_telemetry_for_organization_pages(input : ListResourceTelemetryForOrganizationRequest) : ::Iterator(ListResourceTelemetryForOrganizationResponse)
      Paginators::ListResourceTelemetryForOrganization.new(self, input)
    end

    define_kwargs_overload(:list_resource_telemetry_for_organization_pages, ListResourceTelemetryForOrganizationRequest, ::Iterator(ListResourceTelemetryForOrganizationResponse))

    def list_resource_telemetry_for_organization_each_item(input : ListResourceTelemetryForOrganizationRequest) : ::Iterator(TelemetryConfiguration)
      list_resource_telemetry_for_organization_pages(input).flat_map do |page|
        page.telemetry_configurations || ::Array(TelemetryConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_telemetry_for_organization_each_item, ListResourceTelemetryForOrganizationRequest, ::Iterator(TelemetryConfiguration))

    def list_s3_table_integrations_pages(input : ListS3TableIntegrationsRequest) : ::Iterator(ListS3TableIntegrationsResponse)
      Paginators::ListS3TableIntegrations.new(self, input)
    end

    define_kwargs_overload(:list_s3_table_integrations_pages, ListS3TableIntegrationsRequest, ::Iterator(ListS3TableIntegrationsResponse))

    def list_s3_table_integrations_each_item(input : ListS3TableIntegrationsRequest) : ::Iterator(IntegrationSummary)
      list_s3_table_integrations_pages(input).flat_map do |page|
        page.integration_summaries || ::Array(IntegrationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_s3_table_integrations_each_item, ListS3TableIntegrationsRequest, ::Iterator(IntegrationSummary))

    def list_telemetry_rules_pages(input : ListTelemetryRulesRequest) : ::Iterator(ListTelemetryRulesResponse)
      Paginators::ListTelemetryRules.new(self, input)
    end

    define_kwargs_overload(:list_telemetry_rules_pages, ListTelemetryRulesRequest, ::Iterator(ListTelemetryRulesResponse))

    def list_telemetry_rules_each_item(input : ListTelemetryRulesRequest) : ::Iterator(TelemetryRuleSummary)
      list_telemetry_rules_pages(input).flat_map do |page|
        page.telemetry_rule_summaries || ::Array(TelemetryRuleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_telemetry_rules_each_item, ListTelemetryRulesRequest, ::Iterator(TelemetryRuleSummary))

    def list_telemetry_rules_for_organization_pages(input : ListTelemetryRulesForOrganizationRequest) : ::Iterator(ListTelemetryRulesForOrganizationResponse)
      Paginators::ListTelemetryRulesForOrganization.new(self, input)
    end

    define_kwargs_overload(:list_telemetry_rules_for_organization_pages, ListTelemetryRulesForOrganizationRequest, ::Iterator(ListTelemetryRulesForOrganizationResponse))

    def list_telemetry_rules_for_organization_each_item(input : ListTelemetryRulesForOrganizationRequest) : ::Iterator(TelemetryRuleSummary)
      list_telemetry_rules_for_organization_pages(input).flat_map do |page|
        page.telemetry_rule_summaries || ::Array(TelemetryRuleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_telemetry_rules_for_organization_each_item, ListTelemetryRulesForOrganizationRequest, ::Iterator(TelemetryRuleSummary))

    def list_third_party_telemetry_enrichments_pages(input : ListThirdPartyTelemetryEnrichmentsRequest) : ::Iterator(ListThirdPartyTelemetryEnrichmentsResponse)
      Paginators::ListThirdPartyTelemetryEnrichments.new(self, input)
    end

    define_kwargs_overload(:list_third_party_telemetry_enrichments_pages, ListThirdPartyTelemetryEnrichmentsRequest, ::Iterator(ListThirdPartyTelemetryEnrichmentsResponse))

    def list_third_party_telemetry_enrichments_each_item(input : ListThirdPartyTelemetryEnrichmentsRequest) : ::Iterator(ThirdPartyTelemetryEnrichmentSummary)
      list_third_party_telemetry_enrichments_pages(input).flat_map do |page|
        page.telemetry_enrichments || ::Array(ThirdPartyTelemetryEnrichmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_third_party_telemetry_enrichments_each_item, ListThirdPartyTelemetryEnrichmentsRequest, ::Iterator(ThirdPartyTelemetryEnrichmentSummary))

    def list_telemetry_pipelines_pages(input : ListTelemetryPipelinesRequest) : ::Iterator(ListTelemetryPipelinesResponse)
      Paginators::ListTelemetryPipelines.new(self, input)
    end

    define_kwargs_overload(:list_telemetry_pipelines_pages, ListTelemetryPipelinesRequest, ::Iterator(ListTelemetryPipelinesResponse))

    def list_telemetry_pipelines_each_item(input : ListTelemetryPipelinesRequest) : ::Iterator(TelemetryPipelineSummary)
      list_telemetry_pipelines_pages(input).flat_map do |page|
        page.pipeline_summaries || ::Array(TelemetryPipelineSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_telemetry_pipelines_each_item, ListTelemetryPipelinesRequest, ::Iterator(TelemetryPipelineSummary))
    OPERATIONS = {
      {name: :create_centralization_rule_for_organization, input: CreateCentralizationRuleForOrganizationRequest, output: CreateCentralizationRuleForOrganizationResponse, kind: :request},
      {name: :create_connector, input: CreateConnectorRequest, output: CreateConnectorResponse, kind: :request},
      {name: :create_dataset_integration, input: CreateDatasetIntegrationRequest, output: CreateDatasetIntegrationResponse, kind: :request},
      {name: :create_s3_table_integration, input: CreateS3TableIntegrationRequest, output: CreateS3TableIntegrationResponse, kind: :request},
      {name: :create_telemetry_rule, input: CreateTelemetryRuleRequest, output: CreateTelemetryRuleResponse, kind: :request},
      {name: :create_telemetry_rule_for_organization, input: CreateTelemetryRuleForOrganizationRequest, output: CreateTelemetryRuleForOrganizationResponse, kind: :request},
      {name: :delete_centralization_rule_for_organization, input: DeleteCentralizationRuleForOrganizationRequest, output: Nil, kind: :request},
      {name: :delete_connector, input: DeleteConnectorRequest, output: DeleteConnectorResponse, kind: :request},
      {name: :delete_dataset_integration, input: DeleteDatasetIntegrationRequest, output: Nil, kind: :request},
      {name: :delete_s3_table_integration, input: DeleteS3TableIntegrationRequest, output: Nil, kind: :request},
      {name: :delete_telemetry_rule, input: DeleteTelemetryRuleRequest, output: Nil, kind: :request},
      {name: :delete_telemetry_rule_for_organization, input: DeleteTelemetryRuleForOrganizationRequest, output: Nil, kind: :request},
      {name: :get_centralization_rule_for_organization, input: GetCentralizationRuleForOrganizationRequest, output: GetCentralizationRuleForOrganizationResponse, kind: :request},
      {name: :get_connector, input: GetConnectorRequest, output: GetConnectorResponse, kind: :request},
      {name: :get_connector_telemetry_manifest, input: GetConnectorTelemetryManifestRequest, output: GetConnectorTelemetryManifestResponse, kind: :request},
      {name: :get_connector_telemetry_setup, input: GetConnectorTelemetrySetupRequest, output: GetConnectorTelemetrySetupResponse, kind: :request},
      {name: :get_dataset_integration, input: GetDatasetIntegrationRequest, output: GetDatasetIntegrationResponse, kind: :request},
      {name: :get_s3_table_integration, input: GetS3TableIntegrationRequest, output: GetS3TableIntegrationResponse, kind: :request},
      {name: :get_telemetry_enrichment_status, input: ::Nil, output: GetTelemetryEnrichmentStatusResponse, kind: :unit_input},
      {name: :get_telemetry_evaluation_status, input: ::Nil, output: GetTelemetryEvaluationStatusResponse, kind: :unit_input},
      {name: :get_telemetry_evaluation_status_for_organization, input: ::Nil, output: GetTelemetryEvaluationStatusForOrganizationResponse, kind: :unit_input},
      {name: :get_telemetry_rule, input: GetTelemetryRuleRequest, output: GetTelemetryRuleResponse, kind: :request},
      {name: :get_telemetry_rule_for_organization, input: GetTelemetryRuleForOrganizationRequest, output: GetTelemetryRuleForOrganizationResponse, kind: :request},
      {name: :get_third_party_telemetry_enrichment, input: GetThirdPartyTelemetryEnrichmentRequest, output: GetThirdPartyTelemetryEnrichmentResponse, kind: :request},
      {name: :list_centralization_rules_for_organization, input: ListCentralizationRulesForOrganizationRequest, output: ListCentralizationRulesForOrganizationResponse, kind: :request},
      {name: :list_connectors, input: ListConnectorsRequest, output: ListConnectorsResponse, kind: :request},
      {name: :list_dataset_integrations, input: ListDatasetIntegrationsRequest, output: ListDatasetIntegrationsResponse, kind: :request},
      {name: :list_resources_by_connector, input: ListResourcesByConnectorRequest, output: ListResourcesByConnectorResponse, kind: :request},
      {name: :list_resource_telemetry, input: ListResourceTelemetryRequest, output: ListResourceTelemetryResponse, kind: :request},
      {name: :list_resource_telemetry_for_organization, input: ListResourceTelemetryForOrganizationRequest, output: ListResourceTelemetryForOrganizationResponse, kind: :request},
      {name: :list_s3_table_integrations, input: ListS3TableIntegrationsRequest, output: ListS3TableIntegrationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_telemetry_rules, input: ListTelemetryRulesRequest, output: ListTelemetryRulesResponse, kind: :request},
      {name: :list_telemetry_rules_for_organization, input: ListTelemetryRulesForOrganizationRequest, output: ListTelemetryRulesForOrganizationResponse, kind: :request},
      {name: :list_third_party_telemetry_enrichments, input: ListThirdPartyTelemetryEnrichmentsRequest, output: ListThirdPartyTelemetryEnrichmentsResponse, kind: :request},
      {name: :put_connector_telemetry_manifest, input: PutConnectorTelemetryManifestRequest, output: PutConnectorTelemetryManifestResponse, kind: :request},
      {name: :start_telemetry_enrichment, input: ::Nil, output: StartTelemetryEnrichmentResponse, kind: :unit_input},
      {name: :start_telemetry_evaluation, input: StartTelemetryEvaluationRequest, output: Nil, kind: :request},
      {name: :start_telemetry_evaluation_for_organization, input: StartTelemetryEvaluationForOrganizationRequest, output: Nil, kind: :request},
      {name: :start_third_party_telemetry_enrichment, input: StartThirdPartyTelemetryEnrichmentRequest, output: StartThirdPartyTelemetryEnrichmentResponse, kind: :request},
      {name: :stop_telemetry_enrichment, input: ::Nil, output: StopTelemetryEnrichmentResponse, kind: :unit_input},
      {name: :stop_telemetry_evaluation, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :stop_telemetry_evaluation_for_organization, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :stop_third_party_telemetry_enrichment, input: StopThirdPartyTelemetryEnrichmentRequest, output: StopThirdPartyTelemetryEnrichmentResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :test_telemetry_pipeline, input: TestTelemetryPipelineRequest, output: TestTelemetryPipelineResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_centralization_rule_for_organization, input: UpdateCentralizationRuleForOrganizationRequest, output: UpdateCentralizationRuleForOrganizationResponse, kind: :request},
      {name: :update_dataset_integration, input: UpdateDatasetIntegrationRequest, output: UpdateDatasetIntegrationResponse, kind: :request},
      {name: :update_telemetry_rule, input: UpdateTelemetryRuleRequest, output: UpdateTelemetryRuleResponse, kind: :request},
      {name: :update_telemetry_rule_for_organization, input: UpdateTelemetryRuleForOrganizationRequest, output: UpdateTelemetryRuleForOrganizationResponse, kind: :request},
      {name: :validate_telemetry_pipeline_configuration, input: ValidateTelemetryPipelineConfigurationRequest, output: ValidateTelemetryPipelineConfigurationResponse, kind: :request},
      {name: :create_telemetry_pipeline, input: CreateTelemetryPipelineRequest, output: CreateTelemetryPipelineResponse, kind: :request},
      {name: :get_telemetry_pipeline, input: GetTelemetryPipelineRequest, output: GetTelemetryPipelineResponse, kind: :request},
      {name: :update_telemetry_pipeline, input: UpdateTelemetryPipelineRequest, output: UpdateTelemetryPipelineResponse, kind: :request},
      {name: :delete_telemetry_pipeline, input: DeleteTelemetryPipelineRequest, output: DeleteTelemetryPipelineResponse, kind: :request},
      {name: :list_telemetry_pipelines, input: ListTelemetryPipelinesRequest, output: ListTelemetryPipelinesResponse, kind: :request},
      {name: :start_telemetry_pipeline_refresh, input: StartTelemetryPipelineRefreshRequest, output: StartTelemetryPipelineRefreshResponse, kind: :request},
    }
  end
end
