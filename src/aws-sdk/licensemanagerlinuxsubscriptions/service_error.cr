require "../core/errors"
require "../core/codecs/error_code_extractor"
require "../core/codecs/json_error_message"

module AWS::LicenseManagerLinuxSubscriptions
  # Catch-all for any error not explicitly modeled in the Smithy spec
  # of the calling operation. Subclassed by every modeled error so
  # callers can rescue at either granularity.
  class ServiceError < AWS::ServiceError
    def self.from_json(pull : ::JSON::PullParser) : self
      message = nil
      pull.read_object do |key|
        if key.in?({"message", "Message"})
          message = String.new(pull)
        else
          pull.skip
        end
      end
      new(message)
    end

    def self.from_response(response : ::HTTP::Client::Response, body : String) : self
      message = ::AWS::Core::JsonErrorMessage.extract(body, modeled_key: "message")
      message ||= "HTTP #{response.status_code} #{response.status.description}"
      new(message,
        aws_error_code: AWS::Core::ErrorCodeExtractor.from_response(response, body),
        aws_request_id: response.headers["x-amzn-requestid"]? || response.headers["x-amz-request-id"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end
  end
end
