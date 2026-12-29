require "../core/errors"
require "../core/codecs/restxml_error_dispatch"

module AWS::RestXmlProtocol
  # Catch-all for any error not explicitly modeled in the Smithy spec
  # of the calling operation. Subclassed by every modeled error so
  # callers can rescue at either granularity.
  class ServiceError < AWS::ServiceError
    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      code = AWS::Core::RestXmlErrorDispatch.code_from(body)
      message = AWS::Core::RestXmlErrorDispatch.message_from(body)
      message ||= "HTTP #{response.status_code} #{response.status.description}"
      new(message,
        aws_error_code: code,
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end
  end
end
