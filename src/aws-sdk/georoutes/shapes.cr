require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::GeoRoutes
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  class CalculateIsolinesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables special road types or features that should be considered for
    # routing even if they might be restricted by default for the selected
    # travel mode. These include high-occupancy vehicle and toll lanes.
    member allow : AWS::GeoRoutes::IsolineAllowOptions, "Allow"

    # Determine areas from which `Destination` can be reached by this time,
    # taking into account predicted traffic conditions and working backward
    # to account for congestion patterns. This attribute cannot be used
    # together with `DepartureTime` or `DepartNow`. Specified as an ISO-8601
    # timestamp with timezone offset.
    #
    # Time format: `YYYY-MM-DDThh:mm:ss.sssZ |
    # YYYY-MM-DDThh:mm:ss.sss+hh:mm`
    #
    # Examples:
    #
    # `2020-04-22T17:57:24Z`
    #
    # `2020-04-22T17:57:24+02:00`
    member arrival_time : ::String, "ArrivalTime"

    # Specifies road types, features, or areas to avoid (if possible) when
    # calculating reachable areas. These are treated as preferences rather
    # than strict constraints—if a route cannot be calculated without
    # using an avoided feature, that avoidance preference may be ignored.
    member avoid : AWS::GeoRoutes::IsolineAvoidanceOptions, "Avoid"

    # When true, uses the current time as the departure time and takes
    # current traffic conditions into account. This attribute cannot be used
    # together with `DepartureTime` or `ArrivalTime`.
    member depart_now : ::Bool, "DepartNow"

    # Determine areas that can be reached when departing at this time,
    # taking into account predicted traffic conditions. This attribute
    # cannot be used together with `ArrivalTime` or `DepartNow`. Specified
    # as an ISO-8601 timestamp with timezone offset.
    #
    # Time format:`YYYY-MM-DDThh:mm:ss.sssZ | YYYY-MM-DDThh:mm:ss.sss+hh:mm`
    #
    # Examples:
    #
    # `2020-04-22T17:57:24Z`
    #
    # `2020-04-22T17:57:24+02:00`
    member departure_time : ::String, "DepartureTime"

    # An optional destination point, specified as `[longitude, latitude]`
    # coordinates. When provided, the service calculates areas from which
    # this destination can be reached within the specified thresholds. This
    # reverses the usual isoline calculation to show areas that could reach
    # your location, rather than areas you could reach from your location.
    # Either `Origin` or `Destination` must be provided.
    member destination : ::Array(::Float64), "Destination", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Options that control how the destination point is matched to the road
    # network and how routes can approach it. These options help improve
    # travel time accuracy by accounting for real-world access to the
    # destination.
    member destination_options : AWS::GeoRoutes::IsolineDestinationOptions, "DestinationOptions"

    # The format of the returned IsolineGeometry.
    #
    # Default value:`FlexiblePolyline`
    member isoline_geometry_format : (AWS::GeoRoutes::GeometryFormat | ::String), "IsolineGeometryFormat", converter: AWS::GeoRoutes::Converters::GeometryFormat

    # Controls the detail level of the generated isolines. Higher
    # granularity produces smoother shapes but requires more processing time
    # and results in larger responses.
    member isoline_granularity : AWS::GeoRoutes::IsolineGranularityOptions, "IsolineGranularity"

    # An Amazon Location Service API Key with access to this action. If
    # omitted, the request must be signed using Signature Version 4.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    # Controls the trade-off between calculation speed and isoline
    # precision. Choose `FastCalculation` for quicker results with less
    # detail, `AccurateCalculation` for more precise results, or
    # `BalancedCalculation` for a middle ground.
    #
    # Default value: `BalancedCalculation`
    member optimize_isoline_for : (AWS::GeoRoutes::IsolineOptimizationObjective | ::String), "OptimizeIsolineFor", converter: AWS::GeoRoutes::Converters::IsolineOptimizationObjective

    # Determines whether routes prioritize shortest travel time
    # (`FastestRoute`) or shortest physical distance (`ShortestRoute`) when
    # calculating reachable areas.
    #
    # Default value: `FastestRoute`
    member optimize_routing_for : (AWS::GeoRoutes::RoutingObjective | ::String), "OptimizeRoutingFor", converter: AWS::GeoRoutes::Converters::RoutingObjective

    # The starting point for isoline calculations, specified as `[longitude,
    # latitude]` coordinates. For example, this could be a store location,
    # service center, or any point from which you want to calculate
    # reachable areas. Either `Origin` or `Destination` must be provided.
    member origin : ::Array(::Float64), "Origin", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Options that control how the origin point is matched to the road
    # network and how routes can depart from it. These options help improve
    # travel time accuracy by accounting for real-world access from the
    # origin.
    member origin_options : AWS::GeoRoutes::IsolineOriginOptions, "OriginOptions"

    # **Required.**
    # The distance or time thresholds used to determine reachable areas. You
    # can specify up to five thresholds (which all must be the same type) to
    # calculate multiple isolines in a single request. For example, to
    # determine the areas that are reachable within 10 and 20 minutes of the
    # origin, specify time thresholds of 600 and 1200 seconds.
    #
    # You incur a calculation charge for each threshold. Using a large
    # number of thresholds in a request can lead to unexpected charges. For
    # more information, see [Routes
    # pricing](https://docs.aws.amazon.com/location/latest/developerguide/routes-pricing.html)
    # in the *Amazon Location Service Developer Guide*.
    member thresholds : AWS::GeoRoutes::IsolineThresholds, "Thresholds", required: true

    # Configures how real-time and historical traffic data affects isoline
    # calculations. Traffic patterns can significantly impact reachable
    # areas, especially during peak hours.
    member traffic : AWS::GeoRoutes::IsolineTrafficOptions, "Traffic"

    # The mode of transportation to use for calculations. This affects which
    # road types or features can be used, estimated speed, and the traffic
    # levels that are applied.
    #
    # - `Car`—Standard passenger vehicle routing using roads accessible to
    #   cars
    # - `Pedestrian`—Walking routes using pedestrian paths, sidewalks, and
    #   crossings
    # - `Scooter`—Light two-wheeled vehicle routing using roads and paths
    #   accessible to scooters
    # - `Truck`—Commercial truck routing considering vehicle dimensions,
    #   weight restrictions, and hazardous material regulations
    #
    # **Note:**
    #
    # The mode `Scooter` also applies to motorcycles; set this to `Scooter`
    # when calculating isolines for motorcycles.
    #
    # Default value: `Car`
    member travel_mode : (AWS::GeoRoutes::IsolineTravelMode | ::String), "TravelMode", converter: AWS::GeoRoutes::Converters::IsolineTravelMode

    # Additional attributes that refine how reachable areas are calculated
    # based on specific vehicle characteristics. These options help produce
    # more accurate results by accounting for real-world constraints and
    # capabilities.
    #
    # For example:
    #
    # - For trucks (`Truck`), specify dimensions, weight limits, and
    #   hazardous cargo restrictions to ensure isolines only include roads
    #   that can physically and legally accommodate the vehicle
    # - For cars (`Car`), set maximum speed capabilities or indicate
    #   high-occupancy vehicle eligibility to better estimate reachable
    #   areas
    # - For scooters (`Scooter`), specify engine type and speed limitations
    #   to more accurately model their travel capabilities
    #
    # Without these options, calculations use default assumptions that may
    # not match your specific use case.
    member travel_mode_options : AWS::GeoRoutes::IsolineTravelModeOptions, "TravelModeOptions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " allow="
      io << "[REDACTED]"
      io << ", arrival_time="
      io << "[REDACTED]"
      io << ", avoid="
      io << "[REDACTED]"
      io << ", depart_now="
      io << "[REDACTED]"
      io << ", departure_time="
      io << "[REDACTED]"
      io << ", destination="
      io << "[REDACTED]"
      io << ", destination_options="
      io << "[REDACTED]"
      io << ", isoline_geometry_format="
      @isoline_geometry_format.inspect(io)
      io << ", isoline_granularity="
      io << "[REDACTED]"
      io << ", key="
      io << "[REDACTED]"
      io << ", optimize_isoline_for="
      @optimize_isoline_for.inspect(io)
      io << ", optimize_routing_for="
      @optimize_routing_for.inspect(io)
      io << ", origin="
      io << "[REDACTED]"
      io << ", origin_options="
      io << "[REDACTED]"
      io << ", thresholds="
      io << "[REDACTED]"
      io << ", traffic="
      io << "[REDACTED]"
      io << ", travel_mode="
      @travel_mode.inspect(io)
      io << ", travel_mode_options="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CalculateIsolinesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The format of the returned geometries, matching the format specified
    # in the request. Either `FlexiblePolyline` for compact encoding or
    # `Simple` for GeoJSON-compatible coordinates.
    #
    # Default value:`FlexiblePolyline`
    member isoline_geometry_format : (AWS::GeoRoutes::GeometryFormat | ::String), "IsolineGeometryFormat", converter: AWS::GeoRoutes::Converters::GeometryFormat, required: true

    # **Required.**
    # Reachable areas, or isolines, for each threshold specified in the
    # request.
    member isolines : ::Array(AWS::GeoRoutes::Isoline), "Isolines", required: true

    # **Required.**
    # The pricing bucket applied to this calculation. Different buckets
    # apply based on the travel mode and thresholds used.
    member pricing_bucket : ::String, "PricingBucket", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-geo-pricing-bucket"}

    # Time of arrival at the destination, used for traffic calculations.
    # This attribute is returned only if the `Destination` and `ArrivalTime`
    # attributes were provided in the request.
    #
    # Time format: `YYYY-MM-DDThh:mm:ss.sssZ |
    # YYYY-MM-DDThh:mm:ss.sss+hh:mm`
    #
    # Examples:
    #
    # `2020-04-22T17:57:24Z`
    #
    # `2020-04-22T17:57:24+02:00`
    member arrival_time : ::String, "ArrivalTime"

    # Time of departure from the origin, used for traffic calculations. This
    # attribute is returned when `Origin` was provided in the request and
    # either a specific departure time was requested (`DepartureTime`) or
    # `DepartNow` was set to true.
    #
    # Time format: `YYYY-MM-DDThh:mm:ss.sssZ |
    # YYYY-MM-DDThh:mm:ss.sss+hh:mm`
    #
    # Examples:
    #
    # `2020-04-22T17:57:24Z`
    #
    # `2020-04-22T17:57:24+02:00`
    member departure_time : ::String, "DepartureTime"

    # The actual point on the road network used for calculations, which may
    # differ from the requested destination if `Destination` was not
    # directly on a road.
    member snapped_destination : ::Array(::Float64), "SnappedDestination", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # The actual point on the road network used for calculations, which may
    # differ from the requested origin if `Origin` was not directly on a
    # road.
    member snapped_origin : ::Array(::Float64), "SnappedOrigin", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " isoline_geometry_format="
      @isoline_geometry_format.inspect(io)
      io << ", isolines="
      io << "[REDACTED]"
      io << ", pricing_bucket="
      @pricing_bucket.inspect(io)
      io << ", arrival_time="
      io << "[REDACTED]"
      io << ", departure_time="
      io << "[REDACTED]"
      io << ", snapped_destination="
      io << "[REDACTED]"
      io << ", snapped_origin="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CalculateRouteMatrixRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Features that are allowed while calculating a route.
    member allow : AWS::GeoRoutes::RouteMatrixAllowOptions, "Allow"

    # Features that are avoided while calculating a route. Avoidance is on a
    # best-case basis. If an avoidance can't be satisfied for a particular
    # case, it violates the avoidance and the returned response produces a
    # notice for the violation. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # `TollRoads`, `Ferries`, and `ControlledAccessHighways`.
    member avoid : AWS::GeoRoutes::RouteMatrixAvoidanceOptions, "Avoid"

    # Uses the current time as the time of departure.
    member depart_now : ::Bool, "DepartNow"

    # Time of departure from the origin.
    #
    # Time format:`YYYY-MM-DDThh:mm:ss.sssZ | YYYY-MM-DDThh:mm:ss.sss+hh:mm`
    #
    # Examples:
    #
    # `2020-04-22T17:57:24Z`
    #
    # `2020-04-22T17:57:24+02:00`
    member departure_time : ::String, "DepartureTime"

    # **Required.**
    # List of destinations for the route in World Geodetic System (WGS 84)
    # format: [longitude, latitude].
    #
    # **Note:**
    #
    # Route calculations are billed for each origin and destination pair. If
    # you use a large matrix of origins and destinations, your costs will
    # increase accordingly. For more information, see [Routes
    # pricing](https://docs.aws.amazon.com/location/latest/developerguide/routes-pricing.html)
    # in the *Amazon Location Service Developer Guide*.
    #
    # The maximum number of destinations depends on the routing boundary
    # configuration:
    #
    # - With `RoutingBoundary.Geometry` set: maximum 500 destinations
    # - With `RoutingBoundary.Unbounded` set to `true`: maximum 100
    #   destinations
    # - For
    #   [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    #   customers in `ap-southeast-1` and `ap-southeast-5`: maximum 350
    #   destinations
    #
    # The total matrix size (origins × destinations) must not exceed:
    #
    # - With `RoutingBoundary.Geometry`: 160,000
    # - With `RoutingBoundary.Unbounded`: 100
    # - For
    #   [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    #   customers in `ap-southeast-1` and `ap-southeast-5`: 122,500
    member destinations : ::Array(AWS::GeoRoutes::RouteMatrixDestination), "Destinations", required: true

    # Features to be strictly excluded while calculating the route. Not
    # supported in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member exclude : AWS::GeoRoutes::RouteMatrixExclusionOptions, "Exclude"

    # Optional: The API key to be used for authorization. Either an API key
    # or valid SigV4 signature must be provided when making a request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    # Controls the trade-off between finding the shortest travel time
    # (`FastestRoute`) and the shortest distance (`ShortestRoute`) when
    # calculating reachable areas.
    #
    # Default value: `FastestRoute`
    member optimize_routing_for : (AWS::GeoRoutes::RoutingObjective | ::String), "OptimizeRoutingFor", converter: AWS::GeoRoutes::Converters::RoutingObjective

    # **Required.**
    # List of origins for the route in World Geodetic System (WGS 84)
    # format: [longitude, latitude].
    #
    # **Note:**
    #
    # Route calculations are billed for each origin and destination pair.
    # Using a large amount of Origins in a request can lead you to incur
    # unexpected charges. For more information, see [Routes
    # pricing](https://docs.aws.amazon.com/location/latest/developerguide/routes-pricing.html)
    # in the *Amazon Location Service Developer Guide*.
    #
    # The maximum number of origins depends on the routing boundary
    # configuration:
    #
    # - With `RoutingBoundary.Geometry` set: maximum 500 origins
    # - With `RoutingBoundary.Unbounded` set to `true`: maximum 15 origins
    # - For
    #   [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    #   customers in `ap-southeast-1` and `ap-southeast-5`: maximum 350
    #   origins
    #
    # The total matrix size (origins × destinations) must not exceed:
    #
    # - With `RoutingBoundary.Geometry`: 160,000
    # - With `RoutingBoundary.Unbounded`: 100
    # - For
    #   [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    #   customers in `ap-southeast-1` and `ap-southeast-5`: 122,500
    member origins : ::Array(AWS::GeoRoutes::RouteMatrixOrigin), "Origins", required: true

    # Boundary within which the matrix is to be calculated. All data,
    # origins and destinations outside the boundary are considered invalid.
    # For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # `Unbounded` set to `true`.
    #
    # Default value: `Unbounded set to true`
    #
    # **Note:**
    #
    # When `AutoCircle` is set in the request, the response routing boundary
    # will return `Circle` derived from the `AutoCircle` settings.
    member routing_boundary : AWS::GeoRoutes::RouteMatrixBoundary, "RoutingBoundary"

    # Traffic related options. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member traffic : AWS::GeoRoutes::RouteMatrixTrafficOptions, "Traffic"

    # Specifies the mode of transport when calculating a route. Used in
    # estimating the speed of travel and road compatibility. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # `Car`, `Pedestrian`, and `Scooter`.
    #
    # Default value: `Car`
    member travel_mode : (AWS::GeoRoutes::RouteMatrixTravelMode | ::String), "TravelMode", converter: AWS::GeoRoutes::Converters::RouteMatrixTravelMode

    # Travel mode related options for the provided travel mode. Not
    # supported in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member travel_mode_options : AWS::GeoRoutes::RouteMatrixTravelModeOptions, "TravelModeOptions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " allow="
      io << "[REDACTED]"
      io << ", avoid="
      io << "[REDACTED]"
      io << ", depart_now="
      io << "[REDACTED]"
      io << ", departure_time="
      io << "[REDACTED]"
      io << ", destinations="
      io << "[REDACTED]"
      io << ", exclude="
      io << "[REDACTED]"
      io << ", key="
      io << "[REDACTED]"
      io << ", optimize_routing_for="
      @optimize_routing_for.inspect(io)
      io << ", origins="
      io << "[REDACTED]"
      io << ", routing_boundary="
      io << "[REDACTED]"
      io << ", traffic="
      io << "[REDACTED]"
      io << ", travel_mode="
      @travel_mode.inspect(io)
      io << ", travel_mode_options="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CalculateRouteMatrixResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The count of error results in the route matrix. If this number is 0,
    # all routes were calculated successfully.
    member error_count : ::Int32, "ErrorCount", required: true

    # **Required.**
    # The pricing bucket for which the query is charged at.
    member pricing_bucket : ::String, "PricingBucket", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-geo-pricing-bucket"}

    # **Required.**
    # The calculated route matrix containing the results for all pairs of
    # Origins to Destination positions. Each row corresponds to one entry in
    # Origins. Each entry in the row corresponds to the route from that
    # entry in Origins to an entry in Destination positions.
    member route_matrix : ::Array(::Array(AWS::GeoRoutes::RouteMatrixEntry)), "RouteMatrix", required: true

    # **Required.**
    # Boundary within which the matrix is to be calculated. All data,
    # origins and destinations outside the boundary are considered invalid.
    #
    # **Note:**
    #
    # When `AutoCircle` is set in the request, the response routing boundary
    # will return `Circle` derived from the `AutoCircle` settings.
    member routing_boundary : AWS::GeoRoutes::RouteMatrixBoundary, "RoutingBoundary", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error_count="
      @error_count.inspect(io)
      io << ", pricing_bucket="
      @pricing_bucket.inspect(io)
      io << ", route_matrix="
      io << "[REDACTED]"
      io << ", routing_boundary="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CalculateRoutesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Features that are allowed while calculating a route. Not supported in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member allow : AWS::GeoRoutes::RouteAllowOptions, "Allow"

    # Time of arrival at the destination. Not supported in `ap-southeast-1`
    # and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # Time format:`YYYY-MM-DDThh:mm:ss.sssZ | YYYY-MM-DDThh:mm:ss.sss+hh:mm`
    #
    # Examples:
    #
    # `2020-04-22T17:57:24Z`
    #
    # `2020-04-22T17:57:24+02:00`
    member arrival_time : ::String, "ArrivalTime"

    # Features that are avoided while calculating a route. Avoidance is on a
    # best-case basis. If an avoidance can't be satisfied for a particular
    # case, it violates the avoidance and the returned response produces a
    # notice for the violation. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # `ControlledAccessHighways`, `Ferries`, and `TollRoads`
    member avoid : AWS::GeoRoutes::RouteAvoidanceOptions, "Avoid"

    # Uses the current time as the time of departure.
    member depart_now : ::Bool, "DepartNow"

    # Time of departure from the origin.
    #
    # Time format:`YYYY-MM-DDThh:mm:ss.sssZ | YYYY-MM-DDThh:mm:ss.sss+hh:mm`
    #
    # Examples:
    #
    # `2020-04-22T17:57:24Z`
    #
    # `2020-04-22T17:57:24+02:00`
    member departure_time : ::String, "DepartureTime"

    # **Required.**
    # The final position for the route. In the World Geodetic System (WGS
    # 84) format: `[longitude, latitude]`.
    member destination : ::Array(::Float64), "Destination", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # Destination related options. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member destination_options : AWS::GeoRoutes::RouteDestinationOptions, "DestinationOptions"

    # Driver related options. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member driver : AWS::GeoRoutes::RouteDriverOptions, "Driver"

    # Features to be strictly excluded while calculating the route. Not
    # supported in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member exclude : AWS::GeoRoutes::RouteExclusionOptions, "Exclude"

    # Measurement system to be used for instructions within steps in the
    # response.
    member instructions_measurement_system : (AWS::GeoRoutes::MeasurementSystem | ::String), "InstructionsMeasurementSystem", converter: AWS::GeoRoutes::Converters::MeasurementSystem

    # Optional: The API key to be used for authorization. Either an API key
    # or valid SigV4 signature must be provided when making a request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    # List of languages for instructions within steps in the response. Not
    # supported in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # **Note:**
    #
    # Instructions in the requested language are returned only if they are
    # available.
    member languages : ::Array(::String), "Languages"

    # A list of optional additional parameters such as timezone that can be
    # requested for each result. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # `PassThroughWaypoints`, `Summary`, and `TravelStepInstructions`
    #
    # - `Elevation`: Retrieves the elevation information for each location.
    # - `Incidents`: Provides information on traffic incidents along the
    #   route.
    # - `PassThroughWaypoints`: Indicates waypoints that are passed through
    #   without stopping.
    # - `Summary`: Returns a summary of the route, including distance and
    #   duration.
    # - `Tolls`: Supplies toll cost information along the route.
    # - `TravelStepInstructions`: Provides step-by-step instructions for
    #   travel along the route.
    # - `TruckRoadTypes`: Returns information about road types suitable for
    #   trucks.
    # - `TypicalDuration`: Gives typical travel duration based on historical
    #   data.
    # - `Zones`: Specifies the time zone information for each waypoint.
    member leg_additional_features : ::Array((AWS::GeoRoutes::RouteLegAdditionalFeature | ::String)), "LegAdditionalFeatures", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteLegAdditionalFeature)

    # Specifies the format of the geometry returned for each leg of the
    # route. You can choose between two different geometry encoding formats.
    #
    # `FlexiblePolyline`: A compact and precise encoding format for the leg
    # geometry. For more information on the format, see the GitHub
    # repository for
    # [https://github.com/aws-geospatial/polyline](https://github.com/aws-geospatial/polyline).
    #
    # `Simple`: A less compact encoding, which is easier to decode but may
    # be less precise and result in larger payloads.
    member leg_geometry_format : (AWS::GeoRoutes::GeometryFormat | ::String), "LegGeometryFormat", converter: AWS::GeoRoutes::Converters::GeometryFormat

    # Maximum number of alternative routes to be provided in the response,
    # if available. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # up to 3 alternative routes.
    member max_alternatives : ::Int32, "MaxAlternatives"

    # Controls the trade-off between achieving the shortest travel time
    # (`FastestRoute`) and achieving the shortest physical distance
    # ((`ShortestRoute`) when calculating each route in the matrix.
    #
    # Default value: `FastestRoute`
    member optimize_routing_for : (AWS::GeoRoutes::RoutingObjective | ::String), "OptimizeRoutingFor", converter: AWS::GeoRoutes::Converters::RoutingObjective

    # **Required.**
    # The start position for the route in World Geodetic System (WGS 84)
    # format: [longitude, latitude].
    member origin : ::Array(::Float64), "Origin", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # Specifies how the origin point should be matched to the road network
    # and any routing constraints that apply when the traveler is departing
    # the origin. Not supported in `ap-southeast-1` and `ap-southeast-5`
    # regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member origin_options : AWS::GeoRoutes::RouteOriginOptions, "OriginOptions"

    # A list of optional features such as `SpeedLimit` that can be requested
    # for a Span. A span is a section of a Leg for which the requested
    # features have the same values. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member span_additional_features : ::Array((AWS::GeoRoutes::RouteSpanAdditionalFeature | ::String)), "SpanAdditionalFeatures", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteSpanAdditionalFeature)

    # Toll related options. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member tolls : AWS::GeoRoutes::RouteTollOptions, "Tolls"

    # Traffic related options. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member traffic : AWS::GeoRoutes::RouteTrafficOptions, "Traffic"

    # Specifies the mode of transport when calculating a route. Used in
    # estimating the speed of travel and road compatibility. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # `Car`, `Pedestrian`, and `Scooter` values.
    #
    # Default value: `Car`
    member travel_mode : (AWS::GeoRoutes::RouteTravelMode | ::String), "TravelMode", converter: AWS::GeoRoutes::Converters::RouteTravelMode

    # Travel mode related options for the provided travel mode. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
    # `Car` and `Pedestrian` travel mode options.
    member travel_mode_options : AWS::GeoRoutes::RouteTravelModeOptions, "TravelModeOptions"

    # Type of step returned by the response. `Default` provides basic steps
    # intended for web based applications. `TurnByTurn` provides detailed
    # instructions with more granularity intended for a turn based
    # navigation system. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions `Default`
    # does not return any steps.
    member travel_step_type : (AWS::GeoRoutes::RouteTravelStepType | ::String), "TravelStepType", converter: AWS::GeoRoutes::Converters::RouteTravelStepType

    # List of waypoints between the Origin and Destination. For
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers, `ap-southeast-1` and `ap-southeast-5` regions max length is
    # `100`.
    #
    # Max length: `23`
    member waypoints : ::Array(AWS::GeoRoutes::RouteWaypoint), "Waypoints"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " allow="
      io << "[REDACTED]"
      io << ", arrival_time="
      io << "[REDACTED]"
      io << ", avoid="
      io << "[REDACTED]"
      io << ", depart_now="
      io << "[REDACTED]"
      io << ", departure_time="
      io << "[REDACTED]"
      io << ", destination="
      io << "[REDACTED]"
      io << ", destination_options="
      io << "[REDACTED]"
      io << ", driver="
      io << "[REDACTED]"
      io << ", exclude="
      io << "[REDACTED]"
      io << ", instructions_measurement_system="
      @instructions_measurement_system.inspect(io)
      io << ", key="
      io << "[REDACTED]"
      io << ", languages="
      @languages.inspect(io)
      io << ", leg_additional_features="
      io << "[REDACTED]"
      io << ", leg_geometry_format="
      @leg_geometry_format.inspect(io)
      io << ", max_alternatives="
      @max_alternatives.inspect(io)
      io << ", optimize_routing_for="
      @optimize_routing_for.inspect(io)
      io << ", origin="
      io << "[REDACTED]"
      io << ", origin_options="
      io << "[REDACTED]"
      io << ", span_additional_features="
      @span_additional_features.inspect(io)
      io << ", tolls="
      io << "[REDACTED]"
      io << ", traffic="
      io << "[REDACTED]"
      io << ", travel_mode="
      @travel_mode.inspect(io)
      io << ", travel_mode_options="
      io << "[REDACTED]"
      io << ", travel_step_type="
      @travel_step_type.inspect(io)
      io << ", waypoints="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CalculateRoutesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the format of the geometry returned for each leg of the
    # route.
    member leg_geometry_format : (AWS::GeoRoutes::GeometryFormat | ::String), "LegGeometryFormat", converter: AWS::GeoRoutes::Converters::GeometryFormat, required: true

    # **Required.**
    # Notices are additional information returned that indicate issues that
    # occurred during route calculation. Not supported in `ap-southeast-1`
    # and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member notices : ::Array(AWS::GeoRoutes::RouteResponseNotice), "Notices", required: true

    # **Required.**
    # The pricing bucket for which the query is charged at.
    member pricing_bucket : ::String, "PricingBucket", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-geo-pricing-bucket"}

    # **Required.**
    # The path from the origin to the destination.
    member routes : ::Array(AWS::GeoRoutes::Route), "Routes", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " leg_geometry_format="
      @leg_geometry_format.inspect(io)
      io << ", notices="
      @notices.inspect(io)
      io << ", pricing_bucket="
      @pricing_bucket.inspect(io)
      io << ", routes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Geometry defined as a circle. The circle defines the routing boundary
  # area. Any waypoints outside the circle will result in a route matrix
  # entry error.
  #
  # You can specify a `Circle` directly in the request, or it will be
  # auto-derived when `AutoCircle` is used. When `AutoCircle` is set in the
  # request, the response routing boundary will return `Circle` derived from
  # the `AutoCircle` settings.
  class Circle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Center of the Circle in World Geodetic System (WGS 84) format:
    # [longitude, latitude].
    #
    # Example: `[-123.1174, 49.2847]` represents the position with longitude
    # `-123.1174` and latitude `49.2847`.
    member center : ::Array(::Float64), "Center", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # **Required.**
    # Radius of the Circle.
    #
    # **Unit**: `meters`
    #
    # Valid Range: Minimum value of 0. Maximum value of 200000.
    member radius : ::Float64, "Radius", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " center="
      io << "[REDACTED]"
      io << ", radius="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Geometry defined as a corridor - a LineString with a radius that defines
  # the width of the corridor.
  class Corridor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An ordered list of positions used to plot a route on a map.
    #
    # **Note:**
    #
    # LineString and Polyline are mutually exclusive properties.
    member line_string : ::Array(::Array(::Float64)), "LineString", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter)), required: true

    # **Required.**
    # Radius that defines the width of the corridor.
    member radius : ::Int32, "Radius", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " line_string="
      io << "[REDACTED]"
      io << ", radius="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::DayOfWeek, DayOfWeek,
    {Monday, "Monday", ""},
    {Tuesday, "Tuesday", ""},
    {Wednesday, "Wednesday", ""},
    {Thursday, "Thursday", ""},
    {Friday, "Friday", ""},
    {Saturday, "Saturday", ""},
    {Sunday, "Sunday", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::GeometryFormat, GeometryFormat,
    {FlexiblePolyline, "FlexiblePolyline", ""},
    {Simple, "Simple", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error, exception
  # or failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Represents a single reachable area calculated for a specific threshold.
  class Isoline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Lines connecting separate parts of the reachable area that can be
    # reached within the same threshold. These occur when areas are
    # reachable but not contiguous, such as when separated by water or
    # unroutable areas. When present, these lines represent actual
    # transportation network segments (such as ferry routes or bridges) that
    # connect the separated areas.
    member connections : ::Array(AWS::GeoRoutes::IsolineConnection), "Connections", required: true

    # **Required.**
    # The shapes that define the reachable area, provided in the requested
    # geometry format.
    member geometries : ::Array(AWS::GeoRoutes::IsolineShapeGeometry), "Geometries", required: true

    # The travel distance in meters used to calculate this isoline, if
    # distance-based thresholds were specified in the request.
    member distance_threshold : ::Int64, "DistanceThreshold", default: 0_i64

    # The travel time in seconds used to calculate this isoline, if
    # time-based thresholds were specified in the request.
    member time_threshold : ::Int64, "TimeThreshold", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connections="
      io << "[REDACTED]"
      io << ", geometries="
      io << "[REDACTED]"
      io << ", distance_threshold="
      io << "[REDACTED]"
      io << ", time_threshold="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Special road types or features that should be considered available for
  # routing. For example, this attribute can be used to allow the use of HOV
  # (high-occupancy vehicle) or HOT (high-occupancy toll) lanes, even if
  # they would otherwise not be.
  class IsolineAllowOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # When true, allows the use of HOT (high-occupancy toll) lanes, which
    # may affect travel times and reachable areas.
    #
    # Default value: `false`
    member hot : ::Bool, "Hot"

    # When true, allows the use of HOV (high-occupancy vehicle) lanes, which
    # may affect travel times and reachable areas.
    #
    # Default value: `false`
    member hov : ::Bool, "Hov"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " hot="
      io << "[REDACTED]"
      io << ", hov="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Defines an area to avoid when calculating routes. Consists of a primary
  # geometry to avoid, with the ability to specify exception areas within
  # that geometry where travel is permitted.
  class IsolineAvoidanceArea
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The primary area to avoid, specified using a bounding box, corridor,
    # polygon, or polyline corridor.
    member geometry : AWS::GeoRoutes::IsolineAvoidanceAreaGeometry, "Geometry", required: true

    # Areas within the primary avoidance geometry where travel is allowed.
    # For example, you might want to avoid a neighborhood but allow travel
    # on a major road that passes through it.
    member except : ::Array(AWS::GeoRoutes::IsolineAvoidanceAreaGeometry), "Except"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " geometry="
      io << "[REDACTED]"
      io << ", except="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Defines an area to avoid during calculations using one of several
  # supported geometry types. The service will prefer routes that avoid
  # these areas when possible.
  class IsolineAvoidanceAreaGeometry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A rectangular area defined by its southwest and northeast corners:
    # `[min longitude, min latitude, max longitude, max latitude]`.
    member bounding_box : ::Array(::Float64), "BoundingBox", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # A buffer zone around a line, defined by a series of coordinates and a
    # radius in meters.
    member corridor : AWS::GeoRoutes::Corridor, "Corridor"

    # A polygon defined by a list of coordinate rings. The first ring
    # defines the outer boundary; subsequent rings will be ignored.
    member polygon : ::Array(::Array(::Array(::Float64))), "Polygon", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter)))

    # A buffer zone around a compressed polyline, defined by an encoded
    # polyline string and a radius in meters. For more information on
    # polyline encoding, see
    # [https://github.com/aws-geospatial/polyline](https://github.com/aws-geospatial/polyline).
    member polyline_corridor : AWS::GeoRoutes::PolylineCorridor, "PolylineCorridor"

    # A polygon defined by encoded polyline strings. The first string
    # defines the outer boundary; subsequent strings will be ignored. For
    # more information on polyline encoding, see
    # [https://github.com/aws-geospatial/polyline](https://github.com/aws-geospatial/polyline).
    member polyline_polygon : ::Array(::String), "PolylinePolygon"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bounding_box="
      io << "[REDACTED]"
      io << ", corridor="
      io << "[REDACTED]"
      io << ", polygon="
      io << "[REDACTED]"
      io << ", polyline_corridor="
      io << "[REDACTED]"
      io << ", polyline_polygon="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies features of the road network to avoid when calculating
  # reachable areas. These preferences guide route calculations but may be
  # overridden when no reasonable alternative exists. For example, if
  # avoiding toll roads would make an area unreachable, toll roads may still
  # be used.
  #
  # Avoidance options include physical features (like ferries and tunnels),
  # road characteristics (like dirt roads and highways), and regulated areas
  # (like congestion zones). They can be combined to match specific routing
  # needs, such as avoiding both toll roads and ferries.
  class IsolineAvoidanceOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies geographic areas to avoid where possible. Routes may still
    # pass through these areas if no reasonable alternative exists.
    member areas : ::Array(AWS::GeoRoutes::IsolineAvoidanceArea), "Areas"

    # Indicates a preference to avoid car shuttle trains (auto trains) where
    # possible. These may still be included if no reasonable alternative
    # route exists.
    member car_shuttle_trains : ::Bool, "CarShuttleTrains"

    # Indicates a preference to avoid controlled-access highways (such as
    # interstate highways or motorways) where possible. If a viable route
    # cannot be calculated using only local roads, controlled-access
    # highways may still be included.
    member controlled_access_highways : ::Bool, "ControlledAccessHighways"

    # Indicates a preference to avoid unpaved or dirt roads where possible.
    # Routes may still include dirt roads if no reasonable paved alternative
    # exists.
    member dirt_roads : ::Bool, "DirtRoads"

    # Indicates a preference to avoid ferries where possible. If a viable
    # route cannot be calculated without using ferries, they may still be
    # included.
    member ferries : ::Bool, "Ferries"

    # Indicates a preference to avoid roads that may be subject to seasonal
    # closures where possible. These roads may still be included if no
    # reasonable year-round alternative exists.
    member seasonal_closure : ::Bool, "SeasonalClosure"

    # Indicates a preference to avoid toll roads where possible. If a viable
    # route cannot be calculated without using toll roads, they may still be
    # included.
    member toll_roads : ::Bool, "TollRoads"

    # Indicates a preference to avoid roads that require electronic toll
    # collection transponders where possible. These roads may still be
    # included if no viable alternative route exists.
    member toll_transponders : ::Bool, "TollTransponders"

    # For truck travel modes, indicates specific road classification types
    # in Sweden (`BK1` through `BK4`) and Mexico (`A2, A4, B2, B4, C, D,
    # ET2, ET4`) to avoid where possible. These road types may still be used
    # if no reasonable alternative exists.
    #
    # **Note:**
    #
    # There are currently no other supported values as of 26th April 2024.
    member truck_road_types : ::Array(::String), "TruckRoadTypes"

    # Indicates a preference to avoid tunnels where possible. If a viable
    # route cannot be calculated without using tunnels, they may still be
    # included.
    member tunnels : ::Bool, "Tunnels"

    # Indicates a preference to avoid U-turns where possible. U-turns may
    # still be included if necessary to reach certain areas or when no
    # reasonable alternative exists.
    member u_turns : ::Bool, "UTurns"

    # Indicates types of regulated zones (such as congestion pricing or
    # environmental zones) to avoid where possible. Routes may still pass
    # through these zones if no reasonable alternative exists.
    member zone_categories : ::Array(AWS::GeoRoutes::IsolineAvoidanceZoneCategory), "ZoneCategories"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " areas="
      io << "[REDACTED]"
      io << ", car_shuttle_trains="
      io << "[REDACTED]"
      io << ", controlled_access_highways="
      io << "[REDACTED]"
      io << ", dirt_roads="
      io << "[REDACTED]"
      io << ", ferries="
      io << "[REDACTED]"
      io << ", seasonal_closure="
      io << "[REDACTED]"
      io << ", toll_roads="
      io << "[REDACTED]"
      io << ", toll_transponders="
      io << "[REDACTED]"
      io << ", truck_road_types="
      io << "[REDACTED]"
      io << ", tunnels="
      io << "[REDACTED]"
      io << ", u_turns="
      io << "[REDACTED]"
      io << ", zone_categories="
      @zone_categories.inspect(io)
      io << ">"
    end
  end

  # Types of regulated zones that may affect routing.
  class IsolineAvoidanceZoneCategory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of regulated zone: `CongestionPricing` for toll zones based
    # on traffic levels, `Environmental` for low-emission zones, or
    # `Vignette` for areas requiring special permits or stickers.
    member category : (AWS::GeoRoutes::IsolineZoneCategory | ::String), "Category", converter: AWS::GeoRoutes::Converters::IsolineZoneCategory

    define_shape_methods
  end

  # Vehicle characteristics and preferences that affect routing for
  # passenger cars. This includes vehicle type, occupancy, and speed
  # restrictions that may influence which roads can be used and expected
  # travel times.
  class IsolineCarOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of engine powering the vehicle, which may affect route
    # calculation due to road restrictions or vehicle characteristics.
    #
    # - `INTERNAL_COMBUSTION`—Standard gasoline or diesel engine.
    # - `ELECTRIC`—Battery electric vehicle.
    # - `PLUGIN_HYBRID`—Combination of electric and internal combustion
    #   engines with plug-in charging capability.
    member engine_type : (AWS::GeoRoutes::IsolineEngineType | ::String), "EngineType", converter: AWS::GeoRoutes::Converters::IsolineEngineType

    # License plate information used in regions where road access or routing
    # restrictions are based on license plate numbers.
    member license_plate : AWS::GeoRoutes::IsolineVehicleLicensePlate, "LicensePlate"

    # The maximum speed of the vehicle in kilometers per hour. When
    # specified, routes will not include roads with higher speed limits.
    # Valid values range from 3.6 km/h (1 m/s) to 252 km/h (70 m/s).
    #
    # **Unit**: `kilometers per hour`
    member max_speed : ::Float64, "MaxSpeed", converter: AWS::JSON::Float64Converter

    # The number of occupants in the vehicle. This can affect route
    # calculations by enabling the use of high-occupancy vehicle (HOV) lanes
    # where minimum occupancy requirements are met.
    #
    # Default value: `1`
    member occupancy : ::Int32, "Occupancy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " engine_type="
      io << "[REDACTED]"
      io << ", license_plate="
      io << "[REDACTED]"
      io << ", max_speed="
      io << "[REDACTED]"
      io << ", occupancy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a segment of the transportation network that connects
  # separate parts of a reachable area. These connections show how
  # discontinuous areas are linked, such as by ferry routes or bridges
  # crossing unroutable terrain.
  class IsolineConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The index of the starting polygon in the isoline's `Geometries` list.
    member from_polygon_index : ::Int32, "FromPolygonIndex", required: true

    # **Required.**
    # The shape of the connection, representing the actual path through the
    # transportation network that links the polygons.
    member geometry : AWS::GeoRoutes::IsolineConnectionGeometry, "Geometry", required: true

    # **Required.**
    # The index of the ending polygon in the isoline's `Geometries` list.
    member to_polygon_index : ::Int32, "ToPolygonIndex", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " from_polygon_index="
      @from_polygon_index.inspect(io)
      io << ", geometry="
      io << "[REDACTED]"
      io << ", to_polygon_index="
      @to_polygon_index.inspect(io)
      io << ">"
    end
  end

  # Represents the geometry of connections between non-contiguous parts of
  # an isoline. These connections can be provided in either coordinate pairs
  # (LineString) or encoded (Polyline) format, matching the format specified
  # in the request.
  class IsolineConnectionGeometry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A series of `[longitude, latitude]` coordinate pairs defining the
    # connection path when `Simple` geometry format is requested. These
    # coordinates can be directly used as the coordinates array in a GeoJSON
    # LineString without transformation.
    #
    # **Note:**
    #
    # LineString and Polyline are mutually exclusive properties.
    member line_string : ::Array(::Array(::Float64)), "LineString", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter))

    # An encoded representation of the connection path when
    # `FlexiblePolyline` geometry format is requested. This provides a more
    # compact representation suitable for transmission and storage. To
    # convert to GeoJSON, first decode to obtain coordinate pairs, then use
    # those coordinates as the coordinates array in a GeoJSON LineString.
    #
    # **Note:**
    #
    # LineString and Polyline are mutually exclusive properties.
    member polyline : ::String, "Polyline"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " line_string="
      io << "[REDACTED]"
      io << ", polyline="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Options that control how the destination point is interpreted and
  # matched to the road network when calculating reachable areas. This
  # affects which roads are considered accessible near the destination and
  # how the final approach is calculated.
  class IsolineDestinationOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The distance in meters from the destination point within which certain
    # routing actions (such as U-turns or left turns across traffic) are
    # restricted. This helps generate more practical routes by avoiding
    # potentially dangerous maneuvers near the endpoint.
    member avoid_actions_for_distance : ::Int64, "AvoidActionsForDistance", default: 0_i64

    # The initial direction of travel in degrees (0-360, where 0 is north).
    # This can affect which road segments are considered accessible from the
    # starting point.
    member heading : ::Float64, "Heading", default: 0.0, converter: AWS::JSON::Float64Converter

    # Controls how the destination point is matched to the road network,
    # including search radius and name-based matching preferences.
    member matching : AWS::GeoRoutes::IsolineMatchingOptions, "Matching"

    # Specifies which side of the street should be considered accessible,
    # which is important when building entrances or parking access points
    # are only reachable from one side of the road.
    member side_of_street : AWS::GeoRoutes::IsolineSideOfStreetOptions, "SideOfStreet"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " avoid_actions_for_distance="
      io << "[REDACTED]"
      io << ", heading="
      io << "[REDACTED]"
      io << ", matching="
      io << "[REDACTED]"
      io << ", side_of_street="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::IsolineEngineType, IsolineEngineType,
    {Electric, "Electric", ""},
    {InternalCombustion, "InternalCombustion", ""},
    {PluginHybrid, "PluginHybrid", ""},
  )

  # Controls the detail level and smoothness of generated isolines. More
  # detailed isolines provide better visual representation of reachable
  # areas but require more processing time and result in larger responses.
  class IsolineGranularityOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of points used to define each isoline. Higher
    # values create smoother, more detailed shapes.
    member max_points : ::Int32, "MaxPoints"

    # The maximum distance in meters between points along the isoline.
    # Smaller values create more detailed shapes.
    #
    # **Unit**: `meters`
    member max_resolution : ::Int64, "MaxResolution", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " max_points="
      @max_points.inspect(io)
      io << ", max_resolution="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::IsolineHazardousCargoType, IsolineHazardousCargoType,
    {Combustible, "Combustible", ""},
    {Corrosive, "Corrosive", ""},
    {Explosive, "Explosive", ""},
    {Flammable, "Flammable", ""},
    {Gas, "Gas", ""},
    {HarmfulToWater, "HarmfulToWater", ""},
    {Organic, "Organic", ""},
    {Other, "Other", ""},
    {Poison, "Poison", ""},
    {PoisonousInhalation, "PoisonousInhalation", ""},
    {Radioactive, "Radioactive", ""},
  )

  # Controls how origin and destination points are matched to the road
  # network when they don't fall exactly on a road. Matching options help
  # ensure realistic routing by connecting points to appropriate roads.
  class IsolineMatchingOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The expected street name near the point. Helps disambiguate matching
    # when multiple roads are within range.
    member name_hint : ::String, "NameHint"

    # The maximum distance in meters that a point can be from a road while
    # still being considered "on" that road. Points further than this
    # distance require explicit matching.
    #
    # **Unit**: `meters`
    member on_road_threshold : ::Int64, "OnRoadThreshold", default: 0_i64

    # The maximum distance in meters to search for roads to match to. Points
    # with no roads within this radius will fail to match. The roads that
    # are considered within this radius are determined by the specified
    # `Strategy`
    #
    # **Unit**: `meters`
    member radius : ::Int64, "Radius", default: 0_i64

    # Determines how points are matched to the road network. `MatchAny`
    # finds the nearest viable road segment, while
    # `MatchMostSignificantRoad` prioritizes major roads.
    member strategy : (AWS::GeoRoutes::MatchingStrategy | ::String), "Strategy", converter: AWS::GeoRoutes::Converters::MatchingStrategy

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name_hint="
      io << "[REDACTED]"
      io << ", on_road_threshold="
      io << "[REDACTED]"
      io << ", radius="
      io << "[REDACTED]"
      io << ", strategy="
      @strategy.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::IsolineOptimizationObjective, IsolineOptimizationObjective,
    {AccurateCalculation, "AccurateCalculation", ""},
    {BalancedCalculation, "BalancedCalculation", ""},
    {FastCalculation, "FastCalculation", ""},
  )

  # Options that control how the origin point is interpreted when
  # calculating reachable areas. These options affect which roads are
  # considered accessible from the starting point and how initial routing
  # decisions are made.
  class IsolineOriginOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The distance in meters from the origin point within which certain
    # routing actions (such as U-turns or left turns across traffic) are
    # restricted. This helps generate more practical routes by avoiding
    # potentially dangerous maneuvers near the starting point.
    member avoid_actions_for_distance : ::Int64, "AvoidActionsForDistance", default: 0_i64

    # Initial direction of travel in degrees (0-360, where 0 is north). This
    # affects which road segments are considered accessible from the
    # starting point and is particularly useful when the origin is on a
    # divided road or at a complex intersection.
    member heading : ::Float64, "Heading", default: 0.0, converter: AWS::JSON::Float64Converter

    # Controls how the origin point is matched to the road network,
    # including search radius and matching strategy.
    member matching : AWS::GeoRoutes::IsolineMatchingOptions, "Matching"

    # Controls which side of the street is considered accessible from the
    # origin point, particularly important for divided roads where building
    # entrances or parking access may only be available from one direction.
    member side_of_street : AWS::GeoRoutes::IsolineSideOfStreetOptions, "SideOfStreet"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " avoid_actions_for_distance="
      io << "[REDACTED]"
      io << ", heading="
      io << "[REDACTED]"
      io << ", matching="
      io << "[REDACTED]"
      io << ", side_of_street="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Vehicle characteristics that affect which roads and paths can be used
  # when calculating reachable areas for scooters. This includes areas such
  # as bike lanes, shared paths, and roads where scooters are permitted.
  class IsolineScooterOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of engine powering the vehicle, which may affect route
    # calculation due to road restrictions or vehicle characteristics.
    #
    # - `INTERNAL_COMBUSTION`—Standard gasoline or diesel engine.
    # - `ELECTRIC`—Battery electric vehicle.
    # - `PLUGIN_HYBRID`—Combination of electric and internal combustion
    #   engines with plug-in charging capability.
    member engine_type : (AWS::GeoRoutes::IsolineEngineType | ::String), "EngineType", converter: AWS::GeoRoutes::Converters::IsolineEngineType

    # License plate information used in regions where road access or routing
    # restrictions are based on license plate numbers.
    member license_plate : AWS::GeoRoutes::IsolineVehicleLicensePlate, "LicensePlate"

    # The maximum speed of the vehicle in kilometers per hour. When
    # specified, routes will not include roads with higher speed limits.
    # Valid values range from 3.6 km/h (1 m/s) to 252 km/h (70 m/s).
    #
    # **Unit**: `kilometers per hour`
    member max_speed : ::Float64, "MaxSpeed", converter: AWS::JSON::Float64Converter

    # The number of occupants in the vehicle. This can affect route
    # calculations by enabling the use of high-occupancy vehicle (HOV) lanes
    # where minimum occupancy requirements are met.
    #
    # Default value: `1`
    member occupancy : ::Int32, "Occupancy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " engine_type="
      io << "[REDACTED]"
      io << ", license_plate="
      io << "[REDACTED]"
      io << ", max_speed="
      io << "[REDACTED]"
      io << ", occupancy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the shape of a reachable area. The geometry can be provided
  # either as coordinate pairs (`Polygon`) or in encoded format
  # (`PolylinePolygon`), matching the format specified in the request.
  class IsolineShapeGeometry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A series of coordinate rings defining the reachable area when Simple
    # geometry format is requested. Each ring is a list of `[longitude,
    # latitude]` coordinate pairs. The first ring defines the outer
    # boundary; subsequent rings define holes representing unreachable
    # areas.
    #
    # **Note:**
    #
    # Polygon and PolylinePolygon are mutually exclusive properties.
    member polygon : ::Array(::Array(::Array(::Float64))), "Polygon", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter)))

    # An encoded representation of the reachable area when FlexiblePolyline
    # geometry format is requested. Provides a compact representation
    # suitable for transmission and storage. The first string defines the
    # outer boundary; subsequent strings define holes representing
    # unreachable areas. For more information on polyline encoding, see
    # [https://github.com/aws-geospatial/polyline](https://github.com/aws-geospatial/polyline).
    #
    # **Note:**
    #
    # Polygon and PolylinePolygon are mutually exclusive properties.
    member polyline_polygon : ::Array(::String), "PolylinePolygon"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " polygon="
      io << "[REDACTED]"
      io << ", polyline_polygon="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Controls how points are matched to specific sides of streets. This is
  # important when the side of the street matters for accessibility - for
  # example, when building entrances or parking lot access points can only
  # be reached from one side of a divided road.
  class IsolineSideOfStreetOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `[longitude, latitude]` coordinates of the point that should be
    # matched to a specific side of the street.
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # Controls whether side-of-street matching is applied to any street
    # (`AnyStreet`) or only to divided roads (`DividedStreetOnly`). This is
    # important when the exact side of the street matters - for example, if
    # a building entrance is only accessible from one side of a divided
    # highway, or if a parking lot can only be entered from northbound
    # lanes. Without correct side-of-street matching, travel time estimates
    # may be inaccurate because they don't account for necessary U-turns or
    # detours to reach the correct side.
    #
    # Default value: `DividedStreetOnly`
    member use_with : (AWS::GeoRoutes::SideOfStreetMatchingStrategy | ::String), "UseWith", converter: AWS::GeoRoutes::Converters::SideOfStreetMatchingStrategy

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", use_with="
      @use_with.inspect(io)
      io << ">"
    end
  end

  # Specifies the time or distance limits used to calculate reachable areas.
  # You can provide up to five thresholds for a single type to generate
  # multiple isolines in a single request. For example, you might request
  # areas reachable within 5, 10, and 15 minutes, or within 1, 2, and 5
  # kilometers.
  class IsolineThresholds
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of travel distances in meters. For example, [1000, 2000, 5000]
    # would calculate areas reachable within 1, 2, and 5 kilometers.
    member distance : ::Array(::Int64), "Distance"

    # List of travel times in seconds. For example, [300, 600, 900] would
    # calculate areas reachable within 5, 10, and 15 minutes.
    member time : ::Array(::Int64), "Time"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " distance="
      io << "[REDACTED]"
      io << ", time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Controls how real-time and historical traffic data is used when
  # calculating reachable areas. This affects both the size and shape of
  # isolines by accounting for expected travel speeds based on congestion
  # patterns.
  class IsolineTrafficOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The duration in seconds that real-time congestion data is considered
    # valid before reverting to historical traffic patterns. This helps
    # balance between using current conditions and more predictable
    # historical data when calculating travel times.
    #
    # **Unit**: `seconds`
    member flow_event_threshold_override : ::Int64, "FlowEventThresholdOverride", default: 0_i64

    # Controls whether traffic data is used in calculations.
    # `UseTrafficData` considers both real-time congestion and historical
    # patterns, while `IgnoreTrafficData` calculates routes based solely on
    # road types and speed limits. Using traffic data provides more accurate
    # real-world estimates but may produce different results at different
    # times of day.
    #
    # Default value: `UseTrafficData`
    member usage : (AWS::GeoRoutes::TrafficUsage | ::String), "Usage", converter: AWS::GeoRoutes::Converters::TrafficUsage

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " flow_event_threshold_override="
      io << "[REDACTED]"
      io << ", usage="
      @usage.inspect(io)
      io << ">"
    end
  end

  # Additional specifications when the vehicle includes one or more
  # trailers.
  class IsolineTrailerOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The total number of axles across all trailers. Used for weight
    # distribution calculations and road restrictions.
    member axle_count : ::Int32, "AxleCount"

    # The number of trailers being pulled. Affects which roads can be used
    # based on local regulations.
    #
    # Default value: `0`
    member trailer_count : ::Int32, "TrailerCount"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " axle_count="
      io << "[REDACTED]"
      io << ", trailer_count="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::IsolineTravelMode, IsolineTravelMode,
    {Car, "Car", ""},
    {Pedestrian, "Pedestrian", ""},
    {Scooter, "Scooter", ""},
    {Truck, "Truck", ""},
  )

  # Mode-specific routing options that further refine how reachable areas
  # are calculated. Options are only considered when they match the selected
  # travel mode.
  class IsolineTravelModeOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Options specific to passenger vehicle routing (`Car`, such as vehicle
    # characteristics and license plate restrictions.
    member car : AWS::GeoRoutes::IsolineCarOptions, "Car"

    # Options specific to scooter routing (`Scooter`, such as vehicle
    # characteristics and license plate restrictions.
    #
    # **Note:**
    #
    # When using the `Scooter` travel mode, controlled-access highways are
    # automatically avoided unless explicitly allowed.
    member scooter : AWS::GeoRoutes::IsolineScooterOptions, "Scooter"

    # Options specific to commercial truck routing (`Truck`, including
    # vehicle dimensions, weight limits, and hazardous cargo specifications.
    member truck : AWS::GeoRoutes::IsolineTruckOptions, "Truck"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " car="
      io << "[REDACTED]"
      io << ", scooter="
      io << "[REDACTED]"
      io << ", truck="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Vehicle characteristics and restrictions that affect which roads can be
  # used when calculating reachable areas for trucks. These details ensure
  # that routes respect physical limitations and legal requirements.
  #
  # These apply when the provided travel mode is `Truck`
  class IsolineTruckOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The total number of axles on the vehicle. Required for certain road
    # restrictions and weight limit calculations.
    member axle_count : ::Int32, "AxleCount"

    # The type of engine powering the vehicle, which may affect route
    # calculation due to road restrictions or vehicle characteristics.
    #
    # - `INTERNAL_COMBUSTION`—Standard gasoline or diesel engine.
    # - `ELECTRIC`—Battery electric vehicle.
    # - `PLUGIN_HYBRID`—Combination of electric and internal combustion
    #   engines with plug-in charging capability.
    member engine_type : (AWS::GeoRoutes::IsolineEngineType | ::String), "EngineType", converter: AWS::GeoRoutes::Converters::IsolineEngineType

    # The gross vehicle weight (the maximum weight a vehicle can safely
    # operate at, as specified by the manufacturer) in kilograms. Used to
    # avoid roads with weight restrictions and ensure compliance with
    # maximum allowed vehicle weight regulations.
    #
    # **Unit**: `kilograms`
    member gross_weight : ::Int64, "GrossWeight", default: 0_i64

    # Types of hazardous materials being transported. This affects which
    # roads and tunnels can be used based on local regulations.
    #
    # - `Combustible`—Materials that can burn readily
    # - `Corrosive`—Materials that can destroy or irreversibly damage
    #   other substances
    # - `Explosive`—Materials that can produce an explosion by chemical
    #   reaction
    # - `Flammable`—Materials that can easily ignite
    # - `Gas`—Hazardous materials in gaseous form
    # - `HarmfulToWater`—Materials that pose a risk to water sources if
    #   released
    # - `Organic`—Hazardous organic compounds
    # - `Other`—Hazardous materials not covered by other categories
    # - `Poison`—Toxic materials
    # - `PoisonousInhalation`—Materials that are toxic when inhaled
    # - `Radioactive`—Materials that emit ionizing radiation
    member hazardous_cargos : ::Array((AWS::GeoRoutes::IsolineHazardousCargoType | ::String)), "HazardousCargos", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::IsolineHazardousCargoType)

    # The vehicle height in centimeters. Used to avoid routes with low
    # bridges or other height restrictions.
    #
    # **Unit**: `centimeters`
    member height : ::Int64, "Height", default: 0_i64

    # The height in centimeters measured from the ground to the highest
    # point above the first axle. Used for specific bridge and tunnel
    # clearance restrictions.
    #
    # **Unit**: `centimeters`
    member height_above_first_axle : ::Int64, "HeightAboveFirstAxle", default: 0_i64

    # The kingpin to rear axle (KPRA) length in centimeters. Used to
    # determine if the vehicle can safely navigate turns and intersections.
    #
    # **Unit**: `centimeters`
    member kpra_length : ::Int64, "KpraLength", default: 0_i64

    # The total vehicle length in centimeters. Used to avoid roads with
    # length restrictions and determine if the vehicle can safely navigate
    # turns.
    #
    # **Unit**: `centimeters`
    member length : ::Int64, "Length", default: 0_i64

    # License plate information used in regions where road access or routing
    # restrictions are based on license plate numbers.
    member license_plate : AWS::GeoRoutes::IsolineVehicleLicensePlate, "LicensePlate"

    # The maximum speed in kilometers per hour at which the vehicle can or
    # is permitted to travel. This affects travel time calculations and may
    # result in different reachable areas compared to using default speed
    # limits. Value must be between 3.6 and 252 kilometers per hour.
    #
    # **Unit**: `kilometers per hour`
    member max_speed : ::Float64, "MaxSpeed", converter: AWS::JSON::Float64Converter

    # The number of occupants in the vehicle. This can affect route
    # calculations by enabling the use of high-occupancy vehicle (HOV) lanes
    # where minimum occupancy requirements are met.
    #
    # Default value: `1`
    member occupancy : ::Int32, "Occupancy"

    # The maximum cargo weight in kilograms that the vehicle (including
    # attached trailers) is rated to carry.
    #
    # **Unit**: `kilograms`
    member payload_capacity : ::Int64, "PayloadCapacity", default: 0_i64

    # The total number of tires on the vehicle.
    member tire_count : ::Int32, "TireCount"

    # Optional specifications for attached trailers. When provided, trailer
    # characteristics affect route calculations to ensure compliance with
    # trailer-specific restrictions such as length limits, weight
    # distribution requirements, and access restrictions for multi-trailer
    # configurations.
    member trailer : AWS::GeoRoutes::IsolineTrailerOptions, "Trailer"

    # The type of truck: `LightTruck` for smaller delivery vehicles,
    # `StraightTruck` for rigid body trucks, or `Tractor` for
    # tractor-trailer combinations.
    member truck_type : (AWS::GeoRoutes::IsolineTruckType | ::String), "TruckType", converter: AWS::GeoRoutes::Converters::IsolineTruckType

    # The tunnel restriction code.
    #
    # Tunnel categories in this list indicate the restrictions which apply
    # to certain tunnels in Great Britain. They relate to the types of
    # dangerous goods that can be transported through them.
    #
    # - *Tunnel Category B* *Risk Level*: Limited risk
    # - *Restrictions*: Few restrictions
    #
    # *Tunnel Category C*
    #
    # - *Risk Level*: Medium risk
    # - *Restrictions*: Some restrictions
    #
    # *Tunnel Category D*
    #
    # - *Risk Level*: High risk
    # - *Restrictions*: Many restrictions occur
    #
    # *Tunnel Category E*
    #
    # - *Risk Level*: Very high risk
    # - *Restrictions*: Restricted tunnel
    member tunnel_restriction_code : ::String, "TunnelRestrictionCode"

    # The heaviest weight per axle in kilograms, regardless of axle type or
    # grouping. Used for roads with axle-weight restrictions in regions
    # where regulations don't distinguish between different axle
    # configurations.
    #
    # **Unit**: `kilograms`
    member weight_per_axle : ::Int64, "WeightPerAxle", default: 0_i64

    # Specifies the total weight for different axle group configurations.
    # Used in regions where regulations set different weight limits based on
    # axle group types.
    #
    # **Unit**: `kilograms`
    member weight_per_axle_group : AWS::GeoRoutes::WeightPerAxleGroup, "WeightPerAxleGroup"

    # The vehicle width in centimeters. Used to avoid routes with width
    # restrictions.
    #
    # **Unit**: `centimeters`
    member width : ::Int64, "Width", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " axle_count="
      io << "[REDACTED]"
      io << ", engine_type="
      io << "[REDACTED]"
      io << ", gross_weight="
      io << "[REDACTED]"
      io << ", hazardous_cargos="
      io << "[REDACTED]"
      io << ", height="
      io << "[REDACTED]"
      io << ", height_above_first_axle="
      io << "[REDACTED]"
      io << ", kpra_length="
      io << "[REDACTED]"
      io << ", length="
      io << "[REDACTED]"
      io << ", license_plate="
      io << "[REDACTED]"
      io << ", max_speed="
      io << "[REDACTED]"
      io << ", occupancy="
      io << "[REDACTED]"
      io << ", payload_capacity="
      io << "[REDACTED]"
      io << ", tire_count="
      io << "[REDACTED]"
      io << ", trailer="
      io << "[REDACTED]"
      io << ", truck_type="
      @truck_type.inspect(io)
      io << ", tunnel_restriction_code="
      io << "[REDACTED]"
      io << ", weight_per_axle="
      io << "[REDACTED]"
      io << ", weight_per_axle_group="
      io << "[REDACTED]"
      io << ", width="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::IsolineTruckType, IsolineTruckType,
    {LightTruck, "LightTruck", ""},
    {StraightTruck, "StraightTruck", ""},
    {Tractor, "Tractor", ""},
  )

  # License plate information used in regions where road access or routing
  # restrictions are based on license plate numbers.
  class IsolineVehicleLicensePlate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The last character of the vehicle's license plate. Used to determine
    # road access restrictions in regions with license plate-based traffic
    # management systems.
    member last_character : ::String, "LastCharacter"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " last_character="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::IsolineZoneCategory, IsolineZoneCategory,
    {CongestionPricing, "CongestionPricing", ""},
    {Environmental, "Environmental", ""},
    {Vignette, "Vignette", ""},
  )

  # The localized string.
  class LocalizedString
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value of the localized string.
    member value : ::String, "Value", required: true

    # A list of BCP 47 compliant language codes for the results to be
    # rendered in. The request uses the regional default as the fallback if
    # the requested language can't be provided.
    member language : ::String, "Language"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::MatchingStrategy, MatchingStrategy,
    {MatchAny, "MatchAny", ""},
    {MatchMostSignificantRoad, "MatchMostSignificantRoad", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::MeasurementSystem, MeasurementSystem,
    {Metric, "Metric", ""},
    {Imperial, "Imperial", ""},
  )

  class OptimizeWaypointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Features that are avoided. Avoidance is on a best-case basis. If an
    # avoidance can't be satisfied for a particular case, this setting is
    # ignored.
    member avoid : AWS::GeoRoutes::WaypointOptimizationAvoidanceOptions, "Avoid"

    # Clustering allows you to specify how nearby waypoints can be clustered
    # to improve the optimized sequence.
    member clustering : AWS::GeoRoutes::WaypointOptimizationClusteringOptions, "Clustering"

    # Departure time from the waypoint.
    #
    # Time format:`YYYY-MM-DDThh:mm:ss.sssZ | YYYY-MM-DDThh:mm:ss.sss+hh:mm`
    #
    # Examples:
    #
    # `2020-04-22T17:57:24Z`
    #
    # `2020-04-22T17:57:24+02:00`
    member departure_time : ::String, "DepartureTime"

    # The final position for the route in the World Geodetic System (WGS 84)
    # format: `[longitude, latitude]`.
    member destination : ::Array(::Float64), "Destination", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Destination related options.
    member destination_options : AWS::GeoRoutes::WaypointOptimizationDestinationOptions, "DestinationOptions"

    # Driver related options.
    member driver : AWS::GeoRoutes::WaypointOptimizationDriverOptions, "Driver"

    # Features to be strictly excluded while calculating the route.
    member exclude : AWS::GeoRoutes::WaypointOptimizationExclusionOptions, "Exclude"

    # Optional: The API key to be used for authorization. Either an API key
    # or valid SigV4 signature must be provided when making a request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    # Specifies the optimization criteria for the calculated sequence.
    #
    # Default value: `FastestRoute`.
    member optimize_sequencing_for : (AWS::GeoRoutes::WaypointOptimizationSequencingObjective | ::String), "OptimizeSequencingFor", converter: AWS::GeoRoutes::Converters::WaypointOptimizationSequencingObjective

    # **Required.**
    # The start position for the route in World Geodetic System (WGS 84)
    # format: [longitude, latitude].
    member origin : ::Array(::Float64), "Origin", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # Origin related options.
    member origin_options : AWS::GeoRoutes::WaypointOptimizationOriginOptions, "OriginOptions"

    # Traffic-related options.
    member traffic : AWS::GeoRoutes::WaypointOptimizationTrafficOptions, "Traffic"

    # Specifies the mode of transport when calculating a route. Used in
    # estimating the speed of travel and road compatibility.
    #
    # Default value: `Car`
    member travel_mode : (AWS::GeoRoutes::WaypointOptimizationTravelMode | ::String), "TravelMode", converter: AWS::GeoRoutes::Converters::WaypointOptimizationTravelMode

    # Travel mode related options for the provided travel mode.
    member travel_mode_options : AWS::GeoRoutes::WaypointOptimizationTravelModeOptions, "TravelModeOptions"

    # List of waypoints between the `Origin` and `Destination`, in World
    # Geodetic System (WGS 84) format: [longitude, latitude].
    #
    # The maximum number of waypoints allowed per request:
    #
    # - Maximum 50 waypoints per request
    # - Maximum 20 waypoints when using constraints (`AccessHours`,
    #   `AppointmentTime`, `ServiceDuration`, `Heading`, `SideOfStreet`,
    #   `Before`)
    member waypoints : ::Array(AWS::GeoRoutes::WaypointOptimizationWaypoint), "Waypoints"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " avoid="
      io << "[REDACTED]"
      io << ", clustering="
      io << "[REDACTED]"
      io << ", departure_time="
      io << "[REDACTED]"
      io << ", destination="
      io << "[REDACTED]"
      io << ", destination_options="
      io << "[REDACTED]"
      io << ", driver="
      io << "[REDACTED]"
      io << ", exclude="
      io << "[REDACTED]"
      io << ", key="
      io << "[REDACTED]"
      io << ", optimize_sequencing_for="
      @optimize_sequencing_for.inspect(io)
      io << ", origin="
      io << "[REDACTED]"
      io << ", origin_options="
      @origin_options.inspect(io)
      io << ", traffic="
      @traffic.inspect(io)
      io << ", travel_mode="
      @travel_mode.inspect(io)
      io << ", travel_mode_options="
      io << "[REDACTED]"
      io << ", waypoints="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class OptimizeWaypointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Details about the connection from one waypoint to the next, within the
    # optimized sequence.
    member connections : ::Array(AWS::GeoRoutes::WaypointOptimizationConnection), "Connections", required: true

    # **Required.**
    # Overall distance to travel the whole sequence.
    member distance : ::Int64, "Distance", default: 0_i64, required: true

    # **Required.**
    # Overall duration to travel the whole sequence.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", default: 0_i64, required: true

    # **Required.**
    # Returns waypoints that caused the optimization problem to fail, and
    # the constraints that were unsatisfied leading to the failure.
    member impeding_waypoints : ::Array(AWS::GeoRoutes::WaypointOptimizationImpedingWaypoint), "ImpedingWaypoints", required: true

    # **Required.**
    # Waypoints in the order of the optimized sequence.
    member optimized_waypoints : ::Array(AWS::GeoRoutes::WaypointOptimizationOptimizedWaypoint), "OptimizedWaypoints", required: true

    # **Required.**
    # The pricing bucket for which the query is charged at.
    member pricing_bucket : ::String, "PricingBucket", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-geo-pricing-bucket"}

    # **Required.**
    # Time breakdown for the sequence.
    member time_breakdown : AWS::GeoRoutes::WaypointOptimizationTimeBreakdown, "TimeBreakdown", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connections="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", duration="
      io << "[REDACTED]"
      io << ", impeding_waypoints="
      io << "[REDACTED]"
      io << ", optimized_waypoints="
      io << "[REDACTED]"
      io << ", pricing_bucket="
      @pricing_bucket.inspect(io)
      io << ", time_breakdown="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Geometry defined as an encoded corridor - an encoded polyline with a
  # radius that defines the width of the corridor.
  class PolylineCorridor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An ordered list of positions used to plot a route on a map in a lossy
    # compression format.
    #
    # **Note:**
    #
    # LineString and Polyline are mutually exclusive properties.
    member polyline : ::String, "Polyline", required: true

    # **Required.**
    # Considers all roads within the provided radius to match the provided
    # destination to. The roads that are considered are determined by the
    # provided Strategy.
    #
    # **Unit**: `meters`
    member radius : ::Int32, "Radius", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " polyline="
      io << "[REDACTED]"
      io << ", radius="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RoadSnapHazardousCargoType, RoadSnapHazardousCargoType,
    {Combustible, "Combustible", ""},
    {Corrosive, "Corrosive", ""},
    {Explosive, "Explosive", ""},
    {Flammable, "Flammable", ""},
    {Gas, "Gas", ""},
    {HarmfulToWater, "HarmfulToWater", ""},
    {Organic, "Organic", ""},
    {Other, "Other", ""},
    {Poison, "Poison", ""},
    {PoisonousInhalation, "PoisonousInhalation", ""},
    {Radioactive, "Radioactive", ""},
  )

  # Notices provide information around factors that may have influenced
  # snapping in a manner atypical to the standard use cases.
  class RoadSnapNotice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Code corresponding to the issue.
    member code : (AWS::GeoRoutes::RoadSnapNoticeCode | ::String), "Code", converter: AWS::GeoRoutes::Converters::RoadSnapNoticeCode, required: true

    # **Required.**
    # The notice title.
    member title : ::String, "Title", required: true

    # **Required.**
    # TracePoint indices for which the provided notice code corresponds to.
    member trace_point_indexes : ::Array(::Int32), "TracePointIndexes", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code="
      io << "[REDACTED]"
      io << ", title="
      io << "[REDACTED]"
      io << ", trace_point_indexes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RoadSnapNoticeCode, RoadSnapNoticeCode,
    {TracePointsHeadingIgnored, "TracePointsHeadingIgnored", ""},
    {TracePointsIgnored, "TracePointsIgnored", ""},
    {TracePointsMovedByLargeDistance, "TracePointsMovedByLargeDistance", ""},
    {TracePointsNotMatched, "TracePointsNotMatched", ""},
    {TracePointsOutOfSequence, "TracePointsOutOfSequence", ""},
    {TracePointsSpeedEstimated, "TracePointsSpeedEstimated", ""},
    {TracePointsSpeedIgnored, "TracePointsSpeedIgnored", ""},
  )

  # Interpolated geometry for the snapped route that is overlay-able onto a
  # map.
  class RoadSnapSnappedGeometry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An ordered list of positions used to plot a route on a map.
    #
    # **Note:**
    #
    # LineString and Polyline are mutually exclusive properties.
    member line_string : ::Array(::Array(::Float64)), "LineString", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter))

    # An ordered list of positions used to plot a route on a map in a lossy
    # compression format.
    #
    # **Note:**
    #
    # LineString and Polyline are mutually exclusive properties.
    member polyline : ::String, "Polyline"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " line_string="
      io << "[REDACTED]"
      io << ", polyline="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # TracePoints snapped onto the road network.
  class RoadSnapSnappedTracePoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Confidence value for the correctness of this point match.
    member confidence : ::Float64, "Confidence", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Position of the TracePoint provided within the request, at the same
    # index.
    member original_position : ::Array(::Float64), "OriginalPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # **Required.**
    # Snapped position of the TracePoint provided within the request, at the
    # same index.
    member snapped_position : ::Array(::Float64), "SnappedPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " confidence="
      io << "[REDACTED]"
      io << ", original_position="
      io << "[REDACTED]"
      io << ", snapped_position="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # TracePoint indices for which the provided notice code corresponds to.
  class RoadSnapTracePoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # GPS Heading at the position.
    member heading : ::Float64, "Heading", default: 0.0, converter: AWS::JSON::Float64Converter

    # Speed at the specified trace point .
    #
    # **Unit**: `kilometers per hour`
    member speed : ::Float64, "Speed", default: 0.0, converter: AWS::JSON::Float64Converter

    # Timestamp of the event.
    member timestamp : ::String, "Timestamp"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", heading="
      io << "[REDACTED]"
      io << ", speed="
      io << "[REDACTED]"
      io << ", timestamp="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Trailer options corresponding to the vehicle.
  class RoadSnapTrailerOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Number of trailers attached to the vehicle.
    #
    # Default value: `0`
    member trailer_count : ::Int32, "TrailerCount"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " trailer_count="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RoadSnapTravelMode, RoadSnapTravelMode,
    {Car, "Car", ""},
    {Pedestrian, "Pedestrian", ""},
    {Scooter, "Scooter", ""},
    {Truck, "Truck", ""},
  )

  # Travel mode related options for the provided travel mode.
  class RoadSnapTravelModeOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Travel mode options when the provided travel mode is `Truck`.
    member truck : AWS::GeoRoutes::RoadSnapTruckOptions, "Truck"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " truck="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Travel mode options when the provided travel mode is `Truck`.
  class RoadSnapTruckOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Gross weight of the vehicle including trailers, and goods at capacity.
    #
    # **Unit**: `kilograms`
    member gross_weight : ::Int64, "GrossWeight", default: 0_i64

    # List of Hazardous cargos contained in the vehicle.
    member hazardous_cargos : ::Array((AWS::GeoRoutes::RoadSnapHazardousCargoType | ::String)), "HazardousCargos", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RoadSnapHazardousCargoType)

    # Height of the vehicle.
    #
    # **Unit**: `centimeters`
    member height : ::Int64, "Height", default: 0_i64

    # Length of the vehicle.
    #
    # **Unit**: `centimeters`
    member length : ::Int64, "Length", default: 0_i64

    # Trailer options corresponding to the vehicle.
    member trailer : AWS::GeoRoutes::RoadSnapTrailerOptions, "Trailer"

    # The tunnel restriction code.
    #
    # Tunnel categories in this list indicate the restrictions which apply
    # to certain tunnels in Great Britain. They relate to the types of
    # dangerous goods that can be transported through them.
    #
    # - *Tunnel Category B* *Risk Level*: Limited risk
    # - *Restrictions*: Few restrictions
    #
    # *Tunnel Category C*
    #
    # - *Risk Level*: Medium risk
    # - *Restrictions*: Some restrictions
    #
    # *Tunnel Category D*
    #
    # - *Risk Level*: High risk
    # - *Restrictions*: Many restrictions occur
    #
    # *Tunnel Category E*
    #
    # - *Risk Level*: Very high risk
    # - *Restrictions*: Restricted tunnel
    member tunnel_restriction_code : ::String, "TunnelRestrictionCode"

    # Width of the vehicle in centimeters.
    member width : ::Int64, "Width", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " gross_weight="
      io << "[REDACTED]"
      io << ", hazardous_cargos="
      io << "[REDACTED]"
      io << ", height="
      io << "[REDACTED]"
      io << ", length="
      io << "[REDACTED]"
      io << ", trailer="
      io << "[REDACTED]"
      io << ", tunnel_restriction_code="
      io << "[REDACTED]"
      io << ", width="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The route.
  class Route
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A leg is a section of a route from one waypoint to the next. A leg
    # could be of type Vehicle, Pedestrian or Ferry. Legs of different types
    # could occur together within a single route. For example, a car
    # employing the use of a Ferry will contain Vehicle legs corresponding
    # to journey on land, and Ferry legs corresponding to the journey via
    # Ferry.
    member legs : ::Array(AWS::GeoRoutes::RouteLeg), "Legs", required: true

    # **Required.**
    # Important labels including names and route numbers that differentiate
    # the current route from the alternatives presented.
    member major_road_labels : ::Array(AWS::GeoRoutes::RouteMajorRoadLabel), "MajorRoadLabels", required: true

    # Summarized details of the leg.
    member summary : AWS::GeoRoutes::RouteSummary, "Summary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " legs="
      io << "[REDACTED]"
      io << ", major_road_labels="
      io << "[REDACTED]"
      io << ", summary="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details of the access point.
  class RouteAccessPointDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Wheelchair accessibility information for the access point.
    member accessibility : AWS::GeoRoutes::RouteAccessibilityAvailabilityDetails, "Accessibility"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteAccessibilityAttribute, RouteAccessibilityAttribute,
    {Wheelchair, "Wheelchair", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteAccessibilityAvailability, RouteAccessibilityAvailability,
    {Available, "Available", ""},
    {Limited, "Limited", ""},
    {Unavailable, "Unavailable", ""},
    {Unknown, "Unknown", ""},
  )

  # Details about the availability of accessibility features.
  class RouteAccessibilityAvailabilityDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Wheelchair accessibility status.
    member wheelchair : (AWS::GeoRoutes::RouteAccessibilityAvailability | ::String), "Wheelchair", converter: AWS::GeoRoutes::Converters::RouteAccessibilityAvailability

    define_shape_methods
  end

  # Features that are allowed while calculating a route.
  class RouteAllowOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allow Hot (High Occupancy Toll) lanes while calculating the route.
    #
    # Default value: `false`
    member hot : ::Bool, "Hot"

    # Allow Hov (High Occupancy vehicle) lanes while calculating the route.
    #
    # Default value: `false`
    member hov : ::Bool, "Hov"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " hot="
      io << "[REDACTED]"
      io << ", hov="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Required attribution to display.
  class RouteAttribution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL to an external resource.
    member web_link : AWS::GeoRoutes::RouteWebLink, "WebLink", required: true

    # The type of the attribution link.
    member attribution_type : (AWS::GeoRoutes::RouteAttributionType | ::String), "AttributionType", converter: AWS::GeoRoutes::Converters::RouteAttributionType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " web_link="
      io << "[REDACTED]"
      io << ", attribution_type="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteAttributionType, RouteAttributionType,
    {Disclaimer, "Disclaimer", ""},
    {Tariff, "Tariff", ""},
  )

  # Areas to be avoided.
  class RouteAvoidanceArea
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member geometry : AWS::GeoRoutes::RouteAvoidanceAreaGeometry, "Geometry", required: true

    # Exceptions to the provided avoidance geometry, to be included while
    # calculating the route.
    member except : ::Array(AWS::GeoRoutes::RouteAvoidanceAreaGeometry), "Except"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " geometry="
      io << "[REDACTED]"
      io << ", except="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Geometry of the area to be avoided.
  class RouteAvoidanceAreaGeometry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Geometry defined as a corridor - a LineString with a radius that
    # defines the width of the corridor.
    member corridor : AWS::GeoRoutes::Corridor, "Corridor"

    # Geometry defined as a bounding box. The first pair represents the X
    # and Y coordinates (longitude and latitude,) of the southwest corner of
    # the bounding box; the second pair represents the X and Y coordinates
    # (longitude and latitude) of the northeast corner.
    member bounding_box : ::Array(::Float64), "BoundingBox", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Geometry defined as a polygon with only one linear ring.
    member polygon : ::Array(::Array(::Array(::Float64))), "Polygon", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter)))

    # Geometry defined as an encoded corridor - an encoded polyline with a
    # radius that defines the width of the corridor.
    member polyline_corridor : AWS::GeoRoutes::PolylineCorridor, "PolylineCorridor"

    # A list of Isoline PolylinePolygon, for each isoline PolylinePolygon,
    # it contains PolylinePolygon of the first linear ring (the outer ring)
    # and from 2nd item to the last item (the inner rings). For more
    # information on polyline encoding, see
    # [https://github.com/aws-geospatial/polyline](https://github.com/aws-geospatial/polyline).
    member polyline_polygon : ::Array(::String), "PolylinePolygon"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " corridor="
      io << "[REDACTED]"
      io << ", bounding_box="
      io << "[REDACTED]"
      io << ", polygon="
      io << "[REDACTED]"
      io << ", polyline_corridor="
      io << "[REDACTED]"
      io << ", polyline_polygon="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies options for areas to avoid when calculating the route. This is
  # a best-effort avoidance setting, meaning the router will try to honor
  # the avoidance preferences but may still include restricted areas if no
  # feasible alternative route exists. If avoidance options are not
  # followed, the response will indicate that the avoidance criteria were
  # violated.
  class RouteAvoidanceOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Areas to be avoided. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member areas : ::Array(AWS::GeoRoutes::RouteAvoidanceArea), "Areas"

    # Avoid car-shuttle-trains while calculating the route. Not supported in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member car_shuttle_trains : ::Bool, "CarShuttleTrains"

    # Avoid controlled access highways while calculating the route.
    member controlled_access_highways : ::Bool, "ControlledAccessHighways"

    # Avoid dirt roads while calculating the route. Not supported in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member dirt_roads : ::Bool, "DirtRoads"

    # Avoid ferries while calculating the route.
    member ferries : ::Bool, "Ferries"

    # Avoid roads that have seasonal closure while calculating the route.
    # Not supported in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member seasonal_closure : ::Bool, "SeasonalClosure"

    # Avoids roads where the specified toll transponders are the only mode
    # of payment.
    member toll_roads : ::Bool, "TollRoads"

    # Avoids roads where the specified toll transponders are the only mode
    # of payment. Not supported in `ap-southeast-1` and `ap-southeast-5`
    # regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member toll_transponders : ::Bool, "TollTransponders"

    # Truck road type identifiers. `BK1` through `BK4` apply only to Sweden.
    # `A2,A4,B2,B4,C,D,ET2,ET4` apply only to Mexico. Not supported in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # **Note:**
    #
    # There are currently no other supported values as of 26th April 2024.
    member truck_road_types : ::Array(::String), "TruckRoadTypes"

    # Avoid tunnels while calculating the route. Not supported in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member tunnels : ::Bool, "Tunnels"

    # Avoid U-turns for calculation on highways and motorways. Not supported
    # in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member u_turns : ::Bool, "UTurns"

    # Zone categories to be avoided. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member zone_categories : ::Array(AWS::GeoRoutes::RouteAvoidanceZoneCategory), "ZoneCategories"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " areas="
      io << "[REDACTED]"
      io << ", car_shuttle_trains="
      io << "[REDACTED]"
      io << ", controlled_access_highways="
      io << "[REDACTED]"
      io << ", dirt_roads="
      io << "[REDACTED]"
      io << ", ferries="
      io << "[REDACTED]"
      io << ", seasonal_closure="
      io << "[REDACTED]"
      io << ", toll_roads="
      io << "[REDACTED]"
      io << ", toll_transponders="
      io << "[REDACTED]"
      io << ", truck_road_types="
      io << "[REDACTED]"
      io << ", tunnels="
      io << "[REDACTED]"
      io << ", u_turns="
      io << "[REDACTED]"
      io << ", zone_categories="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Zone categories to be avoided. Not supported in `ap-southeast-1` and
  # `ap-southeast-5` regions for
  # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
  # customers.
  class RouteAvoidanceZoneCategory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Zone category to be avoided.
    member category : (AWS::GeoRoutes::RouteZoneCategory | ::String), "Category", converter: AWS::GeoRoutes::Converters::RouteZoneCategory, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " category="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Travel mode options when the provided travel mode is `Car`. For
  # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
  # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
  # `LicensePlate` options.
  class RouteCarOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Engine type of the vehicle. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member engine_type : (AWS::GeoRoutes::RouteEngineType | ::String), "EngineType", converter: AWS::GeoRoutes::Converters::RouteEngineType

    # The vehicle License Plate.
    member license_plate : AWS::GeoRoutes::RouteVehicleLicensePlate, "LicensePlate"

    # Maximum speed specified. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # **Unit**: `kilometers per hour`
    member max_speed : ::Float64, "MaxSpeed", converter: AWS::JSON::Float64Converter

    # The number of occupants in the vehicle. Not supported in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # Default value: `1`
    member occupancy : ::Int32, "Occupancy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " engine_type="
      io << "[REDACTED]"
      io << ", license_plate="
      io << "[REDACTED]"
      io << ", max_speed="
      io << "[REDACTED]"
      io << ", occupancy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about the EV charge at the current step.
  class RouteChargeStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Estimated vehicle battery charge before this step (in kWh).
    member arrival_charge : ::Float64, "ArrivalCharge", converter: AWS::JSON::Float64Converter

    # Maximum charging power available to the vehicle.
    #
    # **Unit**: `KwH`
    member consumable_power : ::Float64, "ConsumablePower", converter: AWS::JSON::Float64Converter

    # Details that are specific to a Charge step.
    #
    # **Unit**: `KwH`
    member desired_charge : ::Float64, "DesiredCharge", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arrival_charge="
      io << "[REDACTED]"
      io << ", consumable_power="
      io << "[REDACTED]"
      io << ", desired_charge="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details related to the continue highway step.
  class RouteContinueHighwayStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the intersection, if applicable to the step.
    member intersection : ::Array(AWS::GeoRoutes::LocalizedString), "Intersection", required: true

    # Steering direction for the step.
    member steering_direction : (AWS::GeoRoutes::RouteSteeringDirection | ::String), "SteeringDirection", converter: AWS::GeoRoutes::Converters::RouteSteeringDirection

    # Angle of the turn.
    member turn_angle : ::Float64, "TurnAngle", default: 0.0, converter: AWS::JSON::Float64Converter

    # Intensity of the turn.
    member turn_intensity : (AWS::GeoRoutes::RouteTurnIntensity | ::String), "TurnIntensity", converter: AWS::GeoRoutes::Converters::RouteTurnIntensity

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intersection="
      io << "[REDACTED]"
      io << ", steering_direction="
      io << "[REDACTED]"
      io << ", turn_angle="
      @turn_angle.inspect(io)
      io << ", turn_intensity="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details related to the continue step.
  class RouteContinueStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the intersection, if applicable to the step.
    member intersection : ::Array(AWS::GeoRoutes::LocalizedString), "Intersection", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intersection="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Options related to the destination.
  class RouteDestinationOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The distance in meters from the destination point within which certain
    # routing actions (such as U-turns or left turns across traffic) are
    # restricted. This helps generate more practical routes by avoiding
    # potentially dangerous maneuvers near the endpoint.
    member avoid_actions_for_distance : ::Int64, "AvoidActionsForDistance", default: 0_i64

    # Avoid U-turns for calculation on highways and motorways.
    member avoid_u_turns : ::Bool, "AvoidUTurns"

    # GPS Heading at the position.
    member heading : ::Float64, "Heading", default: 0.0, converter: AWS::JSON::Float64Converter

    # Options to configure matching the provided position to the road
    # network.
    member matching : AWS::GeoRoutes::RouteMatchingOptions, "Matching"

    # Options to configure matching the provided position to a side of the
    # street.
    member side_of_street : AWS::GeoRoutes::RouteSideOfStreetOptions, "SideOfStreet"

    # Duration of the stop.
    #
    # **Unit**: `seconds`
    member stop_duration : ::Int64, "StopDuration", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " avoid_actions_for_distance="
      io << "[REDACTED]"
      io << ", avoid_u_turns="
      io << "[REDACTED]"
      io << ", heading="
      io << "[REDACTED]"
      io << ", matching="
      io << "[REDACTED]"
      io << ", side_of_street="
      io << "[REDACTED]"
      io << ", stop_duration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteDirection, RouteDirection,
    {East, "East", ""},
    {North, "North", ""},
    {South, "South", ""},
    {West, "West", ""},
  )

  # Driver related options.
  class RouteDriverOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Driver work-rest schedule. Stops are added to fulfil the provided rest
    # schedule.
    member schedule : ::Array(AWS::GeoRoutes::RouteDriverScheduleInterval), "Schedule"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " schedule="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Interval of the driver work-rest schedule. Stops are added to fulfil the
  # provided rest schedule.
  class RouteDriverScheduleInterval
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Maximum allowed driving time before stopping to rest.
    #
    # **Unit**: `seconds`
    member drive_duration : ::Int64, "DriveDuration", default: 0_i64, required: true

    # **Required.**
    # Resting time before the driver can continue driving.
    #
    # **Unit**: `seconds`
    member rest_duration : ::Int64, "RestDuration", default: 0_i64, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " drive_duration="
      io << "[REDACTED]"
      io << ", rest_duration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Type of the emission.
  #
  # **Valid values**: `Euro1, Euro2, Euro3, Euro4, Euro5, Euro6, EuroEev`
  class RouteEmissionType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Type of the emission.
    #
    # **Valid values**: `Euro1, Euro2, Euro3, Euro4, Euro5, Euro6, EuroEev`
    member type_ : ::String, "Type", required: true

    # The CO 2 emission classes.
    member co2_emission_class : ::String, "Co2EmissionClass"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      io << "[REDACTED]"
      io << ", co2_emission_class="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteEngineType, RouteEngineType,
    {Electric, "Electric", ""},
    {InternalCombustion, "InternalCombustion", ""},
    {PluginHybrid, "PluginHybrid", ""},
  )

  # Details related to the enter highway step.
  class RouteEnterHighwayStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the intersection, if applicable to the step.
    member intersection : ::Array(AWS::GeoRoutes::LocalizedString), "Intersection", required: true

    # Steering direction for the step.
    member steering_direction : (AWS::GeoRoutes::RouteSteeringDirection | ::String), "SteeringDirection", converter: AWS::GeoRoutes::Converters::RouteSteeringDirection

    # Angle of the turn.
    member turn_angle : ::Float64, "TurnAngle", default: 0.0, converter: AWS::JSON::Float64Converter

    # Intensity of the turn.
    member turn_intensity : (AWS::GeoRoutes::RouteTurnIntensity | ::String), "TurnIntensity", converter: AWS::GeoRoutes::Converters::RouteTurnIntensity

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intersection="
      io << "[REDACTED]"
      io << ", steering_direction="
      io << "[REDACTED]"
      io << ", turn_angle="
      @turn_angle.inspect(io)
      io << ", turn_intensity="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies strict exclusion options for the route calculation. This
  # setting mandates that the router will avoid any routes that include the
  # specified options, rather than merely attempting to minimize them.
  class RouteExclusionOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of countries to be avoided defined by two-letter or three-letter
    # country codes.
    member countries : ::Array(::String), "Countries", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " countries="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details related to the exit step.
  class RouteExitStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the intersection, if applicable to the step.
    member intersection : ::Array(AWS::GeoRoutes::LocalizedString), "Intersection", required: true

    # Exit to be taken.
    member relative_exit : ::Int32, "RelativeExit"

    # Steering direction for the step.
    member steering_direction : (AWS::GeoRoutes::RouteSteeringDirection | ::String), "SteeringDirection", converter: AWS::GeoRoutes::Converters::RouteSteeringDirection

    # Angle of the turn.
    member turn_angle : ::Float64, "TurnAngle", default: 0.0, converter: AWS::JSON::Float64Converter

    # Intensity of the turn.
    member turn_intensity : (AWS::GeoRoutes::RouteTurnIntensity | ::String), "TurnIntensity", converter: AWS::GeoRoutes::Converters::RouteTurnIntensity

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intersection="
      io << "[REDACTED]"
      io << ", relative_exit="
      io << "[REDACTED]"
      io << ", steering_direction="
      io << "[REDACTED]"
      io << ", turn_angle="
      @turn_angle.inspect(io)
      io << ", turn_intensity="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Steps of a leg that must be performed after the travel portion of the
  # leg.
  class RouteFerryAfterTravelStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the step.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", default: 0_i64, required: true

    # **Required.**
    # Type of the step.
    member type_ : (AWS::GeoRoutes::RouteFerryAfterTravelStepType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteFerryAfterTravelStepType, required: true

    # Brief description of the step in the requested language.
    #
    # **Note:**
    #
    # Only available when the TravelStepType is Default.
    member instruction : ::String, "Instruction"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", instruction="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteFerryAfterTravelStepType, RouteFerryAfterTravelStepType,
    {Deboard, "Deboard", ""},
  )

  # Details corresponding to the arrival for the leg.
  class RouteFerryArrival
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Place details corresponding to the arrival.
    member place : AWS::GeoRoutes::RouteFerryPlace, "Place", required: true

    # The arrival time.
    member time : ::String, "Time"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place="
      io << "[REDACTED]"
      io << ", time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Steps of a leg that must be performed before the travel portion of the
  # leg.
  class RouteFerryBeforeTravelStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the step.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", default: 0_i64, required: true

    # **Required.**
    # Type of the step.
    member type_ : (AWS::GeoRoutes::RouteFerryBeforeTravelStepType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteFerryBeforeTravelStepType, required: true

    # Brief description of the step in the requested language.
    #
    # **Note:**
    #
    # Only available when the TravelStepType is Default.
    member instruction : ::String, "Instruction"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", instruction="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteFerryBeforeTravelStepType, RouteFerryBeforeTravelStepType,
    {Board, "Board", ""},
  )

  # Details corresponding to the departure for the leg.
  class RouteFerryDeparture
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Place details corresponding to the departure.
    member place : AWS::GeoRoutes::RouteFerryPlace, "Place", required: true

    # The departure time.
    member time : ::String, "Time"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place="
      io << "[REDACTED]"
      io << ", time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # FerryLegDetails is populated when the Leg type is Ferry, and provides
  # additional information that is specific to ferry travel.
  class RouteFerryLegDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Steps of a leg that must be performed after the travel portion of the
    # leg.
    member after_travel_steps : ::Array(AWS::GeoRoutes::RouteFerryAfterTravelStep), "AfterTravelSteps", required: true

    # **Required.**
    # Details corresponding to the arrival for the leg.
    member arrival : AWS::GeoRoutes::RouteFerryArrival, "Arrival", required: true

    # **Required.**
    # Steps of a leg that must be performed before the travel portion of the
    # leg.
    member before_travel_steps : ::Array(AWS::GeoRoutes::RouteFerryBeforeTravelStep), "BeforeTravelSteps", required: true

    # **Required.**
    # Details corresponding to the departure for the leg.
    member departure : AWS::GeoRoutes::RouteFerryDeparture, "Departure", required: true

    # **Required.**
    # Notices are additional information returned that indicate issues that
    # occurred during route calculation.
    member notices : ::Array(AWS::GeoRoutes::RouteFerryNotice), "Notices", required: true

    # **Required.**
    # Waypoints that were passed through during the leg. This includes the
    # waypoints that were configured with the PassThrough option.
    member pass_through_waypoints : ::Array(AWS::GeoRoutes::RoutePassThroughWaypoint), "PassThroughWaypoints", required: true

    # **Required.**
    # Spans that were computed for the requested SpanAdditionalFeatures.
    member spans : ::Array(AWS::GeoRoutes::RouteFerrySpan), "Spans", required: true

    # **Required.**
    # Steps of a leg that must be performed before the travel portion of the
    # leg.
    member travel_steps : ::Array(AWS::GeoRoutes::RouteFerryTravelStep), "TravelSteps", required: true

    # Route name of the ferry line.
    member route_name : ::String, "RouteName"

    # Summarized details of the leg.
    member summary : AWS::GeoRoutes::RouteFerrySummary, "Summary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " after_travel_steps="
      io << "[REDACTED]"
      io << ", arrival="
      io << "[REDACTED]"
      io << ", before_travel_steps="
      io << "[REDACTED]"
      io << ", departure="
      io << "[REDACTED]"
      io << ", notices="
      @notices.inspect(io)
      io << ", pass_through_waypoints="
      io << "[REDACTED]"
      io << ", spans="
      io << "[REDACTED]"
      io << ", travel_steps="
      io << "[REDACTED]"
      io << ", route_name="
      io << "[REDACTED]"
      io << ", summary="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Notices are additional information returned that indicate issues that
  # occurred during route calculation.
  class RouteFerryNotice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Code corresponding to the issue.
    member code : (AWS::GeoRoutes::RouteFerryNoticeCode | ::String), "Code", converter: AWS::GeoRoutes::Converters::RouteFerryNoticeCode, required: true

    # Impact corresponding to the issue. While Low impact notices can be
    # safely ignored, High impact notices must be evaluated further to
    # determine the impact.
    member impact : (AWS::GeoRoutes::RouteNoticeImpact | ::String), "Impact", converter: AWS::GeoRoutes::Converters::RouteNoticeImpact

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteFerryNoticeCode, RouteFerryNoticeCode,
    {AccuratePolylineUnavailable, "AccuratePolylineUnavailable", ""},
    {NoSchedule, "NoSchedule", ""},
    {Other, "Other", ""},
    {ViolatedAvoidFerry, "ViolatedAvoidFerry", ""},
    {ViolatedAvoidRailFerry, "ViolatedAvoidRailFerry", ""},
    {SeasonalClosure, "SeasonalClosure", ""},
    {PotentialViolatedVehicleRestrictionUsage, "PotentialViolatedVehicleRestrictionUsage", ""},
    {ViolatedAvoidAreas, "ViolatedAvoidAreas", ""},
    {ViolatedVehicleRestriction, "ViolatedVehicleRestriction", ""},
  )

  # Summary including duration and distance for the entire leg.
  class RouteFerryOverviewSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Distance of the entire leg.
    #
    # **Unit**: `meters`
    member distance : ::Int64, "Distance", default: 0_i64, required: true

    # **Required.**
    # Duration of the entire leg.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", default: 0_i64, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " distance="
      io << "[REDACTED]"
      io << ", duration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Position provided in the request.
  class RouteFerryPlace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # The name of the place.
    member name : ::String, "Name"

    # Position provided in the request.
    member original_position : ::Array(::Float64), "OriginalPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Index of the waypoint in the request.
    member waypoint_index : ::Int32, "WaypointIndex"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", original_position="
      io << "[REDACTED]"
      io << ", waypoint_index="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Span computed for the requested SpanAdditionalFeatures.
  class RouteFerrySpan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # 3 letter Country code corresponding to the Span.
    member country : ::String, "Country"

    # Distance of the computed span. This feature doesn't split a span, but
    # is always computed on a span split by other properties.
    #
    # **Unit**: `meters`
    member distance : ::Int64, "Distance", default: 0_i64

    # Duration of the computed span. This feature doesn't split a span, but
    # is always computed on a span split by other properties.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", default: 0_i64

    # Offset in the leg geometry corresponding to the start of this span.
    member geometry_offset : ::Int32, "GeometryOffset"

    # Names of the ferry span in available languages.
    member names : ::Array(AWS::GeoRoutes::LocalizedString), "Names"

    # 2-3 letter Region code corresponding to the Span. This is either a
    # province or a state.
    member region : ::String, "Region"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " country="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", duration="
      io << "[REDACTED]"
      io << ", geometry_offset="
      @geometry_offset.inspect(io)
      io << ", names="
      io << "[REDACTED]"
      io << ", region="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summarized details for the leg including travel steps only. The Distance
  # for the travel only portion of the journey is the same as the Distance
  # within the Overview summary.
  class RouteFerrySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summarized details for the leg including before travel, travel and
    # after travel steps.
    member overview : AWS::GeoRoutes::RouteFerryOverviewSummary, "Overview"

    # Summarized details for the leg including travel steps only. The
    # Distance for the travel only portion of the journey is in meters
    member travel_only : AWS::GeoRoutes::RouteFerryTravelOnlySummary, "TravelOnly"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " overview="
      io << "[REDACTED]"
      io << ", travel_only="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summarized details for the leg including travel steps only. The Distance
  # for the travel only portion of the journey is the same as the Distance
  # within the Overview summary.
  class RouteFerryTravelOnlySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Total duration in free flowing traffic, which is the best case or
    # shortest duration possible to cover the leg.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", default: 0_i64, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Steps of a leg that must be performed during the travel portion of the
  # leg.
  class RouteFerryTravelStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the step.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", default: 0_i64, required: true

    # **Required.**
    # Type of the step.
    member type_ : (AWS::GeoRoutes::RouteFerryTravelStepType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteFerryTravelStepType, required: true

    # Distance of the step.
    member distance : ::Int64, "Distance", default: 0_i64

    # Offset in the leg geometry corresponding to the start of this step.
    member geometry_offset : ::Int32, "GeometryOffset"

    # Brief description of the step in the requested language.
    #
    # **Note:**
    #
    # Only available when the TravelStepType is Default.
    member instruction : ::String, "Instruction"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", geometry_offset="
      @geometry_offset.inspect(io)
      io << ", instruction="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteFerryTravelStepType, RouteFerryTravelStepType,
    {Depart, "Depart", ""},
    {Continue, "Continue", ""},
    {Arrive, "Arrive", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteHazardousCargoType, RouteHazardousCargoType,
    {Combustible, "Combustible", ""},
    {Corrosive, "Corrosive", ""},
    {Explosive, "Explosive", ""},
    {Flammable, "Flammable", ""},
    {Gas, "Gas", ""},
    {HarmfulToWater, "HarmfulToWater", ""},
    {Organic, "Organic", ""},
    {Other, "Other", ""},
    {Poison, "Poison", ""},
    {PoisonousInhalation, "PoisonousInhalation", ""},
    {Radioactive, "Radioactive", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteIntermodalEnabledLegs, RouteIntermodalEnabledLegs,
    {FirstLeg, "FirstLeg", ""},
    {LastLeg, "LastLeg", ""},
    {EntireRoute, "EntireRoute", ""},
    {None, "None", ""},
  )

  # Options related to intermodal routing.
  #
  # **Note:**
  #
  # Not supported in `ap-southeast-1` and `ap-southeast-5` regions for
  # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
  # customers.
  class RouteIntermodalOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Accessibility attributes to consider when calculating the route.
    member accessibility_attributes : ::Array((AWS::GeoRoutes::RouteAccessibilityAttribute | ::String)), "AccessibilityAttributes", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteAccessibilityAttribute)

    # Maximum number of transfers allowed when calculating the route.
    member max_transfers : ::Int32, "MaxTransfers"

    # Options for the pedestrian leg of the intermodal route.
    member pedestrian : AWS::GeoRoutes::RouteIntermodalPedestrianOptions, "Pedestrian"

    # Options for the rental leg of the intermodal route.
    member rental : AWS::GeoRoutes::RouteIntermodalRentalOptions, "Rental"

    # Options for the taxi leg of the intermodal route.
    member taxi : AWS::GeoRoutes::RouteIntermodalTaxiOptions, "Taxi"

    # Options for the transit leg of the intermodal route.
    member transit : AWS::GeoRoutes::RouteIntermodalTransitOptions, "Transit"

    # Options for the vehicle leg of the intermodal route.
    member vehicle : AWS::GeoRoutes::RouteIntermodalVehicleOptions, "Vehicle"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " accessibility_attributes="
      io << "[REDACTED]"
      io << ", max_transfers="
      @max_transfers.inspect(io)
      io << ", pedestrian="
      io << "[REDACTED]"
      io << ", rental="
      io << "[REDACTED]"
      io << ", taxi="
      io << "[REDACTED]"
      io << ", transit="
      io << "[REDACTED]"
      io << ", vehicle="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Options for the pedestrian leg of the intermodal route.
  class RouteIntermodalPedestrianOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum walking distance allowed.
    #
    # **Unit**: `meters`
    member max_distance : ::Int64, "MaxDistance"

    # Walking speed.
    #
    # **Unit**: `kilometers per hour`
    member speed : ::Float64, "Speed", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " max_distance="
      io << "[REDACTED]"
      io << ", speed="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Options for the rental leg of the intermodal route.
  class RouteIntermodalRentalOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allowed rental transport modes when calculating the route. By default,
    # all transport modes are allowed. Cannot be used together with
    # `ExcludedModes`.
    member allowed_modes : ::Array((AWS::GeoRoutes::RouteRentalMode | ::String)), "AllowedModes", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteRentalMode)

    # Specifies the portion of the route for which this leg type is enabled.
    # By default, the leg type is enabled for all legs. Valid values:
    #
    # - `FirstLeg` - Enable this leg type for the first non-pedestrian leg
    #   of the route.
    # - `LastLeg` - Enable this leg type for the last non-pedestrian leg of
    #   the route.
    # - `EntireRoute` - Enable this leg type for the entire route.
    # - `None` - Disable this leg type entirely.
    member enabled_for : ::Array((AWS::GeoRoutes::RouteIntermodalEnabledLegs | ::String)), "EnabledFor", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteIntermodalEnabledLegs)

    # Excluded rental transport modes when calculating the route. By
    # default, all transport modes are allowed. Cannot be used together with
    # `AllowedModes`.
    member excluded_modes : ::Array((AWS::GeoRoutes::RouteRentalMode | ::String)), "ExcludedModes", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteRentalMode)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " allowed_modes="
      io << "[REDACTED]"
      io << ", enabled_for="
      io << "[REDACTED]"
      io << ", excluded_modes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Options for the taxi leg of the intermodal route.
  class RouteIntermodalTaxiOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allowed taxi transport modes when calculating the route. By default,
    # all transport modes are allowed. Cannot be used together with
    # `ExcludedModes`.
    member allowed_modes : ::Array((AWS::GeoRoutes::RouteTaxiMode | ::String)), "AllowedModes", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteTaxiMode)

    # Specifies the portion of the route for which this leg type is enabled.
    # By default, the leg type is enabled for all legs. Valid values:
    #
    # - `FirstLeg` - Enable this leg type for the first non-pedestrian leg
    #   of the route.
    # - `LastLeg` - Enable this leg type for the last non-pedestrian leg of
    #   the route.
    # - `EntireRoute` - Enable this leg type for the entire route.
    # - `None` - Disable this leg type entirely.
    member enabled_for : ::Array((AWS::GeoRoutes::RouteIntermodalEnabledLegs | ::String)), "EnabledFor", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteIntermodalEnabledLegs)

    # Excluded taxi transport modes when calculating the route. By default,
    # all transport modes are allowed. Cannot be used together with
    # `AllowedModes`.
    member excluded_modes : ::Array((AWS::GeoRoutes::RouteTaxiMode | ::String)), "ExcludedModes", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteTaxiMode)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " allowed_modes="
      io << "[REDACTED]"
      io << ", enabled_for="
      io << "[REDACTED]"
      io << ", excluded_modes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Options for the transit leg of the intermodal route.
  class RouteIntermodalTransitOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allowed transit transport modes when calculating the route. By
    # default, all transport modes are allowed. Cannot be used together with
    # `ExcludedModes`.
    member allowed_modes : ::Array((AWS::GeoRoutes::RouteTransitMode | ::String)), "AllowedModes", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteTransitMode)

    # Specifies the portion of the route for which this leg type is enabled.
    # By default, the leg type is enabled for all legs. Valid values:
    #
    # - `FirstLeg` - Enable this leg type for the first non-pedestrian leg
    #   of the route.
    # - `LastLeg` - Enable this leg type for the last non-pedestrian leg of
    #   the route.
    # - `EntireRoute` - Enable this leg type for the entire route.
    # - `None` - Disable this leg type entirely.
    member enabled_for : ::Array((AWS::GeoRoutes::RouteIntermodalEnabledLegs | ::String)), "EnabledFor", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteIntermodalEnabledLegs)

    # Excluded transit transport modes when calculating the route. By
    # default, all transport modes are allowed. Cannot be used together with
    # `AllowedModes`.
    member excluded_modes : ::Array((AWS::GeoRoutes::RouteTransitMode | ::String)), "ExcludedModes", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteTransitMode)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " allowed_modes="
      io << "[REDACTED]"
      io << ", enabled_for="
      io << "[REDACTED]"
      io << ", excluded_modes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Options for the vehicle leg of the intermodal route.
  class RouteIntermodalVehicleOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allowed vehicle transport modes when calculating the route. By
    # default, all transport modes are allowed. Cannot be used together with
    # `ExcludedModes`.
    member allowed_modes : ::Array((AWS::GeoRoutes::RouteVehicleMode | ::String)), "AllowedModes", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteVehicleMode)

    # Specifies the portion of the route for which this leg type is enabled.
    # By default, the leg type is enabled for all legs. Valid values:
    #
    # - `FirstLeg` - Enable this leg type for the first non-pedestrian leg
    #   of the route.
    # - `LastLeg` - Enable this leg type for the last non-pedestrian leg of
    #   the route.
    # - `EntireRoute` - Enable this leg type for the entire route.
    # - `None` - Disable this leg type entirely.
    member enabled_for : ::Array((AWS::GeoRoutes::RouteIntermodalEnabledLegs | ::String)), "EnabledFor", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteIntermodalEnabledLegs)

    # Excluded vehicle transport modes when calculating the route. By
    # default, all transport modes are allowed. Cannot be used together with
    # `AllowedModes`.
    member excluded_modes : ::Array((AWS::GeoRoutes::RouteVehicleMode | ::String)), "ExcludedModes", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteVehicleMode)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " allowed_modes="
      io << "[REDACTED]"
      io << ", enabled_for="
      io << "[REDACTED]"
      io << ", excluded_modes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details that are specific to a Keep step.
  class RouteKeepStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the intersection, if applicable to the step.
    member intersection : ::Array(AWS::GeoRoutes::LocalizedString), "Intersection", required: true

    # Steering direction for the step.
    member steering_direction : (AWS::GeoRoutes::RouteSteeringDirection | ::String), "SteeringDirection", converter: AWS::GeoRoutes::Converters::RouteSteeringDirection

    # Angle of the turn.
    member turn_angle : ::Float64, "TurnAngle", default: 0.0, converter: AWS::JSON::Float64Converter

    # Intensity of the turn.
    member turn_intensity : (AWS::GeoRoutes::RouteTurnIntensity | ::String), "TurnIntensity", converter: AWS::GeoRoutes::Converters::RouteTurnIntensity

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intersection="
      io << "[REDACTED]"
      io << ", steering_direction="
      io << "[REDACTED]"
      io << ", turn_angle="
      @turn_angle.inspect(io)
      io << ", turn_intensity="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A leg is a section of a route from one waypoint to the next. A leg could
  # be of type Vehicle, Pedestrian or Ferry. Legs of different types could
  # occur together within a single route. For example, a car employing the
  # use of a Ferry will contain Vehicle legs corresponding to journey on
  # land, and Ferry legs corresponding to the journey via Ferry.
  class RouteLeg
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Geometry of the area to be avoided.
    member geometry : AWS::GeoRoutes::RouteLegGeometry, "Geometry", required: true

    # **Required.**
    # Specifies the mode of transport when calculating a route. Used in
    # estimating the speed of travel and road compatibility.
    #
    # Default value: `Car`
    member travel_mode : (AWS::GeoRoutes::RouteLegTravelMode | ::String), "TravelMode", converter: AWS::GeoRoutes::Converters::RouteLegTravelMode, required: true

    # **Required.**
    # Type of the leg.
    member type_ : (AWS::GeoRoutes::RouteLegType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteLegType, required: true

    # FerryLegDetails is populated when the Leg type is Ferry, and provides
    # additional information that is specific to ferry travel. Not supported
    # in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member ferry_leg_details : AWS::GeoRoutes::RouteFerryLegDetails, "FerryLegDetails"

    # List of languages for instructions within steps in the response. Not
    # supported in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member language : ::String, "Language"

    # Details related to the pedestrian leg.
    member pedestrian_leg_details : AWS::GeoRoutes::RoutePedestrianLegDetails, "PedestrianLegDetails"

    # Details related to the vehicle leg.
    member vehicle_leg_details : AWS::GeoRoutes::RouteVehicleLegDetails, "VehicleLegDetails"

    # Details related to the rental leg.
    #
    # **Note:**
    #
    # Not supported in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member rental_leg_details : AWS::GeoRoutes::RouteRentalLegDetails, "RentalLegDetails"

    # Details related to the taxi leg.
    #
    # **Note:**
    #
    # Not supported in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member taxi_leg_details : AWS::GeoRoutes::RouteTaxiLegDetails, "TaxiLegDetails"

    # Details related to the transit leg.
    member transit_leg_details : AWS::GeoRoutes::RouteTransitLegDetails, "TransitLegDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " geometry="
      io << "[REDACTED]"
      io << ", travel_mode="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", ferry_leg_details="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ", pedestrian_leg_details="
      io << "[REDACTED]"
      io << ", vehicle_leg_details="
      io << "[REDACTED]"
      io << ", rental_leg_details="
      io << "[REDACTED]"
      io << ", taxi_leg_details="
      io << "[REDACTED]"
      io << ", transit_leg_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteLegAdditionalFeature, RouteLegAdditionalFeature,
    {Elevation, "Elevation", ""},
    {Incidents, "Incidents", ""},
    {PassThroughWaypoints, "PassThroughWaypoints", ""},
    {Summary, "Summary", ""},
    {Tolls, "Tolls", ""},
    {TravelStepInstructions, "TravelStepInstructions", ""},
    {TruckRoadTypes, "TruckRoadTypes", ""},
    {TypicalDuration, "TypicalDuration", ""},
    {Zones, "Zones", ""},
    {Bookings, "Bookings", ""},
    {IntermediateStops, "IntermediateStops", ""},
    {NextDepartures, "NextDepartures", ""},
  )

  # The returned Route leg geometry.
  class RouteLegGeometry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An ordered list of positions used to plot a route on a map.
    #
    # **Note:**
    #
    # LineString and Polyline are mutually exclusive properties.
    member line_string : ::Array(::Array(::Float64)), "LineString", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter))

    # An ordered list of positions used to plot a route on a map in a lossy
    # compression format.
    #
    # **Note:**
    #
    # LineString and Polyline are mutually exclusive properties.
    member polyline : ::String, "Polyline"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " line_string="
      io << "[REDACTED]"
      io << ", polyline="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteLegTravelMode, RouteLegTravelMode,
    {Car, "Car", ""},
    {Ferry, "Ferry", ""},
    {Pedestrian, "Pedestrian", ""},
    {Scooter, "Scooter", ""},
    {Truck, "Truck", ""},
    {CarShuttleTrain, "CarShuttleTrain", ""},
    {AerialTramway, "AerialTramway", ""},
    {Airplane, "Airplane", ""},
    {Bus, "Bus", ""},
    {BusRapidTransit, "BusRapidTransit", ""},
    {CityTrain, "CityTrain", ""},
    {FunicularRailway, "FunicularRailway", ""},
    {HighSpeedTrain, "HighSpeedTrain", ""},
    {IntercityTrain, "IntercityTrain", ""},
    {InterregionalTrain, "InterregionalTrain", ""},
    {LightRail, "LightRail", ""},
    {Monorail, "Monorail", ""},
    {PrivateBus, "PrivateBus", ""},
    {RegionalTrain, "RegionalTrain", ""},
    {Subway, "Subway", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteLegType, RouteLegType,
    {Ferry, "Ferry", ""},
    {Pedestrian, "Pedestrian", ""},
    {Vehicle, "Vehicle", ""},
    {Rental, "Rental", ""},
    {Taxi, "Taxi", ""},
    {Transit, "Transit", ""},
  )

  # Important labels including names and route numbers that differentiate
  # the current route from the alternatives presented.
  class RouteMajorRoadLabel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the road (localized).
    member road_name : AWS::GeoRoutes::LocalizedString, "RoadName"

    # Route number of the road.
    member route_number : AWS::GeoRoutes::RouteNumber, "RouteNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " road_name="
      io << "[REDACTED]"
      io << ", route_number="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Options related to route matching.
  class RouteMatchingOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Attempts to match the provided position to a road similar to the
    # provided name.
    member name_hint : ::String, "NameHint"

    # If the distance to a highway/bridge/tunnel/sliproad is within
    # threshold, the waypoint will be snapped to the
    # highway/bridge/tunnel/sliproad.
    #
    # **Unit**: `meters`
    member on_road_threshold : ::Int64, "OnRoadThreshold", default: 0_i64

    # Considers all roads within the provided radius to match the provided
    # destination to. The roads that are considered are determined by the
    # provided Strategy.
    #
    # **Unit**: `meters`
    member radius : ::Int64, "Radius", default: 0_i64

    # Strategy that defines matching of the position onto the road network.
    # MatchAny considers all roads possible, whereas
    # MatchMostSignificantRoad matches to the most significant road.
    member strategy : (AWS::GeoRoutes::MatchingStrategy | ::String), "Strategy", converter: AWS::GeoRoutes::Converters::MatchingStrategy

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name_hint="
      io << "[REDACTED]"
      io << ", on_road_threshold="
      io << "[REDACTED]"
      io << ", radius="
      io << "[REDACTED]"
      io << ", strategy="
      @strategy.inspect(io)
      io << ">"
    end
  end

  # Allow Options related to the route matrix.
  class RouteMatrixAllowOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allow Hot (High Occupancy Toll) lanes while calculating the route.
    #
    # Default value: `false`
    member hot : ::Bool, "Hot"

    # Allow Hov (High Occupancy vehicle) lanes while calculating the route.
    #
    # Default value: `false`
    member hov : ::Bool, "Hov"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " hot="
      io << "[REDACTED]"
      io << ", hov="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # `AutoCircle` requests the route matrix service to define a `Circle`
  # boundary that best attempts to include most waypoints (`Origins` and
  # `Destinations`) using the `AutoCircle` settings. Any waypoints outside
  # of the auto-defined `Circle` boundary will be considered out of the
  # routing boundary, which results in a route matrix entry error.
  #
  # `AutoCircle` is only used in the request to configure a `Circle` for the
  # route calculation. The derived `Circle` will also be provided in the
  # response.
  class RouteMatrixAutoCircle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The minimal distance, in meters, between any waypoint and the
    # perimeter of the circle auto-defined for the boundary. Some margin is
    # usually recommended so that the routing has enough leeway to travel
    # from one waypoint to another optimally without conflicting with the
    # routing boundary.
    #
    # The total of `MaxRadius` and `Margin` must be less than or equal to
    # 200,000 meters.
    member margin : ::Int64, "Margin", default: 0_i64

    # The maximum radius, in meters, that the auto-defined `Circle` boundary
    # should have, before the `Margin` distance is added to the circle.
    #
    # The total of `MaxRadius` and `Margin` must be less than or equal to
    # 200,000 meters.
    member max_radius : ::Int64, "MaxRadius", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " margin="
      io << "[REDACTED]"
      io << ", max_radius="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Area to be avoided.
  class RouteMatrixAvoidanceArea
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Geometry of the area to be avoided.
    member geometry : AWS::GeoRoutes::RouteMatrixAvoidanceAreaGeometry, "Geometry", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " geometry="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Geometry of the area to be avoided.
  class RouteMatrixAvoidanceAreaGeometry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Geometry defined as a bounding box. The first pair represents the X
    # and Y coordinates (longitude and latitude,) of the southwest corner of
    # the bounding box; the second pair represents the X and Y coordinates
    # (longitude and latitude) of the northeast corner.
    member bounding_box : ::Array(::Float64), "BoundingBox", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Geometry defined as a polygon with only one linear ring.
    member polygon : ::Array(::Array(::Array(::Float64))), "Polygon", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter)))

    # A list of Isoline PolylinePolygon, for each isoline PolylinePolygon,
    # it contains PolylinePolygon of the first linear ring (the outer ring)
    # and from second item to the last item (the inner rings). For more
    # information on polyline encoding, see
    # [https://github.com/aws-geospatial/polyline](https://github.com/aws-geospatial/polyline).
    member polyline_polygon : ::Array(::String), "PolylinePolygon"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bounding_box="
      io << "[REDACTED]"
      io << ", polygon="
      io << "[REDACTED]"
      io << ", polyline_polygon="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies options for areas to avoid when calculating the route. This is
  # a best-effort avoidance setting, meaning the router will try to honor
  # the avoidance preferences but may still include restricted areas if no
  # feasible alternative route exists. If avoidance options are not
  # followed, the response will indicate that the avoidance criteria were
  # violated.
  class RouteMatrixAvoidanceOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Areas to be avoided.
    member areas : ::Array(AWS::GeoRoutes::RouteMatrixAvoidanceArea), "Areas"

    # Avoid car-shuttle-trains while calculating the route.
    member car_shuttle_trains : ::Bool, "CarShuttleTrains"

    # Avoid controlled access highways while calculating the route.
    member controlled_access_highways : ::Bool, "ControlledAccessHighways"

    # Avoid dirt roads while calculating the route.
    member dirt_roads : ::Bool, "DirtRoads"

    # Avoid ferries while calculating the route.
    member ferries : ::Bool, "Ferries"

    # Avoids roads where the specified toll transponders are the only mode
    # of payment.
    member toll_roads : ::Bool, "TollRoads"

    # Avoids roads where the specified toll transponders are the only mode
    # of payment.
    member toll_transponders : ::Bool, "TollTransponders"

    # Truck road type identifiers. `BK1` through `BK4` apply only to Sweden.
    # `A2,A4,B2,B4,C,D,ET2,ET4` apply only to Mexico.
    #
    # **Note:**
    #
    # There are currently no other supported values as of 26th April 2024.
    member truck_road_types : ::Array(::String), "TruckRoadTypes"

    # Avoid tunnels while calculating the route.
    member tunnels : ::Bool, "Tunnels"

    # Avoid U-turns for calculation on highways and motorways.
    member u_turns : ::Bool, "UTurns"

    # Zone categories to be avoided.
    member zone_categories : ::Array(AWS::GeoRoutes::RouteMatrixAvoidanceZoneCategory), "ZoneCategories"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " areas="
      io << "[REDACTED]"
      io << ", car_shuttle_trains="
      io << "[REDACTED]"
      io << ", controlled_access_highways="
      io << "[REDACTED]"
      io << ", dirt_roads="
      io << "[REDACTED]"
      io << ", ferries="
      io << "[REDACTED]"
      io << ", toll_roads="
      io << "[REDACTED]"
      io << ", toll_transponders="
      io << "[REDACTED]"
      io << ", truck_road_types="
      io << "[REDACTED]"
      io << ", tunnels="
      io << "[REDACTED]"
      io << ", u_turns="
      io << "[REDACTED]"
      io << ", zone_categories="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Zone categories to be avoided.
  class RouteMatrixAvoidanceZoneCategory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Zone category to be avoided.
    member category : (AWS::GeoRoutes::RouteMatrixZoneCategory | ::String), "Category", converter: AWS::GeoRoutes::Converters::RouteMatrixZoneCategory

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " category="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Boundary within which the matrix is to be calculated. All data, origins
  # and destinations outside the boundary are considered invalid.
  class RouteMatrixBoundary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Geometry of the area to be avoided.
    member geometry : AWS::GeoRoutes::RouteMatrixBoundaryGeometry, "Geometry"

    # No restrictions in terms of a routing boundary, and is typically used
    # for longer routes.
    member unbounded : ::Bool, "Unbounded"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " geometry="
      io << "[REDACTED]"
      io << ", unbounded="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Geometry of the routing boundary.
  class RouteMatrixBoundaryGeometry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # `AutoCircle` requests the route matrix service to define a `Circle`
    # boundary that best attempts to include most waypoints (`Origins` and
    # `Destinations`) using the `AutoCircle` settings. Any waypoints outside
    # of the auto-defined `Circle` boundary will be considered out of the
    # routing boundary, which results in a route matrix entry error.
    #
    # `AutoCircle` is only used in the request to configure a `Circle` for
    # the route calculation. The derived `Circle` will also be provided in
    # the response.
    member auto_circle : AWS::GeoRoutes::RouteMatrixAutoCircle, "AutoCircle"

    # Geometry defined as a circle. The circle defines the routing boundary
    # area. Any waypoints outside the circle will result in a route matrix
    # entry error.
    #
    # You can specify a `Circle` directly in the request, or it will be
    # auto-derived when `AutoCircle` is used. When `AutoCircle` is set in
    # the request, the response routing boundary will return `Circle`
    # derived from the `AutoCircle` settings.
    member circle : AWS::GeoRoutes::Circle, "Circle"

    # Geometry defined as a bounding box. The first pair represents the X
    # and Y coordinates (longitude and latitude,) of the southwest corner of
    # the bounding box; the second pair represents the X and Y coordinates
    # (longitude and latitude) of the northeast corner.
    #
    # Diagonal distance of the bounding box must be less than or equal to
    # 400,000 meters.
    member bounding_box : ::Array(::Float64), "BoundingBox", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Geometry defined as a polygon with only one linear ring. A linear ring
    # is a closed sequence of four or more coordinates. The first and last
    # coordinates are the same, forming a closed boundary. Each coordinate
    # is a position in [longitude, latitude] format.
    #
    # The structure is an array of linear rings (only 1 allowed). Each
    # linear ring is an array of coordinates (minimum 4), and each
    # coordinate is an array of two doubles [longitude, latitude].
    #
    # Maximum distance between any two vertices must be less than or equal
    # to 400,000 meters.
    member polygon : ::Array(::Array(::Array(::Float64))), "Polygon", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter)))

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " auto_circle="
      io << "[REDACTED]"
      io << ", circle="
      io << "[REDACTED]"
      io << ", bounding_box="
      io << "[REDACTED]"
      io << ", polygon="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Travel mode options when the provided travel mode is `Car`.
  class RouteMatrixCarOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The vehicle License Plate.
    member license_plate : AWS::GeoRoutes::RouteMatrixVehicleLicensePlate, "LicensePlate"

    # Maximum speed
    #
    # **Unit**: `kilometers per hour`
    member max_speed : ::Float64, "MaxSpeed", converter: AWS::JSON::Float64Converter

    # The number of occupants in the vehicle.
    #
    # Default value: `1`
    member occupancy : ::Int32, "Occupancy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " license_plate="
      io << "[REDACTED]"
      io << ", max_speed="
      io << "[REDACTED]"
      io << ", occupancy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The route destination.
  class RouteMatrixDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # Destination related options. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member options : AWS::GeoRoutes::RouteMatrixDestinationOptions, "Options"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", options="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Options related to the destination.
  class RouteMatrixDestinationOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Avoids actions for the provided distance. This is typically to
    # consider for users in moving vehicles who may not have sufficient time
    # to make an action at an origin or a destination.
    member avoid_actions_for_distance : ::Int64, "AvoidActionsForDistance", default: 0_i64

    # GPS Heading at the position.
    member heading : ::Float64, "Heading", default: 0.0, converter: AWS::JSON::Float64Converter

    # Options to configure matching the provided position to the road
    # network.
    member matching : AWS::GeoRoutes::RouteMatrixMatchingOptions, "Matching"

    # Options to configure matching the provided position to a side of the
    # street.
    member side_of_street : AWS::GeoRoutes::RouteMatrixSideOfStreetOptions, "SideOfStreet"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " avoid_actions_for_distance="
      io << "[REDACTED]"
      io << ", heading="
      io << "[REDACTED]"
      io << ", matching="
      io << "[REDACTED]"
      io << ", side_of_street="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The calculated route matrix containing the results for all pairs of
  # Origins to Destination positions. Each row corresponds to one entry in
  # Origins. Each entry in the row corresponds to the route from that entry
  # in Origins to an entry in Destination positions.
  class RouteMatrixEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total distance of travel for the route.
    member distance : ::Int64, "Distance", default: 0_i64, required: true

    # **Required.**
    # The expected duration of travel for the route.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", default: 0_i64, required: true

    # Error code that occurred during calculation of the route.
    member error : (AWS::GeoRoutes::RouteMatrixErrorCode | ::String), "Error", converter: AWS::GeoRoutes::Converters::RouteMatrixErrorCode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " distance="
      io << "[REDACTED]"
      io << ", duration="
      io << "[REDACTED]"
      io << ", error="
      @error.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteMatrixErrorCode, RouteMatrixErrorCode,
    {NoMatch, "NoMatch", ""},
    {NoMatchDestination, "NoMatchDestination", ""},
    {NoMatchOrigin, "NoMatchOrigin", ""},
    {NoRoute, "NoRoute", ""},
    {OutOfBounds, "OutOfBounds", ""},
    {OutOfBoundsDestination, "OutOfBoundsDestination", ""},
    {OutOfBoundsOrigin, "OutOfBoundsOrigin", ""},
    {Other, "Other", ""},
    {Violation, "Violation", ""},
  )

  # Specifies strict exclusion options for the route calculation. This
  # setting mandates that the router will avoid any routes that include the
  # specified options, rather than merely attempting to minimize them.
  class RouteMatrixExclusionOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of countries to be avoided defined by two-letter or three-letter
    # country codes.
    member countries : ::Array(::String), "Countries", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " countries="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteMatrixHazardousCargoType, RouteMatrixHazardousCargoType,
    {Combustible, "Combustible", ""},
    {Corrosive, "Corrosive", ""},
    {Explosive, "Explosive", ""},
    {Flammable, "Flammable", ""},
    {Gas, "Gas", ""},
    {HarmfulToWater, "HarmfulToWater", ""},
    {Organic, "Organic", ""},
    {Other, "Other", ""},
    {Poison, "Poison", ""},
    {PoisonousInhalation, "PoisonousInhalation", ""},
    {Radioactive, "Radioactive", ""},
  )

  # Matching options.
  class RouteMatrixMatchingOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Attempts to match the provided position to a road similar to the
    # provided name.
    member name_hint : ::String, "NameHint"

    # If the distance to a highway/bridge/tunnel/sliproad is within
    # threshold, the waypoint will be snapped to the
    # highway/bridge/tunnel/sliproad.
    #
    # **Unit**: `meters`
    member on_road_threshold : ::Int64, "OnRoadThreshold", default: 0_i64

    # Considers all roads within the provided radius to match the provided
    # destination to. The roads that are considered are determined by the
    # provided Strategy.
    #
    # **Unit**: `meters`
    member radius : ::Int64, "Radius", default: 0_i64

    # Strategy that defines matching of the position onto the road network.
    # MatchAny considers all roads possible, whereas
    # MatchMostSignificantRoad matches to the most significant road.
    member strategy : (AWS::GeoRoutes::MatchingStrategy | ::String), "Strategy", converter: AWS::GeoRoutes::Converters::MatchingStrategy

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name_hint="
      io << "[REDACTED]"
      io << ", on_road_threshold="
      io << "[REDACTED]"
      io << ", radius="
      io << "[REDACTED]"
      io << ", strategy="
      @strategy.inspect(io)
      io << ">"
    end
  end

  # The start position for the route in World Geodetic System (WGS 84)
  # format: [longitude, latitude].
  class RouteMatrixOrigin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # Origin related options. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member options : AWS::GeoRoutes::RouteMatrixOriginOptions, "Options"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", options="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Origin related options.
  class RouteMatrixOriginOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Avoids actions for the provided distance. This is typically to
    # consider for users in moving vehicles who may not have sufficient time
    # to make an action at an origin or a destination.
    member avoid_actions_for_distance : ::Int64, "AvoidActionsForDistance", default: 0_i64

    # GPS Heading at the position.
    member heading : ::Float64, "Heading", default: 0.0, converter: AWS::JSON::Float64Converter

    # Options to configure matching the provided position to the road
    # network.
    member matching : AWS::GeoRoutes::RouteMatrixMatchingOptions, "Matching"

    # Options to configure matching the provided position to a side of the
    # street.
    member side_of_street : AWS::GeoRoutes::RouteMatrixSideOfStreetOptions, "SideOfStreet"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " avoid_actions_for_distance="
      io << "[REDACTED]"
      io << ", heading="
      io << "[REDACTED]"
      io << ", matching="
      io << "[REDACTED]"
      io << ", side_of_street="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Travel mode options when the provided travel mode is `Scooter`.
  class RouteMatrixScooterOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The vehicle License Plate.
    member license_plate : AWS::GeoRoutes::RouteMatrixVehicleLicensePlate, "LicensePlate"

    # Maximum speed.
    #
    # **Unit**: `kilometers per hour`
    member max_speed : ::Float64, "MaxSpeed", converter: AWS::JSON::Float64Converter

    # The number of occupants in the vehicle.
    #
    # Default value: `1`
    member occupancy : ::Int32, "Occupancy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " license_plate="
      io << "[REDACTED]"
      io << ", max_speed="
      io << "[REDACTED]"
      io << ", occupancy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Options to configure matching the provided position to a side of the
  # street.
  class RouteMatrixSideOfStreetOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # Strategy that defines when the side of street position should be used.
    # AnyStreet will always use the provided position.
    #
    # Default value: `DividedStreetOnly`
    member use_with : (AWS::GeoRoutes::SideOfStreetMatchingStrategy | ::String), "UseWith", converter: AWS::GeoRoutes::Converters::SideOfStreetMatchingStrategy

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", use_with="
      @use_with.inspect(io)
      io << ">"
    end
  end

  # Traffic related options.
  class RouteMatrixTrafficOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Duration for which flow traffic is considered valid. For this period,
    # the flow traffic is used over historical traffic data. Flow traffic
    # refers to congestion, which changes very quickly. Duration in seconds
    # for which flow traffic event would be considered valid. While flow
    # traffic event is valid it will be used over the historical traffic
    # data.
    member flow_event_threshold_override : ::Int64, "FlowEventThresholdOverride", default: 0_i64

    # Determines if traffic should be used or ignored while calculating the
    # route.
    #
    # Default value: `UseTrafficData`
    member usage : (AWS::GeoRoutes::TrafficUsage | ::String), "Usage", converter: AWS::GeoRoutes::Converters::TrafficUsage

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " flow_event_threshold_override="
      io << "[REDACTED]"
      io << ", usage="
      @usage.inspect(io)
      io << ">"
    end
  end

  # Trailer options corresponding to the vehicle.
  class RouteMatrixTrailerOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Number of trailers attached to the vehicle.
    #
    # Default value: `0`
    member trailer_count : ::Int32, "TrailerCount"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " trailer_count="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteMatrixTravelMode, RouteMatrixTravelMode,
    {Car, "Car", ""},
    {Pedestrian, "Pedestrian", ""},
    {Scooter, "Scooter", ""},
    {Truck, "Truck", ""},
  )

  # Travel mode related options for the provided travel mode.
  class RouteMatrixTravelModeOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Travel mode options when the provided travel mode is `Car`.
    member car : AWS::GeoRoutes::RouteMatrixCarOptions, "Car"

    # Travel mode options when the provided travel mode is `Scooter`.
    #
    # **Note:**
    #
    # When travel mode is set to `Scooter`, then the avoidance option
    # `ControlledAccessHighways` defaults to `true`.
    member scooter : AWS::GeoRoutes::RouteMatrixScooterOptions, "Scooter"

    # Travel mode options when the provided travel mode is `Truck`.
    member truck : AWS::GeoRoutes::RouteMatrixTruckOptions, "Truck"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " car="
      io << "[REDACTED]"
      io << ", scooter="
      io << "[REDACTED]"
      io << ", truck="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Travel mode options when the provided travel mode is `Truck`.
  class RouteMatrixTruckOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Total number of axles of the vehicle.
    member axle_count : ::Int32, "AxleCount"

    # Gross weight of the vehicle including trailers, and goods at capacity.
    #
    # **Unit**: `kilograms`
    member gross_weight : ::Int64, "GrossWeight", default: 0_i64

    # List of Hazardous cargo contained in the vehicle.
    member hazardous_cargos : ::Array((AWS::GeoRoutes::RouteMatrixHazardousCargoType | ::String)), "HazardousCargos", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteMatrixHazardousCargoType)

    # Height of the vehicle.
    #
    # **Unit**: `centimeters`
    member height : ::Int64, "Height", default: 0_i64

    # Kingpin to rear axle length of the vehicle
    #
    # **Unit**: `centimeters`
    member kpra_length : ::Int64, "KpraLength", default: 0_i64

    # Length of the vehicle.
    #
    # **Unit**: `centimeters`
    member length : ::Int64, "Length", default: 0_i64

    # The vehicle License Plate.
    member license_plate : AWS::GeoRoutes::RouteMatrixVehicleLicensePlate, "LicensePlate"

    # Maximum speed
    #
    # **Unit**: `kilometers per hour`
    member max_speed : ::Float64, "MaxSpeed", converter: AWS::JSON::Float64Converter

    # The number of occupants in the vehicle.
    #
    # Default value: `1`
    member occupancy : ::Int32, "Occupancy"

    # Payload capacity of the vehicle and trailers attached.
    #
    # **Unit**: `kilograms`
    member payload_capacity : ::Int64, "PayloadCapacity", default: 0_i64

    # Trailer options corresponding to the vehicle.
    member trailer : AWS::GeoRoutes::RouteMatrixTrailerOptions, "Trailer"

    # The type of truck: `LightTruck` for smaller delivery vehicles,
    # `StraightTruck` for rigid body trucks, or `Tractor` for
    # tractor-trailer combinations.
    member truck_type : (AWS::GeoRoutes::RouteMatrixTruckType | ::String), "TruckType", converter: AWS::GeoRoutes::Converters::RouteMatrixTruckType

    # The tunnel restriction code.
    #
    # Tunnel categories in this list indicate the restrictions which apply
    # to certain tunnels in Great Britain. They relate to the types of
    # dangerous goods that can be transported through them.
    #
    # - *Tunnel Category B* *Risk Level*: Limited risk
    # - *Restrictions*: Few restrictions
    #
    # *Tunnel Category C*
    #
    # - *Risk Level*: Medium risk
    # - *Restrictions*: Some restrictions
    #
    # *Tunnel Category D*
    #
    # - *Risk Level*: High risk
    # - *Restrictions*: Many restrictions occur
    #
    # *Tunnel Category E*
    #
    # - *Risk Level*: Very high risk
    # - *Restrictions*: Restricted tunnel
    member tunnel_restriction_code : ::String, "TunnelRestrictionCode"

    # Heaviest weight per axle irrespective of the axle type or the axle
    # group. Meant for usage in countries where the differences in axle
    # types or axle groups are not distinguished.
    #
    # **Unit**: `kilograms`
    member weight_per_axle : ::Int64, "WeightPerAxle", default: 0_i64

    # Specifies the total weight for the specified axle group. Meant for
    # usage in countries that have different regulations based on the axle
    # group type.
    member weight_per_axle_group : AWS::GeoRoutes::WeightPerAxleGroup, "WeightPerAxleGroup"

    # Width of the vehicle.
    #
    # **Unit**: `centimeters`
    member width : ::Int64, "Width", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " axle_count="
      io << "[REDACTED]"
      io << ", gross_weight="
      io << "[REDACTED]"
      io << ", hazardous_cargos="
      io << "[REDACTED]"
      io << ", height="
      io << "[REDACTED]"
      io << ", kpra_length="
      io << "[REDACTED]"
      io << ", length="
      io << "[REDACTED]"
      io << ", license_plate="
      io << "[REDACTED]"
      io << ", max_speed="
      io << "[REDACTED]"
      io << ", occupancy="
      io << "[REDACTED]"
      io << ", payload_capacity="
      io << "[REDACTED]"
      io << ", trailer="
      io << "[REDACTED]"
      io << ", truck_type="
      io << "[REDACTED]"
      io << ", tunnel_restriction_code="
      io << "[REDACTED]"
      io << ", weight_per_axle="
      io << "[REDACTED]"
      io << ", weight_per_axle_group="
      io << "[REDACTED]"
      io << ", width="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteMatrixTruckType, RouteMatrixTruckType,
    {LightTruck, "LightTruck", ""},
    {StraightTruck, "StraightTruck", ""},
    {Tractor, "Tractor", ""},
  )

  # The vehicle License Plate.
  class RouteMatrixVehicleLicensePlate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The last character of the License Plate.
    member last_character : ::String, "LastCharacter"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " last_character="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteMatrixZoneCategory, RouteMatrixZoneCategory,
    {CongestionPricing, "CongestionPricing", ""},
    {Environmental, "Environmental", ""},
    {Vignette, "Vignette", ""},
  )

  # Notice Detail that is a range.
  class RouteNoticeDetailRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Minimum value for the range.
    member min : ::Int32, "Min"

    # Maximum value for the range.
    member max : ::Int32, "Max"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteNoticeImpact, RouteNoticeImpact,
    {High, "High", ""},
    {Low, "Low", ""},
  )

  # The route number.
  class RouteNumber
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The route number.
    member value : ::String, "Value", required: true

    # Directional identifier of the route.
    member direction : (AWS::GeoRoutes::RouteDirection | ::String), "Direction", converter: AWS::GeoRoutes::Converters::RouteDirection

    # List of languages for instructions corresponding to the route number.
    member language : ::String, "Language"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      io << "[REDACTED]"
      io << ", direction="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ">"
    end
  end

  # Origin related options.
  class RouteOriginOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Avoids actions for the provided distance. This is typically to
    # consider for users in moving vehicles who may not have sufficient time
    # to make an action at an origin or a destination.
    member avoid_actions_for_distance : ::Int64, "AvoidActionsForDistance", default: 0_i64

    # Avoid U-turns for calculation on highways and motorways.
    member avoid_u_turns : ::Bool, "AvoidUTurns"

    # GPS Heading at the position.
    member heading : ::Float64, "Heading", default: 0.0, converter: AWS::JSON::Float64Converter

    # Options to configure matching the provided position to the road
    # network.
    member matching : AWS::GeoRoutes::RouteMatchingOptions, "Matching"

    # Options to configure matching the provided position to a side of the
    # street.
    member side_of_street : AWS::GeoRoutes::RouteSideOfStreetOptions, "SideOfStreet"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " avoid_actions_for_distance="
      io << "[REDACTED]"
      io << ", avoid_u_turns="
      io << "[REDACTED]"
      io << ", heading="
      io << "[REDACTED]"
      io << ", matching="
      io << "[REDACTED]"
      io << ", side_of_street="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The place where the waypoint is passed through and not treated as a
  # stop.
  class RoutePassThroughPlace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # Position provided in the request.
    member original_position : ::Array(::Float64), "OriginalPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Index of the waypoint in the request.
    member waypoint_index : ::Int32, "WaypointIndex"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", original_position="
      io << "[REDACTED]"
      io << ", waypoint_index="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # If the waypoint should be treated as a stop. If yes, the route is split
  # up into different legs around the stop.
  class RoutePassThroughWaypoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Place details corresponding to the pass-through waypoint.
    member place : AWS::GeoRoutes::RoutePassThroughPlace, "Place", required: true

    # Offset in the leg geometry corresponding to the start of this step.
    member geometry_offset : ::Int32, "GeometryOffset"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place="
      io << "[REDACTED]"
      io << ", geometry_offset="
      @geometry_offset.inspect(io)
      io << ">"
    end
  end

  # Steps of a leg that must be performed after the travel portion of the
  # leg.
  class RoutePedestrianAfterTravelStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the step.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", required: true

    # **Required.**
    # Type of the step.
    member type_ : (AWS::GeoRoutes::RoutePedestrianAfterTravelStepType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RoutePedestrianAfterTravelStepType, required: true

    # Brief description of the step in the requested language.
    #
    # **Note:**
    #
    # Only available when the TravelStepType is Default.
    member instruction : ::String, "Instruction"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", instruction="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RoutePedestrianAfterTravelStepType, RoutePedestrianAfterTravelStepType,
    {Wait, "Wait", ""},
  )

  # Details corresponding to the arrival for a leg.
  #
  # Time format:`YYYY-MM-DDThh:mm:ss.sssZ | YYYY-MM-DDThh:mm:ss.sss+hh:mm`
  #
  # Examples:
  #
  # `2020-04-22T17:57:24Z`
  #
  # `2020-04-22T17:57:24+02:00`
  class RoutePedestrianArrival
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Place details corresponding to the arrival.
    member place : AWS::GeoRoutes::RoutePedestrianPlace, "Place", required: true

    # The arrival time.
    member time : ::String, "Time"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place="
      io << "[REDACTED]"
      io << ", time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details corresponding to the departure for a leg.
  #
  # Time format:`YYYY-MM-DDThh:mm:ss.sssZ | YYYY-MM-DDThh:mm:ss.sss+hh:mm`
  #
  # Examples:
  #
  # `2020-04-22T17:57:24Z`
  #
  # `2020-04-22T17:57:24+02:00`
  class RoutePedestrianDeparture
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Place details corresponding to the departure.
    member place : AWS::GeoRoutes::RoutePedestrianPlace, "Place", required: true

    # The departure time.
    member time : ::String, "Time"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place="
      io << "[REDACTED]"
      io << ", time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details that are specific to a pedestrian leg.
  class RoutePedestrianLegDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Steps of a leg that must be performed after the travel portion of the
    # leg.
    member after_travel_steps : ::Array(AWS::GeoRoutes::RoutePedestrianAfterTravelStep), "AfterTravelSteps", default: ::Array(AWS::GeoRoutes::RoutePedestrianAfterTravelStep).new, required: true

    # **Required.**
    # Details corresponding to the arrival for the leg.
    member arrival : AWS::GeoRoutes::RoutePedestrianArrival, "Arrival", required: true

    # **Required.**
    # Details corresponding to the departure for the leg.
    member departure : AWS::GeoRoutes::RoutePedestrianDeparture, "Departure", required: true

    # **Required.**
    # Notices are additional information returned that indicate issues that
    # occurred during route calculation. Not supported in `ap-southeast-1`
    # and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member notices : ::Array(AWS::GeoRoutes::RoutePedestrianNotice), "Notices", required: true

    # **Required.**
    # Waypoints that were passed through during the leg. This includes the
    # waypoints that were configured with the PassThrough option.
    member pass_through_waypoints : ::Array(AWS::GeoRoutes::RoutePassThroughWaypoint), "PassThroughWaypoints", required: true

    # **Required.**
    # Spans that were computed for the requested SpanAdditionalFeatures. Not
    # supported in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member spans : ::Array(AWS::GeoRoutes::RoutePedestrianSpan), "Spans", required: true

    # **Required.**
    # Steps of a leg that must be performed before the travel portion of the
    # leg.
    member travel_steps : ::Array(AWS::GeoRoutes::RoutePedestrianTravelStep), "TravelSteps", required: true

    # Summarized details of the leg.
    member summary : AWS::GeoRoutes::RoutePedestrianSummary, "Summary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " after_travel_steps="
      io << "[REDACTED]"
      io << ", arrival="
      io << "[REDACTED]"
      io << ", departure="
      io << "[REDACTED]"
      io << ", notices="
      @notices.inspect(io)
      io << ", pass_through_waypoints="
      io << "[REDACTED]"
      io << ", spans="
      io << "[REDACTED]"
      io << ", travel_steps="
      io << "[REDACTED]"
      io << ", summary="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Notices are additional information returned that indicate issues that
  # occurred during route calculation.
  class RoutePedestrianNotice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Code corresponding to the issue.
    member code : (AWS::GeoRoutes::RoutePedestrianNoticeCode | ::String), "Code", converter: AWS::GeoRoutes::Converters::RoutePedestrianNoticeCode, required: true

    # Impact corresponding to the issue. While Low impact notices can be
    # safely ignored, High impact notices must be evaluated further to
    # determine the impact.
    member impact : (AWS::GeoRoutes::RouteNoticeImpact | ::String), "Impact", converter: AWS::GeoRoutes::Converters::RouteNoticeImpact

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RoutePedestrianNoticeCode, RoutePedestrianNoticeCode,
    {AccuratePolylineUnavailable, "AccuratePolylineUnavailable", ""},
    {Other, "Other", ""},
    {ViolatedAvoidDirtRoad, "ViolatedAvoidDirtRoad", ""},
    {ViolatedAvoidTunnel, "ViolatedAvoidTunnel", ""},
    {ViolatedPedestrianOption, "ViolatedPedestrianOption", ""},
    {ViolatedAvoidAreas, "ViolatedAvoidAreas", ""},
  )

  # Options related to the pedestrian. Not supported in `ap-southeast-1` and
  # `ap-southeast-5` regions for
  # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
  # customers.
  class RoutePedestrianOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Walking speed in Kilometers per hour.
    member speed : ::Float64, "Speed", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " speed="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summary including duration and distance for the entire leg.
  class RoutePedestrianOverviewSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Distance of the entire leg.
    #
    # **Unit**: `meters`
    member distance : ::Int64, "Distance", default: 0_i64, required: true

    # **Required.**
    # Duration of the entire leg.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", default: 0_i64, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " distance="
      io << "[REDACTED]"
      io << ", duration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Place details corresponding to the arrival or departure.
  class RoutePedestrianPlace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # Details of the access point.
    member access_point_details : AWS::GeoRoutes::RouteAccessPointDetails, "AccessPointDetails"

    # The name of the place.
    member name : ::String, "Name"

    # Position provided in the request.
    member original_position : ::Array(::Float64), "OriginalPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Options to configure matching the provided position to a side of the
    # street.
    member side_of_street : (AWS::GeoRoutes::RouteSideOfStreet | ::String), "SideOfStreet", converter: AWS::GeoRoutes::Converters::RouteSideOfStreet

    # Details about the station.
    member station_details : AWS::GeoRoutes::RouteStationDetails, "StationDetails"

    # The type of the place.
    member type_ : (AWS::GeoRoutes::RoutePedestrianPlaceType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RoutePedestrianPlaceType

    # Index of the waypoint in the request.
    member waypoint_index : ::Int32, "WaypointIndex"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", access_point_details="
      @access_point_details.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", original_position="
      io << "[REDACTED]"
      io << ", side_of_street="
      io << "[REDACTED]"
      io << ", station_details="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", waypoint_index="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RoutePedestrianPlaceType, RoutePedestrianPlaceType,
    {AccessPoint, "AccessPoint", ""},
    {DockingStation, "DockingStation", ""},
    {ParkingLot, "ParkingLot", ""},
    {Station, "Station", ""},
  )

  # Span computed for the requested SpanAdditionalFeatures.
  class RoutePedestrianSpan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Duration of the computed span without traffic congestion.
    #
    # **Unit**: `seconds`
    member best_case_duration : ::Int64, "BestCaseDuration", default: 0_i64

    # 3 letter Country code corresponding to the Span.
    member country : ::String, "Country"

    # Distance of the computed span. This feature doesn't split a span, but
    # is always computed on a span split by other properties.
    member distance : ::Int64, "Distance", default: 0_i64

    # Duration of the computed span. This feature doesn't split a span, but
    # is always computed on a span split by other properties.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", default: 0_i64

    # Dynamic speed details corresponding to the span.
    #
    # **Unit**: `kilometers per hour`
    member dynamic_speed : AWS::GeoRoutes::RouteSpanDynamicSpeedDetails, "DynamicSpeed"

    # A numerical value indicating the functional classification of the road
    # segment corresponding to the span.
    #
    # Classification values are part of the hierarchical network that helps
    # determine a logical and efficient route, and have the following
    # definitions:
    #
    # - Roads that allow for high volume, maximum speed traffic movement
    #   between and through major metropolitan areas.
    # - Roads that are used to channel traffic to functional class 1 roads
    #   for travel between and through cities in the shortest amount of
    #   time.
    # - Roads that intersect functional class 2 roads and provide a high
    #   volume of traffic movement at a lower level of mobility than
    #   functional class 2 roads.
    # - Roads that provide for a high volume of traffic movement at moderate
    #   speeds between neighborhoods.
    # - Roads with volume and traffic movement below the level of any other
    #   functional class.
    member functional_classification : ::Int32, "FunctionalClassification"

    # Offset in the leg geometry corresponding to the start of this span.
    member geometry_offset : ::Int32, "GeometryOffset"

    # Incidents corresponding to the span. These index into the Incidents in
    # the parent Leg.
    member incidents : ::Array(::Int32), "Incidents"

    # Provides an array of names of the pedestrian span in available
    # languages.
    member names : ::Array(AWS::GeoRoutes::LocalizedString), "Names"

    # Access attributes for a pedestrian corresponding to the span.
    member pedestrian_access : ::Array((AWS::GeoRoutes::RouteSpanPedestrianAccessAttribute | ::String)), "PedestrianAccess", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteSpanPedestrianAccessAttribute)

    # 2-3 letter Region code corresponding to the Span. This is either a
    # province or a state.
    member region : ::String, "Region"

    # Attributes for the road segment corresponding to the span.
    member road_attributes : ::Array((AWS::GeoRoutes::RouteSpanRoadAttribute | ::String)), "RoadAttributes", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteSpanRoadAttribute)

    # Designated route name or number corresponding to the span.
    member route_numbers : ::Array(AWS::GeoRoutes::RouteNumber), "RouteNumbers"

    # Speed limit details corresponding to the span.
    #
    # **Unit**: `kilometers per hour`
    member speed_limit : AWS::GeoRoutes::RouteSpanSpeedLimitDetails, "SpeedLimit"

    # Duration of the computed span under typical traffic congestion.
    #
    # **Unit**: `seconds`
    member typical_duration : ::Int64, "TypicalDuration", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " best_case_duration="
      io << "[REDACTED]"
      io << ", country="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", duration="
      io << "[REDACTED]"
      io << ", dynamic_speed="
      io << "[REDACTED]"
      io << ", functional_classification="
      io << "[REDACTED]"
      io << ", geometry_offset="
      @geometry_offset.inspect(io)
      io << ", incidents="
      @incidents.inspect(io)
      io << ", names="
      io << "[REDACTED]"
      io << ", pedestrian_access="
      io << "[REDACTED]"
      io << ", region="
      io << "[REDACTED]"
      io << ", road_attributes="
      io << "[REDACTED]"
      io << ", route_numbers="
      io << "[REDACTED]"
      io << ", speed_limit="
      io << "[REDACTED]"
      io << ", typical_duration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summarized details for the leg including before travel, travel and after
  # travel steps.
  class RoutePedestrianSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summarized details for the leg including before travel, travel and
    # after travel steps.
    member overview : AWS::GeoRoutes::RoutePedestrianOverviewSummary, "Overview"

    # Summarized details for the leg including travel steps only. The
    # Distance for the travel only portion of the journey is in meters
    member travel_only : AWS::GeoRoutes::RoutePedestrianTravelOnlySummary, "TravelOnly"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " overview="
      io << "[REDACTED]"
      io << ", travel_only="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summarized details for the leg including travel steps.
  class RoutePedestrianTravelOnlySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the step.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", default: 0_i64, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Steps of a leg that must be performed during the travel portion of the
  # leg.
  class RoutePedestrianTravelStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the step.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", default: 0_i64, required: true

    # **Required.**
    # Type of the step.
    member type_ : (AWS::GeoRoutes::RoutePedestrianTravelStepType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RoutePedestrianTravelStepType, required: true

    # Details related to the continue step.
    member continue_step_details : AWS::GeoRoutes::RouteContinueStepDetails, "ContinueStepDetails"

    # Details of the current road. See RouteRoad for details of
    # sub-attributes.
    member current_road : AWS::GeoRoutes::RouteRoad, "CurrentRoad"

    # Distance of the step.
    member distance : ::Int64, "Distance", default: 0_i64

    # Exit number of the road exit, if applicable.
    member exit_number : ::Array(AWS::GeoRoutes::LocalizedString), "ExitNumber"

    # Offset in the leg geometry corresponding to the start of this step.
    member geometry_offset : ::Int32, "GeometryOffset"

    # Brief description of the step in the requested language.
    #
    # **Note:**
    #
    # Only available when the TravelStepType is Default.
    member instruction : ::String, "Instruction"

    # Details that are specific to a Keep step.
    member keep_step_details : AWS::GeoRoutes::RouteKeepStepDetails, "KeepStepDetails"

    # Details of the next road. See RouteRoad for details of sub-attributes.
    member next_road : AWS::GeoRoutes::RouteRoad, "NextRoad"

    # Details that are specific to a Roundabout Enter step.
    member roundabout_enter_step_details : AWS::GeoRoutes::RouteRoundaboutEnterStepDetails, "RoundaboutEnterStepDetails"

    # Details that are specific to a Roundabout Exit step.
    member roundabout_exit_step_details : AWS::GeoRoutes::RouteRoundaboutExitStepDetails, "RoundaboutExitStepDetails"

    # Details that are specific to a Roundabout Pass step.
    member roundabout_pass_step_details : AWS::GeoRoutes::RouteRoundaboutPassStepDetails, "RoundaboutPassStepDetails"

    # Sign post information of the action, applicable only for TurnByTurn
    # steps. See RouteSignpost for details of sub-attributes.
    member signpost : AWS::GeoRoutes::RouteSignpost, "Signpost"

    # Details that are specific to a turn step.
    member turn_step_details : AWS::GeoRoutes::RouteTurnStepDetails, "TurnStepDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", continue_step_details="
      io << "[REDACTED]"
      io << ", current_road="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", exit_number="
      io << "[REDACTED]"
      io << ", geometry_offset="
      @geometry_offset.inspect(io)
      io << ", instruction="
      io << "[REDACTED]"
      io << ", keep_step_details="
      io << "[REDACTED]"
      io << ", next_road="
      io << "[REDACTED]"
      io << ", roundabout_enter_step_details="
      io << "[REDACTED]"
      io << ", roundabout_exit_step_details="
      io << "[REDACTED]"
      io << ", roundabout_pass_step_details="
      io << "[REDACTED]"
      io << ", signpost="
      io << "[REDACTED]"
      io << ", turn_step_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RoutePedestrianTravelStepType, RoutePedestrianTravelStepType,
    {Arrive, "Arrive", ""},
    {Continue, "Continue", ""},
    {Depart, "Depart", ""},
    {Keep, "Keep", ""},
    {RoundaboutEnter, "RoundaboutEnter", ""},
    {RoundaboutExit, "RoundaboutExit", ""},
    {RoundaboutPass, "RoundaboutPass", ""},
    {Turn, "Turn", ""},
  )

  # Details that are specific to a ramp step.
  class RouteRampStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the intersection, if applicable to the step.
    member intersection : ::Array(AWS::GeoRoutes::LocalizedString), "Intersection", required: true

    # Steering direction for the step.
    member steering_direction : (AWS::GeoRoutes::RouteSteeringDirection | ::String), "SteeringDirection", converter: AWS::GeoRoutes::Converters::RouteSteeringDirection

    # Angle of the turn.
    member turn_angle : ::Float64, "TurnAngle", default: 0.0, converter: AWS::JSON::Float64Converter

    # Intensity of the turn.
    member turn_intensity : (AWS::GeoRoutes::RouteTurnIntensity | ::String), "TurnIntensity", converter: AWS::GeoRoutes::Converters::RouteTurnIntensity

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intersection="
      io << "[REDACTED]"
      io << ", steering_direction="
      io << "[REDACTED]"
      io << ", turn_angle="
      @turn_angle.inspect(io)
      io << ", turn_intensity="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A step that must be performed after the travel portion of the leg.
  class RouteRentalAfterTravelStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the step.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", required: true

    # **Required.**
    # Type of the step.
    member type_ : (AWS::GeoRoutes::RouteRentalAfterTravelStepType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteRentalAfterTravelStepType, required: true

    # Brief description of the step in the requested language.
    member instruction : ::String, "Instruction"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", instruction="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteRentalAfterTravelStepType, RouteRentalAfterTravelStepType,
    {Park, "Park", ""},
  )

  # Details about the rental agency.
  class RouteRentalAgency
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the agency.
    member name : ::String, "Name", required: true

    # URL to the agency's website.
    member url : ::String, "Url"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details corresponding to the arrival for the leg.
  class RouteRentalArrival
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Place details corresponding to the arrival.
    member place : AWS::GeoRoutes::RouteRentalPlace, "Place", required: true

    # The arrival time.
    member time : ::String, "Time"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place="
      io << "[REDACTED]"
      io << ", time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A step that must be performed before the travel portion of the leg.
  class RouteRentalBeforeTravelStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the step.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", required: true

    # **Required.**
    # Type of the step.
    member type_ : (AWS::GeoRoutes::RouteRentalBeforeTravelStepType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteRentalBeforeTravelStepType, required: true

    # Brief description of the step in the requested language.
    member instruction : ::String, "Instruction"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", instruction="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteRentalBeforeTravelStepType, RouteRentalBeforeTravelStepType,
    {Setup, "Setup", ""},
  )

  # Details corresponding to the departure for the leg.
  class RouteRentalDeparture
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Place details corresponding to the departure.
    member place : AWS::GeoRoutes::RouteRentalPlace, "Place", required: true

    # The departure time.
    member time : ::String, "Time"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place="
      io << "[REDACTED]"
      io << ", time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Populated when the Leg type is Rental, and provides additional
  # information that is specific to rental vehicle travel.
  class RouteRentalLegDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Steps of a leg that must be performed after the travel portion of the
    # leg.
    member after_travel_steps : ::Array(AWS::GeoRoutes::RouteRentalAfterTravelStep), "AfterTravelSteps", required: true

    # **Required.**
    # Details about the rental agency.
    member agency : AWS::GeoRoutes::RouteRentalAgency, "Agency", required: true

    # **Required.**
    # Details corresponding to the arrival for the leg.
    member arrival : AWS::GeoRoutes::RouteRentalArrival, "Arrival", required: true

    # **Required.**
    # List of required attributions to display.
    member attributions : ::Array(AWS::GeoRoutes::RouteAttribution), "Attributions", required: true

    # **Required.**
    # Steps of a leg that must be performed before the travel portion of the
    # leg.
    member before_travel_steps : ::Array(AWS::GeoRoutes::RouteRentalBeforeTravelStep), "BeforeTravelSteps", required: true

    # **Required.**
    # Web links to external ticket booking services for the rental.
    member booking_web_links : ::Array(AWS::GeoRoutes::RouteWebLink), "BookingWebLinks", required: true

    # **Required.**
    # Details corresponding to the departure for the leg.
    member departure : AWS::GeoRoutes::RouteRentalDeparture, "Departure", required: true

    # **Required.**
    # Transport mode details for the rental leg.
    member transport : AWS::GeoRoutes::RouteRentalTransportModeDetails, "Transport", required: true

    # **Required.**
    # Steps of a leg that must be performed during the travel portion of the
    # leg.
    member travel_steps : ::Array(AWS::GeoRoutes::RouteRentalTravelStep), "TravelSteps", required: true

    # Summary of the rental leg.
    member summary : AWS::GeoRoutes::RouteRentalSummary, "Summary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " after_travel_steps="
      io << "[REDACTED]"
      io << ", agency="
      io << "[REDACTED]"
      io << ", arrival="
      io << "[REDACTED]"
      io << ", attributions="
      io << "[REDACTED]"
      io << ", before_travel_steps="
      io << "[REDACTED]"
      io << ", booking_web_links="
      io << "[REDACTED]"
      io << ", departure="
      io << "[REDACTED]"
      io << ", transport="
      io << "[REDACTED]"
      io << ", travel_steps="
      io << "[REDACTED]"
      io << ", summary="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteRentalMode, RouteRentalMode,
    {All, "All", ""},
    {Car, "Car", ""},
  )

  # Summary including duration and distance for the entire leg.
  class RouteRentalOverviewSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the entire leg.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", required: true

    # **Required.**
    # Distance of the entire leg.
    #
    # **Unit**: `meters`
    member distance : ::Int64, "Distance", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Place details corresponding to the arrival or departure.
  class RouteRentalPlace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # Details of the access point.
    member access_point_details : AWS::GeoRoutes::RouteAccessPointDetails, "AccessPointDetails"

    # The name of the place.
    member name : ::String, "Name"

    # Position provided in the request.
    member original_position : ::Array(::Float64), "OriginalPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Details about the station.
    member station_details : AWS::GeoRoutes::RouteStationDetails, "StationDetails"

    # The type of the place.
    member type_ : (AWS::GeoRoutes::RouteRentalPlaceType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteRentalPlaceType

    # Index of the waypoint in the request.
    member waypoint_index : ::Int32, "WaypointIndex"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", access_point_details="
      @access_point_details.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", original_position="
      io << "[REDACTED]"
      io << ", station_details="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", waypoint_index="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteRentalPlaceType, RouteRentalPlaceType,
    {AccessPoint, "AccessPoint", ""},
    {DockingStation, "DockingStation", ""},
    {ParkingLot, "ParkingLot", ""},
    {Station, "Station", ""},
  )

  # Summary of the rental leg.
  class RouteRentalSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary including duration and distance for the entire leg.
    member overview : AWS::GeoRoutes::RouteRentalOverviewSummary, "Overview"

    # Summary including duration and distance for the travel portion of the
    # leg only.
    member travel_only : AWS::GeoRoutes::RouteRentalTravelOnlySummary, "TravelOnly"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " overview="
      io << "[REDACTED]"
      io << ", travel_only="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Transport mode details for the rental leg.
  class RouteRentalTransportModeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Mode of the rental transport.
    member mode : (AWS::GeoRoutes::RouteRentalMode | ::String), "Mode", converter: AWS::GeoRoutes::Converters::RouteRentalMode, required: true

    # Number of available seats in the vehicle.
    member available_seats : ::Int32, "AvailableSeats"

    # Human readable transport category.
    member category : ::String, "Category"

    # Color of the transport polyline and background for the transport name.
    member color : ::String, "Color"

    # Vehicle engine type.
    member engine : (AWS::GeoRoutes::RouteEngineType | ::String), "Engine", converter: AWS::GeoRoutes::Converters::RouteEngineType

    # Vehicle license plate number.
    member license_plate : ::String, "LicensePlate"

    # Vehicle model.
    member model : ::String, "Model"

    # Vehicle name or mobility provider name.
    member name : ::String, "Name"

    # Color of the transport name text.
    member text_color : ::String, "TextColor"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " mode="
      io << "[REDACTED]"
      io << ", available_seats="
      io << "[REDACTED]"
      io << ", category="
      io << "[REDACTED]"
      io << ", color="
      io << "[REDACTED]"
      io << ", engine="
      io << "[REDACTED]"
      io << ", license_plate="
      io << "[REDACTED]"
      io << ", model="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", text_color="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summary including duration and distance for the travel portion of the
  # leg only.
  class RouteRentalTravelOnlySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the travel portion of the rental leg.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A step that must be performed during the travel portion of the leg.
  class RouteRentalTravelStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the step.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", required: true

    # **Required.**
    # Type of the step.
    member type_ : (AWS::GeoRoutes::RouteRentalTravelStepType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteRentalTravelStepType, required: true

    member continue_step_details : AWS::GeoRoutes::RouteContinueStepDetails, "ContinueStepDetails"

    # Distance of the step.
    #
    # **Unit**: `meters`
    member distance : ::Int64, "Distance"

    member exit_step_details : AWS::GeoRoutes::RouteExitStepDetails, "ExitStepDetails"

    # Offset in the leg geometry corresponding to the start of this step.
    member geometry_offset : ::Int32, "GeometryOffset"

    # Brief description of the step in the requested language.
    member instruction : ::String, "Instruction"

    member keep_step_details : AWS::GeoRoutes::RouteKeepStepDetails, "KeepStepDetails"

    member ramp_step_details : AWS::GeoRoutes::RouteRampStepDetails, "RampStepDetails"

    member roundabout_enter_step_details : AWS::GeoRoutes::RouteRoundaboutEnterStepDetails, "RoundaboutEnterStepDetails"

    member roundabout_exit_step_details : AWS::GeoRoutes::RouteRoundaboutExitStepDetails, "RoundaboutExitStepDetails"

    member roundabout_pass_step_details : AWS::GeoRoutes::RouteRoundaboutPassStepDetails, "RoundaboutPassStepDetails"

    member turn_step_details : AWS::GeoRoutes::RouteTurnStepDetails, "TurnStepDetails"

    member u_turn_step_details : AWS::GeoRoutes::RouteUTurnStepDetails, "UTurnStepDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", continue_step_details="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", exit_step_details="
      io << "[REDACTED]"
      io << ", geometry_offset="
      @geometry_offset.inspect(io)
      io << ", instruction="
      io << "[REDACTED]"
      io << ", keep_step_details="
      io << "[REDACTED]"
      io << ", ramp_step_details="
      io << "[REDACTED]"
      io << ", roundabout_enter_step_details="
      io << "[REDACTED]"
      io << ", roundabout_exit_step_details="
      io << "[REDACTED]"
      io << ", roundabout_pass_step_details="
      io << "[REDACTED]"
      io << ", turn_step_details="
      io << "[REDACTED]"
      io << ", u_turn_step_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteRentalTravelStepType, RouteRentalTravelStepType,
    {Arrive, "Arrive", ""},
    {Continue, "Continue", ""},
    {Depart, "Depart", ""},
    {Exit, "Exit", ""},
    {Keep, "Keep", ""},
    {Ramp, "Ramp", ""},
    {RoundaboutEnter, "RoundaboutEnter", ""},
    {RoundaboutExit, "RoundaboutExit", ""},
    {RoundaboutPass, "RoundaboutPass", ""},
    {Turn, "Turn", ""},
    {UTurn, "UTurn", ""},
  )

  # Notices are additional information returned that indicate issues that
  # occurred during route calculation.
  class RouteResponseNotice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Code corresponding to the issue.
    member code : (AWS::GeoRoutes::RouteResponseNoticeCode | ::String), "Code", converter: AWS::GeoRoutes::Converters::RouteResponseNoticeCode, required: true

    # Impact corresponding to the issue. While Low impact notices can be
    # safely ignored, High impact notices must be evaluated further to
    # determine the impact.
    member impact : (AWS::GeoRoutes::RouteNoticeImpact | ::String), "Impact", converter: AWS::GeoRoutes::Converters::RouteNoticeImpact

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteResponseNoticeCode, RouteResponseNoticeCode,
    {MainLanguageNotFound, "MainLanguageNotFound", ""},
    {Other, "Other", ""},
    {TravelTimeExceedsDriverWorkHours, "TravelTimeExceedsDriverWorkHours", ""},
    {TransitDataUnavailable, "TransitDataUnavailable", ""},
    {TransitRouteUnavailable, "TransitRouteUnavailable", ""},
    {NoTransitStationsFound, "NoTransitStationsFound", ""},
  )

  # The road on the route.
  class RouteRoad
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the road (localized).
    member road_name : ::Array(AWS::GeoRoutes::LocalizedString), "RoadName", required: true

    # **Required.**
    # Route number of the road.
    member route_number : ::Array(AWS::GeoRoutes::RouteNumber), "RouteNumber", required: true

    # **Required.**
    # Names of destinations that can be reached when traveling on the road.
    member towards : ::Array(AWS::GeoRoutes::LocalizedString), "Towards", required: true

    # The type of road.
    member type_ : (AWS::GeoRoutes::RouteRoadType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteRoadType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " road_name="
      io << "[REDACTED]"
      io << ", route_number="
      io << "[REDACTED]"
      io << ", towards="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteRoadType, RouteRoadType,
    {Highway, "Highway", ""},
    {Rural, "Rural", ""},
    {Urban, "Urban", ""},
  )

  # Details about the roundabout leg.
  class RouteRoundaboutEnterStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the intersection, if applicable to the step.
    member intersection : ::Array(AWS::GeoRoutes::LocalizedString), "Intersection", required: true

    # Steering direction for the step.
    member steering_direction : (AWS::GeoRoutes::RouteSteeringDirection | ::String), "SteeringDirection", converter: AWS::GeoRoutes::Converters::RouteSteeringDirection

    # Angle of the turn.
    member turn_angle : ::Float64, "TurnAngle", default: 0.0, converter: AWS::JSON::Float64Converter

    # Intensity of the turn.
    member turn_intensity : (AWS::GeoRoutes::RouteTurnIntensity | ::String), "TurnIntensity", converter: AWS::GeoRoutes::Converters::RouteTurnIntensity

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intersection="
      io << "[REDACTED]"
      io << ", steering_direction="
      io << "[REDACTED]"
      io << ", turn_angle="
      @turn_angle.inspect(io)
      io << ", turn_intensity="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about the roundabout step.
  class RouteRoundaboutExitStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the intersection, if applicable to the step.
    member intersection : ::Array(AWS::GeoRoutes::LocalizedString), "Intersection", required: true

    # Exit to be taken.
    member relative_exit : ::Int32, "RelativeExit"

    # Angle of the roundabout.
    member roundabout_angle : ::Float64, "RoundaboutAngle", default: 0.0, converter: AWS::JSON::Float64Converter

    # Steering direction for the step.
    member steering_direction : (AWS::GeoRoutes::RouteSteeringDirection | ::String), "SteeringDirection", converter: AWS::GeoRoutes::Converters::RouteSteeringDirection

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intersection="
      io << "[REDACTED]"
      io << ", relative_exit="
      io << "[REDACTED]"
      io << ", roundabout_angle="
      @roundabout_angle.inspect(io)
      io << ", steering_direction="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about the step.
  class RouteRoundaboutPassStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the intersection, if applicable to the step.
    member intersection : ::Array(AWS::GeoRoutes::LocalizedString), "Intersection", required: true

    # Steering direction for the step.
    member steering_direction : (AWS::GeoRoutes::RouteSteeringDirection | ::String), "SteeringDirection", converter: AWS::GeoRoutes::Converters::RouteSteeringDirection

    # Angle of the turn.
    member turn_angle : ::Float64, "TurnAngle", default: 0.0, converter: AWS::JSON::Float64Converter

    # Intensity of the turn.
    member turn_intensity : (AWS::GeoRoutes::RouteTurnIntensity | ::String), "TurnIntensity", converter: AWS::GeoRoutes::Converters::RouteTurnIntensity

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intersection="
      io << "[REDACTED]"
      io << ", steering_direction="
      io << "[REDACTED]"
      io << ", turn_angle="
      @turn_angle.inspect(io)
      io << ", turn_intensity="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Travel mode options when the provided travel mode is `Scooter`. For
  # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
  # customers, `ap-southeast-1` and `ap-southeast-5` regions support only
  # `LicensePlate` options.
  class RouteScooterOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Engine type of the vehicle. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member engine_type : (AWS::GeoRoutes::RouteEngineType | ::String), "EngineType", converter: AWS::GeoRoutes::Converters::RouteEngineType

    # The vehicle License Plate.
    member license_plate : AWS::GeoRoutes::RouteVehicleLicensePlate, "LicensePlate"

    # Maximum speed Not supported in `ap-southeast-1` and `ap-southeast-5`
    # regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # **Unit**: `kilometers per hour`
    member max_speed : ::Float64, "MaxSpeed", converter: AWS::JSON::Float64Converter

    # The number of occupants in the vehicle. Not supported in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # Default value: `1`
    member occupancy : ::Int32, "Occupancy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " engine_type="
      io << "[REDACTED]"
      io << ", license_plate="
      io << "[REDACTED]"
      io << ", max_speed="
      io << "[REDACTED]"
      io << ", occupancy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteSideOfStreet, RouteSideOfStreet,
    {Left, "Left", ""},
    {Right, "Right", ""},
  )

  # Options to configure matching the provided position to a side of the
  # street.
  class RouteSideOfStreetOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # Strategy that defines when the side of street position should be used.
    #
    # Default value: `DividedStreetOnly`
    member use_with : (AWS::GeoRoutes::SideOfStreetMatchingStrategy | ::String), "UseWith", converter: AWS::GeoRoutes::Converters::SideOfStreetMatchingStrategy

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", use_with="
      @use_with.inspect(io)
      io << ">"
    end
  end

  # Sign post information of the action, applicable only for TurnByTurn
  # steps. See RouteSignpost for details of sub-attributes.
  class RouteSignpost
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Labels present on the sign post.
    member labels : ::Array(AWS::GeoRoutes::RouteSignpostLabel), "Labels", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " labels="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Labels presented on the sign post.
  class RouteSignpostLabel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Route number of the road.
    member route_number : AWS::GeoRoutes::RouteNumber, "RouteNumber"

    # The Signpost text.
    member text : AWS::GeoRoutes::LocalizedString, "Text"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " route_number="
      io << "[REDACTED]"
      io << ", text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteSpanAdditionalFeature, RouteSpanAdditionalFeature,
    {BestCaseDuration, "BestCaseDuration", ""},
    {CarAccess, "CarAccess", ""},
    {Country, "Country", ""},
    {Distance, "Distance", ""},
    {Duration, "Duration", ""},
    {DynamicSpeed, "DynamicSpeed", ""},
    {FunctionalClassification, "FunctionalClassification", ""},
    {Gates, "Gates", ""},
    {Incidents, "Incidents", ""},
    {Names, "Names", ""},
    {Notices, "Notices", ""},
    {PedestrianAccess, "PedestrianAccess", ""},
    {RailwayCrossings, "RailwayCrossings", ""},
    {Region, "Region", ""},
    {RoadAttributes, "RoadAttributes", ""},
    {RouteNumbers, "RouteNumbers", ""},
    {ScooterAccess, "ScooterAccess", ""},
    {SpeedLimit, "SpeedLimit", ""},
    {TollSystems, "TollSystems", ""},
    {TruckAccess, "TruckAccess", ""},
    {TruckRoadTypes, "TruckRoadTypes", ""},
    {TypicalDuration, "TypicalDuration", ""},
    {Zones, "Zones", ""},
    {Consumption, "Consumption", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteSpanCarAccessAttribute, RouteSpanCarAccessAttribute,
    {Allowed, "Allowed", ""},
    {NoThroughTraffic, "NoThroughTraffic", ""},
    {TollRoad, "TollRoad", ""},
  )

  # Details about the dynamic speed.
  #
  # **Unit**: `kilometers per hour`
  class RouteSpanDynamicSpeedDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Estimated speed while traversing the span without traffic congestion.
    #
    # **Unit**: `kilometers per hour`
    member best_case_speed : ::Float64, "BestCaseSpeed", default: 0.0, converter: AWS::JSON::Float64Converter

    # Estimated time to turn from this span into the next.
    #
    # **Unit**: `seconds`
    member turn_duration : ::Int64, "TurnDuration", default: 0_i64

    # Estimated speed while traversing the span under typical traffic
    # congestion.
    #
    # **Unit**: `kilometers per hour`
    member typical_speed : ::Float64, "TypicalSpeed", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " best_case_speed="
      io << "[REDACTED]"
      io << ", turn_duration="
      io << "[REDACTED]"
      io << ", typical_speed="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteSpanGateAttribute, RouteSpanGateAttribute,
    {Emergency, "Emergency", ""},
    {KeyAccess, "KeyAccess", ""},
    {PermissionRequired, "PermissionRequired", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteSpanPedestrianAccessAttribute, RouteSpanPedestrianAccessAttribute,
    {Allowed, "Allowed", ""},
    {Indoors, "Indoors", ""},
    {NoThroughTraffic, "NoThroughTraffic", ""},
    {Park, "Park", ""},
    {Stairs, "Stairs", ""},
    {TollRoad, "TollRoad", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteSpanRailwayCrossingAttribute, RouteSpanRailwayCrossingAttribute,
    {Protected, "Protected", ""},
    {Unprotected, "Unprotected", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteSpanRoadAttribute, RouteSpanRoadAttribute,
    {Bridge, "Bridge", ""},
    {BuiltUpArea, "BuiltUpArea", ""},
    {ControlledAccessHighway, "ControlledAccessHighway", ""},
    {DirtRoad, "DirtRoad", ""},
    {DividedRoad, "DividedRoad", ""},
    {Motorway, "Motorway", ""},
    {PrivateRoad, "PrivateRoad", ""},
    {Ramp, "Ramp", ""},
    {RightHandTraffic, "RightHandTraffic", ""},
    {Roundabout, "Roundabout", ""},
    {Tunnel, "Tunnel", ""},
    {UnderConstruction, "UnderConstruction", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteSpanScooterAccessAttribute, RouteSpanScooterAccessAttribute,
    {Allowed, "Allowed", ""},
    {NoThroughTraffic, "NoThroughTraffic", ""},
    {TollRoad, "TollRoad", ""},
  )

  # Details about the speed limit corresponding to the span.
  #
  # **Unit**: `kilometers per hour`
  class RouteSpanSpeedLimitDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Maximum speed.
    #
    # **Unit**: `kilometers per hour`
    member max_speed : ::Float64, "MaxSpeed", default: 0.0, converter: AWS::JSON::Float64Converter

    # If the span doesn't have a speed limit like the Autobahn.
    member unlimited : ::Bool, "Unlimited"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " max_speed="
      io << "[REDACTED]"
      io << ", unlimited="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteSpanTruckAccessAttribute, RouteSpanTruckAccessAttribute,
    {Allowed, "Allowed", ""},
    {NoThroughTraffic, "NoThroughTraffic", ""},
    {TollRoad, "TollRoad", ""},
  )

  # Details about the station.
  class RouteStationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Wheelchair accessibility information for the station.
    member accessibility : AWS::GeoRoutes::RouteAccessibilityAvailabilityDetails, "Accessibility"

    # Platform name or number.
    member platform_name : ::String, "PlatformName"

    # Short text or a number that identifies the station.
    member short_name : ::String, "ShortName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " accessibility="
      @accessibility.inspect(io)
      io << ", platform_name="
      io << "[REDACTED]"
      io << ", short_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteSteeringDirection, RouteSteeringDirection,
    {Left, "Left", ""},
    {Right, "Right", ""},
    {Straight, "Straight", ""},
  )

  # Summarized details for the leg including travel steps only. The Distance
  # for the travel only portion of the journey is the same as the Distance
  # within the Overview summary.
  class RouteSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Distance of the route.
    member distance : ::Int64, "Distance", default: 0_i64

    # Duration of the route.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", default: 0_i64

    # Toll summary for the complete route.
    member tolls : AWS::GeoRoutes::RouteTollSummary, "Tolls"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " distance="
      io << "[REDACTED]"
      io << ", duration="
      io << "[REDACTED]"
      io << ", tolls="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A step that must be performed after the travel portion of the leg.
  class RouteTaxiAfterTravelStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the step.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", required: true

    # **Required.**
    # Type of the step.
    member type_ : (AWS::GeoRoutes::RouteTaxiAfterTravelStepType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteTaxiAfterTravelStepType, required: true

    # Brief description of the step in the requested language.
    member instruction : ::String, "Instruction"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", instruction="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTaxiAfterTravelStepType, RouteTaxiAfterTravelStepType,
    {Park, "Park", ""},
  )

  # Details about the taxi agency.
  class RouteTaxiAgency
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the agency.
    member name : ::String, "Name", required: true

    # URL to the agency's website.
    member url : ::String, "Url"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details corresponding to the arrival for the leg.
  class RouteTaxiArrival
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Place details corresponding to the arrival.
    member place : AWS::GeoRoutes::RouteTaxiPlace, "Place", required: true

    # The arrival time.
    member time : ::String, "Time"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place="
      io << "[REDACTED]"
      io << ", time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A step that must be performed before the travel portion of the leg.
  class RouteTaxiBeforeTravelStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the step.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", required: true

    # **Required.**
    # Type of the step.
    member type_ : (AWS::GeoRoutes::RouteTaxiBeforeTravelStepType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteTaxiBeforeTravelStepType, required: true

    # Brief description of the step in the requested language.
    member instruction : ::String, "Instruction"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", instruction="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTaxiBeforeTravelStepType, RouteTaxiBeforeTravelStepType,
    {Wait, "Wait", ""},
  )

  # Details corresponding to the departure for the leg.
  class RouteTaxiDeparture
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Place details corresponding to the departure.
    member place : AWS::GeoRoutes::RouteTaxiPlace, "Place", required: true

    # The departure time.
    member time : ::String, "Time"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place="
      io << "[REDACTED]"
      io << ", time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Populated when the Leg type is Taxi, and provides additional information
  # that is specific to taxi travel.
  class RouteTaxiLegDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Steps of a leg that must be performed after the travel portion of the
    # leg.
    member after_travel_steps : ::Array(AWS::GeoRoutes::RouteTaxiAfterTravelStep), "AfterTravelSteps", required: true

    # **Required.**
    # Details about the taxi agency.
    member agency : AWS::GeoRoutes::RouteTaxiAgency, "Agency", required: true

    # **Required.**
    # Details corresponding to the arrival for the leg.
    member arrival : AWS::GeoRoutes::RouteTaxiArrival, "Arrival", required: true

    # **Required.**
    # List of required attributions to display.
    member attributions : ::Array(AWS::GeoRoutes::RouteAttribution), "Attributions", required: true

    # **Required.**
    # Steps of a leg that must be performed before the travel portion of the
    # leg.
    member before_travel_steps : ::Array(AWS::GeoRoutes::RouteTaxiBeforeTravelStep), "BeforeTravelSteps", required: true

    # **Required.**
    # Web links to external ticket booking services for the taxi.
    member booking_web_links : ::Array(AWS::GeoRoutes::RouteWebLink), "BookingWebLinks", required: true

    # **Required.**
    # Details corresponding to the departure for the leg.
    member departure : AWS::GeoRoutes::RouteTaxiDeparture, "Departure", required: true

    # **Required.**
    # List of notices that indicate issues that occurred during route
    # calculation.
    member notices : ::Array(AWS::GeoRoutes::RouteTaxiNotice), "Notices", required: true

    # **Required.**
    # Transport mode details for the taxi leg.
    member transport : AWS::GeoRoutes::RouteTaxiTransportModeDetails, "Transport", required: true

    # **Required.**
    # Steps of a leg that must be performed during the travel portion of the
    # leg.
    member travel_steps : ::Array(AWS::GeoRoutes::RouteTaxiTravelStep), "TravelSteps", required: true

    # Summary of the taxi leg.
    member summary : AWS::GeoRoutes::RouteTaxiSummary, "Summary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " after_travel_steps="
      io << "[REDACTED]"
      io << ", agency="
      io << "[REDACTED]"
      io << ", arrival="
      io << "[REDACTED]"
      io << ", attributions="
      io << "[REDACTED]"
      io << ", before_travel_steps="
      io << "[REDACTED]"
      io << ", booking_web_links="
      io << "[REDACTED]"
      io << ", departure="
      io << "[REDACTED]"
      io << ", notices="
      @notices.inspect(io)
      io << ", transport="
      io << "[REDACTED]"
      io << ", travel_steps="
      io << "[REDACTED]"
      io << ", summary="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTaxiMode, RouteTaxiMode,
    {All, "All", ""},
    {Car, "Car", ""},
  )

  # A notice that indicates an issue that occurred during route calculation.
  class RouteTaxiNotice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Code corresponding to the issue.
    member code : (AWS::GeoRoutes::RouteTaxiNoticeCode | ::String), "Code", converter: AWS::GeoRoutes::Converters::RouteTaxiNoticeCode, required: true

    # Impact corresponding to the issue. While Low impact notices can be
    # safely ignored, High impact notices must be evaluated further to
    # determine the impact.
    member impact : (AWS::GeoRoutes::RouteNoticeImpact | ::String), "Impact", converter: AWS::GeoRoutes::Converters::RouteNoticeImpact

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTaxiNoticeCode, RouteTaxiNoticeCode,
    {AccuratePolylineUnavailable, "AccuratePolylineUnavailable", ""},
    {Other, "Other", ""},
  )

  # Summary including duration and distance for the entire leg.
  class RouteTaxiOverviewSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the entire leg.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", required: true

    # **Required.**
    # Distance of the entire leg.
    #
    # **Unit**: `meters`
    member distance : ::Int64, "Distance", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Place details corresponding to the arrival or departure.
  class RouteTaxiPlace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # Details of the access point.
    member access_point_details : AWS::GeoRoutes::RouteAccessPointDetails, "AccessPointDetails"

    # The name of the place.
    member name : ::String, "Name"

    # Position provided in the request.
    member original_position : ::Array(::Float64), "OriginalPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Details about the station.
    member station_details : AWS::GeoRoutes::RouteStationDetails, "StationDetails"

    # The type of the place.
    member type_ : (AWS::GeoRoutes::RouteTaxiPlaceType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteTaxiPlaceType

    # Index of the waypoint in the request.
    member waypoint_index : ::Int32, "WaypointIndex"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", access_point_details="
      @access_point_details.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", original_position="
      io << "[REDACTED]"
      io << ", station_details="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", waypoint_index="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTaxiPlaceType, RouteTaxiPlaceType,
    {AccessPoint, "AccessPoint", ""},
    {Station, "Station", ""},
  )

  # Summary of the taxi leg.
  class RouteTaxiSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary including duration and distance for the entire leg.
    member overview : AWS::GeoRoutes::RouteTaxiOverviewSummary, "Overview"

    # Summary including duration and distance for the travel portion of the
    # leg only.
    member travel_only : AWS::GeoRoutes::RouteTaxiTravelOnlySummary, "TravelOnly"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " overview="
      io << "[REDACTED]"
      io << ", travel_only="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Transport mode details for the taxi leg.
  class RouteTaxiTransportModeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Mode of the taxi transport.
    member mode : (AWS::GeoRoutes::RouteTaxiMode | ::String), "Mode", converter: AWS::GeoRoutes::Converters::RouteTaxiMode, required: true

    # Number of available seats in the vehicle.
    member available_seats : ::Int32, "AvailableSeats"

    # Human readable transport category.
    member category : ::String, "Category"

    # Color of the transport polyline and background for the transport name.
    member color : ::String, "Color"

    # Vehicle engine type.
    member engine : (AWS::GeoRoutes::RouteEngineType | ::String), "Engine", converter: AWS::GeoRoutes::Converters::RouteEngineType

    # Vehicle license plate number.
    member license_plate : ::String, "LicensePlate"

    # Vehicle model.
    member model : ::String, "Model"

    # Vehicle name or mobility provider name.
    member name : ::String, "Name"

    # Color of the transport name text.
    member text_color : ::String, "TextColor"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " mode="
      io << "[REDACTED]"
      io << ", available_seats="
      io << "[REDACTED]"
      io << ", category="
      io << "[REDACTED]"
      io << ", color="
      io << "[REDACTED]"
      io << ", engine="
      io << "[REDACTED]"
      io << ", license_plate="
      io << "[REDACTED]"
      io << ", model="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", text_color="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summary including duration and distance for the travel portion of the
  # leg only.
  class RouteTaxiTravelOnlySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the travel portion of the taxi leg.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A step that must be performed during the travel portion of the leg.
  class RouteTaxiTravelStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the step.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", required: true

    # **Required.**
    # Type of the step.
    member type_ : (AWS::GeoRoutes::RouteTaxiTravelStepType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteTaxiTravelStepType, required: true

    member continue_step_details : AWS::GeoRoutes::RouteContinueStepDetails, "ContinueStepDetails"

    # Distance of the step.
    #
    # **Unit**: `meters`
    member distance : ::Int64, "Distance"

    member exit_step_details : AWS::GeoRoutes::RouteExitStepDetails, "ExitStepDetails"

    # Offset in the leg geometry corresponding to the start of this step.
    member geometry_offset : ::Int32, "GeometryOffset"

    # Brief description of the step in the requested language.
    member instruction : ::String, "Instruction"

    member keep_step_details : AWS::GeoRoutes::RouteKeepStepDetails, "KeepStepDetails"

    member ramp_step_details : AWS::GeoRoutes::RouteRampStepDetails, "RampStepDetails"

    member roundabout_enter_step_details : AWS::GeoRoutes::RouteRoundaboutEnterStepDetails, "RoundaboutEnterStepDetails"

    member roundabout_exit_step_details : AWS::GeoRoutes::RouteRoundaboutExitStepDetails, "RoundaboutExitStepDetails"

    member roundabout_pass_step_details : AWS::GeoRoutes::RouteRoundaboutPassStepDetails, "RoundaboutPassStepDetails"

    member turn_step_details : AWS::GeoRoutes::RouteTurnStepDetails, "TurnStepDetails"

    member u_turn_step_details : AWS::GeoRoutes::RouteUTurnStepDetails, "UTurnStepDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", continue_step_details="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", exit_step_details="
      io << "[REDACTED]"
      io << ", geometry_offset="
      @geometry_offset.inspect(io)
      io << ", instruction="
      io << "[REDACTED]"
      io << ", keep_step_details="
      io << "[REDACTED]"
      io << ", ramp_step_details="
      io << "[REDACTED]"
      io << ", roundabout_enter_step_details="
      io << "[REDACTED]"
      io << ", roundabout_exit_step_details="
      io << "[REDACTED]"
      io << ", roundabout_pass_step_details="
      io << "[REDACTED]"
      io << ", turn_step_details="
      io << "[REDACTED]"
      io << ", u_turn_step_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTaxiTravelStepType, RouteTaxiTravelStepType,
    {Arrive, "Arrive", ""},
    {Continue, "Continue", ""},
    {Depart, "Depart", ""},
    {Exit, "Exit", ""},
    {Keep, "Keep", ""},
    {Ramp, "Ramp", ""},
    {RoundaboutEnter, "RoundaboutEnter", ""},
    {RoundaboutExit, "RoundaboutExit", ""},
    {RoundaboutPass, "RoundaboutPass", ""},
    {Turn, "Turn", ""},
    {UTurn, "UTurn", ""},
  )

  # Provides details about toll information along a route, including the
  # payment sites, applicable toll rates, toll systems, and the country
  # associated with the toll collection.
  class RouteToll
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Locations or sites where the toll fare is collected.
    member payment_sites : ::Array(AWS::GeoRoutes::RouteTollPaymentSite), "PaymentSites", required: true

    # **Required.**
    # Toll rates that need to be paid to travel this leg of the route.
    member rates : ::Array(AWS::GeoRoutes::RouteTollRate), "Rates", required: true

    # **Required.**
    # Toll systems are authorities that collect payments for the toll.
    member systems : ::Array(::Int32), "Systems", required: true

    # The alpha-2 or alpha-3 character code for the country.
    member country : ::String, "Country"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payment_sites="
      io << "[REDACTED]"
      io << ", rates="
      io << "[REDACTED]"
      io << ", systems="
      @systems.inspect(io)
      io << ", country="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Options related to Tolls on a route.
  class RouteTollOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies if the user has valid transponder with access to all toll
    # systems. This impacts toll calculation, and if true the price with
    # transponders is used.
    member all_transponders : ::Bool, "AllTransponders"

    # Specifies if the user has valid vignettes with access for all toll
    # roads. If a user has a vignette for a toll road, then toll cost for
    # that road is omitted since no further payment is necessary.
    member all_vignettes : ::Bool, "AllVignettes"

    # Currency code corresponding to the price. This is the same as Currency
    # specified in the request.
    member currency : ::String, "Currency"

    # Emission type of the vehicle for toll cost calculation.
    #
    # **Valid values**: `Euro1, Euro2, Euro3, Euro4, Euro5, Euro6, EuroEev`
    member emission_type : AWS::GeoRoutes::RouteEmissionType, "EmissionType"

    # Vehicle category for toll cost calculation.
    member vehicle_category : (AWS::GeoRoutes::RouteTollVehicleCategory | ::String), "VehicleCategory", converter: AWS::GeoRoutes::Converters::RouteTollVehicleCategory

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " all_transponders="
      io << "[REDACTED]"
      io << ", all_vignettes="
      io << "[REDACTED]"
      io << ", currency="
      @currency.inspect(io)
      io << ", emission_type="
      io << "[REDACTED]"
      io << ", vehicle_category="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details if the toll rate can be a pass that supports multiple trips.
  class RouteTollPass
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the pass includes the rate for the return leg of the trip.
    member includes_return_trip : ::Bool, "IncludesReturnTrip"

    # If the pass is only valid for senior persons.
    member senior_pass : ::Bool, "SeniorPass"

    # If the toll pass can be transferred, and how many times.
    member transfer_count : ::Int32, "TransferCount"

    # Number of trips the pass is valid for.
    member trip_count : ::Int32, "TripCount"

    # Period for which the pass is valid.
    member validity_period : AWS::GeoRoutes::RouteTollPassValidityPeriod, "ValidityPeriod"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " includes_return_trip="
      io << "[REDACTED]"
      io << ", senior_pass="
      io << "[REDACTED]"
      io << ", transfer_count="
      io << "[REDACTED]"
      io << ", trip_count="
      io << "[REDACTED]"
      io << ", validity_period="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Period for which the pass is valid.
  class RouteTollPassValidityPeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Validity period.
    member period : (AWS::GeoRoutes::RouteTollPassValidityPeriodType | ::String), "Period", converter: AWS::GeoRoutes::Converters::RouteTollPassValidityPeriodType, required: true

    # Counts for the validity period.
    member period_count : ::Int32, "PeriodCount"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " period="
      io << "[REDACTED]"
      io << ", period_count="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTollPassValidityPeriodType, RouteTollPassValidityPeriodType,
    {Annual, "Annual", ""},
    {Days, "Days", ""},
    {ExtendedAnnual, "ExtendedAnnual", ""},
    {Minutes, "Minutes", ""},
    {Months, "Months", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTollPaymentMethod, RouteTollPaymentMethod,
    {BankCard, "BankCard", ""},
    {Cash, "Cash", ""},
    {CashExact, "CashExact", ""},
    {CreditCard, "CreditCard", ""},
    {PassSubscription, "PassSubscription", ""},
    {TravelCard, "TravelCard", ""},
    {Transponder, "Transponder", ""},
    {VideoToll, "VideoToll", ""},
  )

  # Locations or sites where the toll fare is collected.
  class RouteTollPaymentSite
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # Name of the payment site.
    member name : ::String, "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  # The toll price.
  class RouteTollPrice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Currency code corresponding to the price. This is the same as Currency
    # specified in the request.
    member currency : ::String, "Currency", required: true

    # **Required.**
    # If the price is an estimate or an exact value.
    member estimate : ::Bool, "Estimate", required: true

    # **Required.**
    # If the price is a range or an exact value. If any of the toll fares
    # making up the route is a range, the overall price is also a range.
    member range : ::Bool, "Range", required: true

    # **Required.**
    # Exact price, if not a range.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter, required: true

    # Duration for which the price corresponds to.
    #
    # **Unit**: `seconds`
    member per_duration : ::Int64, "PerDuration", default: 0_i64

    # Price range with a minimum and maximum value, if a range.
    member range_value : AWS::GeoRoutes::RouteTollPriceValueRange, "RangeValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " currency="
      @currency.inspect(io)
      io << ", estimate="
      io << "[REDACTED]"
      io << ", range="
      io << "[REDACTED]"
      io << ", value="
      io << "[REDACTED]"
      io << ", per_duration="
      io << "[REDACTED]"
      io << ", range_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summary of the route and toll price.
  class RouteTollPriceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Currency code corresponding to the price. This is the same as Currency
    # specified in the request.
    member currency : ::String, "Currency", required: true

    # **Required.**
    # If the price is an estimate or an exact value.
    member estimate : ::Bool, "Estimate", required: true

    # **Required.**
    # If the price is a range or an exact value. If any of the toll fares
    # making up the route is a range, the overall price is also a range.
    member range : ::Bool, "Range", required: true

    # **Required.**
    # Exact price, if not a range.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter, required: true

    # Price range with a minimum and maximum value, if a range.
    member range_value : AWS::GeoRoutes::RouteTollPriceValueRange, "RangeValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " currency="
      @currency.inspect(io)
      io << ", estimate="
      io << "[REDACTED]"
      io << ", range="
      io << "[REDACTED]"
      io << ", value="
      io << "[REDACTED]"
      io << ", range_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Price range with a minimum and maximum value, if a range.
  class RouteTollPriceValueRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Minimum price.
    member min : ::Float64, "Min", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Maximum price.
    member max : ::Float64, "Max", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " min="
      io << "[REDACTED]"
      io << ", max="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The toll rate.
  class RouteTollRate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Toll rate Id.
    member id : ::String, "Id", required: true

    # **Required.**
    # Price in the local regional currency.
    member local_price : AWS::GeoRoutes::RouteTollPrice, "LocalPrice", required: true

    # **Required.**
    # The name of the toll.
    member name : ::String, "Name", required: true

    # **Required.**
    # Accepted payment methods at the toll.
    member payment_methods : ::Array((AWS::GeoRoutes::RouteTollPaymentMethod | ::String)), "PaymentMethods", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteTollPaymentMethod), required: true

    # **Required.**
    # Transponders for which this toll can be applied.
    member transponders : ::Array(AWS::GeoRoutes::RouteTransponder), "Transponders", required: true

    # Time when the rate is valid.
    member applicable_times : ::String, "ApplicableTimes"

    # Price in the converted currency as specified in the request.
    member converted_price : AWS::GeoRoutes::RouteTollPrice, "ConvertedPrice"

    # Details if the toll rate can be a pass that supports multiple trips.
    member pass : AWS::GeoRoutes::RouteTollPass, "Pass"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      io << "[REDACTED]"
      io << ", local_price="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", payment_methods="
      io << "[REDACTED]"
      io << ", transponders="
      io << "[REDACTED]"
      io << ", applicable_times="
      io << "[REDACTED]"
      io << ", converted_price="
      io << "[REDACTED]"
      io << ", pass="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The toll summary for the complete route.
  class RouteTollSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Total toll summary for the complete route. Total is the only summary
    # available today.
    member total : AWS::GeoRoutes::RouteTollPriceSummary, "Total"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " total="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Toll systems are authorities that collect payments for the toll.
  class RouteTollSystem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The toll system name.
    member name : ::String, "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTollVehicleCategory, RouteTollVehicleCategory,
    {Minibus, "Minibus", ""},
  )

  # Traffic options for the route.
  class RouteTrafficOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Duration for which flow traffic is considered valid. For this period,
    # the flow traffic is used over historical traffic data. Flow traffic
    # refers to congestion, which changes very quickly. Duration in seconds
    # for which flow traffic event would be considered valid. While flow
    # traffic event is valid it will be used over the historical traffic
    # data.
    member flow_event_threshold_override : ::Int64, "FlowEventThresholdOverride", default: 0_i64

    # Specifies how traffic data should be used when calculating routes.
    #
    # Default Value: `UseTrafficData`
    #
    # **Note:**
    #
    # Traffic data usage depends on the time parameters in your route
    # request:
    #
    # - When `Usage` is set to `UseTrafficData`: If `DepartNow` is set to
    #   `true`, or if you specify `DepartureTime` or `ArrivalTime`, then all
    #   traffic data is considered (including live traffic and closures).
    # - If `DepartNow`, `DepartureTime`, and `ArrivalTime` are all
    #   unspecified, then only long-term closures are considered, regardless
    #   of this setting.
    #
    # When `Usage` is set to `IgnoreTrafficData`, then all traffic data is
    # ignored regardless of the time parameters in your route request.
    member usage : (AWS::GeoRoutes::TrafficUsage | ::String), "Usage", converter: AWS::GeoRoutes::Converters::TrafficUsage

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " flow_event_threshold_override="
      io << "[REDACTED]"
      io << ", usage="
      @usage.inspect(io)
      io << ">"
    end
  end

  # Trailer options corresponding to the vehicle.
  class RouteTrailerOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Total number of axles of the vehicle.
    member axle_count : ::Int32, "AxleCount"

    # Number of trailers attached to the vehicle.
    #
    # Default value: `0`
    member trailer_count : ::Int32, "TrailerCount"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " axle_count="
      io << "[REDACTED]"
      io << ", trailer_count="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A step that must be performed after the travel portion of the leg.
  class RouteTransitAfterTravelStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the step.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", required: true

    # **Required.**
    # Type of the step.
    member type_ : (AWS::GeoRoutes::RouteTransitAfterTravelStepType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteTransitAfterTravelStepType, required: true

    # Brief description of the step in the requested language.
    member instruction : ::String, "Instruction"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", instruction="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTransitAfterTravelStepType, RouteTransitAfterTravelStepType,
    {Deboard, "Deboard", ""},
  )

  # Details about the transit agency.
  class RouteTransitAgency
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the agency.
    member name : ::String, "Name", required: true

    # URL to the agency's website.
    member url : ::String, "Url"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details corresponding to the arrival for the leg.
  class RouteTransitArrival
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Place details corresponding to the arrival.
    member place : AWS::GeoRoutes::RouteTransitPlace, "Place", required: true

    # The delay from the scheduled arrival time.
    #
    # **Unit**: `seconds`
    member delay : ::Int64, "Delay"

    # The status of the arrival.
    member status : (AWS::GeoRoutes::RouteTransitTripStatus | ::String), "Status", converter: AWS::GeoRoutes::Converters::RouteTransitTripStatus

    # The arrival time.
    member time : ::String, "Time"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place="
      io << "[REDACTED]"
      io << ", delay="
      io << "[REDACTED]"
      io << ", status="
      io << "[REDACTED]"
      io << ", time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A step that must be performed before the travel portion of the leg.
  class RouteTransitBeforeTravelStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the step.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", required: true

    # **Required.**
    # Type of the step.
    member type_ : (AWS::GeoRoutes::RouteTransitBeforeTravelStepType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteTransitBeforeTravelStepType, required: true

    # Brief description of the step in the requested language.
    member instruction : ::String, "Instruction"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", instruction="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTransitBeforeTravelStepType, RouteTransitBeforeTravelStepType,
    {Board, "Board", ""},
  )

  # Details corresponding to the departure for the leg.
  class RouteTransitDeparture
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Place details corresponding to the departure.
    member place : AWS::GeoRoutes::RouteTransitPlace, "Place", required: true

    # The delay from the scheduled departure time.
    #
    # **Unit**: `seconds`
    member delay : ::Int64, "Delay"

    # The status of the departure.
    member status : (AWS::GeoRoutes::RouteTransitTripStatus | ::String), "Status", converter: AWS::GeoRoutes::Converters::RouteTransitTripStatus

    # The departure time.
    member time : ::String, "Time"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place="
      io << "[REDACTED]"
      io << ", delay="
      io << "[REDACTED]"
      io << ", status="
      io << "[REDACTED]"
      io << ", time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An incident describes disruptions on the transit route.
  class RouteTransitIncident
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The effect of the incident on the transit service.
    member effect : (AWS::GeoRoutes::RouteTransitIncidentEffect | ::String), "Effect", converter: AWS::GeoRoutes::Converters::RouteTransitIncidentEffect, required: true

    # **Required.**
    # Type of the incident.
    member type_ : (AWS::GeoRoutes::RouteTransitIncidentType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteTransitIncidentType, required: true

    # A human readable description of the incident.
    member description : ::String, "Description"

    # The end time of the incident.
    member end_time : ::String, "EndTime"

    # The start time of the incident.
    member start_time : ::String, "StartTime"

    # URL to the original incident published at the agency website.
    member url : ::String, "Url"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " effect="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", end_time="
      io << "[REDACTED]"
      io << ", start_time="
      io << "[REDACTED]"
      io << ", url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTransitIncidentEffect, RouteTransitIncidentEffect,
    {Delayed, "Delayed", ""},
    {Detoured, "Detoured", ""},
    {Other, "Other", ""},
    {ServiceAdded, "ServiceAdded", ""},
    {ServiceCancelled, "ServiceCancelled", ""},
    {ServiceModified, "ServiceModified", ""},
    {ServiceReduced, "ServiceReduced", ""},
    {StopMoved, "StopMoved", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTransitIncidentType, RouteTransitIncidentType,
    {Accident, "Accident", ""},
    {Construction, "Construction", ""},
    {Demonstration, "Demonstration", ""},
    {Holiday, "Holiday", ""},
    {Maintenance, "Maintenance", ""},
    {MedicalEmergency, "MedicalEmergency", ""},
    {Other, "Other", ""},
    {PoliceActivity, "PoliceActivity", ""},
    {Strike, "Strike", ""},
    {TechnicalProblem, "TechnicalProblem", ""},
    {Weather, "Weather", ""},
  )

  # An intermediate stop between departure and destination of the transit
  # route.
  class RouteTransitIntermediateStop
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Departure details for the intermediate stop.
    member departure : AWS::GeoRoutes::RouteTransitDeparture, "Departure", required: true

    # **Required.**
    # Duration of the stop.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", required: true

    # Attributes of the intermediate stop.
    member attributes : ::Array((AWS::GeoRoutes::RouteTransitIntermediateStopAttribute | ::String)), "Attributes", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteTransitIntermediateStopAttribute)

    # Offset in the leg geometry corresponding to the start of this stop.
    member geometry_offset : ::Int32, "GeometryOffset"

    # Transport mode details at the intermediate stop.
    member transport : AWS::GeoRoutes::RouteTransitTransportModeDetails, "Transport"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " departure="
      io << "[REDACTED]"
      io << ", duration="
      io << "[REDACTED]"
      io << ", attributes="
      io << "[REDACTED]"
      io << ", geometry_offset="
      @geometry_offset.inspect(io)
      io << ", transport="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTransitIntermediateStopAttribute, RouteTransitIntermediateStopAttribute,
    {NoEntry, "NoEntry", ""},
    {NoExit, "NoExit", ""},
  )

  # Populated when the Leg type is Transit, and provides additional
  # information that is specific to public transit travel.
  class RouteTransitLegDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Steps of a leg that must be performed after the travel portion of the
    # leg.
    member after_travel_steps : ::Array(AWS::GeoRoutes::RouteTransitAfterTravelStep), "AfterTravelSteps", required: true

    # **Required.**
    # Details corresponding to the arrival for the leg.
    member arrival : AWS::GeoRoutes::RouteTransitArrival, "Arrival", required: true

    # **Required.**
    # List of required attributions to display.
    member attributions : ::Array(AWS::GeoRoutes::RouteAttribution), "Attributions", required: true

    # **Required.**
    # Steps of a leg that must be performed before the travel portion of the
    # leg.
    member before_travel_steps : ::Array(AWS::GeoRoutes::RouteTransitBeforeTravelStep), "BeforeTravelSteps", required: true

    # **Required.**
    # Web links to external ticket booking services for the transit.
    member booking_web_links : ::Array(AWS::GeoRoutes::RouteWebLink), "BookingWebLinks", required: true

    # **Required.**
    # Details corresponding to the departure for the leg.
    member departure : AWS::GeoRoutes::RouteTransitDeparture, "Departure", required: true

    # **Required.**
    # Incidents affecting this leg of the transit route.
    member incidents : ::Array(AWS::GeoRoutes::RouteTransitIncident), "Incidents", required: true

    # **Required.**
    # Intermediate stops between departure and destination of the transit
    # route.
    member intermediate_stops : ::Array(AWS::GeoRoutes::RouteTransitIntermediateStop), "IntermediateStops", required: true

    # **Required.**
    # List of next departures that cover the same section of the route.
    member next_departures : ::Array(AWS::GeoRoutes::RouteTransitNextDeparture), "NextDepartures", required: true

    # **Required.**
    # List of notices that indicate issues that occurred during route
    # calculation.
    member notices : ::Array(AWS::GeoRoutes::RouteTransitNotice), "Notices", required: true

    # **Required.**
    # Waypoints that were passed through during the leg. This includes the
    # waypoints that were configured with the PassThrough option. Not
    # populated when the TravelMode is `Transit` or `Intermodal`.
    member pass_through_waypoints : ::Array(AWS::GeoRoutes::RoutePassThroughWaypoint), "PassThroughWaypoints", required: true

    # **Required.**
    # Spans that were computed for the requested SpanAdditionalFeatures. Not
    # populated when the TravelMode is `Transit` or `Intermodal`.
    member spans : ::Array(AWS::GeoRoutes::RouteTransitSpan), "Spans", required: true

    # **Required.**
    # Transport mode details for the transit leg.
    member transport : AWS::GeoRoutes::RouteTransitTransportModeDetails, "Transport", required: true

    # **Required.**
    # Steps of a leg that must be performed during the travel portion of the
    # leg.
    member travel_steps : ::Array(AWS::GeoRoutes::RouteTransitTravelStep), "TravelSteps", required: true

    # Details about the transit agency.
    member agency : AWS::GeoRoutes::RouteTransitAgency, "Agency"

    # Summary of the transit leg.
    member summary : AWS::GeoRoutes::RouteTransitSummary, "Summary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " after_travel_steps="
      io << "[REDACTED]"
      io << ", arrival="
      io << "[REDACTED]"
      io << ", attributions="
      io << "[REDACTED]"
      io << ", before_travel_steps="
      io << "[REDACTED]"
      io << ", booking_web_links="
      io << "[REDACTED]"
      io << ", departure="
      io << "[REDACTED]"
      io << ", incidents="
      io << "[REDACTED]"
      io << ", intermediate_stops="
      io << "[REDACTED]"
      io << ", next_departures="
      io << "[REDACTED]"
      io << ", notices="
      @notices.inspect(io)
      io << ", pass_through_waypoints="
      io << "[REDACTED]"
      io << ", spans="
      io << "[REDACTED]"
      io << ", transport="
      io << "[REDACTED]"
      io << ", travel_steps="
      io << "[REDACTED]"
      io << ", agency="
      io << "[REDACTED]"
      io << ", summary="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTransitMode, RouteTransitMode,
    {AerialTramway, "AerialTramway", ""},
    {Airplane, "Airplane", ""},
    {All, "All", ""},
    {Bus, "Bus", ""},
    {BusRapidTransit, "BusRapidTransit", ""},
    {CityTrain, "CityTrain", ""},
    {Ferry, "Ferry", ""},
    {FunicularRailway, "FunicularRailway", ""},
    {HighSpeedTrain, "HighSpeedTrain", ""},
    {IntercityTrain, "IntercityTrain", ""},
    {InterregionalTrain, "InterregionalTrain", ""},
    {LightRail, "LightRail", ""},
    {Monorail, "Monorail", ""},
    {PrivateBus, "PrivateBus", ""},
    {RegionalTrain, "RegionalTrain", ""},
    {Subway, "Subway", ""},
  )

  # Details about the next available departure for the transit service.
  class RouteTransitNextDeparture
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The departure time.
    member time : ::String, "Time", required: true

    # The delay from the scheduled departure time.
    #
    # **Unit**: `seconds`
    member delay : ::Int64, "Delay"

    # Platform name or number for the departure.
    member platform_name : ::String, "PlatformName"

    # The status of the departure.
    member status : (AWS::GeoRoutes::RouteTransitTripStatus | ::String), "Status", converter: AWS::GeoRoutes::Converters::RouteTransitTripStatus

    # Transport mode details for this departure.
    member transport : AWS::GeoRoutes::RouteTransitTransportModeDetails, "Transport"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " time="
      io << "[REDACTED]"
      io << ", delay="
      io << "[REDACTED]"
      io << ", platform_name="
      io << "[REDACTED]"
      io << ", status="
      io << "[REDACTED]"
      io << ", transport="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A notice that indicates an issue that occurred during route calculation.
  class RouteTransitNotice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Code corresponding to the issue.
    member code : (AWS::GeoRoutes::RouteTransitNoticeCode | ::String), "Code", converter: AWS::GeoRoutes::Converters::RouteTransitNoticeCode, required: true

    # Impact corresponding to the issue. While Low impact notices can be
    # safely ignored, High impact notices must be evaluated further to
    # determine the impact.
    member impact : (AWS::GeoRoutes::RouteNoticeImpact | ::String), "Impact", converter: AWS::GeoRoutes::Converters::RouteNoticeImpact

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTransitNoticeCode, RouteTransitNoticeCode,
    {AccuratePolylineUnavailable, "AccuratePolylineUnavailable", ""},
    {IntermediateStopsUnavailable, "IntermediateStopsUnavailable", ""},
    {NoSchedule, "NoSchedule", ""},
    {Other, "Other", ""},
    {PotentialViolatedVehicleRestrictionUsage, "PotentialViolatedVehicleRestrictionUsage", ""},
    {ScheduledTimes, "ScheduledTimes", ""},
    {SeasonalClosure, "SeasonalClosure", ""},
    {ViolatedAvoidFerry, "ViolatedAvoidFerry", ""},
    {ViolatedAvoidRailFerry, "ViolatedAvoidRailFerry", ""},
    {ViolatedExcludedTransitMode, "ViolatedExcludedTransitMode", ""},
    {ViolatedVehicleRestriction, "ViolatedVehicleRestriction", ""},
    {ViolatedAvoidAreas, "ViolatedAvoidAreas", ""},
  )

  # Options related to transit routing.
  #
  # **Note:**
  #
  # Not supported in `ap-southeast-1` and `ap-southeast-5` regions for
  # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
  # customers.
  class RouteTransitOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Accessibility attributes to consider when calculating the route.
    member accessibility_attributes : ::Array((AWS::GeoRoutes::RouteAccessibilityAttribute | ::String)), "AccessibilityAttributes", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteAccessibilityAttribute)

    # Allowed transit transport modes when calculating the route. By
    # default, all transport modes are allowed. Cannot be used together with
    # `ExcludedModes`.
    member allowed_modes : ::Array((AWS::GeoRoutes::RouteTransitMode | ::String)), "AllowedModes", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteTransitMode)

    # Excluded transit transport modes when calculating the route. By
    # default, all transport modes are allowed. Cannot be used together with
    # `AllowedModes`.
    member excluded_modes : ::Array((AWS::GeoRoutes::RouteTransitMode | ::String)), "ExcludedModes", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteTransitMode)

    # Maximum number of transfers allowed when calculating the route.
    member max_transfers : ::Int32, "MaxTransfers"

    # Options for the pedestrian leg of the transit route.
    member pedestrian : AWS::GeoRoutes::RouteTransitPedestrianOptions, "Pedestrian"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " accessibility_attributes="
      io << "[REDACTED]"
      io << ", allowed_modes="
      io << "[REDACTED]"
      io << ", excluded_modes="
      io << "[REDACTED]"
      io << ", max_transfers="
      @max_transfers.inspect(io)
      io << ", pedestrian="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summary including duration and distance for the entire leg.
  class RouteTransitOverviewSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Distance of the entire leg.
    #
    # **Unit**: `meters`
    member distance : ::Int64, "Distance", required: true

    # **Required.**
    # Duration of the entire leg.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " distance="
      io << "[REDACTED]"
      io << ", duration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Options for the pedestrian leg of the transit route.
  class RouteTransitPedestrianOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum walking distance allowed.
    #
    # **Unit**: `meters`
    member max_distance : ::Int64, "MaxDistance"

    # Walking speed.
    #
    # **Unit**: `kilometers per hour`
    member speed : ::Float64, "Speed", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " max_distance="
      io << "[REDACTED]"
      io << ", speed="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Place details corresponding to the arrival or departure.
  class RouteTransitPlace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # The name of the place.
    member name : ::String, "Name"

    # Position provided in the request.
    member original_position : ::Array(::Float64), "OriginalPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Details about the station.
    member station_details : AWS::GeoRoutes::RouteStationDetails, "StationDetails"

    # The type of the place.
    member type_ : (AWS::GeoRoutes::RouteTransitPlaceType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteTransitPlaceType

    # Index of the waypoint in the request.
    member waypoint_index : ::Int32, "WaypointIndex"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", original_position="
      io << "[REDACTED]"
      io << ", station_details="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", waypoint_index="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTransitPlaceType, RouteTransitPlaceType,
    {Station, "Station", ""},
  )

  # Span computed for the requested SpanAdditionalFeatures.
  class RouteTransitSpan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # 3 letter Country code corresponding to the Span.
    member country : ::String, "Country"

    # Distance of the computed span. This feature doesn't split a span, but
    # is always computed on a span split by other properties.
    #
    # **Unit**: `meters`
    member distance : ::Int64, "Distance"

    # Duration of the computed span. This feature doesn't split a span, but
    # is always computed on a span split by other properties.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration"

    # Offset in the leg geometry corresponding to the start of this span.
    member geometry_offset : ::Int32, "GeometryOffset"

    # Names of the transit span in available languages.
    member names : ::Array(AWS::GeoRoutes::LocalizedString), "Names"

    # 2-3 letter Region code corresponding to the Span. This is either a
    # province or a state.
    member region : ::String, "Region"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " country="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", duration="
      io << "[REDACTED]"
      io << ", geometry_offset="
      @geometry_offset.inspect(io)
      io << ", names="
      io << "[REDACTED]"
      io << ", region="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summary of the transit leg.
  class RouteTransitSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary including duration and distance for the entire leg.
    member overview : AWS::GeoRoutes::RouteTransitOverviewSummary, "Overview"

    # Summary including duration and distance for the travel portion of the
    # leg only.
    member travel_only : AWS::GeoRoutes::RouteTransitTravelOnlySummary, "TravelOnly"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " overview="
      io << "[REDACTED]"
      io << ", travel_only="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Transport mode details for the transit leg.
  class RouteTransitTransportModeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Mode of the transit transport.
    member mode : (AWS::GeoRoutes::RouteTransitMode | ::String), "Mode", converter: AWS::GeoRoutes::Converters::RouteTransitMode, required: true

    # Wheelchair accessibility information for the transit vehicle.
    member accessibility : AWS::GeoRoutes::RouteAccessibilityAvailabilityDetails, "Accessibility"

    # Color of the transport polyline and background for the transport name.
    member color : ::String, "Color"

    # Transit route headsign.
    member headsign : ::String, "Headsign"

    # Long name of the transit route.
    member long_route_name : ::String, "LongRouteName"

    # Transit route name.
    member route_name : ::String, "RouteName"

    # Short name of the transit route.
    member short_route_name : ::String, "ShortRouteName"

    # Color of the transport name text.
    member text_color : ::String, "TextColor"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " mode="
      io << "[REDACTED]"
      io << ", accessibility="
      @accessibility.inspect(io)
      io << ", color="
      io << "[REDACTED]"
      io << ", headsign="
      io << "[REDACTED]"
      io << ", long_route_name="
      io << "[REDACTED]"
      io << ", route_name="
      io << "[REDACTED]"
      io << ", short_route_name="
      io << "[REDACTED]"
      io << ", text_color="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summary including duration and distance for the travel portion of the
  # leg only.
  class RouteTransitTravelOnlySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the travel portion of the transit leg.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A step that must be performed during the travel portion of the leg.
  class RouteTransitTravelStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the step.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", required: true

    # **Required.**
    # Type of the step.
    member type_ : (AWS::GeoRoutes::RouteTransitTravelStepType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteTransitTravelStepType, required: true

    # Distance of the step.
    #
    # **Unit**: `meters`
    member distance : ::Int64, "Distance"

    # Offset in the leg geometry corresponding to the start of this step.
    member geometry_offset : ::Int32, "GeometryOffset"

    # Brief description of the step in the requested language.
    member instruction : ::String, "Instruction"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", geometry_offset="
      @geometry_offset.inspect(io)
      io << ", instruction="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTransitTravelStepType, RouteTransitTravelStepType,
    {Depart, "Depart", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTransitTripStatus, RouteTransitTripStatus,
    {Added, "Added", ""},
    {Cancelled, "Cancelled", ""},
    {Replaced, "Replaced", ""},
    {Scheduled, "Scheduled", ""},
  )

  # Transponders for which this toll can be applied.
  class RouteTransponder
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Names of the toll system collecting the toll.
    member system_name : ::String, "SystemName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " system_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTravelMode, RouteTravelMode,
    {Car, "Car", ""},
    {Pedestrian, "Pedestrian", ""},
    {Scooter, "Scooter", ""},
    {Truck, "Truck", ""},
    {Intermodal, "Intermodal", ""},
    {Transit, "Transit", ""},
  )

  # Travel mode related options for the provided travel mode.
  class RouteTravelModeOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Travel mode options when the provided travel mode is `Car`.
    member car : AWS::GeoRoutes::RouteCarOptions, "Car"

    # Travel mode options when the provided travel mode is `Pedestrian`.
    member pedestrian : AWS::GeoRoutes::RoutePedestrianOptions, "Pedestrian"

    # Travel mode options when the provided travel mode is `Scooter`.
    #
    # **Note:**
    #
    # When travel mode is set to `Scooter`, then the avoidance option
    # `ControlledAccessHighways` defaults to `true`.
    member scooter : AWS::GeoRoutes::RouteScooterOptions, "Scooter"

    # Travel mode options when the provided travel mode is `Truck`.
    member truck : AWS::GeoRoutes::RouteTruckOptions, "Truck"

    # Travel mode options when the provided travel mode is `Intermodal`.
    #
    # **Note:**
    #
    # Not supported in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member intermodal : AWS::GeoRoutes::RouteIntermodalOptions, "Intermodal"

    # Travel mode options when the provided travel mode is `Transit`.
    #
    # **Note:**
    #
    # Not supported in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member transit : AWS::GeoRoutes::RouteTransitOptions, "Transit"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " car="
      io << "[REDACTED]"
      io << ", pedestrian="
      io << "[REDACTED]"
      io << ", scooter="
      io << "[REDACTED]"
      io << ", truck="
      io << "[REDACTED]"
      io << ", intermodal="
      io << "[REDACTED]"
      io << ", transit="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTravelStepType, RouteTravelStepType,
    {Default, "Default", ""},
    {TurnByTurn, "TurnByTurn", ""},
  )

  # Travel mode options when the provided travel mode is `Truck`. Not
  # supported in `ap-southeast-1` and `ap-southeast-5` regions for
  # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
  # customers.
  class RouteTruckOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Total number of axles of the vehicle.
    member axle_count : ::Int32, "AxleCount"

    # Engine type of the vehicle.
    member engine_type : (AWS::GeoRoutes::RouteEngineType | ::String), "EngineType", converter: AWS::GeoRoutes::Converters::RouteEngineType

    # Gross weight of the vehicle including trailers, and goods at capacity.
    #
    # **Unit**: `kilograms`
    member gross_weight : ::Int64, "GrossWeight", default: 0_i64

    # List of Hazardous cargo contained in the vehicle.
    member hazardous_cargos : ::Array((AWS::GeoRoutes::RouteHazardousCargoType | ::String)), "HazardousCargos", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteHazardousCargoType)

    # Height of the vehicle.
    #
    # **Unit**: `centimeters`
    member height : ::Int64, "Height", default: 0_i64

    # Height of the vehicle above its first axle.
    #
    # **Unit**: `centimeters`
    member height_above_first_axle : ::Int64, "HeightAboveFirstAxle", default: 0_i64

    # Kingpin to rear axle length of the vehicle.
    #
    # **Unit**: `centimeters`
    member kpra_length : ::Int64, "KpraLength", default: 0_i64

    # Length of the vehicle.
    #
    # **Unit**: `c`
    member length : ::Int64, "Length", default: 0_i64

    # The vehicle License Plate.
    member license_plate : AWS::GeoRoutes::RouteVehicleLicensePlate, "LicensePlate"

    # Maximum speed
    #
    # **Unit**: `kilometers per hour`
    member max_speed : ::Float64, "MaxSpeed", converter: AWS::JSON::Float64Converter

    # The number of occupants in the vehicle.
    #
    # Default value: `1`
    member occupancy : ::Int32, "Occupancy"

    # Payload capacity of the vehicle and trailers attached.
    #
    # **Unit**: `kilograms`
    member payload_capacity : ::Int64, "PayloadCapacity", default: 0_i64

    # Number of tires on the vehicle.
    member tire_count : ::Int32, "TireCount"

    # Trailer options corresponding to the vehicle.
    member trailer : AWS::GeoRoutes::RouteTrailerOptions, "Trailer"

    # The type of truck: `LightTruck` for smaller delivery vehicles,
    # `StraightTruck` for rigid body trucks, or `Tractor` for
    # tractor-trailer combinations.
    member truck_type : (AWS::GeoRoutes::RouteTruckType | ::String), "TruckType", converter: AWS::GeoRoutes::Converters::RouteTruckType

    # The tunnel restriction code.
    #
    # Tunnel categories in this list indicate the restrictions which apply
    # to certain tunnels in Great Britain. They relate to the types of
    # dangerous goods that can be transported through them.
    #
    # - *Tunnel Category B* *Risk Level*: Limited risk
    # - *Restrictions*: Few restrictions
    #
    # *Tunnel Category C*
    #
    # - *Risk Level*: Medium risk
    # - *Restrictions*: Some restrictions
    #
    # *Tunnel Category D*
    #
    # - *Risk Level*: High risk
    # - *Restrictions*: Many restrictions occur
    #
    # *Tunnel Category E*
    #
    # - *Risk Level*: Very high risk
    # - *Restrictions*: Restricted tunnel
    member tunnel_restriction_code : ::String, "TunnelRestrictionCode"

    # Heaviest weight per axle irrespective of the axle type or the axle
    # group. Meant for usage in countries where the differences in axle
    # types or axle groups are not distinguished.
    #
    # **Unit**: `kilograms`
    member weight_per_axle : ::Int64, "WeightPerAxle", default: 0_i64

    # Specifies the total weight for the specified axle group. Meant for
    # usage in countries that have different regulations based on the axle
    # group type.
    #
    # **Unit**: `kilograms`
    member weight_per_axle_group : AWS::GeoRoutes::WeightPerAxleGroup, "WeightPerAxleGroup"

    # Width of the vehicle.
    #
    # **Unit**: `centimeters`
    member width : ::Int64, "Width", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " axle_count="
      io << "[REDACTED]"
      io << ", engine_type="
      io << "[REDACTED]"
      io << ", gross_weight="
      io << "[REDACTED]"
      io << ", hazardous_cargos="
      io << "[REDACTED]"
      io << ", height="
      io << "[REDACTED]"
      io << ", height_above_first_axle="
      io << "[REDACTED]"
      io << ", kpra_length="
      io << "[REDACTED]"
      io << ", length="
      io << "[REDACTED]"
      io << ", license_plate="
      io << "[REDACTED]"
      io << ", max_speed="
      io << "[REDACTED]"
      io << ", occupancy="
      io << "[REDACTED]"
      io << ", payload_capacity="
      io << "[REDACTED]"
      io << ", tire_count="
      io << "[REDACTED]"
      io << ", trailer="
      io << "[REDACTED]"
      io << ", truck_type="
      io << "[REDACTED]"
      io << ", tunnel_restriction_code="
      io << "[REDACTED]"
      io << ", weight_per_axle="
      io << "[REDACTED]"
      io << ", weight_per_axle_group="
      io << "[REDACTED]"
      io << ", width="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTruckType, RouteTruckType,
    {LightTruck, "LightTruck", ""},
    {StraightTruck, "StraightTruck", ""},
    {Tractor, "Tractor", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteTurnIntensity, RouteTurnIntensity,
    {Sharp, "Sharp", ""},
    {Slight, "Slight", ""},
    {Typical, "Typical", ""},
  )

  # Details related to the turn step.
  class RouteTurnStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the intersection, if applicable to the step.
    member intersection : ::Array(AWS::GeoRoutes::LocalizedString), "Intersection", required: true

    # Steering direction for the step.
    member steering_direction : (AWS::GeoRoutes::RouteSteeringDirection | ::String), "SteeringDirection", converter: AWS::GeoRoutes::Converters::RouteSteeringDirection

    # Angle of the turn.
    member turn_angle : ::Float64, "TurnAngle", default: 0.0, converter: AWS::JSON::Float64Converter

    # Intensity of the turn.
    member turn_intensity : (AWS::GeoRoutes::RouteTurnIntensity | ::String), "TurnIntensity", converter: AWS::GeoRoutes::Converters::RouteTurnIntensity

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intersection="
      io << "[REDACTED]"
      io << ", steering_direction="
      io << "[REDACTED]"
      io << ", turn_angle="
      @turn_angle.inspect(io)
      io << ", turn_intensity="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details related to the U-turn step.
  class RouteUTurnStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the intersection, if applicable to the step.
    member intersection : ::Array(AWS::GeoRoutes::LocalizedString), "Intersection", required: true

    # Steering direction for the step.
    member steering_direction : (AWS::GeoRoutes::RouteSteeringDirection | ::String), "SteeringDirection", converter: AWS::GeoRoutes::Converters::RouteSteeringDirection

    # Angle of the turn.
    member turn_angle : ::Float64, "TurnAngle", default: 0.0, converter: AWS::JSON::Float64Converter

    # Intensity of the turn.
    member turn_intensity : (AWS::GeoRoutes::RouteTurnIntensity | ::String), "TurnIntensity", converter: AWS::GeoRoutes::Converters::RouteTurnIntensity

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intersection="
      io << "[REDACTED]"
      io << ", steering_direction="
      io << "[REDACTED]"
      io << ", turn_angle="
      @turn_angle.inspect(io)
      io << ", turn_intensity="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Steps of a leg that must be performed after the travel portion of the
  # leg.
  class RouteVehicleAfterTravelStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the step.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", required: true

    # **Required.**
    # Type of the step.
    member type_ : (AWS::GeoRoutes::RouteVehicleAfterTravelStepType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteVehicleAfterTravelStepType, required: true

    # Details that are specific to a Charge step.
    #
    # **Unit**: `KwH`
    member charge_step_details : AWS::GeoRoutes::RouteChargeStepDetails, "ChargeStepDetails"

    # Brief description of the step in the requested language.
    #
    # **Note:**
    #
    # Only available when the TravelStepType is Default.
    member instruction : ::String, "Instruction"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", charge_step_details="
      io << "[REDACTED]"
      io << ", instruction="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteVehicleAfterTravelStepType, RouteVehicleAfterTravelStepType,
    {Park, "Park", ""},
  )

  # Details corresponding to the arrival for a leg.
  class RouteVehicleArrival
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Place details corresponding to the arrival.
    member place : AWS::GeoRoutes::RouteVehiclePlace, "Place", required: true

    # The arrival time.
    member time : ::String, "Time"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place="
      io << "[REDACTED]"
      io << ", time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details corresponding to the departure for the leg.
  class RouteVehicleDeparture
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Place details corresponding to the departure.
    member place : AWS::GeoRoutes::RouteVehiclePlace, "Place", required: true

    # The departure time.
    member time : ::String, "Time"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place="
      io << "[REDACTED]"
      io << ", time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Incidents corresponding to this leg of the route.
  class RouteVehicleIncident
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief readable description of the incident.
    member description : ::String, "Description"

    # End timestamp of the incident.
    member end_time : ::String, "EndTime"

    # Severity of the incident Critical - The part of the route the incident
    # affects is unusable. Major- Major impact on the leg duration, for
    # example stop and go Minor- Minor impact on the leg duration, for
    # example traffic jam Low - Low on duration, for example slightly
    # increased traffic
    member severity : (AWS::GeoRoutes::RouteVehicleIncidentSeverity | ::String), "Severity", converter: AWS::GeoRoutes::Converters::RouteVehicleIncidentSeverity

    # Start time of the incident.
    member start_time : ::String, "StartTime"

    # Type of the incident.
    member type_ : (AWS::GeoRoutes::RouteVehicleIncidentType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteVehicleIncidentType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " description="
      io << "[REDACTED]"
      io << ", end_time="
      io << "[REDACTED]"
      io << ", severity="
      io << "[REDACTED]"
      io << ", start_time="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteVehicleIncidentSeverity, RouteVehicleIncidentSeverity,
    {Critical, "Critical", ""},
    {High, "High", ""},
    {Medium, "Medium", ""},
    {Low, "Low", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteVehicleIncidentType, RouteVehicleIncidentType,
    {Accident, "Accident", ""},
    {Congestion, "Congestion", ""},
    {Construction, "Construction", ""},
    {DisabledVehicle, "DisabledVehicle", ""},
    {LaneRestriction, "LaneRestriction", ""},
    {MassTransit, "MassTransit", ""},
    {Other, "Other", ""},
    {PlannedEvent, "PlannedEvent", ""},
    {RoadClosure, "RoadClosure", ""},
    {RoadHazard, "RoadHazard", ""},
    {Weather, "Weather", ""},
  )

  # Steps of a leg that correspond to the travel portion of the leg.
  class RouteVehicleLegDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Steps of a leg that must be performed after the travel portion of the
    # leg.
    member after_travel_steps : ::Array(AWS::GeoRoutes::RouteVehicleAfterTravelStep), "AfterTravelSteps", default: ::Array(AWS::GeoRoutes::RouteVehicleAfterTravelStep).new, required: true

    # **Required.**
    # Details corresponding to the arrival for the leg.
    member arrival : AWS::GeoRoutes::RouteVehicleArrival, "Arrival", required: true

    # **Required.**
    # Details corresponding to the departure for the leg.
    member departure : AWS::GeoRoutes::RouteVehicleDeparture, "Departure", required: true

    # **Required.**
    # Incidents corresponding to this leg of the route. Not supported in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member incidents : ::Array(AWS::GeoRoutes::RouteVehicleIncident), "Incidents", required: true

    # **Required.**
    # Notices are additional information returned that indicate issues that
    # occurred during route calculation. Not supported in `ap-southeast-1`
    # and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member notices : ::Array(AWS::GeoRoutes::RouteVehicleNotice), "Notices", required: true

    # **Required.**
    # Waypoints that were passed through during the leg. This includes the
    # waypoints that were configured with the PassThrough option.
    member pass_through_waypoints : ::Array(AWS::GeoRoutes::RoutePassThroughWaypoint), "PassThroughWaypoints", required: true

    # **Required.**
    # Spans that were computed for the requested SpanAdditionalFeatures. Not
    # supported in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member spans : ::Array(AWS::GeoRoutes::RouteVehicleSpan), "Spans", required: true

    # **Required.**
    # Toll related options. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member tolls : ::Array(AWS::GeoRoutes::RouteToll), "Tolls", required: true

    # **Required.**
    # Toll systems are authorities that collect payments for the toll. Not
    # supported in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member toll_systems : ::Array(AWS::GeoRoutes::RouteTollSystem), "TollSystems", required: true

    # **Required.**
    # Steps of a leg that must be performed before the travel portion of the
    # leg.
    member travel_steps : ::Array(AWS::GeoRoutes::RouteVehicleTravelStep), "TravelSteps", required: true

    # **Required.**
    # Truck road type identifiers. `BK1` through `BK4` apply only to Sweden.
    # `A2,A4,B2,B4,C,D,ET2,ET4` apply only to Mexico. Not supported in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # **Note:**
    #
    # There are currently no other supported values as of 26th April 2024.
    member truck_road_types : ::Array(::String), "TruckRoadTypes", required: true

    # **Required.**
    # Zones corresponding to this leg of the route. Not supported in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member zones : ::Array(AWS::GeoRoutes::RouteZone), "Zones", required: true

    # Summarized details of the leg.
    member summary : AWS::GeoRoutes::RouteVehicleSummary, "Summary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " after_travel_steps="
      io << "[REDACTED]"
      io << ", arrival="
      io << "[REDACTED]"
      io << ", departure="
      io << "[REDACTED]"
      io << ", incidents="
      io << "[REDACTED]"
      io << ", notices="
      io << "[REDACTED]"
      io << ", pass_through_waypoints="
      io << "[REDACTED]"
      io << ", spans="
      io << "[REDACTED]"
      io << ", tolls="
      io << "[REDACTED]"
      io << ", toll_systems="
      io << "[REDACTED]"
      io << ", travel_steps="
      io << "[REDACTED]"
      io << ", truck_road_types="
      io << "[REDACTED]"
      io << ", zones="
      io << "[REDACTED]"
      io << ", summary="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # License plate information of the vehicle. Currently, only the last
  # character is used where license plate based controlled access is
  # enforced.
  class RouteVehicleLicensePlate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The last character of the License Plate.
    member last_character : ::String, "LastCharacter"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " last_character="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteVehicleMode, RouteVehicleMode,
    {All, "All", ""},
    {Car, "Car", ""},
  )

  # Notices are additional information returned that indicate issues that
  # occurred during route calculation.
  class RouteVehicleNotice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Code corresponding to the issue.
    member code : (AWS::GeoRoutes::RouteVehicleNoticeCode | ::String), "Code", converter: AWS::GeoRoutes::Converters::RouteVehicleNoticeCode, required: true

    # **Required.**
    # Additional details of the notice.
    member details : ::Array(AWS::GeoRoutes::RouteVehicleNoticeDetail), "Details", required: true

    # Impact corresponding to the issue. While Low impact notices can be
    # safely ignored, High impact notices must be evaluated further to
    # determine the impact.
    member impact : (AWS::GeoRoutes::RouteNoticeImpact | ::String), "Impact", converter: AWS::GeoRoutes::Converters::RouteNoticeImpact

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code="
      @code.inspect(io)
      io << ", details="
      io << "[REDACTED]"
      io << ", impact="
      @impact.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteVehicleNoticeCode, RouteVehicleNoticeCode,
    {AccuratePolylineUnavailable, "AccuratePolylineUnavailable", ""},
    {Other, "Other", ""},
    {PotentialViolatedAvoidTollRoadUsage, "PotentialViolatedAvoidTollRoadUsage", ""},
    {PotentialViolatedCarpoolUsage, "PotentialViolatedCarpoolUsage", ""},
    {PotentialViolatedTurnRestrictionUsage, "PotentialViolatedTurnRestrictionUsage", ""},
    {PotentialViolatedVehicleRestrictionUsage, "PotentialViolatedVehicleRestrictionUsage", ""},
    {PotentialViolatedZoneRestrictionUsage, "PotentialViolatedZoneRestrictionUsage", ""},
    {SeasonalClosure, "SeasonalClosure", ""},
    {TollsDataTemporarilyUnavailable, "TollsDataTemporarilyUnavailable", ""},
    {TollsDataUnavailable, "TollsDataUnavailable", ""},
    {TollTransponder, "TollTransponder", ""},
    {ViolatedAvoidControlledAccessHighway, "ViolatedAvoidControlledAccessHighway", ""},
    {ViolatedAvoidDifficultTurns, "ViolatedAvoidDifficultTurns", ""},
    {ViolatedAvoidDirtRoad, "ViolatedAvoidDirtRoad", ""},
    {ViolatedAvoidSeasonalClosure, "ViolatedAvoidSeasonalClosure", ""},
    {ViolatedAvoidTollRoad, "ViolatedAvoidTollRoad", ""},
    {ViolatedAvoidTollTransponder, "ViolatedAvoidTollTransponder", ""},
    {ViolatedAvoidTruckRoadType, "ViolatedAvoidTruckRoadType", ""},
    {ViolatedAvoidTunnel, "ViolatedAvoidTunnel", ""},
    {ViolatedAvoidUTurns, "ViolatedAvoidUTurns", ""},
    {ViolatedBlockedRoad, "ViolatedBlockedRoad", ""},
    {ViolatedCarpool, "ViolatedCarpool", ""},
    {ViolatedEmergencyGate, "ViolatedEmergencyGate", ""},
    {ViolatedStartDirection, "ViolatedStartDirection", ""},
    {ViolatedTurnRestriction, "ViolatedTurnRestriction", ""},
    {ViolatedVehicleRestriction, "ViolatedVehicleRestriction", ""},
    {ViolatedZoneRestriction, "ViolatedZoneRestriction", ""},
    {TravelTimeExceedsDriverWorkHours, "TravelTimeExceedsDriverWorkHours", ""},
  )

  # Additional details of the notice.
  class RouteVehicleNoticeDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The notice title.
    member title : ::String, "Title"

    # Any violated constraints.
    member violated_constraints : AWS::GeoRoutes::RouteViolatedConstraints, "ViolatedConstraints"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      io << "[REDACTED]"
      io << ", violated_constraints="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summary including duration and distance for the entire leg.
  class RouteVehicleOverviewSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Distance of the entire leg.
    #
    # **Unit**: `meters`
    member distance : ::Int64, "Distance", default: 0_i64, required: true

    # **Required.**
    # Duration of the entire leg.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", default: 0_i64, required: true

    # Total duration in free flowing traffic, which is the best case or
    # shortest duration possible to cover the leg.
    #
    # **Unit**: `seconds`
    member best_case_duration : ::Int64, "BestCaseDuration", default: 0_i64

    # Duration of the leg under typical traffic congestion.
    #
    # **Unit**: `seconds`
    member typical_duration : ::Int64, "TypicalDuration", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " distance="
      io << "[REDACTED]"
      io << ", duration="
      io << "[REDACTED]"
      io << ", best_case_duration="
      io << "[REDACTED]"
      io << ", typical_duration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Place details corresponding to the arrival or departure.
  class RouteVehiclePlace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # The name of the place.
    member name : ::String, "Name"

    # Position provided in the request.
    member original_position : ::Array(::Float64), "OriginalPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Options to configure matching the provided position to a side of the
    # street.
    member side_of_street : (AWS::GeoRoutes::RouteSideOfStreet | ::String), "SideOfStreet", converter: AWS::GeoRoutes::Converters::RouteSideOfStreet

    # Index of the waypoint in the request.
    member waypoint_index : ::Int32, "WaypointIndex"

    # Details of the access point.
    member access_point_details : AWS::GeoRoutes::RouteAccessPointDetails, "AccessPointDetails"

    # Details about the station.
    member station_details : AWS::GeoRoutes::RouteStationDetails, "StationDetails"

    # The type of the place.
    member type_ : (AWS::GeoRoutes::RouteVehiclePlaceType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteVehiclePlaceType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", original_position="
      io << "[REDACTED]"
      io << ", side_of_street="
      io << "[REDACTED]"
      io << ", waypoint_index="
      io << "[REDACTED]"
      io << ", access_point_details="
      @access_point_details.inspect(io)
      io << ", station_details="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteVehiclePlaceType, RouteVehiclePlaceType,
    {AccessPoint, "AccessPoint", ""},
    {DockingStation, "DockingStation", ""},
    {ParkingLot, "ParkingLot", ""},
    {Station, "Station", ""},
  )

  # Span computed for the requested SpanAdditionalFeatures.
  class RouteVehicleSpan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Duration of the computed span without traffic congestion.
    #
    # **Unit**: `seconds`
    member best_case_duration : ::Int64, "BestCaseDuration", default: 0_i64

    # Access attributes for a car corresponding to the span.
    member car_access : ::Array((AWS::GeoRoutes::RouteSpanCarAccessAttribute | ::String)), "CarAccess", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteSpanCarAccessAttribute)

    # 3 letter Country code corresponding to the Span.
    member country : ::String, "Country"

    # Distance of the computed span. This feature doesn't split a span, but
    # is always computed on a span split by other properties.
    member distance : ::Int64, "Distance", default: 0_i64

    # Duration of the computed span. This feature doesn't split a span, but
    # is always computed on a span split by other properties.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", default: 0_i64

    # Dynamic speed details corresponding to the span.
    #
    # **Unit**: `kilometers per hour`
    member dynamic_speed : AWS::GeoRoutes::RouteSpanDynamicSpeedDetails, "DynamicSpeed"

    # A numerical value indicating the functional classification of the road
    # segment corresponding to the span.
    #
    # Classification values are part of the hierarchical network that helps
    # determine a logical and efficient route, and have the following
    # definitions:
    #
    # - Roads that allow for high volume, maximum speed traffic movement
    #   between and through major metropolitan areas.
    # - Roads that are used to channel traffic to functional class 1 roads
    #   for travel between and through cities in the shortest amount of
    #   time.
    # - Roads that intersect functional class 2 roads and provide a high
    #   volume of traffic movement at a lower level of mobility than
    #   functional class 2 roads.
    # - Roads that provide for a high volume of traffic movement at moderate
    #   speeds between neighborhoods.
    # - Roads with volume and traffic movement below the level of any other
    #   functional class.
    member functional_classification : ::Int32, "FunctionalClassification"

    # Attributes corresponding to a gate. The gate is present at the end of
    # the returned span.
    member gate : (AWS::GeoRoutes::RouteSpanGateAttribute | ::String), "Gate", converter: AWS::GeoRoutes::Converters::RouteSpanGateAttribute

    # Offset in the leg geometry corresponding to the start of this span.
    member geometry_offset : ::Int32, "GeometryOffset"

    # Incidents corresponding to the span. These index into the Incidents in
    # the parent Leg.
    member incidents : ::Array(::Int32), "Incidents"

    # Provides an array of names of the vehicle span in available languages.
    member names : ::Array(AWS::GeoRoutes::LocalizedString), "Names"

    # Notices are additional information returned that indicate issues that
    # occurred during route calculation.
    member notices : ::Array(::Int32), "Notices"

    # Attributes corresponding to a railway crossing. The gate is present at
    # the end of the returned span.
    member railway_crossing : (AWS::GeoRoutes::RouteSpanRailwayCrossingAttribute | ::String), "RailwayCrossing", converter: AWS::GeoRoutes::Converters::RouteSpanRailwayCrossingAttribute

    # 2-3 letter Region code corresponding to the Span. This is either a
    # province or a state.
    member region : ::String, "Region"

    # Attributes for the road segment corresponding to the span.
    member road_attributes : ::Array((AWS::GeoRoutes::RouteSpanRoadAttribute | ::String)), "RoadAttributes", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteSpanRoadAttribute)

    # Designated route name or number corresponding to the span.
    member route_numbers : ::Array(AWS::GeoRoutes::RouteNumber), "RouteNumbers"

    # Access attributes for a scooter corresponding to the span.
    member scooter_access : ::Array((AWS::GeoRoutes::RouteSpanScooterAccessAttribute | ::String)), "ScooterAccess", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteSpanScooterAccessAttribute)

    # Speed limit details corresponding to the span.
    #
    # **Unit**: `kilometers per hour`
    member speed_limit : AWS::GeoRoutes::RouteSpanSpeedLimitDetails, "SpeedLimit"

    # Toll systems are authorities that collect payments for the toll.
    member toll_systems : ::Array(::Int32), "TollSystems"

    # Access attributes for a truck corresponding to the span.
    member truck_access : ::Array((AWS::GeoRoutes::RouteSpanTruckAccessAttribute | ::String)), "TruckAccess", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteSpanTruckAccessAttribute)

    # Truck road type identifiers. `BK1` through `BK4` apply only to Sweden.
    # `A2,A4,B2,B4,C,D,ET2,ET4` apply only to Mexico.
    #
    # **Note:**
    #
    # There are currently no other supported values as of 26th April 2024.
    member truck_road_types : ::Array(::Int32), "TruckRoadTypes"

    # Duration of the computed span under typical traffic congestion.
    #
    # **Unit**: `seconds`
    member typical_duration : ::Int64, "TypicalDuration", default: 0_i64

    # Zones corresponding to this leg of the route.
    member zones : ::Array(::Int32), "Zones"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " best_case_duration="
      io << "[REDACTED]"
      io << ", car_access="
      io << "[REDACTED]"
      io << ", country="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", duration="
      io << "[REDACTED]"
      io << ", dynamic_speed="
      io << "[REDACTED]"
      io << ", functional_classification="
      io << "[REDACTED]"
      io << ", gate="
      io << "[REDACTED]"
      io << ", geometry_offset="
      @geometry_offset.inspect(io)
      io << ", incidents="
      @incidents.inspect(io)
      io << ", names="
      io << "[REDACTED]"
      io << ", notices="
      @notices.inspect(io)
      io << ", railway_crossing="
      io << "[REDACTED]"
      io << ", region="
      io << "[REDACTED]"
      io << ", road_attributes="
      io << "[REDACTED]"
      io << ", route_numbers="
      io << "[REDACTED]"
      io << ", scooter_access="
      io << "[REDACTED]"
      io << ", speed_limit="
      io << "[REDACTED]"
      io << ", toll_systems="
      @toll_systems.inspect(io)
      io << ", truck_access="
      io << "[REDACTED]"
      io << ", truck_road_types="
      @truck_road_types.inspect(io)
      io << ", typical_duration="
      io << "[REDACTED]"
      io << ", zones="
      @zones.inspect(io)
      io << ">"
    end
  end

  # Summarized details of the route.
  class RouteVehicleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summarized details for the leg including before travel, travel and
    # after travel steps.
    member overview : AWS::GeoRoutes::RouteVehicleOverviewSummary, "Overview"

    # Summarized details for the leg including travel steps only. The
    # Distance for the travel only portion of the journey is in meters
    member travel_only : AWS::GeoRoutes::RouteVehicleTravelOnlySummary, "TravelOnly"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " overview="
      io << "[REDACTED]"
      io << ", travel_only="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summarized details of the route.
  class RouteVehicleTravelOnlySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the step.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", default: 0_i64, required: true

    # Total duration in free flowing traffic, which is the best case or
    # shortest duration possible to cover the leg.
    #
    # **Unit**: `seconds`
    member best_case_duration : ::Int64, "BestCaseDuration", default: 0_i64

    # Duration of the leg under typical traffic congestion.
    #
    # **Unit**: `seconds`
    member typical_duration : ::Int64, "TypicalDuration", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", best_case_duration="
      io << "[REDACTED]"
      io << ", typical_duration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Steps of a leg that correspond to the travel portion of the leg.
  class RouteVehicleTravelStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Duration of the step.
    #
    # **Unit**: `seconds`
    member duration : ::Int64, "Duration", default: 0_i64, required: true

    # **Required.**
    # Type of the step.
    member type_ : (AWS::GeoRoutes::RouteVehicleTravelStepType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteVehicleTravelStepType, required: true

    # Details that are specific to a Continue Highway step.
    member continue_highway_step_details : AWS::GeoRoutes::RouteContinueHighwayStepDetails, "ContinueHighwayStepDetails"

    # Details that are specific to a Continue step.
    member continue_step_details : AWS::GeoRoutes::RouteContinueStepDetails, "ContinueStepDetails"

    # Details of the current road.
    member current_road : AWS::GeoRoutes::RouteRoad, "CurrentRoad"

    # Distance of the step.
    member distance : ::Int64, "Distance", default: 0_i64

    # Details that are specific to a Enter Highway step.
    member enter_highway_step_details : AWS::GeoRoutes::RouteEnterHighwayStepDetails, "EnterHighwayStepDetails"

    # Exit number of the road exit, if applicable.
    member exit_number : ::Array(AWS::GeoRoutes::LocalizedString), "ExitNumber"

    # Details that are specific to a Roundabout Exit step.
    member exit_step_details : AWS::GeoRoutes::RouteExitStepDetails, "ExitStepDetails"

    # Offset in the leg geometry corresponding to the start of this step.
    member geometry_offset : ::Int32, "GeometryOffset"

    # Brief description of the step in the requested language.
    #
    # **Note:**
    #
    # Only available when the TravelStepType is Default.
    member instruction : ::String, "Instruction"

    # Details that are specific to a Keep step.
    member keep_step_details : AWS::GeoRoutes::RouteKeepStepDetails, "KeepStepDetails"

    # Details of the next road. See RouteRoad for details of sub-attributes.
    member next_road : AWS::GeoRoutes::RouteRoad, "NextRoad"

    # Details that are specific to a Ramp step.
    member ramp_step_details : AWS::GeoRoutes::RouteRampStepDetails, "RampStepDetails"

    # Details that are specific to a Roundabout Enter step.
    member roundabout_enter_step_details : AWS::GeoRoutes::RouteRoundaboutEnterStepDetails, "RoundaboutEnterStepDetails"

    # Details that are specific to a Roundabout Exit step.
    member roundabout_exit_step_details : AWS::GeoRoutes::RouteRoundaboutExitStepDetails, "RoundaboutExitStepDetails"

    # Details that are specific to a Roundabout Pass step.
    member roundabout_pass_step_details : AWS::GeoRoutes::RouteRoundaboutPassStepDetails, "RoundaboutPassStepDetails"

    # Sign post information of the action, applicable only for TurnByTurn
    # steps. See RouteSignpost for details of sub-attributes.
    member signpost : AWS::GeoRoutes::RouteSignpost, "Signpost"

    # Details that are specific to a Turn step.
    member turn_step_details : AWS::GeoRoutes::RouteTurnStepDetails, "TurnStepDetails"

    # Details that are specific to a Turn step.
    member u_turn_step_details : AWS::GeoRoutes::RouteUTurnStepDetails, "UTurnStepDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " duration="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", continue_highway_step_details="
      io << "[REDACTED]"
      io << ", continue_step_details="
      io << "[REDACTED]"
      io << ", current_road="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", enter_highway_step_details="
      io << "[REDACTED]"
      io << ", exit_number="
      io << "[REDACTED]"
      io << ", exit_step_details="
      io << "[REDACTED]"
      io << ", geometry_offset="
      @geometry_offset.inspect(io)
      io << ", instruction="
      io << "[REDACTED]"
      io << ", keep_step_details="
      io << "[REDACTED]"
      io << ", next_road="
      io << "[REDACTED]"
      io << ", ramp_step_details="
      io << "[REDACTED]"
      io << ", roundabout_enter_step_details="
      io << "[REDACTED]"
      io << ", roundabout_exit_step_details="
      io << "[REDACTED]"
      io << ", roundabout_pass_step_details="
      io << "[REDACTED]"
      io << ", signpost="
      io << "[REDACTED]"
      io << ", turn_step_details="
      io << "[REDACTED]"
      io << ", u_turn_step_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteVehicleTravelStepType, RouteVehicleTravelStepType,
    {Arrive, "Arrive", ""},
    {Continue, "Continue", ""},
    {ContinueHighway, "ContinueHighway", ""},
    {Depart, "Depart", ""},
    {EnterHighway, "EnterHighway", ""},
    {Exit, "Exit", ""},
    {Keep, "Keep", ""},
    {Ramp, "Ramp", ""},
    {RoundaboutEnter, "RoundaboutEnter", ""},
    {RoundaboutExit, "RoundaboutExit", ""},
    {RoundaboutPass, "RoundaboutPass", ""},
    {Turn, "Turn", ""},
    {UTurn, "UTurn", ""},
  )

  # This property contains a summary of violated constraints.
  class RouteViolatedConstraints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of Hazardous cargo contained in the vehicle.
    member hazardous_cargos : ::Array((AWS::GeoRoutes::RouteHazardousCargoType | ::String)), "HazardousCargos", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::RouteHazardousCargoType), required: true

    # This restriction applies to truck cargo, where the resulting route
    # excludes roads on which hazardous materials are prohibited from being
    # transported.
    member all_hazards_restricted : ::Bool, "AllHazardsRestricted"

    # Total number of axles of the vehicle.
    member axle_count : AWS::GeoRoutes::RouteNoticeDetailRange, "AxleCount"

    # The maximum height of the vehicle.
    member max_height : ::Int64, "MaxHeight", default: 0_i64

    # The maximum Kpra length of the vehicle.
    #
    # **Unit**: `centimeters`
    member max_kpra_length : ::Int64, "MaxKpraLength", default: 0_i64

    # The maximum length of the vehicle.
    member max_length : ::Int64, "MaxLength", default: 0_i64

    # The maximum load capacity of the vehicle.
    #
    # **Unit**: `kilograms`
    member max_payload_capacity : ::Int64, "MaxPayloadCapacity", default: 0_i64

    # The maximum weight of the route.
    #
    # **Unit**: `kilograms`
    member max_weight : AWS::GeoRoutes::RouteWeightConstraint, "MaxWeight"

    # The maximum weight per axle of the vehicle.
    #
    # **Unit**: `kilograms`
    member max_weight_per_axle : ::Int64, "MaxWeightPerAxle", default: 0_i64

    # The maximum weight per axle group of the vehicle.
    #
    # **Unit**: `kilograms`
    member max_weight_per_axle_group : AWS::GeoRoutes::WeightPerAxleGroup, "MaxWeightPerAxleGroup"

    # The maximum width of the vehicle.
    member max_width : ::Int64, "MaxWidth", default: 0_i64

    # The number of occupants in the vehicle.
    #
    # Default value: `1`
    member occupancy : AWS::GeoRoutes::RouteNoticeDetailRange, "Occupancy"

    # Access radius restrictions based on time.
    member restricted_times : ::String, "RestrictedTimes"

    # The time dependent constraint.
    member time_dependent : ::Bool, "TimeDependent"

    # Number of trailers attached to the vehicle.
    #
    # Default value: `0`
    member trailer_count : AWS::GeoRoutes::RouteNoticeDetailRange, "TrailerCount"

    # Travel mode corresponding to the leg.
    member travel_mode : ::Bool, "TravelMode"

    # Truck road type identifiers. `BK1` through `BK4` apply only to Sweden.
    # `A2,A4,B2,B4,C,D,ET2,ET4` apply only to Mexico.
    #
    # **Note:**
    #
    # There are currently no other supported values as of 26th April 2024.
    member truck_road_type : ::String, "TruckRoadType"

    # The type of truck: `LightTruck` for smaller delivery vehicles,
    # `StraightTruck` for rigid body trucks, or `Tractor` for
    # tractor-trailer combinations.
    member truck_type : (AWS::GeoRoutes::RouteTruckType | ::String), "TruckType", converter: AWS::GeoRoutes::Converters::RouteTruckType

    # The tunnel restriction code.
    #
    # Tunnel categories in this list indicate the restrictions which apply
    # to certain tunnels in Great Britain. They relate to the types of
    # dangerous goods that can be transported through them.
    #
    # - *Tunnel Category B* *Risk Level*: Limited risk
    # - *Restrictions*: Few restrictions
    #
    # *Tunnel Category C*
    #
    # - *Risk Level*: Medium risk
    # - *Restrictions*: Some restrictions
    #
    # *Tunnel Category D*
    #
    # - *Risk Level*: High risk
    # - *Restrictions*: Many restrictions occur
    #
    # *Tunnel Category E*
    #
    # - *Risk Level*: Very high risk
    # - *Restrictions*: Restricted tunnel
    member tunnel_restriction_code : ::String, "TunnelRestrictionCode"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " hazardous_cargos="
      io << "[REDACTED]"
      io << ", all_hazards_restricted="
      io << "[REDACTED]"
      io << ", axle_count="
      @axle_count.inspect(io)
      io << ", max_height="
      io << "[REDACTED]"
      io << ", max_kpra_length="
      io << "[REDACTED]"
      io << ", max_length="
      io << "[REDACTED]"
      io << ", max_payload_capacity="
      io << "[REDACTED]"
      io << ", max_weight="
      io << "[REDACTED]"
      io << ", max_weight_per_axle="
      io << "[REDACTED]"
      io << ", max_weight_per_axle_group="
      io << "[REDACTED]"
      io << ", max_width="
      io << "[REDACTED]"
      io << ", occupancy="
      @occupancy.inspect(io)
      io << ", restricted_times="
      @restricted_times.inspect(io)
      io << ", time_dependent="
      io << "[REDACTED]"
      io << ", trailer_count="
      @trailer_count.inspect(io)
      io << ", travel_mode="
      io << "[REDACTED]"
      io << ", truck_road_type="
      @truck_road_type.inspect(io)
      io << ", truck_type="
      io << "[REDACTED]"
      io << ", tunnel_restriction_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Waypoint between the Origin and Destination.
  class RouteWaypoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # Avoids actions for the provided distance. This is typically to
    # consider for users in moving vehicles who may not have sufficient time
    # to make an action at an origin or a destination. Not supported in
    # `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member avoid_actions_for_distance : ::Int64, "AvoidActionsForDistance", default: 0_i64

    # Avoid U-turns for calculation on highways and motorways. Not supported
    # in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member avoid_u_turns : ::Bool, "AvoidUTurns"

    # GPS Heading at the position. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member heading : ::Float64, "Heading", default: 0.0, converter: AWS::JSON::Float64Converter

    # Options to configure matching the provided position to the road
    # network. Not supported in `ap-southeast-1` and `ap-southeast-5`
    # regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member matching : AWS::GeoRoutes::RouteMatchingOptions, "Matching"

    # If the waypoint should not be treated as a stop. If yes, the waypoint
    # is passed through and doesn't split the route into different legs. Not
    # supported in `ap-southeast-1` and `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member pass_through : ::Bool, "PassThrough"

    # Options to configure matching the provided position to a side of the
    # street. Not supported in `ap-southeast-1` and `ap-southeast-5` regions
    # for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    member side_of_street : AWS::GeoRoutes::RouteSideOfStreetOptions, "SideOfStreet"

    # Duration of the stop. Not supported in `ap-southeast-1` and
    # `ap-southeast-5` regions for
    # [GrabMaps](https://docs.aws.amazon.com/location/latest/developerguide/GrabMaps.html)
    # customers.
    #
    # **Unit**: `seconds`
    member stop_duration : ::Int64, "StopDuration", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", avoid_actions_for_distance="
      io << "[REDACTED]"
      io << ", avoid_u_turns="
      io << "[REDACTED]"
      io << ", heading="
      io << "[REDACTED]"
      io << ", matching="
      io << "[REDACTED]"
      io << ", pass_through="
      io << "[REDACTED]"
      io << ", side_of_street="
      io << "[REDACTED]"
      io << ", stop_duration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The URL to an external resource.
  class RouteWebLink
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Text describing the URL.
    member description : ::String, "Description", required: true

    # The interactive or clickable portion of the text.
    member anchor_text : ::String, "AnchorText"

    # Device type for which the link is intended.
    member device_type : (AWS::GeoRoutes::RouteWebLinkDeviceType | ::String), "DeviceType", converter: AWS::GeoRoutes::Converters::RouteWebLinkDeviceType

    # The URL of the link.
    member url : ::String, "Url"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " description="
      io << "[REDACTED]"
      io << ", anchor_text="
      io << "[REDACTED]"
      io << ", device_type="
      io << "[REDACTED]"
      io << ", url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteWebLinkDeviceType, RouteWebLinkDeviceType,
    {Android, "Android", ""},
    {Ios, "Ios", ""},
    {Web, "Web", ""},
  )

  # The weight constraint for the route.
  #
  # **Unit**: `kilograms`
  class RouteWeightConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of constraint.
    member type_ : (AWS::GeoRoutes::RouteWeightConstraintType | ::String), "Type", converter: AWS::GeoRoutes::Converters::RouteWeightConstraintType, required: true

    # **Required.**
    # The constraint value.
    #
    # **Unit**: `kilograms`
    member value : ::Int64, "Value", default: 0_i64, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteWeightConstraintType, RouteWeightConstraintType,
    {Current, "Current", ""},
    {Gross, "Gross", ""},
    {Unknown, "Unknown", ""},
  )

  # The zone.
  class RouteZone
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The zone category.
    member category : (AWS::GeoRoutes::RouteZoneCategory | ::String), "Category", converter: AWS::GeoRoutes::Converters::RouteZoneCategory

    # The name of the zone.
    member name : ::String, "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " category="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RouteZoneCategory, RouteZoneCategory,
    {CongestionPricing, "CongestionPricing", ""},
    {Environmental, "Environmental", ""},
    {Vignette, "Vignette", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::RoutingObjective, RoutingObjective,
    {FastestRoute, "FastestRoute", ""},
    {ShortestRoute, "ShortestRoute", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::SideOfStreetMatchingStrategy, SideOfStreetMatchingStrategy,
    {AnyStreet, "AnyStreet", ""},
    {DividedStreetOnly, "DividedStreetOnly", ""},
  )

  class SnapToRoadsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional: The API key to be used for authorization. Either an API key
    # or valid SigV4 signature must be provided when making a request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    # Chooses what the returned SnappedGeometry format should be.
    #
    # Default value: `FlexiblePolyline`
    member snapped_geometry_format : (AWS::GeoRoutes::GeometryFormat | ::String), "SnappedGeometryFormat", converter: AWS::GeoRoutes::Converters::GeometryFormat

    # The radius around the provided tracepoint that is considered for
    # snapping.
    #
    # **Unit**: `meters`
    #
    # Default value: `300`
    member snap_radius : ::Int64, "SnapRadius"

    # **Required.**
    # List of trace points to be snapped onto the road network.
    member trace_points : ::Array(AWS::GeoRoutes::RoadSnapTracePoint), "TracePoints", required: true

    # Specifies the mode of transport when calculating a route. Used in
    # estimating the speed of travel and road compatibility.
    #
    # Default value: `Car`
    member travel_mode : (AWS::GeoRoutes::RoadSnapTravelMode | ::String), "TravelMode", converter: AWS::GeoRoutes::Converters::RoadSnapTravelMode

    # Travel mode related options for the provided travel mode.
    member travel_mode_options : AWS::GeoRoutes::RoadSnapTravelModeOptions, "TravelModeOptions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      io << "[REDACTED]"
      io << ", snapped_geometry_format="
      @snapped_geometry_format.inspect(io)
      io << ", snap_radius="
      io << "[REDACTED]"
      io << ", trace_points="
      io << "[REDACTED]"
      io << ", travel_mode="
      @travel_mode.inspect(io)
      io << ", travel_mode_options="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SnapToRoadsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Notices are additional information returned that indicate issues that
    # occurred during route calculation.
    member notices : ::Array(AWS::GeoRoutes::RoadSnapNotice), "Notices", required: true

    # **Required.**
    # The pricing bucket for which the query is charged at.
    member pricing_bucket : ::String, "PricingBucket", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-geo-pricing-bucket"}

    # **Required.**
    # Specifies the format of the geometry returned for each leg of the
    # route.
    member snapped_geometry_format : (AWS::GeoRoutes::GeometryFormat | ::String), "SnappedGeometryFormat", converter: AWS::GeoRoutes::Converters::GeometryFormat, required: true

    # **Required.**
    # The trace points snapped onto the road network.
    member snapped_trace_points : ::Array(AWS::GeoRoutes::RoadSnapSnappedTracePoint), "SnappedTracePoints", required: true

    # The interpolated geometry for the snapped route onto the road network.
    member snapped_geometry : AWS::GeoRoutes::RoadSnapSnappedGeometry, "SnappedGeometry"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " notices="
      io << "[REDACTED]"
      io << ", pricing_bucket="
      @pricing_bucket.inspect(io)
      io << ", snapped_geometry_format="
      @snapped_geometry_format.inspect(io)
      io << ", snapped_trace_points="
      io << "[REDACTED]"
      io << ", snapped_geometry="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::TrafficUsage, TrafficUsage,
    {IgnoreTrafficData, "IgnoreTrafficData", ""},
    {UseTrafficData, "UseTrafficData", ""},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # A message with the reason for the validation exception error.
    member reason : (AWS::GeoRoutes::ValidationExceptionReason | ::String), "reason", converter: AWS::GeoRoutes::Converters::ValidationExceptionReason

    # **Required.**
    # The field where the invalid entry was detected.
    member field_list : ::Array(AWS::GeoRoutes::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an AWS service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The input fails to satisfy the constraints specified by the Amazon
  # Location service.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Validation Exception Field.
    member name : ::String, "name", required: true

    # **Required.**
    # The error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UnknownOperation", "No such operation is supported."},
    {Missing, "Missing", "The required input is missing."},
    {CannotParse, "CannotParse", ""},
    {FieldValidationFailed, "FieldValidationFailed", ""},
    {Other, "Other", "The input is invalid but no more specific reason is applicable."},
    {UnknownField, "UnknownField", "No such field is supported."},
  )

  # Access hours corresponding to when a destination can be visited.
  class WaypointOptimizationAccessHours
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains the ID of the starting waypoint in this connection.
    member from : AWS::GeoRoutes::WaypointOptimizationAccessHoursEntry, "From", required: true

    # **Required.**
    # Contains the ID of the ending waypoint in this connection.
    member to : AWS::GeoRoutes::WaypointOptimizationAccessHoursEntry, "To", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " from="
      io << "[REDACTED]"
      io << ", to="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Hours of entry.
  class WaypointOptimizationAccessHoursEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Day of the week.
    member day_of_week : (AWS::GeoRoutes::DayOfWeek | ::String), "DayOfWeek", converter: AWS::GeoRoutes::Converters::DayOfWeek, required: true

    # **Required.**
    # Time of the day.
    member time_of_day : ::String, "TimeOfDay", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " day_of_week="
      io << "[REDACTED]"
      io << ", time_of_day="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The area to be avoided.
  class WaypointOptimizationAvoidanceArea
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Geometry of the area to be avoided.
    member geometry : AWS::GeoRoutes::WaypointOptimizationAvoidanceAreaGeometry, "Geometry", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " geometry="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Geometry of the area to be avoided.
  class WaypointOptimizationAvoidanceAreaGeometry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Geometry defined as a bounding box. The first pair represents the X
    # and Y coordinates (longitude and latitude,) of the southwest corner of
    # the bounding box; the second pair represents the X and Y coordinates
    # (longitude and latitude) of the northeast corner.
    member bounding_box : ::Array(::Float64), "BoundingBox", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bounding_box="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies options for areas to avoid. This is a best-effort avoidance
  # setting, meaning the router will try to honor the avoidance preferences
  # but may still include restricted areas if no feasible alternative route
  # exists. If avoidance options are not followed, the response will
  # indicate that the avoidance criteria were violated.
  class WaypointOptimizationAvoidanceOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Areas to be avoided.
    member areas : ::Array(AWS::GeoRoutes::WaypointOptimizationAvoidanceArea), "Areas"

    # Avoidance options for cars-shuttles-trains.
    member car_shuttle_trains : ::Bool, "CarShuttleTrains"

    # Avoid controlled access highways while calculating the route.
    member controlled_access_highways : ::Bool, "ControlledAccessHighways"

    # Avoid dirt roads while calculating the route.
    member dirt_roads : ::Bool, "DirtRoads"

    # Avoidance options for ferries.
    member ferries : ::Bool, "Ferries"

    # Avoids roads where the specified toll transponders are the only mode
    # of payment.
    member toll_roads : ::Bool, "TollRoads"

    # Avoid tunnels while calculating the route.
    member tunnels : ::Bool, "Tunnels"

    # Avoid U-turns for calculation on highways and motorways.
    member u_turns : ::Bool, "UTurns"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " areas="
      io << "[REDACTED]"
      io << ", car_shuttle_trains="
      io << "[REDACTED]"
      io << ", controlled_access_highways="
      io << "[REDACTED]"
      io << ", dirt_roads="
      io << "[REDACTED]"
      io << ", ferries="
      io << "[REDACTED]"
      io << ", toll_roads="
      io << "[REDACTED]"
      io << ", tunnels="
      io << "[REDACTED]"
      io << ", u_turns="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::WaypointOptimizationClusteringAlgorithm, WaypointOptimizationClusteringAlgorithm,
    {DrivingDistance, "DrivingDistance", ""},
    {TopologySegment, "TopologySegment", ""},
  )

  # Options for WaypointOptimizationClustering.
  class WaypointOptimizationClusteringOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The algorithm to be used. `DrivingDistance` assigns all the waypoints
    # that are within driving distance of each other into a single cluster.
    # `TopologySegment` assigns all the waypoints that are within the same
    # topology segment into a single cluster. A Topology segment is a linear
    # stretch of road between two junctions.
    member algorithm : (AWS::GeoRoutes::WaypointOptimizationClusteringAlgorithm | ::String), "Algorithm", converter: AWS::GeoRoutes::Converters::WaypointOptimizationClusteringAlgorithm, required: true

    # Driving distance options to be used when the clustering algorithm is
    # DrivingDistance.
    member driving_distance_options : AWS::GeoRoutes::WaypointOptimizationDrivingDistanceOptions, "DrivingDistanceOptions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " algorithm="
      io << "[REDACTED]"
      io << ", driving_distance_options="
      @driving_distance_options.inspect(io)
      io << ">"
    end
  end

  # This contains information such as distance and duration from one
  # waypoint to the next waypoint in the sequence.
  class WaypointOptimizationConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Distance of the step.
    member distance : ::Int64, "Distance", default: 0_i64, required: true

    # **Required.**
    # contains the ID of the starting waypoint in this connection.
    member from : ::String, "From", required: true

    # **Required.**
    # Resting time before the driver can continue driving.
    member rest_duration : ::Int64, "RestDuration", default: 0_i64, required: true

    # **Required.**
    # Contains the ID of the ending waypoint in this connection.
    member to : ::String, "To", required: true

    # **Required.**
    # Total duration.
    #
    # **Unit**: `seconds`
    member travel_duration : ::Int64, "TravelDuration", default: 0_i64, required: true

    # **Required.**
    # Duration of a wait step.
    #
    # **Unit**: `seconds`
    member wait_duration : ::Int64, "WaitDuration", default: 0_i64, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " distance="
      io << "[REDACTED]"
      io << ", from="
      @from.inspect(io)
      io << ", rest_duration="
      io << "[REDACTED]"
      io << ", to="
      @to.inspect(io)
      io << ", travel_duration="
      io << "[REDACTED]"
      io << ", wait_duration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::WaypointOptimizationConstraint, WaypointOptimizationConstraint,
    {AccessHours, "AccessHours", ""},
    {AppointmentTime, "AppointmentTime", ""},
    {Before, "Before", ""},
    {Heading, "Heading", ""},
    {ServiceDuration, "ServiceDuration", ""},
    {SideOfStreet, "SideOfStreet", ""},
  )

  # Destination related options.
  class WaypointOptimizationDestinationOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Access hours corresponding to when a waypoint can be visited.
    member access_hours : AWS::GeoRoutes::WaypointOptimizationAccessHours, "AccessHours"

    # Appointment time at the destination.
    member appointment_time : ::String, "AppointmentTime"

    # GPS Heading at the position.
    member heading : ::Float64, "Heading", default: 0.0, converter: AWS::JSON::Float64Converter

    # The waypoint Id.
    member id : ::String, "Id"

    # Service time spent at the destination. At an appointment, the service
    # time should be the appointment duration.
    #
    # **Unit**: `seconds`
    member service_duration : ::Int64, "ServiceDuration", default: 0_i64

    # Options to configure matching the provided position to a side of the
    # street.
    member side_of_street : AWS::GeoRoutes::WaypointOptimizationSideOfStreetOptions, "SideOfStreet"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_hours="
      io << "[REDACTED]"
      io << ", appointment_time="
      io << "[REDACTED]"
      io << ", heading="
      io << "[REDACTED]"
      io << ", id="
      @id.inspect(io)
      io << ", service_duration="
      io << "[REDACTED]"
      io << ", side_of_street="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Driver related options.
  class WaypointOptimizationDriverOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Driver work-rest schedules defined by a short and long cycle. A rest
    # needs to be taken after the short work duration. The short cycle can
    # be repeated until you hit the long work duration, at which point the
    # long rest duration should be taken before restarting.
    member rest_cycles : AWS::GeoRoutes::WaypointOptimizationRestCycles, "RestCycles"

    # Pre defined rest profiles for a driver schedule. The only currently
    # supported profile is EU.
    member rest_profile : AWS::GeoRoutes::WaypointOptimizationRestProfile, "RestProfile"

    # If the service time provided at a waypoint/destination should be
    # considered as rest or work. This contributes to the total time
    # breakdown returned within the response.
    member treat_service_time_as : (AWS::GeoRoutes::WaypointOptimizationServiceTimeTreatment | ::String), "TreatServiceTimeAs", converter: AWS::GeoRoutes::Converters::WaypointOptimizationServiceTimeTreatment

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rest_cycles="
      io << "[REDACTED]"
      io << ", rest_profile="
      io << "[REDACTED]"
      io << ", treat_service_time_as="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Driving distance related options.
  class WaypointOptimizationDrivingDistanceOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # DrivingDistance assigns all the waypoints that are within driving
    # distance of each other into a single cluster.
    member driving_distance : ::Int64, "DrivingDistance", default: 5_i64, required: true

    define_shape_methods
  end

  # Specifies strict exclusion options for the route calculation. This
  # setting mandates that the router will avoid any routes that include the
  # specified options, rather than merely attempting to minimize them.
  class WaypointOptimizationExclusionOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of countries to be avoided defined by two-letter or three-letter
    # country codes.
    member countries : ::Array(::String), "Countries", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " countries="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The failed constraint.
  class WaypointOptimizationFailedConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The failed constraint.
    member constraint : (AWS::GeoRoutes::WaypointOptimizationConstraint | ::String), "Constraint", converter: AWS::GeoRoutes::Converters::WaypointOptimizationConstraint

    # Reason for the failed constraint.
    member reason : ::String, "Reason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " constraint="
      io << "[REDACTED]"
      io << ", reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::WaypointOptimizationHazardousCargoType, WaypointOptimizationHazardousCargoType,
    {Combustible, "Combustible", ""},
    {Corrosive, "Corrosive", ""},
    {Explosive, "Explosive", ""},
    {Flammable, "Flammable", ""},
    {Gas, "Gas", ""},
    {HarmfulToWater, "HarmfulToWater", ""},
    {Organic, "Organic", ""},
    {Other, "Other", ""},
    {Poison, "Poison", ""},
    {PoisonousInhalation, "PoisonousInhalation", ""},
    {Radioactive, "Radioactive", ""},
  )

  # The impeding waypoint.
  class WaypointOptimizationImpedingWaypoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Failed constraints for an impeding waypoint.
    member failed_constraints : ::Array(AWS::GeoRoutes::WaypointOptimizationFailedConstraint), "FailedConstraints", required: true

    # **Required.**
    # The waypoint Id.
    member id : ::String, "Id", required: true

    # **Required.**
    # Position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " failed_constraints="
      io << "[REDACTED]"
      io << ", id="
      @id.inspect(io)
      io << ", position="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The optimized waypoint.
  class WaypointOptimizationOptimizedWaypoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Estimated time of departure from the origin.
    #
    # Time format:`YYYY-MM-DDThh:mm:ss.sssZ | YYYY-MM-DDThh:mm:ss.sss+hh:mm`
    #
    # Examples:
    #
    # `2020-04-22T17:57:24Z`
    #
    # `2020-04-22T17:57:24+02:00`
    member departure_time : ::String, "DepartureTime", required: true

    # **Required.**
    # The waypoint Id.
    member id : ::String, "Id", required: true

    # **Required.**
    # Position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # Estimated time of arrival at the destination.
    #
    # Time format:`YYYY-MM-DDThh:mm:ss.sssZ | YYYY-MM-DDThh:mm:ss.sss+hh:mm`
    #
    # Examples:
    #
    # `2020-04-22T17:57:24Z`
    #
    # `2020-04-22T17:57:24+02:00`
    member arrival_time : ::String, "ArrivalTime"

    # Index of the cluster the waypoint is associated with. The index is
    # included in the response only if clustering was performed while
    # processing the request.
    member cluster_index : ::Int32, "ClusterIndex"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " departure_time="
      io << "[REDACTED]"
      io << ", id="
      @id.inspect(io)
      io << ", position="
      io << "[REDACTED]"
      io << ", arrival_time="
      io << "[REDACTED]"
      io << ", cluster_index="
      @cluster_index.inspect(io)
      io << ">"
    end
  end

  # Origin related options.
  class WaypointOptimizationOriginOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Origin Id.
    member id : ::String, "Id"

    define_shape_methods
  end

  # Options related to a pedestrian.
  class WaypointOptimizationPedestrianOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Walking speed.
    #
    # **Unit**: `kilometers per hour`
    member speed : ::Float64, "Speed", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " speed="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Driver work-rest schedules defined by a short and long cycle. A rest
  # needs to be taken after the short work duration. The short cycle can be
  # repeated until you hit the long work duration, at which point the long
  # rest duration should be taken before restarting.
  #
  # **Unit**: `seconds`
  class WaypointOptimizationRestCycleDurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Resting phase of the cycle.
    #
    # **Unit**: `seconds`
    member rest_duration : ::Int64, "RestDuration", default: 0_i64, required: true

    # **Required.**
    # Working phase of the cycle.
    #
    # **Unit**: `seconds`
    member work_duration : ::Int64, "WorkDuration", default: 0_i64, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rest_duration="
      io << "[REDACTED]"
      io << ", work_duration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Resting phase of the cycle.
  class WaypointOptimizationRestCycles
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Long cycle for a driver work-rest schedule.
    member long_cycle : AWS::GeoRoutes::WaypointOptimizationRestCycleDurations, "LongCycle", required: true

    # **Required.**
    # Short cycle for a driver work-rest schedule
    member short_cycle : AWS::GeoRoutes::WaypointOptimizationRestCycleDurations, "ShortCycle", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " long_cycle="
      io << "[REDACTED]"
      io << ", short_cycle="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Pre defined rest profiles for a driver schedule. The only currently
  # supported profile is EU.
  class WaypointOptimizationRestProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Pre defined rest profiles for a driver schedule. The only currently
    # supported profile is EU.
    member profile : ::String, "Profile", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::WaypointOptimizationSequencingObjective, WaypointOptimizationSequencingObjective,
    {FastestRoute, "FastestRoute", ""},
    {ShortestRoute, "ShortestRoute", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::WaypointOptimizationServiceTimeTreatment, WaypointOptimizationServiceTimeTreatment,
    {Rest, "Rest", ""},
    {Work, "Work", ""},
  )

  # Options to configure matching the provided position to a side of the
  # street.
  class WaypointOptimizationSideOfStreetOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # Strategy that defines when the side of street position should be used.
    # AnyStreet will always use the provided position.
    #
    # Default value: `DividedStreetOnly`
    member use_with : (AWS::GeoRoutes::SideOfStreetMatchingStrategy | ::String), "UseWith", converter: AWS::GeoRoutes::Converters::SideOfStreetMatchingStrategy

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", use_with="
      @use_with.inspect(io)
      io << ">"
    end
  end

  # Time breakdown for the sequence.
  class WaypointOptimizationTimeBreakdown
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Resting phase of the cycle.
    #
    # **Unit**: `seconds`
    member rest_duration : ::Int64, "RestDuration", default: 0_i64, required: true

    # **Required.**
    # Service time spent at the destination. At an appointment, the service
    # time should be the appointment duration.
    #
    # **Unit**: `seconds`
    member service_duration : ::Int64, "ServiceDuration", default: 0_i64, required: true

    # **Required.**
    # Traveling phase of the cycle.
    #
    # **Unit**: `seconds`
    member travel_duration : ::Int64, "TravelDuration", default: 0_i64, required: true

    # **Required.**
    # Waiting phase of the cycle.
    #
    # **Unit**: `seconds`
    member wait_duration : ::Int64, "WaitDuration", default: 0_i64, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rest_duration="
      io << "[REDACTED]"
      io << ", service_duration="
      io << "[REDACTED]"
      io << ", travel_duration="
      io << "[REDACTED]"
      io << ", wait_duration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Options related to traffic.
  class WaypointOptimizationTrafficOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Determines if traffic should be used or ignored while calculating the
    # route.
    #
    # Default value: `UseTrafficData`
    member usage : (AWS::GeoRoutes::TrafficUsage | ::String), "Usage", converter: AWS::GeoRoutes::Converters::TrafficUsage

    define_shape_methods
  end

  # Trailer options corresponding to the vehicle.
  class WaypointOptimizationTrailerOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Number of trailers attached to the vehicle.
    #
    # Default value: `0`
    member trailer_count : ::Int32, "TrailerCount"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " trailer_count="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::WaypointOptimizationTravelMode, WaypointOptimizationTravelMode,
    {Car, "Car", ""},
    {Pedestrian, "Pedestrian", ""},
    {Scooter, "Scooter", ""},
    {Truck, "Truck", ""},
  )

  # Travel mode related options for the provided travel mode.
  class WaypointOptimizationTravelModeOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Travel mode options when the provided travel mode is `Pedestrian`.
    member pedestrian : AWS::GeoRoutes::WaypointOptimizationPedestrianOptions, "Pedestrian"

    # Travel mode options when the provided travel mode is `Truck`.
    member truck : AWS::GeoRoutes::WaypointOptimizationTruckOptions, "Truck"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pedestrian="
      io << "[REDACTED]"
      io << ", truck="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Travel mode options when the provided travel mode is `Truck`.
  class WaypointOptimizationTruckOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Gross weight of the vehicle including trailers, and goods at capacity.
    #
    # **Unit**: `kilograms`
    member gross_weight : ::Int64, "GrossWeight", default: 0_i64

    # List of Hazardous cargo contained in the vehicle.
    member hazardous_cargos : ::Array((AWS::GeoRoutes::WaypointOptimizationHazardousCargoType | ::String)), "HazardousCargos", converter: ::JSON::ArrayConverter(AWS::GeoRoutes::Converters::WaypointOptimizationHazardousCargoType)

    # Height of the vehicle.
    #
    # **Unit**: `centimeters`
    member height : ::Int64, "Height", default: 0_i64

    # Length of the vehicle.
    #
    # **Unit**: `centimeters`
    member length : ::Int64, "Length", default: 0_i64

    # Trailer options corresponding to the vehicle.
    member trailer : AWS::GeoRoutes::WaypointOptimizationTrailerOptions, "Trailer"

    # The type of truck: `LightTruck` for smaller delivery vehicles,
    # `StraightTruck` for rigid body trucks, or `Tractor` for
    # tractor-trailer combinations.
    member truck_type : (AWS::GeoRoutes::WaypointOptimizationTruckType | ::String), "TruckType", converter: AWS::GeoRoutes::Converters::WaypointOptimizationTruckType

    # The tunnel restriction code.
    #
    # Tunnel categories in this list indicate the restrictions which apply
    # to certain tunnels in Great Britain. They relate to the types of
    # dangerous goods that can be transported through them.
    #
    # - *Tunnel Category B* *Risk Level*: Limited risk
    # - *Restrictions*: Few restrictions
    #
    # *Tunnel Category C*
    #
    # - *Risk Level*: Medium risk
    # - *Restrictions*: Some restrictions
    #
    # *Tunnel Category D*
    #
    # - *Risk Level*: High risk
    # - *Restrictions*: Many restrictions occur
    #
    # *Tunnel Category E*
    #
    # - *Risk Level*: Very high risk
    # - *Restrictions*: Restricted tunnel
    member tunnel_restriction_code : ::String, "TunnelRestrictionCode"

    # Heaviest weight per axle irrespective of the axle type or the axle
    # group. Meant for usage in countries where the differences in axle
    # types or axle groups are not distinguished.
    #
    # **Unit**: `kilograms`
    member weight_per_axle : ::Int64, "WeightPerAxle", default: 0_i64

    # Width of the vehicle.
    #
    # **Unit**: `centimeters`
    member width : ::Int64, "Width", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " gross_weight="
      io << "[REDACTED]"
      io << ", hazardous_cargos="
      io << "[REDACTED]"
      io << ", height="
      io << "[REDACTED]"
      io << ", length="
      io << "[REDACTED]"
      io << ", trailer="
      io << "[REDACTED]"
      io << ", truck_type="
      io << "[REDACTED]"
      io << ", tunnel_restriction_code="
      io << "[REDACTED]"
      io << ", weight_per_axle="
      io << "[REDACTED]"
      io << ", width="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::GeoRoutes::WaypointOptimizationTruckType, WaypointOptimizationTruckType,
    {StraightTruck, "StraightTruck", ""},
    {Tractor, "Tractor", ""},
  )

  # Waypoint between the Origin and Destination.
  class WaypointOptimizationWaypoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Position in World Geodetic System (WGS 84) format: [longitude,
    # latitude].
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # Access hours corresponding to when a waypoint can be visited.
    member access_hours : AWS::GeoRoutes::WaypointOptimizationAccessHours, "AccessHours"

    # Appointment time at the waypoint.
    member appointment_time : ::String, "AppointmentTime"

    # Constraint defining what waypoints are to be visited after this
    # waypoint.
    member before : ::Array(::Int32), "Before"

    # GPS Heading at the position.
    member heading : ::Float64, "Heading", default: 0.0, converter: AWS::JSON::Float64Converter

    # The waypoint Id.
    member id : ::String, "Id"

    # Service time spent at the waypoint. At an appointment, the service
    # time should be the appointment duration.
    #
    # **Unit**: `seconds`
    member service_duration : ::Int64, "ServiceDuration", default: 0_i64

    # Options to configure matching the provided position to a side of the
    # street.
    member side_of_street : AWS::GeoRoutes::WaypointOptimizationSideOfStreetOptions, "SideOfStreet"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", access_hours="
      io << "[REDACTED]"
      io << ", appointment_time="
      io << "[REDACTED]"
      io << ", before="
      @before.inspect(io)
      io << ", heading="
      io << "[REDACTED]"
      io << ", id="
      @id.inspect(io)
      io << ", service_duration="
      io << "[REDACTED]"
      io << ", side_of_street="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies the total weight for different axle group configurations. Used
  # in regions where regulations set different weight limits based on axle
  # group types.
  #
  # **Unit**: `kilograms`
  class WeightPerAxleGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Total weight in kilograms for single axle configurations.
    #
    # **Unit**: `kilograms`
    member single : ::Int64, "Single", default: 0_i64

    # Total weight in kilograms for tandem (two adjacent) axle
    # configurations.
    #
    # **Unit**: `kilograms`
    member tandem : ::Int64, "Tandem", default: 0_i64

    # Total weight in kilograms for triple (three adjacent) axle
    # configurations.
    #
    # **Unit**: `kilograms`
    member triple : ::Int64, "Triple", default: 0_i64

    # Total weight in kilograms for quad (four adjacent) axle
    # configurations.
    #
    # **Unit**: `kilograms`
    member quad : ::Int64, "Quad", default: 0_i64

    # Total weight in kilograms for quint (five adjacent) axle
    # configurations.
    #
    # **Unit**: `kilograms`
    member quint : ::Int64, "Quint", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " single="
      io << "[REDACTED]"
      io << ", tandem="
      io << "[REDACTED]"
      io << ", triple="
      io << "[REDACTED]"
      io << ", quad="
      io << "[REDACTED]"
      io << ", quint="
      io << "[REDACTED]"
      io << ">"
    end
  end
end
