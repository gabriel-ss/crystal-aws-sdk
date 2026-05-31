require "uuid"
require "./pipeline"

# Stamps `amz-sdk-invocation-id` (per-operation UUID, stable across
# retries) and `amz-sdk-request` (`attempt=N; max=M`, 1-indexed), as the
# other AWS SDKs do. Must run inside the retry loop.
class AWS::SdkInvocationHeadersMiddleware < AWS::Middleware::Base
  # `max_retries` excludes the initial attempt; the header's `max` is `max_retries + 1`.
  def initialize(@max_retries : Int32)
  end

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    headers = context.request.headers
    # Kept on the context, not only the header: `clone_for_new_attempt`
    # rebuilds headers from the pre-attempt snapshot, so a header-only id
    # would be regenerated each retry. A caller-supplied header wins.
    context.invocation_id ||= headers["amz-sdk-invocation-id"]? || UUID.random.to_s
    headers["amz-sdk-invocation-id"] = context.invocation_id.not_nil!
    max_attempts = @max_retries + 1
    headers["amz-sdk-request"] = "attempt=#{context.attempt + 1}; max=#{max_attempts}"
    next_call.call(context)
  end
end
