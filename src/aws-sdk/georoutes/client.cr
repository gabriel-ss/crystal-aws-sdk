require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::GeoRoutes
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "geo-routes", sdk_id: "Geo Routes")
    end

    private RETRYABLE_ERRORS_CALCULATEISOLINES    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CALCULATEROUTEMATRIX = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CALCULATEROUTES      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_OPTIMIZEWAYPOINTS    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_SNAPTOROADS          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # Calculates areas that can be reached within specified time or distance
    # thresholds from a given point. For example, you can use this operation
    # to determine the area within a 30-minute drive of a store location,
    # find neighborhoods within walking distance of a school, or identify
    # delivery zones based on drive time.
    #
    # Isolines (also known as isochrones for time-based calculations) are
    # useful for various applications including:
    #
    # - Service area visualization - Show customers the area you can serve
    #   within promised delivery times
    # - Site selection - Analyze potential business locations based on
    #   population within travel distance
    # - Site selection - Determine areas that can be reached within
    #   specified response times
    #
    # **Note:**
    #
    # Route preferences such as avoiding toll roads or ferries are treated
    # as preferences rather than absolute restrictions. If a viable route
    # cannot be calculated while honoring all preferences, some may be
    # ignored.
    #
    # For more information, see [Calculate
    # isolines](https://docs.aws.amazon.com/location/latest/developerguide/calculate-isolines.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation calculate_isolines, "CalculateIsolines", ::AWS::GeoRoutes::CalculateIsolinesRequest, ::AWS::GeoRoutes::CalculateIsolinesResponse, "POST", "/v2/isolines", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CALCULATEISOLINES}

    # Use `CalculateRouteMatrix` to compute results for all pairs of Origins
    # to Destinations. Each row corresponds to one entry in Origins. Each
    # entry in the row corresponds to the route from that entry in Origins
    # to an entry in Destinations positions.
    #
    # For more information, see [Calculate route
    # matrix](https://docs.aws.amazon.com/location/latest/developerguide/calculate-route-matrix.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation calculate_route_matrix, "CalculateRouteMatrix", ::AWS::GeoRoutes::CalculateRouteMatrixRequest, ::AWS::GeoRoutes::CalculateRouteMatrixResponse, "POST", "/v2/route-matrix", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CALCULATEROUTEMATRIX}

    # `CalculateRoutes` computes routes given the following required
    # parameters: `Origin` and `Destination`.
    #
    # For more information, see [Calculate
    # routes](https://docs.aws.amazon.com/location/latest/developerguide/calculate-routes.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation calculate_routes, "CalculateRoutes", ::AWS::GeoRoutes::CalculateRoutesRequest, ::AWS::GeoRoutes::CalculateRoutesResponse, "POST", "/v2/routes", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CALCULATEROUTES}

    # `OptimizeWaypoints` calculates the optimal order to travel between a
    # set of waypoints to minimize either the travel time or the distance
    # travelled during the journey, based on road network restrictions and
    # the traffic pattern data.
    #
    # For more information, see [Optimize
    # waypoints](https://docs.aws.amazon.com/location/latest/developerguide/actions-optimize-waypoints.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation optimize_waypoints, "OptimizeWaypoints", ::AWS::GeoRoutes::OptimizeWaypointsRequest, ::AWS::GeoRoutes::OptimizeWaypointsResponse, "POST", "/v2/optimize-waypoints", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_OPTIMIZEWAYPOINTS}

    # `SnapToRoads` matches GPS trace to roads most likely traveled on.
    #
    # For more information, see [Snap to
    # Roads](https://docs.aws.amazon.com/location/latest/developerguide/snap-to-roads.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation snap_to_roads, "SnapToRoads", ::AWS::GeoRoutes::SnapToRoadsRequest, ::AWS::GeoRoutes::SnapToRoadsResponse, "POST", "/v2/snap-to-roads", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SNAPTOROADS}

    OPERATIONS = {
      {name: :calculate_isolines, input: CalculateIsolinesRequest, output: CalculateIsolinesResponse, kind: :request},
      {name: :calculate_route_matrix, input: CalculateRouteMatrixRequest, output: CalculateRouteMatrixResponse, kind: :request},
      {name: :calculate_routes, input: CalculateRoutesRequest, output: CalculateRoutesResponse, kind: :request},
      {name: :optimize_waypoints, input: OptimizeWaypointsRequest, output: OptimizeWaypointsResponse, kind: :request},
      {name: :snap_to_roads, input: SnapToRoadsRequest, output: SnapToRoadsResponse, kind: :request},
    }
  end
end
