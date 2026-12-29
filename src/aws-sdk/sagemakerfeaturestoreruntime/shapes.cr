require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SageMakerFeatureStoreRuntime
  struct AccessForbiddenPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have permission to perform an action.
  class AccessForbidden < ServiceError
    json_error AccessForbiddenPayload, message: message, message_key: "Message"
  end

  # The error that has occurred when attempting to retrieve a batch of
  # Records.
  class BatchGetRecordError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the feature group that the record belongs to.
    member feature_group_name : ::String, "FeatureGroupName", required: true

    # **Required.**
    # The value for the `RecordIdentifier` in string format of a Record from
    # a `FeatureGroup` that is causing an error when attempting to be
    # retrieved.
    member record_identifier_value_as_string : ::String, "RecordIdentifierValueAsString", required: true

    # **Required.**
    # The error code of an error that has occurred when attempting to
    # retrieve a batch of Records. For more information on errors, see
    # [Errors](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_feature_store_GetRecord.html#API_feature_store_GetRecord_Errors).
    member error_code : ::String, "ErrorCode", required: true

    # **Required.**
    # The error message of an error that has occurred when attempting to
    # retrieve a record in the batch.
    member error_message : ::String, "ErrorMessage", required: true

    define_shape_methods
  end

  # The identifier that identifies the batch of Records you are retrieving
  # in a batch.
  class BatchGetRecordIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the `FeatureGroup`
    # containing the records you are retrieving in a batch.
    member feature_group_name : ::String, "FeatureGroupName", required: true

    # **Required.**
    # The value for a list of record identifiers in string format.
    member record_identifiers_value_as_string : ::Array(::String), "RecordIdentifiersValueAsString", required: true

    # List of names of Features to be retrieved. If not specified, the
    # latest value for all the Features are returned.
    member feature_names : ::Array(::String), "FeatureNames"

    define_shape_methods
  end

  class BatchGetRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list containing the name or Amazon Resource Name (ARN) of the
    # `FeatureGroup`, the list of names of `Feature`s to be retrieved, and
    # the corresponding `RecordIdentifier` values as strings.
    member identifiers : ::Array(AWS::SageMakerFeatureStoreRuntime::BatchGetRecordIdentifier), "Identifiers", required: true

    # Parameter to request `ExpiresAt` in response. If `Enabled`,
    # `BatchGetRecord` will return the value of `ExpiresAt`, if it is not
    # null. If `Disabled` and null, `BatchGetRecord` will return null.
    member expiration_time_response : (AWS::SageMakerFeatureStoreRuntime::ExpirationTimeResponse | ::String), "ExpirationTimeResponse", converter: AWS::SageMakerFeatureStoreRuntime::Converters::ExpirationTimeResponse

    define_shape_methods
  end

  class BatchGetRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Records you requested to be retrieved in batch.
    member records : ::Array(AWS::SageMakerFeatureStoreRuntime::BatchGetRecordResultDetail), "Records", required: true

    # **Required.**
    # A list of errors that have occurred when retrieving a batch of
    # Records.
    member errors : ::Array(AWS::SageMakerFeatureStoreRuntime::BatchGetRecordError), "Errors", required: true

    # **Required.**
    # A unprocessed list of `FeatureGroup` names, with their corresponding
    # `RecordIdentifier` value, and Feature name.
    member unprocessed_identifiers : ::Array(AWS::SageMakerFeatureStoreRuntime::BatchGetRecordIdentifier), "UnprocessedIdentifiers", required: true

    define_shape_methods
  end

  # The output of records that have been retrieved in a batch.
  class BatchGetRecordResultDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `FeatureGroupName` containing Records you retrieved in a batch.
    member feature_group_name : ::String, "FeatureGroupName", required: true

    # **Required.**
    # The value of the record identifier in string format.
    member record_identifier_value_as_string : ::String, "RecordIdentifierValueAsString", required: true

    # **Required.**
    # The `Record` retrieved.
    member record : ::Array(AWS::SageMakerFeatureStoreRuntime::FeatureValue), "Record", required: true

    # The `ExpiresAt` ISO string of the requested record.
    member expires_at : ::String, "ExpiresAt"

    define_shape_methods
  end

  # An entry to write as part of a `BatchWriteRecord` request.
  class BatchWriteRecordEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the `FeatureGroup` to write
    # the record to.
    member feature_group_name : ::String, "FeatureGroupName", required: true

    # **Required.**
    # List of FeatureValues to be inserted. This will be a full over-write.
    member record : ::Array(AWS::SageMakerFeatureStoreRuntime::FeatureValue), "Record", required: true

    # A list of stores to which you're adding the record. By default,
    # Feature Store adds the record to all of the stores that you're using
    # for the `FeatureGroup`.
    member target_stores : ::Array((AWS::SageMakerFeatureStoreRuntime::TargetStore | ::String)), "TargetStores", converter: ::JSON::ArrayConverter(AWS::SageMakerFeatureStoreRuntime::Converters::TargetStore)

    # Time to live duration for this entry, where the record is hard deleted
    # after the expiration time is reached; `ExpiresAt` = `EventTime` +
    # `TtlDuration`. This overrides the request level `TtlDuration`.
    member ttl_duration : AWS::SageMakerFeatureStoreRuntime::TtlDuration, "TtlDuration"

    define_shape_methods
  end

  # The error that has occurred when attempting to write a record in a
  # batch.
  class BatchWriteRecordError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The entry that failed to be written.
    member entry : AWS::SageMakerFeatureStoreRuntime::BatchWriteRecordEntry, "Entry", required: true

    # **Required.**
    # The error code for the failed record write.
    member error_code : ::String, "ErrorCode", required: true

    # **Required.**
    # The error message for the failed record write.
    member error_message : ::String, "ErrorMessage", required: true

    define_shape_methods
  end

  class BatchWriteRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of records to write. Each entry specifies the `FeatureGroup`,
    # the record data, and optionally target stores and a TTL duration.
    member entries : ::Array(AWS::SageMakerFeatureStoreRuntime::BatchWriteRecordEntry), "Entries", required: true

    # Time to live duration applied to all entries in the batch that do not
    # specify their own `TtlDuration`; `ExpiresAt` = `EventTime` +
    # `TtlDuration`. For information on HardDelete, see the
    # [DeleteRecord](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_feature_store_DeleteRecord.html)
    # API in the Amazon SageMaker API Reference guide.
    member ttl_duration : AWS::SageMakerFeatureStoreRuntime::TtlDuration, "TtlDuration"

    define_shape_methods
  end

  class BatchWriteRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of errors that occurred when writing records in the batch.
    member errors : ::Array(AWS::SageMakerFeatureStoreRuntime::BatchWriteRecordError), "Errors", required: true

    # **Required.**
    # A list of entries that were not processed. These entries can be
    # retried.
    member unprocessed_entries : ::Array(AWS::SageMakerFeatureStoreRuntime::BatchWriteRecordEntry), "UnprocessedEntries", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service rejected the update because the provided `EventTime` is
  # older than the record's current `EventTime`. To persist the update,
  # retrieve the record's latest `EventTime` and resubmit the request with
  # an `EventTime` that is equal to or newer than the current value.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class DeleteRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the feature group to delete
    # the record from.
    member feature_group_name : ::String, "FeatureGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "FeatureGroupName"}

    # **Required.**
    # The value for the `RecordIdentifier` that uniquely identifies the
    # record, in string format.
    member record_identifier_value_as_string : ::String, "RecordIdentifierValueAsString", ignore_serialize: true, required: true, http: {location: :query, wire: "RecordIdentifierValueAsString"}

    # **Required.**
    # Timestamp indicating when the deletion event occurred. `EventTime` can
    # be used to query data at a certain point in time.
    member event_time : ::String, "EventTime", ignore_serialize: true, required: true, http: {location: :query, wire: "EventTime"}

    # A list of stores from which you're deleting the record. By default,
    # Feature Store deletes the record from all of the stores that you're
    # using for the `FeatureGroup`.
    member target_stores : ::Array((AWS::SageMakerFeatureStoreRuntime::TargetStore | ::String)), "TargetStores", converter: ::JSON::ArrayConverter(AWS::SageMakerFeatureStoreRuntime::Converters::TargetStore), ignore_serialize: true, http: {location: :query, wire: "TargetStores", list: true}

    # The name of the deletion mode for deleting the record. By default, the
    # deletion mode is set to `SoftDelete`.
    member deletion_mode : (AWS::SageMakerFeatureStoreRuntime::DeletionMode | ::String), "DeletionMode", converter: AWS::SageMakerFeatureStoreRuntime::Converters::DeletionMode, ignore_serialize: true, http: {location: :query, wire: "DeletionMode"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerFeatureStoreRuntime::DeletionMode, DeletionMode,
    {SoftDelete, "SoftDelete", ""},
    {HardDelete, "HardDelete", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SageMakerFeatureStoreRuntime::ExpirationTimeResponse, ExpirationTimeResponse,
    {Enabled, "Enabled", ""},
    {Disabled, "Disabled", ""},
  )

  # The value associated with a feature.
  class FeatureValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a feature that a feature value corresponds to.
    member feature_name : ::String, "FeatureName", required: true

    # The value in string format associated with a feature. Used when your
    # `CollectionType` is `None`. Note that features types can be `String`,
    # `Integral`, or `Fractional`. This value represents all three types as
    # a string.
    member value_as_string : ::String, "ValueAsString"

    # The list of values in string format associated with a feature. Used
    # when your `CollectionType` is a `List`, `Set`, or `Vector`. Note that
    # features types can be `String`, `Integral`, or `Fractional`. These
    # values represents all three types as a string.
    member value_as_string_list : ::Array(::String), "ValueAsStringList"

    define_shape_methods
  end

  class GetRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the feature group from which
    # you want to retrieve a record.
    member feature_group_name : ::String, "FeatureGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "FeatureGroupName"}

    # **Required.**
    # The value that corresponds to `RecordIdentifier` type and uniquely
    # identifies the record in the `FeatureGroup`.
    member record_identifier_value_as_string : ::String, "RecordIdentifierValueAsString", ignore_serialize: true, required: true, http: {location: :query, wire: "RecordIdentifierValueAsString"}

    # List of names of Features to be retrieved. If not specified, the
    # latest value for all the Features are returned.
    member feature_names : ::Array(::String), "FeatureNames", ignore_serialize: true, http: {location: :query, wire: "FeatureName", list: true}

    # Parameter to request `ExpiresAt` in response. If `Enabled`,
    # `GetRecord` will return the value of `ExpiresAt`, if it is not null.
    # If `Disabled` and null, `GetRecord` will return null.
    member expiration_time_response : (AWS::SageMakerFeatureStoreRuntime::ExpirationTimeResponse | ::String), "ExpirationTimeResponse", converter: AWS::SageMakerFeatureStoreRuntime::Converters::ExpirationTimeResponse, ignore_serialize: true, http: {location: :query, wire: "ExpirationTimeResponse"}

    define_shape_methods
  end

  class GetRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The record you requested. A list of `FeatureValues`.
    member record : ::Array(AWS::SageMakerFeatureStoreRuntime::FeatureValue), "Record"

    # The `ExpiresAt` ISO string of the requested record.
    member expires_at : ::String, "ExpiresAt"

    define_shape_methods
  end

  struct InternalFailurePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal failure occurred. Try your request again. If the problem
  # persists, contact Amazon Web Services customer support.
  class InternalFailure < ServiceError
    json_error InternalFailurePayload, message: message, message_key: "Message"
  end

  class ListRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the feature group to list
    # records from.
    member feature_group_name : ::String, "FeatureGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "FeatureGroupName"}

    # The maximum number of record identifiers to return in a single page of
    # results. For the `InMemory` tier, this value is a hint and not a
    # strict requirement. The response may contain more or fewer results
    # than the specified `MaxResults`.
    member max_results : ::Int32, "MaxResults"

    # A token to resume pagination of `ListRecords` results.
    member next_token : ::String, "NextToken"

    # If set to `true`, the result includes records that have been soft
    # deleted.
    member include_soft_deleted_records : ::Bool, "IncludeSoftDeletedRecords"

    define_shape_methods
  end

  class ListRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of record identifier values for the records stored in the
    # `OnlineStore`.
    member record_identifiers : ::Array(::String), "RecordIdentifiers", required: true

    # A token to resume pagination if the response includes more record
    # identifiers than `MaxResults`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class PutRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the feature group that you
    # want to insert the record into.
    member feature_group_name : ::String, "FeatureGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "FeatureGroupName"}

    # **Required.**
    # List of FeatureValues to be inserted. This will be a full over-write.
    # If you only want to update few of the feature values, do the
    # following:
    #
    # - Use `GetRecord` to retrieve the latest record.
    # - Update the record returned from `GetRecord`.
    # - Use `PutRecord` to update feature values.
    member record : ::Array(AWS::SageMakerFeatureStoreRuntime::FeatureValue), "Record", required: true

    # A list of stores to which you're adding the record. By default,
    # Feature Store adds the record to all of the stores that you're using
    # for the `FeatureGroup`.
    member target_stores : ::Array((AWS::SageMakerFeatureStoreRuntime::TargetStore | ::String)), "TargetStores", converter: ::JSON::ArrayConverter(AWS::SageMakerFeatureStoreRuntime::Converters::TargetStore)

    # Time to live duration, where the record is hard deleted after the
    # expiration time is reached; `ExpiresAt` = `EventTime` + `TtlDuration`.
    # For information on HardDelete, see the
    # [DeleteRecord](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_feature_store_DeleteRecord.html)
    # API in the Amazon SageMaker API Reference guide.
    member ttl_duration : AWS::SageMakerFeatureStoreRuntime::TtlDuration, "TtlDuration"

    define_shape_methods
  end

  struct ResourceNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A resource that is required to perform an action was not found.
  class ResourceNotFound < ServiceError
    json_error ResourceNotFoundPayload, message: message, message_key: "Message"
  end

  struct ServiceUnavailablePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service is currently unavailable.
  class ServiceUnavailable < ServiceError
    json_error ServiceUnavailablePayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerFeatureStoreRuntime::TargetStore, TargetStore,
    {OnlineStore, "OnlineStore", ""},
    {OfflineStore, "OfflineStore", ""},
  )

  # Time to live duration, where the record is hard deleted after the
  # expiration time is reached; `ExpiresAt` = `EventTime` + `TtlDuration`.
  # For information on HardDelete, see the
  # [DeleteRecord](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_feature_store_DeleteRecord.html)
  # API in the Amazon SageMaker API Reference guide.
  class TtlDuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # `TtlDuration` time unit.
    member unit : (AWS::SageMakerFeatureStoreRuntime::TtlDurationUnit | ::String), "Unit", converter: AWS::SageMakerFeatureStoreRuntime::Converters::TtlDurationUnit, required: true

    # **Required.**
    # `TtlDuration` time value.
    member value : ::Int32, "Value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SageMakerFeatureStoreRuntime::TtlDurationUnit, TtlDurationUnit,
    {Seconds, "Seconds", ""},
    {Minutes, "Minutes", ""},
    {Hours, "Hours", ""},
    {Days, "Days", ""},
    {Weeks, "Weeks", ""},
  )

  class UpdateRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the feature group that contains the record to
    # update. You can specify one of the following:
    #
    # - The feature group name.
    # - The feature group Amazon Resource Name (ARN).
    member feature_group_name : ::String, "FeatureGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "FeatureGroupName"}

    # **Required.**
    # The value that uniquely identifies the record in the feature group.
    # This must match the value defined by the feature group's record
    # identifier feature.
    member record_identifier_value_as_string : ::String, "RecordIdentifierValueAsString", required: true

    # **Required.**
    # The feature values to write to the record.
    member features : ::Array(AWS::SageMakerFeatureStoreRuntime::FeatureValue), "Features", required: true

    # The target stores for the record update. By default, Amazon SageMaker
    # Feature Store updates the record in all stores associated with the
    # `FeatureGroup`.
    member target_stores : ::Array((AWS::SageMakerFeatureStoreRuntime::TargetStore | ::String)), "TargetStores", converter: ::JSON::ArrayConverter(AWS::SageMakerFeatureStoreRuntime::Converters::TargetStore)

    # The time-to-live (TTL) duration for the record. Amazon SageMaker
    # Feature Store deletes the record when `EventTime` + `TtlDuration`
    # elapses. If you omit this parameter, the record's existing TTL setting
    # remains unchanged. For information about `HardDelete`, see the
    # [DeleteRecord](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_feature_store_DeleteRecord.html)
    # operation in the Amazon SageMaker API Reference.
    member ttl_duration : AWS::SageMakerFeatureStoreRuntime::TtlDuration, "TtlDuration"

    define_shape_methods
  end

  struct ValidationErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There was an error validating your request.
  class ValidationError < ServiceError
    json_error ValidationErrorPayload, message: message, message_key: "Message"
  end
end
