require "./pipeline"
require "../user_agent"

# Sets the SDK's `User-Agent` unless the request already has one, so calls are
# attributed in CloudTrail. `X-Amz-User-Agent` is not sent. Runs before signing
# and outside the retry loop.
class AWS::UserAgentMiddleware < AWS::Middleware::Base
  HEADER_VALUE = ::AWS::Core::USER_AGENT

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    context.request.headers["User-Agent"] ||= HEADER_VALUE
    next_call.call(context)
  end
end
