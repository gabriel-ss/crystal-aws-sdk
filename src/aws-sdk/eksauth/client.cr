require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::EKSAuth
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("eks-auth", config, sdk_id: "EKS Auth")
    end

    # The Amazon EKS Auth API and the `AssumeRoleForPodIdentity` action are
    # only used by the EKS Pod Identity Agent.
    #
    # We recommend that applications use the Amazon Web Services SDKs to
    # connect to Amazon Web Services services; if credentials from an EKS
    # Pod Identity association are available in the pod, the latest versions
    # of the SDKs use them automatically.
    rest_operation assume_role_for_pod_identity, "AssumeRoleForPodIdentity", ::AWS::EKSAuth::AssumeRoleForPodIdentityRequest, ::AWS::EKSAuth::AssumeRoleForPodIdentityResponse, "POST", "/clusters/{clusterName}/assume-role-for-pod-identity", path_shape: "AssumeRoleForPodIdentityRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ExpiredTokenException, InternalServerException, InvalidParameterException, InvalidRequestException, InvalidTokenException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    OPERATIONS = {
      {name: :assume_role_for_pod_identity, input: AssumeRoleForPodIdentityRequest, output: AssumeRoleForPodIdentityResponse, kind: :request},
    }
  end
end
