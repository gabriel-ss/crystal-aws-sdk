require "../core/errors"

module AWS::ElasticLoadBalancingV2
  # Catch-all for any error not explicitly modeled in the Smithy spec
  # of the calling operation. Subclassed by every modeled error so
  # callers can rescue at either granularity.
  class ServiceError < AWS::ServiceError
    def self.from_envelope(env : AWS::QueryClient::ErrorEnvelope, status_code : ::Int32, raw_body : ::String? = nil) : self
      message = env.message || "HTTP #{status_code}"
      new(message,
        aws_error_code: env.code,
        aws_error_type: env.type,
        aws_request_id: env.request_id,
        http_status_code: status_code,
        raw_body: raw_body,
      )
    end
  end
end
