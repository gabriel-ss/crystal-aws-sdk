require "http/client"
require "../codecs/error_code_extractor"

module AWS::JSONErrorParsing
  # `body` is the buffered error payload. Precedence: `x-amzn-query-error`,
  # then `X-Amzn-Errortype`, then the JSON body.
  private def get_error_model(response : HTTP::Client::Response, body : String)
    AWS::Core::ErrorCodeExtractor.from_response(response, body)
  end
end
