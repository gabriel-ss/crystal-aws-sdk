require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::WorkSpacesThinClient
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "thinclient", sdk_id: "WorkSpaces Thin Client")
    end

    # Creates an environment for your thin client devices.
    rest_operation create_environment, "CreateEnvironment", ::AWS::WorkSpacesThinClient::CreateEnvironmentRequest, ::AWS::WorkSpacesThinClient::CreateEnvironmentResponse, "POST", "/environments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      host_prefix: "api.",
      idempotency_token: true

    # Deletes a thin client device.
    rest_operation delete_device, "DeleteDevice", ::AWS::WorkSpacesThinClient::DeleteDeviceRequest, ::AWS::WorkSpacesThinClient::DeleteDeviceResponse, "DELETE", "/devices/{id}", path_shape: "DeleteDeviceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "api.",
      idempotency_token: true

    # Deletes an environment.
    rest_operation delete_environment, "DeleteEnvironment", ::AWS::WorkSpacesThinClient::DeleteEnvironmentRequest, ::AWS::WorkSpacesThinClient::DeleteEnvironmentResponse, "DELETE", "/environments/{id}", path_shape: "DeleteEnvironmentRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "api.",
      idempotency_token: true

    # Deregisters a thin client device.
    rest_operation deregister_device, "DeregisterDevice", ::AWS::WorkSpacesThinClient::DeregisterDeviceRequest, ::AWS::WorkSpacesThinClient::DeregisterDeviceResponse, "POST", "/deregister-device/{id}", path_shape: "DeregisterDeviceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "api.",
      idempotency_token: true

    # Returns information for a thin client device.
    rest_operation get_device, "GetDevice", ::AWS::WorkSpacesThinClient::GetDeviceRequest, ::AWS::WorkSpacesThinClient::GetDeviceResponse, "GET", "/devices/{id}", path_shape: "GetDeviceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      host_prefix: "api."

    # Returns information for an environment.
    rest_operation get_environment, "GetEnvironment", ::AWS::WorkSpacesThinClient::GetEnvironmentRequest, ::AWS::WorkSpacesThinClient::GetEnvironmentResponse, "GET", "/environments/{id}", path_shape: "GetEnvironmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      host_prefix: "api."

    # Returns information for a software set.
    rest_operation get_software_set, "GetSoftwareSet", ::AWS::WorkSpacesThinClient::GetSoftwareSetRequest, ::AWS::WorkSpacesThinClient::GetSoftwareSetResponse, "GET", "/softwaresets/{id}", path_shape: "GetSoftwareSetRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Returns a list of thin client devices.
    rest_operation list_devices, "ListDevices", ::AWS::WorkSpacesThinClient::ListDevicesRequest, ::AWS::WorkSpacesThinClient::ListDevicesResponse, "GET", "/devices",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      host_prefix: "api."

    # Returns a list of environments.
    rest_operation list_environments, "ListEnvironments", ::AWS::WorkSpacesThinClient::ListEnvironmentsRequest, ::AWS::WorkSpacesThinClient::ListEnvironmentsResponse, "GET", "/environments",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      host_prefix: "api."

    # Returns a list of software sets.
    rest_operation list_software_sets, "ListSoftwareSets", ::AWS::WorkSpacesThinClient::ListSoftwareSetsRequest, ::AWS::WorkSpacesThinClient::ListSoftwareSetsResponse, "GET", "/softwaresets",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Returns a list of tags for a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::WorkSpacesThinClient::ListTagsForResourceRequest, ::AWS::WorkSpacesThinClient::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      host_prefix: "api."

    # Assigns one or more tags (key-value pairs) to the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::WorkSpacesThinClient::TagResourceRequest, ::AWS::WorkSpacesThinClient::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Removes a tag or tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::WorkSpacesThinClient::UntagResourceRequest, ::AWS::WorkSpacesThinClient::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "api."

    # Updates a thin client device.
    rest_operation update_device, "UpdateDevice", ::AWS::WorkSpacesThinClient::UpdateDeviceRequest, ::AWS::WorkSpacesThinClient::UpdateDeviceResponse, "PATCH", "/devices/{id}", path_shape: "UpdateDeviceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      host_prefix: "api."

    # Updates an environment.
    rest_operation update_environment, "UpdateEnvironment", ::AWS::WorkSpacesThinClient::UpdateEnvironmentRequest, ::AWS::WorkSpacesThinClient::UpdateEnvironmentResponse, "PATCH", "/environments/{id}", path_shape: "UpdateEnvironmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      host_prefix: "api."

    # Updates a software set.
    rest_operation update_software_set, "UpdateSoftwareSet", ::AWS::WorkSpacesThinClient::UpdateSoftwareSetRequest, ::AWS::WorkSpacesThinClient::UpdateSoftwareSetResponse, "PATCH", "/softwaresets/{id}", path_shape: "UpdateSoftwareSetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      host_prefix: "api."

    def list_devices_pages(input : ListDevicesRequest) : ::Iterator(ListDevicesResponse)
      Paginators::ListDevices.new(self, input)
    end

    define_kwargs_overload(:list_devices_pages, ListDevicesRequest, ::Iterator(ListDevicesResponse))

    def list_devices_each_item(input : ListDevicesRequest) : ::Iterator(DeviceSummary)
      list_devices_pages(input).flat_map do |page|
        page.devices || ::Array(DeviceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_devices_each_item, ListDevicesRequest, ::Iterator(DeviceSummary))

    def list_environments_pages(input : ListEnvironmentsRequest) : ::Iterator(ListEnvironmentsResponse)
      Paginators::ListEnvironments.new(self, input)
    end

    define_kwargs_overload(:list_environments_pages, ListEnvironmentsRequest, ::Iterator(ListEnvironmentsResponse))

    def list_environments_each_item(input : ListEnvironmentsRequest) : ::Iterator(EnvironmentSummary)
      list_environments_pages(input).flat_map do |page|
        page.environments || ::Array(EnvironmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environments_each_item, ListEnvironmentsRequest, ::Iterator(EnvironmentSummary))

    def list_software_sets_pages(input : ListSoftwareSetsRequest) : ::Iterator(ListSoftwareSetsResponse)
      Paginators::ListSoftwareSets.new(self, input)
    end

    define_kwargs_overload(:list_software_sets_pages, ListSoftwareSetsRequest, ::Iterator(ListSoftwareSetsResponse))

    def list_software_sets_each_item(input : ListSoftwareSetsRequest) : ::Iterator(SoftwareSetSummary)
      list_software_sets_pages(input).flat_map do |page|
        page.software_sets || ::Array(SoftwareSetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_software_sets_each_item, ListSoftwareSetsRequest, ::Iterator(SoftwareSetSummary))
    OPERATIONS = {
      {name: :create_environment, input: CreateEnvironmentRequest, output: CreateEnvironmentResponse, kind: :request},
      {name: :delete_device, input: DeleteDeviceRequest, output: DeleteDeviceResponse, kind: :request},
      {name: :delete_environment, input: DeleteEnvironmentRequest, output: DeleteEnvironmentResponse, kind: :request},
      {name: :deregister_device, input: DeregisterDeviceRequest, output: DeregisterDeviceResponse, kind: :request},
      {name: :get_device, input: GetDeviceRequest, output: GetDeviceResponse, kind: :request},
      {name: :get_environment, input: GetEnvironmentRequest, output: GetEnvironmentResponse, kind: :request},
      {name: :get_software_set, input: GetSoftwareSetRequest, output: GetSoftwareSetResponse, kind: :request},
      {name: :list_devices, input: ListDevicesRequest, output: ListDevicesResponse, kind: :request},
      {name: :list_environments, input: ListEnvironmentsRequest, output: ListEnvironmentsResponse, kind: :request},
      {name: :list_software_sets, input: ListSoftwareSetsRequest, output: ListSoftwareSetsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_device, input: UpdateDeviceRequest, output: UpdateDeviceResponse, kind: :request},
      {name: :update_environment, input: UpdateEnvironmentRequest, output: UpdateEnvironmentResponse, kind: :request},
      {name: :update_software_set, input: UpdateSoftwareSetRequest, output: UpdateSoftwareSetResponse, kind: :request},
    }
  end
end
