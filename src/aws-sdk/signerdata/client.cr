require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SignerData
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("data-signer", config, signing_name: "signer", sdk_id: "Signer Data")
    end

    # Retrieves the revocation status for a signed artifact by checking if
    # the signing profile, job, or certificate has been revoked.
    rest_operation get_revocation_status, "GetRevocationStatus", ::AWS::SignerData::GetRevocationStatusRequest, ::AWS::SignerData::GetRevocationStatusResponse, "GET", "/revocations",
      errors: [AccessDeniedException, InternalServiceErrorException, TooManyRequestsException, ValidationException]

    OPERATIONS = {
      {name: :get_revocation_status, input: GetRevocationStatusRequest, output: GetRevocationStatusResponse, kind: :request},
    }
  end
end
