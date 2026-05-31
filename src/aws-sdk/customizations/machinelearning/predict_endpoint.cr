# MachineLearning `Predict` is sent to the model's realtime endpoint, given in
# the input's `predict_endpoint`, rather than the service endpoint. The
# generated `predict` is reopened because a middleware can't see input
# members.

class AWS::MachineLearning::Client
  def predict(input : PredictRequest) : PredictResponse
    input.validate! if @config.validate_input?
    # Endpoint-rule validation (FIPS / dual-stack) still applies with the
    # override.
    endpoint_params = ::AWS::MachineLearning::Client::EndpointParams.new(endpoint: input.predict_endpoint)
    response = exec("Predict", input.to_json, endpoint_params: endpoint_params, static_endpoint_params: ::AWS::MachineLearning::Client::EndpointParams.new)
    body = response.body
    return PredictResponse.from_json(body.empty? ? "{}" : body).tap(&.correct_required_defaults!) if response.success?
    case get_error_model(response, body)
    when "InternalServerException"      then raise InternalServerException.from_response(response, body)
    when "InvalidInputException"        then raise InvalidInputException.from_response(response, body)
    when "LimitExceededException"       then raise LimitExceededException.from_response(response, body)
    when "PredictorNotMountedException" then raise PredictorNotMountedException.from_response(response, body)
    when "ResourceNotFoundException"    then raise ResourceNotFoundException.from_response(response, body)
    else                                     raise ServiceError.from_response(response, body)
    end
  end
end
