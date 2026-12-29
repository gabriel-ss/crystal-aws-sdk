require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::WorkSpacesThinClient
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesThinClient::ApplyTimeOf, ApplyTimeOf,
    {Utc, "UTC", ""},
    {Device, "DEVICE", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The ID of the resource associated with the request.
    member resource_id : ::String, "resourceId"

    # The type of the resource associated with the request.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The requested operation would cause a conflict with the current state of
  # a service resource associated with the request. Resolve the conflict
  # before retrying this request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name for the environment.
    member name : ::String, "name"

    # **Required.**
    # The Amazon Resource Name (ARN) of the desktop to stream from Amazon
    # WorkSpaces, WorkSpaces Secure Browser, or AppStream 2.0.
    member desktop_arn : ::String, "desktopArn", required: true

    # The URL for the identity provider login (only for environments that
    # use AppStream 2.0).
    member desktop_endpoint : ::String, "desktopEndpoint"

    # An option to define if software updates should be applied within a
    # maintenance window.
    member software_set_update_schedule : (AWS::WorkSpacesThinClient::SoftwareSetUpdateSchedule | ::String), "softwareSetUpdateSchedule", converter: AWS::WorkSpacesThinClient::Converters::SoftwareSetUpdateSchedule

    # A specification for a time window to apply software updates.
    member maintenance_window : AWS::WorkSpacesThinClient::MaintenanceWindow, "maintenanceWindow"

    # An option to define which software updates to apply.
    member software_set_update_mode : (AWS::WorkSpacesThinClient::SoftwareSetUpdateMode | ::String), "softwareSetUpdateMode", converter: AWS::WorkSpacesThinClient::Converters::SoftwareSetUpdateMode

    # The ID of the software set to apply.
    member desired_software_set_id : ::String, "desiredSoftwareSetId"

    # The Amazon Resource Name (ARN) of the Key Management Service key to
    # use to encrypt the environment.
    member kms_key_arn : ::String, "kmsKeyArn"

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    # A map of the key-value pairs of the tag or tags to assign to the
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    # A map of the key-value pairs of the tag or tags to assign to the newly
    # created devices for this environment.
    member device_creation_tags : ::Hash(::String, ::String), "deviceCreationTags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", desktop_arn="
      @desktop_arn.inspect(io)
      io << ", desktop_endpoint="
      io << "[REDACTED]"
      io << ", software_set_update_schedule="
      @software_set_update_schedule.inspect(io)
      io << ", maintenance_window="
      @maintenance_window.inspect(io)
      io << ", software_set_update_mode="
      @software_set_update_mode.inspect(io)
      io << ", desired_software_set_id="
      @desired_software_set_id.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", device_creation_tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes an environment.
    member environment : AWS::WorkSpacesThinClient::EnvironmentSummary, "environment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesThinClient::DayOfWeek, DayOfWeek,
    {Monday, "MONDAY", ""},
    {Tuesday, "TUESDAY", ""},
    {Wednesday, "WEDNESDAY", ""},
    {Thursday, "THURSDAY", ""},
    {Friday, "FRIDAY", ""},
    {Saturday, "SATURDAY", ""},
    {Sunday, "SUNDAY", ""},
  )

  class DeleteDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the device to delete.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the environment to delete.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeregisterDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the device to deregister.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The desired new status for the device.
    member target_device_status : (AWS::WorkSpacesThinClient::TargetDeviceStatus | ::String), "targetDeviceStatus", converter: AWS::WorkSpacesThinClient::Converters::TargetDeviceStatus

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeregisterDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesThinClient::DesktopType, DesktopType,
    {Workspaces, "workspaces", ""},
    {Appstream, "appstream", ""},
    {WorkspacesWeb, "workspaces-web", ""},
  )

  # Describes a thin client device.
  class Device
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the device.
    member id : ::String, "id"

    # The hardware serial number of the device.
    member serial_number : ::String, "serialNumber"

    # The name of the device.
    member name : ::String, "name"

    # The model number of the device.
    member model : ::String, "model"

    # The ID of the environment the device is associated with.
    member environment_id : ::String, "environmentId"

    # The status of the device.
    member status : (AWS::WorkSpacesThinClient::DeviceStatus | ::String), "status", converter: AWS::WorkSpacesThinClient::Converters::DeviceStatus

    # The ID of the software set currently installed on the device.
    member current_software_set_id : ::String, "currentSoftwareSetId"

    # The version of the software set currently installed on the device.
    member current_software_set_version : ::String, "currentSoftwareSetVersion"

    # The ID of the software set which the device has been set to.
    member desired_software_set_id : ::String, "desiredSoftwareSetId"

    # The ID of the software set that is pending to be installed on the
    # device.
    member pending_software_set_id : ::String, "pendingSoftwareSetId"

    # The version of the software set that is pending to be installed on the
    # device.
    member pending_software_set_version : ::String, "pendingSoftwareSetVersion"

    # An option to define if software updates should be applied within a
    # maintenance window.
    member software_set_update_schedule : (AWS::WorkSpacesThinClient::SoftwareSetUpdateSchedule | ::String), "softwareSetUpdateSchedule", converter: AWS::WorkSpacesThinClient::Converters::SoftwareSetUpdateSchedule

    # Describes if the software currently installed on the device is a
    # supported version.
    member software_set_compliance_status : (AWS::WorkSpacesThinClient::DeviceSoftwareSetComplianceStatus | ::String), "softwareSetComplianceStatus", converter: AWS::WorkSpacesThinClient::Converters::DeviceSoftwareSetComplianceStatus

    # Describes if the device has a supported version of software installed.
    member software_set_update_status : (AWS::WorkSpacesThinClient::SoftwareSetUpdateStatus | ::String), "softwareSetUpdateStatus", converter: AWS::WorkSpacesThinClient::Converters::SoftwareSetUpdateStatus

    # The timestamp of the most recent session on the device.
    member last_connected_at : ::Time, "lastConnectedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of the most recent check-in of the device.
    member last_posture_at : ::Time, "lastPostureAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the device was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the device was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the device.
    member arn : ::String, "arn"

    # The Amazon Resource Name (ARN) of the Key Management Service key used
    # to encrypt the device.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The user ID of the most recent session on the device.
    member last_user_id : ::String, "lastUserId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", serial_number="
      @serial_number.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", model="
      @model.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", current_software_set_id="
      @current_software_set_id.inspect(io)
      io << ", current_software_set_version="
      @current_software_set_version.inspect(io)
      io << ", desired_software_set_id="
      @desired_software_set_id.inspect(io)
      io << ", pending_software_set_id="
      @pending_software_set_id.inspect(io)
      io << ", pending_software_set_version="
      @pending_software_set_version.inspect(io)
      io << ", software_set_update_schedule="
      @software_set_update_schedule.inspect(io)
      io << ", software_set_compliance_status="
      @software_set_compliance_status.inspect(io)
      io << ", software_set_update_status="
      @software_set_update_status.inspect(io)
      io << ", last_connected_at="
      @last_connected_at.inspect(io)
      io << ", last_posture_at="
      @last_posture_at.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", last_user_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesThinClient::DeviceSoftwareSetComplianceStatus, DeviceSoftwareSetComplianceStatus,
    {None, "NONE", ""},
    {Compliant, "COMPLIANT", ""},
    {NotCompliant, "NOT_COMPLIANT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesThinClient::DeviceStatus, DeviceStatus,
    {Registered, "REGISTERED", ""},
    {Deregistering, "DEREGISTERING", ""},
    {Deregistered, "DEREGISTERED", ""},
    {Archived, "ARCHIVED", ""},
  )

  # Describes a thin client device.
  class DeviceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the device.
    member id : ::String, "id"

    # The hardware serial number of the device.
    member serial_number : ::String, "serialNumber"

    # The name of the device.
    member name : ::String, "name"

    # The model number of the device.
    member model : ::String, "model"

    # The ID of the environment the device is associated with.
    member environment_id : ::String, "environmentId"

    # The status of the device.
    member status : (AWS::WorkSpacesThinClient::DeviceStatus | ::String), "status", converter: AWS::WorkSpacesThinClient::Converters::DeviceStatus

    # The ID of the software set currently installed on the device.
    member current_software_set_id : ::String, "currentSoftwareSetId"

    # The ID of the software set which the device has been set to.
    member desired_software_set_id : ::String, "desiredSoftwareSetId"

    # The ID of the software set that is pending to be installed on the
    # device.
    member pending_software_set_id : ::String, "pendingSoftwareSetId"

    # An option to define if software updates should be applied within a
    # maintenance window.
    member software_set_update_schedule : (AWS::WorkSpacesThinClient::SoftwareSetUpdateSchedule | ::String), "softwareSetUpdateSchedule", converter: AWS::WorkSpacesThinClient::Converters::SoftwareSetUpdateSchedule

    # The timestamp of the most recent session on the device.
    member last_connected_at : ::Time, "lastConnectedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of the most recent check-in of the device.
    member last_posture_at : ::Time, "lastPostureAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the device was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the device was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the device.
    member arn : ::String, "arn"

    # The user ID of the most recent session on the device.
    member last_user_id : ::String, "lastUserId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", serial_number="
      @serial_number.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", model="
      @model.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", current_software_set_id="
      @current_software_set_id.inspect(io)
      io << ", desired_software_set_id="
      @desired_software_set_id.inspect(io)
      io << ", pending_software_set_id="
      @pending_software_set_id.inspect(io)
      io << ", software_set_update_schedule="
      @software_set_update_schedule.inspect(io)
      io << ", last_connected_at="
      @last_connected_at.inspect(io)
      io << ", last_posture_at="
      @last_posture_at.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", last_user_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes an environment.
  class Environment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the environment.
    member id : ::String, "id"

    # The name of the environment.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the desktop to stream from Amazon
    # WorkSpaces, WorkSpaces Secure Browser, or AppStream 2.0.
    member desktop_arn : ::String, "desktopArn"

    # The URL for the identity provider login (only for environments that
    # use AppStream 2.0).
    member desktop_endpoint : ::String, "desktopEndpoint"

    # The type of streaming desktop for the environment.
    member desktop_type : (AWS::WorkSpacesThinClient::DesktopType | ::String), "desktopType", converter: AWS::WorkSpacesThinClient::Converters::DesktopType

    # The activation code to register a device to the environment.
    member activation_code : ::String, "activationCode"

    # The number of devices registered to the environment.
    member registered_devices_count : ::Int32, "registeredDevicesCount"

    # An option to define if software updates should be applied within a
    # maintenance window.
    member software_set_update_schedule : (AWS::WorkSpacesThinClient::SoftwareSetUpdateSchedule | ::String), "softwareSetUpdateSchedule", converter: AWS::WorkSpacesThinClient::Converters::SoftwareSetUpdateSchedule

    # A specification for a time window to apply software updates.
    member maintenance_window : AWS::WorkSpacesThinClient::MaintenanceWindow, "maintenanceWindow"

    # An option to define which software updates to apply.
    member software_set_update_mode : (AWS::WorkSpacesThinClient::SoftwareSetUpdateMode | ::String), "softwareSetUpdateMode", converter: AWS::WorkSpacesThinClient::Converters::SoftwareSetUpdateMode

    # The ID of the software set to apply.
    member desired_software_set_id : ::String, "desiredSoftwareSetId"

    # The ID of the software set that is pending to be installed.
    member pending_software_set_id : ::String, "pendingSoftwareSetId"

    # The version of the software set that is pending to be installed.
    member pending_software_set_version : ::String, "pendingSoftwareSetVersion"

    # Describes if the software currently installed on all devices in the
    # environment is a supported version.
    member software_set_compliance_status : (AWS::WorkSpacesThinClient::EnvironmentSoftwareSetComplianceStatus | ::String), "softwareSetComplianceStatus", converter: AWS::WorkSpacesThinClient::Converters::EnvironmentSoftwareSetComplianceStatus

    # The timestamp of when the environment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the device was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the environment.
    member arn : ::String, "arn"

    # The Amazon Resource Name (ARN) of the Key Management Service key used
    # to encrypt the environment.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The tag keys and optional values for the newly created devices for
    # this environment.
    member device_creation_tags : ::Hash(::String, ::String), "deviceCreationTags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", desktop_arn="
      @desktop_arn.inspect(io)
      io << ", desktop_endpoint="
      io << "[REDACTED]"
      io << ", desktop_type="
      @desktop_type.inspect(io)
      io << ", activation_code="
      io << "[REDACTED]"
      io << ", registered_devices_count="
      @registered_devices_count.inspect(io)
      io << ", software_set_update_schedule="
      @software_set_update_schedule.inspect(io)
      io << ", maintenance_window="
      @maintenance_window.inspect(io)
      io << ", software_set_update_mode="
      @software_set_update_mode.inspect(io)
      io << ", desired_software_set_id="
      @desired_software_set_id.inspect(io)
      io << ", pending_software_set_id="
      @pending_software_set_id.inspect(io)
      io << ", pending_software_set_version="
      @pending_software_set_version.inspect(io)
      io << ", software_set_compliance_status="
      @software_set_compliance_status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", device_creation_tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesThinClient::EnvironmentSoftwareSetComplianceStatus, EnvironmentSoftwareSetComplianceStatus,
    {NoRegisteredDevices, "NO_REGISTERED_DEVICES", ""},
    {Compliant, "COMPLIANT", ""},
    {NotCompliant, "NOT_COMPLIANT", ""},
  )

  # Describes an environment.
  class EnvironmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the environment.
    member id : ::String, "id"

    # The name of the environment.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the desktop to stream from Amazon
    # WorkSpaces, WorkSpaces Secure Browser, or AppStream 2.0.
    member desktop_arn : ::String, "desktopArn"

    # The URL for the identity provider login (only for environments that
    # use AppStream 2.0).
    member desktop_endpoint : ::String, "desktopEndpoint"

    # The type of streaming desktop for the environment.
    member desktop_type : (AWS::WorkSpacesThinClient::DesktopType | ::String), "desktopType", converter: AWS::WorkSpacesThinClient::Converters::DesktopType

    # The activation code to register a device to the environment.
    member activation_code : ::String, "activationCode"

    # An option to define if software updates should be applied within a
    # maintenance window.
    member software_set_update_schedule : (AWS::WorkSpacesThinClient::SoftwareSetUpdateSchedule | ::String), "softwareSetUpdateSchedule", converter: AWS::WorkSpacesThinClient::Converters::SoftwareSetUpdateSchedule

    # A specification for a time window to apply software updates.
    member maintenance_window : AWS::WorkSpacesThinClient::MaintenanceWindow, "maintenanceWindow"

    # An option to define which software updates to apply.
    member software_set_update_mode : (AWS::WorkSpacesThinClient::SoftwareSetUpdateMode | ::String), "softwareSetUpdateMode", converter: AWS::WorkSpacesThinClient::Converters::SoftwareSetUpdateMode

    # The ID of the software set to apply.
    member desired_software_set_id : ::String, "desiredSoftwareSetId"

    # The ID of the software set that is pending to be installed.
    member pending_software_set_id : ::String, "pendingSoftwareSetId"

    # The timestamp of when the environment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the device was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the environment.
    member arn : ::String, "arn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", desktop_arn="
      @desktop_arn.inspect(io)
      io << ", desktop_endpoint="
      io << "[REDACTED]"
      io << ", desktop_type="
      @desktop_type.inspect(io)
      io << ", activation_code="
      io << "[REDACTED]"
      io << ", software_set_update_schedule="
      @software_set_update_schedule.inspect(io)
      io << ", maintenance_window="
      @maintenance_window.inspect(io)
      io << ", software_set_update_mode="
      @software_set_update_mode.inspect(io)
      io << ", desired_software_set_id="
      @desired_software_set_id.inspect(io)
      io << ", pending_software_set_id="
      @pending_software_set_id.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ">"
    end
  end

  class GetDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the device for which to return information.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes an device.
    member device : AWS::WorkSpacesThinClient::Device, "device"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the environment for which to return information.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes an environment.
    member environment : AWS::WorkSpacesThinClient::Environment, "environment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetSoftwareSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the software set for which to return information.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetSoftwareSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes a software set.
    member software_set : AWS::WorkSpacesThinClient::SoftwareSet, "softwareSet"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member message : ::String, "message"

    # The number of seconds to wait before retrying the next request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The server encountered an internal error and is unable to complete the
  # request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  class ListDevicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListDevicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes devices.
    member devices : ::Array(AWS::WorkSpacesThinClient::DeviceSummary), "devices"

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " devices="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListEnvironmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListEnvironmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes environments.
    member environments : ::Array(AWS::WorkSpacesThinClient::EnvironmentSummary), "environments"

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environments="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListSoftwareSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListSoftwareSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes software sets.
    member software_sets : ::Array(AWS::WorkSpacesThinClient::SoftwareSetSummary), "softwareSets"

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which you want to
    # retrieve tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map of the key-value pairs for the tag or tags assigned to the
    # specified resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes the maintenance window for a thin client device.
  class MaintenanceWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An option to select the default or custom maintenance window.
    member type_ : (AWS::WorkSpacesThinClient::MaintenanceWindowType | ::String), "type", converter: AWS::WorkSpacesThinClient::Converters::MaintenanceWindowType, required: true

    # The hour for the maintenance window start (`00`-`23`).
    member start_time_hour : ::Int32, "startTimeHour"

    # The minutes past the hour for the maintenance window start
    # (`00`-`59`).
    member start_time_minute : ::Int32, "startTimeMinute"

    # The hour for the maintenance window end (`00`-`23`).
    member end_time_hour : ::Int32, "endTimeHour"

    # The minutes for the maintenance window end (`00`-`59`).
    member end_time_minute : ::Int32, "endTimeMinute"

    # The days of the week during which the maintenance window is open.
    member days_of_the_week : ::Array((AWS::WorkSpacesThinClient::DayOfWeek | ::String)), "daysOfTheWeek", converter: ::JSON::ArrayConverter(AWS::WorkSpacesThinClient::Converters::DayOfWeek)

    # The option to set the maintenance window during the device local time
    # or Universal Coordinated Time (UTC).
    member apply_time_of : (AWS::WorkSpacesThinClient::ApplyTimeOf | ::String), "applyTimeOf", converter: AWS::WorkSpacesThinClient::Converters::ApplyTimeOf

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesThinClient::MaintenanceWindowType, MaintenanceWindowType,
    {System, "SYSTEM", ""},
    {Custom, "CUSTOM", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The ID of the resource associated with the request.
    member resource_id : ::String, "resourceId"

    # The type of the resource associated with the request.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The resource specified in the request was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The ID of the resource that exceeds the service quota.
    member resource_id : ::String, "resourceId"

    # The type of the resource that exceeds the service quota.
    member resource_type : ::String, "resourceType"

    # The code for the service in [Service
    # Quotas](https://docs.aws.amazon.com/servicequotas/latest/userguide/intro.html).
    member service_code : ::String, "serviceCode"

    # The code for the quota in [Service
    # Quotas](https://docs.aws.amazon.com/servicequotas/latest/userguide/intro.html).
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # Your request exceeds a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Describes software.
  class Software
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the software component.
    member name : ::String, "name"

    # The version of the software component.
    member version : ::String, "version"

    define_shape_methods
  end

  # Describes a software set.
  class SoftwareSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the software set.
    member id : ::String, "id"

    # The version of the software set.
    member version : ::String, "version"

    # The timestamp of when the software set was released.
    member released_at : ::Time, "releasedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of the end of support for the software set.
    member supported_until : ::Time, "supportedUntil", converter: AWS::JSON::EpochSecondsConverter

    # An option to define if the software set has been validated.
    member validation_status : (AWS::WorkSpacesThinClient::SoftwareSetValidationStatus | ::String), "validationStatus", converter: AWS::WorkSpacesThinClient::Converters::SoftwareSetValidationStatus

    # A list of the software components in the software set.
    member software : ::Array(AWS::WorkSpacesThinClient::Software), "software"

    # The Amazon Resource Name (ARN) of the software set.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # Describes a software set.
  class SoftwareSetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the software set.
    member id : ::String, "id"

    # The version of the software set.
    member version : ::String, "version"

    # The timestamp of when the software set was released.
    member released_at : ::Time, "releasedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of the end of support for the software set.
    member supported_until : ::Time, "supportedUntil", converter: AWS::JSON::EpochSecondsConverter

    # An option to define if the software set has been validated.
    member validation_status : (AWS::WorkSpacesThinClient::SoftwareSetValidationStatus | ::String), "validationStatus", converter: AWS::WorkSpacesThinClient::Converters::SoftwareSetValidationStatus

    # The Amazon Resource Name (ARN) of the software set.
    member arn : ::String, "arn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesThinClient::SoftwareSetUpdateMode, SoftwareSetUpdateMode,
    {UseLatest, "USE_LATEST", ""},
    {UseDesired, "USE_DESIRED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesThinClient::SoftwareSetUpdateSchedule, SoftwareSetUpdateSchedule,
    {UseMaintenanceWindow, "USE_MAINTENANCE_WINDOW", ""},
    {ApplyImmediately, "APPLY_IMMEDIATELY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesThinClient::SoftwareSetUpdateStatus, SoftwareSetUpdateStatus,
    {Available, "AVAILABLE", ""},
    {InProgress, "IN_PROGRESS", ""},
    {UpToDate, "UP_TO_DATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesThinClient::SoftwareSetValidationStatus, SoftwareSetValidationStatus,
    {Validated, "VALIDATED", ""},
    {NotValidated, "NOT_VALIDATED", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A map of the key-value pairs of the tag or tags to assign to the
    # resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesThinClient::TargetDeviceStatus, TargetDeviceStatus,
    {Deregistered, "DEREGISTERED", ""},
    {Archived, "ARCHIVED", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member message : ::String, "message"

    # The code for the service in [Service
    # Quotas](https://docs.aws.amazon.com/servicequotas/latest/userguide/intro.html).
    member service_code : ::String, "serviceCode"

    # The code for the quota in [Service
    # Quotas](https://docs.aws.amazon.com/servicequotas/latest/userguide/intro.html).
    member quota_code : ::String, "quotaCode"

    # The number of seconds to wait before retrying the next request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to untag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The keys of the key-value pairs for the tag or tags you want to remove
    # from the specified resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tag_keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the device to update.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The name of the device to update.
    member name : ::String, "name"

    # The ID of the software set to apply.
    member desired_software_set_id : ::String, "desiredSoftwareSetId"

    # An option to define if software updates should be applied within a
    # maintenance window.
    member software_set_update_schedule : (AWS::WorkSpacesThinClient::SoftwareSetUpdateSchedule | ::String), "softwareSetUpdateSchedule", converter: AWS::WorkSpacesThinClient::Converters::SoftwareSetUpdateSchedule

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", desired_software_set_id="
      @desired_software_set_id.inspect(io)
      io << ", software_set_update_schedule="
      @software_set_update_schedule.inspect(io)
      io << ">"
    end
  end

  class UpdateDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes a device.
    member device : AWS::WorkSpacesThinClient::DeviceSummary, "device"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the environment to update.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The name of the environment to update.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the desktop to stream from Amazon
    # WorkSpaces, WorkSpaces Secure Browser, or AppStream 2.0.
    member desktop_arn : ::String, "desktopArn"

    # The URL for the identity provider login (only for environments that
    # use AppStream 2.0).
    member desktop_endpoint : ::String, "desktopEndpoint"

    # An option to define if software updates should be applied within a
    # maintenance window.
    member software_set_update_schedule : (AWS::WorkSpacesThinClient::SoftwareSetUpdateSchedule | ::String), "softwareSetUpdateSchedule", converter: AWS::WorkSpacesThinClient::Converters::SoftwareSetUpdateSchedule

    # A specification for a time window to apply software updates.
    member maintenance_window : AWS::WorkSpacesThinClient::MaintenanceWindow, "maintenanceWindow"

    # An option to define which software updates to apply.
    member software_set_update_mode : (AWS::WorkSpacesThinClient::SoftwareSetUpdateMode | ::String), "softwareSetUpdateMode", converter: AWS::WorkSpacesThinClient::Converters::SoftwareSetUpdateMode

    # The ID of the software set to apply.
    member desired_software_set_id : ::String, "desiredSoftwareSetId"

    # A map of the key-value pairs of the tag or tags to assign to the newly
    # created devices for this environment.
    member device_creation_tags : ::Hash(::String, ::String), "deviceCreationTags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", desktop_arn="
      @desktop_arn.inspect(io)
      io << ", desktop_endpoint="
      io << "[REDACTED]"
      io << ", software_set_update_schedule="
      @software_set_update_schedule.inspect(io)
      io << ", maintenance_window="
      @maintenance_window.inspect(io)
      io << ", software_set_update_mode="
      @software_set_update_mode.inspect(io)
      io << ", desired_software_set_id="
      @desired_software_set_id.inspect(io)
      io << ", device_creation_tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes an environment.
    member environment : AWS::WorkSpacesThinClient::EnvironmentSummary, "environment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSoftwareSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the software set to update.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # An option to define if the software set has been validated.
    member validation_status : (AWS::WorkSpacesThinClient::SoftwareSetValidationStatus | ::String), "validationStatus", converter: AWS::WorkSpacesThinClient::Converters::SoftwareSetValidationStatus, required: true

    define_shape_methods
  end

  class UpdateSoftwareSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The reason for the exception.
    member reason : (AWS::WorkSpacesThinClient::ValidationExceptionReason | ::String), "reason", converter: AWS::WorkSpacesThinClient::Converters::ValidationExceptionReason

    # A list of fields that didn't validate.
    member field_list : ::Array(AWS::WorkSpacesThinClient::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the specified constraints.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Describes a validation exception.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the exception.
    member name : ::String, "name", required: true

    # **Required.**
    # A message that describes the reason for the exception.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesThinClient::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )
end
