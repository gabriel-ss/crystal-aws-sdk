require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MigrationHubOrchestrator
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

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when an attempt to update or delete a resource
  # would cause an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateMigrationWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the migration workflow.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the template.
    member template_id : ::String, "templateId", required: true

    # **Required.**
    # The input parameters required to create a migration workflow.
    member input_parameters : ::Hash(::String, AWS::MigrationHubOrchestrator::StepInput::Type), "inputParameters", converter: AWS::MigrationHubOrchestrator::StepInput::JSONHashValueConverter, required: true

    # The description of the migration workflow.
    member description : ::String, "description"

    # The configuration ID of the application configured in Application
    # Discovery Service.
    member application_configuration_id : ::String, "applicationConfigurationId"

    # The servers on which a step will be run.
    member step_targets : ::Array(::String), "stepTargets"

    # The tags to add on a migration workflow.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", template_id="
      @template_id.inspect(io)
      io << ", input_parameters="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", application_configuration_id="
      @application_configuration_id.inspect(io)
      io << ", step_targets="
      @step_targets.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateMigrationWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the migration workflow.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the migration workflow.
    member arn : ::String, "arn"

    # The name of the migration workflow.
    member name : ::String, "name"

    # The description of the migration workflow.
    member description : ::String, "description"

    # The ID of the template.
    member template_id : ::String, "templateId"

    # The configuration ID of the application configured in Application
    # Discovery Service.
    member ads_application_configuration_id : ::String, "adsApplicationConfigurationId"

    # The inputs for creating a migration workflow.
    member workflow_inputs : ::Hash(::String, AWS::MigrationHubOrchestrator::StepInput::Type), "workflowInputs", converter: AWS::MigrationHubOrchestrator::StepInput::JSONHashValueConverter

    # The servers on which a step will be run.
    member step_targets : ::Array(::String), "stepTargets"

    # The status of the migration workflow.
    member status : (AWS::MigrationHubOrchestrator::MigrationWorkflowStatusEnum | ::String), "status", converter: AWS::MigrationHubOrchestrator::Converters::MigrationWorkflowStatusEnum

    # The time at which the migration workflow was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The tags to add on a migration workflow.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", template_id="
      @template_id.inspect(io)
      io << ", ads_application_configuration_id="
      @ads_application_configuration_id.inspect(io)
      io << ", workflow_inputs="
      io << "[REDACTED]"
      io << ", step_targets="
      @step_targets.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the migration workflow template.
    member template_name : ::String, "templateName", required: true

    # A description of the migration workflow template.
    member template_description : ::String, "templateDescription"

    # **Required.**
    # The source of the migration workflow template.
    member template_source : AWS::MigrationHubOrchestrator::TemplateSource::Type, "templateSource", converter: AWS::MigrationHubOrchestrator::TemplateSource, required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. For more information, see
    # [Idempotency](https://smithy.io/2.0/spec/behavior-traits.html#idempotencytoken-trait)
    # in the Smithy documentation.
    member client_token : ::String, "clientToken"

    # The tags to add to the migration workflow template.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the migration workflow template.
    member template_id : ::String, "templateId"

    # The Amazon Resource Name (ARN) of the migration workflow template. The
    # format for an Migration Hub Orchestrator template ARN is
    # `arn:aws:migrationhub-orchestrator:region:account:template/template-abcd1234`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # in the *AWS General Reference*.
    member template_arn : ::String, "templateArn"

    # The tags added to the migration workflow template.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateWorkflowStepGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the migration workflow that will contain the step group.
    member workflow_id : ::String, "workflowId", required: true

    # **Required.**
    # The name of the step group.
    member name : ::String, "name", required: true

    # The description of the step group.
    member description : ::String, "description"

    # The next step group.
    member next_ : ::Array(::String), "next"

    # The previous step group.
    member previous : ::Array(::String), "previous"

    define_shape_methods
  end

  class CreateWorkflowStepGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the migration workflow that contains the step group.
    member workflow_id : ::String, "workflowId"

    # The name of the step group.
    member name : ::String, "name"

    # The ID of the step group.
    member id : ::String, "id"

    # The description of the step group.
    member description : ::String, "description"

    # List of AWS services utilized in a migration workflow.
    member tools : ::Array(AWS::MigrationHubOrchestrator::Tool), "tools"

    # The next step group.
    member next_ : ::Array(::String), "next"

    # The previous step group.
    member previous : ::Array(::String), "previous"

    # The time at which the step group is created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateWorkflowStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the step.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the step group.
    member step_group_id : ::String, "stepGroupId", required: true

    # **Required.**
    # The ID of the migration workflow.
    member workflow_id : ::String, "workflowId", required: true

    # **Required.**
    # The action type of the step. You must run and update the status of a
    # manual step for the workflow to continue after the completion of the
    # step.
    member step_action_type : (AWS::MigrationHubOrchestrator::StepActionType | ::String), "stepActionType", converter: AWS::MigrationHubOrchestrator::Converters::StepActionType, required: true

    # The description of the step.
    member description : ::String, "description"

    # The custom script to run tests on source or target environments.
    member workflow_step_automation_configuration : AWS::MigrationHubOrchestrator::WorkflowStepAutomationConfiguration, "workflowStepAutomationConfiguration"

    # The servers on which a step will be run.
    member step_target : ::Array(::String), "stepTarget"

    # The key value pairs added for the expected output.
    member outputs : ::Array(AWS::MigrationHubOrchestrator::WorkflowStepOutput), "outputs"

    # The previous step.
    member previous : ::Array(::String), "previous"

    # The next step.
    member next_ : ::Array(::String), "next"

    define_shape_methods
  end

  class CreateWorkflowStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the step.
    member id : ::String, "id"

    # The ID of the step group.
    member step_group_id : ::String, "stepGroupId"

    # The ID of the migration workflow.
    member workflow_id : ::String, "workflowId"

    # The name of the step.
    member name : ::String, "name"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubOrchestrator::DataType, DataType,
    {String, "STRING", ""},
    {Integer, "INTEGER", ""},
    {Stringlist, "STRINGLIST", ""},
    {Stringmap, "STRINGMAP", ""},
  )

  class DeleteMigrationWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the migration workflow you want to delete.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteMigrationWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the migration workflow.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the migration workflow.
    member arn : ::String, "arn"

    # The status of the migration workflow.
    member status : (AWS::MigrationHubOrchestrator::MigrationWorkflowStatusEnum | ::String), "status", converter: AWS::MigrationHubOrchestrator::Converters::MigrationWorkflowStatusEnum

    define_shape_methods
  end

  class DeleteTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the request to delete a migration workflow template.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteWorkflowStepGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the migration workflow.
    member workflow_id : ::String, "workflowId", ignore_serialize: true, required: true, http: {location: :query, wire: "workflowId"}

    # **Required.**
    # The ID of the step group you want to delete.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteWorkflowStepGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteWorkflowStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the step you want to delete.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The ID of the step group that contains the step you want to delete.
    member step_group_id : ::String, "stepGroupId", ignore_serialize: true, required: true, http: {location: :query, wire: "stepGroupId"}

    # **Required.**
    # The ID of the migration workflow.
    member workflow_id : ::String, "workflowId", ignore_serialize: true, required: true, http: {location: :query, wire: "workflowId"}

    define_shape_methods
  end

  class DeleteWorkflowStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetMigrationWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the migration workflow.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetMigrationWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the migration workflow.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the migration workflow.
    member arn : ::String, "arn"

    # The name of the migration workflow.
    member name : ::String, "name"

    # The description of the migration workflow.
    member description : ::String, "description"

    # The ID of the template.
    member template_id : ::String, "templateId"

    # The configuration ID of the application configured in Application
    # Discovery Service.
    member ads_application_configuration_id : ::String, "adsApplicationConfigurationId"

    # The name of the application configured in Application Discovery
    # Service.
    member ads_application_name : ::String, "adsApplicationName"

    # The status of the migration workflow.
    member status : (AWS::MigrationHubOrchestrator::MigrationWorkflowStatusEnum | ::String), "status", converter: AWS::MigrationHubOrchestrator::Converters::MigrationWorkflowStatusEnum

    # The status message of the migration workflow.
    member status_message : ::String, "statusMessage"

    # The time at which the migration workflow was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the migration workflow was last started.
    member last_start_time : ::Time, "lastStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the migration workflow was last stopped.
    member last_stop_time : ::Time, "lastStopTime", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the migration workflow was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the migration workflow ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # List of AWS services utilized in a migration workflow.
    member tools : ::Array(AWS::MigrationHubOrchestrator::Tool), "tools"

    # The total number of steps in the migration workflow.
    member total_steps : ::Int32, "totalSteps"

    # Get a list of completed steps in the migration workflow.
    member completed_steps : ::Int32, "completedSteps"

    # The inputs required for creating the migration workflow.
    member workflow_inputs : ::Hash(::String, AWS::MigrationHubOrchestrator::StepInput::Type), "workflowInputs", converter: AWS::MigrationHubOrchestrator::StepInput::JSONHashValueConverter

    # The tags added to the migration workflow.
    member tags : ::Hash(::String, ::String), "tags"

    # The Amazon S3 bucket where the migration logs are stored.
    member workflow_bucket : ::String, "workflowBucket"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", template_id="
      @template_id.inspect(io)
      io << ", ads_application_configuration_id="
      @ads_application_configuration_id.inspect(io)
      io << ", ads_application_name="
      @ads_application_name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_start_time="
      @last_start_time.inspect(io)
      io << ", last_stop_time="
      @last_stop_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", tools="
      @tools.inspect(io)
      io << ", total_steps="
      @total_steps.inspect(io)
      io << ", completed_steps="
      @completed_steps.inspect(io)
      io << ", workflow_inputs="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", workflow_bucket="
      @workflow_bucket.inspect(io)
      io << ">"
    end
  end

  class GetMigrationWorkflowTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the template.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetMigrationWorkflowTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the template.
    member id : ::String, "id"

    # >The Amazon Resource Name (ARN) of the migration workflow template.
    # The format for an Migration Hub Orchestrator template ARN is
    # `arn:aws:migrationhub-orchestrator:region:account:template/template-abcd1234`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # in the *AWS General Reference*.
    member template_arn : ::String, "templateArn"

    # The name of the template.
    member name : ::String, "name"

    # The time at which the template was last created.
    member description : ::String, "description"

    # The inputs provided for the creation of the migration workflow.
    member inputs : ::Array(AWS::MigrationHubOrchestrator::TemplateInput), "inputs"

    # List of AWS services utilized in a migration workflow.
    member tools : ::Array(AWS::MigrationHubOrchestrator::Tool), "tools"

    # The time at which the template was last created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The owner of the migration workflow template.
    member owner : ::String, "owner"

    # The status of the template.
    member status : (AWS::MigrationHubOrchestrator::TemplateStatus | ::String), "status", converter: AWS::MigrationHubOrchestrator::Converters::TemplateStatus

    # The status message of retrieving migration workflow templates.
    member status_message : ::String, "statusMessage"

    # The class of the migration workflow template. The available template
    # classes are:
    #
    # - A2C
    # - MGN
    # - SAP_MULTI
    # - SQL_EC2
    # - SQL_RDS
    # - VMIE
    member template_class : ::String, "templateClass"

    # The tags added to the migration workflow template.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetTemplateStepGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the template.
    member template_id : ::String, "templateId", ignore_serialize: true, required: true, http: {location: :label, wire: "templateId"}

    # **Required.**
    # The ID of the step group.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetTemplateStepGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the template.
    member template_id : ::String, "templateId"

    # The ID of the step group.
    member id : ::String, "id"

    # The name of the step group.
    member name : ::String, "name"

    # The description of the step group.
    member description : ::String, "description"

    # The status of the step group.
    member status : (AWS::MigrationHubOrchestrator::StepGroupStatus | ::String), "status", converter: AWS::MigrationHubOrchestrator::Converters::StepGroupStatus

    # The time at which the step group was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the step group was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # List of AWS services utilized in a migration workflow.
    member tools : ::Array(AWS::MigrationHubOrchestrator::Tool), "tools"

    # The previous step group.
    member previous : ::Array(::String), "previous"

    # The next step group.
    member next_ : ::Array(::String), "next"

    define_shape_methods
  end

  class GetTemplateStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the step.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The ID of the template.
    member template_id : ::String, "templateId", ignore_serialize: true, required: true, http: {location: :query, wire: "templateId"}

    # **Required.**
    # The ID of the step group.
    member step_group_id : ::String, "stepGroupId", ignore_serialize: true, required: true, http: {location: :query, wire: "stepGroupId"}

    define_shape_methods
  end

  class GetTemplateStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the step.
    member id : ::String, "id"

    # The ID of the step group.
    member step_group_id : ::String, "stepGroupId"

    # The ID of the template.
    member template_id : ::String, "templateId"

    # The name of the step.
    member name : ::String, "name"

    # The description of the step.
    member description : ::String, "description"

    # The action type of the step. You must run and update the status of a
    # manual step for the workflow to continue after the completion of the
    # step.
    member step_action_type : (AWS::MigrationHubOrchestrator::StepActionType | ::String), "stepActionType", converter: AWS::MigrationHubOrchestrator::Converters::StepActionType

    # The time at which the step was created.
    member creation_time : ::String, "creationTime"

    # The previous step.
    member previous : ::Array(::String), "previous"

    # The next step.
    member next_ : ::Array(::String), "next"

    # The outputs of the step.
    member outputs : ::Array(AWS::MigrationHubOrchestrator::StepOutput), "outputs"

    # The custom script to run tests on source or target environments.
    member step_automation_configuration : AWS::MigrationHubOrchestrator::StepAutomationConfiguration, "stepAutomationConfiguration"

    define_shape_methods
  end

  class GetWorkflowStepGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the step group.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The ID of the migration workflow.
    member workflow_id : ::String, "workflowId", ignore_serialize: true, required: true, http: {location: :query, wire: "workflowId"}

    define_shape_methods
  end

  class GetWorkflowStepGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the step group.
    member id : ::String, "id"

    # The ID of the migration workflow.
    member workflow_id : ::String, "workflowId"

    # The name of the step group.
    member name : ::String, "name"

    # The description of the step group.
    member description : ::String, "description"

    # The status of the step group.
    member status : (AWS::MigrationHubOrchestrator::StepGroupStatus | ::String), "status", converter: AWS::MigrationHubOrchestrator::Converters::StepGroupStatus

    # The owner of the step group.
    member owner : (AWS::MigrationHubOrchestrator::Owner | ::String), "owner", converter: AWS::MigrationHubOrchestrator::Converters::Owner

    # The time at which the step group was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the step group was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the step group ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # List of AWS services utilized in a migration workflow.
    member tools : ::Array(AWS::MigrationHubOrchestrator::Tool), "tools"

    # The previous step group.
    member previous : ::Array(::String), "previous"

    # The next step group.
    member next_ : ::Array(::String), "next"

    define_shape_methods
  end

  class GetWorkflowStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the migration workflow.
    member workflow_id : ::String, "workflowId", ignore_serialize: true, required: true, http: {location: :query, wire: "workflowId"}

    # **Required.**
    # The ID of the step group.
    member step_group_id : ::String, "stepGroupId", ignore_serialize: true, required: true, http: {location: :query, wire: "stepGroupId"}

    # **Required.**
    # The ID of the step.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetWorkflowStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the step.
    member name : ::String, "name"

    # The ID of the step group.
    member step_group_id : ::String, "stepGroupId"

    # The ID of the migration workflow.
    member workflow_id : ::String, "workflowId"

    # The ID of the step.
    member step_id : ::String, "stepId"

    # The description of the step.
    member description : ::String, "description"

    # The action type of the step. You must run and update the status of a
    # manual step for the workflow to continue after the completion of the
    # step.
    member step_action_type : (AWS::MigrationHubOrchestrator::StepActionType | ::String), "stepActionType", converter: AWS::MigrationHubOrchestrator::Converters::StepActionType

    # The owner of the step.
    member owner : (AWS::MigrationHubOrchestrator::Owner | ::String), "owner", converter: AWS::MigrationHubOrchestrator::Converters::Owner

    # The custom script to run tests on source or target environments.
    member workflow_step_automation_configuration : AWS::MigrationHubOrchestrator::WorkflowStepAutomationConfiguration, "workflowStepAutomationConfiguration"

    # The servers on which a step will be run.
    member step_target : ::Array(::String), "stepTarget"

    # The outputs of the step.
    member outputs : ::Array(AWS::MigrationHubOrchestrator::WorkflowStepOutput), "outputs"

    # The previous step.
    member previous : ::Array(::String), "previous"

    # The next step.
    member next_ : ::Array(::String), "next"

    # The status of the step.
    member status : (AWS::MigrationHubOrchestrator::StepStatus | ::String), "status", converter: AWS::MigrationHubOrchestrator::Converters::StepStatus

    # The status message of the migration workflow.
    member status_message : ::String, "statusMessage"

    # The output location of the script.
    member script_output_location : ::String, "scriptOutputLocation"

    # The time at which the step was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the workflow was last started.
    member last_start_time : ::Time, "lastStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the step ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The number of servers that have been migrated.
    member no_of_srv_completed : ::Int32, "noOfSrvCompleted"

    # The number of servers that have failed to migrate.
    member no_of_srv_failed : ::Int32, "noOfSrvFailed"

    # The total number of servers that have been migrated.
    member total_no_of_srv : ::Int32, "totalNoOfSrv"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An internal error has occurred.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListMigrationWorkflowTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results that can be returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The name of the template.
    member name : ::String, "name", ignore_serialize: true, http: {location: :query, wire: "name"}

    define_shape_methods
  end

  class ListMigrationWorkflowTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summary of the template.
    member template_summary : ::Array(AWS::MigrationHubOrchestrator::TemplateSummary), "templateSummary", required: true

    # The pagination token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMigrationWorkflowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results that can be returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The ID of the template.
    member template_id : ::String, "templateId", ignore_serialize: true, http: {location: :query, wire: "templateId"}

    # The name of the application configured in Application Discovery
    # Service.
    member ads_application_configuration_name : ::String, "adsApplicationConfigurationName", ignore_serialize: true, http: {location: :query, wire: "adsApplicationConfigurationName"}

    # The status of the migration workflow.
    member status : (AWS::MigrationHubOrchestrator::MigrationWorkflowStatusEnum | ::String), "status", converter: AWS::MigrationHubOrchestrator::Converters::MigrationWorkflowStatusEnum, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The name of the migration workflow.
    member name : ::String, "name", ignore_serialize: true, http: {location: :query, wire: "name"}

    define_shape_methods
  end

  class ListMigrationWorkflowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summary of the migration workflow.
    member migration_workflow_summary : ::Array(AWS::MigrationHubOrchestrator::MigrationWorkflowSummary), "migrationWorkflowSummary", required: true

    # The pagination token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPluginsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of plugins that can be returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListPluginsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token.
    member next_token : ::String, "nextToken"

    # Migration Hub Orchestrator plugins.
    member plugins : ::Array(AWS::MigrationHubOrchestrator::PluginSummary), "plugins"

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

    # The tags added to a resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListTemplateStepGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the template.
    member template_id : ::String, "templateId", ignore_serialize: true, required: true, http: {location: :label, wire: "templateId"}

    # The maximum number of results that can be returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTemplateStepGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summary of the step group in the template.
    member template_step_group_summary : ::Array(AWS::MigrationHubOrchestrator::TemplateStepGroupSummary), "templateStepGroupSummary", required: true

    # The pagination token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTemplateStepsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the template.
    member template_id : ::String, "templateId", ignore_serialize: true, required: true, http: {location: :query, wire: "templateId"}

    # **Required.**
    # The ID of the step group.
    member step_group_id : ::String, "stepGroupId", ignore_serialize: true, required: true, http: {location: :query, wire: "stepGroupId"}

    # The maximum number of results that can be returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTemplateStepsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token.
    member next_token : ::String, "nextToken"

    # The list of summaries of steps in a template.
    member template_step_summary_list : ::Array(AWS::MigrationHubOrchestrator::TemplateStepSummary), "templateStepSummaryList"

    define_shape_methods
  end

  class ListWorkflowStepGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the migration workflow.
    member workflow_id : ::String, "workflowId", ignore_serialize: true, required: true, http: {location: :query, wire: "workflowId"}

    # The pagination token.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that can be returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListWorkflowStepGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summary of step groups in a migration workflow.
    member workflow_step_groups_summary : ::Array(AWS::MigrationHubOrchestrator::WorkflowStepGroupSummary), "workflowStepGroupsSummary", required: true

    # The pagination token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkflowStepsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the migration workflow.
    member workflow_id : ::String, "workflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowId"}

    # **Required.**
    # The ID of the step group.
    member step_group_id : ::String, "stepGroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "stepGroupId"}

    # The pagination token.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that can be returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListWorkflowStepsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summary of steps in a migration workflow.
    member workflow_steps_summary : ::Array(AWS::MigrationHubOrchestrator::WorkflowStepSummary), "workflowStepsSummary", required: true

    # The pagination token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubOrchestrator::MigrationWorkflowStatusEnum, MigrationWorkflowStatusEnum,
    {Creating, "CREATING", ""},
    {NotStarted, "NOT_STARTED", ""},
    {CreationFailed, "CREATION_FAILED", ""},
    {Starting, "STARTING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {WorkflowFailed, "WORKFLOW_FAILED", ""},
    {Paused, "PAUSED", ""},
    {Pausing, "PAUSING", ""},
    {PausingFailed, "PAUSING_FAILED", ""},
    {UserAttentionRequired, "USER_ATTENTION_REQUIRED", ""},
    {Deleting, "DELETING", ""},
    {DeletionFailed, "DELETION_FAILED", ""},
    {Deleted, "DELETED", ""},
    {Completed, "COMPLETED", ""},
  )

  # The summary of a migration workflow.
  class MigrationWorkflowSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the migration workflow.
    member id : ::String, "id"

    # The name of the migration workflow.
    member name : ::String, "name"

    # The ID of the template.
    member template_id : ::String, "templateId"

    # The name of the application configured in Application Discovery
    # Service.
    member ads_application_configuration_name : ::String, "adsApplicationConfigurationName"

    # The status of the migration workflow.
    member status : (AWS::MigrationHubOrchestrator::MigrationWorkflowStatusEnum | ::String), "status", converter: AWS::MigrationHubOrchestrator::Converters::MigrationWorkflowStatusEnum

    # The time at which the migration workflow was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the migration workflow ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The status message of the migration workflow.
    member status_message : ::String, "statusMessage"

    # The steps completed in the migration workflow.
    member completed_steps : ::Int32, "completedSteps"

    # All the steps in a migration workflow.
    member total_steps : ::Int32, "totalSteps"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubOrchestrator::Owner, Owner,
    {AwsManaged, "AWS_MANAGED", ""},
    {Custom, "CUSTOM", ""},
  )

  # Command to be run on a particular operating system.
  class PlatformCommand
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Command for Linux.
    member linux : ::String, "linux"

    # Command for Windows.
    member windows : ::String, "windows"

    define_shape_methods
  end

  # The script location for a particular operating system.
  class PlatformScriptKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The script location for Linux.
    member linux : ::String, "linux"

    # The script location for Windows.
    member windows : ::String, "windows"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubOrchestrator::PluginHealth, PluginHealth,
    {PluginHealthy, "HEALTHY", ""},
    {PluginUnhealthy, "UNHEALTHY", ""},
  )

  # The summary of the Migration Hub Orchestrator plugin.
  class PluginSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the plugin.
    member plugin_id : ::String, "pluginId"

    # The name of the host.
    member hostname : ::String, "hostname"

    # The status of the plugin.
    member status : (AWS::MigrationHubOrchestrator::PluginHealth | ::String), "status", converter: AWS::MigrationHubOrchestrator::Converters::PluginHealth

    # The IP address at which the plugin is located.
    member ip_address : ::String, "ipAddress"

    # The version of the plugin.
    member version : ::String, "version"

    # The time at which the plugin was registered.
    member registered_time : ::String, "registeredTime"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The resource is not available.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  class RetryWorkflowStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the migration workflow.
    member workflow_id : ::String, "workflowId", ignore_serialize: true, required: true, http: {location: :query, wire: "workflowId"}

    # **Required.**
    # The ID of the step group.
    member step_group_id : ::String, "stepGroupId", ignore_serialize: true, required: true, http: {location: :query, wire: "stepGroupId"}

    # **Required.**
    # The ID of the step.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class RetryWorkflowStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the step group.
    member step_group_id : ::String, "stepGroupId"

    # The ID of the migration workflow.
    member workflow_id : ::String, "workflowId"

    # The ID of the step.
    member id : ::String, "id"

    # The status of the step.
    member status : (AWS::MigrationHubOrchestrator::StepStatus | ::String), "status", converter: AWS::MigrationHubOrchestrator::Converters::StepStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubOrchestrator::RunEnvironment, RunEnvironment,
    {Aws, "AWS", ""},
    {Onpremise, "ONPREMISE", ""},
  )

  class StartMigrationWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the migration workflow.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class StartMigrationWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the migration workflow.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the migration workflow.
    member arn : ::String, "arn"

    # The status of the migration workflow.
    member status : (AWS::MigrationHubOrchestrator::MigrationWorkflowStatusEnum | ::String), "status", converter: AWS::MigrationHubOrchestrator::Converters::MigrationWorkflowStatusEnum

    # The status message of the migration workflow.
    member status_message : ::String, "statusMessage"

    # The time at which the migration workflow was last started.
    member last_start_time : ::Time, "lastStartTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubOrchestrator::StepActionType, StepActionType,
    {Manual, "MANUAL", ""},
    {Automated, "AUTOMATED", ""},
  )

  # The custom script to run tests on source or target environments.
  class StepAutomationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon S3 bucket where the script is located.
    member script_location_s3_bucket : ::String, "scriptLocationS3Bucket"

    # The Amazon S3 key for the script location.
    member script_location_s3_key : AWS::MigrationHubOrchestrator::PlatformScriptKey, "scriptLocationS3Key"

    # The command to run the script.
    member command : AWS::MigrationHubOrchestrator::PlatformCommand, "command"

    # The source or target environment.
    member run_environment : (AWS::MigrationHubOrchestrator::RunEnvironment | ::String), "runEnvironment", converter: AWS::MigrationHubOrchestrator::Converters::RunEnvironment

    # The servers on which to run the script.
    member target_type : (AWS::MigrationHubOrchestrator::TargetType | ::String), "targetType", converter: AWS::MigrationHubOrchestrator::Converters::TargetType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubOrchestrator::StepGroupStatus, StepGroupStatus,
    {AwaitingDependencies, "AWAITING_DEPENDENCIES", ""},
    {Ready, "READY", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Paused, "PAUSED", ""},
    {Pausing, "PAUSING", ""},
    {UserAttentionRequired, "USER_ATTENTION_REQUIRED", ""},
  )

  # A map of key value pairs that is generated when you create a migration
  # workflow. The key value pairs will differ based on your selection of the
  # template.
  module StepInput
    module Readers
      define_variant_readers(
        {as_integer_value, Variants::IntegerValue, ::Int32},
        {as_string_value, Variants::StringValue, ::String},
        {as_list_of_strings_value, Variants::ListOfStringsValue, ::Array(::String)},
        {as_map_of_string_value, Variants::MapOfStringValue, ::Hash(::String, ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The value of the integer.
      class IntegerValue
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_integer_value, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # String value.
      class StringValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # List of string values.
      class ListOfStringsValue
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_list_of_strings_value, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Map of string values.
      class MapOfStringValue
        getter value : ::Hash(::String, ::String)

        def initialize(@value : ::Hash(::String, ::String))
        end

        include Readers
        override_variant_reader(as_map_of_string_value, ::Hash(::String, ::String))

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

    alias Type = Variants::IntegerValue | Variants::StringValue | Variants::ListOfStringsValue | Variants::MapOfStringValue | Unknown

    define_variant_factories(
      {integer_value, IntegerValue, ::Int32},
      {string_value, StringValue, ::String},
      {list_of_strings_value, ListOfStringsValue, ::Array(::String)},
      {map_of_string_value, MapOfStringValue, ::Hash(::String, ::String)},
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
                 when "integerValue"       then Variants::IntegerValue.new(pull)
                 when "stringValue"        then Variants::StringValue.new(pull)
                 when "listOfStringsValue" then Variants::ListOfStringsValue.new(pull)
                 when "mapOfStringValue"   then Variants::MapOfStringValue.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "StepInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "StepInput",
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
              in Variants::IntegerValue       then "integerValue"
              in Variants::StringValue        then "stringValue"
              in Variants::ListOfStringsValue then "listOfStringsValue"
              in Variants::MapOfStringValue   then "mapOfStringValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MigrationHubOrchestrator::StepInput::Unknown"))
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
        pull.read_array { arr << ::AWS::MigrationHubOrchestrator::StepInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MigrationHubOrchestrator::StepInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MigrationHubOrchestrator::StepInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MigrationHubOrchestrator::StepInput.to_json(__v, json) } }
        end
      end
    end
  end

  # The output of the step.
  class StepOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the step.
    member name : ::String, "name"

    # The data type of the step output.
    member data_type : (AWS::MigrationHubOrchestrator::DataType | ::String), "dataType", converter: AWS::MigrationHubOrchestrator::Converters::DataType

    # Determine if an output is required from a step.
    member required : ::Bool, "required"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubOrchestrator::StepStatus, StepStatus,
    {AwaitingDependencies, "AWAITING_DEPENDENCIES", ""},
    {Skipped, "SKIPPED", ""},
    {Ready, "READY", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Paused, "PAUSED", ""},
    {UserAttentionRequired, "USER_ATTENTION_REQUIRED", ""},
  )

  class StopMigrationWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the migration workflow.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class StopMigrationWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the migration workflow.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the migration workflow.
    member arn : ::String, "arn"

    # The status of the migration workflow.
    member status : (AWS::MigrationHubOrchestrator::MigrationWorkflowStatusEnum | ::String), "status", converter: AWS::MigrationHubOrchestrator::Converters::MigrationWorkflowStatusEnum

    # The status message of the migration workflow.
    member status_message : ::String, "statusMessage"

    # The time at which the migration workflow was stopped.
    member last_stop_time : ::Time, "lastStopTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to which you want to
    # add tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A collection of labels, in the form of key:value pairs, that apply to
    # this resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubOrchestrator::TargetType, TargetType,
    {Single, "SINGLE", ""},
    {All, "ALL", ""},
    {None, "NONE", ""},
  )

  # The input parameters of a template.
  class TemplateInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the template.
    member input_name : ::String, "inputName"

    # The data type of the template input.
    member data_type : (AWS::MigrationHubOrchestrator::DataType | ::String), "dataType", converter: AWS::MigrationHubOrchestrator::Converters::DataType

    # Determine if an input is required from the template.
    member required : ::Bool, "required"

    define_shape_methods
  end

  # The migration workflow template used as the source for the new template.
  module TemplateSource
    module Readers
      define_variant_readers(
        {as_workflow_id, Variants::WorkflowId, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The ID of the workflow from the source migration workflow template.
      class WorkflowId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_workflow_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::WorkflowId | Unknown

    define_variant_factories(
      {workflow_id, WorkflowId, ::String},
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
                 when "workflowId" then Variants::WorkflowId.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TemplateSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TemplateSource",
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
              in Variants::WorkflowId then "workflowId"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MigrationHubOrchestrator::TemplateSource::Unknown"))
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
        pull.read_array { arr << ::AWS::MigrationHubOrchestrator::TemplateSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MigrationHubOrchestrator::TemplateSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MigrationHubOrchestrator::TemplateSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MigrationHubOrchestrator::TemplateSource.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MigrationHubOrchestrator::TemplateStatus, TemplateStatus,
    {Created, "CREATED", ""},
    {Ready, "READY", ""},
    {PendingCreation, "PENDING_CREATION", ""},
    {Creating, "CREATING", ""},
    {CreationFailed, "CREATION_FAILED", ""},
  )

  # The summary of the step group in the template.
  class TemplateStepGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the step group.
    member id : ::String, "id"

    # The name of the step group.
    member name : ::String, "name"

    # The previous step group.
    member previous : ::Array(::String), "previous"

    # The next step group.
    member next_ : ::Array(::String), "next"

    define_shape_methods
  end

  # The summary of the step.
  class TemplateStepSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the step.
    member id : ::String, "id"

    # The ID of the step group.
    member step_group_id : ::String, "stepGroupId"

    # The ID of the template.
    member template_id : ::String, "templateId"

    # The name of the step.
    member name : ::String, "name"

    # The action type of the step. You must run and update the status of a
    # manual step for the workflow to continue after the completion of the
    # step.
    member step_action_type : (AWS::MigrationHubOrchestrator::StepActionType | ::String), "stepActionType", converter: AWS::MigrationHubOrchestrator::Converters::StepActionType

    # The servers on which to run the script.
    member target_type : (AWS::MigrationHubOrchestrator::TargetType | ::String), "targetType", converter: AWS::MigrationHubOrchestrator::Converters::TargetType

    # The owner of the step.
    member owner : (AWS::MigrationHubOrchestrator::Owner | ::String), "owner", converter: AWS::MigrationHubOrchestrator::Converters::Owner

    # The previous step.
    member previous : ::Array(::String), "previous"

    # The next step.
    member next_ : ::Array(::String), "next"

    define_shape_methods
  end

  # The summary of the template.
  class TemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the template.
    member id : ::String, "id"

    # The name of the template.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the template.
    member arn : ::String, "arn"

    # The description of the template.
    member description : ::String, "description"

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

  # List of AWS services utilized in a migration workflow.
  class Tool
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of an AWS service.
    member name : ::String, "name"

    # The URL of an AWS service.
    member url : ::String, "url"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource from which you want to
    # remove tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # One or more tag keys. Specify only the tag keys, not the tag values.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMigrationWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the migration workflow.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The name of the migration workflow.
    member name : ::String, "name"

    # The description of the migration workflow.
    member description : ::String, "description"

    # The input parameters required to update a migration workflow.
    member input_parameters : ::Hash(::String, AWS::MigrationHubOrchestrator::StepInput::Type), "inputParameters", converter: AWS::MigrationHubOrchestrator::StepInput::JSONHashValueConverter

    # The servers on which a step will be run.
    member step_targets : ::Array(::String), "stepTargets"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", input_parameters="
      io << "[REDACTED]"
      io << ", step_targets="
      @step_targets.inspect(io)
      io << ">"
    end
  end

  class UpdateMigrationWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the migration workflow.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the migration workflow.
    member arn : ::String, "arn"

    # The name of the migration workflow.
    member name : ::String, "name"

    # The description of the migration workflow.
    member description : ::String, "description"

    # The ID of the template.
    member template_id : ::String, "templateId"

    # The ID of the application configured in Application Discovery Service.
    member ads_application_configuration_id : ::String, "adsApplicationConfigurationId"

    # The inputs required to update a migration workflow.
    member workflow_inputs : ::Hash(::String, AWS::MigrationHubOrchestrator::StepInput::Type), "workflowInputs", converter: AWS::MigrationHubOrchestrator::StepInput::JSONHashValueConverter

    # The servers on which a step will be run.
    member step_targets : ::Array(::String), "stepTargets"

    # The status of the migration workflow.
    member status : (AWS::MigrationHubOrchestrator::MigrationWorkflowStatusEnum | ::String), "status", converter: AWS::MigrationHubOrchestrator::Converters::MigrationWorkflowStatusEnum

    # The time at which the migration workflow was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the migration workflow was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The tags added to the migration workflow.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", template_id="
      @template_id.inspect(io)
      io << ", ads_application_configuration_id="
      @ads_application_configuration_id.inspect(io)
      io << ", workflow_inputs="
      io << "[REDACTED]"
      io << ", step_targets="
      @step_targets.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class UpdateTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the request to update a migration workflow template.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The name of the migration workflow template to update.
    member template_name : ::String, "templateName"

    # The description of the migration workflow template to update.
    member template_description : ::String, "templateDescription"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the migration workflow template being updated.
    member template_id : ::String, "templateId"

    # The ARN of the migration workflow template being updated. The format
    # for an Migration Hub Orchestrator template ARN is
    # `arn:aws:migrationhub-orchestrator:region:account:template/template-abcd1234`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # in the *AWS General Reference*.
    member template_arn : ::String, "templateArn"

    # The tags added to the migration workflow template.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class UpdateWorkflowStepGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the migration workflow.
    member workflow_id : ::String, "workflowId", ignore_serialize: true, required: true, http: {location: :query, wire: "workflowId"}

    # **Required.**
    # The ID of the step group.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The name of the step group.
    member name : ::String, "name"

    # The description of the step group.
    member description : ::String, "description"

    # The next step group.
    member next_ : ::Array(::String), "next"

    # The previous step group.
    member previous : ::Array(::String), "previous"

    define_shape_methods
  end

  class UpdateWorkflowStepGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the migration workflow.
    member workflow_id : ::String, "workflowId"

    # The name of the step group.
    member name : ::String, "name"

    # The ID of the step group.
    member id : ::String, "id"

    # The description of the step group.
    member description : ::String, "description"

    # List of AWS services utilized in a migration workflow.
    member tools : ::Array(AWS::MigrationHubOrchestrator::Tool), "tools"

    # The next step group.
    member next_ : ::Array(::String), "next"

    # The previous step group.
    member previous : ::Array(::String), "previous"

    # The time at which the step group was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateWorkflowStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the step.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The ID of the step group.
    member step_group_id : ::String, "stepGroupId", required: true

    # **Required.**
    # The ID of the migration workflow.
    member workflow_id : ::String, "workflowId", required: true

    # The name of the step.
    member name : ::String, "name"

    # The description of the step.
    member description : ::String, "description"

    # The action type of the step. You must run and update the status of a
    # manual step for the workflow to continue after the completion of the
    # step.
    member step_action_type : (AWS::MigrationHubOrchestrator::StepActionType | ::String), "stepActionType", converter: AWS::MigrationHubOrchestrator::Converters::StepActionType

    # The custom script to run tests on the source and target environments.
    member workflow_step_automation_configuration : AWS::MigrationHubOrchestrator::WorkflowStepAutomationConfiguration, "workflowStepAutomationConfiguration"

    # The servers on which a step will be run.
    member step_target : ::Array(::String), "stepTarget"

    # The outputs of a step.
    member outputs : ::Array(AWS::MigrationHubOrchestrator::WorkflowStepOutput), "outputs"

    # The previous step.
    member previous : ::Array(::String), "previous"

    # The next step.
    member next_ : ::Array(::String), "next"

    # The status of the step.
    member status : (AWS::MigrationHubOrchestrator::StepStatus | ::String), "status", converter: AWS::MigrationHubOrchestrator::Converters::StepStatus

    define_shape_methods
  end

  class UpdateWorkflowStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the step.
    member id : ::String, "id"

    # The ID of the step group.
    member step_group_id : ::String, "stepGroupId"

    # The ID of the migration workflow.
    member workflow_id : ::String, "workflowId"

    # The name of the step.
    member name : ::String, "name"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an AWS service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The custom script to run tests on source or target environments.
  class WorkflowStepAutomationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon S3 bucket where the script is located.
    member script_location_s3_bucket : ::String, "scriptLocationS3Bucket"

    # The Amazon S3 key for the script location.
    member script_location_s3_key : AWS::MigrationHubOrchestrator::PlatformScriptKey, "scriptLocationS3Key"

    # The command required to run the script.
    member command : AWS::MigrationHubOrchestrator::PlatformCommand, "command"

    # The source or target environment.
    member run_environment : (AWS::MigrationHubOrchestrator::RunEnvironment | ::String), "runEnvironment", converter: AWS::MigrationHubOrchestrator::Converters::RunEnvironment

    # The servers on which to run the script.
    member target_type : (AWS::MigrationHubOrchestrator::TargetType | ::String), "targetType", converter: AWS::MigrationHubOrchestrator::Converters::TargetType

    define_shape_methods
  end

  # The summary of a step group in a workflow.
  class WorkflowStepGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the step group.
    member id : ::String, "id"

    # The name of the step group.
    member name : ::String, "name"

    # The owner of the step group.
    member owner : (AWS::MigrationHubOrchestrator::Owner | ::String), "owner", converter: AWS::MigrationHubOrchestrator::Converters::Owner

    # The status of the step group.
    member status : (AWS::MigrationHubOrchestrator::StepGroupStatus | ::String), "status", converter: AWS::MigrationHubOrchestrator::Converters::StepGroupStatus

    # The previous step group.
    member previous : ::Array(::String), "previous"

    # The next step group.
    member next_ : ::Array(::String), "next"

    define_shape_methods
  end

  # The output of a step.
  class WorkflowStepOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the step.
    member name : ::String, "name"

    # The data type of the output.
    member data_type : (AWS::MigrationHubOrchestrator::DataType | ::String), "dataType", converter: AWS::MigrationHubOrchestrator::Converters::DataType

    # Determine if an output is required from a step.
    member required : ::Bool, "required"

    # The value of the output.
    member value : AWS::MigrationHubOrchestrator::WorkflowStepOutputUnion::Type, "value", converter: AWS::MigrationHubOrchestrator::WorkflowStepOutputUnion

    define_shape_methods
  end

  # A structure to hold multiple values of an output.
  module WorkflowStepOutputUnion
    module Readers
      define_variant_readers(
        {as_integer_value, Variants::IntegerValue, ::Int32},
        {as_string_value, Variants::StringValue, ::String},
        {as_list_of_string_value, Variants::ListOfStringValue, ::Array(::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The integer value.
      class IntegerValue
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_integer_value, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The string value.
      class StringValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The list of string value.
      class ListOfStringValue
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_list_of_string_value, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IntegerValue | Variants::StringValue | Variants::ListOfStringValue | Unknown

    define_variant_factories(
      {integer_value, IntegerValue, ::Int32},
      {string_value, StringValue, ::String},
      {list_of_string_value, ListOfStringValue, ::Array(::String)},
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
                 when "integerValue"      then Variants::IntegerValue.new(pull)
                 when "stringValue"       then Variants::StringValue.new(pull)
                 when "listOfStringValue" then Variants::ListOfStringValue.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "WorkflowStepOutputUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "WorkflowStepOutputUnion",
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
              in Variants::IntegerValue      then "integerValue"
              in Variants::StringValue       then "stringValue"
              in Variants::ListOfStringValue then "listOfStringValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MigrationHubOrchestrator::WorkflowStepOutputUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::MigrationHubOrchestrator::WorkflowStepOutputUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MigrationHubOrchestrator::WorkflowStepOutputUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MigrationHubOrchestrator::WorkflowStepOutputUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MigrationHubOrchestrator::WorkflowStepOutputUnion.to_json(__v, json) } }
        end
      end
    end
  end

  # The summary of the step in a migration workflow.
  class WorkflowStepSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the step.
    member step_id : ::String, "stepId"

    # The name of the step.
    member name : ::String, "name"

    # The action type of the step. You must run and update the status of a
    # manual step for the workflow to continue after the completion of the
    # step.
    member step_action_type : (AWS::MigrationHubOrchestrator::StepActionType | ::String), "stepActionType", converter: AWS::MigrationHubOrchestrator::Converters::StepActionType

    # The owner of the step.
    member owner : (AWS::MigrationHubOrchestrator::Owner | ::String), "owner", converter: AWS::MigrationHubOrchestrator::Converters::Owner

    # The previous step.
    member previous : ::Array(::String), "previous"

    # The next step.
    member next_ : ::Array(::String), "next"

    # The status of the step.
    member status : (AWS::MigrationHubOrchestrator::StepStatus | ::String), "status", converter: AWS::MigrationHubOrchestrator::Converters::StepStatus

    # The status message of the migration workflow.
    member status_message : ::String, "statusMessage"

    # The number of servers that have been migrated.
    member no_of_srv_completed : ::Int32, "noOfSrvCompleted"

    # The number of servers that have failed to migrate.
    member no_of_srv_failed : ::Int32, "noOfSrvFailed"

    # The total number of servers that have been migrated.
    member total_no_of_srv : ::Int32, "totalNoOfSrv"

    # The description of the step.
    member description : ::String, "description"

    # The location of the script.
    member script_location : ::String, "scriptLocation"

    define_shape_methods
  end
end
