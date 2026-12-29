require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SageMakerFeatureStoreRuntime
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("featurestore-runtime.sagemaker", config, signing_name: "sagemaker", sdk_id: "SageMaker FeatureStore Runtime")
    end

    # Retrieves a batch of `Records` from a `FeatureGroup`.
    rest_operation batch_get_record, "BatchGetRecord", ::AWS::SageMakerFeatureStoreRuntime::BatchGetRecordRequest, ::AWS::SageMakerFeatureStoreRuntime::BatchGetRecordResponse, "POST", "/BatchGetRecord",
      body: input.to_json, content_type: "application/json",
      errors: [AccessForbidden, InternalFailure, ServiceUnavailable, ValidationError]

    # Writes a batch of `Records` to one or more `FeatureGroup`s. Use this
    # API for bulk ingestion of records into the `OnlineStore` and
    # `OfflineStore`.
    #
    # You can set the ingested records to expire at a given time to live
    # (TTL) duration after the record's event time by specifying the
    # `TtlDuration` parameter. A request level `TtlDuration` applies to all
    # entries that do not specify their own `TtlDuration`.
    rest_operation batch_write_record, "BatchWriteRecord", ::AWS::SageMakerFeatureStoreRuntime::BatchWriteRecordRequest, ::AWS::SageMakerFeatureStoreRuntime::BatchWriteRecordResponse, "POST", "/BatchWriteRecord",
      body: input.to_json, content_type: "application/json",
      errors: [AccessForbidden, InternalFailure, ResourceNotFound, ServiceUnavailable, ValidationError]

    # Deletes a `Record` from a `FeatureGroup` in the `OnlineStore`. Feature
    # Store supports both `SoftDelete` and `HardDelete`. For `SoftDelete`
    # (default), feature columns are set to `null` and the record is no
    # longer retrievable by `GetRecord` or `BatchGetRecord`. For
    # `HardDelete`, the complete `Record` is removed from the `OnlineStore`.
    # In both cases, Feature Store appends the deleted record marker to the
    # `OfflineStore`. The deleted record marker is a record with the same
    # `RecordIdentifer` as the original, but with `is_deleted` value set to
    # `True`, `EventTime` set to the delete input `EventTime`, and other
    # feature values set to `null`.
    #
    # Note that the `EventTime` specified in `DeleteRecord` should be set
    # later than the `EventTime` of the existing record in the `OnlineStore`
    # for that `RecordIdentifer`. If it is not, the deletion does not occur:
    #
    # - For `SoftDelete`, the existing (not deleted) record remains in the
    #   `OnlineStore`, though the delete record marker is still written to
    #   the `OfflineStore`.
    # - `HardDelete` returns `EventTime`: `400 ValidationException` to
    #   indicate that the delete operation failed. No delete record marker
    #   is written to the `OfflineStore`.
    #
    # When a record is deleted from the `OnlineStore`, the deleted record
    # marker is appended to the `OfflineStore`. If you have the Iceberg
    # table format enabled for your `OfflineStore`, you can remove all
    # history of a record from the `OfflineStore` using Amazon Athena or
    # Apache Spark. For information on how to hard delete a record from the
    # `OfflineStore` with the Iceberg table format enabled, see [Delete
    # records from the offline
    # store](https://docs.aws.amazon.com/sagemaker/latest/dg/feature-store-delete-records.html#feature-store-delete-records-offline-store).
    rest_operation delete_record, "DeleteRecord", ::AWS::SageMakerFeatureStoreRuntime::DeleteRecordRequest, nil, "DELETE", "/FeatureGroup/{FeatureGroupName}", return_type: Nil, path_shape: "DeleteRecordRequest",
      errors: [AccessForbidden, InternalFailure, ServiceUnavailable, ValidationError]

    # Use for `OnlineStore` serving from a `FeatureStore`. Only the latest
    # records stored in the `OnlineStore` can be retrieved. If no Record
    # with `RecordIdentifierValue` is found, then an empty result is
    # returned.
    rest_operation get_record, "GetRecord", ::AWS::SageMakerFeatureStoreRuntime::GetRecordRequest, ::AWS::SageMakerFeatureStoreRuntime::GetRecordResponse, "GET", "/FeatureGroup/{FeatureGroupName}", path_shape: "GetRecordRequest",
      errors: [AccessForbidden, InternalFailure, ResourceNotFound, ServiceUnavailable, ValidationError]

    # Lists the `RecordIdentifier` values of all records stored in a
    # `FeatureGroup`'s `OnlineStore`. This enables you to discover which
    # records exist without retrieving the full record data.
    rest_operation list_records, "ListRecords", ::AWS::SageMakerFeatureStoreRuntime::ListRecordsRequest, ::AWS::SageMakerFeatureStoreRuntime::ListRecordsResponse, "POST", "/FeatureGroup/{FeatureGroupName}/ListRecords", path_shape: "ListRecordsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessForbidden, InternalFailure, ResourceNotFound, ServiceUnavailable, ValidationError]

    # The `PutRecord` API is used to ingest a list of `Records` into your
    # feature group.
    #
    # If a new record’s `EventTime` is greater, the new record is written
    # to both the `OnlineStore` and `OfflineStore`. Otherwise, the record is
    # a historic record and it is written only to the `OfflineStore`.
    #
    # You can specify the ingestion to be applied to the `OnlineStore`,
    # `OfflineStore`, or both by using the `TargetStores` request parameter.
    #
    # You can set the ingested record to expire at a given time to live
    # (TTL) duration after the record’s event time, `ExpiresAt` =
    # `EventTime` + `TtlDuration`, by specifying the `TtlDuration`
    # parameter. A record level `TtlDuration` is set when specifying the
    # `TtlDuration` parameter using the `PutRecord` API call. If the input
    # `TtlDuration` is `null` or unspecified, `TtlDuration` is set to the
    # default feature group level `TtlDuration`. A record level
    # `TtlDuration` supersedes the group level `TtlDuration`.
    rest_operation put_record, "PutRecord", ::AWS::SageMakerFeatureStoreRuntime::PutRecordRequest, nil, "PUT", "/FeatureGroup/{FeatureGroupName}", return_type: Nil, path_shape: "PutRecordRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessForbidden, InternalFailure, ServiceUnavailable, ValidationError]

    # Updates one or more feature values for an existing record in the
    # specified feature group. Features that you do not include in the
    # request remain unchanged. You can update up to 100 features per call.
    #
    # **Important:**
    #
    # This operation is available only for feature groups that use the
    # `Standard_V2` or `InMemory` online store type.
    #
    # The record must already exist. If the record does not exist or has
    # been soft-deleted, the operation returns a `ResourceNotFound` error.
    # To create a record, use `PutRecord`.
    #
    # If you provide an `EventTime` that is older than the record's current
    # `EventTime`, the service rejects the update with a
    # `ConflictException`. If the `EventTime` is equal to or newer than the
    # current value, the service applies the update. If you omit
    # `EventTime`, the service keeps the record's existing `EventTime` and
    # applies the update.
    #
    # If you specify a `TtlDuration`, you must also provide an `EventTime`
    # in the request. Otherwise, the operation returns a `ValidationError`.
    rest_operation update_record, "UpdateRecord", ::AWS::SageMakerFeatureStoreRuntime::UpdateRecordRequest, nil, "POST", "/FeatureGroup/{FeatureGroupName}/Record", return_type: Nil, path_shape: "UpdateRecordRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessForbidden, ConflictException, InternalFailure, ResourceNotFound, ServiceUnavailable, ValidationError]

    def list_records_pages(input : ListRecordsRequest) : ::Iterator(ListRecordsResponse)
      Paginators::ListRecords.new(self, input)
    end

    define_kwargs_overload(:list_records_pages, ListRecordsRequest, ::Iterator(ListRecordsResponse))

    def list_records_each_item(input : ListRecordsRequest) : ::Iterator(::String)
      list_records_pages(input).flat_map do |page|
        page.record_identifiers || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_records_each_item, ListRecordsRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :batch_get_record, input: BatchGetRecordRequest, output: BatchGetRecordResponse, kind: :request},
      {name: :batch_write_record, input: BatchWriteRecordRequest, output: BatchWriteRecordResponse, kind: :request},
      {name: :delete_record, input: DeleteRecordRequest, output: Nil, kind: :request},
      {name: :get_record, input: GetRecordRequest, output: GetRecordResponse, kind: :request},
      {name: :list_records, input: ListRecordsRequest, output: ListRecordsResponse, kind: :request},
      {name: :put_record, input: PutRecordRequest, output: Nil, kind: :request},
      {name: :update_record, input: UpdateRecordRequest, output: Nil, kind: :request},
    }
  end
end
