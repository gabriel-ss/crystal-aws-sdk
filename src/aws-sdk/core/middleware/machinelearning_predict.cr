require "./pipeline"
require "json"

# MachineLearning `Predict` customization (Smithy MachineLearning
# customizations): the request goes to `input.PredictEndpoint`, not the
# service endpoint. The field stays in the body. Like Go's
# `AddPredictEndpointMiddleware`. Other operations pass through.
class AWS::MachineLearningPredictMiddleware < AWS::Middleware::Base
  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> ::HTTP::Client::Response) : ::HTTP::Client::Response
    return next_call.call(context) unless context.operation == "Predict"
    apply_predict_endpoint(context)
    next_call.call(context)
  end

  # Reads `PredictEndpoint` from the awsJson1.1 body without consuming it
  # and routes the request there. Overrides a caller-set `endpoint_url`.
  private def apply_predict_endpoint(context : AWS::Middleware::Context) : Nil
    body = context.request.body
    raw = case body
          when ::IO::Memory then ::String.new(body.to_slice[body.pos..])
          when ::String     then body
          when ::Bytes      then ::String.new(body)
          end
    return if raw.nil? || raw.empty?
    parsed = ::JSON.parse(raw).as_h?
    return if parsed.nil?
    predict_endpoint = parsed["PredictEndpoint"]?.try(&.as_s?)
    return if predict_endpoint.nil? || predict_endpoint.empty?

    new_endpoint = ::URI.parse(predict_endpoint)
    # The value should be a full URI; a bare host gets `https://`.
    if new_endpoint.scheme.nil? || new_endpoint.scheme.try(&.empty?)
      new_endpoint = ::URI.parse("https://#{predict_endpoint}")
    end
    context.endpoint = new_endpoint
    # The endpoint's path is applied by `EndpointPathPrefixMiddleware`;
    # setting `request.path` here too would double it.


  rescue ::JSON::ParseException
    # Malformed body: leave the endpoint alone; the service reports the error.
  end
end
