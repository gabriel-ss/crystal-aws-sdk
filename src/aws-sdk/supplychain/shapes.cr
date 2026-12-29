require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SupplyChain
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have the required privileges to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # The BillOfMaterialsImportJob details.
  class BillOfMaterialsImportJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The BillOfMaterialsImportJob instanceId.
    member instance_id : ::String, "instanceId", required: true

    # **Required.**
    # The BillOfMaterialsImportJob jobId.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The BillOfMaterialsImportJob ConfigurationJobStatus.
    member status : (AWS::SupplyChain::ConfigurationJobStatus | ::String), "status", converter: AWS::SupplyChain::Converters::ConfigurationJobStatus, required: true

    # **Required.**
    # The S3 URI from which the CSV is read.
    member s3uri : ::String, "s3uri", required: true

    # When the BillOfMaterialsImportJob has reached a terminal state, there
    # will be a message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The status of the job.
  ::AWS::Core.define_aws_enum(::AWS::SupplyChain::ConfigurationJobStatus, ConfigurationJobStatus,
    {New, "NEW", ""},
    {Failed, "FAILED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Queued, "QUEUED", ""},
    {Success, "SUCCESS", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Updating or deleting a resource can cause an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # The request parameters for CreateBillOfMaterialsImportJob.
  class CreateBillOfMaterialsImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # The S3 URI of the CSV file to be imported. The bucket must grant
    # permissions for AWS Supply Chain to read the file.
    member s3uri : ::String, "s3uri", required: true

    # An idempotency token ensures the API request is only completed no more
    # than once. This way, retrying the request will not trigger the
    # operation multiple times. A client token is a unique, case-sensitive
    # string of 33 to 128 ASCII characters. To make an idempotent API
    # request, specify a client token in the request. You should not reuse
    # the same client token for other requests. If you retry a successful
    # request with the same client token, the request will succeed with no
    # further actions being taken, and you will receive the same API
    # response as the original successful request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The response parameters of CreateBillOfMaterialsImportJob.
  class CreateBillOfMaterialsImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The new BillOfMaterialsImportJob identifier.
    member job_id : ::String, "jobId", required: true

    define_shape_methods
  end

  # The request parameters for CreateDataIntegrationFlow.
  class CreateDataIntegrationFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # Name of the DataIntegrationFlow.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The source configurations for DataIntegrationFlow.
    member sources : ::Array(AWS::SupplyChain::DataIntegrationFlowSource), "sources", required: true

    # **Required.**
    # The transformation configurations for DataIntegrationFlow.
    member transformation : AWS::SupplyChain::DataIntegrationFlowTransformation, "transformation", required: true

    # **Required.**
    # The target configurations for DataIntegrationFlow.
    member target : AWS::SupplyChain::DataIntegrationFlowTarget, "target", required: true

    # The tags of the DataIntegrationFlow to be created
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_id="
      @instance_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", sources="
      @sources.inspect(io)
      io << ", transformation="
      io << "[REDACTED]"
      io << ", target="
      @target.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # The response parameters for CreateDataIntegrationFlow.
  class CreateDataIntegrationFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", required: true

    # **Required.**
    # The name of the DataIntegrationFlow created.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # The request parameters for CreateDataLakeDataset.
  class CreateDataLakeDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # The namespace of the dataset, besides the custom defined namespace,
    # every instance comes with below pre-defined namespaces:
    #
    # - **asc** - For information on the Amazon Web Services Supply Chain
    #   supported datasets see
    #   [https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html).
    # - **default** - For datasets with custom user-defined schemas.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    # **Required.**
    # The name of the dataset. For **asc** name space, the name must be one
    # of the supported data entities under
    # [https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html).
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # The custom schema of the data lake dataset and required for dataset in
    # **default** and custom namespaces.
    member schema : AWS::SupplyChain::DataLakeDatasetSchema, "schema"

    # The description of the dataset.
    member description : ::String, "description"

    # The partition specification of the dataset. Partitioning can
    # effectively improve the dataset query performance by reducing the
    # amount of data scanned during query execution. But partitioning or not
    # will affect how data get ingested by data ingestion methods, such as
    # SendDataIntegrationEvent's dataset UPSERT will upsert records within
    # partition (instead of within whole dataset). For more details, refer
    # to those data ingestion documentations.
    member partition_spec : AWS::SupplyChain::DataLakeDatasetPartitionSpec, "partitionSpec"

    # The tags of the dataset.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The response parameters of CreateDataLakeDataset.
  class CreateDataLakeDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detail of created dataset.
    member dataset : AWS::SupplyChain::DataLakeDataset, "dataset", required: true

    define_shape_methods
  end

  # The request parameters for CreateDataLakeNamespace.
  class CreateDataLakeNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # The name of the namespace. Noted you cannot create namespace with name
    # starting with **asc**, **default**, **scn**, **aws**, **amazon**,
    # **amzn**
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # The description of the namespace.
    member description : ::String, "description"

    # The tags of the namespace.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The response parameters of CreateDataLakeNamespace.
  class CreateDataLakeNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detail of created namespace.
    member namespace : AWS::SupplyChain::DataLakeNamespace, "namespace", required: true

    define_shape_methods
  end

  # The request parameters for CreateInstance.
  class CreateInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The AWS Supply Chain instance name.
    member instance_name : ::String, "instanceName"

    # The AWS Supply Chain instance description.
    member instance_description : ::String, "instanceDescription"

    # The ARN (Amazon Resource Name) of the Key Management Service (KMS) key
    # you provide for encryption. This is required if you do not want to use
    # the Amazon Web Services owned KMS key. If you don't provide anything
    # here, AWS Supply Chain uses the Amazon Web Services owned KMS key.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The DNS subdomain of the web app. This would be "example" in the URL
    # "example.scn.global.on.aws". You can set this to a custom value, as
    # long as the domain isn't already being used by someone else. The name
    # may only include alphanumeric characters and hyphens.
    member web_app_dns_domain : ::String, "webAppDnsDomain"

    # The Amazon Web Services tags of an instance to be created.
    member tags : ::Hash(::String, ::String), "tags"

    # The client token for idempotency.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The response parameters for CreateInstance.
  class CreateInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The AWS Supply Chain instance resource data details.
    member instance : AWS::SupplyChain::Instance, "instance", required: true

    define_shape_methods
  end

  # The data integration event details.
  class DataIntegrationEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The AWS Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", required: true

    # **Required.**
    # The unique event identifier.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The data event type.
    member event_type : (AWS::SupplyChain::DataIntegrationEventType | ::String), "eventType", converter: AWS::SupplyChain::Converters::DataIntegrationEventType, required: true

    # **Required.**
    # Event identifier (for example, orderId for InboundOrder) used for data
    # sharding or partitioning.
    member event_group_id : ::String, "eventGroupId", required: true

    # **Required.**
    # The event timestamp (in epoch seconds).
    member event_timestamp : ::Time, "eventTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The target dataset details for a DATASET event type.
    member dataset_target_details : AWS::SupplyChain::DataIntegrationEventDatasetTargetDetails, "datasetTargetDetails"

    define_shape_methods
  end

  # The target dataset load execution details.
  class DataIntegrationEventDatasetLoadExecutionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The event load execution status to target dataset.
    member status : (AWS::SupplyChain::DataIntegrationEventDatasetLoadStatus | ::String), "status", converter: AWS::SupplyChain::Converters::DataIntegrationEventDatasetLoadStatus, required: true

    # The failure message (if any) of failed event load execution to
    # dataset.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SupplyChain::DataIntegrationEventDatasetLoadStatus, DataIntegrationEventDatasetLoadStatus,
    {Succeeded, "SUCCEEDED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SupplyChain::DataIntegrationEventDatasetOperationType, DataIntegrationEventDatasetOperationType,
    {Append, "APPEND", ""},
    {Upsert, "UPSERT", ""},
    {Delete, "DELETE", ""},
  )

  # The target dataset configuration for a DATASET event type.
  class DataIntegrationEventDatasetTargetConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The datalake dataset ARN identifier.
    member dataset_identifier : ::String, "datasetIdentifier", required: true

    # **Required.**
    # The target dataset load operation type.
    member operation_type : (AWS::SupplyChain::DataIntegrationEventDatasetOperationType | ::String), "operationType", converter: AWS::SupplyChain::Converters::DataIntegrationEventDatasetOperationType, required: true

    define_shape_methods
  end

  # The target dataset details for a DATASET event type.
  class DataIntegrationEventDatasetTargetDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The datalake dataset ARN identifier.
    member dataset_identifier : ::String, "datasetIdentifier", required: true

    # **Required.**
    # The target dataset load operation type. The available options are:
    #
    # - **APPEND** - Add new records to the dataset. Noted that this
    #   operation type will just try to append records as-is without any
    #   primary key or partition constraints.
    # - **UPSERT** - Modify existing records in the dataset with primary key
    #   configured, events for datasets without primary keys are not
    #   allowed. If event data contains primary keys that match records in
    #   the dataset within same partition, then those existing records (in
    #   that partition) will be updated. If primary keys do not match, new
    #   records will be added. Note that if dataset contain records with
    #   duplicate primary key values in the same partition, those duplicate
    #   records will be deduped into one updated record.
    # - **DELETE** - Remove existing records in the dataset with primary key
    #   configured, events for datasets without primary keys are not
    #   allowed. If event data contains primary keys that match records in
    #   the dataset within same partition, then those existing records (in
    #   that partition) will be deleted. If primary keys do not match, no
    #   actions will be done. Note that if dataset contain records with
    #   duplicate primary key values in the same partition, all those
    #   duplicates will be removed.
    member operation_type : (AWS::SupplyChain::DataIntegrationEventDatasetOperationType | ::String), "operationType", converter: AWS::SupplyChain::Converters::DataIntegrationEventDatasetOperationType, required: true

    # **Required.**
    # The target dataset load execution.
    member dataset_load_execution : AWS::SupplyChain::DataIntegrationEventDatasetLoadExecutionDetails, "datasetLoadExecution", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SupplyChain::DataIntegrationEventType, DataIntegrationEventType,
    {Forecast, "scn.data.forecast", ""},
    {InventoryLevel, "scn.data.inventorylevel", ""},
    {InboundOrder, "scn.data.inboundorder", ""},
    {InboundOrderLine, "scn.data.inboundorderline", ""},
    {InboundOrderLineSchedule, "scn.data.inboundorderlineschedule", ""},
    {OutboundOrderLine, "scn.data.outboundorderline", ""},
    {OutboundShipment, "scn.data.outboundshipment", ""},
    {ProcessHeader, "scn.data.processheader", ""},
    {ProcessOperation, "scn.data.processoperation", ""},
    {ProcessProduct, "scn.data.processproduct", ""},
    {Reservation, "scn.data.reservation", ""},
    {Shipment, "scn.data.shipment", ""},
    {ShipmentStop, "scn.data.shipmentstop", ""},
    {ShipmentStopOrder, "scn.data.shipmentstoporder", ""},
    {SupplyPlan, "scn.data.supplyplan", ""},
    {Dataset, "scn.data.dataset", ""},
  )

  # The DataIntegrationFlow details.
  class DataIntegrationFlow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The DataIntegrationFlow instance ID.
    member instance_id : ::String, "instanceId", required: true

    # **Required.**
    # The DataIntegrationFlow name.
    member name : ::String, "name", required: true

    # **Required.**
    # The DataIntegrationFlow source configurations.
    member sources : ::Array(AWS::SupplyChain::DataIntegrationFlowSource), "sources", required: true

    # **Required.**
    # The DataIntegrationFlow transformation configurations.
    member transformation : AWS::SupplyChain::DataIntegrationFlowTransformation, "transformation", required: true

    # **Required.**
    # The DataIntegrationFlow target configuration.
    member target : AWS::SupplyChain::DataIntegrationFlowTarget, "target", required: true

    # **Required.**
    # The DataIntegrationFlow creation timestamp.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The DataIntegrationFlow last modified timestamp.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_id="
      @instance_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", sources="
      @sources.inspect(io)
      io << ", transformation="
      io << "[REDACTED]"
      io << ", target="
      @target.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ">"
    end
  end

  # The dataset options used in dataset source and target configurations.
  class DataIntegrationFlowDatasetOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The target dataset's data load type. This only affects how source S3
    # files are selected in the S3-to-dataset flow.
    #
    # - **REPLACE** - Target dataset will get replaced with the new file
    #   added under the source s3 prefix.
    # - **INCREMENTAL** - Target dataset will get updated with the
    #   up-to-date content under S3 prefix incorporating any file additions
    #   or removals there.
    member load_type : (AWS::SupplyChain::DataIntegrationFlowLoadType | ::String), "loadType", converter: AWS::SupplyChain::Converters::DataIntegrationFlowLoadType

    # The option to perform deduplication on data records sharing same
    # primary key values. If disabled, transformed data with duplicate
    # primary key values will ingest into dataset, for datasets within
    # **asc** namespace, such duplicates will cause ingestion fail. If
    # enabled without dedupeStrategy, deduplication is done by retaining a
    # random data record among those sharing the same primary key values. If
    # enabled with dedupeStragtegy, the deduplication is done following the
    # strategy.
    #
    # Note that target dataset may have partition configured, when dedupe is
    # enabled, it only dedupe against primary keys and retain only one
    # record out of those duplicates regardless of its partition status.
    member dedupe_records : ::Bool, "dedupeRecords"

    # The deduplication strategy to dedupe the data records sharing same
    # primary key values of the target dataset. This strategy only applies
    # to target dataset with primary keys and with dedupeRecords option
    # enabled. If transformed data still got duplicates after the
    # dedupeStrategy evaluation, a random data record is chosen to be
    # retained.
    member dedupe_strategy : AWS::SupplyChain::DataIntegrationFlowDedupeStrategy, "dedupeStrategy"

    define_shape_methods
  end

  # The details of a flow execution with dataset source.
  class DataIntegrationFlowDatasetSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the dataset source.
    member dataset_identifier : ::String, "datasetIdentifier", required: true

    define_shape_methods
  end

  # The dataset DataIntegrationFlow source configuration parameters.
  class DataIntegrationFlowDatasetSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the dataset.
    member dataset_identifier : ::String, "datasetIdentifier", required: true

    # The dataset DataIntegrationFlow source options.
    member options : AWS::SupplyChain::DataIntegrationFlowDatasetOptions, "options"

    define_shape_methods
  end

  # The dataset DataIntegrationFlow target configuration parameters.
  class DataIntegrationFlowDatasetTargetConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The dataset ARN.
    member dataset_identifier : ::String, "datasetIdentifier", required: true

    # The dataset DataIntegrationFlow target options.
    member options : AWS::SupplyChain::DataIntegrationFlowDatasetOptions, "options"

    define_shape_methods
  end

  # The deduplication strategy details.
  class DataIntegrationFlowDedupeStrategy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the deduplication strategy.
    #
    # - **FIELD_PRIORITY** - Field priority configuration for the
    #   deduplication strategy specifies an ordered list of fields used to
    #   tie-break the data records sharing the same primary key values.
    #   Fields earlier in the list have higher priority for evaluation. For
    #   each field, the sort order determines whether to retain data record
    #   with larger or smaller field value.
    member type_ : (AWS::SupplyChain::DataIntegrationFlowDedupeStrategyType | ::String), "type", converter: AWS::SupplyChain::Converters::DataIntegrationFlowDedupeStrategyType, required: true

    # The field priority deduplication strategy.
    member field_priority : AWS::SupplyChain::DataIntegrationFlowFieldPriorityDedupeStrategyConfiguration, "fieldPriority"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SupplyChain::DataIntegrationFlowDedupeStrategyType, DataIntegrationFlowDedupeStrategyType,
    {FieldPriority, "FIELD_PRIORITY", ""},
  )

  # The flow execution details.
  class DataIntegrationFlowExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The flow execution's instanceId.
    member instance_id : ::String, "instanceId", required: true

    # **Required.**
    # The flow execution's flowName.
    member flow_name : ::String, "flowName", required: true

    # **Required.**
    # The flow executionId.
    member execution_id : ::String, "executionId", required: true

    # The status of flow execution.
    member status : (AWS::SupplyChain::DataIntegrationFlowExecutionStatus | ::String), "status", converter: AWS::SupplyChain::Converters::DataIntegrationFlowExecutionStatus

    # The source information for a flow execution.
    member source_info : AWS::SupplyChain::DataIntegrationFlowExecutionSourceInfo, "sourceInfo"

    # The failure message (if any) of failed flow execution.
    member message : ::String, "message"

    # The flow execution start timestamp.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The flow execution end timestamp.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The flow execution output metadata.
    member output_metadata : AWS::SupplyChain::DataIntegrationFlowExecutionOutputMetadata, "outputMetadata"

    define_shape_methods
  end

  # The output metadata of the flow execution.
  class DataIntegrationFlowExecutionOutputMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The S3 URI under which all diagnostic files (such as deduped records
    # if any) are stored.
    member diagnostic_reports_root_s3_uri : ::String, "diagnosticReportsRootS3URI"

    define_shape_methods
  end

  # The source information of a flow execution.
  class DataIntegrationFlowExecutionSourceInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data integration flow execution source type.
    member source_type : (AWS::SupplyChain::DataIntegrationFlowSourceType | ::String), "sourceType", converter: AWS::SupplyChain::Converters::DataIntegrationFlowSourceType, required: true

    # The source details of a flow execution with S3 source.
    member s3_source : AWS::SupplyChain::DataIntegrationFlowS3Source, "s3Source"

    # The source details of a flow execution with dataset source.
    member dataset_source : AWS::SupplyChain::DataIntegrationFlowDatasetSource, "datasetSource"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SupplyChain::DataIntegrationFlowExecutionStatus, DataIntegrationFlowExecutionStatus,
    {Succeeded, "SUCCEEDED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
  )

  # The field used in the field priority deduplication strategy.
  class DataIntegrationFlowFieldPriorityDedupeField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the deduplication field. Must exist in the dataset and not
    # be a primary key.
    member name : ::String, "name", required: true

    # **Required.**
    # The sort order for the deduplication field.
    member sort_order : (AWS::SupplyChain::DataIntegrationFlowFieldPriorityDedupeSortOrder | ::String), "sortOrder", converter: AWS::SupplyChain::Converters::DataIntegrationFlowFieldPriorityDedupeSortOrder, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SupplyChain::DataIntegrationFlowFieldPriorityDedupeSortOrder, DataIntegrationFlowFieldPriorityDedupeSortOrder,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  # The field priority deduplication strategy details.
  class DataIntegrationFlowFieldPriorityDedupeStrategyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of field names and their sort order for deduplication,
    # arranged in descending priority from highest to lowest.
    member fields : ::Array(AWS::SupplyChain::DataIntegrationFlowFieldPriorityDedupeField), "fields", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SupplyChain::DataIntegrationFlowFileType, DataIntegrationFlowFileType,
    {Csv, "CSV", ""},
    {Parquet, "PARQUET", ""},
    {Json, "JSON", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SupplyChain::DataIntegrationFlowLoadType, DataIntegrationFlowLoadType,
    {Incremental, "INCREMENTAL", ""},
    {Replace, "REPLACE", ""},
  )

  # The Amazon S3 options used in S3 source and target configurations.
  class DataIntegrationFlowS3Options
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon S3 file type in S3 options.
    member file_type : (AWS::SupplyChain::DataIntegrationFlowFileType | ::String), "fileType", converter: AWS::SupplyChain::Converters::DataIntegrationFlowFileType

    define_shape_methods
  end

  # The details of a flow execution with S3 source.
  class DataIntegrationFlowS3Source
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The S3 bucket name of the S3 source.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # The S3 object key of the S3 source.
    member key : ::String, "key", required: true

    define_shape_methods
  end

  # The S3 DataIntegrationFlow source configuration parameters.
  class DataIntegrationFlowS3SourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The bucketName of the S3 source objects.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # The prefix of the S3 source objects. To trigger data ingestion, S3
    # files need to be put under `s3://bucketName/prefix/`.
    member prefix : ::String, "prefix", required: true

    # The other options of the S3 DataIntegrationFlow source.
    member options : AWS::SupplyChain::DataIntegrationFlowS3Options, "options"

    define_shape_methods
  end

  # The S3 DataIntegrationFlow target configuration parameters.
  class DataIntegrationFlowS3TargetConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The bucketName of the S3 target objects.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # The prefix of the S3 target objects.
    member prefix : ::String, "prefix", required: true

    # The S3 DataIntegrationFlow target options.
    member options : AWS::SupplyChain::DataIntegrationFlowS3Options, "options"

    define_shape_methods
  end

  # The SQL DataIntegrationFlow transformation configuration parameters.
  class DataIntegrationFlowSQLTransformationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The transformation SQL query body based on SparkSQL.
    member query : ::String, "query", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The DataIntegrationFlow source parameters.
  class DataIntegrationFlowSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The DataIntegrationFlow source type.
    member source_type : (AWS::SupplyChain::DataIntegrationFlowSourceType | ::String), "sourceType", converter: AWS::SupplyChain::Converters::DataIntegrationFlowSourceType, required: true

    # **Required.**
    # The DataIntegrationFlow source name that can be used as table alias in
    # SQL transformation query.
    member source_name : ::String, "sourceName", required: true

    # The S3 DataIntegrationFlow source.
    member s3_source : AWS::SupplyChain::DataIntegrationFlowS3SourceConfiguration, "s3Source"

    # The dataset DataIntegrationFlow source.
    member dataset_source : AWS::SupplyChain::DataIntegrationFlowDatasetSourceConfiguration, "datasetSource"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SupplyChain::DataIntegrationFlowSourceType, DataIntegrationFlowSourceType,
    {S3, "S3", ""},
    {Dataset, "DATASET", ""},
  )

  # The DataIntegrationFlow target parameters.
  class DataIntegrationFlowTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The DataIntegrationFlow target type.
    member target_type : (AWS::SupplyChain::DataIntegrationFlowTargetType | ::String), "targetType", converter: AWS::SupplyChain::Converters::DataIntegrationFlowTargetType, required: true

    # The S3 DataIntegrationFlow target.
    member s3_target : AWS::SupplyChain::DataIntegrationFlowS3TargetConfiguration, "s3Target"

    # The dataset DataIntegrationFlow target. Note that for AWS Supply Chain
    # dataset under **asc** namespace, it has a connection_id internal field
    # that is not allowed to be provided by client directly, they will be
    # auto populated.
    member dataset_target : AWS::SupplyChain::DataIntegrationFlowDatasetTargetConfiguration, "datasetTarget"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SupplyChain::DataIntegrationFlowTargetType, DataIntegrationFlowTargetType,
    {S3, "S3", ""},
    {Dataset, "DATASET", ""},
  )

  # The DataIntegrationFlow transformation parameters.
  class DataIntegrationFlowTransformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The DataIntegrationFlow transformation type.
    member transformation_type : (AWS::SupplyChain::DataIntegrationFlowTransformationType | ::String), "transformationType", converter: AWS::SupplyChain::Converters::DataIntegrationFlowTransformationType, required: true

    # The SQL DataIntegrationFlow transformation configuration.
    member sql_transformation : AWS::SupplyChain::DataIntegrationFlowSQLTransformationConfiguration, "sqlTransformation"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " transformation_type="
      @transformation_type.inspect(io)
      io << ", sql_transformation="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SupplyChain::DataIntegrationFlowTransformationType, DataIntegrationFlowTransformationType,
    {Sql, "SQL", ""},
    {None, "NONE", ""},
  )

  # The data lake dataset details.
  class DataLakeDataset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", required: true

    # **Required.**
    # The namespace of the dataset, besides the custom defined namespace,
    # every instance comes with below pre-defined namespaces:
    #
    # - **asc** - For information on the Amazon Web Services Supply Chain
    #   supported datasets see
    #   [https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html).
    # - **default** - For datasets with custom user-defined schemas.
    member namespace : ::String, "namespace", required: true

    # **Required.**
    # The name of the dataset. For **asc** namespace, the name must be one
    # of the supported data entities under
    # [https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html).
    member name : ::String, "name", required: true

    # **Required.**
    # The arn of the dataset.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The schema of the dataset.
    member schema : AWS::SupplyChain::DataLakeDatasetSchema, "schema", required: true

    # **Required.**
    # The creation time of the dataset.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The last modified time of the dataset.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the dataset.
    member description : ::String, "description"

    member partition_spec : AWS::SupplyChain::DataLakeDatasetPartitionSpec, "partitionSpec"

    define_shape_methods
  end

  # The detail of the partition field.
  class DataLakeDatasetPartitionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the partition field.
    member name : ::String, "name", required: true

    # **Required.**
    # The transformation of the partition field. A transformation specifies
    # how to partition on a given field. For example, with timestamp you can
    # specify that you'd like to partition fields by day, e.g. data record
    # with value 2025-01-03T00:00:00Z in partition field is in 2025-01-03
    # partition. Also noted that data record without any value in optional
    # partition field is in NULL partition.
    member transform : AWS::SupplyChain::DataLakeDatasetPartitionFieldTransform, "transform", required: true

    define_shape_methods
  end

  # The detail of the partition field transformation.
  class DataLakeDatasetPartitionFieldTransform
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of partitioning transformation for this field. The available
    # options are:
    #
    # - **IDENTITY** - Partitions data on a given field by its exact values.
    # - **YEAR** - Partitions data on a timestamp field using year
    #   granularity.
    # - **MONTH** - Partitions data on a timestamp field using month
    #   granularity.
    # - **DAY** - Partitions data on a timestamp field using day
    #   granularity.
    # - **HOUR** - Partitions data on a timestamp field using hour
    #   granularity.
    member type_ : (AWS::SupplyChain::DataLakeDatasetPartitionTransformType | ::String), "type", converter: AWS::SupplyChain::Converters::DataLakeDatasetPartitionTransformType, required: true

    define_shape_methods
  end

  # The partition specification for a dataset.
  class DataLakeDatasetPartitionSpec
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The fields on which to partition a dataset. The partitions will be
    # applied hierarchically based on the order of this list.
    member fields : ::Array(AWS::SupplyChain::DataLakeDatasetPartitionField), "fields", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SupplyChain::DataLakeDatasetPartitionTransformType, DataLakeDatasetPartitionTransformType,
    {Year, "YEAR", ""},
    {Month, "MONTH", ""},
    {Day, "DAY", ""},
    {Hour, "HOUR", ""},
    {Identity, "IDENTITY", ""},
  )

  # The detail of the primary key field.
  class DataLakeDatasetPrimaryKeyField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the primary key field.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # The schema details of the dataset. Note that for AWS Supply Chain
  # dataset under **asc** namespace, it may have internal fields like
  # connection_id that will be auto populated by data ingestion methods.
  class DataLakeDatasetSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the dataset schema.
    member name : ::String, "name", required: true

    # **Required.**
    # The list of field details of the dataset schema.
    member fields : ::Array(AWS::SupplyChain::DataLakeDatasetSchemaField), "fields", required: true

    # The list of primary key fields for the dataset. Primary keys defined
    # can help data ingestion methods to ensure data uniqueness:
    # CreateDataIntegrationFlow's dedupe strategy will leverage primary keys
    # to perform records deduplication before write to dataset;
    # SendDataIntegrationEvent's UPSERT and DELETE can only work with
    # dataset with primary keys. For more details, refer to those data
    # ingestion documentations.
    #
    # Note that defining primary keys does not necessarily mean the dataset
    # cannot have duplicate records, duplicate records can still be ingested
    # if CreateDataIntegrationFlow's dedupe disabled or through
    # SendDataIntegrationEvent's APPEND operation.
    member primary_keys : ::Array(AWS::SupplyChain::DataLakeDatasetPrimaryKeyField), "primaryKeys"

    define_shape_methods
  end

  # The dataset field details.
  class DataLakeDatasetSchemaField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The dataset field name.
    member name : ::String, "name", required: true

    # **Required.**
    # The dataset field type.
    member type_ : (AWS::SupplyChain::DataLakeDatasetSchemaFieldType | ::String), "type", converter: AWS::SupplyChain::Converters::DataLakeDatasetSchemaFieldType, required: true

    # **Required.**
    # Indicate if the field is required or not.
    member is_required : ::Bool, "isRequired", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SupplyChain::DataLakeDatasetSchemaFieldType, DataLakeDatasetSchemaFieldType,
    {Int, "INT", ""},
    {Double, "DOUBLE", ""},
    {String, "STRING", ""},
    {Timestamp, "TIMESTAMP", ""},
    {Long, "LONG", ""},
  )

  # The data lake namespace details.
  class DataLakeNamespace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", required: true

    # **Required.**
    # The name of the namespace.
    member name : ::String, "name", required: true

    # **Required.**
    # The arn of the namespace.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The creation time of the namespace.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The last modified time of the namespace.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the namespace.
    member description : ::String, "description"

    define_shape_methods
  end

  # The request parameters for DeleteDataIntegrationFlow.
  class DeleteDataIntegrationFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # The name of the DataIntegrationFlow to be deleted.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  # The response parameters for DeleteDataIntegrationFlow.
  class DeleteDataIntegrationFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", required: true

    # **Required.**
    # The name of the DataIntegrationFlow deleted.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # The request parameters of DeleteDataLakeDataset.
  class DeleteDataLakeDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # The namespace of the dataset, besides the custom defined namespace,
    # every instance comes with below pre-defined namespaces:
    #
    # - **asc** - For information on the Amazon Web Services Supply Chain
    #   supported datasets see
    #   [https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html).
    # - **default** - For datasets with custom user-defined schemas.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    # **Required.**
    # The name of the dataset. For **asc** namespace, the name must be one
    # of the supported data entities under
    # [https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html).
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  # The response parameters of DeleteDataLakeDataset.
  class DeleteDataLakeDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The AWS Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", required: true

    # **Required.**
    # The namespace of deleted dataset.
    member namespace : ::String, "namespace", required: true

    # **Required.**
    # The name of deleted dataset.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # The request parameters of DeleteDataLakeNamespace.
  class DeleteDataLakeNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # The name of the namespace. Noted you cannot delete pre-defined
    # namespace like **asc**, **default** which are only deleted through
    # instance deletion.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  # The response parameters of DeleteDataLakeNamespace.
  class DeleteDataLakeNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The AWS Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", required: true

    # **Required.**
    # The name of deleted namespace.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # The request parameters for DeleteInstance.
  class DeleteInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    define_shape_methods
  end

  # The response parameters for DeleteInstance.
  class DeleteInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The AWS Supply Chain instance resource data details.
    member instance : AWS::SupplyChain::Instance, "instance", required: true

    define_shape_methods
  end

  # The request parameters for GetBillOfMaterialsImportJob.
  class GetBillOfMaterialsImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # The BillOfMaterialsImportJob identifier.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  # The response parameters for GetBillOfMaterialsImportJob.
  class GetBillOfMaterialsImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The BillOfMaterialsImportJob.
    member job : AWS::SupplyChain::BillOfMaterialsImportJob, "job", required: true

    define_shape_methods
  end

  # The request parameters for GetDataIntegrationEvent.
  class GetDataIntegrationEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # The unique event identifier.
    member event_id : ::String, "eventId", ignore_serialize: true, required: true, http: {location: :label, wire: "eventId"}

    define_shape_methods
  end

  # The response parameters for GetDataIntegrationEvent.
  class GetDataIntegrationEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the DataIntegrationEvent returned.
    member event : AWS::SupplyChain::DataIntegrationEvent, "event", required: true

    define_shape_methods
  end

  # The request parameters of GetFlowExecution.
  class GetDataIntegrationFlowExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # The flow name.
    member flow_name : ::String, "flowName", ignore_serialize: true, required: true, http: {location: :label, wire: "flowName"}

    # **Required.**
    # The flow execution identifier.
    member execution_id : ::String, "executionId", ignore_serialize: true, required: true, http: {location: :label, wire: "executionId"}

    define_shape_methods
  end

  # The response parameters of GetFlowExecution.
  class GetDataIntegrationFlowExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The flow execution details.
    member flow_execution : AWS::SupplyChain::DataIntegrationFlowExecution, "flowExecution", required: true

    define_shape_methods
  end

  # The request parameters for GetDataIntegrationFlow.
  class GetDataIntegrationFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # The name of the DataIntegrationFlow created.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  # The response parameters for GetDataIntegrationFlow.
  class GetDataIntegrationFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the DataIntegrationFlow returned.
    member flow : AWS::SupplyChain::DataIntegrationFlow, "flow", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " flow="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request parameters for GetDataLakeDataset.
  class GetDataLakeDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # The namespace of the dataset, besides the custom defined namespace,
    # every instance comes with below pre-defined namespaces:
    #
    # - **asc** - For information on the Amazon Web Services Supply Chain
    #   supported datasets see
    #   [https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html).
    # - **default** - For datasets with custom user-defined schemas.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    # **Required.**
    # The name of the dataset. For **asc** namespace, the name must be one
    # of the supported data entities under
    # [https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html).
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  # The response parameters for GetDataLakeDataset.
  class GetDataLakeDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fetched dataset details.
    member dataset : AWS::SupplyChain::DataLakeDataset, "dataset", required: true

    define_shape_methods
  end

  # The request parameters for GetDataLakeNamespace.
  class GetDataLakeNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # The name of the namespace. Besides the namespaces user created, you
    # can also specify the pre-defined namespaces:
    #
    # - **asc** - Pre-defined namespace containing Amazon Web Services
    #   Supply Chain supported datasets, see
    #   [https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html).
    # - **default** - Pre-defined namespace containing datasets with custom
    #   user-defined schemas.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  # The response parameters for GetDataLakeNamespace.
  class GetDataLakeNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fetched namespace details.
    member namespace : AWS::SupplyChain::DataLakeNamespace, "namespace", required: true

    define_shape_methods
  end

  # The request parameters for GetInstance.
  class GetInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS Supply Chain instance identifier
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    define_shape_methods
  end

  # The response parameters for GetInstance.
  class GetInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The instance resource data details.
    member instance : AWS::SupplyChain::Instance, "instance", required: true

    define_shape_methods
  end

  # The details of the instance.
  class Instance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", required: true

    # **Required.**
    # The Amazon Web Services account ID that owns the instance.
    member aws_account_id : ::String, "awsAccountId", required: true

    # **Required.**
    # The state of the instance.
    member state : (AWS::SupplyChain::InstanceState | ::String), "state", converter: AWS::SupplyChain::Converters::InstanceState, required: true

    # The Amazon Web Services Supply Chain instance error message. If the
    # instance results in an unhealthy state, customers need to check the
    # error message, delete the current instance, and recreate a new one
    # based on the mitigation from the error message.
    member error_message : ::String, "errorMessage"

    # The WebApp DNS domain name of the instance.
    member web_app_dns_domain : ::String, "webAppDnsDomain"

    # The instance creation timestamp.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter

    # The instance last modified timestamp.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Supply Chain instance name.
    member instance_name : ::String, "instanceName"

    # The Amazon Web Services Supply Chain instance description.
    member instance_description : ::String, "instanceDescription"

    # The ARN (Amazon Resource Name) of the Key Management Service (KMS) key
    # you optionally provided for encryption. If you did not provide
    # anything here, AWS Supply Chain uses the Amazon Web Services owned KMS
    # key and nothing is returned.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The version number of the instance.
    member version_number : ::Float64, "versionNumber", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SupplyChain::InstanceState, InstanceState,
    {Initializing, "Initializing", ""},
    {Active, "Active", ""},
    {CreateFailed, "CreateFailed", ""},
    {DeleteFailed, "DeleteFailed", ""},
    {Deleting, "Deleting", ""},
    {Deleted, "Deleted", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Unexpected error during processing of request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # The request parameters for ListDataIntegrationEvents.
  class ListDataIntegrationEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # List data integration events for the specified eventType.
    member event_type : (AWS::SupplyChain::DataIntegrationEventType | ::String), "eventType", converter: AWS::SupplyChain::Converters::DataIntegrationEventType, ignore_serialize: true, http: {location: :query, wire: "eventType"}

    # The pagination token to fetch the next page of the data integration
    # events.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Specify the maximum number of data integration events to fetch in one
    # paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # The response parameters for ListDataIntegrationEvents.
  class ListDataIntegrationEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of data integration events.
    member events : ::Array(AWS::SupplyChain::DataIntegrationEvent), "events", required: true

    # The pagination token to fetch the next page of the
    # ListDataIntegrationEvents.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The request parameters of ListFlowExecutions.
  class ListDataIntegrationFlowExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # The flow name.
    member flow_name : ::String, "flowName", ignore_serialize: true, required: true, http: {location: :label, wire: "flowName"}

    # The pagination token to fetch next page of flow executions.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The number to specify the max number of flow executions to fetch in
    # this paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # The response parameters of ListFlowExecutions.
  class ListDataIntegrationFlowExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of flow executions.
    member flow_executions : ::Array(AWS::SupplyChain::DataIntegrationFlowExecution), "flowExecutions", required: true

    # The pagination token to fetch next page of flow executions.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The request parameters for ListDataIntegrationFlows.
  class ListDataIntegrationFlowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # The pagination token to fetch the next page of the
    # DataIntegrationFlows.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Specify the maximum number of DataIntegrationFlows to fetch in one
    # paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # The response parameters for ListDataIntegrationFlows.
  class ListDataIntegrationFlowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The response parameters for ListDataIntegrationFlows.
    member flows : ::Array(AWS::SupplyChain::DataIntegrationFlow), "flows", required: true

    # The pagination token to fetch the next page of the
    # DataIntegrationFlows.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " flows="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # The request parameters of ListDataLakeDatasets.
  class ListDataLakeDatasetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # The namespace of the dataset, besides the custom defined namespace,
    # every instance comes with below pre-defined namespaces:
    #
    # - **asc** - For information on the Amazon Web Services Supply Chain
    #   supported datasets see
    #   [https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html).
    # - **default** - For datasets with custom user-defined schemas.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    # The pagination token to fetch next page of datasets.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The max number of datasets to fetch in this paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # The response parameters of ListDataLakeDatasets.
  class ListDataLakeDatasetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of fetched dataset details.
    member datasets : ::Array(AWS::SupplyChain::DataLakeDataset), "datasets", required: true

    # The pagination token to fetch next page of datasets.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The request parameters of ListDataLakeNamespaces.
  class ListDataLakeNamespacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # The pagination token to fetch next page of namespaces.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The max number of namespaces to fetch in this paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # The response parameters of ListDataLakeNamespaces.
  class ListDataLakeNamespacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of fetched namespace details. Noted it only contains custom
    # namespaces, pre-defined namespaces are not included.
    member namespaces : ::Array(AWS::SupplyChain::DataLakeNamespace), "namespaces", required: true

    # The pagination token to fetch next page of namespaces.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The request parameters for ListInstances.
  class ListInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token to fetch the next page of instances.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Specify the maximum number of instances to fetch in this paginated
    # request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The filter to ListInstances based on their names.
    member instance_name_filter : ::Array(::String), "instanceNameFilter", ignore_serialize: true, http: {location: :query, wire: "instanceNameFilter", list: true}

    # The filter to ListInstances based on their state.
    member instance_state_filter : ::Array((AWS::SupplyChain::InstanceState | ::String)), "instanceStateFilter", converter: ::JSON::ArrayConverter(AWS::SupplyChain::Converters::InstanceState), ignore_serialize: true, http: {location: :query, wire: "instanceStateFilter", list: true}

    define_shape_methods
  end

  # The response parameters for ListInstances.
  class ListInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of instances resource data details.
    member instances : ::Array(AWS::SupplyChain::Instance), "instances", required: true

    # The pagination token to fetch the next page of instances.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The request parameters of ListTagsForResource.
  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Supply chain resource ARN that needs tags to
    # be listed.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  # The response parameters of ListTagsForResource.
  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tags added to an Amazon Web Services Supply Chain resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Request references a resource which does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The request parameters for SendDataIntegrationEvent.
  class SendDataIntegrationEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # The data event type.
    #
    # - **scn.data.dataset** - Send data directly to any specified dataset.
    # - **scn.data.supplyplan** - Send data to
    #   [supply_plan](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/supply-plan-entity.html)
    #   dataset.
    # - **scn.data.shipmentstoporder** - Send data to
    #   [shipment_stop_order](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/replenishment-shipment-stop-order-entity.html)
    #   dataset.
    # - **scn.data.shipmentstop** - Send data to
    #   [shipment_stop](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/replenishment-shipment-stop-entity.html)
    #   dataset.
    # - **scn.data.shipment** - Send data to
    #   [shipment](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/replenishment-shipment-entity.html)
    #   dataset.
    # - **scn.data.reservation** - Send data to
    #   [reservation](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/planning-reservation-entity.html)
    #   dataset.
    # - **scn.data.processproduct** - Send data to
    #   [process_product](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/operation-process-product-entity.html)
    #   dataset.
    # - **scn.data.processoperation** - Send data to
    #   [process_operation](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/operation-process-operation-entity.html)
    #   dataset.
    # - **scn.data.processheader** - Send data to
    #   [process_header](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/operation-process-header-entity.html)
    #   dataset.
    # - **scn.data.forecast** - Send data to
    #   [forecast](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/forecast-forecast-entity.html)
    #   dataset.
    # - **scn.data.inventorylevel** - Send data to
    #   [inv_level](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/inventory_mgmnt-inv-level-entity.html)
    #   dataset.
    # - **scn.data.inboundorder** - Send data to
    #   [inbound_order](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/replenishment-inbound-order-entity.html)
    #   dataset.
    # - **scn.data.inboundorderline** - Send data to
    #   [inbound_order_line](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/replenishment-inbound-order-line-entity.html)
    #   dataset.
    # - **scn.data.inboundorderlineschedule** - Send data to
    #   [inbound_order_line_schedule](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/replenishment-inbound-order-line-schedule-entity.html)
    #   dataset.
    # - **scn.data.outboundorderline** - Send data to
    #   [outbound_order_line](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/outbound-fulfillment-order-line-entity.html)
    #   dataset.
    # - **scn.data.outboundshipment** - Send data to
    #   [outbound_shipment](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/outbound-fulfillment-shipment-entity.html)
    #   dataset.
    member event_type : (AWS::SupplyChain::DataIntegrationEventType | ::String), "eventType", converter: AWS::SupplyChain::Converters::DataIntegrationEventType, required: true

    # **Required.**
    # The data payload of the event, should follow the data schema of the
    # target dataset, or see [Data entities supported in AWS Supply
    # Chain](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html).
    # To send single data record, use JsonObject format; to send multiple
    # data records, use JsonArray format.
    #
    # Note that for AWS Supply Chain dataset under **asc** namespace, it has
    # a connection_id internal field that is not allowed to be provided by
    # client directly, they will be auto populated.
    member data : ::String, "data", required: true

    # **Required.**
    # Event identifier (for example, orderId for InboundOrder) used for data
    # sharding or partitioning. Noted under one eventGroupId of same
    # eventType and instanceId, events are processed sequentially in the
    # order they are received by the server.
    member event_group_id : ::String, "eventGroupId", required: true

    # The timestamp (in epoch seconds) associated with the event. If not
    # provided, it will be assigned with current timestamp.
    member event_timestamp : ::Time, "eventTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The idempotent client token. The token is active for 8 hours, and
    # within its lifetime, it ensures the request completes only once upon
    # retry with same client token. If omitted, the AWS SDK generates a
    # unique value so that AWS SDK can safely retry the request upon network
    # errors.
    member client_token : ::String, "clientToken"

    # The target dataset configuration for **scn.data.dataset** event type.
    member dataset_target : AWS::SupplyChain::DataIntegrationEventDatasetTargetConfiguration, "datasetTarget"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_id="
      @instance_id.inspect(io)
      io << ", event_type="
      @event_type.inspect(io)
      io << ", data="
      io << "[REDACTED]"
      io << ", event_group_id="
      @event_group_id.inspect(io)
      io << ", event_timestamp="
      @event_timestamp.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", dataset_target="
      @dataset_target.inspect(io)
      io << ">"
    end
  end

  # The response parameters for SendDataIntegrationEvent.
  class SendDataIntegrationEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique event identifier.
    member event_id : ::String, "eventId", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The request parameters of TagResource.
  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Supply chain resource ARN that needs to be
    # tagged.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags of the Amazon Web Services Supply chain resource to be
    # created.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # The response parameters for TagResource.
  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # The request parameters of UntagResource.
  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Supply chain resource ARN that needs to be
    # untagged.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The list of tag keys to be deleted for an Amazon Web Services Supply
    # Chain resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  # The response parameters of UntagResource.
  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The request parameters for UpdateDataIntegrationFlow.
  class UpdateDataIntegrationFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # The name of the DataIntegrationFlow to be updated.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # The new source configurations for the DataIntegrationFlow.
    member sources : ::Array(AWS::SupplyChain::DataIntegrationFlowSource), "sources"

    # The new transformation configurations for the DataIntegrationFlow.
    member transformation : AWS::SupplyChain::DataIntegrationFlowTransformation, "transformation"

    # The new target configurations for the DataIntegrationFlow.
    member target : AWS::SupplyChain::DataIntegrationFlowTarget, "target"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_id="
      @instance_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", sources="
      @sources.inspect(io)
      io << ", transformation="
      io << "[REDACTED]"
      io << ", target="
      @target.inspect(io)
      io << ">"
    end
  end

  # The response parameters for UpdateDataIntegrationFlow.
  class UpdateDataIntegrationFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the updated DataIntegrationFlow.
    member flow : AWS::SupplyChain::DataIntegrationFlow, "flow", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " flow="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request parameters of UpdateDataLakeDataset.
  class UpdateDataLakeDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # The namespace of the dataset, besides the custom defined namespace,
    # every instance comes with below pre-defined namespaces:
    #
    # - **asc** - For information on the Amazon Web Services Supply Chain
    #   supported datasets see
    #   [https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html).
    # - **default** - For datasets with custom user-defined schemas.
    member namespace : ::String, "namespace", ignore_serialize: true, required: true, http: {location: :label, wire: "namespace"}

    # **Required.**
    # The name of the dataset. For **asc** namespace, the name must be one
    # of the supported data entities under
    # [https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html](https://docs.aws.amazon.com/aws-supply-chain/latest/userguide/data-model-asc.html).
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # The updated description of the data lake dataset.
    member description : ::String, "description"

    define_shape_methods
  end

  # The response parameters of UpdateDataLakeDataset.
  class UpdateDataLakeDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated dataset details.
    member dataset : AWS::SupplyChain::DataLakeDataset, "dataset", required: true

    define_shape_methods
  end

  # The request parameters of UpdateDataLakeNamespace.
  class UpdateDataLakeNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # **Required.**
    # The name of the namespace. Noted you cannot update namespace with name
    # starting with **asc**, **default**, **scn**, **aws**, **amazon**,
    # **amzn**
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # The updated description of the data lake namespace.
    member description : ::String, "description"

    define_shape_methods
  end

  # The response parameters of UpdateDataLakeNamespace.
  class UpdateDataLakeNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated namespace details.
    member namespace : AWS::SupplyChain::DataLakeNamespace, "namespace", required: true

    define_shape_methods
  end

  # The request parameters for UpdateInstance.
  class UpdateInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS Supply Chain instance identifier.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "instanceId"}

    # The AWS Supply Chain instance name.
    member instance_name : ::String, "instanceName"

    # The AWS Supply Chain instance description.
    member instance_description : ::String, "instanceDescription"

    define_shape_methods
  end

  # The response parameters for UpdateInstance.
  class UpdateInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The instance resource data details.
    member instance : AWS::SupplyChain::Instance, "instance", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The input does not satisfy the constraints specified by an AWS service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
