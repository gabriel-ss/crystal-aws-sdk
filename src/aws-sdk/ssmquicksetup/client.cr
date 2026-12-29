require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SSMQuickSetup
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "ssm-quicksetup", sdk_id: "SSM QuickSetup")
    end

    private RETRYABLE_ERRORS_CREATECONFIGURATIONMANAGER    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECONFIGURATIONMANAGER    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCONFIGURATION              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCONFIGURATIONMANAGER       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETSERVICESETTINGS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCONFIGURATIONMANAGERS     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCONFIGURATIONS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTQUICKSETUPTYPES           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECONFIGURATIONDEFINITION = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECONFIGURATIONMANAGER    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESERVICESETTINGS         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # Creates a Quick Setup configuration manager resource. This object is a
    # collection of desired state configurations for multiple configuration
    # definitions and summaries describing the deployments of those
    # definitions.
    rest_operation create_configuration_manager, "CreateConfigurationManager", ::AWS::SSMQuickSetup::CreateConfigurationManagerRequest, ::AWS::SSMQuickSetup::CreateConfigurationManagerResponse, "POST", "/configurationManager",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECONFIGURATIONMANAGER}

    # Deletes a configuration manager.
    rest_operation delete_configuration_manager, "DeleteConfigurationManager", ::AWS::SSMQuickSetup::DeleteConfigurationManagerRequest, nil, "DELETE", "/configurationManager/{ManagerArn}", return_type: Nil, path_shape: "DeleteConfigurationManagerInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECONFIGURATIONMANAGER}

    # Returns details about the specified configuration.
    rest_operation get_configuration, "GetConfiguration", ::AWS::SSMQuickSetup::GetConfigurationRequest, ::AWS::SSMQuickSetup::GetConfigurationResponse, "GET", "/getConfiguration/{ConfigurationId}", path_shape: "GetConfigurationInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCONFIGURATION}

    # Returns a configuration manager.
    rest_operation get_configuration_manager, "GetConfigurationManager", ::AWS::SSMQuickSetup::GetConfigurationManagerRequest, ::AWS::SSMQuickSetup::GetConfigurationManagerResponse, "GET", "/configurationManager/{ManagerArn}", path_shape: "GetConfigurationManagerInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCONFIGURATIONMANAGER}

    # Returns settings configured for Quick Setup in the requesting Amazon
    # Web Services account and Amazon Web Services Region.
    rest_operation get_service_settings, "GetServiceSettings", nil, ::AWS::SSMQuickSetup::GetServiceSettingsResponse, "GET", "/serviceSettings",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSERVICESETTINGS}

    # Returns Quick Setup configuration managers.
    rest_operation list_configuration_managers, "ListConfigurationManagers", ::AWS::SSMQuickSetup::ListConfigurationManagersRequest, ::AWS::SSMQuickSetup::ListConfigurationManagersResponse, "POST", "/listConfigurationManagers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCONFIGURATIONMANAGERS}

    # Returns configurations deployed by Quick Setup in the requesting
    # Amazon Web Services account and Amazon Web Services Region.
    rest_operation list_configurations, "ListConfigurations", ::AWS::SSMQuickSetup::ListConfigurationsRequest, ::AWS::SSMQuickSetup::ListConfigurationsResponse, "POST", "/listConfigurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCONFIGURATIONS}

    # Returns the available Quick Setup types.
    rest_operation list_quick_setup_types, "ListQuickSetupTypes", nil, ::AWS::SSMQuickSetup::ListQuickSetupTypesResponse, "GET", "/listQuickSetupTypes",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTQUICKSETUPTYPES}

    # Returns tags assigned to the resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SSMQuickSetup::ListTagsForResourceRequest, ::AWS::SSMQuickSetup::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Assigns key-value pairs of metadata to Amazon Web Services resources.
    rest_operation tag_resource, "TagResource", ::AWS::SSMQuickSetup::TagResourceRequest, nil, "PUT", "/tags/{ResourceArn}", return_type: Nil, path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Removes tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::SSMQuickSetup::UntagResourceRequest, nil, "DELETE", "/tags/{ResourceArn}", return_type: Nil, path_shape: "UntagResourceInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Updates a Quick Setup configuration definition.
    rest_operation update_configuration_definition, "UpdateConfigurationDefinition", ::AWS::SSMQuickSetup::UpdateConfigurationDefinitionRequest, nil, "PUT", "/configurationDefinition/{ManagerArn}/{Id}", return_type: Nil, path_shape: "UpdateConfigurationDefinitionInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECONFIGURATIONDEFINITION}

    # Updates a Quick Setup configuration manager.
    rest_operation update_configuration_manager, "UpdateConfigurationManager", ::AWS::SSMQuickSetup::UpdateConfigurationManagerRequest, nil, "PUT", "/configurationManager/{ManagerArn}", return_type: Nil, path_shape: "UpdateConfigurationManagerInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECONFIGURATIONMANAGER}

    # Updates settings configured for Quick Setup.
    rest_operation update_service_settings, "UpdateServiceSettings", ::AWS::SSMQuickSetup::UpdateServiceSettingsRequest, nil, "PUT", "/serviceSettings", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESERVICESETTINGS}

    def list_configuration_managers_pages(input : ListConfigurationManagersRequest) : ::Iterator(ListConfigurationManagersResponse)
      Paginators::ListConfigurationManagers.new(self, input)
    end

    define_kwargs_overload(:list_configuration_managers_pages, ListConfigurationManagersRequest, ::Iterator(ListConfigurationManagersResponse))

    def list_configuration_managers_each_item(input : ListConfigurationManagersRequest) : ::Iterator(ConfigurationManagerSummary)
      list_configuration_managers_pages(input).flat_map do |page|
        page.configuration_managers_list || ::Array(ConfigurationManagerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configuration_managers_each_item, ListConfigurationManagersRequest, ::Iterator(ConfigurationManagerSummary))

    def list_configurations_pages(input : ListConfigurationsRequest) : ::Iterator(ListConfigurationsResponse)
      Paginators::ListConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_configurations_pages, ListConfigurationsRequest, ::Iterator(ListConfigurationsResponse))

    def list_configurations_each_item(input : ListConfigurationsRequest) : ::Iterator(ConfigurationSummary)
      list_configurations_pages(input).flat_map do |page|
        page.configurations_list || ::Array(ConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configurations_each_item, ListConfigurationsRequest, ::Iterator(ConfigurationSummary))
    OPERATIONS = {
      {name: :create_configuration_manager, input: CreateConfigurationManagerRequest, output: CreateConfigurationManagerResponse, kind: :request},
      {name: :delete_configuration_manager, input: DeleteConfigurationManagerRequest, output: Nil, kind: :request},
      {name: :get_configuration, input: GetConfigurationRequest, output: GetConfigurationResponse, kind: :request},
      {name: :get_configuration_manager, input: GetConfigurationManagerRequest, output: GetConfigurationManagerResponse, kind: :request},
      {name: :get_service_settings, input: ::Nil, output: GetServiceSettingsResponse, kind: :unit_input},
      {name: :list_configuration_managers, input: ListConfigurationManagersRequest, output: ListConfigurationManagersResponse, kind: :request},
      {name: :list_configurations, input: ListConfigurationsRequest, output: ListConfigurationsResponse, kind: :request},
      {name: :list_quick_setup_types, input: ::Nil, output: ListQuickSetupTypesResponse, kind: :unit_input},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_configuration_definition, input: UpdateConfigurationDefinitionRequest, output: Nil, kind: :request},
      {name: :update_configuration_manager, input: UpdateConfigurationManagerRequest, output: Nil, kind: :request},
      {name: :update_service_settings, input: UpdateServiceSettingsRequest, output: Nil, kind: :request},
    }
  end
end
