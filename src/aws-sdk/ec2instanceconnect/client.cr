require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::EC2InstanceConnect
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSEC2InstanceConnectService", "ec2-instance-connect", "1.1", config, sdk_id: "EC2 Instance Connect")
    end

    # Pushes an SSH public key to the specified EC2 instance. The key
    # remains for 60 seconds, which gives you 60 seconds to establish a
    # serial console connection to the instance using SSH. For more
    # information, see [EC2 Serial
    # Console](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-serial-console.html)
    # in the *Amazon EC2 User Guide*.
    json_operation send_serial_console_ssh_public_key, "SendSerialConsoleSSHPublicKey", ::AWS::EC2InstanceConnect::SendSerialConsoleSSHPublicKeyRequest, ::AWS::EC2InstanceConnect::SendSerialConsoleSSHPublicKeyResponse,
      errors: [AuthException, EC2InstanceNotFoundException, EC2InstanceStateInvalidException, EC2InstanceTypeInvalidException, EC2InstanceUnavailableException, InvalidArgsException, SerialConsoleAccessDisabledException, SerialConsoleSessionLimitExceededException, SerialConsoleSessionUnavailableException, SerialConsoleSessionUnsupportedException, ServiceException, ThrottlingException]

    # Pushes an SSH public key to the specified EC2 instance for use by the
    # specified user. The key remains for 60 seconds. For more information,
    # see [Connect to your Linux instance using EC2 Instance
    # Connect](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Connect-using-EC2-Instance-Connect.html)
    # in the *Amazon EC2 User Guide*.
    json_operation send_ssh_public_key, "SendSSHPublicKey", ::AWS::EC2InstanceConnect::SendSSHPublicKeyRequest, ::AWS::EC2InstanceConnect::SendSSHPublicKeyResponse,
      errors: [AuthException, EC2InstanceNotFoundException, EC2InstanceStateInvalidException, EC2InstanceUnavailableException, InvalidArgsException, ServiceException, ThrottlingException]

    OPERATIONS = {
      {name: :send_serial_console_ssh_public_key, input: SendSerialConsoleSSHPublicKeyRequest, output: SendSerialConsoleSSHPublicKeyResponse, kind: :request},
      {name: :send_ssh_public_key, input: SendSSHPublicKeyRequest, output: SendSSHPublicKeyResponse, kind: :request},
    }
  end
end
