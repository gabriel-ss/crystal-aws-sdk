require "./pipeline"
require "../bearer_signer"

# Bearer-token signing, installed instead of `SigningMiddleware` for
# bearer-auth services. Runs per attempt and purges the previous
# attempt's `Authorization` before signing.
class AWS::BearerSigningMiddleware < AWS::Middleware::Base
  # Headers this middleware writes. Purged before each attempt.
  BEARER_HEADERS = {"Authorization"}

  @signer : ::AWS::Core::BearerSigner

  def initialize(@signer : ::AWS::Core::BearerSigner)
  end

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    context.request.headers["Host"] ||= ::AWS::Core::SigV4Signer.canonical_host(context.endpoint)
    if context.traits.unsigned?
      # Op-level `@auth: []`: send no Authorization.
      BEARER_HEADERS.each { |name| context.request.headers.delete(name) }
      return next_call.call(context)
    end
    BEARER_HEADERS.each { |name| context.request.headers.delete(name) }
    @signer.sign(context.request, context.endpoint)
    next_call.call(context)
  end
end
