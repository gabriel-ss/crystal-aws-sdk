require "./pipeline"

# API Gateway rejects requests without `Accept: application/json` (Smithy
# API Gateway customizations), and the header isn't modeled per operation.
# A caller-supplied `Accept` wins.
class AWS::ApiGatewayAcceptMiddleware < AWS::Middleware::Base
  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> ::HTTP::Client::Response) : ::HTTP::Client::Response
    context.request.headers["Accept"] ||= "application/json"
    next_call.call(context)
  end
end
