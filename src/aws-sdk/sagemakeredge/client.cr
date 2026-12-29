require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SagemakerEdge
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("edge.sagemaker", config, signing_name: "sagemaker", sdk_id: "Sagemaker Edge")
    end

    # Use to get the active deployments from a device.
    rest_operation get_deployments, "GetDeployments", ::AWS::SagemakerEdge::GetDeploymentsRequest, ::AWS::SagemakerEdge::GetDeploymentsResponse, "POST", "/GetDeployments",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException]

    # Use to check if a device is registered with SageMaker Edge Manager.
    rest_operation get_device_registration, "GetDeviceRegistration", ::AWS::SagemakerEdge::GetDeviceRegistrationRequest, ::AWS::SagemakerEdge::GetDeviceRegistrationResponse, "POST", "/GetDeviceRegistration",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException]

    # Use to get the current status of devices registered on SageMaker Edge
    # Manager.
    rest_operation send_heartbeat, "SendHeartbeat", ::AWS::SagemakerEdge::SendHeartbeatRequest, nil, "POST", "/SendHeartbeat", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException]

    OPERATIONS = {
      {name: :get_deployments, input: GetDeploymentsRequest, output: GetDeploymentsResponse, kind: :request},
      {name: :get_device_registration, input: GetDeviceRegistrationRequest, output: GetDeviceRegistrationResponse, kind: :request},
      {name: :send_heartbeat, input: SendHeartbeatRequest, output: Nil, kind: :request},
    }
  end
end
