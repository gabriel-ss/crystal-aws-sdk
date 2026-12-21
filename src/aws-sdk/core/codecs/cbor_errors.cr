require "http/client"
require "./cbor"
require "./error_code_extractor"

module AWS::Core::CBOR
  # An RPC v2 CBOR error's code: for a query-compatible service the
  # legacy code from `x-amzn-query-error`, otherwise the shape ID in the
  # body's `__type`, without its namespace. `X-Amzn-ErrorType` and a
  # body `code` field are ignored, as the protocol requires
  # (https://smithy.io/2.0/additional-specs/protocols/smithy-rpc-v2-cbor.html#operation-error-serialization).
  def self.error_code(response : ::HTTP::Client::Response, body : ::String) : ::String?
    if raw = response.headers["x-amzn-query-error"]?
      code = raw.split(';', 2).first.strip
      return ErrorCodeExtractor.normalize(code) unless code.empty?
    end
    error_fields(body)[:type].try { |type| ErrorCodeExtractor.normalize(type) }
  end

  # The `__type` and message of an error body, either nil when the body
  # isn't a CBOR map or lacks them. A malformed body is handled from the
  # HTTP status alone, as the protocol requires.
  def self.error_fields(body : ::String) : NamedTuple(type: ::String?, message: ::String?)
    return {type: nil, message: nil} if body.empty?
    value = Decoder.new(body).read_any
    return {type: nil, message: nil} unless value.is_a?(::Hash)
    type = value["__type"]?.as?(::String)
    message = (value["message"]? || value["Message"]?).as?(::String)
    {type: type, message: message}
  rescue Error
    {type: nil, message: nil}
  end

  # A modeled error's payload from its body; an empty or malformed body
  # gives an empty payload, so the error is still raised as its type.
  def self.error_payload(type : T.class, body : ::String) : T forall T
    return T.new if body.empty?
    T.from_cbor(body)
  rescue Error
    T.new
  end
end
