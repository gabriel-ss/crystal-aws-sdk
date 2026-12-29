require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SsmSap
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("ssm-sap", config, sdk_id: "Ssm Sap")
    end

    # Removes permissions associated with the target database.
    rest_operation delete_resource_permission, "DeleteResourcePermission", ::AWS::SsmSap::DeleteResourcePermissionRequest, ::AWS::SsmSap::DeleteResourcePermissionResponse, "POST", "/delete-resource-permission",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Deregister an SAP application with AWS Systems Manager for SAP. This
    # action does not aﬀect the existing setup of your SAP workloads on
    # Amazon EC2.
    rest_operation deregister_application, "DeregisterApplication", ::AWS::SsmSap::DeregisterApplicationRequest, ::AWS::SsmSap::DeregisterApplicationResponse, "POST", "/deregister-application",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, UnauthorizedException, ValidationException]

    # Gets an application registered with AWS Systems Manager for SAP. It
    # also returns the components of the application.
    rest_operation get_application, "GetApplication", ::AWS::SsmSap::GetApplicationRequest, ::AWS::SsmSap::GetApplicationResponse, "POST", "/get-application",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Gets the component of an application registered with AWS Systems
    # Manager for SAP.
    rest_operation get_component, "GetComponent", ::AWS::SsmSap::GetComponentRequest, ::AWS::SsmSap::GetComponentResponse, "POST", "/get-component",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, UnauthorizedException, ValidationException]

    # Gets the details of a configuration check operation by specifying the
    # operation ID.
    rest_operation get_configuration_check_operation, "GetConfigurationCheckOperation", ::AWS::SsmSap::GetConfigurationCheckOperationRequest, ::AWS::SsmSap::GetConfigurationCheckOperationResponse, "POST", "/get-configuration-check-operation",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Gets the SAP HANA database of an application registered with AWS
    # Systems Manager for SAP.
    rest_operation get_database, "GetDatabase", ::AWS::SsmSap::GetDatabaseRequest, ::AWS::SsmSap::GetDatabaseResponse, "POST", "/get-database",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets the details of an operation by specifying the operation ID.
    rest_operation get_operation, "GetOperation", ::AWS::SsmSap::GetOperationRequest, ::AWS::SsmSap::GetOperationResponse, "POST", "/get-operation",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Gets permissions associated with the target database.
    rest_operation get_resource_permission, "GetResourcePermission", ::AWS::SsmSap::GetResourcePermissionRequest, ::AWS::SsmSap::GetResourcePermissionResponse, "POST", "/get-resource-permission",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists all the applications registered with AWS Systems Manager for
    # SAP.
    rest_operation list_applications, "ListApplications", ::AWS::SsmSap::ListApplicationsRequest, ::AWS::SsmSap::ListApplicationsResponse, "POST", "/list-applications",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists all the components registered with AWS Systems Manager for SAP.
    rest_operation list_components, "ListComponents", ::AWS::SsmSap::ListComponentsRequest, ::AWS::SsmSap::ListComponentsResponse, "POST", "/list-components",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    # Lists all configuration check types supported by AWS Systems Manager
    # for SAP.
    rest_operation list_configuration_check_definitions, "ListConfigurationCheckDefinitions", ::AWS::SsmSap::ListConfigurationCheckDefinitionsRequest, ::AWS::SsmSap::ListConfigurationCheckDefinitionsResponse, "POST", "/list-configuration-check-definitions",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Lists the configuration check operations performed by AWS Systems
    # Manager for SAP.
    rest_operation list_configuration_check_operations, "ListConfigurationCheckOperations", ::AWS::SsmSap::ListConfigurationCheckOperationsRequest, ::AWS::SsmSap::ListConfigurationCheckOperationsResponse, "POST", "/list-configuration-check-operations",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the SAP HANA databases of an application registered with AWS
    # Systems Manager for SAP.
    rest_operation list_databases, "ListDatabases", ::AWS::SsmSap::ListDatabasesRequest, ::AWS::SsmSap::ListDatabasesResponse, "POST", "/list-databases",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Returns a list of operations events.
    #
    # Available parameters include `OperationID`, as well as optional
    # parameters `MaxResults`, `NextToken`, and `Filters`.
    rest_operation list_operation_events, "ListOperationEvents", ::AWS::SsmSap::ListOperationEventsRequest, ::AWS::SsmSap::ListOperationEventsResponse, "POST", "/list-operation-events",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Lists the operations performed by AWS Systems Manager for SAP.
    rest_operation list_operations, "ListOperations", ::AWS::SsmSap::ListOperationsRequest, ::AWS::SsmSap::ListOperationsResponse, "POST", "/list-operations",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Lists the sub-check results of a specified configuration check
    # operation.
    rest_operation list_sub_check_results, "ListSubCheckResults", ::AWS::SsmSap::ListSubCheckResultsRequest, ::AWS::SsmSap::ListSubCheckResultsResponse, "POST", "/list-sub-check-results",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Lists the rules of a specified sub-check belonging to a configuration
    # check operation.
    rest_operation list_sub_check_rule_results, "ListSubCheckRuleResults", ::AWS::SsmSap::ListSubCheckRuleResultsRequest, ::AWS::SsmSap::ListSubCheckRuleResultsResponse, "POST", "/list-sub-check-rule-results",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Lists all tags on an SAP HANA application and/or database registered
    # with AWS Systems Manager for SAP.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SsmSap::ListTagsForResourceRequest, ::AWS::SsmSap::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # Adds permissions to the target database.
    rest_operation put_resource_permission, "PutResourcePermission", ::AWS::SsmSap::PutResourcePermissionRequest, ::AWS::SsmSap::PutResourcePermissionResponse, "POST", "/put-resource-permission",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Register an SAP application with AWS Systems Manager for SAP. You must
    # meet the following requirements before registering.
    #
    # The SAP application you want to register with AWS Systems Manager for
    # SAP is running on Amazon EC2.
    #
    # AWS Systems Manager Agent must be setup on an Amazon EC2 instance
    # along with the required IAM permissions.
    #
    # Amazon EC2 instance(s) must have access to the secrets created in AWS
    # Secrets Manager to manage SAP applications and components.
    rest_operation register_application, "RegisterApplication", ::AWS::SsmSap::RegisterApplicationRequest, ::AWS::SsmSap::RegisterApplicationResponse, "POST", "/register-application",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Request is an operation which starts an application.
    #
    # Parameter `ApplicationId` is required.
    rest_operation start_application, "StartApplication", ::AWS::SsmSap::StartApplicationRequest, ::AWS::SsmSap::StartApplicationResponse, "POST", "/start-application",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Refreshes a registered application.
    rest_operation start_application_refresh, "StartApplicationRefresh", ::AWS::SsmSap::StartApplicationRefreshRequest, ::AWS::SsmSap::StartApplicationRefreshResponse, "POST", "/start-application-refresh",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    # Initiates configuration check operations against a specified
    # application.
    rest_operation start_configuration_checks, "StartConfigurationChecks", ::AWS::SsmSap::StartConfigurationChecksRequest, ::AWS::SsmSap::StartConfigurationChecksResponse, "POST", "/start-configuration-checks",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Request is an operation to stop an application.
    #
    # Parameter `ApplicationId` is required. Parameters
    # `StopConnectedEntity` and `IncludeEc2InstanceShutdown` are optional.
    rest_operation stop_application, "StopApplication", ::AWS::SsmSap::StopApplicationRequest, ::AWS::SsmSap::StopApplicationResponse, "POST", "/stop-application",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Creates tag for a resource by specifying the ARN.
    rest_operation tag_resource, "TagResource", ::AWS::SsmSap::TagResourceRequest, ::AWS::SsmSap::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # Delete the tags for a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::SsmSap::UntagResourceRequest, ::AWS::SsmSap::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # Updates the settings of an application registered with AWS Systems
    # Manager for SAP.
    rest_operation update_application_settings, "UpdateApplicationSettings", ::AWS::SsmSap::UpdateApplicationSettingsRequest, ::AWS::SsmSap::UpdateApplicationSettingsResponse, "POST", "/update-application-settings",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, UnauthorizedException, ValidationException]

    def list_applications_pages(input : ListApplicationsRequest) : ::Iterator(ListApplicationsResponse)
      Paginators::ListApplications.new(self, input)
    end

    define_kwargs_overload(:list_applications_pages, ListApplicationsRequest, ::Iterator(ListApplicationsResponse))

    def list_applications_each_item(input : ListApplicationsRequest) : ::Iterator(ApplicationSummary)
      list_applications_pages(input).flat_map do |page|
        page.applications || ::Array(ApplicationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applications_each_item, ListApplicationsRequest, ::Iterator(ApplicationSummary))

    def list_components_pages(input : ListComponentsRequest) : ::Iterator(ListComponentsResponse)
      Paginators::ListComponents.new(self, input)
    end

    define_kwargs_overload(:list_components_pages, ListComponentsRequest, ::Iterator(ListComponentsResponse))

    def list_components_each_item(input : ListComponentsRequest) : ::Iterator(ComponentSummary)
      list_components_pages(input).flat_map do |page|
        page.components || ::Array(ComponentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_components_each_item, ListComponentsRequest, ::Iterator(ComponentSummary))

    def list_configuration_check_definitions_pages(input : ListConfigurationCheckDefinitionsRequest) : ::Iterator(ListConfigurationCheckDefinitionsResponse)
      Paginators::ListConfigurationCheckDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_configuration_check_definitions_pages, ListConfigurationCheckDefinitionsRequest, ::Iterator(ListConfigurationCheckDefinitionsResponse))

    def list_configuration_check_definitions_each_item(input : ListConfigurationCheckDefinitionsRequest) : ::Iterator(ConfigurationCheckDefinition)
      list_configuration_check_definitions_pages(input).flat_map do |page|
        page.configuration_checks || ::Array(ConfigurationCheckDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configuration_check_definitions_each_item, ListConfigurationCheckDefinitionsRequest, ::Iterator(ConfigurationCheckDefinition))

    def list_configuration_check_operations_pages(input : ListConfigurationCheckOperationsRequest) : ::Iterator(ListConfigurationCheckOperationsResponse)
      Paginators::ListConfigurationCheckOperations.new(self, input)
    end

    define_kwargs_overload(:list_configuration_check_operations_pages, ListConfigurationCheckOperationsRequest, ::Iterator(ListConfigurationCheckOperationsResponse))

    def list_configuration_check_operations_each_item(input : ListConfigurationCheckOperationsRequest) : ::Iterator(ConfigurationCheckOperation)
      list_configuration_check_operations_pages(input).flat_map do |page|
        page.configuration_check_operations || ::Array(ConfigurationCheckOperation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configuration_check_operations_each_item, ListConfigurationCheckOperationsRequest, ::Iterator(ConfigurationCheckOperation))

    def list_databases_pages(input : ListDatabasesRequest) : ::Iterator(ListDatabasesResponse)
      Paginators::ListDatabases.new(self, input)
    end

    define_kwargs_overload(:list_databases_pages, ListDatabasesRequest, ::Iterator(ListDatabasesResponse))

    def list_databases_each_item(input : ListDatabasesRequest) : ::Iterator(DatabaseSummary)
      list_databases_pages(input).flat_map do |page|
        page.databases || ::Array(DatabaseSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_databases_each_item, ListDatabasesRequest, ::Iterator(DatabaseSummary))

    def list_operation_events_pages(input : ListOperationEventsRequest) : ::Iterator(ListOperationEventsResponse)
      Paginators::ListOperationEvents.new(self, input)
    end

    define_kwargs_overload(:list_operation_events_pages, ListOperationEventsRequest, ::Iterator(ListOperationEventsResponse))

    def list_operation_events_each_item(input : ListOperationEventsRequest) : ::Iterator(OperationEvent)
      list_operation_events_pages(input).flat_map do |page|
        page.operation_events || ::Array(OperationEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_operation_events_each_item, ListOperationEventsRequest, ::Iterator(OperationEvent))

    def list_operations_pages(input : ListOperationsRequest) : ::Iterator(ListOperationsResponse)
      Paginators::ListOperations.new(self, input)
    end

    define_kwargs_overload(:list_operations_pages, ListOperationsRequest, ::Iterator(ListOperationsResponse))

    def list_operations_each_item(input : ListOperationsRequest) : ::Iterator(Operation)
      list_operations_pages(input).flat_map do |page|
        page.operations || ::Array(Operation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_operations_each_item, ListOperationsRequest, ::Iterator(Operation))

    def list_sub_check_results_pages(input : ListSubCheckResultsRequest) : ::Iterator(ListSubCheckResultsResponse)
      Paginators::ListSubCheckResults.new(self, input)
    end

    define_kwargs_overload(:list_sub_check_results_pages, ListSubCheckResultsRequest, ::Iterator(ListSubCheckResultsResponse))

    def list_sub_check_results_each_item(input : ListSubCheckResultsRequest) : ::Iterator(SubCheckResult)
      list_sub_check_results_pages(input).flat_map do |page|
        page.sub_check_results || ::Array(SubCheckResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sub_check_results_each_item, ListSubCheckResultsRequest, ::Iterator(SubCheckResult))

    def list_sub_check_rule_results_pages(input : ListSubCheckRuleResultsRequest) : ::Iterator(ListSubCheckRuleResultsResponse)
      Paginators::ListSubCheckRuleResults.new(self, input)
    end

    define_kwargs_overload(:list_sub_check_rule_results_pages, ListSubCheckRuleResultsRequest, ::Iterator(ListSubCheckRuleResultsResponse))

    def list_sub_check_rule_results_each_item(input : ListSubCheckRuleResultsRequest) : ::Iterator(RuleResult)
      list_sub_check_rule_results_pages(input).flat_map do |page|
        page.rule_results || ::Array(RuleResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sub_check_rule_results_each_item, ListSubCheckRuleResultsRequest, ::Iterator(RuleResult))
    OPERATIONS = {
      {name: :delete_resource_permission, input: DeleteResourcePermissionRequest, output: DeleteResourcePermissionResponse, kind: :request},
      {name: :deregister_application, input: DeregisterApplicationRequest, output: DeregisterApplicationResponse, kind: :request},
      {name: :get_application, input: GetApplicationRequest, output: GetApplicationResponse, kind: :request},
      {name: :get_component, input: GetComponentRequest, output: GetComponentResponse, kind: :request},
      {name: :get_configuration_check_operation, input: GetConfigurationCheckOperationRequest, output: GetConfigurationCheckOperationResponse, kind: :request},
      {name: :get_database, input: GetDatabaseRequest, output: GetDatabaseResponse, kind: :request},
      {name: :get_operation, input: GetOperationRequest, output: GetOperationResponse, kind: :request},
      {name: :get_resource_permission, input: GetResourcePermissionRequest, output: GetResourcePermissionResponse, kind: :request},
      {name: :list_applications, input: ListApplicationsRequest, output: ListApplicationsResponse, kind: :request},
      {name: :list_components, input: ListComponentsRequest, output: ListComponentsResponse, kind: :request},
      {name: :list_configuration_check_definitions, input: ListConfigurationCheckDefinitionsRequest, output: ListConfigurationCheckDefinitionsResponse, kind: :request},
      {name: :list_configuration_check_operations, input: ListConfigurationCheckOperationsRequest, output: ListConfigurationCheckOperationsResponse, kind: :request},
      {name: :list_databases, input: ListDatabasesRequest, output: ListDatabasesResponse, kind: :request},
      {name: :list_operation_events, input: ListOperationEventsRequest, output: ListOperationEventsResponse, kind: :request},
      {name: :list_operations, input: ListOperationsRequest, output: ListOperationsResponse, kind: :request},
      {name: :list_sub_check_results, input: ListSubCheckResultsRequest, output: ListSubCheckResultsResponse, kind: :request},
      {name: :list_sub_check_rule_results, input: ListSubCheckRuleResultsRequest, output: ListSubCheckRuleResultsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_resource_permission, input: PutResourcePermissionRequest, output: PutResourcePermissionResponse, kind: :request},
      {name: :register_application, input: RegisterApplicationRequest, output: RegisterApplicationResponse, kind: :request},
      {name: :start_application, input: StartApplicationRequest, output: StartApplicationResponse, kind: :request},
      {name: :start_application_refresh, input: StartApplicationRefreshRequest, output: StartApplicationRefreshResponse, kind: :request},
      {name: :start_configuration_checks, input: StartConfigurationChecksRequest, output: StartConfigurationChecksResponse, kind: :request},
      {name: :stop_application, input: StopApplicationRequest, output: StopApplicationResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_application_settings, input: UpdateApplicationSettingsRequest, output: UpdateApplicationSettingsResponse, kind: :request},
    }
  end
end
