require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AppIntegrations
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("app-integrations", config, sdk_id: "AppIntegrations")
    end

    # Creates and persists an Application resource.
    rest_operation create_application, "CreateApplication", ::AWS::AppIntegrations::CreateApplicationRequest, ::AWS::AppIntegrations::CreateApplicationResponse, "POST", "/applications",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceError, InvalidRequestException, ResourceQuotaExceededException, ThrottlingException, UnsupportedOperationException],
      idempotency_token: true

    # Creates and persists a DataIntegration resource.
    #
    # **Note:**
    #
    # You cannot create a DataIntegration association for a DataIntegration
    # that has been previously associated. Use a different DataIntegration,
    # or recreate the DataIntegration using the `CreateDataIntegration` API.
    rest_operation create_data_integration, "CreateDataIntegration", ::AWS::AppIntegrations::CreateDataIntegrationRequest, ::AWS::AppIntegrations::CreateDataIntegrationResponse, "POST", "/dataIntegrations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceError, InvalidRequestException, ResourceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Creates and persists a DataIntegrationAssociation resource.
    rest_operation create_data_integration_association, "CreateDataIntegrationAssociation", ::AWS::AppIntegrations::CreateDataIntegrationAssociationRequest, ::AWS::AppIntegrations::CreateDataIntegrationAssociationResponse, "POST", "/dataIntegrations/{DataIntegrationIdentifier}/associations", path_shape: "CreateDataIntegrationAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ResourceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Creates an EventIntegration, given a specified name, description, and
    # a reference to an Amazon EventBridge bus in your account and a partner
    # event source that pushes events to that bus. No objects are created in
    # the your account, only metadata that is persisted on the
    # EventIntegration control plane.
    rest_operation create_event_integration, "CreateEventIntegration", ::AWS::AppIntegrations::CreateEventIntegrationRequest, ::AWS::AppIntegrations::CreateEventIntegrationResponse, "POST", "/eventIntegrations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DuplicateResourceException, InternalServiceError, InvalidRequestException, ResourceQuotaExceededException, ThrottlingException],
      idempotency_token: true

    # Deletes an application. If the application has associations, you must
    # delete them first. Alternatively, use the `force` option to delete the
    # application and remove its associations.
    rest_operation delete_application, "DeleteApplication", ::AWS::AppIntegrations::DeleteApplicationRequest, ::AWS::AppIntegrations::DeleteApplicationResponse, "DELETE", "/applications/{Arn}", path_shape: "DeleteApplicationRequest",
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes the DataIntegration. Only DataIntegrations that don't have any
    # DataIntegrationAssociations can be deleted. Deleting a DataIntegration
    # also deletes the underlying Amazon AppFlow flow and service linked
    # role.
    #
    # **Note:**
    #
    # You cannot create a DataIntegration association for a DataIntegration
    # that has been previously associated. Use a different DataIntegration,
    # or recreate the DataIntegration using the
    # [CreateDataIntegration](https://docs.aws.amazon.com/appintegrations/latest/APIReference/API_CreateDataIntegration.html)
    # API.
    rest_operation delete_data_integration, "DeleteDataIntegration", ::AWS::AppIntegrations::DeleteDataIntegrationRequest, ::AWS::AppIntegrations::DeleteDataIntegrationResponse, "DELETE", "/dataIntegrations/{DataIntegrationIdentifier}", path_shape: "DeleteDataIntegrationRequest",
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes the specified existing event integration. If the event
    # integration is associated with clients, the request is rejected.
    rest_operation delete_event_integration, "DeleteEventIntegration", ::AWS::AppIntegrations::DeleteEventIntegrationRequest, ::AWS::AppIntegrations::DeleteEventIntegrationResponse, "DELETE", "/eventIntegrations/{Name}", path_shape: "DeleteEventIntegrationRequest",
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Get an Application resource.
    rest_operation get_application, "GetApplication", ::AWS::AppIntegrations::GetApplicationRequest, ::AWS::AppIntegrations::GetApplicationResponse, "GET", "/applications/{Arn}", path_shape: "GetApplicationRequest",
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns information about the DataIntegration.
    #
    # **Note:**
    #
    # You cannot create a DataIntegration association for a DataIntegration
    # that has been previously associated. Use a different DataIntegration,
    # or recreate the DataIntegration using the
    # [CreateDataIntegration](https://docs.aws.amazon.com/appintegrations/latest/APIReference/API_CreateDataIntegration.html)
    # API.
    rest_operation get_data_integration, "GetDataIntegration", ::AWS::AppIntegrations::GetDataIntegrationRequest, ::AWS::AppIntegrations::GetDataIntegrationResponse, "GET", "/dataIntegrations/{Identifier}", path_shape: "GetDataIntegrationRequest",
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns information about the event integration.
    rest_operation get_event_integration, "GetEventIntegration", ::AWS::AppIntegrations::GetEventIntegrationRequest, ::AWS::AppIntegrations::GetEventIntegrationResponse, "GET", "/eventIntegrations/{Name}", path_shape: "GetEventIntegrationRequest",
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns a paginated list of application associations for an
    # application.
    rest_operation list_application_associations, "ListApplicationAssociations", ::AWS::AppIntegrations::ListApplicationAssociationsRequest, ::AWS::AppIntegrations::ListApplicationAssociationsResponse, "GET", "/applications/{ApplicationId}/associations", path_shape: "ListApplicationAssociationsRequest",
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists applications in the account.
    rest_operation list_applications, "ListApplications", ::AWS::AppIntegrations::ListApplicationsRequest, ::AWS::AppIntegrations::ListApplicationsResponse, "GET", "/applications",
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ThrottlingException]

    # Returns a paginated list of DataIntegration associations in the
    # account.
    #
    # **Note:**
    #
    # You cannot create a DataIntegration association for a DataIntegration
    # that has been previously associated. Use a different DataIntegration,
    # or recreate the DataIntegration using the
    # [CreateDataIntegration](https://docs.aws.amazon.com/appintegrations/latest/APIReference/API_CreateDataIntegration.html)
    # API.
    rest_operation list_data_integration_associations, "ListDataIntegrationAssociations", ::AWS::AppIntegrations::ListDataIntegrationAssociationsRequest, ::AWS::AppIntegrations::ListDataIntegrationAssociationsResponse, "GET", "/dataIntegrations/{DataIntegrationIdentifier}/associations", path_shape: "ListDataIntegrationAssociationsRequest",
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns a paginated list of DataIntegrations in the account.
    #
    # **Note:**
    #
    # You cannot create a DataIntegration association for a DataIntegration
    # that has been previously associated. Use a different DataIntegration,
    # or recreate the DataIntegration using the
    # [CreateDataIntegration](https://docs.aws.amazon.com/appintegrations/latest/APIReference/API_CreateDataIntegration.html)
    # API.
    rest_operation list_data_integrations, "ListDataIntegrations", ::AWS::AppIntegrations::ListDataIntegrationsRequest, ::AWS::AppIntegrations::ListDataIntegrationsResponse, "GET", "/dataIntegrations",
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ThrottlingException]

    # Returns a paginated list of event integration associations in the
    # account.
    rest_operation list_event_integration_associations, "ListEventIntegrationAssociations", ::AWS::AppIntegrations::ListEventIntegrationAssociationsRequest, ::AWS::AppIntegrations::ListEventIntegrationAssociationsResponse, "GET", "/eventIntegrations/{EventIntegrationName}/associations", path_shape: "ListEventIntegrationAssociationsRequest",
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns a paginated list of event integrations in the account.
    rest_operation list_event_integrations, "ListEventIntegrations", ::AWS::AppIntegrations::ListEventIntegrationsRequest, ::AWS::AppIntegrations::ListEventIntegrationsResponse, "GET", "/eventIntegrations",
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ThrottlingException]

    # Lists the tags for the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::AppIntegrations::ListTagsForResourceRequest, ::AWS::AppIntegrations::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Adds the specified tags to the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::AppIntegrations::TagResourceRequest, ::AWS::AppIntegrations::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Removes the specified tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::AppIntegrations::UntagResourceRequest, ::AWS::AppIntegrations::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates and persists an Application resource.
    rest_operation update_application, "UpdateApplication", ::AWS::AppIntegrations::UpdateApplicationRequest, ::AWS::AppIntegrations::UpdateApplicationResponse, "PATCH", "/applications/{Arn}", path_shape: "UpdateApplicationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException, UnsupportedOperationException]

    # Updates the description of a DataIntegration.
    #
    # **Note:**
    #
    # You cannot create a DataIntegration association for a DataIntegration
    # that has been previously associated. Use a different DataIntegration,
    # or recreate the DataIntegration using the
    # [CreateDataIntegration](https://docs.aws.amazon.com/appintegrations/latest/APIReference/API_CreateDataIntegration.html)
    # API.
    rest_operation update_data_integration, "UpdateDataIntegration", ::AWS::AppIntegrations::UpdateDataIntegrationRequest, ::AWS::AppIntegrations::UpdateDataIntegrationResponse, "PATCH", "/dataIntegrations/{Identifier}", path_shape: "UpdateDataIntegrationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates and persists a DataIntegrationAssociation resource.
    #
    # **Note:**
    #
    # Updating a DataIntegrationAssociation with ExecutionConfiguration will
    # rerun the on-demand job.
    rest_operation update_data_integration_association, "UpdateDataIntegrationAssociation", ::AWS::AppIntegrations::UpdateDataIntegrationAssociationRequest, ::AWS::AppIntegrations::UpdateDataIntegrationAssociationResponse, "PATCH", "/dataIntegrations/{DataIntegrationIdentifier}/associations/{DataIntegrationAssociationIdentifier}", path_shape: "UpdateDataIntegrationAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates the description of an event integration.
    rest_operation update_event_integration, "UpdateEventIntegration", ::AWS::AppIntegrations::UpdateEventIntegrationRequest, ::AWS::AppIntegrations::UpdateEventIntegrationResponse, "PATCH", "/eventIntegrations/{Name}", path_shape: "UpdateEventIntegrationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    def list_application_associations_pages(input : ListApplicationAssociationsRequest) : ::Iterator(ListApplicationAssociationsResponse)
      Paginators::ListApplicationAssociations.new(self, input)
    end

    define_kwargs_overload(:list_application_associations_pages, ListApplicationAssociationsRequest, ::Iterator(ListApplicationAssociationsResponse))

    def list_application_associations_each_item(input : ListApplicationAssociationsRequest) : ::Iterator(ApplicationAssociationSummary)
      list_application_associations_pages(input).flat_map do |page|
        page.application_associations || ::Array(ApplicationAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_application_associations_each_item, ListApplicationAssociationsRequest, ::Iterator(ApplicationAssociationSummary))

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

    def list_data_integration_associations_pages(input : ListDataIntegrationAssociationsRequest) : ::Iterator(ListDataIntegrationAssociationsResponse)
      Paginators::ListDataIntegrationAssociations.new(self, input)
    end

    define_kwargs_overload(:list_data_integration_associations_pages, ListDataIntegrationAssociationsRequest, ::Iterator(ListDataIntegrationAssociationsResponse))

    def list_data_integration_associations_each_item(input : ListDataIntegrationAssociationsRequest) : ::Iterator(DataIntegrationAssociationSummary)
      list_data_integration_associations_pages(input).flat_map do |page|
        page.data_integration_associations || ::Array(DataIntegrationAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_integration_associations_each_item, ListDataIntegrationAssociationsRequest, ::Iterator(DataIntegrationAssociationSummary))

    def list_data_integrations_pages(input : ListDataIntegrationsRequest) : ::Iterator(ListDataIntegrationsResponse)
      Paginators::ListDataIntegrations.new(self, input)
    end

    define_kwargs_overload(:list_data_integrations_pages, ListDataIntegrationsRequest, ::Iterator(ListDataIntegrationsResponse))

    def list_data_integrations_each_item(input : ListDataIntegrationsRequest) : ::Iterator(DataIntegrationSummary)
      list_data_integrations_pages(input).flat_map do |page|
        page.data_integrations || ::Array(DataIntegrationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_integrations_each_item, ListDataIntegrationsRequest, ::Iterator(DataIntegrationSummary))

    def list_event_integration_associations_pages(input : ListEventIntegrationAssociationsRequest) : ::Iterator(ListEventIntegrationAssociationsResponse)
      Paginators::ListEventIntegrationAssociations.new(self, input)
    end

    define_kwargs_overload(:list_event_integration_associations_pages, ListEventIntegrationAssociationsRequest, ::Iterator(ListEventIntegrationAssociationsResponse))

    def list_event_integration_associations_each_item(input : ListEventIntegrationAssociationsRequest) : ::Iterator(EventIntegrationAssociation)
      list_event_integration_associations_pages(input).flat_map do |page|
        page.event_integration_associations || ::Array(EventIntegrationAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_event_integration_associations_each_item, ListEventIntegrationAssociationsRequest, ::Iterator(EventIntegrationAssociation))

    def list_event_integrations_pages(input : ListEventIntegrationsRequest) : ::Iterator(ListEventIntegrationsResponse)
      Paginators::ListEventIntegrations.new(self, input)
    end

    define_kwargs_overload(:list_event_integrations_pages, ListEventIntegrationsRequest, ::Iterator(ListEventIntegrationsResponse))

    def list_event_integrations_each_item(input : ListEventIntegrationsRequest) : ::Iterator(EventIntegration)
      list_event_integrations_pages(input).flat_map do |page|
        page.event_integrations || ::Array(EventIntegration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_event_integrations_each_item, ListEventIntegrationsRequest, ::Iterator(EventIntegration))
    OPERATIONS = {
      {name: :create_application, input: CreateApplicationRequest, output: CreateApplicationResponse, kind: :request},
      {name: :create_data_integration, input: CreateDataIntegrationRequest, output: CreateDataIntegrationResponse, kind: :request},
      {name: :create_data_integration_association, input: CreateDataIntegrationAssociationRequest, output: CreateDataIntegrationAssociationResponse, kind: :request},
      {name: :create_event_integration, input: CreateEventIntegrationRequest, output: CreateEventIntegrationResponse, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: DeleteApplicationResponse, kind: :request},
      {name: :delete_data_integration, input: DeleteDataIntegrationRequest, output: DeleteDataIntegrationResponse, kind: :request},
      {name: :delete_event_integration, input: DeleteEventIntegrationRequest, output: DeleteEventIntegrationResponse, kind: :request},
      {name: :get_application, input: GetApplicationRequest, output: GetApplicationResponse, kind: :request},
      {name: :get_data_integration, input: GetDataIntegrationRequest, output: GetDataIntegrationResponse, kind: :request},
      {name: :get_event_integration, input: GetEventIntegrationRequest, output: GetEventIntegrationResponse, kind: :request},
      {name: :list_application_associations, input: ListApplicationAssociationsRequest, output: ListApplicationAssociationsResponse, kind: :request},
      {name: :list_applications, input: ListApplicationsRequest, output: ListApplicationsResponse, kind: :request},
      {name: :list_data_integration_associations, input: ListDataIntegrationAssociationsRequest, output: ListDataIntegrationAssociationsResponse, kind: :request},
      {name: :list_data_integrations, input: ListDataIntegrationsRequest, output: ListDataIntegrationsResponse, kind: :request},
      {name: :list_event_integration_associations, input: ListEventIntegrationAssociationsRequest, output: ListEventIntegrationAssociationsResponse, kind: :request},
      {name: :list_event_integrations, input: ListEventIntegrationsRequest, output: ListEventIntegrationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_application, input: UpdateApplicationRequest, output: UpdateApplicationResponse, kind: :request},
      {name: :update_data_integration, input: UpdateDataIntegrationRequest, output: UpdateDataIntegrationResponse, kind: :request},
      {name: :update_data_integration_association, input: UpdateDataIntegrationAssociationRequest, output: UpdateDataIntegrationAssociationResponse, kind: :request},
      {name: :update_event_integration, input: UpdateEventIntegrationRequest, output: UpdateEventIntegrationResponse, kind: :request},
    }
  end
end
