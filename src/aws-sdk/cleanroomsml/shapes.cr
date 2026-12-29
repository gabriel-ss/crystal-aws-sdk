require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CleanRoomsML
  # An access budget that defines consumption limits for a specific resource
  # within defined time periods.
  class AccessBudget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that this access budget
    # applies to.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # A list of budget details for this resource. Contains active budget
    # periods that apply to the resource.
    member details : ::Array(AWS::CleanRoomsML::AccessBudgetDetails), "details", required: true

    # **Required.**
    # The total remaining budget across all active budget periods for this
    # resource.
    member aggregate_remaining_budget : ::Int32, "aggregateRemainingBudget", required: true

    define_shape_methods
  end

  # The detailed information for a specific budget period, including time
  # boundaries and budget amounts.
  class AccessBudgetDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start time of this budget period.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The amount of budget remaining in this period.
    member remaining_budget : ::Int32, "remainingBudget", required: true

    # **Required.**
    # The total budget amount allocated for this period.
    member budget : ::Int32, "budget", required: true

    # **Required.**
    # The type of budget period. Calendar-based types reset automatically at
    # regular intervals, while LIFETIME budgets never reset.
    member budget_type : (AWS::CleanRoomsML::AccessBudgetType | ::String), "budgetType", converter: AWS::CleanRoomsML::Converters::AccessBudgetType, required: true

    # The end time of this budget period. If not specified, the budget
    # period continues indefinitely.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # Specifies whether this budget automatically refreshes when the current
    # period ends.
    member auto_refresh : (AWS::CleanRoomsML::AutoRefreshMode | ::String), "autoRefresh", converter: AWS::CleanRoomsML::Converters::AutoRefreshMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::AccessBudgetType, AccessBudgetType,
    {CalendarDay, "CALENDAR_DAY", ""},
    {CalendarMonth, "CALENDAR_MONTH", ""},
    {CalendarWeek, "CALENDAR_WEEK", ""},
    {Lifetime, "LIFETIME", ""},
  )

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Defines the Amazon S3 bucket where the configured audience is stored.
  class AudienceDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 bucket and path for the configured audience.
    member s3_destination : AWS::CleanRoomsML::S3ConfigMap, "s3Destination", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::AudienceExportJobStatus, AudienceExportJobStatus,
    {CreatePending, "CREATE_PENDING", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
  )

  # Provides information about the audience export job.
  class AudienceExportJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the audience export job was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the audience export job was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The name of the audience export job.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the audience generation job that was
    # exported.
    member audience_generation_job_arn : ::String, "audienceGenerationJobArn", required: true

    # **Required.**
    member audience_size : AWS::CleanRoomsML::AudienceSize, "audienceSize", required: true

    # **Required.**
    # The status of the audience export job.
    member status : (AWS::CleanRoomsML::AudienceExportJobStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::AudienceExportJobStatus, required: true

    # The description of the audience export job.
    member description : ::String, "description"

    member status_details : AWS::CleanRoomsML::StatusDetails, "statusDetails"

    # The Amazon S3 bucket where the audience export is stored.
    member output_location : ::String, "outputLocation"

    define_shape_methods
  end

  # Defines the Amazon S3 bucket where the seed audience for the generating
  # audience is stored.
  class AudienceGenerationJobDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the IAM role that can read the Amazon S3 bucket where the
    # seed audience is stored.
    member role_arn : ::String, "roleArn", required: true

    # Defines the Amazon S3 bucket where the seed audience for the
    # generating audience is stored. A valid data source is a JSON line file
    # in the following format:
    #
    # `{"user_id": "111111"}`
    #
    # `{"user_id": "222222"}`
    #
    # `...`
    member data_source : AWS::CleanRoomsML::S3ConfigMap, "dataSource"

    # The protected SQL query parameters.
    member sql_parameters : AWS::CleanRoomsML::ProtectedQuerySQLParameters, "sqlParameters"

    member sql_compute_configuration : AWS::CleanRoomsML::ComputeConfiguration::Type, "sqlComputeConfiguration", converter: AWS::CleanRoomsML::ComputeConfiguration

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role_arn="
      @role_arn.inspect(io)
      io << ", data_source="
      @data_source.inspect(io)
      io << ", sql_parameters="
      io << "[REDACTED]"
      io << ", sql_compute_configuration="
      @sql_compute_configuration.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::AudienceGenerationJobStatus, AudienceGenerationJobStatus,
    {CreatePending, "CREATE_PENDING", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {DeletePending, "DELETE_PENDING", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # Provides information about the configured audience generation job.
  class AudienceGenerationJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the audience generation job was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the audience generation job was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the audience generation job.
    member audience_generation_job_arn : ::String, "audienceGenerationJobArn", required: true

    # **Required.**
    # The name of the audience generation job.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the audience generation job.
    member status : (AWS::CleanRoomsML::AudienceGenerationJobStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::AudienceGenerationJobStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model that
    # was used for this audience generation job.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", required: true

    # The description of the audience generation job.
    member description : ::String, "description"

    # The identifier of the collaboration that contains this audience
    # generation job.
    member collaboration_id : ::String, "collaborationId"

    # The AWS Account that submitted the job.
    member started_by : ::String, "startedBy"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::AudienceModelStatus, AudienceModelStatus,
    {CreatePending, "CREATE_PENDING", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {DeletePending, "DELETE_PENDING", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # Information about the audience model.
  class AudienceModelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the audience model was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the audience model was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the audience model.
    member audience_model_arn : ::String, "audienceModelArn", required: true

    # **Required.**
    # The name of the audience model.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the training dataset that was used
    # for the audience model.
    member training_dataset_arn : ::String, "trainingDatasetArn", required: true

    # **Required.**
    # The status of the audience model.
    member status : (AWS::CleanRoomsML::AudienceModelStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::AudienceModelStatus, required: true

    # The description of the audience model.
    member description : ::String, "description"

    define_shape_methods
  end

  # Metrics that describe the quality of the generated audience.
  class AudienceQualityMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The relevance scores of the generated audience.
    member relevance_metrics : ::Array(AWS::CleanRoomsML::RelevanceMetric), "relevanceMetrics", required: true

    # The recall score of the generated audience. Recall is the percentage
    # of the most similar users (by default, the most similar 20%) from a
    # sample of the training data that are included in the seed audience by
    # the audience generation job. Values range from 0-1, larger values
    # indicate a better audience. A recall value approximately equal to the
    # maximum bin size indicates that the audience model is equivalent to
    # random selection.
    member recall_metric : ::Float64, "recallMetric", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The size of the generated audience. Must match one of the sizes in the
  # configured audience model.
  class AudienceSize
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether the audience size is defined in absolute terms or as a
    # percentage. You can use the `ABSOLUTE` AudienceSize to configure out
    # audience sizes using the count of identifiers in the output. You can
    # use the `Percentage` AudienceSize to configure sizes in the range
    # 1-100 percent.
    member type_ : (AWS::CleanRoomsML::AudienceSizeType | ::String), "type", converter: AWS::CleanRoomsML::Converters::AudienceSizeType, required: true

    # **Required.**
    # Specify an audience size value.
    member value : ::Int32, "value", required: true

    define_shape_methods
  end

  # Returns the relevance scores at these audience sizes when used in the
  # GetAudienceGenerationJob for a specified audience generation job and
  # configured audience model.
  #
  # Specifies the list of allowed `audienceSize` values when used in the
  # StartAudienceExportJob for an audience generation job. You can use the
  # `ABSOLUTE` AudienceSize to configure out audience sizes using the count
  # of identifiers in the output. You can use the `Percentage` AudienceSize
  # to configure sizes in the range 1-100 percent.
  class AudienceSizeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether the audience output sizes are defined as an absolute number or
    # a percentage.
    member audience_size_type : (AWS::CleanRoomsML::AudienceSizeType | ::String), "audienceSizeType", converter: AWS::CleanRoomsML::Converters::AudienceSizeType, required: true

    # **Required.**
    # An array of the different audience output sizes.
    member audience_size_bins : ::Array(::Int32), "audienceSizeBins", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::AudienceSizeType, AudienceSizeType,
    {Absolute, "ABSOLUTE", ""},
    {Percentage, "PERCENTAGE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::AutoRefreshMode, AutoRefreshMode,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class CancelTrainedModelInferenceJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The membership ID of the trained model inference job that you want to
    # cancel.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model inference job that
    # you want to cancel.
    member trained_model_inference_job_arn : ::String, "trainedModelInferenceJobArn", ignore_serialize: true, required: true, http: {location: :label, wire: "trainedModelInferenceJobArn"}

    define_shape_methods
  end

  class CancelTrainedModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The membership ID of the trained model job that you want to cancel.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model job that you want
    # to cancel.
    member trained_model_arn : ::String, "trainedModelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "trainedModelArn"}

    # The version identifier of the trained model to cancel. This parameter
    # allows you to specify which version of the trained model you want to
    # cancel when multiple versions exist.
    #
    # If `versionIdentifier` is not specified, the base model will be
    # cancelled.
    member version_identifier : ::String, "versionIdentifier", ignore_serialize: true, http: {location: :query, wire: "versionIdentifier"}

    define_shape_methods
  end

  # Provides summary information about a configured model algorithm in a
  # collaboration.
  class CollaborationConfiguredModelAlgorithmAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the configured model algorithm association was
    # created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the configured model algorithm
    # association was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm
    # association.
    member configured_model_algorithm_association_arn : ::String, "configuredModelAlgorithmAssociationArn", required: true

    # **Required.**
    # The name of the configured model algorithm association.
    member name : ::String, "name", required: true

    # **Required.**
    # The membership ID of the member that created the configured model
    # algorithm association.
    member membership_identifier : ::String, "membershipIdentifier", required: true

    # **Required.**
    # The collaboration ID of the collaboration that contains the configured
    # model algorithm association.
    member collaboration_identifier : ::String, "collaborationIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm that
    # is associated to the collaboration.
    member configured_model_algorithm_arn : ::String, "configuredModelAlgorithmArn", required: true

    # **Required.**
    # The account ID of the member that created the configured model
    # algorithm association.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # The description of the configured model algorithm association.
    member description : ::String, "description"

    define_shape_methods
  end

  # Provides summary information about an ML input channel in a
  # collaboration.
  class CollaborationMLInputChannelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the ML input channel was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the ML input channel was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The membership ID of the membership that contains the ML input
    # channel.
    member membership_identifier : ::String, "membershipIdentifier", required: true

    # **Required.**
    # The collaboration ID of the collaboration that contains the ML input
    # channel.
    member collaboration_identifier : ::String, "collaborationIdentifier", required: true

    # **Required.**
    # The name of the ML input channel.
    member name : ::String, "name", required: true

    # **Required.**
    # The associated configured model algorithms used to create the ML input
    # channel.
    member configured_model_algorithm_associations : ::Array(::String), "configuredModelAlgorithmAssociations", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ML input channel.
    member ml_input_channel_arn : ::String, "mlInputChannelArn", required: true

    # **Required.**
    # The status of the ML input channel.
    member status : (AWS::CleanRoomsML::MLInputChannelStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::MLInputChannelStatus, required: true

    # **Required.**
    # The account ID of the member who created the ML input channel.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # The description of the ML input channel.
    member description : ::String, "description"

    # The payer configuration for the ML input channel.
    member payer_configuration : AWS::CleanRoomsML::PayerConfiguration, "payerConfiguration"

    define_shape_methods
  end

  # Provides summary information about a trained model export job in a
  # collaboration.
  class CollaborationTrainedModelExportJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the trained model export job was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the trained model export job was
    # updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The name of the trained model export job.
    member name : ::String, "name", required: true

    # **Required.**
    member output_configuration : AWS::CleanRoomsML::TrainedModelExportOutputConfiguration, "outputConfiguration", required: true

    # **Required.**
    # The status of the trained model.
    member status : (AWS::CleanRoomsML::TrainedModelExportJobStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::TrainedModelExportJobStatus, required: true

    # **Required.**
    # The account ID of the member that created the trained model.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model that is being
    # exported.
    member trained_model_arn : ::String, "trainedModelArn", required: true

    # **Required.**
    # The membership ID of the member that created the trained model export
    # job.
    member membership_identifier : ::String, "membershipIdentifier", required: true

    # **Required.**
    # The collaboration ID of the collaboration that contains the trained
    # model export job.
    member collaboration_identifier : ::String, "collaborationIdentifier", required: true

    member status_details : AWS::CleanRoomsML::StatusDetails, "statusDetails"

    # The description of the trained model.
    member description : ::String, "description"

    # The version identifier of the trained model that was exported in this
    # job.
    member trained_model_version_identifier : ::String, "trainedModelVersionIdentifier"

    define_shape_methods
  end

  # Provides summary information about a trained model inference job in a
  # collaboration.
  class CollaborationTrainedModelInferenceJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model inference job.
    member trained_model_inference_job_arn : ::String, "trainedModelInferenceJobArn", required: true

    # **Required.**
    # The membership ID of the membership that contains the trained model
    # inference job.
    member membership_identifier : ::String, "membershipIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model that is used for
    # the trained model inference job.
    member trained_model_arn : ::String, "trainedModelArn", required: true

    # **Required.**
    # The collaboration ID of the collaboration that contains the trained
    # model inference job.
    member collaboration_identifier : ::String, "collaborationIdentifier", required: true

    # **Required.**
    # The status of the trained model inference job.
    member status : (AWS::CleanRoomsML::TrainedModelInferenceJobStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::TrainedModelInferenceJobStatus, required: true

    # **Required.**
    # Returns output configuration information for the trained model
    # inference job.
    member output_configuration : AWS::CleanRoomsML::InferenceOutputConfiguration, "outputConfiguration", required: true

    # **Required.**
    # The name of the trained model inference job.
    member name : ::String, "name", required: true

    # **Required.**
    # The time at which the trained model inference job was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the trained model inference job was
    # updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The account ID that created the trained model inference job.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # The Amazon Resource Name (ARN) of the configured model algorithm
    # association that is used for the trained model inference job.
    member configured_model_algorithm_association_arn : ::String, "configuredModelAlgorithmAssociationArn"

    # The version identifier of the trained model that was used for
    # inference in this job.
    member trained_model_version_identifier : ::String, "trainedModelVersionIdentifier"

    # The description of the trained model inference job.
    member description : ::String, "description"

    # the trained model inference job metrics status.
    member metrics_status : (AWS::CleanRoomsML::MetricsStatus | ::String), "metricsStatus", converter: AWS::CleanRoomsML::Converters::MetricsStatus

    # Details about the metrics status for trained model inference job.
    member metrics_status_details : ::String, "metricsStatusDetails"

    # The trained model inference job logs status.
    member logs_status : (AWS::CleanRoomsML::LogsStatus | ::String), "logsStatus", converter: AWS::CleanRoomsML::Converters::LogsStatus

    # Details about the logs status for the trained model inference job.
    member logs_status_details : ::String, "logsStatusDetails"

    # The account ID of the member that is responsible for paying for model
    # inference costs.
    member ml_model_inference_payer_account_id : ::String, "mlModelInferencePayerAccountId"

    define_shape_methods
  end

  # Provides summary information about a trained model in a collaboration.
  class CollaborationTrainedModelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the trained model was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the trained model was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model.
    member trained_model_arn : ::String, "trainedModelArn", required: true

    # **Required.**
    # The name of the trained model.
    member name : ::String, "name", required: true

    # **Required.**
    # The membership ID of the member that created the trained model.
    member membership_identifier : ::String, "membershipIdentifier", required: true

    # **Required.**
    # The collaboration ID of the collaboration that contains the trained
    # model.
    member collaboration_identifier : ::String, "collaborationIdentifier", required: true

    # **Required.**
    # The status of the trained model.
    member status : (AWS::CleanRoomsML::TrainedModelStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::TrainedModelStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm
    # association that is used for this trained model.
    member configured_model_algorithm_association_arn : ::String, "configuredModelAlgorithmAssociationArn", required: true

    # **Required.**
    # The account ID of the member that created the trained model.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # The version identifier of this trained model version.
    member version_identifier : ::String, "versionIdentifier"

    # Information about the incremental training data channels used to
    # create this version of the trained model.
    member incremental_training_data_channels : ::Array(AWS::CleanRoomsML::IncrementalTrainingDataChannelOutput), "incrementalTrainingDataChannels"

    # The description of the trained model.
    member description : ::String, "description"

    # The account ID of the member that is responsible for paying for model
    # training costs.
    member ml_model_training_payer_account_id : ::String, "mlModelTrainingPayerAccountId"

    define_shape_methods
  end

  # Contains classification information for data columns, including mappings
  # that specify how columns should be handled during synthetic data
  # generation and privacy analysis.
  class ColumnClassificationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A mapping that defines the classification of data columns for
    # synthetic data generation and specifies how each column should be
    # handled during the privacy-preserving data synthesis process.
    member column_mapping : ::Array(AWS::CleanRoomsML::SyntheticDataColumnProperties), "columnMapping", required: true

    define_shape_methods
  end

  # Metadata for a column.
  class ColumnSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a column.
    member column_name : ::String, "columnName", required: true

    # **Required.**
    # The data type of column.
    member column_types : ::Array((AWS::CleanRoomsML::ColumnType | ::String)), "columnTypes", converter: ::JSON::ArrayConverter(AWS::CleanRoomsML::Converters::ColumnType), required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::ColumnType, ColumnType,
    {UserId, "USER_ID", ""},
    {ItemId, "ITEM_ID", ""},
    {Timestamp, "TIMESTAMP", ""},
    {CategoricalFeature, "CATEGORICAL_FEATURE", ""},
    {NumericalFeature, "NUMERICAL_FEATURE", ""},
  )

  # Provides configuration information for the instances that will perform the
  # compute work.
  module ComputeConfiguration
    module Readers
      define_variant_readers(
        {as_worker, Variants::Worker, AWS::CleanRoomsML::WorkerComputeConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The worker instances that will perform the compute work.
      class Worker
        getter value : AWS::CleanRoomsML::WorkerComputeConfiguration

        def initialize(@value : AWS::CleanRoomsML::WorkerComputeConfiguration)
        end

        include Readers
        override_variant_reader(as_worker, AWS::CleanRoomsML::WorkerComputeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRoomsML::WorkerComputeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Worker | Unknown

    define_variant_factories(
      {worker, Worker, AWS::CleanRoomsML::WorkerComputeConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "worker" then Variants::Worker.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ComputeConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ComputeConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Worker then "worker"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRoomsML::ComputeConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::CleanRoomsML::ComputeConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRoomsML::ComputeConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRoomsML::ComputeConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRoomsML::ComputeConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Configuration information necessary for the configure audience model
  # output.
  class ConfiguredAudienceModelOutputConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member destination : AWS::CleanRoomsML::AudienceDestination, "destination", required: true

    # **Required.**
    # The ARN of the IAM role that can write the Amazon S3 bucket.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::ConfiguredAudienceModelStatus, ConfiguredAudienceModelStatus,
    {Active, "ACTIVE", ""},
  )

  # Information about the configured audience model.
  class ConfiguredAudienceModelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the configured audience model was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the configured audience model was
    # updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The name of the configured audience model.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the audience model that was used to
    # create the configured audience model.
    member audience_model_arn : ::String, "audienceModelArn", required: true

    # **Required.**
    # The output configuration of the configured audience model.
    member output_config : AWS::CleanRoomsML::ConfiguredAudienceModelOutputConfig, "outputConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model that
    # you are interested in.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", required: true

    # **Required.**
    # The status of the configured audience model.
    member status : (AWS::CleanRoomsML::ConfiguredAudienceModelStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::ConfiguredAudienceModelStatus, required: true

    # The description of the configured audience model.
    member description : ::String, "description"

    define_shape_methods
  end

  # Provides summary information about the configured model algorithm
  # association.
  class ConfiguredModelAlgorithmAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the configured model algorithm association was
    # created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the configured model algorithm
    # association was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm
    # association.
    member configured_model_algorithm_association_arn : ::String, "configuredModelAlgorithmAssociationArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm that
    # is being associated.
    member configured_model_algorithm_arn : ::String, "configuredModelAlgorithmArn", required: true

    # **Required.**
    # The name of the configured model algorithm association.
    member name : ::String, "name", required: true

    # **Required.**
    # The membership ID of the member that created the configured model
    # algorithm association.
    member membership_identifier : ::String, "membershipIdentifier", required: true

    # **Required.**
    # The collaboration ID of the collaboration that contains the configured
    # model algorithm association.
    member collaboration_identifier : ::String, "collaborationIdentifier", required: true

    # The description of the configured model algorithm association.
    member description : ::String, "description"

    define_shape_methods
  end

  # Provides summary information about a configured model algorithm.
  class ConfiguredModelAlgorithmSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the configured model algorithm was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the configured model algorithm was
    # updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm.
    member configured_model_algorithm_arn : ::String, "configuredModelAlgorithmArn", required: true

    # **Required.**
    # The name of the configured model algorithm.
    member name : ::String, "name", required: true

    # The description of the configured model algorithm.
    member description : ::String, "description"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You can't complete this action because another resource depends on this
  # resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Provides configuration information for the dockerized container where
  # the model algorithm is stored.
  class ContainerConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The registry path of the docker image that contains the algorithm.
    # Clean Rooms ML currently only supports the `registry/repository[:tag]`
    # image path format. For more information about using images in Clean
    # Rooms ML, see the [Sagemaker API
    # reference](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_AlgorithmSpecification.html#sagemaker-Type-AlgorithmSpecification-TrainingImage).
    member image_uri : ::String, "imageUri", required: true

    # The entrypoint script for a Docker container used to run a training
    # job. This script takes precedence over the default train processing
    # instructions. See How Amazon SageMaker Runs Your Training Image for
    # additional information. For more information, see [How Sagemaker runs
    # your training
    # image](https://docs.aws.amazon.com/sagemaker/latest/dg/your-algorithms-training-algo-dockerfile.html).
    member entrypoint : ::Array(::String), "entrypoint"

    # The arguments for a container used to run a training job. See How
    # Amazon SageMaker Runs Your Training Image for additional information.
    # For more information, see [How Sagemaker runs your training
    # image](https://docs.aws.amazon.com/sagemaker/latest/dg/your-algorithms-training-algo-dockerfile.html).
    member arguments : ::Array(::String), "arguments"

    # A list of metric definition objects. Each object specifies the metric
    # name and regular expressions used to parse algorithm logs. Amazon Web
    # Services Clean Rooms ML publishes each metric to all members' Amazon
    # CloudWatch using IAM role configured in PutMLConfiguration.
    member metric_definitions : ::Array(AWS::CleanRoomsML::MetricDefinition), "metricDefinitions"

    define_shape_methods
  end

  class CreateAudienceModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The start date and time of the training window.
    member training_data_start_time : ::Time, "trainingDataStartTime", converter: AWS::JSON::DateTimeStringConverter

    # The end date and time of the training window.
    member training_data_end_time : ::Time, "trainingDataEndTime", converter: AWS::JSON::DateTimeStringConverter

    # **Required.**
    # The name of the audience model resource.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the training dataset for this
    # audience model.
    member training_dataset_arn : ::String, "trainingDatasetArn", required: true

    # The Amazon Resource Name (ARN) of the KMS key. This key is used to
    # encrypt and decrypt customer-owned data in the trained ML model and
    # the associated data.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The optional metadata that you apply to the resource to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use aws:, AWS:, or any upper or lowercase combination of such
    #   as a prefix for keys as it is reserved for AWS use. You cannot edit
    #   or delete tag keys with this prefix. Values can have this prefix. If
    #   a tag value has aws as its prefix but the key does not, then Clean
    #   Rooms ML considers it to be a user tag and will count against the
    #   limit of 50 tags. Tags with only the key prefix of aws do not count
    #   against your tags per resource limit.
    member tags : ::Hash(::String, ::String), "tags"

    # The description of the audience model.
    member description : ::String, "description"

    define_shape_methods
  end

  class CreateAudienceModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the audience model.
    member audience_model_arn : ::String, "audienceModelArn", required: true

    define_shape_methods
  end

  class CreateConfiguredAudienceModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configured audience model.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the audience model to use for the
    # configured audience model.
    member audience_model_arn : ::String, "audienceModelArn", required: true

    # **Required.**
    # Configure the Amazon S3 location and IAM Role for audiences created
    # using this configured audience model. Each audience will have a unique
    # location. The IAM Role must have `s3:PutObject` permission on the
    # destination Amazon S3 location. If the destination is protected with
    # Amazon S3 KMS-SSE, then the Role must also have the required KMS
    # permissions.
    member output_config : AWS::CleanRoomsML::ConfiguredAudienceModelOutputConfig, "outputConfig", required: true

    # The description of the configured audience model.
    member description : ::String, "description"

    # **Required.**
    # Whether audience metrics are shared.
    member shared_audience_metrics : ::Array((AWS::CleanRoomsML::SharedAudienceMetrics | ::String)), "sharedAudienceMetrics", converter: ::JSON::ArrayConverter(AWS::CleanRoomsML::Converters::SharedAudienceMetrics), required: true

    # The minimum number of users from the seed audience that must match
    # with users in the training data of the audience model. The default
    # value is 500.
    member min_matching_seed_size : ::Int32, "minMatchingSeedSize"

    # Configure the list of output sizes of audiences that can be created
    # using this configured audience model. A request to
    # StartAudienceGenerationJob that uses this configured audience model
    # must have an `audienceSize` selected from this list. You can use the
    # `ABSOLUTE` AudienceSize to configure out audience sizes using the
    # count of identifiers in the output. You can use the `Percentage`
    # AudienceSize to configure sizes in the range 1-100 percent.
    member audience_size_config : AWS::CleanRoomsML::AudienceSizeConfig, "audienceSizeConfig"

    # The optional metadata that you apply to the resource to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use aws:, AWS:, or any upper or lowercase combination of such
    #   as a prefix for keys as it is reserved for AWS use. You cannot edit
    #   or delete tag keys with this prefix. Values can have this prefix. If
    #   a tag value has aws as its prefix but the key does not, then Clean
    #   Rooms ML considers it to be a user tag and will count against the
    #   limit of 50 tags. Tags with only the key prefix of aws do not count
    #   against your tags per resource limit.
    member tags : ::Hash(::String, ::String), "tags"

    # Configure how the service tags audience generation jobs created using
    # this configured audience model. If you specify `NONE`, the tags from
    # the StartAudienceGenerationJob request determine the tags of the
    # audience generation job. If you specify `FROM_PARENT_RESOURCE`, the
    # audience generation job inherits the tags from the configured audience
    # model, by default. Tags in the StartAudienceGenerationJob will
    # override the default.
    #
    # When the client is in a different account than the configured audience
    # model, the tags from the client are never applied to a resource in the
    # caller's account.
    member child_resource_tag_on_create_policy : (AWS::CleanRoomsML::TagOnCreatePolicy | ::String), "childResourceTagOnCreatePolicy", converter: AWS::CleanRoomsML::Converters::TagOnCreatePolicy

    define_shape_methods
  end

  class CreateConfiguredAudienceModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", required: true

    define_shape_methods
  end

  class CreateConfiguredModelAlgorithmAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The membership ID of the member who is associating this configured
    # model algorithm.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm that
    # you want to associate.
    member configured_model_algorithm_arn : ::String, "configuredModelAlgorithmArn", required: true

    # **Required.**
    # The name of the configured model algorithm association.
    member name : ::String, "name", required: true

    # The description of the configured model algorithm association.
    member description : ::String, "description"

    # Specifies the privacy configuration information for the configured
    # model algorithm association. This information includes the maximum
    # data size that can be exported.
    member privacy_configuration : AWS::CleanRoomsML::PrivacyConfiguration, "privacyConfiguration"

    # The optional metadata that you apply to the resource to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use aws:, AWS:, or any upper or lowercase combination of such
    #   as a prefix for keys as it is reserved for AWS use. You cannot edit
    #   or delete tag keys with this prefix. Values can have this prefix. If
    #   a tag value has aws as its prefix but the key does not, then Clean
    #   Rooms ML considers it to be a user tag and will count against the
    #   limit of 50 tags. Tags with only the key prefix of aws do not count
    #   against your tags per resource limit.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateConfiguredModelAlgorithmAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm
    # association.
    member configured_model_algorithm_association_arn : ::String, "configuredModelAlgorithmAssociationArn", required: true

    define_shape_methods
  end

  class CreateConfiguredModelAlgorithmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configured model algorithm.
    member name : ::String, "name", required: true

    # The description of the configured model algorithm.
    member description : ::String, "description"

    # **Required.**
    # The Amazon Resource Name (ARN) of the role that is used to access the
    # repository.
    member role_arn : ::String, "roleArn", required: true

    # Configuration information for the training container, including
    # entrypoints and arguments.
    member training_container_config : AWS::CleanRoomsML::ContainerConfig, "trainingContainerConfig"

    # Configuration information for the inference container that is used
    # when you run an inference job on a configured model algorithm.
    member inference_container_config : AWS::CleanRoomsML::InferenceContainerConfig, "inferenceContainerConfig"

    # The optional metadata that you apply to the resource to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use aws:, AWS:, or any upper or lowercase combination of such
    #   as a prefix for keys as it is reserved for AWS use. You cannot edit
    #   or delete tag keys with this prefix. Values can have this prefix. If
    #   a tag value has aws as its prefix but the key does not, then Clean
    #   Rooms ML considers it to be a user tag and will count against the
    #   limit of 50 tags. Tags with only the key prefix of aws do not count
    #   against your tags per resource limit.
    member tags : ::Hash(::String, ::String), "tags"

    # The Amazon Resource Name (ARN) of the KMS key. This key is used to
    # encrypt and decrypt customer-owned data in the configured ML model
    # algorithm and associated data.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  class CreateConfiguredModelAlgorithmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm.
    member configured_model_algorithm_arn : ::String, "configuredModelAlgorithmArn", required: true

    define_shape_methods
  end

  class CreateMLInputChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The membership ID of the member that is creating the ML input channel.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The associated configured model algorithms that are necessary to
    # create this ML input channel.
    member configured_model_algorithm_associations : ::Array(::String), "configuredModelAlgorithmAssociations", required: true

    # **Required.**
    # The input data that is used to create this ML input channel.
    member input_channel : AWS::CleanRoomsML::InputChannel, "inputChannel", required: true

    # **Required.**
    # The name of the ML input channel.
    member name : ::String, "name", required: true

    # **Required.**
    # The number of days that the data in the ML input channel is retained.
    member retention_in_days : ::Int32, "retentionInDays", required: true

    # The description of the ML input channel.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the KMS key that is used to access
    # the input channel.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The optional metadata that you apply to the resource to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use aws:, AWS:, or any upper or lowercase combination of such
    #   as a prefix for keys as it is reserved for AWS use. You cannot edit
    #   or delete tag keys with this prefix. Values can have this prefix. If
    #   a tag value has aws as its prefix but the key does not, then Clean
    #   Rooms ML considers it to be a user tag and will count against the
    #   limit of 50 tags. Tags with only the key prefix of aws do not count
    #   against your tags per resource limit.
    member tags : ::Hash(::String, ::String), "tags"

    # The payer configuration for the ML input channel. Determines which
    # member account pays for compute and synthetic data costs.
    member payer_configuration : AWS::CleanRoomsML::PayerConfiguration, "payerConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " membership_identifier="
      @membership_identifier.inspect(io)
      io << ", configured_model_algorithm_associations="
      @configured_model_algorithm_associations.inspect(io)
      io << ", input_channel="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", retention_in_days="
      @retention_in_days.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", payer_configuration="
      @payer_configuration.inspect(io)
      io << ">"
    end
  end

  class CreateMLInputChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ML input channel.
    member ml_input_channel_arn : ::String, "mlInputChannelArn", required: true

    define_shape_methods
  end

  class CreateTrainedModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The membership ID of the member that is creating the trained model.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The name of the trained model.
    member name : ::String, "name", required: true

    # **Required.**
    # The associated configured model algorithm used to train this model.
    member configured_model_algorithm_association_arn : ::String, "configuredModelAlgorithmAssociationArn", required: true

    # Algorithm-specific parameters that influence the quality of the model.
    # You set hyperparameters before you start the learning process.
    member hyperparameters : ::Hash(::String, ::String), "hyperparameters"

    # The environment variables to set in the Docker container.
    member environment : ::Hash(::String, ::String), "environment"

    # **Required.**
    # Information about the EC2 resources that are used to train this model.
    member resource_config : AWS::CleanRoomsML::ResourceConfig, "resourceConfig", required: true

    # The criteria that is used to stop model training.
    member stopping_condition : AWS::CleanRoomsML::StoppingCondition, "stoppingCondition"

    # Specifies the incremental training data channels for the trained
    # model.
    #
    # Incremental training allows you to create a new trained model with
    # updates without retraining from scratch. You can specify up to one
    # incremental training data channel that references a previously trained
    # model and its version.
    #
    # Limit: Maximum of 20 channels total (including both
    # `incrementalTrainingDataChannels` and `dataChannels`).
    member incremental_training_data_channels : ::Array(AWS::CleanRoomsML::IncrementalTrainingDataChannel), "incrementalTrainingDataChannels"

    # **Required.**
    # Defines the data channels that are used as input for the trained model
    # request.
    #
    # Limit: Maximum of 20 channels total (including both `dataChannels` and
    # `incrementalTrainingDataChannels`).
    member data_channels : ::Array(AWS::CleanRoomsML::ModelTrainingDataChannel), "dataChannels", required: true

    # The input mode for accessing the training data. This parameter
    # determines how the training data is made available to the training
    # algorithm. Valid values are:
    #
    # - `File` - The training data is downloaded to the training instance
    #   and made available as files.
    # - `FastFile` - The training data is streamed directly from Amazon S3
    #   to the training algorithm, providing faster access for large
    #   datasets.
    # - `Pipe` - The training data is streamed to the training algorithm
    #   using named pipes, which can improve performance for certain
    #   algorithms.
    member training_input_mode : (AWS::CleanRoomsML::TrainingInputMode | ::String), "trainingInputMode", converter: AWS::CleanRoomsML::Converters::TrainingInputMode

    # The description of the trained model.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the KMS key. This key is used to
    # encrypt and decrypt customer-owned data in the trained ML model and
    # the associated data.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The optional metadata that you apply to the resource to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use aws:, AWS:, or any upper or lowercase combination of such
    #   as a prefix for keys as it is reserved for AWS use. You cannot edit
    #   or delete tag keys with this prefix. Values can have this prefix. If
    #   a tag value has aws as its prefix but the key does not, then Clean
    #   Rooms ML considers it to be a user tag and will count against the
    #   limit of 50 tags. Tags with only the key prefix of aws do not count
    #   against your tags per resource limit.
    member tags : ::Hash(::String, ::String), "tags"

    # The account ID of the member that is responsible for paying for model
    # training costs.
    member ml_model_training_payer_account_id : ::String, "mlModelTrainingPayerAccountId"

    define_shape_methods
  end

  class CreateTrainedModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model.
    member trained_model_arn : ::String, "trainedModelArn", required: true

    # The unique version identifier assigned to the newly created trained
    # model. This identifier can be used to reference this specific version
    # of the trained model in subsequent operations such as inference jobs
    # or incremental training.
    #
    # The initial version identifier for the base version of the trained
    # model is "NULL".
    member version_identifier : ::String, "versionIdentifier"

    define_shape_methods
  end

  class CreateTrainingDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the training dataset. This name must be unique in your
    # account and region.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the IAM role that Clean Rooms ML can assume to read the
    # data referred to in the `dataSource` field of each dataset.
    #
    # Passing a role across AWS accounts is not allowed. If you pass a role
    # that isn't in your account, you get an `AccessDeniedException` error.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # An array of information that lists the Dataset objects, which
    # specifies the dataset type and details on its location and schema. You
    # must provide a role that has read access to these tables.
    member training_data : ::Array(AWS::CleanRoomsML::Dataset), "trainingData", required: true

    # The optional metadata that you apply to the resource to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use aws:, AWS:, or any upper or lowercase combination of such
    #   as a prefix for keys as it is reserved for AWS use. You cannot edit
    #   or delete tag keys with this prefix. Values can have this prefix. If
    #   a tag value has aws as its prefix but the key does not, then Clean
    #   Rooms ML considers it to be a user tag and will count against the
    #   limit of 50 tags. Tags with only the key prefix of aws do not count
    #   against your tags per resource limit.
    member tags : ::Hash(::String, ::String), "tags"

    # The description of the training dataset.
    member description : ::String, "description"

    define_shape_methods
  end

  class CreateTrainingDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the training dataset resource.
    member training_dataset_arn : ::String, "trainingDatasetArn", required: true

    define_shape_methods
  end

  # The configuration for defining custom patterns to be redacted from logs
  # and error messages. This is for the CUSTOM config under
  # entitiesToRedact. Both CustomEntityConfig and entitiesToRedact need to
  # be present or not present.
  class CustomEntityConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Defines data identifiers for the custom entity configuration. Provide
    # this only if CUSTOM redaction is configured.
    member custom_data_identifiers : ::Array(::String), "customDataIdentifiers", required: true

    define_shape_methods
  end

  # Privacy evaluation scores that measure the privacy characteristics of
  # the generated synthetic data, including assessments of potential privacy
  # risks such as membership inference attacks.
  class DataPrivacyScores
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Scores that evaluate the vulnerability of the synthetic data to
    # membership inference attacks, which attempt to determine whether a
    # specific individual was a member of the original dataset.
    member membership_inference_attack_scores : ::Array(AWS::CleanRoomsML::MembershipInferenceAttackScore), "membershipInferenceAttackScores", required: true

    define_shape_methods
  end

  # Defines information about the Glue data source that contains the
  # training data.
  class DataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A GlueDataSource object that defines the catalog ID, database name,
    # and table name for the training data.
    member glue_data_source : AWS::CleanRoomsML::GlueDataSource, "glueDataSource", required: true

    define_shape_methods
  end

  # Defines where the training dataset is located, what type of data it
  # contains, and how to access the data.
  class Dataset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # What type of information is found in the dataset.
    member type_ : (AWS::CleanRoomsML::DatasetType | ::String), "type", converter: AWS::CleanRoomsML::Converters::DatasetType, required: true

    # **Required.**
    # A DatasetInputConfig object that defines the data source and schema
    # mapping.
    member input_config : AWS::CleanRoomsML::DatasetInputConfig, "inputConfig", required: true

    define_shape_methods
  end

  # Defines the Glue data source and schema mapping information.
  class DatasetInputConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The schema information for the training data.
    member schema : ::Array(AWS::CleanRoomsML::ColumnSchema), "schema", required: true

    # **Required.**
    # A DataSource object that specifies the Glue data source for the
    # training data.
    member data_source : AWS::CleanRoomsML::DataSource, "dataSource", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::DatasetType, DatasetType,
    {Interactions, "INTERACTIONS", ""},
  )

  class DeleteAudienceGenerationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the audience generation job that you
    # want to delete.
    member audience_generation_job_arn : ::String, "audienceGenerationJobArn", ignore_serialize: true, required: true, http: {location: :label, wire: "audienceGenerationJobArn"}

    define_shape_methods
  end

  class DeleteAudienceModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the audience model that you want to
    # delete.
    member audience_model_arn : ::String, "audienceModelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "audienceModelArn"}

    define_shape_methods
  end

  class DeleteConfiguredAudienceModelPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model policy
    # that you want to delete.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredAudienceModelArn"}

    define_shape_methods
  end

  class DeleteConfiguredAudienceModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model that
    # you want to delete.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredAudienceModelArn"}

    define_shape_methods
  end

  class DeleteConfiguredModelAlgorithmAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm
    # association that you want to delete.
    member configured_model_algorithm_association_arn : ::String, "configuredModelAlgorithmAssociationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredModelAlgorithmAssociationArn"}

    # **Required.**
    # The membership ID of the member that is deleting the configured model
    # algorithm association.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class DeleteConfiguredModelAlgorithmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm that
    # you want to delete.
    member configured_model_algorithm_arn : ::String, "configuredModelAlgorithmArn", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredModelAlgorithmArn"}

    define_shape_methods
  end

  class DeleteMLConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The membership ID of the of the member that is deleting the ML
    # modeling configuration.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class DeleteMLInputChannelDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the ML input channel that you want
    # to delete.
    member ml_input_channel_arn : ::String, "mlInputChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "mlInputChannelArn"}

    # **Required.**
    # The membership ID of the membership that contains the ML input channel
    # you want to delete.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class DeleteTrainedModelOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model whose output you
    # want to delete.
    member trained_model_arn : ::String, "trainedModelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "trainedModelArn"}

    # **Required.**
    # The membership ID of the member that is deleting the trained model
    # output.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # The version identifier of the trained model to delete. If not
    # specified, the operation will delete the base version of the trained
    # model. When specified, only the particular version will be deleted.
    member version_identifier : ::String, "versionIdentifier", ignore_serialize: true, http: {location: :query, wire: "versionIdentifier"}

    define_shape_methods
  end

  class DeleteTrainingDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the training dataset that you want
    # to delete.
    member training_dataset_arn : ::String, "trainingDatasetArn", ignore_serialize: true, required: true, http: {location: :label, wire: "trainingDatasetArn"}

    define_shape_methods
  end

  # The Amazon S3 location where the exported model artifacts are stored.
  class Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member s3_destination : AWS::CleanRoomsML::S3ConfigMap, "s3Destination", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::EntityType, EntityType,
    {AllPersonallyIdentifiableInformation, "ALL_PERSONALLY_IDENTIFIABLE_INFORMATION", ""},
    {Numbers, "NUMBERS", ""},
    {Custom, "CUSTOM", ""},
  )

  class GetAudienceGenerationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the audience generation job that you
    # are interested in.
    member audience_generation_job_arn : ::String, "audienceGenerationJobArn", ignore_serialize: true, required: true, http: {location: :label, wire: "audienceGenerationJobArn"}

    define_shape_methods
  end

  class GetAudienceGenerationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the audience generation job was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the audience generation job was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the audience generation job.
    member audience_generation_job_arn : ::String, "audienceGenerationJobArn", required: true

    # **Required.**
    # The name of the audience generation job.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the audience generation job.
    member status : (AWS::CleanRoomsML::AudienceGenerationJobStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::AudienceGenerationJobStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model used
    # for this audience generation job.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", required: true

    # The description of the audience generation job.
    member description : ::String, "description"

    # Details about the status of the audience generation job.
    member status_details : AWS::CleanRoomsML::StatusDetails, "statusDetails"

    # The seed audience that was used for this audience generation job. This
    # field will be null if the account calling the API is the account that
    # started this audience generation job.
    member seed_audience : AWS::CleanRoomsML::AudienceGenerationJobDataSource, "seedAudience"

    # Configure whether the seed users are included in the output audience.
    # By default, Clean Rooms ML removes seed users from the output
    # audience. If you specify `TRUE`, the seed users will appear first in
    # the output. Clean Rooms ML does not explicitly reveal whether a user
    # was in the seed, but the recipient of the audience will know that the
    # first `minimumSeedSize` count of users are from the seed.
    member include_seed_in_output : ::Bool, "includeSeedInOutput"

    # The identifier of the collaboration that this audience generation job
    # is associated with.
    member collaboration_id : ::String, "collaborationId"

    # The relevance scores for different audience sizes and the recall score
    # of the generated audience.
    member metrics : AWS::CleanRoomsML::AudienceQualityMetrics, "metrics"

    # The AWS account that started this audience generation job.
    member started_by : ::String, "startedBy"

    # The tags that are associated to this audience generation job.
    member tags : ::Hash(::String, ::String), "tags"

    # The unique identifier of the protected query for this audience
    # generation job.
    member protected_query_identifier : ::String, "protectedQueryIdentifier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " create_time="
      @create_time.inspect(io)
      io << ", update_time="
      @update_time.inspect(io)
      io << ", audience_generation_job_arn="
      @audience_generation_job_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", configured_audience_model_arn="
      @configured_audience_model_arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", status_details="
      @status_details.inspect(io)
      io << ", seed_audience="
      io << "[REDACTED]"
      io << ", include_seed_in_output="
      @include_seed_in_output.inspect(io)
      io << ", collaboration_id="
      @collaboration_id.inspect(io)
      io << ", metrics="
      @metrics.inspect(io)
      io << ", started_by="
      @started_by.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", protected_query_identifier="
      @protected_query_identifier.inspect(io)
      io << ">"
    end
  end

  class GetAudienceModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the audience model that you are
    # interested in.
    member audience_model_arn : ::String, "audienceModelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "audienceModelArn"}

    define_shape_methods
  end

  class GetAudienceModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the audience model was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the audience model was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the audience model.
    member audience_model_arn : ::String, "audienceModelArn", required: true

    # **Required.**
    # The name of the audience model.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the training dataset that was used
    # for this audience model.
    member training_dataset_arn : ::String, "trainingDatasetArn", required: true

    # **Required.**
    # The status of the audience model.
    member status : (AWS::CleanRoomsML::AudienceModelStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::AudienceModelStatus, required: true

    # The start date specified for the training window.
    member training_data_start_time : ::Time, "trainingDataStartTime", converter: AWS::JSON::DateTimeStringConverter

    # The end date specified for the training window.
    member training_data_end_time : ::Time, "trainingDataEndTime", converter: AWS::JSON::DateTimeStringConverter

    # Details about the status of the audience model.
    member status_details : AWS::CleanRoomsML::StatusDetails, "statusDetails"

    # The KMS key ARN used for the audience model.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The tags that are assigned to the audience model.
    member tags : ::Hash(::String, ::String), "tags"

    # The description of the audience model.
    member description : ::String, "description"

    define_shape_methods
  end

  class GetCollaborationConfiguredModelAlgorithmAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm
    # association that you want to return information about.
    member configured_model_algorithm_association_arn : ::String, "configuredModelAlgorithmAssociationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredModelAlgorithmAssociationArn"}

    # **Required.**
    # The collaboration ID for the collaboration that contains the
    # configured model algorithm association that you want to return
    # information about.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    define_shape_methods
  end

  class GetCollaborationConfiguredModelAlgorithmAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the configured model algorithm association was
    # created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the configured model algorithm
    # association was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm
    # association.
    member configured_model_algorithm_association_arn : ::String, "configuredModelAlgorithmAssociationArn", required: true

    # **Required.**
    # The membership ID of the member that created the configured model
    # algorithm association.
    member membership_identifier : ::String, "membershipIdentifier", required: true

    # **Required.**
    # The collaboration ID of the collaboration that contains the configured
    # model algorithm association.
    member collaboration_identifier : ::String, "collaborationIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm
    # association.
    member configured_model_algorithm_arn : ::String, "configuredModelAlgorithmArn", required: true

    # **Required.**
    # The name of the configured model algorithm association.
    member name : ::String, "name", required: true

    # **Required.**
    # The account ID of the member that created the configured model
    # algorithm association.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # The description of the configured model algorithm association.
    member description : ::String, "description"

    member privacy_configuration : AWS::CleanRoomsML::PrivacyConfiguration, "privacyConfiguration"

    define_shape_methods
  end

  class GetCollaborationMLInputChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the ML input channel that you want
    # to get.
    member ml_input_channel_arn : ::String, "mlInputChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "mlInputChannelArn"}

    # **Required.**
    # The collaboration ID of the collaboration that contains the ML input
    # channel that you want to get.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    define_shape_methods
  end

  class GetCollaborationMLInputChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The membership ID of the membership that contains the ML input
    # channel.
    member membership_identifier : ::String, "membershipIdentifier", required: true

    # **Required.**
    # The collaboration ID of the collaboration that contains the ML input
    # channel.
    member collaboration_identifier : ::String, "collaborationIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ML input channel.
    member ml_input_channel_arn : ::String, "mlInputChannelArn", required: true

    # **Required.**
    # The name of the ML input channel.
    member name : ::String, "name", required: true

    # **Required.**
    # The configured model algorithm associations that were used to create
    # the ML input channel.
    member configured_model_algorithm_associations : ::Array(::String), "configuredModelAlgorithmAssociations", required: true

    # **Required.**
    # The status of the ML input channel.
    member status : (AWS::CleanRoomsML::MLInputChannelStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::MLInputChannelStatus, required: true

    # **Required.**
    # The number of days to retain the data for the ML input channel.
    member retention_in_days : ::Int32, "retentionInDays", required: true

    # **Required.**
    # The time at which the ML input channel was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the ML input channel was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The account ID of the member who created the ML input channel.
    member creator_account_id : ::String, "creatorAccountId", required: true

    member status_details : AWS::CleanRoomsML::StatusDetails, "statusDetails"

    # The number of records in the ML input channel.
    member number_of_records : ::Int64, "numberOfRecords"

    # Returns the privacy budgets that control access to this Clean Rooms ML
    # input channel. Use these budgets to monitor and limit resource
    # consumption over specified time periods.
    member privacy_budgets : AWS::CleanRoomsML::PrivacyBudgets::Type, "privacyBudgets", converter: AWS::CleanRoomsML::PrivacyBudgets

    # The description of the ML input channel.
    member description : ::String, "description"

    # The synthetic data configuration for this ML input channel, including
    # parameters for generating privacy-preserving synthetic data and
    # evaluation scores for measuring the privacy of the generated data.
    member synthetic_data_configuration : AWS::CleanRoomsML::SyntheticDataConfiguration, "syntheticDataConfiguration"

    # The payer configuration for the ML input channel.
    member payer_configuration : AWS::CleanRoomsML::PayerConfiguration, "payerConfiguration"

    define_shape_methods
  end

  class GetCollaborationTrainedModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model that you want to
    # return information about.
    member trained_model_arn : ::String, "trainedModelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "trainedModelArn"}

    # **Required.**
    # The collaboration ID that contains the trained model that you want to
    # return information about.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # The version identifier of the trained model to retrieve. If not
    # specified, the operation returns information about the latest version
    # of the trained model.
    member version_identifier : ::String, "versionIdentifier", ignore_serialize: true, http: {location: :query, wire: "versionIdentifier"}

    define_shape_methods
  end

  class GetCollaborationTrainedModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The membership ID of the member that created the trained model.
    member membership_identifier : ::String, "membershipIdentifier", required: true

    # **Required.**
    # The collaboration ID of the collaboration that contains the trained
    # model.
    member collaboration_identifier : ::String, "collaborationIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model.
    member trained_model_arn : ::String, "trainedModelArn", required: true

    # **Required.**
    # The name of the trained model.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the trained model.
    member status : (AWS::CleanRoomsML::TrainedModelStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::TrainedModelStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm
    # association that was used to create this trained model.
    member configured_model_algorithm_association_arn : ::String, "configuredModelAlgorithmAssociationArn", required: true

    # **Required.**
    # The time at which the trained model was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the trained model was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The account ID of the member that created the trained model.
    member creator_account_id : ::String, "creatorAccountId", required: true

    # The version identifier of the trained model. This unique identifier
    # distinguishes this version from other versions of the same trained
    # model.
    member version_identifier : ::String, "versionIdentifier"

    # Information about the incremental training data channels used to
    # create this version of the trained model. This includes details about
    # the base model that was used for incremental training and the channel
    # configuration.
    member incremental_training_data_channels : ::Array(AWS::CleanRoomsML::IncrementalTrainingDataChannelOutput), "incrementalTrainingDataChannels"

    # The description of the trained model.
    member description : ::String, "description"

    member status_details : AWS::CleanRoomsML::StatusDetails, "statusDetails"

    # The EC2 resource configuration that was used to train this model.
    member resource_config : AWS::CleanRoomsML::ResourceConfig, "resourceConfig"

    # The input mode that was used for accessing the training data when this
    # trained model was created. This indicates how the training data was
    # made available to the training algorithm.
    member training_input_mode : (AWS::CleanRoomsML::TrainingInputMode | ::String), "trainingInputMode", converter: AWS::CleanRoomsML::Converters::TrainingInputMode

    # The stopping condition that determined when model training ended.
    member stopping_condition : AWS::CleanRoomsML::StoppingCondition, "stoppingCondition"

    # The status of the model metrics.
    member metrics_status : (AWS::CleanRoomsML::MetricsStatus | ::String), "metricsStatus", converter: AWS::CleanRoomsML::Converters::MetricsStatus

    # Details about the status information for the model metrics.
    member metrics_status_details : ::String, "metricsStatusDetails"

    # Status information for the logs.
    member logs_status : (AWS::CleanRoomsML::LogsStatus | ::String), "logsStatus", converter: AWS::CleanRoomsML::Converters::LogsStatus

    # Details about the status information for the logs.
    member logs_status_details : ::String, "logsStatusDetails"

    # Information about the training container image.
    member training_container_image_digest : ::String, "trainingContainerImageDigest"

    # The account ID of the member that is responsible for paying for model
    # training costs.
    member ml_model_training_payer_account_id : ::String, "mlModelTrainingPayerAccountId"

    define_shape_methods
  end

  class GetConfiguredAudienceModelPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model that
    # you are interested in.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredAudienceModelArn"}

    define_shape_methods
  end

  class GetConfiguredAudienceModelPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", required: true

    # **Required.**
    # The configured audience model policy. This is a JSON IAM resource
    # policy.
    member configured_audience_model_policy : ::String, "configuredAudienceModelPolicy", required: true

    # **Required.**
    # A cryptographic hash of the contents of the policy used to prevent
    # unexpected concurrent modification of the policy.
    member policy_hash : ::String, "policyHash", required: true

    define_shape_methods
  end

  class GetConfiguredAudienceModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model that
    # you are interested in.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredAudienceModelArn"}

    define_shape_methods
  end

  class GetConfiguredAudienceModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the configured audience model was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the configured audience model was
    # updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", required: true

    # **Required.**
    # The name of the configured audience model.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the audience model used for this
    # configured audience model.
    member audience_model_arn : ::String, "audienceModelArn", required: true

    # **Required.**
    # The output configuration of the configured audience model
    member output_config : AWS::CleanRoomsML::ConfiguredAudienceModelOutputConfig, "outputConfig", required: true

    # **Required.**
    # The status of the configured audience model.
    member status : (AWS::CleanRoomsML::ConfiguredAudienceModelStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::ConfiguredAudienceModelStatus, required: true

    # **Required.**
    # Whether audience metrics are shared.
    member shared_audience_metrics : ::Array((AWS::CleanRoomsML::SharedAudienceMetrics | ::String)), "sharedAudienceMetrics", converter: ::JSON::ArrayConverter(AWS::CleanRoomsML::Converters::SharedAudienceMetrics), required: true

    # The description of the configured audience model.
    member description : ::String, "description"

    # The minimum number of users from the seed audience that must match
    # with users in the training data of the audience model.
    member min_matching_seed_size : ::Int32, "minMatchingSeedSize"

    # The list of output sizes of audiences that can be created using this
    # configured audience model. A request to StartAudienceGenerationJob
    # that uses this configured audience model must have an `audienceSize`
    # selected from this list. You can use the `ABSOLUTE` AudienceSize to
    # configure out audience sizes using the count of identifiers in the
    # output. You can use the `Percentage` AudienceSize to configure sizes
    # in the range 1-100 percent.
    member audience_size_config : AWS::CleanRoomsML::AudienceSizeConfig, "audienceSizeConfig"

    # The tags that are associated to this configured audience model.
    member tags : ::Hash(::String, ::String), "tags"

    # Provides the `childResourceTagOnCreatePolicy` that was used for this
    # configured audience model.
    member child_resource_tag_on_create_policy : (AWS::CleanRoomsML::TagOnCreatePolicy | ::String), "childResourceTagOnCreatePolicy", converter: AWS::CleanRoomsML::Converters::TagOnCreatePolicy

    define_shape_methods
  end

  class GetConfiguredModelAlgorithmAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm
    # association that you want to return information about.
    member configured_model_algorithm_association_arn : ::String, "configuredModelAlgorithmAssociationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredModelAlgorithmAssociationArn"}

    # **Required.**
    # The membership ID of the member that created the configured model
    # algorithm association.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class GetConfiguredModelAlgorithmAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the configured model algorithm association was
    # created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the configured model algorithm
    # association was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm
    # association.
    member configured_model_algorithm_association_arn : ::String, "configuredModelAlgorithmAssociationArn", required: true

    # **Required.**
    # The membership ID of the member that created the configured model
    # algorithm association.
    member membership_identifier : ::String, "membershipIdentifier", required: true

    # **Required.**
    # The collaboration ID of the collaboration that contains the configured
    # model algorithm association.
    member collaboration_identifier : ::String, "collaborationIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm that
    # was associated to the collaboration.
    member configured_model_algorithm_arn : ::String, "configuredModelAlgorithmArn", required: true

    # **Required.**
    # The name of the configured model algorithm association.
    member name : ::String, "name", required: true

    # The privacy configuration information for the configured model
    # algorithm association.
    member privacy_configuration : AWS::CleanRoomsML::PrivacyConfiguration, "privacyConfiguration"

    # The description of the configured model algorithm association.
    member description : ::String, "description"

    # The optional metadata that you applied to the resource to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use aws:, AWS:, or any upper or lowercase combination of such
    #   as a prefix for keys as it is reserved for AWS use. You cannot edit
    #   or delete tag keys with this prefix. Values can have this prefix. If
    #   a tag value has aws as its prefix but the key does not, then Clean
    #   Rooms ML considers it to be a user tag and will count against the
    #   limit of 50 tags. Tags with only the key prefix of aws do not count
    #   against your tags per resource limit.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetConfiguredModelAlgorithmRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm that
    # you want to return information about.
    member configured_model_algorithm_arn : ::String, "configuredModelAlgorithmArn", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredModelAlgorithmArn"}

    define_shape_methods
  end

  class GetConfiguredModelAlgorithmResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the configured model algorithm was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the configured model algorithm was
    # updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm.
    member configured_model_algorithm_arn : ::String, "configuredModelAlgorithmArn", required: true

    # **Required.**
    # The name of the configured model algorithm.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the service role that was used to
    # create the configured model algorithm.
    member role_arn : ::String, "roleArn", required: true

    # The configuration information of the training container for the
    # configured model algorithm.
    member training_container_config : AWS::CleanRoomsML::ContainerConfig, "trainingContainerConfig"

    # Configuration information for the inference container.
    member inference_container_config : AWS::CleanRoomsML::InferenceContainerConfig, "inferenceContainerConfig"

    # The description of the configured model algorithm.
    member description : ::String, "description"

    # The optional metadata that you applied to the resource to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use aws:, AWS:, or any upper or lowercase combination of such
    #   as a prefix for keys as it is reserved for AWS use. You cannot edit
    #   or delete tag keys with this prefix. Values can have this prefix. If
    #   a tag value has aws as its prefix but the key does not, then Clean
    #   Rooms ML considers it to be a user tag and will count against the
    #   limit of 50 tags. Tags with only the key prefix of aws do not count
    #   against your tags per resource limit.
    member tags : ::Hash(::String, ::String), "tags"

    # The Amazon Resource Name (ARN) of the KMS key. This key is used to
    # encrypt and decrypt customer-owned data in the configured ML model and
    # associated data.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  class GetMLConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The membership ID of the member that owns the ML configuration you
    # want to return information about.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class GetMLConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The membership ID of the member that owns the ML configuration you
    # requested.
    member membership_identifier : ::String, "membershipIdentifier", required: true

    # **Required.**
    # The Amazon S3 location where ML model output is stored.
    member default_output_location : AWS::CleanRoomsML::MLOutputConfiguration, "defaultOutputLocation", required: true

    # **Required.**
    # The time at which the ML configuration was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the ML configuration was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class GetMLInputChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the ML input channel that you want
    # to get.
    member ml_input_channel_arn : ::String, "mlInputChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "mlInputChannelArn"}

    # **Required.**
    # The membership ID of the membership that contains the ML input channel
    # that you want to get.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class GetMLInputChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The membership ID of the membership that contains the ML input
    # channel.
    member membership_identifier : ::String, "membershipIdentifier", required: true

    # **Required.**
    # The collaboration ID of the collaboration that contains the ML input
    # channel.
    member collaboration_identifier : ::String, "collaborationIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ML input channel.
    member ml_input_channel_arn : ::String, "mlInputChannelArn", required: true

    # **Required.**
    # The name of the ML input channel.
    member name : ::String, "name", required: true

    # **Required.**
    # The configured model algorithm associations that were used to create
    # the ML input channel.
    member configured_model_algorithm_associations : ::Array(::String), "configuredModelAlgorithmAssociations", required: true

    # **Required.**
    # The status of the ML input channel.
    member status : (AWS::CleanRoomsML::MLInputChannelStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::MLInputChannelStatus, required: true

    # **Required.**
    # The number of days to keep the data in the ML input channel.
    member retention_in_days : ::Int32, "retentionInDays", required: true

    # **Required.**
    # The time at which the ML input channel was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the ML input channel was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The input channel that was used to create the ML input channel.
    member input_channel : AWS::CleanRoomsML::InputChannel, "inputChannel", required: true

    member status_details : AWS::CleanRoomsML::StatusDetails, "statusDetails"

    # The number of records in the ML input channel.
    member number_of_records : ::Int64, "numberOfRecords"

    # Returns the privacy budgets that control access to this Clean Rooms ML
    # input channel. Use these budgets to monitor and limit resource
    # consumption over specified time periods.
    member privacy_budgets : AWS::CleanRoomsML::PrivacyBudgets::Type, "privacyBudgets", converter: AWS::CleanRoomsML::PrivacyBudgets

    # The description of the ML input channel.
    member description : ::String, "description"

    # The synthetic data configuration for this ML input channel, including
    # parameters for generating privacy-preserving synthetic data and
    # evaluation scores for measuring the privacy of the generated data.
    member synthetic_data_configuration : AWS::CleanRoomsML::SyntheticDataConfiguration, "syntheticDataConfiguration"

    # The payer configuration for the ML input channel.
    member payer_configuration : AWS::CleanRoomsML::PayerConfiguration, "payerConfiguration"

    # The ID of the protected query that was used to create the ML input
    # channel.
    member protected_query_identifier : ::String, "protectedQueryIdentifier"

    # The number of files in the ML input channel.
    member number_of_files : ::Float64, "numberOfFiles", converter: AWS::JSON::Float64Converter

    # The size, in GB, of the ML input channel.
    member size_in_gb : ::Float64, "sizeInGb", converter: AWS::JSON::Float64Converter

    # The Amazon Resource Name (ARN) of the KMS key that was used to create
    # the ML input channel.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The optional metadata that you applied to the resource to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use aws:, AWS:, or any upper or lowercase combination of such
    #   as a prefix for keys as it is reserved for AWS use. You cannot edit
    #   or delete tag keys with this prefix. Values can have this prefix. If
    #   a tag value has aws as its prefix but the key does not, then Clean
    #   Rooms ML considers it to be a user tag and will count against the
    #   limit of 50 tags. Tags with only the key prefix of aws do not count
    #   against your tags per resource limit.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " membership_identifier="
      @membership_identifier.inspect(io)
      io << ", collaboration_identifier="
      @collaboration_identifier.inspect(io)
      io << ", ml_input_channel_arn="
      @ml_input_channel_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", configured_model_algorithm_associations="
      @configured_model_algorithm_associations.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", retention_in_days="
      @retention_in_days.inspect(io)
      io << ", create_time="
      @create_time.inspect(io)
      io << ", update_time="
      @update_time.inspect(io)
      io << ", input_channel="
      io << "[REDACTED]"
      io << ", status_details="
      @status_details.inspect(io)
      io << ", number_of_records="
      @number_of_records.inspect(io)
      io << ", privacy_budgets="
      @privacy_budgets.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", synthetic_data_configuration="
      @synthetic_data_configuration.inspect(io)
      io << ", payer_configuration="
      @payer_configuration.inspect(io)
      io << ", protected_query_identifier="
      @protected_query_identifier.inspect(io)
      io << ", number_of_files="
      @number_of_files.inspect(io)
      io << ", size_in_gb="
      @size_in_gb.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class GetTrainedModelInferenceJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Provides the membership ID of the membership that contains the trained
    # model inference job that you are interested in.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # Provides the Amazon Resource Name (ARN) of the trained model inference
    # job that you are interested in.
    member trained_model_inference_job_arn : ::String, "trainedModelInferenceJobArn", ignore_serialize: true, required: true, http: {location: :label, wire: "trainedModelInferenceJobArn"}

    define_shape_methods
  end

  class GetTrainedModelInferenceJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the trained model inference job was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the trained model inference job was
    # updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model inference job.
    member trained_model_inference_job_arn : ::String, "trainedModelInferenceJobArn", required: true

    # **Required.**
    # The name of the trained model inference job.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the trained model inference job.
    member status : (AWS::CleanRoomsML::TrainedModelInferenceJobStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::TrainedModelInferenceJobStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the trained model that was used for
    # the trained model inference job.
    member trained_model_arn : ::String, "trainedModelArn", required: true

    # **Required.**
    # The resource configuration information for the trained model inference
    # job.
    member resource_config : AWS::CleanRoomsML::InferenceResourceConfig, "resourceConfig", required: true

    # **Required.**
    # The output configuration information for the trained model inference
    # job.
    member output_configuration : AWS::CleanRoomsML::InferenceOutputConfiguration, "outputConfiguration", required: true

    # **Required.**
    # The membership ID of the membership that contains the trained model
    # inference job.
    member membership_identifier : ::String, "membershipIdentifier", required: true

    # **Required.**
    # The data source that was used for the trained model inference job.
    member data_source : AWS::CleanRoomsML::ModelInferenceDataSource, "dataSource", required: true

    # The Amazon Resource Name (ARN) of the configured model algorithm
    # association that was used for the trained model inference job.
    member configured_model_algorithm_association_arn : ::String, "configuredModelAlgorithmAssociationArn"

    # The version identifier of the trained model used for this inference
    # job. This identifies the specific version of the trained model that
    # was used to generate the inference results.
    member trained_model_version_identifier : ::String, "trainedModelVersionIdentifier"

    # The execution parameters for the model inference job container.
    member container_execution_parameters : AWS::CleanRoomsML::InferenceContainerExecutionParameters, "containerExecutionParameters"

    member status_details : AWS::CleanRoomsML::StatusDetails, "statusDetails"

    # The description of the trained model inference job.
    member description : ::String, "description"

    # Information about the training container image.
    member inference_container_image_digest : ::String, "inferenceContainerImageDigest"

    # The environment variables to set in the Docker container.
    member environment : ::Hash(::String, ::String), "environment"

    # The Amazon Resource Name (ARN) of the KMS key. This key is used to
    # encrypt and decrypt customer-owned data in the ML inference job and
    # associated data.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The metrics status for the trained model inference job.
    member metrics_status : (AWS::CleanRoomsML::MetricsStatus | ::String), "metricsStatus", converter: AWS::CleanRoomsML::Converters::MetricsStatus

    # Details about the metrics status for the trained model inference job.
    member metrics_status_details : ::String, "metricsStatusDetails"

    # The logs status for the trained model inference job.
    member logs_status : (AWS::CleanRoomsML::LogsStatus | ::String), "logsStatus", converter: AWS::CleanRoomsML::Converters::LogsStatus

    # Details about the logs status for the trained model inference job.
    member logs_status_details : ::String, "logsStatusDetails"

    # The optional metadata that you applied to the resource to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use aws:, AWS:, or any upper or lowercase combination of such
    #   as a prefix for keys as it is reserved for AWS use. You cannot edit
    #   or delete tag keys with this prefix. Values can have this prefix. If
    #   a tag value has aws as its prefix but the key does not, then Clean
    #   Rooms ML considers it to be a user tag and will count against the
    #   limit of 50 tags. Tags with only the key prefix of aws do not count
    #   against your tags per resource limit.
    member tags : ::Hash(::String, ::String), "tags"

    # The account ID of the member that is responsible for paying for model
    # inference costs.
    member ml_model_inference_payer_account_id : ::String, "mlModelInferencePayerAccountId"

    define_shape_methods
  end

  class GetTrainedModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model that you are
    # interested in.
    member trained_model_arn : ::String, "trainedModelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "trainedModelArn"}

    # **Required.**
    # The membership ID of the member that created the trained model that
    # you are interested in.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # The version identifier of the trained model to retrieve. If not
    # specified, the operation returns information about the latest version
    # of the trained model.
    member version_identifier : ::String, "versionIdentifier", ignore_serialize: true, http: {location: :query, wire: "versionIdentifier"}

    define_shape_methods
  end

  class GetTrainedModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The membership ID of the member that created the trained model.
    member membership_identifier : ::String, "membershipIdentifier", required: true

    # **Required.**
    # The collaboration ID of the collaboration that contains the trained
    # model.
    member collaboration_identifier : ::String, "collaborationIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model.
    member trained_model_arn : ::String, "trainedModelArn", required: true

    # **Required.**
    # The name of the trained model.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the trained model.
    member status : (AWS::CleanRoomsML::TrainedModelStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::TrainedModelStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm
    # association that was used to create the trained model.
    member configured_model_algorithm_association_arn : ::String, "configuredModelAlgorithmAssociationArn", required: true

    # **Required.**
    # The time at which the trained model was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the trained model was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The data channels that were used for the trained model.
    member data_channels : ::Array(AWS::CleanRoomsML::ModelTrainingDataChannel), "dataChannels", required: true

    # The version identifier of the trained model. This unique identifier
    # distinguishes this version from other versions of the same trained
    # model.
    member version_identifier : ::String, "versionIdentifier"

    # Information about the incremental training data channels used to
    # create this version of the trained model. This includes details about
    # the base model that was used for incremental training and the channel
    # configuration.
    member incremental_training_data_channels : ::Array(AWS::CleanRoomsML::IncrementalTrainingDataChannelOutput), "incrementalTrainingDataChannels"

    # The description of the trained model.
    member description : ::String, "description"

    member status_details : AWS::CleanRoomsML::StatusDetails, "statusDetails"

    # The EC2 resource configuration that was used to create the trained
    # model.
    member resource_config : AWS::CleanRoomsML::ResourceConfig, "resourceConfig"

    # The input mode that was used for accessing the training data when this
    # trained model was created. This indicates how the training data was
    # made available to the training algorithm.
    member training_input_mode : (AWS::CleanRoomsML::TrainingInputMode | ::String), "trainingInputMode", converter: AWS::CleanRoomsML::Converters::TrainingInputMode

    # The stopping condition that was used to terminate model training.
    member stopping_condition : AWS::CleanRoomsML::StoppingCondition, "stoppingCondition"

    # The status of the model metrics.
    member metrics_status : (AWS::CleanRoomsML::MetricsStatus | ::String), "metricsStatus", converter: AWS::CleanRoomsML::Converters::MetricsStatus

    # Details about the metrics status for the trained model.
    member metrics_status_details : ::String, "metricsStatusDetails"

    # The logs status for the trained model.
    member logs_status : (AWS::CleanRoomsML::LogsStatus | ::String), "logsStatus", converter: AWS::CleanRoomsML::Converters::LogsStatus

    # Details about the logs status for the trained model.
    member logs_status_details : ::String, "logsStatusDetails"

    # Information about the training image container.
    member training_container_image_digest : ::String, "trainingContainerImageDigest"

    # The account ID of the member that is responsible for paying for model
    # training costs.
    member ml_model_training_payer_account_id : ::String, "mlModelTrainingPayerAccountId"

    # The hyperparameters that were used to create the trained model.
    member hyperparameters : ::Hash(::String, ::String), "hyperparameters"

    # The EC2 environment that was used to create the trained model.
    member environment : ::Hash(::String, ::String), "environment"

    # The Amazon Resource Name (ARN) of the KMS key. This key is used to
    # encrypt and decrypt customer-owned data in the trained ML model and
    # associated data.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The optional metadata that you applied to the resource to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use aws:, AWS:, or any upper or lowercase combination of such
    #   as a prefix for keys as it is reserved for AWS use. You cannot edit
    #   or delete tag keys with this prefix. Values can have this prefix. If
    #   a tag value has aws as its prefix but the key does not, then Clean
    #   Rooms ML considers it to be a user tag and will count against the
    #   limit of 50 tags. Tags with only the key prefix of aws do not count
    #   against your tags per resource limit.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetTrainingDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the training dataset that you are
    # interested in.
    member training_dataset_arn : ::String, "trainingDatasetArn", ignore_serialize: true, required: true, http: {location: :label, wire: "trainingDatasetArn"}

    define_shape_methods
  end

  class GetTrainingDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the training dataset was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the training dataset was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the training dataset.
    member training_dataset_arn : ::String, "trainingDatasetArn", required: true

    # **Required.**
    # The name of the training dataset.
    member name : ::String, "name", required: true

    # **Required.**
    # Metadata about the requested training data.
    member training_data : ::Array(AWS::CleanRoomsML::Dataset), "trainingData", required: true

    # **Required.**
    # The status of the training dataset.
    member status : (AWS::CleanRoomsML::TrainingDatasetStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::TrainingDatasetStatus, required: true

    # **Required.**
    # The IAM role used to read the training data.
    member role_arn : ::String, "roleArn", required: true

    # The tags that are assigned to this training dataset.
    member tags : ::Hash(::String, ::String), "tags"

    # The description of the training dataset.
    member description : ::String, "description"

    define_shape_methods
  end

  # Defines the Glue data source that contains the training data.
  class GlueDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Glue table that contains the training data.
    member table_name : ::String, "tableName", required: true

    # **Required.**
    # The Glue database that contains the training data.
    member database_name : ::String, "databaseName", required: true

    # The Glue catalog that contains the training data.
    member catalog_id : ::String, "catalogId"

    define_shape_methods
  end

  # Defines an incremental training data channel that references a
  # previously trained model. Incremental training allows you to update an
  # existing trained model with new data, building upon the knowledge from a
  # base model rather than training from scratch. This can significantly
  # reduce training time and computational costs while improving model
  # performance with additional data.
  class IncrementalTrainingDataChannel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the base trained model to use for
    # incremental training. This model serves as the starting point for the
    # incremental training process.
    member trained_model_arn : ::String, "trainedModelArn", required: true

    # **Required.**
    # The name of the incremental training data channel. This name is used
    # to identify the channel during the training process and must be unique
    # within the training job.
    member channel_name : ::String, "channelName", required: true

    # The version identifier of the base trained model to use for
    # incremental training. If not specified, the latest version of the
    # trained model is used.
    member version_identifier : ::String, "versionIdentifier"

    define_shape_methods
  end

  # Contains information about an incremental training data channel that was
  # used to create a trained model. This structure provides details about
  # the base model and channel configuration used during incremental
  # training.
  class IncrementalTrainingDataChannelOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the incremental training data channel that was used.
    member channel_name : ::String, "channelName", required: true

    # **Required.**
    # The name of the base trained model that was used for incremental
    # training.
    member model_name : ::String, "modelName", required: true

    # The version identifier of the trained model that was used for
    # incremental training.
    member version_identifier : ::String, "versionIdentifier"

    define_shape_methods
  end

  # Provides configuration information for the inference container.
  class InferenceContainerConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The registry path of the docker image that contains the inference
    # algorithm. Clean Rooms ML currently only supports the
    # `registry/repository[:tag]` image path format. For more information
    # about using images in Clean Rooms ML, see the [Sagemaker API
    # reference](https://docs.aws.amazon.com/sagemaker/latest/APIReference/API_AlgorithmSpecification.html#sagemaker-Type-AlgorithmSpecification-TrainingImage).
    member image_uri : ::String, "imageUri", required: true

    define_shape_methods
  end

  # Provides execution parameters for the inference container.
  class InferenceContainerExecutionParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum size of the inference container payload, specified in MB.
    member max_payload_in_mb : ::Int32, "maxPayloadInMB"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::InferenceInstanceType, InferenceInstanceType,
    {MlR7I48Xlarge, "ml.r7i.48xlarge", ""},
    {MlR6I16Xlarge, "ml.r6i.16xlarge", ""},
    {MlM6IXlarge, "ml.m6i.xlarge", ""},
    {MlM54Xlarge, "ml.m5.4xlarge", ""},
    {MlP2Xlarge, "ml.p2.xlarge", ""},
    {MlM416Xlarge, "ml.m4.16xlarge", ""},
    {MlR7I16Xlarge, "ml.r7i.16xlarge", ""},
    {MlM7IXlarge, "ml.m7i.xlarge", ""},
    {MlM6I12Xlarge, "ml.m6i.12xlarge", ""},
    {MlR7I8Xlarge, "ml.r7i.8xlarge", ""},
    {MlR7ILarge, "ml.r7i.large", ""},
    {MlM7I12Xlarge, "ml.m7i.12xlarge", ""},
    {MlM6I24Xlarge, "ml.m6i.24xlarge", ""},
    {MlM7I24Xlarge, "ml.m7i.24xlarge", ""},
    {MlR6I8Xlarge, "ml.r6i.8xlarge", ""},
    {MlR6ILarge, "ml.r6i.large", ""},
    {MlG52Xlarge, "ml.g5.2xlarge", ""},
    {MlM5Large, "ml.m5.large", ""},
    {MlM7I48Xlarge, "ml.m7i.48xlarge", ""},
    {MlM6I16Xlarge, "ml.m6i.16xlarge", ""},
    {MlP216Xlarge, "ml.p2.16xlarge", ""},
    {MlG54Xlarge, "ml.g5.4xlarge", ""},
    {MlM7I16Xlarge, "ml.m7i.16xlarge", ""},
    {MlC42Xlarge, "ml.c4.2xlarge", ""},
    {MlC52Xlarge, "ml.c5.2xlarge", ""},
    {MlC6I32Xlarge, "ml.c6i.32xlarge", ""},
    {MlC44Xlarge, "ml.c4.4xlarge", ""},
    {MlG58Xlarge, "ml.g5.8xlarge", ""},
    {MlC6IXlarge, "ml.c6i.xlarge", ""},
    {MlC54Xlarge, "ml.c5.4xlarge", ""},
    {MlG4DnXlarge, "ml.g4dn.xlarge", ""},
    {MlC7IXlarge, "ml.c7i.xlarge", ""},
    {MlC6I12Xlarge, "ml.c6i.12xlarge", ""},
    {MlG4Dn12Xlarge, "ml.g4dn.12xlarge", ""},
    {MlC7I12Xlarge, "ml.c7i.12xlarge", ""},
    {MlC6I24Xlarge, "ml.c6i.24xlarge", ""},
    {MlG4Dn2Xlarge, "ml.g4dn.2xlarge", ""},
    {MlC7I24Xlarge, "ml.c7i.24xlarge", ""},
    {MlC7I2Xlarge, "ml.c7i.2xlarge", ""},
    {MlC48Xlarge, "ml.c4.8xlarge", ""},
    {MlC6I2Xlarge, "ml.c6i.2xlarge", ""},
    {MlG4Dn4Xlarge, "ml.g4dn.4xlarge", ""},
    {MlC7I48Xlarge, "ml.c7i.48xlarge", ""},
    {MlC7I4Xlarge, "ml.c7i.4xlarge", ""},
    {MlC6I16Xlarge, "ml.c6i.16xlarge", ""},
    {MlC59Xlarge, "ml.c5.9xlarge", ""},
    {MlG4Dn16Xlarge, "ml.g4dn.16xlarge", ""},
    {MlC7I16Xlarge, "ml.c7i.16xlarge", ""},
    {MlC6I4Xlarge, "ml.c6i.4xlarge", ""},
    {MlC5Xlarge, "ml.c5.xlarge", ""},
    {MlC4Xlarge, "ml.c4.xlarge", ""},
    {MlG4Dn8Xlarge, "ml.g4dn.8xlarge", ""},
    {MlC7I8Xlarge, "ml.c7i.8xlarge", ""},
    {MlC7ILarge, "ml.c7i.large", ""},
    {MlG5Xlarge, "ml.g5.xlarge", ""},
    {MlC6I8Xlarge, "ml.c6i.8xlarge", ""},
    {MlC6ILarge, "ml.c6i.large", ""},
    {MlG512Xlarge, "ml.g5.12xlarge", ""},
    {MlG524Xlarge, "ml.g5.24xlarge", ""},
    {MlM7I2Xlarge, "ml.m7i.2xlarge", ""},
    {MlC518Xlarge, "ml.c5.18xlarge", ""},
    {MlG548Xlarge, "ml.g5.48xlarge", ""},
    {MlM6I2Xlarge, "ml.m6i.2xlarge", ""},
    {MlG516Xlarge, "ml.g5.16xlarge", ""},
    {MlM7I4Xlarge, "ml.m7i.4xlarge", ""},
    {MlR6I32Xlarge, "ml.r6i.32xlarge", ""},
    {MlM6I4Xlarge, "ml.m6i.4xlarge", ""},
    {MlM5Xlarge, "ml.m5.xlarge", ""},
    {MlM410Xlarge, "ml.m4.10xlarge", ""},
    {MlR6IXlarge, "ml.r6i.xlarge", ""},
    {MlM512Xlarge, "ml.m5.12xlarge", ""},
    {MlM4Xlarge, "ml.m4.xlarge", ""},
    {MlR7I2Xlarge, "ml.r7i.2xlarge", ""},
    {MlR7IXlarge, "ml.r7i.xlarge", ""},
    {MlR6I12Xlarge, "ml.r6i.12xlarge", ""},
    {MlM524Xlarge, "ml.m5.24xlarge", ""},
    {MlR7I12Xlarge, "ml.r7i.12xlarge", ""},
    {MlM7I8Xlarge, "ml.m7i.8xlarge", ""},
    {MlM7ILarge, "ml.m7i.large", ""},
    {MlR6I24Xlarge, "ml.r6i.24xlarge", ""},
    {MlR6I2Xlarge, "ml.r6i.2xlarge", ""},
    {MlM42Xlarge, "ml.m4.2xlarge", ""},
    {MlR7I24Xlarge, "ml.r7i.24xlarge", ""},
    {MlR7I4Xlarge, "ml.r7i.4xlarge", ""},
    {MlM6I8Xlarge, "ml.m6i.8xlarge", ""},
    {MlM6ILarge, "ml.m6i.large", ""},
    {MlM52Xlarge, "ml.m5.2xlarge", ""},
    {MlP28Xlarge, "ml.p2.8xlarge", ""},
    {MlR6I4Xlarge, "ml.r6i.4xlarge", ""},
    {MlM6I32Xlarge, "ml.m6i.32xlarge", ""},
    {MlM44Xlarge, "ml.m4.4xlarge", ""},
    {MlP316Xlarge, "ml.p3.16xlarge", "**Deprecated since 2025-09-02.** P3 instance types are deprecated. Use P4 or newer instance types for better performance and cost efficiency."},
    {MlP32Xlarge, "ml.p3.2xlarge", "**Deprecated since 2025-09-02.** P3 instance types are deprecated. Use P4 or newer instance types for better performance and cost efficiency."},
    {MlP38Xlarge, "ml.p3.8xlarge", "**Deprecated since 2025-09-02.** P3 instance types are deprecated. Use P4 or newer instance types for better performance and cost efficiency."},
  )

  # Configuration information about how the inference output is stored.
  class InferenceOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Defines the members that can receive inference output.
    member members : ::Array(AWS::CleanRoomsML::InferenceReceiverMember), "members", required: true

    # The MIME type used to specify the output data.
    member accept : ::String, "accept", default: "application/json"

    define_shape_methods
  end

  # Defines who will receive inference results.
  class InferenceReceiverMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The account ID of the member that can receive inference results.
    member account_id : ::String, "accountId", required: true

    define_shape_methods
  end

  # Defines the resources used to perform model inference.
  class InferenceResourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of instance that is used to perform model inference.
    member instance_type : (AWS::CleanRoomsML::InferenceInstanceType | ::String), "instanceType", converter: AWS::CleanRoomsML::Converters::InferenceInstanceType, required: true

    # The number of instances to use.
    member instance_count : ::Int32, "instanceCount", default: 1

    define_shape_methods
  end

  # Provides information about the data source that is used to create an ML
  # input channel.
  class InputChannel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data source that is used to create the ML input channel.
    member data_source : AWS::CleanRoomsML::InputChannelDataSource::Type, "dataSource", converter: AWS::CleanRoomsML::InputChannelDataSource, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the role used to run the query
    # specified in the `dataSource` field of the input channel.
    #
    # Passing a role across AWS accounts is not allowed. If you pass a role
    # that isn't in your account, you get an `AccessDeniedException` error.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_source="
      io << "[REDACTED]"
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ">"
    end
  end

  # Provides the data source that is used to define an input channel.
  module InputChannelDataSource
    module Readers
      define_variant_readers(
        {as_protected_query_input_parameters, Variants::ProtectedQueryInputParameters, AWS::CleanRoomsML::ProtectedQueryInputParameters},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class ProtectedQueryInputParameters
        getter value : AWS::CleanRoomsML::ProtectedQueryInputParameters

        def initialize(@value : AWS::CleanRoomsML::ProtectedQueryInputParameters)
        end

        include Readers
        override_variant_reader(as_protected_query_input_parameters, AWS::CleanRoomsML::ProtectedQueryInputParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CleanRoomsML::ProtectedQueryInputParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ProtectedQueryInputParameters | Unknown

    define_variant_factories(
      {protected_query_input_parameters, ProtectedQueryInputParameters, AWS::CleanRoomsML::ProtectedQueryInputParameters},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "protectedQueryInputParameters" then Variants::ProtectedQueryInputParameters.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InputChannelDataSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InputChannelDataSource",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::ProtectedQueryInputParameters then "protectedQueryInputParameters"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRoomsML::InputChannelDataSource::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::CleanRoomsML::InputChannelDataSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRoomsML::InputChannelDataSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRoomsML::InputChannelDataSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRoomsML::InputChannelDataSource.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::InstanceType, InstanceType,
    {MlM4Xlarge, "ml.m4.xlarge", ""},
    {MlM42Xlarge, "ml.m4.2xlarge", ""},
    {MlM44Xlarge, "ml.m4.4xlarge", ""},
    {MlM410Xlarge, "ml.m4.10xlarge", ""},
    {MlM416Xlarge, "ml.m4.16xlarge", ""},
    {MlG4DnXlarge, "ml.g4dn.xlarge", ""},
    {MlG4Dn2Xlarge, "ml.g4dn.2xlarge", ""},
    {MlG4Dn4Xlarge, "ml.g4dn.4xlarge", ""},
    {MlG4Dn8Xlarge, "ml.g4dn.8xlarge", ""},
    {MlG4Dn12Xlarge, "ml.g4dn.12xlarge", ""},
    {MlG4Dn16Xlarge, "ml.g4dn.16xlarge", ""},
    {MlM5Large, "ml.m5.large", ""},
    {MlM5Xlarge, "ml.m5.xlarge", ""},
    {MlM52Xlarge, "ml.m5.2xlarge", ""},
    {MlM54Xlarge, "ml.m5.4xlarge", ""},
    {MlM512Xlarge, "ml.m5.12xlarge", ""},
    {MlM524Xlarge, "ml.m5.24xlarge", ""},
    {MlC4Xlarge, "ml.c4.xlarge", ""},
    {MlC42Xlarge, "ml.c4.2xlarge", ""},
    {MlC44Xlarge, "ml.c4.4xlarge", ""},
    {MlC48Xlarge, "ml.c4.8xlarge", ""},
    {MlP2Xlarge, "ml.p2.xlarge", ""},
    {MlP28Xlarge, "ml.p2.8xlarge", ""},
    {MlP216Xlarge, "ml.p2.16xlarge", ""},
    {MlP4D24Xlarge, "ml.p4d.24xlarge", ""},
    {MlP4De24Xlarge, "ml.p4de.24xlarge", ""},
    {MlP548Xlarge, "ml.p5.48xlarge", ""},
    {MlC5Xlarge, "ml.c5.xlarge", ""},
    {MlC52Xlarge, "ml.c5.2xlarge", ""},
    {MlC54Xlarge, "ml.c5.4xlarge", ""},
    {MlC59Xlarge, "ml.c5.9xlarge", ""},
    {MlC518Xlarge, "ml.c5.18xlarge", ""},
    {MlC5NXlarge, "ml.c5n.xlarge", ""},
    {MlC5N2Xlarge, "ml.c5n.2xlarge", ""},
    {MlC5N4Xlarge, "ml.c5n.4xlarge", ""},
    {MlC5N9Xlarge, "ml.c5n.9xlarge", ""},
    {MlC5N18Xlarge, "ml.c5n.18xlarge", ""},
    {MlG5Xlarge, "ml.g5.xlarge", ""},
    {MlG52Xlarge, "ml.g5.2xlarge", ""},
    {MlG54Xlarge, "ml.g5.4xlarge", ""},
    {MlG58Xlarge, "ml.g5.8xlarge", ""},
    {MlG516Xlarge, "ml.g5.16xlarge", ""},
    {MlG512Xlarge, "ml.g5.12xlarge", ""},
    {MlG524Xlarge, "ml.g5.24xlarge", ""},
    {MlG548Xlarge, "ml.g5.48xlarge", ""},
    {MlTrn12Xlarge, "ml.trn1.2xlarge", ""},
    {MlTrn132Xlarge, "ml.trn1.32xlarge", ""},
    {MlTrn1N32Xlarge, "ml.trn1n.32xlarge", ""},
    {MlM6ILarge, "ml.m6i.large", ""},
    {MlM6IXlarge, "ml.m6i.xlarge", ""},
    {MlM6I2Xlarge, "ml.m6i.2xlarge", ""},
    {MlM6I4Xlarge, "ml.m6i.4xlarge", ""},
    {MlM6I8Xlarge, "ml.m6i.8xlarge", ""},
    {MlM6I12Xlarge, "ml.m6i.12xlarge", ""},
    {MlM6I16Xlarge, "ml.m6i.16xlarge", ""},
    {MlM6I24Xlarge, "ml.m6i.24xlarge", ""},
    {MlM6I32Xlarge, "ml.m6i.32xlarge", ""},
    {MlC6IXlarge, "ml.c6i.xlarge", ""},
    {MlC6I2Xlarge, "ml.c6i.2xlarge", ""},
    {MlC6I8Xlarge, "ml.c6i.8xlarge", ""},
    {MlC6I4Xlarge, "ml.c6i.4xlarge", ""},
    {MlC6I12Xlarge, "ml.c6i.12xlarge", ""},
    {MlC6I16Xlarge, "ml.c6i.16xlarge", ""},
    {MlC6I24Xlarge, "ml.c6i.24xlarge", ""},
    {MlC6I32Xlarge, "ml.c6i.32xlarge", ""},
    {MlR5DLarge, "ml.r5d.large", ""},
    {MlR5DXlarge, "ml.r5d.xlarge", ""},
    {MlR5D2Xlarge, "ml.r5d.2xlarge", ""},
    {MlR5D4Xlarge, "ml.r5d.4xlarge", ""},
    {MlR5D8Xlarge, "ml.r5d.8xlarge", ""},
    {MlR5D12Xlarge, "ml.r5d.12xlarge", ""},
    {MlR5D16Xlarge, "ml.r5d.16xlarge", ""},
    {MlR5D24Xlarge, "ml.r5d.24xlarge", ""},
    {MlT3Medium, "ml.t3.medium", ""},
    {MlT3Large, "ml.t3.large", ""},
    {MlT3Xlarge, "ml.t3.xlarge", ""},
    {MlT32Xlarge, "ml.t3.2xlarge", ""},
    {MlR5Large, "ml.r5.large", ""},
    {MlR5Xlarge, "ml.r5.xlarge", ""},
    {MlR52Xlarge, "ml.r5.2xlarge", ""},
    {MlR54Xlarge, "ml.r5.4xlarge", ""},
    {MlR58Xlarge, "ml.r5.8xlarge", ""},
    {MlR512Xlarge, "ml.r5.12xlarge", ""},
    {MlR516Xlarge, "ml.r5.16xlarge", ""},
    {MlR524Xlarge, "ml.r5.24xlarge", ""},
    {MlC7ILarge, "ml.c7i.large", ""},
    {MlC7IXlarge, "ml.c7i.xlarge", ""},
    {MlC7I2Xlarge, "ml.c7i.2xlarge", ""},
    {MlC7I4Xlarge, "ml.c7i.4xlarge", ""},
    {MlC7I8Xlarge, "ml.c7i.8xlarge", ""},
    {MlC7I12Xlarge, "ml.c7i.12xlarge", ""},
    {MlC7I16Xlarge, "ml.c7i.16xlarge", ""},
    {MlC7I24Xlarge, "ml.c7i.24xlarge", ""},
    {MlC7I48Xlarge, "ml.c7i.48xlarge", ""},
    {MlM7ILarge, "ml.m7i.large", ""},
    {MlM7IXlarge, "ml.m7i.xlarge", ""},
    {MlM7I2Xlarge, "ml.m7i.2xlarge", ""},
    {MlM7I4Xlarge, "ml.m7i.4xlarge", ""},
    {MlM7I8Xlarge, "ml.m7i.8xlarge", ""},
    {MlM7I12Xlarge, "ml.m7i.12xlarge", ""},
    {MlM7I16Xlarge, "ml.m7i.16xlarge", ""},
    {MlM7I24Xlarge, "ml.m7i.24xlarge", ""},
    {MlM7I48Xlarge, "ml.m7i.48xlarge", ""},
    {MlR7ILarge, "ml.r7i.large", ""},
    {MlR7IXlarge, "ml.r7i.xlarge", ""},
    {MlR7I2Xlarge, "ml.r7i.2xlarge", ""},
    {MlR7I4Xlarge, "ml.r7i.4xlarge", ""},
    {MlR7I8Xlarge, "ml.r7i.8xlarge", ""},
    {MlR7I12Xlarge, "ml.r7i.12xlarge", ""},
    {MlR7I16Xlarge, "ml.r7i.16xlarge", ""},
    {MlR7I24Xlarge, "ml.r7i.24xlarge", ""},
    {MlR7I48Xlarge, "ml.r7i.48xlarge", ""},
    {MlG6Xlarge, "ml.g6.xlarge", ""},
    {MlG62Xlarge, "ml.g6.2xlarge", ""},
    {MlG64Xlarge, "ml.g6.4xlarge", ""},
    {MlG68Xlarge, "ml.g6.8xlarge", ""},
    {MlG612Xlarge, "ml.g6.12xlarge", ""},
    {MlG616Xlarge, "ml.g6.16xlarge", ""},
    {MlG624Xlarge, "ml.g6.24xlarge", ""},
    {MlG648Xlarge, "ml.g6.48xlarge", ""},
    {MlG6EXlarge, "ml.g6e.xlarge", ""},
    {MlG6E2Xlarge, "ml.g6e.2xlarge", ""},
    {MlG6E4Xlarge, "ml.g6e.4xlarge", ""},
    {MlG6E8Xlarge, "ml.g6e.8xlarge", ""},
    {MlG6E12Xlarge, "ml.g6e.12xlarge", ""},
    {MlG6E16Xlarge, "ml.g6e.16xlarge", ""},
    {MlG6E24Xlarge, "ml.g6e.24xlarge", ""},
    {MlG6E48Xlarge, "ml.g6e.48xlarge", ""},
    {MlP5En48Xlarge, "ml.p5en.48xlarge", ""},
    {MlP32Xlarge, "ml.p3.2xlarge", "**Deprecated since 2025-09-02.** P3 instance types are deprecated. Use P4 or newer instance types for better performance and cost efficiency."},
    {MlP38Xlarge, "ml.p3.8xlarge", "**Deprecated since 2025-09-02.** P3 instance types are deprecated. Use P4 or newer instance types for better performance and cost efficiency."},
    {MlP316Xlarge, "ml.p3.16xlarge", "**Deprecated since 2025-09-02.** P3 instance types are deprecated. Use P4 or newer instance types for better performance and cost efficiency."},
    {MlP3Dn24Xlarge, "ml.p3dn.24xlarge", "**Deprecated since 2025-09-02.** P3 instance types are deprecated. Use P4 or newer instance types for better performance and cost efficiency."},
  )

  struct InternalServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An internal service error occurred. Retry your request. If the problem
  # persists, contact AWS Support.
  class InternalServiceException < ServiceError
    json_error InternalServiceExceptionPayload, message: message, message_key: "message"
  end

  class ListAudienceExportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum size of the results that is returned per call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The Amazon Resource Name (ARN) of the audience generation job that you
    # are interested in.
    member audience_generation_job_arn : ::String, "audienceGenerationJobArn", ignore_serialize: true, http: {location: :query, wire: "audienceGenerationJobArn"}

    define_shape_methods
  end

  class ListAudienceExportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The audience export jobs that match the request.
    member audience_export_jobs : ::Array(AWS::CleanRoomsML::AudienceExportJobSummary), "audienceExportJobs", required: true

    # The token value used to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAudienceGenerationJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum size of the results that is returned per call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The Amazon Resource Name (ARN) of the configured audience model that
    # was used for the audience generation jobs that you are interested in.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", ignore_serialize: true, http: {location: :query, wire: "configuredAudienceModelArn"}

    # The identifier of the collaboration that contains the audience
    # generation jobs that you are interested in.
    member collaboration_id : ::String, "collaborationId", ignore_serialize: true, http: {location: :query, wire: "collaborationId"}

    define_shape_methods
  end

  class ListAudienceGenerationJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The audience generation jobs that match the request.
    member audience_generation_jobs : ::Array(AWS::CleanRoomsML::AudienceGenerationJobSummary), "audienceGenerationJobs", required: true

    # The token value used to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAudienceModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum size of the results that is returned per call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAudienceModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The audience models that match the request.
    member audience_models : ::Array(AWS::CleanRoomsML::AudienceModelSummary), "audienceModels", required: true

    # The token value used to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCollaborationConfiguredModelAlgorithmAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum size of the results that is returned per call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The collaboration ID of the collaboration that contains the configured
    # model algorithm associations that you are interested in.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    define_shape_methods
  end

  class ListCollaborationConfiguredModelAlgorithmAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configured model algorithm associations that belong to this
    # collaboration.
    member collaboration_configured_model_algorithm_associations : ::Array(AWS::CleanRoomsML::CollaborationConfiguredModelAlgorithmAssociationSummary), "collaborationConfiguredModelAlgorithmAssociations", required: true

    # The token value used to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCollaborationMLInputChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The collaboration ID of the collaboration that contains the ML input
    # channels that you want to list.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    define_shape_methods
  end

  class ListCollaborationMLInputChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of ML input channels that you wanted.
    member collaboration_ml_input_channels_list : ::Array(AWS::CleanRoomsML::CollaborationMLInputChannelSummary), "collaborationMLInputChannelsList", required: true

    # The token value used to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCollaborationTrainedModelExportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum size of the results that is returned per call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The collaboration ID of the collaboration that contains the trained
    # model export jobs that you are interested in.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model that was used to
    # create the export jobs that you are interested in.
    member trained_model_arn : ::String, "trainedModelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "trainedModelArn"}

    # The version identifier of the trained model to filter export jobs by.
    # When specified, only export jobs for this specific version of the
    # trained model are returned.
    member trained_model_version_identifier : ::String, "trainedModelVersionIdentifier", ignore_serialize: true, http: {location: :query, wire: "trainedModelVersionIdentifier"}

    define_shape_methods
  end

  class ListCollaborationTrainedModelExportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The exports jobs that exist for the requested trained model in the
    # requested collaboration.
    member collaboration_trained_model_export_jobs : ::Array(AWS::CleanRoomsML::CollaborationTrainedModelExportJobSummary), "collaborationTrainedModelExportJobs", required: true

    # The token value used to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCollaborationTrainedModelInferenceJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum size of the results that is returned per call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The collaboration ID of the collaboration that contains the trained
    # model inference jobs that you are interested in.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    # The Amazon Resource Name (ARN) of the trained model that was used to
    # create the trained model inference jobs that you are interested in.
    member trained_model_arn : ::String, "trainedModelArn", ignore_serialize: true, http: {location: :query, wire: "trainedModelArn"}

    # The version identifier of the trained model to filter inference jobs
    # by. When specified, only inference jobs that used this specific
    # version of the trained model are returned.
    member trained_model_version_identifier : ::String, "trainedModelVersionIdentifier", ignore_serialize: true, http: {location: :query, wire: "trainedModelVersionIdentifier"}

    define_shape_methods
  end

  class ListCollaborationTrainedModelInferenceJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The trained model inference jobs that you are interested in.
    member collaboration_trained_model_inference_jobs : ::Array(AWS::CleanRoomsML::CollaborationTrainedModelInferenceJobSummary), "collaborationTrainedModelInferenceJobs", required: true

    # The token value used to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCollaborationTrainedModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum size of the results that is returned per call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The collaboration ID of the collaboration that contains the trained
    # models you are interested in.
    member collaboration_identifier : ::String, "collaborationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "collaborationIdentifier"}

    define_shape_methods
  end

  class ListCollaborationTrainedModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The trained models in the collaboration that you requested.
    member collaboration_trained_models : ::Array(AWS::CleanRoomsML::CollaborationTrainedModelSummary), "collaborationTrainedModels", required: true

    # The token value used to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConfiguredAudienceModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum size of the results that is returned per call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListConfiguredAudienceModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configured audience models.
    member configured_audience_models : ::Array(AWS::CleanRoomsML::ConfiguredAudienceModelSummary), "configuredAudienceModels", required: true

    # The token value used to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConfiguredModelAlgorithmAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum size of the results that is returned per call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The membership ID of the member that created the configured model
    # algorithm associations you are interested in.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class ListConfiguredModelAlgorithmAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of configured model algorithm associations.
    member configured_model_algorithm_associations : ::Array(AWS::CleanRoomsML::ConfiguredModelAlgorithmAssociationSummary), "configuredModelAlgorithmAssociations", required: true

    # The token value used to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConfiguredModelAlgorithmsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum size of the results that is returned per call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListConfiguredModelAlgorithmsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of configured model algorithms.
    member configured_model_algorithms : ::Array(AWS::CleanRoomsML::ConfiguredModelAlgorithmSummary), "configuredModelAlgorithms", required: true

    # The token value used to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMLInputChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of ML input channels to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The membership ID of the membership that contains the ML input
    # channels that you want to list.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class ListMLInputChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of ML input channels that you wanted.
    member ml_input_channels_list : ::Array(AWS::CleanRoomsML::MLInputChannelSummary), "mlInputChannelsList", required: true

    # The token value used to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you are interested
    # in.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tags that are associated with the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class ListTrainedModelInferenceJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum size of the results that is returned per call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The membership
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # The Amazon Resource Name (ARN) of a trained model that was used to
    # create the trained model inference jobs that you are interested in.
    member trained_model_arn : ::String, "trainedModelArn", ignore_serialize: true, http: {location: :query, wire: "trainedModelArn"}

    # The version identifier of the trained model to filter inference jobs
    # by. When specified, only inference jobs that used this specific
    # version of the trained model are returned.
    member trained_model_version_identifier : ::String, "trainedModelVersionIdentifier", ignore_serialize: true, http: {location: :query, wire: "trainedModelVersionIdentifier"}

    define_shape_methods
  end

  class ListTrainedModelInferenceJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the requested trained model inference jobs.
    member trained_model_inference_jobs : ::Array(AWS::CleanRoomsML::TrainedModelInferenceJobSummary), "trainedModelInferenceJobs", required: true

    # The token value used to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTrainedModelVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token from a previous `ListTrainedModelVersions`
    # request. Use this token to retrieve the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of trained model versions to return in a single
    # page. The default value is 10, and the maximum value is 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The membership identifier for the collaboration that contains the
    # trained model.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model for which to list
    # versions.
    member trained_model_arn : ::String, "trainedModelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "trainedModelArn"}

    # Filter the results to only include trained model versions with the
    # specified status. Valid values include `CREATE_PENDING`,
    # `CREATE_IN_PROGRESS`, `ACTIVE`, `CREATE_FAILED`, and others.
    member status : (AWS::CleanRoomsML::TrainedModelStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::TrainedModelStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    define_shape_methods
  end

  class ListTrainedModelVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of trained model versions that match the specified criteria.
    # Each entry contains summary information about a trained model version,
    # including its version identifier, status, and creation details.
    member trained_models : ::Array(AWS::CleanRoomsML::TrainedModelSummary), "trainedModels", required: true

    # The pagination token to use in a subsequent `ListTrainedModelVersions`
    # request to retrieve the next page of results. This value is null when
    # there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTrainedModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum size of the results that is returned per call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The membership ID of the member that created the trained models you
    # are interested in.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    define_shape_methods
  end

  class ListTrainedModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of trained models.
    member trained_models : ::Array(AWS::CleanRoomsML::TrainedModelSummary), "trainedModels", required: true

    # The token value used to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTrainingDatasetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum size of the results that is returned per call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListTrainingDatasetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The training datasets that match the request.
    member training_datasets : ::Array(AWS::CleanRoomsML::TrainingDatasetSummary), "trainingDatasets", required: true

    # The token value used to access the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The configuration for log redaction.
  class LogRedactionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the entities to be redacted from logs. Entities to redact
    # are "ALL_PERSONALLY_IDENTIFIABLE_INFORMATION", "NUMBERS","CUSTOM". If
    # CUSTOM is supplied or configured, custom patterns
    # (customDataIdentifiers) should be provided, and the patterns will be
    # redacted in logs or error messages.
    member entities_to_redact : ::Array((AWS::CleanRoomsML::EntityType | ::String)), "entitiesToRedact", converter: ::JSON::ArrayConverter(AWS::CleanRoomsML::Converters::EntityType), required: true

    # Specifies the configuration for custom entities in the context of log
    # redaction.
    member custom_entity_config : AWS::CleanRoomsML::CustomEntityConfig, "customEntityConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::LogType, LogType,
    {All, "ALL", ""},
    {ErrorSummary, "ERROR_SUMMARY", ""},
  )

  # Provides the information necessary for a user to access the logs.
  class LogsConfigurationPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of account IDs that are allowed to access the logs.
    member allowed_account_ids : ::Array(::String), "allowedAccountIds", required: true

    # A regular expression pattern that is used to parse the logs and return
    # information that matches the pattern.
    member filter_pattern : ::String, "filterPattern"

    # Specifies the type of log this policy applies to. The currently
    # supported policies are ALL or ERROR_SUMMARY.
    member log_type : (AWS::CleanRoomsML::LogType | ::String), "logType", default: AWS::CleanRoomsML::LogType::All, converter: AWS::CleanRoomsML::Converters::LogType

    # Specifies the log redaction configuration for this policy.
    member log_redaction_configuration : AWS::CleanRoomsML::LogRedactionConfiguration, "logRedactionConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::LogsStatus, LogsStatus,
    {PublishSucceeded, "PUBLISH_SUCCEEDED", ""},
    {PublishFailed, "PUBLISH_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::MLInputChannelStatus, MLInputChannelStatus,
    {CreatePending, "CREATE_PENDING", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {DeletePending, "DELETE_PENDING", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Inactive, "INACTIVE", ""},
  )

  # Provides summary information about the ML input channel.
  class MLInputChannelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the ML input channel was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the ML input channel was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The membership ID of the membership that contains the ML input
    # channel.
    member membership_identifier : ::String, "membershipIdentifier", required: true

    # **Required.**
    # The collaboration ID of the collaboration that contains the ML input
    # channel.
    member collaboration_identifier : ::String, "collaborationIdentifier", required: true

    # **Required.**
    # The name of the ML input channel.
    member name : ::String, "name", required: true

    # **Required.**
    # The associated configured model algorithms used to create the ML input
    # channel.
    member configured_model_algorithm_associations : ::Array(::String), "configuredModelAlgorithmAssociations", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ML input channel.
    member ml_input_channel_arn : ::String, "mlInputChannelArn", required: true

    # **Required.**
    # The status of the ML input channel.
    member status : (AWS::CleanRoomsML::MLInputChannelStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::MLInputChannelStatus, required: true

    # The ID of the protected query that was used to create the ML input
    # channel.
    member protected_query_identifier : ::String, "protectedQueryIdentifier"

    # The description of the ML input channel.
    member description : ::String, "description"

    # The payer configuration for the ML input channel.
    member payer_configuration : AWS::CleanRoomsML::PayerConfiguration, "payerConfiguration"

    define_shape_methods
  end

  # Configuration information about how the exported model artifacts are
  # stored.
  class MLOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the service access role that is used
    # to store the model artifacts.
    member role_arn : ::String, "roleArn", required: true

    # The Amazon S3 location where exported model artifacts are stored.
    member destination : AWS::CleanRoomsML::Destination, "destination"

    define_shape_methods
  end

  # Parameters that control the generation of synthetic data for custom
  # model training, including privacy settings and column classification
  # details.
  class MLSyntheticDataParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The epsilon value for differential privacy, which controls the
    # privacy-utility tradeoff in synthetic data generation. Lower values
    # provide stronger privacy guarantees but may reduce data utility.
    member epsilon : ::Float64, "epsilon", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The maximum acceptable score for membership inference attack
    # vulnerability. Synthetic data generation fails if the score for the
    # resulting data exceeds this threshold.
    member max_membership_inference_attack_score : ::Float64, "maxMembershipInferenceAttackScore", converter: AWS::JSON::Float64Converter, required: true

    # Classification details for data columns that specify how each column
    # should be treated during synthetic data generation.
    member column_classification : AWS::CleanRoomsML::ColumnClassificationDetails, "columnClassification"

    define_shape_methods
  end

  # A score that measures the vulnerability of synthetic data to membership
  # inference attacks and provides both the numerical score and the version
  # of the attack methodology used for evaluation.
  class MembershipInferenceAttackScore
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version of the membership inference attack, which consists of the
    # attack type and its version number, used to generate this privacy
    # score.
    member attack_version : (AWS::CleanRoomsML::MembershipInferenceAttackVersion | ::String), "attackVersion", converter: AWS::CleanRoomsML::Converters::MembershipInferenceAttackVersion, required: true

    # **Required.**
    # The numerical score representing the vulnerability to membership
    # inference attacks.
    member score : ::Float64, "score", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::MembershipInferenceAttackVersion, MembershipInferenceAttackVersion,
    {DistanceToClosestRecordV1, "DISTANCE_TO_CLOSEST_RECORD_V1", ""},
  )

  # Information about the model metric that is reported for a trained model.
  class MetricDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the model metric.
    member name : ::String, "name", required: true

    # **Required.**
    # The regular expression statement that defines how the model metric is
    # reported.
    member regex : ::String, "regex", required: true

    define_shape_methods
  end

  # Provides the configuration policy for metrics generation.
  class MetricsConfigurationPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The noise level for the generated metrics.
    member noise_level : (AWS::CleanRoomsML::NoiseLevelType | ::String), "noiseLevel", converter: AWS::CleanRoomsML::Converters::NoiseLevelType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::MetricsStatus, MetricsStatus,
    {PublishSucceeded, "PUBLISH_SUCCEEDED", ""},
    {PublishFailed, "PUBLISH_FAILED", ""},
  )

  # Defines information about the data source used for model inference.
  class ModelInferenceDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the ML input channel for this model
    # inference data source.
    member ml_input_channel_arn : ::String, "mlInputChannelArn", required: true

    define_shape_methods
  end

  # Information about the model training data channel. A training data
  # channel is a named data source that the training algorithms can consume.
  class ModelTrainingDataChannel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the ML input channel for this model
    # training data channel.
    member ml_input_channel_arn : ::String, "mlInputChannelArn", required: true

    # **Required.**
    # The name of the training data channel.
    member channel_name : ::String, "channelName", required: true

    # Specifies how the training data stored in Amazon S3 should be
    # distributed to training instances. This parameter controls the data
    # distribution strategy for the training job:
    #
    # - `FullyReplicated` - The entire dataset is replicated on each
    #   training instance. This is suitable for smaller datasets and
    #   algorithms that require access to the complete dataset.
    # - `ShardedByS3Key` - The dataset is distributed across training
    #   instances based on Amazon S3 key names. This is suitable for larger
    #   datasets and distributed training scenarios where each instance
    #   processes a subset of the data.
    member s3_data_distribution_type : (AWS::CleanRoomsML::S3DataDistributionType | ::String), "s3DataDistributionType", default: AWS::CleanRoomsML::S3DataDistributionType::FullyReplicated, converter: AWS::CleanRoomsML::Converters::S3DataDistributionType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::NoiseLevelType, NoiseLevelType,
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
    {None, "NONE", ""},
  )

  # Specifies which member accounts are responsible for paying for compute
  # and synthetic data generation costs in a Clean Rooms ML collaboration.
  class PayerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The account ID of the member that is responsible for paying compute
    # costs.
    member compute_payer_account_id : ::String, "computePayerAccountId"

    # The account ID of the member that is responsible for paying synthetic
    # data generation costs.
    member synthetic_data_payer_account_id : ::String, "syntheticDataPayerAccountId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::PolicyExistenceCondition, PolicyExistenceCondition,
    {PolicyMustExist, "POLICY_MUST_EXIST", ""},
    {PolicyMustNotExist, "POLICY_MUST_NOT_EXIST", ""},
  )

  # The privacy budget information that controls access to Clean Rooms ML
  # input channels.
  module PrivacyBudgets
    module Readers
      define_variant_readers(
        {as_access_budgets, Variants::AccessBudgets, ::Array(AWS::CleanRoomsML::AccessBudget)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A list of access budgets that apply to resources associated with this
      # Clean Rooms ML input channel.
      class AccessBudgets
        getter value : ::Array(AWS::CleanRoomsML::AccessBudget)

        def initialize(@value : ::Array(AWS::CleanRoomsML::AccessBudget))
        end

        include Readers
        override_variant_reader(as_access_budgets, ::Array(AWS::CleanRoomsML::AccessBudget))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::CleanRoomsML::AccessBudget
          pull.read_array { arr << AWS::CleanRoomsML::AccessBudget.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AccessBudgets | Unknown

    define_variant_factories(
      {access_budgets, AccessBudgets, ::Array(AWS::CleanRoomsML::AccessBudget)},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "accessBudgets" then Variants::AccessBudgets.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PrivacyBudgets",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PrivacyBudgets",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::AccessBudgets then "accessBudgets"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRoomsML::PrivacyBudgets::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::CleanRoomsML::PrivacyBudgets.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRoomsML::PrivacyBudgets.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRoomsML::PrivacyBudgets.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRoomsML::PrivacyBudgets.to_json(__v, json) } }
        end
      end
    end
  end

  # Information about the privacy configuration for a configured model
  # algorithm association.
  class PrivacyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The privacy configuration policies for a configured model algorithm
    # association.
    member policies : AWS::CleanRoomsML::PrivacyConfigurationPolicies, "policies", required: true

    define_shape_methods
  end

  # Information about the privacy configuration policies for a configured
  # model algorithm association.
  class PrivacyConfigurationPolicies
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies who will receive the trained models.
    member trained_models : AWS::CleanRoomsML::TrainedModelsConfigurationPolicy, "trainedModels"

    # Specifies who will receive the trained model export.
    member trained_model_exports : AWS::CleanRoomsML::TrainedModelExportsConfigurationPolicy, "trainedModelExports"

    # Specifies who will receive the trained model inference jobs.
    member trained_model_inference_jobs : AWS::CleanRoomsML::TrainedModelInferenceJobsConfigurationPolicy, "trainedModelInferenceJobs"

    define_shape_methods
  end

  # Provides information necessary to perform the protected query.
  class ProtectedQueryInputParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member sql_parameters : AWS::CleanRoomsML::ProtectedQuerySQLParameters, "sqlParameters", required: true

    # Provides configuration information for the workers that will perform
    # the protected query.
    member compute_configuration : AWS::CleanRoomsML::ComputeConfiguration::Type, "computeConfiguration", converter: AWS::CleanRoomsML::ComputeConfiguration

    # The format in which the query results should be returned. If not
    # specified, defaults to `CSV`.
    member result_format : (AWS::CleanRoomsML::ResultFormat | ::String), "resultFormat", default: AWS::CleanRoomsML::ResultFormat::Csv, converter: AWS::CleanRoomsML::Converters::ResultFormat

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sql_parameters="
      io << "[REDACTED]"
      io << ", compute_configuration="
      @compute_configuration.inspect(io)
      io << ", result_format="
      @result_format.inspect(io)
      io << ">"
    end
  end

  # The parameters for the SQL type Protected Query.
  class ProtectedQuerySQLParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The query string to be submitted.
    member query_string : ::String, "queryString"

    # The Amazon Resource Name (ARN) associated with the analysis template
    # within a collaboration.
    member analysis_template_arn : ::String, "analysisTemplateArn"

    # The protected query SQL parameters.
    member parameters : ::Hash(::String, ::String), "parameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_string="
      io << "[REDACTED]"
      io << ", analysis_template_arn="
      io << "[REDACTED]"
      io << ", parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutConfiguredAudienceModelPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model that
    # the resource policy will govern.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredAudienceModelArn"}

    # **Required.**
    # The IAM resource policy.
    member configured_audience_model_policy : ::String, "configuredAudienceModelPolicy", required: true

    # A cryptographic hash of the contents of the policy used to prevent
    # unexpected concurrent modification of the policy.
    member previous_policy_hash : ::String, "previousPolicyHash"

    # Use this to prevent unexpected concurrent modification of the policy.
    member policy_existence_condition : (AWS::CleanRoomsML::PolicyExistenceCondition | ::String), "policyExistenceCondition", converter: AWS::CleanRoomsML::Converters::PolicyExistenceCondition

    define_shape_methods
  end

  class PutConfiguredAudienceModelPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IAM resource policy.
    member configured_audience_model_policy : ::String, "configuredAudienceModelPolicy", required: true

    # **Required.**
    # A cryptographic hash of the contents of the policy used to prevent
    # unexpected concurrent modification of the policy.
    member policy_hash : ::String, "policyHash", required: true

    define_shape_methods
  end

  class PutMLConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The membership ID of the member that is being configured.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The default Amazon S3 location where ML output is stored for the
    # specified member.
    member default_output_location : AWS::CleanRoomsML::MLOutputConfiguration, "defaultOutputLocation", required: true

    define_shape_methods
  end

  # The relevance score of a generated audience.
  class RelevanceMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member audience_size : AWS::CleanRoomsML::AudienceSize, "audienceSize", required: true

    # The relevance score of the generated audience.
    member score : ::Float64, "score", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Information about the EC2 resources that are used to train the model.
  class ResourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The instance type that is used to train the model.
    member instance_type : (AWS::CleanRoomsML::InstanceType | ::String), "instanceType", converter: AWS::CleanRoomsML::Converters::InstanceType, required: true

    # **Required.**
    # The volume size of the instance that is used to train the model.
    # Please see [EC2 volume
    # limit](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-store-volumes.html)
    # for volume size limitations on different instance types.
    member volume_size_in_gb : ::Int32, "volumeSizeInGB", required: true

    # The number of resources that are used to train the model.
    member instance_count : ::Int32, "instanceCount", default: 1

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The resource you are requesting does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # File format of the returned data.
  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::ResultFormat, ResultFormat,
    {Csv, "CSV", ""},
    {Parquet, "PARQUET", ""},
  )

  # Provides information about an Amazon S3 bucket and path.
  class S3ConfigMap
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 location URI.
    member s3_uri : ::String, "s3Uri", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::S3DataDistributionType, S3DataDistributionType,
    {FullyReplicated, "FullyReplicated", ""},
    {ShardedByS3Key, "ShardedByS3Key", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The name of the service quota limit that was exceeded
    member quota_name : ::String, "quotaName"

    # The current limit on the service quota that was exceeded
    member quota_value : ::Float64, "quotaValue", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # You have exceeded your service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::SharedAudienceMetrics, SharedAudienceMetrics,
    {All, "ALL", ""},
    {None, "NONE", ""},
  )

  class StartAudienceExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the audience export job.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the audience generation job that you
    # want to export.
    member audience_generation_job_arn : ::String, "audienceGenerationJobArn", required: true

    # **Required.**
    member audience_size : AWS::CleanRoomsML::AudienceSize, "audienceSize", required: true

    # The description of the audience export job.
    member description : ::String, "description"

    define_shape_methods
  end

  class StartAudienceGenerationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the audience generation job.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model that
    # is used for this audience generation job.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", required: true

    # **Required.**
    # The seed audience that is used to generate the audience.
    member seed_audience : AWS::CleanRoomsML::AudienceGenerationJobDataSource, "seedAudience", required: true

    # Whether the seed audience is included in the audience generation
    # output.
    member include_seed_in_output : ::Bool, "includeSeedInOutput"

    # The identifier of the collaboration that contains the audience
    # generation job.
    member collaboration_id : ::String, "collaborationId"

    # The description of the audience generation job.
    member description : ::String, "description"

    # The optional metadata that you apply to the resource to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use aws:, AWS:, or any upper or lowercase combination of such
    #   as a prefix for keys as it is reserved for AWS use. You cannot edit
    #   or delete tag keys with this prefix. Values can have this prefix. If
    #   a tag value has aws as its prefix but the key does not, then Clean
    #   Rooms ML considers it to be a user tag and will count against the
    #   limit of 50 tags. Tags with only the key prefix of aws do not count
    #   against your tags per resource limit.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", configured_audience_model_arn="
      @configured_audience_model_arn.inspect(io)
      io << ", seed_audience="
      io << "[REDACTED]"
      io << ", include_seed_in_output="
      @include_seed_in_output.inspect(io)
      io << ", collaboration_id="
      @collaboration_id.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class StartAudienceGenerationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the audience generation job.
    member audience_generation_job_arn : ::String, "audienceGenerationJobArn", required: true

    define_shape_methods
  end

  class StartTrainedModelExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the trained model export job.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model that you want to
    # export.
    member trained_model_arn : ::String, "trainedModelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "trainedModelArn"}

    # The version identifier of the trained model to export. This specifies
    # which version of the trained model should be exported to the specified
    # destination.
    member trained_model_version_identifier : ::String, "trainedModelVersionIdentifier"

    # **Required.**
    # The membership ID of the member that is receiving the exported trained
    # model artifacts.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The output configuration information for the trained model export job.
    member output_configuration : AWS::CleanRoomsML::TrainedModelExportOutputConfiguration, "outputConfiguration", required: true

    # The description of the trained model export job.
    member description : ::String, "description"

    define_shape_methods
  end

  class StartTrainedModelInferenceJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The membership ID of the membership that contains the trained model
    # inference job.
    member membership_identifier : ::String, "membershipIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "membershipIdentifier"}

    # **Required.**
    # The name of the trained model inference job.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model that is used for
    # this trained model inference job.
    member trained_model_arn : ::String, "trainedModelArn", required: true

    # The version identifier of the trained model to use for inference. This
    # specifies which version of the trained model should be used to
    # generate predictions on the input data.
    member trained_model_version_identifier : ::String, "trainedModelVersionIdentifier"

    # The Amazon Resource Name (ARN) of the configured model algorithm
    # association that is used for this trained model inference job.
    member configured_model_algorithm_association_arn : ::String, "configuredModelAlgorithmAssociationArn"

    # **Required.**
    # Defines the resource configuration for the trained model inference
    # job.
    member resource_config : AWS::CleanRoomsML::InferenceResourceConfig, "resourceConfig", required: true

    # **Required.**
    # Defines the output configuration information for the trained model
    # inference job.
    member output_configuration : AWS::CleanRoomsML::InferenceOutputConfiguration, "outputConfiguration", required: true

    # **Required.**
    # Defines the data source that is used for the trained model inference
    # job.
    member data_source : AWS::CleanRoomsML::ModelInferenceDataSource, "dataSource", required: true

    # The description of the trained model inference job.
    member description : ::String, "description"

    # The execution parameters for the container.
    member container_execution_parameters : AWS::CleanRoomsML::InferenceContainerExecutionParameters, "containerExecutionParameters"

    # The environment variables to set in the Docker container.
    member environment : ::Hash(::String, ::String), "environment"

    # The Amazon Resource Name (ARN) of the KMS key. This key is used to
    # encrypt and decrypt customer-owned data in the ML inference job and
    # associated data.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The optional metadata that you apply to the resource to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use aws:, AWS:, or any upper or lowercase combination of such
    #   as a prefix for keys as it is reserved for AWS use. You cannot edit
    #   or delete tag keys with this prefix. Values can have this prefix. If
    #   a tag value has aws as its prefix but the key does not, then Clean
    #   Rooms ML considers it to be a user tag and will count against the
    #   limit of 50 tags. Tags with only the key prefix of aws do not count
    #   against your tags per resource limit.
    member tags : ::Hash(::String, ::String), "tags"

    # The account ID of the member that is responsible for paying for model
    # inference costs.
    member ml_model_inference_payer_account_id : ::String, "mlModelInferencePayerAccountId"

    define_shape_methods
  end

  class StartTrainedModelInferenceJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model inference job.
    member trained_model_inference_job_arn : ::String, "trainedModelInferenceJobArn", required: true

    define_shape_methods
  end

  # Details about the status of a resource.
  class StatusDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status code that was returned. The status code is intended for
    # programmatic error handling. Clean Rooms ML will not change the status
    # code for existing error conditions.
    member status_code : ::String, "statusCode"

    # The error message that was returned. The message is intended for human
    # consumption and can change at any time. Use the `statusCode` for
    # programmatic error handling.
    member message : ::String, "message"

    define_shape_methods
  end

  # The criteria used to stop model training.
  class StoppingCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum amount of time, in seconds, that model training can run
    # before it is terminated.
    member max_runtime_in_seconds : ::Int32, "maxRuntimeInSeconds", default: 86400

    define_shape_methods
  end

  # Properties that define how a specific data column should be handled
  # during synthetic data generation, including its name, type, and role in
  # predictive modeling.
  class SyntheticDataColumnProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the data column as it appears in the dataset.
    member column_name : ::String, "columnName", required: true

    # **Required.**
    # The data type of the column, which determines how the synthetic data
    # generation algorithm processes and synthesizes values for this column.
    member column_type : (AWS::CleanRoomsML::SyntheticDataColumnType | ::String), "columnType", converter: AWS::CleanRoomsML::Converters::SyntheticDataColumnType, required: true

    # **Required.**
    # Indicates if this column contains predictive values that should be
    # treated as target variables in machine learning models. This affects
    # how the synthetic data generation preserves statistical relationships.
    member is_predictive_value : ::Bool, "isPredictiveValue", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::SyntheticDataColumnType, SyntheticDataColumnType,
    {Categorical, "CATEGORICAL", ""},
    {Numerical, "NUMERICAL", ""},
  )

  # Configuration settings for synthetic data generation, including the
  # parameters that control data synthesis and the evaluation scores that
  # measure the quality and privacy characteristics of the generated
  # synthetic data.
  class SyntheticDataConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The parameters that control how synthetic data is generated, including
    # privacy settings, column classifications, and other configuration
    # options that affect the data synthesis process.
    member synthetic_data_parameters : AWS::CleanRoomsML::MLSyntheticDataParameters, "syntheticDataParameters", required: true

    # Evaluation scores that assess the quality and privacy characteristics
    # of the generated synthetic data, providing metrics on data utility and
    # privacy preservation.
    member synthetic_data_evaluation_scores : AWS::CleanRoomsML::SyntheticDataEvaluationScores, "syntheticDataEvaluationScores"

    define_shape_methods
  end

  # Comprehensive evaluation metrics for synthetic data that assess both the
  # utility of the generated data for machine learning tasks and its privacy
  # preservation characteristics.
  class SyntheticDataEvaluationScores
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Privacy-specific evaluation scores that measure how well the synthetic
    # data protects individual privacy, including assessments of potential
    # privacy risks such as membership inference attacks.
    member data_privacy_scores : AWS::CleanRoomsML::DataPrivacyScores, "dataPrivacyScores", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::TagOnCreatePolicy, TagOnCreatePolicy,
    {FromParentResource, "FROM_PARENT_RESOURCE", ""},
    {None, "NONE", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to assign
    # tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The optional metadata that you apply to the resource to help you
    # categorize and organize them. Each tag consists of a key and an
    # optional value, both of which you define.
    #
    # The following basic restrictions apply to tags:
    #
    # - Maximum number of tags per resource - 50.
    # - For each resource, each tag key must be unique, and each tag key can
    #   have only one value.
    # - Maximum key length - 128 Unicode characters in UTF-8.
    # - Maximum value length - 256 Unicode characters in UTF-8.
    # - If your tagging schema is used across multiple services and
    #   resources, remember that other services may have restrictions on
    #   allowed characters. Generally allowed characters are: letters,
    #   numbers, and spaces representable in UTF-8, and the following
    #   characters: + - = . _ : / @.
    # - Tag keys and values are case sensitive.
    # - Do not use aws:, AWS:, or any upper or lowercase combination of such
    #   as a prefix for keys as it is reserved for AWS use. You cannot edit
    #   or delete tag keys with this prefix. Values can have this prefix. If
    #   a tag value has aws as its prefix but the key does not, then Clean
    #   Rooms considers it to be a user tag and will count against the limit
    #   of 50 tags. Tags with only the key prefix of aws do not count
    #   against your tags per resource limit.
    member tags : ::Hash(::String, ::String), "tags", required: true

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

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Specifies the maximum size limit for trained model artifacts. This
  # configuration helps control storage costs and ensures that trained
  # models don't exceed specified size constraints. The size limit applies
  # to the total size of all artifacts produced by the training job.
  class TrainedModelArtifactMaxSize
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unit of measurement for the maximum artifact size. Valid values
    # include common storage units such as bytes, kilobytes, megabytes,
    # gigabytes, and terabytes.
    member unit : (AWS::CleanRoomsML::TrainedModelArtifactMaxSizeUnitType | ::String), "unit", converter: AWS::CleanRoomsML::Converters::TrainedModelArtifactMaxSizeUnitType, required: true

    # **Required.**
    # The numerical value for the maximum artifact size limit. This value is
    # interpreted according to the specified unit.
    member value : ::Float64, "value", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::TrainedModelArtifactMaxSizeUnitType, TrainedModelArtifactMaxSizeUnitType,
    {Gb, "GB", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::TrainedModelExportFileType, TrainedModelExportFileType,
    {Model, "MODEL", ""},
    {Output, "OUTPUT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::TrainedModelExportJobStatus, TrainedModelExportJobStatus,
    {CreatePending, "CREATE_PENDING", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
  )

  # Information about the output of the trained model export job.
  class TrainedModelExportOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The members that will received the exported trained model output.
    member members : ::Array(AWS::CleanRoomsML::TrainedModelExportReceiverMember), "members", required: true

    define_shape_methods
  end

  # Provides information about the member who will receive trained model
  # exports.
  class TrainedModelExportReceiverMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The account ID of the member who will receive trained model exports.
    member account_id : ::String, "accountId", required: true

    define_shape_methods
  end

  # Information about how the trained model exports are configured.
  class TrainedModelExportsConfigurationPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum size of the data that can be exported.
    member max_size : AWS::CleanRoomsML::TrainedModelExportsMaxSize, "maxSize", required: true

    # **Required.**
    # The files that are exported during the trained model export job.
    member files_to_export : ::Array((AWS::CleanRoomsML::TrainedModelExportFileType | ::String)), "filesToExport", converter: ::JSON::ArrayConverter(AWS::CleanRoomsML::Converters::TrainedModelExportFileType), required: true

    define_shape_methods
  end

  # The maximum size of the trained model metrics that can be exported. If
  # the trained model metrics dataset is larger than this value, it will not
  # be exported.
  class TrainedModelExportsMaxSize
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unit of measurement for the data size.
    member unit : (AWS::CleanRoomsML::TrainedModelExportsMaxSizeUnitType | ::String), "unit", converter: AWS::CleanRoomsML::Converters::TrainedModelExportsMaxSizeUnitType, required: true

    # **Required.**
    # The maximum size of the dataset to export.
    member value : ::Float64, "value", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::TrainedModelExportsMaxSizeUnitType, TrainedModelExportsMaxSizeUnitType,
    {Gb, "GB", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::TrainedModelInferenceJobStatus, TrainedModelInferenceJobStatus,
    {CreatePending, "CREATE_PENDING", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {CancelPending, "CANCEL_PENDING", ""},
    {CancelInProgress, "CANCEL_IN_PROGRESS", ""},
    {CancelFailed, "CANCEL_FAILED", ""},
    {Inactive, "INACTIVE", ""},
  )

  # Provides information about the trained model inference job.
  class TrainedModelInferenceJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model inference job.
    member trained_model_inference_job_arn : ::String, "trainedModelInferenceJobArn", required: true

    # **Required.**
    # The membership ID of the membership that contains the trained model
    # inference job.
    member membership_identifier : ::String, "membershipIdentifier", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model that is used for
    # the trained model inference job.
    member trained_model_arn : ::String, "trainedModelArn", required: true

    # **Required.**
    # The collaboration ID of the collaboration that contains the trained
    # model inference job.
    member collaboration_identifier : ::String, "collaborationIdentifier", required: true

    # **Required.**
    # The status of the trained model inference job.
    member status : (AWS::CleanRoomsML::TrainedModelInferenceJobStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::TrainedModelInferenceJobStatus, required: true

    # **Required.**
    # The output configuration information of the trained model job.
    member output_configuration : AWS::CleanRoomsML::InferenceOutputConfiguration, "outputConfiguration", required: true

    # **Required.**
    # The name of the trained model inference job.
    member name : ::String, "name", required: true

    # **Required.**
    # The time at which the trained model inference job was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the trained model inference job was
    # updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The Amazon Resource Name (ARN) of the configured model algorithm
    # association that is used for the trained model inference job.
    member configured_model_algorithm_association_arn : ::String, "configuredModelAlgorithmAssociationArn"

    # The version identifier of the trained model that was used for
    # inference in this job.
    member trained_model_version_identifier : ::String, "trainedModelVersionIdentifier"

    # The description of the trained model inference job.
    member description : ::String, "description"

    # The metric status of the trained model inference job.
    member metrics_status : (AWS::CleanRoomsML::MetricsStatus | ::String), "metricsStatus", converter: AWS::CleanRoomsML::Converters::MetricsStatus

    # Details about the metrics status for the trained model inference job.
    member metrics_status_details : ::String, "metricsStatusDetails"

    # The log status of the trained model inference job.
    member logs_status : (AWS::CleanRoomsML::LogsStatus | ::String), "logsStatus", converter: AWS::CleanRoomsML::Converters::LogsStatus

    # Details about the log status for the trained model inference job.
    member logs_status_details : ::String, "logsStatusDetails"

    # The account ID of the member that is responsible for paying for model
    # inference costs.
    member ml_model_inference_payer_account_id : ::String, "mlModelInferencePayerAccountId"

    define_shape_methods
  end

  # Provides configuration information for the trained model inference job.
  class TrainedModelInferenceJobsConfigurationPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The logs container for the trained model inference job.
    member container_logs : ::Array(AWS::CleanRoomsML::LogsConfigurationPolicy), "containerLogs"

    # The maximum allowed size of the output of the trained model inference
    # job.
    member max_output_size : AWS::CleanRoomsML::TrainedModelInferenceMaxOutputSize, "maxOutputSize"

    define_shape_methods
  end

  # Information about the maximum output size for a trained model inference
  # job.
  class TrainedModelInferenceMaxOutputSize
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The measurement unit to use.
    member unit : (AWS::CleanRoomsML::TrainedModelInferenceMaxOutputSizeUnitType | ::String), "unit", converter: AWS::CleanRoomsML::Converters::TrainedModelInferenceMaxOutputSizeUnitType, required: true

    # **Required.**
    # The maximum output size value.
    member value : ::Float64, "value", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::TrainedModelInferenceMaxOutputSizeUnitType, TrainedModelInferenceMaxOutputSizeUnitType,
    {Gb, "GB", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::TrainedModelStatus, TrainedModelStatus,
    {CreatePending, "CREATE_PENDING", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {DeletePending, "DELETE_PENDING", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Inactive, "INACTIVE", ""},
    {CancelPending, "CANCEL_PENDING", ""},
    {CancelInProgress, "CANCEL_IN_PROGRESS", ""},
    {CancelFailed, "CANCEL_FAILED", ""},
  )

  # Summary information about the trained model.
  class TrainedModelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the trained model was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the trained model was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the trained model.
    member trained_model_arn : ::String, "trainedModelArn", required: true

    # **Required.**
    # The name of the trained model.
    member name : ::String, "name", required: true

    # **Required.**
    # The membership ID of the member that created the trained model.
    member membership_identifier : ::String, "membershipIdentifier", required: true

    # **Required.**
    # The collaboration ID of the collaboration that contains the trained
    # model.
    member collaboration_identifier : ::String, "collaborationIdentifier", required: true

    # **Required.**
    # The status of the trained model.
    member status : (AWS::CleanRoomsML::TrainedModelStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::TrainedModelStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured model algorithm
    # association that was used to create this trained model.
    member configured_model_algorithm_association_arn : ::String, "configuredModelAlgorithmAssociationArn", required: true

    # The version identifier of this trained model version.
    member version_identifier : ::String, "versionIdentifier"

    # Information about the incremental training data channels used to
    # create this version of the trained model.
    member incremental_training_data_channels : ::Array(AWS::CleanRoomsML::IncrementalTrainingDataChannelOutput), "incrementalTrainingDataChannels"

    # The description of the trained model.
    member description : ::String, "description"

    # The account ID of the member that is responsible for paying for model
    # training costs.
    member ml_model_training_payer_account_id : ::String, "mlModelTrainingPayerAccountId"

    define_shape_methods
  end

  # The configuration policy for the trained models.
  class TrainedModelsConfigurationPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The container for the logs of the trained model.
    member container_logs : ::Array(AWS::CleanRoomsML::LogsConfigurationPolicy), "containerLogs"

    # The container for the metrics of the trained model.
    member container_metrics : AWS::CleanRoomsML::MetricsConfigurationPolicy, "containerMetrics"

    # The maximum size limit for trained model artifacts as defined in the
    # configuration policy. This setting helps enforce consistent size
    # limits across trained models in the collaboration.
    member max_artifact_size : AWS::CleanRoomsML::TrainedModelArtifactMaxSize, "maxArtifactSize"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::TrainingDatasetStatus, TrainingDatasetStatus,
    {Active, "ACTIVE", ""},
  )

  # Provides information about the training dataset.
  class TrainingDatasetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time at which the training dataset was created.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The most recent time at which the training dataset was updated.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the training dataset.
    member training_dataset_arn : ::String, "trainingDatasetArn", required: true

    # **Required.**
    # The name of the training dataset.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the training dataset.
    member status : (AWS::CleanRoomsML::TrainingDatasetStatus | ::String), "status", converter: AWS::CleanRoomsML::Converters::TrainingDatasetStatus, required: true

    # The description of the training dataset.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::TrainingInputMode, TrainingInputMode,
    {File, "File", ""},
    {FastFile, "FastFile", ""},
    {Pipe, "Pipe", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to remove
    # tags from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The key values of tags that you want to remove.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateConfiguredAudienceModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model that
    # you want to update.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "configuredAudienceModelArn"}

    # The new output configuration.
    member output_config : AWS::CleanRoomsML::ConfiguredAudienceModelOutputConfig, "outputConfig"

    # The Amazon Resource Name (ARN) of the new audience model that you want
    # to use.
    member audience_model_arn : ::String, "audienceModelArn"

    # The new value for whether to share audience metrics.
    member shared_audience_metrics : ::Array((AWS::CleanRoomsML::SharedAudienceMetrics | ::String)), "sharedAudienceMetrics", converter: ::JSON::ArrayConverter(AWS::CleanRoomsML::Converters::SharedAudienceMetrics)

    # The minimum number of users from the seed audience that must match
    # with users in the training data of the audience model.
    member min_matching_seed_size : ::Int32, "minMatchingSeedSize"

    # The new audience size configuration.
    member audience_size_config : AWS::CleanRoomsML::AudienceSizeConfig, "audienceSizeConfig"

    # The new description of the configured audience model.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateConfiguredAudienceModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the configured audience model that
    # was updated.
    member configured_audience_model_arn : ::String, "configuredAudienceModelArn", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request parameters for this request are incorrect.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Configuration information about the compute workers that perform the
  # transform job.
  class WorkerComputeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The instance type of the compute workers that are used.
    member type_ : (AWS::CleanRoomsML::WorkerComputeType | ::String), "type", default: AWS::CleanRoomsML::WorkerComputeType::Cr1X, converter: AWS::CleanRoomsML::Converters::WorkerComputeType

    # The number of compute workers that are used.
    member number : ::Int32, "number", default: 16

    member properties : AWS::CleanRoomsML::WorkerComputeConfigurationProperties::Type, "properties", converter: AWS::CleanRoomsML::WorkerComputeConfigurationProperties

    define_shape_methods
  end

  # The configuration properties for the worker compute environment. These
  # properties allow you to customize the compute settings for your Clean
  # Rooms workloads.
  module WorkerComputeConfigurationProperties
    module Readers
      define_variant_readers(
        {as_spark, Variants::Spark, ::Hash(::String, ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Spark configuration properties for SQL workloads. This map
      # contains key-value pairs that configure Apache Spark settings to
      # optimize performance for your data processing jobs. You can specify up
      # to 50 Spark properties, with each key being 1-200 characters and each
      # value being 0-500 characters. These properties allow you to adjust
      # compute capacity for large datasets and complex workloads.
      class Spark
        getter value : ::Hash(::String, ::String)

        def initialize(@value : ::Hash(::String, ::String))
        end

        include Readers
        override_variant_reader(as_spark, ::Hash(::String, ::String))

        def self.new(pull : ::JSON::PullParser)
          h = {} of ::String => ::String
          pull.read_object do |__key|
            h[__key] = ::String.new(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Spark | Unknown

    define_variant_factories(
      {spark, Spark, ::Hash(::String, ::String)},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "spark" then Variants::Spark.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "WorkerComputeConfigurationProperties",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "WorkerComputeConfigurationProperties",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Spark then "spark"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CleanRoomsML::WorkerComputeConfigurationProperties::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::CleanRoomsML::WorkerComputeConfigurationProperties.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CleanRoomsML::WorkerComputeConfigurationProperties.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CleanRoomsML::WorkerComputeConfigurationProperties.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CleanRoomsML::WorkerComputeConfigurationProperties.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CleanRoomsML::WorkerComputeType, WorkerComputeType,
    {Cr1X, "CR.1X", ""},
    {Cr4X, "CR.4X", ""},
    {Cr8X, "CR.8X", ""},
  )
end
