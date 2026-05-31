require "json"

# Error-code extraction for JSON-based AWS protocols (restJson1, awsJson1.x).
# XML envelopes are handled by `RestXmlErrorDispatch.code_from`.
module AWS::Core::ErrorCodeExtractor
  extend self

  # The response's error code, in priority order:
  #
  #   1. `x-amzn-query-error` (`<QueryErrorCode>;<Fault>`): awsQueryCompatible
  #      services keep their legacy query codes here, and the trait requires
  #      it to win.
  #   2. `X-Amzn-Errortype`.
  #   3. The JSON body's `code` or `__type` field.
  #
  # nil when no header is set and the body is empty or unparseable.
  def from_response(response : ::HTTP::Client::Response, body : ::String) : ::String?
    if code = from_headers(response.headers)
      return code
    end
    from_json_body(body) unless body.empty?
  end

  # Retry uses the same header precedence before choosing a body decoder.
  def from_headers(headers : ::HTTP::Headers) : ::String?
    if raw = headers["x-amzn-query-error"]?
      code = raw.split(';', 2).first.strip
      return normalize(code) unless code.empty?
    end
    headers["X-Amzn-Errortype"]?.presence.try { |header| normalize(header) }
  end

  # nil for non-JSON bodies (e.g. HTML from a proxy).
  def from_json_body(body : ::String) : ::String?
    pull = ::JSON::PullParser.new(body)
    # When both keys appear `code` wins, as in Go's `GetErrorInfo`: some
    # services put the shape ID in `__type` and the exception name in `code`.
    type_raw : ::String? = nil
    code_raw : ::String? = nil
    pull.read_object do |key|
      # Only `__type` and `code`, case-insensitively. A bare `type` key
      # (`{"Type":"Sender",...}`) is not an error code. Non-string values are
      # skipped so the other key can still apply.
      case key.downcase
      when "__type"
        if pull.kind.string?
          type_raw = pull.read_string
        else
          pull.skip
        end
      when "code"
        if pull.kind.string?
          code_raw = pull.read_string
        else
          pull.skip
        end
      else
        pull.skip
      end
    end
    raw = code_raw || type_raw
    raw.try { |found| normalize(found) }
  rescue ::JSON::ParseException
    nil
  end

  # restJson1 error-code sanitization: keep what precedes the first `:`, then
  # what follows the first `#`
  # (https://smithy.io/2.0/aws/protocols/aws-restjson1-protocol.html#operation-error-serialization).
  # `com.amazonaws.dynamodb#ResourceNotFoundException` -> `ResourceNotFoundException`.
  def normalize(raw : ::String) : ::String
    raw.split(':', 2).first.split('#', 2).last
  end
end
