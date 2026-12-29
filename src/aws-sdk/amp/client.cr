require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Amp
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "aps", sdk_id: "amp")
    end

    private RETRYABLE_ERRORS_GETDEFAULTSCRAPERCONFIGURATION      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESCRAPER                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBESCRAPER                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESCRAPER                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESCRAPER                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSCRAPERS                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBESCRAPERLOGGINGCONFIGURATION = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATESCRAPERLOGGINGCONFIGURATION   = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETESCRAPERLOGGINGCONFIGURATION   = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEWORKSPACE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEWORKSPACE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEWORKSPACEALIAS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEWORKSPACE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWORKSPACES                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEALERTMANAGERDEFINITION      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTALERTMANAGERDEFINITION           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEALERTMANAGERDEFINITION        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEALERTMANAGERDEFINITION        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEANOMALYDETECTOR               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEANOMALYDETECTOR             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEANOMALYDETECTOR               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTANOMALYDETECTOR                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTANOMALYDETECTORS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBELOGGINGCONFIGURATION        = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATELOGGINGCONFIGURATION          = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETELOGGINGCONFIGURATION          = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATELOGGINGCONFIGURATION          = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DESCRIBEQUERYLOGGINGCONFIGURATION   = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATEQUERYLOGGINGCONFIGURATION     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETEQUERYLOGGINGCONFIGURATION     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEQUERYLOGGINGCONFIGURATION     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DESCRIBERULEGROUPSNAMESPACE         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTRULEGROUPSNAMESPACE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERULEGROUPSNAMESPACE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATERULEGROUPSNAMESPACE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRULEGROUPSNAMESPACES            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEWORKSPACECONFIGURATION      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEWORKSPACECONFIGURATION        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBERESOURCEPOLICY              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERESOURCEPOLICY                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTRESOURCEPOLICY                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # The `GetDefaultScraperConfiguration` operation returns the default
    # scraper configuration used when Amazon EKS creates a scraper for you.
    rest_operation get_default_scraper_configuration, "GetDefaultScraperConfiguration", ::AWS::Amp::GetDefaultScraperConfigurationRequest, ::AWS::Amp::GetDefaultScraperConfigurationResponse, "GET", "/scraperconfiguration",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDEFAULTSCRAPERCONFIGURATION}

    # The `ListTagsForResource` operation returns the tags that are
    # associated with an Amazon Managed Service for Prometheus resource.
    # Currently, the only resources that can be tagged are scrapers,
    # workspaces, and rule groups namespaces.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Amp::ListTagsForResourceRequest, ::AWS::Amp::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # The `TagResource` operation associates tags with an Amazon Managed
    # Service for Prometheus resource. The only resources that can be tagged
    # are rule groups namespaces, scrapers, and workspaces.
    #
    # If you specify a new tag key for the resource, this tag is appended to
    # the list of tags associated with the resource. If you specify a tag
    # key that is already associated with the resource, the new tag value
    # that you specify replaces the previous value for that tag. To remove a
    # tag, use `UntagResource`.
    rest_operation tag_resource, "TagResource", ::AWS::Amp::TagResourceRequest, ::AWS::Amp::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Removes the specified tags from an Amazon Managed Service for
    # Prometheus resource. The only resources that can be tagged are rule
    # groups namespaces, scrapers, and workspaces.
    rest_operation untag_resource, "UntagResource", ::AWS::Amp::UntagResourceRequest, ::AWS::Amp::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Creates a scraper to collect metrics from Prometheus-compatible
    # sources. The scraper sends the collected metrics to Amazon Managed
    # Service for Prometheus workspaces or CloudWatch datasets. You can
    # configure scrapers to collect metrics from Amazon EKS clusters, Amazon
    # MSK clusters, or from VPC-based sources that support DNS-based service
    # discovery. Scrapers are flexible. You can configure a scraper to
    # control which metrics to collect, the frequency of collection, which
    # transformations to apply to the metrics, and more.
    #
    # An IAM role will be created for you that Amazon Managed Service for
    # Prometheus uses to access the metrics in your source. You must
    # configure this role with a policy that allows it to scrape metrics
    # from your source. For Amazon EKS sources, see [Configuring your Amazon
    # EKS
    # cluster](https://docs.aws.amazon.com/prometheus/latest/userguide/AMP-collector-how-to.html#AMP-collector-eks-setup)
    # in the *Amazon Managed Service for Prometheus User Guide*. For a Kafka
    # exporter, grant this role access with a cluster policy on the Amazon
    # MSK cluster instead. For details, see `KafkaExporterConfiguration`.
    #
    # The `scrapeConfiguration` parameter contains the base-64 encoded YAML
    # configuration for the scraper.
    #
    # When creating a scraper, the service creates a `Network Interface` in
    # each **Availability Zone** that are passed into `CreateScraper`
    # through subnets. These network interfaces are used to connect to your
    # source within the VPC for scraping metrics.
    #
    # **Note:**
    #
    # For more information about collectors, including what metrics are
    # collected, and how to configure the scraper, see [Using an Amazon Web
    # Services managed
    # collector](https://docs.aws.amazon.com/prometheus/latest/userguide/AMP-collector-how-to.html)
    # in the *Amazon Managed Service for Prometheus User Guide*.
    rest_operation create_scraper, "CreateScraper", ::AWS::Amp::CreateScraperRequest, ::AWS::Amp::CreateScraperResponse, "POST", "/scrapers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESCRAPER},
      idempotency_token: true

    # The `DescribeScraper` operation displays information about an existing
    # scraper.
    rest_operation describe_scraper, "DescribeScraper", ::AWS::Amp::DescribeScraperRequest, ::AWS::Amp::DescribeScraperResponse, "GET", "/scrapers/{scraperId}", path_shape: "DescribeScraperRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBESCRAPER}

    # Updates an existing scraper.
    #
    # You can't use this function to update the source from which the
    # scraper is collecting metrics. To change the source, delete the
    # scraper and create a new one.
    rest_operation update_scraper, "UpdateScraper", ::AWS::Amp::UpdateScraperRequest, ::AWS::Amp::UpdateScraperResponse, "PUT", "/scrapers/{scraperId}", path_shape: "UpdateScraperRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESCRAPER},
      idempotency_token: true

    # The `DeleteScraper` operation deletes one scraper, and stops any
    # metrics collection that the scraper performs.
    rest_operation delete_scraper, "DeleteScraper", ::AWS::Amp::DeleteScraperRequest, ::AWS::Amp::DeleteScraperResponse, "DELETE", "/scrapers/{scraperId}", path_shape: "DeleteScraperRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESCRAPER},
      idempotency_token: true

    # The `ListScrapers` operation lists all of the scrapers in your
    # account. This includes scrapers being created or deleted. You can
    # optionally filter the returned list.
    rest_operation list_scrapers, "ListScrapers", ::AWS::Amp::ListScrapersRequest, ::AWS::Amp::ListScrapersResponse, "GET", "/scrapers",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSCRAPERS}

    # Describes the logging configuration for a Amazon Managed Service for
    # Prometheus scraper.
    rest_operation describe_scraper_logging_configuration, "DescribeScraperLoggingConfiguration", ::AWS::Amp::DescribeScraperLoggingConfigurationRequest, ::AWS::Amp::DescribeScraperLoggingConfigurationResponse, "GET", "/scrapers/{scraperId}/logging-configuration", path_shape: "DescribeScraperLoggingConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBESCRAPERLOGGINGCONFIGURATION}

    # Updates the logging configuration for a Amazon Managed Service for
    # Prometheus scraper.
    rest_operation update_scraper_logging_configuration, "UpdateScraperLoggingConfiguration", ::AWS::Amp::UpdateScraperLoggingConfigurationRequest, ::AWS::Amp::UpdateScraperLoggingConfigurationResponse, "PUT", "/scrapers/{scraperId}/logging-configuration", path_shape: "UpdateScraperLoggingConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESCRAPERLOGGINGCONFIGURATION}

    # Deletes the logging configuration for a Amazon Managed Service for
    # Prometheus scraper.
    rest_operation delete_scraper_logging_configuration, "DeleteScraperLoggingConfiguration", ::AWS::Amp::DeleteScraperLoggingConfigurationRequest, nil, "DELETE", "/scrapers/{scraperId}/logging-configuration", return_type: Nil, path_shape: "DeleteScraperLoggingConfigurationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESCRAPERLOGGINGCONFIGURATION},
      idempotency_token: true

    # Creates a Prometheus workspace. A workspace is a logical space
    # dedicated to the storage and querying of Prometheus metrics. You can
    # have one or more workspaces in each Region in your account.
    rest_operation create_workspace, "CreateWorkspace", ::AWS::Amp::CreateWorkspaceRequest, ::AWS::Amp::CreateWorkspaceResponse, "POST", "/workspaces",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWORKSPACE},
      idempotency_token: true

    # Returns information about an existing workspace.
    rest_operation describe_workspace, "DescribeWorkspace", ::AWS::Amp::DescribeWorkspaceRequest, ::AWS::Amp::DescribeWorkspaceResponse, "GET", "/workspaces/{workspaceId}", path_shape: "DescribeWorkspaceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEWORKSPACE}

    # Updates the alias of an existing workspace.
    rest_operation update_workspace_alias, "UpdateWorkspaceAlias", ::AWS::Amp::UpdateWorkspaceAliasRequest, nil, "POST", "/workspaces/{workspaceId}/alias", return_type: Nil, path_shape: "UpdateWorkspaceAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEWORKSPACEALIAS},
      idempotency_token: true

    # Deletes an existing workspace.
    #
    # **Note:**
    #
    # When you delete a workspace, the data that has been ingested into it
    # is not immediately deleted. It will be permanently deleted within one
    # month.
    rest_operation delete_workspace, "DeleteWorkspace", ::AWS::Amp::DeleteWorkspaceRequest, nil, "DELETE", "/workspaces/{workspaceId}", return_type: Nil, path_shape: "DeleteWorkspaceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWORKSPACE},
      idempotency_token: true

    # Lists all of the Amazon Managed Service for Prometheus workspaces in
    # your account. This includes workspaces being created or deleted.
    rest_operation list_workspaces, "ListWorkspaces", ::AWS::Amp::ListWorkspacesRequest, ::AWS::Amp::ListWorkspacesResponse, "GET", "/workspaces",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWORKSPACES}

    # Retrieves the full information about the alert manager definition for
    # a workspace.
    rest_operation describe_alert_manager_definition, "DescribeAlertManagerDefinition", ::AWS::Amp::DescribeAlertManagerDefinitionRequest, ::AWS::Amp::DescribeAlertManagerDefinitionResponse, "GET", "/workspaces/{workspaceId}/alertmanager/definition", path_shape: "DescribeAlertManagerDefinitionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEALERTMANAGERDEFINITION}

    # Updates an existing alert manager definition in a workspace. If the
    # workspace does not already have an alert manager definition, don't use
    # this operation to create it. Instead, use
    # `CreateAlertManagerDefinition`.
    rest_operation put_alert_manager_definition, "PutAlertManagerDefinition", ::AWS::Amp::PutAlertManagerDefinitionRequest, ::AWS::Amp::PutAlertManagerDefinitionResponse, "PUT", "/workspaces/{workspaceId}/alertmanager/definition", path_shape: "PutAlertManagerDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTALERTMANAGERDEFINITION},
      idempotency_token: true

    # Deletes the alert manager definition from a workspace.
    rest_operation delete_alert_manager_definition, "DeleteAlertManagerDefinition", ::AWS::Amp::DeleteAlertManagerDefinitionRequest, nil, "DELETE", "/workspaces/{workspaceId}/alertmanager/definition", return_type: Nil, path_shape: "DeleteAlertManagerDefinitionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEALERTMANAGERDEFINITION},
      idempotency_token: true

    # The `CreateAlertManagerDefinition` operation creates the alert manager
    # definition in a workspace. If a workspace already has an alert manager
    # definition, don't use this operation to update it. Instead, use
    # `PutAlertManagerDefinition`.
    rest_operation create_alert_manager_definition, "CreateAlertManagerDefinition", ::AWS::Amp::CreateAlertManagerDefinitionRequest, ::AWS::Amp::CreateAlertManagerDefinitionResponse, "POST", "/workspaces/{workspaceId}/alertmanager/definition", path_shape: "CreateAlertManagerDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEALERTMANAGERDEFINITION},
      idempotency_token: true

    # Creates an anomaly detector within a workspace using the Random Cut
    # Forest algorithm for time-series analysis. The anomaly detector
    # analyzes Amazon Managed Service for Prometheus metrics to identify
    # unusual patterns and behaviors.
    rest_operation create_anomaly_detector, "CreateAnomalyDetector", ::AWS::Amp::CreateAnomalyDetectorRequest, ::AWS::Amp::CreateAnomalyDetectorResponse, "POST", "/workspaces/{workspaceId}/anomalydetectors", path_shape: "CreateAnomalyDetectorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEANOMALYDETECTOR},
      idempotency_token: true

    # Retrieves detailed information about a specific anomaly detector,
    # including its status and configuration.
    rest_operation describe_anomaly_detector, "DescribeAnomalyDetector", ::AWS::Amp::DescribeAnomalyDetectorRequest, ::AWS::Amp::DescribeAnomalyDetectorResponse, "GET", "/workspaces/{workspaceId}/anomalydetectors/{anomalyDetectorId}", path_shape: "DescribeAnomalyDetectorRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEANOMALYDETECTOR}

    # Removes an anomaly detector from a workspace. This operation is
    # idempotent.
    rest_operation delete_anomaly_detector, "DeleteAnomalyDetector", ::AWS::Amp::DeleteAnomalyDetectorRequest, nil, "DELETE", "/workspaces/{workspaceId}/anomalydetectors/{anomalyDetectorId}", return_type: Nil, path_shape: "DeleteAnomalyDetectorRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEANOMALYDETECTOR},
      idempotency_token: true

    # When you call `PutAnomalyDetector`, the operation creates a new
    # anomaly detector if one doesn't exist, or updates an existing one.
    # Each call to this operation triggers a complete retraining of the
    # detector, which includes querying the minimum required samples and
    # backfilling the detector with historical data. This process occurs
    # regardless of whether you're making a minor change like updating the
    # evaluation interval or making more substantial modifications. The
    # operation serves as the single method for creating, updating, and
    # retraining anomaly detectors.
    rest_operation put_anomaly_detector, "PutAnomalyDetector", ::AWS::Amp::PutAnomalyDetectorRequest, ::AWS::Amp::PutAnomalyDetectorResponse, "PUT", "/workspaces/{workspaceId}/anomalydetectors/{anomalyDetectorId}", path_shape: "PutAnomalyDetectorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTANOMALYDETECTOR},
      idempotency_token: true

    # Returns a paginated list of anomaly detectors for a workspace with
    # optional filtering by alias.
    rest_operation list_anomaly_detectors, "ListAnomalyDetectors", ::AWS::Amp::ListAnomalyDetectorsRequest, ::AWS::Amp::ListAnomalyDetectorsResponse, "GET", "/workspaces/{workspaceId}/anomalydetectors", path_shape: "ListAnomalyDetectorsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTANOMALYDETECTORS}

    # Returns complete information about the current rules and alerting
    # logging configuration of the workspace.
    #
    # **Note:**
    #
    # These logging configurations are only for rules and alerting logs.
    rest_operation describe_logging_configuration, "DescribeLoggingConfiguration", ::AWS::Amp::DescribeLoggingConfigurationRequest, ::AWS::Amp::DescribeLoggingConfigurationResponse, "GET", "/workspaces/{workspaceId}/logging", path_shape: "DescribeLoggingConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBELOGGINGCONFIGURATION}

    # Updates the log group ARN or the workspace ID of the current rules and
    # alerting logging configuration.
    #
    # **Note:**
    #
    # These logging configurations are only for rules and alerting logs.
    rest_operation update_logging_configuration, "UpdateLoggingConfiguration", ::AWS::Amp::UpdateLoggingConfigurationRequest, ::AWS::Amp::UpdateLoggingConfigurationResponse, "PUT", "/workspaces/{workspaceId}/logging", path_shape: "UpdateLoggingConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATELOGGINGCONFIGURATION},
      idempotency_token: true

    # Deletes the rules and alerting logging configuration for a workspace.
    #
    # **Note:**
    #
    # These logging configurations are only for rules and alerting logs.
    rest_operation delete_logging_configuration, "DeleteLoggingConfiguration", ::AWS::Amp::DeleteLoggingConfigurationRequest, nil, "DELETE", "/workspaces/{workspaceId}/logging", return_type: Nil, path_shape: "DeleteLoggingConfigurationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETELOGGINGCONFIGURATION},
      idempotency_token: true

    # The `CreateLoggingConfiguration` operation creates rules and alerting
    # logging configuration for the workspace. Use this operation to set the
    # CloudWatch log group to which the logs will be published to.
    #
    # **Note:**
    #
    # These logging configurations are only for rules and alerting logs.
    rest_operation create_logging_configuration, "CreateLoggingConfiguration", ::AWS::Amp::CreateLoggingConfigurationRequest, ::AWS::Amp::CreateLoggingConfigurationResponse, "POST", "/workspaces/{workspaceId}/logging", path_shape: "CreateLoggingConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATELOGGINGCONFIGURATION},
      idempotency_token: true

    # Retrieves the details of the query logging configuration for the
    # specified workspace.
    rest_operation describe_query_logging_configuration, "DescribeQueryLoggingConfiguration", ::AWS::Amp::DescribeQueryLoggingConfigurationRequest, ::AWS::Amp::DescribeQueryLoggingConfigurationResponse, "GET", "/workspaces/{workspaceId}/logging/query", path_shape: "DescribeQueryLoggingConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEQUERYLOGGINGCONFIGURATION}

    # Updates the query logging configuration for the specified workspace.
    rest_operation update_query_logging_configuration, "UpdateQueryLoggingConfiguration", ::AWS::Amp::UpdateQueryLoggingConfigurationRequest, ::AWS::Amp::UpdateQueryLoggingConfigurationResponse, "PUT", "/workspaces/{workspaceId}/logging/query", path_shape: "UpdateQueryLoggingConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEQUERYLOGGINGCONFIGURATION},
      idempotency_token: true

    # Deletes the query logging configuration for the specified workspace.
    rest_operation delete_query_logging_configuration, "DeleteQueryLoggingConfiguration", ::AWS::Amp::DeleteQueryLoggingConfigurationRequest, nil, "DELETE", "/workspaces/{workspaceId}/logging/query", return_type: Nil, path_shape: "DeleteQueryLoggingConfigurationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEQUERYLOGGINGCONFIGURATION},
      idempotency_token: true

    # Creates a query logging configuration for the specified workspace.
    # This operation enables logging of queries that exceed the specified
    # QSP threshold.
    rest_operation create_query_logging_configuration, "CreateQueryLoggingConfiguration", ::AWS::Amp::CreateQueryLoggingConfigurationRequest, ::AWS::Amp::CreateQueryLoggingConfigurationResponse, "POST", "/workspaces/{workspaceId}/logging/query", path_shape: "CreateQueryLoggingConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEQUERYLOGGINGCONFIGURATION},
      idempotency_token: true

    # Returns complete information about one rule groups namespace. To
    # retrieve a list of rule groups namespaces, use
    # `ListRuleGroupsNamespaces`.
    rest_operation describe_rule_groups_namespace, "DescribeRuleGroupsNamespace", ::AWS::Amp::DescribeRuleGroupsNamespaceRequest, ::AWS::Amp::DescribeRuleGroupsNamespaceResponse, "GET", "/workspaces/{workspaceId}/rulegroupsnamespaces/{name}", path_shape: "DescribeRuleGroupsNamespaceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBERULEGROUPSNAMESPACE}

    # Updates an existing rule groups namespace within a workspace. A rule
    # groups namespace is associated with exactly one rules file. A
    # workspace can have multiple rule groups namespaces.
    #
    # **Important:**
    #
    # The combined length of a rule group namespace and a rule group name
    # cannot exceed 721 UTF-8 bytes.
    #
    # Use this operation only to update existing rule groups namespaces. To
    # create a new rule groups namespace, use `CreateRuleGroupsNamespace`.
    #
    # You can't use this operation to add tags to an existing rule groups
    # namespace. Instead, use `TagResource`.
    rest_operation put_rule_groups_namespace, "PutRuleGroupsNamespace", ::AWS::Amp::PutRuleGroupsNamespaceRequest, ::AWS::Amp::PutRuleGroupsNamespaceResponse, "PUT", "/workspaces/{workspaceId}/rulegroupsnamespaces/{name}", path_shape: "PutRuleGroupsNamespaceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTRULEGROUPSNAMESPACE},
      idempotency_token: true

    # Deletes one rule groups namespace and its associated rule groups
    # definition.
    rest_operation delete_rule_groups_namespace, "DeleteRuleGroupsNamespace", ::AWS::Amp::DeleteRuleGroupsNamespaceRequest, nil, "DELETE", "/workspaces/{workspaceId}/rulegroupsnamespaces/{name}", return_type: Nil, path_shape: "DeleteRuleGroupsNamespaceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERULEGROUPSNAMESPACE},
      idempotency_token: true

    # The `CreateRuleGroupsNamespace` operation creates a rule groups
    # namespace within a workspace. A rule groups namespace is associated
    # with exactly one rules file. A workspace can have multiple rule groups
    # namespaces.
    #
    # **Important:**
    #
    # The combined length of a rule group namespace and a rule group name
    # cannot exceed 721 UTF-8 bytes.
    #
    # Use this operation only to create new rule groups namespaces. To
    # update an existing rule groups namespace, use
    # `PutRuleGroupsNamespace`.
    rest_operation create_rule_groups_namespace, "CreateRuleGroupsNamespace", ::AWS::Amp::CreateRuleGroupsNamespaceRequest, ::AWS::Amp::CreateRuleGroupsNamespaceResponse, "POST", "/workspaces/{workspaceId}/rulegroupsnamespaces", path_shape: "CreateRuleGroupsNamespaceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATERULEGROUPSNAMESPACE},
      idempotency_token: true

    # Returns a list of rule groups namespaces in a workspace.
    rest_operation list_rule_groups_namespaces, "ListRuleGroupsNamespaces", ::AWS::Amp::ListRuleGroupsNamespacesRequest, ::AWS::Amp::ListRuleGroupsNamespacesResponse, "GET", "/workspaces/{workspaceId}/rulegroupsnamespaces", path_shape: "ListRuleGroupsNamespacesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRULEGROUPSNAMESPACES}

    # Use this operation to return information about the configuration of a
    # workspace. The configuration details returned include workspace
    # configuration status, label set limits, and retention period.
    rest_operation describe_workspace_configuration, "DescribeWorkspaceConfiguration", ::AWS::Amp::DescribeWorkspaceConfigurationRequest, ::AWS::Amp::DescribeWorkspaceConfigurationResponse, "GET", "/workspaces/{workspaceId}/configuration", path_shape: "DescribeWorkspaceConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEWORKSPACECONFIGURATION}

    # Use this operation to create or update the label sets, label set
    # limits, and retention period of a workspace.
    #
    # You must specify at least one of `limitsPerLabelSet` or
    # `retentionPeriodInDays` for the request to be valid.
    rest_operation update_workspace_configuration, "UpdateWorkspaceConfiguration", ::AWS::Amp::UpdateWorkspaceConfigurationRequest, ::AWS::Amp::UpdateWorkspaceConfigurationResponse, "PATCH", "/workspaces/{workspaceId}/configuration", path_shape: "UpdateWorkspaceConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEWORKSPACECONFIGURATION},
      idempotency_token: true

    # Returns information about the resource-based policy attached to an
    # Amazon Managed Service for Prometheus workspace.
    rest_operation describe_resource_policy, "DescribeResourcePolicy", ::AWS::Amp::DescribeResourcePolicyRequest, ::AWS::Amp::DescribeResourcePolicyResponse, "GET", "/workspaces/{workspaceId}/policy", path_shape: "DescribeResourcePolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBERESOURCEPOLICY}

    # Deletes the resource-based policy attached to an Amazon Managed
    # Service for Prometheus workspace.
    rest_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::Amp::DeleteResourcePolicyRequest, nil, "DELETE", "/workspaces/{workspaceId}/policy", return_type: Nil, path_shape: "DeleteResourcePolicyRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERESOURCEPOLICY},
      idempotency_token: true

    # Creates or updates a resource-based policy for an Amazon Managed
    # Service for Prometheus workspace. Use resource-based policies to grant
    # permissions to other AWS accounts or services to access your
    # workspace.
    #
    # Only Prometheus-compatible APIs can be used for workspace sharing. You
    # can add non-Prometheus-compatible APIs to the policy, but they will be
    # ignored. For more information, see [Prometheus-compatible
    # APIs](https://docs.aws.amazon.com/prometheus/latest/userguide/AMP-APIReference-Prometheus-Compatible-Apis.html)
    # in the *Amazon Managed Service for Prometheus User Guide*.
    #
    # If your workspace uses customer-managed KMS keys for encryption, you
    # must grant the principals in your resource-based policy access to
    # those KMS keys. You can do this by creating KMS grants. For more
    # information, see
    # [CreateGrant](https://docs.aws.amazon.com/kms/latest/APIReference/API_CreateGrant.html)
    # in the *AWS Key Management Service API Reference* and [Encryption at
    # rest](https://docs.aws.amazon.com/prometheus/latest/userguide/encryption-at-rest-Amazon-Service-Prometheus.html)
    # in the *Amazon Managed Service for Prometheus User Guide*.
    #
    # For more information about working with IAM, see [Using Amazon Managed
    # Service for Prometheus with
    # IAM](https://docs.aws.amazon.com/prometheus/latest/userguide/security_iam_service-with-iam.html)
    # in the *Amazon Managed Service for Prometheus User Guide*.
    rest_operation put_resource_policy, "PutResourcePolicy", ::AWS::Amp::PutResourcePolicyRequest, ::AWS::Amp::PutResourcePolicyResponse, "PUT", "/workspaces/{workspaceId}/policy", path_shape: "PutResourcePolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTRESOURCEPOLICY},
      idempotency_token: true

    def list_scrapers_pages(input : ListScrapersRequest) : ::Iterator(ListScrapersResponse)
      Paginators::ListScrapers.new(self, input)
    end

    define_kwargs_overload(:list_scrapers_pages, ListScrapersRequest, ::Iterator(ListScrapersResponse))

    def list_scrapers_each_item(input : ListScrapersRequest) : ::Iterator(ScraperSummary)
      list_scrapers_pages(input).flat_map do |page|
        page.scrapers || ::Array(ScraperSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_scrapers_each_item, ListScrapersRequest, ::Iterator(ScraperSummary))

    def list_workspaces_pages(input : ListWorkspacesRequest) : ::Iterator(ListWorkspacesResponse)
      Paginators::ListWorkspaces.new(self, input)
    end

    define_kwargs_overload(:list_workspaces_pages, ListWorkspacesRequest, ::Iterator(ListWorkspacesResponse))

    def list_workspaces_each_item(input : ListWorkspacesRequest) : ::Iterator(WorkspaceSummary)
      list_workspaces_pages(input).flat_map do |page|
        page.workspaces || ::Array(WorkspaceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workspaces_each_item, ListWorkspacesRequest, ::Iterator(WorkspaceSummary))

    def list_anomaly_detectors_pages(input : ListAnomalyDetectorsRequest) : ::Iterator(ListAnomalyDetectorsResponse)
      Paginators::ListAnomalyDetectors.new(self, input)
    end

    define_kwargs_overload(:list_anomaly_detectors_pages, ListAnomalyDetectorsRequest, ::Iterator(ListAnomalyDetectorsResponse))

    def list_anomaly_detectors_each_item(input : ListAnomalyDetectorsRequest) : ::Iterator(AnomalyDetectorSummary)
      list_anomaly_detectors_pages(input).flat_map do |page|
        page.anomaly_detectors || ::Array(AnomalyDetectorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_anomaly_detectors_each_item, ListAnomalyDetectorsRequest, ::Iterator(AnomalyDetectorSummary))

    def list_rule_groups_namespaces_pages(input : ListRuleGroupsNamespacesRequest) : ::Iterator(ListRuleGroupsNamespacesResponse)
      Paginators::ListRuleGroupsNamespaces.new(self, input)
    end

    define_kwargs_overload(:list_rule_groups_namespaces_pages, ListRuleGroupsNamespacesRequest, ::Iterator(ListRuleGroupsNamespacesResponse))

    def list_rule_groups_namespaces_each_item(input : ListRuleGroupsNamespacesRequest) : ::Iterator(RuleGroupsNamespaceSummary)
      list_rule_groups_namespaces_pages(input).flat_map do |page|
        page.rule_groups_namespaces || ::Array(RuleGroupsNamespaceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rule_groups_namespaces_each_item, ListRuleGroupsNamespacesRequest, ::Iterator(RuleGroupsNamespaceSummary))

    # Wait until a scraper reaches ACTIVE status
    def wait_until_scraper_active(input : DescribeScraperRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeScraperResponse
      AWS::Waiters.poll(
        waiter_name: "ScraperActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeScraperResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_scraper(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.scraper).try(&.status).try(&.status_code).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.scraper).try(&.status).try(&.status_code).try { |__v| __v.to_s == "CREATION_FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeScraperResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_scraper_active, DescribeScraperRequest, DescribeScraperResponse)

    # Wait until a scraper reaches DELETED status
    def wait_until_scraper_deleted(input : DescribeScraperRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "ScraperDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeScraperResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_scraper(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.scraper).try(&.status).try(&.status_code).try { |__v| __v.to_s == "DELETION_FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_scraper_deleted, DescribeScraperRequest, ::Nil)

    # Wait until a workspace reaches ACTIVE status
    def wait_until_workspace_active(input : DescribeWorkspaceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeWorkspaceResponse
      AWS::Waiters.poll(
        waiter_name: "WorkspaceActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeWorkspaceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_workspace(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.workspace).try(&.status).try(&.status_code).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.workspace).try(&.status).try(&.status_code).try { |__v| __v.to_s == "UPDATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.workspace).try(&.status).try(&.status_code).try { |__v| __v.to_s == "CREATING" }))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeWorkspaceResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_workspace_active, DescribeWorkspaceRequest, DescribeWorkspaceResponse)

    # Wait until a workspace reaches DELETED status
    def wait_until_workspace_deleted(input : DescribeWorkspaceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "WorkspaceDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeWorkspaceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_workspace(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.workspace).try(&.status).try(&.status_code).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_workspace_deleted, DescribeWorkspaceRequest, ::Nil)

    # Wait until the anomaly detector reaches ACTIVE status
    def wait_until_anomaly_detector_active(input : DescribeAnomalyDetectorRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeAnomalyDetectorResponse
      AWS::Waiters.poll(
        waiter_name: "AnomalyDetectorActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeAnomalyDetectorResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_anomaly_detector(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.anomaly_detector).try(&.status).try(&.status_code).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.anomaly_detector).try(&.status).try(&.status_code).try { |__v| __v.to_s == "CREATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.anomaly_detector).try(&.status).try(&.status_code).try { |__v| __v.to_s == "UPDATING" }))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeAnomalyDetectorResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_anomaly_detector_active, DescribeAnomalyDetectorRequest, DescribeAnomalyDetectorResponse)

    # Wait until the anomaly detector reaches DELETED status
    def wait_until_anomaly_detector_deleted(input : DescribeAnomalyDetectorRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "AnomalyDetectorDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeAnomalyDetectorResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_anomaly_detector(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.anomaly_detector).try(&.status).try(&.status_code).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_anomaly_detector_deleted, DescribeAnomalyDetectorRequest, ::Nil)
    OPERATIONS = {
      {name: :get_default_scraper_configuration, input: GetDefaultScraperConfigurationRequest, output: GetDefaultScraperConfigurationResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_scraper, input: CreateScraperRequest, output: CreateScraperResponse, kind: :request},
      {name: :describe_scraper, input: DescribeScraperRequest, output: DescribeScraperResponse, kind: :request},
      {name: :update_scraper, input: UpdateScraperRequest, output: UpdateScraperResponse, kind: :request},
      {name: :delete_scraper, input: DeleteScraperRequest, output: DeleteScraperResponse, kind: :request},
      {name: :list_scrapers, input: ListScrapersRequest, output: ListScrapersResponse, kind: :request},
      {name: :describe_scraper_logging_configuration, input: DescribeScraperLoggingConfigurationRequest, output: DescribeScraperLoggingConfigurationResponse, kind: :request},
      {name: :update_scraper_logging_configuration, input: UpdateScraperLoggingConfigurationRequest, output: UpdateScraperLoggingConfigurationResponse, kind: :request},
      {name: :delete_scraper_logging_configuration, input: DeleteScraperLoggingConfigurationRequest, output: Nil, kind: :request},
      {name: :create_workspace, input: CreateWorkspaceRequest, output: CreateWorkspaceResponse, kind: :request},
      {name: :describe_workspace, input: DescribeWorkspaceRequest, output: DescribeWorkspaceResponse, kind: :request},
      {name: :update_workspace_alias, input: UpdateWorkspaceAliasRequest, output: Nil, kind: :request},
      {name: :delete_workspace, input: DeleteWorkspaceRequest, output: Nil, kind: :request},
      {name: :list_workspaces, input: ListWorkspacesRequest, output: ListWorkspacesResponse, kind: :request},
      {name: :describe_alert_manager_definition, input: DescribeAlertManagerDefinitionRequest, output: DescribeAlertManagerDefinitionResponse, kind: :request},
      {name: :put_alert_manager_definition, input: PutAlertManagerDefinitionRequest, output: PutAlertManagerDefinitionResponse, kind: :request},
      {name: :delete_alert_manager_definition, input: DeleteAlertManagerDefinitionRequest, output: Nil, kind: :request},
      {name: :create_alert_manager_definition, input: CreateAlertManagerDefinitionRequest, output: CreateAlertManagerDefinitionResponse, kind: :request},
      {name: :create_anomaly_detector, input: CreateAnomalyDetectorRequest, output: CreateAnomalyDetectorResponse, kind: :request},
      {name: :describe_anomaly_detector, input: DescribeAnomalyDetectorRequest, output: DescribeAnomalyDetectorResponse, kind: :request},
      {name: :delete_anomaly_detector, input: DeleteAnomalyDetectorRequest, output: Nil, kind: :request},
      {name: :put_anomaly_detector, input: PutAnomalyDetectorRequest, output: PutAnomalyDetectorResponse, kind: :request},
      {name: :list_anomaly_detectors, input: ListAnomalyDetectorsRequest, output: ListAnomalyDetectorsResponse, kind: :request},
      {name: :describe_logging_configuration, input: DescribeLoggingConfigurationRequest, output: DescribeLoggingConfigurationResponse, kind: :request},
      {name: :update_logging_configuration, input: UpdateLoggingConfigurationRequest, output: UpdateLoggingConfigurationResponse, kind: :request},
      {name: :delete_logging_configuration, input: DeleteLoggingConfigurationRequest, output: Nil, kind: :request},
      {name: :create_logging_configuration, input: CreateLoggingConfigurationRequest, output: CreateLoggingConfigurationResponse, kind: :request},
      {name: :describe_query_logging_configuration, input: DescribeQueryLoggingConfigurationRequest, output: DescribeQueryLoggingConfigurationResponse, kind: :request},
      {name: :update_query_logging_configuration, input: UpdateQueryLoggingConfigurationRequest, output: UpdateQueryLoggingConfigurationResponse, kind: :request},
      {name: :delete_query_logging_configuration, input: DeleteQueryLoggingConfigurationRequest, output: Nil, kind: :request},
      {name: :create_query_logging_configuration, input: CreateQueryLoggingConfigurationRequest, output: CreateQueryLoggingConfigurationResponse, kind: :request},
      {name: :describe_rule_groups_namespace, input: DescribeRuleGroupsNamespaceRequest, output: DescribeRuleGroupsNamespaceResponse, kind: :request},
      {name: :put_rule_groups_namespace, input: PutRuleGroupsNamespaceRequest, output: PutRuleGroupsNamespaceResponse, kind: :request},
      {name: :delete_rule_groups_namespace, input: DeleteRuleGroupsNamespaceRequest, output: Nil, kind: :request},
      {name: :create_rule_groups_namespace, input: CreateRuleGroupsNamespaceRequest, output: CreateRuleGroupsNamespaceResponse, kind: :request},
      {name: :list_rule_groups_namespaces, input: ListRuleGroupsNamespacesRequest, output: ListRuleGroupsNamespacesResponse, kind: :request},
      {name: :describe_workspace_configuration, input: DescribeWorkspaceConfigurationRequest, output: DescribeWorkspaceConfigurationResponse, kind: :request},
      {name: :update_workspace_configuration, input: UpdateWorkspaceConfigurationRequest, output: UpdateWorkspaceConfigurationResponse, kind: :request},
      {name: :describe_resource_policy, input: DescribeResourcePolicyRequest, output: DescribeResourcePolicyResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: Nil, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
    }
  end
end
