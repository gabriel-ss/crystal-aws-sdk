require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Location
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied because of insufficient access or permissions.
  # Check with an administrator to verify your permissions.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Unique identifying information for an Android app. Consists of a package
  # name and a 20 byte SHA-1 certificate fingerprint.
  class AndroidApp
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique package name identifier for an Android app.
    #
    # Example: `com.mydomain.appname`
    member package : ::String, "Package", required: true

    # **Required.**
    # 20 byte SHA-1 certificate fingerprint associated with the Android app
    # signing certificate.
    #
    # Example: `BB:0D:AC:74:D3:21:E1:43:67:71:9B:62:91:AF:A1:66:6E:44:5D:75`
    member certificate_fingerprint : ::String, "CertificateFingerprint", required: true

    define_shape_methods
  end

  # Options for filtering API keys.
  class ApiKeyFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter on `Active` or `Expired` API keys.
    member key_status : (AWS::Location::Status | ::String), "KeyStatus", converter: AWS::Location::Converters::Status

    define_shape_methods
  end

  # API Restrictions on the allowed actions, resources, and referers for an
  # API key resource.
  class ApiKeyRestrictions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of allowed actions that an API key resource grants permissions
    # to perform. You must have at least one action for each type of
    # resource. For example, if you have a place resource, you must include
    # at least one place action.
    #
    # The following are valid values for the actions.
    #
    # - **Map actions** `geo:GetMap*` - Allows all actions needed for map
    #   rendering.
    # - `geo-maps:GetTile` - Allows retrieving map tiles.
    # - `geo-maps:GetStaticMap` - Allows retrieving static map images.
    # - `geo-maps:*` - Allows all actions related to map functionalities.
    #
    # **Place actions**
    #
    # - `geo:SearchPlaceIndexForText` - Allows geocoding.
    # - `geo:SearchPlaceIndexForPosition` - Allows reverse geocoding.
    # - `geo:SearchPlaceIndexForSuggestions` - Allows generating suggestions
    #   from text.
    # - `GetPlace` - Allows finding a place by place ID.
    # - `geo-places:Geocode` - Allows geocoding using place information.
    # - `geo-places:ReverseGeocode` - Allows reverse geocoding from location
    #   coordinates.
    # - `geo-places:SearchNearby` - Allows searching for places near a
    #   location.
    # - `geo-places:SearchText` - Allows searching for places based on text
    #   input.
    # - `geo-places:Autocomplete` - Allows auto-completion of place names
    #   based on text input.
    # - `geo-places:Suggest` - Allows generating suggestions for places
    #   based on partial input.
    # - `geo-places:GetPlace` - Allows finding a place by its ID.
    # - `geo-places:*` - Allows all actions related to place services.
    #
    # **Route actions**
    #
    # - `geo:CalculateRoute` - Allows point to point routing.
    # - `geo:CalculateRouteMatrix` - Allows calculating a matrix of routes.
    # - `geo-routes:CalculateRoutes` - Allows calculating multiple routes
    #   between points.
    # - `geo-routes:CalculateRouteMatrix` - Allows calculating a matrix of
    #   routes between points.
    # - `geo-routes:CalculateIsolines` - Allows calculating isolines for a
    #   given area.
    # - `geo-routes:OptimizeWaypoints` - Allows optimizing the order of
    #   waypoints in a route.
    # - `geo-routes:SnapToRoads` - Allows snapping a route to the nearest
    #   roads.
    # - `geo-routes:*` - Allows all actions related to routing
    #   functionalities.
    #
    # **Note:**
    #
    # You must use these strings exactly. For example, to provide access to
    # map rendering, the only valid action is `geo:GetMap*` as an input to
    # the list. `["geo:GetMap*"]` is valid but `["geo:GetMapTile"]` is not.
    # Similarly, you cannot use `["geo:SearchPlaceIndexFor*"]` - you must
    # list each of the Place actions separately.
    member allow_actions : ::Array(::String), "AllowActions", required: true

    # **Required.**
    # A list of allowed resource ARNs that a API key bearer can perform
    # actions on.
    #
    # - The ARN must be the correct ARN for a map, place, or route ARN. You
    #   may include wildcards in the resource-id to match multiple resources
    #   of the same type.
    # - The resources must be in the same `partition`, `region`, and
    #   `account-id` as the key that is being created.
    # - Other than wildcards, you must include the full ARN, including the
    #   `arn`, `partition`, `service`, `region`, `account-id` and
    #   `resource-id` delimited by colons (:).
    # - No spaces allowed, even with wildcards. For example,
    #   `arn:aws:geo:region:account-id:map/ExampleMap*`.
    #
    # For more information about ARN format, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member allow_resources : ::Array(::String), "AllowResources", required: true

    # An optional list of allowed HTTP referers for which requests must
    # originate from. Requests using this API key from other domains will
    # not be allowed.
    #
    # Requirements:
    #
    # - Contain only alphanumeric characters (A–Z, a–z, 0–9) or any
    #   symbols in this list `$\-._+!*`(),;/?:@=&`
    # - May contain a percent (%) if followed by 2 hexadecimal digits (A-F,
    #   a-f, 0-9); this is used for URL encoding purposes.
    # - May contain wildcard characters question mark (?) and asterisk (*).
    #   Question mark (?) will replace any single character (including
    #   hexadecimal digits). Asterisk (*) will replace any multiple
    #   characters (including multiple hexadecimal digits).
    # - No spaces allowed. For example, `https://example.com`.
    member allow_referers : ::Array(::String), "AllowReferers"

    # An optional list of allowed Android applications for which requests
    # must originate from. Requests using this API key from other sources
    # will not be allowed.
    member allow_android_apps : ::Array(AWS::Location::AndroidApp), "AllowAndroidApps"

    # An optional list of allowed Apple applications for which requests must
    # originate from. Requests using this API key from other sources will
    # not be allowed.
    member allow_apple_apps : ::Array(AWS::Location::AppleApp), "AllowAppleApps"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " allow_actions="
      @allow_actions.inspect(io)
      io << ", allow_resources="
      @allow_resources.inspect(io)
      io << ", allow_referers="
      io << "[REDACTED]"
      io << ", allow_android_apps="
      @allow_android_apps.inspect(io)
      io << ", allow_apple_apps="
      @allow_apple_apps.inspect(io)
      io << ">"
    end
  end

  # Unique identifying information for an Apple app (iOS, macOS, tvOS and
  # watchOS). Consists of an Apple Bundle ID.
  class AppleApp
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the app across all Apple platforms (iOS,
    # macOS, tvOS and watchOS).
    #
    # Example: `com.mydomain.appname`
    member bundle_id : ::String, "BundleId", required: true

    define_shape_methods
  end

  class AssociateTrackerConsumerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tracker resource to be associated with a geofence
    # collection.
    member tracker_name : ::String, "TrackerName", ignore_serialize: true, required: true, http: {location: :label, wire: "TrackerName"}

    # **Required.**
    # The Amazon Resource Name (ARN) for the geofence collection to be
    # associated to tracker resource. Used when you need to specify a
    # resource across all Amazon Web Services.
    #
    # - Format example:
    #   `arn:aws:geo:region:account-id:geofence-collection/ExampleGeofenceCollectionConsumer`
    member consumer_arn : ::String, "ConsumerArn", required: true

    define_shape_methods
  end

  class AssociateTrackerConsumerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains the tracker resource details.
  class BatchDeleteDevicePositionHistoryError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the device for this position.
    member device_id : ::String, "DeviceId", required: true

    # **Required.**
    member error : AWS::Location::BatchItemError, "Error", required: true

    define_shape_methods
  end

  class BatchDeleteDevicePositionHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tracker resource to delete the device position history
    # from.
    member tracker_name : ::String, "TrackerName", ignore_serialize: true, required: true, http: {location: :label, wire: "TrackerName"}

    # **Required.**
    # Devices whose position history you want to delete.
    #
    # - For example, for two devices: `“DeviceIds” :
    #   [DeviceId1,DeviceId2]`
    member device_ids : ::Array(::String), "DeviceIds", required: true

    define_shape_methods
  end

  class BatchDeleteDevicePositionHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains error details for each device history that failed to delete.
    member errors : ::Array(AWS::Location::BatchDeleteDevicePositionHistoryError), "Errors", required: true

    define_shape_methods
  end

  # Contains error details for each geofence that failed to delete from the
  # geofence collection.
  class BatchDeleteGeofenceError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The geofence associated with the error message.
    member geofence_id : ::String, "GeofenceId", required: true

    # **Required.**
    # Contains details associated to the batch error.
    member error : AWS::Location::BatchItemError, "Error", required: true

    define_shape_methods
  end

  class BatchDeleteGeofenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The geofence collection storing the geofences to be deleted.
    member collection_name : ::String, "CollectionName", ignore_serialize: true, required: true, http: {location: :label, wire: "CollectionName"}

    # **Required.**
    # The batch of geofences to be deleted.
    member geofence_ids : ::Array(::String), "GeofenceIds", required: true

    define_shape_methods
  end

  class BatchDeleteGeofenceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains error details for each geofence that failed to delete.
    member errors : ::Array(AWS::Location::BatchDeleteGeofenceError), "Errors", required: true

    define_shape_methods
  end

  # Contains error details for each device that failed to evaluate its
  # position against the geofences in a given geofence collection.
  class BatchEvaluateGeofencesError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The device associated with the position evaluation error.
    member device_id : ::String, "DeviceId", required: true

    # **Required.**
    # Specifies a timestamp for when the error occurred in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`
    member sample_time : ::Time, "SampleTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Contains details associated to the batch error.
    member error : AWS::Location::BatchItemError, "Error", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device_id="
      @device_id.inspect(io)
      io << ", sample_time="
      io << "[REDACTED]"
      io << ", error="
      @error.inspect(io)
      io << ">"
    end
  end

  class BatchEvaluateGeofencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The geofence collection used in evaluating the position of devices
    # against its geofences.
    member collection_name : ::String, "CollectionName", ignore_serialize: true, required: true, http: {location: :label, wire: "CollectionName"}

    # **Required.**
    # Contains device details for each device to be evaluated against the
    # given geofence collection.
    member device_position_updates : ::Array(AWS::Location::DevicePositionUpdate), "DevicePositionUpdates", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " collection_name="
      @collection_name.inspect(io)
      io << ", device_position_updates="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchEvaluateGeofencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains error details for each device that failed to evaluate its
    # position against the given geofence collection.
    member errors : ::Array(AWS::Location::BatchEvaluateGeofencesError), "Errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains error details for each device that didn't return a position.
  class BatchGetDevicePositionError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the device that didn't return a position.
    member device_id : ::String, "DeviceId", required: true

    # **Required.**
    # Contains details related to the error code.
    member error : AWS::Location::BatchItemError, "Error", required: true

    define_shape_methods
  end

  class BatchGetDevicePositionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tracker resource retrieving the device position.
    member tracker_name : ::String, "TrackerName", ignore_serialize: true, required: true, http: {location: :label, wire: "TrackerName"}

    # **Required.**
    # Devices whose position you want to retrieve.
    #
    # - For example, for two devices:
    #   `device-ids=DeviceId1&device-ids=DeviceId2`
    member device_ids : ::Array(::String), "DeviceIds", required: true

    define_shape_methods
  end

  class BatchGetDevicePositionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains error details for each device that failed to send its
    # position to the tracker resource.
    member errors : ::Array(AWS::Location::BatchGetDevicePositionError), "Errors", required: true

    # **Required.**
    # Contains device position details such as the device ID, position, and
    # timestamps for when the position was received and sampled.
    member device_positions : ::Array(AWS::Location::DevicePosition), "DevicePositions", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " errors="
      @errors.inspect(io)
      io << ", device_positions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the batch request error details associated with the request.
  class BatchItemError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code associated with the batch request error.
    member code : (AWS::Location::BatchItemErrorCode | ::String), "Code", converter: AWS::Location::Converters::BatchItemErrorCode

    # A message with the reason for the batch request error.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Location::BatchItemErrorCode, BatchItemErrorCode,
    {Accessdeniederror, "AccessDeniedError", "Access to the resource was denied."},
    {Conflicterror, "ConflictError", "The target resource already exists."},
    {Internalservererror, "InternalServerError", "Internal server error."},
    {Resourcenotfounderror, "ResourceNotFoundError", "The target resource does not exist."},
    {Throttlingerror, "ThrottlingError", "Too many requests."},
    {Validationerror, "ValidationError", "Input fails to satisfy the constraints specified by the service."},
  )

  # Contains error details for each geofence that failed to be stored in a
  # given geofence collection.
  class BatchPutGeofenceError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The geofence associated with the error message.
    member geofence_id : ::String, "GeofenceId", required: true

    # **Required.**
    # Contains details associated to the batch error.
    member error : AWS::Location::BatchItemError, "Error", required: true

    define_shape_methods
  end

  class BatchPutGeofenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The geofence collection storing the geofences.
    member collection_name : ::String, "CollectionName", ignore_serialize: true, required: true, http: {location: :label, wire: "CollectionName"}

    # **Required.**
    # The batch of geofences to be stored in a geofence collection.
    member entries : ::Array(AWS::Location::BatchPutGeofenceRequestEntry), "Entries", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " collection_name="
      @collection_name.inspect(io)
      io << ", entries="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains geofence geometry details.
  class BatchPutGeofenceRequestEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the geofence to be stored in a given geofence
    # collection.
    member geofence_id : ::String, "GeofenceId", required: true

    # **Required.**
    # Contains the details to specify the position of the geofence. Can be a
    # circle, a polygon, or a multipolygon. `Polygon` and `MultiPolygon`
    # geometries can be defined using their respective parameters, or
    # encoded in Geobuf format using the `Geobuf` parameter. Including
    # multiple geometry types in the same request will return a validation
    # error.
    #
    # **Note:**
    #
    # The geofence `Polygon` and `MultiPolygon` formats support a maximum of
    # 1,000 total vertices. The `Geobuf` format supports a maximum of
    # 100,000 vertices.
    member geometry : AWS::Location::GeofenceGeometry, "Geometry", required: true

    # Associates one of more properties with the geofence. A property is a
    # key-value pair stored with the geofence and added to any geofence
    # event triggered with that geofence.
    #
    # Format: `"key" : "value"`
    member geofence_properties : ::Hash(::String, ::String), "GeofenceProperties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " geofence_id="
      @geofence_id.inspect(io)
      io << ", geometry="
      io << "[REDACTED]"
      io << ", geofence_properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchPutGeofenceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains each geofence that was successfully stored in a geofence
    # collection.
    member successes : ::Array(AWS::Location::BatchPutGeofenceSuccess), "Successes", required: true

    # **Required.**
    # Contains additional error details for each geofence that failed to be
    # stored in a geofence collection.
    member errors : ::Array(AWS::Location::BatchPutGeofenceError), "Errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " successes="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  # Contains a summary of each geofence that was successfully stored in a
  # given geofence collection.
  class BatchPutGeofenceSuccess
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The geofence successfully stored in a geofence collection.
    member geofence_id : ::String, "GeofenceId", required: true

    # **Required.**
    # The timestamp for when the geofence was stored in a geofence
    # collection in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp for when the geofence was last updated in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " geofence_id="
      @geofence_id.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ", update_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains error details for each device that failed to update its
  # position.
  class BatchUpdateDevicePositionError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The device associated with the failed location update.
    member device_id : ::String, "DeviceId", required: true

    # **Required.**
    # The timestamp at which the device position was determined. Uses [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member sample_time : ::Time, "SampleTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Contains details related to the error code such as the error code and
    # error message.
    member error : AWS::Location::BatchItemError, "Error", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device_id="
      @device_id.inspect(io)
      io << ", sample_time="
      io << "[REDACTED]"
      io << ", error="
      @error.inspect(io)
      io << ">"
    end
  end

  class BatchUpdateDevicePositionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tracker resource to update.
    member tracker_name : ::String, "TrackerName", ignore_serialize: true, required: true, http: {location: :label, wire: "TrackerName"}

    # **Required.**
    # Contains the position update details for each device, up to 10
    # devices.
    member updates : ::Array(AWS::Location::DevicePositionUpdate), "Updates", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tracker_name="
      @tracker_name.inspect(io)
      io << ", updates="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchUpdateDevicePositionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains error details for each device that failed to update its
    # position.
    member errors : ::Array(AWS::Location::BatchUpdateDevicePositionError), "Errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about additional route preferences for requests that
  # specify `TravelMode` as `Car`.
  class CalculateRouteCarModeOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Avoids ferries when calculating routes.
    #
    # Default Value: `false`
    #
    # Valid Values: `false` | `true`
    member avoid_ferries : ::Bool, "AvoidFerries"

    # Avoids tolls when calculating routes.
    #
    # Default Value: `false`
    #
    # Valid Values: `false` | `true`
    member avoid_tolls : ::Bool, "AvoidTolls"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " avoid_ferries="
      io << "[REDACTED]"
      io << ", avoid_tolls="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CalculateRouteMatrixRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the route calculator resource that you want to use to
    # calculate the route matrix.
    member calculator_name : ::String, "CalculatorName", ignore_serialize: true, required: true, http: {location: :label, wire: "CalculatorName"}

    # **Required.**
    # The list of departure (origin) positions for the route matrix. An
    # array of points, each of which is itself a 2-value array defined in
    # [WGS 84](https://earth-info.nga.mil/GandG/wgs84/index.html) format:
    # `[longitude, latitude]`. For example, `[-123.115, 49.285]`.
    #
    # **Important:**
    #
    # Depending on the data provider selected in the route calculator
    # resource there may be additional restrictions on the inputs you can
    # choose. See [Position
    # restrictions](https://docs.aws.amazon.com/location/previous/developerguide/calculate-route-matrix.html#matrix-routing-position-limits)
    # in the *Amazon Location Service Developer Guide*.
    #
    # **Note:**
    #
    # For route calculators that use Esri as the data provider, if you
    # specify a departure that's not located on a road, Amazon Location
    # [moves the position to the nearest
    # road](https://docs.aws.amazon.com/location/previous/developerguide/snap-to-nearby-road.html).
    # The snapped value is available in the result in
    # `SnappedDeparturePositions`.
    #
    # Valid Values: `[-180 to 180,-90 to 90]`
    member departure_positions : ::Array(::Array(::Float64)), "DeparturePositions", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter)), required: true

    # **Required.**
    # The list of destination positions for the route matrix. An array of
    # points, each of which is itself a 2-value array defined in [WGS
    # 84](https://earth-info.nga.mil/GandG/wgs84/index.html) format:
    # `[longitude, latitude]`. For example, `[-122.339, 47.615]`
    #
    # **Important:**
    #
    # Depending on the data provider selected in the route calculator
    # resource there may be additional restrictions on the inputs you can
    # choose. See [Position
    # restrictions](https://docs.aws.amazon.com/location/previous/developerguide/calculate-route-matrix.html#matrix-routing-position-limits)
    # in the *Amazon Location Service Developer Guide*.
    #
    # **Note:**
    #
    # For route calculators that use Esri as the data provider, if you
    # specify a destination that's not located on a road, Amazon Location
    # [moves the position to the nearest
    # road](https://docs.aws.amazon.com/location/previous/developerguide/snap-to-nearby-road.html).
    # The snapped value is available in the result in
    # `SnappedDestinationPositions`.
    #
    # Valid Values: `[-180 to 180,-90 to 90]`
    member destination_positions : ::Array(::Array(::Float64)), "DestinationPositions", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter)), required: true

    # Specifies the mode of transport when calculating a route. Used in
    # estimating the speed of travel and road compatibility.
    #
    # The `TravelMode` you specify also determines how you specify route
    # preferences:
    #
    # - If traveling by `Car` use the `CarModeOptions` parameter.
    # - If traveling by `Truck` use the `TruckModeOptions` parameter.
    #
    # **Note:**
    #
    # `Bicycle` or `Motorcycle` are only valid when using `Grab` as a data
    # provider, and only within Southeast Asia.
    #
    # `Truck` is not available for Grab.
    #
    # For more information about using Grab as a data provider, see
    # [GrabMaps](https://docs.aws.amazon.com/location/previous/developerguide/grab.html)
    # in the *Amazon Location Service Developer Guide*.
    #
    # Default Value: `Car`
    member travel_mode : (AWS::Location::TravelMode | ::String), "TravelMode", converter: AWS::Location::Converters::TravelMode

    # Specifies the desired time of departure. Uses the given time to
    # calculate the route matrix. You can't set both `DepartureTime` and
    # `DepartNow`. If neither is set, the best time of day to travel with
    # the best traffic conditions is used to calculate the route matrix.
    #
    # **Note:**
    #
    # Setting a departure time in the past returns a `400
    # ValidationException` error.
    #
    # - In [ISO
    #   8601](https://www.iso.org/iso-8601-date-and-time-format.html)
    #   format: `YYYY-MM-DDThh:mm:ss.sssZ`. For example,
    #   `2020–07-2T12:15:20.000Z+01:00`
    member departure_time : ::Time, "DepartureTime", converter: AWS::JSON::DateTimeStringConverter

    # Sets the time of departure as the current time. Uses the current time
    # to calculate the route matrix. You can't set both `DepartureTime` and
    # `DepartNow`. If neither is set, the best time of day to travel with
    # the best traffic conditions is used to calculate the route matrix.
    #
    # Default Value: `false`
    #
    # Valid Values: `false` | `true`
    member depart_now : ::Bool, "DepartNow"

    # Set the unit system to specify the distance.
    #
    # Default Value: `Kilometers`
    member distance_unit : (AWS::Location::DistanceUnit | ::String), "DistanceUnit", converter: AWS::Location::Converters::DistanceUnit

    # Specifies route preferences when traveling by `Car`, such as avoiding
    # routes that use ferries or tolls.
    #
    # Requirements: `TravelMode` must be specified as `Car`.
    member car_mode_options : AWS::Location::CalculateRouteCarModeOptions, "CarModeOptions"

    # Specifies route preferences when traveling by `Truck`, such as
    # avoiding routes that use ferries or tolls, and truck specifications to
    # consider when choosing an optimal road.
    #
    # Requirements: `TravelMode` must be specified as `Truck`.
    member truck_mode_options : AWS::Location::CalculateRouteTruckModeOptions, "TruckModeOptions"

    # The optional [API
    # key](https://docs.aws.amazon.com/location/previous/developerguide/using-apikeys.html)
    # to authorize the request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " calculator_name="
      @calculator_name.inspect(io)
      io << ", departure_positions="
      io << "[REDACTED]"
      io << ", destination_positions="
      io << "[REDACTED]"
      io << ", travel_mode="
      @travel_mode.inspect(io)
      io << ", departure_time="
      io << "[REDACTED]"
      io << ", depart_now="
      io << "[REDACTED]"
      io << ", distance_unit="
      @distance_unit.inspect(io)
      io << ", car_mode_options="
      io << "[REDACTED]"
      io << ", truck_mode_options="
      io << "[REDACTED]"
      io << ", key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Returns the result of the route matrix calculation.
  class CalculateRouteMatrixResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The calculated route matrix containing the results for all pairs of
    # `DeparturePositions` to `DestinationPositions`. Each row corresponds
    # to one entry in `DeparturePositions`. Each entry in the row
    # corresponds to the route from that entry in `DeparturePositions` to an
    # entry in `DestinationPositions`.
    member route_matrix : ::Array(::Array(AWS::Location::RouteMatrixEntry)), "RouteMatrix", required: true

    # **Required.**
    # Contains information about the route matrix, `DataSource`,
    # `DistanceUnit`, `RouteCount` and `ErrorCount`.
    member summary : AWS::Location::CalculateRouteMatrixSummary, "Summary", required: true

    # For routes calculated using an Esri route calculator resource,
    # departure positions are snapped to the closest road. For Esri route
    # calculator resources, this returns the list of departure/origin
    # positions used for calculation of the `RouteMatrix`.
    member snapped_departure_positions : ::Array(::Array(::Float64)), "SnappedDeparturePositions", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter))

    # The list of destination positions for the route matrix used for
    # calculation of the `RouteMatrix`.
    member snapped_destination_positions : ::Array(::Array(::Float64)), "SnappedDestinationPositions", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter))

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " route_matrix="
      io << "[REDACTED]"
      io << ", summary="
      @summary.inspect(io)
      io << ", snapped_departure_positions="
      io << "[REDACTED]"
      io << ", snapped_destination_positions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A summary of the calculated route matrix.
  class CalculateRouteMatrixSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data provider of traffic and road network data used to calculate
    # the routes. Indicates one of the available providers:
    #
    # - `Esri`
    # - `Grab`
    # - `Here`
    #
    # For more information about data providers, see [Amazon Location
    # Service data
    # providers](https://docs.aws.amazon.com/location/previous/developerguide/what-is-data-provider.html).
    member data_source : ::String, "DataSource", required: true

    # **Required.**
    # The count of cells in the route matrix. Equal to the number of
    # `DeparturePositions` multiplied by the number of
    # `DestinationPositions`.
    member route_count : ::Int32, "RouteCount", required: true

    # **Required.**
    # The count of error results in the route matrix. If this number is 0,
    # all routes were calculated successfully.
    member error_count : ::Int32, "ErrorCount", required: true

    # **Required.**
    # The unit of measurement for route distances.
    member distance_unit : (AWS::Location::DistanceUnit | ::String), "DistanceUnit", converter: AWS::Location::Converters::DistanceUnit, required: true

    define_shape_methods
  end

  class CalculateRouteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the route calculator resource that you want to use to
    # calculate the route.
    member calculator_name : ::String, "CalculatorName", ignore_serialize: true, required: true, http: {location: :label, wire: "CalculatorName"}

    # **Required.**
    # The start position for the route. Defined in [World Geodetic System
    # (WGS 84)](https://earth-info.nga.mil/index.php?dir=wgs84&action=wgs84)
    # format: `[longitude, latitude]`.
    #
    # - For example, `[-123.115, 49.285]`
    #
    # **Note:**
    #
    # If you specify a departure that's not located on a road, Amazon
    # Location [moves the position to the nearest
    # road](https://docs.aws.amazon.com/location/previous/developerguide/snap-to-nearby-road.html).
    # If Esri is the provider for your route calculator, specifying a route
    # that is longer than 400 km returns a `400 RoutesValidationException`
    # error.
    #
    # Valid Values: `[-180 to 180,-90 to 90]`
    member departure_position : ::Array(::Float64), "DeparturePosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # **Required.**
    # The finish position for the route. Defined in [World Geodetic System
    # (WGS 84)](https://earth-info.nga.mil/index.php?dir=wgs84&action=wgs84)
    # format: `[longitude, latitude]`.
    #
    # - For example, `[-122.339, 47.615]`
    #
    # **Note:**
    #
    # If you specify a destination that's not located on a road, Amazon
    # Location [moves the position to the nearest
    # road](https://docs.aws.amazon.com/location/previous/developerguide/snap-to-nearby-road.html).
    #
    # Valid Values: `[-180 to 180,-90 to 90]`
    member destination_position : ::Array(::Float64), "DestinationPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # Specifies an ordered list of up to 23 intermediate positions to
    # include along a route between the departure position and destination
    # position.
    #
    # - For example, from the `DeparturePosition` `[-123.115, 49.285]`, the
    #   route follows the order that the waypoint positions are given
    #   `[[-122.757, 49.0021],[-122.349, 47.620]]`
    #
    # **Note:**
    #
    # If you specify a waypoint position that's not located on a road,
    # Amazon Location [moves the position to the nearest
    # road](https://docs.aws.amazon.com/location/previous/developerguide/snap-to-nearby-road.html).
    #
    # Specifying more than 23 waypoints returns a `400 ValidationException`
    # error.
    #
    # If Esri is the provider for your route calculator, specifying a route
    # that is longer than 400 km returns a `400 RoutesValidationException`
    # error.
    #
    # Valid Values: `[-180 to 180,-90 to 90]`
    member waypoint_positions : ::Array(::Array(::Float64)), "WaypointPositions", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter))

    # Specifies the mode of transport when calculating a route. Used in
    # estimating the speed of travel and road compatibility. You can choose
    # `Car`, `Truck`, `Walking`, `Bicycle` or `Motorcycle` as options for
    # the `TravelMode`.
    #
    # **Note:**
    #
    # `Bicycle` and `Motorcycle` are only valid when using Grab as a data
    # provider, and only within Southeast Asia.
    #
    # `Truck` is not available for Grab.
    #
    # For more details on the using Grab for routing, including areas of
    # coverage, see
    # [GrabMaps](https://docs.aws.amazon.com/location/previous/developerguide/grab.html)
    # in the *Amazon Location Service Developer Guide*.
    #
    # The `TravelMode` you specify also determines how you specify route
    # preferences:
    #
    # - If traveling by `Car` use the `CarModeOptions` parameter.
    # - If traveling by `Truck` use the `TruckModeOptions` parameter.
    #
    # Default Value: `Car`
    member travel_mode : (AWS::Location::TravelMode | ::String), "TravelMode", converter: AWS::Location::Converters::TravelMode

    # Specifies the desired time of departure. Uses the given time to
    # calculate the route. Otherwise, the best time of day to travel with
    # the best traffic conditions is used to calculate the route.
    #
    # - In [ISO
    #   8601](https://www.iso.org/iso-8601-date-and-time-format.html)
    #   format: `YYYY-MM-DDThh:mm:ss.sssZ`. For example,
    #   `2020–07-2T12:15:20.000Z+01:00`
    member departure_time : ::Time, "DepartureTime", converter: AWS::JSON::DateTimeStringConverter

    # Sets the time of departure as the current time. Uses the current time
    # to calculate a route. Otherwise, the best time of day to travel with
    # the best traffic conditions is used to calculate the route.
    #
    # Default Value: `false`
    #
    # Valid Values: `false` | `true`
    member depart_now : ::Bool, "DepartNow"

    # Set the unit system to specify the distance.
    #
    # Default Value: `Kilometers`
    member distance_unit : (AWS::Location::DistanceUnit | ::String), "DistanceUnit", converter: AWS::Location::Converters::DistanceUnit

    # Set to include the geometry details in the result for each path
    # between a pair of positions.
    #
    # Default Value: `false`
    #
    # Valid Values: `false` | `true`
    member include_leg_geometry : ::Bool, "IncludeLegGeometry"

    # Specifies route preferences when traveling by `Car`, such as avoiding
    # routes that use ferries or tolls.
    #
    # Requirements: `TravelMode` must be specified as `Car`.
    member car_mode_options : AWS::Location::CalculateRouteCarModeOptions, "CarModeOptions"

    # Specifies route preferences when traveling by `Truck`, such as
    # avoiding routes that use ferries or tolls, and truck specifications to
    # consider when choosing an optimal road.
    #
    # Requirements: `TravelMode` must be specified as `Truck`.
    member truck_mode_options : AWS::Location::CalculateRouteTruckModeOptions, "TruckModeOptions"

    # Specifies the desired time of arrival. Uses the given time to
    # calculate the route. Otherwise, the best time of day to travel with
    # the best traffic conditions is used to calculate the route.
    #
    # **Note:**
    #
    # ArrivalTime is not supported Esri.
    member arrival_time : ::Time, "ArrivalTime", converter: AWS::JSON::DateTimeStringConverter

    # Specifies the distance to optimize for when calculating a route.
    member optimize_for : (AWS::Location::OptimizationMode | ::String), "OptimizeFor", converter: AWS::Location::Converters::OptimizationMode

    # The optional [API
    # key](https://docs.aws.amazon.com/location/previous/developerguide/using-apikeys.html)
    # to authorize the request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " calculator_name="
      @calculator_name.inspect(io)
      io << ", departure_position="
      io << "[REDACTED]"
      io << ", destination_position="
      io << "[REDACTED]"
      io << ", waypoint_positions="
      io << "[REDACTED]"
      io << ", travel_mode="
      @travel_mode.inspect(io)
      io << ", departure_time="
      io << "[REDACTED]"
      io << ", depart_now="
      io << "[REDACTED]"
      io << ", distance_unit="
      @distance_unit.inspect(io)
      io << ", include_leg_geometry="
      io << "[REDACTED]"
      io << ", car_mode_options="
      io << "[REDACTED]"
      io << ", truck_mode_options="
      io << "[REDACTED]"
      io << ", arrival_time="
      io << "[REDACTED]"
      io << ", optimize_for="
      @optimize_for.inspect(io)
      io << ", key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Returns the result of the route calculation. Metadata includes legs and
  # route summary.
  class CalculateRouteResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about each path between a pair of positions included
    # along a route such as: `StartPosition`, `EndPosition`, `Distance`,
    # `DurationSeconds`, `Geometry`, and `Steps`. The number of legs
    # returned corresponds to one fewer than the total number of positions
    # in the request.
    #
    # For example, a route with a departure position and destination
    # position returns one leg with the positions [snapped to a nearby
    # road](https://docs.aws.amazon.com/location/previous/developerguide/snap-to-nearby-road.html):
    #
    # - The `StartPosition` is the departure position.
    # - The `EndPosition` is the destination position.
    #
    # A route with a waypoint between the departure and destination position
    # returns two legs with the positions snapped to a nearby road:
    #
    # - Leg 1: The `StartPosition` is the departure position . The
    #   `EndPosition` is the waypoint positon.
    # - Leg 2: The `StartPosition` is the waypoint position. The
    #   `EndPosition` is the destination position.
    member legs : ::Array(AWS::Location::Leg), "Legs", required: true

    # **Required.**
    # Contains information about the whole route, such as: `RouteBBox`,
    # `DataSource`, `Distance`, `DistanceUnit`, and `DurationSeconds`.
    member summary : AWS::Location::CalculateRouteSummary, "Summary", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " legs="
      io << "[REDACTED]"
      io << ", summary="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A summary of the calculated route.
  class CalculateRouteSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies a geographical box surrounding a route. Used to zoom into a
    # route when displaying it in a map. For example, `[min x, min y, max x,
    # max y]`.
    #
    # The first 2 `bbox` parameters describe the lower southwest corner:
    #
    # - The first `bbox` position is the X coordinate or longitude of the
    #   lower southwest corner.
    # - The second `bbox` position is the Y coordinate or latitude of the
    #   lower southwest corner.
    #
    # The next 2 `bbox` parameters describe the upper northeast corner:
    #
    # - The third `bbox` position is the X coordinate, or longitude of the
    #   upper northeast corner.
    # - The fourth `bbox` position is the Y coordinate, or latitude of the
    #   upper northeast corner.
    member route_b_box : ::Array(::Float64), "RouteBBox", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # **Required.**
    # The data provider of traffic and road network data used to calculate
    # the route. Indicates one of the available providers:
    #
    # - `Esri`
    # - `Grab`
    # - `Here`
    #
    # For more information about data providers, see [Amazon Location
    # Service data
    # providers](https://docs.aws.amazon.com/location/previous/developerguide/what-is-data-provider.html).
    member data_source : ::String, "DataSource", required: true

    # **Required.**
    # The total distance covered by the route. The sum of the distance
    # travelled between every stop on the route.
    #
    # **Note:**
    #
    # If Esri is the data source for the route calculator, the route
    # distance can’t be greater than 400 km. If the route exceeds 400 km,
    # the response is a `400 RoutesValidationException` error.
    member distance : ::Float64, "Distance", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The total travel time for the route measured in seconds. The sum of
    # the travel time between every stop on the route.
    member duration_seconds : ::Float64, "DurationSeconds", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The unit of measurement for route distances.
    member distance_unit : (AWS::Location::DistanceUnit | ::String), "DistanceUnit", converter: AWS::Location::Converters::DistanceUnit, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " route_b_box="
      io << "[REDACTED]"
      io << ", data_source="
      @data_source.inspect(io)
      io << ", distance="
      io << "[REDACTED]"
      io << ", duration_seconds="
      io << "[REDACTED]"
      io << ", distance_unit="
      @distance_unit.inspect(io)
      io << ">"
    end
  end

  # Contains details about additional route preferences for requests that
  # specify `TravelMode` as `Truck`.
  class CalculateRouteTruckModeOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Avoids ferries when calculating routes.
    #
    # Default Value: `false`
    #
    # Valid Values: `false` | `true`
    member avoid_ferries : ::Bool, "AvoidFerries"

    # Avoids tolls when calculating routes.
    #
    # Default Value: `false`
    #
    # Valid Values: `false` | `true`
    member avoid_tolls : ::Bool, "AvoidTolls"

    # Specifies the truck's dimension specifications including length,
    # height, width, and unit of measurement. Used to avoid roads that can't
    # support the truck's dimensions.
    member dimensions : AWS::Location::TruckDimensions, "Dimensions"

    # Specifies the truck's weight specifications including total weight and
    # unit of measurement. Used to avoid roads that can't support the
    # truck's weight.
    member weight : AWS::Location::TruckWeight, "Weight"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " avoid_ferries="
      io << "[REDACTED]"
      io << ", avoid_tolls="
      io << "[REDACTED]"
      io << ", dimensions="
      io << "[REDACTED]"
      io << ", weight="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CancelJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the job to cancel.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class CancelJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the cancelled job.
    member job_arn : ::String, "JobArn", required: true

    # **Required.**
    # Unique job identifier.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # Job status after cancellation request.
    member status : (AWS::Location::JobStatus | ::String), "Status", converter: AWS::Location::Converters::JobStatus, required: true

    define_shape_methods
  end

  # The cellular network communication infrastructure that the device uses.
  class CellSignals
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Information about the Long-Term Evolution (LTE) network the device is
    # connected to.
    member lte_cell_details : ::Array(AWS::Location::LteCellDetails), "LteCellDetails", required: true

    define_shape_methods
  end

  # A circle on the earth, as defined by a center point and a radius.
  class Circle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A single point geometry, specifying the center of the circle, using
    # [WGS 84](https://gisgeography.com/wgs84-world-geodetic-system/)
    # coordinates, in the form `[longitude, latitude]`.
    member center : ::Array(::Float64), "Center", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # **Required.**
    # The radius of the circle in meters. Must be greater than zero and no
    # larger than 100,000 (100 kilometers).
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

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was unsuccessful because of a conflict.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateGeofenceCollectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A custom name for the geofence collection.
    #
    # Requirements:
    #
    # - Contain only alphanumeric characters (A–Z, a–z, 0–9), hyphens
    #   (-), periods (.), and underscores (_).
    # - Must be a unique geofence collection name.
    # - No spaces allowed. For example, `ExampleGeofenceCollection`.
    member collection_name : ::String, "CollectionName", required: true

    # **Deprecated since 2022-02-01.** Deprecated. If included, the only
    # allowed value is RequestBasedUsage.
    #
    # No longer used. If included, the only allowed value is
    # `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    # **Deprecated since 2022-02-01.** Deprecated. No longer allowed.
    #
    # This parameter is no longer used.
    member pricing_plan_data_source : ::String, "PricingPlanDataSource"

    # An optional description for the geofence collection.
    member description : ::String, "Description"

    # Applies one or more tags to the geofence collection. A tag is a
    # key-value pair helps manage, identify, search, and filter your
    # resources by labelling them.
    #
    # Format: `"key" : "value"`
    #
    # Restrictions:
    #
    # - Maximum 50 tags per resource
    # - Each resource tag must be unique with a maximum of one value.
    # - Maximum key length: 128 Unicode characters in UTF-8
    # - Maximum value length: 256 Unicode characters in UTF-8
    # - Can use alphanumeric characters (A–Z, a–z, 0–9), and the
    #   following characters: + - = . _ : / @.
    # - Cannot use "aws:" as a prefix for a key.
    member tags : ::Hash(::String, ::String), "Tags"

    # A key identifier for an [Amazon Web Services KMS customer managed
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/create-keys.html).
    # Enter a key ID, key ARN, alias name, or alias ARN.
    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods
  end

  class CreateGeofenceCollectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the geofence collection.
    member collection_name : ::String, "CollectionName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the geofence collection resource.
    # Used when you need to specify a resource across all Amazon Web
    # Services.
    #
    # - Format example:
    #   `arn:aws:geo:region:account-id:geofence-collection/ExampleGeofenceCollection`
    member collection_arn : ::String, "CollectionArn", required: true

    # **Required.**
    # The timestamp for when the geofence collection was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " collection_name="
      @collection_name.inspect(io)
      io << ", collection_arn="
      @collection_arn.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A custom name for the API key resource.
    #
    # Requirements:
    #
    # - Contain only alphanumeric characters (A–Z, a–z, 0–9), hyphens
    #   (-), periods (.), and underscores (_).
    # - Must be a unique API key name.
    # - No spaces allowed. For example, `ExampleAPIKey`.
    member key_name : ::String, "KeyName", required: true

    # **Required.**
    # The API key restrictions for the API key resource.
    member restrictions : AWS::Location::ApiKeyRestrictions, "Restrictions", required: true

    # An optional description for the API key resource.
    member description : ::String, "Description"

    # The optional timestamp for when the API key resource will expire in
    # [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html)
    # format: `YYYY-MM-DDThh:mm:ss.sssZ`. One of `NoExpiry` or `ExpireTime`
    # must be set.
    member expire_time : ::Time, "ExpireTime", converter: AWS::JSON::DateTimeStringConverter

    # Optionally set to `true` to set no expiration time for the API key.
    # One of `NoExpiry` or `ExpireTime` must be set.
    member no_expiry : ::Bool, "NoExpiry"

    # Applies one or more tags to the map resource. A tag is a key-value
    # pair that helps manage, identify, search, and filter your resources by
    # labelling them.
    #
    # Format: `"key" : "value"`
    #
    # Restrictions:
    #
    # - Maximum 50 tags per resource
    # - Each resource tag must be unique with a maximum of one value.
    # - Maximum key length: 128 Unicode characters in UTF-8
    # - Maximum value length: 256 Unicode characters in UTF-8
    # - Can use alphanumeric characters (A–Z, a–z, 0–9), and the
    #   following characters: + - = . _ : / @.
    # - Cannot use "aws:" as a prefix for a key.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_name="
      @key_name.inspect(io)
      io << ", restrictions="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", expire_time="
      io << "[REDACTED]"
      io << ", no_expiry="
      @no_expiry.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key value/string of an API key. This value is used when making API
    # calls to authorize the call. For example, see
    # [GetMapGlyphs](https://docs.aws.amazon.com/location/previous/APIReference/API_GetMapGlyphs.html).
    member key : ::String, "Key", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the API key resource. Used when you
    # need to specify a resource across all Amazon Web Services.
    #
    # - Format example: `arn:aws:geo:region:account-id:key/ExampleKey`
    member key_arn : ::String, "KeyArn", required: true

    # **Required.**
    # The name of the API key resource.
    member key_name : ::String, "KeyName", required: true

    # **Required.**
    # The timestamp for when the API key resource was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      io << "[REDACTED]"
      io << ", key_arn="
      @key_arn.inspect(io)
      io << ", key_name="
      @key_name.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMapRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the map resource.
    #
    # Requirements:
    #
    # - Must contain only alphanumeric characters (A–Z, a–z, 0–9),
    #   hyphens (-), periods (.), and underscores (_).
    # - Must be a unique map resource name.
    # - No spaces allowed. For example, `ExampleMap`.
    member map_name : ::String, "MapName", required: true

    # **Required.**
    # Specifies the `MapConfiguration`, including the map style, for the map
    # resource that you create. The map style defines the look of maps and
    # the data provider for your map resource.
    member configuration : AWS::Location::MapConfiguration, "Configuration", required: true

    # **Deprecated since 2022-02-01.** Deprecated. If included, the only
    # allowed value is RequestBasedUsage.
    #
    # No longer used. If included, the only allowed value is
    # `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    # An optional description for the map resource.
    member description : ::String, "Description"

    # Applies one or more tags to the map resource. A tag is a key-value
    # pair helps manage, identify, search, and filter your resources by
    # labelling them.
    #
    # Format: `"key" : "value"`
    #
    # Restrictions:
    #
    # - Maximum 50 tags per resource
    # - Each resource tag must be unique with a maximum of one value.
    # - Maximum key length: 128 Unicode characters in UTF-8
    # - Maximum value length: 256 Unicode characters in UTF-8
    # - Can use alphanumeric characters (A–Z, a–z, 0–9), and the
    #   following characters: + - = . _ : / @.
    # - Cannot use "aws:" as a prefix for a key.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " map_name="
      @map_name.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ", pricing_plan="
      @pricing_plan.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateMapResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the map resource.
    member map_name : ::String, "MapName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the map resource. Used to specify a
    # resource across all Amazon Web Services.
    #
    # - Format example: `arn:aws:geo:region:account-id:map/ExampleMap`
    member map_arn : ::String, "MapArn", required: true

    # **Required.**
    # The timestamp for when the map resource was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " map_name="
      @map_name.inspect(io)
      io << ", map_arn="
      @map_arn.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreatePlaceIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the place index resource.
    #
    # Requirements:
    #
    # - Contain only alphanumeric characters (A–Z, a–z, 0–9), hyphens
    #   (-), periods (.), and underscores (_).
    # - Must be a unique place index resource name.
    # - No spaces allowed. For example, `ExamplePlaceIndex`.
    member index_name : ::String, "IndexName", required: true

    # **Required.**
    # Specifies the geospatial data provider for the new place index.
    #
    # **Note:**
    #
    # This field is case-sensitive. Enter the valid values as shown. For
    # example, entering `HERE` returns an error.
    #
    # Valid values include:
    #
    # - `Esri` – For additional information about
    #   [Esri](https://docs.aws.amazon.com/location/previous/developerguide/esri.html)'s
    #   coverage in your region of interest, see [Esri details on geocoding
    #   coverage](https://developers.arcgis.com/rest/geocode/api-reference/geocode-coverage.htm).
    # - `Grab` – Grab provides place index functionality for Southeast
    #   Asia. For additional information about
    #   [GrabMaps](https://docs.aws.amazon.com/location/previous/developerguide/grab.html)'
    #   coverage, see [GrabMaps countries and areas
    #   covered](https://docs.aws.amazon.com/location/previous/developerguide/grab.html#grab-coverage-area).
    # - `Here` – For additional information about [HERE
    #   Technologies](https://docs.aws.amazon.com/location/previous/developerguide/HERE.html)'
    #   coverage in your region of interest, see [HERE details on goecoding
    #   coverage](https://developer.here.com/documentation/geocoder/dev_guide/topics/coverage-geocoder.html).
    #   If you specify HERE Technologies (`Here`) as the data provider, you
    #   may not [store
    #   results](https://docs.aws.amazon.com/location-places/latest/APIReference/API_DataSourceConfiguration.html)
    #   for locations in Japan. For more information, see the [Amazon Web
    #   Services service terms](http://aws.amazon.com/service-terms/) for
    #   Amazon Location Service.
    #
    # For additional information , see [Data
    # providers](https://docs.aws.amazon.com/location/previous/developerguide/what-is-data-provider.html)
    # on the *Amazon Location Service developer guide*.
    member data_source : ::String, "DataSource", required: true

    # **Deprecated since 2022-02-01.** Deprecated. If included, the only
    # allowed value is RequestBasedUsage.
    #
    # No longer used. If included, the only allowed value is
    # `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    # The optional description for the place index resource.
    member description : ::String, "Description"

    # Specifies the data storage option requesting Places.
    member data_source_configuration : AWS::Location::DataSourceConfiguration, "DataSourceConfiguration"

    # Applies one or more tags to the place index resource. A tag is a
    # key-value pair that helps you manage, identify, search, and filter
    # your resources.
    #
    # Format: `"key" : "value"`
    #
    # Restrictions:
    #
    # - Maximum 50 tags per resource.
    # - Each tag key must be unique and must have exactly one associated
    #   value.
    # - Maximum key length: 128 Unicode characters in UTF-8.
    # - Maximum value length: 256 Unicode characters in UTF-8.
    # - Can use alphanumeric characters (A–Z, a–z, 0–9), and the
    #   following characters: + - = . _ : / @
    # - Cannot use "aws:" as a prefix for a key.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreatePlaceIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the place index resource.
    member index_name : ::String, "IndexName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the place index resource. Used to
    # specify a resource across Amazon Web Services.
    #
    # - Format example:
    #   `arn:aws:geo:region:account-id:place-index/ExamplePlaceIndex`
    member index_arn : ::String, "IndexArn", required: true

    # **Required.**
    # The timestamp for when the place index resource was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " index_name="
      @index_name.inspect(io)
      io << ", index_arn="
      @index_arn.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateRouteCalculatorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the route calculator resource.
    #
    # Requirements:
    #
    # - Can use alphanumeric characters (A–Z, a–z, 0–9) , hyphens (-),
    #   periods (.), and underscores (_).
    # - Must be a unique Route calculator resource name.
    # - No spaces allowed. For example, `ExampleRouteCalculator`.
    member calculator_name : ::String, "CalculatorName", required: true

    # **Required.**
    # Specifies the data provider of traffic and road network data.
    #
    # **Note:**
    #
    # This field is case-sensitive. Enter the valid values as shown. For
    # example, entering `HERE` returns an error.
    #
    # Valid values include:
    #
    # - `Esri` – For additional information about
    #   [Esri](https://docs.aws.amazon.com/location/previous/developerguide/esri.html)'s
    #   coverage in your region of interest, see [Esri details on street
    #   networks and traffic
    #   coverage](https://doc.arcgis.com/en/arcgis-online/reference/network-coverage.htm).
    #   Route calculators that use Esri as a data source only calculate
    #   routes that are shorter than 400 km.
    # - `Grab` – Grab provides routing functionality for Southeast Asia.
    #   For additional information about
    #   [GrabMaps](https://docs.aws.amazon.com/location/previous/developerguide/grab.html)'
    #   coverage, see [GrabMaps countries and areas
    #   covered](https://docs.aws.amazon.com/location/previous/developerguide/grab.html#grab-coverage-area).
    # - `Here` – For additional information about [HERE
    #   Technologies](https://docs.aws.amazon.com/location/previous/developerguide/HERE.html)'
    #   coverage in your region of interest, see [HERE car routing
    #   coverage](https://developer.here.com/documentation/routing-api/dev_guide/topics/coverage/car-routing.html)
    #   and [HERE truck routing
    #   coverage](https://developer.here.com/documentation/routing-api/dev_guide/topics/coverage/truck-routing.html).
    #
    # For additional information , see [Data
    # providers](https://docs.aws.amazon.com/location/previous/developerguide/what-is-data-provider.html)
    # on the *Amazon Location Service Developer Guide*.
    member data_source : ::String, "DataSource", required: true

    # **Deprecated since 2022-02-01.** Deprecated. If included, the only
    # allowed value is RequestBasedUsage.
    #
    # No longer used. If included, the only allowed value is
    # `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    # The optional description for the route calculator resource.
    member description : ::String, "Description"

    # Applies one or more tags to the route calculator resource. A tag is a
    # key-value pair helps manage, identify, search, and filter your
    # resources by labelling them.
    #
    # - For example: { `"tag1" : "value1"`, `"tag2" : "value2"`}
    #
    # Format: `"key" : "value"`
    #
    # Restrictions:
    #
    # - Maximum 50 tags per resource
    # - Each resource tag must be unique with a maximum of one value.
    # - Maximum key length: 128 Unicode characters in UTF-8
    # - Maximum value length: 256 Unicode characters in UTF-8
    # - Can use alphanumeric characters (A–Z, a–z, 0–9), and the
    #   following characters: + - = . _ : / @.
    # - Cannot use "aws:" as a prefix for a key.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateRouteCalculatorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the route calculator resource.
    #
    # - For example, `ExampleRouteCalculator`.
    member calculator_name : ::String, "CalculatorName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the route calculator resource. Use
    # the ARN when you specify a resource across all Amazon Web Services.
    #
    # - Format example:
    #   `arn:aws:geo:region:account-id:route-calculator/ExampleCalculator`
    member calculator_arn : ::String, "CalculatorArn", required: true

    # **Required.**
    # The timestamp when the route calculator resource was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    #
    # - For example, `2020–07-2T12:15:20.000Z+01:00`
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " calculator_name="
      @calculator_name.inspect(io)
      io << ", calculator_arn="
      @calculator_arn.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateTrackerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the tracker resource.
    #
    # Requirements:
    #
    # - Contain only alphanumeric characters (A-Z, a-z, 0-9) , hyphens (-),
    #   periods (.), and underscores (_).
    # - Must be a unique tracker resource name.
    # - No spaces allowed. For example, `ExampleTracker`.
    member tracker_name : ::String, "TrackerName", required: true

    # **Deprecated since 2022-02-01.** Deprecated. If included, the only
    # allowed value is RequestBasedUsage.
    #
    # No longer used. If included, the only allowed value is
    # `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    # A key identifier for an [Amazon Web Services KMS customer managed
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/create-keys.html).
    # Enter a key ID, key ARN, alias name, or alias ARN.
    member kms_key_id : ::String, "KmsKeyId"

    # **Deprecated since 2022-02-01.** Deprecated. No longer allowed.
    #
    # This parameter is no longer used.
    member pricing_plan_data_source : ::String, "PricingPlanDataSource"

    # An optional description for the tracker resource.
    member description : ::String, "Description"

    # Applies one or more tags to the tracker resource. A tag is a key-value
    # pair helps manage, identify, search, and filter your resources by
    # labelling them.
    #
    # Format: `"key" : "value"`
    #
    # Restrictions:
    #
    # - Maximum 50 tags per resource
    # - Each resource tag must be unique with a maximum of one value.
    # - Maximum key length: 128 Unicode characters in UTF-8
    # - Maximum value length: 256 Unicode characters in UTF-8
    # - Can use alphanumeric characters (A–Z, a–z, 0–9), and the
    #   following characters: + - = . _ : / @.
    # - Cannot use "aws:" as a prefix for a key.
    member tags : ::Hash(::String, ::String), "Tags"

    # Specifies the position filtering for the tracker resource.
    #
    # Valid values:
    #
    # - `TimeBased` - Location updates are evaluated against linked geofence
    #   collections, but not every location update is stored. If your update
    #   frequency is more often than 30 seconds, only one update per 30
    #   seconds is stored for each unique device ID.
    # - `DistanceBased` - If the device has moved less than 30 m (98.4 ft),
    #   location updates are ignored. Location updates within this area are
    #   neither evaluated against linked geofence collections, nor stored.
    #   This helps control costs by reducing the number of geofence
    #   evaluations and historical device positions to paginate through.
    #   Distance-based filtering can also reduce the effects of GPS noise
    #   when displaying device trajectories on a map.
    # - `AccuracyBased` - If the device has moved less than the measured
    #   accuracy, location updates are ignored. For example, if two
    #   consecutive updates from a device have a horizontal accuracy of 5 m
    #   and 10 m, the second update is ignored if the device has moved less
    #   than 15 m. Ignored location updates are neither evaluated against
    #   linked geofence collections, nor stored. This can reduce the effects
    #   of GPS noise when displaying device trajectories on a map, and can
    #   help control your costs by reducing the number of geofence
    #   evaluations.
    #
    # This field is optional. If not specified, the default value is
    # `TimeBased`.
    member position_filtering : (AWS::Location::PositionFiltering | ::String), "PositionFiltering", converter: AWS::Location::Converters::PositionFiltering

    # Whether to enable position `UPDATE` events from this tracker to be
    # sent to EventBridge.
    #
    # **Note:**
    #
    # You do not need enable this feature to get `ENTER` and `EXIT` events
    # for geofences with this tracker. Those events are always sent to
    # EventBridge.
    member event_bridge_enabled : ::Bool, "EventBridgeEnabled"

    # Enables `GeospatialQueries` for a tracker that uses a [Amazon Web
    # Services KMS customer managed
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/create-keys.html).
    #
    # This parameter is only used if you are using a KMS customer managed
    # key.
    #
    # **Note:**
    #
    # If you wish to encrypt your data using your own KMS customer managed
    # key, then the Bounding Polygon Queries feature will be disabled by
    # default. This is because by using this feature, a representation of
    # your device positions will not be encrypted using the your KMS managed
    # key. The exact device position, however; is still encrypted using your
    # managed key.
    #
    # You can choose to opt-in to the Bounding Polygon Quseries feature.
    # This is done by setting the `KmsKeyEnableGeospatialQueries` parameter
    # to true when creating or updating a Tracker.
    member kms_key_enable_geospatial_queries : ::Bool, "KmsKeyEnableGeospatialQueries"

    define_shape_methods
  end

  class CreateTrackerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the tracker resource.
    member tracker_name : ::String, "TrackerName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the tracker resource. Used when you
    # need to specify a resource across all Amazon Web Services.
    #
    # - Format example:
    #   `arn:aws:geo:region:account-id:tracker/ExampleTracker`
    member tracker_arn : ::String, "TrackerArn", required: true

    # **Required.**
    # The timestamp for when the tracker resource was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tracker_name="
      @tracker_name.inspect(io)
      io << ", tracker_arn="
      @tracker_arn.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies the data storage option chosen for requesting Places.
  #
  # **Important:**
  #
  # When using Amazon Location Places:
  #
  # - If using HERE Technologies as a data provider, you can't store results
  #   for locations in Japan by setting `IntendedUse` to `Storage`.
  #   parameter.
  # - Under the `MobileAssetTracking` or `MobilAssetManagement` pricing
  #   plan, you can't store results from your place index resources by
  #   setting `IntendedUse` to `Storage`. This returns a validation
  #   exception error.
  #
  # For more information, see the [AWS Service
  # Terms](https://aws.amazon.com/service-terms/) for Amazon Location
  # Service.
  class DataSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies how the results of an operation will be stored by the
    # caller.
    #
    # Valid values include:
    #
    # - `SingleUse` specifies that the results won't be stored.
    # - `Storage` specifies that the result can be cached or stored in a
    #   database.
    #
    # Default value: `SingleUse`
    member intended_use : (AWS::Location::IntendedUse | ::String), "IntendedUse", converter: AWS::Location::Converters::IntendedUse

    define_shape_methods
  end

  class DeleteGeofenceCollectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the geofence collection to be deleted.
    member collection_name : ::String, "CollectionName", ignore_serialize: true, required: true, http: {location: :label, wire: "CollectionName"}

    define_shape_methods
  end

  class DeleteGeofenceCollectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the API key to delete.
    member key_name : ::String, "KeyName", ignore_serialize: true, required: true, http: {location: :label, wire: "KeyName"}

    # ForceDelete bypasses an API key's expiry conditions and deletes the
    # key. Set the parameter `true` to delete the key or to `false` to not
    # preemptively delete the API key.
    #
    # Valid values: `true`, or `false`.
    #
    # Required: No
    #
    # **Note:**
    #
    # This action is irreversible. Only use ForceDelete if you are certain
    # the key is no longer in use.
    member force_delete : ::Bool, "ForceDelete", ignore_serialize: true, http: {location: :query, wire: "forceDelete"}

    define_shape_methods
  end

  class DeleteKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteMapRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the map resource to be deleted.
    member map_name : ::String, "MapName", ignore_serialize: true, required: true, http: {location: :label, wire: "MapName"}

    define_shape_methods
  end

  class DeleteMapResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePlaceIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the place index resource to be deleted.
    member index_name : ::String, "IndexName", ignore_serialize: true, required: true, http: {location: :label, wire: "IndexName"}

    define_shape_methods
  end

  class DeletePlaceIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRouteCalculatorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the route calculator resource to be deleted.
    member calculator_name : ::String, "CalculatorName", ignore_serialize: true, required: true, http: {location: :label, wire: "CalculatorName"}

    define_shape_methods
  end

  class DeleteRouteCalculatorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteTrackerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tracker resource to be deleted.
    member tracker_name : ::String, "TrackerName", ignore_serialize: true, required: true, http: {location: :label, wire: "TrackerName"}

    define_shape_methods
  end

  class DeleteTrackerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeGeofenceCollectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the geofence collection.
    member collection_name : ::String, "CollectionName", ignore_serialize: true, required: true, http: {location: :label, wire: "CollectionName"}

    define_shape_methods
  end

  class DescribeGeofenceCollectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the geofence collection.
    member collection_name : ::String, "CollectionName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the geofence collection resource.
    # Used when you need to specify a resource across all Amazon Web
    # Services.
    #
    # - Format example:
    #   `arn:aws:geo:region:account-id:geofence-collection/ExampleGeofenceCollection`
    member collection_arn : ::String, "CollectionArn", required: true

    # **Required.**
    # The optional description for the geofence collection.
    member description : ::String, "Description", required: true

    # **Required.**
    # The timestamp for when the geofence resource was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp for when the geofence collection was last updated in
    # [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html)
    # format: `YYYY-MM-DDThh:mm:ss.sssZ`
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Deprecated since 2022-02-01.** Deprecated. Always returns
    # RequestBasedUsage.
    #
    # No longer used. Always returns `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    # **Deprecated since 2022-02-01.** Deprecated. Unused.
    #
    # No longer used. Always returns an empty string.
    member pricing_plan_data_source : ::String, "PricingPlanDataSource"

    # A key identifier for an [Amazon Web Services KMS customer managed
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/create-keys.html)
    # assigned to the Amazon Location resource
    member kms_key_id : ::String, "KmsKeyId"

    # Displays the key, value pairs of tags associated with this resource.
    member tags : ::Hash(::String, ::String), "Tags"

    # The number of geofences in the geofence collection.
    member geofence_count : ::Int32, "GeofenceCount"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " collection_name="
      @collection_name.inspect(io)
      io << ", collection_arn="
      @collection_arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ", update_time="
      io << "[REDACTED]"
      io << ", pricing_plan="
      @pricing_plan.inspect(io)
      io << ", pricing_plan_data_source="
      @pricing_plan_data_source.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", geofence_count="
      @geofence_count.inspect(io)
      io << ">"
    end
  end

  class DescribeKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the API key resource.
    member key_name : ::String, "KeyName", ignore_serialize: true, required: true, http: {location: :label, wire: "KeyName"}

    define_shape_methods
  end

  class DescribeKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key value/string of an API key.
    member key : ::String, "Key", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the API key resource. Used when you
    # need to specify a resource across all Amazon Web Services.
    #
    # - Format example: `arn:aws:geo:region:account-id:key/ExampleKey`
    member key_arn : ::String, "KeyArn", required: true

    # **Required.**
    # The name of the API key resource.
    member key_name : ::String, "KeyName", required: true

    # **Required.**
    member restrictions : AWS::Location::ApiKeyRestrictions, "Restrictions", required: true

    # **Required.**
    # The timestamp for when the API key resource was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp for when the API key resource will expire in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member expire_time : ::Time, "ExpireTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp for when the API key resource was last updated in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The optional description for the API key resource.
    member description : ::String, "Description"

    # Tags associated with the API key resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      io << "[REDACTED]"
      io << ", key_arn="
      @key_arn.inspect(io)
      io << ", key_name="
      @key_name.inspect(io)
      io << ", restrictions="
      io << "[REDACTED]"
      io << ", create_time="
      io << "[REDACTED]"
      io << ", expire_time="
      io << "[REDACTED]"
      io << ", update_time="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class DescribeMapRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the map resource.
    member map_name : ::String, "MapName", ignore_serialize: true, required: true, http: {location: :label, wire: "MapName"}

    define_shape_methods
  end

  class DescribeMapResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The map style selected from an available provider.
    member map_name : ::String, "MapName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the map resource. Used to specify a
    # resource across all Amazon Web Services.
    #
    # - Format example: `arn:aws:geo:region:account-id:map/ExampleMap`
    member map_arn : ::String, "MapArn", required: true

    # **Required.**
    # Specifies the data provider for the associated map tiles.
    member data_source : ::String, "DataSource", required: true

    # **Required.**
    # Specifies the map tile style selected from a partner data provider.
    member configuration : AWS::Location::MapConfiguration, "Configuration", required: true

    # **Required.**
    # The optional description for the map resource.
    member description : ::String, "Description", required: true

    # **Required.**
    # The timestamp for when the map resource was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp for when the map resource was last update in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Deprecated since 2022-02-01.** Deprecated. Always returns
    # RequestBasedUsage.
    #
    # No longer used. Always returns `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    # Tags associated with the map resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " map_name="
      @map_name.inspect(io)
      io << ", map_arn="
      @map_arn.inspect(io)
      io << ", data_source="
      @data_source.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ", update_time="
      io << "[REDACTED]"
      io << ", pricing_plan="
      @pricing_plan.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class DescribePlaceIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the place index resource.
    member index_name : ::String, "IndexName", ignore_serialize: true, required: true, http: {location: :label, wire: "IndexName"}

    define_shape_methods
  end

  class DescribePlaceIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the place index resource being described.
    member index_name : ::String, "IndexName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the place index resource. Used to
    # specify a resource across Amazon Web Services.
    #
    # - Format example:
    #   `arn:aws:geo:region:account-id:place-index/ExamplePlaceIndex`
    member index_arn : ::String, "IndexArn", required: true

    # **Required.**
    # The optional description for the place index resource.
    member description : ::String, "Description", required: true

    # **Required.**
    # The timestamp for when the place index resource was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp for when the place index resource was last updated in
    # [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html)
    # format: `YYYY-MM-DDThh:mm:ss.sssZ`.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The data provider of geospatial data. Values can be one of the
    # following:
    #
    # - `Esri`
    # - `Grab`
    # - `Here`
    #
    # For more information about data providers, see [Amazon Location
    # Service data
    # providers](https://docs.aws.amazon.com/location/previous/developerguide/what-is-data-provider.html).
    member data_source : ::String, "DataSource", required: true

    # **Required.**
    # The specified data storage option for requesting Places.
    member data_source_configuration : AWS::Location::DataSourceConfiguration, "DataSourceConfiguration", required: true

    # **Deprecated since 2022-02-01.** Deprecated. Always returns
    # RequestBasedUsage.
    #
    # No longer used. Always returns `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    # Tags associated with place index resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " index_name="
      @index_name.inspect(io)
      io << ", index_arn="
      @index_arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ", update_time="
      io << "[REDACTED]"
      io << ", data_source="
      @data_source.inspect(io)
      io << ", data_source_configuration="
      @data_source_configuration.inspect(io)
      io << ", pricing_plan="
      @pricing_plan.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class DescribeRouteCalculatorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the route calculator resource.
    member calculator_name : ::String, "CalculatorName", ignore_serialize: true, required: true, http: {location: :label, wire: "CalculatorName"}

    define_shape_methods
  end

  class DescribeRouteCalculatorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the route calculator resource being described.
    member calculator_name : ::String, "CalculatorName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the Route calculator resource. Use
    # the ARN when you specify a resource across Amazon Web Services.
    #
    # - Format example:
    #   `arn:aws:geo:region:account-id:route-calculator/ExampleCalculator`
    member calculator_arn : ::String, "CalculatorArn", required: true

    # **Required.**
    # The optional description of the route calculator resource.
    member description : ::String, "Description", required: true

    # **Required.**
    # The timestamp when the route calculator resource was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    #
    # - For example, `2020–07-2T12:15:20.000Z+01:00`
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the route calculator resource was last updated in
    # [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html)
    # format: `YYYY-MM-DDThh:mm:ss.sssZ`.
    #
    # - For example, `2020–07-2T12:15:20.000Z+01:00`
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The data provider of traffic and road network data. Indicates one of
    # the available providers:
    #
    # - `Esri`
    # - `Grab`
    # - `Here`
    #
    # For more information about data providers, see [Amazon Location
    # Service data
    # providers](https://docs.aws.amazon.com/location/previous/developerguide/what-is-data-provider.html).
    member data_source : ::String, "DataSource", required: true

    # **Deprecated since 2022-02-01.** Deprecated. Always returns
    # RequestBasedUsage.
    #
    # Always returns `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    # Tags associated with route calculator resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " calculator_name="
      @calculator_name.inspect(io)
      io << ", calculator_arn="
      @calculator_arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ", update_time="
      io << "[REDACTED]"
      io << ", data_source="
      @data_source.inspect(io)
      io << ", pricing_plan="
      @pricing_plan.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class DescribeTrackerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tracker resource.
    member tracker_name : ::String, "TrackerName", ignore_serialize: true, required: true, http: {location: :label, wire: "TrackerName"}

    define_shape_methods
  end

  class DescribeTrackerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the tracker resource.
    member tracker_name : ::String, "TrackerName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the tracker resource. Used when you
    # need to specify a resource across all Amazon Web Services.
    #
    # - Format example:
    #   `arn:aws:geo:region:account-id:tracker/ExampleTracker`
    member tracker_arn : ::String, "TrackerArn", required: true

    # **Required.**
    # The optional description for the tracker resource.
    member description : ::String, "Description", required: true

    # **Required.**
    # The timestamp for when the tracker resource was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp for when the tracker resource was last updated in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Deprecated since 2022-02-01.** Deprecated. Always returns
    # RequestBasedUsage.
    #
    # Always returns `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    # **Deprecated since 2022-02-01.** Deprecated. Unused.
    #
    # No longer used. Always returns an empty string.
    member pricing_plan_data_source : ::String, "PricingPlanDataSource"

    # The tags associated with the tracker resource.
    member tags : ::Hash(::String, ::String), "Tags"

    # A key identifier for an [Amazon Web Services KMS customer managed
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/create-keys.html)
    # assigned to the Amazon Location resource.
    member kms_key_id : ::String, "KmsKeyId"

    # The position filtering method of the tracker resource.
    member position_filtering : (AWS::Location::PositionFiltering | ::String), "PositionFiltering", converter: AWS::Location::Converters::PositionFiltering

    # Whether `UPDATE` events from this tracker in EventBridge are enabled.
    # If set to `true` these events will be sent to EventBridge.
    member event_bridge_enabled : ::Bool, "EventBridgeEnabled"

    # Enables `GeospatialQueries` for a tracker that uses a [Amazon Web
    # Services KMS customer managed
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/create-keys.html).
    #
    # This parameter is only used if you are using a KMS customer managed
    # key.
    #
    # **Note:**
    #
    # If you wish to encrypt your data using your own KMS customer managed
    # key, then the Bounding Polygon Queries feature will be disabled by
    # default. This is because by using this feature, a representation of
    # your device positions will not be encrypted using the your KMS managed
    # key. The exact device position, however; is still encrypted using your
    # managed key.
    #
    # You can choose to opt-in to the Bounding Polygon Quseries feature.
    # This is done by setting the `KmsKeyEnableGeospatialQueries` parameter
    # to true when creating or updating a Tracker.
    member kms_key_enable_geospatial_queries : ::Bool, "KmsKeyEnableGeospatialQueries"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tracker_name="
      @tracker_name.inspect(io)
      io << ", tracker_arn="
      @tracker_arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ", update_time="
      io << "[REDACTED]"
      io << ", pricing_plan="
      @pricing_plan.inspect(io)
      io << ", pricing_plan_data_source="
      @pricing_plan_data_source.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", position_filtering="
      @position_filtering.inspect(io)
      io << ", event_bridge_enabled="
      @event_bridge_enabled.inspect(io)
      io << ", kms_key_enable_geospatial_queries="
      @kms_key_enable_geospatial_queries.inspect(io)
      io << ">"
    end
  end

  # Contains the device position details.
  class DevicePosition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamp at which the device's position was determined. Uses [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member sample_time : ::Time, "SampleTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp for when the tracker resource received the device
    # position in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member received_time : ::Time, "ReceivedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The last known device position.
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # The device whose position you retrieved.
    member device_id : ::String, "DeviceId"

    # The accuracy of the device position.
    member accuracy : AWS::Location::PositionalAccuracy, "Accuracy"

    # The properties associated with the position.
    member position_properties : ::Hash(::String, ::String), "PositionProperties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sample_time="
      io << "[REDACTED]"
      io << ", received_time="
      io << "[REDACTED]"
      io << ", position="
      io << "[REDACTED]"
      io << ", device_id="
      @device_id.inspect(io)
      io << ", accuracy="
      io << "[REDACTED]"
      io << ", position_properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the position update details for a device.
  class DevicePositionUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The device associated to the position update.
    member device_id : ::String, "DeviceId", required: true

    # **Required.**
    # The timestamp at which the device's position was determined. Uses [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`
    member sample_time : ::Time, "SampleTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The latest device position defined in [WGS
    # 84](https://earth-info.nga.mil/index.php?dir=wgs84&action=wgs84)
    # format: `[X or longitude, Y or latitude]`.
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # The accuracy of the device position.
    member accuracy : AWS::Location::PositionalAccuracy, "Accuracy"

    # Associates one of more properties with the position update. A property
    # is a key-value pair stored with the position update and added to any
    # geofence event the update may trigger.
    #
    # Format: `"key" : "value"`
    member position_properties : ::Hash(::String, ::String), "PositionProperties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device_id="
      @device_id.inspect(io)
      io << ", sample_time="
      io << "[REDACTED]"
      io << ", position="
      io << "[REDACTED]"
      io << ", accuracy="
      io << "[REDACTED]"
      io << ", position_properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The device's position, IP address, and Wi-Fi access points.
  class DeviceState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The device identifier.
    member device_id : ::String, "DeviceId", required: true

    # **Required.**
    # The timestamp at which the device's position was determined. Uses [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member sample_time : ::Time, "SampleTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The last known device position.
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    member accuracy : AWS::Location::PositionalAccuracy, "Accuracy"

    # The device's Ipv4 address.
    member ipv4_address : ::String, "Ipv4Address"

    # The Wi-Fi access points the device is using.
    member wi_fi_access_points : ::Array(AWS::Location::WiFiAccessPoint), "WiFiAccessPoints"

    # The cellular network infrastructure that the device is connected to.
    member cell_signals : AWS::Location::CellSignals, "CellSignals"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device_id="
      @device_id.inspect(io)
      io << ", sample_time="
      io << "[REDACTED]"
      io << ", position="
      io << "[REDACTED]"
      io << ", accuracy="
      io << "[REDACTED]"
      io << ", ipv4_address="
      @ipv4_address.inspect(io)
      io << ", wi_fi_access_points="
      @wi_fi_access_points.inspect(io)
      io << ", cell_signals="
      @cell_signals.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Location::DimensionUnit, DimensionUnit,
    {Meters, "Meters", ""},
    {Feet, "Feet", ""},
  )

  class DisassociateTrackerConsumerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tracker resource to be dissociated from the consumer.
    member tracker_name : ::String, "TrackerName", ignore_serialize: true, required: true, http: {location: :label, wire: "TrackerName"}

    # **Required.**
    # The Amazon Resource Name (ARN) for the geofence collection to be
    # disassociated from the tracker resource. Used when you need to specify
    # a resource across all Amazon Web Services.
    #
    # - Format example:
    #   `arn:aws:geo:region:account-id:geofence-collection/ExampleGeofenceCollectionConsumer`
    member consumer_arn : ::String, "ConsumerArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ConsumerArn"}

    define_shape_methods
  end

  class DisassociateTrackerConsumerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Location::DistanceUnit, DistanceUnit,
    {Kilometers, "Kilometers", ""},
    {Miles, "Miles", ""},
  )

  # The device's position and speed.
  class ForecastGeofenceEventsDeviceState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The device's position.
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # The device's speed.
    member speed : ::Float64, "Speed", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", speed="
      @speed.inspect(io)
      io << ">"
    end
  end

  class ForecastGeofenceEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the geofence collection.
    member collection_name : ::String, "CollectionName", ignore_serialize: true, required: true, http: {location: :label, wire: "CollectionName"}

    # **Required.**
    # Represents the device's state, including its current position and
    # speed. When speed is omitted, this API performs a *containment check*.
    # The *containment check* operation returns `IDLE` events for geofences
    # where the device is currently inside of, but no other events.
    member device_state : AWS::Location::ForecastGeofenceEventsDeviceState, "DeviceState", required: true

    # The forward-looking time window for forecasting, specified in minutes.
    # The API only returns events that are predicted to occur within this
    # time horizon. When no value is specified, this API performs a
    # *containment check*. The *containment check* operation returns `IDLE`
    # events for geofences where the device is currently inside of, but no
    # other events.
    member time_horizon_minutes : ::Float64, "TimeHorizonMinutes", converter: AWS::JSON::Float64Converter

    # The distance unit used for the `NearestDistance` property returned in
    # a forecasted event. The measurement system must match for
    # `DistanceUnit` and `SpeedUnit`; if `Kilometers` is specified for
    # `DistanceUnit`, then `SpeedUnit` must be `KilometersPerHour`.
    #
    # Default Value: `Kilometers`
    member distance_unit : (AWS::Location::DistanceUnit | ::String), "DistanceUnit", converter: AWS::Location::Converters::DistanceUnit

    # The speed unit for the device captured by the device state. The
    # measurement system must match for `DistanceUnit` and `SpeedUnit`; if
    # `Kilometers` is specified for `DistanceUnit`, then `SpeedUnit` must be
    # `KilometersPerHour`.
    #
    # Default Value: `KilometersPerHour`.
    member speed_unit : (AWS::Location::SpeedUnit | ::String), "SpeedUnit", converter: AWS::Location::Converters::SpeedUnit

    # The pagination token specifying which page of results to return in the
    # response. If no token is provided, the default page is the first page.
    #
    # Default value: `null`
    member next_token : ::String, "NextToken"

    # An optional limit for the number of resources returned in a single
    # call.
    #
    # Default value: `20`
    member max_results : ::Int32, "MaxResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " collection_name="
      @collection_name.inspect(io)
      io << ", device_state="
      io << "[REDACTED]"
      io << ", time_horizon_minutes="
      @time_horizon_minutes.inspect(io)
      io << ", distance_unit="
      @distance_unit.inspect(io)
      io << ", speed_unit="
      @speed_unit.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  class ForecastGeofenceEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of forecasted events.
    member forecasted_events : ::Array(AWS::Location::ForecastedEvent), "ForecastedEvents", required: true

    # **Required.**
    # The distance unit for the forecasted events.
    member distance_unit : (AWS::Location::DistanceUnit | ::String), "DistanceUnit", converter: AWS::Location::Converters::DistanceUnit, required: true

    # **Required.**
    # The speed unit for the forecasted events.
    member speed_unit : (AWS::Location::SpeedUnit | ::String), "SpeedUnit", converter: AWS::Location::Converters::SpeedUnit, required: true

    # The pagination token specifying which page of results to return in the
    # response. If no token is provided, the default page is the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " forecasted_events="
      io << "[REDACTED]"
      io << ", distance_unit="
      @distance_unit.inspect(io)
      io << ", speed_unit="
      @speed_unit.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # A forecasted event represents a geofence event in relation to the
  # requested device state, that may occur given the provided device state
  # and time horizon.
  class ForecastedEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The forecasted event identifier.
    member event_id : ::String, "EventId", required: true

    # **Required.**
    # The geofence identifier pertaining to the forecasted event.
    member geofence_id : ::String, "GeofenceId", required: true

    # **Required.**
    # Indicates if the device is located within the geofence.
    member is_device_in_geofence : ::Bool, "IsDeviceInGeofence", required: true

    # **Required.**
    # The closest distance from the device's position to the geofence.
    member nearest_distance : ::Float64, "NearestDistance", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The event type, forecasting three states for which a device can be in
    # relative to a geofence:
    #
    # `ENTER`: If a device is outside of a geofence, but would breach the
    # fence if the device is moving at its current speed within time horizon
    # window.
    #
    # `EXIT`: If a device is inside of a geofence, but would breach the
    # fence if the device is moving at its current speed within time horizon
    # window.
    #
    # `IDLE`: If a device is inside of a geofence, and the device is not
    # moving.
    member event_type : (AWS::Location::ForecastedGeofenceEventType | ::String), "EventType", converter: AWS::Location::Converters::ForecastedGeofenceEventType, required: true

    # The forecasted time the device will breach the geofence in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`
    member forecasted_breach_time : ::Time, "ForecastedBreachTime", converter: AWS::JSON::DateTimeStringConverter

    # The geofence properties.
    member geofence_properties : ::Hash(::String, ::String), "GeofenceProperties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_id="
      @event_id.inspect(io)
      io << ", geofence_id="
      @geofence_id.inspect(io)
      io << ", is_device_in_geofence="
      @is_device_in_geofence.inspect(io)
      io << ", nearest_distance="
      @nearest_distance.inspect(io)
      io << ", event_type="
      @event_type.inspect(io)
      io << ", forecasted_breach_time="
      io << "[REDACTED]"
      io << ", geofence_properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Location::ForecastedGeofenceEventType, ForecastedGeofenceEventType,
    {Enter, "ENTER", "This event type signifies that a device is forecasted to enter the\ngeofence"},
    {Exit, "EXIT", "This event type signifies that a device is forecasted to exit the geofence"},
    {Idle, "IDLE", "This event type signifies that a device is stationary in the geofence and\nan exit/enter cannot be forecasted"},
  )

  # Contains the geofence geometry details.
  #
  # A geofence geometry can be a circle, a polygon, or a multipolygon.
  # `Polygon` and `MultiPolygon` geometries can be defined using their
  # respective parameters, or encoded in Geobuf format using the `Geobuf`
  # parameter. Including multiple geometry types in the same request will
  # return a validation error.
  #
  # **Note:**
  #
  # Amazon Location doesn't currently support polygons that cross the
  # antimeridian.
  class GeofenceGeometry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A `Polygon` is a list of up to 250 linear rings which represent the
    # shape of a geofence. This list *must* include 1 exterior ring
    # (representing the outer perimeter of the geofence), and can optionally
    # include up to 249 interior rings (representing polygonal spaces within
    # the perimeter, which are excluded from the geofence area).
    #
    # A linear ring is an array of 4 or more vertices, where the first and
    # last vertex are the same (to form a closed boundary). Each vertex is a
    # 2-dimensional point represented as an array of doubles of length 2:
    # `[longitude, latitude]`.
    #
    # Each linear ring is represented as an array of arrays of doubles
    # (`[[longitude, latitude], [longitude, latitude], ...]`). The vertices
    # for the exterior ring must be listed in *counter-clockwise* sequence.
    # Vertices for all interior rings must be listed in *clockwise*
    # sequence.
    #
    # The list of linear rings that describe the entire `Polygon` is
    # represented as an array of arrays of arrays of doubles (`[[[longitude,
    # latitude], [longitude, latitude], ...], [[longitude, latitude],
    # [longitude, latitude], ...], ...]`). The exterior ring must be listed
    # first, before any interior rings.
    #
    # **Note:**
    #
    # The following additional requirements and limitations apply to
    # geometries defined using the `Polygon` parameter:
    #
    # - The entire `Polygon` must consist of no more than 1,000 vertices,
    #   including all vertices from the exterior ring and all interior
    #   rings.
    # - Rings must not touch or cross each other.
    # - All interior rings must be fully contained within the exterior ring.
    # - Interior rings must not contain other interior rings.
    # - No ring is permitted to intersect itself.
    member polygon : ::Array(::Array(::Array(::Float64))), "Polygon", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter)))

    # A circle on the earth, as defined by a center point and a radius.
    member circle : AWS::Location::Circle, "Circle"

    # Geobuf is a compact binary encoding for geographic data that provides
    # lossless compression of GeoJSON polygons. The Geobuf must be
    # Base64-encoded.
    #
    # This parameter can contain a Geobuf-encoded GeoJSON geometry object of
    # type `Polygon` *OR* `MultiPolygon`. For more information and specific
    # configuration requirements for these object types, see
    # [Polygon](https://docs.aws.amazon.com/location/latest/APIReference/API_WaypointGeofencing_GeofenceGeometry.html#location-Type-WaypointGeofencing_GeofenceGeometry-Polygon)
    # and
    # [MultiPolygon](https://docs.aws.amazon.com/location/latest/APIReference/API_WaypointGeofencing_GeofenceGeometry.html#location-Type-WaypointGeofencing_GeofenceGeometry-MultiPolygon).
    #
    # **Note:**
    #
    # The following limitations apply specifically to geometries defined
    # using the `Geobuf` parameter, and supercede the corresponding
    # limitations of the `Polygon` and `MultiPolygon` parameters:
    #
    # - A `Polygon` in `Geobuf` format can have up to 25,000 rings and up to
    #   100,000 total vertices, including all vertices from all component
    #   rings.
    # - A `MultiPolygon` in `Geobuf` format can contain up to 10,000
    #   `Polygons` and up to 100,000 total vertices, including all vertices
    #   from all component `Polygons`.
    member geobuf : ::Bytes, "Geobuf", converter: AWS::JSON::Base64Converter

    # A `MultiPolygon` is a list of up to 250 `Polygon` elements which
    # represent the shape of a geofence. The `Polygon` components of a
    # `MultiPolygon` geometry can define separate geographical areas that
    # are considered part of the same geofence, perimeters of larger
    # exterior areas with smaller interior spaces that are excluded from the
    # geofence, or some combination of these use cases to form complex
    # geofence boundaries.
    #
    # For more information and specific configuration requirements for the
    # `Polygon` components that form a `MultiPolygon`, see
    # [Polygon](https://docs.aws.amazon.com/location/latest/APIReference/API_WaypointGeofencing_GeofenceGeometry.html#location-Type-WaypointGeofencing_GeofenceGeometry-Polygon).
    #
    # **Note:**
    #
    # The following additional requirements and limitations apply to
    # geometries defined using the `MultiPolygon` parameter:
    #
    # - The entire `MultiPolygon` must consist of no more than 1,000
    #   vertices, including all vertices from all component `Polygons`.
    # - Each edge of a component `Polygon` must intersect no more than 5
    #   edges from other `Polygons`. Parallel edges that are shared but do
    #   not cross are not counted toward this limit.
    # - The total number of intersecting edges of component `Polygons` must
    #   be no more than 100,000. Parallel edges that are shared but do not
    #   cross are not counted toward this limit.
    member multi_polygon : ::Array(::Array(::Array(::Array(::Float64)))), "MultiPolygon", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter))))

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " polygon="
      io << "[REDACTED]"
      io << ", circle="
      io << "[REDACTED]"
      io << ", geobuf="
      io << "[REDACTED]"
      io << ", multi_polygon="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetDevicePositionHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tracker resource receiving the request for the device position
    # history.
    member tracker_name : ::String, "TrackerName", ignore_serialize: true, required: true, http: {location: :label, wire: "TrackerName"}

    # **Required.**
    # The device whose position history you want to retrieve.
    member device_id : ::String, "DeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeviceId"}

    # The pagination token specifying which page of results to return in the
    # response. If no token is provided, the default page is the first page.
    #
    # Default value: `null`
    member next_token : ::String, "NextToken"

    # Specify the start time for the position history in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`. By default, the value will be 24 hours
    # prior to the time that the request is made.
    #
    # Requirement:
    #
    # - The time specified for `StartTimeInclusive` must be before
    #   `EndTimeExclusive`.
    member start_time_inclusive : ::Time, "StartTimeInclusive", converter: AWS::JSON::DateTimeStringConverter

    # Specify the end time for the position history in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`. By default, the value will be the time
    # that the request is made.
    #
    # Requirement:
    #
    # - The time specified for `EndTimeExclusive` must be after the time for
    #   `StartTimeInclusive`.
    member end_time_exclusive : ::Time, "EndTimeExclusive", converter: AWS::JSON::DateTimeStringConverter

    # An optional limit for the number of device positions returned in a
    # single call.
    #
    # Default value: `100`
    member max_results : ::Int32, "MaxResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tracker_name="
      @tracker_name.inspect(io)
      io << ", device_id="
      @device_id.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", start_time_inclusive="
      io << "[REDACTED]"
      io << ", end_time_exclusive="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  class GetDevicePositionHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains the position history details for the requested device.
    member device_positions : ::Array(AWS::Location::DevicePosition), "DevicePositions", required: true

    # A pagination token indicating there are additional pages available.
    # You can use the token in a following request to fetch the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device_positions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class GetDevicePositionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tracker resource receiving the position update.
    member tracker_name : ::String, "TrackerName", ignore_serialize: true, required: true, http: {location: :label, wire: "TrackerName"}

    # **Required.**
    # The device whose position you want to retrieve.
    member device_id : ::String, "DeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeviceId"}

    define_shape_methods
  end

  class GetDevicePositionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamp at which the device's position was determined. Uses [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member sample_time : ::Time, "SampleTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp for when the tracker resource received the device
    # position. Uses [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member received_time : ::Time, "ReceivedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The last known device position.
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # The device whose position you retrieved.
    member device_id : ::String, "DeviceId"

    # The accuracy of the device position.
    member accuracy : AWS::Location::PositionalAccuracy, "Accuracy"

    # The properties associated with the position.
    member position_properties : ::Hash(::String, ::String), "PositionProperties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sample_time="
      io << "[REDACTED]"
      io << ", received_time="
      io << "[REDACTED]"
      io << ", position="
      io << "[REDACTED]"
      io << ", device_id="
      @device_id.inspect(io)
      io << ", accuracy="
      io << "[REDACTED]"
      io << ", position_properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetGeofenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The geofence collection storing the target geofence.
    member collection_name : ::String, "CollectionName", ignore_serialize: true, required: true, http: {location: :label, wire: "CollectionName"}

    # **Required.**
    # The geofence you're retrieving details for.
    member geofence_id : ::String, "GeofenceId", ignore_serialize: true, required: true, http: {location: :label, wire: "GeofenceId"}

    define_shape_methods
  end

  class GetGeofenceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The geofence identifier.
    member geofence_id : ::String, "GeofenceId", required: true

    # **Required.**
    # Contains the geofence geometry details describing the position of the
    # geofence. Can be a circle, a polygon, or a multipolygon.
    member geometry : AWS::Location::GeofenceGeometry, "Geometry", required: true

    # **Required.**
    # Identifies the state of the geofence. A geofence will hold one of the
    # following states:
    #
    # - `ACTIVE` — The geofence has been indexed by the system.
    # - `PENDING` — The geofence is being processed by the system.
    # - `FAILED` — The geofence failed to be indexed by the system.
    # - `DELETED` — The geofence has been deleted from the system index.
    # - `DELETING` — The geofence is being deleted from the system index.
    member status : ::String, "Status", required: true

    # **Required.**
    # The timestamp for when the geofence collection was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp for when the geofence collection was last updated in
    # [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html)
    # format: `YYYY-MM-DDThh:mm:ss.sssZ`
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # User defined properties of the geofence. A property is a key-value
    # pair stored with the geofence and added to any geofence event
    # triggered with that geofence.
    #
    # Format: `"key" : "value"`
    member geofence_properties : ::Hash(::String, ::String), "GeofenceProperties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " geofence_id="
      @geofence_id.inspect(io)
      io << ", geometry="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ", update_time="
      io << "[REDACTED]"
      io << ", geofence_properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the job to retrieve.
    member job_id : ::String, "JobId", ignore_serialize: true, required: true, http: {location: :label, wire: "JobId"}

    define_shape_methods
  end

  class GetJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Action performed by the job.
    member action : (AWS::Location::JobAction | ::String), "Action", converter: AWS::Location::Converters::JobAction, required: true

    # **Required.**
    # Job creation time in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sss`.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # IAM role used for permissions when running the job.
    member execution_role_arn : ::String, "ExecutionRoleArn", required: true

    # **Required.**
    # Input configuration.
    member input_options : AWS::Location::JobInputOptions, "InputOptions", required: true

    # **Required.**
    # Amazon Resource Name (ARN) of the specified job.
    member job_arn : ::String, "JobArn", required: true

    # **Required.**
    # Unique job identifier.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # Output configuration.
    member output_options : AWS::Location::JobOutputOptions, "OutputOptions", required: true

    # **Required.**
    # Current job status.
    member status : (AWS::Location::JobStatus | ::String), "Status", converter: AWS::Location::Converters::JobStatus, required: true

    # **Required.**
    # Last update time in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sss`.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Additional options for configuring job action parameters.
    member action_options : AWS::Location::JobActionOptions, "ActionOptions"

    # Job completion time in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sss`. Only returned for jobs in a terminal
    # status: `Completed` | `Failed` | `Cancelled`.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    # Error information if the job failed.
    member error : AWS::Location::JobError, "Error"

    # Job name (if provided during creation).
    member name : ::String, "Name"

    # Tags and corresponding values associated with the specified job.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action="
      @action.inspect(io)
      io << ", created_at="
      io << "[REDACTED]"
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", input_options="
      @input_options.inspect(io)
      io << ", job_arn="
      @job_arn.inspect(io)
      io << ", job_id="
      @job_id.inspect(io)
      io << ", output_options="
      @output_options.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", updated_at="
      io << "[REDACTED]"
      io << ", action_options="
      @action_options.inspect(io)
      io << ", ended_at="
      io << "[REDACTED]"
      io << ", error="
      @error.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class GetMapGlyphsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The map resource associated with the glyph ﬁle.
    member map_name : ::String, "MapName", ignore_serialize: true, required: true, http: {location: :label, wire: "MapName"}

    # **Required.**
    # A comma-separated list of fonts to load glyphs from in order of
    # preference. For example, `Noto Sans Regular, Arial Unicode`.
    #
    # Valid font stacks for
    # [Esri](https://docs.aws.amazon.com/location/previous/developerguide/esri.html)
    # styles:
    #
    # - VectorEsriDarkGrayCanvas – `Ubuntu Medium Italic` | `Ubuntu
    #   Medium` | `Ubuntu Italic` | `Ubuntu Regular` | `Ubuntu Bold`
    # - VectorEsriLightGrayCanvas – `Ubuntu Italic` | `Ubuntu Regular` |
    #   `Ubuntu Light` | `Ubuntu Bold`
    # - VectorEsriTopographic – `Noto Sans Italic` | `Noto Sans Regular` |
    #   `Noto Sans Bold` | `Noto Serif Regular` | `Roboto Condensed Light
    #   Italic`
    # - VectorEsriStreets – `Arial Regular` | `Arial Italic` | `Arial
    #   Bold`
    # - VectorEsriNavigation – `Arial Regular` | `Arial Italic` | `Arial
    #   Bold`
    #
    # Valid font stacks for [HERE
    # Technologies](https://docs.aws.amazon.com/location/previous/developerguide/HERE.html)
    # styles:
    #
    # - VectorHereContrast – `Fira GO Regular` | `Fira GO Bold`
    # - VectorHereExplore, VectorHereExploreTruck,
    #   HybridHereExploreSatellite – `Fira GO Italic` | `Fira GO Map` |
    #   `Fira GO Map Bold` | `Noto Sans CJK JP Bold` | `Noto Sans CJK JP
    #   Light` | `Noto Sans CJK JP Regular`
    #
    # Valid font stacks for
    # [GrabMaps](https://docs.aws.amazon.com/location/previous/developerguide/grab.html)
    # styles:
    #
    # - VectorGrabStandardLight, VectorGrabStandardDark – `Noto Sans
    #   Regular` | `Noto Sans Medium` | `Noto Sans Bold`
    #
    # Valid font stacks for [Open
    # Data](https://docs.aws.amazon.com/location/previous/developerguide/open-data.html)
    # styles:
    #
    # - VectorOpenDataStandardLight, VectorOpenDataStandardDark,
    #   VectorOpenDataVisualizationLight, VectorOpenDataVisualizationDark
    #   – `Amazon Ember Regular,Noto Sans Regular` | `Amazon Ember
    #   Bold,Noto Sans Bold` | `Amazon Ember Medium,Noto Sans Medium` |
    #   `Amazon Ember Regular Italic,Noto Sans Italic` | `Amazon Ember
    #   Condensed RC Regular,Noto Sans Regular` | `Amazon Ember Condensed RC
    #   Bold,Noto Sans Bold` | `Amazon Ember Regular,Noto Sans Regular,Noto
    #   Sans Arabic Regular` | `Amazon Ember Condensed RC Bold,Noto Sans
    #   Bold,Noto Sans Arabic Condensed Bold` | `Amazon Ember Bold,Noto Sans
    #   Bold,Noto Sans Arabic Bold` | `Amazon Ember Regular Italic,Noto Sans
    #   Italic,Noto Sans Arabic Regular` | `Amazon Ember Condensed RC
    #   Regular,Noto Sans Regular,Noto Sans Arabic Condensed Regular` |
    #   `Amazon Ember Medium,Noto Sans Medium,Noto Sans Arabic Medium`
    #
    # **Note:**
    #
    # The fonts used by the Open Data map styles are combined fonts that use
    # `Amazon Ember` for most glyphs but `Noto Sans` for glyphs unsupported
    # by `Amazon Ember`.
    member font_stack : ::String, "FontStack", ignore_serialize: true, required: true, http: {location: :label, wire: "FontStack"}

    # **Required.**
    # A Unicode range of characters to download glyphs for. Each response
    # will contain 256 characters. For example, 0–255 includes all
    # characters from range `U+0000` to `00FF`. Must be aligned to multiples
    # of 256.
    member font_unicode_range : ::String, "FontUnicodeRange", ignore_serialize: true, required: true, http: {location: :label, wire: "FontUnicodeRange"}

    # The optional [API
    # key](https://docs.aws.amazon.com/location/previous/developerguide/using-apikeys.html)
    # to authorize the request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " map_name="
      @map_name.inspect(io)
      io << ", font_stack="
      @font_stack.inspect(io)
      io << ", font_unicode_range="
      @font_unicode_range.inspect(io)
      io << ", key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetMapGlyphsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The glyph, as binary blob.
    member blob : ::Bytes, "Blob", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # The map glyph content type. For example, `application/octet-stream`.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # The HTTP Cache-Control directive for the value.
    member cache_control : ::String, "CacheControl", ignore_serialize: true, http: {location: :header, wire: "Cache-Control"}

    define_shape_methods
  end

  class GetMapSpritesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The map resource associated with the sprite ﬁle.
    member map_name : ::String, "MapName", ignore_serialize: true, required: true, http: {location: :label, wire: "MapName"}

    # **Required.**
    # The name of the sprite ﬁle. Use the following ﬁle names for the
    # sprite sheet:
    #
    # - `sprites.png`
    # - `sprites@2x.png` for high pixel density displays
    #
    # For the JSON document containing image offsets. Use the following
    # ﬁle names:
    #
    # - `sprites.json`
    # - `sprites@2x.json` for high pixel density displays
    member file_name : ::String, "FileName", ignore_serialize: true, required: true, http: {location: :label, wire: "FileName"}

    # The optional [API
    # key](https://docs.aws.amazon.com/location/previous/developerguide/using-apikeys.html)
    # to authorize the request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " map_name="
      @map_name.inspect(io)
      io << ", file_name="
      @file_name.inspect(io)
      io << ", key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetMapSpritesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains the body of the sprite sheet or JSON offset ﬁle.
    member blob : ::Bytes, "Blob", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # The content type of the sprite sheet and offsets. For example, the
    # sprite sheet content type is `image/png`, and the sprite offset JSON
    # document is `application/json`.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # The HTTP Cache-Control directive for the value.
    member cache_control : ::String, "CacheControl", ignore_serialize: true, http: {location: :header, wire: "Cache-Control"}

    define_shape_methods
  end

  class GetMapStyleDescriptorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The map resource to retrieve the style descriptor from.
    member map_name : ::String, "MapName", ignore_serialize: true, required: true, http: {location: :label, wire: "MapName"}

    # The optional [API
    # key](https://docs.aws.amazon.com/location/previous/developerguide/using-apikeys.html)
    # to authorize the request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " map_name="
      @map_name.inspect(io)
      io << ", key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetMapStyleDescriptorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains the body of the style descriptor.
    member blob : ::Bytes, "Blob", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # The style descriptor's content type. For example, `application/json`.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # The HTTP Cache-Control directive for the value.
    member cache_control : ::String, "CacheControl", ignore_serialize: true, http: {location: :header, wire: "Cache-Control"}

    define_shape_methods
  end

  class GetMapTileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The map resource to retrieve the map tiles from.
    member map_name : ::String, "MapName", ignore_serialize: true, required: true, http: {location: :label, wire: "MapName"}

    # **Required.**
    # The zoom value for the map tile.
    member z : ::String, "Z", ignore_serialize: true, required: true, http: {location: :label, wire: "Z"}

    # **Required.**
    # The X axis value for the map tile.
    member x : ::String, "X", ignore_serialize: true, required: true, http: {location: :label, wire: "X"}

    # **Required.**
    # The Y axis value for the map tile.
    member y : ::String, "Y", ignore_serialize: true, required: true, http: {location: :label, wire: "Y"}

    # The optional [API
    # key](https://docs.aws.amazon.com/location/previous/developerguide/using-apikeys.html)
    # to authorize the request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " map_name="
      @map_name.inspect(io)
      io << ", z="
      io << "[REDACTED]"
      io << ", x="
      io << "[REDACTED]"
      io << ", y="
      io << "[REDACTED]"
      io << ", key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetMapTileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains Mapbox Vector Tile (MVT) data.
    member blob : ::Bytes, "Blob", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # The map tile's content type. For example,
    # `application/vnd.mapbox-vector-tile`.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # The HTTP Cache-Control directive for the value.
    member cache_control : ::String, "CacheControl", ignore_serialize: true, http: {location: :header, wire: "Cache-Control"}

    define_shape_methods
  end

  class GetPlaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the place index resource that you want to use for the
    # search.
    member index_name : ::String, "IndexName", ignore_serialize: true, required: true, http: {location: :label, wire: "IndexName"}

    # **Required.**
    # The identifier of the place to find.
    member place_id : ::String, "PlaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "PlaceId"}

    # The preferred language used to return results. The value must be a
    # valid [BCP 47](https://tools.ietf.org/search/bcp47) language tag, for
    # example, `en` for English.
    #
    # This setting affects the languages used in the results, but not the
    # results themselves. If no language is specified, or not supported for
    # a particular result, the partner automatically chooses a language for
    # the result.
    #
    # For an example, we'll use the Greek language. You search for a
    # location around Athens, Greece, with the `language` parameter set to
    # `en`. The `city` in the results will most likely be returned as
    # `Athens`.
    #
    # If you set the `language` parameter to `el`, for Greek, then the
    # `city` in the results will more likely be returned as `Αθήνα`.
    #
    # If the data provider does not have a value for Greek, the result will
    # be in a language that the provider does support.
    member language : ::String, "Language", ignore_serialize: true, http: {location: :query, wire: "language"}

    # The optional [API
    # key](https://docs.aws.amazon.com/location/previous/developerguide/using-apikeys.html)
    # to authorize the request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " index_name="
      @index_name.inspect(io)
      io << ", place_id="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ", key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetPlaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the result, such as its address and position.
    member place : AWS::Location::Place, "Place", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The inferred state of the device, given the provided position, IP
  # address, cellular signals, and Wi-Fi- access points.
  class InferredState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates if a proxy was used.
    member proxy_detected : ::Bool, "ProxyDetected", required: true

    # The device position inferred by the provided position, IP address,
    # cellular signals, and Wi-Fi- access points.
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # The level of certainty of the inferred position.
    member accuracy : AWS::Location::PositionalAccuracy, "Accuracy"

    # The distance between the inferred position and the device's
    # self-reported position.
    member deviation_distance : ::Float64, "DeviationDistance", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " proxy_detected="
      @proxy_detected.inspect(io)
      io << ", position="
      io << "[REDACTED]"
      io << ", accuracy="
      io << "[REDACTED]"
      io << ", deviation_distance="
      @deviation_distance.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Location::IntendedUse, IntendedUse,
    {Singleuse, "SingleUse", "Indicates that results of the operation are for single use, e.g.,\ndisplaying results on a map or presenting options to users."},
    {Storage, "Storage", "Indicates that results of the operation may be stored locally."},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request has failed to process because of an unknown server error,
  # exception, or failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Location::JobAction, JobAction,
    {ValidateAddress, "ValidateAddress", "The job will perform address validation over the job's input."},
  )

  # Additional options for configuring job action parameters.
  class JobActionOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Options specific to address validation jobs.
    member validate_address : AWS::Location::ValidateAddressActionOptions, "ValidateAddress"

    define_shape_methods
  end

  # Error information for failed jobs.
  class JobError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Error code indicating the type of error that occurred.
    member code : (AWS::Location::JobErrorCode | ::String), "Code", converter: AWS::Location::Converters::JobErrorCode, required: true

    # Error messages providing details about the failure.
    member messages : ::Array(::String), "Messages"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Location::JobErrorCode, JobErrorCode,
    {ValidationError, "ValidationError", ""},
    {InternalServerError, "InternalServerError", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Location::JobInputFormat, JobInputFormat,
    {Parquet, "Parquet", ""},
  )

  # Configuration for input data location and format.
  #
  # **Note:**
  #
  # Input files have a limitation of 10gb per file, and 1gb per Parquet
  # row-group within the file.
  class JobInputOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # S3 ARN or URI where input files are stored.
    #
    # **Note:**
    #
    # The Amazon S3 bucket must be created in the same Amazon Web Services
    # region where you plan to run your job.
    member location : ::String, "Location", required: true

    # **Required.**
    # Input data format. Currently only `Parquet` is supported.
    #
    # **Note:**
    #
    # Input files have a limitation of 10gb per file, and 1gb per Parquet
    # row-group within the file.
    member format : (AWS::Location::JobInputFormat | ::String), "Format", converter: AWS::Location::Converters::JobInputFormat, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Location::JobOutputFormat, JobOutputFormat,
    {Parquet, "Parquet", ""},
  )

  # Configuration for output data location and format.
  class JobOutputOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Output data format. Currently only "Parquet" is supported.
    member format : (AWS::Location::JobOutputFormat | ::String), "Format", converter: AWS::Location::Converters::JobOutputFormat, required: true

    # **Required.**
    # S3 ARN or URI where output files will be written.
    #
    # **Note:**
    #
    # The Amazon S3 bucket must exist in the same Amazon Web Services region
    # where you plan to run your job.
    member location : ::String, "Location", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Location::JobStatus, JobStatus,
    {Pending, "Pending", "The job has not yet started."},
    {Running, "Running", "The job is currently running."},
    {Completed, "Completed", "The job has processed all records and is complete."},
    {Failed, "Failed", "The job has failed to process all records."},
    {Cancelling, "Cancelling", "The job is being cancelled."},
    {Cancelled, "Cancelled", "The job has been cancelled and cannot be resumed."},
  )

  # Criteria for filtering jobs.
  class JobsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter by job status.
    member job_status : (AWS::Location::JobStatus | ::String), "JobStatus", converter: AWS::Location::Converters::JobStatus

    define_shape_methods
  end

  # Contains the calculated route's details for each path between a pair of
  # positions. The number of legs returned corresponds to one fewer than the
  # total number of positions in the request.
  #
  # For example, a route with a departure position and destination position
  # returns one leg with the positions [snapped to a nearby
  # road](https://docs.aws.amazon.com/location/previous/developerguide/snap-to-nearby-road.html):
  #
  # - The `StartPosition` is the departure position.
  # - The `EndPosition` is the destination position.
  #
  # A route with a waypoint between the departure and destination position
  # returns two legs with the positions snapped to a nearby road:
  #
  # - Leg 1: The `StartPosition` is the departure position . The
  #   `EndPosition` is the waypoint positon.
  # - Leg 2: The `StartPosition` is the waypoint position. The `EndPosition`
  #   is the destination position.
  class Leg
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The starting position of the leg. Follows the format
    # `[longitude,latitude]`.
    #
    # **Note:**
    #
    # If the `StartPosition` isn't located on a road, it's [snapped to a
    # nearby
    # road](https://docs.aws.amazon.com/location/previous/developerguide/snap-to-nearby-road.html).
    member start_position : ::Array(::Float64), "StartPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # **Required.**
    # The terminating position of the leg. Follows the format
    # `[longitude,latitude]`.
    #
    # **Note:**
    #
    # If the `EndPosition` isn't located on a road, it's [snapped to a
    # nearby
    # road](https://docs.aws.amazon.com/location/previous/developerguide/nap-to-nearby-road.html).
    member end_position : ::Array(::Float64), "EndPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # **Required.**
    # The distance between the leg's `StartPosition` and `EndPosition` along
    # a calculated route.
    #
    # - The default measurement is `Kilometers` unless the request specifies
    #   a `DistanceUnit` of `Miles`.
    member distance : ::Float64, "Distance", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The estimated travel time between the leg's `StartPosition` and
    # `EndPosition`. The travel mode and departure time that you specify in
    # the request determines the calculated time.
    member duration_seconds : ::Float64, "DurationSeconds", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Contains a list of steps, which represent subsections of a leg. Each
    # step provides instructions for how to move to the next step in the leg
    # such as the step's start position, end position, travel distance,
    # travel duration, and geometry offset.
    member steps : ::Array(AWS::Location::Step), "Steps", required: true

    # Contains the calculated route's path as a linestring geometry.
    member geometry : AWS::Location::LegGeometry, "Geometry"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " start_position="
      io << "[REDACTED]"
      io << ", end_position="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", duration_seconds="
      io << "[REDACTED]"
      io << ", steps="
      io << "[REDACTED]"
      io << ", geometry="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the geometry details for each path between a pair of positions.
  # Used in plotting a route leg on a map.
  class LegGeometry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An ordered list of positions used to plot a route on a map.
    #
    # The first position is closest to the start position for the leg, and
    # the last position is the closest to the end position for the leg.
    #
    # - For example, `[[-123.117, 49.284],[-123.115, 49.285],[-123.115,
    #   49.285]]`
    member line_string : ::Array(::Array(::Float64)), "LineString", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter))

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " line_string="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListDevicePositionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tracker resource containing the requested devices.
    member tracker_name : ::String, "TrackerName", ignore_serialize: true, required: true, http: {location: :label, wire: "TrackerName"}

    # An optional limit for the number of entries returned in a single call.
    #
    # Default value: `100`
    member max_results : ::Int32, "MaxResults"

    # The pagination token specifying which page of results to return in the
    # response. If no token is provided, the default page is the first page.
    #
    # Default value: `null`
    member next_token : ::String, "NextToken"

    # The geometry used to filter device positions.
    member filter_geometry : AWS::Location::TrackingFilterGeometry, "FilterGeometry"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tracker_name="
      @tracker_name.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", filter_geometry="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListDevicePositionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about each device's last known position.
    member entries : ::Array(AWS::Location::ListDevicePositionsResponseEntry), "Entries", required: true

    # A pagination token indicating there are additional pages available.
    # You can use the token in a following request to fetch the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Contains the tracker resource details.
  class ListDevicePositionsResponseEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the device for this position.
    member device_id : ::String, "DeviceId", required: true

    # **Required.**
    # The timestamp at which the device position was determined. Uses [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member sample_time : ::Time, "SampleTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The last known device position. Empty if no positions currently
    # stored.
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # The accuracy of the device position.
    member accuracy : AWS::Location::PositionalAccuracy, "Accuracy"

    # The properties associated with the position.
    member position_properties : ::Hash(::String, ::String), "PositionProperties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device_id="
      @device_id.inspect(io)
      io << ", sample_time="
      io << "[REDACTED]"
      io << ", position="
      io << "[REDACTED]"
      io << ", accuracy="
      io << "[REDACTED]"
      io << ", position_properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListGeofenceCollectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional limit for the number of resources returned in a single
    # call.
    #
    # Default value: `100`
    member max_results : ::Int32, "MaxResults"

    # The pagination token specifying which page of results to return in the
    # response. If no token is provided, the default page is the first page.
    #
    # Default value: `null`
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGeofenceCollectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Lists the geofence collections that exist in your Amazon Web Services
    # account.
    member entries : ::Array(AWS::Location::ListGeofenceCollectionsResponseEntry), "Entries", required: true

    # A pagination token indicating there are additional pages available.
    # You can use the token in a following request to fetch the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Contains the geofence collection details.
  #
  # **Note:**
  #
  # The returned geometry will always match the geometry format used when
  # the geofence was created.
  class ListGeofenceCollectionsResponseEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the geofence collection.
    member collection_name : ::String, "CollectionName", required: true

    # **Required.**
    # The description for the geofence collection
    member description : ::String, "Description", required: true

    # **Required.**
    # The timestamp for when the geofence collection was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Specifies a timestamp for when the resource was last updated in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Deprecated since 2022-02-01.** Deprecated. Always returns
    # RequestBasedUsage.
    #
    # No longer used. Always returns `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    # **Deprecated since 2022-02-01.** Deprecated. Unused.
    #
    # No longer used. Always returns an empty string.
    member pricing_plan_data_source : ::String, "PricingPlanDataSource"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " collection_name="
      @collection_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ", update_time="
      io << "[REDACTED]"
      io << ", pricing_plan="
      @pricing_plan.inspect(io)
      io << ", pricing_plan_data_source="
      @pricing_plan_data_source.inspect(io)
      io << ">"
    end
  end

  # Contains a list of geofences stored in a given geofence collection.
  #
  # **Note:**
  #
  # The returned geometry will always match the geometry format used when
  # the geofence was created.
  class ListGeofenceResponseEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The geofence identifier.
    member geofence_id : ::String, "GeofenceId", required: true

    # **Required.**
    # Contains the geofence geometry details describing the position of the
    # geofence. Can be a circle, a polygon, or a multipolygon.
    member geometry : AWS::Location::GeofenceGeometry, "Geometry", required: true

    # **Required.**
    # Identifies the state of the geofence. A geofence will hold one of the
    # following states:
    #
    # - `ACTIVE` — The geofence has been indexed by the system.
    # - `PENDING` — The geofence is being processed by the system.
    # - `FAILED` — The geofence failed to be indexed by the system.
    # - `DELETED` — The geofence has been deleted from the system index.
    # - `DELETING` — The geofence is being deleted from the system index.
    member status : ::String, "Status", required: true

    # **Required.**
    # The timestamp for when the geofence was stored in a geofence
    # collection in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp for when the geofence was last updated in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # User defined properties of the geofence. A property is a key-value
    # pair stored with the geofence and added to any geofence event
    # triggered with that geofence.
    #
    # Format: `"key" : "value"`
    member geofence_properties : ::Hash(::String, ::String), "GeofenceProperties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " geofence_id="
      @geofence_id.inspect(io)
      io << ", geometry="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ", update_time="
      io << "[REDACTED]"
      io << ", geofence_properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListGeofencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the geofence collection storing the list of geofences.
    member collection_name : ::String, "CollectionName", ignore_serialize: true, required: true, http: {location: :label, wire: "CollectionName"}

    # The pagination token specifying which page of results to return in the
    # response. If no token is provided, the default page is the first page.
    #
    # Default value: `null`
    member next_token : ::String, "NextToken"

    # An optional limit for the number of geofences returned in a single
    # call.
    #
    # Default value: `100`
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListGeofencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains a list of geofences stored in the geofence collection.
    member entries : ::Array(AWS::Location::ListGeofenceResponseEntry), "Entries", required: true

    # A pagination token indicating there are additional pages available.
    # You can use the token in a following request to fetch the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional structure containing criteria by which to filter job
    # results.
    member filter : AWS::Location::JobsFilter, "Filter"

    # Maximum number of jobs to return.
    member max_results : ::Int32, "MaxResults"

    # The pagination token specifying which page of results to return in the
    # response. If no token is provided, the default page is the first page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of jobs in your Amazon Web Services account.
    member entries : ::Array(AWS::Location::ListJobsResponseEntry), "Entries", required: true

    # Token for retrieving the next page (present if more results
    # available).
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Job summary information returned in list operations.
  class ListJobsResponseEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Action performed by the job.
    member action : (AWS::Location::JobAction | ::String), "Action", converter: AWS::Location::Converters::JobAction, required: true

    # **Required.**
    # Job creation time in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sss`.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # IAM role used for job execution.
    member execution_role_arn : ::String, "ExecutionRoleArn", required: true

    # **Required.**
    # Input configuration.
    member input_options : AWS::Location::JobInputOptions, "InputOptions", required: true

    # **Required.**
    # Unique job identifier.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # Amazon Resource Name (ARN) of the job.
    member job_arn : ::String, "JobArn", required: true

    # **Required.**
    # Output configuration.
    member output_options : AWS::Location::JobOutputOptions, "OutputOptions", required: true

    # **Required.**
    # Current job status.
    member status : (AWS::Location::JobStatus | ::String), "Status", converter: AWS::Location::Converters::JobStatus, required: true

    # **Required.**
    # Last update time in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sss`.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Additional options for configuring job action parameters.
    member action_options : AWS::Location::JobActionOptions, "ActionOptions"

    # Job completion time in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sss`. Only returned for jobs in a terminal
    # status: `Completed` | `Failed` | `Cancelled`.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    # Error information if the job failed.
    member error : AWS::Location::JobError, "Error"

    # Job name (if provided during creation).
    member name : ::String, "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action="
      @action.inspect(io)
      io << ", created_at="
      io << "[REDACTED]"
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", input_options="
      @input_options.inspect(io)
      io << ", job_id="
      @job_id.inspect(io)
      io << ", job_arn="
      @job_arn.inspect(io)
      io << ", output_options="
      @output_options.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", updated_at="
      io << "[REDACTED]"
      io << ", action_options="
      @action_options.inspect(io)
      io << ", ended_at="
      io << "[REDACTED]"
      io << ", error="
      @error.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  class ListKeysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional limit for the number of resources returned in a single
    # call.
    #
    # Default value: `100`
    member max_results : ::Int32, "MaxResults"

    # The pagination token specifying which page of results to return in the
    # response. If no token is provided, the default page is the first page.
    #
    # Default value: `null`
    member next_token : ::String, "NextToken"

    # Optionally filter the list to only `Active` or `Expired` API keys.
    member filter : AWS::Location::ApiKeyFilter, "Filter"

    define_shape_methods
  end

  class ListKeysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains API key resources in your Amazon Web Services account.
    # Details include API key name, allowed referers and timestamp for when
    # the API key will expire.
    member entries : ::Array(AWS::Location::ListKeysResponseEntry), "Entries", required: true

    # A pagination token indicating there are additional pages available.
    # You can use the token in a following request to fetch the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # An API key resource listed in your Amazon Web Services account.
  class ListKeysResponseEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the API key resource.
    member key_name : ::String, "KeyName", required: true

    # **Required.**
    # The timestamp for when the API key resource will expire, in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member expire_time : ::Time, "ExpireTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    member restrictions : AWS::Location::ApiKeyRestrictions, "Restrictions", required: true

    # **Required.**
    # The timestamp of when the API key was created, in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp of when the API key was last updated, in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The optional description for the API key resource.
    member description : ::String, "Description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_name="
      @key_name.inspect(io)
      io << ", expire_time="
      io << "[REDACTED]"
      io << ", restrictions="
      io << "[REDACTED]"
      io << ", create_time="
      io << "[REDACTED]"
      io << ", update_time="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ">"
    end
  end

  class ListMapsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional limit for the number of resources returned in a single
    # call.
    #
    # Default value: `100`
    member max_results : ::Int32, "MaxResults"

    # The pagination token specifying which page of results to return in the
    # response. If no token is provided, the default page is the first page.
    #
    # Default value: `null`
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMapsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains a list of maps in your Amazon Web Services account
    member entries : ::Array(AWS::Location::ListMapsResponseEntry), "Entries", required: true

    # A pagination token indicating there are additional pages available.
    # You can use the token in a following request to fetch the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Contains details of an existing map resource in your Amazon Web Services
  # account.
  class ListMapsResponseEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the associated map resource.
    member map_name : ::String, "MapName", required: true

    # **Required.**
    # The description for the map resource.
    member description : ::String, "Description", required: true

    # **Required.**
    # Specifies the data provider for the associated map tiles.
    member data_source : ::String, "DataSource", required: true

    # **Required.**
    # The timestamp for when the map resource was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp for when the map resource was last updated in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Deprecated since 2022-02-01.** Deprecated. Always returns
    # RequestBasedUsage.
    #
    # No longer used. Always returns `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " map_name="
      @map_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", data_source="
      @data_source.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ", update_time="
      io << "[REDACTED]"
      io << ", pricing_plan="
      @pricing_plan.inspect(io)
      io << ">"
    end
  end

  class ListPlaceIndexesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional limit for the maximum number of results returned in a
    # single call.
    #
    # Default value: `100`
    member max_results : ::Int32, "MaxResults"

    # The pagination token specifying which page of results to return in the
    # response. If no token is provided, the default page is the first page.
    #
    # Default value: `null`
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPlaceIndexesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Lists the place index resources that exist in your Amazon Web Services
    # account
    member entries : ::Array(AWS::Location::ListPlaceIndexesResponseEntry), "Entries", required: true

    # A pagination token indicating that there are additional pages
    # available. You can use the token in a new request to fetch the next
    # page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # A place index resource listed in your Amazon Web Services account.
  class ListPlaceIndexesResponseEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the place index resource.
    member index_name : ::String, "IndexName", required: true

    # **Required.**
    # The optional description for the place index resource.
    member description : ::String, "Description", required: true

    # **Required.**
    # The data provider of geospatial data. Values can be one of the
    # following:
    #
    # - `Esri`
    # - `Grab`
    # - `Here`
    #
    # For more information about data providers, see [Amazon Location
    # Service data
    # providers](https://docs.aws.amazon.com/location/previous/developerguide/what-is-data-provider.html).
    member data_source : ::String, "DataSource", required: true

    # **Required.**
    # The timestamp for when the place index resource was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp for when the place index resource was last updated in
    # [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html)
    # format: `YYYY-MM-DDThh:mm:ss.sssZ`.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Deprecated since 2022-02-01.** Deprecated. Always returns
    # RequestBasedUsage.
    #
    # No longer used. Always returns `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " index_name="
      @index_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", data_source="
      @data_source.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ", update_time="
      io << "[REDACTED]"
      io << ", pricing_plan="
      @pricing_plan.inspect(io)
      io << ">"
    end
  end

  class ListRouteCalculatorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional maximum number of results returned in a single call.
    #
    # Default Value: `100`
    member max_results : ::Int32, "MaxResults"

    # The pagination token specifying which page of results to return in the
    # response. If no token is provided, the default page is the first page.
    #
    # Default Value: `null`
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRouteCalculatorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Lists the route calculator resources that exist in your Amazon Web
    # Services account
    member entries : ::Array(AWS::Location::ListRouteCalculatorsResponseEntry), "Entries", required: true

    # A pagination token indicating there are additional pages available.
    # You can use the token in a subsequent request to fetch the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # A route calculator resource listed in your Amazon Web Services account.
  class ListRouteCalculatorsResponseEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the route calculator resource.
    member calculator_name : ::String, "CalculatorName", required: true

    # **Required.**
    # The optional description of the route calculator resource.
    member description : ::String, "Description", required: true

    # **Required.**
    # The data provider of traffic and road network data. Indicates one of
    # the available providers:
    #
    # - `Esri`
    # - `Grab`
    # - `Here`
    #
    # For more information about data providers, see [Amazon Location
    # Service data
    # providers](https://docs.aws.amazon.com/location/previous/developerguide/what-is-data-provider.html).
    member data_source : ::String, "DataSource", required: true

    # **Required.**
    # The timestamp when the route calculator resource was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    #
    # - For example, `2020–07-2T12:15:20.000Z+01:00`
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the route calculator resource was last updated in
    # [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html)
    # format: `YYYY-MM-DDThh:mm:ss.sssZ`.
    #
    # - For example, `2020–07-2T12:15:20.000Z+01:00`
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Deprecated since 2022-02-01.** Deprecated. Always returns
    # RequestBasedUsage.
    #
    # Always returns `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " calculator_name="
      @calculator_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", data_source="
      @data_source.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ", update_time="
      io << "[REDACTED]"
      io << ", pricing_plan="
      @pricing_plan.inspect(io)
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource whose tags you want to
    # retrieve.
    #
    # - Format example:
    #   `arn:aws:geo:region:account-id:resourcetype/ExampleResource`
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Tags that have been applied to the specified resource. Tags are mapped
    # from the tag key to the tag value: `"TagKey" : "TagValue"`.
    #
    # - Format example: `{"tag1" : "value1", "tag2" : "value2"}`
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class ListTrackerConsumersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tracker resource whose associated geofence collections you want to
    # list.
    member tracker_name : ::String, "TrackerName", ignore_serialize: true, required: true, http: {location: :label, wire: "TrackerName"}

    # An optional limit for the number of resources returned in a single
    # call.
    #
    # Default value: `100`
    member max_results : ::Int32, "MaxResults"

    # The pagination token specifying which page of results to return in the
    # response. If no token is provided, the default page is the first page.
    #
    # Default value: `null`
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTrackerConsumersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains the list of geofence collection ARNs associated to the
    # tracker resource.
    member consumer_arns : ::Array(::String), "ConsumerArns", required: true

    # A pagination token indicating there are additional pages available.
    # You can use the token in a following request to fetch the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTrackersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional limit for the number of resources returned in a single
    # call.
    #
    # Default value: `100`
    member max_results : ::Int32, "MaxResults"

    # The pagination token specifying which page of results to return in the
    # response. If no token is provided, the default page is the first page.
    #
    # Default value: `null`
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTrackersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains tracker resources in your Amazon Web Services account.
    # Details include tracker name, description and timestamps for when the
    # tracker was created and last updated.
    member entries : ::Array(AWS::Location::ListTrackersResponseEntry), "Entries", required: true

    # A pagination token indicating there are additional pages available.
    # You can use the token in a following request to fetch the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Contains the tracker resource details.
  class ListTrackersResponseEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the tracker resource.
    member tracker_name : ::String, "TrackerName", required: true

    # **Required.**
    # The description for the tracker resource.
    member description : ::String, "Description", required: true

    # **Required.**
    # The timestamp for when the tracker resource was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp at which the device's position was determined. Uses [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Deprecated since 2022-02-01.** Deprecated. Always returns
    # RequestBasedUsage.
    #
    # Always returns `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    # **Deprecated since 2022-02-01.** Deprecated. Unused.
    #
    # No longer used. Always returns an empty string.
    member pricing_plan_data_source : ::String, "PricingPlanDataSource"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tracker_name="
      @tracker_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ", update_time="
      io << "[REDACTED]"
      io << ", pricing_plan="
      @pricing_plan.inspect(io)
      io << ", pricing_plan_data_source="
      @pricing_plan_data_source.inspect(io)
      io << ">"
    end
  end

  # Details about the Long-Term Evolution (LTE) network.
  class LteCellDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The E-UTRAN Cell Identifier (ECI).
    member cell_id : ::Int32, "CellId", default: 0, required: true

    # **Required.**
    # The Mobile Country Code (MCC).
    member mcc : ::Int32, "Mcc", required: true

    # **Required.**
    # The Mobile Network Code (MNC)
    member mnc : ::Int32, "Mnc", required: true

    # The LTE local identification information (local ID).
    member local_id : AWS::Location::LteLocalId, "LocalId"

    # The network measurements.
    member network_measurements : ::Array(AWS::Location::LteNetworkMeasurements), "NetworkMeasurements"

    # Timing Advance (TA).
    member timing_advance : ::Int32, "TimingAdvance"

    # Indicates whether the LTE object is capable of supporting NR (new
    # radio).
    member nr_capable : ::Bool, "NrCapable"

    # Signal power of the reference signal received, measured in
    # decibel-milliwatts (dBm).
    member rsrp : ::Int32, "Rsrp"

    # Signal quality of the reference Signal received, measured in decibels
    # (dB).
    member rsrq : ::Float32, "Rsrq", converter: AWS::JSON::Float32Converter

    # LTE Tracking Area Code (TAC).
    member tac : ::Int32, "Tac"

    define_shape_methods
  end

  # LTE local identification information (local ID).
  class LteLocalId
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # E-UTRA (Evolved Universal Terrestrial Radio Access) absolute radio
    # frequency channel number (EARFCN).
    member earfcn : ::Int32, "Earfcn", default: 0, required: true

    # **Required.**
    # Physical Cell ID (PCI).
    member pci : ::Int32, "Pci", default: 0, required: true

    define_shape_methods
  end

  # LTE network measurements.
  class LteNetworkMeasurements
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # E-UTRA (Evolved Universal Terrestrial Radio Access) absolute radio
    # frequency channel number (EARFCN).
    member earfcn : ::Int32, "Earfcn", default: 0, required: true

    # **Required.**
    # E-UTRAN Cell Identifier (ECI).
    member cell_id : ::Int32, "CellId", default: 0, required: true

    # **Required.**
    # Physical Cell ID (PCI).
    member pci : ::Int32, "Pci", default: 0, required: true

    # Signal power of the reference signal received, measured in dBm
    # (decibel-milliwatts).
    member rsrp : ::Int32, "Rsrp"

    # Signal quality of the reference Signal received, measured in decibels
    # (dB).
    member rsrq : ::Float32, "Rsrq", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Specifies the map tile style selected from an available provider.
  class MapConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the map style selected from an available data provider.
    #
    # Valid [Esri map
    # styles](https://docs.aws.amazon.com/location/previous/developerguide/esri.html):
    #
    # - `VectorEsriDarkGrayCanvas` – The Esri Dark Gray Canvas map style.
    #   A vector basemap with a dark gray, neutral background with minimal
    #   colors, labels, and features that's designed to draw attention to
    #   your thematic content.
    # - `RasterEsriImagery` – The Esri Imagery map style. A raster basemap
    #   that provides one meter or better satellite and aerial imagery in
    #   many parts of the world and lower resolution satellite imagery
    #   worldwide.
    # - `VectorEsriLightGrayCanvas` – The Esri Light Gray Canvas map
    #   style, which provides a detailed vector basemap with a light gray,
    #   neutral background style with minimal colors, labels, and features
    #   that's designed to draw attention to your thematic content.
    # - `VectorEsriTopographic` – The Esri Light map style, which provides
    #   a detailed vector basemap with a classic Esri map style.
    # - `VectorEsriStreets` – The Esri Street Map style, which provides a
    #   detailed vector basemap for the world symbolized with a classic Esri
    #   street map style. The vector tile layer is similar in content and
    #   style to the World Street Map raster map.
    # - `VectorEsriNavigation` – The Esri Navigation map style, which
    #   provides a detailed basemap for the world symbolized with a custom
    #   navigation map style that's designed for use during the day in
    #   mobile devices.
    #
    # Valid [HERE Technologies map
    # styles](https://docs.aws.amazon.com/location/previous/developerguide/HERE.html):
    #
    # - `VectorHereContrast` – The HERE Contrast (Berlin) map style is a
    #   high contrast detailed base map of the world that blends 3D and 2D
    #   rendering. The `VectorHereContrast` style has been renamed from
    #   `VectorHereBerlin`. `VectorHereBerlin` has been deprecated, but will
    #   continue to work in applications that use it.
    # - `VectorHereExplore` – A default HERE map style containing a
    #   neutral, global map and its features including roads, buildings,
    #   landmarks, and water features. It also now includes a fully designed
    #   map of Japan.
    # - `VectorHereExploreTruck` – A global map containing truck
    #   restrictions and attributes (e.g. width / height / HAZMAT)
    #   symbolized with highlighted segments and icons on top of HERE
    #   Explore to support use cases within transport and logistics.
    # - `RasterHereExploreSatellite` – A global map containing high
    #   resolution satellite imagery.
    # - `HybridHereExploreSatellite` – A global map displaying the road
    #   network, street names, and city labels over satellite imagery. This
    #   style will automatically retrieve both raster and vector tiles, and
    #   your charges will be based on total tiles retrieved. Hybrid styles
    #   use both vector and raster tiles when rendering the map that you
    #   see. This means that more tiles are retrieved than when using either
    #   vector or raster tiles alone. Your charges will include all tiles
    #   retrieved.
    #
    # Valid [GrabMaps map
    # styles](https://docs.aws.amazon.com/location/previous/developerguide/grab.html):
    #
    # - `VectorGrabStandardLight` – The Grab Standard Light map style
    #   provides a basemap with detailed land use coloring, area names,
    #   roads, landmarks, and points of interest covering Southeast Asia.
    # - `VectorGrabStandardDark` – The Grab Standard Dark map style
    #   provides a dark variation of the standard basemap covering Southeast
    #   Asia.
    #
    # **Note:**
    #
    # Grab provides maps only for countries in Southeast Asia, and is only
    # available in the Asia Pacific (Singapore) Region (`ap-southeast-1`).
    # For more information, see [GrabMaps countries and area
    # covered](https://docs.aws.amazon.com/location/previous/developerguide/grab.html#grab-coverage-area).
    #
    # Valid [Open Data map
    # styles](https://docs.aws.amazon.com/location/previous/developerguide/open-data.html):
    #
    # - `VectorOpenDataStandardLight` – The Open Data Standard Light map
    #   style provides a detailed basemap for the world suitable for website
    #   and mobile application use. The map includes highways major roads,
    #   minor roads, railways, water features, cities, parks, landmarks,
    #   building footprints, and administrative boundaries.
    # - `VectorOpenDataStandardDark` – Open Data Standard Dark is a
    #   dark-themed map style that provides a detailed basemap for the world
    #   suitable for website and mobile application use. The map includes
    #   highways major roads, minor roads, railways, water features, cities,
    #   parks, landmarks, building footprints, and administrative
    #   boundaries.
    # - `VectorOpenDataVisualizationLight` – The Open Data Visualization
    #   Light map style is a light-themed style with muted colors and fewer
    #   features that aids in understanding overlaid data.
    # - `VectorOpenDataVisualizationDark` – The Open Data Visualization
    #   Dark map style is a dark-themed style with muted colors and fewer
    #   features that aids in understanding overlaid data.
    member style : ::String, "Style", required: true

    # Specifies the political view for the style. Leave unset to not use a
    # political view, or, for styles that support specific political views,
    # you can choose a view, such as `IND` for the Indian view.
    #
    # Default is unset.
    #
    # **Note:**
    #
    # Not all map resources or styles support political view styles. See
    # [Political
    # views](https://docs.aws.amazon.com/location/previous/developerguide/map-concepts.html#political-views)
    # for more information.
    member political_view : ::String, "PoliticalView"

    # Specifies the custom layers for the style. Leave unset to not enable
    # any custom layer, or, for styles that support custom layers, you can
    # enable layer(s), such as POI layer for the VectorEsriNavigation style.
    # Default is `unset`.
    #
    # **Note:**
    #
    # Not all map resources or styles support custom layers. See Custom
    # Layers for more information.
    member custom_layers : ::Array(::String), "CustomLayers"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " style="
      @style.inspect(io)
      io << ", political_view="
      io << "[REDACTED]"
      io << ", custom_layers="
      @custom_layers.inspect(io)
      io << ">"
    end
  end

  # Specifies the political view for the style.
  class MapConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the political view for the style. Set to an empty string to
    # not use a political view, or, for styles that support specific
    # political views, you can choose a view, such as `IND` for the Indian
    # view.
    #
    # **Note:**
    #
    # Not all map resources or styles support political view styles. See
    # [Political
    # views](https://docs.aws.amazon.com/location/previous/developerguide/map-concepts.html#political-views)
    # for more information.
    member political_view : ::String, "PoliticalView"

    # Specifies the custom layers for the style. Leave unset to not enable
    # any custom layer, or, for styles that support custom layers, you can
    # enable layer(s), such as POI layer for the VectorEsriNavigation style.
    # Default is `unset`.
    #
    # **Note:**
    #
    # Not all map resources or styles support custom layers. See Custom
    # Layers for more information.
    member custom_layers : ::Array(::String), "CustomLayers"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " political_view="
      io << "[REDACTED]"
      io << ", custom_layers="
      @custom_layers.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Location::OptimizationMode, OptimizationMode,
    {Fastestroute, "FastestRoute", ""},
    {Shortestroute, "ShortestRoute", ""},
  )

  # Contains details about addresses or points of interest that match the
  # search criteria.
  #
  # Not all details are included with all responses. Some details may only
  # be returned by specific data partners.
  class Place
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member geometry : AWS::Location::PlaceGeometry, "Geometry", required: true

    # The full name and address of the point of interest such as a city,
    # region, or country. For example, `123 Any Street, Any Town, USA`.
    member label : ::String, "Label"

    # The numerical portion of an address, such as a building number.
    member address_number : ::String, "AddressNumber"

    # The name for a street or a road to identify a location. For example,
    # `Main Street`.
    member street : ::String, "Street"

    # The name of a community district. For example, `Downtown`.
    member neighborhood : ::String, "Neighborhood"

    # A name for a local area, such as a city or town name. For example,
    # `Toronto`.
    member municipality : ::String, "Municipality"

    # A county, or an area that's part of a larger region. For example,
    # `Metro Vancouver`.
    member sub_region : ::String, "SubRegion"

    # A name for an area or geographical division, such as a province or
    # state name. For example, `British Columbia`.
    member region : ::String, "Region"

    # A country/region specified using [ISO
    # 3166](https://www.iso.org/iso-3166-country-codes.html) 3-digit
    # country/region code. For example, `CAN`.
    member country : ::String, "Country"

    # A group of numbers and letters in a country-specific format, which
    # accompanies the address for the purpose of identifying a location.
    member postal_code : ::String, "PostalCode"

    # `True` if the result is interpolated from other known places.
    #
    # `False` if the Place is a known place.
    #
    # Not returned when the partner does not provide the information.
    #
    # For example, returns `False` for an address location that is found in
    # the partner data, but returns `True` if an address does not exist in
    # the partner data and its location is calculated by interpolating
    # between other known addresses.
    member interpolated : ::Bool, "Interpolated"

    # The time zone in which the `Place` is located. Returned only when
    # using HERE or Grab as the selected partner.
    member time_zone : AWS::Location::TimeZone, "TimeZone"

    # For addresses with a `UnitNumber`, the type of unit. For example,
    # `Apartment`.
    #
    # **Note:**
    #
    # Returned only for a place index that uses Esri as a data provider.
    member unit_type : ::String, "UnitType"

    # For addresses with multiple units, the unit identifier. Can include
    # numbers and letters, for example `3B` or `Unit 123`.
    #
    # **Note:**
    #
    # Returned only for a place index that uses Esri or Grab as a data
    # provider. Is not returned for `SearchPlaceIndexForPosition`.
    member unit_number : ::String, "UnitNumber"

    # The Amazon Location categories that describe this Place.
    #
    # For more information about using categories, including a list of
    # Amazon Location categories, see [Categories and
    # filtering](https://docs.aws.amazon.com/location/previous/developerguide/category-filtering.html),
    # in the *Amazon Location Service developer guide*.
    member categories : ::Array(::String), "Categories"

    # Categories from the data provider that describe the Place that are not
    # mapped to any Amazon Location categories.
    member supplemental_categories : ::Array(::String), "SupplementalCategories"

    # An area that's part of a larger municipality. For example,
    # `Blissville` is a submunicipality in the Queen County in New York.
    #
    # **Note:**
    #
    # This property supported by Esri and OpenData. The Esri property is
    # `district`, and the OpenData property is `borough`.
    member sub_municipality : ::String, "SubMunicipality"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " geometry="
      io << "[REDACTED]"
      io << ", label="
      io << "[REDACTED]"
      io << ", address_number="
      io << "[REDACTED]"
      io << ", street="
      io << "[REDACTED]"
      io << ", neighborhood="
      io << "[REDACTED]"
      io << ", municipality="
      io << "[REDACTED]"
      io << ", sub_region="
      io << "[REDACTED]"
      io << ", region="
      io << "[REDACTED]"
      io << ", country="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ", interpolated="
      io << "[REDACTED]"
      io << ", time_zone="
      io << "[REDACTED]"
      io << ", unit_type="
      io << "[REDACTED]"
      io << ", unit_number="
      io << "[REDACTED]"
      io << ", categories="
      io << "[REDACTED]"
      io << ", supplemental_categories="
      io << "[REDACTED]"
      io << ", sub_municipality="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Places uses a point geometry to specify a location or a Place.
  class PlaceGeometry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A single point geometry specifies a location for a Place using [WGS
    # 84](https://gisgeography.com/wgs84-world-geodetic-system/)
    # coordinates:
    #
    # - *x* — Specifies the x coordinate or longitude.
    # - *y* — Specifies the y coordinate or latitude.
    member point : ::Array(::Float64), "Point", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " point="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Location::PositionFiltering, PositionFiltering,
    {Timebased, "TimeBased", "Filters device position updates according to their sample time"},
    {Distancebased, "DistanceBased", "Filters device position updates according to the distance between them"},
    {Accuracybased, "AccuracyBased", "Filters device position updates according to their accuracy"},
  )

  # Defines the level of certainty of the position.
  class PositionalAccuracy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Estimated maximum distance, in meters, between the measured position
    # and the true position of a device, along the Earth's surface.
    member horizontal : ::Float64, "Horizontal", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " horizontal="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Location::PricingPlan, PricingPlan,
    {Requestbasedusage, "RequestBasedUsage", "This pricing plan should be used for request based billing."},
    {Mobileassettracking, "MobileAssetTracking", "This pricing plan must be picked for mobile asset tracking use cases."},
    {Mobileassetmanagement, "MobileAssetManagement", "This pricing plan must be picked for mobile asset management use cases"},
  )

  class PutGeofenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The geofence collection to store the geofence in.
    member collection_name : ::String, "CollectionName", ignore_serialize: true, required: true, http: {location: :label, wire: "CollectionName"}

    # **Required.**
    # An identifier for the geofence. For example, `ExampleGeofence-1`.
    member geofence_id : ::String, "GeofenceId", ignore_serialize: true, required: true, http: {location: :label, wire: "GeofenceId"}

    # **Required.**
    # Contains the details to specify the position of the geofence. Can be a
    # circle, a polygon, or a multipolygon. `Polygon` and `MultiPolygon`
    # geometries can be defined using their respective parameters, or
    # encoded in Geobuf format using the `Geobuf` parameter. Including
    # multiple geometry types in the same request will return a validation
    # error.
    #
    # **Note:**
    #
    # The geofence `Polygon` and `MultiPolygon` formats support a maximum of
    # 1,000 total vertices. The `Geobuf` format supports a maximum of
    # 100,000 vertices.
    member geometry : AWS::Location::GeofenceGeometry, "Geometry", required: true

    # Associates one of more properties with the geofence. A property is a
    # key-value pair stored with the geofence and added to any geofence
    # event triggered with that geofence.
    #
    # Format: `"key" : "value"`
    member geofence_properties : ::Hash(::String, ::String), "GeofenceProperties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " collection_name="
      @collection_name.inspect(io)
      io << ", geofence_id="
      @geofence_id.inspect(io)
      io << ", geometry="
      io << "[REDACTED]"
      io << ", geofence_properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutGeofenceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The geofence identifier entered in the request.
    member geofence_id : ::String, "GeofenceId", required: true

    # **Required.**
    # The timestamp for when the geofence was created in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp for when the geofence was last updated in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " geofence_id="
      @geofence_id.inspect(io)
      io << ", create_time="
      io << "[REDACTED]"
      io << ", update_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The resource that you've entered was not found in your AWS account.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The result for the calculated route of one `DeparturePosition`
  # `DestinationPosition` pair.
  class RouteMatrixEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total distance of travel for the route.
    member distance : ::Float64, "Distance", converter: AWS::JSON::Float64Converter

    # The expected duration of travel for the route.
    member duration_seconds : ::Float64, "DurationSeconds", converter: AWS::JSON::Float64Converter

    # An error corresponding to the calculation of a route between the
    # `DeparturePosition` and `DestinationPosition`.
    member error : AWS::Location::RouteMatrixEntryError, "Error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " distance="
      io << "[REDACTED]"
      io << ", duration_seconds="
      io << "[REDACTED]"
      io << ", error="
      @error.inspect(io)
      io << ">"
    end
  end

  # An error corresponding to the calculation of a route between the
  # `DeparturePosition` and `DestinationPosition`.
  #
  # The error code can be one of the following:
  #
  # - `RouteNotFound` - Unable to find a valid route with the given
  #   parameters.
  #
  # - `RouteTooLong` - Route calculation went beyond the maximum size of a
  #   route and was terminated before completion.
  #
  # - `PositionsNotFound` - One or more of the input positions were not
  #   found on the route network.
  #
  # - `DestinationPositionNotFound` - The destination position was not found
  #   on the route network.
  #
  # - `DeparturePositionNotFound` - The departure position was not found on
  #   the route network.
  #
  # - `OtherValidationError` - The given inputs were not valid or a route
  #   was not found. More information is given in the error `Message`
  class RouteMatrixEntryError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of error which occurred for the route calculation.
    member code : (AWS::Location::RouteMatrixErrorCode | ::String), "Code", converter: AWS::Location::Converters::RouteMatrixErrorCode, required: true

    # A message about the error that occurred for the route calculation.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Location::RouteMatrixErrorCode, RouteMatrixErrorCode,
    {Routenotfound, "RouteNotFound", ""},
    {Routetoolong, "RouteTooLong", ""},
    {Positionsnotfound, "PositionsNotFound", ""},
    {Destinationpositionnotfound, "DestinationPositionNotFound", ""},
    {Departurepositionnotfound, "DeparturePositionNotFound", ""},
    {Othervalidationerror, "OtherValidationError", ""},
  )

  # Contains a search result from a position search query that is run on a
  # place index resource.
  class SearchForPositionResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the search result, such as its address and position.
    member place : AWS::Location::Place, "Place", required: true

    # **Required.**
    # The distance in meters of a great-circle arc between the query
    # position and the result.
    #
    # **Note:**
    #
    # A great-circle arc is the shortest path on a sphere, in this case the
    # Earth. This returns the shortest distance between two locations.
    member distance : ::Float64, "Distance", converter: AWS::JSON::Float64Converter, required: true

    # The unique identifier of the place. You can use this with the
    # `GetPlace` operation to find the place again later.
    #
    # **Note:**
    #
    # For `SearchPlaceIndexForPosition` operations, the `PlaceId` is
    # returned only by place indexes that use HERE or Grab as a data
    # provider.
    member place_id : ::String, "PlaceId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", place_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains a place suggestion resulting from a place suggestion query that
  # is run on a place index resource.
  class SearchForSuggestionsResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The text of the place suggestion, typically formatted as an address
    # string.
    member text : ::String, "Text", required: true

    # The unique identifier of the Place. You can use this with the
    # `GetPlace` operation to find the place again later, or to get full
    # information for the Place.
    #
    # The `GetPlace` request must use the same `PlaceIndex` resource as the
    # `SearchPlaceIndexForSuggestions` that generated the Place ID.
    #
    # **Note:**
    #
    # For `SearchPlaceIndexForSuggestions` operations, the `PlaceId` is
    # returned by place indexes that use Esri, Grab, or HERE as data
    # providers.
    member place_id : ::String, "PlaceId"

    # The Amazon Location categories that describe the Place.
    #
    # For more information about using categories, including a list of
    # Amazon Location categories, see [Categories and
    # filtering](https://docs.aws.amazon.com/location/previous/developerguide/category-filtering.html),
    # in the *Amazon Location Service developer guide*.
    member categories : ::Array(::String), "Categories"

    # Categories from the data provider that describe the Place that are not
    # mapped to any Amazon Location categories.
    member supplemental_categories : ::Array(::String), "SupplementalCategories"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", place_id="
      io << "[REDACTED]"
      io << ", categories="
      io << "[REDACTED]"
      io << ", supplemental_categories="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains a search result from a text search query that is run on a place
  # index resource.
  class SearchForTextResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the search result, such as its address and position.
    member place : AWS::Location::Place, "Place", required: true

    # The distance in meters of a great-circle arc between the bias position
    # specified and the result. `Distance` will be returned only if a bias
    # position was specified in the query.
    #
    # **Note:**
    #
    # A great-circle arc is the shortest path on a sphere, in this case the
    # Earth. This returns the shortest distance between two locations.
    member distance : ::Float64, "Distance", converter: AWS::JSON::Float64Converter

    # The relative confidence in the match for a result among the results
    # returned. For example, if more fields for an address match (including
    # house number, street, city, country/region, and postal code), the
    # relevance score is closer to 1.
    #
    # Returned only when the partner selected is Esri or Grab.
    member relevance : ::Float64, "Relevance", converter: AWS::JSON::Float64Converter

    # The unique identifier of the place. You can use this with the
    # `GetPlace` operation to find the place again later.
    #
    # **Note:**
    #
    # For `SearchPlaceIndexForText` operations, the `PlaceId` is returned
    # only by place indexes that use HERE or Grab as a data provider.
    member place_id : ::String, "PlaceId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " place="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", relevance="
      io << "[REDACTED]"
      io << ", place_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SearchPlaceIndexForPositionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the place index resource you want to use for the search.
    member index_name : ::String, "IndexName", ignore_serialize: true, required: true, http: {location: :label, wire: "IndexName"}

    # **Required.**
    # Specifies the longitude and latitude of the position to query.
    #
    # This parameter must contain a pair of numbers. The first number
    # represents the X coordinate, or longitude; the second number
    # represents the Y coordinate, or latitude.
    #
    # For example, `[-123.1174, 49.2847]` represents a position with
    # longitude `-123.1174` and latitude `49.2847`.
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # An optional parameter. The maximum number of results returned per
    # request.
    #
    # Default value: `50`
    member max_results : ::Int32, "MaxResults"

    # The preferred language used to return results. The value must be a
    # valid [BCP 47](https://tools.ietf.org/search/bcp47) language tag, for
    # example, `en` for English.
    #
    # This setting affects the languages used in the results, but not the
    # results themselves. If no language is specified, or not supported for
    # a particular result, the partner automatically chooses a language for
    # the result.
    #
    # For an example, we'll use the Greek language. You search for a
    # location around Athens, Greece, with the `language` parameter set to
    # `en`. The `city` in the results will most likely be returned as
    # `Athens`.
    #
    # If you set the `language` parameter to `el`, for Greek, then the
    # `city` in the results will more likely be returned as `Αθήνα`.
    #
    # If the data provider does not have a value for Greek, the result will
    # be in a language that the provider does support.
    member language : ::String, "Language"

    # The optional [API
    # key](https://docs.aws.amazon.com/location/previous/developerguide/using-apikeys.html)
    # to authorize the request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " index_name="
      @index_name.inspect(io)
      io << ", position="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SearchPlaceIndexForPositionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains a summary of the request. Echoes the input values for
    # `Position`, `Language`, `MaxResults`, and the `DataSource` of the
    # place index.
    member summary : AWS::Location::SearchPlaceIndexForPositionSummary, "Summary", required: true

    # **Required.**
    # Returns a list of Places closest to the specified position. Each
    # result contains additional information about the Places returned.
    member results : ::Array(AWS::Location::SearchForPositionResult), "Results", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " summary="
      io << "[REDACTED]"
      io << ", results="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A summary of the request sent by using `SearchPlaceIndexForPosition`.
  class SearchPlaceIndexForPositionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The position specified in the request.
    member position : ::Array(::Float64), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # **Required.**
    # The geospatial data provider attached to the place index resource
    # specified in the request. Values can be one of the following:
    #
    # - Esri
    # - Grab
    # - Here
    #
    # For more information about data providers, see [Amazon Location
    # Service data
    # providers](https://docs.aws.amazon.com/location/previous/developerguide/what-is-data-provider.html).
    member data_source : ::String, "DataSource", required: true

    # Contains the optional result count limit that is specified in the
    # request.
    #
    # Default value: `50`
    member max_results : ::Int32, "MaxResults"

    # The preferred language used to return results. Matches the language in
    # the request. The value is a valid [BCP
    # 47](https://tools.ietf.org/search/bcp47) language tag, for example,
    # `en` for English.
    member language : ::String, "Language"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " position="
      io << "[REDACTED]"
      io << ", data_source="
      @data_source.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ">"
    end
  end

  class SearchPlaceIndexForSuggestionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the place index resource you want to use for the search.
    member index_name : ::String, "IndexName", ignore_serialize: true, required: true, http: {location: :label, wire: "IndexName"}

    # **Required.**
    # The free-form partial text to use to generate place suggestions. For
    # example, `eiffel tow`.
    member text : ::String, "Text", required: true

    # An optional parameter that indicates a preference for place
    # suggestions that are closer to a specified position.
    #
    # If provided, this parameter must contain a pair of numbers. The first
    # number represents the X coordinate, or longitude; the second number
    # represents the Y coordinate, or latitude.
    #
    # For example, `[-123.1174, 49.2847]` represents the position with
    # longitude `-123.1174` and latitude `49.2847`.
    #
    # **Note:**
    #
    # `BiasPosition` and `FilterBBox` are mutually exclusive. Specifying
    # both options results in an error.
    member bias_position : ::Array(::Float64), "BiasPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # An optional parameter that limits the search results by returning only
    # suggestions within a specified bounding box.
    #
    # If provided, this parameter must contain a total of four consecutive
    # numbers in two pairs. The first pair of numbers represents the X and Y
    # coordinates (longitude and latitude, respectively) of the southwest
    # corner of the bounding box; the second pair of numbers represents the
    # X and Y coordinates (longitude and latitude, respectively) of the
    # northeast corner of the bounding box.
    #
    # For example, `[-12.7935, -37.4835, -12.0684, -36.9542]` represents a
    # bounding box where the southwest corner has longitude `-12.7935` and
    # latitude `-37.4835`, and the northeast corner has longitude `-12.0684`
    # and latitude `-36.9542`.
    #
    # **Note:**
    #
    # `FilterBBox` and `BiasPosition` are mutually exclusive. Specifying
    # both options results in an error.
    member filter_b_box : ::Array(::Float64), "FilterBBox", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # An optional parameter that limits the search results by returning only
    # suggestions within the provided list of countries.
    #
    # - Use the [ISO 3166](https://www.iso.org/iso-3166-country-codes.html)
    #   3-digit country code. For example, Australia uses three upper-case
    #   characters: `AUS`.
    member filter_countries : ::Array(::String), "FilterCountries"

    # An optional parameter. The maximum number of results returned per
    # request.
    #
    # The default: `5`
    member max_results : ::Int32, "MaxResults"

    # The preferred language used to return results. The value must be a
    # valid [BCP 47](https://tools.ietf.org/search/bcp47) language tag, for
    # example, `en` for English.
    #
    # This setting affects the languages used in the results. If no language
    # is specified, or not supported for a particular result, the partner
    # automatically chooses a language for the result.
    #
    # For an example, we'll use the Greek language. You search for `Athens,
    # Gr` to get suggestions with the `language` parameter set to `en`. The
    # results found will most likely be returned as `Athens, Greece`.
    #
    # If you set the `language` parameter to `el`, for Greek, then the
    # result found will more likely be returned as `Αθήνα,
    # Ελλάδα`.
    #
    # If the data provider does not have a value for Greek, the result will
    # be in a language that the provider does support.
    member language : ::String, "Language"

    # A list of one or more Amazon Location categories to filter the
    # returned places. If you include more than one category, the results
    # will include results that match *any* of the categories listed.
    #
    # For more information about using categories, including a list of
    # Amazon Location categories, see [Categories and
    # filtering](https://docs.aws.amazon.com/location/previous/developerguide/category-filtering.html),
    # in the *Amazon Location Service developer guide*.
    member filter_categories : ::Array(::String), "FilterCategories"

    # The optional [API
    # key](https://docs.aws.amazon.com/location/previous/developerguide/using-apikeys.html)
    # to authorize the request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " index_name="
      @index_name.inspect(io)
      io << ", text="
      io << "[REDACTED]"
      io << ", bias_position="
      io << "[REDACTED]"
      io << ", filter_b_box="
      io << "[REDACTED]"
      io << ", filter_countries="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", filter_categories="
      io << "[REDACTED]"
      io << ", key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SearchPlaceIndexForSuggestionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains a summary of the request. Echoes the input values for
    # `BiasPosition`, `FilterBBox`, `FilterCountries`, `Language`,
    # `MaxResults`, and `Text`. Also includes the `DataSource` of the place
    # index.
    member summary : AWS::Location::SearchPlaceIndexForSuggestionsSummary, "Summary", required: true

    # **Required.**
    # A list of place suggestions that best match the search text.
    member results : ::Array(AWS::Location::SearchForSuggestionsResult), "Results", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " summary="
      io << "[REDACTED]"
      io << ", results="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A summary of the request sent by using `SearchPlaceIndexForSuggestions`.
  class SearchPlaceIndexForSuggestionsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The free-form partial text input specified in the request.
    member text : ::String, "Text", required: true

    # **Required.**
    # The geospatial data provider attached to the place index resource
    # specified in the request. Values can be one of the following:
    #
    # - Esri
    # - Grab
    # - Here
    #
    # For more information about data providers, see [Amazon Location
    # Service data
    # providers](https://docs.aws.amazon.com/location/previous/developerguide/what-is-data-provider.html).
    member data_source : ::String, "DataSource", required: true

    # Contains the coordinates for the optional bias position specified in
    # the request.
    #
    # This parameter contains a pair of numbers. The first number represents
    # the X coordinate, or longitude; the second number represents the Y
    # coordinate, or latitude.
    #
    # For example, `[-123.1174, 49.2847]` represents the position with
    # longitude `-123.1174` and latitude `49.2847`.
    member bias_position : ::Array(::Float64), "BiasPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Contains the coordinates for the optional bounding box specified in
    # the request.
    member filter_b_box : ::Array(::Float64), "FilterBBox", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Contains the optional country filter specified in the request.
    member filter_countries : ::Array(::String), "FilterCountries"

    # Contains the optional result count limit specified in the request.
    member max_results : ::Int32, "MaxResults"

    # The preferred language used to return results. Matches the language in
    # the request. The value is a valid [BCP
    # 47](https://tools.ietf.org/search/bcp47) language tag, for example,
    # `en` for English.
    member language : ::String, "Language"

    # The optional category filter specified in the request.
    member filter_categories : ::Array(::String), "FilterCategories"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", data_source="
      @data_source.inspect(io)
      io << ", bias_position="
      io << "[REDACTED]"
      io << ", filter_b_box="
      io << "[REDACTED]"
      io << ", filter_countries="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", filter_categories="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SearchPlaceIndexForTextRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the place index resource you want to use for the search.
    member index_name : ::String, "IndexName", ignore_serialize: true, required: true, http: {location: :label, wire: "IndexName"}

    # **Required.**
    # The address, name, city, or region to be used in the search in
    # free-form text format. For example, `123 Any Street`.
    member text : ::String, "Text", required: true

    # An optional parameter that indicates a preference for places that are
    # closer to a specified position.
    #
    # If provided, this parameter must contain a pair of numbers. The first
    # number represents the X coordinate, or longitude; the second number
    # represents the Y coordinate, or latitude.
    #
    # For example, `[-123.1174, 49.2847]` represents the position with
    # longitude `-123.1174` and latitude `49.2847`.
    #
    # **Note:**
    #
    # `BiasPosition` and `FilterBBox` are mutually exclusive. Specifying
    # both options results in an error.
    member bias_position : ::Array(::Float64), "BiasPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # An optional parameter that limits the search results by returning only
    # places that are within the provided bounding box.
    #
    # If provided, this parameter must contain a total of four consecutive
    # numbers in two pairs. The first pair of numbers represents the X and Y
    # coordinates (longitude and latitude, respectively) of the southwest
    # corner of the bounding box; the second pair of numbers represents the
    # X and Y coordinates (longitude and latitude, respectively) of the
    # northeast corner of the bounding box.
    #
    # For example, `[-12.7935, -37.4835, -12.0684, -36.9542]` represents a
    # bounding box where the southwest corner has longitude `-12.7935` and
    # latitude `-37.4835`, and the northeast corner has longitude `-12.0684`
    # and latitude `-36.9542`.
    #
    # **Note:**
    #
    # `FilterBBox` and `BiasPosition` are mutually exclusive. Specifying
    # both options results in an error.
    member filter_b_box : ::Array(::Float64), "FilterBBox", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # An optional parameter that limits the search results by returning only
    # places that are in a specified list of countries.
    #
    # - Valid values include [ISO
    #   3166](https://www.iso.org/iso-3166-country-codes.html) 3-digit
    #   country codes. For example, Australia uses three upper-case
    #   characters: `AUS`.
    member filter_countries : ::Array(::String), "FilterCountries"

    # An optional parameter. The maximum number of results returned per
    # request.
    #
    # The default: `50`
    member max_results : ::Int32, "MaxResults"

    # The preferred language used to return results. The value must be a
    # valid [BCP 47](https://tools.ietf.org/search/bcp47) language tag, for
    # example, `en` for English.
    #
    # This setting affects the languages used in the results, but not the
    # results themselves. If no language is specified, or not supported for
    # a particular result, the partner automatically chooses a language for
    # the result.
    #
    # For an example, we'll use the Greek language. You search for `Athens,
    # Greece`, with the `language` parameter set to `en`. The result found
    # will most likely be returned as `Athens`.
    #
    # If you set the `language` parameter to `el`, for Greek, then the
    # result found will more likely be returned as `Αθήνα`.
    #
    # If the data provider does not have a value for Greek, the result will
    # be in a language that the provider does support.
    member language : ::String, "Language"

    # A list of one or more Amazon Location categories to filter the
    # returned places. If you include more than one category, the results
    # will include results that match *any* of the categories listed.
    #
    # For more information about using categories, including a list of
    # Amazon Location categories, see [Categories and
    # filtering](https://docs.aws.amazon.com/location/previous/developerguide/category-filtering.html),
    # in the *Amazon Location Service developer guide*.
    member filter_categories : ::Array(::String), "FilterCategories"

    # The optional [API
    # key](https://docs.aws.amazon.com/location/previous/developerguide/using-apikeys.html)
    # to authorize the request.
    member key : ::String, "Key", ignore_serialize: true, http: {location: :query, wire: "key"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " index_name="
      @index_name.inspect(io)
      io << ", text="
      io << "[REDACTED]"
      io << ", bias_position="
      io << "[REDACTED]"
      io << ", filter_b_box="
      io << "[REDACTED]"
      io << ", filter_countries="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", filter_categories="
      io << "[REDACTED]"
      io << ", key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SearchPlaceIndexForTextResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains a summary of the request. Echoes the input values for
    # `BiasPosition`, `FilterBBox`, `FilterCountries`, `Language`,
    # `MaxResults`, and `Text`. Also includes the `DataSource` of the place
    # index and the bounding box, `ResultBBox`, which surrounds the search
    # results.
    member summary : AWS::Location::SearchPlaceIndexForTextSummary, "Summary", required: true

    # **Required.**
    # A list of Places matching the input text. Each result contains
    # additional information about the specific point of interest.
    #
    # Not all response properties are included with all responses. Some
    # properties may only be returned by specific data partners.
    member results : ::Array(AWS::Location::SearchForTextResult), "Results", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " summary="
      io << "[REDACTED]"
      io << ", results="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A summary of the request sent by using `SearchPlaceIndexForText`.
  class SearchPlaceIndexForTextSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The search text specified in the request.
    member text : ::String, "Text", required: true

    # **Required.**
    # The geospatial data provider attached to the place index resource
    # specified in the request. Values can be one of the following:
    #
    # - Esri
    # - Grab
    # - Here
    #
    # For more information about data providers, see [Amazon Location
    # Service data
    # providers](https://docs.aws.amazon.com/location/previous/developerguide/what-is-data-provider.html).
    member data_source : ::String, "DataSource", required: true

    # Contains the coordinates for the optional bias position specified in
    # the request.
    #
    # This parameter contains a pair of numbers. The first number represents
    # the X coordinate, or longitude; the second number represents the Y
    # coordinate, or latitude.
    #
    # For example, `[-123.1174, 49.2847]` represents the position with
    # longitude `-123.1174` and latitude `49.2847`.
    member bias_position : ::Array(::Float64), "BiasPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Contains the coordinates for the optional bounding box specified in
    # the request.
    member filter_b_box : ::Array(::Float64), "FilterBBox", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Contains the optional country filter specified in the request.
    member filter_countries : ::Array(::String), "FilterCountries"

    # Contains the optional result count limit specified in the request.
    member max_results : ::Int32, "MaxResults"

    # The bounding box that fully contains all search results.
    #
    # **Note:**
    #
    # If you specified the optional `FilterBBox` parameter in the request,
    # `ResultBBox` is contained within `FilterBBox`.
    member result_b_box : ::Array(::Float64), "ResultBBox", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # The preferred language used to return results. Matches the language in
    # the request. The value is a valid [BCP
    # 47](https://tools.ietf.org/search/bcp47) language tag, for example,
    # `en` for English.
    member language : ::String, "Language"

    # The optional category filter specified in the request.
    member filter_categories : ::Array(::String), "FilterCategories"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", data_source="
      @data_source.inspect(io)
      io << ", bias_position="
      io << "[REDACTED]"
      io << ", filter_b_box="
      io << "[REDACTED]"
      io << ", filter_countries="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", result_b_box="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ", filter_categories="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message with the reason for the service quota exceeded exception
    # error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation was denied because the request would exceed the maximum
  # [quota](https://docs.aws.amazon.com/location/previous/developerguide/location-quotas.html)
  # set for Amazon Location Service.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Location::SpeedUnit, SpeedUnit,
    {Kilometersperhour, "KilometersPerHour", ""},
    {Milesperhour, "MilesPerHour", ""},
  )

  class StartJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique identifier for this request to ensure idempotency.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The action to perform on the input data.
    member action : (AWS::Location::JobAction | ::String), "Action", converter: AWS::Location::Converters::JobAction, required: true

    # Additional parameters that can be requested for each result.
    member action_options : AWS::Location::JobActionOptions, "ActionOptions"

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that Amazon Location
    # Service assumes during job processing. Amazon Location Service uses
    # this role to access the input and output locations specified for the
    # job.
    #
    # **Note:**
    #
    # The IAM role must be created in the same Amazon Web Services account
    # where you plan to run your job.
    #
    # For more information about configuring IAM roles for Amazon Location
    # jobs, see [Configure IAM
    # permissions](https://docs.aws.amazon.com/location/latest/developerguide/configure-iam-role-policy-credentials.html)
    # in the *Amazon Location Service Developer Guide*.
    member execution_role_arn : ::String, "ExecutionRoleArn", required: true

    # **Required.**
    # Configuration for input data location and format.
    #
    # **Note:**
    #
    # Input files have a limitation of 10gb per file, and 1gb per Parquet
    # row-group within the file.
    member input_options : AWS::Location::JobInputOptions, "InputOptions", required: true

    # An optional name for the job resource.
    member name : ::String, "Name"

    # **Required.**
    # Configuration for output data location and format.
    member output_options : AWS::Location::JobOutputOptions, "OutputOptions", required: true

    # Tags and corresponding values to be associated with the job.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Job creation time in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sss`.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the job resource. Used when you
    # need to specify a resource across all Amazon Web Services.
    #
    # Format example: `arn:aws:geo:region:account-id:job/ExampleJob`
    member job_arn : ::String, "JobArn", required: true

    # **Required.**
    # Unique job identifier.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # Initial job status (always "Pending" for new jobs).
    member status : (AWS::Location::JobStatus | ::String), "Status", converter: AWS::Location::Converters::JobStatus, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " created_at="
      io << "[REDACTED]"
      io << ", job_arn="
      @job_arn.inspect(io)
      io << ", job_id="
      @job_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Location::Status, Status,
    {Active, "Active", "List all active API keys."},
    {Expired, "Expired", "List all expired API keys."},
  )

  # Represents an element of a leg within a route. A step contains
  # instructions for how to move to the next step in the leg.
  class Step
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The starting position of a step. If the position is the first step in
    # the leg, this position is the same as the start position of the leg.
    member start_position : ::Array(::Float64), "StartPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # **Required.**
    # The end position of a step. If the position the last step in the leg,
    # this position is the same as the end position of the leg.
    member end_position : ::Array(::Float64), "EndPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # **Required.**
    # The travel distance between the step's `StartPosition` and
    # `EndPosition`.
    member distance : ::Float64, "Distance", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The estimated travel time, in seconds, from the step's `StartPosition`
    # to the `EndPosition`. . The travel mode and departure time that you
    # specify in the request determines the calculated time.
    member duration_seconds : ::Float64, "DurationSeconds", converter: AWS::JSON::Float64Converter, required: true

    # Represents the start position, or index, in a sequence of steps within
    # the leg's line string geometry. For example, the index of the first
    # step in a leg geometry is `0`.
    #
    # Included in the response for queries that set `IncludeLegGeometry` to
    # `True`.
    member geometry_offset : ::Int32, "GeometryOffset"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " start_position="
      io << "[REDACTED]"
      io << ", end_position="
      io << "[REDACTED]"
      io << ", distance="
      io << "[REDACTED]"
      io << ", duration_seconds="
      io << "[REDACTED]"
      io << ", geometry_offset="
      @geometry_offset.inspect(io)
      io << ">"
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource whose tags you want to
    # update.
    #
    # - Format example:
    #   `arn:aws:geo:region:account-id:resourcetype/ExampleResource`
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Applies one or more tags to specific resource. A tag is a key-value
    # pair that helps you manage, identify, search, and filter your
    # resources.
    #
    # Format: `"key" : "value"`
    #
    # Restrictions:
    #
    # - Maximum 50 tags per resource.
    # - Each tag key must be unique and must have exactly one associated
    #   value.
    # - Maximum key length: 128 Unicode characters in UTF-8.
    # - Maximum value length: 256 Unicode characters in UTF-8.
    # - Can use alphanumeric characters (A–Z, a–z, 0–9), and the
    #   following characters: + - = . _ : / @
    # - Cannot use "aws:" as a prefix for a key.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied because of request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Information about a time zone. Includes the name of the time zone and
  # the offset from UTC in seconds.
  class TimeZone
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the time zone, following the [IANA time zone
    # standard](https://www.iana.org/time-zones). For example,
    # `America/Los_Angeles`.
    member name : ::String, "Name", required: true

    # The time zone's offset, in seconds, from UTC.
    member offset : ::Int32, "Offset"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", offset="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The geomerty used to filter device positions.
  class TrackingFilterGeometry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The set of arrays which define the polygon. A polygon can have between
    # 4 and 1000 vertices.
    member polygon : ::Array(::Array(::Array(::Float64))), "Polygon", converter: ::JSON::ArrayConverter(::JSON::ArrayConverter(::JSON::ArrayConverter(AWS::JSON::Float64Converter)))

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " polygon="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Location::TravelMode, TravelMode,
    {Car, "Car", ""},
    {Truck, "Truck", ""},
    {Walking, "Walking", ""},
    {Bicycle, "Bicycle", ""},
    {Motorcycle, "Motorcycle", ""},
  )

  # Contains details about the truck dimensions in the unit of measurement
  # that you specify. Used to filter out roads that can't support or allow
  # the specified dimensions for requests that specify `TravelMode` as
  # `Truck`.
  class TruckDimensions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The length of the truck.
    #
    # - For example, `15.5`.
    #
    # **Note:**
    #
    # For routes calculated with a HERE resource, this value must be between
    # 0 and 300 meters.
    member length : ::Float64, "Length", converter: AWS::JSON::Float64Converter

    # The height of the truck.
    #
    # - For example, `4.5`.
    #
    # **Note:**
    #
    # For routes calculated with a HERE resource, this value must be between
    # 0 and 50 meters.
    member height : ::Float64, "Height", converter: AWS::JSON::Float64Converter

    # The width of the truck.
    #
    # - For example, `4.5`.
    #
    # **Note:**
    #
    # For routes calculated with a HERE resource, this value must be between
    # 0 and 50 meters.
    member width : ::Float64, "Width", converter: AWS::JSON::Float64Converter

    # Specifies the unit of measurement for the truck dimensions.
    #
    # Default Value: `Meters`
    member unit : (AWS::Location::DimensionUnit | ::String), "Unit", converter: AWS::Location::Converters::DimensionUnit

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " length="
      io << "[REDACTED]"
      io << ", height="
      io << "[REDACTED]"
      io << ", width="
      io << "[REDACTED]"
      io << ", unit="
      @unit.inspect(io)
      io << ">"
    end
  end

  # Contains details about the truck's weight specifications. Used to avoid
  # roads that can't support or allow the total weight for requests that
  # specify `TravelMode` as `Truck`.
  class TruckWeight
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The total weight of the truck.
    #
    # - For example, `3500`.
    member total : ::Float64, "Total", converter: AWS::JSON::Float64Converter

    # The unit of measurement to use for the truck weight.
    #
    # Default Value: `Kilograms`
    member unit : (AWS::Location::VehicleWeightUnit | ::String), "Unit", converter: AWS::Location::Converters::VehicleWeightUnit

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " total="
      io << "[REDACTED]"
      io << ", unit="
      @unit.inspect(io)
      io << ">"
    end
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource from which you want to
    # remove tags.
    #
    # - Format example:
    #   `arn:aws:geo:region:account-id:resourcetype/ExampleResource`
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The list of tag keys to remove from the specified resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateGeofenceCollectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the geofence collection to update.
    member collection_name : ::String, "CollectionName", ignore_serialize: true, required: true, http: {location: :label, wire: "CollectionName"}

    # **Deprecated since 2022-02-01.** Deprecated. If included, the only
    # allowed value is RequestBasedUsage.
    #
    # No longer used. If included, the only allowed value is
    # `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    # **Deprecated since 2022-02-01.** Deprecated. No longer allowed.
    #
    # This parameter is no longer used.
    member pricing_plan_data_source : ::String, "PricingPlanDataSource"

    # Updates the description for the geofence collection.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateGeofenceCollectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the updated geofence collection.
    member collection_name : ::String, "CollectionName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated geofence collection.
    # Used to specify a resource across Amazon Web Services.
    #
    # - Format example:
    #   `arn:aws:geo:region:account-id:geofence-collection/ExampleGeofenceCollection`
    member collection_arn : ::String, "CollectionArn", required: true

    # **Required.**
    # The time when the geofence collection was last updated in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " collection_name="
      @collection_name.inspect(io)
      io << ", collection_arn="
      @collection_arn.inspect(io)
      io << ", update_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the API key resource to update.
    member key_name : ::String, "KeyName", ignore_serialize: true, required: true, http: {location: :label, wire: "KeyName"}

    # Updates the description for the API key resource.
    member description : ::String, "Description"

    # Updates the timestamp for when the API key resource will expire in
    # [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html)
    # format: `YYYY-MM-DDThh:mm:ss.sssZ`.
    member expire_time : ::Time, "ExpireTime", converter: AWS::JSON::DateTimeStringConverter

    # Whether the API key should expire. Set to `true` to set the API key to
    # have no expiration time.
    member no_expiry : ::Bool, "NoExpiry"

    # The boolean flag to be included for updating `ExpireTime` or
    # `Restrictions` details.
    #
    # Must be set to `true` to update an API key resource that has been used
    # in the past 7 days.
    #
    # `False` if force update is not preferred
    #
    # Default value: `False`
    member force_update : ::Bool, "ForceUpdate"

    # Updates the API key restrictions for the API key resource.
    member restrictions : AWS::Location::ApiKeyRestrictions, "Restrictions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_name="
      @key_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", expire_time="
      io << "[REDACTED]"
      io << ", no_expiry="
      @no_expiry.inspect(io)
      io << ", force_update="
      @force_update.inspect(io)
      io << ", restrictions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the API key resource. Used when you
    # need to specify a resource across all Amazon Web Services.
    #
    # - Format example: `arn:aws:geo:region:account-id:key/ExampleKey`
    member key_arn : ::String, "KeyArn", required: true

    # **Required.**
    # The name of the API key resource.
    member key_name : ::String, "KeyName", required: true

    # **Required.**
    # The timestamp for when the API key resource was last updated in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_arn="
      @key_arn.inspect(io)
      io << ", key_name="
      @key_name.inspect(io)
      io << ", update_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateMapRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the map resource to update.
    member map_name : ::String, "MapName", ignore_serialize: true, required: true, http: {location: :label, wire: "MapName"}

    # **Deprecated since 2022-02-01.** Deprecated. If included, the only
    # allowed value is RequestBasedUsage.
    #
    # No longer used. If included, the only allowed value is
    # `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    # Updates the description for the map resource.
    member description : ::String, "Description"

    # Updates the parts of the map configuration that can be updated,
    # including the political view.
    member configuration_update : AWS::Location::MapConfigurationUpdate, "ConfigurationUpdate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " map_name="
      @map_name.inspect(io)
      io << ", pricing_plan="
      @pricing_plan.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", configuration_update="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateMapResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the updated map resource.
    member map_name : ::String, "MapName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated map resource. Used to
    # specify a resource across AWS.
    #
    # - Format example: `arn:aws:geo:region:account-id:map/ExampleMap`
    member map_arn : ::String, "MapArn", required: true

    # **Required.**
    # The timestamp for when the map resource was last updated in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " map_name="
      @map_name.inspect(io)
      io << ", map_arn="
      @map_arn.inspect(io)
      io << ", update_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdatePlaceIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the place index resource to update.
    member index_name : ::String, "IndexName", ignore_serialize: true, required: true, http: {location: :label, wire: "IndexName"}

    # **Deprecated since 2022-02-01.** Deprecated. If included, the only
    # allowed value is RequestBasedUsage.
    #
    # No longer used. If included, the only allowed value is
    # `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    # Updates the description for the place index resource.
    member description : ::String, "Description"

    # Updates the data storage option for the place index resource.
    member data_source_configuration : AWS::Location::DataSourceConfiguration, "DataSourceConfiguration"

    define_shape_methods
  end

  class UpdatePlaceIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the updated place index resource.
    member index_name : ::String, "IndexName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the upated place index resource.
    # Used to specify a resource across Amazon Web Services.
    #
    # - Format example: `arn:aws:geo:region:account-id:place-
    #   index/ExamplePlaceIndex`
    member index_arn : ::String, "IndexArn", required: true

    # **Required.**
    # The timestamp for when the place index resource was last updated in
    # [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html)
    # format: `YYYY-MM-DDThh:mm:ss.sssZ`.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " index_name="
      @index_name.inspect(io)
      io << ", index_arn="
      @index_arn.inspect(io)
      io << ", update_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateRouteCalculatorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the route calculator resource to update.
    member calculator_name : ::String, "CalculatorName", ignore_serialize: true, required: true, http: {location: :label, wire: "CalculatorName"}

    # **Deprecated since 2022-02-01.** Deprecated. If included, the only
    # allowed value is RequestBasedUsage.
    #
    # No longer used. If included, the only allowed value is
    # `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    # Updates the description for the route calculator resource.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateRouteCalculatorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the updated route calculator resource.
    member calculator_name : ::String, "CalculatorName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated route calculator
    # resource. Used to specify a resource across AWS.
    #
    # - Format example: `arn:aws:geo:region:account-id:route-
    #   calculator/ExampleCalculator`
    member calculator_arn : ::String, "CalculatorArn", required: true

    # **Required.**
    # The timestamp for when the route calculator was last updated in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " calculator_name="
      @calculator_name.inspect(io)
      io << ", calculator_arn="
      @calculator_arn.inspect(io)
      io << ", update_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateTrackerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tracker resource to update.
    member tracker_name : ::String, "TrackerName", ignore_serialize: true, required: true, http: {location: :label, wire: "TrackerName"}

    # **Deprecated since 2022-02-01.** Deprecated. If included, the only
    # allowed value is RequestBasedUsage.
    #
    # No longer used. If included, the only allowed value is
    # `RequestBasedUsage`.
    member pricing_plan : (AWS::Location::PricingPlan | ::String), "PricingPlan", converter: AWS::Location::Converters::PricingPlan

    # **Deprecated since 2022-02-01.** Deprecated. No longer allowed.
    #
    # This parameter is no longer used.
    member pricing_plan_data_source : ::String, "PricingPlanDataSource"

    # Updates the description for the tracker resource.
    member description : ::String, "Description"

    # Updates the position filtering for the tracker resource.
    #
    # Valid values:
    #
    # - `TimeBased` - Location updates are evaluated against linked geofence
    #   collections, but not every location update is stored. If your update
    #   frequency is more often than 30 seconds, only one update per 30
    #   seconds is stored for each unique device ID.
    # - `DistanceBased` - If the device has moved less than 30 m (98.4 ft),
    #   location updates are ignored. Location updates within this distance
    #   are neither evaluated against linked geofence collections, nor
    #   stored. This helps control costs by reducing the number of geofence
    #   evaluations and historical device positions to paginate through.
    #   Distance-based filtering can also reduce the effects of GPS noise
    #   when displaying device trajectories on a map.
    # - `AccuracyBased` - If the device has moved less than the measured
    #   accuracy, location updates are ignored. For example, if two
    #   consecutive updates from a device have a horizontal accuracy of 5 m
    #   and 10 m, the second update is ignored if the device has moved less
    #   than 15 m. Ignored location updates are neither evaluated against
    #   linked geofence collections, nor stored. This helps educe the
    #   effects of GPS noise when displaying device trajectories on a map,
    #   and can help control costs by reducing the number of geofence
    #   evaluations.
    member position_filtering : (AWS::Location::PositionFiltering | ::String), "PositionFiltering", converter: AWS::Location::Converters::PositionFiltering

    # Whether to enable position `UPDATE` events from this tracker to be
    # sent to EventBridge.
    #
    # **Note:**
    #
    # You do not need enable this feature to get `ENTER` and `EXIT` events
    # for geofences with this tracker. Those events are always sent to
    # EventBridge.
    member event_bridge_enabled : ::Bool, "EventBridgeEnabled"

    # Enables `GeospatialQueries` for a tracker that uses a [Amazon Web
    # Services KMS customer managed
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/create-keys.html).
    #
    # This parameter is only used if you are using a KMS customer managed
    # key.
    member kms_key_enable_geospatial_queries : ::Bool, "KmsKeyEnableGeospatialQueries"

    define_shape_methods
  end

  class UpdateTrackerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the updated tracker resource.
    member tracker_name : ::String, "TrackerName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated tracker resource. Used
    # to specify a resource across AWS.
    #
    # - Format example:
    #   `arn:aws:geo:region:account-id:tracker/ExampleTracker`
    member tracker_arn : ::String, "TrackerArn", required: true

    # **Required.**
    # The timestamp for when the tracker resource was last updated in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tracker_name="
      @tracker_name.inspect(io)
      io << ", tracker_arn="
      @tracker_arn.inspect(io)
      io << ", update_time="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Options specific to address validation jobs.
  class ValidateAddressActionOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of optional additional parameters that can be requested for
    # each result.
    #
    # Values:
    #
    # - `Position` - Return the position coordinates of the address if
    #   available.
    # - `CountrySpecificAttributes` - Return additional information about
    #   the address specific to the country of origin.
    member additional_features : ::Array((AWS::Location::ValidateAddressAdditionalFeature | ::String)), "AdditionalFeatures", converter: ::JSON::ArrayConverter(AWS::Location::Converters::ValidateAddressAdditionalFeature)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Location::ValidateAddressAdditionalFeature, ValidateAddressAdditionalFeature,
    {Position, "Position", ""},
    {CountrySpecificAttributes, "CountrySpecificAttributes", ""},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # A message with the reason for the validation exception error.
    member reason : (AWS::Location::ValidationExceptionReason | ::String), "reason", converter: AWS::Location::Converters::ValidationExceptionReason

    # **Required.**
    # The field where the invalid entry was detected.
    member field_list : ::Array(AWS::Location::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input failed to meet the constraints specified by the AWS service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The input failed to meet the constraints specified by the AWS service in
  # a specified field.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field name where the invalid entry was detected.
    member name : ::String, "name", required: true

    # **Required.**
    # A message with the reason for the validation exception error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Location::ValidationExceptionReason, ValidationExceptionReason,
    {Unknownoperation, "UnknownOperation", "No such operation is supported."},
    {Missing, "Missing", "The required input is missing."},
    {Cannotparse, "CannotParse", "The input cannot be parsed. For example a required JSON document, ARN\nidentifier, date value, or numeric field cannot be parsed."},
    {Fieldvalidationfailed, "FieldValidationFailed", "The input is present and parsable, but it is otherwise invalid. For\nexample, a required numeric argument is outside the allowed range."},
    {Other, "Other", "The input is invalid but no more specific reason is applicable."},
    {Unknownfield, "UnknownField", "No such field is supported."},
  )

  ::AWS::Core.define_aws_enum(::AWS::Location::VehicleWeightUnit, VehicleWeightUnit,
    {Kilograms, "Kilograms", ""},
    {Pounds, "Pounds", ""},
  )

  class VerifyDevicePositionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tracker resource to be associated with verification
    # request.
    member tracker_name : ::String, "TrackerName", ignore_serialize: true, required: true, http: {location: :label, wire: "TrackerName"}

    # **Required.**
    # The device's state, including position, IP address, cell signals and
    # Wi-Fi access points.
    member device_state : AWS::Location::DeviceState, "DeviceState", required: true

    # The distance unit for the verification request.
    #
    # Default Value: `Kilometers`
    member distance_unit : (AWS::Location::DistanceUnit | ::String), "DistanceUnit", converter: AWS::Location::Converters::DistanceUnit

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tracker_name="
      @tracker_name.inspect(io)
      io << ", device_state="
      io << "[REDACTED]"
      io << ", distance_unit="
      @distance_unit.inspect(io)
      io << ">"
    end
  end

  class VerifyDevicePositionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The inferred state of the device, given the provided position, IP
    # address, cellular signals, and Wi-Fi- access points.
    member inferred_state : AWS::Location::InferredState, "InferredState", required: true

    # **Required.**
    # The device identifier.
    member device_id : ::String, "DeviceId", required: true

    # **Required.**
    # The timestamp at which the device's position was determined. Uses [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member sample_time : ::Time, "SampleTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp for when the tracker resource received the device
    # position in [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format:
    # `YYYY-MM-DDThh:mm:ss.sssZ`.
    member received_time : ::Time, "ReceivedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The distance unit for the verification response.
    member distance_unit : (AWS::Location::DistanceUnit | ::String), "DistanceUnit", converter: AWS::Location::Converters::DistanceUnit, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " inferred_state="
      io << "[REDACTED]"
      io << ", device_id="
      @device_id.inspect(io)
      io << ", sample_time="
      io << "[REDACTED]"
      io << ", received_time="
      io << "[REDACTED]"
      io << ", distance_unit="
      @distance_unit.inspect(io)
      io << ">"
    end
  end

  # Wi-Fi access point.
  class WiFiAccessPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Medium access control address (Mac).
    member mac_address : ::String, "MacAddress", required: true

    # **Required.**
    # Received signal strength (dBm) of the WLAN measurement data.
    member rss : ::Int32, "Rss", required: true

    define_shape_methods
  end
end
