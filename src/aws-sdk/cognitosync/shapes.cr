require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CognitoSync
  struct AlreadyStreamedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The message associated with the AlreadyStreamedException exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception thrown when a bulk publish operation is requested less than
  # 24 hours after a previous bulk publish operation completed successfully.
  class AlreadyStreamedException < ServiceError
    json_error AlreadyStreamedExceptionPayload, message: message, message_key: "message"
  end

  # The input for the BulkPublish operation.
  class BulkPublishRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_pool_id : ::String, "IdentityPoolId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityPoolId"}

    define_shape_methods
  end

  # The output for the BulkPublish operation.
  class BulkPublishResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_pool_id : ::String, "IdentityPoolId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoSync::BulkPublishStatus, BulkPublishStatus,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
  )

  # Configuration options for configure Cognito streams.
  class CognitoStreams
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the Cognito stream to receive updates. This stream must be
    # in the developers account and in the same region as the identity pool.
    member stream_name : ::String, "StreamName"

    # The ARN of the role Amazon Cognito can assume in order to publish to
    # the stream. This role must grant access to Amazon Cognito
    # (cognito-sync) to invoke PutRecord on your Cognito stream.
    member role_arn : ::String, "RoleArn"

    # Status of the Cognito streams. Valid values are:
    #
    # ENABLED - Streaming of updates to identity pool is enabled.
    #
    # DISABLED - Streaming of updates to identity pool is disabled. Bulk
    # publish will also fail if StreamingStatus is DISABLED.
    member streaming_status : (AWS::CognitoSync::StreamingStatus | ::String), "StreamingStatus", converter: AWS::CognitoSync::Converters::StreamingStatus

    define_shape_methods
  end

  struct ConcurrentModificationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The message returned by a ConcurrentModicationException.
    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown if there are parallel requests to modify a resource.
  class ConcurrentModificationException < ServiceError
    json_error ConcurrentModificationExceptionPayload, message: message, message_key: "message"
  end

  # A collection of data for an identity pool. An identity pool can have
  # multiple datasets. A dataset is per identity and can be general or
  # associated with a particular entity in an application (like a saved
  # game). Datasets are automatically created if they don't exist. Data is
  # synced by dataset, and a dataset can hold up to 1MB of key-value pairs.
  class Dataset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_id : ::String, "IdentityId"

    # A string of up to 128 characters. Allowed characters are a-z, A-Z,
    # 0-9, '_' (underscore), '-' (dash), and '.' (dot).
    member dataset_name : ::String, "DatasetName"

    # Date on which the dataset was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # Date when the dataset was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The device that made the last change to this dataset.
    member last_modified_by : ::String, "LastModifiedBy"

    # Total size in bytes of the records in this dataset.
    member data_storage : ::Int64, "DataStorage"

    # Number of records in this dataset.
    member num_records : ::Int64, "NumRecords"

    define_shape_methods
  end

  # A request to delete the specific dataset.
  class DeleteDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_pool_id : ::String, "IdentityPoolId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityPoolId"}

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_id : ::String, "IdentityId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityId"}

    # **Required.**
    # A string of up to 128 characters. Allowed characters are a-z, A-Z,
    # 0-9, '_' (underscore), '-' (dash), and '.' (dot).
    member dataset_name : ::String, "DatasetName", ignore_serialize: true, required: true, http: {location: :label, wire: "DatasetName"}

    define_shape_methods
  end

  # Response to a successful DeleteDataset request.
  class DeleteDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of data for an identity pool. An identity pool can have
    # multiple datasets. A dataset is per identity and can be general or
    # associated with a particular entity in an application (like a saved
    # game). Datasets are automatically created if they don't exist. Data is
    # synced by dataset, and a dataset can hold up to 1MB of key-value
    # pairs.
    member dataset : AWS::CognitoSync::Dataset, "Dataset"

    define_shape_methods
  end

  # A request for meta data about a dataset (creation date, number of
  # records, size) by owner and dataset name.
  class DescribeDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_pool_id : ::String, "IdentityPoolId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityPoolId"}

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_id : ::String, "IdentityId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityId"}

    # **Required.**
    # A string of up to 128 characters. Allowed characters are a-z, A-Z,
    # 0-9, '_' (underscore), '-' (dash), and '.' (dot).
    member dataset_name : ::String, "DatasetName", ignore_serialize: true, required: true, http: {location: :label, wire: "DatasetName"}

    define_shape_methods
  end

  # Response to a successful DescribeDataset request.
  class DescribeDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Meta data for a collection of data for an identity. An identity can
    # have multiple datasets. A dataset can be general or associated with a
    # particular entity in an application (like a saved game). Datasets are
    # automatically created if they don't exist. Data is synced by dataset,
    # and a dataset can hold up to 1MB of key-value pairs.
    member dataset : AWS::CognitoSync::Dataset, "Dataset"

    define_shape_methods
  end

  # A request for usage information about the identity pool.
  class DescribeIdentityPoolUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_pool_id : ::String, "IdentityPoolId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityPoolId"}

    define_shape_methods
  end

  # Response to a successful DescribeIdentityPoolUsage request.
  class DescribeIdentityPoolUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the usage of the identity pool.
    member identity_pool_usage : AWS::CognitoSync::IdentityPoolUsage, "IdentityPoolUsage"

    define_shape_methods
  end

  # A request for information about the usage of an identity pool.
  class DescribeIdentityUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_pool_id : ::String, "IdentityPoolId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityPoolId"}

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_id : ::String, "IdentityId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityId"}

    define_shape_methods
  end

  # The response to a successful DescribeIdentityUsage request.
  class DescribeIdentityUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Usage information for the identity.
    member identity_usage : AWS::CognitoSync::IdentityUsage, "IdentityUsage"

    define_shape_methods
  end

  struct DuplicateRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The message associated with the DuplicateRequestException exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception thrown when there is an IN_PROGRESS bulk publish operation
  # for the given identity pool.
  class DuplicateRequestException < ServiceError
    json_error DuplicateRequestExceptionPayload, message: message, message_key: "message"
  end

  # The input for the GetBulkPublishDetails operation.
  class GetBulkPublishDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_pool_id : ::String, "IdentityPoolId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityPoolId"}

    define_shape_methods
  end

  # The output for the GetBulkPublishDetails operation.
  class GetBulkPublishDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_pool_id : ::String, "IdentityPoolId"

    # The date/time at which the last bulk publish was initiated.
    member bulk_publish_start_time : ::Time, "BulkPublishStartTime", converter: AWS::JSON::EpochSecondsConverter

    # If BulkPublishStatus is SUCCEEDED, the time the last bulk publish
    # operation completed.
    member bulk_publish_complete_time : ::Time, "BulkPublishCompleteTime", converter: AWS::JSON::EpochSecondsConverter

    # Status of the last bulk publish operation, valid values are:
    #
    # NOT_STARTED - No bulk publish has been requested for this identity
    # pool
    #
    # IN_PROGRESS - Data is being published to the configured stream
    #
    # SUCCEEDED - All data for the identity pool has been published to the
    # configured stream
    #
    # FAILED - Some portion of the data has failed to publish, check
    # FailureMessage for the cause.
    member bulk_publish_status : (AWS::CognitoSync::BulkPublishStatus | ::String), "BulkPublishStatus", converter: AWS::CognitoSync::Converters::BulkPublishStatus

    # If BulkPublishStatus is FAILED this field will contain the error
    # message that caused the bulk publish to fail.
    member failure_message : ::String, "FailureMessage"

    define_shape_methods
  end

  # A request for a list of the configured Cognito Events
  class GetCognitoEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Cognito Identity Pool ID for the request
    member identity_pool_id : ::String, "IdentityPoolId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityPoolId"}

    define_shape_methods
  end

  # The response from the GetCognitoEvents request
  class GetCognitoEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Cognito Events returned from the GetCognitoEvents request
    member events : ::Hash(::String, ::String), "Events"

    define_shape_methods
  end

  # The input for the GetIdentityPoolConfiguration operation.
  class GetIdentityPoolConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. This is the ID of the pool for which to return a
    # configuration.
    member identity_pool_id : ::String, "IdentityPoolId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityPoolId"}

    define_shape_methods
  end

  # The output for the GetIdentityPoolConfiguration operation.
  class GetIdentityPoolConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito.
    member identity_pool_id : ::String, "IdentityPoolId"

    # Options to apply to this identity pool for push synchronization.
    member push_sync : AWS::CognitoSync::PushSync, "PushSync"

    # Options to apply to this identity pool for Amazon Cognito streams.
    member cognito_streams : AWS::CognitoSync::CognitoStreams, "CognitoStreams"

    define_shape_methods
  end

  # Usage information for the identity pool.
  class IdentityPoolUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_pool_id : ::String, "IdentityPoolId"

    # Number of sync sessions for the identity pool.
    member sync_sessions_count : ::Int64, "SyncSessionsCount"

    # Data storage information for the identity pool.
    member data_storage : ::Int64, "DataStorage"

    # Date on which the identity pool was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Usage information for the identity.
  class IdentityUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_id : ::String, "IdentityId"

    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_pool_id : ::String, "IdentityPoolId"

    # Date on which the identity was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # Number of datasets for the identity.
    member dataset_count : ::Int32, "DatasetCount", default: 0

    # Total data storage for this identity.
    member data_storage : ::Int64, "DataStorage"

    define_shape_methods
  end

  struct InternalErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Message returned by InternalErrorException.
    member message : ::String, "message"

    define_shape_methods
  end

  # Indicates an internal service error.
  class InternalErrorException < ServiceError
    json_error InternalErrorExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Message returned by InvalidConfigurationException.
    member message : ::String, "message"

    define_shape_methods
  end

  class InvalidConfigurationException < ServiceError
    json_error InvalidConfigurationExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidLambdaFunctionOutputExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message returned when an InvalidLambdaFunctionOutputException occurs
    member message : ::String, "message"

    define_shape_methods
  end

  # The AWS Lambda function returned invalid output or an exception.
  class InvalidLambdaFunctionOutputException < ServiceError
    json_error InvalidLambdaFunctionOutputExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Message returned by InvalidParameterException.
    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown when a request parameter does not comply with the associated
  # constraints.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "message"
  end

  struct LambdaThrottledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message returned when an LambdaThrottledException is thrown
    member message : ::String, "message"

    define_shape_methods
  end

  # AWS Lambda throttled your account, please contact AWS Support
  class LambdaThrottledException < ServiceError
    json_error LambdaThrottledExceptionPayload, message: message, message_key: "message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Message returned by LimitExceededException.
    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown when the limit on the number of objects or operations has been
  # exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # Request for a list of datasets for an identity.
  class ListDatasetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_pool_id : ::String, "IdentityPoolId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityPoolId"}

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_id : ::String, "IdentityId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityId"}

    # A pagination token for obtaining the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # Returned for a successful ListDatasets request.
  class ListDatasetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A set of datasets.
    member datasets : ::Array(AWS::CognitoSync::Dataset), "Datasets"

    # Number of datasets returned.
    member count : ::Int32, "Count", default: 0

    # A pagination token for obtaining the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A request for usage information on an identity pool.
  class ListIdentityPoolUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A pagination token for obtaining the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # Returned for a successful ListIdentityPoolUsage request.
  class ListIdentityPoolUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Usage information for the identity pools.
    member identity_pool_usages : ::Array(AWS::CognitoSync::IdentityPoolUsage), "IdentityPoolUsages"

    # The maximum number of results to be returned.
    member max_results : ::Int32, "MaxResults", default: 0

    # Total number of identities for the identity pool.
    member count : ::Int32, "Count", default: 0

    # A pagination token for obtaining the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A request for a list of records.
  class ListRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_pool_id : ::String, "IdentityPoolId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityPoolId"}

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_id : ::String, "IdentityId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityId"}

    # **Required.**
    # A string of up to 128 characters. Allowed characters are a-z, A-Z,
    # 0-9, '_' (underscore), '-' (dash), and '.' (dot).
    member dataset_name : ::String, "DatasetName", ignore_serialize: true, required: true, http: {location: :label, wire: "DatasetName"}

    # The last server sync count for this record.
    member last_sync_count : ::Int64, "LastSyncCount", ignore_serialize: true, http: {location: :query, wire: "lastSyncCount"}

    # A pagination token for obtaining the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token containing a session ID, identity ID, and expiration.
    member sync_session_token : ::String, "SyncSessionToken", ignore_serialize: true, http: {location: :query, wire: "syncSessionToken"}

    define_shape_methods
  end

  # Returned for a successful ListRecordsRequest.
  class ListRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of all records.
    member records : ::Array(AWS::CognitoSync::Record), "Records"

    # A pagination token for obtaining the next page of results.
    member next_token : ::String, "NextToken"

    # Total number of records.
    member count : ::Int32, "Count", default: 0

    # Server sync count for this dataset.
    member dataset_sync_count : ::Int64, "DatasetSyncCount"

    # The user/device that made the last change to this record.
    member last_modified_by : ::String, "LastModifiedBy"

    # Names of merged datasets.
    member merged_dataset_names : ::Array(::String), "MergedDatasetNames"

    # Indicates whether the dataset exists.
    member dataset_exists : ::Bool, "DatasetExists", default: false

    # A boolean value specifying whether to delete the dataset locally.
    member dataset_deleted_after_requested_sync_count : ::Bool, "DatasetDeletedAfterRequestedSyncCount", default: false

    # A token containing a session ID, identity ID, and expiration.
    member sync_session_token : ::String, "SyncSessionToken"

    define_shape_methods
  end

  struct NotAuthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The message returned by a NotAuthorizedException.
    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown when a user is not authorized to access the requested resource.
  class NotAuthorizedException < ServiceError
    json_error NotAuthorizedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoSync::Operation, Operation,
    {Replace, "replace", ""},
    {Remove, "remove", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CognitoSync::Platform, Platform,
    {Apns, "APNS", ""},
    {ApnsSandbox, "APNS_SANDBOX", ""},
    {Gcm, "GCM", ""},
    {Adm, "ADM", ""},
  )

  # Configuration options to be applied to the identity pool.
  class PushSync
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of SNS platform application ARNs that could be used by clients.
    member application_arns : ::Array(::String), "ApplicationArns"

    # A role configured to allow Cognito to call SNS on behalf of the
    # developer.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  # The basic data structure of a dataset.
  class Record
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key for the record.
    member key : ::String, "Key"

    # The value for the record.
    member value : ::String, "Value"

    # The server sync count for this record.
    member sync_count : ::Int64, "SyncCount"

    # The date on which the record was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The user/device that made the last change to this record.
    member last_modified_by : ::String, "LastModifiedBy"

    # The last modified date of the client device.
    member device_last_modified_date : ::Time, "DeviceLastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # An update operation for a record.
  class RecordPatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An operation, either replace or remove.
    member op : (AWS::CognitoSync::Operation | ::String), "Op", converter: AWS::CognitoSync::Converters::Operation, required: true

    # **Required.**
    # The key associated with the record patch.
    member key : ::String, "Key", required: true

    # **Required.**
    # Last known server sync count for this record. Set to 0 if unknown.
    member sync_count : ::Int64, "SyncCount", required: true

    # The value associated with the record patch.
    member value : ::String, "Value"

    # The last modified date of the client device.
    member device_last_modified_date : ::Time, "DeviceLastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A request to RegisterDevice.
  class RegisterDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. Here, the ID of the pool that the identity belongs to.
    member identity_pool_id : ::String, "IdentityPoolId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityPoolId"}

    # **Required.**
    # The unique ID for this identity.
    member identity_id : ::String, "IdentityId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityId"}

    # **Required.**
    # The SNS platform type (e.g. GCM, SDM, APNS, APNS_SANDBOX).
    member platform : (AWS::CognitoSync::Platform | ::String), "Platform", converter: AWS::CognitoSync::Converters::Platform, required: true

    # **Required.**
    # The push token.
    member token : ::String, "Token", required: true

    define_shape_methods
  end

  # Response to a RegisterDevice request.
  class RegisterDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID generated for this device by Cognito.
    member device_id : ::String, "DeviceId"

    define_shape_methods
  end

  struct ResourceConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The message returned by a ResourceConflictException.
    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown if an update can't be applied because the resource was changed by
  # another call and this would result in a conflict.
  class ResourceConflictException < ServiceError
    json_error ResourceConflictExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Message returned by a ResourceNotFoundException.
    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown if the resource doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A request to configure Cognito Events"
  #
  # "
  class SetCognitoEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Cognito Identity Pool to use when configuring Cognito Events
    member identity_pool_id : ::String, "IdentityPoolId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityPoolId"}

    # **Required.**
    # The events to configure
    member events : ::Hash(::String, ::String), "Events", required: true

    define_shape_methods
  end

  # The input for the SetIdentityPoolConfiguration operation.
  class SetIdentityPoolConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. This is the ID of the pool to modify.
    member identity_pool_id : ::String, "IdentityPoolId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityPoolId"}

    # Options to apply to this identity pool for push synchronization.
    member push_sync : AWS::CognitoSync::PushSync, "PushSync"

    # Options to apply to this identity pool for Amazon Cognito streams.
    member cognito_streams : AWS::CognitoSync::CognitoStreams, "CognitoStreams"

    define_shape_methods
  end

  # The output for the SetIdentityPoolConfiguration operation
  class SetIdentityPoolConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito.
    member identity_pool_id : ::String, "IdentityPoolId"

    # Options to apply to this identity pool for push synchronization.
    member push_sync : AWS::CognitoSync::PushSync, "PushSync"

    # Options to apply to this identity pool for Amazon Cognito streams.
    member cognito_streams : AWS::CognitoSync::CognitoStreams, "CognitoStreams"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoSync::StreamingStatus, StreamingStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # A request to SubscribeToDatasetRequest.
  class SubscribeToDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. The ID of the pool to which the identity belongs.
    member identity_pool_id : ::String, "IdentityPoolId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityPoolId"}

    # **Required.**
    # Unique ID for this identity.
    member identity_id : ::String, "IdentityId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityId"}

    # **Required.**
    # The name of the dataset to subcribe to.
    member dataset_name : ::String, "DatasetName", ignore_serialize: true, required: true, http: {location: :label, wire: "DatasetName"}

    # **Required.**
    # The unique ID generated for this device by Cognito.
    member device_id : ::String, "DeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeviceId"}

    define_shape_methods
  end

  # Response to a SubscribeToDataset request.
  class SubscribeToDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Message returned by a TooManyRequestsException.
    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown if the request is throttled.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  # A request to UnsubscribeFromDataset.
  class UnsubscribeFromDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. The ID of the pool to which this identity belongs.
    member identity_pool_id : ::String, "IdentityPoolId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityPoolId"}

    # **Required.**
    # Unique ID for this identity.
    member identity_id : ::String, "IdentityId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityId"}

    # **Required.**
    # The name of the dataset from which to unsubcribe.
    member dataset_name : ::String, "DatasetName", ignore_serialize: true, required: true, http: {location: :label, wire: "DatasetName"}

    # **Required.**
    # The unique ID generated for this device by Cognito.
    member device_id : ::String, "DeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeviceId"}

    define_shape_methods
  end

  # Response to an UnsubscribeFromDataset request.
  class UnsubscribeFromDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to post updates to records or add and delete records for a
  # dataset and user.
  class UpdateRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_pool_id : ::String, "IdentityPoolId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityPoolId"}

    # **Required.**
    # A name-spaced GUID (for example,
    # us-east-1:23EC4050-6AEA-7089-A2DD-08002EXAMPLE) created by Amazon
    # Cognito. GUID generation is unique within a region.
    member identity_id : ::String, "IdentityId", ignore_serialize: true, required: true, http: {location: :label, wire: "IdentityId"}

    # **Required.**
    # A string of up to 128 characters. Allowed characters are a-z, A-Z,
    # 0-9, '_' (underscore), '-' (dash), and '.' (dot).
    member dataset_name : ::String, "DatasetName", ignore_serialize: true, required: true, http: {location: :label, wire: "DatasetName"}

    # The unique ID generated for this device by Cognito.
    member device_id : ::String, "DeviceId"

    # A list of patch operations.
    member record_patches : ::Array(AWS::CognitoSync::RecordPatch), "RecordPatches"

    # **Required.**
    # The SyncSessionToken returned by a previous call to ListRecords for
    # this dataset and identity.
    member sync_session_token : ::String, "SyncSessionToken", required: true

    # Intended to supply a device ID that will populate the lastModifiedBy
    # field referenced in other methods. The ClientContext field is not yet
    # implemented.
    member client_context : ::String, "ClientContext", ignore_serialize: true, http: {location: :header, wire: "x-amz-Client-Context"}

    define_shape_methods
  end

  # Returned for a successful UpdateRecordsRequest.
  class UpdateRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of records that have been updated.
    member records : ::Array(AWS::CognitoSync::Record), "Records"

    define_shape_methods
  end
end
