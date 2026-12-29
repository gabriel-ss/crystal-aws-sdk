require "../core/errors"
require "../core/codecs/cbor_errors"

module AWS::PartnerCentralRevenueMeasurement
  # Catch-all for any error not explicitly modeled in the Smithy spec
  # of the calling operation. Subclassed by every modeled error so
  # callers can rescue at either granularity.
  class ServiceError < AWS::ServiceError
    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      message = ::AWS::Core::CBOR.error_fields(body)[:message]
      message ||= "HTTP #{response.status_code} #{response.status.description}"
      new(message,
        aws_error_code: ::AWS::Core::CBOR.error_code(response, body),
        aws_request_id: response.headers["x-amzn-requestid"]? || response.headers["x-amz-request-id"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end
  end
end
