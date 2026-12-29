require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Forecastquery
  # The forecast value for a specific date. Part of the Forecast object.
  class DataPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp of the specific forecast.
    member timestamp : ::String, "Timestamp"

    # The forecast value.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Provides information about a forecast. Returned as part of the
  # QueryForecast response.
  class Forecast
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The forecast.
    #
    # The *string* of the string-to-array map is one of the following
    # values:
    #
    # - p10
    # - p50
    # - p90
    #
    # The default setting is `["0.1", "0.5", "0.9"]`. Use the optional
    # `ForecastTypes` parameter of the
    # [CreateForecast](https://docs.aws.amazon.com/forecast/latest/dg/API_CreateForecast.html)
    # operation to change the values. The values will vary depending on how
    # this is set, with a minimum of `1` and a maximum of `5.`
    member predictions : ::Hash(::String, ::Array(AWS::Forecastquery::DataPoint)), "Predictions"

    define_shape_methods
  end

  struct InvalidInputExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The value is invalid or is too long.
  class InvalidInputException < ServiceError
    json_error InvalidInputExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The token is not valid. Tokens expire after 24 hours.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "Message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The limit on the number of requests per second has been exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class QueryForecastRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the forecast to query.
    member forecast_arn : ::String, "ForecastArn", required: true

    # The start date for the forecast. Specify the date using this format:
    # yyyy-MM-dd'T'HH:mm:ss (ISO 8601 format). For example,
    # 2015-01-01T08:00:00.
    member start_date : ::String, "StartDate"

    # The end date for the forecast. Specify the date using this format:
    # yyyy-MM-dd'T'HH:mm:ss (ISO 8601 format). For example,
    # 2015-01-01T20:00:00.
    member end_date : ::String, "EndDate"

    # **Required.**
    # The filtering criteria to apply when retrieving the forecast. For
    # example, to get the forecast for `client_21` in the electricity usage
    # dataset, specify the following:
    #
    # `{"item_id" : "client_21"}`
    #
    # To get the full forecast, use the
    # [CreateForecastExportJob](https://docs.aws.amazon.com/en_us/forecast/latest/dg/API_CreateForecastExportJob.html)
    # operation.
    member filters : ::Hash(::String, ::String), "Filters", required: true

    # If the result of the previous request was truncated, the response
    # includes a `NextToken`. To retrieve the next set of results, use the
    # token in the next request. Tokens expire after 24 hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class QueryForecastResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The forecast.
    member forecast : AWS::Forecastquery::Forecast, "Forecast"

    define_shape_methods
  end

  class QueryWhatIfForecastRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the what-if forecast to query.
    member what_if_forecast_arn : ::String, "WhatIfForecastArn", required: true

    # The start date for the what-if forecast. Specify the date using this
    # format: yyyy-MM-dd'T'HH:mm:ss (ISO 8601 format). For example,
    # 2015-01-01T08:00:00.
    member start_date : ::String, "StartDate"

    # The end date for the what-if forecast. Specify the date using this
    # format: yyyy-MM-dd'T'HH:mm:ss (ISO 8601 format). For example,
    # 2015-01-01T20:00:00.
    member end_date : ::String, "EndDate"

    # **Required.**
    # The filtering criteria to apply when retrieving the forecast. For
    # example, to get the forecast for `client_21` in the electricity usage
    # dataset, specify the following:
    #
    # `{"item_id" : "client_21"}`
    #
    # To get the full what-if forecast, use the
    # [CreateForecastExportJob](https://docs.aws.amazon.com/en_us/forecast/latest/dg/API_CreateWhatIfForecastExport.html)
    # operation.
    member filters : ::Hash(::String, ::String), "Filters", required: true

    # If the result of the previous request was truncated, the response
    # includes a `NextToken`. To retrieve the next set of results, use the
    # token in the next request. Tokens expire after 24 hours.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class QueryWhatIfForecastResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member forecast : AWS::Forecastquery::Forecast, "Forecast"

    define_shape_methods
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource is in use.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can't find that resource. Check the information that you've provided
  # and try again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end
end
