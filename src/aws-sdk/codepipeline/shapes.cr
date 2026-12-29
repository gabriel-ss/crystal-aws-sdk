require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CodePipeline
  # Represents an Amazon Web Services session credentials object. These
  # credentials are temporary credentials that are issued by Amazon Web
  # Services Secure Token Service (STS). They can be used to access input
  # and output artifacts in the S3 bucket used to store artifact for the
  # pipeline in CodePipeline.
  class AWSSessionCredentials
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The access key for the session.
    member access_key_id : ::String, "accessKeyId", required: true

    # **Required.**
    # The secret access key for the session.
    member secret_access_key : ::String, "secretAccessKey", required: true

    # **Required.**
    # The token for the session.
    member session_token : ::String, "sessionToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_key_id="
      io << "[REDACTED]"
      io << ", secret_access_key="
      io << "[REDACTED]"
      io << ", session_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the input of an AcknowledgeJob action.
  class AcknowledgeJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique system-generated ID of the job for which you want to
    # confirm receipt.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # A system-generated random number that CodePipeline uses to ensure that
    # the job is being worked on by only one job worker. Get this number
    # from the response of the PollForJobs request that returned this job.
    member nonce : ::String, "nonce", required: true

    define_shape_methods
  end

  # Represents the output of an AcknowledgeJob action.
  class AcknowledgeJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Whether the job worker has received the specified job.
    member status : (AWS::CodePipeline::JobStatus | ::String), "status", converter: AWS::CodePipeline::Converters::JobStatus

    define_shape_methods
  end

  # Represents the input of an AcknowledgeThirdPartyJob action.
  class AcknowledgeThirdPartyJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique system-generated ID of the job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # A system-generated random number that CodePipeline uses to ensure that
    # the job is being worked on by only one job worker. Get this number
    # from the response to a GetThirdPartyJobDetails request.
    member nonce : ::String, "nonce", required: true

    # **Required.**
    # The clientToken portion of the clientId and clientToken pair used to
    # verify that the calling entity is allowed access to the job and its
    # details.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods
  end

  # Represents the output of an AcknowledgeThirdPartyJob action.
  class AcknowledgeThirdPartyJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status information for the third party job, if any.
    member status : (AWS::CodePipeline::JobStatus | ::String), "status", converter: AWS::CodePipeline::Converters::JobStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::ActionCategory, ActionCategory,
    {Source, "Source", ""},
    {Build, "Build", ""},
    {Deploy, "Deploy", ""},
    {Test, "Test", ""},
    {Invoke, "Invoke", ""},
    {Approval, "Approval", ""},
    {Compute, "Compute", ""},
  )

  # Represents information about an action configuration.
  class ActionConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The configuration data for the action.
    member configuration : ::Hash(::String, ::String), "configuration"

    define_shape_methods
  end

  # Represents information about an action configuration property.
  class ActionConfigurationProperty
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the action configuration property.
    member name : ::String, "name", required: true

    # **Required.**
    # Whether the configuration property is a required value.
    member required : ::Bool, "required", default: false, required: true

    # **Required.**
    # Whether the configuration property is a key.
    member key : ::Bool, "key", default: false, required: true

    # **Required.**
    # Whether the configuration property is secret. Secrets are hidden from
    # all calls except for `GetJobDetails`, `GetThirdPartyJobDetails`,
    # `PollForJobs`, and `PollForThirdPartyJobs`.
    #
    # When updating a pipeline, passing * * * * * without changing any other
    # values of the action preserves the previous value of the secret.
    member secret : ::Bool, "secret", default: false, required: true

    # Indicates that the property is used with `PollForJobs`. When creating
    # a custom action, an action can have up to one queryable property. If
    # it has one, that property must be both required and not secret.
    #
    # If you create a pipeline with a custom action type, and that custom
    # action contains a queryable property, the value for that configuration
    # property is subject to other restrictions. The value must be less than
    # or equal to twenty (20) characters. The value can contain only
    # alphanumeric characters, underscores, and hyphens.
    member queryable : ::Bool, "queryable", default: false

    # The description of the action configuration property that is displayed
    # to users.
    member description : ::String, "description"

    # The type of the configuration property.
    member type_ : (AWS::CodePipeline::ActionConfigurationPropertyType | ::String), "type", converter: AWS::CodePipeline::Converters::ActionConfigurationPropertyType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::ActionConfigurationPropertyType, ActionConfigurationPropertyType,
    {String, "String", ""},
    {Number, "Number", ""},
    {Boolean, "Boolean", ""},
  )

  # Represents the context of an action in the stage of a pipeline to a job
  # worker.
  class ActionContext
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the action in the context of a job.
    member name : ::String, "name"

    # The system-generated unique ID that corresponds to an action's
    # execution.
    member action_execution_id : ::String, "actionExecutionId"

    define_shape_methods
  end

  # Represents information about an action declaration.
  class ActionDeclaration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The action declaration's name.
    member name : ::String, "name", required: true

    # **Required.**
    # Specifies the action type and the provider of the action.
    member action_type_id : AWS::CodePipeline::ActionTypeId, "actionTypeId", required: true

    # The order in which actions are run.
    member run_order : ::Int32, "runOrder"

    # The action's configuration. These are key-value pairs that specify
    # input values for an action. For more information, see [Action
    # Structure Requirements in
    # CodePipeline](https://docs.aws.amazon.com/codepipeline/latest/userguide/reference-pipeline-structure.html#action-requirements).
    # For the list of configuration properties for the CloudFormation action
    # type in CodePipeline, see [Configuration Properties
    # Reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/continuous-delivery-codepipeline-action-reference.html)
    # in the *CloudFormation User Guide*. For template snippets with
    # examples, see [Using Parameter Override Functions with CodePipeline
    # Pipelines](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/continuous-delivery-codepipeline-parameter-override-functions.html)
    # in the *CloudFormation User Guide*.
    #
    # The values can be represented in either JSON or YAML format. For
    # example, the JSON configuration item format is as follows:
    #
    # *JSON:*
    #
    # `"Configuration" : { Key : Value },`
    member configuration : ::Hash(::String, ::String), "configuration"

    # The shell commands to run with your compute action in CodePipeline.
    # All commands are supported except multi-line formats. While CodeBuild
    # logs and permissions are used, you do not need to create any resources
    # in CodeBuild.
    #
    # **Note:**
    #
    # Using compute time for this action will incur separate charges in
    # CodeBuild.
    member commands : ::Array(::String), "commands"

    # The name or ID of the result of the action declaration, such as a test
    # or build artifact.
    member output_artifacts : ::Array(AWS::CodePipeline::OutputArtifact), "outputArtifacts"

    # The name or ID of the artifact consumed by the action, such as a test
    # or build artifact.
    member input_artifacts : ::Array(AWS::CodePipeline::InputArtifact), "inputArtifacts"

    # The list of variables that are to be exported from the compute action.
    # This is specifically CodeBuild environment variables as used for that
    # action.
    member output_variables : ::Array(::String), "outputVariables"

    # The ARN of the IAM service role that performs the declared action.
    # This is assumed through the roleArn for the pipeline.
    member role_arn : ::String, "roleArn"

    # The action declaration's Amazon Web Services Region, such as
    # us-east-1.
    member region : ::String, "region"

    # The variable namespace associated with the action. All variables
    # produced as output by this action fall under this namespace.
    member namespace : ::String, "namespace"

    # A timeout duration in minutes that can be applied against the
    # ActionType’s default timeout value specified in [Quotas for
    # CodePipeline](https://docs.aws.amazon.com/codepipeline/latest/userguide/limits.html).
    # This attribute is available only to the manual approval ActionType.
    member timeout_in_minutes : ::Int32, "timeoutInMinutes"

    # The environment variables for the action.
    member environment_variables : ::Array(AWS::CodePipeline::EnvironmentVariable), "environmentVariables"

    define_shape_methods
  end

  # Represents information about the run of an action.
  class ActionExecution
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # ID of the workflow action execution in the current stage. Use the
    # GetPipelineState action to retrieve the current action execution
    # details of the current stage.
    #
    # **Note:**
    #
    # For older executions, this field might be empty. The action execution
    # ID is available for executions run on or after March 2020.
    member action_execution_id : ::String, "actionExecutionId"

    # The status of the action, or for a completed action, the last status
    # of the action.
    member status : (AWS::CodePipeline::ActionExecutionStatus | ::String), "status", converter: AWS::CodePipeline::Converters::ActionExecutionStatus

    # A summary of the run of the action.
    member summary : ::String, "summary"

    # The last status change of the action.
    member last_status_change : ::Time, "lastStatusChange", converter: AWS::JSON::EpochSecondsConverter

    # The system-generated token used to identify a unique approval request.
    # The token for each open approval request can be obtained using the
    # `GetPipelineState` command. It is used to validate that the approval
    # request corresponding to this token is still valid.
    member token : ::String, "token"

    # The ARN of the user who last changed the pipeline.
    member last_updated_by : ::String, "lastUpdatedBy"

    # The external ID of the run of the action.
    member external_execution_id : ::String, "externalExecutionId"

    # The URL of a resource external to Amazon Web Services that is used
    # when running the action (for example, an external repository URL).
    member external_execution_url : ::String, "externalExecutionUrl"

    # A percentage of completeness of the action as it runs.
    member percent_complete : ::Int32, "percentComplete"

    # The details of an error returned by a URL external to Amazon Web
    # Services.
    member error_details : AWS::CodePipeline::ErrorDetails, "errorDetails"

    # The Amazon Resource Name (ARN) of the log stream for the action
    # compute.
    member log_stream_arn : ::String, "logStreamARN"

    define_shape_methods
  end

  # Returns information about an execution of an action, including the
  # action execution ID, and the name, version, and timing of the action.
  class ActionExecutionDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The pipeline execution ID for the action execution.
    member pipeline_execution_id : ::String, "pipelineExecutionId"

    # The action execution ID.
    member action_execution_id : ::String, "actionExecutionId"

    # The version of the pipeline where the action was run.
    member pipeline_version : ::Int32, "pipelineVersion"

    # The name of the stage that contains the action.
    member stage_name : ::String, "stageName"

    # The name of the action.
    member action_name : ::String, "actionName"

    # The start time of the action execution.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The last update time of the action execution.
    member last_update_time : ::Time, "lastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the user who changed the pipeline execution details.
    member updated_by : ::String, "updatedBy"

    # The status of the action execution. Status categories are
    # `InProgress`, `Succeeded`, and `Failed`.
    member status : (AWS::CodePipeline::ActionExecutionStatus | ::String), "status", converter: AWS::CodePipeline::Converters::ActionExecutionStatus

    # Input details for the action execution, such as role ARN, Region, and
    # input artifacts.
    member input : AWS::CodePipeline::ActionExecutionInput, "input"

    # Output details for the action execution, such as the action execution
    # result.
    member output : AWS::CodePipeline::ActionExecutionOutput, "output"

    define_shape_methods
  end

  # Filter values for the action execution.
  class ActionExecutionFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The pipeline execution ID used to filter action execution history.
    member pipeline_execution_id : ::String, "pipelineExecutionId"

    # The latest execution in the pipeline.
    #
    # **Note:**
    #
    # Filtering on the latest execution is available for executions run on
    # or after February 08, 2024.
    member latest_in_pipeline_execution : AWS::CodePipeline::LatestInPipelineExecutionFilter, "latestInPipelineExecution"

    define_shape_methods
  end

  # Input information used for an action execution.
  class ActionExecutionInput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member action_type_id : AWS::CodePipeline::ActionTypeId, "actionTypeId"

    # Configuration data for an action execution.
    member configuration : ::Hash(::String, ::String), "configuration"

    # Configuration data for an action execution with all variable
    # references replaced with their real values for the execution.
    member resolved_configuration : ::Hash(::String, ::String), "resolvedConfiguration"

    # The ARN of the IAM service role that performs the declared action.
    # This is assumed through the roleArn for the pipeline.
    member role_arn : ::String, "roleArn"

    # The Amazon Web Services Region for the action, such as us-east-1.
    member region : ::String, "region"

    # Details of input artifacts of the action that correspond to the action
    # execution.
    member input_artifacts : ::Array(AWS::CodePipeline::ArtifactDetail), "inputArtifacts"

    # The variable namespace associated with the action. All variables
    # produced as output by this action fall under this namespace.
    member namespace : ::String, "namespace"

    define_shape_methods
  end

  struct ActionExecutionNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The action execution was not found.
  class ActionExecutionNotFoundException < ServiceError
    cbor_error ActionExecutionNotFoundExceptionPayload, message: message
  end

  # Output details listed for an action execution, such as the action
  # execution result.
  class ActionExecutionOutput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Details of output artifacts of the action that correspond to the
    # action execution.
    member output_artifacts : ::Array(AWS::CodePipeline::ArtifactDetail), "outputArtifacts"

    # Execution result information listed in the output details for an
    # action execution.
    member execution_result : AWS::CodePipeline::ActionExecutionResult, "executionResult"

    # The outputVariables field shows the key-value pairs that were output
    # as part of that execution.
    member output_variables : ::Hash(::String, ::String), "outputVariables"

    define_shape_methods
  end

  # Execution result information, such as the external execution ID.
  class ActionExecutionResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The action provider's external ID for the action execution.
    member external_execution_id : ::String, "externalExecutionId"

    # The action provider's summary for the action execution.
    member external_execution_summary : ::String, "externalExecutionSummary"

    # The deepest external link to the external resource (for example, a
    # repository URL or deployment endpoint) that is used when running the
    # action.
    member external_execution_url : ::String, "externalExecutionUrl"

    member error_details : AWS::CodePipeline::ErrorDetails, "errorDetails"

    # The Amazon Resource Name (ARN) of the log stream for the action
    # compute.
    member log_stream_arn : ::String, "logStreamARN"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::ActionExecutionStatus, ActionExecutionStatus,
    {InProgress, "InProgress", ""},
    {Abandoned, "Abandoned", ""},
    {Succeeded, "Succeeded", ""},
    {Failed, "Failed", ""},
  )

  struct ActionNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified action cannot be found.
  class ActionNotFoundException < ServiceError
    cbor_error ActionNotFoundExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::ActionOwner, ActionOwner,
    {Aws, "AWS", ""},
    {ThirdParty, "ThirdParty", ""},
    {Custom, "Custom", ""},
  )

  # Represents information about the version (or revision) of an action.
  class ActionRevision
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The system-generated unique ID that identifies the revision number of
    # the action.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The unique identifier of the change that set the state to this
    # revision (for example, a deployment ID or timestamp).
    member revision_change_id : ::String, "revisionChangeId", required: true

    # **Required.**
    # The date and time when the most recent version of the action was
    # created, in timestamp format.
    member created : ::Time, "created", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Represents information about the state of an action.
  class ActionState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the action.
    member action_name : ::String, "actionName"

    # Represents information about the version (or revision) of an action.
    member current_revision : AWS::CodePipeline::ActionRevision, "currentRevision"

    # Represents information about the run of an action.
    member latest_execution : AWS::CodePipeline::ActionExecution, "latestExecution"

    # A URL link for more information about the state of the action, such as
    # a deployment group details page.
    member entity_url : ::String, "entityUrl"

    # A URL link for more information about the revision, such as a commit
    # details page.
    member revision_url : ::String, "revisionUrl"

    define_shape_methods
  end

  # Returns information about the details of an action type.
  class ActionType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Represents information about an action type.
    member id : AWS::CodePipeline::ActionTypeId, "id", required: true

    # **Required.**
    # The details of the input artifact for the action, such as its commit
    # ID.
    member input_artifact_details : AWS::CodePipeline::ArtifactDetails, "inputArtifactDetails", required: true

    # **Required.**
    # The details of the output artifact of the action, such as its commit
    # ID.
    member output_artifact_details : AWS::CodePipeline::ArtifactDetails, "outputArtifactDetails", required: true

    # The settings for the action type.
    member settings : AWS::CodePipeline::ActionTypeSettings, "settings"

    # The configuration properties for the action type.
    member action_configuration_properties : ::Array(AWS::CodePipeline::ActionConfigurationProperty), "actionConfigurationProperties"

    define_shape_methods
  end

  # Information about parameters for artifacts associated with the action
  # type, such as the minimum and maximum artifacts allowed.
  class ActionTypeArtifactDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The minimum number of artifacts that can be used with the action type.
    # For example, you should specify a minimum and maximum of zero input
    # artifacts for an action type with a category of `source`.
    member minimum_count : ::Int32, "minimumCount", default: 0, required: true

    # **Required.**
    # The maximum number of artifacts that can be used with the actiontype.
    # For example, you should specify a minimum and maximum of zero input
    # artifacts for an action type with a category of `source`.
    member maximum_count : ::Int32, "maximumCount", default: 0, required: true

    define_shape_methods
  end

  # The parameters for the action type definition that are provided when the
  # action type is created or updated.
  class ActionTypeDeclaration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Information about the executor for an action type that was created
    # with any supported integration model.
    member executor : AWS::CodePipeline::ActionTypeExecutor, "executor", required: true

    # **Required.**
    # The action category, owner, provider, and version of the action type
    # to be updated.
    member id : AWS::CodePipeline::ActionTypeIdentifier, "id", required: true

    # **Required.**
    # Details for the artifacts, such as application files, to be worked on
    # by the action. For example, the minimum and maximum number of input
    # artifacts allowed.
    member input_artifact_details : AWS::CodePipeline::ActionTypeArtifactDetails, "inputArtifactDetails", required: true

    # **Required.**
    # Details for the output artifacts, such as a built application, that
    # are the result of the action. For example, the minimum and maximum
    # number of output artifacts allowed.
    member output_artifact_details : AWS::CodePipeline::ActionTypeArtifactDetails, "outputArtifactDetails", required: true

    # The description for the action type to be updated.
    member description : ::String, "description"

    # Details identifying the accounts with permissions to use the action
    # type.
    member permissions : AWS::CodePipeline::ActionTypePermissions, "permissions"

    # The properties of the action type to be updated.
    member properties : ::Array(AWS::CodePipeline::ActionTypeProperty), "properties"

    # The links associated with the action type to be updated.
    member urls : AWS::CodePipeline::ActionTypeUrls, "urls"

    define_shape_methods
  end

  # The action engine, or executor, for an action type created for a
  # provider, where the action is to be used by customers of the provider.
  # The action engine is associated with the model used to create and update
  # the action, such as the Lambda integration model.
  class ActionTypeExecutor
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The action configuration properties for the action type. These
    # properties are specified in the action definition when the action type
    # is created.
    member configuration : AWS::CodePipeline::ExecutorConfiguration, "configuration", required: true

    # **Required.**
    # The integration model used to create and update the action type,
    # `Lambda` or `JobWorker`.
    member type_ : (AWS::CodePipeline::ExecutorType | ::String), "type", converter: AWS::CodePipeline::Converters::ExecutorType, required: true

    # The policy statement that specifies the permissions in the
    # CodePipeline customer account that are needed to successfully run an
    # action.
    #
    # To grant permission to another account, specify the account ID as the
    # Principal, a domain-style identifier defined by the service, for
    # example `codepipeline.amazonaws.com`.
    #
    # **Note:**
    #
    # The size of the passed JSON policy document cannot exceed 2048
    # characters.
    member policy_statements_template : ::String, "policyStatementsTemplate"

    # The timeout in seconds for the job. An action execution can have
    # multiple jobs. This is the timeout for a single job, not the entire
    # action execution.
    member job_timeout : ::Int32, "jobTimeout"

    define_shape_methods
  end

  # Represents information about an action type.
  class ActionTypeId
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A category defines what kind of action can be taken in the stage, and
    # constrains the provider type for the action. Valid categories are
    # limited to one of the following values.
    #
    # - Source
    # - Build
    # - Test
    # - Deploy
    # - Invoke
    # - Approval
    # - Compute
    member category : (AWS::CodePipeline::ActionCategory | ::String), "category", converter: AWS::CodePipeline::Converters::ActionCategory, required: true

    # **Required.**
    # The creator of the action being called. There are three valid values
    # for the `Owner` field in the action category section within your
    # pipeline structure: `AWS`, `ThirdParty`, and `Custom`. For more
    # information, see [Valid Action Types and Providers in
    # CodePipeline](https://docs.aws.amazon.com/codepipeline/latest/userguide/reference-pipeline-structure.html#actions-valid-providers).
    member owner : (AWS::CodePipeline::ActionOwner | ::String), "owner", converter: AWS::CodePipeline::Converters::ActionOwner, required: true

    # **Required.**
    # The provider of the service being called by the action. Valid
    # providers are determined by the action category. For example, an
    # action in the Deploy category type might have a provider of
    # CodeDeploy, which would be specified as `CodeDeploy`. For more
    # information, see [Valid Action Types and Providers in
    # CodePipeline](https://docs.aws.amazon.com/codepipeline/latest/userguide/reference-pipeline-structure.html#actions-valid-providers).
    member provider : ::String, "provider", required: true

    # **Required.**
    # A string that describes the action version.
    member version : ::String, "version", required: true

    define_shape_methods
  end

  # Specifies the category, owner, provider, and version of the action type.
  class ActionTypeIdentifier
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Defines what kind of action can be taken in the stage, one of the
    # following:
    #
    # - `Source`
    # - `Build`
    # - `Test`
    # - `Deploy`
    # - `Approval`
    # - `Invoke`
    member category : (AWS::CodePipeline::ActionCategory | ::String), "category", converter: AWS::CodePipeline::Converters::ActionCategory, required: true

    # **Required.**
    # The creator of the action type being called: `AWS` or `ThirdParty`.
    member owner : ::String, "owner", required: true

    # **Required.**
    # The provider of the action type being called. The provider name is
    # supplied when the action type is created.
    member provider : ::String, "provider", required: true

    # **Required.**
    # A string that describes the action type version.
    member version : ::String, "version", required: true

    define_shape_methods
  end

  struct ActionTypeNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified action type cannot be found.
  class ActionTypeNotFoundException < ServiceError
    cbor_error ActionTypeNotFoundExceptionPayload, message: message
  end

  # Details identifying the users with permissions to use the action type.
  class ActionTypePermissions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of Amazon Web Services account IDs with access to use the
    # action type in their pipelines.
    member allowed_accounts : ::Array(::String), "allowedAccounts", required: true

    define_shape_methods
  end

  # Represents information about each property specified in the action
  # configuration, such as the description and key name that display for the
  # customer using the action type.
  class ActionTypeProperty
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The property name that is displayed to users.
    member name : ::String, "name", required: true

    # **Required.**
    # Whether the configuration property is an optional value.
    member optional : ::Bool, "optional", default: false, required: true

    # **Required.**
    # Whether the configuration property is a key.
    member key : ::Bool, "key", default: false, required: true

    # **Required.**
    # Whether to omit the field value entered by the customer in the log. If
    # `true`, the value is not saved in CloudTrail logs for the action
    # execution.
    member no_echo : ::Bool, "noEcho", default: false, required: true

    # Indicates that the property is used with polling. An action type can
    # have up to one queryable property. If it has one, that property must
    # be both required and not secret.
    member queryable : ::Bool, "queryable", default: false

    # The description of the property that is displayed to users.
    member description : ::String, "description"

    define_shape_methods
  end

  # Returns information about the settings for an action type.
  class ActionTypeSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The URL of a sign-up page where users can sign up for an external
    # service and perform initial configuration of the action provided by
    # that service.
    member third_party_configuration_url : ::String, "thirdPartyConfigurationUrl"

    # The URL returned to the CodePipeline console that provides a deep link
    # to the resources of the external system, such as the configuration
    # page for a CodeDeploy deployment group. This link is provided as part
    # of the action display in the pipeline.
    member entity_url_template : ::String, "entityUrlTemplate"

    # The URL returned to the CodePipeline console that contains a link to
    # the top-level landing page for the external system, such as the
    # console page for CodeDeploy. This link is shown on the pipeline view
    # page in the CodePipeline console and provides a link to the execution
    # entity of the external action.
    member execution_url_template : ::String, "executionUrlTemplate"

    # The URL returned to the CodePipeline console that contains a link to
    # the page where customers can update or change the configuration of the
    # external action.
    member revision_url_template : ::String, "revisionUrlTemplate"

    define_shape_methods
  end

  # Returns information about URLs for web pages that display to customers
  # as links on the pipeline view, such as an external configuration page
  # for the action type.
  class ActionTypeUrls
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The URL returned to the CodePipeline console that contains a link to
    # the page where customers can configure the external action.
    member configuration_url : ::String, "configurationUrl"

    # The URL returned to the CodePipeline console that provides a deep link
    # to the resources of the external system, such as a status page. This
    # link is provided as part of the action display in the pipeline.
    member entity_url_template : ::String, "entityUrlTemplate"

    # The link to an execution page for the action type in progress. For
    # example, for a CodeDeploy action, this link is shown on the pipeline
    # view page in the CodePipeline console, and it links to a CodeDeploy
    # status page.
    member execution_url_template : ::String, "executionUrlTemplate"

    # The URL returned to the CodePipeline console that contains a link to
    # the page where customers can update or change the configuration of the
    # external action.
    member revision_url_template : ::String, "revisionUrlTemplate"

    define_shape_methods
  end

  struct ApprovalAlreadyCompletedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The approval action has already been approved or rejected.
  class ApprovalAlreadyCompletedException < ServiceError
    cbor_error ApprovalAlreadyCompletedExceptionPayload, message: message
  end

  # Represents information about the result of an approval request.
  class ApprovalResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The summary of the current status of the approval request.
    member summary : ::String, "summary", required: true

    # **Required.**
    # The response submitted by a reviewer assigned to an approval action
    # request.
    member status : (AWS::CodePipeline::ApprovalStatus | ::String), "status", converter: AWS::CodePipeline::Converters::ApprovalStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::ApprovalStatus, ApprovalStatus,
    {Approved, "Approved", ""},
    {Rejected, "Rejected", ""},
  )

  # Artifacts are the files that are worked on by actions in the pipeline.
  # See the action configuration for each action for details about artifact
  # parameters. For example, the S3 source action artifact is a file name
  # (or file path), and the files are generally provided as a ZIP file.
  # Example artifact name: SampleApp_Windows.zip
  class Artifact
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The artifact's name.
    member name : ::String, "name"

    # The artifact's revision ID. Depending on the type of object, this
    # could be a commit ID (GitHub) or a revision ID (Amazon S3).
    member revision : ::String, "revision"

    # The location of an artifact.
    member location : AWS::CodePipeline::ArtifactLocation, "location"

    define_shape_methods
  end

  # Artifact details for the action execution, such as the artifact
  # location.
  class ArtifactDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The artifact object name for the action execution.
    member name : ::String, "name"

    # The Amazon S3 artifact location for the action execution.
    member s3location : AWS::CodePipeline::S3Location, "s3location"

    define_shape_methods
  end

  # Returns information about the details of an artifact.
  class ArtifactDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The minimum number of artifacts allowed for the action type.
    member minimum_count : ::Int32, "minimumCount", default: 0, required: true

    # **Required.**
    # The maximum number of artifacts allowed for the action type.
    member maximum_count : ::Int32, "maximumCount", default: 0, required: true

    define_shape_methods
  end

  # Represents information about the location of an artifact.
  class ArtifactLocation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of artifact in the location.
    member type_ : (AWS::CodePipeline::ArtifactLocationType | ::String), "type", converter: AWS::CodePipeline::Converters::ArtifactLocationType

    # The S3 bucket that contains the artifact.
    member s3_location : AWS::CodePipeline::S3ArtifactLocation, "s3Location"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::ArtifactLocationType, ArtifactLocationType,
    {S3, "S3", ""},
  )

  # Represents revision details of an artifact.
  class ArtifactRevision
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of an artifact. This name might be system-generated, such as
    # "MyApp", or defined by the user when an action is created.
    member name : ::String, "name"

    # The revision ID of the artifact.
    member revision_id : ::String, "revisionId"

    # An additional identifier for a revision, such as a commit date or, for
    # artifacts stored in Amazon S3 buckets, the ETag value.
    member revision_change_identifier : ::String, "revisionChangeIdentifier"

    # Summary information about the most recent revision of the artifact.
    # For GitHub and CodeCommit repositories, the commit message. For Amazon
    # S3 buckets or actions, the user-provided content of a
    # `codepipeline-artifact-revision-summary` key specified in the object
    # metadata.
    member revision_summary : ::String, "revisionSummary"

    # The date and time when the most recent revision of the artifact was
    # created, in timestamp format.
    member created : ::Time, "created", converter: AWS::JSON::EpochSecondsConverter

    # The commit ID for the artifact revision. For artifacts stored in
    # GitHub or CodeCommit repositories, the commit ID is linked to a commit
    # details page.
    member revision_url : ::String, "revisionUrl"

    define_shape_methods
  end

  # The S3 bucket where artifacts for the pipeline are stored.
  #
  # **Note:**
  #
  # You must include either `artifactStore` or `artifactStores` in your
  # pipeline, but you cannot use both. If you create a cross-region action
  # in your pipeline, you must use `artifactStores`.
  class ArtifactStore
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of the artifact store, such as S3.
    member type_ : (AWS::CodePipeline::ArtifactStoreType | ::String), "type", converter: AWS::CodePipeline::Converters::ArtifactStoreType, required: true

    # **Required.**
    # The S3 bucket used for storing the artifacts for a pipeline. You can
    # specify the name of an S3 bucket but not a folder in the bucket. A
    # folder to contain the pipeline artifacts is created for you based on
    # the name of the pipeline. You can use any S3 bucket in the same Amazon
    # Web Services Region as the pipeline to store your pipeline artifacts.
    member location : ::String, "location", required: true

    # The encryption key used to encrypt the data in the artifact store,
    # such as an Amazon Web Services Key Management Service key. If this is
    # undefined, the default key for Amazon S3 is used.
    member encryption_key : AWS::CodePipeline::EncryptionKey, "encryptionKey"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::ArtifactStoreType, ArtifactStoreType,
    {S3, "S3", ""},
  )

  # The conditions for making checks for entry to a stage. For more
  # information about conditions, see [Stage
  # conditions](https://docs.aws.amazon.com/codepipeline/latest/userguide/stage-conditions.html)
  # and [How do stage conditions
  # work?](https://docs.aws.amazon.com/codepipeline/latest/userguide/concepts-how-it-works-conditions.html).
  class BeforeEntryConditions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The conditions that are configured as entry conditions.
    member conditions : ::Array(AWS::CodePipeline::Condition), "conditions", required: true

    define_shape_methods
  end

  # Reserved for future use.
  class BlockerDeclaration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Reserved for future use.
    member name : ::String, "name", required: true

    # **Required.**
    # Reserved for future use.
    member type_ : (AWS::CodePipeline::BlockerType | ::String), "type", converter: AWS::CodePipeline::Converters::BlockerType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::BlockerType, BlockerType,
    {Schedule, "Schedule", ""},
  )

  struct ConcurrentModificationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Unable to modify the tag due to a simultaneous update request.
  class ConcurrentModificationException < ServiceError
    cbor_error ConcurrentModificationExceptionPayload, message: message
  end

  struct ConcurrentPipelineExecutionsLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The pipeline has reached the limit for concurrent pipeline executions.
  class ConcurrentPipelineExecutionsLimitExceededException < ServiceError
    cbor_error ConcurrentPipelineExecutionsLimitExceededExceptionPayload, message: message
  end

  # The condition for the stage. A condition is made up of the rules and the
  # result for the condition. For more information about conditions, see
  # [Stage
  # conditions](https://docs.aws.amazon.com/codepipeline/latest/userguide/stage-conditions.html)
  # and [How do stage conditions
  # work?](https://docs.aws.amazon.com/codepipeline/latest/userguide/concepts-how-it-works-conditions.html)..
  # For more information about rules, see the [CodePipeline rule
  # reference](https://docs.aws.amazon.com/codepipeline/latest/userguide/rule-reference.html).
  class Condition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The action to be done when the condition is met. For example, rolling
    # back an execution for a failure condition.
    member result : (AWS::CodePipeline::Result | ::String), "result", converter: AWS::CodePipeline::Converters::Result

    # The rules that make up the condition.
    member rules : ::Array(AWS::CodePipeline::RuleDeclaration), "rules"

    define_shape_methods
  end

  # The run of a condition.
  class ConditionExecution
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of the run for a condition.
    member status : (AWS::CodePipeline::ConditionExecutionStatus | ::String), "status", converter: AWS::CodePipeline::Converters::ConditionExecutionStatus

    # The summary of information about a run for a condition.
    member summary : ::String, "summary"

    # The last status change of the condition.
    member last_status_change : ::Time, "lastStatusChange", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::ConditionExecutionStatus, ConditionExecutionStatus,
    {InProgress, "InProgress", ""},
    {Failed, "Failed", ""},
    {Errored, "Errored", ""},
    {Succeeded, "Succeeded", ""},
    {Cancelled, "Cancelled", ""},
    {Abandoned, "Abandoned", ""},
    {Overridden, "Overridden", ""},
  )

  struct ConditionNotOverridableExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Unable to override because the condition does not allow overrides.
  class ConditionNotOverridableException < ServiceError
    cbor_error ConditionNotOverridableExceptionPayload, message: message
  end

  # Information about the state of the condition.
  class ConditionState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The state of the latest run of the rule.
    member latest_execution : AWS::CodePipeline::ConditionExecution, "latestExecution"

    # The state of the rules for the condition.
    member rule_states : ::Array(AWS::CodePipeline::RuleState), "ruleStates"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::ConditionType, ConditionType,
    {BeforeEntry, "BEFORE_ENTRY", ""},
    {OnSuccess, "ON_SUCCESS", ""},
  )

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Your request cannot be handled because the pipeline is busy handling
  # ongoing activities. Try again later.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  # Represents the input of a CreateCustomActionType operation.
  class CreateCustomActionTypeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The category of the custom action, such as a build action or a test
    # action.
    member category : (AWS::CodePipeline::ActionCategory | ::String), "category", converter: AWS::CodePipeline::Converters::ActionCategory, required: true

    # **Required.**
    # The provider of the service used in the custom action, such as
    # CodeDeploy.
    member provider : ::String, "provider", required: true

    # **Required.**
    # The version identifier of the custom action.
    member version : ::String, "version", required: true

    # URLs that provide users information about this custom action.
    member settings : AWS::CodePipeline::ActionTypeSettings, "settings"

    # The configuration properties for the custom action.
    #
    # **Note:**
    #
    # You can refer to a name in the configuration properties of the custom
    # action within the URL templates by following the format of
    # {Config:name}, as long as the configuration property is both required
    # and not secret. For more information, see [Create a Custom Action for
    # a
    # Pipeline](https://docs.aws.amazon.com/codepipeline/latest/userguide/how-to-create-custom-action.html).
    member configuration_properties : ::Array(AWS::CodePipeline::ActionConfigurationProperty), "configurationProperties"

    # **Required.**
    # The details of the input artifact for the action, such as its commit
    # ID.
    member input_artifact_details : AWS::CodePipeline::ArtifactDetails, "inputArtifactDetails", required: true

    # **Required.**
    # The details of the output artifact of the action, such as its commit
    # ID.
    member output_artifact_details : AWS::CodePipeline::ArtifactDetails, "outputArtifactDetails", required: true

    # The tags for the custom action.
    member tags : ::Array(AWS::CodePipeline::Tag), "tags"

    define_shape_methods
  end

  # Represents the output of a `CreateCustomActionType` operation.
  class CreateCustomActionTypeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Returns information about the details of an action type.
    member action_type : AWS::CodePipeline::ActionType, "actionType", required: true

    # Specifies the tags applied to the custom action.
    member tags : ::Array(AWS::CodePipeline::Tag), "tags"

    define_shape_methods
  end

  # Represents the input of a `CreatePipeline` action.
  class CreatePipelineRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Represents the structure of actions and stages to be performed in the
    # pipeline.
    member pipeline : AWS::CodePipeline::PipelineDeclaration, "pipeline", required: true

    # The tags for the pipeline.
    member tags : ::Array(AWS::CodePipeline::Tag), "tags"

    define_shape_methods
  end

  # Represents the output of a `CreatePipeline` action.
  class CreatePipelineResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Represents the structure of actions and stages to be performed in the
    # pipeline.
    member pipeline : AWS::CodePipeline::PipelineDeclaration, "pipeline"

    # Specifies the tags applied to the pipeline.
    member tags : ::Array(AWS::CodePipeline::Tag), "tags"

    define_shape_methods
  end

  # Represents information about a current revision.
  class CurrentRevision
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The revision ID of the current version of an artifact.
    member revision : ::String, "revision", required: true

    # **Required.**
    # The change identifier for the current revision.
    member change_identifier : ::String, "changeIdentifier", required: true

    # The date and time when the most recent revision of the artifact was
    # created, in timestamp format.
    member created : ::Time, "created", converter: AWS::JSON::EpochSecondsConverter

    # The summary of the most recent revision of the artifact.
    member revision_summary : ::String, "revisionSummary"

    define_shape_methods
  end

  # Represents the input of a `DeleteCustomActionType` operation. The custom
  # action will be marked as deleted.
  class DeleteCustomActionTypeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The category of the custom action that you want to delete, such as
    # source or deploy.
    member category : (AWS::CodePipeline::ActionCategory | ::String), "category", converter: AWS::CodePipeline::Converters::ActionCategory, required: true

    # **Required.**
    # The provider of the service used in the custom action, such as
    # CodeDeploy.
    member provider : ::String, "provider", required: true

    # **Required.**
    # The version of the custom action to delete.
    member version : ::String, "version", required: true

    define_shape_methods
  end

  # Represents the input of a `DeletePipeline` action.
  class DeletePipelineRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline to be deleted.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteWebhookRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the webhook you want to delete.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteWebhookResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The target for the deploy action.
  class DeployActionExecutionTarget
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the target for the deploy action.
    member target_id : ::String, "targetId"

    # The type of target for the deploy action.
    member target_type : ::String, "targetType"

    # The status of the deploy action.
    member status : ::String, "status"

    # The start time for the deploy action.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time for the deploy action.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The lifecycle events for the deploy action.
    member events : ::Array(AWS::CodePipeline::DeployTargetEvent), "events"

    define_shape_methods
  end

  # A lifecycle event for the deploy action.
  class DeployTargetEvent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the event for the deploy action.
    member name : ::String, "name"

    # The status of the event for the deploy action.
    member status : ::String, "status"

    # The start time for the event for the deploy action.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time for the event for the deploy action.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The context for the event for the deploy action.
    member context : AWS::CodePipeline::DeployTargetEventContext, "context"

    define_shape_methods
  end

  # The context for the event for the deploy action.
  class DeployTargetEventContext
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The command ID for the event for the deploy action.
    member ssm_command_id : ::String, "ssmCommandId"

    # The context message for the event for the deploy action.
    member message : ::String, "message"

    define_shape_methods
  end

  class DeregisterWebhookWithThirdPartyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the webhook you want to deregister.
    member webhook_name : ::String, "webhookName"

    define_shape_methods
  end

  class DeregisterWebhookWithThirdPartyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Represents the input of a `DisableStageTransition` action.
  class DisableStageTransitionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline in which you want to disable the flow of
    # artifacts from one stage to another.
    member pipeline_name : ::String, "pipelineName", required: true

    # **Required.**
    # The name of the stage where you want to disable the inbound or
    # outbound transition of artifacts.
    member stage_name : ::String, "stageName", required: true

    # **Required.**
    # Specifies whether artifacts are prevented from transitioning into the
    # stage and being processed by the actions in that stage (inbound), or
    # prevented from transitioning from the stage after they have been
    # processed by the actions in that stage (outbound).
    member transition_type : (AWS::CodePipeline::StageTransitionType | ::String), "transitionType", converter: AWS::CodePipeline::Converters::StageTransitionType, required: true

    # **Required.**
    # The reason given to the user that a stage is disabled, such as waiting
    # for manual approval or manual tests. This message is displayed in the
    # pipeline console UI.
    member reason : ::String, "reason", required: true

    define_shape_methods
  end

  struct DuplicatedStopRequestExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The pipeline execution is already in a `Stopping` state. If you already
  # chose to stop and wait, you cannot make that request again. You can
  # choose to stop and abandon now, but be aware that this option can lead
  # to failed tasks or out of sequence tasks. If you already chose to stop
  # and abandon, you cannot make that request again.
  class DuplicatedStopRequestException < ServiceError
    cbor_error DuplicatedStopRequestExceptionPayload, message: message
  end

  # Represents the input of an `EnableStageTransition` action.
  class EnableStageTransitionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline in which you want to enable the flow of
    # artifacts from one stage to another.
    member pipeline_name : ::String, "pipelineName", required: true

    # **Required.**
    # The name of the stage where you want to enable the transition of
    # artifacts, either into the stage (inbound) or from that stage to the
    # next stage (outbound).
    member stage_name : ::String, "stageName", required: true

    # **Required.**
    # Specifies whether artifacts are allowed to enter the stage and be
    # processed by the actions in that stage (inbound) or whether already
    # processed artifacts are allowed to transition to the next stage
    # (outbound).
    member transition_type : (AWS::CodePipeline::StageTransitionType | ::String), "transitionType", converter: AWS::CodePipeline::Converters::StageTransitionType, required: true

    define_shape_methods
  end

  # Represents information about the key used to encrypt data in the
  # artifact store, such as an Amazon Web Services Key Management Service
  # (Key Management Service) key.
  class EncryptionKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID used to identify the key. For an Amazon Web Services KMS key,
    # you can use the key ID, the key ARN, or the alias ARN.
    #
    # **Note:**
    #
    # Aliases are recognized only in the account that created the KMS key.
    # For cross-account actions, you can only use the key ID or key ARN to
    # identify the key. Cross-account actions involve using the role from
    # the other account (AccountB), so specifying the key ID will use the
    # key from the other account (AccountB).
    member id : ::String, "id", required: true

    # **Required.**
    # The type of encryption key, such as an Amazon Web Services KMS key.
    # When creating or updating a pipeline, the value must be set to 'KMS'.
    member type_ : (AWS::CodePipeline::EncryptionKeyType | ::String), "type", converter: AWS::CodePipeline::Converters::EncryptionKeyType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::EncryptionKeyType, EncryptionKeyType,
    {Kms, "KMS", ""},
  )

  # The environment variables for the action.
  class EnvironmentVariable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The environment variable name in the key-value pair.
    member name : ::String, "name", required: true

    # **Required.**
    # The environment variable value in the key-value pair.
    member value : ::String, "value", required: true

    # Specifies the type of use for the environment variable value. The
    # value can be either `PLAINTEXT` or `SECRETS_MANAGER`. If the value is
    # `SECRETS_MANAGER`, provide the Secrets reference in the
    # EnvironmentVariable value.
    member type_ : (AWS::CodePipeline::EnvironmentVariableType | ::String), "type", converter: AWS::CodePipeline::Converters::EnvironmentVariableType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::EnvironmentVariableType, EnvironmentVariableType,
    {Plaintext, "PLAINTEXT", ""},
    {SecretsManager, "SECRETS_MANAGER", ""},
  )

  # Represents information about an error in CodePipeline.
  class ErrorDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The system ID or number code of the error.
    member code : ::String, "code"

    # The text of the error message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The details of the actions taken and results produced on an artifact as
  # it passes through stages in the pipeline.
  class ExecutionDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The summary of the current status of the actions.
    member summary : ::String, "summary"

    # The system-generated unique ID of this action used to identify this
    # job worker in any external systems, such as CodeDeploy.
    member external_execution_id : ::String, "externalExecutionId"

    # The percentage of work completed on the action, represented on a scale
    # of 0 to 100 percent.
    member percent_complete : ::Int32, "percentComplete"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::ExecutionMode, ExecutionMode,
    {Queued, "QUEUED", ""},
    {Superseded, "SUPERSEDED", ""},
    {Parallel, "PARALLEL", ""},
  )

  # The interaction or event that started a pipeline execution.
  class ExecutionTrigger
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of change-detection method, command, or user interaction that
    # started a pipeline execution.
    member trigger_type : (AWS::CodePipeline::TriggerType | ::String), "triggerType", converter: AWS::CodePipeline::Converters::TriggerType

    # Detail related to the event that started a pipeline execution, such as
    # the webhook ARN of the webhook that triggered the pipeline execution
    # or the user ARN for a user-initiated `start-pipeline-execution` CLI
    # command.
    member trigger_detail : ::String, "triggerDetail"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::ExecutionType, ExecutionType,
    {Standard, "STANDARD", ""},
    {Rollback, "ROLLBACK", ""},
  )

  # The action engine, or executor, related to the supported integration
  # model used to create and update the action type. The available executor
  # types are `Lambda` and `JobWorker`.
  class ExecutorConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Details about the `Lambda` executor of the action type.
    member lambda_executor_configuration : AWS::CodePipeline::LambdaExecutorConfiguration, "lambdaExecutorConfiguration"

    # Details about the `JobWorker` executor of the action type.
    member job_worker_executor_configuration : AWS::CodePipeline::JobWorkerExecutorConfiguration, "jobWorkerExecutorConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::ExecutorType, ExecutorType,
    {JobWorker, "JobWorker", ""},
    {Lambda, "Lambda", ""},
  )

  # The configuration that specifies the result, such as rollback, to occur
  # upon stage failure. For more information about conditions, see [Stage
  # conditions](https://docs.aws.amazon.com/codepipeline/latest/userguide/stage-conditions.html)
  # and [How do stage conditions
  # work?](https://docs.aws.amazon.com/codepipeline/latest/userguide/concepts-how-it-works-conditions.html).
  class FailureConditions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The specified result for when the failure conditions are met, such as
    # rolling back the stage.
    member result : (AWS::CodePipeline::Result | ::String), "result", converter: AWS::CodePipeline::Converters::Result

    # The retry configuration specifies automatic retry for a failed stage,
    # along with the configured retry mode.
    member retry_configuration : AWS::CodePipeline::RetryConfiguration, "retryConfiguration"

    # The conditions that are configured as failure conditions. For more
    # information about conditions, see [Stage
    # conditions](https://docs.aws.amazon.com/codepipeline/latest/userguide/stage-conditions.html)
    # and [How do stage conditions
    # work?](https://docs.aws.amazon.com/codepipeline/latest/userguide/concepts-how-it-works-conditions.html).
    member conditions : ::Array(AWS::CodePipeline::Condition), "conditions"

    define_shape_methods
  end

  # Represents information about failure details.
  class FailureDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of the failure.
    member type_ : (AWS::CodePipeline::FailureType | ::String), "type", converter: AWS::CodePipeline::Converters::FailureType, required: true

    # **Required.**
    # The message about the failure.
    member message : ::String, "message", required: true

    # The external ID of the run of the action that failed.
    member external_execution_id : ::String, "externalExecutionId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::FailureType, FailureType,
    {JobFailed, "JobFailed", ""},
    {ConfigurationError, "ConfigurationError", ""},
    {PermissionError, "PermissionError", ""},
    {RevisionOutOfSync, "RevisionOutOfSync", ""},
    {RevisionUnavailable, "RevisionUnavailable", ""},
    {SystemUnavailable, "SystemUnavailable", ""},
  )

  class GetActionTypeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Defines what kind of action can be taken in the stage. The following
    # are the valid values:
    #
    # - `Source`
    # - `Build`
    # - `Test`
    # - `Deploy`
    # - `Approval`
    # - `Invoke`
    # - `Compute`
    member category : (AWS::CodePipeline::ActionCategory | ::String), "category", converter: AWS::CodePipeline::Converters::ActionCategory, required: true

    # **Required.**
    # The creator of an action type that was created with any supported
    # integration model. There are two valid values: `AWS` and `ThirdParty`.
    member owner : ::String, "owner", required: true

    # **Required.**
    # The provider of the action type being called. The provider name is
    # specified when the action type is created.
    member provider : ::String, "provider", required: true

    # **Required.**
    # A string that describes the action type version.
    member version : ::String, "version", required: true

    define_shape_methods
  end

  class GetActionTypeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The action type information for the requested action type, such as the
    # action type ID.
    member action_type : AWS::CodePipeline::ActionTypeDeclaration, "actionType"

    define_shape_methods
  end

  # Represents the input of a `GetJobDetails` action.
  class GetJobDetailsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique system-generated ID for the job.
    member job_id : ::String, "jobId", required: true

    define_shape_methods
  end

  # Represents the output of a `GetJobDetails` action.
  class GetJobDetailsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The details of the job.
    #
    # **Note:**
    #
    # If AWSSessionCredentials is used, a long-running job can call
    # `GetJobDetails` again to obtain new credentials.
    member job_details : AWS::CodePipeline::JobDetails, "jobDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the input of a `GetPipelineExecution` action.
  class GetPipelineExecutionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline about which you want to get execution
    # details.
    member pipeline_name : ::String, "pipelineName", required: true

    # **Required.**
    # The ID of the pipeline execution about which you want to get execution
    # details.
    member pipeline_execution_id : ::String, "pipelineExecutionId", required: true

    define_shape_methods
  end

  # Represents the output of a `GetPipelineExecution` action.
  class GetPipelineExecutionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Represents information about the execution of a pipeline.
    member pipeline_execution : AWS::CodePipeline::PipelineExecution, "pipelineExecution"

    define_shape_methods
  end

  # Represents the input of a `GetPipeline` action.
  class GetPipelineRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline for which you want to get information.
    # Pipeline names must be unique in an Amazon Web Services account.
    member name : ::String, "name", required: true

    # The version number of the pipeline. If you do not specify a version,
    # defaults to the current version.
    member version : ::Int32, "version"

    define_shape_methods
  end

  # Represents the output of a `GetPipeline` action.
  class GetPipelineResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Represents the structure of actions and stages to be performed in the
    # pipeline.
    member pipeline : AWS::CodePipeline::PipelineDeclaration, "pipeline"

    # Represents the pipeline metadata information returned as part of the
    # output of a `GetPipeline` action.
    member metadata : AWS::CodePipeline::PipelineMetadata, "metadata"

    define_shape_methods
  end

  # Represents the input of a `GetPipelineState` action.
  class GetPipelineStateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline about which you want to get information.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # Represents the output of a `GetPipelineState` action.
  class GetPipelineStateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the pipeline for which you want to get the state.
    member pipeline_name : ::String, "pipelineName"

    # The version number of the pipeline.
    #
    # **Note:**
    #
    # A newly created pipeline is always assigned a version number of `1`.
    member pipeline_version : ::Int32, "pipelineVersion"

    # A list of the pipeline stage output information, including stage name,
    # state, most recent run details, whether the stage is disabled, and
    # other data.
    member stage_states : ::Array(AWS::CodePipeline::StageState), "stageStates"

    # The date and time the pipeline was created, in timestamp format.
    member created : ::Time, "created", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the pipeline was last updated, in timestamp format.
    member updated : ::Time, "updated", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Represents the input of a `GetThirdPartyJobDetails` action.
  class GetThirdPartyJobDetailsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique system-generated ID used for identifying the job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The clientToken portion of the clientId and clientToken pair used to
    # verify that the calling entity is allowed access to the job and its
    # details.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods
  end

  # Represents the output of a `GetThirdPartyJobDetails` action.
  class GetThirdPartyJobDetailsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The details of the job, including any protected values defined for the
    # job.
    member job_details : AWS::CodePipeline::ThirdPartyJobDetails, "jobDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The Git repository branches specified as filter criteria to start the
  # pipeline.
  class GitBranchFilterCriteria
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of patterns of Git branches that, when a commit is pushed,
    # are to be included as criteria that starts the pipeline.
    member includes : ::Array(::String), "includes"

    # The list of patterns of Git branches that, when a commit is pushed,
    # are to be excluded from starting the pipeline.
    member excludes : ::Array(::String), "excludes"

    define_shape_methods
  end

  # A type of trigger configuration for Git-based source actions.
  #
  # **Note:**
  #
  # You can specify the Git configuration trigger type for all third-party
  # Git-based source actions that are supported by the
  # `CodeStarSourceConnection` action type.
  class GitConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline source action where the trigger
    # configuration, such as Git tags, is specified. The trigger
    # configuration will start the pipeline upon the specified change only.
    #
    # **Note:**
    #
    # You can only specify one trigger configuration per source action.
    member source_action_name : ::String, "sourceActionName", required: true

    # The field where the repository event that will start the pipeline,
    # such as pushing Git tags, is specified with details.
    member push : ::Array(AWS::CodePipeline::GitPushFilter), "push"

    # The field where the repository event that will start the pipeline is
    # specified as pull requests.
    member pull_request : ::Array(AWS::CodePipeline::GitPullRequestFilter), "pullRequest"

    define_shape_methods
  end

  # The Git repository file paths specified as filter criteria to start the
  # pipeline.
  class GitFilePathFilterCriteria
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of patterns of Git repository file paths that, when a commit
    # is pushed, are to be included as criteria that starts the pipeline.
    member includes : ::Array(::String), "includes"

    # The list of patterns of Git repository file paths that, when a commit
    # is pushed, are to be excluded from starting the pipeline.
    member excludes : ::Array(::String), "excludes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::GitPullRequestEventType, GitPullRequestEventType,
    {Open, "OPEN", ""},
    {Updated, "UPDATED", ""},
    {Closed, "CLOSED", ""},
  )

  # The event criteria for the pull request trigger configuration, such as
  # the lists of branches or file paths to include and exclude.
  #
  # The following are valid values for the events for this filter:
  #
  # - CLOSED
  # - OPEN
  # - UPDATED
  class GitPullRequestFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The field that specifies which pull request events to filter on (OPEN,
    # UPDATED, CLOSED) for the trigger configuration.
    member events : ::Array((AWS::CodePipeline::GitPullRequestEventType | ::String)), "events", converter: ::JSON::ArrayConverter(AWS::CodePipeline::Converters::GitPullRequestEventType)

    # The field that specifies to filter on branches for the pull request
    # trigger configuration.
    member branches : AWS::CodePipeline::GitBranchFilterCriteria, "branches"

    # The field that specifies to filter on file paths for the pull request
    # trigger configuration.
    member file_paths : AWS::CodePipeline::GitFilePathFilterCriteria, "filePaths"

    define_shape_methods
  end

  # The event criteria that specify when a specified repository event will
  # start the pipeline for the specified trigger configuration, such as the
  # lists of Git tags to include and exclude.
  class GitPushFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The field that contains the details for the Git tags trigger
    # configuration.
    member tags : AWS::CodePipeline::GitTagFilterCriteria, "tags"

    # The field that specifies to filter on branches for the push trigger
    # configuration.
    member branches : AWS::CodePipeline::GitBranchFilterCriteria, "branches"

    # The field that specifies to filter on file paths for the push trigger
    # configuration.
    member file_paths : AWS::CodePipeline::GitFilePathFilterCriteria, "filePaths"

    define_shape_methods
  end

  # The Git tags specified as filter criteria for whether a Git tag
  # repository event will start the pipeline.
  class GitTagFilterCriteria
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of patterns of Git tags that, when pushed, are to be included
    # as criteria that starts the pipeline.
    member includes : ::Array(::String), "includes"

    # The list of patterns of Git tags that, when pushed, are to be excluded
    # from starting the pipeline.
    member excludes : ::Array(::String), "excludes"

    define_shape_methods
  end

  # Represents information about an artifact to be worked on, such as a test
  # or build artifact.
  class InputArtifact
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the artifact to be worked on (for example, "My App").
    #
    # Artifacts are the files that are worked on by actions in the pipeline.
    # See the action configuration for each action for details about
    # artifact parameters. For example, the S3 source action input artifact
    # is a file name (or file path), and the files are generally provided as
    # a ZIP file. Example artifact name: SampleApp_Windows.zip
    #
    # The input artifact of an action must exactly match the output artifact
    # declared in a preceding action, but the input artifact does not have
    # to be the next action in strict sequence from the action that provided
    # the output artifact. Actions in parallel can declare different output
    # artifacts, which are in turn consumed by different following actions.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  struct InvalidActionDeclarationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The action declaration was specified in an invalid format.
  class InvalidActionDeclarationException < ServiceError
    cbor_error InvalidActionDeclarationExceptionPayload, message: message
  end

  struct InvalidApprovalTokenExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The approval request already received a response or has expired.
  class InvalidApprovalTokenException < ServiceError
    cbor_error InvalidApprovalTokenExceptionPayload, message: message
  end

  struct InvalidArnExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource ARN is invalid.
  class InvalidArnException < ServiceError
    cbor_error InvalidArnExceptionPayload, message: message
  end

  struct InvalidBlockerDeclarationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # Reserved for future use.
  class InvalidBlockerDeclarationException < ServiceError
    cbor_error InvalidBlockerDeclarationExceptionPayload, message: message
  end

  struct InvalidClientTokenExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The client token was specified in an invalid format
  class InvalidClientTokenException < ServiceError
    cbor_error InvalidClientTokenExceptionPayload, message: message
  end

  struct InvalidJobExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The job was specified in an invalid format or cannot be found.
  class InvalidJobException < ServiceError
    cbor_error InvalidJobExceptionPayload, message: message
  end

  struct InvalidJobStateExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The job state was specified in an invalid format.
  class InvalidJobStateException < ServiceError
    cbor_error InvalidJobStateExceptionPayload, message: message
  end

  struct InvalidNextTokenExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The next token was specified in an invalid format. Make sure that the
  # next token you provide is the token returned by a previous call.
  class InvalidNextTokenException < ServiceError
    cbor_error InvalidNextTokenExceptionPayload, message: message
  end

  struct InvalidNonceExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The nonce was specified in an invalid format.
  class InvalidNonceException < ServiceError
    cbor_error InvalidNonceExceptionPayload, message: message
  end

  struct InvalidStageDeclarationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The stage declaration was specified in an invalid format.
  class InvalidStageDeclarationException < ServiceError
    cbor_error InvalidStageDeclarationExceptionPayload, message: message
  end

  struct InvalidStructureExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The structure was specified in an invalid format.
  class InvalidStructureException < ServiceError
    cbor_error InvalidStructureExceptionPayload, message: message
  end

  struct InvalidTagsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource tags are invalid.
  class InvalidTagsException < ServiceError
    cbor_error InvalidTagsExceptionPayload, message: message
  end

  struct InvalidWebhookAuthenticationParametersExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified authentication type is in an invalid format.
  class InvalidWebhookAuthenticationParametersException < ServiceError
    cbor_error InvalidWebhookAuthenticationParametersExceptionPayload, message: message
  end

  struct InvalidWebhookFilterPatternExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified event filter rule is in an invalid format.
  class InvalidWebhookFilterPatternException < ServiceError
    cbor_error InvalidWebhookFilterPatternExceptionPayload, message: message
  end

  # Represents information about a job.
  class Job
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique system-generated ID of the job.
    member id : ::String, "id"

    # Other data about a job.
    member data : AWS::CodePipeline::JobData, "data"

    # A system-generated random number that CodePipeline uses to ensure that
    # the job is being worked on by only one job worker. Use this number in
    # an AcknowledgeJob request.
    member nonce : ::String, "nonce"

    # The ID of the Amazon Web Services account to use when performing the
    # job.
    member account_id : ::String, "accountId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", data="
      io << "[REDACTED]"
      io << ", nonce="
      @nonce.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ">"
    end
  end

  # Represents other information about a job required for a job worker to
  # complete the job.
  class JobData
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Represents information about an action type.
    member action_type_id : AWS::CodePipeline::ActionTypeId, "actionTypeId"

    # Represents information about an action configuration.
    member action_configuration : AWS::CodePipeline::ActionConfiguration, "actionConfiguration"

    # Represents information about a pipeline to a job worker.
    #
    # **Note:**
    #
    # Includes `pipelineArn` and `pipelineExecutionId` for custom jobs.
    member pipeline_context : AWS::CodePipeline::PipelineContext, "pipelineContext"

    # The artifact supplied to the job.
    member input_artifacts : ::Array(AWS::CodePipeline::Artifact), "inputArtifacts"

    # The output of the job.
    member output_artifacts : ::Array(AWS::CodePipeline::Artifact), "outputArtifacts"

    # Represents an Amazon Web Services session credentials object. These
    # credentials are temporary credentials that are issued by Amazon Web
    # Services Secure Token Service (STS). They can be used to access input
    # and output artifacts in the S3 bucket used to store artifacts for the
    # pipeline in CodePipeline.
    member artifact_credentials : AWS::CodePipeline::AWSSessionCredentials, "artifactCredentials"

    # A system-generated token, such as a deployment ID, required by a job
    # to continue the job asynchronously.
    member continuation_token : ::String, "continuationToken"

    # Represents information about the key used to encrypt data in the
    # artifact store, such as an KMS key.
    member encryption_key : AWS::CodePipeline::EncryptionKey, "encryptionKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action_type_id="
      @action_type_id.inspect(io)
      io << ", action_configuration="
      @action_configuration.inspect(io)
      io << ", pipeline_context="
      @pipeline_context.inspect(io)
      io << ", input_artifacts="
      @input_artifacts.inspect(io)
      io << ", output_artifacts="
      @output_artifacts.inspect(io)
      io << ", artifact_credentials="
      io << "[REDACTED]"
      io << ", continuation_token="
      @continuation_token.inspect(io)
      io << ", encryption_key="
      @encryption_key.inspect(io)
      io << ">"
    end
  end

  # Represents information about the details of a job.
  class JobDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique system-generated ID of the job.
    member id : ::String, "id"

    # Represents other information about a job required for a job worker to
    # complete the job.
    member data : AWS::CodePipeline::JobData, "data"

    # The Amazon Web Services account ID associated with the job.
    member account_id : ::String, "accountId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", data="
      io << "[REDACTED]"
      io << ", account_id="
      @account_id.inspect(io)
      io << ">"
    end
  end

  struct JobNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The job was specified in an invalid format or cannot be found.
  class JobNotFoundException < ServiceError
    cbor_error JobNotFoundExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::JobStatus, JobStatus,
    {Created, "Created", ""},
    {Queued, "Queued", ""},
    {Dispatched, "Dispatched", ""},
    {InProgress, "InProgress", ""},
    {TimedOut, "TimedOut", ""},
    {Succeeded, "Succeeded", ""},
    {Failed, "Failed", ""},
  )

  # Details about the polling configuration for the `JobWorker` action
  # engine, or executor.
  class JobWorkerExecutorConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The accounts in which the job worker is configured and might poll for
    # jobs as part of the action execution.
    member polling_accounts : ::Array(::String), "pollingAccounts"

    # The service Principals in which the job worker is configured and might
    # poll for jobs as part of the action execution.
    member polling_service_principals : ::Array(::String), "pollingServicePrincipals"

    define_shape_methods
  end

  # Details about the configuration for the `Lambda` action engine, or
  # executor.
  class LambdaExecutorConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the Lambda function used by the action engine.
    member lambda_function_arn : ::String, "lambdaFunctionArn", required: true

    define_shape_methods
  end

  # The field that specifies to filter on the latest execution in the
  # pipeline.
  #
  # **Note:**
  #
  # Filtering on the latest execution is available for executions run on or
  # after February 08, 2024.
  class LatestInPipelineExecutionFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The execution ID for the latest execution in the pipeline.
    member pipeline_execution_id : ::String, "pipelineExecutionId", required: true

    # **Required.**
    # The start time to filter on for the latest execution in the pipeline.
    # Valid options:
    #
    # - All
    # - Latest
    member start_time_range : (AWS::CodePipeline::StartTimeRange | ::String), "startTimeRange", converter: AWS::CodePipeline::Converters::StartTimeRange, required: true

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The number of pipelines associated with the Amazon Web Services account
  # has exceeded the limit allowed for the account.
  class LimitExceededException < ServiceError
    cbor_error LimitExceededExceptionPayload, message: message
  end

  class ListActionExecutionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline for which you want to list action execution
    # history.
    member pipeline_name : ::String, "pipelineName", required: true

    # Input information used to filter action execution history.
    member filter : AWS::CodePipeline::ActionExecutionFilter, "filter"

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned nextToken
    # value. Action execution history is retained for up to 12 months, based
    # on action execution start times. Default value is 100.
    member max_results : ::Int32, "maxResults"

    # The token that was returned from the previous `ListActionExecutions`
    # call, which can be used to return the next set of action executions in
    # the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListActionExecutionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The details for a list of recent executions, such as action execution
    # ID.
    member action_execution_details : ::Array(AWS::CodePipeline::ActionExecutionDetail), "actionExecutionDetails"

    # If the amount of returned information is significantly large, an
    # identifier is also returned and can be used in a subsequent
    # `ListActionExecutions` call to return the next set of action
    # executions in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the input of a `ListActionTypes` action.
  class ListActionTypesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the list of action types to those created by a specified
    # entity.
    member action_owner_filter : (AWS::CodePipeline::ActionOwner | ::String), "actionOwnerFilter", converter: AWS::CodePipeline::Converters::ActionOwner

    # An identifier that was returned from the previous list action types
    # call, which can be used to return the next set of action types in the
    # list.
    member next_token : ::String, "nextToken"

    # The Region to filter on for the list of action types.
    member region_filter : ::String, "regionFilter"

    define_shape_methods
  end

  # Represents the output of a `ListActionTypes` action.
  class ListActionTypesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Provides details of the action types.
    member action_types : ::Array(AWS::CodePipeline::ActionType), "actionTypes", required: true

    # If the amount of returned information is significantly large, an
    # identifier is also returned. It can be used in a subsequent list
    # action types call to return the next set of action types in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDeployActionExecutionTargetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the pipeline with the deploy action.
    member pipeline_name : ::String, "pipelineName"

    # **Required.**
    # The execution ID for the deploy action.
    member action_execution_id : ::String, "actionExecutionId", required: true

    # Filters the targets for a specified deploy action.
    member filters : ::Array(AWS::CodePipeline::TargetFilter), "filters"

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned nextToken
    # value.
    member max_results : ::Int32, "maxResults"

    # An identifier that was returned from the previous list action types
    # call, which can be used to return the next set of action types in the
    # list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDeployActionExecutionTargetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The targets for the deploy action.
    member targets : ::Array(AWS::CodePipeline::DeployActionExecutionTarget), "targets"

    # An identifier that was returned from the previous list action types
    # call, which can be used to return the next set of action types in the
    # list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the input of a `ListPipelineExecutions` action.
  class ListPipelineExecutionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline for which you want to get execution summary
    # information.
    member pipeline_name : ::String, "pipelineName", required: true

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned nextToken
    # value. Pipeline history is limited to the most recent 12 months, based
    # on pipeline execution start times. Default value is 100.
    member max_results : ::Int32, "maxResults"

    # The pipeline execution to filter on.
    member filter : AWS::CodePipeline::PipelineExecutionFilter, "filter"

    # The token that was returned from the previous `ListPipelineExecutions`
    # call, which can be used to return the next set of pipeline executions
    # in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the output of a `ListPipelineExecutions` action.
  class ListPipelineExecutionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of executions in the history of a pipeline.
    member pipeline_execution_summaries : ::Array(AWS::CodePipeline::PipelineExecutionSummary), "pipelineExecutionSummaries"

    # A token that can be used in the next `ListPipelineExecutions` call. To
    # view all items in the list, continue to call this operation with each
    # subsequent token until no more nextToken values are returned.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the input of a `ListPipelines` action.
  class ListPipelinesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An identifier that was returned from the previous list pipelines call.
    # It can be used to return the next set of pipelines in the list.
    member next_token : ::String, "nextToken"

    # The maximum number of pipelines to return in a single call. To
    # retrieve the remaining pipelines, make another call with the returned
    # nextToken value. The minimum value you can specify is 1. The maximum
    # accepted value is 1000.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  # Represents the output of a `ListPipelines` action.
  class ListPipelinesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of pipelines.
    member pipelines : ::Array(AWS::CodePipeline::PipelineSummary), "pipelines"

    # If the amount of returned information is significantly large, an
    # identifier is also returned. It can be used in a subsequent list
    # pipelines call to return the next set of pipelines in the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRuleExecutionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline for which you want to get execution summary
    # information.
    member pipeline_name : ::String, "pipelineName", required: true

    # Input information used to filter rule execution history.
    member filter : AWS::CodePipeline::RuleExecutionFilter, "filter"

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned nextToken
    # value. Pipeline history is limited to the most recent 12 months, based
    # on pipeline execution start times. Default value is 100.
    member max_results : ::Int32, "maxResults"

    # The token that was returned from the previous `ListRuleExecutions`
    # call, which can be used to return the next set of rule executions in
    # the list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRuleExecutionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Details about the output for listing rule executions.
    member rule_execution_details : ::Array(AWS::CodePipeline::RuleExecutionDetail), "ruleExecutionDetails"

    # A token that can be used in the next `ListRuleExecutions` call. To
    # view all items in the list, continue to call this operation with each
    # subsequent token until no more nextToken values are returned.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRuleTypesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The rule owner to filter on.
    member rule_owner_filter : (AWS::CodePipeline::RuleOwner | ::String), "ruleOwnerFilter", converter: AWS::CodePipeline::Converters::RuleOwner

    # The rule Region to filter on.
    member region_filter : ::String, "regionFilter"

    define_shape_methods
  end

  class ListRuleTypesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Lists the rules that are configured for the condition.
    member rule_types : ::Array(AWS::CodePipeline::RuleType), "ruleTypes", required: true

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to get tags for.
    member resource_arn : ::String, "resourceArn", required: true

    # The token that was returned from the previous API call, which would be
    # used to return the next page of the list. The ListTagsforResource call
    # lists all available tags in one call and does not use pagination.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The tags for the resource.
    member tags : ::Array(AWS::CodePipeline::Tag), "tags"

    # If the amount of returned information is significantly large, an
    # identifier is also returned and can be used in a subsequent API call
    # to return the next page of the list. The ListTagsforResource call
    # lists all available tags in one call and does not use pagination.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The detail returned for each webhook after listing webhooks, such as the
  # webhook URL, the webhook name, and the webhook ARN.
  class ListWebhookItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The detail returned for each webhook, such as the webhook
    # authentication type and filter rules.
    member definition : AWS::CodePipeline::WebhookDefinition, "definition", required: true

    # **Required.**
    # A unique URL generated by CodePipeline. When a POST request is made to
    # this URL, the defined pipeline is started as long as the body of the
    # post request satisfies the defined authentication and filtering
    # conditions. Deleting and re-creating a webhook makes the old URL
    # invalid and generates a new one.
    member url : ::String, "url", required: true

    # The text of the error message about the webhook.
    member error_message : ::String, "errorMessage"

    # The number code of the error.
    member error_code : ::String, "errorCode"

    # The date and time a webhook was last successfully triggered, in
    # timestamp format.
    member last_triggered : ::Time, "lastTriggered", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the webhook.
    member arn : ::String, "arn"

    # Specifies the tags applied to the webhook.
    member tags : ::Array(AWS::CodePipeline::Tag), "tags"

    define_shape_methods
  end

  class ListWebhooksRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The token that was returned from the previous ListWebhooks call, which
    # can be used to return the next set of webhooks in the list.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned nextToken
    # value.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListWebhooksResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The JSON detail returned for each webhook in the list output for the
    # ListWebhooks call.
    member webhooks : ::Array(AWS::CodePipeline::ListWebhookItem), "webhooks"

    # If the amount of returned information is significantly large, an
    # identifier is also returned and can be used in a subsequent
    # ListWebhooks call to return the next set of webhooks in the list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct NotLatestPipelineExecutionExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The stage has failed in a later run of the pipeline and the
  # `pipelineExecutionId` associated with the request is out of date.
  class NotLatestPipelineExecutionException < ServiceError
    cbor_error NotLatestPipelineExecutionExceptionPayload, message: message
  end

  # Represents information about the output of an action.
  class OutputArtifact
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the output of an artifact, such as "My App".
    #
    # The input artifact of an action must exactly match the output artifact
    # declared in a preceding action, but the input artifact does not have
    # to be the next action in strict sequence from the action that provided
    # the output artifact. Actions in parallel can declare different output
    # artifacts, which are in turn consumed by different following actions.
    #
    # Output artifact names must be unique within a pipeline.
    member name : ::String, "name", required: true

    # The files that you want to associate with the output artifact that
    # will be exported from the compute action.
    member files : ::Array(::String), "files"

    define_shape_methods
  end

  struct OutputVariablesSizeExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Exceeded the total size limit for all variables in the pipeline.
  class OutputVariablesSizeExceededException < ServiceError
    cbor_error OutputVariablesSizeExceededExceptionPayload, message: message
  end

  class OverrideStageConditionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline with the stage that will override the
    # condition.
    member pipeline_name : ::String, "pipelineName", required: true

    # **Required.**
    # The name of the stage for the override.
    member stage_name : ::String, "stageName", required: true

    # **Required.**
    # The ID of the pipeline execution for the override.
    member pipeline_execution_id : ::String, "pipelineExecutionId", required: true

    # **Required.**
    # The type of condition to override for the stage, such as entry
    # conditions, failure conditions, or success conditions.
    member condition_type : (AWS::CodePipeline::ConditionType | ::String), "conditionType", converter: AWS::CodePipeline::Converters::ConditionType, required: true

    define_shape_methods
  end

  # Represents information about a pipeline to a job worker.
  #
  # **Note:**
  #
  # PipelineContext contains `pipelineArn` and `pipelineExecutionId` for
  # custom action jobs. The `pipelineArn` and `pipelineExecutionId` fields
  # are not populated for ThirdParty action jobs.
  class PipelineContext
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the pipeline. This is a user-specified value. Pipeline
    # names must be unique across all pipeline names under an Amazon Web
    # Services account.
    member pipeline_name : ::String, "pipelineName"

    # The stage of the pipeline.
    member stage : AWS::CodePipeline::StageContext, "stage"

    # The context of an action to a job worker in the stage of a pipeline.
    member action : AWS::CodePipeline::ActionContext, "action"

    # The Amazon Resource Name (ARN) of the pipeline.
    member pipeline_arn : ::String, "pipelineArn"

    # The execution ID of the pipeline.
    member pipeline_execution_id : ::String, "pipelineExecutionId"

    define_shape_methods
  end

  # Represents the structure of actions and stages to be performed in the
  # pipeline.
  class PipelineDeclaration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for CodePipeline to use to either
    # perform actions with no `actionRoleArn`, or to use to assume roles for
    # actions with an `actionRoleArn`.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The stage in which to perform the action.
    member stages : ::Array(AWS::CodePipeline::StageDeclaration), "stages", required: true

    # Represents information about the S3 bucket where artifacts are stored
    # for the pipeline.
    #
    # **Note:**
    #
    # You must include either `artifactStore` or `artifactStores` in your
    # pipeline, but you cannot use both. If you create a cross-region action
    # in your pipeline, you must use `artifactStores`.
    member artifact_store : AWS::CodePipeline::ArtifactStore, "artifactStore"

    # A mapping of `artifactStore` objects and their corresponding Amazon
    # Web Services Regions. There must be an artifact store for the pipeline
    # Region and for each cross-region action in the pipeline.
    #
    # **Note:**
    #
    # You must include either `artifactStore` or `artifactStores` in your
    # pipeline, but you cannot use both. If you create a cross-region action
    # in your pipeline, you must use `artifactStores`.
    member artifact_stores : ::Hash(::String, AWS::CodePipeline::ArtifactStore), "artifactStores"

    # The version number of the pipeline. A new pipeline always has a
    # version number of 1. This number is incremented when a pipeline is
    # updated.
    member version : ::Int32, "version"

    # The method that the pipeline will use to handle multiple executions.
    # The default mode is SUPERSEDED.
    member execution_mode : (AWS::CodePipeline::ExecutionMode | ::String), "executionMode", converter: AWS::CodePipeline::Converters::ExecutionMode

    # CodePipeline provides the following pipeline types, which differ in
    # characteristics and price, so that you can tailor your pipeline
    # features and cost to the needs of your applications.
    #
    # - V1 type pipelines have a JSON structure that contains standard
    #   pipeline, stage, and action-level parameters.
    # - V2 type pipelines have the same structure as a V1 type, along with
    #   additional parameters for release safety and trigger configuration.
    #
    # **Important:**
    #
    # Including V2 parameters, such as triggers on Git tags, in the pipeline
    # JSON when creating or updating a pipeline will result in the pipeline
    # having the V2 type of pipeline and the associated costs.
    #
    # For information about pricing for CodePipeline, see
    # [Pricing](http://aws.amazon.com/codepipeline/pricing/).
    #
    # For information about which type of pipeline to choose, see [What type
    # of pipeline is right for
    # me?](https://docs.aws.amazon.com/codepipeline/latest/userguide/pipeline-types-planning.html).
    member pipeline_type : (AWS::CodePipeline::PipelineType | ::String), "pipelineType", converter: AWS::CodePipeline::Converters::PipelineType

    # A list that defines the pipeline variables for a pipeline resource.
    # Variable names can have alphanumeric and underscore characters, and
    # the values must match `[A-Za-z0-9@\-_]+`.
    member variables : ::Array(AWS::CodePipeline::PipelineVariableDeclaration), "variables"

    # The trigger configuration specifying a type of event, such as Git
    # tags, that starts the pipeline.
    #
    # **Note:**
    #
    # When a trigger configuration is specified, default change detection
    # for repository and branch commits is disabled.
    member triggers : ::Array(AWS::CodePipeline::PipelineTriggerDeclaration), "triggers"

    define_shape_methods
  end

  # Represents information about an execution of a pipeline.
  class PipelineExecution
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the pipeline with the specified pipeline execution.
    member pipeline_name : ::String, "pipelineName"

    # The version number of the pipeline with the specified pipeline
    # execution.
    member pipeline_version : ::Int32, "pipelineVersion"

    # The ID of the pipeline execution.
    member pipeline_execution_id : ::String, "pipelineExecutionId"

    # The status of the pipeline execution.
    #
    # - Cancelled: The pipeline’s definition was updated before the
    #   pipeline execution could be completed.
    # - InProgress: The pipeline execution is currently running.
    # - Stopped: The pipeline execution was manually stopped. For more
    #   information, see [Stopped
    #   Executions](https://docs.aws.amazon.com/codepipeline/latest/userguide/concepts.html#concepts-executions-stopped).
    # - Stopping: The pipeline execution received a request to be manually
    #   stopped. Depending on the selected stop mode, the execution is
    #   either completing or abandoning in-progress actions. For more
    #   information, see [Stopped
    #   Executions](https://docs.aws.amazon.com/codepipeline/latest/userguide/concepts.html#concepts-executions-stopped).
    # - Succeeded: The pipeline execution was completed successfully.
    # - Superseded: While this pipeline execution was waiting for the next
    #   stage to be completed, a newer pipeline execution advanced and
    #   continued through the pipeline instead. For more information, see
    #   [Superseded
    #   Executions](https://docs.aws.amazon.com/codepipeline/latest/userguide/concepts.html#concepts-superseded).
    # - Failed: The pipeline execution was not completed successfully.
    member status : (AWS::CodePipeline::PipelineExecutionStatus | ::String), "status", converter: AWS::CodePipeline::Converters::PipelineExecutionStatus

    # A summary that contains a description of the pipeline execution
    # status.
    member status_summary : ::String, "statusSummary"

    # A list of `ArtifactRevision` objects included in a pipeline execution.
    member artifact_revisions : ::Array(AWS::CodePipeline::ArtifactRevision), "artifactRevisions"

    # A list of pipeline variables used for the pipeline execution.
    member variables : ::Array(AWS::CodePipeline::ResolvedPipelineVariable), "variables"

    member trigger : AWS::CodePipeline::ExecutionTrigger, "trigger"

    # The method that the pipeline will use to handle multiple executions.
    # The default mode is SUPERSEDED.
    member execution_mode : (AWS::CodePipeline::ExecutionMode | ::String), "executionMode", converter: AWS::CodePipeline::Converters::ExecutionMode

    # The type of the pipeline execution.
    member execution_type : (AWS::CodePipeline::ExecutionType | ::String), "executionType", converter: AWS::CodePipeline::Converters::ExecutionType

    # The metadata about the execution pertaining to stage rollback.
    member rollback_metadata : AWS::CodePipeline::PipelineRollbackMetadata, "rollbackMetadata"

    define_shape_methods
  end

  # The pipeline execution to filter on.
  class PipelineExecutionFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filter for pipeline executions where the stage was successful in the
    # current pipeline version.
    member succeeded_in_stage : AWS::CodePipeline::SucceededInStageFilter, "succeededInStage"

    define_shape_methods
  end

  struct PipelineExecutionNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The pipeline execution was specified in an invalid format or cannot be
  # found, or an execution ID does not belong to the specified pipeline.
  class PipelineExecutionNotFoundException < ServiceError
    cbor_error PipelineExecutionNotFoundExceptionPayload, message: message
  end

  struct PipelineExecutionNotStoppableExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Unable to stop the pipeline execution. The execution might already be in
  # a `Stopped` state, or it might no longer be in progress.
  class PipelineExecutionNotStoppableException < ServiceError
    cbor_error PipelineExecutionNotStoppableExceptionPayload, message: message
  end

  struct PipelineExecutionOutdatedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified pipeline execution is outdated and cannot be used as a
  # target pipeline execution for rollback.
  class PipelineExecutionOutdatedException < ServiceError
    cbor_error PipelineExecutionOutdatedExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::PipelineExecutionStatus, PipelineExecutionStatus,
    {Cancelled, "Cancelled", ""},
    {InProgress, "InProgress", ""},
    {Stopped, "Stopped", ""},
    {Stopping, "Stopping", ""},
    {Succeeded, "Succeeded", ""},
    {Superseded, "Superseded", ""},
    {Failed, "Failed", ""},
  )

  # Summary information about a pipeline execution.
  class PipelineExecutionSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the pipeline execution.
    member pipeline_execution_id : ::String, "pipelineExecutionId"

    # The status of the pipeline execution.
    #
    # - InProgress: The pipeline execution is currently running.
    # - Stopped: The pipeline execution was manually stopped. For more
    #   information, see [Stopped
    #   Executions](https://docs.aws.amazon.com/codepipeline/latest/userguide/concepts.html#concepts-executions-stopped).
    # - Stopping: The pipeline execution received a request to be manually
    #   stopped. Depending on the selected stop mode, the execution is
    #   either completing or abandoning in-progress actions. For more
    #   information, see [Stopped
    #   Executions](https://docs.aws.amazon.com/codepipeline/latest/userguide/concepts.html#concepts-executions-stopped).
    # - Succeeded: The pipeline execution was completed successfully.
    # - Superseded: While this pipeline execution was waiting for the next
    #   stage to be completed, a newer pipeline execution advanced and
    #   continued through the pipeline instead. For more information, see
    #   [Superseded
    #   Executions](https://docs.aws.amazon.com/codepipeline/latest/userguide/concepts.html#concepts-superseded).
    # - Failed: The pipeline execution was not completed successfully.
    member status : (AWS::CodePipeline::PipelineExecutionStatus | ::String), "status", converter: AWS::CodePipeline::Converters::PipelineExecutionStatus

    # Status summary for the pipeline.
    member status_summary : ::String, "statusSummary"

    # The date and time when the pipeline execution began, in timestamp
    # format.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time of the last change to the pipeline execution, in
    # timestamp format.
    member last_update_time : ::Time, "lastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # A list of the source artifact revisions that initiated a pipeline
    # execution.
    member source_revisions : ::Array(AWS::CodePipeline::SourceRevision), "sourceRevisions"

    # The interaction or event that started a pipeline execution, such as
    # automated change detection or a `StartPipelineExecution` API call.
    member trigger : AWS::CodePipeline::ExecutionTrigger, "trigger"

    # The interaction that stopped a pipeline execution.
    member stop_trigger : AWS::CodePipeline::StopExecutionTrigger, "stopTrigger"

    # The method that the pipeline will use to handle multiple executions.
    # The default mode is SUPERSEDED.
    member execution_mode : (AWS::CodePipeline::ExecutionMode | ::String), "executionMode", converter: AWS::CodePipeline::Converters::ExecutionMode

    # Type of the pipeline execution.
    member execution_type : (AWS::CodePipeline::ExecutionType | ::String), "executionType", converter: AWS::CodePipeline::Converters::ExecutionType

    # The metadata for the stage execution to be rolled back.
    member rollback_metadata : AWS::CodePipeline::PipelineRollbackMetadata, "rollbackMetadata"

    define_shape_methods
  end

  # Information about a pipeline.
  class PipelineMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the pipeline.
    member pipeline_arn : ::String, "pipelineArn"

    # The date and time the pipeline was created, in timestamp format.
    member created : ::Time, "created", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the pipeline was last updated, in timestamp format.
    member updated : ::Time, "updated", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that polling for source changes (periodic checks)
    # was stopped for the pipeline, in timestamp format.
    #
    # **Important:**
    #
    # Pipelines that are inactive for longer than 30 days will have polling
    # disabled for the pipeline. For more information, see
    # [pollingDisabledAt](https://docs.aws.amazon.com/codepipeline/latest/userguide/reference-pipeline-structure.html#metadata.pollingDisabledAt)
    # in the pipeline structure reference. For the steps to migrate your
    # pipeline from polling to event-based change detection, see [Migrate
    # polling pipelines to use event-based change
    # detection](https://docs.aws.amazon.com/codepipeline/latest/userguide/update-change-detection.html).
    #
    # You can migrate (update) a polling pipeline to use event-based change
    # detection. For example, for a pipeline with a CodeCommit source, we
    # recommend you migrate (update) your pipeline to use CloudWatch Events.
    # To learn more, see [Migrate polling pipelines to use event-based
    # change
    # detection](https://docs.aws.amazon.com/codepipeline/latest/userguide/update-change-detection.html)
    # in the *CodePipeline User Guide*.
    member polling_disabled_at : ::Time, "pollingDisabledAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct PipelineNameInUseExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified pipeline name is already in use.
  class PipelineNameInUseException < ServiceError
    cbor_error PipelineNameInUseExceptionPayload, message: message
  end

  struct PipelineNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The pipeline was specified in an invalid format or cannot be found.
  class PipelineNotFoundException < ServiceError
    cbor_error PipelineNotFoundExceptionPayload, message: message
  end

  # The metadata for the stage execution to be rolled back.
  class PipelineRollbackMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The pipeline execution ID to which the stage will be rolled back.
    member rollback_target_pipeline_execution_id : ::String, "rollbackTargetPipelineExecutionId"

    define_shape_methods
  end

  # Returns a summary of a pipeline.
  class PipelineSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the pipeline.
    member name : ::String, "name"

    # The version number of the pipeline.
    member version : ::Int32, "version"

    # CodePipeline provides the following pipeline types, which differ in
    # characteristics and price, so that you can tailor your pipeline
    # features and cost to the needs of your applications.
    #
    # - V1 type pipelines have a JSON structure that contains standard
    #   pipeline, stage, and action-level parameters.
    # - V2 type pipelines have the same structure as a V1 type, along with
    #   additional parameters for release safety and trigger configuration.
    #
    # **Important:**
    #
    # Including V2 parameters, such as triggers on Git tags, in the pipeline
    # JSON when creating or updating a pipeline will result in the pipeline
    # having the V2 type of pipeline and the associated costs.
    #
    # For information about pricing for CodePipeline, see
    # [Pricing](http://aws.amazon.com/codepipeline/pricing/).
    #
    # For information about which type of pipeline to choose, see [What type
    # of pipeline is right for
    # me?](https://docs.aws.amazon.com/codepipeline/latest/userguide/pipeline-types-planning.html).
    member pipeline_type : (AWS::CodePipeline::PipelineType | ::String), "pipelineType", converter: AWS::CodePipeline::Converters::PipelineType

    # The method that the pipeline will use to handle multiple executions.
    # The default mode is SUPERSEDED.
    member execution_mode : (AWS::CodePipeline::ExecutionMode | ::String), "executionMode", converter: AWS::CodePipeline::Converters::ExecutionMode

    # The date and time the pipeline was created, in timestamp format.
    member created : ::Time, "created", converter: AWS::JSON::EpochSecondsConverter

    # The date and time of the last update to the pipeline, in timestamp
    # format.
    member updated : ::Time, "updated", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Represents information about the specified trigger configuration, such
  # as the filter criteria and the source stage for the action that contains
  # the trigger.
  #
  # **Note:**
  #
  # This is only supported for the `CodeStarSourceConnection` action type.
  #
  # **Note:**
  #
  # When a trigger configuration is specified, default change detection for
  # repository and branch commits is disabled.
  class PipelineTriggerDeclaration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The source provider for the event, such as connections configured for
    # a repository with Git tags, for the specified trigger configuration.
    member provider_type : (AWS::CodePipeline::PipelineTriggerProviderType | ::String), "providerType", converter: AWS::CodePipeline::Converters::PipelineTriggerProviderType, required: true

    # **Required.**
    # Provides the filter criteria and the source stage for the repository
    # event that starts the pipeline, such as Git tags.
    member git_configuration : AWS::CodePipeline::GitConfiguration, "gitConfiguration", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::PipelineTriggerProviderType, PipelineTriggerProviderType,
    {CodeStarSourceConnection, "CodeStarSourceConnection", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::PipelineType, PipelineType,
    {V1, "V1", ""},
    {V2, "V2", ""},
  )

  # A pipeline-level variable used for a pipeline execution.
  class PipelineVariable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of a pipeline-level variable.
    member name : ::String, "name", required: true

    # **Required.**
    # The value of a pipeline-level variable.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # A variable declared at the pipeline level.
  class PipelineVariableDeclaration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of a pipeline-level variable.
    member name : ::String, "name", required: true

    # The value of a pipeline-level variable.
    member default_value : ::String, "defaultValue"

    # The description of a pipeline-level variable. It's used to add
    # additional context about the variable, and not being used at time when
    # pipeline executes.
    member description : ::String, "description"

    define_shape_methods
  end

  struct PipelineVersionNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The pipeline version was specified in an invalid format or cannot be
  # found.
  class PipelineVersionNotFoundException < ServiceError
    cbor_error PipelineVersionNotFoundExceptionPayload, message: message
  end

  # Represents the input of a `PollForJobs` action.
  class PollForJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Represents information about an action type.
    member action_type_id : AWS::CodePipeline::ActionTypeId, "actionTypeId", required: true

    # The maximum number of jobs to return in a poll for jobs call.
    member max_batch_size : ::Int32, "maxBatchSize"

    # A map of property names and values. For an action type with no
    # queryable properties, this value must be null or an empty map. For an
    # action type with a queryable property, you must supply that property
    # as a key in the map. Only jobs whose action configuration matches the
    # mapped value are returned.
    member query_param : ::Hash(::String, ::String), "queryParam"

    define_shape_methods
  end

  # Represents the output of a `PollForJobs` action.
  class PollForJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the jobs to take action on.
    member jobs : ::Array(AWS::CodePipeline::Job), "jobs"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " jobs="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the input of a `PollForThirdPartyJobs` action.
  class PollForThirdPartyJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Represents information about an action type.
    member action_type_id : AWS::CodePipeline::ActionTypeId, "actionTypeId", required: true

    # The maximum number of jobs to return in a poll for jobs call.
    member max_batch_size : ::Int32, "maxBatchSize"

    define_shape_methods
  end

  # Represents the output of a `PollForThirdPartyJobs` action.
  class PollForThirdPartyJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the jobs to take action on.
    member jobs : ::Array(AWS::CodePipeline::ThirdPartyJob), "jobs"

    define_shape_methods
  end

  # Represents the input of a `PutActionRevision` action.
  class PutActionRevisionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline that starts processing the revision to the
    # source.
    member pipeline_name : ::String, "pipelineName", required: true

    # **Required.**
    # The name of the stage that contains the action that acts on the
    # revision.
    member stage_name : ::String, "stageName", required: true

    # **Required.**
    # The name of the action that processes the revision.
    member action_name : ::String, "actionName", required: true

    # **Required.**
    # Represents information about the version (or revision) of an action.
    member action_revision : AWS::CodePipeline::ActionRevision, "actionRevision", required: true

    define_shape_methods
  end

  # Represents the output of a `PutActionRevision` action.
  class PutActionRevisionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates whether the artifact revision was previously used in an
    # execution of the specified pipeline.
    member new_revision : ::Bool, "newRevision", default: false

    # The ID of the current workflow state of the pipeline.
    member pipeline_execution_id : ::String, "pipelineExecutionId"

    define_shape_methods
  end

  # Represents the input of a `PutApprovalResult` action.
  class PutApprovalResultRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline that contains the action.
    member pipeline_name : ::String, "pipelineName", required: true

    # **Required.**
    # The name of the stage that contains the action.
    member stage_name : ::String, "stageName", required: true

    # **Required.**
    # The name of the action for which approval is requested.
    member action_name : ::String, "actionName", required: true

    # **Required.**
    # Represents information about the result of the approval request.
    member result : AWS::CodePipeline::ApprovalResult, "result", required: true

    # **Required.**
    # The system-generated token used to identify a unique approval request.
    # The token for each open approval request can be obtained using the
    # GetPipelineState action. It is used to validate that the approval
    # request corresponding to this token is still valid.
    #
    # **Important:**
    #
    # For a pipeline where the execution mode is set to PARALLEL, the token
    # required to approve/reject an approval request as detailed above is
    # not available. Instead, use the `externalExecutionId` in the response
    # output from the ListActionExecutions action as the token in the
    # approval request.
    member token : ::String, "token", required: true

    define_shape_methods
  end

  # Represents the output of a `PutApprovalResult` action.
  class PutApprovalResultResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The timestamp showing when the approval or rejection was submitted.
    member approved_at : ::Time, "approvedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Represents the input of a `PutJobFailureResult` action.
  class PutJobFailureResultRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique system-generated ID of the job that failed. This is the
    # same ID returned from `PollForJobs`.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The details about the failure of a job.
    member failure_details : AWS::CodePipeline::FailureDetails, "failureDetails", required: true

    define_shape_methods
  end

  # Represents the input of a `PutJobSuccessResult` action.
  class PutJobSuccessResultRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique system-generated ID of the job that succeeded. This is the
    # same ID returned from `PollForJobs`.
    member job_id : ::String, "jobId", required: true

    # The ID of the current revision of the artifact successfully worked on
    # by the job.
    member current_revision : AWS::CodePipeline::CurrentRevision, "currentRevision"

    # A token generated by a job worker, such as a CodeDeploy deployment ID,
    # that a successful job provides to identify a custom action in
    # progress. Future jobs use this token to identify the running instance
    # of the action. It can be reused to return more information about the
    # progress of the custom action. When the action is complete, no
    # continuation token should be supplied.
    member continuation_token : ::String, "continuationToken"

    # The execution details of the successful job, such as the actions taken
    # by the job worker.
    member execution_details : AWS::CodePipeline::ExecutionDetails, "executionDetails"

    # Key-value pairs produced as output by a job worker that can be made
    # available to a downstream action configuration. `outputVariables` can
    # be included only when there is no continuation token on the request.
    member output_variables : ::Hash(::String, ::String), "outputVariables"

    define_shape_methods
  end

  # Represents the input of a `PutThirdPartyJobFailureResult` action.
  class PutThirdPartyJobFailureResultRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the job that failed. This is the same ID returned from
    # `PollForThirdPartyJobs`.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The clientToken portion of the clientId and clientToken pair used to
    # verify that the calling entity is allowed access to the job and its
    # details.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # Represents information about failure details.
    member failure_details : AWS::CodePipeline::FailureDetails, "failureDetails", required: true

    define_shape_methods
  end

  # Represents the input of a `PutThirdPartyJobSuccessResult` action.
  class PutThirdPartyJobSuccessResultRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the job that successfully completed. This is the same ID
    # returned from `PollForThirdPartyJobs`.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The clientToken portion of the clientId and clientToken pair used to
    # verify that the calling entity is allowed access to the job and its
    # details.
    member client_token : ::String, "clientToken", required: true

    # Represents information about a current revision.
    member current_revision : AWS::CodePipeline::CurrentRevision, "currentRevision"

    # A token generated by a job worker, such as a CodeDeploy deployment ID,
    # that a successful job provides to identify a partner action in
    # progress. Future jobs use this token to identify the running instance
    # of the action. It can be reused to return more information about the
    # progress of the partner action. When the action is complete, no
    # continuation token should be supplied.
    member continuation_token : ::String, "continuationToken"

    # The details of the actions taken and results produced on an artifact
    # as it passes through stages in the pipeline.
    member execution_details : AWS::CodePipeline::ExecutionDetails, "executionDetails"

    define_shape_methods
  end

  class PutWebhookRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The detail provided in an input file to create the webhook, such as
    # the webhook name, the pipeline name, and the action name. Give the
    # webhook a unique name that helps you identify it. You might name the
    # webhook after the pipeline and action it targets so that you can
    # easily recognize what it's used for later.
    member webhook : AWS::CodePipeline::WebhookDefinition, "webhook", required: true

    # The tags for the webhook.
    member tags : ::Array(AWS::CodePipeline::Tag), "tags"

    define_shape_methods
  end

  class PutWebhookResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The detail returned from creating the webhook, such as the webhook
    # name, webhook URL, and webhook ARN.
    member webhook : AWS::CodePipeline::ListWebhookItem, "webhook"

    define_shape_methods
  end

  class RegisterWebhookWithThirdPartyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of an existing webhook created with PutWebhook to register
    # with a supported third party.
    member webhook_name : ::String, "webhookName"

    define_shape_methods
  end

  class RegisterWebhookWithThirdPartyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct RequestFailedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed because of an unknown error, exception, or failure.
  class RequestFailedException < ServiceError
    cbor_error RequestFailedExceptionPayload, message: message
  end

  # A pipeline-level variable used for a pipeline execution.
  class ResolvedPipelineVariable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of a pipeline-level variable.
    member name : ::String, "name"

    # The resolved value of a pipeline-level variable.
    member resolved_value : ::String, "resolvedValue"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The resource was specified in an invalid format.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::Result, Result,
    {Rollback, "ROLLBACK", ""},
    {Fail, "FAIL", ""},
    {Retry, "RETRY", ""},
    {Skip, "SKIP", ""},
  )

  # The retry configuration specifies automatic retry for a failed stage,
  # along with the configured retry mode.
  class RetryConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The method that you want to configure for automatic stage retry on
    # stage failure. You can specify to retry only failed action in the
    # stage or all actions in the stage.
    member retry_mode : (AWS::CodePipeline::StageRetryMode | ::String), "retryMode", converter: AWS::CodePipeline::Converters::StageRetryMode

    define_shape_methods
  end

  # Represents the input of a `RetryStageExecution` action.
  class RetryStageExecutionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline that contains the failed stage.
    member pipeline_name : ::String, "pipelineName", required: true

    # **Required.**
    # The name of the failed stage to be retried.
    member stage_name : ::String, "stageName", required: true

    # **Required.**
    # The ID of the pipeline execution in the failed stage to be retried.
    # Use the GetPipelineState action to retrieve the current
    # pipelineExecutionId of the failed stage
    member pipeline_execution_id : ::String, "pipelineExecutionId", required: true

    # **Required.**
    # The scope of the retry attempt.
    member retry_mode : (AWS::CodePipeline::StageRetryMode | ::String), "retryMode", converter: AWS::CodePipeline::Converters::StageRetryMode, required: true

    define_shape_methods
  end

  # Represents the output of a `RetryStageExecution` action.
  class RetryStageExecutionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the current workflow execution in the failed stage.
    member pipeline_execution_id : ::String, "pipelineExecutionId"

    define_shape_methods
  end

  # The details of a specific automatic retry on stage failure, including
  # the attempt number and trigger.
  class RetryStageMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of attempts for a specific stage with automatic retry on
    # stage failure. One attempt is allowed for automatic stage retry on
    # failure.
    member auto_stage_retry_attempt : ::Int32, "autoStageRetryAttempt"

    # The number of attempts for a specific stage where manual retries have
    # been made upon stage failure.
    member manual_stage_retry_attempt : ::Int32, "manualStageRetryAttempt"

    # The latest trigger for a specific stage where manual or automatic
    # retries have been made upon stage failure.
    member latest_retry_trigger : (AWS::CodePipeline::RetryTrigger | ::String), "latestRetryTrigger", converter: AWS::CodePipeline::Converters::RetryTrigger

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::RetryTrigger, RetryTrigger,
    {AutomatedStageRetry, "AutomatedStageRetry", ""},
    {ManualStageRetry, "ManualStageRetry", ""},
  )

  class RollbackStageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline for which the stage will be rolled back.
    member pipeline_name : ::String, "pipelineName", required: true

    # **Required.**
    # The name of the stage in the pipeline to be rolled back.
    member stage_name : ::String, "stageName", required: true

    # **Required.**
    # The pipeline execution ID for the stage to be rolled back to.
    member target_pipeline_execution_id : ::String, "targetPipelineExecutionId", required: true

    define_shape_methods
  end

  class RollbackStageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The execution ID of the pipeline execution for the stage that has been
    # rolled back.
    member pipeline_execution_id : ::String, "pipelineExecutionId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::RuleCategory, RuleCategory,
    {Rule, "Rule", ""},
  )

  # Represents information about a rule configuration property.
  class RuleConfigurationProperty
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the rule configuration property.
    member name : ::String, "name", required: true

    # **Required.**
    # Whether the configuration property is a required value.
    member required : ::Bool, "required", default: false, required: true

    # **Required.**
    # Whether the configuration property is a key.
    member key : ::Bool, "key", default: false, required: true

    # **Required.**
    # Whether the configuration property is secret.
    #
    # When updating a pipeline, passing * * * * * without changing any other
    # values of the action preserves the previous value of the secret.
    member secret : ::Bool, "secret", default: false, required: true

    # Indicates whether the property can be queried.
    #
    # If you create a pipeline with a condition and rule, and that rule
    # contains a queryable property, the value for that configuration
    # property is subject to other restrictions. The value must be less than
    # or equal to twenty (20) characters. The value can contain only
    # alphanumeric characters, underscores, and hyphens.
    member queryable : ::Bool, "queryable", default: false

    # The description of the action configuration property that is displayed
    # to users.
    member description : ::String, "description"

    # The type of the configuration property.
    member type_ : (AWS::CodePipeline::RuleConfigurationPropertyType | ::String), "type", converter: AWS::CodePipeline::Converters::RuleConfigurationPropertyType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::RuleConfigurationPropertyType, RuleConfigurationPropertyType,
    {String, "String", ""},
    {Number, "Number", ""},
    {Boolean, "Boolean", ""},
  )

  # Represents information about the rule to be created for an associated
  # condition. An example would be creating a new rule for an entry
  # condition, such as a rule that checks for a test result before allowing
  # the run to enter the deployment stage. For more information about
  # conditions, see [Stage
  # conditions](https://docs.aws.amazon.com/codepipeline/latest/userguide/stage-conditions.html)
  # and [How do stage conditions
  # work?](https://docs.aws.amazon.com/codepipeline/latest/userguide/concepts-how-it-works-conditions.html).
  # For more information about rules, see the [CodePipeline rule
  # reference](https://docs.aws.amazon.com/codepipeline/latest/userguide/rule-reference.html).
  class RuleDeclaration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the rule that is created for the condition, such as
    # `VariableCheck`.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID for the rule type, which is made up of the combined values for
    # category, owner, provider, and version.
    member rule_type_id : AWS::CodePipeline::RuleTypeId, "ruleTypeId", required: true

    # The action configuration fields for the rule.
    member configuration : ::Hash(::String, ::String), "configuration"

    # The shell commands to run with your commands rule in CodePipeline. All
    # commands are supported except multi-line formats. While CodeBuild logs
    # and permissions are used, you do not need to create any resources in
    # CodeBuild.
    #
    # **Note:**
    #
    # Using compute time for this action will incur separate charges in
    # CodeBuild.
    member commands : ::Array(::String), "commands"

    # The input artifacts fields for the rule, such as specifying an input
    # file for the rule.
    member input_artifacts : ::Array(AWS::CodePipeline::InputArtifact), "inputArtifacts"

    # The pipeline role ARN associated with the rule.
    member role_arn : ::String, "roleArn"

    # The Region for the condition associated with the rule.
    member region : ::String, "region"

    # The action timeout for the rule.
    member timeout_in_minutes : ::Int32, "timeoutInMinutes"

    define_shape_methods
  end

  # Represents information about each time a rule is run as part of the
  # pipeline execution for a pipeline configured with conditions.
  class RuleExecution
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The execution ID for the run of the rule.
    member rule_execution_id : ::String, "ruleExecutionId"

    # The status of the run of the rule, such as FAILED.
    member status : (AWS::CodePipeline::RuleExecutionStatus | ::String), "status", converter: AWS::CodePipeline::Converters::RuleExecutionStatus

    # A summary of the run of the rule.
    member summary : ::String, "summary"

    # The last status change of the rule.
    member last_status_change : ::Time, "lastStatusChange", converter: AWS::JSON::EpochSecondsConverter

    # The system-generated token used to identify a unique request.
    member token : ::String, "token"

    # The ARN of the user who last changed the rule.
    member last_updated_by : ::String, "lastUpdatedBy"

    # The external ID of the run of the rule.
    member external_execution_id : ::String, "externalExecutionId"

    # The URL of a resource external to Amazon Web Services that is used
    # when running the rule (for example, an external repository URL).
    member external_execution_url : ::String, "externalExecutionUrl"

    member error_details : AWS::CodePipeline::ErrorDetails, "errorDetails"

    define_shape_methods
  end

  # The details of the runs for a rule and the results produced on an
  # artifact as it passes through stages in the pipeline.
  class RuleExecutionDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the pipeline execution in the stage where the rule was run.
    # Use the GetPipelineState action to retrieve the current
    # pipelineExecutionId of the stage.
    member pipeline_execution_id : ::String, "pipelineExecutionId"

    # The ID of the run for the rule.
    member rule_execution_id : ::String, "ruleExecutionId"

    # The version number of the pipeline with the stage where the rule was
    # run.
    member pipeline_version : ::Int32, "pipelineVersion"

    # The name of the stage where the rule was run.
    member stage_name : ::String, "stageName"

    # The name of the rule that was run in the stage.
    member rule_name : ::String, "ruleName"

    # The start time of the rule execution.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time of the last change to the rule execution, in
    # timestamp format.
    member last_update_time : ::Time, "lastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the user who changed the rule execution details.
    member updated_by : ::String, "updatedBy"

    # The status of the rule execution. Status categories are `InProgress`,
    # `Succeeded`, and `Failed`.
    member status : (AWS::CodePipeline::RuleExecutionStatus | ::String), "status", converter: AWS::CodePipeline::Converters::RuleExecutionStatus

    # Input details for the rule execution, such as role ARN, Region, and
    # input artifacts.
    member input : AWS::CodePipeline::RuleExecutionInput, "input"

    # Output details for the rule execution, such as the rule execution
    # result.
    member output : AWS::CodePipeline::RuleExecutionOutput, "output"

    define_shape_methods
  end

  # Filter values for the rule execution.
  class RuleExecutionFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The pipeline execution ID used to filter rule execution history.
    member pipeline_execution_id : ::String, "pipelineExecutionId"

    member latest_in_pipeline_execution : AWS::CodePipeline::LatestInPipelineExecutionFilter, "latestInPipelineExecution"

    define_shape_methods
  end

  # Input information used for a rule execution.
  class RuleExecutionInput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID for the rule type, which is made up of the combined values for
    # category, owner, provider, and version. For more information about
    # conditions, see [Stage
    # conditions](https://docs.aws.amazon.com/codepipeline/latest/userguide/stage-conditions.html).
    # For more information about rules, see the [CodePipeline rule
    # reference](https://docs.aws.amazon.com/codepipeline/latest/userguide/rule-reference.html).
    member rule_type_id : AWS::CodePipeline::RuleTypeId, "ruleTypeId"

    # Configuration data for a rule execution, such as the resolved values
    # for that run.
    member configuration : ::Hash(::String, ::String), "configuration"

    # Configuration data for a rule execution with all variable references
    # replaced with their real values for the execution.
    member resolved_configuration : ::Hash(::String, ::String), "resolvedConfiguration"

    # The ARN of the IAM service role that performs the declared rule. This
    # is assumed through the roleArn for the pipeline.
    member role_arn : ::String, "roleArn"

    # The Amazon Web Services Region for the rule, such as us-east-1.
    member region : ::String, "region"

    # Details of input artifacts of the rule that correspond to the rule
    # execution.
    member input_artifacts : ::Array(AWS::CodePipeline::ArtifactDetail), "inputArtifacts"

    define_shape_methods
  end

  # Output details listed for a rule execution, such as the rule execution
  # result.
  class RuleExecutionOutput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Execution result information listed in the output details for a rule
    # execution.
    member execution_result : AWS::CodePipeline::RuleExecutionResult, "executionResult"

    define_shape_methods
  end

  # Execution result information, such as the external execution ID.
  class RuleExecutionResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The external ID for the rule execution.
    member external_execution_id : ::String, "externalExecutionId"

    # The external provider summary for the rule execution.
    member external_execution_summary : ::String, "externalExecutionSummary"

    # The deepest external link to the external resource (for example, a
    # repository URL or deployment endpoint) that is used when running the
    # rule.
    member external_execution_url : ::String, "externalExecutionUrl"

    member error_details : AWS::CodePipeline::ErrorDetails, "errorDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::RuleExecutionStatus, RuleExecutionStatus,
    {InProgress, "InProgress", ""},
    {Abandoned, "Abandoned", ""},
    {Succeeded, "Succeeded", ""},
    {Failed, "Failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::RuleOwner, RuleOwner,
    {Aws, "AWS", ""},
  )

  # The change to a rule that creates a revision of the rule.
  class RuleRevision
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The system-generated unique ID that identifies the revision number of
    # the rule.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The unique identifier of the change that set the state to this
    # revision (for example, a deployment ID or timestamp).
    member revision_change_id : ::String, "revisionChangeId", required: true

    # **Required.**
    # The date and time when the most recent version of the rule was
    # created, in timestamp format.
    member created : ::Time, "created", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Returns information about the state of a rule.
  #
  # **Note:**
  #
  # Values returned in the `revisionId` field indicate the rule revision
  # information, such as the commit ID, for the current state.
  class RuleState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the rule.
    member rule_name : ::String, "ruleName"

    # The ID of the current revision of the artifact successfully worked on
    # by the job.
    member current_revision : AWS::CodePipeline::RuleRevision, "currentRevision"

    # Represents information about the latest run of an rule.
    member latest_execution : AWS::CodePipeline::RuleExecution, "latestExecution"

    # A URL link for more information about the state of the action, such as
    # a details page.
    member entity_url : ::String, "entityUrl"

    # A URL link for more information about the revision, such as a commit
    # details page.
    member revision_url : ::String, "revisionUrl"

    define_shape_methods
  end

  # The rule type, which is made up of the combined values for category,
  # owner, provider, and version.
  class RuleType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Represents information about a rule type.
    member id : AWS::CodePipeline::RuleTypeId, "id", required: true

    # **Required.**
    member input_artifact_details : AWS::CodePipeline::ArtifactDetails, "inputArtifactDetails", required: true

    # Returns information about the settings for a rule type.
    member settings : AWS::CodePipeline::RuleTypeSettings, "settings"

    # The configuration properties for the rule type.
    member rule_configuration_properties : ::Array(AWS::CodePipeline::RuleConfigurationProperty), "ruleConfigurationProperties"

    define_shape_methods
  end

  # The ID for the rule type, which is made up of the combined values for
  # category, owner, provider, and version. For more information about
  # conditions, see [Stage
  # conditions](https://docs.aws.amazon.com/codepipeline/latest/userguide/stage-conditions.html).
  # For more information about rules, see the [CodePipeline rule
  # reference](https://docs.aws.amazon.com/codepipeline/latest/userguide/rule-reference.html).
  class RuleTypeId
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A category defines what kind of rule can be run in the stage, and
    # constrains the provider type for the rule. The valid category is
    # `Rule`.
    member category : (AWS::CodePipeline::RuleCategory | ::String), "category", converter: AWS::CodePipeline::Converters::RuleCategory, required: true

    # **Required.**
    # The rule provider, such as the `DeploymentWindow` rule. For a list of
    # rule provider names, see the rules listed in the [CodePipeline rule
    # reference](https://docs.aws.amazon.com/codepipeline/latest/userguide/rule-reference.html).
    member provider : ::String, "provider", required: true

    # The creator of the rule being called. The valid value for the `Owner`
    # field in the rule category is `AWS`.
    member owner : (AWS::CodePipeline::RuleOwner | ::String), "owner", converter: AWS::CodePipeline::Converters::RuleOwner

    # A string that describes the rule version.
    member version : ::String, "version"

    define_shape_methods
  end

  # Returns information about the settings for a rule type.
  class RuleTypeSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The URL of a sign-up page where users can sign up for an external
    # service and perform initial configuration of the action provided by
    # that service.
    member third_party_configuration_url : ::String, "thirdPartyConfigurationUrl"

    # The URL returned to the CodePipeline console that provides a deep link
    # to the resources of the external system, such as the configuration
    # page for a CodeDeploy deployment group. This link is provided as part
    # of the action display in the pipeline.
    member entity_url_template : ::String, "entityUrlTemplate"

    # The URL returned to the CodePipeline console that contains a link to
    # the top-level landing page for the external system, such as the
    # console page for CodeDeploy. This link is shown on the pipeline view
    # page in the CodePipeline console and provides a link to the execution
    # entity of the external action.
    member execution_url_template : ::String, "executionUrlTemplate"

    # The URL returned to the CodePipeline console that contains a link to
    # the page where customers can update or change the configuration of the
    # external action.
    member revision_url_template : ::String, "revisionUrlTemplate"

    define_shape_methods
  end

  # The location of the S3 bucket that contains a revision.
  class S3ArtifactLocation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the S3 bucket.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # The key of the object in the S3 bucket, which uniquely identifies the
    # object in the bucket.
    member object_key : ::String, "objectKey", required: true

    define_shape_methods
  end

  # The Amazon S3 artifact location for an action's artifacts.
  class S3Location
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon S3 artifact bucket for an action's artifacts.
    member bucket : ::String, "bucket"

    # The artifact name.
    member key : ::String, "key"

    define_shape_methods
  end

  # Information about the version (or revision) of a source artifact that
  # initiated a pipeline execution.
  class SourceRevision
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the action that processed the revision to the source
    # artifact.
    member action_name : ::String, "actionName", required: true

    # The system-generated unique ID that identifies the revision number of
    # the artifact.
    member revision_id : ::String, "revisionId"

    # Summary information about the most recent revision of the artifact.
    # For GitHub and CodeCommit repositories, the commit message. For Amazon
    # S3 buckets or actions, the user-provided content of a
    # `codepipeline-artifact-revision-summary` key specified in the object
    # metadata.
    member revision_summary : ::String, "revisionSummary"

    # The commit ID for the artifact revision. For artifacts stored in
    # GitHub or CodeCommit repositories, the commit ID is linked to a commit
    # details page.
    member revision_url : ::String, "revisionUrl"

    define_shape_methods
  end

  # A list that allows you to specify, or override, the source revision for
  # a pipeline execution that's being started. A source revision is the
  # version with all the changes to your application code, or source
  # artifact, for the pipeline execution.
  #
  # **Note:**
  #
  # For the `S3_OBJECT_VERSION_ID` and `S3_OBJECT_KEY` types of source
  # revisions, either of the types can be used independently, or they can be
  # used together to override the source with a specific ObjectKey and
  # VersionID.
  class SourceRevisionOverride
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the action where the override will be applied.
    member action_name : ::String, "actionName", required: true

    # **Required.**
    # The type of source revision, based on the source provider. For
    # example, the revision type for the CodeCommit action provider is the
    # commit ID.
    member revision_type : (AWS::CodePipeline::SourceRevisionType | ::String), "revisionType", converter: AWS::CodePipeline::Converters::SourceRevisionType, required: true

    # **Required.**
    # The source revision, or version of your source artifact, with the
    # changes that you want to run in the pipeline execution.
    member revision_value : ::String, "revisionValue", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::SourceRevisionType, SourceRevisionType,
    {CommitId, "COMMIT_ID", ""},
    {ImageDigest, "IMAGE_DIGEST", ""},
    {S3ObjectVersionId, "S3_OBJECT_VERSION_ID", ""},
    {S3ObjectKey, "S3_OBJECT_KEY", ""},
  )

  # The state of a run of a condition for a stage.
  class StageConditionState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Represents information about the latest run of a condition for a
    # stage.
    member latest_execution : AWS::CodePipeline::StageConditionsExecution, "latestExecution"

    # The states of the conditions for a run of a condition for a stage.
    member condition_states : ::Array(AWS::CodePipeline::ConditionState), "conditionStates"

    define_shape_methods
  end

  # Represents information about the run of a condition for a stage.
  class StageConditionsExecution
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of a run of a condition for a stage.
    member status : (AWS::CodePipeline::ConditionExecutionStatus | ::String), "status", converter: AWS::CodePipeline::Converters::ConditionExecutionStatus

    # A summary of the run of the condition for a stage.
    member summary : ::String, "summary"

    define_shape_methods
  end

  # Represents information about a stage to a job worker.
  class StageContext
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the stage.
    member name : ::String, "name"

    define_shape_methods
  end

  # Represents information about a stage and its definition.
  class StageDeclaration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the stage.
    member name : ::String, "name", required: true

    # **Required.**
    # The actions included in a stage.
    member actions : ::Array(AWS::CodePipeline::ActionDeclaration), "actions", required: true

    # Reserved for future use.
    member blockers : ::Array(AWS::CodePipeline::BlockerDeclaration), "blockers"

    # The method to use when a stage has not completed successfully. For
    # example, configuring this field for rollback will roll back a failed
    # stage automatically to the last successful pipeline execution in the
    # stage.
    member on_failure : AWS::CodePipeline::FailureConditions, "onFailure"

    # The method to use when a stage has succeeded. For example, configuring
    # this field for conditions will allow the stage to succeed when the
    # conditions are met.
    member on_success : AWS::CodePipeline::SuccessConditions, "onSuccess"

    # The method to use when a stage allows entry. For example, configuring
    # this field for conditions will allow entry to the stage when the
    # conditions are met.
    member before_entry : AWS::CodePipeline::BeforeEntryConditions, "beforeEntry"

    define_shape_methods
  end

  # Represents information about the run of a stage.
  class StageExecution
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the pipeline execution associated with the stage.
    member pipeline_execution_id : ::String, "pipelineExecutionId", required: true

    # **Required.**
    # The status of the stage, or for a completed stage, the last status of
    # the stage.
    #
    # **Note:**
    #
    # A status of cancelled means that the pipeline’s definition was
    # updated before the stage execution could be completed.
    member status : (AWS::CodePipeline::StageExecutionStatus | ::String), "status", converter: AWS::CodePipeline::Converters::StageExecutionStatus, required: true

    # The type of pipeline execution for the stage, such as a rollback
    # pipeline execution.
    member type_ : (AWS::CodePipeline::ExecutionType | ::String), "type", converter: AWS::CodePipeline::Converters::ExecutionType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::StageExecutionStatus, StageExecutionStatus,
    {Cancelled, "Cancelled", ""},
    {InProgress, "InProgress", ""},
    {Failed, "Failed", ""},
    {Stopped, "Stopped", ""},
    {Stopping, "Stopping", ""},
    {Succeeded, "Succeeded", ""},
    {Skipped, "Skipped", ""},
  )

  struct StageNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The stage was specified in an invalid format or cannot be found.
  class StageNotFoundException < ServiceError
    cbor_error StageNotFoundExceptionPayload, message: message
  end

  struct StageNotRetryableExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # Unable to retry. The pipeline structure or stage state might have
  # changed while actions awaited retry, or the stage contains no failed
  # actions.
  class StageNotRetryableException < ServiceError
    cbor_error StageNotRetryableExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::StageRetryMode, StageRetryMode,
    {FailedActions, "FAILED_ACTIONS", ""},
    {AllActions, "ALL_ACTIONS", ""},
  )

  # Represents information about the state of the stage.
  class StageState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the stage.
    member stage_name : ::String, "stageName"

    member inbound_execution : AWS::CodePipeline::StageExecution, "inboundExecution"

    # The inbound executions for a stage.
    member inbound_executions : ::Array(AWS::CodePipeline::StageExecution), "inboundExecutions"

    # The state of the inbound transition, which is either enabled or
    # disabled.
    member inbound_transition_state : AWS::CodePipeline::TransitionState, "inboundTransitionState"

    # The state of the stage.
    member action_states : ::Array(AWS::CodePipeline::ActionState), "actionStates"

    # Information about the latest execution in the stage, including its ID
    # and status.
    member latest_execution : AWS::CodePipeline::StageExecution, "latestExecution"

    # The state of the entry conditions for a stage.
    member before_entry_condition_state : AWS::CodePipeline::StageConditionState, "beforeEntryConditionState"

    # The state of the success conditions for a stage.
    member on_success_condition_state : AWS::CodePipeline::StageConditionState, "onSuccessConditionState"

    # The state of the failure conditions for a stage.
    member on_failure_condition_state : AWS::CodePipeline::StageConditionState, "onFailureConditionState"

    # he details of a specific automatic retry on stage failure, including
    # the attempt number and trigger.
    member retry_stage_metadata : AWS::CodePipeline::RetryStageMetadata, "retryStageMetadata"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::StageTransitionType, StageTransitionType,
    {Inbound, "Inbound", ""},
    {Outbound, "Outbound", ""},
  )

  # Represents the input of a `StartPipelineExecution` action.
  class StartPipelineExecutionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline to start.
    member name : ::String, "name", required: true

    # A list that overrides pipeline variables for a pipeline execution
    # that's being started. Variable names must match `[A-Za-z0-9@\-_]+`,
    # and the values can be anything except an empty string.
    member variables : ::Array(AWS::CodePipeline::PipelineVariable), "variables"

    # The system-generated unique ID used to identify a unique execution
    # request.
    member client_request_token : ::String, "clientRequestToken"

    # A list that allows you to specify, or override, the source revision
    # for a pipeline execution that's being started. A source revision is
    # the version with all the changes to your application code, or source
    # artifact, for the pipeline execution.
    member source_revisions : ::Array(AWS::CodePipeline::SourceRevisionOverride), "sourceRevisions"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Represents the output of a `StartPipelineExecution` action.
  class StartPipelineExecutionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique system-generated ID of the pipeline execution that was
    # started.
    member pipeline_execution_id : ::String, "pipelineExecutionId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::StartTimeRange, StartTimeRange,
    {Latest, "Latest", ""},
    {All, "All", ""},
  )

  # The interaction that stopped a pipeline execution.
  class StopExecutionTrigger
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The user-specified reason the pipeline was stopped.
    member reason : ::String, "reason"

    define_shape_methods
  end

  class StopPipelineExecutionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline to stop.
    member pipeline_name : ::String, "pipelineName", required: true

    # **Required.**
    # The ID of the pipeline execution to be stopped in the current stage.
    # Use the `GetPipelineState` action to retrieve the current
    # pipelineExecutionId.
    member pipeline_execution_id : ::String, "pipelineExecutionId", required: true

    # Use this option to stop the pipeline execution by abandoning, rather
    # than finishing, in-progress actions.
    #
    # **Note:**
    #
    # This option can lead to failed or out-of-sequence tasks.
    member abandon : ::Bool, "abandon"

    # Use this option to enter comments, such as the reason the pipeline was
    # stopped.
    member reason : ::String, "reason"

    define_shape_methods
  end

  class StopPipelineExecutionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique system-generated ID of the pipeline execution that was
    # stopped.
    member pipeline_execution_id : ::String, "pipelineExecutionId"

    define_shape_methods
  end

  # Filter for pipeline executions that have successfully completed the
  # stage in the current pipeline version.
  class SucceededInStageFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the stage for filtering for pipeline executions where the
    # stage was successful in the current pipeline version.
    member stage_name : ::String, "stageName"

    define_shape_methods
  end

  # The conditions for making checks that, if met, succeed a stage. For more
  # information about conditions, see [Stage
  # conditions](https://docs.aws.amazon.com/codepipeline/latest/userguide/stage-conditions.html)
  # and [How do stage conditions
  # work?](https://docs.aws.amazon.com/codepipeline/latest/userguide/concepts-how-it-works-conditions.html).
  class SuccessConditions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The conditions that are success conditions.
    member conditions : ::Array(AWS::CodePipeline::Condition), "conditions", required: true

    define_shape_methods
  end

  # A tag is a key-value pair that is used to manage the resource.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The tag's key.
    member key : ::String, "key", required: true

    # **Required.**
    # The tag's value.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource you want to add tags
    # to.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tags you want to modify or add to the resource.
    member tags : ::Array(AWS::CodePipeline::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Filters the list of targets.
  class TargetFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name on which to filter.
    member name : (AWS::CodePipeline::TargetFilterName | ::String), "name", converter: AWS::CodePipeline::Converters::TargetFilterName

    # The values on which to filter.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::TargetFilterName, TargetFilterName,
    {TargetStatus, "TARGET_STATUS", ""},
  )

  # A response to a `PollForThirdPartyJobs` request returned by CodePipeline
  # when there is a job to be worked on by a partner action.
  class ThirdPartyJob
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The `clientToken` portion of the `clientId` and `clientToken` pair
    # used to verify that the calling entity is allowed access to the job
    # and its details.
    member client_id : ::String, "clientId"

    # The identifier used to identify the job in CodePipeline.
    member job_id : ::String, "jobId"

    define_shape_methods
  end

  # Represents information about the job data for a partner action.
  class ThirdPartyJobData
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Represents information about an action type.
    member action_type_id : AWS::CodePipeline::ActionTypeId, "actionTypeId"

    # Represents information about an action configuration.
    member action_configuration : AWS::CodePipeline::ActionConfiguration, "actionConfiguration"

    # Represents information about a pipeline to a job worker.
    #
    # **Note:**
    #
    # Does not include `pipelineArn` and `pipelineExecutionId` for
    # ThirdParty jobs.
    member pipeline_context : AWS::CodePipeline::PipelineContext, "pipelineContext"

    # The name of the artifact that is worked on by the action, if any. This
    # name might be system-generated, such as "MyApp", or it might be
    # defined by the user when the action is created. The input artifact
    # name must match the name of an output artifact generated by an action
    # in an earlier action or stage of the pipeline.
    member input_artifacts : ::Array(AWS::CodePipeline::Artifact), "inputArtifacts"

    # The name of the artifact that is the result of the action, if any.
    # This name might be system-generated, such as "MyBuiltApp", or it might
    # be defined by the user when the action is created.
    member output_artifacts : ::Array(AWS::CodePipeline::Artifact), "outputArtifacts"

    # Represents an Amazon Web Services session credentials object. These
    # credentials are temporary credentials that are issued by Amazon Web
    # Services Secure Token Service (STS). They can be used to access input
    # and output artifacts in the S3 bucket used to store artifact for the
    # pipeline in CodePipeline.
    member artifact_credentials : AWS::CodePipeline::AWSSessionCredentials, "artifactCredentials"

    # A system-generated token, such as a CodeDeploy deployment ID, that a
    # job requires to continue the job asynchronously.
    member continuation_token : ::String, "continuationToken"

    # The encryption key used to encrypt and decrypt data in the artifact
    # store for the pipeline, such as an Amazon Web Services Key Management
    # Service (Amazon Web Services KMS) key. This is optional and might not
    # be present.
    member encryption_key : AWS::CodePipeline::EncryptionKey, "encryptionKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action_type_id="
      @action_type_id.inspect(io)
      io << ", action_configuration="
      @action_configuration.inspect(io)
      io << ", pipeline_context="
      @pipeline_context.inspect(io)
      io << ", input_artifacts="
      @input_artifacts.inspect(io)
      io << ", output_artifacts="
      @output_artifacts.inspect(io)
      io << ", artifact_credentials="
      io << "[REDACTED]"
      io << ", continuation_token="
      @continuation_token.inspect(io)
      io << ", encryption_key="
      @encryption_key.inspect(io)
      io << ">"
    end
  end

  # The details of a job sent in response to a `GetThirdPartyJobDetails`
  # request.
  class ThirdPartyJobDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier used to identify the job details in CodePipeline.
    member id : ::String, "id"

    # The data to be returned by the third party job worker.
    member data : AWS::CodePipeline::ThirdPartyJobData, "data"

    # A system-generated random number that CodePipeline uses to ensure that
    # the job is being worked on by only one job worker. Use this number in
    # an AcknowledgeThirdPartyJob request.
    member nonce : ::String, "nonce"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", data="
      io << "[REDACTED]"
      io << ", nonce="
      @nonce.inspect(io)
      io << ">"
    end
  end

  struct TooManyTagsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The tags limit for a resource has been exceeded.
  class TooManyTagsException < ServiceError
    cbor_error TooManyTagsExceptionPayload, message: message
  end

  # Represents information about the state of transitions between one stage
  # and another stage.
  class TransitionState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Whether the transition between stages is enabled (true) or disabled
    # (false).
    member enabled : ::Bool, "enabled", default: false

    # The ID of the user who last changed the transition state.
    member last_changed_by : ::String, "lastChangedBy"

    # The timestamp when the transition state was last changed.
    member last_changed_at : ::Time, "lastChangedAt", converter: AWS::JSON::EpochSecondsConverter

    # The user-specified reason why the transition between two stages of a
    # pipeline was disabled.
    member disabled_reason : ::String, "disabledReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::TriggerType, TriggerType,
    {CreatePipeline, "CreatePipeline", ""},
    {StartPipelineExecution, "StartPipelineExecution", ""},
    {PollForSourceChanges, "PollForSourceChanges", ""},
    {Webhook, "Webhook", ""},
    {CloudWatchEvent, "CloudWatchEvent", ""},
    {PutActionRevision, "PutActionRevision", ""},
    {Webhookv2, "WebhookV2", ""},
    {ManualRollback, "ManualRollback", ""},
    {AutomatedRollback, "AutomatedRollback", ""},
  )

  struct UnableToRollbackStageExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Unable to roll back the stage. The cause might be if the pipeline
  # version has changed since the target pipeline execution was deployed,
  # the stage is currently running, or an incorrect target pipeline
  # execution ID was provided.
  class UnableToRollbackStageException < ServiceError
    cbor_error UnableToRollbackStageExceptionPayload, message: message
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to remove tags from.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The list of keys for the tags to be removed from the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateActionTypeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The action type definition for the action type to be updated.
    member action_type : AWS::CodePipeline::ActionTypeDeclaration, "actionType", required: true

    define_shape_methods
  end

  # Represents the input of an `UpdatePipeline` action.
  class UpdatePipelineRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pipeline to be updated.
    member pipeline : AWS::CodePipeline::PipelineDeclaration, "pipeline", required: true

    define_shape_methods
  end

  # Represents the output of an `UpdatePipeline` action.
  class UpdatePipelineResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The structure of the updated pipeline.
    member pipeline : AWS::CodePipeline::PipelineDeclaration, "pipeline"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The message provided to the user in the event of an exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The validation was specified in an invalid format.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end

  # The authentication applied to incoming webhook trigger requests.
  class WebhookAuthConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The property used to configure acceptance of webhooks in an IP address
    # range. For IP, only the `AllowedIPRange` property must be set. This
    # property must be set to a valid CIDR range.
    member allowed_ip_range : ::String, "AllowedIPRange"

    # The property used to configure GitHub authentication. For GITHUB_HMAC,
    # only the `SecretToken` property must be set.
    #
    # **Important:**
    #
    # When creating CodePipeline webhooks, do not use your own credentials
    # or reuse the same secret token across multiple webhooks. For optimal
    # security, generate a unique secret token for each webhook you create.
    # The secret token is an arbitrary string that you provide, which GitHub
    # uses to compute and sign the webhook payloads sent to CodePipeline,
    # for protecting the integrity and authenticity of the webhook payloads.
    # Using your own credentials or reusing the same token across multiple
    # webhooks can lead to security vulnerabilities.
    #
    # **Note:**
    #
    # If a secret token was provided, it will be redacted in the response.
    member secret_token : ::String, "SecretToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodePipeline::WebhookAuthenticationType, WebhookAuthenticationType,
    {GithubHmac, "GITHUB_HMAC", ""},
    {Ip, "IP", ""},
    {Unauthenticated, "UNAUTHENTICATED", ""},
  )

  # Represents information about a webhook and its definition.
  class WebhookDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the webhook.
    member name : ::String, "name", required: true

    # **Required.**
    # The name of the pipeline you want to connect to the webhook.
    member target_pipeline : ::String, "targetPipeline", required: true

    # **Required.**
    # The name of the action in a pipeline you want to connect to the
    # webhook. The action must be from the source (first) stage of the
    # pipeline.
    member target_action : ::String, "targetAction", required: true

    # **Required.**
    # A list of rules applied to the body/payload sent in the POST request
    # to a webhook URL. All defined rules must pass for the request to be
    # accepted and the pipeline started.
    member filters : ::Array(AWS::CodePipeline::WebhookFilterRule), "filters", required: true

    # **Required.**
    # Supported options are GITHUB_HMAC, IP, and UNAUTHENTICATED.
    #
    # **Important:**
    #
    # When creating CodePipeline webhooks, do not use your own credentials
    # or reuse the same secret token across multiple webhooks. For optimal
    # security, generate a unique secret token for each webhook you create.
    # The secret token is an arbitrary string that you provide, which GitHub
    # uses to compute and sign the webhook payloads sent to CodePipeline,
    # for protecting the integrity and authenticity of the webhook payloads.
    # Using your own credentials or reusing the same token across multiple
    # webhooks can lead to security vulnerabilities.
    #
    # **Note:**
    #
    # If a secret token was provided, it will be redacted in the response.
    #
    # - For information about the authentication scheme implemented by
    #   GITHUB_HMAC, see [Securing your
    #   webhooks](https://developer.github.com/webhooks/securing/) on the
    #   GitHub Developer website.
    # - IP rejects webhooks trigger requests unless they originate from an
    #   IP address in the IP range whitelisted in the authentication
    #   configuration.
    # - UNAUTHENTICATED accepts all webhook trigger requests regardless of
    #   origin.
    member authentication : (AWS::CodePipeline::WebhookAuthenticationType | ::String), "authentication", converter: AWS::CodePipeline::Converters::WebhookAuthenticationType, required: true

    # **Required.**
    # Properties that configure the authentication applied to incoming
    # webhook trigger requests. The required properties depend on the
    # authentication type. For GITHUB_HMAC, only the `SecretToken`property
    # must be set. For IP, only the `AllowedIPRange`property must be set to
    # a valid CIDR range. For UNAUTHENTICATED, no properties can be set.
    member authentication_configuration : AWS::CodePipeline::WebhookAuthConfiguration, "authenticationConfiguration", required: true

    define_shape_methods
  end

  # The event criteria that specify when a webhook notification is sent to
  # your URL.
  class WebhookFilterRule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A JsonPath expression that is applied to the body/payload of the
    # webhook. The value selected by the JsonPath expression must match the
    # value specified in the `MatchEquals` field. Otherwise, the request is
    # ignored. For more information, see [Java JsonPath
    # implementation](https://github.com/json-path/JsonPath) in GitHub.
    member json_path : ::String, "jsonPath", required: true

    # The value selected by the `JsonPath` expression must match what is
    # supplied in the `MatchEquals` field. Otherwise, the request is
    # ignored. Properties from the target action configuration can be
    # included as placeholders in this value by surrounding the action
    # configuration key with curly brackets. For example, if the value
    # supplied here is "refs/heads/{Branch}" and the target action has an
    # action configuration property called "Branch" with a value of "main",
    # the `MatchEquals` value is evaluated as "refs/heads/main". For a list
    # of action configuration properties for built-in action types, see
    # [Pipeline Structure Reference Action
    # Requirements](https://docs.aws.amazon.com/codepipeline/latest/userguide/reference-pipeline-structure.html#action-requirements).
    member match_equals : ::String, "matchEquals"

    define_shape_methods
  end

  struct WebhookNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The specified webhook was entered in an invalid format or cannot be
  # found.
  class WebhookNotFoundException < ServiceError
    cbor_error WebhookNotFoundExceptionPayload
  end
end
