require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::GreengrassV2
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("greengrass", config, sdk_id: "GreengrassV2")
    end

    # Associates a Greengrass service role with IoT Greengrass for your
    # Amazon Web Services account in this Amazon Web Services Region. IoT
    # Greengrass uses this role to verify the identity of client devices and
    # manage core device connectivity information. The role must include the
    # [AWSGreengrassResourceAccessRolePolicy](https://console.aws.amazon.com/iam/home#/policies/arn:awsiam::aws:policy/service-role/AWSGreengrassResourceAccessRolePolicy)
    # managed policy or a custom policy that defines equivalent permissions
    # for the IoT Greengrass features that you use. For more information,
    # see [Greengrass service
    # role](https://docs.aws.amazon.com/greengrass/v2/developerguide/greengrass-service-role.html)
    # in the *IoT Greengrass Version 2 Developer Guide*.
    rest_operation associate_service_role_to_account, "AssociateServiceRoleToAccount", ::AWS::GreengrassV2::AssociateServiceRoleToAccountRequest, ::AWS::GreengrassV2::AssociateServiceRoleToAccountResponse, "PUT", "/greengrass/servicerole",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Associates a list of client devices with a core device. Use this API
    # operation to specify which client devices can discover a core device
    # through cloud discovery. With cloud discovery, client devices connect
    # to IoT Greengrass to retrieve associated core devices' connectivity
    # information and certificates. For more information, see [Configure
    # cloud
    # discovery](https://docs.aws.amazon.com/greengrass/v2/developerguide/configure-cloud-discovery.html)
    # in the *IoT Greengrass V2 Developer Guide*.
    #
    # **Note:**
    #
    # Client devices are local IoT devices that connect to and communicate
    # with an IoT Greengrass core device over MQTT. You can connect client
    # devices to a core device to sync MQTT messages and data to Amazon Web
    # Services IoT Core and interact with client devices in Greengrass
    # components. For more information, see [Interact with local IoT
    # devices](https://docs.aws.amazon.com/greengrass/v2/developerguide/interact-with-local-iot-devices.html)
    # in the *IoT Greengrass V2 Developer Guide*.
    rest_operation batch_associate_client_device_with_core_device, "BatchAssociateClientDeviceWithCoreDevice", ::AWS::GreengrassV2::BatchAssociateClientDeviceWithCoreDeviceRequest, ::AWS::GreengrassV2::BatchAssociateClientDeviceWithCoreDeviceResponse, "POST", "/greengrass/v2/coreDevices/{coreDeviceThingName}/associateClientDevices", path_shape: "BatchAssociateClientDeviceWithCoreDeviceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates a list of client devices from a core device. After you
    # disassociate a client device from a core device, the client device
    # won't be able to use cloud discovery to retrieve the core device's
    # connectivity information and certificates.
    rest_operation batch_disassociate_client_device_from_core_device, "BatchDisassociateClientDeviceFromCoreDevice", ::AWS::GreengrassV2::BatchDisassociateClientDeviceFromCoreDeviceRequest, ::AWS::GreengrassV2::BatchDisassociateClientDeviceFromCoreDeviceResponse, "POST", "/greengrass/v2/coreDevices/{coreDeviceThingName}/disassociateClientDevices", path_shape: "BatchDisassociateClientDeviceFromCoreDeviceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Cancels a deployment. This operation cancels the deployment for
    # devices that haven't yet received it. If a device already received the
    # deployment, this operation doesn't change anything for that device.
    rest_operation cancel_deployment, "CancelDeployment", ::AWS::GreengrassV2::CancelDeploymentRequest, ::AWS::GreengrassV2::CancelDeploymentResponse, "POST", "/greengrass/v2/deployments/{deploymentId}/cancel", path_shape: "CancelDeploymentRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a component. Components are software that run on Greengrass
    # core devices. After you develop and test a component on your core
    # device, you can use this operation to upload your component to IoT
    # Greengrass. Then, you can deploy the component to other core devices.
    #
    # You can use this operation to do the following:
    #
    # - **Create components from recipes** Create a component from a recipe,
    #   which is a file that defines the component's metadata, parameters,
    #   dependencies, lifecycle, artifacts, and platform capability. For
    #   more information, see [IoT Greengrass component recipe
    #   reference](https://docs.aws.amazon.com/greengrass/v2/developerguide/component-recipe-reference.html)
    #   in the *IoT Greengrass V2 Developer Guide*. To create a component
    #   from a recipe, specify `inlineRecipe` when you call this operation.
    # - **Create components from Lambda functions** Create a component from
    #   an Lambda function that runs on IoT Greengrass. This creates a
    #   recipe and artifacts from the Lambda function's deployment package.
    #   You can use this operation to migrate Lambda functions from IoT
    #   Greengrass V1 to IoT Greengrass V2. This function accepts Lambda
    #   functions in all supported versions of Python, Node.js, and Java
    #   runtimes. IoT Greengrass doesn't apply any additional restrictions
    #   on deprecated Lambda runtime versions. To create a component from a
    #   Lambda function, specify `lambdaFunction` when you call this
    #   operation. IoT Greengrass currently supports Lambda functions on
    #   only Linux core devices.
    rest_operation create_component_version, "CreateComponentVersion", ::AWS::GreengrassV2::CreateComponentVersionRequest, ::AWS::GreengrassV2::CreateComponentVersionResponse, "POST", "/greengrass/v2/createComponentVersion",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestAlreadyInProgressException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a continuous deployment for a target, which is a Greengrass
    # core device or group of core devices. When you add a new core device
    # to a group of core devices that has a deployment, IoT Greengrass
    # deploys that group's deployment to the new device.
    #
    # You can define one deployment for each target. When you create a new
    # deployment for a target that has an existing deployment, you replace
    # the previous deployment. IoT Greengrass applies the new deployment to
    # the target devices.
    #
    # Every deployment has a revision number that indicates how many
    # deployment revisions you define for a target. Use this operation to
    # create a new revision of an existing deployment.
    #
    # For more information, see the [Create
    # deployments](https://docs.aws.amazon.com/greengrass/v2/developerguide/create-deployments.html)
    # in the *IoT Greengrass V2 Developer Guide*.
    rest_operation create_deployment, "CreateDeployment", ::AWS::GreengrassV2::CreateDeploymentRequest, ::AWS::GreengrassV2::CreateDeploymentResponse, "POST", "/greengrass/v2/deployments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestAlreadyInProgressException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a version of a component from IoT Greengrass.
    #
    # **Note:**
    #
    # This operation deletes the component's recipe and artifacts. As a
    # result, deployments that refer to this component version will fail. If
    # you have deployments that use this component version, you can remove
    # the component from the deployment or update the deployment to use a
    # valid version.
    rest_operation delete_component, "DeleteComponent", ::AWS::GreengrassV2::DeleteComponentRequest, nil, "DELETE", "/greengrass/v2/components/{arn}", return_type: Nil, path_shape: "DeleteComponentRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a Greengrass core device, which is an IoT thing. This
    # operation removes the core device from the list of core devices. This
    # operation doesn't delete the IoT thing. For more information about how
    # to delete the IoT thing, see
    # [DeleteThing](https://docs.aws.amazon.com/iot/latest/apireference/API_DeleteThing.html)
    # in the *IoT API Reference*.
    rest_operation delete_core_device, "DeleteCoreDevice", ::AWS::GreengrassV2::DeleteCoreDeviceRequest, nil, "DELETE", "/greengrass/v2/coreDevices/{coreDeviceThingName}", return_type: Nil, path_shape: "DeleteCoreDeviceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a deployment. To delete an active deployment, you must first
    # cancel it. For more information, see
    # [CancelDeployment](https://docs.aws.amazon.com/iot/latest/apireference/API_CancelDeployment.html).
    #
    # Deleting a deployment doesn't affect core devices that run that
    # deployment, because core devices store the deployment's configuration
    # on the device. Additionally, core devices can roll back to a previous
    # deployment that has been deleted.
    rest_operation delete_deployment, "DeleteDeployment", ::AWS::GreengrassV2::DeleteDeploymentRequest, nil, "DELETE", "/greengrass/v2/deployments/{deploymentId}", return_type: Nil, path_shape: "DeleteDeploymentRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves metadata for a version of a component.
    rest_operation describe_component, "DescribeComponent", ::AWS::GreengrassV2::DescribeComponentRequest, ::AWS::GreengrassV2::DescribeComponentResponse, "GET", "/greengrass/v2/components/{arn}/metadata", path_shape: "DescribeComponentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates the Greengrass service role from IoT Greengrass for your
    # Amazon Web Services account in this Amazon Web Services Region.
    # Without a service role, IoT Greengrass can't verify the identity of
    # client devices or manage core device connectivity information. For
    # more information, see [Greengrass service
    # role](https://docs.aws.amazon.com/greengrass/v2/developerguide/greengrass-service-role.html)
    # in the *IoT Greengrass Version 2 Developer Guide*.
    rest_operation disassociate_service_role_from_account, "DisassociateServiceRoleFromAccount", ::AWS::GreengrassV2::DisassociateServiceRoleFromAccountRequest, ::AWS::GreengrassV2::DisassociateServiceRoleFromAccountResponse, "DELETE", "/greengrass/servicerole",
      errors: [InternalServerException]

    # Gets the recipe for a version of a component.
    rest_operation get_component, "GetComponent", ::AWS::GreengrassV2::GetComponentRequest, ::AWS::GreengrassV2::GetComponentResponse, "GET", "/greengrass/v2/components/{arn}", path_shape: "GetComponentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the pre-signed URL to download a public or a Lambda component
    # artifact. Core devices call this operation to identify the URL that
    # they can use to download an artifact to install.
    rest_operation get_component_version_artifact, "GetComponentVersionArtifact", ::AWS::GreengrassV2::GetComponentVersionArtifactRequest, ::AWS::GreengrassV2::GetComponentVersionArtifactResponse, "GET", "/greengrass/v2/components/{arn}/artifacts/{artifactName+}", path_shape: "GetComponentVersionArtifactRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves connectivity information for a Greengrass core device.
    #
    # Connectivity information includes endpoints and ports where client
    # devices can connect to an MQTT broker on the core device. When a
    # client device calls the [IoT Greengrass discovery
    # API](https://docs.aws.amazon.com/greengrass/v2/developerguide/greengrass-discover-api.html),
    # IoT Greengrass returns connectivity information for all of the core
    # devices where the client device can connect. For more information, see
    # [Connect client devices to core
    # devices](https://docs.aws.amazon.com/greengrass/v2/developerguide/connect-client-devices.html)
    # in the *IoT Greengrass Version 2 Developer Guide*.
    rest_operation get_connectivity_info, "GetConnectivityInfo", ::AWS::GreengrassV2::GetConnectivityInfoRequest, ::AWS::GreengrassV2::GetConnectivityInfoResponse, "GET", "/greengrass/things/{thingName}/connectivityInfo", path_shape: "GetConnectivityInfoRequest",
      errors: [InternalServerException, ValidationException]

    # Retrieves metadata for a Greengrass core device.
    #
    # **Note:**
    #
    # IoT Greengrass relies on individual devices to send status updates to
    # the Amazon Web Services Cloud. If the IoT Greengrass Core software
    # isn't running on the device, or if device isn't connected to the
    # Amazon Web Services Cloud, then the reported status of that device
    # might not reflect its current status. The status timestamp indicates
    # when the device status was last updated.
    #
    # Core devices send status updates at the following times:
    #
    # - When the IoT Greengrass Core software starts
    # - When the core device receives a deployment from the Amazon Web
    #   Services Cloud
    # - When the status of any component on the core device becomes `BROKEN`
    # - At a [regular interval that you can
    #   configure](https://docs.aws.amazon.com/greengrass/v2/developerguide/greengrass-nucleus-component.html#greengrass-nucleus-component-configuration-fss),
    #   which defaults to 24 hours
    # - For IoT Greengrass Core v2.7.0, the core device sends status updates
    #   upon local deployment and cloud deployment
    rest_operation get_core_device, "GetCoreDevice", ::AWS::GreengrassV2::GetCoreDeviceRequest, ::AWS::GreengrassV2::GetCoreDeviceResponse, "GET", "/greengrass/v2/coreDevices/{coreDeviceThingName}", path_shape: "GetCoreDeviceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets a deployment. Deployments define the components that run on
    # Greengrass core devices.
    rest_operation get_deployment, "GetDeployment", ::AWS::GreengrassV2::GetDeploymentRequest, ::AWS::GreengrassV2::GetDeploymentResponse, "GET", "/greengrass/v2/deployments/{deploymentId}", path_shape: "GetDeploymentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the service role associated with IoT Greengrass for your Amazon
    # Web Services account in this Amazon Web Services Region. IoT
    # Greengrass uses this role to verify the identity of client devices and
    # manage core device connectivity information. For more information, see
    # [Greengrass service
    # role](https://docs.aws.amazon.com/greengrass/v2/developerguide/greengrass-service-role.html)
    # in the *IoT Greengrass Version 2 Developer Guide*.
    rest_operation get_service_role_for_account, "GetServiceRoleForAccount", ::AWS::GreengrassV2::GetServiceRoleForAccountRequest, ::AWS::GreengrassV2::GetServiceRoleForAccountResponse, "GET", "/greengrass/servicerole",
      errors: [InternalServerException]

    # Retrieves a paginated list of client devices that are associated with
    # a core device.
    rest_operation list_client_devices_associated_with_core_device, "ListClientDevicesAssociatedWithCoreDevice", ::AWS::GreengrassV2::ListClientDevicesAssociatedWithCoreDeviceRequest, ::AWS::GreengrassV2::ListClientDevicesAssociatedWithCoreDeviceResponse, "GET", "/greengrass/v2/coreDevices/{coreDeviceThingName}/associatedClientDevices", path_shape: "ListClientDevicesAssociatedWithCoreDeviceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a paginated list of component summaries. This list includes
    # components that you have permission to view.
    rest_operation list_components, "ListComponents", ::AWS::GreengrassV2::ListComponentsRequest, ::AWS::GreengrassV2::ListComponentsResponse, "GET", "/greengrass/v2/components",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a paginated list of all versions for a component. Greater
    # versions are listed first.
    rest_operation list_component_versions, "ListComponentVersions", ::AWS::GreengrassV2::ListComponentVersionsRequest, ::AWS::GreengrassV2::ListComponentVersionsResponse, "GET", "/greengrass/v2/components/{arn}/versions", path_shape: "ListComponentVersionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a paginated list of Greengrass core devices.
    #
    # **Note:**
    #
    # IoT Greengrass relies on individual devices to send status updates to
    # the Amazon Web Services Cloud. If the IoT Greengrass Core software
    # isn't running on the device, or if device isn't connected to the
    # Amazon Web Services Cloud, then the reported status of that device
    # might not reflect its current status. The status timestamp indicates
    # when the device status was last updated.
    #
    # Core devices send status updates at the following times:
    #
    # - When the IoT Greengrass Core software starts
    # - When the core device receives a deployment from the Amazon Web
    #   Services Cloud
    # - For Greengrass nucleus 2.12.2 and earlier, the core device sends
    #   status updates when the status of any component on the core device
    #   becomes `ERRORED` or `BROKEN`.
    # - For Greengrass nucleus 2.12.3 and later, the core device sends
    #   status updates when the status of any component on the core device
    #   becomes `ERRORED`, `BROKEN`, `RUNNING`, or `FINISHED`.
    # - At a [regular interval that you can
    #   configure](https://docs.aws.amazon.com/greengrass/v2/developerguide/greengrass-nucleus-component.html#greengrass-nucleus-component-configuration-fss),
    #   which defaults to 24 hours
    # - For IoT Greengrass Core v2.7.0, the core device sends status updates
    #   upon local deployment and cloud deployment
    rest_operation list_core_devices, "ListCoreDevices", ::AWS::GreengrassV2::ListCoreDevicesRequest, ::AWS::GreengrassV2::ListCoreDevicesResponse, "GET", "/greengrass/v2/coreDevices",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves a paginated list of deployments.
    rest_operation list_deployments, "ListDeployments", ::AWS::GreengrassV2::ListDeploymentsRequest, ::AWS::GreengrassV2::ListDeploymentsResponse, "GET", "/greengrass/v2/deployments",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves a paginated list of deployment jobs that IoT Greengrass
    # sends to Greengrass core devices.
    rest_operation list_effective_deployments, "ListEffectiveDeployments", ::AWS::GreengrassV2::ListEffectiveDeploymentsRequest, ::AWS::GreengrassV2::ListEffectiveDeploymentsResponse, "GET", "/greengrass/v2/coreDevices/{coreDeviceThingName}/effectiveDeployments", path_shape: "ListEffectiveDeploymentsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a paginated list of the components that a Greengrass core
    # device runs. By default, this list doesn't include components that are
    # deployed as dependencies of other components. To include dependencies
    # in the response, set the `topologyFilter` parameter to `ALL`.
    #
    # **Note:**
    #
    # IoT Greengrass relies on individual devices to send status updates to
    # the Amazon Web Services Cloud. If the IoT Greengrass Core software
    # isn't running on the device, or if device isn't connected to the
    # Amazon Web Services Cloud, then the reported status of that device
    # might not reflect its current status. The status timestamp indicates
    # when the device status was last updated.
    #
    # Core devices send status updates at the following times:
    #
    # - When the IoT Greengrass Core software starts
    # - When the core device receives a deployment from the Amazon Web
    #   Services Cloud
    # - When the status of any component on the core device becomes `BROKEN`
    # - At a [regular interval that you can
    #   configure](https://docs.aws.amazon.com/greengrass/v2/developerguide/greengrass-nucleus-component.html#greengrass-nucleus-component-configuration-fss),
    #   which defaults to 24 hours
    # - For IoT Greengrass Core v2.7.0, the core device sends status updates
    #   upon local deployment and cloud deployment
    rest_operation list_installed_components, "ListInstalledComponents", ::AWS::GreengrassV2::ListInstalledComponentsRequest, ::AWS::GreengrassV2::ListInstalledComponentsResponse, "GET", "/greengrass/v2/coreDevices/{coreDeviceThingName}/installedComponents", path_shape: "ListInstalledComponentsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the list of tags for an IoT Greengrass resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::GreengrassV2::ListTagsForResourceRequest, ::AWS::GreengrassV2::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Retrieves a list of components that meet the component, version, and
    # platform requirements of a deployment. Greengrass core devices call
    # this operation when they receive a deployment to identify the
    # components to install.
    #
    # This operation identifies components that meet all dependency
    # requirements for a deployment. If the requirements conflict, then this
    # operation returns an error and the deployment fails. For example, this
    # occurs if component `A` requires version `>2.0.0` and component `B`
    # requires version `<2.0.0` of a component dependency.
    #
    # When you specify the component candidates to resolve, IoT Greengrass
    # compares each component's digest from the core device with the
    # component's digest in the Amazon Web Services Cloud. If the digests
    # don't match, then IoT Greengrass specifies to use the version from the
    # Amazon Web Services Cloud.
    #
    # **Important:**
    #
    # To use this operation, you must use the data plane API endpoint and
    # authenticate with an IoT device certificate. For more information, see
    # [IoT Greengrass endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/greengrass.html).
    rest_operation resolve_component_candidates, "ResolveComponentCandidates", ::AWS::GreengrassV2::ResolveComponentCandidatesRequest, ::AWS::GreengrassV2::ResolveComponentCandidatesResponse, "POST", "/greengrass/v2/resolveComponentCandidates",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds tags to an IoT Greengrass resource. If a tag already exists for
    # the resource, this operation updates the tag's value.
    rest_operation tag_resource, "TagResource", ::AWS::GreengrassV2::TagResourceRequest, ::AWS::GreengrassV2::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes a tag from an IoT Greengrass resource.
    rest_operation untag_resource, "UntagResource", ::AWS::GreengrassV2::UntagResourceRequest, ::AWS::GreengrassV2::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates connectivity information for a Greengrass core device.
    #
    # Connectivity information includes endpoints and ports where client
    # devices can connect to an MQTT broker on the core device. When a
    # client device calls the [IoT Greengrass discovery
    # API](https://docs.aws.amazon.com/greengrass/v2/developerguide/greengrass-discover-api.html),
    # IoT Greengrass returns connectivity information for all of the core
    # devices where the client device can connect. For more information, see
    # [Connect client devices to core
    # devices](https://docs.aws.amazon.com/greengrass/v2/developerguide/connect-client-devices.html)
    # in the *IoT Greengrass Version 2 Developer Guide*.
    rest_operation update_connectivity_info, "UpdateConnectivityInfo", ::AWS::GreengrassV2::UpdateConnectivityInfoRequest, ::AWS::GreengrassV2::UpdateConnectivityInfoResponse, "PUT", "/greengrass/things/{thingName}/connectivityInfo", path_shape: "UpdateConnectivityInfoRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    def list_client_devices_associated_with_core_device_pages(input : ListClientDevicesAssociatedWithCoreDeviceRequest) : ::Iterator(ListClientDevicesAssociatedWithCoreDeviceResponse)
      Paginators::ListClientDevicesAssociatedWithCoreDevice.new(self, input)
    end

    define_kwargs_overload(:list_client_devices_associated_with_core_device_pages, ListClientDevicesAssociatedWithCoreDeviceRequest, ::Iterator(ListClientDevicesAssociatedWithCoreDeviceResponse))

    def list_client_devices_associated_with_core_device_each_item(input : ListClientDevicesAssociatedWithCoreDeviceRequest) : ::Iterator(AssociatedClientDevice)
      list_client_devices_associated_with_core_device_pages(input).flat_map do |page|
        page.associated_client_devices || ::Array(AssociatedClientDevice?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_client_devices_associated_with_core_device_each_item, ListClientDevicesAssociatedWithCoreDeviceRequest, ::Iterator(AssociatedClientDevice))

    def list_components_pages(input : ListComponentsRequest) : ::Iterator(ListComponentsResponse)
      Paginators::ListComponents.new(self, input)
    end

    define_kwargs_overload(:list_components_pages, ListComponentsRequest, ::Iterator(ListComponentsResponse))

    def list_components_each_item(input : ListComponentsRequest) : ::Iterator(Component)
      list_components_pages(input).flat_map do |page|
        page.components || ::Array(Component?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_components_each_item, ListComponentsRequest, ::Iterator(Component))

    def list_component_versions_pages(input : ListComponentVersionsRequest) : ::Iterator(ListComponentVersionsResponse)
      Paginators::ListComponentVersions.new(self, input)
    end

    define_kwargs_overload(:list_component_versions_pages, ListComponentVersionsRequest, ::Iterator(ListComponentVersionsResponse))

    def list_component_versions_each_item(input : ListComponentVersionsRequest) : ::Iterator(ComponentVersionListItem)
      list_component_versions_pages(input).flat_map do |page|
        page.component_versions || ::Array(ComponentVersionListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_component_versions_each_item, ListComponentVersionsRequest, ::Iterator(ComponentVersionListItem))

    def list_core_devices_pages(input : ListCoreDevicesRequest) : ::Iterator(ListCoreDevicesResponse)
      Paginators::ListCoreDevices.new(self, input)
    end

    define_kwargs_overload(:list_core_devices_pages, ListCoreDevicesRequest, ::Iterator(ListCoreDevicesResponse))

    def list_core_devices_each_item(input : ListCoreDevicesRequest) : ::Iterator(CoreDevice)
      list_core_devices_pages(input).flat_map do |page|
        page.core_devices || ::Array(CoreDevice?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_core_devices_each_item, ListCoreDevicesRequest, ::Iterator(CoreDevice))

    def list_deployments_pages(input : ListDeploymentsRequest) : ::Iterator(ListDeploymentsResponse)
      Paginators::ListDeployments.new(self, input)
    end

    define_kwargs_overload(:list_deployments_pages, ListDeploymentsRequest, ::Iterator(ListDeploymentsResponse))

    def list_deployments_each_item(input : ListDeploymentsRequest) : ::Iterator(Deployment)
      list_deployments_pages(input).flat_map do |page|
        page.deployments || ::Array(Deployment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deployments_each_item, ListDeploymentsRequest, ::Iterator(Deployment))

    def list_effective_deployments_pages(input : ListEffectiveDeploymentsRequest) : ::Iterator(ListEffectiveDeploymentsResponse)
      Paginators::ListEffectiveDeployments.new(self, input)
    end

    define_kwargs_overload(:list_effective_deployments_pages, ListEffectiveDeploymentsRequest, ::Iterator(ListEffectiveDeploymentsResponse))

    def list_effective_deployments_each_item(input : ListEffectiveDeploymentsRequest) : ::Iterator(EffectiveDeployment)
      list_effective_deployments_pages(input).flat_map do |page|
        page.effective_deployments || ::Array(EffectiveDeployment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_effective_deployments_each_item, ListEffectiveDeploymentsRequest, ::Iterator(EffectiveDeployment))

    def list_installed_components_pages(input : ListInstalledComponentsRequest) : ::Iterator(ListInstalledComponentsResponse)
      Paginators::ListInstalledComponents.new(self, input)
    end

    define_kwargs_overload(:list_installed_components_pages, ListInstalledComponentsRequest, ::Iterator(ListInstalledComponentsResponse))

    def list_installed_components_each_item(input : ListInstalledComponentsRequest) : ::Iterator(InstalledComponent)
      list_installed_components_pages(input).flat_map do |page|
        page.installed_components || ::Array(InstalledComponent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_installed_components_each_item, ListInstalledComponentsRequest, ::Iterator(InstalledComponent))
    OPERATIONS = {
      {name: :associate_service_role_to_account, input: AssociateServiceRoleToAccountRequest, output: AssociateServiceRoleToAccountResponse, kind: :request},
      {name: :batch_associate_client_device_with_core_device, input: BatchAssociateClientDeviceWithCoreDeviceRequest, output: BatchAssociateClientDeviceWithCoreDeviceResponse, kind: :request},
      {name: :batch_disassociate_client_device_from_core_device, input: BatchDisassociateClientDeviceFromCoreDeviceRequest, output: BatchDisassociateClientDeviceFromCoreDeviceResponse, kind: :request},
      {name: :cancel_deployment, input: CancelDeploymentRequest, output: CancelDeploymentResponse, kind: :request},
      {name: :create_component_version, input: CreateComponentVersionRequest, output: CreateComponentVersionResponse, kind: :request},
      {name: :create_deployment, input: CreateDeploymentRequest, output: CreateDeploymentResponse, kind: :request},
      {name: :delete_component, input: DeleteComponentRequest, output: Nil, kind: :request},
      {name: :delete_core_device, input: DeleteCoreDeviceRequest, output: Nil, kind: :request},
      {name: :delete_deployment, input: DeleteDeploymentRequest, output: Nil, kind: :request},
      {name: :describe_component, input: DescribeComponentRequest, output: DescribeComponentResponse, kind: :request},
      {name: :disassociate_service_role_from_account, input: DisassociateServiceRoleFromAccountRequest, output: DisassociateServiceRoleFromAccountResponse, kind: :request},
      {name: :get_component, input: GetComponentRequest, output: GetComponentResponse, kind: :request},
      {name: :get_component_version_artifact, input: GetComponentVersionArtifactRequest, output: GetComponentVersionArtifactResponse, kind: :request},
      {name: :get_connectivity_info, input: GetConnectivityInfoRequest, output: GetConnectivityInfoResponse, kind: :request},
      {name: :get_core_device, input: GetCoreDeviceRequest, output: GetCoreDeviceResponse, kind: :request},
      {name: :get_deployment, input: GetDeploymentRequest, output: GetDeploymentResponse, kind: :request},
      {name: :get_service_role_for_account, input: GetServiceRoleForAccountRequest, output: GetServiceRoleForAccountResponse, kind: :request},
      {name: :list_client_devices_associated_with_core_device, input: ListClientDevicesAssociatedWithCoreDeviceRequest, output: ListClientDevicesAssociatedWithCoreDeviceResponse, kind: :request},
      {name: :list_components, input: ListComponentsRequest, output: ListComponentsResponse, kind: :request},
      {name: :list_component_versions, input: ListComponentVersionsRequest, output: ListComponentVersionsResponse, kind: :request},
      {name: :list_core_devices, input: ListCoreDevicesRequest, output: ListCoreDevicesResponse, kind: :request},
      {name: :list_deployments, input: ListDeploymentsRequest, output: ListDeploymentsResponse, kind: :request},
      {name: :list_effective_deployments, input: ListEffectiveDeploymentsRequest, output: ListEffectiveDeploymentsResponse, kind: :request},
      {name: :list_installed_components, input: ListInstalledComponentsRequest, output: ListInstalledComponentsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :resolve_component_candidates, input: ResolveComponentCandidatesRequest, output: ResolveComponentCandidatesResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_connectivity_info, input: UpdateConnectivityInfoRequest, output: UpdateConnectivityInfoResponse, kind: :request},
    }
  end
end
