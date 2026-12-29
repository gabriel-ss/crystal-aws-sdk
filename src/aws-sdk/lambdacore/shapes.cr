require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::LambdaCore
  # Defines the compatibility matrix for a runtime version, indicating
  # supported integration models, architectures, and feature availability.
  class Compatibility
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Supported integration models for the runtime version.
    member integration_models : ::Array((AWS::LambdaCore::IntegrationModel | ::String)), "IntegrationModels", converter: ::JSON::ArrayConverter(AWS::LambdaCore::Converters::IntegrationModel)

    # Supported architectures for the runtime version.
    member architectures : ::Array((AWS::LambdaCore::RuntimeArchitecture | ::String)), "Architectures", converter: ::JSON::ArrayConverter(AWS::LambdaCore::Converters::RuntimeArchitecture)

    # Whether the runtime version is compatible with managed instances.
    member managed_instances : (AWS::LambdaCore::CompatibilityPolicy | ::String), "ManagedInstances", converter: AWS::LambdaCore::Converters::CompatibilityPolicy

    define_shape_methods
  end

  # Indicates whether a runtime version supports a feature.
  ::AWS::Core.define_aws_enum(::AWS::LambdaCore::CompatibilityPolicy, CompatibilityPolicy,
    {Supported, "Supported", "The feature is supported by the runtime"},
    {NotSupported, "NotSupported", "The feature is not supported by the runtime"},
  )

  # The type of Lambda compute resource that can use a network connector.
  ::AWS::Core.define_aws_enum(::AWS::LambdaCore::ComputeResourceType, ComputeResourceType,
    {MicroVm, "MicroVm", "MicroVm compute resource type"},
    {WebFunction, "WebFunction", "WebFunction compute resource type"},
  )

  class CreateNetworkConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique name for the network connector within your account and
    # Region. You can use the name to identify the connector in subsequent
    # API calls.
    member name : ::String, "Name", required: true

    # **Required.**
    # The network configuration for the connector. Specify a
    # `VpcEgressConfiguration` to enable outbound traffic routing through
    # your VPC.
    member configuration : AWS::LambdaCore::NetworkConnectorConfiguration::Type, "Configuration", converter: AWS::LambdaCore::NetworkConnectorConfiguration, required: true

    # The ARN of the IAM role that Lambda assumes to manage elastic network
    # interfaces in your VPC. This role must have permissions for
    # `ec2:CreateNetworkInterface`, `ec2:DeleteNetworkInterface`, and
    # related describe operations.
    member operator_role : ::String, "OperatorRole"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request with the same
    # client token, the API returns the existing connector without creating
    # a duplicate.
    member client_token : ::String, "ClientToken"

    # A map of key-value pairs to associate with the network connector for
    # organization, cost allocation, or access control.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateNetworkConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the network connector.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the network connector.
    member name : ::String, "Name", required: true

    # **Required.**
    # The unique identifier of the network connector.
    member id : ::String, "Id", required: true

    # The qualified ARN of the connector version created by this request,
    # including the immutable version suffix.
    member version_arn : ::String, "VersionArn"

    # The version number assigned to the connector. A newly created
    # connector starts at version 1.
    member version : ::Int64, "Version"

    # The network configuration of the connector, including VPC subnets and
    # security groups.
    member configuration : AWS::LambdaCore::NetworkConnectorConfiguration::Type, "Configuration", converter: AWS::LambdaCore::NetworkConnectorConfiguration

    # The ARN of the IAM role that Lambda uses to manage the underlying ENI
    # resources for this connector.
    member operator_role : ::String, "OperatorRole"

    # The current state of the network connector.
    member state : (AWS::LambdaCore::NetworkConnectorState | ::String), "State", converter: AWS::LambdaCore::Converters::NetworkConnectorState

    define_shape_methods
  end

  class CreateRuntimeAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the runtime to create an alias for.
    member runtime_name : ::String, "RuntimeName", ignore_serialize: true, required: true, http: {location: :label, wire: "RuntimeName"}

    # **Required.**
    # The name of the runtime version the alias points to.
    member runtime_version : ::String, "RuntimeVersion", required: true

    # **Required.**
    # The name to assign to the new runtime alias.
    member name : ::String, "Name", required: true

    # A description of the runtime alias.
    member description : ::String, "Description"

    # The runtime lifecycle for the alias. By default, this is inherited
    # from the runtime lifecycle. Optionally, you can override the lifecycle
    # information at the alias level, if required.
    member release_lifecycle : AWS::LambdaCore::RuntimeReleaseLifecycle, "ReleaseLifecycle"

    define_shape_methods
  end

  class CreateRuntimeAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the runtime alias.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the runtime alias.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the runtime version the alias points to.
    member runtime_version : ::String, "RuntimeVersion", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the runtime version the alias points
    # to.
    member runtime_version_arn : ::String, "RuntimeVersionArn", required: true

    # **Required.**
    # The current state of the runtime alias.
    member state : (AWS::LambdaCore::RuntimeAliasState | ::String), "State", converter: AWS::LambdaCore::Converters::RuntimeAliasState, required: true

    # **Required.**
    # The date and time when the runtime alias was created.
    member created : ::String, "Created", required: true

    # **Required.**
    # The date and time when the runtime alias was last modified.
    member last_modified : ::String, "LastModified", required: true

    # A description of the runtime alias.
    member description : ::String, "Description"

    # The runtime lifecycle for the alias. By default, this is inherited
    # from the runtime lifecycle. Optionally, you can override the lifecycle
    # information at the alias level, if required.
    member release_lifecycle : AWS::LambdaCore::RuntimeReleaseLifecycle, "ReleaseLifecycle"

    define_shape_methods
  end

  class CreateRuntimeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the runtime to create.
    member name : ::String, "Name", required: true

    # A map of tag keys and values to associate with the runtime.
    member tags : ::Hash(::String, ::String), "Tags"

    # A description of the runtime.
    member description : ::String, "Description"

    # The license information for the runtime.
    member license_info : ::String, "LicenseInfo"

    # The runtime lifecycle for the runtime (optional). Use this to schedule
    # runtime deprecation.
    member release_lifecycle : AWS::LambdaCore::RuntimeReleaseLifecycle, "ReleaseLifecycle"

    define_shape_methods
  end

  class CreateRuntimeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the runtime.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the runtime.
    member name : ::String, "Name", required: true

    # **Required.**
    # The date and time when the runtime was created.
    member created : ::String, "Created", required: true

    # **Required.**
    # The date and time when the runtime was last modified.
    member last_modified : ::String, "LastModified", required: true

    # The description of the runtime.
    member description : ::String, "Description"

    # The license information for the runtime.
    member license_info : ::String, "LicenseInfo"

    # The runtime lifecycle for the runtime. Used to schedule runtime
    # deprecation.
    member release_lifecycle : AWS::LambdaCore::RuntimeReleaseLifecycle, "ReleaseLifecycle"

    define_shape_methods
  end

  class CreateRuntimeVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the runtime to create a version for.
    member runtime_name : ::String, "RuntimeName", ignore_serialize: true, required: true, http: {location: :label, wire: "RuntimeName"}

    # **Required.**
    # The URI of the container image used to define the function execution
    # environment for this runtime version.
    member image_uri : ::String, "ImageUri", required: true

    # **Required.**
    # The name to assign to the new runtime version.
    member name : ::String, "Name", required: true

    # The release notes to associate with the runtime version.
    member release_notes : ::String, "ReleaseNotes"

    # When set to true, the request is validated without creating a new
    # runtime version. Use this to check that the request would succeed. No
    # runtime version is created and no changes are made.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class CreateRuntimeVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the runtime version.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the runtime version.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The resolved image URI of the runtime version.
    member resolved_uri : ::String, "ResolvedUri", required: true

    # **Required.**
    # The current state of the runtime version.
    member state : (AWS::LambdaCore::RuntimeVersionState | ::String), "State", converter: AWS::LambdaCore::Converters::RuntimeVersionState, required: true

    # **Required.**
    # The date and time when the runtime version was created.
    member created : ::String, "Created", required: true

    # **Required.**
    # The date and time when the runtime version was last modified.
    member last_modified : ::String, "LastModified", required: true

    # The release notes associated with the runtime version.
    member release_notes : ::String, "ReleaseNotes"

    # The platforms (architecture and OS combinations) available for the
    # runtime version.
    member platforms : ::Array(AWS::LambdaCore::Platform), "Platforms"

    # The compatibility matrix of the runtime version.
    member compatibility : AWS::LambdaCore::Compatibility, "Compatibility"

    define_shape_methods
  end

  class DeleteNetworkConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the network connector to delete. Provide an
    # unqualified ARN (or an ID or name) to delete the entire connector and
    # all of its versions, or a version-qualified ARN — one that includes
    # the immutable version suffix — to delete a specific historical
    # version. You can't delete the latest version with a version-qualified
    # identifier; delete the connector instead.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class DeleteNetworkConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the network connector.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the network connector.
    member name : ::String, "Name", required: true

    # **Required.**
    # The unique identifier of the network connector.
    member id : ::String, "Id", required: true

    # The qualified ARN of the connector version affected by this request,
    # including the immutable version suffix.
    member version_arn : ::String, "VersionArn"

    # The version number of the connector version affected by this request.
    member version : ::Int64, "Version"

    # The network configuration of the connector, including VPC subnets and
    # security groups.
    member configuration : AWS::LambdaCore::NetworkConnectorConfiguration::Type, "Configuration", converter: AWS::LambdaCore::NetworkConnectorConfiguration

    # The ARN of the IAM role that Lambda uses to manage the underlying ENI
    # resources for this connector.
    member operator_role : ::String, "OperatorRole"

    # The current state of the network connector. The State field is
    # typically `DELETING` after this call.
    member state : (AWS::LambdaCore::NetworkConnectorState | ::String), "State", converter: AWS::LambdaCore::Converters::NetworkConnectorState

    define_shape_methods
  end

  class DeleteRuntimeAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the runtime.
    member runtime_name : ::String, "RuntimeName", ignore_serialize: true, required: true, http: {location: :label, wire: "RuntimeName"}

    # **Required.**
    # The name of the runtime alias to delete.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # Optional. The waiting period, in days (7-30), before the runtime alias
    # is permanently deleted.
    member recovery_window_in_days : ::Int32, "RecoveryWindowInDays", ignore_serialize: true, http: {location: :header, wire: "x-amzn-runtime-recovery-window-in-days"}

    define_shape_methods
  end

  class DeleteRuntimeAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRuntimeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the runtime to delete.
    member runtime_name : ::String, "RuntimeName", ignore_serialize: true, required: true, http: {location: :label, wire: "RuntimeName"}

    # Optional. The waiting period, in days (7-30), before the runtime is
    # permanently deleted.
    member recovery_window_in_days : ::Int32, "RecoveryWindowInDays", ignore_serialize: true, http: {location: :header, wire: "x-amzn-runtime-recovery-window-in-days"}

    define_shape_methods
  end

  class DeleteRuntimeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRuntimeVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the runtime.
    member runtime_name : ::String, "RuntimeName", ignore_serialize: true, required: true, http: {location: :label, wire: "RuntimeName"}

    # **Required.**
    # The name of the runtime version to delete.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # Optional. The waiting period, in days (7-30), before the runtime
    # version is permanently deleted.
    member recovery_window_in_days : ::Int32, "RecoveryWindowInDays", ignore_serialize: true, http: {location: :header, wire: "x-amzn-runtime-recovery-window-in-days"}

    define_shape_methods
  end

  class DeleteRuntimeVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # How the connector's network interfaces get an Elastic IP address.
  class ElasticIpConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Elastic IP type for the connector's network interfaces.
    member type_ : (AWS::LambdaCore::ElasticIpType | ::String), "Type", converter: AWS::LambdaCore::Converters::ElasticIpType, required: true

    define_shape_methods
  end

  # The Elastic IP type for a network connector's ENIs.
  ::AWS::Core.define_aws_enum(::AWS::LambdaCore::ElasticIpType, ElasticIpType,
    {None, "None", "No Elastic IP address is assigned to the connector's network interfaces."},
    {ServiceManaged, "ServiceManaged", "A service-managed Elastic IP address is allocated for each network\ninterface and associated with it."},
  )

  class GetNetworkConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the network connector to retrieve. You can specify
    # the connector ID, name, or ARN. Provide an unqualified ARN (or an ID
    # or name) to retrieve the connector's latest version, or a
    # version-qualified ARN — one that includes the immutable version
    # suffix — to retrieve a specific historical version.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetNetworkConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the network connector.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the network connector.
    member name : ::String, "Name", required: true

    # **Required.**
    # The unique identifier of the network connector.
    member id : ::String, "Id", required: true

    # The qualified ARN of the specific connector version returned by this
    # request, including the immutable version suffix. This is populated
    # only when you supply a version-qualified identifier. On a standard
    # (unqualified) request, this field is not populated; the connector's
    # latest active version is returned instead through the
    # `LatestVersionArn` and `LatestVersion` fields described below.
    member version_arn : ::String, "VersionArn"

    # The version number of the network connector. On a standard
    # (unqualified) request, this is the connector's current version; each
    # configuration update increments it. When you supply a
    # version-qualified identifier, this is the specific version you
    # requested.
    member version : ::Int64, "Version"

    # The qualified ARN of the connector's latest active version, including
    # the immutable version suffix. This field is returned only on a
    # standard (unqualified) request; when you supply a version-qualified
    # identifier it is not returned, and `VersionArn` is returned instead.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The version number of the connector's latest active version. Each
    # configuration update creates a new immutable version; this attribute
    # exposes the most recent one. This field is returned only on a standard
    # (unqualified) request.
    member latest_version : ::Int64, "LatestVersion"

    # The network configuration of the connector, including VPC subnets and
    # security groups.
    member configuration : AWS::LambdaCore::NetworkConnectorConfiguration::Type, "Configuration", converter: AWS::LambdaCore::NetworkConnectorConfiguration

    # The ARN of the IAM role that Lambda uses to manage the underlying ENI
    # resources for this connector.
    member operator_role : ::String, "OperatorRole"

    # The current state of the network connector.
    member state : (AWS::LambdaCore::NetworkConnectorState | ::String), "State", converter: AWS::LambdaCore::Converters::NetworkConnectorState

    # A human-readable explanation of the current state, populated when the
    # state is `FAILED` or `DELETE_FAILED`.
    member state_reason : ::String, "StateReason"

    # A machine-readable code indicating the reason for the current state.
    # Use this for programmatic error handling.
    member state_reason_code : (AWS::LambdaCore::NetworkConnectorStateReasonCode | ::String), "StateReasonCode", converter: AWS::LambdaCore::Converters::NetworkConnectorStateReasonCode

    # The status of the most recent update operation (`Successful`,
    # `Failed`, or `InProgress`).
    member last_update_status : (AWS::LambdaCore::NetworkConnectorLastUpdateStatus | ::String), "LastUpdateStatus", converter: AWS::LambdaCore::Converters::NetworkConnectorLastUpdateStatus

    # A human-readable explanation of the last update status.
    member last_update_status_reason : ::String, "LastUpdateStatusReason"

    # A machine-readable code indicating the reason for the last update
    # status. Use this for programmatic error handling.
    member last_update_status_reason_code : (AWS::LambdaCore::NetworkConnectorLastUpdateStatusReasonCode | ::String), "LastUpdateStatusReasonCode", converter: AWS::LambdaCore::Converters::NetworkConnectorLastUpdateStatusReasonCode

    # The date and time when the connector configuration was last modified.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetRuntimeAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the runtime.
    member runtime_name : ::String, "RuntimeName", ignore_serialize: true, required: true, http: {location: :label, wire: "RuntimeName"}

    # **Required.**
    # The name of the runtime alias to retrieve.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class GetRuntimeAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the runtime alias.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the runtime alias.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the runtime version the alias points to.
    member runtime_version : ::String, "RuntimeVersion", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the runtime version the alias points
    # to.
    member runtime_version_arn : ::String, "RuntimeVersionArn", required: true

    # **Required.**
    # The current state of the runtime alias.
    member state : (AWS::LambdaCore::RuntimeAliasState | ::String), "State", converter: AWS::LambdaCore::Converters::RuntimeAliasState, required: true

    # **Required.**
    # The date and time when the runtime alias was created.
    member created : ::String, "Created", required: true

    # **Required.**
    # The date and time when the runtime alias was last modified.
    member last_modified : ::String, "LastModified", required: true

    # Present only when State is PENDING_DELETION. The date and time at
    # which the runtime alias will be permanently deleted.
    member pending_deletion_at : ::String, "PendingDeletionAt"

    # A description of the runtime alias.
    member description : ::String, "Description"

    # The compatibility matrix of the runtime version the alias points to.
    member compatibility : AWS::LambdaCore::Compatibility, "Compatibility"

    # The runtime lifecycle for the alias. By default, this is inherited
    # from the runtime lifecycle. Optionally, you can override the lifecycle
    # information at the alias level, if required.
    member release_lifecycle : AWS::LambdaCore::RuntimeReleaseLifecycle, "ReleaseLifecycle"

    define_shape_methods
  end

  class GetRuntimeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the runtime to retrieve.
    member runtime_name : ::String, "RuntimeName", ignore_serialize: true, required: true, http: {location: :label, wire: "RuntimeName"}

    define_shape_methods
  end

  class GetRuntimeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the runtime.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the runtime.
    member name : ::String, "Name", required: true

    # **Required.**
    # The date and time when the runtime was created.
    member created : ::String, "Created", required: true

    # **Required.**
    # The date and time when the runtime was last modified.
    member last_modified : ::String, "LastModified", required: true

    # The description of the runtime.
    member description : ::String, "Description"

    # The license information for the runtime.
    member license_info : ::String, "LicenseInfo"

    # The runtime lifecycle for the runtime. Used to schedule runtime
    # deprecation.
    member release_lifecycle : AWS::LambdaCore::RuntimeReleaseLifecycle, "ReleaseLifecycle"

    # The current state of the runtime.
    member state : (AWS::LambdaCore::RuntimeState | ::String), "State", converter: AWS::LambdaCore::Converters::RuntimeState

    # Present only when State is PENDING_DELETION. The date and time at
    # which the runtime will be permanently deleted.
    member pending_deletion_at : ::String, "PendingDeletionAt"

    # The unique identifier of the runtime.
    member id : ::String, "Id"

    define_shape_methods
  end

  class GetRuntimeVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the runtime.
    member runtime_name : ::String, "RuntimeName", ignore_serialize: true, required: true, http: {location: :label, wire: "RuntimeName"}

    # **Required.**
    # The name of the runtime version to retrieve.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class GetRuntimeVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the runtime version.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the runtime version.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The resolved image URI of the runtime version.
    member resolved_uri : ::String, "ResolvedUri", required: true

    # **Required.**
    # The current state of the runtime version.
    member state : (AWS::LambdaCore::RuntimeVersionState | ::String), "State", converter: AWS::LambdaCore::Converters::RuntimeVersionState, required: true

    # **Required.**
    # The date and time when the runtime version was created.
    member created : ::String, "Created", required: true

    # **Required.**
    # The date and time when the runtime version was last modified.
    member last_modified : ::String, "LastModified", required: true

    # Present only when State is PENDING_DELETION. The date and time at
    # which the runtime version will be permanently deleted.
    member pending_deletion_at : ::String, "PendingDeletionAt"

    # The release notes associated with the runtime version.
    member release_notes : ::String, "ReleaseNotes"

    # The platforms (architecture and OS combinations) available for the
    # runtime version.
    member platforms : ::Array(AWS::LambdaCore::Platform), "Platforms"

    # The compatibility matrix of the runtime version.
    member compatibility : AWS::LambdaCore::Compatibility, "Compatibility"

    define_shape_methods
  end

  # Supported integration model for a runtime.
  ::AWS::Core.define_aws_enum(::AWS::LambdaCore::IntegrationModel, IntegrationModel,
    {RuntimeApi, "RuntimeAPI", "(Functions) / Standard Lambda Runtime API integration"},
  )

  struct InvalidParameterValueExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The error message that describes the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # One of the parameters in the request is not valid. Check the error
  # message for details about which parameter failed validation.
  class InvalidParameterValueException < ServiceError
    json_error InvalidParameterValueExceptionPayload, message: message, message_key: "message"
  end

  class ListNetworkConnectorVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the network connector whose versions you want to
    # list. You can specify the connector ID, name, or full ARN. Specify an
    # unqualified identifier — this operation lists all versions of the
    # connector, not a specific version.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # Optional filter to return only versions in the specified state (for
    # example, `ACTIVE` or `FAILED`).
    member state : (AWS::LambdaCore::NetworkConnectorState | ::String), "State", converter: AWS::LambdaCore::Converters::NetworkConnectorState, ignore_serialize: true, http: {location: :query, wire: "State"}

    # The pagination token from a previous `ListNetworkConnectorVersions`
    # response. Use this value to retrieve the next page of results.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # The maximum number of versions to return per page. Valid range: 1 to
    # 100.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    define_shape_methods
  end

  class ListNetworkConnectorVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of connector version summaries for the current page of results.
    member network_connector_versions : ::Array(AWS::LambdaCore::NetworkConnectorVersionSummary), "NetworkConnectorVersions", required: true

    # The pagination token to include in a subsequent request to retrieve
    # the next page. This value is null when there are no more results.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class ListNetworkConnectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional filter to return only connectors in the specified state (for
    # example, `ACTIVE` or `FAILED`).
    member state : (AWS::LambdaCore::NetworkConnectorState | ::String), "State", converter: AWS::LambdaCore::Converters::NetworkConnectorState, ignore_serialize: true, http: {location: :query, wire: "State"}

    # The pagination token from a previous `ListNetworkConnectors` response.
    # Use this value to retrieve the next page of results.
    member marker : ::String, "Marker", ignore_serialize: true, http: {location: :query, wire: "Marker"}

    # The maximum number of connectors to return per page. Valid range: 1 to
    # 100.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "MaxItems"}

    define_shape_methods
  end

  class ListNetworkConnectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of network connector summaries for the current page of results.
    member network_connectors : ::Array(AWS::LambdaCore::NetworkConnectorSummary), "NetworkConnectors", required: true

    # The pagination token to include in a subsequent request to retrieve
    # the next page. This value is null when there are no more results.
    member next_marker : ::String, "NextMarker"

    define_shape_methods
  end

  class ListRuntimeAliasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the runtime whose aliases to list.
    member runtime_name : ::String, "RuntimeName", ignore_serialize: true, required: true, http: {location: :label, wire: "RuntimeName"}

    # The pagination token from a previous response. Use it to retrieve the
    # next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of runtime aliases to return per page. Valid range:
    # 1 to 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListRuntimeAliasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of runtime aliases for the current page of results.
    member items : ::Array(AWS::LambdaCore::RuntimeAliasInfo), "Items", required: true

    # The pagination token to include in a subsequent request to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRuntimeVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the runtime whose versions to list.
    member runtime_name : ::String, "RuntimeName", ignore_serialize: true, required: true, http: {location: :label, wire: "RuntimeName"}

    # The pagination token from a previous response. Use it to retrieve the
    # next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of runtime versions to return per page. Valid
    # range: 1 to 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListRuntimeVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of runtime versions for the current page of results.
    member items : ::Array(AWS::LambdaCore::RuntimeVersionInfo), "Items", required: true

    # The pagination token to include in a subsequent request to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRuntimesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token from a previous response. Use it to retrieve the
    # next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of runtimes to return per page. Valid range: 1 to
    # 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListRuntimesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of runtimes for the current page of results.
    member items : ::Array(AWS::LambdaCore::RuntimeInfo), "Items", required: true

    # The pagination token to include in a subsequent request to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The network configuration for a network connector. Different connector
  # types use different configuration shapes; specify the configuration that
  # matches your connector type.
  module NetworkConnectorConfiguration
    module Readers
      define_variant_readers(
        {as_vpc_egress_configuration, Variants::VpcEgressConfiguration, AWS::LambdaCore::NetworkConnectorVpcEgressConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for a VPC egress network connector. Specifies the
      # subnets, security groups, and network protocol for routing outbound
      # traffic through your VPC.
      class VpcEgressConfiguration
        getter value : AWS::LambdaCore::NetworkConnectorVpcEgressConfiguration

        def initialize(@value : AWS::LambdaCore::NetworkConnectorVpcEgressConfiguration)
        end

        include Readers
        override_variant_reader(as_vpc_egress_configuration, AWS::LambdaCore::NetworkConnectorVpcEgressConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LambdaCore::NetworkConnectorVpcEgressConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::VpcEgressConfiguration | Unknown

    define_variant_factories(
      {vpc_egress_configuration, VpcEgressConfiguration, AWS::LambdaCore::NetworkConnectorVpcEgressConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "VpcEgressConfiguration" then Variants::VpcEgressConfiguration.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "NetworkConnectorConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "NetworkConnectorConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::VpcEgressConfiguration then "VpcEgressConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("LambdaCore::NetworkConnectorConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::LambdaCore::NetworkConnectorConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::LambdaCore::NetworkConnectorConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::LambdaCore::NetworkConnectorConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::LambdaCore::NetworkConnectorConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The status of the most recent update operation on a network connector:
  # `Successful`, `Failed`, or `InProgress`.
  ::AWS::Core.define_aws_enum(::AWS::LambdaCore::NetworkConnectorLastUpdateStatus, NetworkConnectorLastUpdateStatus,
    {Successful, "Successful", ""},
    {Failed, "Failed", ""},
    {InProgress, "InProgress", ""},
  )

  # A machine-readable code indicating why the last update operation reached
  # its current status. Use this for programmatic error handling.
  ::AWS::Core.define_aws_enum(::AWS::LambdaCore::NetworkConnectorLastUpdateStatusReasonCode, NetworkConnectorLastUpdateStatusReasonCode,
    {DisallowedByVpcEncryptionControl, "DisallowedByVpcEncryptionControl", ""},
    {Ec2RequestLimitExceeded, "Ec2RequestLimitExceeded", ""},
    {InsufficientRolePermissions, "InsufficientRolePermissions", ""},
    {InternalError, "InternalError", ""},
    {InternetGatewayNotAttached, "InternetGatewayNotAttached", ""},
    {InvalidSecurityGroup, "InvalidSecurityGroup", ""},
    {InvalidSubnet, "InvalidSubnet", ""},
    {SecurityGroupsPerInterfaceLimitExceeded, "SecurityGroupsPerInterfaceLimitExceeded", ""},
    {SubnetOutOfIpAddresses, "SubnetOutOfIPAddresses", ""},
  )

  struct NetworkConnectorLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The account has reached the maximum number of network connectors
    # allowed.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request would exceed a network connector limit. For
  # `CreateNetworkConnector`, the account has reached the maximum number of
  # network connectors allowed. For `UpdateNetworkConnector`, the connector
  # has reached the maximum number of versions allowed.
  class NetworkConnectorLimitExceededException < ServiceError
    json_error NetworkConnectorLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # The lifecycle state of a network connector. A connector is `PENDING`
  # while resources provision, `ACTIVE` when ready for use, `INACTIVE` when
  # temporarily unavailable, `FAILED` when creation or update fails,
  # `DELETING` while resources are cleaned up, and `DELETE_FAILED` when
  # deletion fails.
  ::AWS::Core.define_aws_enum(::AWS::LambdaCore::NetworkConnectorState, NetworkConnectorState,
    {Pending, "PENDING", "Being created, resources provisioning"},
    {Active, "ACTIVE", "Active and ready for use"},
    {Inactive, "INACTIVE", "Temporarily inactive"},
    {Failed, "FAILED", "Creation or update failed"},
    {Deleting, "DELETING", "Being deleted, cleaning up resources"},
    {DeleteFailed, "DELETE_FAILED", "Deletion failed"},
  )

  # A machine-readable code indicating why the connector reached its current
  # state. Use this for programmatic error handling.
  ::AWS::Core.define_aws_enum(::AWS::LambdaCore::NetworkConnectorStateReasonCode, NetworkConnectorStateReasonCode,
    {DisallowedByVpcEncryptionControl, "DisallowedByVpcEncryptionControl", ""},
    {Ec2RequestLimitExceeded, "Ec2RequestLimitExceeded", ""},
    {InsufficientRolePermissions, "InsufficientRolePermissions", ""},
    {InternalError, "InternalError", ""},
    {InternetGatewayNotAttached, "InternetGatewayNotAttached", ""},
    {InvalidSecurityGroup, "InvalidSecurityGroup", ""},
    {InvalidSubnet, "InvalidSubnet", ""},
    {SecurityGroupsPerInterfaceLimitExceeded, "SecurityGroupsPerInterfaceLimitExceeded", ""},
    {SubnetOutOfIpAddresses, "SubnetOutOfIPAddresses", ""},
  )

  # Summary information about a network connector returned by
  # `ListNetworkConnectors`. Contains identifying fields and current state.
  # To retrieve full configuration details, use `GetNetworkConnector`.
  class NetworkConnectorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the network connector.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the network connector.
    member name : ::String, "Name", required: true

    # **Required.**
    # The unique identifier of the network connector.
    member id : ::String, "Id", required: true

    # **Required.**
    # The type of the network connector (`VPC_EGRESS`).
    member type_ : (AWS::LambdaCore::NetworkConnectorType | ::String), "Type", converter: AWS::LambdaCore::Converters::NetworkConnectorType, required: true

    # The current state of the network connector.
    member state : (AWS::LambdaCore::NetworkConnectorState | ::String), "State", converter: AWS::LambdaCore::Converters::NetworkConnectorState

    # The date and time when the connector was last modified.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::DateTimeStringConverter

    # The qualified ARN of the connector's latest version, including the
    # immutable version suffix.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The version number of the connector's latest version. Each
    # configuration update creates a new immutable version; this attribute
    # exposes the most recent one.
    member latest_version : ::Int64, "LatestVersion"

    define_shape_methods
  end

  # The type of a network connector. `VPC_EGRESS` provides VPC egress
  # connectivity.
  ::AWS::Core.define_aws_enum(::AWS::LambdaCore::NetworkConnectorType, NetworkConnectorType,
    {VpcEgress, "VPC_EGRESS", "VPC egress connectivity"},
  )

  # Summary information about a single version of a network connector
  # returned by `ListNetworkConnectorVersions`. Each configuration update
  # creates a new immutable version; this shape describes one such version.
  # To retrieve the full configuration of a version, call
  # `GetNetworkConnector` with a version-qualified identifier.
  class NetworkConnectorVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unqualified ARN of the network connector that this version belongs
    # to.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The qualified ARN of this connector version, including the immutable
    # version suffix.
    member version_arn : ::String, "VersionArn", required: true

    # **Required.**
    # The name of the network connector.
    member name : ::String, "Name", required: true

    # **Required.**
    # The unique identifier of the network connector.
    member id : ::String, "Id", required: true

    # **Required.**
    # The version number of this connector version.
    member version : ::Int64, "Version", required: true

    # **Required.**
    # The current state of this connector version.
    member state : (AWS::LambdaCore::NetworkConnectorState | ::String), "State", converter: AWS::LambdaCore::Converters::NetworkConnectorState, required: true

    # A human-readable explanation of the current state, populated when the
    # state is `FAILED`.
    member state_reason : ::String, "StateReason"

    # A machine-readable code indicating the reason for the current state.
    # Use this for programmatic error handling.
    member state_reason_code : (AWS::LambdaCore::NetworkConnectorStateReasonCode | ::String), "StateReasonCode", converter: AWS::LambdaCore::Converters::NetworkConnectorStateReasonCode

    # The date and time when this connector version was last modified.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Configuration for a VPC egress network connector. Specifies the VPC
  # subnets, security groups, network protocol, and associated Lambda
  # compute resource types.
  class NetworkConnectorVpcEgressConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The IDs of the VPC subnets where Lambda provisions elastic network
    # interfaces (ENIs). Specify 1 to 16 subnets. All subnets must be in the
    # same VPC.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The IDs of the VPC security groups to attach to the ENIs. All security
    # groups must be in the same VPC as the subnets.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # The network protocol for the connector. Specify `IPv4` for IPv4-only
    # networking, or `DualStack` for both IPv4 and IPv6.
    member network_protocol : (AWS::LambdaCore::NetworkProtocol | ::String), "NetworkProtocol", converter: AWS::LambdaCore::Converters::NetworkProtocol

    # The types of Lambda compute resources that can use this connector.
    # Valid values are `MicroVm` and `WebFunction`. Specify exactly one
    # value.
    member associated_compute_resource_types : ::Array((AWS::LambdaCore::ComputeResourceType | ::String)), "AssociatedComputeResourceTypes", converter: ::JSON::ArrayConverter(AWS::LambdaCore::Converters::ComputeResourceType)

    # The Elastic IP configuration for the connector's ENIs. Specify
    # `ServiceManaged` to have Lambda assign a service-managed Elastic IP
    # address to each ENI. The operator role must allow
    # `ec2:AllocateAddress` and `ec2:AssociateAddress`.
    member elastic_ip_configuration : AWS::LambdaCore::ElasticIpConfiguration, "ElasticIpConfiguration"

    define_shape_methods
  end

  # The network protocol for a connector. `IPv4` enables IPv4-only
  # networking; `DualStack` enables both IPv4 and IPv6.
  ::AWS::Core.define_aws_enum(::AWS::LambdaCore::NetworkProtocol, NetworkProtocol,
    {IPv4, "IPv4", "IPv4"},
    {DualStack, "DualStack", "DualStack"},
  )

  # Describes a single OCI platform (CPU architecture and operating system)
  # available for a runtime version.
  class Platform
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The CPU architecture of the platform, for example x86_64 or arm64.
    member architecture : ::String, "Architecture", required: true

    # **Required.**
    # The operating system of the platform.
    member os : ::String, "Os", required: true

    # **Required.**
    # The content digest of the platform-specific image.
    member digest : ::String, "Digest", required: true

    define_shape_methods
  end

  struct ResourceConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The error message that describes the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request could not be completed due to a conflict with the current
  # state of the resource. For example, attempting to modify a resource that
  # is not in a state that permits the operation.
  class ResourceConflictException < ServiceError
    json_error ResourceConflictExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The error message that describes the exception.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource does not exist. Verify the identifier and Region.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  class RestoreRuntimeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the runtime to restore. When RuntimeVersion or
    # RuntimeAlias is specified, the runtime that owns the runtime version
    # or runtime alias to restore.
    member runtime_name : ::String, "RuntimeName", ignore_serialize: true, required: true, http: {location: :label, wire: "RuntimeName"}

    # Optional. Restores the named RuntimeVersion under RuntimeName.
    # Mutually exclusive with RuntimeAlias; supplying both is rejected with
    # InvalidParameterValueException.
    member runtime_version : ::String, "RuntimeVersion", ignore_serialize: true, http: {location: :query, wire: "RuntimeVersion"}

    # Optional. Restores the named RuntimeAlias under RuntimeName. Mutually
    # exclusive with RuntimeVersion; supplying both is rejected with
    # InvalidParameterValueException.
    member runtime_alias : ::String, "RuntimeAlias", ignore_serialize: true, http: {location: :query, wire: "RuntimeAlias"}

    define_shape_methods
  end

  class RestoreRuntimeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ARN of the runtime.
    member runtime_name : ::String, "RuntimeName", required: true

    # **Required.**
    # The fully qualified ARN of the resource that was restored (runtime,
    # version, or alias).
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The state of the restored resource, ACTIVE on success.
    member state : (AWS::LambdaCore::RuntimeState | ::String), "State", converter: AWS::LambdaCore::Converters::RuntimeState, required: true

    # **Required.**
    # The date and time when the restored resource was last modified.
    member last_modified : ::String, "LastModified", required: true

    # Echoed back only when the request supplied a RuntimeVersion qualifier.
    member runtime_version : ::String, "RuntimeVersion"

    # Echoed back only when the request supplied a RuntimeAlias qualifier.
    member runtime_alias : ::String, "RuntimeAlias"

    define_shape_methods
  end

  # Summary information about a runtime alias returned by
  # ListRuntimeAliases.
  class RuntimeAliasInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the runtime alias.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the runtime alias.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the runtime version the alias points to.
    member runtime_version : ::String, "RuntimeVersion", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the runtime version the alias points
    # to.
    member runtime_version_arn : ::String, "RuntimeVersionArn", required: true

    # **Required.**
    # The current state of the runtime alias.
    member state : (AWS::LambdaCore::RuntimeAliasState | ::String), "State", converter: AWS::LambdaCore::Converters::RuntimeAliasState, required: true

    # **Required.**
    # The date and time when the runtime alias was created.
    member created : ::String, "Created", required: true

    # **Required.**
    # The date and time when the runtime alias was last modified.
    member last_modified : ::String, "LastModified", required: true

    # Present only when State is PENDING_DELETION. The date and time at
    # which the runtime alias will be permanently deleted.
    member pending_deletion_at : ::String, "PendingDeletionAt"

    # A description of the runtime alias.
    member description : ::String, "Description"

    # The compatibility matrix of the runtime version the alias points to.
    member compatibility : AWS::LambdaCore::Compatibility, "Compatibility"

    # The lifecycle for the alias. By default, this is inherited from the
    # runtime lifecycle. Optionally, you can override the lifecycle
    # information at the alias level, if required.
    member release_lifecycle : AWS::LambdaCore::RuntimeReleaseLifecycle, "ReleaseLifecycle"

    define_shape_methods
  end

  # The state of a runtime alias.
  ::AWS::Core.define_aws_enum(::AWS::LambdaCore::RuntimeAliasState, RuntimeAliasState,
    {Creating, "CREATING", "The runtime alias is being created and is not yet available for use."},
    {Active, "ACTIVE", "The runtime alias is active and available for use."},
    {Updating, "UPDATING", "The runtime alias is being updated to point to a new runtime version."},
    {Deleting, "DELETING", "The runtime alias is being deleted."},
    {PendingDeletion, "PENDING_DELETION", "The runtime alias is scheduled for deletion. It can be restored to ACTIVE\nstate until the date and time specified in PendingDeletionAt. Function\ninvokes fail for functions using the alias, and functions cannot be\nassigned to the alias."},
  )

  # Supported CPU architecture for a runtime.
  ::AWS::Core.define_aws_enum(::AWS::LambdaCore::RuntimeArchitecture, RuntimeArchitecture,
    {X8664, "x86_64", "64-bit x86 architecture."},
    {Arm64, "arm64", "64-bit ARM architecture."},
  )

  # Summary information about a runtime returned by ListRuntimes.
  class RuntimeInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the runtime.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the runtime.
    member name : ::String, "Name", required: true

    # **Required.**
    # The date and time when the runtime was created.
    member created : ::String, "Created", required: true

    # **Required.**
    # The date and time when the runtime was last modified.
    member last_modified : ::String, "LastModified", required: true

    # The description of the runtime.
    member description : ::String, "Description"

    # The license information for the runtime.
    member license_info : ::String, "LicenseInfo"

    # The runtime lifecycle for the runtime. Used to schedule runtime
    # deprecation.
    member release_lifecycle : AWS::LambdaCore::RuntimeReleaseLifecycle, "ReleaseLifecycle"

    # The current state of the runtime.
    member state : (AWS::LambdaCore::RuntimeState | ::String), "State", converter: AWS::LambdaCore::Converters::RuntimeState

    # Present only when State is PENDING_DELETION. The date and time at
    # which the runtime will be permanently deleted.
    member pending_deletion_at : ::String, "PendingDeletionAt"

    define_shape_methods
  end

  # The runtime lifecycle for the runtime or alias. Optional. Used to
  # schedule runtime deprecation. Omitting or providing an empty object
  # removes the existing lifecycle.
  class RuntimeReleaseLifecycle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional, with no default applied. DEPRECATED requires a
    # DeprecationDate on or before today (UTC); PREVIEW and GA require a
    # later one, or none. Reads report DEPRECATED once DeprecationDate is
    # reached.
    member release_state : (AWS::LambdaCore::RuntimeReleaseState | ::String), "ReleaseState", converter: AWS::LambdaCore::Converters::RuntimeReleaseState

    # The date (UTC) on which the runtime or alias becomes deprecated.
    member deprecation_date : ::String, "DeprecationDate"

    # The date (UTC) on which creating new functions that use this runtime
    # or alias is blocked.
    member function_create_block_date : ::String, "FunctionCreateBlockDate"

    # The date (UTC) on which updating existing functions that use this
    # runtime or alias is blocked.
    member function_update_block_date : ::String, "FunctionUpdateBlockDate"

    define_shape_methods
  end

  # The release state declared by a runtime publisher for a runtime or
  # runtime alias.
  ::AWS::Core.define_aws_enum(::AWS::LambdaCore::RuntimeReleaseState, RuntimeReleaseState,
    {Preview, "PREVIEW", "The runtime is in preview and not generally available."},
    {Ga, "GA", "The runtime is generally available."},
    {Deprecated, "DEPRECATED", "The runtime is deprecated."},
  )

  # The state of the runtime. The state is automatically managed by the
  # service and indicates the current status of the runtime.
  ::AWS::Core.define_aws_enum(::AWS::LambdaCore::RuntimeState, RuntimeState,
    {Active, "ACTIVE", "The runtime is active and available for use."},
    {PendingDeletion, "PENDING_DELETION", "The runtime is scheduled for deletion. It can be restored to ACTIVE state\nuntil the date and time specified in PendingDeletionAt."},
    {Deleting, "DELETING", "The runtime is being deleted and can no longer be restored."},
    {Failed, "FAILED", "The runtime deletion failed to complete because the runtime's versions\nwere not removed in time. The runtime is no longer scheduled for deletion."},
  )

  # Summary information about a runtime version returned by
  # ListRuntimeVersions.
  class RuntimeVersionInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the runtime version.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the runtime version.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The resolved image URI of the runtime version.
    member resolved_uri : ::String, "ResolvedUri", required: true

    # **Required.**
    # The current state of the runtime version.
    member state : (AWS::LambdaCore::RuntimeVersionState | ::String), "State", converter: AWS::LambdaCore::Converters::RuntimeVersionState, required: true

    # **Required.**
    # The date and time when the runtime version was created.
    member created : ::String, "Created", required: true

    # **Required.**
    # The date and time when the runtime version was last modified.
    member last_modified : ::String, "LastModified", required: true

    # Present only when State is PENDING_DELETION. The date and time at
    # which the runtime version will be permanently deleted.
    member pending_deletion_at : ::String, "PendingDeletionAt"

    # The release notes associated with the runtime version.
    member release_notes : ::String, "ReleaseNotes"

    # The compatibility matrix of the runtime version.
    member compatibility : AWS::LambdaCore::Compatibility, "Compatibility"

    define_shape_methods
  end

  # The state of a runtime version.
  ::AWS::Core.define_aws_enum(::AWS::LambdaCore::RuntimeVersionState, RuntimeVersionState,
    {Creating, "CREATING", "The runtime version is being created."},
    {Active, "ACTIVE", "The runtime version is active and available for use."},
    {Failed, "FAILED", "The runtime version creation failed."},
    {Deleting, "DELETING", "The runtime version is being deleted"},
    {PendingDeletion, "PENDING_DELETION", "The runtime version is scheduled for deletion. It can be restored to\nACTIVE state until the date and time specified in PendingDeletionAt.\nFunction invokes fail for functions using the runtime version, and\nfunctions cannot be assigned to the runtime version."},
  )

  struct ServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The error message that describes the exception.
    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal service error occurred. Retry the request with exponential
  # backoff.
  class ServiceException < ServiceError
    json_error ServiceExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception type.
    member type_ : ::String, "Type"

    # The error message that describes the exception.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request would exceed a service quota for your account. Request a
  # quota increase or reduce the number of resources in use, then retry the
  # request.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LambdaCore::ThrottleReason, ThrottleReason,
    {ConcurrentInvocationLimitExceeded, "ConcurrentInvocationLimitExceeded", ""},
    {FunctionInvocationRateLimitExceeded, "FunctionInvocationRateLimitExceeded", ""},
    {ReservedFunctionConcurrentInvocationLimitExceeded, "ReservedFunctionConcurrentInvocationLimitExceeded", ""},
    {ReservedFunctionInvocationRateLimitExceeded, "ReservedFunctionInvocationRateLimitExceeded", ""},
    {CallerRateLimitExceeded, "CallerRateLimitExceeded", ""},
    {ConcurrentSnapshotCreateLimitExceeded, "ConcurrentSnapshotCreateLimitExceeded", ""},
  )

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of seconds to wait before retrying the request.
    member retry_after_seconds : ::String, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    # The exception type.
    member type_ : ::String, "Type"

    # The error message that describes the exception.
    member message : ::String, "message"

    # The reason for the throttling.
    member reason : (AWS::LambdaCore::ThrottleReason | ::String), "Reason", converter: AWS::LambdaCore::Converters::ThrottleReason

    define_shape_methods
  end

  # The request was throttled due to exceeding the allowed request rate.
  # Retry the request after a brief wait using exponential backoff.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message", http: true
  end

  class UpdateNetworkConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the network connector to update. You can specify the
    # connector ID, name, or full ARN.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # The updated network configuration for the connector. Provide the full
    # `VpcEgressConfiguration` including all subnet IDs and security group
    # IDs — this replaces the existing configuration.
    member configuration : AWS::LambdaCore::NetworkConnectorConfiguration::Type, "Configuration", converter: AWS::LambdaCore::NetworkConnectorConfiguration

    # The updated ARN of the IAM role that Lambda assumes to manage ENIs.
    # Use this to change the operator role without recreating the connector.
    member operator_role : ::String, "OperatorRole"

    # A unique, case-sensitive identifier to ensure idempotency of the
    # update request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateNetworkConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the network connector.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the network connector.
    member name : ::String, "Name", required: true

    # **Required.**
    # The unique identifier of the network connector.
    member id : ::String, "Id", required: true

    # The qualified ARN of the connector version resulting from this update,
    # including the immutable version suffix.
    member version_arn : ::String, "VersionArn"

    # The version number of the connector version resulting from this
    # update. A configuration change creates a new, incremented version; a
    # no-op update returns the current version number.
    member version : ::Int64, "Version"

    # The ARN of the IAM role that Lambda uses to manage the underlying ENI
    # resources for this connector.
    member operator_role : ::String, "OperatorRole"

    # The network configuration of the connector, including VPC subnets and
    # security groups.
    member configuration : AWS::LambdaCore::NetworkConnectorConfiguration::Type, "Configuration", converter: AWS::LambdaCore::NetworkConnectorConfiguration

    # The current state of the network connector.
    member state : (AWS::LambdaCore::NetworkConnectorState | ::String), "State", converter: AWS::LambdaCore::Converters::NetworkConnectorState

    # The status of this update operation (typically `InProgress`
    # immediately after the call).
    member last_update_status : (AWS::LambdaCore::NetworkConnectorLastUpdateStatus | ::String), "LastUpdateStatus", converter: AWS::LambdaCore::Converters::NetworkConnectorLastUpdateStatus

    # A human-readable explanation of the update status.
    member last_update_status_reason : ::String, "LastUpdateStatusReason"

    # The timestamp of this update.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class UpdateRuntimeAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the runtime.
    member runtime_name : ::String, "RuntimeName", ignore_serialize: true, required: true, http: {location: :label, wire: "RuntimeName"}

    # **Required.**
    # The name of the runtime alias to update.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # **Required.**
    # The name of the runtime version the alias should point to.
    member runtime_version : ::String, "RuntimeVersion", required: true

    # A description of the runtime alias.
    member description : ::String, "Description"

    # The lifecycle for the alias. By default, this is inherited from the
    # runtime lifecycle. Optionally, you can override the lifecycle
    # information at the alias level, if required. Omitting or providing an
    # empty object removes the existing lifecycle override.
    member release_lifecycle : AWS::LambdaCore::RuntimeReleaseLifecycle, "ReleaseLifecycle"

    define_shape_methods
  end

  class UpdateRuntimeAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the runtime.
    member runtime_name : ::String, "RuntimeName", required: true

    # **Required.**
    # The name of the runtime alias.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the runtime alias.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the runtime version the alias points to.
    member runtime_version : ::String, "RuntimeVersion", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the runtime version the alias points
    # to.
    member runtime_version_arn : ::String, "RuntimeVersionArn", required: true

    # **Required.**
    # The current state of the runtime alias.
    member state : (AWS::LambdaCore::RuntimeAliasState | ::String), "State", converter: AWS::LambdaCore::Converters::RuntimeAliasState, required: true

    # **Required.**
    # The date and time when the runtime alias was created.
    member created : ::String, "Created", required: true

    # **Required.**
    # The date and time when the runtime alias was last modified.
    member last_modified : ::String, "LastModified", required: true

    # A description of the runtime alias.
    member description : ::String, "Description"

    # The compatibility matrix of the runtime version the alias points to.
    member compatibility : AWS::LambdaCore::Compatibility, "Compatibility"

    # The runtime lifecycle for the alias. By default, this is inherited
    # from the runtime lifecycle. Optionally, you can override the lifecycle
    # information at the alias level, if required.
    member release_lifecycle : AWS::LambdaCore::RuntimeReleaseLifecycle, "ReleaseLifecycle"

    define_shape_methods
  end

  class UpdateRuntimeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the runtime to update.
    member runtime_name : ::String, "RuntimeName", ignore_serialize: true, required: true, http: {location: :label, wire: "RuntimeName"}

    # The updated description of the runtime.
    member description : ::String, "Description"

    # The updated license information for the runtime.
    member license_info : ::String, "LicenseInfo"

    # The runtime lifecycle for the runtime. Optional. Used to schedule
    # runtime deprecation. Omitting or providing an empty object removes the
    # existing lifecycle.
    member release_lifecycle : AWS::LambdaCore::RuntimeReleaseLifecycle, "ReleaseLifecycle"

    define_shape_methods
  end

  class UpdateRuntimeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the runtime.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the runtime.
    member name : ::String, "Name", required: true

    # **Required.**
    # The date and time when the runtime was created.
    member created : ::String, "Created", required: true

    # **Required.**
    # The date and time when the runtime was last modified.
    member last_modified : ::String, "LastModified", required: true

    # The description of the runtime.
    member description : ::String, "Description"

    # The license information for the runtime.
    member license_info : ::String, "LicenseInfo"

    # The runtime lifecycle for the runtime. Used to schedule runtime
    # deprecation.
    member release_lifecycle : AWS::LambdaCore::RuntimeReleaseLifecycle, "ReleaseLifecycle"

    define_shape_methods
  end

  class UpdateRuntimeVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ARN of the runtime.
    member runtime_name : ::String, "RuntimeName", ignore_serialize: true, required: true, http: {location: :label, wire: "RuntimeName"}

    # **Required.**
    # The name of the runtime version to update.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # **Required.**
    # The release notes to associate with the runtime version.
    member release_notes : ::String, "ReleaseNotes", required: true

    define_shape_methods
  end

  class UpdateRuntimeVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the runtime version.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the runtime version.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The resolved image URI of the runtime version.
    member resolved_uri : ::String, "ResolvedUri", required: true

    # **Required.**
    # The current state of the runtime version.
    member state : (AWS::LambdaCore::RuntimeVersionState | ::String), "State", converter: AWS::LambdaCore::Converters::RuntimeVersionState, required: true

    # **Required.**
    # The date and time when the runtime version was created.
    member created : ::String, "Created", required: true

    # **Required.**
    # The date and time when the runtime version was last modified.
    member last_modified : ::String, "LastModified", required: true

    # The release notes associated with the runtime version.
    member release_notes : ::String, "ReleaseNotes"

    # The platforms (architecture and OS combinations) available for the
    # runtime version.
    member platforms : ::Array(AWS::LambdaCore::Platform), "Platforms"

    # The compatibility matrix of the runtime version.
    member compatibility : AWS::LambdaCore::Compatibility, "Compatibility"

    define_shape_methods
  end
end
