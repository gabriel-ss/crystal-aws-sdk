require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::EC2InstanceConnect
  struct AuthExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Either your AWS credentials are not valid or you do not have access to
  # the EC2 instance.
  class AuthException < ServiceError
    json_error AuthExceptionPayload, message: message, message_key: "Message"
  end

  struct EC2InstanceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified instance was not found.
  class EC2InstanceNotFoundException < ServiceError
    json_error EC2InstanceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct EC2InstanceStateInvalidExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Unable to connect because the instance is not in a valid state.
  # Connecting to a stopped or terminated instance is not supported. If the
  # instance is stopped, start your instance, and try to connect again.
  class EC2InstanceStateInvalidException < ServiceError
    json_error EC2InstanceStateInvalidExceptionPayload, message: message, message_key: "Message"
  end

  struct EC2InstanceTypeInvalidExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The instance type is not supported for connecting via the serial
  # console. Only Nitro instance types are currently supported.
  class EC2InstanceTypeInvalidException < ServiceError
    json_error EC2InstanceTypeInvalidExceptionPayload, message: message, message_key: "Message"
  end

  struct EC2InstanceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The instance is currently unavailable. Wait a few minutes and try again.
  class EC2InstanceUnavailableException < ServiceError
    json_error EC2InstanceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidArgsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # One of the parameters is not valid.
  class InvalidArgsException < ServiceError
    json_error InvalidArgsExceptionPayload, message: message, message_key: "Message"
  end

  class SendSSHPublicKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the EC2 instance.
    member instance_id : ::String, "InstanceId", required: true

    # **Required.**
    # The OS user on the EC2 instance for whom the key can be used to
    # authenticate.
    member instance_os_user : ::String, "InstanceOSUser", required: true

    # **Required.**
    # The public key material. To use the public key, you must have the
    # matching private key.
    member ssh_public_key : ::String, "SSHPublicKey", required: true

    # The Availability Zone in which the EC2 instance was launched.
    member availability_zone : ::String, "AvailabilityZone"

    define_shape_methods
  end

  class SendSSHPublicKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the request. Please provide this ID when contacting AWS
    # Support for assistance.
    member request_id : ::String, "RequestId"

    # Is true if the request succeeds and an error otherwise.
    member success : ::Bool, "Success", default: false

    define_shape_methods
  end

  class SendSerialConsoleSSHPublicKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the EC2 instance.
    member instance_id : ::String, "InstanceId", required: true

    # The serial port of the EC2 instance. Currently only port 0 is
    # supported.
    #
    # Default: 0
    member serial_port : ::Int32, "SerialPort"

    # **Required.**
    # The public key material. To use the public key, you must have the
    # matching private key. For information about the supported key formats
    # and lengths, see [Requirements for key
    # pairs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-key-pairs.html#how-to-generate-your-own-key-and-import-it-to-aws)
    # in the *Amazon EC2 User Guide*.
    member ssh_public_key : ::String, "SSHPublicKey", required: true

    define_shape_methods
  end

  class SendSerialConsoleSSHPublicKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the request. Please provide this ID when contacting AWS
    # Support for assistance.
    member request_id : ::String, "RequestId"

    # Is true if the request succeeds and an error otherwise.
    member success : ::Bool, "Success", default: false

    define_shape_methods
  end

  struct SerialConsoleAccessDisabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Your account is not authorized to use the EC2 Serial Console. To
  # authorize your account, run the EnableSerialConsoleAccess API. For more
  # information, see
  # [EnableSerialConsoleAccess](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_EnableSerialConsoleAccess.html)
  # in the *Amazon EC2 API Reference*.
  class SerialConsoleAccessDisabledException < ServiceError
    json_error SerialConsoleAccessDisabledExceptionPayload, message: message, message_key: "Message"
  end

  struct SerialConsoleSessionLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The instance currently has 1 active serial console session. Only 1
  # session is supported at a time.
  class SerialConsoleSessionLimitExceededException < ServiceError
    json_error SerialConsoleSessionLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct SerialConsoleSessionUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Unable to start a serial console session. Please try again.
  class SerialConsoleSessionUnavailableException < ServiceError
    json_error SerialConsoleSessionUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  struct SerialConsoleSessionUnsupportedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Your instance's BIOS version is unsupported for serial console
  # connection. Reboot your instance to update its BIOS, and then try again
  # to connect.
  class SerialConsoleSessionUnsupportedException < ServiceError
    json_error SerialConsoleSessionUnsupportedExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service encountered an error. Follow the instructions in the error
  # message and try again.
  class ServiceException < ServiceError
    json_error ServiceExceptionPayload, message: message, message_key: "Message"
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requests were made too frequently and have been throttled. Wait a
  # while and try again. To increase the limit on your request frequency,
  # contact AWS Support.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end
end
