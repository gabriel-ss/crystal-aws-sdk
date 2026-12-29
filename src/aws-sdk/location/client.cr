require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Location
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "geo", sdk_id: "Location")
    end

    private RETRYABLE_ERRORS_DESCRIBEKEY                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEKEY                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEKEY                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEKEY                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTKEYS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEGEOFENCECOLLECTION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEGEOFENCECOLLECTION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEGEOFENCECOLLECTION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEGEOFENCECOLLECTION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTGEOFENCECOLLECTIONS          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHDELETEGEOFENCE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHEVALUATEGEOFENCES           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHPUTGEOFENCE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_FORECASTGEOFENCEEVENTS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETGEOFENCE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTGEOFENCES                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTGEOFENCE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTJOB                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETJOB                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTJOBS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELJOB                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEMAP                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEMAP                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEMAP                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEMAP                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMAPS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETMAPGLYPHS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETMAPSPRITES                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETMAPSTYLEDESCRIPTOR            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETMAPTILE                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEPLACEINDEX               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPLACEINDEX                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPLACEINDEX                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPLACEINDEX                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPLACEINDEXES                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETPLACE                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHPLACEINDEXFORPOSITION      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHPLACEINDEXFORSUGGESTIONS   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHPLACEINDEXFORTEXT          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEROUTECALCULATOR          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEROUTECALCULATOR            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEROUTECALCULATOR            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEROUTECALCULATOR            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTROUTECALCULATORS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CALCULATEROUTE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CALCULATEROUTEMATRIX             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBETRACKER                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATETRACKER                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETETRACKER                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATETRACKER                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTRACKERS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATETRACKERCONSUMER         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHDELETEDEVICEPOSITIONHISTORY = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETDEVICEPOSITION           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHUPDATEDEVICEPOSITION        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATETRACKERCONSUMER      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETDEVICEPOSITION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETDEVICEPOSITIONHISTORY         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDEVICEPOSITIONS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTRACKERCONSUMERS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_VERIFYDEVICEPOSITION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # Retrieves the API key resource details.
    #
    # For more information, see [Use API keys to
    # authenticate](https://docs.aws.amazon.com/location/latest/developerguide/using-apikeys.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation describe_key, "DescribeKey", ::AWS::Location::DescribeKeyRequest, ::AWS::Location::DescribeKeyResponse, "GET", "/metadata/v0/keys/{KeyName}", path_shape: "DescribeKeyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEKEY},
      host_prefix: "cp.metadata."

    # Updates the specified properties of a given API key resource.
    rest_operation update_key, "UpdateKey", ::AWS::Location::UpdateKeyRequest, ::AWS::Location::UpdateKeyResponse, "PATCH", "/metadata/v0/keys/{KeyName}", path_shape: "UpdateKeyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEKEY},
      host_prefix: "cp.metadata."

    # Deletes the specified API key. The API key must have been deactivated
    # more than 90 days previously.
    #
    # For more information, see [Use API keys to
    # authenticate](https://docs.aws.amazon.com/location/latest/developerguide/using-apikeys.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation delete_key, "DeleteKey", ::AWS::Location::DeleteKeyRequest, ::AWS::Location::DeleteKeyResponse, "DELETE", "/metadata/v0/keys/{KeyName}", path_shape: "DeleteKeyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEKEY},
      host_prefix: "cp.metadata."

    # Creates an API key resource in your Amazon Web Services account, which
    # lets you grant actions for Amazon Location resources to the API key
    # bearer.
    #
    # For more information, see [Use API keys to
    # authenticate](https://docs.aws.amazon.com/location/latest/developerguide/using-apikeys.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation create_key, "CreateKey", ::AWS::Location::CreateKeyRequest, ::AWS::Location::CreateKeyResponse, "POST", "/metadata/v0/keys",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEKEY},
      host_prefix: "cp.metadata."

    # Lists API key resources in your Amazon Web Services account.
    #
    # For more information, see [Use API keys to
    # authenticate](https://docs.aws.amazon.com/location/latest/developerguide/using-apikeys.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation list_keys, "ListKeys", ::AWS::Location::ListKeysRequest, ::AWS::Location::ListKeysResponse, "POST", "/metadata/v0/list-keys",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTKEYS},
      host_prefix: "cp.metadata."

    # Returns a list of tags that are applied to the specified Amazon
    # Location resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Location::ListTagsForResourceRequest, ::AWS::Location::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE},
      host_prefix: "cp.metadata."

    # Assigns one or more tags (key-value pairs) to the specified Amazon
    # Location Service resource.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to scope user permissions, by granting a user permission to
    # access or change only resources with certain tag values.
    #
    # You can use the `TagResource` operation with an Amazon Location
    # Service resource that already has tags. If you specify a new tag key
    # for the resource, this tag is appended to the tags already associated
    # with the resource. If you specify a tag key that's already associated
    # with the resource, the new tag value that you specify replaces the
    # previous value for that tag.
    #
    # You can associate up to 50 tags with a resource.
    rest_operation tag_resource, "TagResource", ::AWS::Location::TagResourceRequest, ::AWS::Location::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE},
      host_prefix: "cp.metadata."

    # Removes one or more tags from the specified Amazon Location resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Location::UntagResourceRequest, ::AWS::Location::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE},
      host_prefix: "cp.metadata."

    # Retrieves the geofence collection details.
    rest_operation describe_geofence_collection, "DescribeGeofenceCollection", ::AWS::Location::DescribeGeofenceCollectionRequest, ::AWS::Location::DescribeGeofenceCollectionResponse, "GET", "/geofencing/v0/collections/{CollectionName}", path_shape: "DescribeGeofenceCollectionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEGEOFENCECOLLECTION},
      host_prefix: "cp.geofencing."

    # Updates the specified properties of a given geofence collection.
    rest_operation update_geofence_collection, "UpdateGeofenceCollection", ::AWS::Location::UpdateGeofenceCollectionRequest, ::AWS::Location::UpdateGeofenceCollectionResponse, "PATCH", "/geofencing/v0/collections/{CollectionName}", path_shape: "UpdateGeofenceCollectionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEGEOFENCECOLLECTION},
      host_prefix: "cp.geofencing."

    # Deletes a geofence collection from your Amazon Web Services account.
    #
    # **Note:**
    #
    # This operation deletes the resource permanently. If the geofence
    # collection is the target of a tracker resource, the devices will no
    # longer be monitored.
    rest_operation delete_geofence_collection, "DeleteGeofenceCollection", ::AWS::Location::DeleteGeofenceCollectionRequest, ::AWS::Location::DeleteGeofenceCollectionResponse, "DELETE", "/geofencing/v0/collections/{CollectionName}", path_shape: "DeleteGeofenceCollectionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEGEOFENCECOLLECTION},
      host_prefix: "cp.geofencing."

    # Creates a geofence collection, which manages and stores geofences.
    rest_operation create_geofence_collection, "CreateGeofenceCollection", ::AWS::Location::CreateGeofenceCollectionRequest, ::AWS::Location::CreateGeofenceCollectionResponse, "POST", "/geofencing/v0/collections",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEGEOFENCECOLLECTION},
      host_prefix: "cp.geofencing."

    # Lists geofence collections in your Amazon Web Services account.
    rest_operation list_geofence_collections, "ListGeofenceCollections", ::AWS::Location::ListGeofenceCollectionsRequest, ::AWS::Location::ListGeofenceCollectionsResponse, "POST", "/geofencing/v0/list-collections",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTGEOFENCECOLLECTIONS},
      host_prefix: "cp.geofencing."

    # Deletes a batch of geofences from a geofence collection.
    #
    # **Note:**
    #
    # This operation deletes the resource permanently.
    rest_operation batch_delete_geofence, "BatchDeleteGeofence", ::AWS::Location::BatchDeleteGeofenceRequest, ::AWS::Location::BatchDeleteGeofenceResponse, "POST", "/geofencing/v0/collections/{CollectionName}/delete-geofences", path_shape: "BatchDeleteGeofenceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHDELETEGEOFENCE},
      host_prefix: "geofencing."

    # Evaluates device positions against the geofence geometries from a
    # given geofence collection.
    #
    # This operation always returns an empty response because geofences are
    # asynchronously evaluated. The evaluation determines if the device has
    # entered or exited a geofenced area, and then publishes one of the
    # following events to Amazon EventBridge:
    #
    # - `ENTER` if Amazon Location determines that the tracked device has
    #   entered a geofenced area.
    # - `EXIT` if Amazon Location determines that the tracked device has
    #   exited a geofenced area.
    #
    # **Note:**
    #
    # The last geofence that a device was observed within is tracked for 30
    # days after the most recent device position update.
    #
    # **Note:**
    #
    # Geofence evaluation uses the given device position. It does not
    # account for the optional `Accuracy` of a `DevicePositionUpdate`.
    #
    # **Note:**
    #
    # The `DeviceID` is used as a string to represent the device. You do not
    # need to have a `Tracker` associated with the `DeviceID`.
    rest_operation batch_evaluate_geofences, "BatchEvaluateGeofences", ::AWS::Location::BatchEvaluateGeofencesRequest, ::AWS::Location::BatchEvaluateGeofencesResponse, "POST", "/geofencing/v0/collections/{CollectionName}/positions", path_shape: "BatchEvaluateGeofencesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHEVALUATEGEOFENCES},
      host_prefix: "geofencing."

    # A batch request for storing geofence geometries into a given geofence
    # collection, or updates the geometry of an existing geofence if a
    # geofence ID is included in the request.
    rest_operation batch_put_geofence, "BatchPutGeofence", ::AWS::Location::BatchPutGeofenceRequest, ::AWS::Location::BatchPutGeofenceResponse, "POST", "/geofencing/v0/collections/{CollectionName}/put-geofences", path_shape: "BatchPutGeofenceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHPUTGEOFENCE},
      host_prefix: "geofencing."

    # This action forecasts future geofence events that are likely to occur
    # within a specified time horizon if a device continues moving at its
    # current speed. Each forecasted event is associated with a geofence
    # from a provided geofence collection. A forecast event can have one of
    # the following states:
    #
    # `ENTER`: The device position is outside the referenced geofence, but
    # the device may cross into the geofence during the forecasting time
    # horizon if it maintains its current speed.
    #
    # `EXIT`: The device position is inside the referenced geofence, but the
    # device may leave the geofence during the forecasted time horizon if
    # the device maintains it's current speed.
    #
    # `IDLE`:The device is inside the geofence, and it will remain inside
    # the geofence through the end of the time horizon if the device
    # maintains it's current speed.
    #
    # **Note:**
    #
    # Heading direction is not considered in the current version. The API
    # takes a conservative approach and includes events that can occur for
    # any heading.
    rest_operation forecast_geofence_events, "ForecastGeofenceEvents", ::AWS::Location::ForecastGeofenceEventsRequest, ::AWS::Location::ForecastGeofenceEventsResponse, "POST", "/geofencing/v0/collections/{CollectionName}/forecast-geofence-events", path_shape: "ForecastGeofenceEventsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_FORECASTGEOFENCEEVENTS},
      host_prefix: "geofencing."

    # Retrieves the geofence details from a geofence collection.
    #
    # **Note:**
    #
    # The returned geometry will always match the geometry format used when
    # the geofence was created.
    rest_operation get_geofence, "GetGeofence", ::AWS::Location::GetGeofenceRequest, ::AWS::Location::GetGeofenceResponse, "GET", "/geofencing/v0/collections/{CollectionName}/geofences/{GeofenceId}", path_shape: "GetGeofenceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETGEOFENCE},
      host_prefix: "geofencing."

    # Lists geofences stored in a given geofence collection.
    rest_operation list_geofences, "ListGeofences", ::AWS::Location::ListGeofencesRequest, ::AWS::Location::ListGeofencesResponse, "POST", "/geofencing/v0/collections/{CollectionName}/list-geofences", path_shape: "ListGeofencesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTGEOFENCES},
      host_prefix: "geofencing."

    # Stores a geofence geometry in a given geofence collection, or updates
    # the geometry of an existing geofence if a geofence ID is included in
    # the request.
    rest_operation put_geofence, "PutGeofence", ::AWS::Location::PutGeofenceRequest, ::AWS::Location::PutGeofenceResponse, "PUT", "/geofencing/v0/collections/{CollectionName}/geofences/{GeofenceId}", path_shape: "PutGeofenceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_PUTGEOFENCE},
      host_prefix: "geofencing."

    # `StartJob` starts a new asynchronous bulk processing job. You specify
    # the input data location in Amazon S3, the action to perform, and the
    # output location where results are written.
    #
    # For more information, see [Job
    # concepts](https://docs.aws.amazon.com/location/latest/developerguide/jobs-concepts.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation start_job, "StartJob", ::AWS::Location::StartJobRequest, ::AWS::Location::StartJobResponse, "POST", "/metadata/v0/jobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_STARTJOB},
      host_prefix: "metadata.",
      idempotency_token: true

    # `GetJob` retrieves detailed information about a specific job,
    # including its current status, configuration, and error information if
    # the job failed.
    #
    # For more information, see [Job
    # concepts](https://docs.aws.amazon.com/location/latest/developerguide/jobs-concepts.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation get_job, "GetJob", ::AWS::Location::GetJobRequest, ::AWS::Location::GetJobResponse, "GET", "/metadata/v0/jobs/{JobId}", path_shape: "GetJobRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETJOB},
      host_prefix: "metadata."

    # `ListJobs` retrieves a list of jobs with optional filtering and
    # pagination support.
    #
    # For more information, see [Job
    # concepts](https://docs.aws.amazon.com/location/latest/developerguide/jobs-concepts.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation list_jobs, "ListJobs", ::AWS::Location::ListJobsRequest, ::AWS::Location::ListJobsResponse, "POST", "/metadata/v0/jobs/list-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTJOBS},
      host_prefix: "metadata."

    # `CancelJob` cancels a job that is currently running or pending. If the
    # job is already in a terminal state (`Completed`, `Failed`, or
    # `Cancelled`), the operation returns successfully with the current
    # status.
    #
    # For more information, see [Job
    # concepts](https://docs.aws.amazon.com/location/latest/developerguide/jobs-concepts.html)
    # in the *Amazon Location Service Developer Guide*.
    rest_operation cancel_job, "CancelJob", ::AWS::Location::CancelJobRequest, ::AWS::Location::CancelJobResponse, "POST", "/metadata/v0/jobs/cancel-job",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELJOB},
      host_prefix: "metadata."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend upgrading to the Maps API V2 unless you require
    # `Grab` data.
    #
    # - `DescribeMap` is part of a previous Amazon Location Service Maps API
    #   (version 1) which has been superseded by a more intuitive, powerful,
    #   and complete API (version 2).
    # - The Maps API version 2 has a simplified interface that can be used
    #   without creating or managing map resources.
    # - If you are using an AWS SDK or the AWS CLI, note that the Maps API
    #   version 2 is found under `geo-maps` or `geo_maps`, not under
    #   `location`.
    # - Since `Grab` is not yet fully supported in Maps API version 2, we
    #   recommend you continue using API version 1 when using `Grab`.
    # - Start your version 2 API journey with the [Maps V2 API
    #   Reference](https://docs.aws.amazon.com/location/latest/APIReference/API_Operations_Amazon_Location_Service_Maps_V2.html)
    #   or the [Developer
    #   Guide](https://docs.aws.amazon.com/location/latest/developerguide/maps.html).
    #
    # Retrieves the map resource details.
    rest_operation describe_map, "DescribeMap", ::AWS::Location::DescribeMapRequest, ::AWS::Location::DescribeMapResponse, "GET", "/maps/v0/maps/{MapName}", path_shape: "DescribeMapRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEMAP},
      host_prefix: "cp.maps."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend upgrading to the Maps API V2 unless you require
    # `Grab` data.
    #
    # - `UpdateMap` is part of a previous Amazon Location Service Maps API
    #   (version 1) which has been superseded by a more intuitive, powerful,
    #   and complete API (version 2).
    # - The Maps API version 2 has a simplified interface that can be used
    #   without creating or managing map resources.
    # - If you are using an AWS SDK or the AWS CLI, note that the Maps API
    #   version 2 is found under `geo-maps` or `geo_maps`, not under
    #   `location`.
    # - Since `Grab` is not yet fully supported in Maps API version 2, we
    #   recommend you continue using API version 1 when using `Grab`.
    # - Start your version 2 API journey with the [Maps V2 API
    #   Reference](https://docs.aws.amazon.com/location/latest/APIReference/API_Operations_Amazon_Location_Service_Maps_V2.html)
    #   or the [Developer
    #   Guide](https://docs.aws.amazon.com/location/latest/developerguide/maps.html).
    #
    # Updates the specified properties of a given map resource.
    rest_operation update_map, "UpdateMap", ::AWS::Location::UpdateMapRequest, ::AWS::Location::UpdateMapResponse, "PATCH", "/maps/v0/maps/{MapName}", path_shape: "UpdateMapRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEMAP},
      host_prefix: "cp.maps."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend upgrading to the Maps API V2 unless you require
    # `Grab` data.
    #
    # - `DeleteMap` is part of a previous Amazon Location Service Maps API
    #   (version 1) which has been superseded by a more intuitive, powerful,
    #   and complete API (version 2).
    # - The Maps API version 2 has a simplified interface that can be used
    #   without creating or managing map resources.
    # - If you are using an AWS SDK or the AWS CLI, note that the Maps API
    #   version 2 is found under `geo-maps` or `geo_maps`, not under
    #   `location`.
    # - Since `Grab` is not yet fully supported in Maps API version 2, we
    #   recommend you continue using API version 1 when using `Grab`.
    # - Start your version 2 API journey with the [Maps V2 API
    #   Reference](https://docs.aws.amazon.com/location/latest/APIReference/API_Operations_Amazon_Location_Service_Maps_V2.html)
    #   or the [Developer
    #   Guide](https://docs.aws.amazon.com/location/latest/developerguide/maps.html).
    #
    # Deletes a map resource from your Amazon Web Services account.
    #
    # **Note:**
    #
    # This operation deletes the resource permanently. If the map is being
    # used in an application, the map may not render.
    rest_operation delete_map, "DeleteMap", ::AWS::Location::DeleteMapRequest, ::AWS::Location::DeleteMapResponse, "DELETE", "/maps/v0/maps/{MapName}", path_shape: "DeleteMapRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEMAP},
      host_prefix: "cp.maps."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend upgrading to the Maps API V2 unless you require
    # `Grab` data.
    #
    # - `CreateMap` is part of a previous Amazon Location Service Maps API
    #   (version 1) which has been superseded by a more intuitive, powerful,
    #   and complete API (version 2).
    # - The Maps API version 2 has a simplified interface that can be used
    #   without creating or managing map resources.
    # - If you are using an AWS SDK or the AWS CLI, note that the Maps API
    #   version 2 is found under `geo-maps` or `geo_maps`, not under
    #   `location`.
    # - Since `Grab` is not yet fully supported in Maps API version 2, we
    #   recommend you continue using API version 1 when using `Grab`.
    # - Start your version 2 API journey with the [Maps V2 API
    #   Reference](https://docs.aws.amazon.com/location/latest/APIReference/API_Operations_Amazon_Location_Service_Maps_V2.html)
    #   or the [Developer
    #   Guide](https://docs.aws.amazon.com/location/latest/developerguide/maps.html).
    #
    # Creates a map resource in your Amazon Web Services account, which
    # provides map tiles of different styles sourced from global location
    # data providers.
    #
    # **Note:**
    #
    # If your application is tracking or routing assets you use in your
    # business, such as delivery vehicles or employees, you must not use
    # Esri as your geolocation provider. See section 82 of the [Amazon Web
    # Services service terms](http://aws.amazon.com/service-terms) for more
    # details.
    rest_operation create_map, "CreateMap", ::AWS::Location::CreateMapRequest, ::AWS::Location::CreateMapResponse, "POST", "/maps/v0/maps",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEMAP},
      host_prefix: "cp.maps."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend upgrading to the Maps API V2 unless you require
    # `Grab` data.
    #
    # - `ListMaps` is part of a previous Amazon Location Service Maps API
    #   (version 1) which has been superseded by a more intuitive, powerful,
    #   and complete API (version 2).
    # - The Maps API version 2 has a simplified interface that can be used
    #   without creating or managing map resources.
    # - If you are using an AWS SDK or the AWS CLI, note that the Maps API
    #   version 2 is found under `geo-maps` or `geo_maps`, not under
    #   `location`.
    # - Since `Grab` is not yet fully supported in Maps API version 2, we
    #   recommend you continue using API version 1 when using `Grab`.
    # - Start your version 2 API journey with the [Maps V2 API
    #   Reference](https://docs.aws.amazon.com/location/latest/APIReference/API_Operations_Amazon_Location_Service_Maps_V2.html)
    #   or the [Developer
    #   Guide](https://docs.aws.amazon.com/location/latest/developerguide/maps.html).
    #
    # Lists map resources in your Amazon Web Services account.
    rest_operation list_maps, "ListMaps", ::AWS::Location::ListMapsRequest, ::AWS::Location::ListMapsResponse, "POST", "/maps/v0/list-maps",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTMAPS},
      host_prefix: "cp.maps."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend upgrading to
    # [`GetGlyphs`](https://docs.aws.amazon.com/location/latest/APIReference/API_geomaps_GetGlyphs.html)
    # unless you require `Grab` data.
    #
    # - `GetMapGlyphs` is part of a previous Amazon Location Service Maps
    #   API (version 1) which has been superseded by a more intuitive,
    #   powerful, and complete API (version 2).
    # - The version 2 `GetGlyphs` operation gives a better user experience
    #   and is compatible with the remainder of the V2 Maps API.
    # - If you are using an AWS SDK or the AWS CLI, note that the Maps API
    #   version 2 is found under `geo-maps` or `geo_maps`, not under
    #   `location`.
    # - Since `Grab` is not yet fully supported in Maps API version 2, we
    #   recommend you continue using API version 1 when using `Grab`.
    # - Start your version 2 API journey with the [Maps V2 API
    #   Reference](https://docs.aws.amazon.com/location/latest/APIReference/API_Operations_Amazon_Location_Service_Maps_V2.html)
    #   or the [Developer
    #   Guide](https://docs.aws.amazon.com/location/latest/developerguide/maps.html).
    #
    # Retrieves glyphs used to display labels on a map.
    rest_operation get_map_glyphs, "GetMapGlyphs", ::AWS::Location::GetMapGlyphsRequest, ::AWS::Location::GetMapGlyphsResponse, "GET", "/maps/v0/maps/{MapName}/glyphs/{FontStack}/{FontUnicodeRange}", path_shape: "GetMapGlyphsRequest", decode: :response,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMAPGLYPHS},
      host_prefix: "maps."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend upgrading to
    # [`GetSprites`](https://docs.aws.amazon.com/location/latest/APIReference/API_geomaps_GetSprites.html)
    # unless you require `Grab` data.
    #
    # - `GetMapSprites` is part of a previous Amazon Location Service Maps
    #   API (version 1) which has been superseded by a more intuitive,
    #   powerful, and complete API (version 2).
    # - The version 2 `GetSprites` operation gives a better user experience
    #   and is compatible with the remainder of the V2 Maps API.
    # - If you are using an AWS SDK or the AWS CLI, note that the Maps API
    #   version 2 is found under `geo-maps` or `geo_maps`, not under
    #   `location`.
    # - Since `Grab` is not yet fully supported in Maps API version 2, we
    #   recommend you continue using API version 1 when using `Grab`.
    # - Start your version 2 API journey with the [Maps V2 API
    #   Reference](https://docs.aws.amazon.com/location/latest/APIReference/API_Operations_Amazon_Location_Service_Maps_V2.html)
    #   or the [Developer
    #   Guide](https://docs.aws.amazon.com/location/latest/developerguide/maps.html).
    #
    # Retrieves the sprite sheet corresponding to a map resource. The sprite
    # sheet is a PNG image paired with a JSON document describing the
    # offsets of individual icons that will be displayed on a rendered map.
    rest_operation get_map_sprites, "GetMapSprites", ::AWS::Location::GetMapSpritesRequest, ::AWS::Location::GetMapSpritesResponse, "GET", "/maps/v0/maps/{MapName}/sprites/{FileName}", path_shape: "GetMapSpritesRequest", decode: :response,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMAPSPRITES},
      host_prefix: "maps."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend upgrading to
    # [`GetStyleDescriptor`](https://docs.aws.amazon.com/location/latest/APIReference/API_geomaps_GetStyleDescriptor.html)
    # unless you require `Grab` data.
    #
    # - `GetMapStyleDescriptor` is part of a previous Amazon Location
    #   Service Maps API (version 1) which has been superseded by a more
    #   intuitive, powerful, and complete API (version 2).
    # - The version 2 `GetStyleDescriptor` operation gives a better user
    #   experience and is compatible with the remainder of the V2 Maps API.
    # - If you are using an AWS SDK or the AWS CLI, note that the Maps API
    #   version 2 is found under `geo-maps` or `geo_maps`, not under
    #   `location`.
    # - Since `Grab` is not yet fully supported in Maps API version 2, we
    #   recommend you continue using API version 1 when using `Grab`.
    # - Start your version 2 API journey with the [Maps V2 API
    #   Reference](https://docs.aws.amazon.com/location/latest/APIReference/API_Operations_Amazon_Location_Service_Maps_V2.html)
    #   or the [Developer
    #   Guide](https://docs.aws.amazon.com/location/latest/developerguide/maps.html).
    #
    # Retrieves the map style descriptor from a map resource.
    #
    # The style descriptor contains speciﬁcations on how features render
    # on a map. For example, what data to display, what order to display the
    # data in, and the style for the data. Style descriptors follow the
    # Mapbox Style Specification.
    rest_operation get_map_style_descriptor, "GetMapStyleDescriptor", ::AWS::Location::GetMapStyleDescriptorRequest, ::AWS::Location::GetMapStyleDescriptorResponse, "GET", "/maps/v0/maps/{MapName}/style-descriptor", path_shape: "GetMapStyleDescriptorRequest", decode: :response,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMAPSTYLEDESCRIPTOR},
      host_prefix: "maps."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend upgrading to
    # [`GetTile`](https://docs.aws.amazon.com/location/latest/APIReference/API_geomaps_GetTile.html)
    # unless you require `Grab` data.
    #
    # - `GetMapTile` is part of a previous Amazon Location Service Maps API
    #   (version 1) which has been superseded by a more intuitive, powerful,
    #   and complete API (version 2).
    # - The version 2 `GetTile` operation gives a better user experience and
    #   is compatible with the remainder of the V2 Maps API.
    # - If you are using an AWS SDK or the AWS CLI, note that the Maps API
    #   version 2 is found under `geo-maps` or `geo_maps`, not under
    #   `location`.
    # - Since `Grab` is not yet fully supported in Maps API version 2, we
    #   recommend you continue using API version 1 when using `Grab`.
    # - Start your version 2 API journey with the [Maps V2 API
    #   Reference](https://docs.aws.amazon.com/location/latest/APIReference/API_Operations_Amazon_Location_Service_Maps_V2.html)
    #   or the [Developer
    #   Guide](https://docs.aws.amazon.com/location/latest/developerguide/maps.html).
    #
    # Retrieves a vector data tile from the map resource. Map tiles are used
    # by clients to render a map. they're addressed using a grid arrangement
    # with an X coordinate, Y coordinate, and Z (zoom) level.
    #
    # The origin (0, 0) is the top left of the map. Increasing the zoom
    # level by 1 doubles both the X and Y dimensions, so a tile containing
    # data for the entire world at (0/0/0) will be split into 4 tiles at
    # zoom 1 (1/0/0, 1/0/1, 1/1/0, 1/1/1).
    rest_operation get_map_tile, "GetMapTile", ::AWS::Location::GetMapTileRequest, ::AWS::Location::GetMapTileResponse, "GET", "/maps/v0/maps/{MapName}/tiles/{Z}/{X}/{Y}", path_shape: "GetMapTileRequest", decode: :response,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMAPTILE},
      host_prefix: "maps."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend you upgrade to the Places API V2 unless you
    # require Grab data.
    #
    # - `DescribePlaceIndex` is part of a previous Amazon Location Service
    #   Places API (version 1) which has been superseded by a more
    #   intuitive, powerful, and complete API (version 2).
    # - The Places API version 2 has a simplified interface that can be used
    #   without creating or managing place index resources.
    # - If you are using an Amazon Web Services SDK or the Amazon Web
    #   Services CLI, note that the Places API version 2 is found under
    #   `geo-places` or `geo_places`, not under `location`.
    # - Since Grab is not yet fully supported in Places API version 2, we
    #   recommend you continue using API version 1 when using Grab.
    # - Start your version 2 API journey with the Places V2 [API
    #   Reference](/location/latest/APIReference/API_Operations_Amazon_Location_Service_Places_V2.html)
    #   or the [Developer
    #   Guide](/location/latest/developerguide/places.html).
    #
    # Retrieves the place index resource details.
    rest_operation describe_place_index, "DescribePlaceIndex", ::AWS::Location::DescribePlaceIndexRequest, ::AWS::Location::DescribePlaceIndexResponse, "GET", "/places/v0/indexes/{IndexName}", path_shape: "DescribePlaceIndexRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEPLACEINDEX},
      host_prefix: "cp.places."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend you upgrade to the Places API V2 unless you
    # require Grab data.
    #
    # - `UpdatePlaceIndex` is part of a previous Amazon Location Service
    #   Places API (version 1) which has been superseded by a more
    #   intuitive, powerful, and complete API (version 2).
    # - The Places API version 2 has a simplified interface that can be used
    #   without creating or managing place index resources.
    # - If you are using an Amazon Web Services SDK or the Amazon Web
    #   Services CLI, note that the Places API version 2 is found under
    #   `geo-places` or `geo_places`, not under `location`.
    # - Since Grab is not yet fully supported in Places API version 2, we
    #   recommend you continue using API version 1 when using Grab.
    # - Start your version 2 API journey with the Places V2 [API
    #   Reference](/location/latest/APIReference/API_Operations_Amazon_Location_Service_Places_V2.html)
    #   or the [Developer
    #   Guide](/location/latest/developerguide/places.html).
    #
    # Updates the specified properties of a given place index resource.
    rest_operation update_place_index, "UpdatePlaceIndex", ::AWS::Location::UpdatePlaceIndexRequest, ::AWS::Location::UpdatePlaceIndexResponse, "PATCH", "/places/v0/indexes/{IndexName}", path_shape: "UpdatePlaceIndexRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEPLACEINDEX},
      host_prefix: "cp.places."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend you upgrade to the Places API V2 unless you
    # require Grab data.
    #
    # - `DeletePlaceIndex` is part of a previous Amazon Location Service
    #   Places API (version 1) which has been superseded by a more
    #   intuitive, powerful, and complete API (version 2).
    # - The Places API version 2 has a simplified interface that can be used
    #   without creating or managing place index resources.
    # - If you are using an Amazon Web Services SDK or the Amazon Web
    #   Services CLI, note that the Places API version 2 is found under
    #   `geo-places` or `geo_places`, not under `location`.
    # - Since Grab is not yet fully supported in Places API version 2, we
    #   recommend you continue using API version 1 when using Grab.
    # - Start your version 2 API journey with the Places V2 [API
    #   Reference](/location/latest/APIReference/API_Operations_Amazon_Location_Service_Places_V2.html)
    #   or the [Developer
    #   Guide](/location/latest/developerguide/places.html).
    #
    # Deletes a place index resource from your Amazon Web Services account.
    #
    # **Note:**
    #
    # This operation deletes the resource permanently.
    rest_operation delete_place_index, "DeletePlaceIndex", ::AWS::Location::DeletePlaceIndexRequest, ::AWS::Location::DeletePlaceIndexResponse, "DELETE", "/places/v0/indexes/{IndexName}", path_shape: "DeletePlaceIndexRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPLACEINDEX},
      host_prefix: "cp.places."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend you upgrade to the Places API V2 unless you
    # require Grab data.
    #
    # - `CreatePlaceIndex` is part of a previous Amazon Location Service
    #   Places API (version 1) which has been superseded by a more
    #   intuitive, powerful, and complete API (version 2).
    # - The Places API version 2 has a simplified interface that can be used
    #   without creating or managing place index resources.
    # - If you are using an Amazon Web Services SDK or the Amazon Web
    #   Services CLI, note that the Places API version 2 is found under
    #   `geo-places` or `geo_places`, not under `location`.
    # - Since Grab is not yet fully supported in Places API version 2, we
    #   recommend you continue using API version 1 when using Grab.
    # - Start your version 2 API journey with the Places V2 [API
    #   Reference](/location/latest/APIReference/API_Operations_Amazon_Location_Service_Places_V2.html)
    #   or the [Developer
    #   Guide](/location/latest/developerguide/places.html).
    #
    # Creates a place index resource in your Amazon Web Services account.
    # Use a place index resource to geocode addresses and other text queries
    # by using the `SearchPlaceIndexForText` operation, and reverse geocode
    # coordinates by using the `SearchPlaceIndexForPosition` operation, and
    # enable autosuggestions by using the `SearchPlaceIndexForSuggestions`
    # operation.
    #
    # **Note:**
    #
    # If your application is tracking or routing assets you use in your
    # business, such as delivery vehicles or employees, you must not use
    # Esri as your geolocation provider. See section 82 of the [Amazon Web
    # Services service terms](http://aws.amazon.com/service-terms) for more
    # details.
    rest_operation create_place_index, "CreatePlaceIndex", ::AWS::Location::CreatePlaceIndexRequest, ::AWS::Location::CreatePlaceIndexResponse, "POST", "/places/v0/indexes",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEPLACEINDEX},
      host_prefix: "cp.places."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend you upgrade to the Places API V2 unless you
    # require Grab data.
    #
    # - `ListPlaceIndexes` is part of a previous Amazon Location Service
    #   Places API (version 1) which has been superseded by a more
    #   intuitive, powerful, and complete API (version 2).
    # - The Places API version 2 has a simplified interface that can be used
    #   without creating or managing place index resources.
    # - If you are using an Amazon Web Services SDK or the Amazon Web
    #   Services CLI, note that the Places API version 2 is found under
    #   `geo-places` or `geo_places`, not under `location`.
    # - Since Grab is not yet fully supported in Places API version 2, we
    #   recommend you continue using API version 1 when using Grab.
    # - Start your version 2 API journey with the Places V2 [API
    #   Reference](/location/latest/APIReference/API_Operations_Amazon_Location_Service_Places_V2.html)
    #   or the [Developer
    #   Guide](/location/latest/developerguide/places.html).
    #
    # Lists place index resources in your Amazon Web Services account.
    rest_operation list_place_indexes, "ListPlaceIndexes", ::AWS::Location::ListPlaceIndexesRequest, ::AWS::Location::ListPlaceIndexesResponse, "POST", "/places/v0/list-indexes",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTPLACEINDEXES},
      host_prefix: "cp.places."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend you upgrade to the [V2
    # `GetPlace`](/location/latest/APIReference/API_geoplaces_GetPlace.html)
    # operation unless you require Grab data.
    #
    # - This version of `GetPlace` is part of a previous Amazon Location
    #   Service Places API (version 1) which has been superseded by a more
    #   intuitive, powerful, and complete API (version 2).
    # - Version 2 of the `GetPlace` operation interoperates with the rest of
    #   the Places V2 API, while this version does not.
    # - If you are using an Amazon Web Services SDK or the Amazon Web
    #   Services CLI, note that the Places API version 2 is found under
    #   `geo-places` or `geo_places`, not under `location`.
    # - Since Grab is not yet fully supported in Places API version 2, we
    #   recommend you continue using API version 1 when using Grab.
    # - Start your version 2 API journey with the Places V2 [API
    #   Reference](/location/latest/APIReference/API_Operations_Amazon_Location_Service_Places_V2.html)
    #   or the [Developer
    #   Guide](/location/latest/developerguide/places.html).
    #
    # Finds a place by its unique ID. A `PlaceId` is returned by other
    # search operations.
    #
    # **Note:**
    #
    # A PlaceId is valid only if all of the following are the same in the
    # original search request and the call to `GetPlace`.
    #
    # - Customer Amazon Web Services account
    # - Amazon Web Services Region
    # - Data provider specified in the place index resource
    #
    # **Note:**
    #
    # If your Place index resource is configured with Grab as your
    # geolocation provider and Storage as Intended use, the GetPlace
    # operation is unavailable. For more information, see [AWS service
    # terms](http://aws.amazon.com/service-terms).
    rest_operation get_place, "GetPlace", ::AWS::Location::GetPlaceRequest, ::AWS::Location::GetPlaceResponse, "GET", "/places/v0/indexes/{IndexName}/places/{PlaceId}", path_shape: "GetPlaceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPLACE},
      host_prefix: "places."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend you upgrade to
    # [`ReverseGeocode`](/location/latest/APIReference/API_geoplaces_ReverseGeocode.html)
    # or
    # [`SearchNearby`](/location/latest/APIReference/API_geoplaces_SearchNearby.html)
    # unless you require Grab data.
    #
    # - `SearchPlaceIndexForPosition` is part of a previous Amazon Location
    #   Service Places API (version 1) which has been superseded by a more
    #   intuitive, powerful, and complete API (version 2).
    # - The version 2 `ReverseGeocode` operation gives better results in the
    #   address reverse-geocoding use case, while the version 2
    #   `SearchNearby` operation gives better results when searching for
    #   businesses and points of interest near a specific location.
    # - If you are using an Amazon Web Services SDK or the Amazon Web
    #   Services CLI, note that the Places API version 2 is found under
    #   `geo-places` or `geo_places`, not under `location`.
    # - Since Grab is not yet fully supported in Places API version 2, we
    #   recommend you continue using API version 1 when using Grab.
    #
    # Reverse geocodes a given coordinate and returns a legible address.
    # Allows you to search for Places or points of interest near a given
    # position.
    rest_operation search_place_index_for_position, "SearchPlaceIndexForPosition", ::AWS::Location::SearchPlaceIndexForPositionRequest, ::AWS::Location::SearchPlaceIndexForPositionResponse, "POST", "/places/v0/indexes/{IndexName}/search/position", path_shape: "SearchPlaceIndexForPositionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHPLACEINDEXFORPOSITION},
      host_prefix: "places."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend you upgrade to
    # [`Suggest`](/location/latest/APIReference/API_geoplaces_Suggest.html)
    # or
    # [`Autocomplete`](/location/latest/APIReference/API_geoplaces_Autocomplete.html)
    # unless you require Grab data.
    #
    # - `SearchPlaceIndexForSuggestions` is part of a previous Amazon
    #   Location Service Places API (version 1) which has been superseded by
    #   a more intuitive, powerful, and complete API (version 2).
    # - The version 2 `Suggest` operation gives better results for typeahead
    #   place search suggestions with fuzzy matching, while the version 2
    #   `Autocomplete` operation gives better results for address completion
    #   based on partial input.
    # - If you are using an Amazon Web Services SDK or the Amazon Web
    #   Services CLI, note that the Places API version 2 is found under
    #   `geo-places` or `geo_places`, not under `location`.
    # - Since Grab is not yet fully supported in Places API version 2, we
    #   recommend you continue using API version 1 when using Grab.
    #
    # Generates suggestions for addresses and points of interest based on
    # partial or misspelled free-form text. This operation is also known as
    # autocomplete, autosuggest, or fuzzy matching.
    #
    # Optional parameters let you narrow your search results by bounding box
    # or country, or bias your search toward a specific position on the
    # globe.
    #
    # **Note:**
    #
    # You can search for suggested place names near a specified position by
    # using `BiasPosition`, or filter results within a bounding box by using
    # `FilterBBox`. These parameters are mutually exclusive; using both
    # `BiasPosition` and `FilterBBox` in the same command returns an error.
    rest_operation search_place_index_for_suggestions, "SearchPlaceIndexForSuggestions", ::AWS::Location::SearchPlaceIndexForSuggestionsRequest, ::AWS::Location::SearchPlaceIndexForSuggestionsResponse, "POST", "/places/v0/indexes/{IndexName}/search/suggestions", path_shape: "SearchPlaceIndexForSuggestionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHPLACEINDEXFORSUGGESTIONS},
      host_prefix: "places."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend you upgrade to
    # [`Geocode`](/location/latest/APIReference/API_geoplaces_Geocode.html)
    # or
    # [`SearchText`](/location/latest/APIReference/API_geoplaces_SearchText.html)
    # unless you require Grab data.
    #
    # - `SearchPlaceIndexForText` is part of a previous Amazon Location
    #   Service Places API (version 1) which has been superseded by a more
    #   intuitive, powerful, and complete API (version 2).
    # - The version 2 `Geocode` operation gives better results in the
    #   address geocoding use case, while the version 2 `SearchText`
    #   operation gives better results when searching for businesses and
    #   points of interest.
    # - If you are using an Amazon Web Services SDK or the Amazon Web
    #   Services CLI, note that the Places API version 2 is found under
    #   `geo-places` or `geo_places`, not under `location`.
    # - Since Grab is not yet fully supported in Places API version 2, we
    #   recommend you continue using API version 1 when using Grab.
    #
    # Geocodes free-form text, such as an address, name, city, or region to
    # allow you to search for Places or points of interest.
    #
    # Optional parameters let you narrow your search results by bounding box
    # or country, or bias your search toward a specific position on the
    # globe.
    #
    # **Note:**
    #
    # You can search for places near a given position using `BiasPosition`,
    # or filter results within a bounding box using `FilterBBox`. Providing
    # both parameters simultaneously returns an error.
    #
    # Search results are returned in order of highest to lowest relevance.
    rest_operation search_place_index_for_text, "SearchPlaceIndexForText", ::AWS::Location::SearchPlaceIndexForTextRequest, ::AWS::Location::SearchPlaceIndexForTextResponse, "POST", "/places/v0/indexes/{IndexName}/search/text", path_shape: "SearchPlaceIndexForTextRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHPLACEINDEXFORTEXT},
      host_prefix: "places."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend you upgrade to the Routes API V2 unless you
    # require Grab data.
    #
    # - `DescribeRouteCalculator` is part of a previous Amazon Location
    #   Service Routes API (version 1) which has been superseded by a more
    #   intuitive, powerful, and complete API (version 2).
    # - The Routes API version 2 has a simplified interface that can be used
    #   without creating or managing route calculator resources.
    # - If you are using an Amazon Web Services SDK or the Amazon Web
    #   Services CLI, note that the Routes API version 2 is found under
    #   `geo-routes` or `geo_routes`, not under `location`.
    # - Since Grab is not yet fully supported in Routes API version 2, we
    #   recommend you continue using API version 1 when using Grab.
    # - Start your version 2 API journey with the Routes V2 [API
    #   Reference](/location/latest/APIReference/API_Operations_Amazon_Location_Service_Routes_V2.html)
    #   or the [Developer
    #   Guide](/location/latest/developerguide/routes.html).
    #
    # Retrieves the route calculator resource details.
    rest_operation describe_route_calculator, "DescribeRouteCalculator", ::AWS::Location::DescribeRouteCalculatorRequest, ::AWS::Location::DescribeRouteCalculatorResponse, "GET", "/routes/v0/calculators/{CalculatorName}", path_shape: "DescribeRouteCalculatorRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEROUTECALCULATOR},
      host_prefix: "cp.routes."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend you upgrade to the Routes API V2 unless you
    # require Grab data.
    #
    # - `UpdateRouteCalculator` is part of a previous Amazon Location
    #   Service Routes API (version 1) which has been superseded by a more
    #   intuitive, powerful, and complete API (version 2).
    # - The Routes API version 2 has a simplified interface that can be used
    #   without creating or managing route calculator resources.
    # - If you are using an Amazon Web Services SDK or the Amazon Web
    #   Services CLI, note that the Routes API version 2 is found under
    #   `geo-routes` or `geo_routes`, not under `location`.
    # - Since Grab is not yet fully supported in Routes API version 2, we
    #   recommend you continue using API version 1 when using Grab.
    # - Start your version 2 API journey with the Routes V2 [API
    #   Reference](/location/latest/APIReference/API_Operations_Amazon_Location_Service_Routes_V2.html)
    #   or the [Developer
    #   Guide](/location/latest/developerguide/routes.html).
    #
    # Updates the specified properties for a given route calculator
    # resource.
    rest_operation update_route_calculator, "UpdateRouteCalculator", ::AWS::Location::UpdateRouteCalculatorRequest, ::AWS::Location::UpdateRouteCalculatorResponse, "PATCH", "/routes/v0/calculators/{CalculatorName}", path_shape: "UpdateRouteCalculatorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEROUTECALCULATOR},
      host_prefix: "cp.routes."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend you upgrade to the Routes API V2 unless you
    # require Grab data.
    #
    # - `DeleteRouteCalculator` is part of a previous Amazon Location
    #   Service Routes API (version 1) which has been superseded by a more
    #   intuitive, powerful, and complete API (version 2).
    # - The Routes API version 2 has a simplified interface that can be used
    #   without creating or managing route calculator resources.
    # - If you are using an Amazon Web Services SDK or the Amazon Web
    #   Services CLI, note that the Routes API version 2 is found under
    #   `geo-routes` or `geo_routes`, not under `location`.
    # - Since Grab is not yet fully supported in Routes API version 2, we
    #   recommend you continue using API version 1 when using Grab.
    # - Start your version 2 API journey with the Routes V2 [API
    #   Reference](/location/latest/APIReference/API_Operations_Amazon_Location_Service_Routes_V2.html)
    #   or the [Developer
    #   Guide](/location/latest/developerguide/routes.html).
    #
    # Deletes a route calculator resource from your Amazon Web Services
    # account.
    #
    # **Note:**
    #
    # This operation deletes the resource permanently.
    rest_operation delete_route_calculator, "DeleteRouteCalculator", ::AWS::Location::DeleteRouteCalculatorRequest, ::AWS::Location::DeleteRouteCalculatorResponse, "DELETE", "/routes/v0/calculators/{CalculatorName}", path_shape: "DeleteRouteCalculatorRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEROUTECALCULATOR},
      host_prefix: "cp.routes."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend you upgrade to the Routes API V2 unless you
    # require Grab data.
    #
    # - `CreateRouteCalculator` is part of a previous Amazon Location
    #   Service Routes API (version 1) which has been superseded by a more
    #   intuitive, powerful, and complete API (version 2).
    # - The Routes API version 2 has a simplified interface that can be used
    #   without creating or managing route calculator resources.
    # - If you are using an Amazon Web Services SDK or the Amazon Web
    #   Services CLI, note that the Routes API version 2 is found under
    #   `geo-routes` or `geo_routes`, not under `location`.
    # - Since Grab is not yet fully supported in Routes API version 2, we
    #   recommend you continue using API version 1 when using Grab.
    # - Start your version 2 API journey with the Routes V2 [API
    #   Reference](/location/latest/APIReference/API_Operations_Amazon_Location_Service_Routes_V2.html)
    #   or the [Developer
    #   Guide](/location/latest/developerguide/routes.html).
    #
    # Creates a route calculator resource in your Amazon Web Services
    # account.
    #
    # You can send requests to a route calculator resource to estimate
    # travel time, distance, and get directions. A route calculator sources
    # traffic and road network data from your chosen data provider.
    #
    # **Note:**
    #
    # If your application is tracking or routing assets you use in your
    # business, such as delivery vehicles or employees, you must not use
    # Esri as your geolocation provider. See section 82 of the [Amazon Web
    # Services service terms](http://aws.amazon.com/service-terms) for more
    # details.
    rest_operation create_route_calculator, "CreateRouteCalculator", ::AWS::Location::CreateRouteCalculatorRequest, ::AWS::Location::CreateRouteCalculatorResponse, "POST", "/routes/v0/calculators",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEROUTECALCULATOR},
      host_prefix: "cp.routes."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend you upgrade to the Routes API V2 unless you
    # require Grab data.
    #
    # - `ListRouteCalculators` is part of a previous Amazon Location Service
    #   Routes API (version 1) which has been superseded by a more
    #   intuitive, powerful, and complete API (version 2).
    # - The Routes API version 2 has a simplified interface that can be used
    #   without creating or managing route calculator resources.
    # - If you are using an Amazon Web Services SDK or the Amazon Web
    #   Services CLI, note that the Routes API version 2 is found under
    #   `geo-routes` or `geo_routes`, not under `location`.
    # - Since Grab is not yet fully supported in Routes API version 2, we
    #   recommend you continue using API version 1 when using Grab.
    # - Start your version 2 API journey with the Routes V2 [API
    #   Reference](/location/latest/APIReference/API_Operations_Amazon_Location_Service_Routes_V2.html)
    #   or the [Developer
    #   Guide](/location/latest/developerguide/routes.html).
    #
    # Lists route calculator resources in your Amazon Web Services account.
    rest_operation list_route_calculators, "ListRouteCalculators", ::AWS::Location::ListRouteCalculatorsRequest, ::AWS::Location::ListRouteCalculatorsResponse, "POST", "/routes/v0/list-calculators",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTROUTECALCULATORS},
      host_prefix: "cp.routes."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend you upgrade to
    # [`CalculateRoutes`](/location/latest/APIReference/API_CalculateRoutes.html)
    # or
    # [`CalculateIsolines`](/location/latest/APIReference/API_CalculateIsolines.html)
    # unless you require Grab data.
    #
    # - `CalculateRoute` is part of a previous Amazon Location Service
    #   Routes API (version 1) which has been superseded by a more
    #   intuitive, powerful, and complete API (version 2).
    # - The version 2 `CalculateRoutes` operation gives better results for
    #   point-to-point routing, while the version 2 `CalculateIsolines`
    #   operation adds support for calculating service areas and travel time
    #   envelopes.
    # - If you are using an Amazon Web Services SDK or the Amazon Web
    #   Services CLI, note that the Routes API version 2 is found under
    #   `geo-routes` or `geo_routes`, not under `location`.
    # - Since Grab is not yet fully supported in Routes API version 2, we
    #   recommend you continue using API version 1 when using Grab.
    #
    # [Calculates a
    # route](https://docs.aws.amazon.com/location/previous/developerguide/calculate-route.html)
    # given the following required parameters: `DeparturePosition` and
    # `DestinationPosition`. Requires that you first [create a route
    # calculator
    # resource](https://docs.aws.amazon.com/location-routes/latest/APIReference/API_CreateRouteCalculator.html).
    #
    # By default, a request that doesn't specify a departure time uses the
    # best time of day to travel with the best traffic conditions when
    # calculating the route.
    #
    # Additional options include:
    #
    # - [Specifying a departure
    #   time](https://docs.aws.amazon.com/location/previous/developerguide/departure-time.html)
    #   using either `DepartureTime` or `DepartNow`. This calculates a route
    #   based on predictive traffic data at the given time. You can't
    #   specify both `DepartureTime` and `DepartNow` in a single request.
    #   Specifying both parameters returns a validation error.
    # - [Specifying a travel
    #   mode](https://docs.aws.amazon.com/location/previous/developerguide/travel-mode.html)
    #   using TravelMode sets the transportation mode used to calculate the
    #   routes. This also lets you specify additional route preferences in
    #   `CarModeOptions` if traveling by `Car`, or `TruckModeOptions` if
    #   traveling by `Truck`. If you specify `walking` for the travel mode
    #   and your data provider is Esri, the start and destination must be
    #   within 40km.
    rest_operation calculate_route, "CalculateRoute", ::AWS::Location::CalculateRouteRequest, ::AWS::Location::CalculateRouteResponse, "POST", "/routes/v0/calculators/{CalculatorName}/calculate/route", path_shape: "CalculateRouteRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CALCULATEROUTE},
      host_prefix: "routes."

    # **Important:**
    #
    # This operation is no longer current and may be deprecated in the
    # future. We recommend you upgrade to the [V2
    # `CalculateRouteMatrix`](/location/latest/APIReference/API_CalculateRouteMatrix.html)
    # unless you require Grab data.
    #
    # - This version of `CalculateRouteMatrix` is part of a previous Amazon
    #   Location Service Routes API (version 1) which has been superseded by
    #   a more intuitive, powerful, and complete API (version 2).
    # - The version 2 `CalculateRouteMatrix` operation gives better results
    #   for matrix routing calculations.
    # - If you are using an Amazon Web Services SDK or the Amazon Web
    #   Services CLI, note that the Routes API version 2 is found under
    #   `geo-routes` or `geo_routes`, not under `location`.
    # - Since Grab is not yet fully supported in Routes API version 2, we
    #   recommend you continue using API version 1 when using Grab.
    # - Start your version 2 API journey with the Routes V2 [API
    #   Reference](/location/latest/APIReference/API_Operations_Amazon_Location_Service_Routes_V2.html)
    #   or the [Developer
    #   Guide](/location/latest/developerguide/routes.html).
    #
    # [Calculates a route
    # matrix](https://docs.aws.amazon.com/location/previous/developerguide/calculate-route-matrix.html)
    # given the following required parameters: `DeparturePositions` and
    # `DestinationPositions`. `CalculateRouteMatrix` calculates routes and
    # returns the travel time and travel distance from each departure
    # position to each destination position in the request. For example,
    # given departure positions A and B, and destination positions X and Y,
    # `CalculateRouteMatrix` will return time and distance for routes from A
    # to X, A to Y, B to X, and B to Y (in that order). The number of
    # results returned (and routes calculated) will be the number of
    # `DeparturePositions` times the number of `DestinationPositions`.
    #
    # **Note:**
    #
    # Your account is charged for each route calculated, not the number of
    # requests.
    #
    # Requires that you first [create a route calculator
    # resource](https://docs.aws.amazon.com/location-routes/latest/APIReference/API_CreateRouteCalculator.html).
    #
    # By default, a request that doesn't specify a departure time uses the
    # best time of day to travel with the best traffic conditions when
    # calculating routes.
    #
    # Additional options include:
    #
    # - [Specifying a departure
    #   time](https://docs.aws.amazon.com/location/previous/developerguide/departure-time.html)
    #   using either `DepartureTime` or `DepartNow`. This calculates routes
    #   based on predictive traffic data at the given time. You can't
    #   specify both `DepartureTime` and `DepartNow` in a single request.
    #   Specifying both parameters returns a validation error.
    # - [Specifying a travel
    #   mode](https://docs.aws.amazon.com/location/previous/developerguide/travel-mode.html)
    #   using TravelMode sets the transportation mode used to calculate the
    #   routes. This also lets you specify additional route preferences in
    #   `CarModeOptions` if traveling by `Car`, or `TruckModeOptions` if
    #   traveling by `Truck`.
    rest_operation calculate_route_matrix, "CalculateRouteMatrix", ::AWS::Location::CalculateRouteMatrixRequest, ::AWS::Location::CalculateRouteMatrixResponse, "POST", "/routes/v0/calculators/{CalculatorName}/calculate/route-matrix", path_shape: "CalculateRouteMatrixRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CALCULATEROUTEMATRIX},
      host_prefix: "routes."

    # Retrieves the tracker resource details.
    rest_operation describe_tracker, "DescribeTracker", ::AWS::Location::DescribeTrackerRequest, ::AWS::Location::DescribeTrackerResponse, "GET", "/tracking/v0/trackers/{TrackerName}", path_shape: "DescribeTrackerRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DESCRIBETRACKER},
      host_prefix: "cp.tracking."

    # Updates the specified properties of a given tracker resource.
    rest_operation update_tracker, "UpdateTracker", ::AWS::Location::UpdateTrackerRequest, ::AWS::Location::UpdateTrackerResponse, "PATCH", "/tracking/v0/trackers/{TrackerName}", path_shape: "UpdateTrackerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATETRACKER},
      host_prefix: "cp.tracking."

    # Deletes a tracker resource from your Amazon Web Services account.
    #
    # **Note:**
    #
    # This operation deletes the resource permanently. If the tracker
    # resource is in use, you may encounter an error. Make sure that the
    # target resource isn't a dependency for your applications.
    rest_operation delete_tracker, "DeleteTracker", ::AWS::Location::DeleteTrackerRequest, ::AWS::Location::DeleteTrackerResponse, "DELETE", "/tracking/v0/trackers/{TrackerName}", path_shape: "DeleteTrackerRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETETRACKER},
      host_prefix: "cp.tracking."

    # Creates a tracker resource in your Amazon Web Services account, which
    # lets you retrieve current and historical location of devices.
    rest_operation create_tracker, "CreateTracker", ::AWS::Location::CreateTrackerRequest, ::AWS::Location::CreateTrackerResponse, "POST", "/tracking/v0/trackers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATETRACKER},
      host_prefix: "cp.tracking."

    # Lists tracker resources in your Amazon Web Services account.
    rest_operation list_trackers, "ListTrackers", ::AWS::Location::ListTrackersRequest, ::AWS::Location::ListTrackersResponse, "POST", "/tracking/v0/list-trackers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTTRACKERS},
      host_prefix: "cp.tracking."

    # Creates an association between a geofence collection and a tracker
    # resource. This allows the tracker resource to communicate location
    # data to the linked geofence collection.
    #
    # You can associate up to five geofence collections to each tracker
    # resource.
    #
    # **Note:**
    #
    # Currently not supported — Cross-account configurations, such as
    # creating associations between a tracker resource in one account and a
    # geofence collection in another account.
    rest_operation associate_tracker_consumer, "AssociateTrackerConsumer", ::AWS::Location::AssociateTrackerConsumerRequest, ::AWS::Location::AssociateTrackerConsumerResponse, "POST", "/tracking/v0/trackers/{TrackerName}/consumers", path_shape: "AssociateTrackerConsumerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATETRACKERCONSUMER},
      host_prefix: "cp.tracking."

    # Deletes the position history of one or more devices from a tracker
    # resource.
    rest_operation batch_delete_device_position_history, "BatchDeleteDevicePositionHistory", ::AWS::Location::BatchDeleteDevicePositionHistoryRequest, ::AWS::Location::BatchDeleteDevicePositionHistoryResponse, "POST", "/tracking/v0/trackers/{TrackerName}/delete-positions", path_shape: "BatchDeleteDevicePositionHistoryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHDELETEDEVICEPOSITIONHISTORY},
      host_prefix: "tracking."

    # Lists the latest device positions for requested devices.
    rest_operation batch_get_device_position, "BatchGetDevicePosition", ::AWS::Location::BatchGetDevicePositionRequest, ::AWS::Location::BatchGetDevicePositionResponse, "POST", "/tracking/v0/trackers/{TrackerName}/get-positions", path_shape: "BatchGetDevicePositionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHGETDEVICEPOSITION},
      host_prefix: "tracking."

    # Uploads position update data for one or more devices to a tracker
    # resource (up to 10 devices per batch). Amazon Location uses the data
    # when it reports the last known device position and position history.
    # Amazon Location retains location data for 30 days.
    #
    # **Note:**
    #
    # Position updates are handled based on the `PositionFiltering` property
    # of the tracker. When `PositionFiltering` is set to `TimeBased`,
    # updates are evaluated against linked geofence collections, and
    # location data is stored at a maximum of one position per 30 second
    # interval. If your update frequency is more often than every 30
    # seconds, only one update per 30 seconds is stored for each unique
    # device ID.
    #
    # When `PositionFiltering` is set to `DistanceBased` filtering, location
    # data is stored and evaluated against linked geofence collections only
    # if the device has moved more than 30 m (98.4 ft).
    #
    # When `PositionFiltering` is set to `AccuracyBased` filtering, location
    # data is stored and evaluated against linked geofence collections only
    # if the device has moved more than the measured accuracy. For example,
    # if two consecutive updates from a device have a horizontal accuracy of
    # 5 m and 10 m, the second update is neither stored or evaluated if the
    # device has moved less than 15 m. If `PositionFiltering` is set to
    # `AccuracyBased` filtering, Amazon Location uses the default value `{
    # "Horizontal": 0}` when accuracy is not provided on a
    # `DevicePositionUpdate`.
    rest_operation batch_update_device_position, "BatchUpdateDevicePosition", ::AWS::Location::BatchUpdateDevicePositionRequest, ::AWS::Location::BatchUpdateDevicePositionResponse, "POST", "/tracking/v0/trackers/{TrackerName}/positions", path_shape: "BatchUpdateDevicePositionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHUPDATEDEVICEPOSITION},
      host_prefix: "tracking."

    # Removes the association between a tracker resource and a geofence
    # collection.
    #
    # **Note:**
    #
    # Once you unlink a tracker resource from a geofence collection, the
    # tracker positions will no longer be automatically evaluated against
    # geofences.
    rest_operation disassociate_tracker_consumer, "DisassociateTrackerConsumer", ::AWS::Location::DisassociateTrackerConsumerRequest, ::AWS::Location::DisassociateTrackerConsumerResponse, "DELETE", "/tracking/v0/trackers/{TrackerName}/consumers/{ConsumerArn}", path_shape: "DisassociateTrackerConsumerRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATETRACKERCONSUMER},
      host_prefix: "cp.tracking."

    # Retrieves a device's most recent position according to its sample
    # time.
    #
    # **Note:**
    #
    # Device positions are deleted after 30 days.
    rest_operation get_device_position, "GetDevicePosition", ::AWS::Location::GetDevicePositionRequest, ::AWS::Location::GetDevicePositionResponse, "GET", "/tracking/v0/trackers/{TrackerName}/devices/{DeviceId}/positions/latest", path_shape: "GetDevicePositionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETDEVICEPOSITION},
      host_prefix: "tracking."

    # Retrieves the device position history from a tracker resource within a
    # specified range of time.
    #
    # **Note:**
    #
    # Device positions are deleted after 30 days.
    rest_operation get_device_position_history, "GetDevicePositionHistory", ::AWS::Location::GetDevicePositionHistoryRequest, ::AWS::Location::GetDevicePositionHistoryResponse, "POST", "/tracking/v0/trackers/{TrackerName}/devices/{DeviceId}/list-positions", path_shape: "GetDevicePositionHistoryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETDEVICEPOSITIONHISTORY},
      host_prefix: "tracking."

    # A batch request to retrieve all device positions.
    rest_operation list_device_positions, "ListDevicePositions", ::AWS::Location::ListDevicePositionsRequest, ::AWS::Location::ListDevicePositionsResponse, "POST", "/tracking/v0/trackers/{TrackerName}/list-positions", path_shape: "ListDevicePositionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTDEVICEPOSITIONS},
      host_prefix: "tracking."

    # Lists geofence collections currently associated to the given tracker
    # resource.
    rest_operation list_tracker_consumers, "ListTrackerConsumers", ::AWS::Location::ListTrackerConsumersRequest, ::AWS::Location::ListTrackerConsumersResponse, "POST", "/tracking/v0/trackers/{TrackerName}/list-consumers", path_shape: "ListTrackerConsumersRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTRACKERCONSUMERS},
      host_prefix: "cp.tracking."

    # Verifies the integrity of the device's position by determining if it
    # was reported behind a proxy, and by comparing it to an inferred
    # position estimated based on the device's state.
    #
    # **Note:**
    #
    # The Location Integrity SDK provides enhanced features related to
    # device verification, and it is available for use by request. To get
    # access to the SDK, contact [Sales
    # Support](https://aws.amazon.com/contact-us/sales-support/?pg=locationprice&cta=herobtn).
    rest_operation verify_device_position, "VerifyDevicePosition", ::AWS::Location::VerifyDevicePositionRequest, ::AWS::Location::VerifyDevicePositionResponse, "POST", "/tracking/v0/trackers/{TrackerName}/positions/verify", path_shape: "VerifyDevicePositionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_VERIFYDEVICEPOSITION},
      host_prefix: "tracking."

    def list_keys_pages(input : ListKeysRequest) : ::Iterator(ListKeysResponse)
      Paginators::ListKeys.new(self, input)
    end

    define_kwargs_overload(:list_keys_pages, ListKeysRequest, ::Iterator(ListKeysResponse))

    def list_keys_each_item(input : ListKeysRequest) : ::Iterator(ListKeysResponseEntry)
      list_keys_pages(input).flat_map do |page|
        page.entries || ::Array(ListKeysResponseEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_keys_each_item, ListKeysRequest, ::Iterator(ListKeysResponseEntry))

    def list_geofence_collections_pages(input : ListGeofenceCollectionsRequest) : ::Iterator(ListGeofenceCollectionsResponse)
      Paginators::ListGeofenceCollections.new(self, input)
    end

    define_kwargs_overload(:list_geofence_collections_pages, ListGeofenceCollectionsRequest, ::Iterator(ListGeofenceCollectionsResponse))

    def list_geofence_collections_each_item(input : ListGeofenceCollectionsRequest) : ::Iterator(ListGeofenceCollectionsResponseEntry)
      list_geofence_collections_pages(input).flat_map do |page|
        page.entries || ::Array(ListGeofenceCollectionsResponseEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_geofence_collections_each_item, ListGeofenceCollectionsRequest, ::Iterator(ListGeofenceCollectionsResponseEntry))

    def forecast_geofence_events_pages(input : ForecastGeofenceEventsRequest) : ::Iterator(ForecastGeofenceEventsResponse)
      Paginators::ForecastGeofenceEvents.new(self, input)
    end

    define_kwargs_overload(:forecast_geofence_events_pages, ForecastGeofenceEventsRequest, ::Iterator(ForecastGeofenceEventsResponse))

    def forecast_geofence_events_each_item(input : ForecastGeofenceEventsRequest) : ::Iterator(ForecastedEvent)
      forecast_geofence_events_pages(input).flat_map do |page|
        page.forecasted_events || ::Array(ForecastedEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:forecast_geofence_events_each_item, ForecastGeofenceEventsRequest, ::Iterator(ForecastedEvent))

    def list_geofences_pages(input : ListGeofencesRequest) : ::Iterator(ListGeofencesResponse)
      Paginators::ListGeofences.new(self, input)
    end

    define_kwargs_overload(:list_geofences_pages, ListGeofencesRequest, ::Iterator(ListGeofencesResponse))

    def list_geofences_each_item(input : ListGeofencesRequest) : ::Iterator(ListGeofenceResponseEntry)
      list_geofences_pages(input).flat_map do |page|
        page.entries || ::Array(ListGeofenceResponseEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_geofences_each_item, ListGeofencesRequest, ::Iterator(ListGeofenceResponseEntry))

    def list_jobs_pages(input : ListJobsRequest) : ::Iterator(ListJobsResponse)
      Paginators::ListJobs.new(self, input)
    end

    define_kwargs_overload(:list_jobs_pages, ListJobsRequest, ::Iterator(ListJobsResponse))

    def list_jobs_each_item(input : ListJobsRequest) : ::Iterator(ListJobsResponseEntry)
      list_jobs_pages(input).flat_map do |page|
        page.entries || ::Array(ListJobsResponseEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_jobs_each_item, ListJobsRequest, ::Iterator(ListJobsResponseEntry))

    def list_maps_pages(input : ListMapsRequest) : ::Iterator(ListMapsResponse)
      Paginators::ListMaps.new(self, input)
    end

    define_kwargs_overload(:list_maps_pages, ListMapsRequest, ::Iterator(ListMapsResponse))

    def list_maps_each_item(input : ListMapsRequest) : ::Iterator(ListMapsResponseEntry)
      list_maps_pages(input).flat_map do |page|
        page.entries || ::Array(ListMapsResponseEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_maps_each_item, ListMapsRequest, ::Iterator(ListMapsResponseEntry))

    def list_place_indexes_pages(input : ListPlaceIndexesRequest) : ::Iterator(ListPlaceIndexesResponse)
      Paginators::ListPlaceIndexes.new(self, input)
    end

    define_kwargs_overload(:list_place_indexes_pages, ListPlaceIndexesRequest, ::Iterator(ListPlaceIndexesResponse))

    def list_place_indexes_each_item(input : ListPlaceIndexesRequest) : ::Iterator(ListPlaceIndexesResponseEntry)
      list_place_indexes_pages(input).flat_map do |page|
        page.entries || ::Array(ListPlaceIndexesResponseEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_place_indexes_each_item, ListPlaceIndexesRequest, ::Iterator(ListPlaceIndexesResponseEntry))

    def list_route_calculators_pages(input : ListRouteCalculatorsRequest) : ::Iterator(ListRouteCalculatorsResponse)
      Paginators::ListRouteCalculators.new(self, input)
    end

    define_kwargs_overload(:list_route_calculators_pages, ListRouteCalculatorsRequest, ::Iterator(ListRouteCalculatorsResponse))

    def list_route_calculators_each_item(input : ListRouteCalculatorsRequest) : ::Iterator(ListRouteCalculatorsResponseEntry)
      list_route_calculators_pages(input).flat_map do |page|
        page.entries || ::Array(ListRouteCalculatorsResponseEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_route_calculators_each_item, ListRouteCalculatorsRequest, ::Iterator(ListRouteCalculatorsResponseEntry))

    def list_trackers_pages(input : ListTrackersRequest) : ::Iterator(ListTrackersResponse)
      Paginators::ListTrackers.new(self, input)
    end

    define_kwargs_overload(:list_trackers_pages, ListTrackersRequest, ::Iterator(ListTrackersResponse))

    def list_trackers_each_item(input : ListTrackersRequest) : ::Iterator(ListTrackersResponseEntry)
      list_trackers_pages(input).flat_map do |page|
        page.entries || ::Array(ListTrackersResponseEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_trackers_each_item, ListTrackersRequest, ::Iterator(ListTrackersResponseEntry))

    def get_device_position_history_pages(input : GetDevicePositionHistoryRequest) : ::Iterator(GetDevicePositionHistoryResponse)
      Paginators::GetDevicePositionHistory.new(self, input)
    end

    define_kwargs_overload(:get_device_position_history_pages, GetDevicePositionHistoryRequest, ::Iterator(GetDevicePositionHistoryResponse))

    def get_device_position_history_each_item(input : GetDevicePositionHistoryRequest) : ::Iterator(DevicePosition)
      get_device_position_history_pages(input).flat_map do |page|
        page.device_positions || ::Array(DevicePosition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_device_position_history_each_item, GetDevicePositionHistoryRequest, ::Iterator(DevicePosition))

    def list_device_positions_pages(input : ListDevicePositionsRequest) : ::Iterator(ListDevicePositionsResponse)
      Paginators::ListDevicePositions.new(self, input)
    end

    define_kwargs_overload(:list_device_positions_pages, ListDevicePositionsRequest, ::Iterator(ListDevicePositionsResponse))

    def list_device_positions_each_item(input : ListDevicePositionsRequest) : ::Iterator(ListDevicePositionsResponseEntry)
      list_device_positions_pages(input).flat_map do |page|
        page.entries || ::Array(ListDevicePositionsResponseEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_device_positions_each_item, ListDevicePositionsRequest, ::Iterator(ListDevicePositionsResponseEntry))

    def list_tracker_consumers_pages(input : ListTrackerConsumersRequest) : ::Iterator(ListTrackerConsumersResponse)
      Paginators::ListTrackerConsumers.new(self, input)
    end

    define_kwargs_overload(:list_tracker_consumers_pages, ListTrackerConsumersRequest, ::Iterator(ListTrackerConsumersResponse))

    def list_tracker_consumers_each_item(input : ListTrackerConsumersRequest) : ::Iterator(::String)
      list_tracker_consumers_pages(input).flat_map do |page|
        page.consumer_arns || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tracker_consumers_each_item, ListTrackerConsumersRequest, ::Iterator(::String))

    def wait_until_job_completed(input : GetJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetJobResponse
      AWS::Waiters.poll(
        waiter_name: "JobCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "Completed" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "Cancelled" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_job_completed, GetJobRequest, GetJobResponse)
    OPERATIONS = {
      {name: :describe_key, input: DescribeKeyRequest, output: DescribeKeyResponse, kind: :request},
      {name: :update_key, input: UpdateKeyRequest, output: UpdateKeyResponse, kind: :request},
      {name: :delete_key, input: DeleteKeyRequest, output: DeleteKeyResponse, kind: :request},
      {name: :create_key, input: CreateKeyRequest, output: CreateKeyResponse, kind: :request},
      {name: :list_keys, input: ListKeysRequest, output: ListKeysResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :describe_geofence_collection, input: DescribeGeofenceCollectionRequest, output: DescribeGeofenceCollectionResponse, kind: :request},
      {name: :update_geofence_collection, input: UpdateGeofenceCollectionRequest, output: UpdateGeofenceCollectionResponse, kind: :request},
      {name: :delete_geofence_collection, input: DeleteGeofenceCollectionRequest, output: DeleteGeofenceCollectionResponse, kind: :request},
      {name: :create_geofence_collection, input: CreateGeofenceCollectionRequest, output: CreateGeofenceCollectionResponse, kind: :request},
      {name: :list_geofence_collections, input: ListGeofenceCollectionsRequest, output: ListGeofenceCollectionsResponse, kind: :request},
      {name: :batch_delete_geofence, input: BatchDeleteGeofenceRequest, output: BatchDeleteGeofenceResponse, kind: :request},
      {name: :batch_evaluate_geofences, input: BatchEvaluateGeofencesRequest, output: BatchEvaluateGeofencesResponse, kind: :request},
      {name: :batch_put_geofence, input: BatchPutGeofenceRequest, output: BatchPutGeofenceResponse, kind: :request},
      {name: :forecast_geofence_events, input: ForecastGeofenceEventsRequest, output: ForecastGeofenceEventsResponse, kind: :request},
      {name: :get_geofence, input: GetGeofenceRequest, output: GetGeofenceResponse, kind: :request},
      {name: :list_geofences, input: ListGeofencesRequest, output: ListGeofencesResponse, kind: :request},
      {name: :put_geofence, input: PutGeofenceRequest, output: PutGeofenceResponse, kind: :request},
      {name: :start_job, input: StartJobRequest, output: StartJobResponse, kind: :request},
      {name: :get_job, input: GetJobRequest, output: GetJobResponse, kind: :request},
      {name: :list_jobs, input: ListJobsRequest, output: ListJobsResponse, kind: :request},
      {name: :cancel_job, input: CancelJobRequest, output: CancelJobResponse, kind: :request},
      {name: :describe_map, input: DescribeMapRequest, output: DescribeMapResponse, kind: :request},
      {name: :update_map, input: UpdateMapRequest, output: UpdateMapResponse, kind: :request},
      {name: :delete_map, input: DeleteMapRequest, output: DeleteMapResponse, kind: :request},
      {name: :create_map, input: CreateMapRequest, output: CreateMapResponse, kind: :request},
      {name: :list_maps, input: ListMapsRequest, output: ListMapsResponse, kind: :request},
      {name: :get_map_glyphs, input: GetMapGlyphsRequest, output: GetMapGlyphsResponse, kind: :request},
      {name: :get_map_sprites, input: GetMapSpritesRequest, output: GetMapSpritesResponse, kind: :request},
      {name: :get_map_style_descriptor, input: GetMapStyleDescriptorRequest, output: GetMapStyleDescriptorResponse, kind: :request},
      {name: :get_map_tile, input: GetMapTileRequest, output: GetMapTileResponse, kind: :request},
      {name: :describe_place_index, input: DescribePlaceIndexRequest, output: DescribePlaceIndexResponse, kind: :request},
      {name: :update_place_index, input: UpdatePlaceIndexRequest, output: UpdatePlaceIndexResponse, kind: :request},
      {name: :delete_place_index, input: DeletePlaceIndexRequest, output: DeletePlaceIndexResponse, kind: :request},
      {name: :create_place_index, input: CreatePlaceIndexRequest, output: CreatePlaceIndexResponse, kind: :request},
      {name: :list_place_indexes, input: ListPlaceIndexesRequest, output: ListPlaceIndexesResponse, kind: :request},
      {name: :get_place, input: GetPlaceRequest, output: GetPlaceResponse, kind: :request},
      {name: :search_place_index_for_position, input: SearchPlaceIndexForPositionRequest, output: SearchPlaceIndexForPositionResponse, kind: :request},
      {name: :search_place_index_for_suggestions, input: SearchPlaceIndexForSuggestionsRequest, output: SearchPlaceIndexForSuggestionsResponse, kind: :request},
      {name: :search_place_index_for_text, input: SearchPlaceIndexForTextRequest, output: SearchPlaceIndexForTextResponse, kind: :request},
      {name: :describe_route_calculator, input: DescribeRouteCalculatorRequest, output: DescribeRouteCalculatorResponse, kind: :request},
      {name: :update_route_calculator, input: UpdateRouteCalculatorRequest, output: UpdateRouteCalculatorResponse, kind: :request},
      {name: :delete_route_calculator, input: DeleteRouteCalculatorRequest, output: DeleteRouteCalculatorResponse, kind: :request},
      {name: :create_route_calculator, input: CreateRouteCalculatorRequest, output: CreateRouteCalculatorResponse, kind: :request},
      {name: :list_route_calculators, input: ListRouteCalculatorsRequest, output: ListRouteCalculatorsResponse, kind: :request},
      {name: :calculate_route, input: CalculateRouteRequest, output: CalculateRouteResponse, kind: :request},
      {name: :calculate_route_matrix, input: CalculateRouteMatrixRequest, output: CalculateRouteMatrixResponse, kind: :request},
      {name: :describe_tracker, input: DescribeTrackerRequest, output: DescribeTrackerResponse, kind: :request},
      {name: :update_tracker, input: UpdateTrackerRequest, output: UpdateTrackerResponse, kind: :request},
      {name: :delete_tracker, input: DeleteTrackerRequest, output: DeleteTrackerResponse, kind: :request},
      {name: :create_tracker, input: CreateTrackerRequest, output: CreateTrackerResponse, kind: :request},
      {name: :list_trackers, input: ListTrackersRequest, output: ListTrackersResponse, kind: :request},
      {name: :associate_tracker_consumer, input: AssociateTrackerConsumerRequest, output: AssociateTrackerConsumerResponse, kind: :request},
      {name: :batch_delete_device_position_history, input: BatchDeleteDevicePositionHistoryRequest, output: BatchDeleteDevicePositionHistoryResponse, kind: :request},
      {name: :batch_get_device_position, input: BatchGetDevicePositionRequest, output: BatchGetDevicePositionResponse, kind: :request},
      {name: :batch_update_device_position, input: BatchUpdateDevicePositionRequest, output: BatchUpdateDevicePositionResponse, kind: :request},
      {name: :disassociate_tracker_consumer, input: DisassociateTrackerConsumerRequest, output: DisassociateTrackerConsumerResponse, kind: :request},
      {name: :get_device_position, input: GetDevicePositionRequest, output: GetDevicePositionResponse, kind: :request},
      {name: :get_device_position_history, input: GetDevicePositionHistoryRequest, output: GetDevicePositionHistoryResponse, kind: :request},
      {name: :list_device_positions, input: ListDevicePositionsRequest, output: ListDevicePositionsResponse, kind: :request},
      {name: :list_tracker_consumers, input: ListTrackerConsumersRequest, output: ListTrackerConsumersResponse, kind: :request},
      {name: :verify_device_position, input: VerifyDevicePositionRequest, output: VerifyDevicePositionResponse, kind: :request},
    }
  end
end
