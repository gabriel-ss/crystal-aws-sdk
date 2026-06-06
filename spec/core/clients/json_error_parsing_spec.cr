require "../../spec_helper"
require "../../../src/aws-sdk/core/clients/json_error_parsing"

# `get_error_model` delegates to `ErrorCodeExtractor.from_response`, whose
# precedence rules error_code_extractor_spec covers.

# Exposes the private `get_error_model`.
private class ExposedParser
  include AWS::JSONErrorParsing

  def parse(response : ::HTTP::Client::Response) : ::String?
    get_error_model(response, response.body)
  end
end

describe AWS::JSONErrorParsing do
  {
    "ServiceBusy:http://internal.amazon.com/coral/throttle/" => "drops the `:<url>` suffix of X-Amzn-Errortype",
    "smithy.api#ServiceBusy"                                 => "strips the namespace prefix of X-Amzn-Errortype",
  }.each do |header, title|
    it title do
      response = ::HTTP::Client::Response.new(400, headers: ::HTTP::Headers{"X-Amzn-Errortype" => header})
      ExposedParser.new.parse(response).should eq("ServiceBusy")
    end
  end
end
