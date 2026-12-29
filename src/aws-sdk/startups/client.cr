require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::Startups
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("Startups", "startups", config, sdk_id: "Startups")
    end

    private RETRYABLE_ERRORS_GETSPENDSUMMARY  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSPENDSUMMARY = ::Set(::String){"ThrottlingException"}
    # A startup-centric summary of the key spend metrics for your account
    cbor_operation get_spend_summary, "GetSpendSummary", nil, ::AWS::Startups::GetSpendSummaryResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSPENDSUMMARY, throttling_error_codes: THROTTLING_ERRORS_GETSPENDSUMMARY}

    OPERATIONS = {
      {name: :get_spend_summary, input: ::Nil, output: GetSpendSummaryResponse, kind: :unit_input},
    }
  end
end
