require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::FIS
  ::AWS::Core.define_aws_enum(::AWS::FIS::AccountTargeting, AccountTargeting,
    {SingleAccount, "single-account", ""},
    {MultiAccount, "multi-account", ""},
  )

  # Describes an action. For more information, see [FIS
  # actions](https://docs.aws.amazon.com/fis/latest/userguide/fis-actions-reference.html)
  # in the *Fault Injection Service User Guide*.
  class Action
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the action.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the action.
    member arn : ::String, "arn"

    # The description for the action.
    member description : ::String, "description"

    # The action parameters, if applicable.
    member parameters : ::Hash(::String, AWS::FIS::ActionParameter), "parameters"

    # The supported targets for the action.
    member targets : ::Hash(::String, AWS::FIS::ActionTarget), "targets"

    # The tags for the action.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Describes a parameter for an action.
  class ActionParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter description.
    member description : ::String, "description"

    # Indicates whether the parameter is required.
    member required : ::Bool, "required"

    define_shape_methods
  end

  # Provides a summary of an action.
  class ActionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the action.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the action.
    member arn : ::String, "arn"

    # The description for the action.
    member description : ::String, "description"

    # The targets for the action.
    member targets : ::Hash(::String, AWS::FIS::ActionTarget), "targets"

    # The tags for the action.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Describes a target for an action.
  class ActionTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource type of the target.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FIS::ActionsMode, ActionsMode,
    {SkipAll, "skip-all", ""},
    {RunAll, "run-all", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request could not be processed because of a conflict.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Specifies an action for an experiment template.
  #
  # For more information, see
  # [Actions](https://docs.aws.amazon.com/fis/latest/userguide/actions.html)
  # in the *Fault Injection Service User Guide*.
  class CreateExperimentTemplateActionInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the action. The format of the action ID is:
    # aws:*service-name*:*action-type*.
    member action_id : ::String, "actionId", required: true

    # A description for the action.
    member description : ::String, "description"

    # The parameters for the action, if applicable.
    member parameters : ::Hash(::String, ::String), "parameters"

    # The targets for the action.
    member targets : ::Hash(::String, ::String), "targets"

    # The name of the action that must be completed before the current
    # action starts. Omit this parameter to run the action at the start of
    # the experiment.
    member start_after : ::Array(::String), "startAfter"

    define_shape_methods
  end

  # Specifies experiment options for an experiment template.
  class CreateExperimentTemplateExperimentOptionsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the account targeting setting for experiment options.
    member account_targeting : (AWS::FIS::AccountTargeting | ::String), "accountTargeting", converter: AWS::FIS::Converters::AccountTargeting

    # Specifies the empty target resolution mode for experiment options.
    member empty_target_resolution_mode : (AWS::FIS::EmptyTargetResolutionMode | ::String), "emptyTargetResolutionMode", converter: AWS::FIS::Converters::EmptyTargetResolutionMode

    define_shape_methods
  end

  # Specifies the configuration for experiment logging.
  class CreateExperimentTemplateLogConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The schema version.
    member log_schema_version : ::Int32, "logSchemaVersion", required: true

    # The configuration for experiment logging to Amazon CloudWatch Logs.
    member cloud_watch_logs_configuration : AWS::FIS::ExperimentTemplateCloudWatchLogsLogConfigurationInput, "cloudWatchLogsConfiguration"

    # The configuration for experiment logging to Amazon S3.
    member s3_configuration : AWS::FIS::ExperimentTemplateS3LogConfigurationInput, "s3Configuration"

    define_shape_methods
  end

  # Specifies the configuration for experiment reports.
  class CreateExperimentTemplateReportConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The output destinations of the experiment report.
    member outputs : AWS::FIS::ExperimentTemplateReportConfigurationOutputsInput, "outputs"

    # The data sources for the experiment report.
    member data_sources : AWS::FIS::ExperimentTemplateReportConfigurationDataSourcesInput, "dataSources"

    # The duration before the experiment start time for the data sources to
    # include in the report.
    member pre_experiment_duration : ::String, "preExperimentDuration"

    # The duration after the experiment end time for the data sources to
    # include in the report.
    member post_experiment_duration : ::String, "postExperimentDuration"

    define_shape_methods
  end

  class CreateExperimentTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # A description for the experiment template.
    member description : ::String, "description", required: true

    # **Required.**
    # The stop conditions.
    member stop_conditions : ::Array(AWS::FIS::CreateExperimentTemplateStopConditionInput), "stopConditions", required: true

    # The targets for the experiment.
    member targets : ::Hash(::String, AWS::FIS::CreateExperimentTemplateTargetInput), "targets"

    # **Required.**
    # The actions for the experiment.
    member actions : ::Hash(::String, AWS::FIS::CreateExperimentTemplateActionInput), "actions", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role that grants the FIS
    # service permission to perform service actions on your behalf.
    member role_arn : ::String, "roleArn", required: true

    # The tags to apply to the experiment template.
    member tags : ::Hash(::String, ::String), "tags"

    # The configuration for experiment logging.
    member log_configuration : AWS::FIS::CreateExperimentTemplateLogConfigurationInput, "logConfiguration"

    # The experiment options for the experiment template.
    member experiment_options : AWS::FIS::CreateExperimentTemplateExperimentOptionsInput, "experimentOptions"

    # The experiment report configuration for the experiment template.
    member experiment_report_configuration : AWS::FIS::CreateExperimentTemplateReportConfigurationInput, "experimentReportConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateExperimentTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the experiment template.
    member experiment_template : AWS::FIS::ExperimentTemplate, "experimentTemplate"

    define_shape_methods
  end

  # Specifies a stop condition for an experiment template.
  class CreateExperimentTemplateStopConditionInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source for the stop condition. Specify `aws:cloudwatch:alarm` if
    # the stop condition is defined by a CloudWatch alarm. Specify `none` if
    # there is no stop condition.
    member source : ::String, "source", required: true

    # The Amazon Resource Name (ARN) of the CloudWatch alarm. This is
    # required if the source is a CloudWatch alarm.
    member value : ::String, "value"

    define_shape_methods
  end

  # Specifies a target for an experiment. You must specify at least one
  # Amazon Resource Name (ARN) or at least one resource tag. You cannot
  # specify both ARNs and tags.
  #
  # For more information, see
  # [Targets](https://docs.aws.amazon.com/fis/latest/userguide/targets.html)
  # in the *Fault Injection Service User Guide*.
  class CreateExperimentTemplateTargetInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource type. The resource type must be supported for the
    # specified action.
    member resource_type : ::String, "resourceType", required: true

    # **Required.**
    # Scopes the identified resources to a specific count of the resources
    # at random, or a percentage of the resources. All identified resources
    # are included in the target.
    #
    # - ALL - Run the action on all identified targets. This is the default.
    # - COUNT(n) - Run the action on the specified number of targets, chosen
    #   from the identified targets at random. For example, COUNT(1) selects
    #   one of the targets.
    # - PERCENT(n) - Run the action on the specified percentage of targets,
    #   chosen from the identified targets at random. For example,
    #   PERCENT(25) selects 25% of the targets.
    member selection_mode : ::String, "selectionMode", required: true

    # The Amazon Resource Names (ARNs) of the resources.
    member resource_arns : ::Array(::String), "resourceArns"

    # The tags for the target resources.
    member resource_tags : ::Hash(::String, ::String), "resourceTags"

    # The filters to apply to identify target resources using specific
    # attributes.
    member filters : ::Array(AWS::FIS::ExperimentTemplateTargetInputFilter), "filters"

    # The resource type parameters.
    member parameters : ::Hash(::String, ::String), "parameters"

    define_shape_methods
  end

  class CreateTargetAccountConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The experiment template ID.
    member experiment_template_id : ::String, "experimentTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "experimentTemplateId"}

    # **Required.**
    # The Amazon Web Services account ID of the target account.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, http: {location: :label, wire: "accountId"}

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role for the target account.
    member role_arn : ::String, "roleArn", required: true

    # The description of the target account.
    member description : ::String, "description"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateTargetAccountConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the target account configuration.
    member target_account_configuration : AWS::FIS::TargetAccountConfiguration, "targetAccountConfiguration"

    define_shape_methods
  end

  class DeleteExperimentTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the experiment template.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteExperimentTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the experiment template.
    member experiment_template : AWS::FIS::ExperimentTemplate, "experimentTemplate"

    define_shape_methods
  end

  class DeleteTargetAccountConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the experiment template.
    member experiment_template_id : ::String, "experimentTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "experimentTemplateId"}

    # **Required.**
    # The Amazon Web Services account ID of the target account.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, http: {location: :label, wire: "accountId"}

    define_shape_methods
  end

  class DeleteTargetAccountConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the target account configuration.
    member target_account_configuration : AWS::FIS::TargetAccountConfiguration, "targetAccountConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FIS::EmptyTargetResolutionMode, EmptyTargetResolutionMode,
    {Fail, "fail", ""},
    {Skip, "skip", ""},
  )

  # Describes an experiment.
  class Experiment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the experiment.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the experiment.
    member arn : ::String, "arn"

    # The ID of the experiment template.
    member experiment_template_id : ::String, "experimentTemplateId"

    # The Amazon Resource Name (ARN) of an IAM role that grants the FIS
    # service permission to perform service actions on your behalf.
    member role_arn : ::String, "roleArn"

    # The state of the experiment.
    member state : AWS::FIS::ExperimentState, "state"

    # The targets for the experiment.
    member targets : ::Hash(::String, AWS::FIS::ExperimentTarget), "targets"

    # The actions for the experiment.
    member actions : ::Hash(::String, AWS::FIS::ExperimentAction), "actions"

    # The stop conditions for the experiment.
    member stop_conditions : ::Array(AWS::FIS::ExperimentStopCondition), "stopConditions"

    # The time that the experiment was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the experiment started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the experiment ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The tags for the experiment.
    member tags : ::Hash(::String, ::String), "tags"

    # The configuration for experiment logging.
    member log_configuration : AWS::FIS::ExperimentLogConfiguration, "logConfiguration"

    # The experiment options for the experiment.
    member experiment_options : AWS::FIS::ExperimentOptions, "experimentOptions"

    # The count of target account configurations for the experiment.
    member target_account_configurations_count : ::Int64, "targetAccountConfigurationsCount"

    # The experiment report configuration for the experiment.
    member experiment_report_configuration : AWS::FIS::ExperimentReportConfiguration, "experimentReportConfiguration"

    # The experiment report for the experiment.
    member experiment_report : AWS::FIS::ExperimentReport, "experimentReport"

    define_shape_methods
  end

  # Describes the action for an experiment.
  class ExperimentAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the action.
    member action_id : ::String, "actionId"

    # The description for the action.
    member description : ::String, "description"

    # The parameters for the action.
    member parameters : ::Hash(::String, ::String), "parameters"

    # The targets for the action.
    member targets : ::Hash(::String, ::String), "targets"

    # The name of the action that must be completed before this action
    # starts.
    member start_after : ::Array(::String), "startAfter"

    # The state of the action.
    member state : AWS::FIS::ExperimentActionState, "state"

    # The time that the action started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the action ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes the state of an action.
  class ExperimentActionState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the action.
    member status : (AWS::FIS::ExperimentActionStatus | ::String), "status", converter: AWS::FIS::Converters::ExperimentActionStatus

    # The reason for the state.
    member reason : ::String, "reason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FIS::ExperimentActionStatus, ExperimentActionStatus,
    {Pending, "pending", ""},
    {Initiating, "initiating", ""},
    {Running, "running", ""},
    {Completed, "completed", ""},
    {Cancelled, "cancelled", ""},
    {Stopping, "stopping", ""},
    {Stopped, "stopped", ""},
    {Failed, "failed", ""},
    {Skipped, "skipped", ""},
  )

  # Describes the configuration for experiment logging to Amazon CloudWatch
  # Logs.
  class ExperimentCloudWatchLogsLogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the destination Amazon CloudWatch
    # Logs log group.
    member log_group_arn : ::String, "logGroupArn"

    define_shape_methods
  end

  # Describes the error when an experiment has `failed`.
  class ExperimentError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services Account ID where the experiment failure
    # occurred.
    member account_id : ::String, "accountId"

    # The error code for the failed experiment.
    member code : ::String, "code"

    # Context for the section of the experiment template that failed.
    member location : ::String, "location"

    define_shape_methods
  end

  # Describes the configuration for experiment logging.
  class ExperimentLogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration for experiment logging to Amazon CloudWatch Logs.
    member cloud_watch_logs_configuration : AWS::FIS::ExperimentCloudWatchLogsLogConfiguration, "cloudWatchLogsConfiguration"

    # The configuration for experiment logging to Amazon S3.
    member s3_configuration : AWS::FIS::ExperimentS3LogConfiguration, "s3Configuration"

    # The schema version.
    member log_schema_version : ::Int32, "logSchemaVersion"

    define_shape_methods
  end

  # Describes the options for an experiment.
  class ExperimentOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account targeting setting for an experiment.
    member account_targeting : (AWS::FIS::AccountTargeting | ::String), "accountTargeting", converter: AWS::FIS::Converters::AccountTargeting

    # The empty target resolution mode for an experiment.
    member empty_target_resolution_mode : (AWS::FIS::EmptyTargetResolutionMode | ::String), "emptyTargetResolutionMode", converter: AWS::FIS::Converters::EmptyTargetResolutionMode

    # The actions mode of the experiment that is set from the
    # StartExperiment API command.
    member actions_mode : (AWS::FIS::ActionsMode | ::String), "actionsMode", converter: AWS::FIS::Converters::ActionsMode

    define_shape_methods
  end

  # Describes the experiment report.
  class ExperimentReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the experiment report.
    member state : AWS::FIS::ExperimentReportState, "state"

    # The S3 destination of the experiment report.
    member s3_reports : ::Array(AWS::FIS::ExperimentReportS3Report), "s3Reports"

    define_shape_methods
  end

  # Describes the report configuration for the experiment. For more
  # information, see [Experiment report configurations for AWS
  # FIS](https://docs.aws.amazon.com/fis/latest/userguide/experiment-report-configuration).
  class ExperimentReportConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The output destinations of the experiment report.
    member outputs : AWS::FIS::ExperimentReportConfigurationOutputs, "outputs"

    # The data sources for the experiment report.
    member data_sources : AWS::FIS::ExperimentReportConfigurationDataSources, "dataSources"

    # The duration before the experiment start time for the data sources to
    # include in the report.
    member pre_experiment_duration : ::String, "preExperimentDuration"

    # The duration after the experiment end time for the data sources to
    # include in the report.
    member post_experiment_duration : ::String, "postExperimentDuration"

    define_shape_methods
  end

  # Specifies the CloudWatch dashboard to include in the experiment report.
  # The dashboard widgets will be captured as snapshot graphs within the
  # report.
  class ExperimentReportConfigurationCloudWatchDashboard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the CloudWatch dashboard to include
    # in the experiment report.
    member dashboard_identifier : ::String, "dashboardIdentifier"

    define_shape_methods
  end

  # Describes the data sources for the experiment report.
  class ExperimentReportConfigurationDataSources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CloudWatch dashboards to include as data sources in the experiment
    # report.
    member cloud_watch_dashboards : ::Array(AWS::FIS::ExperimentReportConfigurationCloudWatchDashboard), "cloudWatchDashboards"

    define_shape_methods
  end

  # Describes the output destinations of the experiment report.
  class ExperimentReportConfigurationOutputs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The S3 destination for the experiment report.
    member s3_configuration : AWS::FIS::ExperimentReportConfigurationOutputsS3Configuration, "s3Configuration"

    define_shape_methods
  end

  # Specifies the S3 destination for the experiment report.
  class ExperimentReportConfigurationOutputsS3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the S3 bucket where the experiment report will be stored.
    member bucket_name : ::String, "bucketName"

    # The prefix of the S3 bucket where the experiment report will be
    # stored.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # Describes the error when experiment report generation has failed.
  class ExperimentReportError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code for the failed experiment report generation.
    member code : ::String, "code"

    define_shape_methods
  end

  # Describes the S3 destination for the report.
  class ExperimentReportS3Report
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the generated report.
    member arn : ::String, "arn"

    # The report type for the experiment report.
    member report_type : ::String, "reportType"

    define_shape_methods
  end

  # Describes the state of the experiment report generation.
  class ExperimentReportState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the experiment report generation.
    member status : (AWS::FIS::ExperimentReportStatus | ::String), "status", converter: AWS::FIS::Converters::ExperimentReportStatus

    # The reason for the state of the experiment report generation.
    member reason : ::String, "reason"

    # The error information of the experiment when the experiment report
    # generation has failed.
    member error : AWS::FIS::ExperimentReportError, "error"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FIS::ExperimentReportStatus, ExperimentReportStatus,
    {Pending, "pending", ""},
    {Running, "running", ""},
    {Completed, "completed", ""},
    {Cancelled, "cancelled", ""},
    {Failed, "failed", ""},
  )

  # Describes the configuration for experiment logging to Amazon S3.
  class ExperimentS3LogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the destination bucket.
    member bucket_name : ::String, "bucketName"

    # The bucket prefix.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # Describes the state of an experiment.
  class ExperimentState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the experiment.
    member status : (AWS::FIS::ExperimentStatus | ::String), "status", converter: AWS::FIS::Converters::ExperimentStatus

    # The reason for the state.
    member reason : ::String, "reason"

    # The error information of the experiment when the action has `failed`.
    member error : AWS::FIS::ExperimentError, "error"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FIS::ExperimentStatus, ExperimentStatus,
    {Pending, "pending", ""},
    {Initiating, "initiating", ""},
    {Running, "running", ""},
    {Completed, "completed", ""},
    {Stopping, "stopping", ""},
    {Stopped, "stopped", ""},
    {Failed, "failed", ""},
    {Cancelled, "cancelled", ""},
  )

  # Describes the stop condition for an experiment.
  class ExperimentStopCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The source for the stop condition.
    member source : ::String, "source"

    # The Amazon Resource Name (ARN) of the CloudWatch alarm, if applicable.
    member value : ::String, "value"

    define_shape_methods
  end

  # Provides a summary of an experiment.
  class ExperimentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the experiment.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the experiment.
    member arn : ::String, "arn"

    # The ID of the experiment template.
    member experiment_template_id : ::String, "experimentTemplateId"

    # The state of the experiment.
    member state : AWS::FIS::ExperimentState, "state"

    # The time that the experiment was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The tags for the experiment.
    member tags : ::Hash(::String, ::String), "tags"

    # The experiment options for the experiment.
    member experiment_options : AWS::FIS::ExperimentOptions, "experimentOptions"

    define_shape_methods
  end

  # Describes a target for an experiment.
  class ExperimentTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource type.
    member resource_type : ::String, "resourceType"

    # The Amazon Resource Names (ARNs) of the resources.
    member resource_arns : ::Array(::String), "resourceArns"

    # The tags for the target resources.
    member resource_tags : ::Hash(::String, ::String), "resourceTags"

    # The filters to apply to identify target resources using specific
    # attributes.
    member filters : ::Array(AWS::FIS::ExperimentTargetFilter), "filters"

    # Scopes the identified resources to a specific count or percentage.
    member selection_mode : ::String, "selectionMode"

    # The resource type parameters.
    member parameters : ::Hash(::String, ::String), "parameters"

    define_shape_methods
  end

  # Describes a target account configuration for an experiment.
  class ExperimentTargetAccountConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of an IAM role for the target account.
    member role_arn : ::String, "roleArn"

    # The Amazon Web Services account ID of the target account.
    member account_id : ::String, "accountId"

    # The description of the target account.
    member description : ::String, "description"

    define_shape_methods
  end

  # Provides a summary of a target account configuration.
  class ExperimentTargetAccountConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of an IAM role for the target account.
    member role_arn : ::String, "roleArn"

    # The Amazon Web Services account ID of the target account.
    member account_id : ::String, "accountId"

    # The description of the target account.
    member description : ::String, "description"

    define_shape_methods
  end

  # Describes a filter used for the target resources in an experiment.
  class ExperimentTargetFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attribute path for the filter.
    member path : ::String, "path"

    # The attribute values for the filter.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # Describes an experiment template.
  class ExperimentTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the experiment template.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the experiment template.
    member arn : ::String, "arn"

    # The description for the experiment template.
    member description : ::String, "description"

    # The targets for the experiment.
    member targets : ::Hash(::String, AWS::FIS::ExperimentTemplateTarget), "targets"

    # The actions for the experiment.
    member actions : ::Hash(::String, AWS::FIS::ExperimentTemplateAction), "actions"

    # The stop conditions for the experiment.
    member stop_conditions : ::Array(AWS::FIS::ExperimentTemplateStopCondition), "stopConditions"

    # The time the experiment template was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the experiment template was last updated.
    member last_update_time : ::Time, "lastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of an IAM role.
    member role_arn : ::String, "roleArn"

    # The tags for the experiment template.
    member tags : ::Hash(::String, ::String), "tags"

    # The configuration for experiment logging.
    member log_configuration : AWS::FIS::ExperimentTemplateLogConfiguration, "logConfiguration"

    # The experiment options for an experiment template.
    member experiment_options : AWS::FIS::ExperimentTemplateExperimentOptions, "experimentOptions"

    # The count of target account configurations for the experiment
    # template.
    member target_account_configurations_count : ::Int64, "targetAccountConfigurationsCount"

    # Describes the report configuration for the experiment template.
    member experiment_report_configuration : AWS::FIS::ExperimentTemplateReportConfiguration, "experimentReportConfiguration"

    define_shape_methods
  end

  # Describes an action for an experiment template.
  class ExperimentTemplateAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the action.
    member action_id : ::String, "actionId"

    # A description for the action.
    member description : ::String, "description"

    # The parameters for the action.
    member parameters : ::Hash(::String, ::String), "parameters"

    # The targets for the action.
    member targets : ::Hash(::String, ::String), "targets"

    # The name of the action that must be completed before the current
    # action starts.
    member start_after : ::Array(::String), "startAfter"

    define_shape_methods
  end

  # Describes the configuration for experiment logging to Amazon CloudWatch
  # Logs.
  class ExperimentTemplateCloudWatchLogsLogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the destination Amazon CloudWatch
    # Logs log group.
    member log_group_arn : ::String, "logGroupArn"

    define_shape_methods
  end

  # Specifies the configuration for experiment logging to Amazon CloudWatch
  # Logs.
  class ExperimentTemplateCloudWatchLogsLogConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the destination Amazon CloudWatch
    # Logs log group.
    member log_group_arn : ::String, "logGroupArn", required: true

    define_shape_methods
  end

  # Describes the experiment options for an experiment template.
  class ExperimentTemplateExperimentOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account targeting setting for an experiment template.
    member account_targeting : (AWS::FIS::AccountTargeting | ::String), "accountTargeting", converter: AWS::FIS::Converters::AccountTargeting

    # The empty target resolution mode for an experiment template.
    member empty_target_resolution_mode : (AWS::FIS::EmptyTargetResolutionMode | ::String), "emptyTargetResolutionMode", converter: AWS::FIS::Converters::EmptyTargetResolutionMode

    define_shape_methods
  end

  # Describes the configuration for experiment logging.
  class ExperimentTemplateLogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration for experiment logging to Amazon CloudWatch Logs.
    member cloud_watch_logs_configuration : AWS::FIS::ExperimentTemplateCloudWatchLogsLogConfiguration, "cloudWatchLogsConfiguration"

    # The configuration for experiment logging to Amazon S3.
    member s3_configuration : AWS::FIS::ExperimentTemplateS3LogConfiguration, "s3Configuration"

    # The schema version.
    member log_schema_version : ::Int32, "logSchemaVersion"

    define_shape_methods
  end

  # Describes the experiment report configuration. For more information, see
  # [Experiment report configurations for AWS
  # FIS](https://docs.aws.amazon.com/fis/latest/userguide/experiment-report-configuration).
  class ExperimentTemplateReportConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the output destinations of the experiment report.
    member outputs : AWS::FIS::ExperimentTemplateReportConfigurationOutputs, "outputs"

    # The data sources for the experiment report.
    member data_sources : AWS::FIS::ExperimentTemplateReportConfigurationDataSources, "dataSources"

    # The duration before the experiment start time for the data sources to
    # include in the report.
    member pre_experiment_duration : ::String, "preExperimentDuration"

    # The duration after the experiment end time for the data sources to
    # include in the report.
    member post_experiment_duration : ::String, "postExperimentDuration"

    define_shape_methods
  end

  # The CloudWatch dashboards to include as data sources in the experiment
  # report.
  class ExperimentTemplateReportConfigurationCloudWatchDashboard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the CloudWatch dashboard to include
    # in the experiment report.
    member dashboard_identifier : ::String, "dashboardIdentifier"

    define_shape_methods
  end

  # Describes the data sources for the experiment report.
  class ExperimentTemplateReportConfigurationDataSources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CloudWatch dashboards to include as data sources in the experiment
    # report.
    member cloud_watch_dashboards : ::Array(AWS::FIS::ExperimentTemplateReportConfigurationCloudWatchDashboard), "cloudWatchDashboards"

    define_shape_methods
  end

  # Specifies the data sources for the experiment report.
  class ExperimentTemplateReportConfigurationDataSourcesInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The CloudWatch dashboards to include as data sources in the experiment
    # report.
    member cloud_watch_dashboards : ::Array(AWS::FIS::ReportConfigurationCloudWatchDashboardInput), "cloudWatchDashboards"

    define_shape_methods
  end

  # The output destinations of the experiment report.
  class ExperimentTemplateReportConfigurationOutputs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The S3 destination for the experiment report.
    member s3_configuration : AWS::FIS::ReportConfigurationS3Output, "s3Configuration"

    define_shape_methods
  end

  # Specifies the outputs for the experiment templates.
  class ExperimentTemplateReportConfigurationOutputsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The S3 destination for the experiment report.
    member s3_configuration : AWS::FIS::ReportConfigurationS3OutputInput, "s3Configuration"

    define_shape_methods
  end

  # Describes the configuration for experiment logging to Amazon S3.
  class ExperimentTemplateS3LogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the destination bucket.
    member bucket_name : ::String, "bucketName"

    # The bucket prefix.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # Specifies the configuration for experiment logging to Amazon S3.
  class ExperimentTemplateS3LogConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the destination bucket.
    member bucket_name : ::String, "bucketName", required: true

    # The bucket prefix.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # Describes a stop condition for an experiment template.
  class ExperimentTemplateStopCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The source for the stop condition.
    member source : ::String, "source"

    # The Amazon Resource Name (ARN) of the CloudWatch alarm, if applicable.
    member value : ::String, "value"

    define_shape_methods
  end

  # Provides a summary of an experiment template.
  class ExperimentTemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the experiment template.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the experiment template.
    member arn : ::String, "arn"

    # The description of the experiment template.
    member description : ::String, "description"

    # The time that the experiment template was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the experiment template was last updated.
    member last_update_time : ::Time, "lastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # The tags for the experiment template.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Describes a target for an experiment template.
  class ExperimentTemplateTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource type.
    member resource_type : ::String, "resourceType"

    # The Amazon Resource Names (ARNs) of the targets.
    member resource_arns : ::Array(::String), "resourceArns"

    # The tags for the target resources.
    member resource_tags : ::Hash(::String, ::String), "resourceTags"

    # The filters to apply to identify target resources using specific
    # attributes.
    member filters : ::Array(AWS::FIS::ExperimentTemplateTargetFilter), "filters"

    # Scopes the identified resources to a specific count or percentage.
    member selection_mode : ::String, "selectionMode"

    # The resource type parameters.
    member parameters : ::Hash(::String, ::String), "parameters"

    define_shape_methods
  end

  # Describes a filter used for the target resources in an experiment
  # template.
  class ExperimentTemplateTargetFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attribute path for the filter.
    member path : ::String, "path"

    # The attribute values for the filter.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # Specifies a filter used for the target resource input in an experiment
  # template.
  #
  # For more information, see [Resource
  # filters](https://docs.aws.amazon.com/fis/latest/userguide/targets.html#target-filters)
  # in the *Fault Injection Service User Guide*.
  class ExperimentTemplateTargetInputFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The attribute path for the filter.
    member path : ::String, "path", required: true

    # **Required.**
    # The attribute values for the filter.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  class GetActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the action.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the action.
    member action : AWS::FIS::Action, "action"

    define_shape_methods
  end

  class GetExperimentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the experiment.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetExperimentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the experiment.
    member experiment : AWS::FIS::Experiment, "experiment"

    define_shape_methods
  end

  class GetExperimentTargetAccountConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the experiment.
    member experiment_id : ::String, "experimentId", ignore_serialize: true, required: true, http: {location: :label, wire: "experimentId"}

    # **Required.**
    # The Amazon Web Services account ID of the target account.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, http: {location: :label, wire: "accountId"}

    define_shape_methods
  end

  class GetExperimentTargetAccountConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the target account configuration.
    member target_account_configuration : AWS::FIS::ExperimentTargetAccountConfiguration, "targetAccountConfiguration"

    define_shape_methods
  end

  class GetExperimentTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the experiment template.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetExperimentTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the experiment template.
    member experiment_template : AWS::FIS::ExperimentTemplate, "experimentTemplate"

    define_shape_methods
  end

  class GetSafetyLeverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the safety lever.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetSafetyLeverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the safety lever.
    member safety_lever : AWS::FIS::SafetyLever, "safetyLever"

    define_shape_methods
  end

  class GetTargetAccountConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the experiment template.
    member experiment_template_id : ::String, "experimentTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "experimentTemplateId"}

    # **Required.**
    # The Amazon Web Services account ID of the target account.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, http: {location: :label, wire: "accountId"}

    define_shape_methods
  end

  class GetTargetAccountConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the target account configuration.
    member target_account_configuration : AWS::FIS::TargetAccountConfiguration, "targetAccountConfiguration"

    define_shape_methods
  end

  class GetTargetResourceTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource type.
    member resource_type : ::String, "resourceType", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceType"}

    define_shape_methods
  end

  class GetTargetResourceTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the resource type.
    member target_resource_type : AWS::FIS::TargetResourceType, "targetResourceType"

    define_shape_methods
  end

  class ListActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The actions.
    member actions : ::Array(AWS::FIS::ActionSummary), "actions"

    # The token to use to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListExperimentResolvedTargetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the experiment.
    member experiment_id : ::String, "experimentId", ignore_serialize: true, required: true, http: {location: :label, wire: "experimentId"}

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # nextToken value.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The name of the target.
    member target_name : ::String, "targetName", ignore_serialize: true, http: {location: :query, wire: "targetName"}

    define_shape_methods
  end

  class ListExperimentResolvedTargetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resolved targets.
    member resolved_targets : ::Array(AWS::FIS::ResolvedTarget), "resolvedTargets"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListExperimentTargetAccountConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the experiment.
    member experiment_id : ::String, "experimentId", ignore_serialize: true, required: true, http: {location: :label, wire: "experimentId"}

    # The token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListExperimentTargetAccountConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The target account configurations.
    member target_account_configurations : ::Array(AWS::FIS::ExperimentTargetAccountConfigurationSummary), "targetAccountConfigurations"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListExperimentTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListExperimentTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The experiment templates.
    member experiment_templates : ::Array(AWS::FIS::ExperimentTemplateSummary), "experimentTemplates"

    # The token to use to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListExperimentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The ID of the experiment template.
    member experiment_template_id : ::String, "experimentTemplateId", ignore_serialize: true, http: {location: :query, wire: "experimentTemplateId"}

    define_shape_methods
  end

  class ListExperimentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The experiments.
    member experiments : ::Array(AWS::FIS::ExperimentSummary), "experiments"

    # The token to use to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags for the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListTargetAccountConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the experiment template.
    member experiment_template_id : ::String, "experimentTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "experimentTemplateId"}

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # nextToken value.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTargetAccountConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The target account configurations.
    member target_account_configurations : ::Array(AWS::FIS::TargetAccountConfigurationSummary), "targetAccountConfigurations"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTargetResourceTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # `nextToken` value.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTargetResourceTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The target resource types.
    member target_resource_types : ::Array(AWS::FIS::TargetResourceTypeSummary), "targetResourceTypes"

    # The token to use to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Specifies the CloudWatch dashboard for the experiment report.
  class ReportConfigurationCloudWatchDashboardInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the CloudWatch dashboard to include
    # in the experiment report.
    member dashboard_identifier : ::String, "dashboardIdentifier"

    define_shape_methods
  end

  # Describes the S3 destination for the experiment report.
  class ReportConfigurationS3Output
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the S3 bucket where the experiment report will be stored.
    member bucket_name : ::String, "bucketName"

    # The prefix of the S3 bucket where the experiment report will be
    # stored.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # Specifies the S3 destination for the experiment report.
  class ReportConfigurationS3OutputInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the S3 bucket where the experiment report will be stored.
    member bucket_name : ::String, "bucketName"

    # The prefix of the S3 bucket where the experiment report will be
    # stored.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # Describes a resolved target.
  class ResolvedTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource type of the target.
    member resource_type : ::String, "resourceType"

    # The name of the target.
    member target_name : ::String, "targetName"

    # Information about the target.
    member target_information : ::Hash(::String, ::String), "targetInformation"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource cannot be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Describes a safety lever.
  class SafetyLever
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the safety lever.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the safety lever.
    member arn : ::String, "arn"

    # The state of the safety lever.
    member state : AWS::FIS::SafetyLeverState, "state"

    define_shape_methods
  end

  # Describes the state of the safety lever.
  class SafetyLeverState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the safety lever.
    member status : (AWS::FIS::SafetyLeverStatus | ::String), "status", converter: AWS::FIS::Converters::SafetyLeverStatus

    # The reason for the state of the safety lever.
    member reason : ::String, "reason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FIS::SafetyLeverStatus, SafetyLeverStatus,
    {Disengaged, "disengaged", ""},
    {Engaged, "engaged", ""},
    {Engaging, "engaging", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FIS::SafetyLeverStatusInput, SafetyLeverStatusInput,
    {Disengaged, "disengaged", ""},
    {Engaged, "engaged", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have exceeded your service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Specifies experiment options for running an experiment.
  class StartExperimentExperimentOptionsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the actions mode for experiment options.
    member actions_mode : (AWS::FIS::ActionsMode | ::String), "actionsMode", converter: AWS::FIS::Converters::ActionsMode

    define_shape_methods
  end

  class StartExperimentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The ID of the experiment template.
    member experiment_template_id : ::String, "experimentTemplateId", required: true

    # The experiment options for running the experiment.
    member experiment_options : AWS::FIS::StartExperimentExperimentOptionsInput, "experimentOptions"

    # The tags to apply to the experiment.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartExperimentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the experiment.
    member experiment : AWS::FIS::Experiment, "experiment"

    define_shape_methods
  end

  class StopExperimentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the experiment.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class StopExperimentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the experiment.
    member experiment : AWS::FIS::Experiment, "experiment"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags for the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Describes a target account configuration.
  class TargetAccountConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of an IAM role for the target account.
    member role_arn : ::String, "roleArn"

    # The Amazon Web Services account ID of the target account.
    member account_id : ::String, "accountId"

    # The description of the target account.
    member description : ::String, "description"

    define_shape_methods
  end

  # Provides a summary of a target account configuration.
  class TargetAccountConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of an IAM role for the target account.
    member role_arn : ::String, "roleArn"

    # The Amazon Web Services account ID of the target account.
    member account_id : ::String, "accountId"

    # The description of the target account.
    member description : ::String, "description"

    define_shape_methods
  end

  # Describes a resource type.
  class TargetResourceType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource type.
    member resource_type : ::String, "resourceType"

    # A description of the resource type.
    member description : ::String, "description"

    # The parameters for the resource type.
    member parameters : ::Hash(::String, AWS::FIS::TargetResourceTypeParameter), "parameters"

    define_shape_methods
  end

  # Describes the parameters for a resource type. Use parameters to
  # determine which tasks are identified during target resolution.
  class TargetResourceTypeParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the parameter.
    member description : ::String, "description"

    # Indicates whether the parameter is required.
    member required : ::Bool, "required"

    define_shape_methods
  end

  # Describes a resource type.
  class TargetResourceTypeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource type.
    member resource_type : ::String, "resourceType"

    # A description of the resource type.
    member description : ::String, "description"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # The tag keys to remove.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies an action for an experiment template.
  class UpdateExperimentTemplateActionInputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the action.
    member action_id : ::String, "actionId"

    # A description for the action.
    member description : ::String, "description"

    # The parameters for the action, if applicable.
    member parameters : ::Hash(::String, ::String), "parameters"

    # The targets for the action.
    member targets : ::Hash(::String, ::String), "targets"

    # The name of the action that must be completed before the current
    # action starts. Omit this parameter to run the action at the start of
    # the experiment.
    member start_after : ::Array(::String), "startAfter"

    define_shape_methods
  end

  # Specifies an experiment option for an experiment template.
  class UpdateExperimentTemplateExperimentOptionsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The empty target resolution mode of the experiment template.
    member empty_target_resolution_mode : (AWS::FIS::EmptyTargetResolutionMode | ::String), "emptyTargetResolutionMode", converter: AWS::FIS::Converters::EmptyTargetResolutionMode

    define_shape_methods
  end

  # Specifies the configuration for experiment logging.
  class UpdateExperimentTemplateLogConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configuration for experiment logging to Amazon CloudWatch Logs.
    member cloud_watch_logs_configuration : AWS::FIS::ExperimentTemplateCloudWatchLogsLogConfigurationInput, "cloudWatchLogsConfiguration"

    # The configuration for experiment logging to Amazon S3.
    member s3_configuration : AWS::FIS::ExperimentTemplateS3LogConfigurationInput, "s3Configuration"

    # The schema version.
    member log_schema_version : ::Int32, "logSchemaVersion"

    define_shape_methods
  end

  # Specifies the input for the experiment report configuration.
  class UpdateExperimentTemplateReportConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the output destinations of the experiment report.
    member outputs : AWS::FIS::ExperimentTemplateReportConfigurationOutputsInput, "outputs"

    # The data sources for the experiment report.
    member data_sources : AWS::FIS::ExperimentTemplateReportConfigurationDataSourcesInput, "dataSources"

    # The duration before the experiment start time for the data sources to
    # include in the report.
    member pre_experiment_duration : ::String, "preExperimentDuration"

    # The duration after the experiment end time for the data sources to
    # include in the report.
    member post_experiment_duration : ::String, "postExperimentDuration"

    define_shape_methods
  end

  class UpdateExperimentTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the experiment template.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # A description for the template.
    member description : ::String, "description"

    # The stop conditions for the experiment.
    member stop_conditions : ::Array(AWS::FIS::UpdateExperimentTemplateStopConditionInput), "stopConditions"

    # The targets for the experiment.
    member targets : ::Hash(::String, AWS::FIS::UpdateExperimentTemplateTargetInput), "targets"

    # The actions for the experiment.
    member actions : ::Hash(::String, AWS::FIS::UpdateExperimentTemplateActionInputItem), "actions"

    # The Amazon Resource Name (ARN) of an IAM role that grants the FIS
    # service permission to perform service actions on your behalf.
    member role_arn : ::String, "roleArn"

    # The configuration for experiment logging.
    member log_configuration : AWS::FIS::UpdateExperimentTemplateLogConfigurationInput, "logConfiguration"

    # The experiment options for the experiment template.
    member experiment_options : AWS::FIS::UpdateExperimentTemplateExperimentOptionsInput, "experimentOptions"

    # The experiment report configuration for the experiment template.
    member experiment_report_configuration : AWS::FIS::UpdateExperimentTemplateReportConfigurationInput, "experimentReportConfiguration"

    define_shape_methods
  end

  class UpdateExperimentTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the experiment template.
    member experiment_template : AWS::FIS::ExperimentTemplate, "experimentTemplate"

    define_shape_methods
  end

  # Specifies a stop condition for an experiment. You can define a stop
  # condition as a CloudWatch alarm.
  class UpdateExperimentTemplateStopConditionInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source for the stop condition. Specify `aws:cloudwatch:alarm` if
    # the stop condition is defined by a CloudWatch alarm. Specify `none` if
    # there is no stop condition.
    member source : ::String, "source", required: true

    # The Amazon Resource Name (ARN) of the CloudWatch alarm.
    member value : ::String, "value"

    define_shape_methods
  end

  # Specifies a target for an experiment. You must specify at least one
  # Amazon Resource Name (ARN) or at least one resource tag. You cannot
  # specify both.
  class UpdateExperimentTemplateTargetInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource type. The resource type must be supported for the
    # specified action.
    member resource_type : ::String, "resourceType", required: true

    # **Required.**
    # Scopes the identified resources to a specific count or percentage.
    member selection_mode : ::String, "selectionMode", required: true

    # The Amazon Resource Names (ARNs) of the targets.
    member resource_arns : ::Array(::String), "resourceArns"

    # The tags for the target resources.
    member resource_tags : ::Hash(::String, ::String), "resourceTags"

    # The filters to apply to identify target resources using specific
    # attributes.
    member filters : ::Array(AWS::FIS::ExperimentTemplateTargetInputFilter), "filters"

    # The resource type parameters.
    member parameters : ::Hash(::String, ::String), "parameters"

    define_shape_methods
  end

  # Specifies a state for a safety lever.
  class UpdateSafetyLeverStateInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The updated state of the safety lever.
    member status : (AWS::FIS::SafetyLeverStatusInput | ::String), "status", converter: AWS::FIS::Converters::SafetyLeverStatusInput, required: true

    # **Required.**
    # The reason for updating the state of the safety lever.
    member reason : ::String, "reason", required: true

    define_shape_methods
  end

  class UpdateSafetyLeverStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the safety lever.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The state of the safety lever.
    member state : AWS::FIS::UpdateSafetyLeverStateInput, "state", required: true

    define_shape_methods
  end

  class UpdateSafetyLeverStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the safety lever.
    member safety_lever : AWS::FIS::SafetyLever, "safetyLever"

    define_shape_methods
  end

  class UpdateTargetAccountConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the experiment template.
    member experiment_template_id : ::String, "experimentTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "experimentTemplateId"}

    # **Required.**
    # The Amazon Web Services account ID of the target account.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, http: {location: :label, wire: "accountId"}

    # The Amazon Resource Name (ARN) of an IAM role for the target account.
    member role_arn : ::String, "roleArn"

    # The description of the target account.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateTargetAccountConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the target account configuration.
    member target_account_configuration : AWS::FIS::TargetAccountConfiguration, "targetAccountConfiguration"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified input is not valid, or fails to satisfy the constraints
  # for the request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
