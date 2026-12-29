require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::GreengrassV2
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have permission to perform the action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Contains a request to associate a client device with a core device. The
  # [BatchAssociateClientDeviceWithCoreDevice](https://docs.aws.amazon.com/greengrass/v2/APIReference/API_BatchAssociateClientDeviceWithCoreDevice.html)
  # operation consumes a list of these requests.
  class AssociateClientDeviceWithCoreDeviceEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the IoT thing that represents the client device to
    # associate.
    member thing_name : ::String, "thingName", required: true

    define_shape_methods
  end

  # Contains an error that occurs from a request to associate a client
  # device with a core device. The
  # [BatchAssociateClientDeviceWithCoreDevice](https://docs.aws.amazon.com/greengrass/v2/APIReference/API_BatchAssociateClientDeviceWithCoreDevice.html)
  # operation returns a list of these errors.
  class AssociateClientDeviceWithCoreDeviceErrorEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the IoT thing whose associate request failed.
    member thing_name : ::String, "thingName"

    # The error code for the request.
    member code : ::String, "code"

    # A message that provides additional information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  class AssociateServiceRoleToAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the service role to associate with
    # IoT Greengrass for your Amazon Web Services account in this Amazon Web
    # Services Region.
    member role_arn : ::String, "RoleArn", required: true

    define_shape_methods
  end

  class AssociateServiceRoleToAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when the service role was associated with IoT Greengrass for
    # your Amazon Web Services account in this Amazon Web Services Region.
    member associated_at : ::String, "AssociatedAt"

    define_shape_methods
  end

  # Contains information about a client device that is associated to a core
  # device for cloud discovery.
  class AssociatedClientDevice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the IoT thing that represents the associated client
    # device.
    member thing_name : ::String, "thingName"

    # The time that the client device was associated, expressed in ISO 8601
    # format.
    member association_timestamp : ::Time, "associationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class BatchAssociateClientDeviceWithCoreDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of client devices to associate.
    member entries : ::Array(AWS::GreengrassV2::AssociateClientDeviceWithCoreDeviceEntry), "entries"

    # **Required.**
    # The name of the core device. This is also the name of the IoT thing.
    member core_device_thing_name : ::String, "coreDeviceThingName", ignore_serialize: true, required: true, http: {location: :label, wire: "coreDeviceThingName"}

    define_shape_methods
  end

  class BatchAssociateClientDeviceWithCoreDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of any errors for the entries in the request. Each error
    # entry contains the name of the IoT thing that failed to associate.
    member error_entries : ::Array(AWS::GreengrassV2::AssociateClientDeviceWithCoreDeviceErrorEntry), "errorEntries"

    define_shape_methods
  end

  class BatchDisassociateClientDeviceFromCoreDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of client devices to disassociate.
    member entries : ::Array(AWS::GreengrassV2::DisassociateClientDeviceFromCoreDeviceEntry), "entries"

    # **Required.**
    # The name of the core device. This is also the name of the IoT thing.
    member core_device_thing_name : ::String, "coreDeviceThingName", ignore_serialize: true, required: true, http: {location: :label, wire: "coreDeviceThingName"}

    define_shape_methods
  end

  class BatchDisassociateClientDeviceFromCoreDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of any errors for the entries in the request. Each error
    # entry contains the name of the IoT thing that failed to disassociate.
    member error_entries : ::Array(AWS::GreengrassV2::DisassociateClientDeviceFromCoreDeviceErrorEntry), "errorEntries"

    define_shape_methods
  end

  class CancelDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the deployment.
    member deployment_id : ::String, "deploymentId", ignore_serialize: true, required: true, http: {location: :label, wire: "deploymentId"}

    define_shape_methods
  end

  class CancelDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that communicates if the cancel was successful.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::CloudComponentState, CloudComponentState,
    {Requested, "REQUESTED", ""},
    {Initiated, "INITIATED", ""},
    {Deployable, "DEPLOYABLE", ""},
    {Failed, "FAILED", ""},
    {Deprecated, "DEPRECATED", ""},
  )

  # Contains the status of a component version in the IoT Greengrass
  # service.
  class CloudComponentStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the component version.
    member component_state : (AWS::GreengrassV2::CloudComponentState | ::String), "componentState", converter: AWS::GreengrassV2::Converters::CloudComponentState

    # A message that communicates details, such as errors, about the status
    # of the component version.
    member message : ::String, "message"

    # A dictionary of errors that communicate why the component version is
    # in an error state. For example, if IoT Greengrass can't access an
    # artifact for the component version, then `errors` contains the
    # artifact's URI as a key, and the error message as the value for that
    # key.
    member errors : ::Hash(::String, ::String), "errors"

    # The vendor guidance state for the component version. This state
    # indicates whether the component version has any issues that you should
    # consider before you deploy it. The vendor guidance state can be:
    #
    # - `ACTIVE` – This component version is available and recommended for
    #   use.
    # - `DISCONTINUED` – This component version has been discontinued by
    #   its publisher. You can deploy this component version, but we
    #   recommend that you use a different version of this component.
    # - `DELETED` – This component version has been deleted by its
    #   publisher, so you can't deploy it. If you have any existing
    #   deployments that specify this component version, those deployments
    #   will fail.
    member vendor_guidance : (AWS::GreengrassV2::VendorGuidance | ::String), "vendorGuidance", converter: AWS::GreengrassV2::Converters::VendorGuidance

    # A message that communicates details about the vendor guidance state of
    # the component version. This message communicates why a component
    # version is discontinued or deleted.
    member vendor_guidance_message : ::String, "vendorGuidanceMessage"

    define_shape_methods
  end

  # Contains information about a component.
  class Component
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the component version.
    member arn : ::String, "arn"

    # The name of the component.
    member component_name : ::String, "componentName"

    # The latest version of the component and its details.
    member latest_version : AWS::GreengrassV2::ComponentLatestVersion, "latestVersion"

    define_shape_methods
  end

  # Contains information about a component that is a candidate to deploy to
  # a Greengrass core device.
  class ComponentCandidate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the component.
    member component_name : ::String, "componentName"

    # The version of the component.
    member component_version : ::String, "componentVersion"

    # The version requirements for the component's dependencies. Greengrass
    # core devices get the version requirements from component recipes.
    #
    # IoT Greengrass V2 uses semantic version constraints. For more
    # information, see [Semantic Versioning](https://semver.org/).
    member version_requirements : ::Hash(::String, ::String), "versionRequirements"

    define_shape_methods
  end

  # Contains information about a deployment's update to a component's
  # configuration on Greengrass core devices. For more information, see
  # [Update component
  # configurations](https://docs.aws.amazon.com/greengrass/v2/developerguide/update-component-configurations.html)
  # in the *IoT Greengrass V2 Developer Guide*.
  class ComponentConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A serialized JSON string that contains the configuration object to
    # merge to target devices. The core device merges this configuration
    # with the component's existing configuration. If this is the first time
    # a component deploys on a device, the core device merges this
    # configuration with the component's default configuration. This means
    # that the core device keeps it's existing configuration for keys and
    # values that you don't specify in this object. For more information,
    # see [Merge configuration
    # updates](https://docs.aws.amazon.com/greengrass/v2/developerguide/update-component-configurations.html#merge-configuration-update)
    # in the *IoT Greengrass V2 Developer Guide*.
    member merge : ::String, "merge"

    # The list of configuration nodes to reset to default values on target
    # devices. Use JSON pointers to specify each node to reset. JSON
    # pointers start with a forward slash (`/`) and use forward slashes to
    # separate the key for each level in the object. For more information,
    # see the [JSON pointer
    # specification](https://tools.ietf.org/html/rfc6901) and [Reset
    # configuration
    # updates](https://docs.aws.amazon.com/greengrass/v2/developerguide/update-component-configurations.html#reset-configuration-update)
    # in the *IoT Greengrass V2 Developer Guide*.
    member reset : ::Array(::String), "reset"

    define_shape_methods
  end

  # Contains information about a component dependency for a Lambda function
  # component.
  class ComponentDependencyRequirement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The component version requirement for the component dependency.
    #
    # IoT Greengrass V2 uses semantic version constraints. For more
    # information, see [Semantic Versioning](https://semver.org/).
    member version_requirement : ::String, "versionRequirement"

    # The type of this dependency. Choose from the following options:
    #
    # - `SOFT` – The component doesn't restart if the dependency changes
    #   state.
    # - `HARD` – The component restarts if the dependency changes state.
    #
    # Default: `HARD`
    member dependency_type : (AWS::GreengrassV2::ComponentDependencyType | ::String), "dependencyType", converter: AWS::GreengrassV2::Converters::ComponentDependencyType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::ComponentDependencyType, ComponentDependencyType,
    {Hard, "HARD", ""},
    {Soft, "SOFT", ""},
  )

  # Contains information about a component to deploy.
  class ComponentDeploymentSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The version of the component.
    member component_version : ::String, "componentVersion", required: true

    # The configuration updates to deploy for the component. You can define
    # *reset* updates and *merge* updates. A reset updates the keys that you
    # specify to the default configuration for the component. A merge
    # updates the core device's component configuration with the keys and
    # values that you specify. The IoT Greengrass Core software applies
    # reset updates before it applies merge updates. For more information,
    # see [Update component
    # configurations](https://docs.aws.amazon.com/greengrass/v2/developerguide/update-component-configurations.html)
    # in the *IoT Greengrass V2 Developer Guide*.
    member configuration_update : AWS::GreengrassV2::ComponentConfigurationUpdate, "configurationUpdate"

    # The system user and group that the IoT Greengrass Core software uses
    # to run component processes on the core device. If you omit this
    # parameter, the IoT Greengrass Core software uses the system user and
    # group that you configure for the core device. For more information,
    # see [Configure the user and group that run
    # components](https://docs.aws.amazon.com/greengrass/v2/developerguide/configure-greengrass-core-v2.html#configure-component-user)
    # in the *IoT Greengrass V2 Developer Guide*.
    member run_with : AWS::GreengrassV2::ComponentRunWith, "runWith"

    define_shape_methods
  end

  # Contains information about the latest version of a component.
  class ComponentLatestVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the component version.
    member arn : ::String, "arn"

    # The version of the component.
    member component_version : ::String, "componentVersion"

    # The time at which the component was created, expressed in ISO 8601
    # format.
    member creation_timestamp : ::Time, "creationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The description of the component version.
    member description : ::String, "description"

    # The publisher of the component version.
    member publisher : ::String, "publisher"

    # The platforms that the component version supports.
    member platforms : ::Array(AWS::GreengrassV2::ComponentPlatform), "platforms"

    define_shape_methods
  end

  # Contains information about a platform that a component supports.
  class ComponentPlatform
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The friendly name of the platform. This name helps you identify the
    # platform.
    #
    # If you omit this parameter, IoT Greengrass creates a friendly name
    # from the `os` and `architecture` of the platform.
    member name : ::String, "name"

    # A dictionary of attributes for the platform. The IoT Greengrass Core
    # software defines the `os` and `architecture` by default. You can
    # specify additional platform attributes for a core device when you
    # deploy the Greengrass nucleus component. For more information, see the
    # [Greengrass nucleus
    # component](https://docs.aws.amazon.com/greengrass/v2/developerguide/greengrass-nucleus-component.html)
    # in the *IoT Greengrass V2 Developer Guide*.
    member attributes : ::Hash(::String, ::String), "attributes"

    define_shape_methods
  end

  # Contains information system user and group that the IoT Greengrass Core
  # software uses to run component processes on the core device. For more
  # information, see [Configure the user and group that run
  # components](https://docs.aws.amazon.com/greengrass/v2/developerguide/configure-greengrass-core-v2.html#configure-component-user)
  # in the *IoT Greengrass V2 Developer Guide*.
  class ComponentRunWith
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The POSIX system user and, optionally, group to use to run this
    # component on Linux core devices. The user, and group if specified,
    # must exist on each Linux core device. Specify the user and group
    # separated by a colon (`:`) in the following format: `user:group`. The
    # group is optional. If you don't specify a group, the IoT Greengrass
    # Core software uses the primary user for the group.
    #
    # If you omit this parameter, the IoT Greengrass Core software uses the
    # default system user and group that you configure on the Greengrass
    # nucleus component. For more information, see [Configure the user and
    # group that run
    # components](https://docs.aws.amazon.com/greengrass/v2/developerguide/configure-greengrass-core-v2.html#configure-component-user).
    member posix_user : ::String, "posixUser"

    # The system resource limits to apply to this component's process on the
    # core device. IoT Greengrass currently supports this feature on only
    # Linux core devices.
    #
    # If you omit this parameter, the IoT Greengrass Core software uses the
    # default system resource limits that you configure on the Greengrass
    # nucleus component. For more information, see [Configure system
    # resource limits for
    # components](https://docs.aws.amazon.com/greengrass/v2/developerguide/configure-greengrass-core-v2.html#configure-component-system-resource-limits).
    member system_resource_limits : AWS::GreengrassV2::SystemResourceLimits, "systemResourceLimits"

    # The Windows user to use to run this component on Windows core devices.
    # The user must exist on each Windows core device, and its name and
    # password must be in the LocalSystem account's Credentials Manager
    # instance.
    #
    # If you omit this parameter, the IoT Greengrass Core software uses the
    # default Windows user that you configure on the Greengrass nucleus
    # component. For more information, see [Configure the user and group
    # that run
    # components](https://docs.aws.amazon.com/greengrass/v2/developerguide/configure-greengrass-core-v2.html#configure-component-user).
    member windows_user : ::String, "windowsUser"

    define_shape_methods
  end

  # Contains information about a component version in a list.
  class ComponentVersionListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the component.
    member component_name : ::String, "componentName"

    # The version of the component.
    member component_version : ::String, "componentVersion"

    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the component version.
    member arn : ::String, "arn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::ComponentVisibilityScope, ComponentVisibilityScope,
    {Private, "PRIVATE", ""},
    {Public, "PUBLIC", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource that conflicts with the request.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource that conflicts with the request.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # Your request has conflicting operations. This can occur if you're trying
  # to perform more than one operation on the same resource at the same
  # time.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Contains information about an endpoint and port where client devices can
  # connect to an MQTT broker on a Greengrass core device.
  class ConnectivityInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An ID for the connectivity information.
    member id : ::String, "Id"

    # The IP address or DNS address where client devices can connect to an
    # MQTT broker on the Greengrass core device.
    member host_address : ::String, "HostAddress"

    # The port where the MQTT broker operates on the core device. This port
    # is typically 8883, which is the default port for the MQTT broker
    # component that runs on core devices.
    member port_number : ::Int32, "PortNumber", default: 0

    # Additional metadata to provide to client devices that connect to this
    # core device.
    member metadata : ::String, "Metadata"

    define_shape_methods
  end

  # Contains information about a Greengrass core device, which is an IoT
  # thing that runs the IoT Greengrass Core software.
  class CoreDevice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the core device. This is also the name of the IoT thing.
    member core_device_thing_name : ::String, "coreDeviceThingName"

    # The status of the core device. Core devices can have the following
    # statuses:
    #
    # - `HEALTHY` – The IoT Greengrass Core software and all components
    #   run on the core device without issue.
    # - `UNHEALTHY` – The IoT Greengrass Core software or a component is
    #   in a failed state on the core device.
    member status : (AWS::GreengrassV2::CoreDeviceStatus | ::String), "status", converter: AWS::GreengrassV2::Converters::CoreDeviceStatus

    # The time at which the core device's status last updated, expressed in
    # ISO 8601 format.
    member last_status_update_timestamp : ::Time, "lastStatusUpdateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The operating system platform that the core device runs.
    member platform : ::String, "platform"

    # The computer architecture of the core device.
    member architecture : ::String, "architecture"

    # The runtime for the core device. The runtime can be:
    #
    # - `aws_nucleus_classic`
    # - `aws_nucleus_lite`
    member runtime : ::String, "runtime"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::CoreDeviceStatus, CoreDeviceStatus,
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
  )

  class CreateComponentVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The recipe to use to create the component. The recipe defines the
    # component's metadata, parameters, dependencies, lifecycle, artifacts,
    # and platform compatibility.
    #
    # You must specify either `inlineRecipe` or `lambdaFunction`.
    member inline_recipe : ::Bytes, "inlineRecipe", converter: AWS::JSON::Base64Converter

    # The parameters to create a component from a Lambda function.
    #
    # You must specify either `inlineRecipe` or `lambdaFunction`.
    member lambda_function : AWS::GreengrassV2::LambdaFunctionRecipeSource, "lambdaFunction"

    # A list of key-value pairs that contain metadata for the resource. For
    # more information, see [Tag your
    # resources](https://docs.aws.amazon.com/greengrass/v2/developerguide/tag-resources.html)
    # in the *IoT Greengrass V2 Developer Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique, case-sensitive identifier that you can provide to ensure
    # that the request is idempotent. Idempotency means that the request is
    # successfully processed only once, even if you send the request
    # multiple times. When a request succeeds, and you specify the same
    # client token for subsequent successful requests, the IoT Greengrass V2
    # service returns the successful response that it caches from the
    # previous request. IoT Greengrass V2 caches successful responses for
    # idempotent requests for up to 8 hours.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateComponentVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the component.
    member component_name : ::String, "componentName", required: true

    # **Required.**
    # The version of the component.
    member component_version : ::String, "componentVersion", required: true

    # **Required.**
    # The time at which the component was created, expressed in ISO 8601
    # format.
    member creation_timestamp : ::Time, "creationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the component version in IoT Greengrass V2. This status
    # is different from the status of the component on a core device.
    member status : AWS::GreengrassV2::CloudComponentStatus, "status", required: true

    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the component version.
    member arn : ::String, "arn"

    define_shape_methods
  end

  class CreateDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the target IoT thing or thing group. When creating a subdeployment,
    # the targetARN can only be a thing group.
    member target_arn : ::String, "targetArn", required: true

    # The name of the deployment.
    member deployment_name : ::String, "deploymentName"

    # The components to deploy. This is a dictionary, where each key is the
    # name of a component, and each key's value is the version and
    # configuration to deploy for that component.
    member components : ::Hash(::String, AWS::GreengrassV2::ComponentDeploymentSpecification), "components"

    # The job configuration for the deployment configuration. The job
    # configuration specifies the rollout, timeout, and stop configurations
    # for the deployment configuration.
    member iot_job_configuration : AWS::GreengrassV2::DeploymentIoTJobConfiguration, "iotJobConfiguration"

    # The deployment policies for the deployment. These policies define how
    # the deployment updates components and handles failure.
    member deployment_policies : AWS::GreengrassV2::DeploymentPolicies, "deploymentPolicies"

    # The parent deployment's target
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # within a subdeployment.
    member parent_target_arn : ::String, "parentTargetArn"

    # A list of key-value pairs that contain metadata for the resource. For
    # more information, see [Tag your
    # resources](https://docs.aws.amazon.com/greengrass/v2/developerguide/tag-resources.html)
    # in the *IoT Greengrass V2 Developer Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique, case-sensitive identifier that you can provide to ensure
    # that the request is idempotent. Idempotency means that the request is
    # successfully processed only once, even if you send the request
    # multiple times. When a request succeeds, and you specify the same
    # client token for subsequent successful requests, the IoT Greengrass V2
    # service returns the successful response that it caches from the
    # previous request. IoT Greengrass V2 caches successful responses for
    # idempotent requests for up to 8 hours.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the deployment.
    member deployment_id : ::String, "deploymentId"

    # The ID of the IoT job that applies the deployment to target devices.
    member iot_job_id : ::String, "iotJobId"

    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the IoT job that applies the deployment to target devices.
    member iot_job_arn : ::String, "iotJobArn"

    define_shape_methods
  end

  class DeleteComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the component version.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    define_shape_methods
  end

  class DeleteCoreDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the core device. This is also the name of the IoT thing.
    member core_device_thing_name : ::String, "coreDeviceThingName", ignore_serialize: true, required: true, http: {location: :label, wire: "coreDeviceThingName"}

    define_shape_methods
  end

  class DeleteDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the deployment.
    member deployment_id : ::String, "deploymentId", ignore_serialize: true, required: true, http: {location: :label, wire: "deploymentId"}

    define_shape_methods
  end

  # Contains information about a deployment.
  class Deployment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the target IoT thing or thing group. When creating a subdeployment,
    # the targetARN can only be a thing group.
    member target_arn : ::String, "targetArn"

    # The revision number of the deployment.
    member revision_id : ::String, "revisionId"

    # The ID of the deployment.
    member deployment_id : ::String, "deploymentId"

    # The name of the deployment.
    member deployment_name : ::String, "deploymentName"

    # The time at which the deployment was created, expressed in ISO 8601
    # format.
    member creation_timestamp : ::Time, "creationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The status of the deployment.
    member deployment_status : (AWS::GreengrassV2::DeploymentStatus | ::String), "deploymentStatus", converter: AWS::GreengrassV2::Converters::DeploymentStatus

    # Whether or not the deployment is the latest revision for its target.
    member is_latest_for_target : ::Bool, "isLatestForTarget", default: false

    # The parent deployment's target
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # within a subdeployment.
    member parent_target_arn : ::String, "parentTargetArn"

    define_shape_methods
  end

  # Contains information about a deployment's policy that defines when
  # components are safe to update.
  #
  # Each component on a device can report whether or not it's ready to
  # update. After a component and its dependencies are ready, they can apply
  # the update in the deployment. You can configure whether or not the
  # deployment notifies components of an update and waits for a response.
  # You specify the amount of time each component has to respond to the
  # update notification.
  class DeploymentComponentUpdatePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The amount of time in seconds that each component on a device has to
    # report that it's safe to update. If the component waits for longer
    # than this timeout, then the deployment proceeds on the device.
    #
    # Default: `60`
    member timeout_in_seconds : ::Int32, "timeoutInSeconds"

    # Whether or not to notify components and wait for components to become
    # safe to update. Choose from the following options:
    #
    # - `NOTIFY_COMPONENTS` – The deployment notifies each component
    #   before it stops and updates that component. Components can use the
    #   [SubscribeToComponentUpdates](https://docs.aws.amazon.com/greengrass/v2/developerguide/interprocess-communication.html#ipc-operation-subscribetocomponentupdates)
    #   IPC operation to receive these notifications. Then, components can
    #   respond with the
    #   [DeferComponentUpdate](https://docs.aws.amazon.com/greengrass/v2/developerguide/interprocess-communication.html#ipc-operation-defercomponentupdate)
    #   IPC operation. For more information, see [Create
    #   deployments](https://docs.aws.amazon.com/greengrass/v2/developerguide/create-deployments.html)
    #   in the *IoT Greengrass V2 Developer Guide*.
    # - `SKIP_NOTIFY_COMPONENTS` – The deployment doesn't notify
    #   components or wait for them to be safe to update.
    #
    # Default: `NOTIFY_COMPONENTS`
    member action : (AWS::GreengrassV2::DeploymentComponentUpdatePolicyAction | ::String), "action", converter: AWS::GreengrassV2::Converters::DeploymentComponentUpdatePolicyAction

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::DeploymentComponentUpdatePolicyAction, DeploymentComponentUpdatePolicyAction,
    {NotifyComponents, "NOTIFY_COMPONENTS", ""},
    {SkipNotifyComponents, "SKIP_NOTIFY_COMPONENTS", ""},
  )

  # Contains information about how long a component on a core device can
  # validate its configuration updates before it times out. Components can
  # use the
  # [SubscribeToValidateConfigurationUpdates](https://docs.aws.amazon.com/greengrass/v2/developerguide/interprocess-communication.html#ipc-operation-subscribetovalidateconfigurationupdates)
  # IPC operation to receive notifications when a deployment specifies a
  # configuration update. Then, components can respond with the
  # [SendConfigurationValidityReport](https://docs.aws.amazon.com/greengrass/v2/developerguide/interprocess-communication.html#ipc-operation-sendconfigurationvalidityreport)
  # IPC operation. For more information, see [Create
  # deployments](https://docs.aws.amazon.com/greengrass/v2/developerguide/create-deployments.html)
  # in the *IoT Greengrass V2 Developer Guide*.
  class DeploymentConfigurationValidationPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The amount of time in seconds that a component can validate its
    # configuration updates. If the validation time exceeds this timeout,
    # then the deployment proceeds for the device.
    #
    # Default: `30`
    member timeout_in_seconds : ::Int32, "timeoutInSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::DeploymentFailureHandlingPolicy, DeploymentFailureHandlingPolicy,
    {Rollback, "ROLLBACK", ""},
    {DoNothing, "DO_NOTHING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::DeploymentHistoryFilter, DeploymentHistoryFilter,
    {All, "ALL", ""},
    {LatestOnly, "LATEST_ONLY", ""},
  )

  # Contains information about an IoT job configuration.
  class DeploymentIoTJobConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The rollout configuration for the job. This configuration defines the
    # rate at which the job rolls out to the fleet of target devices.
    member job_executions_rollout_config : AWS::GreengrassV2::IoTJobExecutionsRolloutConfig, "jobExecutionsRolloutConfig"

    # The stop configuration for the job. This configuration defines when
    # and how to stop a job rollout.
    member abort_config : AWS::GreengrassV2::IoTJobAbortConfig, "abortConfig"

    # The timeout configuration for the job. This configuration defines the
    # amount of time each device has to complete the job.
    member timeout_config : AWS::GreengrassV2::IoTJobTimeoutConfig, "timeoutConfig"

    define_shape_methods
  end

  # Contains information about policies that define how a deployment updates
  # components and handles failure.
  class DeploymentPolicies
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The failure handling policy for the configuration deployment. This
    # policy defines what to do if the deployment fails.
    #
    # Default: `ROLLBACK`
    member failure_handling_policy : (AWS::GreengrassV2::DeploymentFailureHandlingPolicy | ::String), "failureHandlingPolicy", converter: AWS::GreengrassV2::Converters::DeploymentFailureHandlingPolicy

    # The component update policy for the configuration deployment. This
    # policy defines when it's safe to deploy the configuration to devices.
    member component_update_policy : AWS::GreengrassV2::DeploymentComponentUpdatePolicy, "componentUpdatePolicy"

    # The configuration validation policy for the configuration deployment.
    # This policy defines how long each component has to validate its
    # configure updates.
    member configuration_validation_policy : AWS::GreengrassV2::DeploymentConfigurationValidationPolicy, "configurationValidationPolicy"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::DeploymentStatus, DeploymentStatus,
    {Active, "ACTIVE", ""},
    {Completed, "COMPLETED", ""},
    {Canceled, "CANCELED", ""},
    {Failed, "FAILED", ""},
    {Inactive, "INACTIVE", ""},
  )

  class DescribeComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the component version.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    define_shape_methods
  end

  class DescribeComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the component version.
    member arn : ::String, "arn"

    # The name of the component.
    member component_name : ::String, "componentName"

    # The version of the component.
    member component_version : ::String, "componentVersion"

    # The time at which the component was created, expressed in ISO 8601
    # format.
    member creation_timestamp : ::Time, "creationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The publisher of the component version.
    member publisher : ::String, "publisher"

    # The description of the component version.
    member description : ::String, "description"

    # The status of the component version in IoT Greengrass V2. This status
    # is different from the status of the component on a core device.
    member status : AWS::GreengrassV2::CloudComponentStatus, "status"

    # The platforms that the component version supports.
    member platforms : ::Array(AWS::GreengrassV2::ComponentPlatform), "platforms"

    # A list of key-value pairs that contain metadata for the resource. For
    # more information, see [Tag your
    # resources](https://docs.aws.amazon.com/greengrass/v2/developerguide/tag-resources.html)
    # in the *IoT Greengrass V2 Developer Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Contains a request to disassociate a client device from a core device.
  # The
  # [BatchDisassociateClientDeviceWithCoreDevice](https://docs.aws.amazon.com/greengrass/v2/APIReference/API_BatchDisassociateClientDeviceWithCoreDevice.html)
  # operation consumes a list of these requests.
  class DisassociateClientDeviceFromCoreDeviceEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the IoT thing that represents the client device to
    # disassociate.
    member thing_name : ::String, "thingName", required: true

    define_shape_methods
  end

  # Contains an error that occurs from a request to disassociate a client
  # device from a core device. The
  # [BatchDisassociateClientDeviceWithCoreDevice](https://docs.aws.amazon.com/greengrass/v2/APIReference/API_BatchDisassociateClientDeviceWithCoreDevice.html)
  # operation returns a list of these errors.
  class DisassociateClientDeviceFromCoreDeviceErrorEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the IoT thing whose disassociate request failed.
    member thing_name : ::String, "thingName"

    # The error code for the request.
    member code : ::String, "code"

    # A message that provides additional information about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  class DisassociateServiceRoleFromAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DisassociateServiceRoleFromAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when the service role was disassociated from IoT Greengrass
    # for your Amazon Web Services account in this Amazon Web Services
    # Region.
    member disassociated_at : ::String, "DisassociatedAt"

    define_shape_methods
  end

  # Contains information about a deployment job that IoT Greengrass sends to
  # a Greengrass core device.
  class EffectiveDeployment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the deployment.
    member deployment_id : ::String, "deploymentId", required: true

    # **Required.**
    # The name of the deployment.
    member deployment_name : ::String, "deploymentName", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the target IoT thing or thing group.
    member target_arn : ::String, "targetArn", required: true

    # **Required.**
    # The status of the deployment job on the Greengrass core device.
    #
    # - `IN_PROGRESS` – The deployment job is running.
    # - `QUEUED` – The deployment job is in the job queue and waiting to
    #   run.
    # - `FAILED` – The deployment failed. For more information, see the
    #   `statusDetails` field.
    # - `COMPLETED` – The deployment to an IoT thing was completed
    #   successfully.
    # - `TIMED_OUT` – The deployment didn't complete in the allotted time.
    # - `CANCELED` – The deployment was canceled by the user.
    # - `REJECTED` – The deployment was rejected. For more information,
    #   see the `statusDetails` field.
    # - `SUCCEEDED` – The deployment to an IoT thing group was completed
    #   successfully.
    member core_device_execution_status : (AWS::GreengrassV2::EffectiveDeploymentExecutionStatus | ::String), "coreDeviceExecutionStatus", converter: AWS::GreengrassV2::Converters::EffectiveDeploymentExecutionStatus, required: true

    # **Required.**
    # The time at which the deployment was created, expressed in ISO 8601
    # format.
    member creation_timestamp : ::Time, "creationTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time at which the deployment job was last modified, expressed in
    # ISO 8601 format.
    member modified_timestamp : ::Time, "modifiedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The ID of the IoT job that applies the deployment to target devices.
    member iot_job_id : ::String, "iotJobId"

    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the IoT job that applies the deployment to target devices.
    member iot_job_arn : ::String, "iotJobArn"

    # The description of the deployment job.
    member description : ::String, "description"

    # The reason code for the update, if the job was updated.
    member reason : ::String, "reason"

    # The status details that explain why a deployment has an error. This
    # response will be null if the deployment is in a success state.
    member status_details : AWS::GreengrassV2::EffectiveDeploymentStatusDetails, "statusDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::EffectiveDeploymentExecutionStatus, EffectiveDeploymentExecutionStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Queued, "QUEUED", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {Canceled, "CANCELED", ""},
    {Rejected, "REJECTED", ""},
    {Succeeded, "SUCCEEDED", ""},
  )

  # Contains all error-related information for the deployment record. The
  # status details will be null if the deployment is in a success state.
  #
  # **Note:**
  #
  # Greengrass nucleus v2.8.0 or later is required to get an accurate
  # `errorStack` and `errorTypes` response. This field will not be returned
  # for earlier Greengrass nucleus versions.
  class EffectiveDeploymentStatusDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains an ordered list of short error codes that range from the most
    # generic error to the most specific one. The error codes describe the
    # reason for failure whenever the `coreDeviceExecutionStatus` is in a
    # failed state. The response will be an empty list if there is no error.
    member error_stack : ::Array(::String), "errorStack"

    # Contains tags which describe the error. You can use the error types to
    # classify errors to assist with remediating the failure. The response
    # will be an empty list if there is no error.
    member error_types : ::Array(::String), "errorTypes"

    define_shape_methods
  end

  class GetComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The format of the recipe.
    member recipe_output_format : (AWS::GreengrassV2::RecipeOutputFormat | ::String), "recipeOutputFormat", converter: AWS::GreengrassV2::Converters::RecipeOutputFormat, ignore_serialize: true, http: {location: :query, wire: "recipeOutputFormat"}

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the component version.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    define_shape_methods
  end

  class GetComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The format of the recipe.
    member recipe_output_format : (AWS::GreengrassV2::RecipeOutputFormat | ::String), "recipeOutputFormat", converter: AWS::GreengrassV2::Converters::RecipeOutputFormat, required: true

    # **Required.**
    # The recipe of the component version.
    member recipe : ::Bytes, "recipe", converter: AWS::JSON::Base64Converter, required: true

    # A list of key-value pairs that contain metadata for the resource. For
    # more information, see [Tag your
    # resources](https://docs.aws.amazon.com/greengrass/v2/developerguide/tag-resources.html)
    # in the *IoT Greengrass V2 Developer Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetComponentVersionArtifactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the component version. Specify the ARN of a public or a Lambda
    # component version.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # **Required.**
    # The name of the artifact.
    #
    # You can use the
    # [GetComponent](https://docs.aws.amazon.com/greengrass/v2/APIReference/API_GetComponent.html)
    # operation to download the component recipe, which includes the URI of
    # the artifact. The artifact name is the section of the URI after the
    # scheme. For example, in the artifact URI
    # `greengrass:SomeArtifact.zip`, the artifact name is
    # `SomeArtifact.zip`.
    member artifact_name : ::String, "artifactName", ignore_serialize: true, required: true, http: {location: :label, wire: "artifactName"}

    # Specifies the endpoint to use when getting Amazon S3 pre-signed URLs.
    #
    # All Amazon Web Services Regions except US East (N. Virginia) use
    # `REGIONAL` in all cases. In the US East (N. Virginia) Region the
    # default is `GLOBAL`, but you can change it to `REGIONAL` with this
    # parameter.
    member s3_endpoint_type : (AWS::GreengrassV2::S3EndpointType | ::String), "s3EndpointType", converter: AWS::GreengrassV2::Converters::S3EndpointType, ignore_serialize: true, http: {location: :query, wire: "s3EndpointType"}

    # Determines if the Amazon S3 URL returned is a FIPS pre-signed URL
    # endpoint. Specify `fips` if you want the returned Amazon S3 pre-signed
    # URL to point to an Amazon S3 FIPS endpoint. If you don't specify a
    # value, the default is `standard`.
    member iot_endpoint_type : (AWS::GreengrassV2::IotEndpointType | ::String), "iotEndpointType", converter: AWS::GreengrassV2::Converters::IotEndpointType, ignore_serialize: true, http: {location: :header, wire: "x-amz-iot-endpoint-type"}

    define_shape_methods
  end

  class GetComponentVersionArtifactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL of the artifact.
    member pre_signed_url : ::String, "preSignedUrl", required: true

    define_shape_methods
  end

  class GetConnectivityInfoRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the core device. This is also the name of the IoT thing.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    define_shape_methods
  end

  class GetConnectivityInfoResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The connectivity information for the core device.
    member connectivity_info : ::Array(AWS::GreengrassV2::ConnectivityInfo), "ConnectivityInfo"

    # A message about the connectivity information request.
    member message : ::String, "Message"

    define_shape_methods
  end

  class GetCoreDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the core device. This is also the name of the IoT thing.
    member core_device_thing_name : ::String, "coreDeviceThingName", ignore_serialize: true, required: true, http: {location: :label, wire: "coreDeviceThingName"}

    define_shape_methods
  end

  class GetCoreDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the core device. This is also the name of the IoT thing.
    member core_device_thing_name : ::String, "coreDeviceThingName"

    # The version of the IoT Greengrass Core software that the core device
    # runs. This version is equivalent to the version of the Greengrass
    # nucleus component that runs on the core device. For more information,
    # see the [Greengrass nucleus
    # component](https://docs.aws.amazon.com/greengrass/v2/developerguide/greengrass-nucleus-component.html)
    # in the *IoT Greengrass V2 Developer Guide*.
    member core_version : ::String, "coreVersion"

    # The operating system platform that the core device runs.
    member platform : ::String, "platform"

    # The computer architecture of the core device.
    member architecture : ::String, "architecture"

    # The runtime for the core device. The runtime can be:
    #
    # - `aws_nucleus_classic`
    # - `aws_nucleus_lite`
    member runtime : ::String, "runtime"

    # The status of the core device. The core device status can be:
    #
    # - `HEALTHY` – The IoT Greengrass Core software and all components
    #   run on the core device without issue.
    # - `UNHEALTHY` – The IoT Greengrass Core software or a component is
    #   in a failed state on the core device.
    member status : (AWS::GreengrassV2::CoreDeviceStatus | ::String), "status", converter: AWS::GreengrassV2::Converters::CoreDeviceStatus

    # The time at which the core device's status last updated, expressed in
    # ISO 8601 format.
    member last_status_update_timestamp : ::Time, "lastStatusUpdateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # A list of key-value pairs that contain metadata for the resource. For
    # more information, see [Tag your
    # resources](https://docs.aws.amazon.com/greengrass/v2/developerguide/tag-resources.html)
    # in the *IoT Greengrass V2 Developer Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the deployment.
    member deployment_id : ::String, "deploymentId", ignore_serialize: true, required: true, http: {location: :label, wire: "deploymentId"}

    define_shape_methods
  end

  class GetDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the target IoT thing or thing group.
    member target_arn : ::String, "targetArn"

    # The revision number of the deployment.
    member revision_id : ::String, "revisionId"

    # The ID of the deployment.
    member deployment_id : ::String, "deploymentId"

    # The name of the deployment.
    member deployment_name : ::String, "deploymentName"

    # The status of the deployment.
    member deployment_status : (AWS::GreengrassV2::DeploymentStatus | ::String), "deploymentStatus", converter: AWS::GreengrassV2::Converters::DeploymentStatus

    # The ID of the IoT job that applies the deployment to target devices.
    member iot_job_id : ::String, "iotJobId"

    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the IoT job that applies the deployment to target devices.
    member iot_job_arn : ::String, "iotJobArn"

    # The components to deploy. This is a dictionary, where each key is the
    # name of a component, and each key's value is the version and
    # configuration to deploy for that component.
    member components : ::Hash(::String, AWS::GreengrassV2::ComponentDeploymentSpecification), "components"

    # The deployment policies for the deployment. These policies define how
    # the deployment updates components and handles failure.
    member deployment_policies : AWS::GreengrassV2::DeploymentPolicies, "deploymentPolicies"

    # The job configuration for the deployment configuration. The job
    # configuration specifies the rollout, timeout, and stop configurations
    # for the deployment configuration.
    member iot_job_configuration : AWS::GreengrassV2::DeploymentIoTJobConfiguration, "iotJobConfiguration"

    # The time at which the deployment was created, expressed in ISO 8601
    # format.
    member creation_timestamp : ::Time, "creationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Whether or not the deployment is the latest revision for its target.
    member is_latest_for_target : ::Bool, "isLatestForTarget", default: false

    # The parent deployment's target
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # within a subdeployment.
    member parent_target_arn : ::String, "parentTargetArn"

    # A list of key-value pairs that contain metadata for the resource. For
    # more information, see [Tag your
    # resources](https://docs.aws.amazon.com/greengrass/v2/developerguide/tag-resources.html)
    # in the *IoT Greengrass V2 Developer Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetServiceRoleForAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetServiceRoleForAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when the service role was associated with IoT Greengrass for
    # your Amazon Web Services account in this Amazon Web Services Region.
    member associated_at : ::String, "AssociatedAt"

    # The ARN of the service role that is associated with IoT Greengrass for
    # your Amazon Web Services account in this Amazon Web Services Region.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  # Contains information about a component on a Greengrass core device.
  class InstalledComponent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the component.
    member component_name : ::String, "componentName"

    # The version of the component.
    member component_version : ::String, "componentVersion"

    # The lifecycle state of the component.
    member lifecycle_state : (AWS::GreengrassV2::InstalledComponentLifecycleState | ::String), "lifecycleState", converter: AWS::GreengrassV2::Converters::InstalledComponentLifecycleState

    # A detailed response about the lifecycle state of the component that
    # explains the reason why a component has an error or is broken.
    member lifecycle_state_details : ::String, "lifecycleStateDetails"

    # Whether or not the component is a root component.
    member is_root : ::Bool, "isRoot", default: false

    # The status of how current the data is.
    #
    # This response is based off of component state changes. The status
    # reflects component disruptions and deployments. If a component only
    # sees a configuration update during a deployment, it might not undergo
    # a state change and this status would not be updated.
    member last_status_change_timestamp : ::Time, "lastStatusChangeTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The last time the Greengrass core device sent a message containing a
    # component's state to the Amazon Web Services Cloud.
    #
    # A component does not need to see a state change for this field to
    # update.
    member last_reported_timestamp : ::Time, "lastReportedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The most recent deployment source that brought the component to the
    # Greengrass core device. For a thing group deployment or thing
    # deployment, the source will be the ID of the last deployment that
    # contained the component. For local deployments it will be `LOCAL`.
    #
    # **Note:**
    #
    # Any deployment will attempt to reinstall currently broken components
    # on the device, which will update the last installation source.
    member last_installation_source : ::String, "lastInstallationSource"

    # The status codes that indicate the reason for failure whenever the
    # `lifecycleState` has an error or is in a broken state.
    #
    # **Note:**
    #
    # Greengrass nucleus v2.8.0 or later is required to get an accurate
    # `lifecycleStatusCodes` response. This response can be inaccurate in
    # earlier Greengrass nucleus versions.
    member lifecycle_status_codes : ::Array(::String), "lifecycleStatusCodes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::InstalledComponentLifecycleState, InstalledComponentLifecycleState,
    {New, "NEW", ""},
    {Installed, "INSTALLED", ""},
    {Starting, "STARTING", ""},
    {Running, "RUNNING", ""},
    {Stopping, "STOPPING", ""},
    {Errored, "ERRORED", ""},
    {Broken, "BROKEN", ""},
    {Finished, "FINISHED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::InstalledComponentTopologyFilter, InstalledComponentTopologyFilter,
    {All, "ALL", ""},
    {Root, "ROOT", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The amount of time to wait before you retry the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # IoT Greengrass can't process your request right now. Try again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::IoTJobAbortAction, IoTJobAbortAction,
    {Cancel, "CANCEL", ""},
  )

  # Contains a list of criteria that define when and how to cancel a
  # configuration deployment.
  class IoTJobAbortConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of criteria that define when and how to cancel the
    # configuration deployment.
    member criteria_list : ::Array(AWS::GreengrassV2::IoTJobAbortCriteria), "criteriaList", required: true

    define_shape_methods
  end

  # Contains criteria that define when and how to cancel a job.
  #
  # The deployment stops if the following conditions are true:
  #
  # - The number of things that receive the deployment exceeds the
  #   `minNumberOfExecutedThings`.
  # - The percentage of failures with type `failureType` exceeds the
  #   `thresholdPercentage`.
  class IoTJobAbortCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of job deployment failure that can cancel a job.
    member failure_type : (AWS::GreengrassV2::IoTJobExecutionFailureType | ::String), "failureType", converter: AWS::GreengrassV2::Converters::IoTJobExecutionFailureType, required: true

    # **Required.**
    # The action to perform when the criteria are met.
    member action : (AWS::GreengrassV2::IoTJobAbortAction | ::String), "action", converter: AWS::GreengrassV2::Converters::IoTJobAbortAction, required: true

    # **Required.**
    # The minimum percentage of `failureType` failures that occur before the
    # job can cancel.
    #
    # This parameter supports up to two digits after the decimal (for
    # example, you can specify `10.9` or `10.99`, but not `10.999`).
    member threshold_percentage : ::Float64, "thresholdPercentage", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The minimum number of things that receive the configuration before the
    # job can cancel.
    member min_number_of_executed_things : ::Int32, "minNumberOfExecutedThings", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::IoTJobExecutionFailureType, IoTJobExecutionFailureType,
    {Failed, "FAILED", ""},
    {Rejected, "REJECTED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {All, "ALL", ""},
  )

  # Contains information about the rollout configuration for a job. This
  # configuration defines the rate at which the job deploys a configuration
  # to a fleet of target devices.
  class IoTJobExecutionsRolloutConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The exponential rate to increase the job rollout rate.
    member exponential_rate : AWS::GreengrassV2::IoTJobExponentialRolloutRate, "exponentialRate"

    # The maximum number of devices that receive a pending job notification,
    # per minute.
    member maximum_per_minute : ::Int32, "maximumPerMinute"

    define_shape_methods
  end

  # Contains information about an exponential rollout rate for a
  # configuration deployment job.
  class IoTJobExponentialRolloutRate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The minimum number of devices that receive a pending job notification,
    # per minute, when the job starts. This parameter defines the initial
    # rollout rate of the job.
    member base_rate_per_minute : ::Int32, "baseRatePerMinute", required: true

    # **Required.**
    # The exponential factor to increase the rollout rate for the job.
    #
    # This parameter supports up to one digit after the decimal (for
    # example, you can specify `1.5`, but not `1.55`).
    member increment_factor : ::Float64, "incrementFactor", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The criteria to increase the rollout rate for the job.
    member rate_increase_criteria : AWS::GreengrassV2::IoTJobRateIncreaseCriteria, "rateIncreaseCriteria", required: true

    define_shape_methods
  end

  # Contains information about criteria to meet before a job increases its
  # rollout rate. Specify either `numberOfNotifiedThings` or
  # `numberOfSucceededThings`.
  class IoTJobRateIncreaseCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of devices to receive the job notification before the
    # rollout rate increases.
    member number_of_notified_things : ::Int32, "numberOfNotifiedThings"

    # The number of devices to successfully run the configuration job before
    # the rollout rate increases.
    member number_of_succeeded_things : ::Int32, "numberOfSucceededThings"

    define_shape_methods
  end

  # Contains information about the timeout configuration for a job.
  class IoTJobTimeoutConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The amount of time, in minutes, that devices have to complete the job.
    # The timer starts when the job status is set to `IN_PROGRESS`. If the
    # job status doesn't change to a terminal state before the time expires,
    # then the job status is set to `TIMED_OUT`.
    #
    # The timeout interval must be between 1 minute and 7 days (10080
    # minutes).
    member in_progress_timeout_in_minutes : ::Int64, "inProgressTimeoutInMinutes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::IotEndpointType, IotEndpointType,
    {Fips, "fips", ""},
    {Standard, "standard", ""},
  )

  # Contains information about a container in which Lambda functions run on
  # Greengrass core devices.
  class LambdaContainerParams
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The memory size of the container, expressed in kilobytes.
    #
    # Default: `16384` (16 MB)
    member memory_size_in_kb : ::Int32, "memorySizeInKB"

    # Whether or not the container can read information from the device's
    # `/sys` folder.
    #
    # Default: `false`
    member mount_ro_sysfs : ::Bool, "mountROSysfs"

    # The list of volumes that the container can access.
    member volumes : ::Array(AWS::GreengrassV2::LambdaVolumeMount), "volumes"

    # The list of system devices that the container can access.
    member devices : ::Array(AWS::GreengrassV2::LambdaDeviceMount), "devices"

    define_shape_methods
  end

  # Contains information about a device that Linux processes in a container
  # can access.
  class LambdaDeviceMount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The mount path for the device in the file system.
    member path : ::String, "path", required: true

    # The permission to access the device: read/only (`ro`) or read/write
    # (`rw`).
    #
    # Default: `ro`
    member permission : (AWS::GreengrassV2::LambdaFilesystemPermission | ::String), "permission", converter: AWS::GreengrassV2::Converters::LambdaFilesystemPermission

    # Whether or not to add the component's system user as an owner of the
    # device.
    #
    # Default: `false`
    member add_group_owner : ::Bool, "addGroupOwner"

    define_shape_methods
  end

  # Contains information about an event source for an Lambda function. The
  # event source defines the topics on which this Lambda function subscribes
  # to receive messages that run the function.
  class LambdaEventSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The topic to which to subscribe to receive event messages.
    member topic : ::String, "topic", required: true

    # **Required.**
    # The type of event source. Choose from the following options:
    #
    # - `PUB_SUB` – Subscribe to local publish/subscribe messages. This
    #   event source type doesn't support MQTT wildcards (`+` and `#`) in
    #   the event source topic.
    # - `IOT_CORE` – Subscribe to Amazon Web Services IoT Core MQTT
    #   messages. This event source type supports MQTT wildcards (`+` and
    #   `#`) in the event source topic.
    member type_ : (AWS::GreengrassV2::LambdaEventSourceType | ::String), "type", converter: AWS::GreengrassV2::Converters::LambdaEventSourceType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::LambdaEventSourceType, LambdaEventSourceType,
    {PubSub, "PUB_SUB", ""},
    {IotCore, "IOT_CORE", ""},
  )

  # Contains parameters for a Lambda function that runs on IoT Greengrass.
  class LambdaExecutionParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of event sources to which to subscribe to receive work
    # messages. The Lambda function runs when it receives a message from an
    # event source. You can subscribe this function to local
    # publish/subscribe messages and Amazon Web Services IoT Core MQTT
    # messages.
    member event_sources : ::Array(AWS::GreengrassV2::LambdaEventSource), "eventSources"

    # The maximum size of the message queue for the Lambda function
    # component. The IoT Greengrass core stores messages in a FIFO
    # (first-in-first-out) queue until it can run the Lambda function to
    # consume each message.
    member max_queue_size : ::Int32, "maxQueueSize"

    # The maximum number of instances that a non-pinned Lambda function can
    # run at the same time.
    member max_instances_count : ::Int32, "maxInstancesCount"

    # The maximum amount of time in seconds that a non-pinned Lambda
    # function can idle before the IoT Greengrass Core software stops its
    # process.
    member max_idle_time_in_seconds : ::Int32, "maxIdleTimeInSeconds"

    # The maximum amount of time in seconds that the Lambda function can
    # process a work item.
    member timeout_in_seconds : ::Int32, "timeoutInSeconds"

    # The interval in seconds at which a pinned (also known as long-lived)
    # Lambda function component sends status updates to the Lambda manager
    # component.
    member status_timeout_in_seconds : ::Int32, "statusTimeoutInSeconds"

    # Whether or not the Lambda function is pinned, or long-lived.
    #
    # - A pinned Lambda function starts when IoT Greengrass starts and keeps
    #   running in its own container.
    # - A non-pinned Lambda function starts only when it receives a work
    #   item and exists after it idles for `maxIdleTimeInSeconds`. If the
    #   function has multiple work items, the IoT Greengrass Core software
    #   creates multiple instances of the function.
    #
    # Default: `true`
    member pinned : ::Bool, "pinned"

    # The encoding type that the Lambda function supports.
    #
    # Default: `json`
    member input_payload_encoding_type : (AWS::GreengrassV2::LambdaInputPayloadEncodingType | ::String), "inputPayloadEncodingType", converter: AWS::GreengrassV2::Converters::LambdaInputPayloadEncodingType

    # The list of arguments to pass to the Lambda function when it runs.
    member exec_args : ::Array(::String), "execArgs"

    # The map of environment variables that are available to the Lambda
    # function when it runs.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # The parameters for the Linux process that contains the Lambda
    # function.
    member linux_process_params : AWS::GreengrassV2::LambdaLinuxProcessParams, "linuxProcessParams"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::LambdaFilesystemPermission, LambdaFilesystemPermission,
    {Ro, "ro", ""},
    {Rw, "rw", ""},
  )

  # Contains information about an Lambda function to import to create a
  # component.
  class LambdaFunctionRecipeSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the Lambda function. The ARN must include the version of the
    # function to import. You can't use version aliases like `$LATEST`.
    member lambda_arn : ::String, "lambdaArn", required: true

    # The name of the component.
    #
    # Defaults to the name of the Lambda function.
    member component_name : ::String, "componentName"

    # The version of the component.
    #
    # Defaults to the version of the Lambda function as a semantic version.
    # For example, if your function version is `3`, the component version
    # becomes `3.0.0`.
    member component_version : ::String, "componentVersion"

    # The platforms that the component version supports.
    member component_platforms : ::Array(AWS::GreengrassV2::ComponentPlatform), "componentPlatforms"

    # The component versions on which this Lambda function component
    # depends.
    member component_dependencies : ::Hash(::String, AWS::GreengrassV2::ComponentDependencyRequirement), "componentDependencies"

    # The system and runtime parameters for the Lambda function as it runs
    # on the Greengrass core device.
    member component_lambda_parameters : AWS::GreengrassV2::LambdaExecutionParameters, "componentLambdaParameters"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::LambdaInputPayloadEncodingType, LambdaInputPayloadEncodingType,
    {Json, "json", ""},
    {Binary, "binary", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::LambdaIsolationMode, LambdaIsolationMode,
    {GreengrassContainer, "GreengrassContainer", ""},
    {NoContainer, "NoContainer", ""},
  )

  # Contains parameters for a Linux process that contains an Lambda
  # function.
  class LambdaLinuxProcessParams
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The isolation mode for the process that contains the Lambda function.
    # The process can run in an isolated runtime environment inside the IoT
    # Greengrass container, or as a regular process outside any container.
    #
    # Default: `GreengrassContainer`
    member isolation_mode : (AWS::GreengrassV2::LambdaIsolationMode | ::String), "isolationMode", converter: AWS::GreengrassV2::Converters::LambdaIsolationMode

    # The parameters for the container in which the Lambda function runs.
    member container_params : AWS::GreengrassV2::LambdaContainerParams, "containerParams"

    define_shape_methods
  end

  # Contains information about a volume that Linux processes in a container
  # can access. When you define a volume, the IoT Greengrass Core software
  # mounts the source files to the destination inside the container.
  class LambdaVolumeMount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The path to the physical volume in the file system.
    member source_path : ::String, "sourcePath", required: true

    # **Required.**
    # The path to the logical volume in the file system.
    member destination_path : ::String, "destinationPath", required: true

    # The permission to access the volume: read/only (`ro`) or read/write
    # (`rw`).
    #
    # Default: `ro`
    member permission : (AWS::GreengrassV2::LambdaFilesystemPermission | ::String), "permission", converter: AWS::GreengrassV2::Converters::LambdaFilesystemPermission

    # Whether or not to add the IoT Greengrass user group as an owner of the
    # volume.
    #
    # Default: `false`
    member add_group_owner : ::Bool, "addGroupOwner"

    define_shape_methods
  end

  class ListClientDevicesAssociatedWithCoreDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the core device. This is also the name of the IoT thing.
    member core_device_thing_name : ::String, "coreDeviceThingName", ignore_serialize: true, required: true, http: {location: :label, wire: "coreDeviceThingName"}

    # The maximum number of results to be returned per paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListClientDevicesAssociatedWithCoreDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list that describes the client devices that are associated with the
    # core device.
    member associated_client_devices : ::Array(AWS::GreengrassV2::AssociatedClientDevice), "associatedClientDevices"

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListComponentVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the component.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # The maximum number of results to be returned per paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListComponentVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of versions that exist for the component.
    member component_versions : ::Array(AWS::GreengrassV2::ComponentVersionListItem), "componentVersions"

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListComponentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The scope of the components to list.
    #
    # Default: `PRIVATE`
    member scope : (AWS::GreengrassV2::ComponentVisibilityScope | ::String), "scope", converter: AWS::GreengrassV2::Converters::ComponentVisibilityScope, ignore_serialize: true, http: {location: :query, wire: "scope"}

    # The maximum number of results to be returned per paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListComponentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list that summarizes each component.
    member components : ::Array(AWS::GreengrassV2::Component), "components"

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCoreDevicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the IoT thing group by which to filter. If you specify this
    # parameter, the list includes only core devices that have successfully
    # deployed a deployment that targets the thing group. When you remove a
    # core device from a thing group, the list continues to include that
    # core device.
    member thing_group_arn : ::String, "thingGroupArn", ignore_serialize: true, http: {location: :query, wire: "thingGroupArn"}

    # The core device status by which to filter. If you specify this
    # parameter, the list includes only core devices that have this status.
    # Choose one of the following options:
    #
    # - `HEALTHY` – The IoT Greengrass Core software and all components
    #   run on the core device without issue.
    # - `UNHEALTHY` – The IoT Greengrass Core software or a component is
    #   in a failed state on the core device.
    member status : (AWS::GreengrassV2::CoreDeviceStatus | ::String), "status", converter: AWS::GreengrassV2::Converters::CoreDeviceStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The maximum number of results to be returned per paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The runtime to be used by the core device. The runtime can be:
    #
    # - `aws_nucleus_classic`
    # - `aws_nucleus_lite`
    member runtime : ::String, "runtime", ignore_serialize: true, http: {location: :query, wire: "runtime"}

    define_shape_methods
  end

  class ListCoreDevicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list that summarizes each core device.
    member core_devices : ::Array(AWS::GreengrassV2::CoreDevice), "coreDevices"

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the target IoT thing or thing group.
    member target_arn : ::String, "targetArn", ignore_serialize: true, http: {location: :query, wire: "targetArn"}

    # The filter for the list of deployments. Choose one of the following
    # options:
    #
    # - `ALL` – The list includes all deployments.
    # - `LATEST_ONLY` – The list includes only the latest revision of each
    #   deployment.
    #
    # Default: `LATEST_ONLY`
    member history_filter : (AWS::GreengrassV2::DeploymentHistoryFilter | ::String), "historyFilter", converter: AWS::GreengrassV2::Converters::DeploymentHistoryFilter, ignore_serialize: true, http: {location: :query, wire: "historyFilter"}

    # The parent deployment's target
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # within a subdeployment.
    member parent_target_arn : ::String, "parentTargetArn", ignore_serialize: true, http: {location: :query, wire: "parentTargetArn"}

    # The maximum number of results to be returned per paginated request.
    #
    # Default: `50`
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDeploymentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list that summarizes each deployment.
    member deployments : ::Array(AWS::GreengrassV2::Deployment), "deployments"

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEffectiveDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the core device. This is also the name of the IoT thing.
    member core_device_thing_name : ::String, "coreDeviceThingName", ignore_serialize: true, required: true, http: {location: :label, wire: "coreDeviceThingName"}

    # The maximum number of results to be returned per paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListEffectiveDeploymentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list that summarizes each deployment on the core device.
    member effective_deployments : ::Array(AWS::GreengrassV2::EffectiveDeployment), "effectiveDeployments"

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListInstalledComponentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the core device. This is also the name of the IoT thing.
    member core_device_thing_name : ::String, "coreDeviceThingName", ignore_serialize: true, required: true, http: {location: :label, wire: "coreDeviceThingName"}

    # The maximum number of results to be returned per paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The filter for the list of components. Choose from the following
    # options:
    #
    # - `ALL` – The list includes all components installed on the core
    #   device.
    # - `ROOT` – The list includes only *root* components, which are
    #   components that you specify in a deployment. When you choose this
    #   option, the list doesn't include components that the core device
    #   installs as dependencies of other components.
    #
    # Default: `ROOT`
    member topology_filter : (AWS::GreengrassV2::InstalledComponentTopologyFilter | ::String), "topologyFilter", converter: AWS::GreengrassV2::Converters::InstalledComponentTopologyFilter, ignore_serialize: true, http: {location: :query, wire: "topologyFilter"}

    define_shape_methods
  end

  class ListInstalledComponentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list that summarizes each component on the core device.
    #
    # **Note:**
    #
    # Greengrass nucleus v2.7.0 or later is required to get an accurate
    # `lastStatusChangeTimestamp` response. This response can be inaccurate
    # in earlier Greengrass nucleus versions.
    #
    # **Note:**
    #
    # Greengrass nucleus v2.8.0 or later is required to get an accurate
    # `lastInstallationSource` and `lastReportedTimestamp` response. This
    # response can be inaccurate or null in earlier Greengrass nucleus
    # versions.
    member installed_components : ::Array(AWS::GreengrassV2::InstalledComponent), "installedComponents"

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of key-value pairs that contain metadata for the resource. For
    # more information, see [Tag your
    # resources](https://docs.aws.amazon.com/greengrass/v2/developerguide/tag-resources.html)
    # in the *IoT Greengrass V2 Developer Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::RecipeOutputFormat, RecipeOutputFormat,
    {Json, "JSON", ""},
    {Yaml, "YAML", ""},
  )

  struct RequestAlreadyInProgressExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request is already in progress. This exception occurs when you use a
  # client token for multiple requests while IoT Greengrass is still
  # processing an earlier request that uses the same client token.
  class RequestAlreadyInProgressException < ServiceError
    json_error RequestAlreadyInProgressExceptionPayload, message: message, message_key: "message"
  end

  class ResolveComponentCandidatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The platform to use to resolve compatible components.
    member platform : AWS::GreengrassV2::ComponentPlatform, "platform"

    # The list of components to resolve.
    member component_candidates : ::Array(AWS::GreengrassV2::ComponentCandidate), "componentCandidates"

    define_shape_methods
  end

  class ResolveComponentCandidatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of components that meet the requirements that you specify in
    # the request. This list includes each component's recipe that you can
    # use to install the component.
    member resolved_component_versions : ::Array(AWS::GreengrassV2::ResolvedComponentVersion), "resolvedComponentVersions"

    define_shape_methods
  end

  # Contains information about a component version that is compatible to run
  # on a Greengrass core device.
  class ResolvedComponentVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the component version.
    member arn : ::String, "arn"

    # The name of the component.
    member component_name : ::String, "componentName"

    # The version of the component.
    member component_version : ::String, "componentVersion"

    # The recipe of the component version.
    member recipe : ::Bytes, "recipe", converter: AWS::JSON::Base64Converter

    # The vendor guidance state for the component version. This state
    # indicates whether the component version has any issues that you should
    # consider before you deploy it. The vendor guidance state can be:
    #
    # - `ACTIVE` – This component version is available and recommended for
    #   use.
    # - `DISCONTINUED` – This component version has been discontinued by
    #   its publisher. You can deploy this component version, but we
    #   recommend that you use a different version of this component.
    # - `DELETED` – This component version has been deleted by its
    #   publisher, so you can't deploy it. If you have any existing
    #   deployments that specify this component version, those deployments
    #   will fail.
    member vendor_guidance : (AWS::GreengrassV2::VendorGuidance | ::String), "vendorGuidance", converter: AWS::GreengrassV2::Converters::VendorGuidance

    # A message that communicates details about the vendor guidance state of
    # the component version. This message communicates why a component
    # version is discontinued or deleted.
    member message : ::String, "message"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource that isn't found.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource that isn't found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The requested resource can't be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::S3EndpointType, S3EndpointType,
    {Regional, "REGIONAL", ""},
    {Global, "GLOBAL", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The code for the quota in [Service
    # Quotas](https://docs.aws.amazon.com/servicequotas/latest/userguide/intro.html).
    member quota_code : ::String, "quotaCode"

    # **Required.**
    # The code for the service in [Service
    # Quotas](https://docs.aws.amazon.com/servicequotas/latest/userguide/intro.html).
    member service_code : ::String, "serviceCode"

    # The ID of the resource that exceeds the service quota.
    member resource_id : ::String, "resourceId"

    # The type of the resource that exceeds the service quota.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # Your request exceeds a service quota. For example, you might have the
  # maximum number of components that you can create.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Contains information about system resource limits that the IoT
  # Greengrass Core software applies to a component's processes. For more
  # information, see [Configure system resource limits for
  # components](https://docs.aws.amazon.com/greengrass/v2/developerguide/configure-greengrass-core-v2.html#configure-component-system-resource-limits).
  class SystemResourceLimits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum amount of RAM, expressed in kilobytes, that a component's
    # processes can use on the core device.
    member memory : ::Int64, "memory", default: 0_i64

    # The maximum amount of CPU time that a component's processes can use on
    # the core device. A core device's total CPU time is equivalent to the
    # device's number of CPU cores. For example, on a core device with 4 CPU
    # cores, you can set this value to `2` to limit the component's
    # processes to 50 percent usage of each CPU core. On a device with 1 CPU
    # core, you can set this value to `0.25` to limit the component's
    # processes to 25 percent usage of the CPU. If you set this value to a
    # number greater than the number of CPU cores, the IoT Greengrass Core
    # software doesn't limit the component's CPU usage.
    member cpus : ::Float64, "cpus", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of key-value pairs that contain metadata for the resource. For
    # more information, see [Tag your
    # resources](https://docs.aws.amazon.com/greengrass/v2/developerguide/tag-resources.html)
    # in the *IoT Greengrass V2 Developer Guide*.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The code for the quota in [Service
    # Quotas](https://docs.aws.amazon.com/servicequotas/latest/userguide/intro.html).
    member quota_code : ::String, "quotaCode"

    # The code for the service in [Service
    # Quotas](https://docs.aws.amazon.com/servicequotas/latest/userguide/intro.html).
    member service_code : ::String, "serviceCode"

    # The amount of time to wait before you retry the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # Your request exceeded a request rate quota. For example, you might have
  # exceeded the amount of times that you can retrieve device or deployment
  # status per second.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource to untag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of keys for tags to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateConnectivityInfoRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the core device. This is also the name of the IoT thing.
    member thing_name : ::String, "ThingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # **Required.**
    # The connectivity information for the core device.
    member connectivity_info : ::Array(AWS::GreengrassV2::ConnectivityInfo), "ConnectivityInfo", required: true

    define_shape_methods
  end

  class UpdateConnectivityInfoResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The new version of the connectivity information for the core device.
    member version : ::String, "Version"

    # A message about the connectivity information update request.
    member message : ::String, "Message"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The reason for the validation exception.
    member reason : (AWS::GreengrassV2::ValidationExceptionReason | ::String), "reason", converter: AWS::GreengrassV2::Converters::ValidationExceptionReason

    # The list of fields that failed to validate.
    member fields : ::Array(AWS::GreengrassV2::ValidationExceptionField), "fields"

    define_shape_methods
  end

  # The request isn't valid. This can occur if your request contains
  # malformed JSON or unsupported characters.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Contains information about a validation exception field.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the exception field.
    member name : ::String, "name", required: true

    # **Required.**
    # The message of the exception field.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UNKNOWN_OPERATION", ""},
    {CannotParse, "CANNOT_PARSE", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {Other, "OTHER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GreengrassV2::VendorGuidance, VendorGuidance,
    {Active, "ACTIVE", ""},
    {Discontinued, "DISCONTINUED", ""},
    {Deleted, "DELETED", ""},
  )
end
