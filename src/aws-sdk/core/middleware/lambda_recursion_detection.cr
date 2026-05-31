require "./pipeline"

# Copies Lambda's `_X_AMZN_TRACE_ID` into `X-Amzn-Trace-Id`, which Lambda
# uses to detect recursive invocation loops (as Go, JS and Ruby do by default).
# Applies only when `AWS_LAMBDA_FUNCTION_NAME` is set, the trace id is
# non-empty, and the request has no `X-Amzn-Trace-Id` yet (a caller or modeled
# member wins). Runs before signing so the header is signed.
class AWS::LambdaRecursionDetectionMiddleware < AWS::Middleware::Base
  TRACE_ID_HEADER  = "X-Amzn-Trace-Id"
  LAMBDA_FN_ENV    = "AWS_LAMBDA_FUNCTION_NAME"
  LAMBDA_TRACE_ENV = "_X_AMZN_TRACE_ID"
  # Header values must be visible ASCII; a trace id with other bytes is dropped
  # rather than encoded (Go percent-encodes instead).
  private VISIBLE_ASCII_RANGE = 0x21_u8..0x7E_u8

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    stamp_trace_id(context.request.headers)
    next_call.call(context)
  end

  private def stamp_trace_id(headers : ::HTTP::Headers) : Nil
    return if headers.has_key?(TRACE_ID_HEADER)
    return if ENV[LAMBDA_FN_ENV]?.nil?
    trace_id = ENV[LAMBDA_TRACE_ENV]?
    return if trace_id.nil? || trace_id.empty?
    return unless visible_ascii?(trace_id)
    headers[TRACE_ID_HEADER] = trace_id
  end

  private def visible_ascii?(value : String) : Bool
    value.each_byte do |b|
      return false unless VISIBLE_ASCII_RANGE.includes?(b)
    end
    true
  end
end
