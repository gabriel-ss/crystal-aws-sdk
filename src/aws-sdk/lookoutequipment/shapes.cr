require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::LookoutEquipment
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request could not be completed because you do not have access to the
  # resource.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LookoutEquipment::AutoPromotionResult, AutoPromotionResult,
    {ModelPromoted, "MODEL_PROMOTED", ""},
    {ModelNotPromoted, "MODEL_NOT_PROMOTED", ""},
    {RetrainingInternalError, "RETRAINING_INTERNAL_ERROR", ""},
    {RetrainingCustomerError, "RETRAINING_CUSTOMER_ERROR", ""},
    {RetrainingCancelled, "RETRAINING_CANCELLED", ""},
  )

  # Entity that comprises information on categorical values in data.
  class CategoricalValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether there is a potential data issue related to
    # categorical values.
    member status : (AWS::LookoutEquipment::StatisticalIssueStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::StatisticalIssueStatus, required: true

    # Indicates the number of categories in the data.
    member number_of_category : ::Int32, "NumberOfCategory"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request could not be completed due to a conflict with the current
  # state of the target resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # Entity that comprises information of count and percentage.
  class CountPercent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the count of occurences of the given statistic.
    member count : ::Int32, "Count", required: true

    # **Required.**
    # Indicates the percentage of occurances of the given statistic.
    member percentage : ::Float32, "Percentage", default: 0.0_f32, converter: AWS::JSON::Float32Converter, required: true

    define_shape_methods
  end

  class CreateDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the dataset being created.
    member dataset_name : ::String, "DatasetName", required: true

    # A JSON description of the data that is in each time series dataset,
    # including names, column names, and data types.
    member dataset_schema : AWS::LookoutEquipment::DatasetSchema, "DatasetSchema"

    # Provides the identifier of the KMS key used to encrypt dataset data by
    # Amazon Lookout for Equipment.
    member server_side_kms_key_id : ::String, "ServerSideKmsKeyId"

    # **Required.**
    # A unique identifier for the request. If you do not set the client
    # request token, Amazon Lookout for Equipment generates one.
    member client_token : ::String, "ClientToken", required: true

    # Any tags associated with the ingested data described in the dataset.
    member tags : ::Array(AWS::LookoutEquipment::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the dataset being created.
    member dataset_name : ::String, "DatasetName"

    # The Amazon Resource Name (ARN) of the dataset being created.
    member dataset_arn : ::String, "DatasetArn"

    # Indicates the status of the `CreateDataset` operation.
    member status : (AWS::LookoutEquipment::DatasetStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::DatasetStatus

    define_shape_methods
  end

  class CreateInferenceSchedulerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the previously trained machine learning model being used
    # to create the inference scheduler.
    member model_name : ::String, "ModelName", required: true

    # **Required.**
    # The name of the inference scheduler being created.
    member inference_scheduler_name : ::String, "InferenceSchedulerName", required: true

    # The interval (in minutes) of planned delay at the start of each
    # inference segment. For example, if inference is set to run every ten
    # minutes, the delay is set to five minutes and the time is 09:08. The
    # inference scheduler will wake up at the configured interval (which,
    # without a delay configured, would be 09:10) plus the additional five
    # minute delay time (so 09:15) to check your Amazon S3 bucket. The delay
    # provides a buffer for you to upload data at the same frequency, so
    # that you don't have to stop and restart the scheduler when uploading
    # new data.
    #
    # For more information, see [Understanding the inference
    # process](https://docs.aws.amazon.com/lookout-for-equipment/latest/ug/understanding-inference-process.html).
    member data_delay_offset_in_minutes : ::Int64, "DataDelayOffsetInMinutes"

    # **Required.**
    # How often data is uploaded to the source Amazon S3 bucket for the
    # input data. The value chosen is the length of time between data
    # uploads. For instance, if you select 5 minutes, Amazon Lookout for
    # Equipment will upload the real-time data to the source bucket once
    # every 5 minutes. This frequency also determines how often Amazon
    # Lookout for Equipment runs inference on your data.
    #
    # For more information, see [Understanding the inference
    # process](https://docs.aws.amazon.com/lookout-for-equipment/latest/ug/understanding-inference-process.html).
    member data_upload_frequency : (AWS::LookoutEquipment::DataUploadFrequency | ::String), "DataUploadFrequency", converter: AWS::LookoutEquipment::Converters::DataUploadFrequency, required: true

    # **Required.**
    # Specifies configuration information for the input data for the
    # inference scheduler, including delimiter, format, and dataset
    # location.
    member data_input_configuration : AWS::LookoutEquipment::InferenceInputConfiguration, "DataInputConfiguration", required: true

    # **Required.**
    # Specifies configuration information for the output results for the
    # inference scheduler, including the S3 location for the output.
    member data_output_configuration : AWS::LookoutEquipment::InferenceOutputConfiguration, "DataOutputConfiguration", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of a role with permission to access the
    # data source being used for the inference.
    member role_arn : ::String, "RoleArn", required: true

    # Provides the identifier of the KMS key used to encrypt inference
    # scheduler data by Amazon Lookout for Equipment.
    member server_side_kms_key_id : ::String, "ServerSideKmsKeyId"

    # **Required.**
    # A unique identifier for the request. If you do not set the client
    # request token, Amazon Lookout for Equipment generates one.
    member client_token : ::String, "ClientToken", required: true

    # Any tags associated with the inference scheduler.
    member tags : ::Array(AWS::LookoutEquipment::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateInferenceSchedulerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the inference scheduler being
    # created.
    member inference_scheduler_arn : ::String, "InferenceSchedulerArn"

    # The name of inference scheduler being created.
    member inference_scheduler_name : ::String, "InferenceSchedulerName"

    # Indicates the status of the `CreateInferenceScheduler` operation.
    member status : (AWS::LookoutEquipment::InferenceSchedulerStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::InferenceSchedulerStatus

    # Provides a quality assessment for a model that uses labels. If Lookout
    # for Equipment determines that the model quality is poor based on
    # training metrics, the value is `POOR_QUALITY_DETECTED`. Otherwise, the
    # value is `QUALITY_THRESHOLD_MET`.
    #
    # If the model is unlabeled, the model quality can't be assessed and the
    # value of `ModelQuality` is `CANNOT_DETERMINE_QUALITY`. In this
    # situation, you can get a model quality assessment by adding labels to
    # the input dataset and retraining the model.
    #
    # For information about using labels with your models, see
    # [Understanding
    # labeling](https://docs.aws.amazon.com/lookout-for-equipment/latest/ug/understanding-labeling.html).
    #
    # For information about improving the quality of a model, see [Best
    # practices with Amazon Lookout for
    # Equipment](https://docs.aws.amazon.com/lookout-for-equipment/latest/ug/best-practices.html).
    member model_quality : (AWS::LookoutEquipment::ModelQuality | ::String), "ModelQuality", converter: AWS::LookoutEquipment::Converters::ModelQuality

    define_shape_methods
  end

  class CreateLabelGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Names a group of labels.
    #
    # Data in this field will be retained for service usage. Follow best
    # practices for the security of your data.
    member label_group_name : ::String, "LabelGroupName", required: true

    # The acceptable fault codes (indicating the type of anomaly associated
    # with the label) that can be used with this label group.
    #
    # Data in this field will be retained for service usage. Follow best
    # practices for the security of your data.
    member fault_codes : ::Array(::String), "FaultCodes"

    # **Required.**
    # A unique identifier for the request to create a label group. If you do
    # not set the client request token, Lookout for Equipment generates one.
    member client_token : ::String, "ClientToken", required: true

    # Tags that provide metadata about the label group you are creating.
    #
    # Data in this field will be retained for service usage. Follow best
    # practices for the security of your data.
    member tags : ::Array(AWS::LookoutEquipment::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateLabelGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the label group that you have created. Data in this field
    # will be retained for service usage. Follow best practices for the
    # security of your data.
    member label_group_name : ::String, "LabelGroupName"

    # The Amazon Resource Name (ARN) of the label group that you have
    # created.
    member label_group_arn : ::String, "LabelGroupArn"

    define_shape_methods
  end

  class CreateLabelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of a group of labels.
    #
    # Data in this field will be retained for service usage. Follow best
    # practices for the security of your data.
    member label_group_name : ::String, "LabelGroupName", required: true

    # **Required.**
    # The start time of the labeled event.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end time of the labeled event.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Indicates whether a labeled event represents an anomaly.
    member rating : (AWS::LookoutEquipment::LabelRating | ::String), "Rating", converter: AWS::LookoutEquipment::Converters::LabelRating, required: true

    # Provides additional information about the label. The fault code must
    # be defined in the FaultCodes attribute of the label group.
    #
    # Data in this field will be retained for service usage. Follow best
    # practices for the security of your data.
    member fault_code : ::String, "FaultCode"

    # Metadata providing additional information about the label.
    #
    # Data in this field will be retained for service usage. Follow best
    # practices for the security of your data.
    member notes : ::String, "Notes"

    # Indicates that a label pertains to a particular piece of equipment.
    #
    # Data in this field will be retained for service usage. Follow best
    # practices for the security of your data.
    member equipment : ::String, "Equipment"

    # **Required.**
    # A unique identifier for the request to create a label. If you do not
    # set the client request token, Lookout for Equipment generates one.
    member client_token : ::String, "ClientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateLabelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the label that you have created.
    member label_id : ::String, "LabelId"

    define_shape_methods
  end

  class CreateModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the machine learning model to be created.
    member model_name : ::String, "ModelName", required: true

    # **Required.**
    # The name of the dataset for the machine learning model being created.
    member dataset_name : ::String, "DatasetName", required: true

    # The data schema for the machine learning model being created.
    member dataset_schema : AWS::LookoutEquipment::DatasetSchema, "DatasetSchema"

    # The input configuration for the labels being used for the machine
    # learning model that's being created.
    member labels_input_configuration : AWS::LookoutEquipment::LabelsInputConfiguration, "LabelsInputConfiguration"

    # **Required.**
    # A unique identifier for the request. If you do not set the client
    # request token, Amazon Lookout for Equipment generates one.
    member client_token : ::String, "ClientToken", required: true

    # Indicates the time reference in the dataset that should be used to
    # begin the subset of training data for the machine learning model.
    member training_data_start_time : ::Time, "TrainingDataStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the time reference in the dataset that should be used to end
    # the subset of training data for the machine learning model.
    member training_data_end_time : ::Time, "TrainingDataEndTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the time reference in the dataset that should be used to
    # begin the subset of evaluation data for the machine learning model.
    member evaluation_data_start_time : ::Time, "EvaluationDataStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the time reference in the dataset that should be used to end
    # the subset of evaluation data for the machine learning model.
    member evaluation_data_end_time : ::Time, "EvaluationDataEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of a role with permission to access the
    # data source being used to create the machine learning model.
    member role_arn : ::String, "RoleArn"

    # The configuration is the `TargetSamplingRate`, which is the sampling
    # rate of the data after post processing by Amazon Lookout for
    # Equipment. For example, if you provide data that has been collected at
    # a 1 second level and you want the system to resample the data at a 1
    # minute rate before training, the `TargetSamplingRate` is 1 minute.
    #
    # When providing a value for the `TargetSamplingRate`, you must attach
    # the prefix "PT" to the rate you want. The value for a 1 second rate is
    # therefore *PT1S*, the value for a 15 minute rate is *PT15M*, and the
    # value for a 1 hour rate is *PT1H*
    member data_pre_processing_configuration : AWS::LookoutEquipment::DataPreProcessingConfiguration, "DataPreProcessingConfiguration"

    # Provides the identifier of the KMS key used to encrypt model data by
    # Amazon Lookout for Equipment.
    member server_side_kms_key_id : ::String, "ServerSideKmsKeyId"

    # Any tags associated with the machine learning model being created.
    member tags : ::Array(AWS::LookoutEquipment::Tag), "Tags"

    # Indicates that the asset associated with this sensor has been shut
    # off. As long as this condition is met, Lookout for Equipment will not
    # use data from this asset for training, evaluation, or inference.
    member off_condition : ::String, "OffCondition"

    # The Amazon S3 location where you want Amazon Lookout for Equipment to
    # save the pointwise model diagnostics.
    #
    # You must also specify the `RoleArn` request parameter.
    member model_diagnostics_output_configuration : AWS::LookoutEquipment::ModelDiagnosticsOutputConfiguration, "ModelDiagnosticsOutputConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the model being created.
    member model_arn : ::String, "ModelArn"

    # Indicates the status of the `CreateModel` operation.
    member status : (AWS::LookoutEquipment::ModelStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::ModelStatus

    define_shape_methods
  end

  class CreateRetrainingSchedulerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the model to add the retraining scheduler to.
    member model_name : ::String, "ModelName", required: true

    # The start date for the retraining scheduler. Lookout for Equipment
    # truncates the time you provide to the nearest UTC day.
    member retraining_start_date : ::Time, "RetrainingStartDate", converter: AWS::JSON::EpochSecondsConverter

    # **Required.**
    # This parameter uses the [ISO
    # 8601](https://en.wikipedia.org/wiki/ISO_8601#Durations) standard to
    # set the frequency at which you want retraining to occur in terms of
    # Years, Months, and/or Days (note: other parameters like Time are not
    # currently supported). The minimum value is 30 days (P30D) and the
    # maximum value is 1 year (P1Y). For example, the following values are
    # valid:
    #
    # - P3M15D – Every 3 months and 15 days
    # - P2M – Every 2 months
    # - P150D – Every 150 days
    member retraining_frequency : ::String, "RetrainingFrequency", required: true

    # **Required.**
    # The number of past days of data that will be used for retraining.
    member lookback_window : ::String, "LookbackWindow", required: true

    # Indicates how the service will use new models. In `MANAGED` mode, new
    # models will automatically be used for inference if they have better
    # performance than the current model. In `MANUAL` mode, the new models
    # will not be used [until they are manually
    # activated](https://docs.aws.amazon.com/lookout-for-equipment/latest/ug/versioning-model.html#model-activation).
    member promote_mode : (AWS::LookoutEquipment::ModelPromoteMode | ::String), "PromoteMode", converter: AWS::LookoutEquipment::Converters::ModelPromoteMode

    # **Required.**
    # A unique identifier for the request. If you do not set the client
    # request token, Amazon Lookout for Equipment generates one.
    member client_token : ::String, "ClientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRetrainingSchedulerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the model that you added the retraining scheduler to.
    member model_name : ::String, "ModelName"

    # The ARN of the model that you added the retraining scheduler to.
    member model_arn : ::String, "ModelArn"

    # The status of the retraining scheduler.
    member status : (AWS::LookoutEquipment::RetrainingSchedulerStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::RetrainingSchedulerStatus

    define_shape_methods
  end

  # Provides information about a specified data ingestion job, including
  # dataset information, data ingestion configuration, and status.
  class DataIngestionJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the job ID of the data ingestion job.
    member job_id : ::String, "JobId"

    # The name of the dataset used for the data ingestion job.
    member dataset_name : ::String, "DatasetName"

    # The Amazon Resource Name (ARN) of the dataset used in the data
    # ingestion job.
    member dataset_arn : ::String, "DatasetArn"

    # Specifies information for the input data for the data inference job,
    # including data Amazon S3 location parameters.
    member ingestion_input_configuration : AWS::LookoutEquipment::IngestionInputConfiguration, "IngestionInputConfiguration"

    # Indicates the status of the data ingestion job.
    member status : (AWS::LookoutEquipment::IngestionJobStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::IngestionJobStatus

    define_shape_methods
  end

  # The configuration is the `TargetSamplingRate`, which is the sampling
  # rate of the data after post processing by Amazon Lookout for Equipment.
  # For example, if you provide data that has been collected at a 1 second
  # level and you want the system to resample the data at a 1 minute rate
  # before training, the `TargetSamplingRate` is 1 minute.
  #
  # When providing a value for the `TargetSamplingRate`, you must attach the
  # prefix "PT" to the rate you want. The value for a 1 second rate is
  # therefore *PT1S*, the value for a 15 minute rate is *PT15M*, and the
  # value for a 1 hour rate is *PT1H*
  class DataPreProcessingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The sampling rate of the data after post processing by Amazon Lookout
    # for Equipment. For example, if you provide data that has been
    # collected at a 1 second level and you want the system to resample the
    # data at a 1 minute rate before training, the `TargetSamplingRate` is 1
    # minute.
    #
    # When providing a value for the `TargetSamplingRate`, you must attach
    # the prefix "PT" to the rate you want. The value for a 1 second rate is
    # therefore *PT1S*, the value for a 15 minute rate is *PT15M*, and the
    # value for a 1 hour rate is *PT1H*
    member target_sampling_rate : (AWS::LookoutEquipment::TargetSamplingRate | ::String), "TargetSamplingRate", converter: AWS::LookoutEquipment::Converters::TargetSamplingRate

    define_shape_methods
  end

  # DataQualitySummary gives aggregated statistics over all the sensors
  # about a completed ingestion job. It primarily gives more information
  # about statistics over different incorrect data like
  # MissingCompleteSensorData, MissingSensorData, UnsupportedDateFormats,
  # InsufficientSensorData, DuplicateTimeStamps.
  class DataQualitySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Parameter that gives information about insufficient data for sensors
    # in the dataset. This includes information about those sensors that
    # have complete data missing and those with a short date range.
    member insufficient_sensor_data : AWS::LookoutEquipment::InsufficientSensorData, "InsufficientSensorData", required: true

    # **Required.**
    # Parameter that gives information about data that is missing over all
    # the sensors in the input data.
    member missing_sensor_data : AWS::LookoutEquipment::MissingSensorData, "MissingSensorData", required: true

    # **Required.**
    # Parameter that gives information about data that is invalid over all
    # the sensors in the input data.
    member invalid_sensor_data : AWS::LookoutEquipment::InvalidSensorData, "InvalidSensorData", required: true

    # **Required.**
    # Parameter that gives information about unsupported timestamps in the
    # input data.
    member unsupported_timestamps : AWS::LookoutEquipment::UnsupportedTimestamps, "UnsupportedTimestamps", required: true

    # **Required.**
    # Parameter that gives information about duplicate timestamps in the
    # input data.
    member duplicate_timestamps : AWS::LookoutEquipment::DuplicateTimestamps, "DuplicateTimestamps", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LookoutEquipment::DataUploadFrequency, DataUploadFrequency,
    {Pt5M, "PT5M", ""},
    {Pt10M, "PT10M", ""},
    {Pt15M, "PT15M", ""},
    {Pt30M, "PT30M", ""},
    {Pt1H, "PT1H", ""},
  )

  # Provides information about the data schema used with the given dataset.
  class DatasetSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data schema used within the given dataset.
    member inline_data_schema : ::String, "InlineDataSchema"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LookoutEquipment::DatasetStatus, DatasetStatus,
    {Created, "CREATED", ""},
    {IngestionInProgress, "INGESTION_IN_PROGRESS", ""},
    {Active, "ACTIVE", ""},
    {ImportInProgress, "IMPORT_IN_PROGRESS", ""},
  )

  # Contains information about the specific data set, including name, ARN,
  # and status.
  class DatasetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the dataset.
    member dataset_name : ::String, "DatasetName"

    # The Amazon Resource Name (ARN) of the specified dataset.
    member dataset_arn : ::String, "DatasetArn"

    # Indicates the status of the dataset.
    member status : (AWS::LookoutEquipment::DatasetStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::DatasetStatus

    # The time at which the dataset was created in Amazon Lookout for
    # Equipment.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeleteDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the dataset to be deleted.
    member dataset_name : ::String, "DatasetName", required: true

    define_shape_methods
  end

  class DeleteInferenceSchedulerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the inference scheduler to be deleted.
    member inference_scheduler_name : ::String, "InferenceSchedulerName", required: true

    define_shape_methods
  end

  class DeleteLabelGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the label group that you want to delete. Data in this
    # field will be retained for service usage. Follow best practices for
    # the security of your data.
    member label_group_name : ::String, "LabelGroupName", required: true

    define_shape_methods
  end

  class DeleteLabelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the label group that contains the label that you want to
    # delete. Data in this field will be retained for service usage. Follow
    # best practices for the security of your data.
    member label_group_name : ::String, "LabelGroupName", required: true

    # **Required.**
    # The ID of the label that you want to delete.
    member label_id : ::String, "LabelId", required: true

    define_shape_methods
  end

  class DeleteModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the machine learning model to be deleted.
    member model_name : ::String, "ModelName", required: true

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which the resource
    # policy should be deleted.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DeleteRetrainingSchedulerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the model whose retraining scheduler you want to delete.
    member model_name : ::String, "ModelName", required: true

    define_shape_methods
  end

  class DescribeDataIngestionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The job ID of the data ingestion job.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeDataIngestionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the job ID of the data ingestion job.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the dataset being used in the data
    # ingestion job.
    member dataset_arn : ::String, "DatasetArn"

    # Specifies the S3 location configuration for the data input for the
    # data ingestion job.
    member ingestion_input_configuration : AWS::LookoutEquipment::IngestionInputConfiguration, "IngestionInputConfiguration"

    # The Amazon Resource Name (ARN) of an IAM role with permission to
    # access the data source being ingested.
    member role_arn : ::String, "RoleArn"

    # The time at which the data ingestion job was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the status of the `DataIngestionJob` operation.
    member status : (AWS::LookoutEquipment::IngestionJobStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::IngestionJobStatus

    # Specifies the reason for failure when a data ingestion job has failed.
    member failed_reason : ::String, "FailedReason"

    # Gives statistics about a completed ingestion job. These statistics
    # primarily relate to quantifying incorrect data such as
    # MissingCompleteSensorData, MissingSensorData, UnsupportedDateFormats,
    # InsufficientSensorData, and DuplicateTimeStamps.
    member data_quality_summary : AWS::LookoutEquipment::DataQualitySummary, "DataQualitySummary"

    member ingested_files_summary : AWS::LookoutEquipment::IngestedFilesSummary, "IngestedFilesSummary"

    # Provides details about status of the ingestion job that is currently
    # in progress.
    member status_detail : ::String, "StatusDetail"

    # Indicates the size of the ingested dataset.
    member ingested_data_size : ::Int64, "IngestedDataSize"

    # Indicates the earliest timestamp corresponding to data that was
    # successfully ingested during this specific ingestion job.
    member data_start_time : ::Time, "DataStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the latest timestamp corresponding to data that was
    # successfully ingested during this specific ingestion job.
    member data_end_time : ::Time, "DataEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the source dataset from which the
    # data used for the data ingestion job was imported from.
    member source_dataset_arn : ::String, "SourceDatasetArn"

    define_shape_methods
  end

  class DescribeDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the dataset to be described.
    member dataset_name : ::String, "DatasetName", required: true

    define_shape_methods
  end

  class DescribeDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the dataset being described.
    member dataset_name : ::String, "DatasetName"

    # The Amazon Resource Name (ARN) of the dataset being described.
    member dataset_arn : ::String, "DatasetArn"

    # Specifies the time the dataset was created in Lookout for Equipment.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the time the dataset was last updated, if it was.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the status of the dataset.
    member status : (AWS::LookoutEquipment::DatasetStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::DatasetStatus

    # A JSON description of the data that is in each time series dataset,
    # including names, column names, and data types.
    member schema : ::String, "Schema"

    # Provides the identifier of the KMS key used to encrypt dataset data by
    # Amazon Lookout for Equipment.
    member server_side_kms_key_id : ::String, "ServerSideKmsKeyId"

    # Specifies the S3 location configuration for the data input for the
    # data ingestion job.
    member ingestion_input_configuration : AWS::LookoutEquipment::IngestionInputConfiguration, "IngestionInputConfiguration"

    # Gives statistics associated with the given dataset for the latest
    # successful associated ingestion job id. These statistics primarily
    # relate to quantifying incorrect data such as
    # MissingCompleteSensorData, MissingSensorData, UnsupportedDateFormats,
    # InsufficientSensorData, and DuplicateTimeStamps.
    member data_quality_summary : AWS::LookoutEquipment::DataQualitySummary, "DataQualitySummary"

    # IngestedFilesSummary associated with the given dataset for the latest
    # successful associated ingestion job id.
    member ingested_files_summary : AWS::LookoutEquipment::IngestedFilesSummary, "IngestedFilesSummary"

    # The Amazon Resource Name (ARN) of the IAM role that you are using for
    # this the data ingestion job.
    member role_arn : ::String, "RoleArn"

    # Indicates the earliest timestamp corresponding to data that was
    # successfully ingested during the most recent ingestion of this
    # particular dataset.
    member data_start_time : ::Time, "DataStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the latest timestamp corresponding to data that was
    # successfully ingested during the most recent ingestion of this
    # particular dataset.
    member data_end_time : ::Time, "DataEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the source dataset from which the
    # current data being described was imported from.
    member source_dataset_arn : ::String, "SourceDatasetArn"

    define_shape_methods
  end

  class DescribeInferenceSchedulerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the inference scheduler being described.
    member inference_scheduler_name : ::String, "InferenceSchedulerName", required: true

    define_shape_methods
  end

  class DescribeInferenceSchedulerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the machine learning model of the
    # inference scheduler being described.
    member model_arn : ::String, "ModelArn"

    # The name of the machine learning model of the inference scheduler
    # being described.
    member model_name : ::String, "ModelName"

    # The name of the inference scheduler being described.
    member inference_scheduler_name : ::String, "InferenceSchedulerName"

    # The Amazon Resource Name (ARN) of the inference scheduler being
    # described.
    member inference_scheduler_arn : ::String, "InferenceSchedulerArn"

    # Indicates the status of the inference scheduler.
    member status : (AWS::LookoutEquipment::InferenceSchedulerStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::InferenceSchedulerStatus

    # A period of time (in minutes) by which inference on the data is
    # delayed after the data starts. For instance, if you select an offset
    # delay time of five minutes, inference will not begin on the data until
    # the first data measurement after the five minute mark. For example, if
    # five minutes is selected, the inference scheduler will wake up at the
    # configured frequency with the additional five minute delay time to
    # check the customer S3 bucket. The customer can upload data at the same
    # frequency and they don't need to stop and restart the scheduler when
    # uploading new data.
    member data_delay_offset_in_minutes : ::Int64, "DataDelayOffsetInMinutes"

    # Specifies how often data is uploaded to the source S3 bucket for the
    # input data. This value is the length of time between data uploads. For
    # instance, if you select 5 minutes, Amazon Lookout for Equipment will
    # upload the real-time data to the source bucket once every 5 minutes.
    # This frequency also determines how often Amazon Lookout for Equipment
    # starts a scheduled inference on your data. In this example, it starts
    # once every 5 minutes.
    member data_upload_frequency : (AWS::LookoutEquipment::DataUploadFrequency | ::String), "DataUploadFrequency", converter: AWS::LookoutEquipment::Converters::DataUploadFrequency

    # Specifies the time at which the inference scheduler was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the time at which the inference scheduler was last updated,
    # if it was.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Specifies configuration information for the input data for the
    # inference scheduler, including delimiter, format, and dataset
    # location.
    member data_input_configuration : AWS::LookoutEquipment::InferenceInputConfiguration, "DataInputConfiguration"

    # Specifies information for the output results for the inference
    # scheduler, including the output S3 location.
    member data_output_configuration : AWS::LookoutEquipment::InferenceOutputConfiguration, "DataOutputConfiguration"

    # The Amazon Resource Name (ARN) of a role with permission to access the
    # data source for the inference scheduler being described.
    member role_arn : ::String, "RoleArn"

    # Provides the identifier of the KMS key used to encrypt inference
    # scheduler data by Amazon Lookout for Equipment.
    member server_side_kms_key_id : ::String, "ServerSideKmsKeyId"

    # Indicates whether the latest execution for the inference scheduler was
    # Anomalous (anomalous events found) or Normal (no anomalous events
    # found).
    member latest_inference_result : (AWS::LookoutEquipment::LatestInferenceResult | ::String), "LatestInferenceResult", converter: AWS::LookoutEquipment::Converters::LatestInferenceResult

    define_shape_methods
  end

  class DescribeLabelGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the name of the label group.
    member label_group_name : ::String, "LabelGroupName", required: true

    define_shape_methods
  end

  class DescribeLabelGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the label group.
    member label_group_name : ::String, "LabelGroupName"

    # The Amazon Resource Name (ARN) of the label group.
    member label_group_arn : ::String, "LabelGroupArn"

    # Codes indicating the type of anomaly associated with the labels in the
    # lagbel group.
    member fault_codes : ::Array(::String), "FaultCodes"

    # The time at which the label group was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the label group was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeLabelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the name of the group containing the label.
    member label_group_name : ::String, "LabelGroupName", required: true

    # **Required.**
    # Returns the ID of the label.
    member label_id : ::String, "LabelId", required: true

    define_shape_methods
  end

  class DescribeLabelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the requested label group.
    member label_group_name : ::String, "LabelGroupName"

    # The Amazon Resource Name (ARN) of the requested label group.
    member label_group_arn : ::String, "LabelGroupArn"

    # The ID of the requested label.
    member label_id : ::String, "LabelId"

    # The start time of the requested label.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time of the requested label.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether a labeled event represents an anomaly.
    member rating : (AWS::LookoutEquipment::LabelRating | ::String), "Rating", converter: AWS::LookoutEquipment::Converters::LabelRating

    # Indicates the type of anomaly associated with the label.
    #
    # Data in this field will be retained for service usage. Follow best
    # practices for the security of your data.
    member fault_code : ::String, "FaultCode"

    # Metadata providing additional information about the label.
    #
    # Data in this field will be retained for service usage. Follow best
    # practices for the security of your data.
    member notes : ::String, "Notes"

    # Indicates that a label pertains to a particular piece of equipment.
    member equipment : ::String, "Equipment"

    # The time at which the label was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the machine learning model to be described.
    member model_name : ::String, "ModelName", required: true

    define_shape_methods
  end

  class DescribeModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the machine learning model being described.
    member model_name : ::String, "ModelName"

    # The Amazon Resource Name (ARN) of the machine learning model being
    # described.
    member model_arn : ::String, "ModelArn"

    # The name of the dataset being used by the machine learning being
    # described.
    member dataset_name : ::String, "DatasetName"

    # The Amazon Resouce Name (ARN) of the dataset used to create the
    # machine learning model being described.
    member dataset_arn : ::String, "DatasetArn"

    # A JSON description of the data that is in each time series dataset,
    # including names, column names, and data types.
    member schema : ::String, "Schema"

    # Specifies configuration information about the labels input, including
    # its S3 location.
    member labels_input_configuration : AWS::LookoutEquipment::LabelsInputConfiguration, "LabelsInputConfiguration"

    # Indicates the time reference in the dataset that was used to begin the
    # subset of training data for the machine learning model.
    member training_data_start_time : ::Time, "TrainingDataStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the time reference in the dataset that was used to end the
    # subset of training data for the machine learning model.
    member training_data_end_time : ::Time, "TrainingDataEndTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the time reference in the dataset that was used to begin the
    # subset of evaluation data for the machine learning model.
    member evaluation_data_start_time : ::Time, "EvaluationDataStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the time reference in the dataset that was used to end the
    # subset of evaluation data for the machine learning model.
    member evaluation_data_end_time : ::Time, "EvaluationDataEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of a role with permission to access the
    # data source for the machine learning model being described.
    member role_arn : ::String, "RoleArn"

    # The configuration is the `TargetSamplingRate`, which is the sampling
    # rate of the data after post processing by Amazon Lookout for
    # Equipment. For example, if you provide data that has been collected at
    # a 1 second level and you want the system to resample the data at a 1
    # minute rate before training, the `TargetSamplingRate` is 1 minute.
    #
    # When providing a value for the `TargetSamplingRate`, you must attach
    # the prefix "PT" to the rate you want. The value for a 1 second rate is
    # therefore *PT1S*, the value for a 15 minute rate is *PT15M*, and the
    # value for a 1 hour rate is *PT1H*
    member data_pre_processing_configuration : AWS::LookoutEquipment::DataPreProcessingConfiguration, "DataPreProcessingConfiguration"

    # Specifies the current status of the model being described. Status
    # describes the status of the most recent action of the model.
    member status : (AWS::LookoutEquipment::ModelStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::ModelStatus

    # Indicates the time at which the training of the machine learning model
    # began.
    member training_execution_start_time : ::Time, "TrainingExecutionStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the time at which the training of the machine learning model
    # was completed.
    member training_execution_end_time : ::Time, "TrainingExecutionEndTime", converter: AWS::JSON::EpochSecondsConverter

    # If the training of the machine learning model failed, this indicates
    # the reason for that failure.
    member failed_reason : ::String, "FailedReason"

    # The Model Metrics show an aggregated summary of the model's
    # performance within the evaluation time range. This is the JSON content
    # of the metrics created when evaluating the model.
    member model_metrics : ::String, "ModelMetrics"

    # Indicates the last time the machine learning model was updated. The
    # type of update is not specified.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the time and date at which the machine learning model was
    # created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Provides the identifier of the KMS key used to encrypt model data by
    # Amazon Lookout for Equipment.
    member server_side_kms_key_id : ::String, "ServerSideKmsKeyId"

    # Indicates that the asset associated with this sensor has been shut
    # off. As long as this condition is met, Lookout for Equipment will not
    # use data from this asset for training, evaluation, or inference.
    member off_condition : ::String, "OffCondition"

    # The Amazon Resource Name (ARN) of the source model version. This field
    # appears if the active model version was imported.
    member source_model_version_arn : ::String, "SourceModelVersionArn"

    # The date and time when the import job was started. This field appears
    # if the active model version was imported.
    member import_job_start_time : ::Time, "ImportJobStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the import job was completed. This field
    # appears if the active model version was imported.
    member import_job_end_time : ::Time, "ImportJobEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of the model version used by the inference schedular when
    # running a scheduled inference execution.
    member active_model_version : ::Int64, "ActiveModelVersion"

    # The Amazon Resource Name (ARN) of the model version used by the
    # inference scheduler when running a scheduled inference execution.
    member active_model_version_arn : ::String, "ActiveModelVersionArn"

    # The date the active model version was activated.
    member model_version_activated_at : ::Time, "ModelVersionActivatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The model version that was set as the active model version prior to
    # the current active model version.
    member previous_active_model_version : ::Int64, "PreviousActiveModelVersion"

    # The ARN of the model version that was set as the active model version
    # prior to the current active model version.
    member previous_active_model_version_arn : ::String, "PreviousActiveModelVersionArn"

    # The date and time when the previous active model version was
    # activated.
    member previous_model_version_activated_at : ::Time, "PreviousModelVersionActivatedAt", converter: AWS::JSON::EpochSecondsConverter

    # If the model version was retrained, this field shows a summary of the
    # performance of the prior model on the new training range. You can use
    # the information in this JSON-formatted object to compare the new model
    # version and the prior model version.
    member prior_model_metrics : ::String, "PriorModelMetrics"

    # If the model version was generated by retraining and the training
    # failed, this indicates the reason for that failure.
    member latest_scheduled_retraining_failed_reason : ::String, "LatestScheduledRetrainingFailedReason"

    # Indicates the status of the most recent scheduled retraining run.
    member latest_scheduled_retraining_status : (AWS::LookoutEquipment::ModelVersionStatus | ::String), "LatestScheduledRetrainingStatus", converter: AWS::LookoutEquipment::Converters::ModelVersionStatus

    # Indicates the most recent model version that was generated by
    # retraining.
    member latest_scheduled_retraining_model_version : ::Int64, "LatestScheduledRetrainingModelVersion"

    # Indicates the start time of the most recent scheduled retraining run.
    member latest_scheduled_retraining_start_time : ::Time, "LatestScheduledRetrainingStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the number of days of data used in the most recent scheduled
    # retraining run.
    member latest_scheduled_retraining_available_data_in_days : ::Int32, "LatestScheduledRetrainingAvailableDataInDays"

    # Indicates the date and time that the next scheduled retraining run
    # will start on. Lookout for Equipment truncates the time you provide to
    # the nearest UTC day.
    member next_scheduled_retraining_start_date : ::Time, "NextScheduledRetrainingStartDate", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the start time of the inference data that has been
    # accumulated.
    member accumulated_inference_data_start_time : ::Time, "AccumulatedInferenceDataStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the end time of the inference data that has been
    # accumulated.
    member accumulated_inference_data_end_time : ::Time, "AccumulatedInferenceDataEndTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the status of the retraining scheduler.
    member retraining_scheduler_status : (AWS::LookoutEquipment::RetrainingSchedulerStatus | ::String), "RetrainingSchedulerStatus", converter: AWS::LookoutEquipment::Converters::RetrainingSchedulerStatus

    # Configuration information for the model's pointwise model diagnostics.
    member model_diagnostics_output_configuration : AWS::LookoutEquipment::ModelDiagnosticsOutputConfiguration, "ModelDiagnosticsOutputConfiguration"

    # Provides a quality assessment for a model that uses labels. If Lookout
    # for Equipment determines that the model quality is poor based on
    # training metrics, the value is `POOR_QUALITY_DETECTED`. Otherwise, the
    # value is `QUALITY_THRESHOLD_MET`.
    #
    # If the model is unlabeled, the model quality can't be assessed and the
    # value of `ModelQuality` is `CANNOT_DETERMINE_QUALITY`. In this
    # situation, you can get a model quality assessment by adding labels to
    # the input dataset and retraining the model.
    #
    # For information about using labels with your models, see
    # [Understanding
    # labeling](https://docs.aws.amazon.com/lookout-for-equipment/latest/ug/understanding-labeling.html).
    #
    # For information about improving the quality of a model, see [Best
    # practices with Amazon Lookout for
    # Equipment](https://docs.aws.amazon.com/lookout-for-equipment/latest/ug/best-practices.html).
    member model_quality : (AWS::LookoutEquipment::ModelQuality | ::String), "ModelQuality", converter: AWS::LookoutEquipment::Converters::ModelQuality

    define_shape_methods
  end

  class DescribeModelVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the machine learning model that this version belongs to.
    member model_name : ::String, "ModelName", required: true

    # **Required.**
    # The version of the machine learning model.
    member model_version : ::Int64, "ModelVersion", required: true

    define_shape_methods
  end

  class DescribeModelVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the machine learning model that this version belongs to.
    member model_name : ::String, "ModelName"

    # The Amazon Resource Name (ARN) of the parent machine learning model
    # that this version belong to.
    member model_arn : ::String, "ModelArn"

    # The version of the machine learning model.
    member model_version : ::Int64, "ModelVersion"

    # The Amazon Resource Name (ARN) of the model version.
    member model_version_arn : ::String, "ModelVersionArn"

    # The current status of the model version.
    member status : (AWS::LookoutEquipment::ModelVersionStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::ModelVersionStatus

    # Indicates whether this model version was created by training or by
    # importing.
    member source_type : (AWS::LookoutEquipment::ModelVersionSourceType | ::String), "SourceType", converter: AWS::LookoutEquipment::Converters::ModelVersionSourceType

    # The name of the dataset used to train the model version.
    member dataset_name : ::String, "DatasetName"

    # The Amazon Resource Name (ARN) of the dataset used to train the model
    # version.
    member dataset_arn : ::String, "DatasetArn"

    # The schema of the data used to train the model version.
    member schema : ::String, "Schema"

    member labels_input_configuration : AWS::LookoutEquipment::LabelsInputConfiguration, "LabelsInputConfiguration"

    # The date on which the training data began being gathered. If you
    # imported the version, this is the date that the training data in the
    # source version began being gathered.
    member training_data_start_time : ::Time, "TrainingDataStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date on which the training data finished being gathered. If you
    # imported the version, this is the date that the training data in the
    # source version finished being gathered.
    member training_data_end_time : ::Time, "TrainingDataEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The date on which the data in the evaluation set began being gathered.
    # If you imported the version, this is the date that the evaluation set
    # data in the source version began being gathered.
    member evaluation_data_start_time : ::Time, "EvaluationDataStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date on which the data in the evaluation set began being gathered.
    # If you imported the version, this is the date that the evaluation set
    # data in the source version finished being gathered.
    member evaluation_data_end_time : ::Time, "EvaluationDataEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the role that was used to train the
    # model version.
    member role_arn : ::String, "RoleArn"

    member data_pre_processing_configuration : AWS::LookoutEquipment::DataPreProcessingConfiguration, "DataPreProcessingConfiguration"

    # The time when the training of the version began.
    member training_execution_start_time : ::Time, "TrainingExecutionStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the training of the version completed.
    member training_execution_end_time : ::Time, "TrainingExecutionEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The failure message if the training of the model version failed.
    member failed_reason : ::String, "FailedReason"

    # Shows an aggregated summary, in JSON format, of the model's
    # performance within the evaluation time range. These metrics are
    # created when evaluating the model.
    member model_metrics : ::String, "ModelMetrics"

    # Indicates the last time the machine learning model version was
    # updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the time and date at which the machine learning model
    # version was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The identifier of the KMS key key used to encrypt model version data
    # by Amazon Lookout for Equipment.
    member server_side_kms_key_id : ::String, "ServerSideKmsKeyId"

    # Indicates that the asset associated with this sensor has been shut
    # off. As long as this condition is met, Lookout for Equipment will not
    # use data from this asset for training, evaluation, or inference.
    member off_condition : ::String, "OffCondition"

    # If model version was imported, then this field is the arn of the
    # source model version.
    member source_model_version_arn : ::String, "SourceModelVersionArn"

    # The date and time when the import job began. This field appears if the
    # model version was imported.
    member import_job_start_time : ::Time, "ImportJobStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the import job completed. This field appears if
    # the model version was imported.
    member import_job_end_time : ::Time, "ImportJobEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The size in bytes of the imported data. This field appears if the
    # model version was imported.
    member imported_data_size_in_bytes : ::Int64, "ImportedDataSizeInBytes"

    # If the model version was retrained, this field shows a summary of the
    # performance of the prior model on the new training range. You can use
    # the information in this JSON-formatted object to compare the new model
    # version and the prior model version.
    member prior_model_metrics : ::String, "PriorModelMetrics"

    # Indicates the number of days of data used in the most recent scheduled
    # retraining run.
    member retraining_available_data_in_days : ::Int32, "RetrainingAvailableDataInDays"

    # Indicates whether the model version was promoted to be the active
    # version after retraining or if there was an error with or cancellation
    # of the retraining.
    member auto_promotion_result : (AWS::LookoutEquipment::AutoPromotionResult | ::String), "AutoPromotionResult", converter: AWS::LookoutEquipment::Converters::AutoPromotionResult

    # Indicates the reason for the `AutoPromotionResult`. For example, a
    # model might not be promoted if its performance was worse than the
    # active version, if there was an error during training, or if the
    # retraining scheduler was using `MANUAL` promote mode. The model will
    # be promoted in `MANAGED` promote mode if the performance is better
    # than the previous model.
    member auto_promotion_result_reason : ::String, "AutoPromotionResultReason"

    # The Amazon S3 location where Amazon Lookout for Equipment saves the
    # pointwise model diagnostics for the model version.
    member model_diagnostics_output_configuration : AWS::LookoutEquipment::ModelDiagnosticsOutputConfiguration, "ModelDiagnosticsOutputConfiguration"

    # The Amazon S3 output prefix for where Lookout for Equipment saves the
    # pointwise model diagnostics for the model version.
    member model_diagnostics_results_object : AWS::LookoutEquipment::S3Object, "ModelDiagnosticsResultsObject"

    # Provides a quality assessment for a model that uses labels. If Lookout
    # for Equipment determines that the model quality is poor based on
    # training metrics, the value is `POOR_QUALITY_DETECTED`. Otherwise, the
    # value is `QUALITY_THRESHOLD_MET`.
    #
    # If the model is unlabeled, the model quality can't be assessed and the
    # value of `ModelQuality` is `CANNOT_DETERMINE_QUALITY`. In this
    # situation, you can get a model quality assessment by adding labels to
    # the input dataset and retraining the model.
    #
    # For information about using labels with your models, see
    # [Understanding
    # labeling](https://docs.aws.amazon.com/lookout-for-equipment/latest/ug/understanding-labeling.html).
    #
    # For information about improving the quality of a model, see [Best
    # practices with Amazon Lookout for
    # Equipment](https://docs.aws.amazon.com/lookout-for-equipment/latest/ug/best-practices.html).
    member model_quality : (AWS::LookoutEquipment::ModelQuality | ::String), "ModelQuality", converter: AWS::LookoutEquipment::Converters::ModelQuality

    define_shape_methods
  end

  class DescribeResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that is associated with
    # the resource policy.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DescribeResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for a revision of the resource policy.
    member policy_revision_id : ::String, "PolicyRevisionId"

    # The resource policy in a JSON-formatted string.
    member resource_policy : ::String, "ResourcePolicy"

    # The time when the resource policy was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the resource policy was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeRetrainingSchedulerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the model that the retraining scheduler is attached to.
    member model_name : ::String, "ModelName", required: true

    define_shape_methods
  end

  class DescribeRetrainingSchedulerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the model that the retraining scheduler is attached to.
    member model_name : ::String, "ModelName"

    # The ARN of the model that the retraining scheduler is attached to.
    member model_arn : ::String, "ModelArn"

    # The start date for the retraining scheduler. Lookout for Equipment
    # truncates the time you provide to the nearest UTC day.
    member retraining_start_date : ::Time, "RetrainingStartDate", converter: AWS::JSON::EpochSecondsConverter

    # The frequency at which the model retraining is set. This follows the
    # [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601#Durations)
    # guidelines.
    member retraining_frequency : ::String, "RetrainingFrequency"

    # The number of past days of data used for retraining.
    member lookback_window : ::String, "LookbackWindow"

    # The status of the retraining scheduler.
    member status : (AWS::LookoutEquipment::RetrainingSchedulerStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::RetrainingSchedulerStatus

    # Indicates how the service uses new models. In `MANAGED` mode, new
    # models are used for inference if they have better performance than the
    # current model. In `MANUAL` mode, the new models are not used until
    # they are [manually
    # activated](https://docs.aws.amazon.com/lookout-for-equipment/latest/ug/versioning-model.html#model-activation).
    member promote_mode : (AWS::LookoutEquipment::ModelPromoteMode | ::String), "PromoteMode", converter: AWS::LookoutEquipment::Converters::ModelPromoteMode

    # Indicates the time and date at which the retraining scheduler was
    # created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the time and date at which the retraining scheduler was
    # updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Entity that comprises information abount duplicate timestamps in the
  # dataset.
  class DuplicateTimestamps
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the total number of duplicate timestamps.
    member total_number_of_duplicate_timestamps : ::Int32, "TotalNumberOfDuplicateTimestamps", required: true

    define_shape_methods
  end

  class ImportDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the dataset to import.
    member source_dataset_arn : ::String, "SourceDatasetArn", required: true

    # The name of the machine learning dataset to be created. If the dataset
    # already exists, Amazon Lookout for Equipment overwrites the existing
    # dataset. If you don't specify this field, it is filled with the name
    # of the source dataset.
    member dataset_name : ::String, "DatasetName"

    # **Required.**
    # A unique identifier for the request. If you do not set the client
    # request token, Amazon Lookout for Equipment generates one.
    member client_token : ::String, "ClientToken", required: true

    # Provides the identifier of the KMS key key used to encrypt model data
    # by Amazon Lookout for Equipment.
    member server_side_kms_key_id : ::String, "ServerSideKmsKeyId"

    # Any tags associated with the dataset to be created.
    member tags : ::Array(AWS::LookoutEquipment::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ImportDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the created machine learning dataset.
    member dataset_name : ::String, "DatasetName"

    # The Amazon Resource Name (ARN) of the dataset that was imported.
    member dataset_arn : ::String, "DatasetArn"

    # The status of the `ImportDataset` operation.
    member status : (AWS::LookoutEquipment::DatasetStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::DatasetStatus

    # A unique identifier for the job of importing the dataset.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class ImportModelVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the model version to import.
    member source_model_version_arn : ::String, "SourceModelVersionArn", required: true

    # The name for the machine learning model to be created. If the model
    # already exists, Amazon Lookout for Equipment creates a new version. If
    # you do not specify this field, it is filled with the name of the
    # source model.
    member model_name : ::String, "ModelName"

    # **Required.**
    # The name of the dataset for the machine learning model being imported.
    member dataset_name : ::String, "DatasetName", required: true

    member labels_input_configuration : AWS::LookoutEquipment::LabelsInputConfiguration, "LabelsInputConfiguration"

    # **Required.**
    # A unique identifier for the request. If you do not set the client
    # request token, Amazon Lookout for Equipment generates one.
    member client_token : ::String, "ClientToken", required: true

    # The Amazon Resource Name (ARN) of a role with permission to access the
    # data source being used to create the machine learning model.
    member role_arn : ::String, "RoleArn"

    # Provides the identifier of the KMS key key used to encrypt model data
    # by Amazon Lookout for Equipment.
    member server_side_kms_key_id : ::String, "ServerSideKmsKeyId"

    # The tags associated with the machine learning model to be created.
    member tags : ::Array(AWS::LookoutEquipment::Tag), "Tags"

    # Indicates how to import the accumulated inference data when a model
    # version is imported. The possible values are as follows:
    #
    # - NO_IMPORT – Don't import the data.
    # - ADD_WHEN_EMPTY – Only import the data from the source model if
    #   there is no existing data in the target model.
    # - OVERWRITE – Import the data from the source model and overwrite
    #   the existing data in the target model.
    member inference_data_import_strategy : (AWS::LookoutEquipment::InferenceDataImportStrategy | ::String), "InferenceDataImportStrategy", converter: AWS::LookoutEquipment::Converters::InferenceDataImportStrategy

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ImportModelVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name for the machine learning model.
    member model_name : ::String, "ModelName"

    # The Amazon Resource Name (ARN) of the model being created.
    member model_arn : ::String, "ModelArn"

    # The Amazon Resource Name (ARN) of the model version being created.
    member model_version_arn : ::String, "ModelVersionArn"

    # The version of the model being created.
    member model_version : ::Int64, "ModelVersion"

    # The status of the `ImportModelVersion` operation.
    member status : (AWS::LookoutEquipment::ModelVersionStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::ModelVersionStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LookoutEquipment::InferenceDataImportStrategy, InferenceDataImportStrategy,
    {NoImport, "NO_IMPORT", ""},
    {AddWhenEmpty, "ADD_WHEN_EMPTY", ""},
    {Overwrite, "OVERWRITE", ""},
  )

  # Contains information about the specific inference event, including start
  # and end time, diagnostics information, event duration and so on.
  class InferenceEventSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the inference scheduler being used
    # for the inference event.
    member inference_scheduler_arn : ::String, "InferenceSchedulerArn"

    # The name of the inference scheduler being used for the inference
    # events.
    member inference_scheduler_name : ::String, "InferenceSchedulerName"

    # Indicates the starting time of an inference event.
    member event_start_time : ::Time, "EventStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the ending time of an inference event.
    member event_end_time : ::Time, "EventEndTime", converter: AWS::JSON::EpochSecondsConverter

    # An array which specifies the names and values of all sensors
    # contributing to an inference event.
    member diagnostics : ::String, "Diagnostics"

    # Indicates the size of an inference event in seconds.
    member event_duration_in_seconds : ::Int64, "EventDurationInSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LookoutEquipment::InferenceExecutionStatus, InferenceExecutionStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
  )

  # Contains information about the specific inference execution, including
  # input and output data configuration, inference scheduling information,
  # status, and so on.
  class InferenceExecutionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the machine learning model being used for the inference
    # execution.
    member model_name : ::String, "ModelName"

    # The Amazon Resource Name (ARN) of the machine learning model used for
    # the inference execution.
    member model_arn : ::String, "ModelArn"

    # The name of the inference scheduler being used for the inference
    # execution.
    member inference_scheduler_name : ::String, "InferenceSchedulerName"

    # The Amazon Resource Name (ARN) of the inference scheduler being used
    # for the inference execution.
    member inference_scheduler_arn : ::String, "InferenceSchedulerArn"

    # Indicates the start time at which the inference scheduler began the
    # specific inference execution.
    member scheduled_start_time : ::Time, "ScheduledStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the time reference in the dataset at which the inference
    # execution began.
    member data_start_time : ::Time, "DataStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the time reference in the dataset at which the inference
    # execution stopped.
    member data_end_time : ::Time, "DataEndTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies configuration information for the input data for the
    # inference scheduler, including delimiter, format, and dataset
    # location.
    member data_input_configuration : AWS::LookoutEquipment::InferenceInputConfiguration, "DataInputConfiguration"

    # Specifies configuration information for the output results from for
    # the inference execution, including the output Amazon S3 location.
    member data_output_configuration : AWS::LookoutEquipment::InferenceOutputConfiguration, "DataOutputConfiguration"

    # The S3 object that the inference execution results were uploaded to.
    member customer_result_object : AWS::LookoutEquipment::S3Object, "CustomerResultObject"

    # Indicates the status of the inference execution.
    member status : (AWS::LookoutEquipment::InferenceExecutionStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::InferenceExecutionStatus

    # Specifies the reason for failure when an inference execution has
    # failed.
    member failed_reason : ::String, "FailedReason"

    # The model version used for the inference execution.
    member model_version : ::Int64, "ModelVersion"

    # The Amazon Resource Number (ARN) of the model version used for the
    # inference execution.
    member model_version_arn : ::String, "ModelVersionArn"

    define_shape_methods
  end

  # Specifies configuration information for the input data for the
  # inference, including Amazon S3 location of input data..
  class InferenceInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies configuration information for the input data for the
    # inference, including Amazon S3 location of input data.
    member s3_input_configuration : AWS::LookoutEquipment::InferenceS3InputConfiguration, "S3InputConfiguration"

    # Indicates the difference between your time zone and Coordinated
    # Universal Time (UTC).
    member input_time_zone_offset : ::String, "InputTimeZoneOffset"

    # Specifies configuration information for the input data for the
    # inference, including timestamp format and delimiter.
    member inference_input_name_configuration : AWS::LookoutEquipment::InferenceInputNameConfiguration, "InferenceInputNameConfiguration"

    define_shape_methods
  end

  # Specifies configuration information for the input data for the
  # inference, including timestamp format and delimiter.
  class InferenceInputNameConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The format of the timestamp, whether Epoch time, or standard, with or
    # without hyphens (-).
    member timestamp_format : ::String, "TimestampFormat"

    # Indicates the delimiter character used between items in the data.
    member component_timestamp_delimiter : ::String, "ComponentTimestampDelimiter"

    define_shape_methods
  end

  # Specifies configuration information for the output results from for the
  # inference, including KMS key ID and output S3 location.
  class InferenceOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies configuration information for the output results from for
    # the inference, output S3 location.
    member s3_output_configuration : AWS::LookoutEquipment::InferenceS3OutputConfiguration, "S3OutputConfiguration", required: true

    # The ID number for the KMS key key used to encrypt the inference
    # output.
    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods
  end

  # Specifies configuration information for the input data for the
  # inference, including input data S3 location.
  class InferenceS3InputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The bucket containing the input dataset for the inference.
    member bucket : ::String, "Bucket", required: true

    # The prefix for the S3 bucket used for the input data for the
    # inference.
    member prefix : ::String, "Prefix"

    define_shape_methods
  end

  # Specifies configuration information for the output results from the
  # inference, including output S3 location.
  class InferenceS3OutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The bucket containing the output results from the inference
    member bucket : ::String, "Bucket", required: true

    # The prefix for the S3 bucket used for the output results from the
    # inference.
    member prefix : ::String, "Prefix"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LookoutEquipment::InferenceSchedulerStatus, InferenceSchedulerStatus,
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
  )

  # Contains information about the specific inference scheduler, including
  # data delay offset, model name and ARN, status, and so on.
  class InferenceSchedulerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the machine learning model used for the inference
    # scheduler.
    member model_name : ::String, "ModelName"

    # The Amazon Resource Name (ARN) of the machine learning model used by
    # the inference scheduler.
    member model_arn : ::String, "ModelArn"

    # The name of the inference scheduler.
    member inference_scheduler_name : ::String, "InferenceSchedulerName"

    # The Amazon Resource Name (ARN) of the inference scheduler.
    member inference_scheduler_arn : ::String, "InferenceSchedulerArn"

    # Indicates the status of the inference scheduler.
    member status : (AWS::LookoutEquipment::InferenceSchedulerStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::InferenceSchedulerStatus

    # A period of time (in minutes) by which inference on the data is
    # delayed after the data starts. For instance, if an offset delay time
    # of five minutes was selected, inference will not begin on the data
    # until the first data measurement after the five minute mark. For
    # example, if five minutes is selected, the inference scheduler will
    # wake up at the configured frequency with the additional five minute
    # delay time to check the customer S3 bucket. The customer can upload
    # data at the same frequency and they don't need to stop and restart the
    # scheduler when uploading new data.
    member data_delay_offset_in_minutes : ::Int64, "DataDelayOffsetInMinutes"

    # How often data is uploaded to the source S3 bucket for the input data.
    # This value is the length of time between data uploads. For instance,
    # if you select 5 minutes, Amazon Lookout for Equipment will upload the
    # real-time data to the source bucket once every 5 minutes. This
    # frequency also determines how often Amazon Lookout for Equipment
    # starts a scheduled inference on your data. In this example, it starts
    # once every 5 minutes.
    member data_upload_frequency : (AWS::LookoutEquipment::DataUploadFrequency | ::String), "DataUploadFrequency", converter: AWS::LookoutEquipment::Converters::DataUploadFrequency

    # Indicates whether the latest execution for the inference scheduler was
    # Anomalous (anomalous events found) or Normal (no anomalous events
    # found).
    member latest_inference_result : (AWS::LookoutEquipment::LatestInferenceResult | ::String), "LatestInferenceResult", converter: AWS::LookoutEquipment::Converters::LatestInferenceResult

    define_shape_methods
  end

  # Gives statistics about how many files have been ingested, and which
  # files have not been ingested, for a particular ingestion job.
  class IngestedFilesSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the total number of files that were submitted for ingestion.
    member total_number_of_files : ::Int32, "TotalNumberOfFiles", required: true

    # **Required.**
    # Indicates the number of files that were successfully ingested.
    member ingested_number_of_files : ::Int32, "IngestedNumberOfFiles", required: true

    # Indicates the number of files that were discarded. A file could be
    # discarded because its format is invalid (for example, a jpg or pdf) or
    # not readable.
    member discarded_files : ::Array(AWS::LookoutEquipment::S3Object), "DiscardedFiles"

    define_shape_methods
  end

  # Specifies configuration information for the input data for the data
  # ingestion job, including input data S3 location.
  class IngestionInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The location information for the S3 bucket used for input data for the
    # data ingestion.
    member s3_input_configuration : AWS::LookoutEquipment::IngestionS3InputConfiguration, "S3InputConfiguration", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LookoutEquipment::IngestionJobStatus, IngestionJobStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {ImportInProgress, "IMPORT_IN_PROGRESS", ""},
  )

  # Specifies S3 configuration information for the input data for the data
  # ingestion job.
  class IngestionS3InputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the S3 bucket used for the input data for the data
    # ingestion.
    member bucket : ::String, "Bucket", required: true

    # The prefix for the S3 location being used for the input data for the
    # data ingestion.
    member prefix : ::String, "Prefix"

    # The pattern for matching the Amazon S3 files that will be used for
    # ingestion. If the schema was created previously without any
    # KeyPattern, then the default KeyPattern {prefix}/{component_name}/* is
    # used to download files from Amazon S3 according to the schema. This
    # field is required when ingestion is being done for the first time.
    #
    # Valid Values: {prefix}/{component_name}_* |
    # {prefix}/{component_name}/* | {prefix}/{component_name}[DELIMITER]*
    # (Allowed delimiters : space, dot, underscore, hyphen)
    member key_pattern : ::String, "KeyPattern"

    define_shape_methods
  end

  # Entity that comprises aggregated information on sensors having
  # insufficient data.
  class InsufficientSensorData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Parameter that describes the total number of sensors that have data
    # completely missing for it.
    member missing_complete_sensor_data : AWS::LookoutEquipment::MissingCompleteSensorData, "MissingCompleteSensorData", required: true

    # **Required.**
    # Parameter that describes the total number of sensors that have a short
    # date range of less than 14 days of data overall.
    member sensors_with_short_date_range : AWS::LookoutEquipment::SensorsWithShortDateRange, "SensorsWithShortDateRange", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # Processing of the request has failed because of an unknown error,
  # exception or failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # Entity that comprises aggregated information on sensors having
  # insufficient data.
  class InvalidSensorData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the number of sensors that have at least some invalid
    # values.
    member affected_sensor_count : ::Int32, "AffectedSensorCount", required: true

    # **Required.**
    # Indicates the total number of invalid values across all the sensors.
    member total_number_of_invalid_values : ::Int32, "TotalNumberOfInvalidValues", required: true

    define_shape_methods
  end

  # Contains information about the label group.
  class LabelGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the label group.
    member label_group_name : ::String, "LabelGroupName"

    # The Amazon Resource Name (ARN) of the label group.
    member label_group_arn : ::String, "LabelGroupArn"

    # The time at which the label group was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the label group was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LookoutEquipment::LabelRating, LabelRating,
    {Anomaly, "ANOMALY", ""},
    {NoAnomaly, "NO_ANOMALY", ""},
    {Neutral, "NEUTRAL", ""},
  )

  # Information about the label.
  class LabelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the label group.
    member label_group_name : ::String, "LabelGroupName"

    # The ID of the label.
    member label_id : ::String, "LabelId"

    # The Amazon Resource Name (ARN) of the label group.
    member label_group_arn : ::String, "LabelGroupArn"

    # The timestamp indicating the start of the label.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp indicating the end of the label.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether a labeled event represents an anomaly.
    member rating : (AWS::LookoutEquipment::LabelRating | ::String), "Rating", converter: AWS::LookoutEquipment::Converters::LabelRating

    # Indicates the type of anomaly associated with the label.
    #
    # Data in this field will be retained for service usage. Follow best
    # practices for the security of your data.
    member fault_code : ::String, "FaultCode"

    # Indicates that a label pertains to a particular piece of equipment.
    member equipment : ::String, "Equipment"

    # The time at which the label was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains the configuration information for the S3 location being used to
  # hold label data.
  class LabelsInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains location information for the S3 location being used for label
    # data.
    member s3_input_configuration : AWS::LookoutEquipment::LabelsS3InputConfiguration, "S3InputConfiguration"

    # The name of the label group to be used for label data.
    member label_group_name : ::String, "LabelGroupName"

    define_shape_methods
  end

  # The location information (prefix and bucket name) for the s3 location
  # being used for label data.
  class LabelsS3InputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the S3 bucket holding the label data.
    member bucket : ::String, "Bucket", required: true

    # The prefix for the S3 bucket used for the label data.
    member prefix : ::String, "Prefix"

    define_shape_methods
  end

  # Entity that comprises information on large gaps between consecutive
  # timestamps in data.
  class LargeTimestampGaps
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether there is a potential data issue related to large
    # gaps in timestamps.
    member status : (AWS::LookoutEquipment::StatisticalIssueStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::StatisticalIssueStatus, required: true

    # Indicates the number of large timestamp gaps, if there are any.
    member number_of_large_timestamp_gaps : ::Int32, "NumberOfLargeTimestampGaps"

    # Indicates the size of the largest timestamp gap, in days.
    member max_timestamp_gap_in_days : ::Int32, "MaxTimestampGapInDays"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LookoutEquipment::LatestInferenceResult, LatestInferenceResult,
    {Anomalous, "ANOMALOUS", ""},
    {Normal, "NORMAL", ""},
  )

  class ListDataIngestionJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the dataset being used for the data ingestion job.
    member dataset_name : ::String, "DatasetName"

    # An opaque pagination token indicating where to continue the listing of
    # data ingestion jobs.
    member next_token : ::String, "NextToken"

    # Specifies the maximum number of data ingestion jobs to list.
    member max_results : ::Int32, "MaxResults"

    # Indicates the status of the data ingestion job.
    member status : (AWS::LookoutEquipment::IngestionJobStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::IngestionJobStatus

    define_shape_methods
  end

  class ListDataIngestionJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An opaque pagination token indicating where to continue the listing of
    # data ingestion jobs.
    member next_token : ::String, "NextToken"

    # Specifies information about the specific data ingestion job, including
    # dataset name and status.
    member data_ingestion_job_summaries : ::Array(AWS::LookoutEquipment::DataIngestionJobSummary), "DataIngestionJobSummaries"

    define_shape_methods
  end

  class ListDatasetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An opaque pagination token indicating where to continue the listing of
    # datasets.
    member next_token : ::String, "NextToken"

    # Specifies the maximum number of datasets to list.
    member max_results : ::Int32, "MaxResults"

    # The beginning of the name of the datasets to be listed.
    member dataset_name_begins_with : ::String, "DatasetNameBeginsWith"

    define_shape_methods
  end

  class ListDatasetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An opaque pagination token indicating where to continue the listing of
    # datasets.
    member next_token : ::String, "NextToken"

    # Provides information about the specified dataset, including creation
    # time, dataset ARN, and status.
    member dataset_summaries : ::Array(AWS::LookoutEquipment::DatasetSummary), "DatasetSummaries"

    define_shape_methods
  end

  class ListInferenceEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An opaque pagination token indicating where to continue the listing of
    # inference events.
    member next_token : ::String, "NextToken"

    # Specifies the maximum number of inference events to list.
    member max_results : ::Int32, "MaxResults"

    # **Required.**
    # The name of the inference scheduler for the inference events listed.
    member inference_scheduler_name : ::String, "InferenceSchedulerName", required: true

    # **Required.**
    # Lookout for Equipment will return all the inference events with an end
    # time equal to or greater than the start time given.
    member interval_start_time : ::Time, "IntervalStartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Returns all the inference events with an end start time equal to or
    # greater than less than the end time given.
    member interval_end_time : ::Time, "IntervalEndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class ListInferenceEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An opaque pagination token indicating where to continue the listing of
    # inference executions.
    member next_token : ::String, "NextToken"

    # Provides an array of information about the individual inference events
    # returned from the `ListInferenceEvents` operation, including scheduler
    # used, event start time, event end time, diagnostics, and so on.
    member inference_event_summaries : ::Array(AWS::LookoutEquipment::InferenceEventSummary), "InferenceEventSummaries"

    define_shape_methods
  end

  class ListInferenceExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An opaque pagination token indicating where to continue the listing of
    # inference executions.
    member next_token : ::String, "NextToken"

    # Specifies the maximum number of inference executions to list.
    member max_results : ::Int32, "MaxResults"

    # **Required.**
    # The name of the inference scheduler for the inference execution
    # listed.
    member inference_scheduler_name : ::String, "InferenceSchedulerName", required: true

    # The time reference in the inferenced dataset after which Amazon
    # Lookout for Equipment started the inference execution.
    member data_start_time_after : ::Time, "DataStartTimeAfter", converter: AWS::JSON::EpochSecondsConverter

    # The time reference in the inferenced dataset before which Amazon
    # Lookout for Equipment stopped the inference execution.
    member data_end_time_before : ::Time, "DataEndTimeBefore", converter: AWS::JSON::EpochSecondsConverter

    # The status of the inference execution.
    member status : (AWS::LookoutEquipment::InferenceExecutionStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::InferenceExecutionStatus

    define_shape_methods
  end

  class ListInferenceExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An opaque pagination token indicating where to continue the listing of
    # inference executions.
    member next_token : ::String, "NextToken"

    # Provides an array of information about the individual inference
    # executions returned from the `ListInferenceExecutions` operation,
    # including model used, inference scheduler, data configuration, and so
    # on.
    #
    # **Note:**
    #
    # If you don't supply the `InferenceSchedulerName` request parameter, or
    # if you supply the name of an inference scheduler that doesn't exist,
    # `ListInferenceExecutions` returns an empty array in
    # `InferenceExecutionSummaries`.
    member inference_execution_summaries : ::Array(AWS::LookoutEquipment::InferenceExecutionSummary), "InferenceExecutionSummaries"

    define_shape_methods
  end

  class ListInferenceSchedulersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An opaque pagination token indicating where to continue the listing of
    # inference schedulers.
    member next_token : ::String, "NextToken"

    # Specifies the maximum number of inference schedulers to list.
    member max_results : ::Int32, "MaxResults"

    # The beginning of the name of the inference schedulers to be listed.
    member inference_scheduler_name_begins_with : ::String, "InferenceSchedulerNameBeginsWith"

    # The name of the machine learning model used by the inference scheduler
    # to be listed.
    member model_name : ::String, "ModelName"

    # Specifies the current status of the inference schedulers.
    member status : (AWS::LookoutEquipment::InferenceSchedulerStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::InferenceSchedulerStatus

    define_shape_methods
  end

  class ListInferenceSchedulersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An opaque pagination token indicating where to continue the listing of
    # inference schedulers.
    member next_token : ::String, "NextToken"

    # Provides information about the specified inference scheduler,
    # including data upload frequency, model name and ARN, and status.
    member inference_scheduler_summaries : ::Array(AWS::LookoutEquipment::InferenceSchedulerSummary), "InferenceSchedulerSummaries"

    define_shape_methods
  end

  class ListLabelGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The beginning of the name of the label groups to be listed.
    member label_group_name_begins_with : ::String, "LabelGroupNameBeginsWith"

    # An opaque pagination token indicating where to continue the listing of
    # label groups.
    member next_token : ::String, "NextToken"

    # Specifies the maximum number of label groups to list.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListLabelGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An opaque pagination token indicating where to continue the listing of
    # label groups.
    member next_token : ::String, "NextToken"

    # A summary of the label groups.
    member label_group_summaries : ::Array(AWS::LookoutEquipment::LabelGroupSummary), "LabelGroupSummaries"

    define_shape_methods
  end

  class ListLabelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the name of the label group.
    member label_group_name : ::String, "LabelGroupName", required: true

    # Returns all the labels with a end time equal to or later than the
    # start time given.
    member interval_start_time : ::Time, "IntervalStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Returns all labels with a start time earlier than the end time given.
    member interval_end_time : ::Time, "IntervalEndTime", converter: AWS::JSON::EpochSecondsConverter

    # Returns labels with a particular fault code.
    member fault_code : ::String, "FaultCode"

    # Lists the labels that pertain to a particular piece of equipment.
    member equipment : ::String, "Equipment"

    # An opaque pagination token indicating where to continue the listing of
    # label groups.
    member next_token : ::String, "NextToken"

    # Specifies the maximum number of labels to list.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListLabelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An opaque pagination token indicating where to continue the listing of
    # datasets.
    member next_token : ::String, "NextToken"

    # A summary of the items in the label group.
    #
    # **Note:**
    #
    # If you don't supply the `LabelGroupName` request parameter, or if you
    # supply the name of a label group that doesn't exist, `ListLabels`
    # returns an empty array in `LabelSummaries`.
    member label_summaries : ::Array(AWS::LookoutEquipment::LabelSummary), "LabelSummaries"

    define_shape_methods
  end

  class ListModelVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Then name of the machine learning model for which the model versions
    # are to be listed.
    member model_name : ::String, "ModelName", required: true

    # If the total number of results exceeds the limit that the response can
    # display, the response returns an opaque pagination token indicating
    # where to continue the listing of machine learning model versions. Use
    # this token in the `NextToken` field in the request to list the next
    # page of results.
    member next_token : ::String, "NextToken"

    # Specifies the maximum number of machine learning model versions to
    # list.
    member max_results : ::Int32, "MaxResults"

    # Filter the results based on the current status of the model version.
    member status : (AWS::LookoutEquipment::ModelVersionStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::ModelVersionStatus

    # Filter the results based on the way the model version was generated.
    member source_type : (AWS::LookoutEquipment::ModelVersionSourceType | ::String), "SourceType", converter: AWS::LookoutEquipment::Converters::ModelVersionSourceType

    # Filter results to return all the model versions created before this
    # time.
    member created_at_end_time : ::Time, "CreatedAtEndTime", converter: AWS::JSON::EpochSecondsConverter

    # Filter results to return all the model versions created after this
    # time.
    member created_at_start_time : ::Time, "CreatedAtStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the highest version of the model to return in the list.
    member max_model_version : ::Int64, "MaxModelVersion"

    # Specifies the lowest version of the model to return in the list.
    member min_model_version : ::Int64, "MinModelVersion"

    define_shape_methods
  end

  class ListModelVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the total number of results exceeds the limit that the response can
    # display, the response returns an opaque pagination token indicating
    # where to continue the listing of machine learning model versions. Use
    # this token in the `NextToken` field in the request to list the next
    # page of results.
    member next_token : ::String, "NextToken"

    # Provides information on the specified model version, including the
    # created time, model and dataset ARNs, and status.
    #
    # **Note:**
    #
    # If you don't supply the `ModelName` request parameter, or if you
    # supply the name of a model that doesn't exist, `ListModelVersions`
    # returns an empty array in `ModelVersionSummaries`.
    member model_version_summaries : ::Array(AWS::LookoutEquipment::ModelVersionSummary), "ModelVersionSummaries"

    define_shape_methods
  end

  class ListModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An opaque pagination token indicating where to continue the listing of
    # machine learning models.
    member next_token : ::String, "NextToken"

    # Specifies the maximum number of machine learning models to list.
    member max_results : ::Int32, "MaxResults"

    # The status of the machine learning model.
    member status : (AWS::LookoutEquipment::ModelStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::ModelStatus

    # The beginning of the name of the machine learning models being listed.
    member model_name_begins_with : ::String, "ModelNameBeginsWith"

    # The beginning of the name of the dataset of the machine learning
    # models to be listed.
    member dataset_name_begins_with : ::String, "DatasetNameBeginsWith"

    define_shape_methods
  end

  class ListModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An opaque pagination token indicating where to continue the listing of
    # machine learning models.
    member next_token : ::String, "NextToken"

    # Provides information on the specified model, including created time,
    # model and dataset ARNs, and status.
    member model_summaries : ::Array(AWS::LookoutEquipment::ModelSummary), "ModelSummaries"

    define_shape_methods
  end

  class ListRetrainingSchedulersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specify this field to only list retraining schedulers whose machine
    # learning models begin with the value you specify.
    member model_name_begins_with : ::String, "ModelNameBeginsWith"

    # Specify this field to only list retraining schedulers whose status
    # matches the value you specify.
    member status : (AWS::LookoutEquipment::RetrainingSchedulerStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::RetrainingSchedulerStatus

    # If the number of results exceeds the maximum, a pagination token is
    # returned. Use the token in the request to show the next page of
    # retraining schedulers.
    member next_token : ::String, "NextToken"

    # Specifies the maximum number of retraining schedulers to list.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListRetrainingSchedulersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides information on the specified retraining scheduler, including
    # the model name, model ARN, status, and start date.
    member retraining_scheduler_summaries : ::Array(AWS::LookoutEquipment::RetrainingSchedulerSummary), "RetrainingSchedulerSummaries"

    # If the number of results exceeds the maximum, this pagination token is
    # returned. Use this token in the request to show the next page of
    # retraining schedulers.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSensorStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the dataset associated with the list of Sensor Statistics.
    member dataset_name : ::String, "DatasetName", required: true

    # The ingestion job id associated with the list of Sensor Statistics. To
    # get sensor statistics for a particular ingestion job id, both dataset
    # name and ingestion job id must be submitted as inputs.
    member ingestion_job_id : ::String, "IngestionJobId"

    # Specifies the maximum number of sensors for which to retrieve
    # statistics.
    member max_results : ::Int32, "MaxResults"

    # An opaque pagination token indicating where to continue the listing of
    # sensor statistics.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSensorStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides ingestion-based statistics regarding the specified sensor
    # with respect to various validation types, such as whether data exists,
    # the number and percentage of missing values, and the number and
    # percentage of duplicate timestamps.
    member sensor_statistics_summaries : ::Array(AWS::LookoutEquipment::SensorStatisticsSummary), "SensorStatisticsSummaries"

    # An opaque pagination token indicating where to continue the listing of
    # sensor statistics.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource (such as the dataset or
    # model) that is the focus of the `ListTagsForResource` operation.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any tags associated with the resource.
    member tags : ::Array(AWS::LookoutEquipment::Tag), "Tags"

    define_shape_methods
  end

  # Entity that comprises information on sensors that have sensor data
  # completely missing.
  class MissingCompleteSensorData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the number of sensors that have data missing completely.
    member affected_sensor_count : ::Int32, "AffectedSensorCount", required: true

    define_shape_methods
  end

  # Entity that comprises aggregated information on sensors having missing
  # data.
  class MissingSensorData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the number of sensors that have atleast some data missing.
    member affected_sensor_count : ::Int32, "AffectedSensorCount", required: true

    # **Required.**
    # Indicates the total number of missing values across all the sensors.
    member total_number_of_missing_values : ::Int32, "TotalNumberOfMissingValues", required: true

    define_shape_methods
  end

  # Output configuration information for the pointwise model diagnostics for
  # an Amazon Lookout for Equipment model.
  class ModelDiagnosticsOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon S3 location for the pointwise model diagnostics.
    member s3_output_configuration : AWS::LookoutEquipment::ModelDiagnosticsS3OutputConfiguration, "S3OutputConfiguration", required: true

    # The Amazon Web Services Key Management Service (KMS) key identifier to
    # encrypt the pointwise model diagnostics files.
    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods
  end

  # The Amazon S3 location for the pointwise model diagnostics for an Amazon
  # Lookout for Equipment model.
  class ModelDiagnosticsS3OutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Amazon S3 bucket where the pointwise model diagnostics
    # are located. You must be the owner of the Amazon S3 bucket.
    member bucket : ::String, "Bucket", required: true

    # The Amazon S3 prefix for the location of the pointwise model
    # diagnostics. The prefix specifies the folder and evaluation result
    # file name. (`bucket`).
    #
    # When you call `CreateModel` or `UpdateModel`, specify the path within
    # the bucket that you want Lookout for Equipment to save the model to.
    # During training, Lookout for Equipment creates the model evaluation
    # model as a compressed JSON file with the name
    # `model_diagnostics_results.json.gz`.
    #
    # When you call `DescribeModel` or `DescribeModelVersion`, `prefix`
    # contains the file path and filename of the model evaluation file.
    member prefix : ::String, "Prefix"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LookoutEquipment::ModelPromoteMode, ModelPromoteMode,
    {Managed, "MANAGED", ""},
    {Manual, "MANUAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LookoutEquipment::ModelQuality, ModelQuality,
    {QualityThresholdMet, "QUALITY_THRESHOLD_MET", ""},
    {CannotDetermineQuality, "CANNOT_DETERMINE_QUALITY", ""},
    {PoorQualityDetected, "POOR_QUALITY_DETECTED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LookoutEquipment::ModelStatus, ModelStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {ImportInProgress, "IMPORT_IN_PROGRESS", ""},
  )

  # Provides information about the specified machine learning model,
  # including dataset and model names and ARNs, as well as status.
  class ModelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the machine learning model.
    member model_name : ::String, "ModelName"

    # The Amazon Resource Name (ARN) of the machine learning model.
    member model_arn : ::String, "ModelArn"

    # The name of the dataset being used for the machine learning model.
    member dataset_name : ::String, "DatasetName"

    # The Amazon Resource Name (ARN) of the dataset used to create the
    # model.
    member dataset_arn : ::String, "DatasetArn"

    # Indicates the status of the machine learning model.
    member status : (AWS::LookoutEquipment::ModelStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::ModelStatus

    # The time at which the specific model was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The model version that the inference scheduler uses to run an
    # inference execution.
    member active_model_version : ::Int64, "ActiveModelVersion"

    # The Amazon Resource Name (ARN) of the model version that is set as
    # active. The active model version is the model version that the
    # inference scheduler uses to run an inference execution.
    member active_model_version_arn : ::String, "ActiveModelVersionArn"

    # Indicates the status of the most recent scheduled retraining run.
    member latest_scheduled_retraining_status : (AWS::LookoutEquipment::ModelVersionStatus | ::String), "LatestScheduledRetrainingStatus", converter: AWS::LookoutEquipment::Converters::ModelVersionStatus

    # Indicates the most recent model version that was generated by
    # retraining.
    member latest_scheduled_retraining_model_version : ::Int64, "LatestScheduledRetrainingModelVersion"

    # Indicates the start time of the most recent scheduled retraining run.
    member latest_scheduled_retraining_start_time : ::Time, "LatestScheduledRetrainingStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the date that the next scheduled retraining run will start
    # on. Lookout for Equipment truncates the time you provide to [the
    # nearest UTC
    # day](https://docs.aws.amazon.com/https:/docs.aws.amazon.com/cli/latest/userguide/cli-usage-parameters-types.html#parameter-type-timestamp).
    member next_scheduled_retraining_start_date : ::Time, "NextScheduledRetrainingStartDate", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the status of the retraining scheduler.
    member retraining_scheduler_status : (AWS::LookoutEquipment::RetrainingSchedulerStatus | ::String), "RetrainingSchedulerStatus", converter: AWS::LookoutEquipment::Converters::RetrainingSchedulerStatus

    member model_diagnostics_output_configuration : AWS::LookoutEquipment::ModelDiagnosticsOutputConfiguration, "ModelDiagnosticsOutputConfiguration"

    # Provides a quality assessment for a model that uses labels. If Lookout
    # for Equipment determines that the model quality is poor based on
    # training metrics, the value is `POOR_QUALITY_DETECTED`. Otherwise, the
    # value is `QUALITY_THRESHOLD_MET`.
    #
    # If the model is unlabeled, the model quality can't be assessed and the
    # value of `ModelQuality` is `CANNOT_DETERMINE_QUALITY`. In this
    # situation, you can get a model quality assessment by adding labels to
    # the input dataset and retraining the model.
    #
    # For information about using labels with your models, see
    # [Understanding
    # labeling](https://docs.aws.amazon.com/lookout-for-equipment/latest/ug/understanding-labeling.html).
    #
    # For information about improving the quality of a model, see [Best
    # practices with Amazon Lookout for
    # Equipment](https://docs.aws.amazon.com/lookout-for-equipment/latest/ug/best-practices.html).
    member model_quality : (AWS::LookoutEquipment::ModelQuality | ::String), "ModelQuality", converter: AWS::LookoutEquipment::Converters::ModelQuality

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LookoutEquipment::ModelVersionSourceType, ModelVersionSourceType,
    {Training, "TRAINING", ""},
    {Retraining, "RETRAINING", ""},
    {Import, "IMPORT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LookoutEquipment::ModelVersionStatus, ModelVersionStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {ImportInProgress, "IMPORT_IN_PROGRESS", ""},
    {Canceled, "CANCELED", ""},
  )

  # Contains information about the specific model version.
  class ModelVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the model that this model version is a version of.
    member model_name : ::String, "ModelName"

    # The Amazon Resource Name (ARN) of the model that this model version is
    # a version of.
    member model_arn : ::String, "ModelArn"

    # The version of the model.
    member model_version : ::Int64, "ModelVersion"

    # The Amazon Resource Name (ARN) of the model version.
    member model_version_arn : ::String, "ModelVersionArn"

    # The time when this model version was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the model version.
    member status : (AWS::LookoutEquipment::ModelVersionStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::ModelVersionStatus

    # Indicates how this model version was generated.
    member source_type : (AWS::LookoutEquipment::ModelVersionSourceType | ::String), "SourceType", converter: AWS::LookoutEquipment::Converters::ModelVersionSourceType

    # Provides a quality assessment for a model that uses labels. If Lookout
    # for Equipment determines that the model quality is poor based on
    # training metrics, the value is `POOR_QUALITY_DETECTED`. Otherwise, the
    # value is `QUALITY_THRESHOLD_MET`.
    #
    # If the model is unlabeled, the model quality can't be assessed and the
    # value of `ModelQuality` is `CANNOT_DETERMINE_QUALITY`. In this
    # situation, you can get a model quality assessment by adding labels to
    # the input dataset and retraining the model.
    #
    # For information about improving the quality of a model, see [Best
    # practices with Amazon Lookout for
    # Equipment](https://docs.aws.amazon.com/lookout-for-equipment/latest/ug/best-practices.html).
    member model_quality : (AWS::LookoutEquipment::ModelQuality | ::String), "ModelQuality", converter: AWS::LookoutEquipment::Converters::ModelQuality

    define_shape_methods
  end

  # Entity that comprises information on monotonic values in the data.
  class MonotonicValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether there is a potential data issue related to having
    # monotonic values.
    member status : (AWS::LookoutEquipment::StatisticalIssueStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::StatisticalIssueStatus, required: true

    # Indicates the monotonicity of values. Can be INCREASING, DECREASING,
    # or STATIC.
    member monotonicity : (AWS::LookoutEquipment::Monotonicity | ::String), "Monotonicity", converter: AWS::LookoutEquipment::Converters::Monotonicity

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LookoutEquipment::Monotonicity, Monotonicity,
    {Decreasing, "DECREASING", ""},
    {Increasing, "INCREASING", ""},
    {Static, "STATIC", ""},
  )

  # Entity that comprises information on operating modes in data.
  class MultipleOperatingModes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether there is a potential data issue related to having
    # multiple operating modes.
    member status : (AWS::LookoutEquipment::StatisticalIssueStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::StatisticalIssueStatus, required: true

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which the policy is
    # being created.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The JSON-formatted resource policy to create.
    member resource_policy : ::String, "ResourcePolicy", required: true

    # A unique identifier for a revision of the resource policy.
    member policy_revision_id : ::String, "PolicyRevisionId"

    # **Required.**
    # A unique identifier for the request. If you do not set the client
    # request token, Amazon Lookout for Equipment generates one.
    member client_token : ::String, "ClientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the resource for which the policy
    # was created.
    member resource_arn : ::String, "ResourceArn"

    # A unique identifier for a revision of the resource policy.
    member policy_revision_id : ::String, "PolicyRevisionId"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource requested could not be found. Verify the resource ID and
  # retry your request.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LookoutEquipment::RetrainingSchedulerStatus, RetrainingSchedulerStatus,
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
  )

  # Provides information about the specified retraining scheduler, including
  # model name, status, start date, frequency, and lookback window.
  class RetrainingSchedulerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the model that the retraining scheduler is attached to.
    member model_name : ::String, "ModelName"

    # The ARN of the model that the retraining scheduler is attached to.
    member model_arn : ::String, "ModelArn"

    # The status of the retraining scheduler.
    member status : (AWS::LookoutEquipment::RetrainingSchedulerStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::RetrainingSchedulerStatus

    # The start date for the retraining scheduler. Lookout for Equipment
    # truncates the time you provide to the nearest UTC day.
    member retraining_start_date : ::Time, "RetrainingStartDate", converter: AWS::JSON::EpochSecondsConverter

    # The frequency at which the model retraining is set. This follows the
    # [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601#Durations)
    # guidelines.
    member retraining_frequency : ::String, "RetrainingFrequency"

    # The number of past days of data used for retraining.
    member lookback_window : ::String, "LookbackWindow"

    define_shape_methods
  end

  # Contains information about an S3 bucket.
  class S3Object
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the specific S3 bucket.
    member bucket : ::String, "Bucket", required: true

    # **Required.**
    # The Amazon Web Services Key Management Service (KMS key) key being
    # used to encrypt the S3 object. Without this key, data in the bucket is
    # not accessible.
    member key : ::String, "Key", required: true

    define_shape_methods
  end

  # Summary of ingestion statistics like whether data exists, number of
  # missing values, number of invalid values and so on related to the
  # particular sensor.
  class SensorStatisticsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the component to which the particular sensor belongs for which
    # the statistics belong to.
    member component_name : ::String, "ComponentName"

    # Name of the sensor that the statistics belong to.
    member sensor_name : ::String, "SensorName"

    # Parameter that indicates whether data exists for the sensor that the
    # statistics belong to.
    member data_exists : ::Bool, "DataExists", default: false

    # Parameter that describes the total number of, and percentage of,
    # values that are missing for the sensor that the statistics belong to.
    member missing_values : AWS::LookoutEquipment::CountPercent, "MissingValues"

    # Parameter that describes the total number of, and percentage of,
    # values that are invalid for the sensor that the statistics belong to.
    member invalid_values : AWS::LookoutEquipment::CountPercent, "InvalidValues"

    # Parameter that describes the total number of invalid date entries
    # associated with the sensor that the statistics belong to.
    member invalid_date_entries : AWS::LookoutEquipment::CountPercent, "InvalidDateEntries"

    # Parameter that describes the total number of duplicate timestamp
    # records associated with the sensor that the statistics belong to.
    member duplicate_timestamps : AWS::LookoutEquipment::CountPercent, "DuplicateTimestamps"

    # Parameter that describes potential risk about whether data associated
    # with the sensor is categorical.
    member categorical_values : AWS::LookoutEquipment::CategoricalValues, "CategoricalValues"

    # Parameter that describes potential risk about whether data associated
    # with the sensor has more than one operating mode.
    member multiple_operating_modes : AWS::LookoutEquipment::MultipleOperatingModes, "MultipleOperatingModes"

    # Parameter that describes potential risk about whether data associated
    # with the sensor contains one or more large gaps between consecutive
    # timestamps.
    member large_timestamp_gaps : AWS::LookoutEquipment::LargeTimestampGaps, "LargeTimestampGaps"

    # Parameter that describes potential risk about whether data associated
    # with the sensor is mostly monotonic.
    member monotonic_values : AWS::LookoutEquipment::MonotonicValues, "MonotonicValues"

    # Indicates the time reference to indicate the beginning of valid data
    # associated with the sensor that the statistics belong to.
    member data_start_time : ::Time, "DataStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the time reference to indicate the end of valid data
    # associated with the sensor that the statistics belong to.
    member data_end_time : ::Time, "DataEndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Entity that comprises information on sensors that have shorter date
  # range.
  class SensorsWithShortDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the number of sensors that have less than 14 days of data.
    member affected_sensor_count : ::Int32, "AffectedSensorCount", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # Resource limitations have been exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  class StartDataIngestionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the dataset being used by the data ingestion job.
    member dataset_name : ::String, "DatasetName", required: true

    # **Required.**
    # Specifies information for the input data for the data ingestion job,
    # including dataset S3 location.
    member ingestion_input_configuration : AWS::LookoutEquipment::IngestionInputConfiguration, "IngestionInputConfiguration", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of a role with permission to access the
    # data source for the data ingestion job.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # A unique identifier for the request. If you do not set the client
    # request token, Amazon Lookout for Equipment generates one.
    member client_token : ::String, "ClientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartDataIngestionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the job ID of the data ingestion job.
    member job_id : ::String, "JobId"

    # Indicates the status of the `StartDataIngestionJob` operation.
    member status : (AWS::LookoutEquipment::IngestionJobStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::IngestionJobStatus

    define_shape_methods
  end

  class StartInferenceSchedulerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the inference scheduler to be started.
    member inference_scheduler_name : ::String, "InferenceSchedulerName", required: true

    define_shape_methods
  end

  class StartInferenceSchedulerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the machine learning model being
    # used by the inference scheduler.
    member model_arn : ::String, "ModelArn"

    # The name of the machine learning model being used by the inference
    # scheduler.
    member model_name : ::String, "ModelName"

    # The name of the inference scheduler being started.
    member inference_scheduler_name : ::String, "InferenceSchedulerName"

    # The Amazon Resource Name (ARN) of the inference scheduler being
    # started.
    member inference_scheduler_arn : ::String, "InferenceSchedulerArn"

    # Indicates the status of the inference scheduler.
    member status : (AWS::LookoutEquipment::InferenceSchedulerStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::InferenceSchedulerStatus

    define_shape_methods
  end

  class StartRetrainingSchedulerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the model whose retraining scheduler you want to start.
    member model_name : ::String, "ModelName", required: true

    define_shape_methods
  end

  class StartRetrainingSchedulerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the model whose retraining scheduler is being started.
    member model_name : ::String, "ModelName"

    # The ARN of the model whose retraining scheduler is being started.
    member model_arn : ::String, "ModelArn"

    # The status of the retraining scheduler.
    member status : (AWS::LookoutEquipment::RetrainingSchedulerStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::RetrainingSchedulerStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LookoutEquipment::StatisticalIssueStatus, StatisticalIssueStatus,
    {PotentialIssueDetected, "POTENTIAL_ISSUE_DETECTED", ""},
    {NoIssueDetected, "NO_ISSUE_DETECTED", ""},
  )

  class StopInferenceSchedulerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the inference scheduler to be stopped.
    member inference_scheduler_name : ::String, "InferenceSchedulerName", required: true

    define_shape_methods
  end

  class StopInferenceSchedulerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the machine learning model used by
    # the inference scheduler being stopped.
    member model_arn : ::String, "ModelArn"

    # The name of the machine learning model used by the inference scheduler
    # being stopped.
    member model_name : ::String, "ModelName"

    # The name of the inference scheduler being stopped.
    member inference_scheduler_name : ::String, "InferenceSchedulerName"

    # The Amazon Resource Name (ARN) of the inference schedule being
    # stopped.
    member inference_scheduler_arn : ::String, "InferenceSchedulerArn"

    # Indicates the status of the inference scheduler.
    member status : (AWS::LookoutEquipment::InferenceSchedulerStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::InferenceSchedulerStatus

    define_shape_methods
  end

  class StopRetrainingSchedulerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the model whose retraining scheduler you want to stop.
    member model_name : ::String, "ModelName", required: true

    define_shape_methods
  end

  class StopRetrainingSchedulerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the model whose retraining scheduler is being stopped.
    member model_name : ::String, "ModelName"

    # The ARN of the model whose retraining scheduler is being stopped.
    member model_arn : ::String, "ModelArn"

    # The status of the retraining scheduler.
    member status : (AWS::LookoutEquipment::RetrainingSchedulerStatus | ::String), "Status", converter: AWS::LookoutEquipment::Converters::RetrainingSchedulerStatus

    define_shape_methods
  end

  # A tag is a key-value pair that can be added to a resource as metadata.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key for the specified tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value for the specified tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the specific resource to which the
    # tag should be associated.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tag or tags to be associated with a specific resource. Both the
    # tag key and value are specified.
    member tags : ::Array(AWS::LookoutEquipment::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LookoutEquipment::TargetSamplingRate, TargetSamplingRate,
    {Pt1S, "PT1S", ""},
    {Pt5S, "PT5S", ""},
    {Pt10S, "PT10S", ""},
    {Pt15S, "PT15S", ""},
    {Pt30S, "PT30S", ""},
    {Pt1M, "PT1M", ""},
    {Pt5M, "PT5M", ""},
    {Pt10M, "PT10M", ""},
    {Pt15M, "PT15M", ""},
    {Pt30M, "PT30M", ""},
    {Pt1H, "PT1H", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  # Entity that comprises information abount unsupported timestamps in the
  # dataset.
  class UnsupportedTimestamps
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the total number of unsupported timestamps across the
    # ingested data.
    member total_number_of_unsupported_timestamps : ::Int32, "TotalNumberOfUnsupportedTimestamps", required: true

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to which the tag is
    # currently associated.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Specifies the key of the tag to be removed from a specified resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateActiveModelVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the machine learning model for which the active model
    # version is being set.
    member model_name : ::String, "ModelName", required: true

    # **Required.**
    # The version of the machine learning model for which the active model
    # version is being set.
    member model_version : ::Int64, "ModelVersion", required: true

    define_shape_methods
  end

  class UpdateActiveModelVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the machine learning model for which the active model
    # version was set.
    member model_name : ::String, "ModelName"

    # The Amazon Resource Name (ARN) of the machine learning model for which
    # the active model version was set.
    member model_arn : ::String, "ModelArn"

    # The version that is currently active of the machine learning model for
    # which the active model version was set.
    member current_active_version : ::Int64, "CurrentActiveVersion"

    # The previous version that was active of the machine learning model for
    # which the active model version was set.
    member previous_active_version : ::Int64, "PreviousActiveVersion"

    # The Amazon Resource Name (ARN) of the machine learning model version
    # that is the current active model version.
    member current_active_version_arn : ::String, "CurrentActiveVersionArn"

    # The Amazon Resource Name (ARN) of the machine learning model version
    # that was the previous active model version.
    member previous_active_version_arn : ::String, "PreviousActiveVersionArn"

    define_shape_methods
  end

  class UpdateInferenceSchedulerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the inference scheduler to be updated.
    member inference_scheduler_name : ::String, "InferenceSchedulerName", required: true

    # A period of time (in minutes) by which inference on the data is
    # delayed after the data starts. For instance, if you select an offset
    # delay time of five minutes, inference will not begin on the data until
    # the first data measurement after the five minute mark. For example, if
    # five minutes is selected, the inference scheduler will wake up at the
    # configured frequency with the additional five minute delay time to
    # check the customer S3 bucket. The customer can upload data at the same
    # frequency and they don't need to stop and restart the scheduler when
    # uploading new data.
    member data_delay_offset_in_minutes : ::Int64, "DataDelayOffsetInMinutes"

    # How often data is uploaded to the source S3 bucket for the input data.
    # The value chosen is the length of time between data uploads. For
    # instance, if you select 5 minutes, Amazon Lookout for Equipment will
    # upload the real-time data to the source bucket once every 5 minutes.
    # This frequency also determines how often Amazon Lookout for Equipment
    # starts a scheduled inference on your data. In this example, it starts
    # once every 5 minutes.
    member data_upload_frequency : (AWS::LookoutEquipment::DataUploadFrequency | ::String), "DataUploadFrequency", converter: AWS::LookoutEquipment::Converters::DataUploadFrequency

    # Specifies information for the input data for the inference scheduler,
    # including delimiter, format, and dataset location.
    member data_input_configuration : AWS::LookoutEquipment::InferenceInputConfiguration, "DataInputConfiguration"

    # Specifies information for the output results from the inference
    # scheduler, including the output S3 location.
    member data_output_configuration : AWS::LookoutEquipment::InferenceOutputConfiguration, "DataOutputConfiguration"

    # The Amazon Resource Name (ARN) of a role with permission to access the
    # data source for the inference scheduler.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  class UpdateLabelGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the label group to be updated.
    member label_group_name : ::String, "LabelGroupName", required: true

    # Updates the code indicating the type of anomaly associated with the
    # label.
    #
    # Data in this field will be retained for service usage. Follow best
    # practices for the security of your data.
    member fault_codes : ::Array(::String), "FaultCodes"

    define_shape_methods
  end

  class UpdateModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the model to update.
    member model_name : ::String, "ModelName", required: true

    member labels_input_configuration : AWS::LookoutEquipment::LabelsInputConfiguration, "LabelsInputConfiguration"

    # The ARN of the model to update.
    member role_arn : ::String, "RoleArn"

    # The Amazon S3 location where you want Amazon Lookout for Equipment to
    # save the pointwise model diagnostics for the model. You must also
    # specify the `RoleArn` request parameter.
    member model_diagnostics_output_configuration : AWS::LookoutEquipment::ModelDiagnosticsOutputConfiguration, "ModelDiagnosticsOutputConfiguration"

    define_shape_methods
  end

  class UpdateRetrainingSchedulerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the model whose retraining scheduler you want to update.
    member model_name : ::String, "ModelName", required: true

    # The start date for the retraining scheduler. Lookout for Equipment
    # truncates the time you provide to the nearest UTC day.
    member retraining_start_date : ::Time, "RetrainingStartDate", converter: AWS::JSON::EpochSecondsConverter

    # This parameter uses the [ISO
    # 8601](https://en.wikipedia.org/wiki/ISO_8601#Durations) standard to
    # set the frequency at which you want retraining to occur in terms of
    # Years, Months, and/or Days (note: other parameters like Time are not
    # currently supported). The minimum value is 30 days (P30D) and the
    # maximum value is 1 year (P1Y). For example, the following values are
    # valid:
    #
    # - P3M15D – Every 3 months and 15 days
    # - P2M – Every 2 months
    # - P150D – Every 150 days
    member retraining_frequency : ::String, "RetrainingFrequency"

    # The number of past days of data that will be used for retraining.
    member lookback_window : ::String, "LookbackWindow"

    # Indicates how the service will use new models. In `MANAGED` mode, new
    # models will automatically be used for inference if they have better
    # performance than the current model. In `MANUAL` mode, the new models
    # will not be used [until they are manually
    # activated](https://docs.aws.amazon.com/lookout-for-equipment/latest/ug/versioning-model.html#model-activation).
    member promote_mode : (AWS::LookoutEquipment::ModelPromoteMode | ::String), "PromoteMode", converter: AWS::LookoutEquipment::Converters::ModelPromoteMode

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The input fails to satisfy constraints specified by Amazon Lookout for
  # Equipment or a related Amazon Web Services service that's being
  # utilized.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
