require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Resiliencehubv2
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Access denied — caller lacks required permissions.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Whether a test run targets resources in a single AWS account or across
  # multiple accounts.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::AccountTargeting, AccountTargeting,
    {SingleAccount, "SINGLE_ACCOUNT", "Test run targets resources in the same account only."},
    {MultiAccount, "MULTI_ACCOUNT", "Test run targets resources across multiple accounts."},
  )

  # Describes the achievability status of a service's resilience targets
  # based on the most recent assessment.
  class Achievability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The achievability status of the availability SLO target for the
    # service.
    member availability_slo : (AWS::Resiliencehubv2::AchievabilityStatus | ::String), "availabilitySlo", converter: AWS::Resiliencehubv2::Converters::AchievabilityStatus

    # The achievability status of the multi-AZ RTO and RPO targets for the
    # service.
    member multi_az_rto_rpo : (AWS::Resiliencehubv2::AchievabilityStatus | ::String), "multiAzRtoRpo", converter: AWS::Resiliencehubv2::Converters::AchievabilityStatus

    # The achievability status of the multi-Region RTO and RPO targets for
    # the service.
    member multi_region_rto_rpo : (AWS::Resiliencehubv2::AchievabilityStatus | ::String), "multiRegionRtoRpo", converter: AWS::Resiliencehubv2::Converters::AchievabilityStatus

    # The achievability status of the data recovery time between backups for
    # the service.
    member data_recovery_time_between_backups : (AWS::Resiliencehubv2::AchievabilityStatus | ::String), "dataRecoveryTimeBetweenBackups", converter: AWS::Resiliencehubv2::Converters::AchievabilityStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::AchievabilityStatus, AchievabilityStatus,
    {Achievable, "ACHIEVABLE", ""},
    {NotAchievable, "NOT_ACHIEVABLE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::ActorType, ActorType,
    {User, "USER", ""},
    {System, "SYSTEM", ""},
  )

  # The state of a CloudWatch alarm.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::AlarmState, AlarmState,
    {Ok, "OK", ""},
    {Alarm, "ALARM", ""},
    {InsufficientData, "INSUFFICIENT_DATA", ""},
  )

  # Details about a CloudWatch alarm state change observed during a test
  # run.
  class AlarmStateChangeDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The state the alarm transitioned to.
    member state : (AWS::Resiliencehubv2::AlarmState | ::String), "state", converter: AWS::Resiliencehubv2::Converters::AlarmState, required: true

    # The state the alarm transitioned from. Absent on the initial event,
    # which records the alarm's state when collection began.
    member previous_state : (AWS::Resiliencehubv2::AlarmState | ::String), "previousState", converter: AWS::Resiliencehubv2::Converters::AlarmState

    # A human-readable explanation of the state change, as reported by
    # CloudWatch.
    member reason : ::String, "reason"

    define_shape_methods
  end

  # Represents a resilience assertion for a service.
  class Assertion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The unique identifier of the assertion.
    member assertion_id : ::String, "assertionId", required: true

    # **Required.**
    # The text content of the assertion.
    member text : ::String, "text", required: true

    # **Required.**
    # The source of the assertion, indicating whether it was AI-generated or
    # created by a user.
    member source : (AWS::Resiliencehubv2::AssertionSource | ::String), "source", converter: AWS::Resiliencehubv2::Converters::AssertionSource, required: true

    # The timestamp when the assertion was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the assertion was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Metadata for an assertion created event.
  class AssertionCreatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the created assertion.
    member assertion_id : ::String, "assertionId"

    # The name of the created assertion.
    member assertion_name : ::String, "assertionName"

    define_shape_methods
  end

  # Metadata for an assertion deleted event.
  class AssertionDeletedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the deleted assertion.
    member assertion_id : ::String, "assertionId"

    # The name of the deleted assertion.
    member assertion_name : ::String, "assertionName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::AssertionSource, AssertionSource,
    {AiGenerated, "AI_GENERATED", ""},
    {User, "USER", ""},
  )

  # Metadata for an assertion updated event.
  class AssertionUpdatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the updated assertion.
    member assertion_id : ::String, "assertionId"

    # The name of the updated assertion.
    member assertion_name : ::String, "assertionName"

    define_shape_methods
  end

  # Represents the cost of running a failure mode assessment.
  class AssessmentCost
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cost amount for the assessment.
    member amount : ::Float64, "amount", converter: AWS::JSON::Float64Converter

    # The currency of the assessment cost.
    member currency : (AWS::Resiliencehubv2::CostCurrency | ::String), "currency", converter: AWS::Resiliencehubv2::Converters::CostCurrency

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::AssessmentErrorCode, AssessmentErrorCode,
    {InvalidPermissions, "INVALID_PERMISSIONS", ""},
    {CmkAccessDenied, "CMK_ACCESS_DENIED", ""},
    {AgentError, "AGENT_ERROR", ""},
    {InternalError, "INTERNAL_ERROR", ""},
    {DesignFileAccessDenied, "DESIGN_FILE_ACCESS_DENIED", ""},
  )

  # The field by which to sort failure mode assessment results.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::AssessmentSortField, AssessmentSortField,
    {StartedAt, "STARTED_AT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::AssessmentStatus, AssessmentStatus,
    {NotStarted, "NOT_STARTED", ""},
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Success, "SUCCESS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::AssessmentStep, AssessmentStep,
    {TopologyGeneration, "TOPOLOGY_GENERATION", ""},
    {InputValidation, "INPUT_VALIDATION", ""},
    {DesignAnalysis, "DESIGN_ANALYSIS", ""},
    {TopologyEnhancement, "TOPOLOGY_ENHANCEMENT", ""},
    {ServiceFunctionGeneration, "SERVICE_FUNCTION_GENERATION", ""},
    {PolicyValidation, "POLICY_VALIDATION", ""},
    {ResilienceAssessment, "RESILIENCE_ASSESSMENT", ""},
    {FailureModeFindingsConsolidation, "FAILURE_MODE_FINDINGS_CONSOLIDATION", ""},
    {FailureModeFindingsEnrichment, "FAILURE_MODE_FINDINGS_ENRICHMENT", ""},
  )

  # Contains summary information about a failure mode assessment.
  class AssessmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the assessment.
    member assessment_id : ::String, "assessmentId", required: true

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # The current status of the assessment.
    member assessment_status : (AWS::Resiliencehubv2::AssessmentStatus | ::String), "assessmentStatus", converter: AWS::Resiliencehubv2::Converters::AssessmentStatus

    # The current step of the assessment process.
    member assessment_step : (AWS::Resiliencehubv2::AssessmentStep | ::String), "assessmentStep", converter: AWS::Resiliencehubv2::Converters::AssessmentStep

    # The total number of findings generated by the assessment.
    member total_findings : ::Int32, "totalFindings"

    # The timestamp when the assessment started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the assessment ended.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    # A message describing the error if the assessment failed.
    member error_message : ::String, "errorMessage"

    # The error code if the assessment failed.
    member error_code : (AWS::Resiliencehubv2::AssessmentErrorCode | ::String), "errorCode", converter: AWS::Resiliencehubv2::Converters::AssessmentErrorCode

    # The cost of the assessment.
    member assessment_cost : AWS::Resiliencehubv2::AssessmentCost, "assessmentCost"

    # The number of billable assessment units consumed by the assessment.
    member billable_assessment_unit_count : ::Int32, "billableAssessmentUnitCount"

    # The achievability results from the assessment.
    member achievability : AWS::Resiliencehubv2::Achievability, "achievability"

    define_shape_methods
  end

  # Represents a system associated with a service.
  class AssociatedSystem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member system_arn : ::String, "systemArn", required: true

    member system_name : ::String, "systemName"

    # The list of user journey identifiers that associate this system with
    # the service.
    member user_journey_ids : ::Array(::String), "userJourneyIds"

    define_shape_methods
  end

  # A resource that a dependency's DNS queries are attributed to.
  class AttributedResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the resource, such as its ARN. For a VPC, this is
    # the VPC ID.
    member identifier : ::String, "identifier", required: true

    # **Required.**
    # The CloudFormation resource type of the resource, such as
    # `AWS::Lambda::Function`.
    member resource_type : ::String, "resourceType", required: true

    # **Required.**
    # The AWS Region of the resource.
    member aws_region : ::String, "awsRegion", required: true

    # **Required.**
    # The number of DNS queries for the dependency that are attributed to
    # the resource over the query range.
    member query_count : ::Int64, "queryCount", required: true

    # The name of the resource. The response includes this member only for
    # the following resource types:
    #
    # - For an `AWS::AutoScaling::AutoScalingGroup` resource, this member
    #   contains the name of the Auto Scaling group.
    # - For an `AWS::EC2::Instance` resource, this member contains the ID of
    #   the Amazon EC2 instance.
    # - For an `AWS::EC2::VPC` resource, this member contains the ID of the
    #   VPC.
    # - For an `AWS::Lambda::Function` resource, this member contains the
    #   name of the AWS Lambda function.
    member name : ::String, "name"

    define_shape_methods
  end

  # Defines the availability service level objective (SLO) for a resilience
  # policy.
  class AvailabilitySlo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The target availability percentage. Choose the value that matches how
    # much downtime your service can tolerate. There's no default value.
    # Valid values:
    #
    # - 99.9 - Allows about 8.8 hours of downtime per year.
    # - 99.95 - Allows about 4.4 hours of downtime per year.
    # - 99.99 - Allows about 53 minutes of downtime per year.
    member target : ::Float64, "target", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Conflict — resource already exists.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::CostCurrency, CostCurrency,
    {Usd, "USD", ""},
  )

  class CreateAssertionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The text content of the assertion.
    member text : ::String, "text", required: true

    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAssertionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The created assertion.
    member assertion : AWS::Resiliencehubv2::Assertion, "assertion", required: true

    define_shape_methods
  end

  class CreateInputSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    member resource_configuration : AWS::Resiliencehubv2::ResourceConfiguration::Type, "resourceConfiguration", converter: AWS::Resiliencehubv2::ResourceConfiguration, required: true

    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_arn="
      @service_arn.inspect(io)
      io << ", resource_configuration="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateInputSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The unique identifier assigned to the created input source.
    member input_source_id : ::String, "inputSourceId", required: true

    define_shape_methods
  end

  class CreatePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member name : ::String, "name", required: true

    member description : ::String, "description"

    # The availability SLO for the resilience policy.
    member availability_slo : AWS::Resiliencehubv2::AvailabilitySlo, "availabilitySlo"

    # The multi-AZ disaster recovery targets for the resilience policy.
    member multi_az : AWS::Resiliencehubv2::MultiAzTargets, "multiAz"

    # The multi-Region disaster recovery targets for the resilience policy.
    member multi_region : AWS::Resiliencehubv2::MultiRegionTargets, "multiRegion"

    # The data recovery targets for the resilience policy.
    member data_recovery : AWS::Resiliencehubv2::DataRecoveryTargets, "dataRecovery"

    # Specifies whether cross-account sharing is enabled for the policy.
    # Only a delegated administrator or the management account can enable
    # sharing.
    member sharing_enabled : ::Bool, "sharingEnabled"

    member kms_key_id : ::String, "kmsKeyId"

    member tags : ::Hash(::String, ::String), "tags"

    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", availability_slo="
      @availability_slo.inspect(io)
      io << ", multi_az="
      @multi_az.inspect(io)
      io << ", multi_region="
      @multi_region.inspect(io)
      io << ", data_recovery="
      @data_recovery.inspect(io)
      io << ", sharing_enabled="
      @sharing_enabled.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreatePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The created resilience policy.
    member policy : AWS::Resiliencehubv2::Policy, "policy", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The type of report to generate.
    member report_type : (AWS::Resiliencehubv2::ReportType | ::String), "reportType", converter: AWS::Resiliencehubv2::Converters::ReportType, required: true

    # The identifier of the test run to generate the report for. Required
    # when reportType is TESTING, and not supported for other report types.
    member test_run_id : ::String, "testRunId"

    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The result of the report generation request.
    member report_generation_result : AWS::Resiliencehubv2::ReportGenerationResult, "reportGenerationResult", required: true

    define_shape_methods
  end

  class CreateServiceFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    member description : ::String, "description"

    # **Required.**
    # The criticality level of the service function.
    member criticality : (AWS::Resiliencehubv2::ServiceFunctionCriticality | ::String), "criticality", converter: AWS::Resiliencehubv2::Converters::ServiceFunctionCriticality, required: true

    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateServiceFunctionResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The identifier of the service function to associate resources with.
    member service_function_id : ::String, "serviceFunctionId", required: true

    # **Required.**
    # The list of resources to associate with the service function.
    member resources : ::Array(::String), "resources", required: true

    define_shape_methods
  end

  class CreateServiceFunctionResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member service_arn : ::String, "serviceArn"

    # The identifier of the service function.
    member service_function_id : ::String, "serviceFunctionId"

    # The list of resources that were associated.
    member resources : ::Array(::String), "resources"

    define_shape_methods
  end

  class CreateServiceFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The created service function.
    member service_function : AWS::Resiliencehubv2::ServiceFunction, "serviceFunction", required: true

    define_shape_methods
  end

  class CreateServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member name : ::String, "name", required: true

    member description : ::String, "description"

    # The systems to associate with the service.
    member associated_systems : ::Array(AWS::Resiliencehubv2::AssociatedSystem), "associatedSystems"

    member policy_arn : ::String, "policyArn"

    # **Required.**
    # The Regions where the service operates.
    member regions : ::Array(::String), "regions", required: true

    # **Required.**
    # The permission model for the service.
    member permission_model : AWS::Resiliencehubv2::PermissionModel, "permissionModel", required: true

    member dependency_discovery : (AWS::Resiliencehubv2::DependencyDiscoveryInput | ::String), "dependencyDiscovery", converter: AWS::Resiliencehubv2::Converters::DependencyDiscoveryInput

    member report_configuration : AWS::Resiliencehubv2::ServiceReportConfiguration, "reportConfiguration"

    member kms_key_id : ::String, "kmsKeyId"

    # The optional DevOps Agent integration configuration to apply to the
    # new service. If you omit this field, the new service has no DevOps
    # Agent integration.
    member dev_ops_agent_configuration : AWS::Resiliencehubv2::DevOpsAgentConfiguration, "devOpsAgentConfiguration"

    member tags : ::Hash(::String, ::String), "tags"

    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", associated_systems="
      @associated_systems.inspect(io)
      io << ", policy_arn="
      @policy_arn.inspect(io)
      io << ", regions="
      @regions.inspect(io)
      io << ", permission_model="
      @permission_model.inspect(io)
      io << ", dependency_discovery="
      @dependency_discovery.inspect(io)
      io << ", report_configuration="
      @report_configuration.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", dev_ops_agent_configuration="
      @dev_ops_agent_configuration.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The created service.
    member service : AWS::Resiliencehubv2::Service, "service", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateSystemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member name : ::String, "name", required: true

    member description : ::String, "description"

    # Indicates whether cross-account sharing is enabled for the system.
    member sharing_enabled : ::Bool, "sharingEnabled"

    member kms_key_id : ::String, "kmsKeyId"

    member tags : ::Hash(::String, ::String), "tags"

    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", sharing_enabled="
      @sharing_enabled.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateSystemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The created system.
    member system : AWS::Resiliencehubv2::System, "system", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " system="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateTestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the service to create the test for.
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The ARN of the test template to configure.
    member test_template_arn : ::String, "testTemplateArn", required: true

    # The logging configuration for the test.
    member logging_configuration : AWS::Resiliencehubv2::LoggingConfiguration, "loggingConfiguration"

    # The stop conditions for the test.
    member stop_conditions : ::Array(AWS::Resiliencehubv2::StopCondition), "stopConditions"

    # The name of the IAM execution role to use when running the test.
    member role_name : ::String, "roleName"

    # The parameter values for the test.
    member parameters : ::Hash(::String, ::Array(::String)), "parameters"

    # The version of a custom test template to create the test from. If you
    # don't specify a version, the test uses the latest version. Member
    # accounts can use only the latest version of a shared test template,
    # and recommended test templates have only version 1.
    member test_template_version : ::String, "testTemplateVersion"

    define_shape_methods
  end

  class CreateTestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The created test.
    member test : AWS::Resiliencehubv2::Test, "test", required: true

    define_shape_methods
  end

  class CreateTestTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the test template. The name must meet the following
    # requirements:
    #
    # - Contains 2-60 letters, numbers, hyphens, or underscores, and starts
    #   with a letter or number.
    # - Doesn't start with `aws`, in any combination of uppercase and
    #   lowercase letters.
    # - Is unique among the test templates in your account and Region.
    #
    # You can't change the name after you create the template.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of the test template. You must provide a description,
    # and it can't be blank.
    member description : ::String, "description", required: true

    # **Required.**
    # The scope of the disruption that the test template simulates. You
    # can't change the test boundary after you create the template.
    member test_boundary : (AWS::Resiliencehubv2::TestTemplateTestBoundary | ::String), "testBoundary", converter: AWS::Resiliencehubv2::Converters::TestTemplateTestBoundary, required: true

    # **Required.**
    # How AWS Resilience Hub evaluates the runs of tests that you create
    # from this template.
    member evaluation_criteria : (AWS::Resiliencehubv2::TestTemplateEvaluationCriteria | ::String), "evaluationCriteria", converter: AWS::Resiliencehubv2::Converters::TestTemplateEvaluationCriteria, required: true

    # **Required.**
    # The fault actions that the test template runs. A template can have up
    # to 10 actions, including wait actions.
    member actions : ::Array(AWS::Resiliencehubv2::TestTemplateActionInput), "actions", required: true

    # The tags to add to the test template.
    member tags : ::Hash(::String, ::String), "tags"

    # Specifies whether you share the test template with your organization.
    # To enable sharing, you must be the delegated administrator or the
    # management account of your organization. The default is false.
    member sharing_enabled : ::Bool, "sharingEnabled"

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If this token matches a
    # previous request, AWS Resilience Hub ignores the request, but doesn't
    # return an error, and returns the test template that the first request
    # created.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", test_boundary="
      @test_boundary.inspect(io)
      io << ", evaluation_criteria="
      @evaluation_criteria.inspect(io)
      io << ", actions="
      @actions.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", sharing_enabled="
      @sharing_enabled.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateTestTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The test template that was created.
    member test_template : AWS::Resiliencehubv2::TestTemplate, "testTemplate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " test_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateTestTemplateVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the test template to create a version of.
    member test_template_arn : ::String, "testTemplateArn", required: true

    # How AWS Resilience Hub evaluates the runs of tests that use this
    # version.
    member evaluation_criteria : (AWS::Resiliencehubv2::TestTemplateEvaluationCriteria | ::String), "evaluationCriteria", converter: AWS::Resiliencehubv2::Converters::TestTemplateEvaluationCriteria

    # The fault actions for the new version. When specified, this list
    # replaces all of the actions of the previous version.
    member actions : ::Array(AWS::Resiliencehubv2::TestTemplateActionInput), "actions"

    # A description of the changes in this version.
    member version_description : ::String, "versionDescription"

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If this token matches a
    # previous request, AWS Resilience Hub ignores the request, but doesn't
    # return an error.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateTestTemplateVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The test template at the new version.
    member test_template : AWS::Resiliencehubv2::TestTemplate, "testTemplate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " test_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateUserJourneyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member system_arn : ::String, "systemArn", required: true

    # **Required.**
    member name : ::String, "name", required: true

    member description : ::String, "description"

    member policy_arn : ::String, "policyArn"

    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateUserJourneyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The created user journey.
    member user_journey : AWS::Resiliencehubv2::UserJourney, "userJourney", required: true

    define_shape_methods
  end

  # Specifies a cross-account IAM role ARN and optional external ID.
  class CrossAccountRole
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member cross_account_role_arn : ::String, "crossAccountRoleArn", required: true

    # The external ID used for assuming the cross-account role.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  # Defines data recovery targets for a resilience policy.
  class DataRecoveryTargets
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the target time between backups, in minutes. This is the
    # longest interval between backups that your workload can tolerate.
    # Valid values are 0–129,600 (90 days).
    member time_between_backups_in_minutes : ::Int32, "timeBetweenBackupsInMinutes"

    define_shape_methods
  end

  class DeleteAssertionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The unique identifier of the assertion to delete.
    member assertion_id : ::String, "assertionId", required: true

    define_shape_methods
  end

  class DeleteAssertionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the deleted assertion.
    member assertion_id : ::String, "assertionId"

    define_shape_methods
  end

  class DeleteInputSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The identifier of the input source to delete.
    member input_source_id : ::String, "inputSourceId", required: true

    define_shape_methods
  end

  class DeleteInputSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The identifier of the deleted input source.
    member input_source_id : ::String, "inputSourceId", required: true

    define_shape_methods
  end

  class DeletePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member policy_arn : ::String, "policyArn", required: true

    define_shape_methods
  end

  class DeletePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member policy_arn : ::String, "policyArn", required: true

    define_shape_methods
  end

  class DeleteServiceFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The identifier of the service function to delete.
    member service_function_id : ::String, "serviceFunctionId", required: true

    define_shape_methods
  end

  class DeleteServiceFunctionResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The identifier of the service function to remove resources from.
    member service_function_id : ::String, "serviceFunctionId", required: true

    # **Required.**
    # The list of resources to remove from the service function.
    member resources : ::Array(::String), "resources", required: true

    define_shape_methods
  end

  class DeleteServiceFunctionResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member service_arn : ::String, "serviceArn"

    # The identifier of the service function.
    member service_function_id : ::String, "serviceFunctionId"

    # The list of resources that were removed.
    member resources : ::Array(::String), "resources"

    define_shape_methods
  end

  class DeleteServiceFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the deleted service function.
    member service_function_id : ::String, "serviceFunctionId"

    define_shape_methods
  end

  class DeleteServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    define_shape_methods
  end

  class DeleteServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    define_shape_methods
  end

  class DeleteSystemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member system_arn : ::String, "systemArn", required: true

    define_shape_methods
  end

  class DeleteSystemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member system_arn : ::String, "systemArn", required: true

    define_shape_methods
  end

  class DeleteTestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the test to delete.
    member test_id : ::String, "testId", required: true

    # **Required.**
    # The ARN of the service the test belongs to.
    member service_arn : ::String, "serviceArn", required: true

    define_shape_methods
  end

  class DeleteTestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the deleted test.
    member test_id : ::String, "testId", required: true

    define_shape_methods
  end

  class DeleteTestSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the test to remove sources from.
    member test_id : ::String, "testId", required: true

    # **Required.**
    # The ARN of the service the test belongs to.
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The monitoring sources to remove.
    member test_sources : ::Array(AWS::Resiliencehubv2::TestSourceInput::Type), "testSources", converter: AWS::Resiliencehubv2::TestSourceInput::JSONArrayConverter, required: true

    define_shape_methods
  end

  class DeleteTestSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteTestTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the test template to delete.
    member test_template_arn : ::String, "testTemplateArn", required: true

    define_shape_methods
  end

  class DeleteTestTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the deleted test template.
    member test_template_arn : ::String, "testTemplateArn", required: true

    define_shape_methods
  end

  class DeleteUserJourneyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member system_arn : ::String, "systemArn", required: true

    # **Required.**
    # The identifier of the user journey to delete.
    member user_journey_id : ::String, "userJourneyId", required: true

    define_shape_methods
  end

  class DeleteUserJourneyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the deleted user journey.
    member user_journey_id : ::String, "userJourneyId", required: true

    define_shape_methods
  end

  # The criticality classification of a dependency.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::DependencyCriticality, DependencyCriticality,
    {Hard, "HARD", ""},
    {Soft, "SOFT", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # Configuration for dependency discovery on a service.
  class DependencyDiscoveryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of dependency discovery.
    member status : (AWS::Resiliencehubv2::DependencyDiscoveryStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::DependencyDiscoveryStatus, required: true

    # The timestamp when dependency discovery was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The count of resources eligible for dependency attribution.
    member eligible_resource_count : ::Int32, "eligibleResourceCount"

    # A status message for dependency discovery, displayed during the
    # initialization state.
    member message : ::String, "message"

    define_shape_methods
  end

  # Caller-settable values for dependency discovery. INITIALIZING is
  # system-managed.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::DependencyDiscoveryInput, DependencyDiscoveryInput,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::DependencyDiscoveryStatus, DependencyDiscoveryStatus,
    {Enabled, "ENABLED", ""},
    {Initializing, "INITIALIZING", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains a single insight about a service's dependencies.
  class DependencyInsight
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The category of the insight. Valid values:
    #
    # - CROSS_REGION - The insight relates to dependencies used across
    #   multiple Regions.
    # - NEW_DEPENDENCY - The insight relates to a recently detected
    #   dependency.
    # - THIRD_PARTY - The insight relates to a third-party dependency.
    # - UNEVEN_USAGE - The insight relates to a dependency with uneven usage
    #   across the service.
    # - AWS_SERVICE - The insight relates to a dependency on an Amazon Web
    #   Services service. Resilience Hub doesn't currently return this
    #   value.
    member category : (AWS::Resiliencehubv2::InsightsCategory | ::String), "category", converter: AWS::Resiliencehubv2::Converters::InsightsCategory, required: true

    # **Required.**
    # A human-readable explanation of the insight, describing the dependency
    # behavior or condition that was detected.
    member description : ::String, "description", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::DependencyInsightsErrorCode, DependencyInsightsErrorCode,
    {InsufficientData, "INSUFFICIENT_DATA", ""},
    {LlmGenerationFailed, "LLM_GENERATION_FAILED", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::DependencyInsightsStatus, DependencyInsightsStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # Contains summary information about a discovered dependency.
  class DependencySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the dependency.
    member dependency_id : ::String, "dependencyId", required: true

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The name of the dependency.
    member dependency_name : ::String, "dependencyName", required: true

    # **Required.**
    # The DNS name associated with the dependency.
    member dns_name : ::String, "dnsName", required: true

    # **Required.**
    # The location of the dependency.
    member location : ::String, "location", required: true

    # **Required.**
    # The timestamp when the dependency was last detected.
    member last_detected_time : ::Time, "lastDetectedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The source Regions from which the dependency was detected.
    member source_regions : ::Array(::String), "sourceRegions", required: true

    # **Required.**
    # The query range data for the dependency.
    member query_range : AWS::Resiliencehubv2::QueryRange, "queryRange", required: true

    # **Required.**
    # The criticality level of the dependency.
    member criticality : (AWS::Resiliencehubv2::DependencyCriticality | ::String), "criticality", converter: AWS::Resiliencehubv2::Converters::DependencyCriticality, required: true

    # The provider of the dependency.
    member provider : ::String, "provider"

    # A user-provided comment about the dependency.
    member comment : ::String, "comment"

    # The resources with the most DNS queries for the dependency over the
    # query range, up to three, in descending order of query count.
    member top_attributed_resources : ::Array(AWS::Resiliencehubv2::AttributedResource), "topAttributedResources"

    # The number of distinct resources that the dependency's DNS queries are
    # attributed to over the query range. If more than 25 resources queried
    # the dependency in any hour of the range, this is a lower bound.
    member attributed_resource_count : ::Int32, "attributedResourceCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::DevOpsAgentConfidence, DevOpsAgentConfidence,
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
  )

  # The Amazon Web Services DevOps Agent (DevOps Agent) integration
  # configuration that you supply when creating or updating a service.
  # Connecting a service to an Agent Space lets DevOps Agent investigate the
  # service's resilience test runs and attach its analysis to the results.
  # Include this block with an Agent Space Amazon Resource Name (ARN) to
  # connect or reconnect the service to an Agent Space. Include it without
  # an Agent Space ARN to disconnect the service. Omit it to leave the
  # existing linkage unchanged.
  class DevOpsAgentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the DevOps Agent Agent Space to link to this service.
    member agent_space_arn : ::String, "agentSpaceArn"

    define_shape_methods
  end

  # The current DevOps Agent integration state for a service. Read
  # operations return this state.
  class DevOpsAgentConfigurationView
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the linked DevOps Agent Agent Space.
    member agent_space_arn : ::String, "agentSpaceArn"

    # The identifier of the linked DevOps Agent Agent Space.
    member agent_space_id : ::String, "agentSpaceId"

    # The AWS Region of the linked DevOps Agent Agent Space.
    member region : ::String, "region"

    # The connection status of the DevOps Agent integration for this
    # service. Valid values:
    #
    # - CONNECTING - The service is being connected to the Agent Space.
    # - CONNECTED - The service is connected to the Agent Space.
    # - DISCONNECTED - The service is not connected to an Agent Space.
    # - FAILED - The connection attempt failed. See statusReason for
    #   details.
    member status : (AWS::Resiliencehubv2::DevOpsAgentConnectionStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::DevOpsAgentConnectionStatus

    # The URL of the DevOps Agent Operator App for the linked Agent Space.
    # This URL is present when the connection status is CONNECTED.
    member operator_app_url : ::String, "operatorAppUrl"

    # The timestamp when the service successfully connected to the DevOps
    # Agent Agent Space.
    member connected_at : ::Time, "connectedAt", converter: AWS::JSON::EpochSecondsConverter

    # A human-readable explanation of the current connection status. This
    # field explains the status when the connection fails.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::DevOpsAgentConnectionStatus, DevOpsAgentConnectionStatus,
    {Connecting, "CONNECTING", ""},
    {Connected, "CONNECTED", ""},
    {Disconnected, "DISCONNECTED", ""},
    {Failed, "FAILED", ""},
  )

  # The result when DevOps Agent investigates a resilience test run. The
  # verdict is advisory and builds on the test run's own result, which
  # remains authoritative.
  class DevOpsAgentInvestigation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The investigation verdict. Valid values:
    #
    # - PASS - The resilience test run passed.
    # - FAIL - The resilience test run failed.
    # - INCONCLUSIVE - The investigation could not determine a clear
    #   outcome.
    member verdict : (AWS::Resiliencehubv2::DevOpsAgentVerdict | ::String), "verdict", converter: AWS::Resiliencehubv2::Converters::DevOpsAgentVerdict

    # The confidence level of the verdict. Valid values:
    #
    # - HIGH - The verdict is highly reliable.
    # - MEDIUM - The verdict has moderate reliability.
    # - LOW - The verdict has low reliability.
    member confidence : (AWS::Resiliencehubv2::DevOpsAgentConfidence | ::String), "confidence", converter: AWS::Resiliencehubv2::Converters::DevOpsAgentConfidence

    # A deep link to the interactive DevOps Agent investigation session.
    member deep_link : ::String, "deepLink"

    # The lifecycle status of the investigation. Valid values:
    #
    # - PENDING - The investigation has been created but has not started.
    # - IN_PROGRESS - The investigation is running.
    # - COMPLETED - The investigation finished successfully.
    # - FAILED - The investigation failed to complete.
    # - TIMED_OUT - The investigation did not complete within the allotted
    #   time.
    # - CANCELED - The investigation was canceled.
    member status : (AWS::Resiliencehubv2::DevOpsAgentInvestigationStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::DevOpsAgentInvestigationStatus

    # The DevOps Agent analysis summary for the investigation.
    member summary : ::String, "summary"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::DevOpsAgentInvestigationStatus, DevOpsAgentInvestigationStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {Canceled, "CANCELED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::DevOpsAgentVerdict, DevOpsAgentVerdict,
    {Pass, "PASS", ""},
    {Fail, "FAIL", ""},
  )

  # Contains the effective disaster recovery approach value for a service.
  class DisasterRecoverySource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The disaster recovery approach value.
    member value : ::String, "value"

    member policy_name : ::String, "policyName"

    # Indicates whether the value comes from the service's own account or a
    # cross-account policy.
    member source : (AWS::Resiliencehubv2::PolicyValueSource | ::String), "source", converter: AWS::Resiliencehubv2::Converters::PolicyValueSource

    define_shape_methods
  end

  # Contains property information for a service topology edge.
  class EdgePropertySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The topology type of the edge.
    member topology_type : (AWS::Resiliencehubv2::TopologyType | ::String), "topologyType", converter: AWS::Resiliencehubv2::Converters::TopologyType

    # Human-readable relationship description. Only present for LLM-inferred
    # edges.
    member label : ::String, "label"

    define_shape_methods
  end

  # Contains the effective resilience policy values for a service.
  class EffectivePolicyValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The effective availability SLO value for the service.
    member availability_slo : AWS::Resiliencehubv2::SloSource, "availabilitySlo"

    # The effective multi-AZ RTO value for the service, in minutes.
    member multi_az_rto : AWS::Resiliencehubv2::TargetSource, "multiAzRto"

    # The effective multi-AZ RPO value for the service, in minutes.
    member multi_az_rpo : AWS::Resiliencehubv2::TargetSource, "multiAzRpo"

    # The effective multi-AZ disaster recovery approach for the service.
    member multi_az_dr_approach : AWS::Resiliencehubv2::DisasterRecoverySource, "multiAzDrApproach"

    # The effective multi-Region RTO value for the service, in minutes.
    member multi_region_rto : AWS::Resiliencehubv2::TargetSource, "multiRegionRto"

    # The effective multi-Region RPO value for the service, in minutes.
    member multi_region_rpo : AWS::Resiliencehubv2::TargetSource, "multiRegionRpo"

    # The effective multi-Region disaster recovery approach for the service.
    member multi_region_dr_approach : AWS::Resiliencehubv2::DisasterRecoverySource, "multiRegionDrApproach"

    # The effective data recovery time between backups value for the
    # service.
    member data_recovery_time_between_backups : AWS::Resiliencehubv2::TargetSource, "dataRecoveryTimeBetweenBackups"

    define_shape_methods
  end

  # A label selector that filters the Kubernetes objects discovered from an
  # Amazon EKS input source. An object must satisfy both matchLabels and
  # matchExpressions to match the selector. A selector with neither matches
  # every object. The selector must render to 2,048 characters or fewer in
  # Kubernetes label selector syntax.
  class EksLabelSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The label key-value pairs that an object must have. All pairs must
    # match for the object to be selected.
    member match_labels : ::Hash(::String, ::String), "matchLabels"

    # The label requirements that an object must satisfy. All requirements
    # in the list must match for the object to be selected.
    member match_expressions : ::Array(AWS::Resiliencehubv2::EksLabelSelectorRequirement), "matchExpressions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " match_labels="
      io << "[REDACTED]"
      io << ", match_expressions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The operator that a label selector requirement applies to its key and
  # values.
  #
  # - IN — the key's value must be one of the specified values.
  # - NOT_IN — the key's value must not be one of the specified values.
  # - EXISTS — the key must be present, regardless of its value.
  # - DOES_NOT_EXIST — the key must not be present.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::EksLabelSelectorOperator, EksLabelSelectorOperator,
    {In, "IN", ""},
    {NotIn, "NOT_IN", ""},
    {Exists, "EXISTS", ""},
    {DoesNotExist, "DOES_NOT_EXIST", ""},
  )

  # A single label requirement in a label selector, expressed as a key, an
  # operator, and an optional list of values.
  class EksLabelSelectorRequirement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The label key that the requirement applies to.
    member key : ::String, "key", required: true

    # **Required.**
    # The operator that relates the label key to the values.
    member operator : (AWS::Resiliencehubv2::EksLabelSelectorOperator | ::String), "operator", converter: AWS::Resiliencehubv2::Converters::EksLabelSelectorOperator, required: true

    # The label values to compare against. Specify values when the operator
    # is IN or NOT_IN. Leave this empty when the operator is EXISTS or
    # DOES_NOT_EXIST.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # Defines an Amazon EKS cluster and its namespaces as an input source for
  # resource discovery.
  class EksSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member cluster_arn : ::String, "clusterArn", required: true

    # **Required.**
    # The list of Kubernetes namespaces within the EKS cluster.
    member namespaces : ::Array(::String), "namespaces", required: true

    # Filters discovery to the Kubernetes objects whose labels match the
    # selector. When omitted, all supported objects in the specified
    # namespaces are discovered.
    member label_selector : AWS::Resiliencehubv2::EksLabelSelector, "labelSelector"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cluster_arn="
      @cluster_arn.inspect(io)
      io << ", namespaces="
      @namespaces.inspect(io)
      io << ", label_selector="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The enablement status of scoring or of a signal.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::EnablementStatus, EnablementStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Identifies the actor that triggered an event.
  class EventActor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of actor, either USER or SYSTEM.
    member type_ : (AWS::Resiliencehubv2::ActorType | ::String), "type", converter: AWS::Resiliencehubv2::Converters::ActorType, required: true

    # **Required.**
    # The principal ID of the actor.
    member principal_id : ::String, "principalId", required: true

    # The AWS account ID of the actor.
    member account_id : ::String, "accountId"

    # The user name of the actor.
    member user_name : ::String, "userName"

    define_shape_methods
  end

  # Details about an AWS Fault Injection Service (AWS FIS) experiment run as
  # part of a test run.
  class ExperimentDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the AWS FIS experiment.
    member experiment_arn : ::String, "experimentArn", required: true

    # Additional details about the experiment.
    member details : ::String, "details"

    define_shape_methods
  end

  # Details when report generation failed.
  class FailedReportOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code describing why the report generation failed.
    member error_code : (AWS::Resiliencehubv2::ReportGenerationErrorCode | ::String), "errorCode", converter: AWS::Resiliencehubv2::Converters::ReportGenerationErrorCode, required: true

    # The error message describing why the report generation failed.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::FailureCategory, FailureCategory,
    {SharedFate, "SHARED_FATE", ""},
    {ExcessiveLoad, "EXCESSIVE_LOAD", ""},
    {ExcessiveLatency, "EXCESSIVE_LATENCY", ""},
    {MisconfigurationAndBugs, "MISCONFIGURATION_AND_BUGS", ""},
    {SinglePointOfFailure, "SINGLE_POINT_OF_FAILURE", ""},
  )

  # Defines the settings of the failure mode assessment recency signal.
  class FailureModeAssessmentRecencySignal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The enablement status of the signal.
    member status : (AWS::Resiliencehubv2::EnablementStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::EnablementStatus

    # The weight of the signal in the resilience score.
    member weight : ::Int32, "weight"

    # The number of days after which the latest assessment counts as stale,
    # from 1 to 90.
    member staleness_threshold_days : ::Int32, "stalenessThresholdDays"

    define_shape_methods
  end

  # Contains the settings of the signals that use failure mode assessment
  # results.
  class FailureModeAssessmentSignals
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The settings of the failure mode finding severity signal.
    member failure_mode_finding_severity : AWS::Resiliencehubv2::FailureModeFindingSeveritySignal, "failureModeFindingSeverity"

    # The settings of the failure mode finding resolution rate signal.
    member failure_mode_finding_resolution_rate : AWS::Resiliencehubv2::FailureModeFindingResolutionRateSignal, "failureModeFindingResolutionRate"

    # The settings of the policy achievability signal.
    member policy_achievability : AWS::Resiliencehubv2::PolicyAchievabilitySignal, "policyAchievability"

    # The settings of the failure mode assessment recency signal.
    member failure_mode_assessment_recency : AWS::Resiliencehubv2::FailureModeAssessmentRecencySignal, "failureModeAssessmentRecency"

    define_shape_methods
  end

  # Contains the data behind the failure mode finding resolution rate
  # signal.
  class FailureModeFindingResolutionRateDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of resolved findings that the signal counted.
    member resolved_finding_count : ::Int32, "resolvedFindingCount"

    # The total number of days that your team took to resolve those
    # findings.
    member total_resolution_days : ::Int32, "totalResolutionDays"

    # The number of open findings that the signal counted.
    member open_finding_count : ::Int32, "openFindingCount"

    # The total number of days that those findings have been open, counted
    # when the score was calculated.
    member total_open_days : ::Int32, "totalOpenDays"

    define_shape_methods
  end

  # Defines the settings of the failure mode finding resolution rate signal.
  class FailureModeFindingResolutionRateSignal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The enablement status of the signal.
    member status : (AWS::Resiliencehubv2::EnablementStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::EnablementStatus

    # The weight of the signal in the resilience score.
    member weight : ::Int32, "weight"

    # The target average number of days to resolve a finding, from 1 to 90.
    member resolution_target_days : ::Int32, "resolutionTargetDays"

    define_shape_methods
  end

  # Contains the data behind the failure mode finding severity signal.
  class FailureModeFindingSeverityDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of open high severity findings.
    member open_high_finding_count : ::Int32, "openHighFindingCount"

    # The number of open medium severity findings.
    member open_medium_finding_count : ::Int32, "openMediumFindingCount"

    # The number of open low severity findings.
    member open_low_finding_count : ::Int32, "openLowFindingCount"

    define_shape_methods
  end

  # Defines the settings of the failure mode finding severity signal.
  class FailureModeFindingSeveritySignal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The enablement status of the signal.
    member status : (AWS::Resiliencehubv2::EnablementStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::EnablementStatus

    # The weight of the signal in the resilience score.
    member weight : ::Int32, "weight"

    define_shape_methods
  end

  # Represents a resilience finding from a failure mode assessment.
  class Finding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the finding.
    member finding_id : ::String, "findingId"

    # The name of the finding.
    member name : ::String, "name"

    member description : ::String, "description"

    # The failure category of the finding.
    member failure_category : (AWS::Resiliencehubv2::FailureCategory | ::String), "failureCategory", converter: AWS::Resiliencehubv2::Converters::FailureCategory

    # The current status of the finding.
    member status : (AWS::Resiliencehubv2::FindingStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::FindingStatus

    # The reasoning behind the finding.
    member reasoning : ::String, "reasoning"

    # A user-provided comment about the finding.
    member comment : ::String, "comment"

    # The severity of the finding.
    member severity : (AWS::Resiliencehubv2::FindingSeverity | ::String), "severity", converter: AWS::Resiliencehubv2::Converters::FindingSeverity

    # The service functions associated with the finding.
    member service_functions : ::Array(::String), "serviceFunctions"

    # The policy component associated with the finding.
    member policy_component : (AWS::Resiliencehubv2::PolicyComponent | ::String), "policyComponent", converter: AWS::Resiliencehubv2::Converters::PolicyComponent

    # Infrastructure and code recommendations to address the finding.
    member infrastructure_and_code_recommendations : ::Array(AWS::Resiliencehubv2::InfrastructureAndCodeRecommendation), "infrastructureAndCodeRecommendations"

    # Observability recommendations to address the finding.
    member observability_recommendations : ::Array(AWS::Resiliencehubv2::ObservabilityRecommendation), "observabilityRecommendations"

    # Testing recommendations to address the finding.
    member testing_recommendations : ::Array(AWS::Resiliencehubv2::TestingRecommendation), "testingRecommendations"

    # The timestamp when the finding was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A deep link to an interactive DevOps Agent investigation seeded with
    # this finding. This value is null until DevOps Agent creates an
    # investigation.
    member investigation_deep_link : ::String, "investigationDeepLink"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::FindingSeverity, FindingSeverity,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::FindingStatus, FindingStatus,
    {Open, "OPEN", ""},
    {Resolved, "RESOLVED", ""},
    {Irrelevant, "IRRELEVANT", ""},
  )

  # Contains summary information about a finding.
  class FindingSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member service_arn : ::String, "serviceArn"

    # The unique identifier of the finding.
    member finding_id : ::String, "findingId"

    # The name of the finding.
    member name : ::String, "name"

    member description : ::String, "description"

    # The failure category of the finding.
    member failure_category : (AWS::Resiliencehubv2::FailureCategory | ::String), "failureCategory", converter: AWS::Resiliencehubv2::Converters::FailureCategory

    # The severity of the finding.
    member severity : (AWS::Resiliencehubv2::FindingSeverity | ::String), "severity", converter: AWS::Resiliencehubv2::Converters::FindingSeverity

    # The current status of the finding.
    member status : (AWS::Resiliencehubv2::FindingStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::FindingStatus

    # The policy component associated with the finding.
    member policy_component : (AWS::Resiliencehubv2::PolicyComponent | ::String), "policyComponent", converter: AWS::Resiliencehubv2::Converters::PolicyComponent

    # The timestamp when the finding was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A deep link to an interactive DevOps Agent investigation seeded with
    # this finding. This value is null until DevOps Agent creates an
    # investigation.
    member investigation_deep_link : ::String, "investigationDeepLink"

    define_shape_methods
  end

  class GetDependencyInsightsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    define_shape_methods
  end

  class GetDependencyInsightsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the dependency insights generation. Valid values:
    #
    # - IN_PROGRESS - Insights generation is in progress.
    # - COMPLETED - Insights generation completed successfully.
    # - FAILED - Insights generation failed. See errorCode and errorMessage
    #   for details.
    member status : (AWS::Resiliencehubv2::DependencyInsightsStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::DependencyInsightsStatus, required: true

    # A summary of the dependency insights for the service. This field is
    # not returned until the status is COMPLETED.
    member overview : ::String, "overview"

    # The list of dependency insights generated for the service. This field
    # is not returned until the status is COMPLETED.
    member insights : ::Array(AWS::Resiliencehubv2::DependencyInsight), "insights"

    # The timestamp when the dependency insights were generated.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The error code returned when insights generation failed. Valid values:
    #
    # - INSUFFICIENT_DATA - There was not enough dependency data to generate
    #   insights.
    # - LLM_GENERATION_FAILED - The insights could not be generated.
    # - INTERNAL_ERROR - An internal error occurred while generating
    #   insights.
    member error_code : (AWS::Resiliencehubv2::DependencyInsightsErrorCode | ::String), "errorCode", converter: AWS::Resiliencehubv2::Converters::DependencyInsightsErrorCode

    # A message describing why insights generation failed.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  class GetFailureModeFindingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the finding to retrieve.
    member finding_id : ::String, "findingId", ignore_serialize: true, required: true, http: {location: :query, wire: "findingId"}

    # **Required.**
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    define_shape_methods
  end

  class GetFailureModeFindingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The requested finding.
    member finding : AWS::Resiliencehubv2::Finding, "finding"

    define_shape_methods
  end

  class GetPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :query, wire: "policyArn"}

    define_shape_methods
  end

  class GetPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested resilience policy.
    member policy : AWS::Resiliencehubv2::Policy, "policy", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetResilienceScoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the service to retrieve the score for.
    member service_arn : ::String, "serviceArn", required: true

    # The signal settings of a proposed scoring configuration to preview.
    member signals : AWS::Resiliencehubv2::ScoringSignals, "signals"

    # The score thresholds of a proposed scoring configuration to preview.
    member score_thresholds : AWS::Resiliencehubv2::ScoreThresholds, "scoreThresholds"

    define_shape_methods
  end

  class GetResilienceScoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the service.
    member service_arn : ::String, "serviceArn", required: true

    # The resilience score of the service.
    member resilience_score : AWS::Resiliencehubv2::ResilienceScore, "resilienceScore"

    define_shape_methods
  end

  class GetScoringConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetScoringConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The active scoring configuration for your account.
    member scoring_configuration : AWS::Resiliencehubv2::ScoringConfiguration, "scoringConfiguration", required: true

    define_shape_methods
  end

  class GetServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    define_shape_methods
  end

  class GetServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested service.
    member service : AWS::Resiliencehubv2::Service, "service", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetSystemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member system_arn : ::String, "systemArn", ignore_serialize: true, required: true, http: {location: :query, wire: "systemArn"}

    define_shape_methods
  end

  class GetSystemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested system.
    member system : AWS::Resiliencehubv2::System, "system", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " system="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetTestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the test to retrieve.
    member test_id : ::String, "testId", ignore_serialize: true, required: true, http: {location: :query, wire: "testId"}

    # **Required.**
    # The ARN of the service the test belongs to.
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    define_shape_methods
  end

  class GetTestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested test.
    member test : AWS::Resiliencehubv2::Test, "test", required: true

    define_shape_methods
  end

  class GetTestRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the test run to retrieve.
    member test_run_id : ::String, "testRunId", ignore_serialize: true, required: true, http: {location: :query, wire: "testRunId"}

    # **Required.**
    # The ARN of the service the test run belongs to.
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    define_shape_methods
  end

  class GetTestRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested test run.
    member test_run : AWS::Resiliencehubv2::TestRun, "testRun", required: true

    define_shape_methods
  end

  class GetTestTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the test template to retrieve.
    member test_template_arn : ::String, "testTemplateArn", ignore_serialize: true, required: true, http: {location: :query, wire: "testTemplateArn"}

    # The version of the test template to retrieve. If you don't specify a
    # version, the operation returns the latest version.
    member test_template_version : ::String, "testTemplateVersion", ignore_serialize: true, http: {location: :query, wire: "testTemplateVersion"}

    define_shape_methods
  end

  class GetTestTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested test template.
    member test_template : AWS::Resiliencehubv2::TestTemplate, "testTemplate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " test_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetUserJourneyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member system_arn : ::String, "systemArn", ignore_serialize: true, required: true, http: {location: :query, wire: "systemArn"}

    # **Required.**
    # The identifier of the user journey to retrieve.
    member user_journey_id : ::String, "userJourneyId", ignore_serialize: true, required: true, http: {location: :query, wire: "userJourneyId"}

    define_shape_methods
  end

  class GetUserJourneyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested user journey.
    member user_journey : AWS::Resiliencehubv2::UserJourney, "userJourney", required: true

    define_shape_methods
  end

  class ImportAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member v1_app_arn : ::String, "v1AppArn", required: true

    member policy_arn : ::String, "policyArn"

    member kms_key_id : ::String, "kmsKeyId"

    # Whether to skip manually added resources during import.
    member skip_manually_added_resources : ::Bool, "skipManuallyAddedResources"

    # The systems to associate with the imported service.
    member associated_systems : ::Array(AWS::Resiliencehubv2::AssociatedSystem), "associatedSystems"

    member tags : ::Hash(::String, ::String), "tags"

    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " v1_app_arn="
      @v1_app_arn.inspect(io)
      io << ", policy_arn="
      @policy_arn.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", skip_manually_added_resources="
      @skip_manually_added_resources.inspect(io)
      io << ", associated_systems="
      @associated_systems.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class ImportAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The imported service.
    member service : AWS::Resiliencehubv2::Service, "service", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ImportPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member v1_policy_arn : ::String, "v1PolicyArn", required: true

    member kms_key_id : ::String, "kmsKeyId"

    # The availability SLO to set on the imported policy.
    member availability_slo : AWS::Resiliencehubv2::AvailabilitySlo, "availabilitySlo"

    # The multi-AZ disaster recovery approach for the imported policy.
    member multi_az_disaster_recovery_approach : (AWS::Resiliencehubv2::MultiAzDisasterRecoveryApproach | ::String), "multiAzDisasterRecoveryApproach", converter: AWS::Resiliencehubv2::Converters::MultiAzDisasterRecoveryApproach

    # The multi-Region disaster recovery approach for the imported policy.
    member multi_region_disaster_recovery_approach : (AWS::Resiliencehubv2::MultiRegionDisasterRecoveryApproach | ::String), "multiRegionDisasterRecoveryApproach", converter: AWS::Resiliencehubv2::Converters::MultiRegionDisasterRecoveryApproach

    member tags : ::Hash(::String, ::String), "tags"

    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " v1_policy_arn="
      @v1_policy_arn.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", availability_slo="
      @availability_slo.inspect(io)
      io << ", multi_az_disaster_recovery_approach="
      @multi_az_disaster_recovery_approach.inspect(io)
      io << ", multi_region_disaster_recovery_approach="
      @multi_region_disaster_recovery_approach.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class ImportPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The imported policy.
    member policy : AWS::Resiliencehubv2::Policy, "policy", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An infrastructure and code recommendation to address a finding.
  class InfrastructureAndCodeRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of suggested changes.
    member suggested_changes : ::Array(::String), "suggestedChanges"

    define_shape_methods
  end

  # Identifies an input source by its identifier and type.
  class InputSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the input source.
    member identifier : ::String, "identifier", required: true

    # **Required.**
    # The type of the input source.
    member type_ : (AWS::Resiliencehubv2::InputSourceType | ::String), "type", converter: AWS::Resiliencehubv2::Converters::InputSourceType, required: true

    define_shape_methods
  end

  # Contains summary information about an input source for a service.
  class InputSourceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the input source.
    member input_source_id : ::String, "inputSourceId", required: true

    # The type of the input source.
    member type_ : (AWS::Resiliencehubv2::InputSourceType | ::String), "type", converter: AWS::Resiliencehubv2::Converters::InputSourceType

    # The resource tags used for discovery, if this input source uses tags.
    member resource_tags : ::Array(AWS::Resiliencehubv2::ResourceTag), "resourceTags"

    member cfn_stack_arn : ::String, "cfnStackArn"

    member tf_state_file_url : ::String, "tfStateFileUrl"

    # The Amazon EKS configuration, if this input source uses EKS.
    member eks : AWS::Resiliencehubv2::EksSource, "eks"

    member design_file_s3_url : ::String, "designFileS3Url"

    # The timestamp when the input source was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input_source_id="
      @input_source_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", resource_tags="
      @resource_tags.inspect(io)
      io << ", cfn_stack_arn="
      @cfn_stack_arn.inspect(io)
      io << ", tf_state_file_url="
      @tf_state_file_url.inspect(io)
      io << ", eks="
      io << "[REDACTED]"
      io << ", design_file_s3_url="
      @design_file_s3_url.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::InputSourceType, InputSourceType,
    {CfnStack, "CFN_STACK", ""},
    {Tags, "TAGS", ""},
    {Eks, "EKS", ""},
    {Terraform, "TERRAFORM", ""},
    {DesignFile, "DESIGN_FILE", ""},
    {Monitoring, "MONITORING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::InsightsCategory, InsightsCategory,
    {CrossRegion, "CROSS_REGION", ""},
    {NewDependency, "NEW_DEPENDENCY", ""},
    {ThirdParty, "THIRD_PARTY", ""},
    {UnevenUsage, "UNEVEN_USAGE", ""},
    {AwsService, "AWS_SERVICE", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Internal service error.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListAssertionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    # Filter assertions by source type.
    member source : (AWS::Resiliencehubv2::AssertionSource | ::String), "source", converter: AWS::Resiliencehubv2::Converters::AssertionSource, ignore_serialize: true, http: {location: :query, wire: "source"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAssertionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of assertions.
    member assertions : ::Array(AWS::Resiliencehubv2::Assertion), "assertions", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDependenciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member service_arn : ::String, "serviceArn", ignore_serialize: true, http: {location: :query, wire: "serviceArn"}

    # The start time for the dependency query range.
    member query_range_start_time : ::Time, "queryRangeStartTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "queryRangeStartTime"}

    # The end time for the dependency query range.
    member query_range_end_time : ::Time, "queryRangeEndTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "queryRangeEndTime"}

    # The granularity for the dependency query range.
    member query_range_granularity : (AWS::Resiliencehubv2::QueryGranularity | ::String), "queryRangeGranularity", converter: AWS::Resiliencehubv2::Converters::QueryGranularity, ignore_serialize: true, http: {location: :query, wire: "queryRangeGranularity"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDependenciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of dependency summaries.
    member dependency_summaries : ::Array(AWS::Resiliencehubv2::DependencySummary), "dependencySummaries", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFailureModeAssessmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    # Specifies the assessment statuses to include in the results.
    member assessment_statuses : ::Array((AWS::Resiliencehubv2::AssessmentStatus | ::String)), "assessmentStatuses", converter: ::JSON::ArrayConverter(AWS::Resiliencehubv2::Converters::AssessmentStatus), ignore_serialize: true, http: {location: :query, wire: "assessmentStatuses", list: true}

    # Specifies that only assessments that started at or after this
    # timestamp appear in the results.
    member started_after : ::Time, "startedAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "startedAfter"}

    # Specifies that only assessments that ended at or before this timestamp
    # appear in the results.
    member ended_before : ::Time, "endedBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "endedBefore"}

    # The field to use for sorting failure mode assessments.
    member sort_by : (AWS::Resiliencehubv2::AssessmentSortField | ::String), "sortBy", converter: AWS::Resiliencehubv2::Converters::AssessmentSortField, ignore_serialize: true, http: {location: :query, wire: "sortBy"}

    # The sort order for results.
    member sort_order : (AWS::Resiliencehubv2::SortOrder | ::String), "sortOrder", converter: AWS::Resiliencehubv2::Converters::SortOrder, ignore_serialize: true, http: {location: :query, wire: "sortOrder"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListFailureModeAssessmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of assessment summaries.
    member assessment_summaries : ::Array(AWS::Resiliencehubv2::AssessmentSummary), "assessmentSummaries", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFailureModeFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    # Filter findings by severity.
    member severity : (AWS::Resiliencehubv2::FindingSeverity | ::String), "severity", converter: AWS::Resiliencehubv2::Converters::FindingSeverity, ignore_serialize: true, http: {location: :query, wire: "severity"}

    # Filter findings by failure category.
    member failure_category : (AWS::Resiliencehubv2::FailureCategory | ::String), "failureCategory", converter: AWS::Resiliencehubv2::Converters::FailureCategory, ignore_serialize: true, http: {location: :query, wire: "failureCategory"}

    # Filter findings by status.
    member status : (AWS::Resiliencehubv2::FindingStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::FindingStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListFailureModeFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of finding summaries.
    member findings_summary : ::Array(AWS::Resiliencehubv2::FindingSummary), "findingsSummary", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListInputSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    # Filter input sources by type.
    member type_ : (AWS::Resiliencehubv2::InputSourceType | ::String), "type", converter: AWS::Resiliencehubv2::Converters::InputSourceType, ignore_serialize: true, http: {location: :query, wire: "type"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListInputSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of input source summaries.
    member input_source_summaries : ::Array(AWS::Resiliencehubv2::InputSourceSummary), "inputSourceSummaries", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input_source_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier of the account that owns the policies to include in the
    # results.
    member account_id : ::String, "accountId", ignore_serialize: true, http: {location: :query, wire: "accountId"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of policy summaries.
    member policy_summaries : ::Array(AWS::Resiliencehubv2::PolicySummary), "policySummaries", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPolicyEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :query, wire: "policyArn"}

    # The type of events to include in the results.
    member event_types : ::Array((AWS::Resiliencehubv2::PolicyEventType | ::String)), "eventTypes", converter: ::JSON::ArrayConverter(AWS::Resiliencehubv2::Converters::PolicyEventType), ignore_serialize: true, http: {location: :query, wire: "eventTypes", list: true}

    # The start time for filtering events.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "startTime"}

    # The end time for filtering events.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "endTime"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListPolicyEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of policy events.
    member events : ::Array(AWS::Resiliencehubv2::PolicyEvent), "events", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListReportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional. If not provided, lists all reports owned by the account.
    member service_arn : ::String, "serviceArn", ignore_serialize: true, http: {location: :query, wire: "serviceArn"}

    # Filter reports by type.
    member report_type : (AWS::Resiliencehubv2::ReportType | ::String), "reportType", converter: AWS::Resiliencehubv2::Converters::ReportType, ignore_serialize: true, http: {location: :query, wire: "reportType"}

    member test_run_id : ::String, "testRunId", ignore_serialize: true, http: {location: :query, wire: "testRunId"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListReportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of report generation results.
    member report_generation_results : ::Array(AWS::Resiliencehubv2::ReportGenerationResult), "reportGenerationResults", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResolvedTestRunTargetResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the test run to list resolved target resources for.
    member test_run_id : ::String, "testRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "testRunId"}

    # **Required.**
    # The ARN of the service the test run belongs to.
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListResolvedTestRunTargetResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of resolved target resources.
    member resolved_target_resources : ::Array(AWS::Resiliencehubv2::ResolvedTargetResource), "resolvedTargetResources", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    # Filter resources by service function identifier.
    member service_function_id : ::String, "serviceFunctionId", ignore_serialize: true, http: {location: :query, wire: "serviceFunctionId"}

    # Filter resources by AWS Region.
    member aws_region : ::String, "awsRegion", ignore_serialize: true, http: {location: :query, wire: "awsRegion"}

    # The CloudFormation resource types to include in the response.
    member resource_types : ::Array(::String), "resourceTypes", ignore_serialize: true, http: {location: :query, wire: "resourceTypes", list: true}

    # Specifies whether to filter non-billable resources. When true (the
    # default), the operation returns only billable resources.
    member billable : ::Bool, "billable", ignore_serialize: true, http: {location: :query, wire: "billable"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The service function identifier for the returned resources.
    member service_function_id : ::String, "serviceFunctionId"

    # The list of service resources.
    member service_resources : ::Array(AWS::Resiliencehubv2::ServiceResource), "serviceResources"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServiceEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    # The type of events to include in the results.
    member event_types : ::Array((AWS::Resiliencehubv2::ServiceEventType | ::String)), "eventTypes", converter: ::JSON::ArrayConverter(AWS::Resiliencehubv2::Converters::ServiceEventType), ignore_serialize: true, http: {location: :query, wire: "eventTypes", list: true}

    # The start time for filtering events.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "startTime"}

    # The end time for filtering events.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "endTime"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListServiceEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of service events.
    member events : ::Array(AWS::Resiliencehubv2::ServiceEvent), "events", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServiceFunctionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListServiceFunctionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of service functions.
    member service_functions : ::Array(AWS::Resiliencehubv2::ServiceFunction), "serviceFunctions", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServiceScoreEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the service to list score events for.
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    # The start time for filtering events.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "startTime"}

    # The end time for filtering events.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "endTime"}

    # The maximum number of events to return, from 1 to 100. The default is
    # 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListServiceScoreEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of score events.
    member events : ::Array(AWS::Resiliencehubv2::ServiceScoreEvent), "events", required: true

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServiceTopologyEdgesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListServiceTopologyEdgesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of service topology edge summaries.
    member service_topology_edge_summaries : ::Array(AWS::Resiliencehubv2::ServiceTopologyEdgeSummary), "serviceTopologyEdgeSummaries"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member system_arn : ::String, "systemArn", ignore_serialize: true, http: {location: :query, wire: "systemArn"}

    # Filter services by user journey identifier.
    member user_journey_id : ::String, "userJourneyId", ignore_serialize: true, http: {location: :query, wire: "userJourneyId"}

    # Filter services by organizational unit (OU) identifier.
    member ou_id : ::String, "ouId", ignore_serialize: true, http: {location: :query, wire: "ouId"}

    # Filter services by AWS account ID.
    member account_id : ::String, "accountId", ignore_serialize: true, http: {location: :query, wire: "accountId"}

    # Filter services by assessment status.
    member assessment_status : (AWS::Resiliencehubv2::AssessmentStatus | ::String), "assessmentStatus", converter: AWS::Resiliencehubv2::Converters::AssessmentStatus, ignore_serialize: true, http: {location: :query, wire: "assessmentStatus"}

    member policy_arn : ::String, "policyArn", ignore_serialize: true, http: {location: :query, wire: "policyArn"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListServicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of service summaries.
    member service_summaries : ::Array(AWS::Resiliencehubv2::ServiceSummary), "serviceSummaries", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSystemEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member system_arn : ::String, "systemArn", ignore_serialize: true, required: true, http: {location: :query, wire: "systemArn"}

    # The type of events to include in the results.
    member event_types : ::Array((AWS::Resiliencehubv2::SystemEventType | ::String)), "eventTypes", converter: ::JSON::ArrayConverter(AWS::Resiliencehubv2::Converters::SystemEventType), ignore_serialize: true, http: {location: :query, wire: "eventTypes", list: true}

    # The start time for filtering events.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "startTime"}

    # The end time for filtering events.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "endTime"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListSystemEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of system events.
    member events : ::Array(AWS::Resiliencehubv2::SystemEvent), "events", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSystemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter systems by organizational unit (OU) identifier.
    member ou_id : ::String, "ouId", ignore_serialize: true, http: {location: :query, wire: "ouId"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListSystemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of system summaries.
    member system_summaries : ::Array(AWS::Resiliencehubv2::SystemSummary), "systemSummaries", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListTestRunDependenciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the test run to list dependencies for.
    member test_run_id : ::String, "testRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "testRunId"}

    # **Required.**
    # The ARN of the service the test run belongs to.
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTestRunDependenciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of dependencies the test run blocked.
    member dependencies : ::Array(AWS::Resiliencehubv2::TestRunDependencySummary), "dependencies", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTestRunEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the test run to list events for.
    member test_run_id : ::String, "testRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "testRunId"}

    # **Required.**
    # The ARN of the service the test run belongs to.
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    # Return events at or after this timestamp.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "startedAt"}

    # Return events at or before this timestamp.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "endedAt"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTestRunEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of test run events.
    member events : ::Array(AWS::Resiliencehubv2::TestRunEvent), "events", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTestRunSourceEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the test run to list source events for.
    member test_run_id : ::String, "testRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "testRunId"}

    # **Required.**
    # The ARN of the service the test run belongs to.
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    # **Required.**
    # The ARN of the monitoring source to list events for, such as the ARN
    # of a CloudWatch alarm. If the source was not monitored during the test
    # run, the response is an empty list.
    member source_arn : ::String, "sourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "sourceArn"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTestRunSourceEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of source events, in chronological order.
    member test_run_source_events : ::Array(AWS::Resiliencehubv2::TestRunSourceEvent), "testRunSourceEvents", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTestRunSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the test run to list sources for.
    member test_run_id : ::String, "testRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "testRunId"}

    # **Required.**
    # The ARN of the service the test run belongs to.
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    # Filter sources by type.
    member type_ : (AWS::Resiliencehubv2::TestRunSourceType | ::String), "type", converter: AWS::Resiliencehubv2::Converters::TestRunSourceType, ignore_serialize: true, http: {location: :query, wire: "type"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTestRunSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of monitoring source snapshots.
    member test_run_sources : ::Array(AWS::Resiliencehubv2::TestRunSourceSummary::Type), "testRunSources", converter: AWS::Resiliencehubv2::TestRunSourceSummary::JSONArrayConverter, required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTestRunsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the service to list test runs for.
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    # Filter test runs by test identifier.
    member test_id : ::String, "testId", ignore_serialize: true, http: {location: :query, wire: "testId"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTestRunsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of test run summaries.
    member test_runs : ::Array(AWS::Resiliencehubv2::TestRunSummary), "testRuns", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTestSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the test to list sources for.
    member test_id : ::String, "testId", ignore_serialize: true, required: true, http: {location: :label, wire: "testId"}

    # **Required.**
    # The ARN of the service the test belongs to.
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    # Filter sources by type.
    member type_ : (AWS::Resiliencehubv2::TestSourceType | ::String), "type", converter: AWS::Resiliencehubv2::Converters::TestSourceType, ignore_serialize: true, http: {location: :query, wire: "type"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTestSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of configured monitoring sources.
    member test_sources : ::Array(AWS::Resiliencehubv2::TestSourceSummary::Type), "testSources", converter: AWS::Resiliencehubv2::TestSourceSummary::JSONArrayConverter, required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTestTemplateVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the test template to list versions for.
    member test_template_arn : ::String, "testTemplateArn", ignore_serialize: true, required: true, http: {location: :query, wire: "testTemplateArn"}

    # The maximum number of results to return in a single call. The default
    # is 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTestTemplateVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The versions of the test template.
    member test_template_versions : ::Array(AWS::Resiliencehubv2::TestTemplateVersionSummary), "testTemplateVersions", required: true

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTestTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters the test templates by where they come from. If you don't
    # specify a source, the operation returns test templates from all
    # sources.
    member source : (AWS::Resiliencehubv2::TestTemplateSource | ::String), "source", converter: AWS::Resiliencehubv2::Converters::TestTemplateSource, ignore_serialize: true, http: {location: :query, wire: "source"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTestTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of test template summaries.
    member test_templates : ::Array(AWS::Resiliencehubv2::TestTemplateSummary), "testTemplates", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTestsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the service to list tests for.
    member service_arn : ::String, "serviceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "serviceArn"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of test summaries.
    member tests : ::Array(AWS::Resiliencehubv2::TestSummary), "tests", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListUserJourneysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member system_arn : ::String, "systemArn", ignore_serialize: true, required: true, http: {location: :query, wire: "systemArn"}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListUserJourneysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of user journey summaries.
    member user_journey_summaries : ::Array(AWS::Resiliencehubv2::UserJourneySummary), "userJourneySummaries", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Configuration for test execution logging destinations.
  class LoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the S3 bucket for log delivery.
    member s3_bucket_name : ::String, "s3BucketName"

    # The ARN of the CloudWatch Logs log group for log delivery.
    member cloud_watch_log_group_arn : ::String, "cloudWatchLogGroupArn"

    # The version of the log schema.
    member log_schema_version : ::String, "logSchemaVersion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::MultiAzDisasterRecoveryApproach, MultiAzDisasterRecoveryApproach,
    {ActiveActive, "ACTIVE_ACTIVE", ""},
    {HotStandby, "HOT_STANDBY", ""},
    {WarmStandby, "WARM_STANDBY", ""},
    {PilotLight, "PILOT_LIGHT", ""},
    {BackupAndRestore, "BACKUP_AND_RESTORE", ""},
  )

  # Defines the multi-AZ disaster recovery targets for a resilience policy.
  class MultiAzTargets
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the recovery time objective (RTO) target for multiple
    # Availability Zones (multi-AZ), in minutes. This is the longest time
    # that your workload can take to recover if an Availability Zone fails.
    # Valid values are 0–129,600 (90 days).
    member rto_in_minutes : ::Int32, "rtoInMinutes"

    # Specifies the recovery point objective (RPO) target for multiple
    # Availability Zones (multi-AZ), in minutes. This is the most data loss,
    # measured in time, that your workload can tolerate if an Availability
    # Zone fails. Valid values are 0–129,600 (90 days).
    member rpo_in_minutes : ::Int32, "rpoInMinutes"

    # The disaster recovery approach for multi-AZ.
    member disaster_recovery_approach : (AWS::Resiliencehubv2::MultiAzDisasterRecoveryApproach | ::String), "disasterRecoveryApproach", converter: AWS::Resiliencehubv2::Converters::MultiAzDisasterRecoveryApproach

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::MultiRegionDisasterRecoveryApproach, MultiRegionDisasterRecoveryApproach,
    {ActiveActive, "ACTIVE_ACTIVE", ""},
    {HotStandby, "HOT_STANDBY", ""},
    {WarmStandby, "WARM_STANDBY", ""},
    {PilotLight, "PILOT_LIGHT", ""},
    {BackupAndRestore, "BACKUP_AND_RESTORE", ""},
  )

  # Defines the multi-Region disaster recovery targets for a resilience
  # policy.
  class MultiRegionTargets
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the recovery time objective (RTO) target for multi-Region,
    # in minutes. This is the longest time that your workload can take to
    # recover if a Region fails. Valid values are 0–129,600 (90 days).
    member rto_in_minutes : ::Int32, "rtoInMinutes"

    # Specifies the recovery point objective (RPO) target for multi-Region,
    # in minutes. This is the most data loss, measured in time, that your
    # workload can tolerate if a Region fails. Valid values are 0–129,600
    # (90 days).
    member rpo_in_minutes : ::Int32, "rpoInMinutes"

    # The disaster recovery approach for multi-Region.
    member disaster_recovery_approach : (AWS::Resiliencehubv2::MultiRegionDisasterRecoveryApproach | ::String), "disasterRecoveryApproach", converter: AWS::Resiliencehubv2::Converters::MultiRegionDisasterRecoveryApproach

    define_shape_methods
  end

  # Identifies an observability alarm by its ARN.
  class ObservabilityAlarmInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the CloudWatch alarm.
    member alarm_arn : ::String, "alarmArn", required: true

    define_shape_methods
  end

  # Summary information about a configured observability alarm.
  class ObservabilityAlarmSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the CloudWatch alarm.
    member alarm_arn : ::String, "alarmArn", required: true

    # **Required.**
    # The name of the CloudWatch alarm.
    member alarm_name : ::String, "alarmName", required: true

    # **Required.**
    # The Region of the CloudWatch alarm.
    member region : ::String, "region", required: true

    # **Required.**
    # The account ID that owns the CloudWatch alarm.
    member account_id : ::String, "accountId", required: true

    # The timestamp when the source was configured.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # An observability recommendation to address a finding.
  class ObservabilityRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of suggested observability changes.
    member suggested_changes : ::Array(::String), "suggestedChanges"

    define_shape_methods
  end

  # The data type of a test template parameter.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::ParameterType, ParameterType,
    {String, "STRING", ""},
    {StringList, "STRING_LIST", ""},
    {Integer, "INTEGER", ""},
  )

  # Defines the permission model for a service.
  class PermissionModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member invoker_role_name : ::String, "invokerRoleName", required: true

    # The list of cross-account IAM role ARNs.
    member cross_account_roles : ::Array(AWS::Resiliencehubv2::CrossAccountRole), "crossAccountRoles"

    define_shape_methods
  end

  # Represents a resilience policy that defines availability and disaster
  # recovery requirements.
  class Policy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    member name : ::String, "name", required: true

    member description : ::String, "description"

    # The availability SLO defined in the policy.
    member availability_slo : AWS::Resiliencehubv2::AvailabilitySlo, "availabilitySlo"

    # The multi-AZ disaster recovery targets defined in the policy.
    member multi_az : AWS::Resiliencehubv2::MultiAzTargets, "multiAz"

    # The multi-Region disaster recovery targets defined in the policy.
    member multi_region : AWS::Resiliencehubv2::MultiRegionTargets, "multiRegion"

    # The data recovery targets defined in the policy.
    member data_recovery : AWS::Resiliencehubv2::DataRecoveryTargets, "dataRecovery"

    # Specifies whether cross-account sharing is enabled.
    member sharing_enabled : ::Bool, "sharingEnabled"

    # The identifier of the organization this policy is shared with.
    member organization_id : ::String, "organizationId"

    member kms_key_id : ::String, "kmsKeyId"

    member tags : ::Hash(::String, ::String), "tags"

    # The number of services associated with this policy.
    member associated_service_count : ::Int32, "associatedServiceCount"

    # The timestamp when the policy was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the policy was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_arn="
      @policy_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", availability_slo="
      @availability_slo.inspect(io)
      io << ", multi_az="
      @multi_az.inspect(io)
      io << ", multi_region="
      @multi_region.inspect(io)
      io << ", data_recovery="
      @data_recovery.inspect(io)
      io << ", sharing_enabled="
      @sharing_enabled.inspect(io)
      io << ", organization_id="
      @organization_id.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", associated_service_count="
      @associated_service_count.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # Defines the settings of the policy achievability signal.
  class PolicyAchievabilitySignal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The enablement status of the signal.
    member status : (AWS::Resiliencehubv2::EnablementStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::EnablementStatus

    # The weight of the signal in the resilience score.
    member weight : ::Int32, "weight"

    define_shape_methods
  end

  # Contains details about the service that started using the policy, such
  # as the account that owns the service.
  class PolicyAttachedToServiceMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member service_arn : ::String, "serviceArn"

    # The account that owns the service.
    member account_id : ::String, "accountId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::PolicyComponent, PolicyComponent,
    {AvailabilitySlo, "AVAILABILITY_SLO", ""},
    {MultiAzDisasterRecovery, "MULTI_AZ_DISASTER_RECOVERY", ""},
    {MultiRegionDisasterRecovery, "MULTI_REGION_DISASTER_RECOVERY", ""},
    {DataRecovery, "DATA_RECOVERY", ""},
  )

  # Contains details about a policy that was deleted, including the number
  # of services that were affected.
  class PolicyDeletedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of services that were using the policy when it was deleted.
    member affected_service_count : ::Int32, "affectedServiceCount"

    define_shape_methods
  end

  # Contains details about the service that stopped using the policy, such
  # as the account that owns the service.
  class PolicyDetachedFromServiceMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member service_arn : ::String, "serviceArn"

    # The account that owns the service.
    member account_id : ::String, "accountId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::PolicyDisassociationReason, PolicyDisassociationReason,
    {ReplacedByUpdate, "REPLACED_BY_UPDATE", ""},
    {SharingRevoked, "SHARING_REVOKED", ""},
    {PolicyDeleted, "POLICY_DELETED", ""},
  )

  # An event on the timeline of a resilience policy.
  class PolicyEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the event.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The time the event occurred.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of the event.
    member event_type : (AWS::Resiliencehubv2::PolicyEventType | ::String), "eventType", converter: AWS::Resiliencehubv2::Converters::PolicyEventType, required: true

    # **Required.**
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    member actor : AWS::Resiliencehubv2::EventActor, "actor", required: true

    # **Required.**
    # The details of the event.
    member event_details : AWS::Resiliencehubv2::PolicyEventDetails, "eventDetails", required: true

    define_shape_methods
  end

  # Contains the title, description, and event-specific metadata for a
  # single event on the timeline of a resilience policy.
  class PolicyEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A short summary of the event.
    member title : ::String, "title", required: true

    # **Required.**
    # A description of the event.
    member description : ::String, "description", required: true

    # The event-specific metadata, with one member populated according to
    # the event type.
    member event_metadata : AWS::Resiliencehubv2::PolicyEventMetadata::Type, "eventMetadata", converter: AWS::Resiliencehubv2::PolicyEventMetadata

    define_shape_methods
  end

  # Contains the event-specific metadata for a policy event. Exactly one
  # member is populated, according to the event type.
  #
  # - policyAttachedToService — a service started using the policy.
  # - policyDetachedFromService — a service stopped using the policy.
  # - policySharingRevoked — cross-account sharing was disabled for the
  #   policy.
  # - policyDeleted — the policy was deleted.
  module PolicyEventMetadata
    module Readers
      define_variant_readers(
        {as_policy_attached_to_service, Variants::PolicyAttachedToService, AWS::Resiliencehubv2::PolicyAttachedToServiceMetadata},
        {as_policy_detached_from_service, Variants::PolicyDetachedFromService, AWS::Resiliencehubv2::PolicyDetachedFromServiceMetadata},
        {as_policy_sharing_revoked, Variants::PolicySharingRevoked, AWS::Resiliencehubv2::PolicySharingRevokedMetadata},
        {as_policy_deleted, Variants::PolicyDeleted, AWS::Resiliencehubv2::PolicyDeletedMetadata},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains details about the service that started using the policy, such
      # as the account that owns the service.
      class PolicyAttachedToService
        getter value : AWS::Resiliencehubv2::PolicyAttachedToServiceMetadata

        def initialize(@value : AWS::Resiliencehubv2::PolicyAttachedToServiceMetadata)
        end

        include Readers
        override_variant_reader(as_policy_attached_to_service, AWS::Resiliencehubv2::PolicyAttachedToServiceMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::PolicyAttachedToServiceMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains details about the service that stopped using the policy, such
      # as the account that owns the service.
      class PolicyDetachedFromService
        getter value : AWS::Resiliencehubv2::PolicyDetachedFromServiceMetadata

        def initialize(@value : AWS::Resiliencehubv2::PolicyDetachedFromServiceMetadata)
        end

        include Readers
        override_variant_reader(as_policy_detached_from_service, AWS::Resiliencehubv2::PolicyDetachedFromServiceMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::PolicyDetachedFromServiceMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains details about a policy for which organization sharing was
      # revoked, including the number of services that were affected.
      class PolicySharingRevoked
        getter value : AWS::Resiliencehubv2::PolicySharingRevokedMetadata

        def initialize(@value : AWS::Resiliencehubv2::PolicySharingRevokedMetadata)
        end

        include Readers
        override_variant_reader(as_policy_sharing_revoked, AWS::Resiliencehubv2::PolicySharingRevokedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::PolicySharingRevokedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains details about a policy that was deleted, including the number
      # of services that were affected.
      class PolicyDeleted
        getter value : AWS::Resiliencehubv2::PolicyDeletedMetadata

        def initialize(@value : AWS::Resiliencehubv2::PolicyDeletedMetadata)
        end

        include Readers
        override_variant_reader(as_policy_deleted, AWS::Resiliencehubv2::PolicyDeletedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::PolicyDeletedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PolicyAttachedToService | Variants::PolicyDetachedFromService | Variants::PolicySharingRevoked | Variants::PolicyDeleted | Unknown

    define_variant_factories(
      {policy_attached_to_service, PolicyAttachedToService, AWS::Resiliencehubv2::PolicyAttachedToServiceMetadata},
      {policy_detached_from_service, PolicyDetachedFromService, AWS::Resiliencehubv2::PolicyDetachedFromServiceMetadata},
      {policy_sharing_revoked, PolicySharingRevoked, AWS::Resiliencehubv2::PolicySharingRevokedMetadata},
      {policy_deleted, PolicyDeleted, AWS::Resiliencehubv2::PolicyDeletedMetadata},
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
                 when "policyAttachedToService"   then Variants::PolicyAttachedToService.new(pull)
                 when "policyDetachedFromService" then Variants::PolicyDetachedFromService.new(pull)
                 when "policySharingRevoked"      then Variants::PolicySharingRevoked.new(pull)
                 when "policyDeleted"             then Variants::PolicyDeleted.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PolicyEventMetadata",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PolicyEventMetadata",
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
              in Variants::PolicyAttachedToService   then "policyAttachedToService"
              in Variants::PolicyDetachedFromService then "policyDetachedFromService"
              in Variants::PolicySharingRevoked      then "policySharingRevoked"
              in Variants::PolicyDeleted             then "policyDeleted"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Resiliencehubv2::PolicyEventMetadata::Unknown"))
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
        pull.read_array { arr << ::AWS::Resiliencehubv2::PolicyEventMetadata.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Resiliencehubv2::PolicyEventMetadata.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Resiliencehubv2::PolicyEventMetadata.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Resiliencehubv2::PolicyEventMetadata.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::PolicyEventType, PolicyEventType,
    {PolicyAttachedToService, "POLICY_ATTACHED_TO_SERVICE", ""},
    {PolicyDetachedFromService, "POLICY_DETACHED_FROM_SERVICE", ""},
    {PolicySharingRevoked, "POLICY_SHARING_REVOKED", ""},
    {PolicyDeleted, "POLICY_DELETED", ""},
  )

  # Contains details about a policy for which organization sharing was
  # revoked, including the number of services that were affected.
  class PolicySharingRevokedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of services that were using the policy when sharing was
    # revoked.
    member affected_service_count : ::Int32, "affectedServiceCount"

    define_shape_methods
  end

  # Contains summary information about a resilience policy.
  class PolicySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    member name : ::String, "name", required: true

    # The availability SLO defined in the policy.
    member availability_slo : AWS::Resiliencehubv2::AvailabilitySlo, "availabilitySlo"

    # The multi-AZ disaster recovery targets defined in the policy.
    member multi_az : AWS::Resiliencehubv2::MultiAzTargets, "multiAz"

    # The multi-Region disaster recovery targets defined in the policy.
    member multi_region : AWS::Resiliencehubv2::MultiRegionTargets, "multiRegion"

    # The data recovery targets defined in the policy.
    member data_recovery : AWS::Resiliencehubv2::DataRecoveryTargets, "dataRecovery"

    # Specifies whether cross-account sharing is enabled.
    member sharing_enabled : ::Bool, "sharingEnabled"

    # The identifier of the organization this policy is shared with.
    member organization_id : ::String, "organizationId"

    # The number of services associated with this policy.
    member associated_service_count : ::Int32, "associatedServiceCount"

    # The timestamp when the policy was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the policy was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::PolicyValueSource, PolicyValueSource,
    {Self, "SELF", ""},
    {CrossAccount, "CROSS_ACCOUNT", ""},
  )

  class PutScoringConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The enablement status of scoring for your account.
    member status : (AWS::Resiliencehubv2::EnablementStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::EnablementStatus, required: true

    # **Required.**
    # The scope of the scoring configuration.
    member scope : (AWS::Resiliencehubv2::ScoringConfigurationScope | ::String), "scope", converter: AWS::Resiliencehubv2::Converters::ScoringConfigurationScope, required: true

    # The settings of the signals that contribute to the resilience score.
    member signals : AWS::Resiliencehubv2::ScoringSignals, "signals"

    # The score thresholds that define the score bands.
    member score_thresholds : AWS::Resiliencehubv2::ScoreThresholds, "scoreThresholds"

    define_shape_methods
  end

  class PutScoringConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The saved scoring configuration.
    member scoring_configuration : AWS::Resiliencehubv2::ScoringConfiguration, "scoringConfiguration", required: true

    define_shape_methods
  end

  class PutTestSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the test to add sources to.
    member test_id : ::String, "testId", required: true

    # **Required.**
    # The ARN of the service the test belongs to.
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The monitoring sources to add or update.
    member test_sources : ::Array(AWS::Resiliencehubv2::TestSourceInput::Type), "testSources", converter: AWS::Resiliencehubv2::TestSourceInput::JSONArrayConverter, required: true

    define_shape_methods
  end

  class PutTestSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A data point in a dependency query range.
  class QueryDataPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamp of the data point.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The number of queries at this data point.
    member query_count : ::Int64, "queryCount", required: true

    # The number of distinct resources that the dependency's DNS queries are
    # attributed to in the data point's period. For an hourly data point,
    # the count is exact. For a daily data point, a count above 25 can be a
    # lower bound.
    member attributed_resource_count : ::Int32, "attributedResourceCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::QueryGranularity, QueryGranularity,
    {Hourly, "HOURLY", ""},
    {Daily, "DAILY", ""},
  )

  # Defines a time range for dependency query data.
  class QueryRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start time of the query range.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end time of the query range.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The granularity of the query range data points.
    member granularity : (AWS::Resiliencehubv2::QueryGranularity | ::String), "granularity", converter: AWS::Resiliencehubv2::Converters::QueryGranularity, required: true

    # **Required.**
    # The data points within the query range.
    member data_points : ::Array(AWS::Resiliencehubv2::QueryDataPoint), "dataPoints", required: true

    define_shape_methods
  end

  # Error codes for failed report generation.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::ReportGenerationErrorCode, ReportGenerationErrorCode,
    {InsufficientPermissions, "INSUFFICIENT_PERMISSIONS", ""},
    {ConfigurationError, "CONFIGURATION_ERROR", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  # Result of a report generation attempt.
  class ReportGenerationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the generated report.
    member report_type : (AWS::Resiliencehubv2::ReportType | ::String), "reportType", converter: AWS::Resiliencehubv2::Converters::ReportType, required: true

    # **Required.**
    # The status of the report generation.
    member status : (AWS::Resiliencehubv2::ReportGenerationStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::ReportGenerationStatus, required: true

    # The service this report was generated for.
    member service_arn : ::String, "serviceArn"

    # Present for FAILURE_MODE reports.
    member assessment_id : ::String, "assessmentId"

    member test_run_id : ::String, "testRunId"

    member test_template_arn : ::String, "testTemplateArn"

    # The timestamp when the report was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # Present when status is SUCCEEDED or FAILED.
    member report_output : AWS::Resiliencehubv2::ReportOutput::Type, "reportOutput", converter: AWS::Resiliencehubv2::ReportOutput

    define_shape_methods
  end

  # Status of report generation.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::ReportGenerationStatus, ReportGenerationStatus,
    {Pending, "PENDING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # Union of possible report outputs.
  module ReportOutput
    module Readers
      define_variant_readers(
        {as_s3_report_output, Variants::S3ReportOutput, AWS::Resiliencehubv2::S3ReportOutput},
        {as_failed_report_output, Variants::FailedReportOutput, AWS::Resiliencehubv2::FailedReportOutput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The S3 location where the report was written.
      class S3ReportOutput
        getter value : AWS::Resiliencehubv2::S3ReportOutput

        def initialize(@value : AWS::Resiliencehubv2::S3ReportOutput)
        end

        include Readers
        override_variant_reader(as_s3_report_output, AWS::Resiliencehubv2::S3ReportOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::S3ReportOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details when report generation failed.
      class FailedReportOutput
        getter value : AWS::Resiliencehubv2::FailedReportOutput

        def initialize(@value : AWS::Resiliencehubv2::FailedReportOutput)
        end

        include Readers
        override_variant_reader(as_failed_report_output, AWS::Resiliencehubv2::FailedReportOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::FailedReportOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3ReportOutput | Variants::FailedReportOutput | Unknown

    define_variant_factories(
      {s3_report_output, S3ReportOutput, AWS::Resiliencehubv2::S3ReportOutput},
      {failed_report_output, FailedReportOutput, AWS::Resiliencehubv2::FailedReportOutput},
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
                 when "s3ReportOutput"     then Variants::S3ReportOutput.new(pull)
                 when "failedReportOutput" then Variants::FailedReportOutput.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ReportOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ReportOutput",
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
              in Variants::S3ReportOutput     then "s3ReportOutput"
              in Variants::FailedReportOutput then "failedReportOutput"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Resiliencehubv2::ReportOutput::Unknown"))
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
        pull.read_array { arr << ::AWS::Resiliencehubv2::ReportOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Resiliencehubv2::ReportOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Resiliencehubv2::ReportOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Resiliencehubv2::ReportOutput.to_json(__v, json) } }
        end
      end
    end
  end

  # Configuration for a report output destination.
  module ReportOutputConfiguration
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::Resiliencehubv2::S3ReportOutputConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class S3
        getter value : AWS::Resiliencehubv2::S3ReportOutputConfiguration

        def initialize(@value : AWS::Resiliencehubv2::S3ReportOutputConfiguration)
        end

        include Readers
        override_variant_reader(as_s3, AWS::Resiliencehubv2::S3ReportOutputConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::S3ReportOutputConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Unknown

    define_variant_factories(
      {s3, S3, AWS::Resiliencehubv2::S3ReportOutputConfiguration},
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
                 when "s3" then Variants::S3.new(pull)
                 else           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ReportOutputConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ReportOutputConfiguration",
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
              in Variants::S3 then "s3"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Resiliencehubv2::ReportOutputConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::Resiliencehubv2::ReportOutputConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Resiliencehubv2::ReportOutputConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Resiliencehubv2::ReportOutputConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Resiliencehubv2::ReportOutputConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::ReportType, ReportType,
    {FailureMode, "FAILURE_MODE", ""},
    {Testing, "TESTING", ""},
  )

  # Contains the resilience score of a service and the signals behind it.
  class ResilienceScore
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resilience score of the service, from 0 to 100.
    member score : ::Float64, "score", converter: AWS::JSON::Float64Converter

    # The band that the resilience score falls into.
    member band : (AWS::Resiliencehubv2::ScoreBand | ::String), "band", converter: AWS::Resiliencehubv2::Converters::ScoreBand

    # The signals that make up the resilience score.
    member signals : ::Array(AWS::Resiliencehubv2::ScoreSignal), "signals"

    define_shape_methods
  end

  # Contains the resilience score of a service, without its signals.
  class ResilienceScoreSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resilience score of the service, from 0 to 100.
    member score : ::Float64, "score", converter: AWS::JSON::Float64Converter

    # The band that the resilience score falls into.
    member band : (AWS::Resiliencehubv2::ScoreBand | ::String), "band", converter: AWS::Resiliencehubv2::Converters::ScoreBand

    define_shape_methods
  end

  # Contains the settings of the signals that use resilience test results.
  class ResilienceTestingSignals
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The settings of the test run success rate signal.
    member test_run_success_rate : AWS::Resiliencehubv2::TestRunSuccessRateSignal, "testRunSuccessRate"

    define_shape_methods
  end

  # A single AWS resource that AWS Fault Injection Service (AWS FIS)
  # resolved as a target during a test run.
  class ResolvedTargetResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The AWS FIS resource type the target belongs to, such as
    # aws:ec2:instance, aws:ecs:task, or aws:eks:pod.
    member resource_type : ::String, "resourceType", required: true

    # **Required.**
    # The name of the target in the AWS FIS experiment template.
    member target_name : ::String, "targetName", required: true

    # **Required.**
    # The raw target information map as returned by AWS FIS.
    member target_information : ::Hash(::String, ::String), "targetInformation", required: true

    define_shape_methods
  end

  # Represents an AWS resource discovered by Resilience Hub.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the resource.
    member identifier : ::String, "identifier", required: true

    # The AWS Region where the resource is located.
    member aws_region : ::String, "awsRegion"

    # The AWS account ID that owns the resource.
    member aws_account_id : ::String, "awsAccountId"

    # The type of the resource.
    member resource_type : ::String, "resourceType"

    # The Availability Zone ID of the Availability Zone that hosts the
    # resource, such as use1-az1. The Availability Zone ID is consistent
    # across Amazon Web Services (AWS) accounts, unlike the Availability
    # Zone name.
    member availability_zone_id : ::String, "availabilityZoneId"

    # The name of the Availability Zone that hosts the resource, such as
    # us-west-2a.
    member availability_zone_name : ::String, "availabilityZoneName"

    # The identifier of the single parent resource that contains this
    # resource, used to represent containment relationships in the resource
    # topology. A resource has at most one containment parent.
    member containment_parent_id : ::String, "containmentParentId"

    # The identifier of the logical resource group that this resource
    # belongs to. Resources that share this identifier are managed as a
    # single unit.
    member logical_resource_group_id : ::String, "logicalResourceGroupId"

    define_shape_methods
  end

  # Resource configuration for an input source. Provide exactly one field.
  module ResourceConfiguration
    module Readers
      define_variant_readers(
        {as_resource_tags, Variants::ResourceTags, ::Array(AWS::Resiliencehubv2::ResourceTag)},
        {as_cfn_stack_arn, Variants::CfnStackArn, ::String},
        {as_tf_state_file_url, Variants::TfStateFileUrl, ::String},
        {as_eks, Variants::Eks, AWS::Resiliencehubv2::EksSource},
        {as_design_file_s3_url, Variants::DesignFileS3Url, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The resource tags for tag-based resource discovery.
      class ResourceTags
        getter value : ::Array(AWS::Resiliencehubv2::ResourceTag)

        def initialize(@value : ::Array(AWS::Resiliencehubv2::ResourceTag))
        end

        include Readers
        override_variant_reader(as_resource_tags, ::Array(AWS::Resiliencehubv2::ResourceTag))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::Resiliencehubv2::ResourceTag
          pull.read_array { arr << AWS::Resiliencehubv2::ResourceTag.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class CfnStackArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_cfn_stack_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class TfStateFileUrl
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_tf_state_file_url, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Amazon EKS configuration for resource discovery.
      class Eks
        getter value : AWS::Resiliencehubv2::EksSource

        def initialize(@value : AWS::Resiliencehubv2::EksSource)
        end

        include Readers
        override_variant_reader(as_eks, AWS::Resiliencehubv2::EksSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::EksSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class DesignFileS3Url
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_design_file_s3_url, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ResourceTags | Variants::CfnStackArn | Variants::TfStateFileUrl | Variants::Eks | Variants::DesignFileS3Url | Unknown

    define_variant_factories(
      {resource_tags, ResourceTags, ::Array(AWS::Resiliencehubv2::ResourceTag)},
      {cfn_stack_arn, CfnStackArn, ::String},
      {tf_state_file_url, TfStateFileUrl, ::String},
      {eks, Eks, AWS::Resiliencehubv2::EksSource},
      {design_file_s3_url, DesignFileS3Url, ::String},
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
                 when "resourceTags"    then Variants::ResourceTags.new(pull)
                 when "cfnStackArn"     then Variants::CfnStackArn.new(pull)
                 when "tfStateFileUrl"  then Variants::TfStateFileUrl.new(pull)
                 when "eks"             then Variants::Eks.new(pull)
                 when "designFileS3Url" then Variants::DesignFileS3Url.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResourceConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResourceConfiguration",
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
              in Variants::ResourceTags    then "resourceTags"
              in Variants::CfnStackArn     then "cfnStackArn"
              in Variants::TfStateFileUrl  then "tfStateFileUrl"
              in Variants::Eks             then "eks"
              in Variants::DesignFileS3Url then "designFileS3Url"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Resiliencehubv2::ResourceConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::Resiliencehubv2::ResourceConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Resiliencehubv2::ResourceConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Resiliencehubv2::ResourceConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Resiliencehubv2::ResourceConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::ResourceDiscoveryErrorCode, ResourceDiscoveryErrorCode,
    {InvalidPermissions, "INVALID_PERMISSIONS", ""},
    {StackNotFound, "STACK_NOT_FOUND", ""},
    {ClusterNotFound, "CLUSTER_NOT_FOUND", ""},
    {StateFileNotFound, "STATE_FILE_NOT_FOUND", ""},
    {AccessDenied, "ACCESS_DENIED", ""},
    {UnsupportedCluster, "UNSUPPORTED_CLUSTER", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::ResourceDiscoveryRunStatus, ResourceDiscoveryRunStatus,
    {Running, "RUNNING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {CompletedWithFailures, "COMPLETED_WITH_FAILURES", ""},
    {NotStarted, "NOT_STARTED", ""},
  )

  # Contains the status of resource discovery for a service.
  class ResourceDiscoveryStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of resource discovery.
    member status : (AWS::Resiliencehubv2::ResourceDiscoveryRunStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::ResourceDiscoveryRunStatus

    # The timestamp of the last resource discovery run.
    member last_run_at : ::Time, "lastRunAt", converter: AWS::JSON::EpochSecondsConverter

    # The error code if resource discovery failed.
    member error_code : (AWS::Resiliencehubv2::ResourceDiscoveryErrorCode | ::String), "errorCode", converter: AWS::Resiliencehubv2::Converters::ResourceDiscoveryErrorCode

    # A message describing the error if resource discovery failed.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The identifier of the resource that was not found.
    member resource_id : ::String, "resourceId"

    # The type of the resource that was not found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # Resource not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A tag key-value pair used for resource discovery.
  class ResourceTag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member key : ::String, "key", required: true

    # **Required.**
    # The list of tag values.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  # S3 location where report was written.
  class S3ReportOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The S3 object key for the generated report.
    member s3_object_key : ::String, "s3ObjectKey", required: true

    define_shape_methods
  end

  # S3 configuration for report output.
  class S3ReportOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # S3 bucket path where reports will be written (e.g.,
    # my-bucket/ngrh-reports/).
    member bucket_path : ::String, "bucketPath", required: true

    # **Required.**
    # Account ID of the bucket owner for cross-account access verification.
    member bucket_owner : ::String, "bucketOwner", required: true

    define_shape_methods
  end

  # The band that a resilience score falls into.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::ScoreBand, ScoreBand,
    {Good, "GOOD", ""},
    {Fair, "FAIR", ""},
    {NeedsAttention, "NEEDS_ATTENTION", ""},
  )

  # Contains one signal that contributes to the resilience score.
  class ScoreSignal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the signal.
    member name : (AWS::Resiliencehubv2::ScoreSignalName | ::String), "name", converter: AWS::Resiliencehubv2::Converters::ScoreSignalName, required: true

    # **Required.**
    # The weight of the signal in the resilience score.
    member weight : ::Int32, "weight", required: true

    # **Required.**
    # The status of the signal.
    member status : (AWS::Resiliencehubv2::ScoreSignalStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::ScoreSignalStatus, required: true

    # The sub-score of the signal, from 0 to 100.
    member sub_score : ::Float64, "subScore", converter: AWS::JSON::Float64Converter

    # The data behind the sub-score of the signal.
    member details : AWS::Resiliencehubv2::ScoreSignalDetails::Type, "details", converter: AWS::Resiliencehubv2::ScoreSignalDetails

    define_shape_methods
  end

  # Contains the data behind the sub-score of a signal.
  module ScoreSignalDetails
    module Readers
      define_variant_readers(
        {as_failure_mode_finding_severity, Variants::FailureModeFindingSeverity, AWS::Resiliencehubv2::FailureModeFindingSeverityDetails},
        {as_failure_mode_finding_resolution_rate, Variants::FailureModeFindingResolutionRate, AWS::Resiliencehubv2::FailureModeFindingResolutionRateDetails},
        {as_test_run_success_rate, Variants::TestRunSuccessRate, AWS::Resiliencehubv2::TestRunSuccessRateDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The data behind the failure mode finding severity signal.
      class FailureModeFindingSeverity
        getter value : AWS::Resiliencehubv2::FailureModeFindingSeverityDetails

        def initialize(@value : AWS::Resiliencehubv2::FailureModeFindingSeverityDetails)
        end

        include Readers
        override_variant_reader(as_failure_mode_finding_severity, AWS::Resiliencehubv2::FailureModeFindingSeverityDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::FailureModeFindingSeverityDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The data behind the failure mode finding resolution rate signal.
      class FailureModeFindingResolutionRate
        getter value : AWS::Resiliencehubv2::FailureModeFindingResolutionRateDetails

        def initialize(@value : AWS::Resiliencehubv2::FailureModeFindingResolutionRateDetails)
        end

        include Readers
        override_variant_reader(as_failure_mode_finding_resolution_rate, AWS::Resiliencehubv2::FailureModeFindingResolutionRateDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::FailureModeFindingResolutionRateDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The data behind the test run success rate signal.
      class TestRunSuccessRate
        getter value : AWS::Resiliencehubv2::TestRunSuccessRateDetails

        def initialize(@value : AWS::Resiliencehubv2::TestRunSuccessRateDetails)
        end

        include Readers
        override_variant_reader(as_test_run_success_rate, AWS::Resiliencehubv2::TestRunSuccessRateDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::TestRunSuccessRateDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FailureModeFindingSeverity | Variants::FailureModeFindingResolutionRate | Variants::TestRunSuccessRate | Unknown

    define_variant_factories(
      {failure_mode_finding_severity, FailureModeFindingSeverity, AWS::Resiliencehubv2::FailureModeFindingSeverityDetails},
      {failure_mode_finding_resolution_rate, FailureModeFindingResolutionRate, AWS::Resiliencehubv2::FailureModeFindingResolutionRateDetails},
      {test_run_success_rate, TestRunSuccessRate, AWS::Resiliencehubv2::TestRunSuccessRateDetails},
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
                 when "failureModeFindingSeverity"       then Variants::FailureModeFindingSeverity.new(pull)
                 when "failureModeFindingResolutionRate" then Variants::FailureModeFindingResolutionRate.new(pull)
                 when "testRunSuccessRate"               then Variants::TestRunSuccessRate.new(pull)
                 else                                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ScoreSignalDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ScoreSignalDetails",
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
              in Variants::FailureModeFindingSeverity       then "failureModeFindingSeverity"
              in Variants::FailureModeFindingResolutionRate then "failureModeFindingResolutionRate"
              in Variants::TestRunSuccessRate               then "testRunSuccessRate"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Resiliencehubv2::ScoreSignalDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::Resiliencehubv2::ScoreSignalDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Resiliencehubv2::ScoreSignalDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Resiliencehubv2::ScoreSignalDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Resiliencehubv2::ScoreSignalDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # The name of a signal that contributes to the resilience score.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::ScoreSignalName, ScoreSignalName,
    {FailureModeFindingSeverity, "FAILURE_MODE_FINDING_SEVERITY", ""},
    {FailureModeFindingResolutionRate, "FAILURE_MODE_FINDING_RESOLUTION_RATE", ""},
    {PolicyAchievability, "POLICY_ACHIEVABILITY", ""},
    {FailureModeAssessmentRecency, "FAILURE_MODE_ASSESSMENT_RECENCY", ""},
    {TestRunSuccessRate, "TEST_RUN_SUCCESS_RATE", ""},
  )

  # The status of a signal, based on whether the service has data for it.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::ScoreSignalStatus, ScoreSignalStatus,
    {Scored, "SCORED", ""},
    {InsufficientData, "INSUFFICIENT_DATA", ""},
  )

  # Contains the score thresholds that map a resilience score to a band.
  class ScoreThresholds
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The lowest score, from 0 to 100, in the GOOD band.
    member good : ::Int32, "good"

    # The lowest score, from 0 to 100, in the FAIR band.
    member fair : ::Int32, "fair"

    define_shape_methods
  end

  # Contains the resilience scoring configuration of an account.
  class ScoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The enablement status of scoring for the account.
    member status : (AWS::Resiliencehubv2::EnablementStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::EnablementStatus, required: true

    # The scope of the scoring configuration.
    member scope : (AWS::Resiliencehubv2::ScoringConfigurationScope | ::String), "scope", converter: AWS::Resiliencehubv2::Converters::ScoringConfigurationScope

    # The source of the active scoring configuration.
    member source : (AWS::Resiliencehubv2::ScoringConfigurationSource | ::String), "source", converter: AWS::Resiliencehubv2::Converters::ScoringConfigurationSource

    # The settings of the signals that contribute to the resilience score.
    member signals : AWS::Resiliencehubv2::ScoringSignals, "signals"

    # The score thresholds that define the score bands.
    member score_thresholds : AWS::Resiliencehubv2::ScoreThresholds, "scoreThresholds"

    # The timestamp when the configuration was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The scope of a scoring configuration.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::ScoringConfigurationScope, ScoringConfigurationScope,
    {Account, "ACCOUNT", ""},
    {OrgStandard, "ORG_STANDARD", ""},
  )

  # The source of the active scoring configuration of an account.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::ScoringConfigurationSource, ScoringConfigurationSource,
    {Self, "SELF", ""},
    {Org, "ORG", ""},
  )

  # Contains the settings of the signals that contribute to the resilience
  # score.
  class ScoringSignals
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The settings of the signals that use failure mode assessment results.
    member failure_mode_assessment : AWS::Resiliencehubv2::FailureModeAssessmentSignals, "failureModeAssessment"

    # The settings of the signals that use resilience test results.
    member resilience_testing : AWS::Resiliencehubv2::ResilienceTestingSignals, "resilienceTesting"

    define_shape_methods
  end

  # Represents a service in Resilience Hub. A service is the primary unit of
  # resilience assessment.
  class Service
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    member name : ::String, "name", required: true

    member description : ::String, "description"

    # The systems associated with the service.
    member associated_systems : ::Array(AWS::Resiliencehubv2::AssociatedSystem), "associatedSystems"

    member policy_arn : ::String, "policyArn"

    # The Regions where the service operates.
    member regions : ::Array(::String), "regions"

    # The permission model for the service.
    member permission_model : AWS::Resiliencehubv2::PermissionModel, "permissionModel"

    # The dependency discovery configuration for the service.
    member dependency_discovery : AWS::Resiliencehubv2::DependencyDiscoveryConfig, "dependencyDiscovery"

    # The effective policy values for the service.
    member effective_policy_values : AWS::Resiliencehubv2::EffectivePolicyValues, "effectivePolicyValues"

    # The achievability status of the service's resilience targets.
    member achievability : AWS::Resiliencehubv2::Achievability, "achievability"

    member report_configuration : AWS::Resiliencehubv2::ServiceReportConfiguration, "reportConfiguration"

    member kms_key_id : ::String, "kmsKeyId"

    member tags : ::Hash(::String, ::String), "tags"

    # The estimated cost of running an assessment on the service.
    member estimated_assessment_cost : AWS::Resiliencehubv2::AssessmentCost, "estimatedAssessmentCost"

    # The resource discovery status for the service.
    member resource_discovery : AWS::Resiliencehubv2::ResourceDiscoveryStatus, "resourceDiscovery"

    # The current assessment status of the service.
    member assessment_status : (AWS::Resiliencehubv2::AssessmentStatus | ::String), "assessmentStatus", converter: AWS::Resiliencehubv2::Converters::AssessmentStatus

    # Indicates whether the assessment should be rerun.
    member rerun_assessment : ::Bool, "rerunAssessment"

    # The number of open findings for the service.
    member open_findings_count : ::Int32, "openFindingsCount"

    # The number of resolved findings for the service.
    member resolved_findings_count : ::Int32, "resolvedFindingsCount"

    # The AWS Organizations identifier for the service.
    member organization_id : ::String, "organizationId"

    # The organizational unit (OU) identifier for the service.
    member ou_id : ::String, "ouId"

    # The AWS account ID that owns the service.
    member account_id : ::String, "accountId"

    # The current DevOps Agent integration state for the service.
    member dev_ops_agent_configuration : AWS::Resiliencehubv2::DevOpsAgentConfigurationView, "devOpsAgentConfiguration"

    # The resilience score of the service.
    member resilience_score : AWS::Resiliencehubv2::ResilienceScore, "resilienceScore"

    # The timestamp when the service was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the service was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_arn="
      @service_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", associated_systems="
      @associated_systems.inspect(io)
      io << ", policy_arn="
      @policy_arn.inspect(io)
      io << ", regions="
      @regions.inspect(io)
      io << ", permission_model="
      @permission_model.inspect(io)
      io << ", dependency_discovery="
      @dependency_discovery.inspect(io)
      io << ", effective_policy_values="
      @effective_policy_values.inspect(io)
      io << ", achievability="
      @achievability.inspect(io)
      io << ", report_configuration="
      @report_configuration.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", estimated_assessment_cost="
      @estimated_assessment_cost.inspect(io)
      io << ", resource_discovery="
      @resource_discovery.inspect(io)
      io << ", assessment_status="
      @assessment_status.inspect(io)
      io << ", rerun_assessment="
      @rerun_assessment.inspect(io)
      io << ", open_findings_count="
      @open_findings_count.inspect(io)
      io << ", resolved_findings_count="
      @resolved_findings_count.inspect(io)
      io << ", organization_id="
      @organization_id.inspect(io)
      io << ", ou_id="
      @ou_id.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ", dev_ops_agent_configuration="
      @dev_ops_agent_configuration.inspect(io)
      io << ", resilience_score="
      @resilience_score.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # Metadata for a service achievability updated event.
  class ServiceAchievabilityUpdatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The assessment identifier that triggered the update.
    member assessment_id : ::String, "assessmentId"

    # The updated achievability status of the availability SLO.
    member availability_slo : ::String, "availabilitySlo"

    # The updated achievability status of the multi-AZ RTO and RPO targets.
    member multi_az_rto_rpo : ::String, "multiAzRtoRpo"

    # The updated achievability status of the multi-Region RTO and RPO
    # targets.
    member multi_region_rto_rpo : ::String, "multiRegionRtoRpo"

    # Specifies the updated achievability status of the data recovery time
    # between backups.
    member data_recovery_time_between_backups : ::String, "dataRecoveryTimeBetweenBackups"

    define_shape_methods
  end

  # Metadata for a service created event.
  class ServiceCreatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Metadata for a service deleted event.
  class ServiceDeletedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents an event in the service event log.
  class ServiceEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the event.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The timestamp of the event.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of the event.
    member event_type : (AWS::Resiliencehubv2::ServiceEventType | ::String), "eventType", converter: AWS::Resiliencehubv2::Converters::ServiceEventType, required: true

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The actor that triggered the event.
    member actor : AWS::Resiliencehubv2::EventActor, "actor", required: true

    # **Required.**
    # The details of the event.
    member event_details : AWS::Resiliencehubv2::ServiceEventDetails, "eventDetails", required: true

    define_shape_methods
  end

  # Contains the details of a service event.
  class ServiceEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The title of the event.
    member title : ::String, "title", required: true

    # **Required.**
    # The description of the event.
    member description : ::String, "description", required: true

    member event_metadata : AWS::Resiliencehubv2::ServiceEventMetadata::Type, "eventMetadata", converter: AWS::Resiliencehubv2::ServiceEventMetadata

    define_shape_methods
  end

  # Type-specific metadata for each service event type.
  module ServiceEventMetadata
    module Readers
      define_variant_readers(
        {as_service_created, Variants::ServiceCreated, AWS::Resiliencehubv2::ServiceCreatedMetadata},
        {as_service_deleted, Variants::ServiceDeleted, AWS::Resiliencehubv2::ServiceDeletedMetadata},
        {as_service_system_associated, Variants::ServiceSystemAssociated, AWS::Resiliencehubv2::ServiceSystemAssociatedMetadata},
        {as_service_system_disassociated, Variants::ServiceSystemDisassociated, AWS::Resiliencehubv2::ServiceSystemDisassociatedMetadata},
        {as_service_resources_associated, Variants::ServiceResourcesAssociated, AWS::Resiliencehubv2::ServiceResourcesAssociatedMetadata},
        {as_service_resources_disassociated, Variants::ServiceResourcesDisassociated, AWS::Resiliencehubv2::ServiceResourcesDisassociatedMetadata},
        {as_service_workflow_updated, Variants::ServiceWorkflowUpdated, AWS::Resiliencehubv2::ServiceWorkflowUpdatedMetadata},
        {as_service_input_sources_updated, Variants::ServiceInputSourcesUpdated, AWS::Resiliencehubv2::ServiceInputSourcesUpdatedMetadata},
        {as_service_policy_associated, Variants::ServicePolicyAssociated, AWS::Resiliencehubv2::ServicePolicyAssociatedMetadata},
        {as_service_policy_disassociated, Variants::ServicePolicyDisassociated, AWS::Resiliencehubv2::ServicePolicyDisassociatedMetadata},
        {as_service_function_created, Variants::ServiceFunctionCreated, AWS::Resiliencehubv2::ServiceFunctionCreatedMetadata},
        {as_service_function_updated, Variants::ServiceFunctionUpdated, AWS::Resiliencehubv2::ServiceFunctionUpdatedMetadata},
        {as_service_function_deleted, Variants::ServiceFunctionDeleted, AWS::Resiliencehubv2::ServiceFunctionDeletedMetadata},
        {as_service_function_resources_added, Variants::ServiceFunctionResourcesAdded, AWS::Resiliencehubv2::ServiceFunctionResourcesAddedMetadata},
        {as_service_function_resources_removed, Variants::ServiceFunctionResourcesRemoved, AWS::Resiliencehubv2::ServiceFunctionResourcesRemovedMetadata},
        {as_service_achievability_updated, Variants::ServiceAchievabilityUpdated, AWS::Resiliencehubv2::ServiceAchievabilityUpdatedMetadata},
        {as_assertion_created, Variants::AssertionCreated, AWS::Resiliencehubv2::AssertionCreatedMetadata},
        {as_assertion_updated, Variants::AssertionUpdated, AWS::Resiliencehubv2::AssertionUpdatedMetadata},
        {as_assertion_deleted, Variants::AssertionDeleted, AWS::Resiliencehubv2::AssertionDeletedMetadata},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Metadata for a service created event.
      class ServiceCreated
        getter value : AWS::Resiliencehubv2::ServiceCreatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::ServiceCreatedMetadata)
        end

        include Readers
        override_variant_reader(as_service_created, AWS::Resiliencehubv2::ServiceCreatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::ServiceCreatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a service deleted event.
      class ServiceDeleted
        getter value : AWS::Resiliencehubv2::ServiceDeletedMetadata

        def initialize(@value : AWS::Resiliencehubv2::ServiceDeletedMetadata)
        end

        include Readers
        override_variant_reader(as_service_deleted, AWS::Resiliencehubv2::ServiceDeletedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::ServiceDeletedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a service system associated event.
      class ServiceSystemAssociated
        getter value : AWS::Resiliencehubv2::ServiceSystemAssociatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::ServiceSystemAssociatedMetadata)
        end

        include Readers
        override_variant_reader(as_service_system_associated, AWS::Resiliencehubv2::ServiceSystemAssociatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::ServiceSystemAssociatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a service system disassociated event.
      class ServiceSystemDisassociated
        getter value : AWS::Resiliencehubv2::ServiceSystemDisassociatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::ServiceSystemDisassociatedMetadata)
        end

        include Readers
        override_variant_reader(as_service_system_disassociated, AWS::Resiliencehubv2::ServiceSystemDisassociatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::ServiceSystemDisassociatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a service resources associated event.
      class ServiceResourcesAssociated
        getter value : AWS::Resiliencehubv2::ServiceResourcesAssociatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::ServiceResourcesAssociatedMetadata)
        end

        include Readers
        override_variant_reader(as_service_resources_associated, AWS::Resiliencehubv2::ServiceResourcesAssociatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::ServiceResourcesAssociatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a service resources disassociated event.
      class ServiceResourcesDisassociated
        getter value : AWS::Resiliencehubv2::ServiceResourcesDisassociatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::ServiceResourcesDisassociatedMetadata)
        end

        include Readers
        override_variant_reader(as_service_resources_disassociated, AWS::Resiliencehubv2::ServiceResourcesDisassociatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::ServiceResourcesDisassociatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a service workflow updated event.
      class ServiceWorkflowUpdated
        getter value : AWS::Resiliencehubv2::ServiceWorkflowUpdatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::ServiceWorkflowUpdatedMetadata)
        end

        include Readers
        override_variant_reader(as_service_workflow_updated, AWS::Resiliencehubv2::ServiceWorkflowUpdatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::ServiceWorkflowUpdatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a service input sources updated event.
      class ServiceInputSourcesUpdated
        getter value : AWS::Resiliencehubv2::ServiceInputSourcesUpdatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::ServiceInputSourcesUpdatedMetadata)
        end

        include Readers
        override_variant_reader(as_service_input_sources_updated, AWS::Resiliencehubv2::ServiceInputSourcesUpdatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::ServiceInputSourcesUpdatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a service policy associated event.
      class ServicePolicyAssociated
        getter value : AWS::Resiliencehubv2::ServicePolicyAssociatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::ServicePolicyAssociatedMetadata)
        end

        include Readers
        override_variant_reader(as_service_policy_associated, AWS::Resiliencehubv2::ServicePolicyAssociatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::ServicePolicyAssociatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a service policy disassociated event.
      class ServicePolicyDisassociated
        getter value : AWS::Resiliencehubv2::ServicePolicyDisassociatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::ServicePolicyDisassociatedMetadata)
        end

        include Readers
        override_variant_reader(as_service_policy_disassociated, AWS::Resiliencehubv2::ServicePolicyDisassociatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::ServicePolicyDisassociatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a service function created event.
      class ServiceFunctionCreated
        getter value : AWS::Resiliencehubv2::ServiceFunctionCreatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::ServiceFunctionCreatedMetadata)
        end

        include Readers
        override_variant_reader(as_service_function_created, AWS::Resiliencehubv2::ServiceFunctionCreatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::ServiceFunctionCreatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a service function updated event.
      class ServiceFunctionUpdated
        getter value : AWS::Resiliencehubv2::ServiceFunctionUpdatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::ServiceFunctionUpdatedMetadata)
        end

        include Readers
        override_variant_reader(as_service_function_updated, AWS::Resiliencehubv2::ServiceFunctionUpdatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::ServiceFunctionUpdatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a service function deleted event.
      class ServiceFunctionDeleted
        getter value : AWS::Resiliencehubv2::ServiceFunctionDeletedMetadata

        def initialize(@value : AWS::Resiliencehubv2::ServiceFunctionDeletedMetadata)
        end

        include Readers
        override_variant_reader(as_service_function_deleted, AWS::Resiliencehubv2::ServiceFunctionDeletedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::ServiceFunctionDeletedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a service function resources added event.
      class ServiceFunctionResourcesAdded
        getter value : AWS::Resiliencehubv2::ServiceFunctionResourcesAddedMetadata

        def initialize(@value : AWS::Resiliencehubv2::ServiceFunctionResourcesAddedMetadata)
        end

        include Readers
        override_variant_reader(as_service_function_resources_added, AWS::Resiliencehubv2::ServiceFunctionResourcesAddedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::ServiceFunctionResourcesAddedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a service function resources removed event.
      class ServiceFunctionResourcesRemoved
        getter value : AWS::Resiliencehubv2::ServiceFunctionResourcesRemovedMetadata

        def initialize(@value : AWS::Resiliencehubv2::ServiceFunctionResourcesRemovedMetadata)
        end

        include Readers
        override_variant_reader(as_service_function_resources_removed, AWS::Resiliencehubv2::ServiceFunctionResourcesRemovedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::ServiceFunctionResourcesRemovedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a service achievability updated event.
      class ServiceAchievabilityUpdated
        getter value : AWS::Resiliencehubv2::ServiceAchievabilityUpdatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::ServiceAchievabilityUpdatedMetadata)
        end

        include Readers
        override_variant_reader(as_service_achievability_updated, AWS::Resiliencehubv2::ServiceAchievabilityUpdatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::ServiceAchievabilityUpdatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for an assertion created event.
      class AssertionCreated
        getter value : AWS::Resiliencehubv2::AssertionCreatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::AssertionCreatedMetadata)
        end

        include Readers
        override_variant_reader(as_assertion_created, AWS::Resiliencehubv2::AssertionCreatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::AssertionCreatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for an assertion updated event.
      class AssertionUpdated
        getter value : AWS::Resiliencehubv2::AssertionUpdatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::AssertionUpdatedMetadata)
        end

        include Readers
        override_variant_reader(as_assertion_updated, AWS::Resiliencehubv2::AssertionUpdatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::AssertionUpdatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for an assertion deleted event.
      class AssertionDeleted
        getter value : AWS::Resiliencehubv2::AssertionDeletedMetadata

        def initialize(@value : AWS::Resiliencehubv2::AssertionDeletedMetadata)
        end

        include Readers
        override_variant_reader(as_assertion_deleted, AWS::Resiliencehubv2::AssertionDeletedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::AssertionDeletedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ServiceCreated | Variants::ServiceDeleted | Variants::ServiceSystemAssociated | Variants::ServiceSystemDisassociated | Variants::ServiceResourcesAssociated | Variants::ServiceResourcesDisassociated | Variants::ServiceWorkflowUpdated | Variants::ServiceInputSourcesUpdated | Variants::ServicePolicyAssociated | Variants::ServicePolicyDisassociated | Variants::ServiceFunctionCreated | Variants::ServiceFunctionUpdated | Variants::ServiceFunctionDeleted | Variants::ServiceFunctionResourcesAdded | Variants::ServiceFunctionResourcesRemoved | Variants::ServiceAchievabilityUpdated | Variants::AssertionCreated | Variants::AssertionUpdated | Variants::AssertionDeleted | Unknown

    define_variant_factories(
      {service_created, ServiceCreated, AWS::Resiliencehubv2::ServiceCreatedMetadata},
      {service_deleted, ServiceDeleted, AWS::Resiliencehubv2::ServiceDeletedMetadata},
      {service_system_associated, ServiceSystemAssociated, AWS::Resiliencehubv2::ServiceSystemAssociatedMetadata},
      {service_system_disassociated, ServiceSystemDisassociated, AWS::Resiliencehubv2::ServiceSystemDisassociatedMetadata},
      {service_resources_associated, ServiceResourcesAssociated, AWS::Resiliencehubv2::ServiceResourcesAssociatedMetadata},
      {service_resources_disassociated, ServiceResourcesDisassociated, AWS::Resiliencehubv2::ServiceResourcesDisassociatedMetadata},
      {service_workflow_updated, ServiceWorkflowUpdated, AWS::Resiliencehubv2::ServiceWorkflowUpdatedMetadata},
      {service_input_sources_updated, ServiceInputSourcesUpdated, AWS::Resiliencehubv2::ServiceInputSourcesUpdatedMetadata},
      {service_policy_associated, ServicePolicyAssociated, AWS::Resiliencehubv2::ServicePolicyAssociatedMetadata},
      {service_policy_disassociated, ServicePolicyDisassociated, AWS::Resiliencehubv2::ServicePolicyDisassociatedMetadata},
      {service_function_created, ServiceFunctionCreated, AWS::Resiliencehubv2::ServiceFunctionCreatedMetadata},
      {service_function_updated, ServiceFunctionUpdated, AWS::Resiliencehubv2::ServiceFunctionUpdatedMetadata},
      {service_function_deleted, ServiceFunctionDeleted, AWS::Resiliencehubv2::ServiceFunctionDeletedMetadata},
      {service_function_resources_added, ServiceFunctionResourcesAdded, AWS::Resiliencehubv2::ServiceFunctionResourcesAddedMetadata},
      {service_function_resources_removed, ServiceFunctionResourcesRemoved, AWS::Resiliencehubv2::ServiceFunctionResourcesRemovedMetadata},
      {service_achievability_updated, ServiceAchievabilityUpdated, AWS::Resiliencehubv2::ServiceAchievabilityUpdatedMetadata},
      {assertion_created, AssertionCreated, AWS::Resiliencehubv2::AssertionCreatedMetadata},
      {assertion_updated, AssertionUpdated, AWS::Resiliencehubv2::AssertionUpdatedMetadata},
      {assertion_deleted, AssertionDeleted, AWS::Resiliencehubv2::AssertionDeletedMetadata},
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
                 when "serviceCreated"                  then Variants::ServiceCreated.new(pull)
                 when "serviceDeleted"                  then Variants::ServiceDeleted.new(pull)
                 when "serviceSystemAssociated"         then Variants::ServiceSystemAssociated.new(pull)
                 when "serviceSystemDisassociated"      then Variants::ServiceSystemDisassociated.new(pull)
                 when "serviceResourcesAssociated"      then Variants::ServiceResourcesAssociated.new(pull)
                 when "serviceResourcesDisassociated"   then Variants::ServiceResourcesDisassociated.new(pull)
                 when "serviceWorkflowUpdated"          then Variants::ServiceWorkflowUpdated.new(pull)
                 when "serviceInputSourcesUpdated"      then Variants::ServiceInputSourcesUpdated.new(pull)
                 when "servicePolicyAssociated"         then Variants::ServicePolicyAssociated.new(pull)
                 when "servicePolicyDisassociated"      then Variants::ServicePolicyDisassociated.new(pull)
                 when "serviceFunctionCreated"          then Variants::ServiceFunctionCreated.new(pull)
                 when "serviceFunctionUpdated"          then Variants::ServiceFunctionUpdated.new(pull)
                 when "serviceFunctionDeleted"          then Variants::ServiceFunctionDeleted.new(pull)
                 when "serviceFunctionResourcesAdded"   then Variants::ServiceFunctionResourcesAdded.new(pull)
                 when "serviceFunctionResourcesRemoved" then Variants::ServiceFunctionResourcesRemoved.new(pull)
                 when "serviceAchievabilityUpdated"     then Variants::ServiceAchievabilityUpdated.new(pull)
                 when "assertionCreated"                then Variants::AssertionCreated.new(pull)
                 when "assertionUpdated"                then Variants::AssertionUpdated.new(pull)
                 when "assertionDeleted"                then Variants::AssertionDeleted.new(pull)
                 else                                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ServiceEventMetadata",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ServiceEventMetadata",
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
              in Variants::ServiceCreated                  then "serviceCreated"
              in Variants::ServiceDeleted                  then "serviceDeleted"
              in Variants::ServiceSystemAssociated         then "serviceSystemAssociated"
              in Variants::ServiceSystemDisassociated      then "serviceSystemDisassociated"
              in Variants::ServiceResourcesAssociated      then "serviceResourcesAssociated"
              in Variants::ServiceResourcesDisassociated   then "serviceResourcesDisassociated"
              in Variants::ServiceWorkflowUpdated          then "serviceWorkflowUpdated"
              in Variants::ServiceInputSourcesUpdated      then "serviceInputSourcesUpdated"
              in Variants::ServicePolicyAssociated         then "servicePolicyAssociated"
              in Variants::ServicePolicyDisassociated      then "servicePolicyDisassociated"
              in Variants::ServiceFunctionCreated          then "serviceFunctionCreated"
              in Variants::ServiceFunctionUpdated          then "serviceFunctionUpdated"
              in Variants::ServiceFunctionDeleted          then "serviceFunctionDeleted"
              in Variants::ServiceFunctionResourcesAdded   then "serviceFunctionResourcesAdded"
              in Variants::ServiceFunctionResourcesRemoved then "serviceFunctionResourcesRemoved"
              in Variants::ServiceAchievabilityUpdated     then "serviceAchievabilityUpdated"
              in Variants::AssertionCreated                then "assertionCreated"
              in Variants::AssertionUpdated                then "assertionUpdated"
              in Variants::AssertionDeleted                then "assertionDeleted"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Resiliencehubv2::ServiceEventMetadata::Unknown"))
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
        pull.read_array { arr << ::AWS::Resiliencehubv2::ServiceEventMetadata.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Resiliencehubv2::ServiceEventMetadata.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Resiliencehubv2::ServiceEventMetadata.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Resiliencehubv2::ServiceEventMetadata.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::ServiceEventType, ServiceEventType,
    {ServiceCreated, "SERVICE_CREATED", ""},
    {ServiceDeleted, "SERVICE_DELETED", ""},
    {ServiceSystemAssociated, "SERVICE_SYSTEM_ASSOCIATED", ""},
    {ServiceSystemDisassociated, "SERVICE_SYSTEM_DISASSOCIATED", ""},
    {ServiceResourcesAssociated, "SERVICE_RESOURCES_ASSOCIATED", ""},
    {ServiceResourcesDisassociated, "SERVICE_RESOURCES_DISASSOCIATED", ""},
    {ServiceWorkflowUpdated, "SERVICE_WORKFLOW_UPDATED", ""},
    {ServiceInputSourcesUpdated, "SERVICE_INPUT_SOURCES_UPDATED", ""},
    {ServicePolicyAssociated, "SERVICE_POLICY_ASSOCIATED", ""},
    {ServicePolicyDisassociated, "SERVICE_POLICY_DISASSOCIATED", ""},
    {ServiceFunctionCreated, "SERVICE_FUNCTION_CREATED", ""},
    {ServiceFunctionUpdated, "SERVICE_FUNCTION_UPDATED", ""},
    {ServiceFunctionDeleted, "SERVICE_FUNCTION_DELETED", ""},
    {ServiceFunctionResourcesAdded, "SERVICE_FUNCTION_RESOURCES_ADDED", ""},
    {ServiceFunctionResourcesRemoved, "SERVICE_FUNCTION_RESOURCES_REMOVED", ""},
    {ServiceAchievabilityUpdated, "SERVICE_ACHIEVABILITY_UPDATED", ""},
    {AssertionCreated, "ASSERTION_CREATED", ""},
    {AssertionUpdated, "ASSERTION_UPDATED", ""},
    {AssertionDeleted, "ASSERTION_DELETED", ""},
  )

  # Represents a logical component of a service.
  class ServiceFunction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The unique identifier of the service function.
    member service_function_id : ::String, "serviceFunctionId", required: true

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    # The criticality level of the service function.
    member criticality : (AWS::Resiliencehubv2::ServiceFunctionCriticality | ::String), "criticality", converter: AWS::Resiliencehubv2::Converters::ServiceFunctionCriticality, required: true

    member description : ::String, "description"

    # The number of resources associated with the service function.
    member resource_count : ::Int32, "resourceCount"

    # The source of the service function.
    member source : (AWS::Resiliencehubv2::ServiceFunctionSource | ::String), "source", converter: AWS::Resiliencehubv2::Converters::ServiceFunctionSource

    # The timestamp when the service function was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the service function was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Metadata for a service function created event.
  class ServiceFunctionCreatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the created service function.
    member service_function_id : ::String, "serviceFunctionId"

    # The name of the created service function.
    member service_function_name : ::String, "serviceFunctionName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::ServiceFunctionCriticality, ServiceFunctionCriticality,
    {Primary, "PRIMARY", ""},
    {Supplemental, "SUPPLEMENTAL", ""},
  )

  # Metadata for a service function deleted event.
  class ServiceFunctionDeletedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the deleted service function.
    member service_function_id : ::String, "serviceFunctionId"

    # The name of the deleted service function.
    member service_function_name : ::String, "serviceFunctionName"

    define_shape_methods
  end

  # Metadata for a service function resources added event.
  class ServiceFunctionResourcesAddedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the service function.
    member service_function_id : ::String, "serviceFunctionId"

    # The name of the service function.
    member service_function_name : ::String, "serviceFunctionName"

    # The list of resource ARNs that were added.
    member resources_added : ::Array(::String), "resourcesAdded"

    define_shape_methods
  end

  # Metadata for a service function resources removed event.
  class ServiceFunctionResourcesRemovedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the service function.
    member service_function_id : ::String, "serviceFunctionId"

    # The name of the service function.
    member service_function_name : ::String, "serviceFunctionName"

    # The list of resource ARNs that were removed.
    member resources_removed : ::Array(::String), "resourcesRemoved"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::ServiceFunctionSource, ServiceFunctionSource,
    {AiGenerated, "AI_GENERATED", ""},
    {User, "USER", ""},
  )

  # Metadata for a service function updated event.
  class ServiceFunctionUpdatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the service function.
    member service_function_id : ::String, "serviceFunctionId"

    # The name of the service function.
    member service_function_name : ::String, "serviceFunctionName"

    # The list of resource ARNs that were added.
    member resources_added : ::Array(::String), "resourcesAdded"

    # The list of resource ARNs that were removed.
    member resources_removed : ::Array(::String), "resourcesRemoved"

    define_shape_methods
  end

  # Metadata for a service input sources updated event.
  class ServiceInputSourcesUpdatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Metadata for a service policy associated event.
  class ServicePolicyAssociatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the associated policy.
    member policy_name : ::String, "policyName"

    member policy_arn : ::String, "policyArn"

    # The account that owns the policy.
    member policy_owner_account_id : ::String, "policyOwnerAccountId"

    # The source of the policy.
    #
    # - SELF — the policy belongs to the account that owns the service.
    # - CROSS_ACCOUNT — the policy belongs to another account and was
    #   shared with the organization.
    member policy_source : (AWS::Resiliencehubv2::PolicyValueSource | ::String), "policySource", converter: AWS::Resiliencehubv2::Converters::PolicyValueSource

    define_shape_methods
  end

  # Metadata for a service policy disassociated event.
  class ServicePolicyDisassociatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the disassociated policy.
    member policy_name : ::String, "policyName"

    member policy_arn : ::String, "policyArn"

    # The account that owns the policy.
    member policy_owner_account_id : ::String, "policyOwnerAccountId"

    # The source of the policy.
    #
    # - SELF — the policy belongs to the account that owns the service.
    # - CROSS_ACCOUNT — the policy belongs to another account and was
    #   shared with the organization.
    member policy_source : (AWS::Resiliencehubv2::PolicyValueSource | ::String), "policySource", converter: AWS::Resiliencehubv2::Converters::PolicyValueSource

    # The reason the policy was disassociated from the service.
    member reason : (AWS::Resiliencehubv2::PolicyDisassociationReason | ::String), "reason", converter: AWS::Resiliencehubv2::Converters::PolicyDisassociationReason

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Service quota exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # A reference to a service by ID and name.
  class ServiceReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the referenced service.
    member service_id : ::String, "serviceId"

    # The name of the referenced service.
    member service_name : ::String, "serviceName"

    define_shape_methods
  end

  # Describes changes to service references.
  class ServiceReferenceChanges
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of service references that were added.
    member added : ::Array(AWS::Resiliencehubv2::ServiceReference), "added"

    # The list of service references that were removed.
    member removed : ::Array(AWS::Resiliencehubv2::ServiceReference), "removed"

    define_shape_methods
  end

  # Configuration for automatic report generation on a Service.
  class ServiceReportConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Output destinations for generated reports.
    member report_outputs : ::Array(AWS::Resiliencehubv2::ReportOutputConfiguration::Type), "reportOutputs", converter: AWS::Resiliencehubv2::ReportOutputConfiguration::JSONArrayConverter, required: true

    define_shape_methods
  end

  # Represents a resource associated with a service.
  class ServiceResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the resource.
    member resource_identifier : ::String, "resourceIdentifier", required: true

    # **Required.**
    # The resource details.
    member resource : AWS::Resiliencehubv2::Resource, "resource", required: true

    # The input source that discovered the resource.
    member input_source : AWS::Resiliencehubv2::InputSource, "inputSource"

    define_shape_methods
  end

  # Metadata for a service resources associated event.
  class ServiceResourcesAssociatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of resources associated.
    member resource_count : ::Int32, "resourceCount"

    # The types of resources associated.
    member resource_types : ::Array(::String), "resourceTypes"

    define_shape_methods
  end

  # Metadata for a service resources disassociated event.
  class ServiceResourcesDisassociatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of resources disassociated.
    member resource_count : ::Int32, "resourceCount"

    # The types of resources disassociated.
    member resource_types : ::Array(::String), "resourceTypes"

    define_shape_methods
  end

  # Contains a change in the resilience score of a service and its cause.
  class ServiceScoreEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the event.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The timestamp of the event.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The ARN of the service the event belongs to.
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The type of the event.
    member event_type : (AWS::Resiliencehubv2::ServiceScoreEventType | ::String), "eventType", converter: AWS::Resiliencehubv2::Converters::ServiceScoreEventType, required: true

    # The score of the service before the change.
    member old_score : ::Float64, "oldScore", converter: AWS::JSON::Float64Converter

    # The score of the service after the change.
    member new_score : ::Float64, "newScore", converter: AWS::JSON::Float64Converter

    # The band of the score after the change.
    member band : (AWS::Resiliencehubv2::ScoreBand | ::String), "band", converter: AWS::Resiliencehubv2::Converters::ScoreBand

    # The title and description of the event.
    member event_details : AWS::Resiliencehubv2::ServiceScoreEventDetails, "eventDetails"

    define_shape_methods
  end

  # Contains the title and description of a score event.
  class ServiceScoreEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The title of the event.
    member title : ::String, "title", required: true

    # The description of the event.
    member description : ::String, "description"

    define_shape_methods
  end

  # The type of a score event, which is the cause of the change in the
  # score.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::ServiceScoreEventType, ServiceScoreEventType,
    {FailureModeAssessmentCompleted, "FAILURE_MODE_ASSESSMENT_COMPLETED", ""},
    {FailureModeFindingChanged, "FAILURE_MODE_FINDING_CHANGED", ""},
    {TestRunCompleted, "TEST_RUN_COMPLETED", ""},
    {FailureModeAssessmentRecencyThresholdCrossed, "FAILURE_MODE_ASSESSMENT_RECENCY_THRESHOLD_CROSSED", ""},
    {ScoringConfigurationChanged, "SCORING_CONFIGURATION_CHANGED", ""},
  )

  # Contains summary information about a service.
  class ServiceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    member name : ::String, "name", required: true

    # The systems associated with the service.
    member associated_systems : ::Array(AWS::Resiliencehubv2::AssociatedSystem), "associatedSystems"

    # The Regions where the service operates.
    member regions : ::Array(::String), "regions"

    member policy_arn : ::String, "policyArn"

    # The current assessment status of the service.
    member assessment_status : (AWS::Resiliencehubv2::AssessmentStatus | ::String), "assessmentStatus", converter: AWS::Resiliencehubv2::Converters::AssessmentStatus

    # The DevOps Agent connection status for the service. Valid values:
    #
    # - CONNECTING - The service is being connected to the Agent Space.
    # - CONNECTED - The service is connected to the Agent Space.
    # - DISCONNECTED - The service is not connected to an Agent Space.
    # - FAILED - The connection attempt failed.
    member dev_ops_agent_status : (AWS::Resiliencehubv2::DevOpsAgentConnectionStatus | ::String), "devOpsAgentStatus", converter: AWS::Resiliencehubv2::Converters::DevOpsAgentConnectionStatus

    # The ARN of the DevOps Agent Agent Space linked to the service, when
    # the service is linked to one.
    member dev_ops_agent_space_arn : ::String, "devOpsAgentSpaceArn"

    # The number of open findings.
    member open_findings_count : ::Int32, "openFindingsCount"

    # The number of resolved findings.
    member resolved_findings_count : ::Int32, "resolvedFindingsCount"

    # The dependency discovery configuration.
    member dependency_discovery : AWS::Resiliencehubv2::DependencyDiscoveryConfig, "dependencyDiscovery"

    # The achievability status of the service's resilience targets.
    member achievability : AWS::Resiliencehubv2::Achievability, "achievability"

    # Displayed only if caller has access.
    member organization_id : ::String, "organizationId"

    # Displayed only if caller has access.
    member ou_id : ::String, "ouId"

    # Displayed only if caller has access.
    member account_id : ::String, "accountId"

    # The resilience score of the service, without its signals.
    member resilience_score : AWS::Resiliencehubv2::ResilienceScoreSummary, "resilienceScore"

    # The timestamp when the service was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the service was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Metadata for a service system associated event.
  class ServiceSystemAssociatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the associated system.
    member system_name : ::String, "systemName"

    member system_arn : ::String, "systemArn"

    define_shape_methods
  end

  # Metadata for a service system disassociated event.
  class ServiceSystemDisassociatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the disassociated system.
    member system_id : ::String, "systemId"

    # The name of the disassociated system.
    member system_name : ::String, "systemName"

    member system_arn : ::String, "systemArn"

    define_shape_methods
  end

  # Contains summary information about a service topology edge.
  class ServiceTopologyEdgeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the source resource.
    member source_resource_identifier : ::String, "sourceResourceIdentifier", required: true

    # **Required.**
    # The identifier of the destination resource.
    member destination_resource_identifier : ::String, "destinationResourceIdentifier", required: true

    # The AWS Region of the source resource.
    member source_region : ::String, "sourceRegion"

    # The AWS Region of the destination resource.
    member destination_region : ::String, "destinationRegion"

    # The AWS account ID of the source resource.
    member source_account : ::String, "sourceAccount"

    # The AWS account ID of the destination resource.
    member destination_account : ::String, "destinationAccount"

    # The properties of the topology edge.
    member properties : ::Array(AWS::Resiliencehubv2::EdgePropertySummary), "properties"

    define_shape_methods
  end

  # Metadata for a service workflow updated event.
  class ServiceWorkflowUpdatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the service function.
    member service_function_id : ::String, "serviceFunctionId"

    # The name of the service function.
    member service_function_name : ::String, "serviceFunctionName"

    define_shape_methods
  end

  # Contains the effective availability SLO value and its source.
  class SloSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The availability SLO percentage value.
    member value : ::Float64, "value", converter: AWS::JSON::Float64Converter

    member policy_name : ::String, "policyName"

    # Indicates whether the value comes from the service's own account or a
    # cross-account policy.
    member source : (AWS::Resiliencehubv2::PolicyValueSource | ::String), "source", converter: AWS::Resiliencehubv2::Converters::PolicyValueSource

    define_shape_methods
  end

  # The order in which to sort results.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::SortOrder, SortOrder,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  class StartDependencyInsightsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartDependencyInsightsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the dependency insights generation. Valid values:
    #
    # - IN_PROGRESS - Insights generation is in progress.
    # - COMPLETED - Insights generation completed successfully.
    # - FAILED - Insights generation failed. Call GetDependencyInsights for
    #   the error code and message.
    member status : (AWS::Resiliencehubv2::DependencyInsightsStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::DependencyInsightsStatus, required: true

    define_shape_methods
  end

  class StartFailureModeAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartFailureModeAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the started assessment.
    member assessment_id : ::String, "assessmentId"

    member service_arn : ::String, "serviceArn"

    # The status of the started assessment.
    member assessment_status : (AWS::Resiliencehubv2::AssessmentStatus | ::String), "assessmentStatus", converter: AWS::Resiliencehubv2::Converters::AssessmentStatus

    # The timestamp when the assessment started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class StartTestRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the test to run.
    member test_id : ::String, "testId", required: true

    # **Required.**
    # The ARN of the service the test belongs to.
    member service_arn : ::String, "serviceArn", required: true

    define_shape_methods
  end

  class StartTestRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the started test run.
    member test_run_id : ::String, "testRunId", required: true

    # **Required.**
    # The status of the started test run.
    member status : (AWS::Resiliencehubv2::TestRunStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::TestRunStatus, required: true

    # **Required.**
    # The ARNs of the AWS Fault Injection Service (AWS FIS) experiments
    # started for the run.
    member experiment_arns : ::Array(::String), "experimentArns", required: true

    define_shape_methods
  end

  # A CloudWatch alarm that automatically stops a test run if it breaches
  # its threshold.
  class StopCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source of the stop condition.
    member source : (AWS::Resiliencehubv2::StopConditionSource | ::String), "source", converter: AWS::Resiliencehubv2::Converters::StopConditionSource, required: true

    # **Required.**
    # The value of the stop condition, such as the ARN of the CloudWatch
    # alarm.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # The source of a test stop condition, matching AWS Fault Injection
  # Service (AWS FIS) stop condition sources.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::StopConditionSource, StopConditionSource,
    {AwsCloudwatchAlarm, "aws:cloudwatch:alarm", ""},
    {None, "none", ""},
  )

  class StopTestRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the test run to stop.
    member test_run_id : ::String, "testRunId", required: true

    # **Required.**
    # The ARN of the service the test run belongs to.
    member service_arn : ::String, "serviceArn", required: true

    define_shape_methods
  end

  class StopTestRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the stopped test run.
    member test_run_id : ::String, "testRunId", required: true

    # **Required.**
    # The status of the test run.
    member status : (AWS::Resiliencehubv2::TestRunStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::TestRunStatus, required: true

    define_shape_methods
  end

  # Describes a change from one string value to another.
  class StringChange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The old value.
    member old_value : ::String, "oldValue"

    # The new value.
    member new_value : ::String, "newValue"

    define_shape_methods
  end

  # Identifies a success criteria alarm by its ARN.
  class SuccessCriteriaAlarmInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the CloudWatch alarm.
    member alarm_arn : ::String, "alarmArn", required: true

    define_shape_methods
  end

  # Summary information about a configured success criteria alarm.
  class SuccessCriteriaAlarmSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the CloudWatch alarm.
    member alarm_arn : ::String, "alarmArn", required: true

    # **Required.**
    # The name of the CloudWatch alarm.
    member alarm_name : ::String, "alarmName", required: true

    # **Required.**
    # The Region of the CloudWatch alarm.
    member region : ::String, "region", required: true

    # **Required.**
    # The account ID that owns the CloudWatch alarm.
    member account_id : ::String, "accountId", required: true

    # The timestamp when the source was configured.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Represents a system in Resilience Hub. A system is a logical grouping of
  # services.
  class System
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member system_arn : ::String, "systemArn", required: true

    # **Required.**
    member system_id : ::String, "systemId", required: true

    # **Required.**
    member name : ::String, "name", required: true

    member description : ::String, "description"

    # Indicates whether cross-account sharing is enabled.
    member sharing_enabled : ::Bool, "sharingEnabled"

    member tags : ::Hash(::String, ::String), "tags"

    member kms_key_id : ::String, "kmsKeyId"

    # The AWS Organizations identifier for the system.
    member organization_id : ::String, "organizationId"

    # The organizational unit (OU) identifier for the system.
    member ou_id : ::String, "ouId"

    # The timestamp when the system was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the system was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " system_arn="
      @system_arn.inspect(io)
      io << ", system_id="
      @system_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", sharing_enabled="
      @sharing_enabled.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", organization_id="
      @organization_id.inspect(io)
      io << ", ou_id="
      @ou_id.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # Metadata for a system created event.
  class SystemCreatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Metadata for a system deleted event.
  class SystemDeletedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents an event in the system event log.
  class SystemEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the event.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The timestamp of the event.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of the event.
    member event_type : (AWS::Resiliencehubv2::SystemEventType | ::String), "eventType", converter: AWS::Resiliencehubv2::Converters::SystemEventType, required: true

    # **Required.**
    member system_arn : ::String, "systemArn", required: true

    # **Required.**
    # The actor that triggered the event.
    member actor : AWS::Resiliencehubv2::EventActor, "actor", required: true

    # **Required.**
    # The details of the event.
    member event_details : AWS::Resiliencehubv2::SystemEventDetails, "eventDetails", required: true

    define_shape_methods
  end

  # Contains the details of a system event.
  class SystemEventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The title of the event.
    member title : ::String, "title", required: true

    # **Required.**
    # The description of the event.
    member description : ::String, "description", required: true

    member event_metadata : AWS::Resiliencehubv2::SystemEventMetadata::Type, "eventMetadata", converter: AWS::Resiliencehubv2::SystemEventMetadata

    define_shape_methods
  end

  # Type-specific metadata for each system event type.
  module SystemEventMetadata
    module Readers
      define_variant_readers(
        {as_system_created, Variants::SystemCreated, AWS::Resiliencehubv2::SystemCreatedMetadata},
        {as_system_deleted, Variants::SystemDeleted, AWS::Resiliencehubv2::SystemDeletedMetadata},
        {as_system_user_journey_created, Variants::SystemUserJourneyCreated, AWS::Resiliencehubv2::SystemUserJourneyCreatedMetadata},
        {as_system_user_journey_updated, Variants::SystemUserJourneyUpdated, AWS::Resiliencehubv2::SystemUserJourneyUpdatedMetadata},
        {as_system_user_journey_deleted, Variants::SystemUserJourneyDeleted, AWS::Resiliencehubv2::SystemUserJourneyDeletedMetadata},
        {as_system_service_associated, Variants::SystemServiceAssociated, AWS::Resiliencehubv2::SystemServiceAssociatedMetadata},
        {as_system_service_disassociated, Variants::SystemServiceDisassociated, AWS::Resiliencehubv2::SystemServiceDisassociatedMetadata},
        {as_system_policy_associated, Variants::SystemPolicyAssociated, AWS::Resiliencehubv2::SystemPolicyAssociatedMetadata},
        {as_system_policy_disassociated, Variants::SystemPolicyDisassociated, AWS::Resiliencehubv2::SystemPolicyDisassociatedMetadata},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Metadata for a system created event.
      class SystemCreated
        getter value : AWS::Resiliencehubv2::SystemCreatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::SystemCreatedMetadata)
        end

        include Readers
        override_variant_reader(as_system_created, AWS::Resiliencehubv2::SystemCreatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::SystemCreatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a system deleted event.
      class SystemDeleted
        getter value : AWS::Resiliencehubv2::SystemDeletedMetadata

        def initialize(@value : AWS::Resiliencehubv2::SystemDeletedMetadata)
        end

        include Readers
        override_variant_reader(as_system_deleted, AWS::Resiliencehubv2::SystemDeletedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::SystemDeletedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a system user journey created event.
      class SystemUserJourneyCreated
        getter value : AWS::Resiliencehubv2::SystemUserJourneyCreatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::SystemUserJourneyCreatedMetadata)
        end

        include Readers
        override_variant_reader(as_system_user_journey_created, AWS::Resiliencehubv2::SystemUserJourneyCreatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::SystemUserJourneyCreatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a system user journey updated event.
      class SystemUserJourneyUpdated
        getter value : AWS::Resiliencehubv2::SystemUserJourneyUpdatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::SystemUserJourneyUpdatedMetadata)
        end

        include Readers
        override_variant_reader(as_system_user_journey_updated, AWS::Resiliencehubv2::SystemUserJourneyUpdatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::SystemUserJourneyUpdatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a system user journey deleted event.
      class SystemUserJourneyDeleted
        getter value : AWS::Resiliencehubv2::SystemUserJourneyDeletedMetadata

        def initialize(@value : AWS::Resiliencehubv2::SystemUserJourneyDeletedMetadata)
        end

        include Readers
        override_variant_reader(as_system_user_journey_deleted, AWS::Resiliencehubv2::SystemUserJourneyDeletedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::SystemUserJourneyDeletedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a system service associated event.
      class SystemServiceAssociated
        getter value : AWS::Resiliencehubv2::SystemServiceAssociatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::SystemServiceAssociatedMetadata)
        end

        include Readers
        override_variant_reader(as_system_service_associated, AWS::Resiliencehubv2::SystemServiceAssociatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::SystemServiceAssociatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a system service disassociated event.
      class SystemServiceDisassociated
        getter value : AWS::Resiliencehubv2::SystemServiceDisassociatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::SystemServiceDisassociatedMetadata)
        end

        include Readers
        override_variant_reader(as_system_service_disassociated, AWS::Resiliencehubv2::SystemServiceDisassociatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::SystemServiceDisassociatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a system policy associated event.
      class SystemPolicyAssociated
        getter value : AWS::Resiliencehubv2::SystemPolicyAssociatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::SystemPolicyAssociatedMetadata)
        end

        include Readers
        override_variant_reader(as_system_policy_associated, AWS::Resiliencehubv2::SystemPolicyAssociatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::SystemPolicyAssociatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for a system policy disassociated event.
      class SystemPolicyDisassociated
        getter value : AWS::Resiliencehubv2::SystemPolicyDisassociatedMetadata

        def initialize(@value : AWS::Resiliencehubv2::SystemPolicyDisassociatedMetadata)
        end

        include Readers
        override_variant_reader(as_system_policy_disassociated, AWS::Resiliencehubv2::SystemPolicyDisassociatedMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::SystemPolicyDisassociatedMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SystemCreated | Variants::SystemDeleted | Variants::SystemUserJourneyCreated | Variants::SystemUserJourneyUpdated | Variants::SystemUserJourneyDeleted | Variants::SystemServiceAssociated | Variants::SystemServiceDisassociated | Variants::SystemPolicyAssociated | Variants::SystemPolicyDisassociated | Unknown

    define_variant_factories(
      {system_created, SystemCreated, AWS::Resiliencehubv2::SystemCreatedMetadata},
      {system_deleted, SystemDeleted, AWS::Resiliencehubv2::SystemDeletedMetadata},
      {system_user_journey_created, SystemUserJourneyCreated, AWS::Resiliencehubv2::SystemUserJourneyCreatedMetadata},
      {system_user_journey_updated, SystemUserJourneyUpdated, AWS::Resiliencehubv2::SystemUserJourneyUpdatedMetadata},
      {system_user_journey_deleted, SystemUserJourneyDeleted, AWS::Resiliencehubv2::SystemUserJourneyDeletedMetadata},
      {system_service_associated, SystemServiceAssociated, AWS::Resiliencehubv2::SystemServiceAssociatedMetadata},
      {system_service_disassociated, SystemServiceDisassociated, AWS::Resiliencehubv2::SystemServiceDisassociatedMetadata},
      {system_policy_associated, SystemPolicyAssociated, AWS::Resiliencehubv2::SystemPolicyAssociatedMetadata},
      {system_policy_disassociated, SystemPolicyDisassociated, AWS::Resiliencehubv2::SystemPolicyDisassociatedMetadata},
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
                 when "systemCreated"              then Variants::SystemCreated.new(pull)
                 when "systemDeleted"              then Variants::SystemDeleted.new(pull)
                 when "systemUserJourneyCreated"   then Variants::SystemUserJourneyCreated.new(pull)
                 when "systemUserJourneyUpdated"   then Variants::SystemUserJourneyUpdated.new(pull)
                 when "systemUserJourneyDeleted"   then Variants::SystemUserJourneyDeleted.new(pull)
                 when "systemServiceAssociated"    then Variants::SystemServiceAssociated.new(pull)
                 when "systemServiceDisassociated" then Variants::SystemServiceDisassociated.new(pull)
                 when "systemPolicyAssociated"     then Variants::SystemPolicyAssociated.new(pull)
                 when "systemPolicyDisassociated"  then Variants::SystemPolicyDisassociated.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SystemEventMetadata",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SystemEventMetadata",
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
              in Variants::SystemCreated              then "systemCreated"
              in Variants::SystemDeleted              then "systemDeleted"
              in Variants::SystemUserJourneyCreated   then "systemUserJourneyCreated"
              in Variants::SystemUserJourneyUpdated   then "systemUserJourneyUpdated"
              in Variants::SystemUserJourneyDeleted   then "systemUserJourneyDeleted"
              in Variants::SystemServiceAssociated    then "systemServiceAssociated"
              in Variants::SystemServiceDisassociated then "systemServiceDisassociated"
              in Variants::SystemPolicyAssociated     then "systemPolicyAssociated"
              in Variants::SystemPolicyDisassociated  then "systemPolicyDisassociated"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Resiliencehubv2::SystemEventMetadata::Unknown"))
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
        pull.read_array { arr << ::AWS::Resiliencehubv2::SystemEventMetadata.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Resiliencehubv2::SystemEventMetadata.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Resiliencehubv2::SystemEventMetadata.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Resiliencehubv2::SystemEventMetadata.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::SystemEventType, SystemEventType,
    {SystemCreated, "SYSTEM_CREATED", ""},
    {SystemDeleted, "SYSTEM_DELETED", ""},
    {SystemUserJourneyCreated, "SYSTEM_USER_JOURNEY_CREATED", ""},
    {SystemUserJourneyUpdated, "SYSTEM_USER_JOURNEY_UPDATED", ""},
    {SystemUserJourneyDeleted, "SYSTEM_USER_JOURNEY_DELETED", ""},
    {SystemServiceAssociated, "SYSTEM_SERVICE_ASSOCIATED", ""},
    {SystemServiceDisassociated, "SYSTEM_SERVICE_DISASSOCIATED", ""},
    {SystemPolicyAssociated, "SYSTEM_POLICY_ASSOCIATED", ""},
    {SystemPolicyDisassociated, "SYSTEM_POLICY_DISASSOCIATED", ""},
  )

  # Metadata for a system policy associated event.
  class SystemPolicyAssociatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the associated policy.
    member policy_name : ::String, "policyName"

    member policy_arn : ::String, "policyArn"

    define_shape_methods
  end

  # Metadata for a system policy disassociated event.
  class SystemPolicyDisassociatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the disassociated policy.
    member policy_name : ::String, "policyName"

    member policy_arn : ::String, "policyArn"

    define_shape_methods
  end

  # Metadata for a system service associated event.
  class SystemServiceAssociatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the associated service.
    member service_name : ::String, "serviceName"

    member service_arn : ::String, "serviceArn"

    # The user journeys linking the service to the system.
    member user_journeys : ::Array(::String), "userJourneys"

    define_shape_methods
  end

  # Metadata for a system service disassociated event.
  class SystemServiceDisassociatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the disassociated service.
    member service_name : ::String, "serviceName"

    member service_arn : ::String, "serviceArn"

    # The user journeys affected by the disassociation.
    member user_journeys_affected : ::Array(::String), "userJourneysAffected"

    # A comment about the disassociation.
    member comment : ::String, "comment"

    define_shape_methods
  end

  # Contains summary information about a system.
  class SystemSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member system_id : ::String, "systemId", required: true

    # **Required.**
    member name : ::String, "name", required: true

    member system_arn : ::String, "systemArn"

    # The number of user journeys in the system.
    member user_journeys_count : ::Int32, "userJourneysCount"

    # The number of services in the system.
    member services_count : ::Int32, "servicesCount"

    # Displayed only if caller has access.
    member organization_id : ::String, "organizationId"

    # Displayed only if caller has access.
    member ou_id : ::String, "ouId"

    # The timestamp when the system was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the system was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Metadata for a system user journey created event.
  class SystemUserJourneyCreatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the created user journey.
    member user_journey_name : ::String, "userJourneyName"

    # The services associated with the created user journey.
    member associated_services : ::Array(AWS::Resiliencehubv2::ServiceReference), "associatedServices"

    define_shape_methods
  end

  # Metadata for a system user journey deleted event.
  class SystemUserJourneyDeletedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the deleted user journey.
    member user_journey_name : ::String, "userJourneyName"

    # The services that were associated at the time of deletion.
    member associated_services_at_deletion : ::Array(AWS::Resiliencehubv2::ServiceReference), "associatedServicesAtDeletion"

    define_shape_methods
  end

  # Metadata for a system user journey updated event.
  class SystemUserJourneyUpdatedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the updated user journey.
    member user_journey_name : ::String, "userJourneyName"

    # The changes made to the user journey.
    member changes : AWS::Resiliencehubv2::UserJourneyChanges, "changes"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains an effective RTO or RPO value and its source.
  class TargetSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The RTO or RPO value in minutes.
    member value : ::Int32, "value"

    member policy_name : ::String, "policyName"

    # Indicates whether the value comes from the service's own account or a
    # cross-account policy.
    member source : (AWS::Resiliencehubv2::PolicyValueSource | ::String), "source", converter: AWS::Resiliencehubv2::Converters::PolicyValueSource

    define_shape_methods
  end

  # Represents a test created for a service by configuring a test template.
  class Test
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the test.
    member test_id : ::String, "testId", required: true

    # **Required.**
    # The ARN of the test template the test was created from.
    member test_template_arn : ::String, "testTemplateArn", required: true

    # **Required.**
    # The ARN of the service the test belongs to.
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The name of the test.
    member name : ::String, "name", required: true

    # **Required.**
    # The total number of runs of the test.
    member total_test_runs : ::Int32, "totalTestRuns", required: true

    # **Required.**
    # The number of successful runs of the test.
    member successful_test_runs : ::Int32, "successfulTestRuns", required: true

    # **Required.**
    # The timestamp when the test was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The version of the test template that the test is pinned to. This
    # value is 1 for recommended test templates.
    member test_template_version : ::String, "testTemplateVersion"

    # The fault actions the test runs.
    member actions : ::Array(AWS::Resiliencehubv2::TestAction), "actions"

    # The logging configuration for the test.
    member logging_configuration : AWS::Resiliencehubv2::LoggingConfiguration, "loggingConfiguration"

    # The stop conditions for the test.
    member stop_conditions : ::Array(AWS::Resiliencehubv2::StopCondition), "stopConditions"

    # The name of the IAM execution role used to run the test.
    member role_name : ::String, "roleName"

    # The parameter values configured for the test.
    member parameters : ::Hash(::String, ::Array(::String)), "parameters"

    # How AWS Resilience Hub evaluates the runs of the test, from the
    # template version that the test is pinned to. Present for tests created
    # from custom test templates only.
    member evaluation_criteria : (AWS::Resiliencehubv2::TestEvaluationCriteria | ::String), "evaluationCriteria", converter: AWS::Resiliencehubv2::Converters::TestEvaluationCriteria

    # The test boundary of the test template that the test was created from.
    # Present for tests created from custom test templates only.
    member test_boundary : (AWS::Resiliencehubv2::TestBoundary | ::String), "testBoundary", converter: AWS::Resiliencehubv2::Converters::TestBoundary

    # The maximum duration of a test run, in minutes, from the template
    # version that the test is pinned to. Present for tests created from
    # custom test templates only.
    member max_duration_in_minutes : ::Int32, "maxDurationInMinutes"

    define_shape_methods
  end

  # Represents a fault action that a test runs, along with the resource type
  # it targets.
  class TestAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the fault action.
    member action_id : ::String, "actionId", required: true

    # **Required.**
    # The resource type that the action targets.
    member resource_type : ::String, "resourceType", required: true

    # A description of the fault action.
    member description : ::String, "description"

    # The name of the action within the test template. Present for custom
    # test templates only.
    member action_name : ::String, "actionName"

    # The parameters of the FIS action. Present for custom test templates
    # only.
    member parameters : ::Hash(::String, ::String), "parameters"

    # The names of the actions in the same test template that must finish
    # before this action starts.
    member start_after : ::Array(::String), "startAfter"

    define_shape_methods
  end

  # The scope of the disruption that a test simulates. Same values as
  # `TestTemplateTestBoundary`.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::TestBoundary, TestBoundary,
    {MultiRegion, "MULTI_REGION", ""},
    {AvailabilityZone, "AVAILABILITY_ZONE", ""},
    {Region, "REGION", ""},
  )

  # How AWS Resilience Hub evaluates the runs of a test. Same values as
  # `TestTemplateEvaluationCriteria`.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::TestEvaluationCriteria, TestEvaluationCriteria,
    {Rto, "RTO", ""},
    {SustainedHealth, "SUSTAINED_HEALTH", ""},
  )

  # Represents a single run of a test. Configuration is snapshotted from the
  # test and service at the time the run is started.
  class TestRun
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the test run.
    member test_run_id : ::String, "testRunId", required: true

    # **Required.**
    # The identifier of the test that was run.
    member test_id : ::String, "testId", required: true

    # **Required.**
    # The current status of the test run.
    member status : (AWS::Resiliencehubv2::TestRunStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::TestRunStatus, required: true

    # **Required.**
    # The timestamp when the test run started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The ARN of the test template snapshotted from the test when the run
    # was started.
    member test_template_arn : ::String, "testTemplateArn", required: true

    # The ARN of the service the test run belongs to.
    member service_arn : ::String, "serviceArn"

    # The timestamp when the test run ended.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    # The AWS Fault Injection Service (AWS FIS) experiments run as part of
    # the test run.
    member experiments : ::Array(AWS::Resiliencehubv2::ExperimentDetails), "experiments"

    # The number of events recorded for the test run. Use ListTestRunEvents
    # to retrieve the details.
    member event_count : ::Int32, "eventCount"

    # The parameter values used for the test run.
    member parameters : ::Hash(::String, ::Array(::String)), "parameters"

    # The maximum duration of the test run, in minutes, when the run
    # started. Present for test runs of tests created from custom test
    # templates only.
    member max_duration_in_minutes : ::Int32, "maxDurationInMinutes"

    # A human-readable reason for test run failure. Only present when the
    # status is FAILED or ERROR.
    member error_message : ::String, "errorMessage"

    # Reason code for a FAILED, FAILED_TO_COMPLETE, or ERROR run.
    member reason_code : (AWS::Resiliencehubv2::TestRunReasonCode | ::String), "reasonCode", converter: AWS::Resiliencehubv2::Converters::TestRunReasonCode

    # The stop conditions snapshotted from the test when the run was
    # started.
    member stop_conditions : ::Array(AWS::Resiliencehubv2::StopCondition), "stopConditions"

    # The logging configuration snapshotted from the test when the run was
    # started.
    member logging_configuration : AWS::Resiliencehubv2::LoggingConfiguration, "loggingConfiguration"

    # The IAM execution role name snapshotted from the test when the run was
    # started.
    member role_name : ::String, "roleName"

    # The version of the test template that the test run used. This value is
    # 1 for recommended test templates.
    member test_template_version : ::String, "testTemplateVersion"

    # The report configuration snapshotted from the service when the run was
    # started.
    member report_configuration : AWS::Resiliencehubv2::TestRunReportConfiguration, "reportConfiguration"

    # The resilience policy snapshotted from the service when the run was
    # started.
    member policy : AWS::Resiliencehubv2::TestRunPolicySnapshot, "policy"

    # The effective resilience policy values snapshotted from the service
    # when the run was started. The test run is evaluated against these
    # values.
    member effective_policy_values : AWS::Resiliencehubv2::TestRunEffectivePolicyValues, "effectivePolicyValues"

    # The report generation result for the test run. Present after report
    # generation completes or fails.
    member report_output : AWS::Resiliencehubv2::ReportGenerationResult, "reportOutput"

    # The ARN of the ARC Region switch plan associated with the test run.
    member region_switch_plan_arn : ::String, "regionSwitchPlanArn"

    # The identifier of the ARC Region switch execution detected during the
    # test run.
    member region_switch_execution_id : ::String, "regionSwitchExecutionId"

    # The permission model snapshotted from the service when the run was
    # started.
    member permission_model : AWS::Resiliencehubv2::PermissionModel, "permissionModel"

    # The Regions snapshotted from the service when the run was started.
    member regions : ::Array(::String), "regions"

    # Indicates whether the test run targets resources in a single AWS
    # account or across multiple accounts.
    member account_targeting : (AWS::Resiliencehubv2::AccountTargeting | ::String), "accountTargeting", converter: AWS::Resiliencehubv2::Converters::AccountTargeting

    # The DevOps Agent investigation result for the test run, present when
    # the integration is enabled for the service.
    member dev_ops_agent_investigation : AWS::Resiliencehubv2::DevOpsAgentInvestigation, "devOpsAgentInvestigation"

    define_shape_methods
  end

  # The origin of a blocked dependency.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::TestRunDependencySource, TestRunDependencySource,
    {Discovered, "DISCOVERED", ""},
    {Manual, "MANUAL", ""},
  )

  # Contains summary information about a dependency that a test run blocked,
  # as captured when the run started.
  class TestRunDependencySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the dependency.
    member dependency_name : ::String, "dependencyName", required: true

    # **Required.**
    # The DNS name of the dependency that the test run blocked.
    member dns_name : ::String, "dnsName", required: true

    # **Required.**
    # The criticality classification of the dependency when the run started.
    # A dependency that was not discovered has the UNKNOWN criticality.
    member criticality : (AWS::Resiliencehubv2::DependencyCriticality | ::String), "criticality", converter: AWS::Resiliencehubv2::Converters::DependencyCriticality, required: true

    # **Required.**
    # The origin of the dependency. A discovered dependency was found by
    # dependency discovery; a manual dependency was entered when the run
    # started.
    member source : (AWS::Resiliencehubv2::TestRunDependencySource | ::String), "source", converter: AWS::Resiliencehubv2::Converters::TestRunDependencySource, required: true

    # The unique identifier of the dependency. Absent when the dependency
    # was entered manually and was not part of dependency discovery.
    member dependency_id : ::String, "dependencyId"

    # The location of the dependency.
    member location : ::String, "location"

    # The source Regions from which the dependency was detected.
    member source_regions : ::Array(::String), "sourceRegions"

    # The provider of the dependency.
    member provider : ::String, "provider"

    define_shape_methods
  end

  # Contains the effective resilience policy values captured onto a test run
  # from the service when the run was started.
  class TestRunEffectivePolicyValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The effective availability SLO value for the test run.
    member availability_slo : AWS::Resiliencehubv2::SloSource, "availabilitySlo"

    # The effective multi-AZ RTO value for the test run, in minutes.
    member multi_az_rto : AWS::Resiliencehubv2::TargetSource, "multiAzRto"

    # The effective multi-AZ RPO value for the test run, in minutes.
    member multi_az_rpo : AWS::Resiliencehubv2::TargetSource, "multiAzRpo"

    # The effective multi-Availability Zone (AZ) disaster recovery approach
    # for the test run.
    member multi_az_dr_approach : AWS::Resiliencehubv2::DisasterRecoverySource, "multiAzDrApproach"

    # The effective multi-Region RTO value for the test run, in minutes.
    member multi_region_rto : AWS::Resiliencehubv2::TargetSource, "multiRegionRto"

    # The effective multi-Region RPO value for the test run, in minutes.
    member multi_region_rpo : AWS::Resiliencehubv2::TargetSource, "multiRegionRpo"

    # The effective multi-Region disaster recovery approach for the test
    # run.
    member multi_region_dr_approach : AWS::Resiliencehubv2::DisasterRecoverySource, "multiRegionDrApproach"

    # The effective data recovery time between backups value for the test
    # run.
    member data_recovery_time_between_backups : AWS::Resiliencehubv2::TargetSource, "dataRecoveryTimeBetweenBackups"

    define_shape_methods
  end

  # A single event in a test run's timeline.
  class TestRunEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the event.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The type of the event, such as action_started, action_completed, or
    # rto_recovery_detected.
    member event_type : ::String, "eventType", required: true

    # **Required.**
    # A human-readable description of what happened.
    member message : ::String, "message", required: true

    # **Required.**
    # The timestamp when the event occurred.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Machine-parseable key-value attributes for the event.
    member attributes : ::Hash(::String, ::String), "attributes"

    define_shape_methods
  end

  # Summary information about an observability alarm snapshot captured for a
  # test run.
  class TestRunObservabilityAlarmSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the CloudWatch alarm.
    member alarm_arn : ::String, "alarmArn", required: true

    # **Required.**
    # The name of the CloudWatch alarm.
    member alarm_name : ::String, "alarmName", required: true

    # **Required.**
    # The Region of the CloudWatch alarm.
    member region : ::String, "region", required: true

    # **Required.**
    # The account ID that owns the CloudWatch alarm.
    member account_id : ::String, "accountId", required: true

    define_shape_methods
  end

  # A snapshot of the resilience policy captured onto a test run from the
  # service when the run was started.
  class TestRunPolicySnapshot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the policy.
    member policy_arn : ::String, "policyArn"

    # The name of the policy.
    member name : ::String, "name"

    # The availability SLO targets.
    member availability_slo : AWS::Resiliencehubv2::AvailabilitySlo, "availabilitySlo"

    # The multi-AZ resilience targets.
    member multi_az : AWS::Resiliencehubv2::MultiAzTargets, "multiAz"

    # The multi-Region resilience targets.
    member multi_region : AWS::Resiliencehubv2::MultiRegionTargets, "multiRegion"

    # The data recovery targets.
    member data_recovery : AWS::Resiliencehubv2::DataRecoveryTargets, "dataRecovery"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::TestRunReasonCode, TestRunReasonCode,
    {SuccessCriteriaNotMet, "SUCCESS_CRITERIA_NOT_MET", ""},
    {PermissionDenied, "PERMISSION_DENIED", ""},
    {InvalidConfiguration, "INVALID_CONFIGURATION", ""},
    {StopConditionNotOk, "STOP_CONDITION_NOT_OK", ""},
    {TargetNotFound, "TARGET_NOT_FOUND", ""},
    {QuotaExceeded, "QUOTA_EXCEEDED", ""},
    {PolicyNotConfigured, "POLICY_NOT_CONFIGURED", ""},
    {PolicyRtoMismatch, "POLICY_RTO_MISMATCH", ""},
    {Timeout, "TIMEOUT", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  # A snapshot of the report configuration captured onto a test run from the
  # service when the run was started.
  class TestRunReportConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output destinations for generated reports.
    member report_output : ::Array(AWS::Resiliencehubv2::ReportOutputConfiguration::Type), "reportOutput", converter: AWS::Resiliencehubv2::ReportOutputConfiguration::JSONArrayConverter, required: true

    define_shape_methods
  end

  # A state-change event observed for a test run monitoring source.
  class TestRunSourceEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamp when the event occurred.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The ARN of the monitoring source the event belongs to.
    member source_arn : ::String, "sourceArn", required: true

    # **Required.**
    # The type of the event. ALARM indicates an event from a CloudWatch
    # alarm source; the detail member carries either the alarm state change
    # or a collection error.
    member event_type : (AWS::Resiliencehubv2::TestRunSourceEventType | ::String), "eventType", converter: AWS::Resiliencehubv2::Converters::TestRunSourceEventType, required: true

    # **Required.**
    # The event payload.
    member detail : AWS::Resiliencehubv2::TestRunSourceEventDetail::Type, "detail", converter: AWS::Resiliencehubv2::TestRunSourceEventDetail, required: true

    define_shape_methods
  end

  # The payload of a test run source event. Exactly one member is set.
  module TestRunSourceEventDetail
    module Readers
      define_variant_readers(
        {as_alarm_state_change, Variants::AlarmStateChange, AWS::Resiliencehubv2::AlarmStateChangeDetail},
        {as_error, Variants::Error, AWS::Resiliencehubv2::TestRunSourceEventError},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A CloudWatch alarm state change.
      class AlarmStateChange
        getter value : AWS::Resiliencehubv2::AlarmStateChangeDetail

        def initialize(@value : AWS::Resiliencehubv2::AlarmStateChangeDetail)
        end

        include Readers
        override_variant_reader(as_alarm_state_change, AWS::Resiliencehubv2::AlarmStateChangeDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::AlarmStateChangeDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An error that prevented event collection from the source.
      class Error
        getter value : AWS::Resiliencehubv2::TestRunSourceEventError

        def initialize(@value : AWS::Resiliencehubv2::TestRunSourceEventError)
        end

        include Readers
        override_variant_reader(as_error, AWS::Resiliencehubv2::TestRunSourceEventError)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::TestRunSourceEventError.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AlarmStateChange | Variants::Error | Unknown

    define_variant_factories(
      {alarm_state_change, AlarmStateChange, AWS::Resiliencehubv2::AlarmStateChangeDetail},
      {error, Error, AWS::Resiliencehubv2::TestRunSourceEventError},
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
                 when "alarmStateChange" then Variants::AlarmStateChange.new(pull)
                 when "error"            then Variants::Error.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TestRunSourceEventDetail",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TestRunSourceEventDetail",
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
              in Variants::AlarmStateChange then "alarmStateChange"
              in Variants::Error            then "error"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Resiliencehubv2::TestRunSourceEventDetail::Unknown"))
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
        pull.read_array { arr << ::AWS::Resiliencehubv2::TestRunSourceEventDetail.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Resiliencehubv2::TestRunSourceEventDetail.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Resiliencehubv2::TestRunSourceEventDetail.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Resiliencehubv2::TestRunSourceEventDetail.to_json(__v, json) } }
        end
      end
    end
  end

  # Describes an error that prevented event collection from a test run
  # monitoring source.
  class TestRunSourceEventError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member error_code : (AWS::Resiliencehubv2::TestRunSourceEventErrorCode | ::String), "errorCode", converter: AWS::Resiliencehubv2::Converters::TestRunSourceEventErrorCode, required: true

    # **Required.**
    # A human-readable description of the error.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  # The cause of a source event collection error.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::TestRunSourceEventErrorCode, TestRunSourceEventErrorCode,
    {AccessDenied, "ACCESS_DENIED", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  # The type of a test run source event. ALARM indicates an event produced
  # from a CloudWatch alarm source.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::TestRunSourceEventType, TestRunSourceEventType,
    {Alarm, "ALARM", ""},
  )

  # A monitoring-source snapshot captured for a test run. Exactly one member
  # is set.
  module TestRunSourceSummary
    module Readers
      define_variant_readers(
        {as_success_criteria_alarm, Variants::SuccessCriteriaAlarm, AWS::Resiliencehubv2::TestRunSuccessCriteriaAlarmSummary},
        {as_observability_alarm, Variants::ObservabilityAlarm, AWS::Resiliencehubv2::TestRunObservabilityAlarmSummary},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A success criteria alarm snapshot captured for the test run.
      class SuccessCriteriaAlarm
        getter value : AWS::Resiliencehubv2::TestRunSuccessCriteriaAlarmSummary

        def initialize(@value : AWS::Resiliencehubv2::TestRunSuccessCriteriaAlarmSummary)
        end

        include Readers
        override_variant_reader(as_success_criteria_alarm, AWS::Resiliencehubv2::TestRunSuccessCriteriaAlarmSummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::TestRunSuccessCriteriaAlarmSummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An observability alarm snapshot captured for the test run.
      class ObservabilityAlarm
        getter value : AWS::Resiliencehubv2::TestRunObservabilityAlarmSummary

        def initialize(@value : AWS::Resiliencehubv2::TestRunObservabilityAlarmSummary)
        end

        include Readers
        override_variant_reader(as_observability_alarm, AWS::Resiliencehubv2::TestRunObservabilityAlarmSummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::TestRunObservabilityAlarmSummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SuccessCriteriaAlarm | Variants::ObservabilityAlarm | Unknown

    define_variant_factories(
      {success_criteria_alarm, SuccessCriteriaAlarm, AWS::Resiliencehubv2::TestRunSuccessCriteriaAlarmSummary},
      {observability_alarm, ObservabilityAlarm, AWS::Resiliencehubv2::TestRunObservabilityAlarmSummary},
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
                 when "successCriteriaAlarm" then Variants::SuccessCriteriaAlarm.new(pull)
                 when "observabilityAlarm"   then Variants::ObservabilityAlarm.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TestRunSourceSummary",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TestRunSourceSummary",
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
              in Variants::SuccessCriteriaAlarm then "successCriteriaAlarm"
              in Variants::ObservabilityAlarm   then "observabilityAlarm"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Resiliencehubv2::TestRunSourceSummary::Unknown"))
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
        pull.read_array { arr << ::AWS::Resiliencehubv2::TestRunSourceSummary.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Resiliencehubv2::TestRunSourceSummary.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Resiliencehubv2::TestRunSourceSummary.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Resiliencehubv2::TestRunSourceSummary.to_json(__v, json) } }
        end
      end
    end
  end

  # The type of a test run monitoring-source snapshot.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::TestRunSourceType, TestRunSourceType,
    {SuccessCriteria, "SUCCESS_CRITERIA", ""},
    {Observability, "OBSERVABILITY", ""},
  )

  # The status of a test run through its lifecycle.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::TestRunStatus, TestRunStatus,
    {Initializing, "INITIALIZING", ""},
    {Running, "RUNNING", ""},
    {Stopping, "STOPPING", ""},
    {Passed, "PASSED", ""},
    {Failed, "FAILED", ""},
    {Stopped, "STOPPED", ""},
    {Error, "ERROR", ""},
    {FailedToComplete, "FAILED_TO_COMPLETE", ""},
  )

  # Summary information about a success criteria alarm snapshot captured for
  # a test run.
  class TestRunSuccessCriteriaAlarmSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the CloudWatch alarm.
    member alarm_arn : ::String, "alarmArn", required: true

    # **Required.**
    # The name of the CloudWatch alarm.
    member alarm_name : ::String, "alarmName", required: true

    # **Required.**
    # The Region of the CloudWatch alarm.
    member region : ::String, "region", required: true

    # **Required.**
    # The account ID that owns the CloudWatch alarm.
    member account_id : ::String, "accountId", required: true

    # The evaluation outcome of the source. Absent while the source has not
    # yet been evaluated; set to the terminal outcome afterwards.
    member outcome : (AWS::Resiliencehubv2::TestSourceOutcome | ::String), "outcome", converter: AWS::Resiliencehubv2::Converters::TestSourceOutcome

    # A human-readable reason for the outcome.
    member outcome_reason : ::String, "outcomeReason"

    define_shape_methods
  end

  # Contains the data behind the test run success rate signal.
  class TestRunSuccessRateDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of recommended test templates whose latest run passed or
    # failed.
    member total_test_run_count : ::Int32, "totalTestRunCount"

    # The number of recommended test templates whose latest run passed.
    member passed_test_run_count : ::Int32, "passedTestRunCount"

    define_shape_methods
  end

  # Defines the settings of the test run success rate signal.
  class TestRunSuccessRateSignal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The enablement status of the signal.
    member status : (AWS::Resiliencehubv2::EnablementStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::EnablementStatus

    # The weight of the signal in the resilience score.
    member weight : ::Int32, "weight"

    define_shape_methods
  end

  # Contains summary information about a test run.
  class TestRunSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the test run.
    member test_run_id : ::String, "testRunId", required: true

    # **Required.**
    # The current status of the test run.
    member status : (AWS::Resiliencehubv2::TestRunStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::TestRunStatus, required: true

    # **Required.**
    # The timestamp when the test run started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The ARN of the test template the test run was based on.
    member test_template_arn : ::String, "testTemplateArn", required: true

    # The timestamp when the test run ended.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    # The version of the test template that the test run used. This value is
    # 1 for recommended test templates.
    member test_template_version : ::String, "testTemplateVersion"

    # The ARN of the service the test run belongs to.
    member service_arn : ::String, "serviceArn"

    # A human-readable reason for test run failure. Only present when the
    # status is FAILED or ERROR.
    member error_message : ::String, "errorMessage"

    # Reason code for a FAILED, FAILED_TO_COMPLETE, or ERROR run.
    member reason_code : (AWS::Resiliencehubv2::TestRunReasonCode | ::String), "reasonCode", converter: AWS::Resiliencehubv2::Converters::TestRunReasonCode

    # Indicates whether the test run targets resources in a single AWS
    # account or across multiple accounts.
    member account_targeting : (AWS::Resiliencehubv2::AccountTargeting | ::String), "accountTargeting", converter: AWS::Resiliencehubv2::Converters::AccountTargeting

    define_shape_methods
  end

  # Identifies a monitoring source to add to or remove from a test. Exactly
  # one member is set.
  module TestSourceInput
    module Readers
      define_variant_readers(
        {as_success_criteria_alarm, Variants::SuccessCriteriaAlarm, AWS::Resiliencehubv2::SuccessCriteriaAlarmInput},
        {as_observability_alarm, Variants::ObservabilityAlarm, AWS::Resiliencehubv2::ObservabilityAlarmInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A success criteria alarm that determines whether the test passes or
      # fails.
      class SuccessCriteriaAlarm
        getter value : AWS::Resiliencehubv2::SuccessCriteriaAlarmInput

        def initialize(@value : AWS::Resiliencehubv2::SuccessCriteriaAlarmInput)
        end

        include Readers
        override_variant_reader(as_success_criteria_alarm, AWS::Resiliencehubv2::SuccessCriteriaAlarmInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::SuccessCriteriaAlarmInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An observability alarm included for visibility only.
      class ObservabilityAlarm
        getter value : AWS::Resiliencehubv2::ObservabilityAlarmInput

        def initialize(@value : AWS::Resiliencehubv2::ObservabilityAlarmInput)
        end

        include Readers
        override_variant_reader(as_observability_alarm, AWS::Resiliencehubv2::ObservabilityAlarmInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::ObservabilityAlarmInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SuccessCriteriaAlarm | Variants::ObservabilityAlarm | Unknown

    define_variant_factories(
      {success_criteria_alarm, SuccessCriteriaAlarm, AWS::Resiliencehubv2::SuccessCriteriaAlarmInput},
      {observability_alarm, ObservabilityAlarm, AWS::Resiliencehubv2::ObservabilityAlarmInput},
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
                 when "successCriteriaAlarm" then Variants::SuccessCriteriaAlarm.new(pull)
                 when "observabilityAlarm"   then Variants::ObservabilityAlarm.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TestSourceInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TestSourceInput",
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
              in Variants::SuccessCriteriaAlarm then "successCriteriaAlarm"
              in Variants::ObservabilityAlarm   then "observabilityAlarm"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Resiliencehubv2::TestSourceInput::Unknown"))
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
        pull.read_array { arr << ::AWS::Resiliencehubv2::TestSourceInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Resiliencehubv2::TestSourceInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Resiliencehubv2::TestSourceInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Resiliencehubv2::TestSourceInput.to_json(__v, json) } }
        end
      end
    end
  end

  # The evaluation outcome of a test run success criteria source.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::TestSourceOutcome, TestSourceOutcome,
    {Passed, "PASSED", ""},
    {Failed, "FAILED", ""},
    {Error, "ERROR", ""},
  )

  # A configured monitoring source returned by ListTestSources. Exactly one
  # member is set.
  module TestSourceSummary
    module Readers
      define_variant_readers(
        {as_success_criteria_alarm, Variants::SuccessCriteriaAlarm, AWS::Resiliencehubv2::SuccessCriteriaAlarmSummary},
        {as_observability_alarm, Variants::ObservabilityAlarm, AWS::Resiliencehubv2::ObservabilityAlarmSummary},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A configured success criteria alarm.
      class SuccessCriteriaAlarm
        getter value : AWS::Resiliencehubv2::SuccessCriteriaAlarmSummary

        def initialize(@value : AWS::Resiliencehubv2::SuccessCriteriaAlarmSummary)
        end

        include Readers
        override_variant_reader(as_success_criteria_alarm, AWS::Resiliencehubv2::SuccessCriteriaAlarmSummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::SuccessCriteriaAlarmSummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A configured observability alarm.
      class ObservabilityAlarm
        getter value : AWS::Resiliencehubv2::ObservabilityAlarmSummary

        def initialize(@value : AWS::Resiliencehubv2::ObservabilityAlarmSummary)
        end

        include Readers
        override_variant_reader(as_observability_alarm, AWS::Resiliencehubv2::ObservabilityAlarmSummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Resiliencehubv2::ObservabilityAlarmSummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SuccessCriteriaAlarm | Variants::ObservabilityAlarm | Unknown

    define_variant_factories(
      {success_criteria_alarm, SuccessCriteriaAlarm, AWS::Resiliencehubv2::SuccessCriteriaAlarmSummary},
      {observability_alarm, ObservabilityAlarm, AWS::Resiliencehubv2::ObservabilityAlarmSummary},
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
                 when "successCriteriaAlarm" then Variants::SuccessCriteriaAlarm.new(pull)
                 when "observabilityAlarm"   then Variants::ObservabilityAlarm.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TestSourceSummary",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TestSourceSummary",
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
              in Variants::SuccessCriteriaAlarm then "successCriteriaAlarm"
              in Variants::ObservabilityAlarm   then "observabilityAlarm"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Resiliencehubv2::TestSourceSummary::Unknown"))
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
        pull.read_array { arr << ::AWS::Resiliencehubv2::TestSourceSummary.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Resiliencehubv2::TestSourceSummary.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Resiliencehubv2::TestSourceSummary.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Resiliencehubv2::TestSourceSummary.to_json(__v, json) } }
        end
      end
    end
  end

  # The purpose of a test monitoring source.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::TestSourceType, TestSourceType,
    {SuccessCriteria, "SUCCESS_CRITERIA", ""},
    {Observability, "OBSERVABILITY", ""},
  )

  # Contains summary information about a test.
  class TestSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the test.
    member test_id : ::String, "testId", required: true

    # **Required.**
    # The ARN of the test template the test was created from.
    member test_template_arn : ::String, "testTemplateArn", required: true

    # **Required.**
    # The ARN of the service the test belongs to.
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The total number of runs of the test.
    member total_test_runs : ::Int32, "totalTestRuns", required: true

    # **Required.**
    # The number of successful runs of the test.
    member successful_test_runs : ::Int32, "successfulTestRuns", required: true

    # **Required.**
    # The timestamp when the test was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The version of the test template that the test is pinned to. This
    # value is 1 for recommended test templates.
    member test_template_version : ::String, "testTemplateVersion"

    define_shape_methods
  end

  # A pre-configured, AWS recommended test that defines which resilience
  # capability to validate, the fault actions it runs, and the parameters it
  # accepts.
  class TestTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the test template.
    member test_template_arn : ::String, "testTemplateArn", required: true

    # **Required.**
    # The name of the test template.
    member name : ::String, "name", required: true

    # The scope of the disruption that the test template simulates.
    member test_boundary : (AWS::Resiliencehubv2::TestTemplateTestBoundary | ::String), "testBoundary", converter: AWS::Resiliencehubv2::Converters::TestTemplateTestBoundary

    # How AWS Resilience Hub evaluates the runs of tests that you create
    # from this test template.
    member evaluation_criteria : (AWS::Resiliencehubv2::TestTemplateEvaluationCriteria | ::String), "evaluationCriteria", converter: AWS::Resiliencehubv2::Converters::TestTemplateEvaluationCriteria

    # A description of the test template.
    member description : ::String, "description"

    # The description of the changes in this version. Absent when the
    # version has no description.
    member version_description : ::String, "versionDescription"

    # The parameters the test template accepts.
    member parameters : ::Array(AWS::Resiliencehubv2::TestTemplateParameter), "parameters"

    # The fault actions the test template runs.
    member actions : ::Array(AWS::Resiliencehubv2::TestAction), "actions"

    # The maximum duration of a test run, in minutes, calculated from the
    # longest chain of actions in the test template. Present for custom test
    # templates only.
    member max_duration_in_minutes : ::Int32, "maxDurationInMinutes"

    # The version of the test template. Recommended test templates have a
    # single version, 1.
    member version : ::String, "version"

    # The date and time that the test template was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the description or organization sharing of the
    # test template was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that this version was created. Absent for version 1.
    # For version 1, see `createdAt`.
    member version_created_at : ::Time, "versionCreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The tags on the test template. Recommended test templates don't have
    # tags.
    member tags : ::Hash(::String, ::String), "tags"

    # Specifies whether the owner shares the test template with their
    # organization. Returned only to the account that owns the template.
    member sharing_enabled : ::Bool, "sharingEnabled"

    # The identifier of the organization that the test template is shared
    # with. Present only while sharing is enabled.
    member organization_id : ::String, "organizationId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " test_template_arn="
      @test_template_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", test_boundary="
      @test_boundary.inspect(io)
      io << ", evaluation_criteria="
      @evaluation_criteria.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", version_description="
      @version_description.inspect(io)
      io << ", parameters="
      @parameters.inspect(io)
      io << ", actions="
      @actions.inspect(io)
      io << ", max_duration_in_minutes="
      @max_duration_in_minutes.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", version_created_at="
      @version_created_at.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", sharing_enabled="
      @sharing_enabled.inspect(io)
      io << ", organization_id="
      @organization_id.inspect(io)
      io << ">"
    end
  end

  # Defines a fault action in a custom test template.
  class TestTemplateActionInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the action that is unique within the test template. The
    # name can have up to 64 characters and can't contain whitespace. Other
    # actions use this name in `startAfter`.
    member action_name : ::String, "actionName", required: true

    # **Required.**
    # The identifier of the AWS Fault Injection Service (FIS) action to run,
    # for example `aws:ec2:stop-instances`.
    member action_id : ::String, "actionId", required: true

    # The parameters of the FIS action, as key-value pairs.
    member parameters : ::Hash(::String, ::String), "parameters"

    # The names of the actions in the same test template that must finish
    # before this action starts. You can specify up to 9 unique action
    # names, and the actions can't form a loop. If you don't specify any,
    # the action starts when the test run starts.
    member start_after : ::Array(::String), "startAfter"

    define_shape_methods
  end

  # How AWS Resilience Hub evaluates the runs of tests that you create from
  # a test template. The value is one of the following:
  #
  # - RTO — the service must recover within its recovery time objective
  #   (RTO).
  # - SUSTAINED_HEALTH — the service must stay healthy for the whole test
  #   run.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::TestTemplateEvaluationCriteria, TestTemplateEvaluationCriteria,
    {Rto, "RTO", ""},
    {SustainedHealth, "SUSTAINED_HEALTH", ""},
  )

  # Describes a parameter accepted by a test template.
  class TestTemplateParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parameter.
    member name : ::String, "name", required: true

    # **Required.**
    # The data type of the parameter.
    member type_ : (AWS::Resiliencehubv2::ParameterType | ::String), "type", converter: AWS::Resiliencehubv2::Converters::ParameterType, required: true

    # **Required.**
    # Indicates whether the parameter is required.
    member required : ::Bool, "required", required: true

    # A description of the parameter.
    member description : ::String, "description"

    # The default value of the parameter.
    member default_value : ::String, "defaultValue"

    # The maximum number of values the parameter accepts.
    member max_values : ::Int32, "maxValues"

    define_shape_methods
  end

  # Where a test template comes from, relative to you. The value is one of
  # the following:
  #
  # - AWS — a recommended test template owned by AWS.
  # - SELF — a custom test template in your account, including one that
  #   you share with your organization.
  # - CROSS_ACCOUNT — a custom test template that another account in your
  #   organization shares with you.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::TestTemplateSource, TestTemplateSource,
    {Aws, "AWS", ""},
    {Self, "SELF", ""},
    {CrossAccount, "CROSS_ACCOUNT", ""},
  )

  # Contains summary information about a test template.
  class TestTemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the test template.
    member test_template_arn : ::String, "testTemplateArn", required: true

    # **Required.**
    # The name of the test template.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of the test template.
    member description : ::String, "description", required: true

    # The scope of the disruption that the test template simulates.
    member test_boundary : (AWS::Resiliencehubv2::TestTemplateTestBoundary | ::String), "testBoundary", converter: AWS::Resiliencehubv2::Converters::TestTemplateTestBoundary

    # The latest version of the test template.
    member latest_version : ::String, "latestVersion"

    # Where the test template comes from, relative to you.
    member source : (AWS::Resiliencehubv2::TestTemplateSource | ::String), "source", converter: AWS::Resiliencehubv2::Converters::TestTemplateSource

    # The date and time that the test template was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # Specifies whether the owner shares the test template with their
    # organization. Returned only to the account that owns the template.
    member sharing_enabled : ::Bool, "sharingEnabled"

    # The identifier of the organization that the test template is shared
    # with. Present only while sharing is enabled.
    member organization_id : ::String, "organizationId"

    define_shape_methods
  end

  # The scope of the disruption that a test template simulates. The value is
  # one of the following:
  #
  # - AVAILABILITY_ZONE — the actions affect a single Availability Zone.
  #   Every action must be able to target a single Availability Zone.
  # - REGION — the actions affect a single AWS Region.
  # - MULTI_REGION — the actions affect more than one AWS Region.
  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::TestTemplateTestBoundary, TestTemplateTestBoundary,
    {MultiRegion, "MULTI_REGION", ""},
    {AvailabilityZone, "AVAILABILITY_ZONE", ""},
    {Region, "REGION", ""},
  )

  # Contains summary information about a version of a test template.
  class TestTemplateVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the test template.
    member test_template_arn : ::String, "testTemplateArn", required: true

    # **Required.**
    # The name of the test template.
    member name : ::String, "name", required: true

    # The description of the test template.
    member description : ::String, "description"

    # The description of the changes in this version. Absent when the
    # version has no description.
    member version_description : ::String, "versionDescription"

    # The date and time that this version was created. Absent for version 1.
    # For version 1, see the `createdAt` of the test template.
    member version_created_at : ::Time, "versionCreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The version number.
    member version : ::String, "version"

    define_shape_methods
  end

  # A testing recommendation to address a finding.
  class TestingRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of suggested testing changes.
    member suggested_changes : ::Array(::String), "suggestedChanges"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # Too many requests — rate limit exceeded.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::TopologyType, TopologyType,
    {Containment, "CONTAINMENT", ""},
    {DataFlow, "DATA_FLOW", ""},
    {Observability, "OBSERVABILITY", ""},
    {Permissions, "PERMISSIONS", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tag_keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAssertionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The unique identifier of the assertion to update.
    member assertion_id : ::String, "assertionId", required: true

    # The updated text content of the assertion.
    member text : ::String, "text"

    define_shape_methods
  end

  class UpdateAssertionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated assertion.
    member assertion : AWS::Resiliencehubv2::Assertion, "assertion", required: true

    define_shape_methods
  end

  class UpdateDependencyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The identifier of the dependency to update.
    member dependency_id : ::String, "dependencyId", required: true

    # The updated criticality level of the dependency.
    member criticality : (AWS::Resiliencehubv2::DependencyCriticality | ::String), "criticality", converter: AWS::Resiliencehubv2::Converters::DependencyCriticality

    # A comment about the dependency.
    member comment : ::String, "comment"

    define_shape_methods
  end

  class UpdateDependencyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the updated dependency.
    member dependency_id : ::String, "dependencyId", required: true

    # **Required.**
    # The name of the updated dependency.
    member dependency_name : ::String, "dependencyName", required: true

    # **Required.**
    # The location of the dependency.
    member location : ::String, "location", required: true

    # **Required.**
    # The criticality level of the dependency.
    member criticality : (AWS::Resiliencehubv2::DependencyCriticality | ::String), "criticality", converter: AWS::Resiliencehubv2::Converters::DependencyCriticality, required: true

    # **Required.**
    # The timestamp when the dependency was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The comment about the dependency.
    member comment : ::String, "comment"

    # The provider of the dependency.
    member provider : ::String, "provider"

    define_shape_methods
  end

  class UpdateFailureModeFindingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the finding to update.
    member finding_id : ::String, "findingId", required: true

    # **Required.**
    # The new status for the finding.
    member status : (AWS::Resiliencehubv2::FindingStatus | ::String), "status", converter: AWS::Resiliencehubv2::Converters::FindingStatus, required: true

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # A comment about the finding update.
    member comment : ::String, "comment"

    define_shape_methods
  end

  class UpdateFailureModeFindingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated finding.
    member finding : AWS::Resiliencehubv2::Finding, "finding"

    define_shape_methods
  end

  class UpdatePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member policy_arn : ::String, "policyArn", required: true

    member description : ::String, "description"

    # The updated availability SLO for the policy.
    member availability_slo : AWS::Resiliencehubv2::AvailabilitySlo, "availabilitySlo"

    # The updated multi-AZ disaster recovery targets for the policy.
    member multi_az : AWS::Resiliencehubv2::MultiAzTargets, "multiAz"

    # The updated multi-Region disaster recovery targets for the policy.
    member multi_region : AWS::Resiliencehubv2::MultiRegionTargets, "multiRegion"

    # The updated data recovery targets for the policy.
    member data_recovery : AWS::Resiliencehubv2::DataRecoveryTargets, "dataRecovery"

    # Specifies whether cross-account sharing is enabled for the policy.
    # Disabling sharing stops member services from using the policy.
    member sharing_enabled : ::Bool, "sharingEnabled"

    define_shape_methods
  end

  class UpdatePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated policy.
    member policy : AWS::Resiliencehubv2::Policy, "policy", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateServiceFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The identifier of the service function to update.
    member service_function_id : ::String, "serviceFunctionId", required: true

    member name : ::String, "name"

    member description : ::String, "description"

    # The updated criticality level of the service function.
    member criticality : (AWS::Resiliencehubv2::ServiceFunctionCriticality | ::String), "criticality", converter: AWS::Resiliencehubv2::Converters::ServiceFunctionCriticality

    define_shape_methods
  end

  class UpdateServiceFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated service function.
    member service_function : AWS::Resiliencehubv2::ServiceFunction, "serviceFunction", required: true

    define_shape_methods
  end

  class UpdateServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service_arn : ::String, "serviceArn", required: true

    member description : ::String, "description"

    # The updated systems to associate with the service.
    member associated_systems : ::Array(AWS::Resiliencehubv2::AssociatedSystem), "associatedSystems"

    member policy_arn : ::String, "policyArn"

    # The updated AWS Regions where the service operates.
    member regions : ::Array(::String), "regions"

    # The updated permission model for the service.
    member permission_model : AWS::Resiliencehubv2::PermissionModel, "permissionModel"

    member dependency_discovery : (AWS::Resiliencehubv2::DependencyDiscoveryInput | ::String), "dependencyDiscovery", converter: AWS::Resiliencehubv2::Converters::DependencyDiscoveryInput

    member report_configuration : AWS::Resiliencehubv2::ServiceReportConfiguration, "reportConfiguration"

    # The optional DevOps Agent integration configuration to set, replace,
    # or disconnect for the service. If you omit this field, the existing
    # DevOps Agent linkage stays unchanged.
    member dev_ops_agent_configuration : AWS::Resiliencehubv2::DevOpsAgentConfiguration, "devOpsAgentConfiguration"

    define_shape_methods
  end

  class UpdateServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated service.
    member service : AWS::Resiliencehubv2::Service, "service", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSystemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member system_arn : ::String, "systemArn", required: true

    member description : ::String, "description"

    # Whether cross-account sharing is enabled for the system.
    member sharing_enabled : ::Bool, "sharingEnabled"

    define_shape_methods
  end

  class UpdateSystemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated system.
    member system : AWS::Resiliencehubv2::System, "system", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " system="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateTestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the test to update.
    member test_id : ::String, "testId", required: true

    # **Required.**
    # The ARN of the service the test belongs to.
    member service_arn : ::String, "serviceArn", required: true

    # The updated logging configuration for the test.
    member logging_configuration : AWS::Resiliencehubv2::LoggingConfiguration, "loggingConfiguration"

    # The updated stop conditions for the test.
    member stop_conditions : ::Array(AWS::Resiliencehubv2::StopCondition), "stopConditions"

    # The updated IAM execution role name.
    member role_name : ::String, "roleName"

    # The updated parameter values for the test.
    member parameters : ::Hash(::String, ::Array(::String)), "parameters"

    # The version of the custom test template to pin the test to. The test
    # takes the actions, evaluation criteria, and duration of that version.
    # Member accounts can use only the latest version of a shared test
    # template. You can't change the version of a test that you created from
    # a recommended test template.
    #
    # AWS Resilience Hub checks the test boundary and RTO again for the new
    # version. If the version can't be used, the operation fails with the
    # message `Version N can't be used for this test`, followed by the
    # reason.
    member test_template_version : ::String, "testTemplateVersion"

    define_shape_methods
  end

  class UpdateTestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated test.
    member test : AWS::Resiliencehubv2::Test, "test", required: true

    define_shape_methods
  end

  class UpdateTestTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the test template to update.
    member test_template_arn : ::String, "testTemplateArn", required: true

    # The new description of the test template.
    member description : ::String, "description"

    # Specifies whether you share the test template with your organization.
    # To enable sharing, you must be the delegated administrator or the
    # management account of your organization.
    member sharing_enabled : ::Bool, "sharingEnabled"

    define_shape_methods
  end

  class UpdateTestTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated test template.
    member test_template : AWS::Resiliencehubv2::TestTemplate, "testTemplate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " test_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateUserJourneyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member system_arn : ::String, "systemArn", required: true

    # **Required.**
    # The identifier of the user journey to update.
    member user_journey_id : ::String, "userJourneyId", required: true

    member name : ::String, "name"

    member description : ::String, "description"

    member policy_arn : ::String, "policyArn"

    define_shape_methods
  end

  class UpdateUserJourneyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated user journey.
    member user_journey : AWS::Resiliencehubv2::UserJourney, "userJourney", required: true

    define_shape_methods
  end

  # Represents a user journey that defines a critical path through a system.
  class UserJourney
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the user journey.
    member user_journey_id : ::String, "userJourneyId", required: true

    # **Required.**
    member name : ::String, "name", required: true

    member description : ::String, "description"

    member policy_arn : ::String, "policyArn"

    # The timestamp when the user journey was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the user journey was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes changes made to a user journey.
  class UserJourneyChanges
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Changes to the user journey description.
    member journey_description : AWS::Resiliencehubv2::StringChange, "journeyDescription"

    # Changes to the services associated with the user journey.
    member associated_services : AWS::Resiliencehubv2::ServiceReferenceChanges, "associatedServices"

    define_shape_methods
  end

  # Contains summary information about a user journey.
  class UserJourneySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the user journey.
    member user_journey_id : ::String, "userJourneyId", required: true

    # **Required.**
    member name : ::String, "name", required: true

    # The timestamp when the user journey was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the user journey was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The reason for the validation failure.
    member reason : (AWS::Resiliencehubv2::ValidationExceptionReason | ::String), "reason", converter: AWS::Resiliencehubv2::Converters::ValidationExceptionReason

    # The list of fields that failed validation.
    member field_list : ::Array(AWS::Resiliencehubv2::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # Validation error — invalid input parameters.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Describes a field that failed validation.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field that failed validation.
    member name : ::String, "name", required: true

    # **Required.**
    # The validation error message for the field.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Resiliencehubv2::ValidationExceptionReason, ValidationExceptionReason,
    {InvalidFieldValue, "INVALID_FIELD_VALUE", ""},
    {DuplicateValue, "DUPLICATE_VALUE", ""},
    {MissingRequiredField, "MISSING_REQUIRED_FIELD", ""},
    {Other, "OTHER", ""},
  )
end
