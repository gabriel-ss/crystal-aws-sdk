require "digest/crc32"
require "./pipeline"
require "../errors"

# DynamoDB's per-response CRC32 check. DynamoDB sends `X-Amz-Crc32` (decimal
# CRC32 of the JSON body) on success responses; it is not modeled as Smithy
# `httpChecksum`, so `ResponseChecksumMiddleware` doesn't cover it. Go and Ruby
# enable the same check by default.
#
# A mismatch raises `AWS::ChecksumMismatchError`, which `RetryMiddleware`
# treats as transient; the middleware therefore runs inside the retry loop.
# Error responses and streaming outputs are not checked.
class AWS::DynamoDbResponseCrc32Middleware < AWS::Middleware::Base
  HEADER_NAME = "X-Amz-Crc32"

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    response = next_call.call(context)
    return response unless response.success?
    return response if context.traits.response_streaming?
    expected = response.headers[HEADER_NAME]?
    return response if expected.nil? || expected.empty?
    body = response.body
    # Empty bodies are still checked: their CRC32 is 0.
    return response if body.nil?
    expected_u32 = expected.to_u32?(strict: true)
    if expected_u32.nil?
      # Unparseable header (e.g. from a proxy): treated as a mismatch.
      raise AWS::ChecksumMismatchError.new("CRC32", expected, "unparseable")
    end
    computed_u32 = ::Digest::CRC32.checksum(body)
    return response if computed_u32 == expected_u32
    raise AWS::ChecksumMismatchError.new("CRC32", expected_u32.to_s, computed_u32.to_s)
  end
end
