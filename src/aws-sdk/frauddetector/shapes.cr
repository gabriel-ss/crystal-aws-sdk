require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::FraudDetector
  # The Account Takeover Insights (ATI) model performance metrics data
  # points.
  class ATIMetricDataPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The challenge rate. This indicates the percentage of login events that
    # the model recommends to challenge such as one-time password,
    # multi-factor authentication, and investigations.
    member cr : ::Float32, "cr", converter: AWS::JSON::Float32Converter

    # The anomaly discovery rate. This metric quantifies the percentage of
    # anomalies that can be detected by the model at the selected score
    # threshold. A lower score threshold increases the percentage of
    # anomalies captured by the model, but would also require challenging a
    # larger percentage of login events, leading to a higher customer
    # friction.
    member adr : ::Float32, "adr", converter: AWS::JSON::Float32Converter

    # The model's threshold that specifies an acceptable fraud capture rate.
    # For example, a threshold of 500 means any model score 500 or above is
    # labeled as fraud.
    member threshold : ::Float32, "threshold", converter: AWS::JSON::Float32Converter

    # The account takeover discovery rate. This metric quantifies the
    # percentage of account compromise events that can be detected by the
    # model at the selected score threshold. This metric is only available
    # if 50 or more entities with at-least one labeled account takeover
    # event is present in the ingested dataset.
    member atodr : ::Float32, "atodr", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # The Account Takeover Insights (ATI) model performance score.
  class ATIModelPerformance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The anomaly separation index (ASI) score. This metric summarizes the
    # overall ability of the model to separate anomalous activities from the
    # normal behavior. Depending on the business, a large fraction of these
    # anomalous activities can be malicious and correspond to the account
    # takeover attacks. A model with no separability power will have the
    # lowest possible ASI score of 0.5, whereas the a model with a high
    # separability power will have the highest possible ASI score of 1.0
    member asi : ::Float32, "asi", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # The Account Takeover Insights (ATI) model training metric details.
  class ATITrainingMetricsValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The model's performance metrics data points.
    member metric_data_points : ::Array(AWS::FraudDetector::ATIMetricDataPoint), "metricDataPoints"

    # The model's overall performance scores.
    member model_performance : AWS::FraudDetector::ATIModelPerformance, "modelPerformance"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception indicating Amazon Fraud Detector does not have the needed
  # permissions. This can occur if you submit a request, such as
  # `PutExternalModel`, that specifies a role that is not in your account.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # The log odds metric details.
  #
  # Account Takeover Insights (ATI) model uses event variables from the
  # login data you provide to continuously calculate a set of variables
  # (aggregated variables) based on historical events. For example, your ATI
  # model might calculate the number of times an user has logged in using
  # the same IP address. In this case, event variables used to derive the
  # aggregated variables are `IP address` and `user`.
  class AggregatedLogOddsMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The names of all the variables.
    member variable_names : ::Array(::String), "variableNames", required: true

    # **Required.**
    # The relative importance of the variables in the list to the other
    # event variable.
    member aggregated_variables_importance : ::Float32, "aggregatedVariablesImportance", converter: AWS::JSON::Float32Converter, required: true

    define_shape_methods
  end

  # The details of the impact of aggregated variables on the prediction
  # score.
  #
  # Account Takeover Insights (ATI) model uses the login data you provide to
  # continuously calculate a set of variables (aggregated variables) based
  # on historical events. For example, the model might calculate the number
  # of times an user has logged in using the same IP address. In this case,
  # event variables used to derive the aggregated variables are `IP address`
  # and `user`.
  class AggregatedVariablesImpactExplanation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of all the event variables that were used to derive the
    # aggregated variables.
    member event_variable_names : ::Array(::String), "eventVariableNames"

    # The relative impact of the aggregated variables in terms of magnitude
    # on the prediction scores.
    member relative_impact : ::String, "relativeImpact"

    # The raw, uninterpreted value represented as log-odds of the fraud.
    # These values are usually between -10 to +10, but range from -infinity
    # to +infinity.
    #
    # - A positive value indicates that the variables drove the risk score
    #   up.
    # - A negative value indicates that the variables drove the risk score
    #   down.
    member log_odds_impact : ::Float32, "logOddsImpact", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # The details of the relative importance of the aggregated variables.
  #
  # Account Takeover Insights (ATI) model uses event variables from the
  # login data you provide to continuously calculate a set of variables
  # (aggregated variables) based on historical events. For example, your ATI
  # model might calculate the number of times an user has logged in using
  # the same IP address. In this case, event variables used to derive the
  # aggregated variables are `IP address` and `user`.
  class AggregatedVariablesImportanceMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of variables' metrics.
    member log_odds_metrics : ::Array(AWS::FraudDetector::AggregatedLogOddsMetric), "logOddsMetrics"

    define_shape_methods
  end

  # The metadata of a list.
  class AllowDenyList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the list.
    member name : ::String, "name", required: true

    # The description of the list.
    member description : ::String, "description"

    # The variable type of the list.
    member variable_type : ::String, "variableType"

    # The time the list was created.
    member created_time : ::String, "createdTime"

    # The time the list was last updated.
    member updated_time : ::String, "updatedTime"

    # The ARN of the list.
    member arn : ::String, "arn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FraudDetector::AsyncJobStatus, AsyncJobStatus,
    {InProgressInitializing, "IN_PROGRESS_INITIALIZING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {CancelInProgress, "CANCEL_IN_PROGRESS", ""},
    {Canceled, "CANCELED", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
  )

  # Provides the error of the batch create variable API.
  class BatchCreateVariableError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name.
    member name : ::String, "name"

    # The error code.
    member code : ::Int32, "code", default: 0

    # The error message.
    member message : ::String, "message"

    define_shape_methods
  end

  class BatchCreateVariableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of variables for the batch create variable request.
    member variable_entries : ::Array(AWS::FraudDetector::VariableEntry), "variableEntries", required: true

    # A collection of key and value pairs.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags"

    define_shape_methods
  end

  class BatchCreateVariableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides the errors for the `BatchCreateVariable` request.
    member errors : ::Array(AWS::FraudDetector::BatchCreateVariableError), "errors"

    define_shape_methods
  end

  # Provides the error of the batch get variable API.
  class BatchGetVariableError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error name.
    member name : ::String, "name"

    # The error code.
    member code : ::Int32, "code", default: 0

    # The error message.
    member message : ::String, "message"

    define_shape_methods
  end

  class BatchGetVariableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of variable names to get.
    member names : ::Array(::String), "names", required: true

    define_shape_methods
  end

  class BatchGetVariableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned variables.
    member variables : ::Array(AWS::FraudDetector::Variable), "variables"

    # The errors from the request.
    member errors : ::Array(AWS::FraudDetector::BatchGetVariableError), "errors"

    define_shape_methods
  end

  # The batch import job details.
  class BatchImport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the batch import job.
    member job_id : ::String, "jobId"

    # The status of the batch import job.
    member status : (AWS::FraudDetector::AsyncJobStatus | ::String), "status", converter: AWS::FraudDetector::Converters::AsyncJobStatus

    # The reason batch import job failed.
    member failure_reason : ::String, "failureReason"

    # Timestamp of when the batch import job started.
    member start_time : ::String, "startTime"

    # Timestamp of when batch import job completed.
    member completion_time : ::String, "completionTime"

    # The Amazon S3 location of your data file for batch import.
    member input_path : ::String, "inputPath"

    # The Amazon S3 location of your output file.
    member output_path : ::String, "outputPath"

    # The name of the event type.
    member event_type_name : ::String, "eventTypeName"

    # The ARN of the IAM role to use for this job request.
    member iam_role_arn : ::String, "iamRoleArn"

    # The ARN of the batch import job.
    member arn : ::String, "arn"

    # The number of records processed by batch import job.
    member processed_records_count : ::Int32, "processedRecordsCount"

    # The number of records that failed to import.
    member failed_records_count : ::Int32, "failedRecordsCount"

    # The total number of records in the batch import job.
    member total_records_count : ::Int32, "totalRecordsCount"

    define_shape_methods
  end

  # The batch prediction details.
  class BatchPrediction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The job ID for the batch prediction.
    member job_id : ::String, "jobId"

    # The batch prediction status.
    member status : (AWS::FraudDetector::AsyncJobStatus | ::String), "status", converter: AWS::FraudDetector::Converters::AsyncJobStatus

    # The reason a batch prediction job failed.
    member failure_reason : ::String, "failureReason"

    # Timestamp of when the batch prediction job started.
    member start_time : ::String, "startTime"

    # Timestamp of when the batch prediction job completed.
    member completion_time : ::String, "completionTime"

    # Timestamp of most recent heartbeat indicating the batch prediction job
    # was making progress.
    member last_heartbeat_time : ::String, "lastHeartbeatTime"

    # The Amazon S3 location of your training file.
    member input_path : ::String, "inputPath"

    # The Amazon S3 location of your output file.
    member output_path : ::String, "outputPath"

    # The name of the event type.
    member event_type_name : ::String, "eventTypeName"

    # The name of the detector.
    member detector_name : ::String, "detectorName"

    # The detector version.
    member detector_version : ::String, "detectorVersion"

    # The ARN of the IAM role to use for this job request.
    member iam_role_arn : ::String, "iamRoleArn"

    # The ARN of batch prediction job.
    member arn : ::String, "arn"

    # The number of records processed by the batch prediction job.
    member processed_records_count : ::Int32, "processedRecordsCount"

    # The total number of records in the batch prediction job.
    member total_records_count : ::Int32, "totalRecordsCount"

    define_shape_methods
  end

  class CancelBatchImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of an in-progress batch import job to cancel.
    #
    # Amazon Fraud Detector will throw an error if the batch import job is
    # in `FAILED`, `CANCELED`, or `COMPLETED` state.
    member job_id : ::String, "jobId", required: true

    define_shape_methods
  end

  class CancelBatchImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CancelBatchPredictionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the batch prediction job to cancel.
    member job_id : ::String, "jobId", required: true

    define_shape_methods
  end

  class CancelBatchPredictionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception indicating there was a conflict during a delete operation.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateBatchImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the batch import job. The ID cannot be of a past job, unless
    # the job exists in `CREATE_FAILED` state.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The URI that points to the Amazon S3 location of your data file.
    member input_path : ::String, "inputPath", required: true

    # **Required.**
    # The URI that points to the Amazon S3 location for storing your
    # results.
    member output_path : ::String, "outputPath", required: true

    # **Required.**
    # The name of the event type.
    member event_type_name : ::String, "eventTypeName", required: true

    # **Required.**
    # The ARN of the IAM role created for Amazon S3 bucket that holds your
    # data file.
    #
    # The IAM role must have read permissions to your input S3 bucket and
    # write permissions to your output S3 bucket. For more information about
    # bucket permissions, see [User policy
    # examples](https://docs.aws.amazon.com/AmazonS3/latest/userguide/example-policies-s3.html)
    # in the *Amazon S3 User Guide*.
    member iam_role_arn : ::String, "iamRoleArn", required: true

    # A collection of key-value pairs associated with this request.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags"

    define_shape_methods
  end

  class CreateBatchImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateBatchPredictionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the batch prediction job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The Amazon S3 location of your training file.
    member input_path : ::String, "inputPath", required: true

    # **Required.**
    # The Amazon S3 location of your output file.
    member output_path : ::String, "outputPath", required: true

    # **Required.**
    # The name of the event type.
    member event_type_name : ::String, "eventTypeName", required: true

    # **Required.**
    # The name of the detector.
    member detector_name : ::String, "detectorName", required: true

    # The detector version.
    member detector_version : ::String, "detectorVersion"

    # **Required.**
    # The ARN of the IAM role to use for this job request.
    #
    # The IAM Role must have read permissions to your input S3 bucket and
    # write permissions to your output S3 bucket. For more information about
    # bucket permissions, see [User policy
    # examples](https://docs.aws.amazon.com/AmazonS3/latest/userguide/example-policies-s3.html)
    # in the *Amazon S3 User Guide*.
    member iam_role_arn : ::String, "iamRoleArn", required: true

    # A collection of key and value pairs.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags"

    define_shape_methods
  end

  class CreateBatchPredictionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateDetectorVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the detector under which you want to create a new version.
    member detector_id : ::String, "detectorId", required: true

    # The description of the detector version.
    member description : ::String, "description"

    # The Amazon Sagemaker model endpoints to include in the detector
    # version.
    member external_model_endpoints : ::Array(::String), "externalModelEndpoints"

    # **Required.**
    # The rules to include in the detector version.
    member rules : ::Array(AWS::FraudDetector::Rule), "rules", required: true

    # The model versions to include in the detector version.
    member model_versions : ::Array(AWS::FraudDetector::ModelVersion), "modelVersions"

    # The rule execution mode for the rules included in the detector
    # version.
    #
    # You can define and edit the rule mode at the detector version level,
    # when it is in draft status.
    #
    # If you specify `FIRST_MATCHED`, Amazon Fraud Detector evaluates rules
    # sequentially, first to last, stopping at the first matched rule.
    # Amazon Fraud dectector then provides the outcomes for that single
    # rule.
    #
    # If you specifiy `ALL_MATCHED`, Amazon Fraud Detector evaluates all
    # rules and returns the outcomes for all matched rules.
    #
    # The default behavior is `FIRST_MATCHED`.
    member rule_execution_mode : (AWS::FraudDetector::RuleExecutionMode | ::String), "ruleExecutionMode", converter: AWS::FraudDetector::Converters::RuleExecutionMode

    # A collection of key and value pairs.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags"

    define_shape_methods
  end

  class CreateDetectorVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for the created version's parent detector.
    member detector_id : ::String, "detectorId"

    # The ID for the created detector.
    member detector_version_id : ::String, "detectorVersionId"

    # The status of the detector version.
    member status : (AWS::FraudDetector::DetectorVersionStatus | ::String), "status", converter: AWS::FraudDetector::Converters::DetectorVersionStatus

    define_shape_methods
  end

  class CreateListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the list.
    member name : ::String, "name", required: true

    # The names of the elements, if providing. You can also create an empty
    # list and add elements later using the
    # [UpdateList](https://docs.aws.amazon.com/frauddetector/latest/api/API_Updatelist.html)
    # API.
    member elements : ::Array(::String), "elements"

    # The variable type of the list. You can only assign the variable type
    # with String data type. For more information, see [Variable
    # types](https://docs.aws.amazon.com/frauddetector/latest/ug/create-a-variable.html#variable-types).
    member variable_type : ::String, "variableType"

    # The description of the list.
    member description : ::String, "description"

    # A collection of the key and value pairs.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", elements="
      io << "[REDACTED]"
      io << ", variable_type="
      @variable_type.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The model ID.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # The model type.
    member model_type : (AWS::FraudDetector::ModelTypeEnum | ::String), "modelType", converter: AWS::FraudDetector::Converters::ModelTypeEnum, required: true

    # The model description.
    member description : ::String, "description"

    # **Required.**
    # The name of the event type.
    member event_type_name : ::String, "eventTypeName", required: true

    # A collection of key and value pairs.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags"

    define_shape_methods
  end

  class CreateModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateModelVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The model ID.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # The model type.
    member model_type : (AWS::FraudDetector::ModelTypeEnum | ::String), "modelType", converter: AWS::FraudDetector::Converters::ModelTypeEnum, required: true

    # **Required.**
    # The training data source location in Amazon S3.
    member training_data_source : (AWS::FraudDetector::TrainingDataSourceEnum | ::String), "trainingDataSource", converter: AWS::FraudDetector::Converters::TrainingDataSourceEnum, required: true

    # **Required.**
    # The training data schema.
    member training_data_schema : AWS::FraudDetector::TrainingDataSchema, "trainingDataSchema", required: true

    # Details of the external events data used for model version training.
    # Required if `trainingDataSource` is `EXTERNAL_EVENTS`.
    member external_events_detail : AWS::FraudDetector::ExternalEventsDetail, "externalEventsDetail"

    # Details of the ingested events data used for model version training.
    # Required if `trainingDataSource` is `INGESTED_EVENTS`.
    member ingested_events_detail : AWS::FraudDetector::IngestedEventsDetail, "ingestedEventsDetail"

    # A collection of key and value pairs.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags"

    define_shape_methods
  end

  class CreateModelVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The model ID.
    member model_id : ::String, "modelId"

    # The model type.
    member model_type : (AWS::FraudDetector::ModelTypeEnum | ::String), "modelType", converter: AWS::FraudDetector::Converters::ModelTypeEnum

    # The model version number of the model version created.
    member model_version_number : ::String, "modelVersionNumber"

    # The model version status.
    member status : ::String, "status"

    define_shape_methods
  end

  class CreateRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The rule ID.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The detector ID for the rule's parent detector.
    member detector_id : ::String, "detectorId", required: true

    # The rule description.
    member description : ::String, "description"

    # **Required.**
    # The rule expression.
    member expression : ::String, "expression", required: true

    # **Required.**
    # The language of the rule.
    member language : (AWS::FraudDetector::Language | ::String), "language", converter: AWS::FraudDetector::Converters::Language, required: true

    # **Required.**
    # The outcome or outcomes returned when the rule expression matches.
    member outcomes : ::Array(::String), "outcomes", required: true

    # A collection of key and value pairs.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rule_id="
      @rule_id.inspect(io)
      io << ", detector_id="
      @detector_id.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", expression="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ", outcomes="
      @outcomes.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The created rule.
    member rule : AWS::FraudDetector::Rule, "rule"

    define_shape_methods
  end

  class CreateVariableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the variable.
    member name : ::String, "name", required: true

    # **Required.**
    # The data type of the variable.
    member data_type : (AWS::FraudDetector::DataType | ::String), "dataType", converter: AWS::FraudDetector::Converters::DataType, required: true

    # **Required.**
    # The source of the data.
    member data_source : (AWS::FraudDetector::DataSource | ::String), "dataSource", converter: AWS::FraudDetector::Converters::DataSource, required: true

    # **Required.**
    # The default value for the variable when no value is received.
    member default_value : ::String, "defaultValue", required: true

    # The description.
    member description : ::String, "description"

    # The variable type. For more information see [Variable
    # types](https://docs.aws.amazon.com/frauddetector/latest/ug/create-a-variable.html#variable-types).
    #
    # Valid Values: `AUTH_CODE | AVS | BILLING_ADDRESS_L1 |
    # BILLING_ADDRESS_L2 | BILLING_CITY | BILLING_COUNTRY | BILLING_NAME |
    # BILLING_PHONE | BILLING_STATE | BILLING_ZIP | CARD_BIN | CATEGORICAL |
    # CURRENCY_CODE | EMAIL_ADDRESS | FINGERPRINT | FRAUD_LABEL |
    # FREE_FORM_TEXT | IP_ADDRESS | NUMERIC | ORDER_ID | PAYMENT_TYPE |
    # PHONE_NUMBER | PRICE | PRODUCT_CATEGORY | SHIPPING_ADDRESS_L1 |
    # SHIPPING_ADDRESS_L2 | SHIPPING_CITY | SHIPPING_COUNTRY | SHIPPING_NAME
    # | SHIPPING_PHONE | SHIPPING_STATE | SHIPPING_ZIP | USERAGENT`
    member variable_type : ::String, "variableType"

    # A collection of key and value pairs.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags"

    define_shape_methods
  end

  class CreateVariableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FraudDetector::DataSource, DataSource,
    {Event, "EVENT", ""},
    {ModelScore, "MODEL_SCORE", ""},
    {ExternalModelScore, "EXTERNAL_MODEL_SCORE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FraudDetector::DataType, DataType,
    {String, "STRING", ""},
    {Integer, "INTEGER", ""},
    {Float, "FLOAT", ""},
    {Boolean, "BOOLEAN", ""},
    {Datetime, "DATETIME", ""},
  )

  # The model training data validation metrics.
  class DataValidationMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The file-specific model training data validation messages.
    member file_level_messages : ::Array(AWS::FraudDetector::FileValidationMessage), "fileLevelMessages"

    # The field-specific model training validation messages.
    member field_level_messages : ::Array(AWS::FraudDetector::FieldValidationMessage), "fieldLevelMessages"

    define_shape_methods
  end

  class DeleteBatchImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the batch import job to delete.
    member job_id : ::String, "jobId", required: true

    define_shape_methods
  end

  class DeleteBatchImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteBatchPredictionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the batch prediction job to delete.
    member job_id : ::String, "jobId", required: true

    define_shape_methods
  end

  class DeleteBatchPredictionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDetectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the detector to delete.
    member detector_id : ::String, "detectorId", required: true

    define_shape_methods
  end

  class DeleteDetectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDetectorVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the parent detector for the detector version to delete.
    member detector_id : ::String, "detectorId", required: true

    # **Required.**
    # The ID of the detector version to delete.
    member detector_version_id : ::String, "detectorVersionId", required: true

    define_shape_methods
  end

  class DeleteDetectorVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteEntityTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the entity type to delete.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteEntityTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the event to delete.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The name of the event type.
    member event_type_name : ::String, "eventTypeName", required: true

    # Specifies whether or not to delete any predictions associated with the
    # event. If set to `True`,
    member delete_audit_history : ::Bool, "deleteAuditHistory"

    define_shape_methods
  end

  class DeleteEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteEventTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the event type to delete.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteEventTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteEventsByEventTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the event type.
    member event_type_name : ::String, "eventTypeName", required: true

    define_shape_methods
  end

  class DeleteEventsByEventTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of event type for which to delete the events.
    member event_type_name : ::String, "eventTypeName"

    # The status of the delete request.
    member events_deletion_status : ::String, "eventsDeletionStatus"

    define_shape_methods
  end

  class DeleteExternalModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The endpoint of the Amazon Sagemaker model to delete.
    member model_endpoint : ::String, "modelEndpoint", required: true

    define_shape_methods
  end

  class DeleteExternalModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLabelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the label to delete.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteLabelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the list to delete.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The model ID of the model to delete.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # The model type of the model to delete.
    member model_type : (AWS::FraudDetector::ModelTypeEnum | ::String), "modelType", converter: AWS::FraudDetector::Converters::ModelTypeEnum, required: true

    define_shape_methods
  end

  class DeleteModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteModelVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The model ID of the model version to delete.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # The model type of the model version to delete.
    member model_type : (AWS::FraudDetector::ModelTypeEnum | ::String), "modelType", converter: AWS::FraudDetector::Converters::ModelTypeEnum, required: true

    # **Required.**
    # The model version number of the model version to delete.
    member model_version_number : ::String, "modelVersionNumber", required: true

    define_shape_methods
  end

  class DeleteModelVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteOutcomeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the outcome to delete.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteOutcomeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member rule : AWS::FraudDetector::Rule, "rule", required: true

    define_shape_methods
  end

  class DeleteRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteVariableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the variable to delete.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteVariableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeDetectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detector ID.
    member detector_id : ::String, "detectorId", required: true

    # The next token from the previous response.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return for the request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeDetectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detector ID.
    member detector_id : ::String, "detectorId"

    # The status and description for each detector version.
    member detector_version_summaries : ::Array(AWS::FraudDetector::DetectorVersionSummary), "detectorVersionSummaries"

    # The next token to be used for subsequent requests.
    member next_token : ::String, "nextToken"

    # The detector ARN.
    member arn : ::String, "arn"

    define_shape_methods
  end

  class DescribeModelVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The model ID.
    member model_id : ::String, "modelId"

    # The model version number.
    member model_version_number : ::String, "modelVersionNumber"

    # The model type.
    member model_type : (AWS::FraudDetector::ModelTypeEnum | ::String), "modelType", converter: AWS::FraudDetector::Converters::ModelTypeEnum

    # The next token from the previous results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeModelVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The model version details.
    member model_version_details : ::Array(AWS::FraudDetector::ModelVersionDetail), "modelVersionDetails"

    # The next token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The detector.
  class Detector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detector ID.
    member detector_id : ::String, "detectorId"

    # The detector description.
    member description : ::String, "description"

    # The name of the event type.
    member event_type_name : ::String, "eventTypeName"

    # Timestamp of when the detector was last updated.
    member last_updated_time : ::String, "lastUpdatedTime"

    # Timestamp of when the detector was created.
    member created_time : ::String, "createdTime"

    # The detector ARN.
    member arn : ::String, "arn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FraudDetector::DetectorVersionStatus, DetectorVersionStatus,
    {Draft, "DRAFT", ""},
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # The summary of the detector version.
  class DetectorVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detector version ID.
    member detector_version_id : ::String, "detectorVersionId"

    # The detector version status.
    member status : (AWS::FraudDetector::DetectorVersionStatus | ::String), "status", converter: AWS::FraudDetector::Converters::DetectorVersionStatus

    # The detector version description.
    member description : ::String, "description"

    # Timestamp of when the detector version was last updated.
    member last_updated_time : ::String, "lastUpdatedTime"

    define_shape_methods
  end

  # The entity details.
  class Entity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The entity type.
    member entity_type : ::String, "entityType", required: true

    # **Required.**
    # The entity ID. If you do not know the `entityId`, you can pass
    # `unknown`, which is areserved string literal.
    member entity_id : ::String, "entityId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entity_type="
      io << "[REDACTED]"
      io << ", entity_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The entity type details.
  class EntityType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The entity type name.
    member name : ::String, "name"

    # The entity type description.
    member description : ::String, "description"

    # Timestamp of when the entity type was last updated.
    member last_updated_time : ::String, "lastUpdatedTime"

    # Timestamp of when the entity type was created.
    member created_time : ::String, "createdTime"

    # The entity type ARN.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # The details of the external (Amazon Sagemaker) model evaluated for
  # generating predictions.
  class EvaluatedExternalModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint of the external (Amazon Sagemaker) model.
    member model_endpoint : ::String, "modelEndpoint"

    # Indicates whether event variables were used to generate predictions.
    member use_event_variables : ::Bool, "useEventVariables"

    # Input variables use for generating predictions.
    member input_variables : ::Hash(::String, ::String), "inputVariables"

    # Output variables.
    member output_variables : ::Hash(::String, ::String), "outputVariables"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " model_endpoint="
      @model_endpoint.inspect(io)
      io << ", use_event_variables="
      @use_event_variables.inspect(io)
      io << ", input_variables="
      io << "[REDACTED]"
      io << ", output_variables="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The model version evaluated for generating prediction.
  class EvaluatedModelVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The model ID.
    member model_id : ::String, "modelId"

    # The model version.
    member model_version : ::String, "modelVersion"

    # The model type.
    #
    # Valid values: `ONLINE_FRAUD_INSIGHTS` | `TRANSACTION_FRAUD_INSIGHTS`
    member model_type : ::String, "modelType"

    # Evaluations generated for the model version.
    member evaluations : ::Array(AWS::FraudDetector::ModelVersionEvaluation), "evaluations"

    define_shape_methods
  end

  # The details of the rule used for evaluating variable values.
  class EvaluatedRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rule ID.
    member rule_id : ::String, "ruleId"

    # The rule version.
    member rule_version : ::String, "ruleVersion"

    # The rule expression.
    member expression : ::String, "expression"

    # The rule expression value.
    member expression_with_values : ::String, "expressionWithValues"

    # The rule outcome.
    member outcomes : ::Array(::String), "outcomes"

    # Indicates whether the rule was evaluated.
    member evaluated : ::Bool, "evaluated"

    # Indicates whether the rule matched.
    member matched : ::Bool, "matched"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rule_id="
      @rule_id.inspect(io)
      io << ", rule_version="
      @rule_version.inspect(io)
      io << ", expression="
      io << "[REDACTED]"
      io << ", expression_with_values="
      io << "[REDACTED]"
      io << ", outcomes="
      @outcomes.inspect(io)
      io << ", evaluated="
      @evaluated.inspect(io)
      io << ", matched="
      @matched.inspect(io)
      io << ">"
    end
  end

  # The event details.
  class Event
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event ID.
    member event_id : ::String, "eventId"

    # The event type.
    member event_type_name : ::String, "eventTypeName"

    # The timestamp that defines when the event under evaluation occurred.
    # The timestamp must be specified using ISO 8601 standard in UTC.
    member event_timestamp : ::String, "eventTimestamp"

    # Names of the event type's variables you defined in Amazon Fraud
    # Detector to represent data elements and their corresponding values for
    # the event you are sending for evaluation.
    member event_variables : ::Hash(::String, ::String), "eventVariables"

    # The label associated with the event.
    member current_label : ::String, "currentLabel"

    # The timestamp associated with the label to update. The timestamp must
    # be specified using ISO 8601 standard in UTC.
    member label_timestamp : ::String, "labelTimestamp"

    # The event entities.
    member entities : ::Array(AWS::FraudDetector::Entity), "entities"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_id="
      @event_id.inspect(io)
      io << ", event_type_name="
      @event_type_name.inspect(io)
      io << ", event_timestamp="
      @event_timestamp.inspect(io)
      io << ", event_variables="
      io << "[REDACTED]"
      io << ", current_label="
      @current_label.inspect(io)
      io << ", label_timestamp="
      @label_timestamp.inspect(io)
      io << ", entities="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::FraudDetector::EventIngestion, EventIngestion,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The event orchestration status.
  class EventOrchestration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies if event orchestration is enabled through Amazon
    # EventBridge.
    member event_bridge_enabled : ::Bool, "eventBridgeEnabled", required: true

    define_shape_methods
  end

  # Information about the summary of an event prediction.
  class EventPredictionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event ID.
    member event_id : ::String, "eventId"

    # The event type.
    member event_type_name : ::String, "eventTypeName"

    # The timestamp of the event.
    member event_timestamp : ::String, "eventTimestamp"

    # The timestamp when the prediction was generated.
    member prediction_timestamp : ::String, "predictionTimestamp"

    # The detector ID.
    member detector_id : ::String, "detectorId"

    # The detector version ID.
    member detector_version_id : ::String, "detectorVersionId"

    define_shape_methods
  end

  # The event type details.
  class EventType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event type name.
    member name : ::String, "name"

    # The event type description.
    member description : ::String, "description"

    # The event type event variables.
    member event_variables : ::Array(::String), "eventVariables"

    # The event type labels.
    member labels : ::Array(::String), "labels"

    # The event type entity types.
    member entity_types : ::Array(::String), "entityTypes"

    # If `Enabled`, Amazon Fraud Detector stores event data when you
    # generate a prediction and uses that data to update calculated
    # variables in near real-time. Amazon Fraud Detector uses this data,
    # known as `INGESTED_EVENTS`, to train your model and improve fraud
    # predictions.
    member event_ingestion : (AWS::FraudDetector::EventIngestion | ::String), "eventIngestion", converter: AWS::FraudDetector::Converters::EventIngestion

    # Data about the stored events.
    member ingested_event_statistics : AWS::FraudDetector::IngestedEventStatistics, "ingestedEventStatistics"

    # Timestamp of when the event type was last updated.
    member last_updated_time : ::String, "lastUpdatedTime"

    # Timestamp of when the event type was created.
    member created_time : ::String, "createdTime"

    # The entity type ARN.
    member arn : ::String, "arn"

    # The event orchestration status.
    member event_orchestration : AWS::FraudDetector::EventOrchestration, "eventOrchestration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", event_variables="
      io << "[REDACTED]"
      io << ", labels="
      io << "[REDACTED]"
      io << ", entity_types="
      io << "[REDACTED]"
      io << ", event_ingestion="
      io << "[REDACTED]"
      io << ", ingested_event_statistics="
      io << "[REDACTED]"
      io << ", last_updated_time="
      io << "[REDACTED]"
      io << ", created_time="
      io << "[REDACTED]"
      io << ", arn="
      io << "[REDACTED]"
      io << ", event_orchestration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about the summary of an event variable that was evaluated
  # for generating prediction.
  class EventVariableSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event variable name.
    member name : ::String, "name"

    # The value of the event variable.
    member value : ::String, "value"

    # The event variable source.
    member source : ::String, "source"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", value="
      io << "[REDACTED]"
      io << ", source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details for the external events data used for model version training.
  class ExternalEventsDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon S3 bucket location for the data.
    member data_location : ::String, "dataLocation", required: true

    # **Required.**
    # The ARN of the role that provides Amazon Fraud Detector access to the
    # data location.
    member data_access_role_arn : ::String, "dataAccessRoleArn", required: true

    define_shape_methods
  end

  # The Amazon SageMaker model.
  class ExternalModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon SageMaker model endpoints.
    member model_endpoint : ::String, "modelEndpoint"

    # The source of the model.
    member model_source : (AWS::FraudDetector::ModelSource | ::String), "modelSource", converter: AWS::FraudDetector::Converters::ModelSource

    # The role used to invoke the model.
    member invoke_model_endpoint_role_arn : ::String, "invokeModelEndpointRoleArn"

    # The input configuration.
    member input_configuration : AWS::FraudDetector::ModelInputConfiguration, "inputConfiguration"

    # The output configuration.
    member output_configuration : AWS::FraudDetector::ModelOutputConfiguration, "outputConfiguration"

    # The Amazon Fraud Detector status for the external model endpoint
    member model_endpoint_status : (AWS::FraudDetector::ModelEndpointStatus | ::String), "modelEndpointStatus", converter: AWS::FraudDetector::Converters::ModelEndpointStatus

    # Timestamp of when the model was last updated.
    member last_updated_time : ::String, "lastUpdatedTime"

    # Timestamp of when the model was last created.
    member created_time : ::String, "createdTime"

    # The model ARN.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # The fraud prediction scores from Amazon SageMaker model.
  class ExternalModelOutputs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon SageMaker model.
    member external_model : AWS::FraudDetector::ExternalModelSummary, "externalModel"

    # The fraud prediction scores from Amazon SageMaker model.
    member outputs : ::Hash(::String, ::String), "outputs"

    define_shape_methods
  end

  # The Amazon SageMaker model.
  class ExternalModelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint of the Amazon SageMaker model.
    member model_endpoint : ::String, "modelEndpoint"

    # The source of the model.
    member model_source : (AWS::FraudDetector::ModelSource | ::String), "modelSource", converter: AWS::FraudDetector::Converters::ModelSource

    define_shape_methods
  end

  # The message details.
  class FieldValidationMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The field name.
    member field_name : ::String, "fieldName"

    # The message ID.
    member identifier : ::String, "identifier"

    # The message title.
    member title : ::String, "title"

    # The message content.
    member content : ::String, "content"

    # The message type.
    member type_ : ::String, "type"

    define_shape_methods
  end

  # The message details.
  class FileValidationMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message title.
    member title : ::String, "title"

    # The message content.
    member content : ::String, "content"

    # The message type.
    member type_ : ::String, "type"

    define_shape_methods
  end

  # A conditional statement for filtering a list of past predictions.
  class FilterCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A statement containing a resource property and a value to specify
    # filter condition.
    member value : ::String, "value"

    define_shape_methods
  end

  class GetBatchImportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the batch import job to get.
    member job_id : ::String, "jobId"

    # The maximum number of objects to return for request.
    member max_results : ::Int32, "maxResults"

    # The next token from the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetBatchImportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array containing the details of each batch import job.
    member batch_imports : ::Array(AWS::FraudDetector::BatchImport), "batchImports"

    # The next token for the subsequent resquest.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetBatchPredictionJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The batch prediction job for which to get the details.
    member job_id : ::String, "jobId"

    # The maximum number of objects to return for the request.
    member max_results : ::Int32, "maxResults"

    # The next token from the previous request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetBatchPredictionJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array containing the details of each batch prediction job.
    member batch_predictions : ::Array(AWS::FraudDetector::BatchPrediction), "batchPredictions"

    # The next token for the subsequent request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetDeleteEventsByEventTypeStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of event type for which to get the deletion status.
    member event_type_name : ::String, "eventTypeName", required: true

    define_shape_methods
  end

  class GetDeleteEventsByEventTypeStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event type name.
    member event_type_name : ::String, "eventTypeName"

    # The deletion status.
    member events_deletion_status : (AWS::FraudDetector::AsyncJobStatus | ::String), "eventsDeletionStatus", converter: AWS::FraudDetector::Converters::AsyncJobStatus

    define_shape_methods
  end

  class GetDetectorVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detector ID.
    member detector_id : ::String, "detectorId", required: true

    # **Required.**
    # The detector version ID.
    member detector_version_id : ::String, "detectorVersionId", required: true

    define_shape_methods
  end

  class GetDetectorVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detector ID.
    member detector_id : ::String, "detectorId"

    # The detector version ID.
    member detector_version_id : ::String, "detectorVersionId"

    # The detector version description.
    member description : ::String, "description"

    # The Amazon SageMaker model endpoints included in the detector version.
    member external_model_endpoints : ::Array(::String), "externalModelEndpoints"

    # The model versions included in the detector version.
    member model_versions : ::Array(AWS::FraudDetector::ModelVersion), "modelVersions"

    # The rules included in the detector version.
    member rules : ::Array(AWS::FraudDetector::Rule), "rules"

    # The status of the detector version.
    member status : (AWS::FraudDetector::DetectorVersionStatus | ::String), "status", converter: AWS::FraudDetector::Converters::DetectorVersionStatus

    # The timestamp when the detector version was last updated.
    member last_updated_time : ::String, "lastUpdatedTime"

    # The timestamp when the detector version was created.
    member created_time : ::String, "createdTime"

    # The execution mode of the rule in the dectector
    #
    # `FIRST_MATCHED` indicates that Amazon Fraud Detector evaluates rules
    # sequentially, first to last, stopping at the first matched rule.
    # Amazon Fraud dectector then provides the outcomes for that single
    # rule.
    #
    # `ALL_MATCHED` indicates that Amazon Fraud Detector evaluates all rules
    # and returns the outcomes for all matched rules. You can define and
    # edit the rule mode at the detector version level, when it is in draft
    # status.
    member rule_execution_mode : (AWS::FraudDetector::RuleExecutionMode | ::String), "ruleExecutionMode", converter: AWS::FraudDetector::Converters::RuleExecutionMode

    # The detector version ARN.
    member arn : ::String, "arn"

    define_shape_methods
  end

  class GetDetectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detector ID.
    member detector_id : ::String, "detectorId"

    # The next token for the subsequent request.
    member next_token : ::String, "nextToken"

    # The maximum number of objects to return for the request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetDetectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detectors.
    member detectors : ::Array(AWS::FraudDetector::Detector), "detectors"

    # The next page token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetEntityTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name.
    member name : ::String, "name"

    # The next token for the subsequent request.
    member next_token : ::String, "nextToken"

    # The maximum number of objects to return for the request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetEntityTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of entity types.
    member entity_types : ::Array(AWS::FraudDetector::EntityType), "entityTypes"

    # The next page token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetEventPredictionMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The event ID.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The event type associated with the detector specified for the
    # prediction.
    member event_type_name : ::String, "eventTypeName", required: true

    # **Required.**
    # The detector ID.
    member detector_id : ::String, "detectorId", required: true

    # **Required.**
    # The detector version ID.
    member detector_version_id : ::String, "detectorVersionId", required: true

    # **Required.**
    # The timestamp that defines when the prediction was generated. The
    # timestamp must be specified using ISO 8601 standard in UTC.
    #
    # We recommend calling
    # [ListEventPredictions](https://docs.aws.amazon.com/frauddetector/latest/api/API_ListEventPredictions.html)
    # first, and using the `predictionTimestamp` value in the response to
    # provide an accurate prediction timestamp value.
    member prediction_timestamp : ::String, "predictionTimestamp", required: true

    define_shape_methods
  end

  class GetEventPredictionMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event ID.
    member event_id : ::String, "eventId"

    # The event type associated with the detector specified for this
    # prediction.
    member event_type_name : ::String, "eventTypeName"

    # The entity ID.
    member entity_id : ::String, "entityId"

    # The entity type.
    member entity_type : ::String, "entityType"

    # The timestamp for when the prediction was generated for the associated
    # event ID.
    member event_timestamp : ::String, "eventTimestamp"

    # The detector ID.
    member detector_id : ::String, "detectorId"

    # The detector version ID.
    member detector_version_id : ::String, "detectorVersionId"

    # The status of the detector version.
    member detector_version_status : ::String, "detectorVersionStatus"

    # A list of event variables that influenced the prediction scores.
    member event_variables : ::Array(AWS::FraudDetector::EventVariableSummary), "eventVariables"

    # List of rules associated with the detector version that were used for
    # evaluating variable values.
    member rules : ::Array(AWS::FraudDetector::EvaluatedRule), "rules"

    # The execution mode of the rule used for evaluating variable values.
    member rule_execution_mode : (AWS::FraudDetector::RuleExecutionMode | ::String), "ruleExecutionMode", converter: AWS::FraudDetector::Converters::RuleExecutionMode

    # The outcomes of the matched rule, based on the rule execution mode.
    member outcomes : ::Array(::String), "outcomes"

    # Model versions that were evaluated for generating predictions.
    member evaluated_model_versions : ::Array(AWS::FraudDetector::EvaluatedModelVersion), "evaluatedModelVersions"

    # External (Amazon SageMaker) models that were evaluated for generating
    # predictions.
    member evaluated_external_models : ::Array(AWS::FraudDetector::EvaluatedExternalModel), "evaluatedExternalModels"

    # The timestamp that defines when the prediction was generated.
    member prediction_timestamp : ::String, "predictionTimestamp"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_id="
      @event_id.inspect(io)
      io << ", event_type_name="
      @event_type_name.inspect(io)
      io << ", entity_id="
      @entity_id.inspect(io)
      io << ", entity_type="
      @entity_type.inspect(io)
      io << ", event_timestamp="
      @event_timestamp.inspect(io)
      io << ", detector_id="
      @detector_id.inspect(io)
      io << ", detector_version_id="
      @detector_version_id.inspect(io)
      io << ", detector_version_status="
      @detector_version_status.inspect(io)
      io << ", event_variables="
      io << "[REDACTED]"
      io << ", rules="
      io << "[REDACTED]"
      io << ", rule_execution_mode="
      @rule_execution_mode.inspect(io)
      io << ", outcomes="
      @outcomes.inspect(io)
      io << ", evaluated_model_versions="
      @evaluated_model_versions.inspect(io)
      io << ", evaluated_external_models="
      io << "[REDACTED]"
      io << ", prediction_timestamp="
      @prediction_timestamp.inspect(io)
      io << ">"
    end
  end

  class GetEventPredictionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detector ID.
    member detector_id : ::String, "detectorId", required: true

    # The detector version ID.
    member detector_version_id : ::String, "detectorVersionId"

    # **Required.**
    # The unique ID used to identify the event.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The event type associated with the detector specified for the
    # prediction.
    member event_type_name : ::String, "eventTypeName", required: true

    # **Required.**
    # The entity type (associated with the detector's event type) and
    # specific entity ID representing who performed the event. If an entity
    # id is not available, use "UNKNOWN."
    member entities : ::Array(AWS::FraudDetector::Entity), "entities", required: true

    # **Required.**
    # Timestamp that defines when the event under evaluation occurred. The
    # timestamp must be specified using ISO 8601 standard in UTC.
    member event_timestamp : ::String, "eventTimestamp", required: true

    # **Required.**
    # Names of the event type's variables you defined in Amazon Fraud
    # Detector to represent data elements and their corresponding values for
    # the event you are sending for evaluation.
    #
    # **Important:**
    #
    # You must provide at least one eventVariable
    #
    # To ensure most accurate fraud prediction and to simplify your data
    # preparation, Amazon Fraud Detector will replace all missing variables
    # or values as follows:
    #
    # **For Amazon Fraud Detector trained models:**
    #
    # If a null value is provided explicitly for a variable or if a variable
    # is missing, model will replace the null value or the missing variable
    # (no variable name in the eventVariables map) with calculated default
    # mean/medians for numeric variables and with special values for
    # categorical variables.
    #
    # **For imported SageMaker models:**
    #
    # If a null value is provided explicitly for a variable, the model and
    # rules will use “null” as the value. If a variable is not provided
    # (no variable name in the eventVariables map), model and rules will use
    # the default value that is provided for the variable.
    member event_variables : ::Hash(::String, ::String), "eventVariables", required: true

    # The Amazon SageMaker model endpoint input data blobs.
    member external_model_endpoint_data_blobs : ::Hash(::String, AWS::FraudDetector::ModelEndpointDataBlob), "externalModelEndpointDataBlobs"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " detector_id="
      @detector_id.inspect(io)
      io << ", detector_version_id="
      @detector_version_id.inspect(io)
      io << ", event_id="
      @event_id.inspect(io)
      io << ", event_type_name="
      @event_type_name.inspect(io)
      io << ", entities="
      io << "[REDACTED]"
      io << ", event_timestamp="
      @event_timestamp.inspect(io)
      io << ", event_variables="
      io << "[REDACTED]"
      io << ", external_model_endpoint_data_blobs="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetEventPredictionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The model scores. Amazon Fraud Detector generates model scores between
    # 0 and 1000, where 0 is low fraud risk and 1000 is high fraud risk.
    # Model scores are directly related to the false positive rate (FPR).
    # For example, a score of 600 corresponds to an estimated 10% false
    # positive rate whereas a score of 900 corresponds to an estimated 2%
    # false positive rate.
    member model_scores : ::Array(AWS::FraudDetector::ModelScores), "modelScores"

    # The results from the rules.
    member rule_results : ::Array(AWS::FraudDetector::RuleResult), "ruleResults"

    # The model scores for Amazon SageMaker models.
    member external_model_outputs : ::Array(AWS::FraudDetector::ExternalModelOutputs), "externalModelOutputs"

    define_shape_methods
  end

  class GetEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the event to retrieve.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The event type of the event to retrieve.
    member event_type_name : ::String, "eventTypeName", required: true

    define_shape_methods
  end

  class GetEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the event.
    member event : AWS::FraudDetector::Event, "event"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetEventTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name.
    member name : ::String, "name"

    # The next token for the subsequent request.
    member next_token : ::String, "nextToken"

    # The maximum number of objects to return for the request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetEventTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of event types.
    member event_types : ::Array(AWS::FraudDetector::EventType), "eventTypes"

    # The next page token.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_types="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class GetExternalModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon SageMaker model endpoint.
    member model_endpoint : ::String, "modelEndpoint"

    # The next page token for the request.
    member next_token : ::String, "nextToken"

    # The maximum number of objects to return for the request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetExternalModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Gets the Amazon SageMaker models.
    member external_models : ::Array(AWS::FraudDetector::ExternalModel), "externalModels"

    # The next page token to be used in subsequent requests.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetKMSEncryptionKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The KMS encryption key.
    member kms_key : AWS::FraudDetector::KMSKey, "kmsKey"

    define_shape_methods
  end

  class GetLabelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the label or labels to get.
    member name : ::String, "name"

    # The next token for the subsequent request.
    member next_token : ::String, "nextToken"

    # The maximum number of objects to return for the request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetLabelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of labels.
    member labels : ::Array(AWS::FraudDetector::Label), "labels"

    # The next page token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetListElementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the list.
    member name : ::String, "name", required: true

    # The next token for the subsequent request.
    member next_token : ::String, "nextToken"

    # The maximum number of objects to return for the request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetListElementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list elements.
    member elements : ::Array(::String), "elements"

    # The next page token.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " elements="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class GetListsMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the list.
    member name : ::String, "name"

    # The next token for the subsequent request.
    member next_token : ::String, "nextToken"

    # The maximum number of objects to return for the request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetListsMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metadata of the specified list or all lists under the account.
    member lists : ::Array(AWS::FraudDetector::AllowDenyList), "lists"

    # The next page token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetModelVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The model ID.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # The model type.
    member model_type : (AWS::FraudDetector::ModelTypeEnum | ::String), "modelType", converter: AWS::FraudDetector::Converters::ModelTypeEnum, required: true

    # **Required.**
    # The model version number.
    member model_version_number : ::String, "modelVersionNumber", required: true

    define_shape_methods
  end

  class GetModelVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The model ID.
    member model_id : ::String, "modelId"

    # The model type.
    member model_type : (AWS::FraudDetector::ModelTypeEnum | ::String), "modelType", converter: AWS::FraudDetector::Converters::ModelTypeEnum

    # The model version number.
    member model_version_number : ::String, "modelVersionNumber"

    # The training data source.
    member training_data_source : (AWS::FraudDetector::TrainingDataSourceEnum | ::String), "trainingDataSource", converter: AWS::FraudDetector::Converters::TrainingDataSourceEnum

    # The training data schema.
    member training_data_schema : AWS::FraudDetector::TrainingDataSchema, "trainingDataSchema"

    # The details of the external events data used for training the model
    # version. This will be populated if the `trainingDataSource` is
    # `EXTERNAL_EVENTS`
    member external_events_detail : AWS::FraudDetector::ExternalEventsDetail, "externalEventsDetail"

    # The details of the ingested events data used for training the model
    # version. This will be populated if the `trainingDataSource` is
    # `INGESTED_EVENTS`.
    member ingested_events_detail : AWS::FraudDetector::IngestedEventsDetail, "ingestedEventsDetail"

    # The model version status.
    #
    # Possible values are:
    #
    # - `TRAINING_IN_PROGRESS`
    # - `TRAINING_COMPLETE`
    # - `ACTIVATE_REQUESTED`
    # - `ACTIVATE_IN_PROGRESS`
    # - `ACTIVE`
    # - `INACTIVATE_REQUESTED`
    # - `INACTIVATE_IN_PROGRESS`
    # - `INACTIVE`
    # - `ERROR`
    member status : ::String, "status"

    # The model version ARN.
    member arn : ::String, "arn"

    define_shape_methods
  end

  class GetModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The model ID.
    member model_id : ::String, "modelId"

    # The model type.
    member model_type : (AWS::FraudDetector::ModelTypeEnum | ::String), "modelType", converter: AWS::FraudDetector::Converters::ModelTypeEnum

    # The next token for the subsequent request.
    member next_token : ::String, "nextToken"

    # The maximum number of objects to return for the request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The next page token to be used in subsequent requests.
    member next_token : ::String, "nextToken"

    # The array of models.
    member models : ::Array(AWS::FraudDetector::Model), "models"

    define_shape_methods
  end

  class GetOutcomesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the outcome or outcomes to get.
    member name : ::String, "name"

    # The next page token for the request.
    member next_token : ::String, "nextToken"

    # The maximum number of objects to return for the request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetOutcomesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The outcomes.
    member outcomes : ::Array(AWS::FraudDetector::Outcome), "outcomes"

    # The next page token for subsequent requests.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rule ID.
    member rule_id : ::String, "ruleId"

    # **Required.**
    # The detector ID.
    member detector_id : ::String, "detectorId", required: true

    # The rule version.
    member rule_version : ::String, "ruleVersion"

    # The next page token.
    member next_token : ::String, "nextToken"

    # The maximum number of rules to return for the request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the requested rule.
    member rule_details : ::Array(AWS::FraudDetector::RuleDetail), "ruleDetails"

    # The next page token to be used in subsequent requests.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rule_details="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class GetVariablesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the variable.
    member name : ::String, "name"

    # The next page token of the get variable request.
    member next_token : ::String, "nextToken"

    # The max size per page determined for the get variable request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetVariablesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of the variables returned.
    member variables : ::Array(AWS::FraudDetector::Variable), "variables"

    # The next page token to be used in subsequent requests.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Data about the stored events.
  class IngestedEventStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of stored events.
    member number_of_events : ::Int64, "numberOfEvents"

    # The total size of the stored events.
    member event_data_size_in_bytes : ::Int64, "eventDataSizeInBytes"

    # The oldest stored event.
    member least_recent_event : ::String, "leastRecentEvent"

    # The newest stored event.
    member most_recent_event : ::String, "mostRecentEvent"

    # Timestamp of when the stored event was last updated.
    member last_updated_time : ::String, "lastUpdatedTime"

    define_shape_methods
  end

  # The details of the ingested event.
  class IngestedEventsDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start and stop time of the ingested events.
    member ingested_events_time_window : AWS::FraudDetector::IngestedEventsTimeWindow, "ingestedEventsTimeWindow", required: true

    define_shape_methods
  end

  # The start and stop time of the ingested events.
  class IngestedEventsTimeWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Timestamp of the first ingensted event.
    member start_time : ::String, "startTime", required: true

    # **Required.**
    # Timestamp of the final ingested event.
    member end_time : ::String, "endTime", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception indicating an internal server error.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # The KMS key details.
  class KMSKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The encryption key ARN.
    member kms_encryption_key_arn : ::String, "kmsEncryptionKeyArn"

    define_shape_methods
  end

  # The label details.
  class Label
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The label name.
    member name : ::String, "name"

    # The label description.
    member description : ::String, "description"

    # Timestamp of when the label was last updated.
    member last_updated_time : ::String, "lastUpdatedTime"

    # Timestamp of when the event type was created.
    member created_time : ::String, "createdTime"

    # The label ARN.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # The label schema.
  class LabelSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The label mapper maps the Amazon Fraud Detector supported model
    # classification labels (`FRAUD`, `LEGIT`) to the appropriate event type
    # labels. For example, if "`FRAUD`" and "`LEGIT`" are Amazon Fraud
    # Detector supported labels, this mapper could be: `{"FRAUD" => ["0"]`,
    # `"LEGIT" => ["1"]}` or `{"FRAUD" => ["false"]`, `"LEGIT" => ["true"]}`
    # or `{"FRAUD" => ["fraud", "abuse"]`, `"LEGIT" => ["legit", "safe"]}`.
    # The value part of the mapper is a list, because you may have multiple
    # label variants from your event type for a single Amazon Fraud Detector
    # label.
    member label_mapper : ::Hash(::String, ::Array(::String)), "labelMapper"

    # The action to take for unlabeled events.
    #
    # - Use `IGNORE` if you want the unlabeled events to be ignored. This is
    #   recommended when the majority of the events in the dataset are
    #   labeled.
    # - Use `FRAUD` if you want to categorize all unlabeled events as
    #   “Fraud”. This is recommended when most of the events in your
    #   dataset are fraudulent.
    # - Use `LEGIT` if you want to categorize all unlabeled events as
    #   “Legit”. This is recommended when most of the events in your
    #   dataset are legitimate.
    # - Use `AUTO` if you want Amazon Fraud Detector to decide how to use
    #   the unlabeled data. This is recommended when there is significant
    #   unlabeled events in the dataset.
    #
    # By default, Amazon Fraud Detector ignores the unlabeled data.
    member unlabeled_events_treatment : (AWS::FraudDetector::UnlabeledEventsTreatment | ::String), "unlabeledEventsTreatment", converter: AWS::FraudDetector::Converters::UnlabeledEventsTreatment

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FraudDetector::Language, Language,
    {Detectorpl, "DETECTORPL", ""},
  )

  class ListEventPredictionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event ID.
    member event_id : AWS::FraudDetector::FilterCondition, "eventId"

    # The event type associated with the detector.
    member event_type : AWS::FraudDetector::FilterCondition, "eventType"

    # The detector ID.
    member detector_id : AWS::FraudDetector::FilterCondition, "detectorId"

    # The detector version ID.
    member detector_version_id : AWS::FraudDetector::FilterCondition, "detectorVersionId"

    # The time period for when the predictions were generated.
    member prediction_time_range : AWS::FraudDetector::PredictionTimeRange, "predictionTimeRange"

    # Identifies the next page of results to return. Use the token to make
    # the call again to retrieve the next page. Keep all other arguments
    # unchanged. Each pagination token expires after 24 hours.
    member next_token : ::String, "nextToken"

    # The maximum number of predictions to return for the request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListEventPredictionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The summary of the past predictions.
    member event_prediction_summaries : ::Array(AWS::FraudDetector::EventPredictionSummary), "eventPredictionSummaries"

    # Identifies the next page of results to return. Use the token to make
    # the call again to retrieve the next page. Keep all other arguments
    # unchanged. Each pagination token expires after 24 hours.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the resource whose tags you want to list.
    member resource_arn : ::String, "resourceARN", required: true

    # The next token from the previous results.
    member next_token : ::String, "nextToken"

    # The maximum number of objects to return for the request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of key and value pairs.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags"

    # The next token for subsequent requests.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FraudDetector::ListUpdateMode, ListUpdateMode,
    {Replace, "REPLACE", ""},
    {Append, "APPEND", ""},
    {Remove, "REMOVE", ""},
  )

  # The log odds metric details.
  class LogOddsMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the variable.
    member variable_name : ::String, "variableName", required: true

    # **Required.**
    # The type of variable.
    member variable_type : ::String, "variableType", required: true

    # **Required.**
    # The relative importance of the variable. For more information, see
    # [Model variable
    # importance](https://docs.aws.amazon.com/frauddetector/latest/ug/model-variable-importance.html).
    member variable_importance : ::Float32, "variableImportance", converter: AWS::JSON::Float32Converter, required: true

    define_shape_methods
  end

  # Model performance metrics data points.
  class MetricDataPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The false positive rate. This is the percentage of total legitimate
    # events that are incorrectly predicted as fraud.
    member fpr : ::Float32, "fpr", converter: AWS::JSON::Float32Converter

    # The percentage of fraud events correctly predicted as fraudulent as
    # compared to all events predicted as fraudulent.
    member precision : ::Float32, "precision", converter: AWS::JSON::Float32Converter

    # The true positive rate. This is the percentage of total fraud the
    # model detects. Also known as capture rate.
    member tpr : ::Float32, "tpr", converter: AWS::JSON::Float32Converter

    # The model threshold that specifies an acceptable fraud capture rate.
    # For example, a threshold of 500 means any model score 500 or above is
    # labeled as fraud.
    member threshold : ::Float32, "threshold", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # The model.
  class Model
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The model ID.
    member model_id : ::String, "modelId"

    # The model type.
    member model_type : (AWS::FraudDetector::ModelTypeEnum | ::String), "modelType", converter: AWS::FraudDetector::Converters::ModelTypeEnum

    # The model description.
    member description : ::String, "description"

    # The name of the event type.
    member event_type_name : ::String, "eventTypeName"

    # Timestamp of when the model was created.
    member created_time : ::String, "createdTime"

    # Timestamp of last time the model was updated.
    member last_updated_time : ::String, "lastUpdatedTime"

    # The ARN of the model.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # A pre-formed Amazon SageMaker model input you can include if your
  # detector version includes an imported Amazon SageMaker model endpoint
  # with pass-through input configuration.
  class ModelEndpointDataBlob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The byte buffer of the Amazon SageMaker model endpoint input data
    # blob.
    member byte_buffer : ::Bytes, "byteBuffer", converter: AWS::JSON::Base64Converter

    # The content type of the Amazon SageMaker model endpoint input data
    # blob.
    member content_type : ::String, "contentType"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FraudDetector::ModelEndpointStatus, ModelEndpointStatus,
    {Associated, "ASSOCIATED", ""},
    {Dissociated, "DISSOCIATED", ""},
  )

  # The Amazon SageMaker model input configuration.
  class ModelInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The event variables.
    member use_event_variables : ::Bool, "useEventVariables", required: true

    # The event type name.
    member event_type_name : ::String, "eventTypeName"

    # The format of the model input configuration. The format differs
    # depending on if it is passed through to SageMaker or constructed by
    # Amazon Fraud Detector.
    member format : (AWS::FraudDetector::ModelInputDataFormat | ::String), "format", converter: AWS::FraudDetector::Converters::ModelInputDataFormat

    # Template for constructing the JSON input-data sent to SageMaker. At
    # event-evaluation, the placeholders for variable names in the template
    # will be replaced with the variable values before being sent to
    # SageMaker.
    member json_input_template : ::String, "jsonInputTemplate"

    # Template for constructing the CSV input-data sent to SageMaker. At
    # event-evaluation, the placeholders for variable-names in the template
    # will be replaced with the variable values before being sent to
    # SageMaker.
    member csv_input_template : ::String, "csvInputTemplate"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FraudDetector::ModelInputDataFormat, ModelInputDataFormat,
    {Csv, "TEXT_CSV", ""},
    {Json, "APPLICATION_JSON", ""},
  )

  # Provides the Amazon Sagemaker model output configuration.
  class ModelOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The format of the model output configuration.
    member format : (AWS::FraudDetector::ModelOutputDataFormat | ::String), "format", converter: AWS::FraudDetector::Converters::ModelOutputDataFormat, required: true

    # A map of JSON keys in response from SageMaker to the Amazon Fraud
    # Detector variables.
    member json_key_to_variable_map : ::Hash(::String, ::String), "jsonKeyToVariableMap"

    # A map of CSV index values in the SageMaker response to the Amazon
    # Fraud Detector variables.
    member csv_index_to_variable_map : ::Hash(::String, ::String), "csvIndexToVariableMap"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FraudDetector::ModelOutputDataFormat, ModelOutputDataFormat,
    {Csv, "TEXT_CSV", ""},
    {Jsonlines, "APPLICATION_JSONLINES", ""},
  )

  # The fraud prediction scores.
  class ModelScores
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The model version.
    member model_version : AWS::FraudDetector::ModelVersion, "modelVersion"

    # The model's fraud prediction scores.
    member scores : ::Hash(::String, ::Float32), "scores", converter: ::JSON::HashValueConverter(AWS::JSON::Float32Converter)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FraudDetector::ModelSource, ModelSource,
    {Sagemaker, "SAGEMAKER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FraudDetector::ModelTypeEnum, ModelTypeEnum,
    {OnlineFraudInsights, "ONLINE_FRAUD_INSIGHTS", ""},
    {TransactionFraudInsights, "TRANSACTION_FRAUD_INSIGHTS", ""},
    {AccountTakeoverInsights, "ACCOUNT_TAKEOVER_INSIGHTS", ""},
  )

  # The model version.
  class ModelVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The model ID.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # The model type.
    member model_type : (AWS::FraudDetector::ModelTypeEnum | ::String), "modelType", converter: AWS::FraudDetector::Converters::ModelTypeEnum, required: true

    # **Required.**
    # The model version number.
    member model_version_number : ::String, "modelVersionNumber", required: true

    # The model version ARN.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # The details of the model version.
  class ModelVersionDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The model ID.
    member model_id : ::String, "modelId"

    # The model type.
    member model_type : (AWS::FraudDetector::ModelTypeEnum | ::String), "modelType", converter: AWS::FraudDetector::Converters::ModelTypeEnum

    # The model version number.
    member model_version_number : ::String, "modelVersionNumber"

    # The status of the model version.
    member status : ::String, "status"

    # The model version training data source.
    member training_data_source : (AWS::FraudDetector::TrainingDataSourceEnum | ::String), "trainingDataSource", converter: AWS::FraudDetector::Converters::TrainingDataSourceEnum

    # The training data schema.
    member training_data_schema : AWS::FraudDetector::TrainingDataSchema, "trainingDataSchema"

    # The external events data details. This will be populated if the
    # `trainingDataSource` for the model version is specified as
    # `EXTERNAL_EVENTS`.
    member external_events_detail : AWS::FraudDetector::ExternalEventsDetail, "externalEventsDetail"

    # The ingested events data details. This will be populated if the
    # `trainingDataSource` for the model version is specified as
    # `INGESTED_EVENTS`.
    member ingested_events_detail : AWS::FraudDetector::IngestedEventsDetail, "ingestedEventsDetail"

    # The training results.
    member training_result : AWS::FraudDetector::TrainingResult, "trainingResult"

    # The timestamp when the model was last updated.
    member last_updated_time : ::String, "lastUpdatedTime"

    # The timestamp when the model was created.
    member created_time : ::String, "createdTime"

    # The model version ARN.
    member arn : ::String, "arn"

    # The training result details. The details include the relative
    # importance of the variables.
    member training_result_v2 : AWS::FraudDetector::TrainingResultV2, "trainingResultV2"

    define_shape_methods
  end

  # The model version evalutions.
  class ModelVersionEvaluation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The output variable name.
    member output_variable_name : ::String, "outputVariableName"

    # The evaluation score generated for the model version.
    member evaluation_score : ::String, "evaluationScore"

    # The prediction explanations generated for the model version.
    member prediction_explanations : AWS::FraudDetector::PredictionExplanations, "predictionExplanations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FraudDetector::ModelVersionStatus, ModelVersionStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {TrainingCancelled, "TRAINING_CANCELLED", ""},
  )

  # The Online Fraud Insights (OFI) model performance metrics data points.
  class OFIMetricDataPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The false positive rate. This is the percentage of total legitimate
    # events that are incorrectly predicted as fraud.
    member fpr : ::Float32, "fpr", converter: AWS::JSON::Float32Converter

    # The percentage of fraud events correctly predicted as fraudulent as
    # compared to all events predicted as fraudulent.
    member precision : ::Float32, "precision", converter: AWS::JSON::Float32Converter

    # The true positive rate. This is the percentage of total fraud the
    # model detects. Also known as capture rate.
    member tpr : ::Float32, "tpr", converter: AWS::JSON::Float32Converter

    # The model threshold that specifies an acceptable fraud capture rate.
    # For example, a threshold of 500 means any model score 500 or above is
    # labeled as fraud.
    member threshold : ::Float32, "threshold", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # The Online Fraud Insights (OFI) model performance score.
  class OFIModelPerformance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The area under the curve (auc). This summarizes the total positive
    # rate (tpr) and false positive rate (FPR) across all possible model
    # score thresholds.
    member auc : ::Float32, "auc", converter: AWS::JSON::Float32Converter

    # Indicates the range of area under curve (auc) expected from the OFI
    # model. A range greater than 0.1 indicates higher model uncertainity.
    member uncertainty_range : AWS::FraudDetector::UncertaintyRange, "uncertaintyRange"

    define_shape_methods
  end

  # The Online Fraud Insights (OFI) model training metric details.
  class OFITrainingMetricsValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The model's performance metrics data points.
    member metric_data_points : ::Array(AWS::FraudDetector::OFIMetricDataPoint), "metricDataPoints"

    # The model's overall performance score.
    member model_performance : AWS::FraudDetector::OFIModelPerformance, "modelPerformance"

    define_shape_methods
  end

  # The outcome.
  class Outcome
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The outcome name.
    member name : ::String, "name"

    # The outcome description.
    member description : ::String, "description"

    # The timestamp when the outcome was last updated.
    member last_updated_time : ::String, "lastUpdatedTime"

    # The timestamp when the outcome was created.
    member created_time : ::String, "createdTime"

    # The outcome ARN.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # The prediction explanations that provide insight into how each event
  # variable impacted the model version's fraud prediction score.
  class PredictionExplanations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the event variable's impact on the prediction score.
    member variable_impact_explanations : ::Array(AWS::FraudDetector::VariableImpactExplanation), "variableImpactExplanations"

    # The details of the aggregated variables impact on the prediction
    # score.
    #
    # Account Takeover Insights (ATI) model uses event variables from the
    # login data you provide to continuously calculate a set of variables
    # (aggregated variables) based on historical events. For example, your
    # ATI model might calculate the number of times an user has logged in
    # using the same IP address. In this case, event variables used to
    # derive the aggregated variables are `IP address` and `user`.
    member aggregated_variables_impact_explanations : ::Array(AWS::FraudDetector::AggregatedVariablesImpactExplanation), "aggregatedVariablesImpactExplanations"

    define_shape_methods
  end

  # The time period for when the predictions were generated.
  class PredictionTimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start time of the time period for when the predictions were
    # generated.
    member start_time : ::String, "startTime", required: true

    # **Required.**
    # The end time of the time period for when the predictions were
    # generated.
    member end_time : ::String, "endTime", required: true

    define_shape_methods
  end

  class PutDetectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detector ID.
    member detector_id : ::String, "detectorId", required: true

    # The description of the detector.
    member description : ::String, "description"

    # **Required.**
    # The name of the event type.
    member event_type_name : ::String, "eventTypeName", required: true

    # A collection of key and value pairs.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags"

    define_shape_methods
  end

  class PutDetectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutEntityTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the entity type.
    member name : ::String, "name", required: true

    # The description.
    member description : ::String, "description"

    # A collection of key and value pairs.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags"

    define_shape_methods
  end

  class PutEntityTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutEventTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name.
    member name : ::String, "name", required: true

    # The description of the event type.
    member description : ::String, "description"

    # **Required.**
    # The event type variables.
    member event_variables : ::Array(::String), "eventVariables", required: true

    # The event type labels.
    member labels : ::Array(::String), "labels"

    # **Required.**
    # The entity type for the event type. Example entity types: customer,
    # merchant, account.
    member entity_types : ::Array(::String), "entityTypes", required: true

    # Specifies if ingestion is enabled or disabled.
    member event_ingestion : (AWS::FraudDetector::EventIngestion | ::String), "eventIngestion", converter: AWS::FraudDetector::Converters::EventIngestion

    # A collection of key and value pairs.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags"

    # Enables or disables event orchestration. If enabled, you can send
    # event predictions to select AWS services for downstream processing of
    # the events.
    member event_orchestration : AWS::FraudDetector::EventOrchestration, "eventOrchestration"

    define_shape_methods
  end

  class PutEventTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutExternalModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The model endpoints name.
    member model_endpoint : ::String, "modelEndpoint", required: true

    # **Required.**
    # The source of the model.
    member model_source : (AWS::FraudDetector::ModelSource | ::String), "modelSource", converter: AWS::FraudDetector::Converters::ModelSource, required: true

    # **Required.**
    # The IAM role used to invoke the model endpoint.
    member invoke_model_endpoint_role_arn : ::String, "invokeModelEndpointRoleArn", required: true

    # **Required.**
    # The model endpoint input configuration.
    member input_configuration : AWS::FraudDetector::ModelInputConfiguration, "inputConfiguration", required: true

    # **Required.**
    # The model endpoint output configuration.
    member output_configuration : AWS::FraudDetector::ModelOutputConfiguration, "outputConfiguration", required: true

    # **Required.**
    # The model endpoint’s status in Amazon Fraud Detector.
    member model_endpoint_status : (AWS::FraudDetector::ModelEndpointStatus | ::String), "modelEndpointStatus", converter: AWS::FraudDetector::Converters::ModelEndpointStatus, required: true

    # A collection of key and value pairs.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags"

    define_shape_methods
  end

  class PutExternalModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutKMSEncryptionKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The KMS encryption key ARN.
    #
    # The KMS key must be single-Region key. Amazon Fraud Detector does not
    # support multi-Region KMS key.
    member kms_encryption_key_arn : ::String, "kmsEncryptionKeyArn", required: true

    define_shape_methods
  end

  class PutKMSEncryptionKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutLabelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The label name.
    member name : ::String, "name", required: true

    # The label description.
    member description : ::String, "description"

    # A collection of key and value pairs.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags"

    define_shape_methods
  end

  class PutLabelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutOutcomeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the outcome.
    member name : ::String, "name", required: true

    # The outcome description.
    member description : ::String, "description"

    # A collection of key and value pairs.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags"

    define_shape_methods
  end

  class PutOutcomeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception indicating the specified resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An exception indicating that the attached customer-owned (external)
  # model threw an exception when Amazon Fraud Detector invoked the model.
  class ResourceUnavailableException < ServiceError
    json_error ResourceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # A rule.
  class Rule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detector for which the rule is associated.
    member detector_id : ::String, "detectorId", required: true

    # **Required.**
    # The rule ID.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The rule version.
    member rule_version : ::String, "ruleVersion", required: true

    define_shape_methods
  end

  # The details of the rule.
  class RuleDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rule ID.
    member rule_id : ::String, "ruleId"

    # The rule description.
    member description : ::String, "description"

    # The detector for which the rule is associated.
    member detector_id : ::String, "detectorId"

    # The rule version.
    member rule_version : ::String, "ruleVersion"

    # The rule expression.
    member expression : ::String, "expression"

    # The rule language.
    member language : (AWS::FraudDetector::Language | ::String), "language", converter: AWS::FraudDetector::Converters::Language

    # The rule outcomes.
    member outcomes : ::Array(::String), "outcomes"

    # Timestamp of the last time the rule was updated.
    member last_updated_time : ::String, "lastUpdatedTime"

    # The timestamp of when the rule was created.
    member created_time : ::String, "createdTime"

    # The rule ARN.
    member arn : ::String, "arn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rule_id="
      @rule_id.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", detector_id="
      @detector_id.inspect(io)
      io << ", rule_version="
      @rule_version.inspect(io)
      io << ", expression="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ", outcomes="
      @outcomes.inspect(io)
      io << ", last_updated_time="
      @last_updated_time.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::FraudDetector::RuleExecutionMode, RuleExecutionMode,
    {AllMatched, "ALL_MATCHED", ""},
    {FirstMatched, "FIRST_MATCHED", ""},
  )

  # The rule results.
  class RuleResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rule ID that was matched, based on the rule execution mode.
    member rule_id : ::String, "ruleId"

    # The outcomes of the matched rule, based on the rule execution mode.
    member outcomes : ::Array(::String), "outcomes"

    define_shape_methods
  end

  class SendEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The event ID to upload.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The event type name of the event.
    member event_type_name : ::String, "eventTypeName", required: true

    # **Required.**
    # The timestamp that defines when the event under evaluation occurred.
    # The timestamp must be specified using ISO 8601 standard in UTC.
    member event_timestamp : ::String, "eventTimestamp", required: true

    # **Required.**
    # Names of the event type's variables you defined in Amazon Fraud
    # Detector to represent data elements and their corresponding values for
    # the event you are sending for evaluation.
    member event_variables : ::Hash(::String, ::String), "eventVariables", required: true

    # The label to associate with the event. Required if specifying
    # `labelTimestamp`.
    member assigned_label : ::String, "assignedLabel"

    # The timestamp associated with the label. Required if specifying
    # `assignedLabel`.
    member label_timestamp : ::String, "labelTimestamp"

    # **Required.**
    # An array of entities.
    member entities : ::Array(AWS::FraudDetector::Entity), "entities", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_id="
      @event_id.inspect(io)
      io << ", event_type_name="
      @event_type_name.inspect(io)
      io << ", event_timestamp="
      @event_timestamp.inspect(io)
      io << ", event_variables="
      io << "[REDACTED]"
      io << ", assigned_label="
      @assigned_label.inspect(io)
      io << ", label_timestamp="
      @label_timestamp.inspect(io)
      io << ", entities="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SendEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The performance metrics data points for Transaction Fraud Insights (TFI)
  # model.
  class TFIMetricDataPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The false positive rate. This is the percentage of total legitimate
    # events that are incorrectly predicted as fraud.
    member fpr : ::Float32, "fpr", converter: AWS::JSON::Float32Converter

    # The percentage of fraud events correctly predicted as fraudulent as
    # compared to all events predicted as fraudulent.
    member precision : ::Float32, "precision", converter: AWS::JSON::Float32Converter

    # The true positive rate. This is the percentage of total fraud the
    # model detects. Also known as capture rate.
    member tpr : ::Float32, "tpr", converter: AWS::JSON::Float32Converter

    # The model threshold that specifies an acceptable fraud capture rate.
    # For example, a threshold of 500 means any model score 500 or above is
    # labeled as fraud.
    member threshold : ::Float32, "threshold", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # The Transaction Fraud Insights (TFI) model performance score.
  class TFIModelPerformance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The area under the curve (auc). This summarizes the total positive
    # rate (tpr) and false positive rate (FPR) across all possible model
    # score thresholds.
    member auc : ::Float32, "auc", converter: AWS::JSON::Float32Converter

    # Indicates the range of area under curve (auc) expected from the TFI
    # model. A range greater than 0.1 indicates higher model uncertainity.
    member uncertainty_range : AWS::FraudDetector::UncertaintyRange, "uncertaintyRange"

    define_shape_methods
  end

  # The Transaction Fraud Insights (TFI) model training metric details.
  class TFITrainingMetricsValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The model's performance metrics data points.
    member metric_data_points : ::Array(AWS::FraudDetector::TFIMetricDataPoint), "metricDataPoints"

    # The model performance score.
    member model_performance : AWS::FraudDetector::TFIModelPerformance, "modelPerformance"

    define_shape_methods
  end

  # A key and value pair.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A tag key.
    member key : ::String, "key", required: true

    # **Required.**
    # A value assigned to a tag key.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource ARN.
    member resource_arn : ::String, "resourceARN", required: true

    # **Required.**
    # The tags to assign to the resource.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags", required: true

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

  # An exception indicating a throttling error.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # The training data schema.
  class TrainingDataSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The training data schema variables.
    member model_variables : ::Array(::String), "modelVariables", required: true

    member label_schema : AWS::FraudDetector::LabelSchema, "labelSchema"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FraudDetector::TrainingDataSourceEnum, TrainingDataSourceEnum,
    {ExternalEvents, "EXTERNAL_EVENTS", ""},
    {IngestedEvents, "INGESTED_EVENTS", ""},
  )

  # The training metric details.
  class TrainingMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The area under the curve. This summarizes true positive rate (TPR) and
    # false positive rate (FPR) across all possible model score thresholds.
    # A model with no predictive power has an AUC of 0.5, whereas a perfect
    # model has a score of 1.0.
    member auc : ::Float32, "auc", converter: AWS::JSON::Float32Converter

    # The data points details.
    member metric_data_points : ::Array(AWS::FraudDetector::MetricDataPoint), "metricDataPoints"

    define_shape_methods
  end

  # The training metrics details.
  class TrainingMetricsV2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Online Fraud Insights (OFI) model training metric details.
    member ofi : AWS::FraudDetector::OFITrainingMetricsValue, "ofi"

    # The Transaction Fraud Insights (TFI) model training metric details.
    member tfi : AWS::FraudDetector::TFITrainingMetricsValue, "tfi"

    # The Account Takeover Insights (ATI) model training metric details.
    member ati : AWS::FraudDetector::ATITrainingMetricsValue, "ati"

    define_shape_methods
  end

  # The training result details.
  class TrainingResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The validation metrics.
    member data_validation_metrics : AWS::FraudDetector::DataValidationMetrics, "dataValidationMetrics"

    # The training metric details.
    member training_metrics : AWS::FraudDetector::TrainingMetrics, "trainingMetrics"

    # The variable importance metrics.
    member variable_importance_metrics : AWS::FraudDetector::VariableImportanceMetrics, "variableImportanceMetrics"

    define_shape_methods
  end

  # The training result details.
  class TrainingResultV2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member data_validation_metrics : AWS::FraudDetector::DataValidationMetrics, "dataValidationMetrics"

    # The training metric details.
    member training_metrics_v2 : AWS::FraudDetector::TrainingMetricsV2, "trainingMetricsV2"

    member variable_importance_metrics : AWS::FraudDetector::VariableImportanceMetrics, "variableImportanceMetrics"

    # The variable importance metrics of the aggregated variables.
    #
    # Account Takeover Insights (ATI) model uses event variables from the
    # login data you provide to continuously calculate a set of variables
    # (aggregated variables) based on historical events. For example, your
    # ATI model might calculate the number of times an user has logged in
    # using the same IP address. In this case, event variables used to
    # derive the aggregated variables are `IP address` and `user`.
    member aggregated_variables_importance_metrics : AWS::FraudDetector::AggregatedVariablesImportanceMetrics, "aggregatedVariablesImportanceMetrics"

    define_shape_methods
  end

  # Range of area under curve (auc) expected from the model. A range greater
  # than 0.1 indicates higher model uncertainity. A range is the difference
  # between upper and lower bound of auc.
  class UncertaintyRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The lower bound value of the area under curve (auc).
    member lower_bound_value : ::Float32, "lowerBoundValue", converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    # The upper bound value of the area under curve (auc).
    member upper_bound_value : ::Float32, "upperBoundValue", converter: AWS::JSON::Float32Converter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FraudDetector::UnlabeledEventsTreatment, UnlabeledEventsTreatment,
    {Ignore, "IGNORE", ""},
    {Fraud, "FRAUD", ""},
    {Legit, "LEGIT", ""},
    {Auto, "AUTO", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource from which to remove the tag.
    member resource_arn : ::String, "resourceARN", required: true

    # **Required.**
    # The resource ARN.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDetectorVersionMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detector ID.
    member detector_id : ::String, "detectorId", required: true

    # **Required.**
    # The detector version ID.
    member detector_version_id : ::String, "detectorVersionId", required: true

    # **Required.**
    # The description.
    member description : ::String, "description", required: true

    define_shape_methods
  end

  class UpdateDetectorVersionMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDetectorVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The parent detector ID for the detector version you want to update.
    member detector_id : ::String, "detectorId", required: true

    # **Required.**
    # The detector version ID.
    member detector_version_id : ::String, "detectorVersionId", required: true

    # **Required.**
    # The Amazon SageMaker model endpoints to include in the detector
    # version.
    member external_model_endpoints : ::Array(::String), "externalModelEndpoints", required: true

    # **Required.**
    # The rules to include in the detector version.
    member rules : ::Array(AWS::FraudDetector::Rule), "rules", required: true

    # The detector version description.
    member description : ::String, "description"

    # The model versions to include in the detector version.
    member model_versions : ::Array(AWS::FraudDetector::ModelVersion), "modelVersions"

    # The rule execution mode to add to the detector.
    #
    # If you specify `FIRST_MATCHED`, Amazon Fraud Detector evaluates rules
    # sequentially, first to last, stopping at the first matched rule.
    # Amazon Fraud dectector then provides the outcomes for that single
    # rule.
    #
    # If you specifiy `ALL_MATCHED`, Amazon Fraud Detector evaluates all
    # rules and returns the outcomes for all matched rules. You can define
    # and edit the rule mode at the detector version level, when it is in
    # draft status.
    #
    # The default behavior is `FIRST_MATCHED`.
    member rule_execution_mode : (AWS::FraudDetector::RuleExecutionMode | ::String), "ruleExecutionMode", converter: AWS::FraudDetector::Converters::RuleExecutionMode

    define_shape_methods
  end

  class UpdateDetectorVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDetectorVersionStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detector ID.
    member detector_id : ::String, "detectorId", required: true

    # **Required.**
    # The detector version ID.
    member detector_version_id : ::String, "detectorVersionId", required: true

    # **Required.**
    # The new status.
    #
    # The only supported values are `ACTIVE` and `INACTIVE`
    member status : (AWS::FraudDetector::DetectorVersionStatus | ::String), "status", converter: AWS::FraudDetector::Converters::DetectorVersionStatus, required: true

    define_shape_methods
  end

  class UpdateDetectorVersionStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateEventLabelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the event associated with the label to update.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The event type of the event associated with the label to update.
    member event_type_name : ::String, "eventTypeName", required: true

    # **Required.**
    # The new label to assign to the event.
    member assigned_label : ::String, "assignedLabel", required: true

    # **Required.**
    # The timestamp associated with the label. The timestamp must be
    # specified using ISO 8601 standard in UTC.
    member label_timestamp : ::String, "labelTimestamp", required: true

    define_shape_methods
  end

  class UpdateEventLabelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the list to update.
    member name : ::String, "name", required: true

    # One or more list elements to add or replace. If you are providing the
    # elements, make sure to specify the `updateMode` to use.
    #
    # If you are deleting all elements from the list, use `REPLACE` for the
    # `updateMode` and provide an empty list (0 elements).
    member elements : ::Array(::String), "elements"

    # The new description.
    member description : ::String, "description"

    # The update mode (type).
    #
    # - Use `APPEND` if you are adding elements to the list.
    # - Use `REPLACE` if you replacing existing elements in the list.
    # - Use `REMOVE` if you are removing elements from the list.
    member update_mode : (AWS::FraudDetector::ListUpdateMode | ::String), "updateMode", converter: AWS::FraudDetector::Converters::ListUpdateMode

    # The variable type you want to assign to the list.
    #
    # **Note:**
    #
    # You cannot update a variable type of a list that already has a
    # variable type assigned to it. You can assign a variable type to a list
    # only if the list does not already have a variable type.
    member variable_type : ::String, "variableType"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", elements="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", update_mode="
      @update_mode.inspect(io)
      io << ", variable_type="
      @variable_type.inspect(io)
      io << ">"
    end
  end

  class UpdateListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The model ID.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # The model type.
    member model_type : (AWS::FraudDetector::ModelTypeEnum | ::String), "modelType", converter: AWS::FraudDetector::Converters::ModelTypeEnum, required: true

    # The new model description.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateModelVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The model ID.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # The model type.
    member model_type : (AWS::FraudDetector::ModelTypeEnum | ::String), "modelType", converter: AWS::FraudDetector::Converters::ModelTypeEnum, required: true

    # **Required.**
    # The major version number.
    member major_version_number : ::String, "majorVersionNumber", required: true

    # The details of the external events data used for training the model
    # version. Required if `trainingDataSource` is `EXTERNAL_EVENTS`.
    member external_events_detail : AWS::FraudDetector::ExternalEventsDetail, "externalEventsDetail"

    # The details of the ingested event used for training the model version.
    # Required if your `trainingDataSource` is `INGESTED_EVENTS`.
    member ingested_events_detail : AWS::FraudDetector::IngestedEventsDetail, "ingestedEventsDetail"

    # A collection of key and value pairs.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags"

    define_shape_methods
  end

  class UpdateModelVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The model ID.
    member model_id : ::String, "modelId"

    # The model type.
    member model_type : (AWS::FraudDetector::ModelTypeEnum | ::String), "modelType", converter: AWS::FraudDetector::Converters::ModelTypeEnum

    # The model version number of the model version updated.
    member model_version_number : ::String, "modelVersionNumber"

    # The status of the updated model version.
    member status : ::String, "status"

    define_shape_methods
  end

  class UpdateModelVersionStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The model ID of the model version to update.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # The model type.
    member model_type : (AWS::FraudDetector::ModelTypeEnum | ::String), "modelType", converter: AWS::FraudDetector::Converters::ModelTypeEnum, required: true

    # **Required.**
    # The model version number.
    member model_version_number : ::String, "modelVersionNumber", required: true

    # **Required.**
    # The model version status.
    member status : (AWS::FraudDetector::ModelVersionStatus | ::String), "status", converter: AWS::FraudDetector::Converters::ModelVersionStatus, required: true

    define_shape_methods
  end

  class UpdateModelVersionStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateRuleMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The rule to update.
    member rule : AWS::FraudDetector::Rule, "rule", required: true

    # **Required.**
    # The rule description.
    member description : ::String, "description", required: true

    define_shape_methods
  end

  class UpdateRuleMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateRuleVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The rule to update.
    member rule : AWS::FraudDetector::Rule, "rule", required: true

    # The description.
    member description : ::String, "description"

    # **Required.**
    # The rule expression.
    member expression : ::String, "expression", required: true

    # **Required.**
    # The language.
    member language : (AWS::FraudDetector::Language | ::String), "language", converter: AWS::FraudDetector::Converters::Language, required: true

    # **Required.**
    # The outcomes.
    member outcomes : ::Array(::String), "outcomes", required: true

    # The tags to assign to the rule version.
    member tags : ::Array(AWS::FraudDetector::Tag), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rule="
      @rule.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", expression="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ", outcomes="
      @outcomes.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class UpdateRuleVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The new rule version that was created.
    member rule : AWS::FraudDetector::Rule, "rule"

    define_shape_methods
  end

  class UpdateVariableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the variable.
    member name : ::String, "name", required: true

    # The new default value of the variable.
    member default_value : ::String, "defaultValue"

    # The new description.
    member description : ::String, "description"

    # The variable type. For more information see [Variable
    # types](https://docs.aws.amazon.com/frauddetector/latest/ug/create-a-variable.html#variable-types).
    member variable_type : ::String, "variableType"

    define_shape_methods
  end

  class UpdateVariableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception indicating a specified value is not allowed.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The variable.
  class Variable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the variable.
    member name : ::String, "name"

    # The data type of the variable. For more information see [Variable
    # types](https://docs.aws.amazon.com/frauddetector/latest/ug/create-a-variable.html#variable-types).
    member data_type : (AWS::FraudDetector::DataType | ::String), "dataType", converter: AWS::FraudDetector::Converters::DataType

    # The data source of the variable.
    member data_source : (AWS::FraudDetector::DataSource | ::String), "dataSource", converter: AWS::FraudDetector::Converters::DataSource

    # The default value of the variable.
    member default_value : ::String, "defaultValue"

    # The description of the variable.
    member description : ::String, "description"

    # The variable type of the variable.
    #
    # Valid Values: `AUTH_CODE | AVS | BILLING_ADDRESS_L1 |
    # BILLING_ADDRESS_L2 | BILLING_CITY | BILLING_COUNTRY | BILLING_NAME |
    # BILLING_PHONE | BILLING_STATE | BILLING_ZIP | CARD_BIN | CATEGORICAL |
    # CURRENCY_CODE | EMAIL_ADDRESS | FINGERPRINT | FRAUD_LABEL |
    # FREE_FORM_TEXT | IP_ADDRESS | NUMERIC | ORDER_ID | PAYMENT_TYPE |
    # PHONE_NUMBER | PRICE | PRODUCT_CATEGORY | SHIPPING_ADDRESS_L1 |
    # SHIPPING_ADDRESS_L2 | SHIPPING_CITY | SHIPPING_COUNTRY | SHIPPING_NAME
    # | SHIPPING_PHONE | SHIPPING_STATE | SHIPPING_ZIP | USERAGENT`
    member variable_type : ::String, "variableType"

    # The time when variable was last updated.
    member last_updated_time : ::String, "lastUpdatedTime"

    # The time when the variable was created.
    member created_time : ::String, "createdTime"

    # The ARN of the variable.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # A variable in the list of variables for the batch create variable
  # request.
  class VariableEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the variable.
    member name : ::String, "name"

    # The data type of the variable.
    member data_type : ::String, "dataType"

    # The data source of the variable.
    member data_source : ::String, "dataSource"

    # The default value of the variable.
    member default_value : ::String, "defaultValue"

    # The description of the variable.
    member description : ::String, "description"

    # The type of the variable. For more information see [Variable
    # types](https://docs.aws.amazon.com/frauddetector/latest/ug/create-a-variable.html#variable-types).
    #
    # Valid Values: `AUTH_CODE | AVS | BILLING_ADDRESS_L1 |
    # BILLING_ADDRESS_L2 | BILLING_CITY | BILLING_COUNTRY | BILLING_NAME |
    # BILLING_PHONE | BILLING_STATE | BILLING_ZIP | CARD_BIN | CATEGORICAL |
    # CURRENCY_CODE | EMAIL_ADDRESS | FINGERPRINT | FRAUD_LABEL |
    # FREE_FORM_TEXT | IP_ADDRESS | NUMERIC | ORDER_ID | PAYMENT_TYPE |
    # PHONE_NUMBER | PRICE | PRODUCT_CATEGORY | SHIPPING_ADDRESS_L1 |
    # SHIPPING_ADDRESS_L2 | SHIPPING_CITY | SHIPPING_COUNTRY | SHIPPING_NAME
    # | SHIPPING_PHONE | SHIPPING_STATE | SHIPPING_ZIP | USERAGENT`
    member variable_type : ::String, "variableType"

    define_shape_methods
  end

  # The details of the event variable's impact on the prediction score.
  class VariableImpactExplanation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event variable name.
    member event_variable_name : ::String, "eventVariableName"

    # The event variable's relative impact in terms of magnitude on the
    # prediction scores. The relative impact values consist of a numerical
    # rating (0-5, 5 being the highest) and direction (increased/decreased)
    # impact of the fraud risk.
    member relative_impact : ::String, "relativeImpact"

    # The raw, uninterpreted value represented as log-odds of the fraud.
    # These values are usually between -10 to +10, but range from - infinity
    # to + infinity.
    #
    # - A positive value indicates that the variable drove the risk score
    #   up.
    # - A negative value indicates that the variable drove the risk score
    #   down.
    member log_odds_impact : ::Float32, "logOddsImpact", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # The variable importance metrics details.
  class VariableImportanceMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of variable metrics.
    member log_odds_metrics : ::Array(AWS::FraudDetector::LogOddsMetric), "logOddsMetrics"

    define_shape_methods
  end
end
