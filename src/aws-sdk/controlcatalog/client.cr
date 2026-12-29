require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ControlCatalog
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "controlcatalog", sdk_id: "ControlCatalog")
    end

    private RETRYABLE_ERRORS_LISTCONTROLMAPPINGS  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCONTROLMAPPINGS = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCOMMONCONTROLS   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCOMMONCONTROLS  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCONTROL           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCONTROL          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCONTROLS         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCONTROLS        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDOMAINS          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDOMAINS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTOBJECTIVES       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTOBJECTIVES      = ::Set(::String){"ThrottlingException"}
    # Returns a paginated list of control mappings from the Control Catalog.
    # Control mappings show relationships between controls and other
    # entities, such as common controls or compliance frameworks.
    rest_operation list_control_mappings, "ListControlMappings", ::AWS::ControlCatalog::ListControlMappingsRequest, ::AWS::ControlCatalog::ListControlMappingsResponse, "POST", "/list-control-mappings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCONTROLMAPPINGS, throttling_error_codes: THROTTLING_ERRORS_LISTCONTROLMAPPINGS}

    # Returns a paginated list of common controls from the Amazon Web
    # Services Control Catalog.
    #
    # You can apply an optional filter to see common controls that have a
    # specific objective. If you don’t provide a filter, the operation
    # returns all common controls.
    rest_operation list_common_controls, "ListCommonControls", ::AWS::ControlCatalog::ListCommonControlsRequest, ::AWS::ControlCatalog::ListCommonControlsResponse, "POST", "/common-controls",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCOMMONCONTROLS, throttling_error_codes: THROTTLING_ERRORS_LISTCOMMONCONTROLS}

    # Returns details about a specific control, most notably a list of
    # Amazon Web Services Regions where this control is supported. Input a
    # value for the *ControlArn* parameter, in ARN form. `GetControl`
    # accepts *controltower* or *controlcatalog* control ARNs as input.
    # Returns a *controlcatalog* ARN format.
    #
    # In the API response, controls that have the value `GLOBAL` in the
    # `Scope` field do not show the `DeployableRegions` field, because it
    # does not apply. Controls that have the value `REGIONAL` in the `Scope`
    # field return a value for the `DeployableRegions` field, as shown in
    # the example.
    rest_operation get_control, "GetControl", ::AWS::ControlCatalog::GetControlRequest, ::AWS::ControlCatalog::GetControlResponse, "POST", "/get-control",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCONTROL, throttling_error_codes: THROTTLING_ERRORS_GETCONTROL}

    # Returns a paginated list of all available controls in the Control
    # Catalog library. Allows you to discover available controls. The list
    # of controls is given as structures of type *controlSummary*. The ARN
    # is returned in the global *controlcatalog* format, as shown in the
    # examples.
    rest_operation list_controls, "ListControls", ::AWS::ControlCatalog::ListControlsRequest, ::AWS::ControlCatalog::ListControlsResponse, "POST", "/list-controls",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCONTROLS, throttling_error_codes: THROTTLING_ERRORS_LISTCONTROLS}

    # Returns a paginated list of domains from the Control Catalog.
    rest_operation list_domains, "ListDomains", ::AWS::ControlCatalog::ListDomainsRequest, ::AWS::ControlCatalog::ListDomainsResponse, "POST", "/domains",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDOMAINS, throttling_error_codes: THROTTLING_ERRORS_LISTDOMAINS}

    # Returns a paginated list of objectives from the Control Catalog.
    #
    # You can apply an optional filter to see the objectives that belong to
    # a specific domain. If you don’t provide a filter, the operation
    # returns all objectives.
    rest_operation list_objectives, "ListObjectives", ::AWS::ControlCatalog::ListObjectivesRequest, ::AWS::ControlCatalog::ListObjectivesResponse, "POST", "/objectives",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTOBJECTIVES, throttling_error_codes: THROTTLING_ERRORS_LISTOBJECTIVES}

    def list_control_mappings_pages(input : ListControlMappingsRequest) : ::Iterator(ListControlMappingsResponse)
      Paginators::ListControlMappings.new(self, input)
    end

    define_kwargs_overload(:list_control_mappings_pages, ListControlMappingsRequest, ::Iterator(ListControlMappingsResponse))

    def list_control_mappings_each_item(input : ListControlMappingsRequest) : ::Iterator(ControlMapping)
      list_control_mappings_pages(input).flat_map do |page|
        page.control_mappings || ::Array(ControlMapping?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_control_mappings_each_item, ListControlMappingsRequest, ::Iterator(ControlMapping))

    def list_common_controls_pages(input : ListCommonControlsRequest) : ::Iterator(ListCommonControlsResponse)
      Paginators::ListCommonControls.new(self, input)
    end

    define_kwargs_overload(:list_common_controls_pages, ListCommonControlsRequest, ::Iterator(ListCommonControlsResponse))

    def list_common_controls_each_item(input : ListCommonControlsRequest) : ::Iterator(CommonControlSummary)
      list_common_controls_pages(input).flat_map do |page|
        page.common_controls || ::Array(CommonControlSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_common_controls_each_item, ListCommonControlsRequest, ::Iterator(CommonControlSummary))

    def list_controls_pages(input : ListControlsRequest) : ::Iterator(ListControlsResponse)
      Paginators::ListControls.new(self, input)
    end

    define_kwargs_overload(:list_controls_pages, ListControlsRequest, ::Iterator(ListControlsResponse))

    def list_controls_each_item(input : ListControlsRequest) : ::Iterator(ControlSummary)
      list_controls_pages(input).flat_map do |page|
        page.controls || ::Array(ControlSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_controls_each_item, ListControlsRequest, ::Iterator(ControlSummary))

    def list_domains_pages(input : ListDomainsRequest) : ::Iterator(ListDomainsResponse)
      Paginators::ListDomains.new(self, input)
    end

    define_kwargs_overload(:list_domains_pages, ListDomainsRequest, ::Iterator(ListDomainsResponse))

    def list_domains_each_item(input : ListDomainsRequest) : ::Iterator(DomainSummary)
      list_domains_pages(input).flat_map do |page|
        page.domains || ::Array(DomainSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domains_each_item, ListDomainsRequest, ::Iterator(DomainSummary))

    def list_objectives_pages(input : ListObjectivesRequest) : ::Iterator(ListObjectivesResponse)
      Paginators::ListObjectives.new(self, input)
    end

    define_kwargs_overload(:list_objectives_pages, ListObjectivesRequest, ::Iterator(ListObjectivesResponse))

    def list_objectives_each_item(input : ListObjectivesRequest) : ::Iterator(ObjectiveSummary)
      list_objectives_pages(input).flat_map do |page|
        page.objectives || ::Array(ObjectiveSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_objectives_each_item, ListObjectivesRequest, ::Iterator(ObjectiveSummary))
    OPERATIONS = {
      {name: :list_control_mappings, input: ListControlMappingsRequest, output: ListControlMappingsResponse, kind: :request},
      {name: :list_common_controls, input: ListCommonControlsRequest, output: ListCommonControlsResponse, kind: :request},
      {name: :get_control, input: GetControlRequest, output: GetControlResponse, kind: :request},
      {name: :list_controls, input: ListControlsRequest, output: ListControlsResponse, kind: :request},
      {name: :list_domains, input: ListDomainsRequest, output: ListDomainsResponse, kind: :request},
      {name: :list_objectives, input: ListObjectivesRequest, output: ListObjectivesResponse, kind: :request},
    }
  end
end
