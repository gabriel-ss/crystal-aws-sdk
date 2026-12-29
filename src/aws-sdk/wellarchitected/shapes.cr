require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::WellArchitected
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # User does not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # Account-level: Input for the Jira configuration.
  class AccountJiraConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Account-level: Jira issue management status.
    member issue_management_status : (AWS::WellArchitected::AccountJiraIssueManagementStatus | ::String), "IssueManagementStatus", converter: AWS::WellArchitected::Converters::AccountJiraIssueManagementStatus

    # Account-level: Jira issue management type.
    member issue_management_type : (AWS::WellArchitected::IssueManagementType | ::String), "IssueManagementType", converter: AWS::WellArchitected::Converters::IssueManagementType

    # Account-level: Jira project key to sync workloads to.
    member jira_project_key : ::String, "JiraProjectKey"

    # Account-level: Configuration status of the Jira integration.
    member integration_status : (AWS::WellArchitected::IntegrationStatusInput | ::String), "IntegrationStatus", converter: AWS::WellArchitected::Converters::IntegrationStatusInput

    define_shape_methods
  end

  # Account-level: Output configuration of the Jira integration.
  class AccountJiraConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Account-level: Configuration status of the Jira integration.
    member integration_status : (AWS::WellArchitected::IntegrationStatus | ::String), "IntegrationStatus", converter: AWS::WellArchitected::Converters::IntegrationStatus

    # Account-level: Jira issue management status.
    member issue_management_status : (AWS::WellArchitected::AccountJiraIssueManagementStatus | ::String), "IssueManagementStatus", converter: AWS::WellArchitected::Converters::AccountJiraIssueManagementStatus

    # Account-level: Jira issue management type.
    member issue_management_type : (AWS::WellArchitected::IssueManagementType | ::String), "IssueManagementType", converter: AWS::WellArchitected::Converters::IssueManagementType

    # Account-level: Jira subdomain URL.
    member subdomain : ::String, "Subdomain"

    # Account-level: Jira project key to sync workloads to.
    member jira_project_key : ::String, "JiraProjectKey"

    # Account-level: Status message on configuration of the Jira
    # integration.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::AccountJiraIssueManagementStatus, AccountJiraIssueManagementStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::AdditionalResourceType, AdditionalResourceType,
    {HelpfulResource, "HELPFUL_RESOURCE", ""},
    {ImprovementPlan, "IMPROVEMENT_PLAN", ""},
  )

  # The choice level additional resources for a custom lens.
  #
  # This field does not apply to Amazon Web Services official lenses.
  class AdditionalResources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Type of additional resource for a custom lens.
    member type_ : (AWS::WellArchitected::AdditionalResourceType | ::String), "Type", converter: AWS::WellArchitected::Converters::AdditionalResourceType

    # The URLs for additional resources, either helpful resources or
    # improvement plans, for a custom lens. Up to five additional URLs can
    # be specified.
    member content : ::Array(AWS::WellArchitected::ChoiceContent), "Content"

    define_shape_methods
  end

  # Summary of an optimization profile, including its configuration,
  # metadata, and audit information.
  class AgentProfileSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system name of the profile.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the optimization profile.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The identifier of the user or system that created this profile.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the profile was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The display name of the profile shown to users.
    member display_name : ::String, "displayName"

    # A description of the profile.
    member description : ::String, "description"

    # The business overview for this profile.
    member business_overview : ::String, "businessOverview"

    # The Amazon Web Services Well-Architected Framework pillars associated
    # with this profile. Not present for basic profiles.
    member pillars : ::Array((AWS::WellArchitected::Pillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::Pillar)

    # Indicates whether deletion protection is enabled for the profile.
    member deletion_protection : ::Bool, "deletionProtection", default: true

    # The type of the profile.
    member profile_type : (AWS::WellArchitected::ProfileType | ::String), "profileType", converter: AWS::WellArchitected::Converters::ProfileType

    # The ARN of the IAM execution role used for recommendation actions. Not
    # present for basic profiles.
    member execution_role_arn : ::String, "executionRoleArn"

    # The aggregation configuration that defines which Amazon Web Services
    # accounts and Regions to analyze. Not present for basic profiles.
    member aggregation_configuration : ::Array(AWS::WellArchitected::AggregationConfiguration), "aggregationConfiguration"

    # Indicates whether the profile is valid for scheduled recommendation
    # generation.
    member eligible_for_scheduled_generation : ::Bool, "eligibleForScheduledGeneration"

    # Indicates whether the profile is valid for manual architecture
    # generation.
    member eligible_for_architecture_generation : ::Bool, "eligibleForArchitectureGeneration"

    # A map of field paths to error messages for invalid or missing input
    # fields.
    member field_errors : ::Hash(::String, ::String), "fieldErrors"

    # The identifier of the user or system that last modified this profile.
    member last_modified_by : ::String, "lastModifiedBy"

    # The timestamp when the profile was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # The organizational monitoring boundary. Present only for
    # organizational profiles.
    member organizational_aggregation_configuration : AWS::WellArchitected::OrganizationalAggregationConfiguration, "organizationalAggregationConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", business_overview="
      io << "[REDACTED]"
      io << ", pillars="
      @pillars.inspect(io)
      io << ", deletion_protection="
      @deletion_protection.inspect(io)
      io << ", profile_type="
      @profile_type.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", aggregation_configuration="
      @aggregation_configuration.inspect(io)
      io << ", eligible_for_scheduled_generation="
      @eligible_for_scheduled_generation.inspect(io)
      io << ", eligible_for_architecture_generation="
      @eligible_for_architecture_generation.inspect(io)
      io << ", field_errors="
      @field_errors.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ", organizational_aggregation_configuration="
      @organizational_aggregation_configuration.inspect(io)
      io << ">"
    end
  end

  # Summary of a recommendation generation process initiated through the
  # agent API.
  class AgentRecommendationGenerationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the recommendation generation.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile used for this
    # generation.
    member profile_arn : ::String, "profileArn", required: true

    # **Required.**
    # The current status of the recommendation generation.
    member status : (AWS::WellArchitected::GenerationStatus | ::String), "status", converter: AWS::WellArchitected::Converters::GenerationStatus, required: true

    # **Required.**
    # The identifier of the user or system that started this generation.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the generation was started.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the recommendation generation.
    member name : ::String, "name"

    # The estimated time for the generation to complete.
    member estimated_completion_time : ::Time, "estimatedCompletionTime", converter: AWS::JSON::DateTimeStringConverter

    # The identifier of the user or system that last modified this
    # generation.
    member last_modified_by : ::String, "lastModifiedBy"

    # The timestamp when the generation was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # How the generation was started.
    member generation_type : (AWS::WellArchitected::GenerationType | ::String), "generationType", converter: AWS::WellArchitected::Converters::GenerationType

    # The recommendation types the generation covers.
    member generation_recommendation_types : ::Array((AWS::WellArchitected::RecommendationType | ::String)), "generationRecommendationTypes", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::RecommendationType)

    # The timestamp when the recommendation generation process started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the recommendation generation process completed.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # Details about the error if the generation status is ERROR.
    member error_details : AWS::WellArchitected::ErrorDetails, "errorDetails"

    define_shape_methods
  end

  # Summary of an agent recommendation item, representing an Amazon Web
  # Services resource or recommendation affected by the optimization
  # recommendation.
  class AgentRecommendationItemSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the recommendation item.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the associated recommendation.
    member recommendation_arn : ::String, "recommendationArn", required: true

    # **Required.**
    # The type of the recommendation item.
    member type_ : (AWS::WellArchitected::RecommendationItemType | ::String), "type", converter: AWS::WellArchitected::Converters::RecommendationItemType, required: true

    # **Required.**
    # Metadata containing a snapshot of the resource or recommendation at
    # the time of generation.
    member metadata : ::AWS::Document, "metadata", required: true

    # **Required.**
    # The identifier of the user or system that created this recommendation
    # item.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the recommendation item was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The identifier of the user or system that last modified this
    # recommendation item.
    member last_modified_by : ::String, "lastModifiedBy"

    # The timestamp when the recommendation item was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # The optional per-resource auto-remediation for this affected resource,
    # representing an SSM runbook execution. Present only when the item's
    # check is backed by an SSM automation runbook.
    member auto_remediation : AWS::WellArchitected::AutoRemediation, "autoRemediation"

    define_shape_methods
  end

  # The core fields for a remediation.
  class AgentRecommendationRemediation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the recommendation that this remediation belongs to.
    member recommendation_arn : ::String, "recommendationArn", required: true

    # **Required.**
    # The remediation method.
    member type_ : (AWS::WellArchitected::RemediationType | ::String), "type", converter: AWS::WellArchitected::Converters::RemediationType, required: true

    # **Required.**
    # The procedural steps to perform the remediation.
    member steps : ::Array(AWS::WellArchitected::RemediationStep), "steps", required: true

    # **Required.**
    # The identifier of the user or system that created this remediation.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the remediation was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # External references associated with the steps.
    member resource_links : ::Array(AWS::WellArchitected::ResourceLink), "resourceLinks"

    # The identifier of the user or system that last modified this
    # remediation.
    member last_modified_by : ::String, "lastModifiedBy"

    # The timestamp when the remediation was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommendation_arn="
      @recommendation_arn.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", steps="
      io << "[REDACTED]"
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", resource_links="
      @resource_links.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ">"
    end
  end

  # Summary of an agent optimization recommendation returned by list
  # operations.
  class AgentRecommendationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the recommendation.
    member recommendation_arn : ::String, "recommendationArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the associated profile.
    member profile_arn : ::String, "profileArn", required: true

    # **Required.**
    # The title of the recommendation.
    member title : ::String, "title", required: true

    # **Required.**
    # A description of the recommendation.
    member description : ::String, "description", required: true

    # **Required.**
    # The type of the recommendation.
    member type_ : (AWS::WellArchitected::RecommendationType | ::String), "type", converter: AWS::WellArchitected::Converters::RecommendationType, required: true

    # **Required.**
    # The Amazon Web Services Well-Architected Framework pillar that the
    # recommendation addresses.
    member pillar : (AWS::WellArchitected::Pillar | ::String), "pillar", converter: AWS::WellArchitected::Converters::Pillar, required: true

    # **Required.**
    # The priority of the recommendation.
    member priority : (AWS::WellArchitected::Priority | ::String), "priority", converter: AWS::WellArchitected::Converters::Priority, required: true

    # **Required.**
    # The effort required to implement the recommendation.
    member effort : (AWS::WellArchitected::Effort | ::String), "effort", converter: AWS::WellArchitected::Converters::Effort, required: true

    # **Required.**
    # The current status of the recommendation.
    member status : (AWS::WellArchitected::RecommendationStatus | ::String), "status", converter: AWS::WellArchitected::Converters::RecommendationStatus, required: true

    # **Required.**
    # The current state of the recommendation.
    member state : (AWS::WellArchitected::RecommendationState | ::String), "state", converter: AWS::WellArchitected::Converters::RecommendationState, required: true

    # **Required.**
    # The severity of the recommendation's impact.
    member impact : (AWS::WellArchitected::ImpactCategory | ::String), "impact", converter: AWS::WellArchitected::Converters::ImpactCategory, required: true

    # **Required.**
    # The return on investment estimate for the recommendation.
    member roi : AWS::WellArchitected::Roi, "roi", required: true

    # **Required.**
    # The identifier of the user or system that created this recommendation.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the recommendation was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The identifier of the generation that produced this recommendation.
    member generation_id : ::String, "generationId"

    # The free-text reason associated with the recommendation's most recent
    # status update.
    member update_reason : ::String, "updateReason"

    # The number of Amazon Web Services resources this recommendation
    # affects.
    member number_of_resources : ::Int32, "numberOfResources"

    # The Amazon Web Services services that the recommendation applies to.
    member aws_services : ::Array(::String), "awsServices"

    # The business units that own the affected resources.
    member business_units : ::Array(::String), "businessUnits"

    # The applications that the recommendation targets.
    member applications : ::Array(::String), "applications"

    # The identifier of the user or system that last modified this
    # recommendation.
    member last_modified_by : ::String, "lastModifiedBy"

    # The timestamp when the recommendation was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommendation_arn="
      @recommendation_arn.inspect(io)
      io << ", profile_arn="
      @profile_arn.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", pillar="
      @pillar.inspect(io)
      io << ", priority="
      @priority.inspect(io)
      io << ", effort="
      @effort.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", impact="
      @impact.inspect(io)
      io << ", roi="
      @roi.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", generation_id="
      @generation_id.inspect(io)
      io << ", update_reason="
      io << "[REDACTED]"
      io << ", number_of_resources="
      @number_of_resources.inspect(io)
      io << ", aws_services="
      @aws_services.inspect(io)
      io << ", business_units="
      @business_units.inspect(io)
      io << ", applications="
      @applications.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ">"
    end
  end

  # Configuration settings that define the scope of Amazon Web Services
  # resources to analyze for optimization recommendations.
  class AggregationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services account ID to analyze.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # A list of Amazon Web Services Regions to include in the analysis.
    member regions : ::Array(::String), "regions", required: true

    # **Required.**
    # The ARN of an IAM role to assume for resource analysis in this
    # account.
    member access_role_arn : ::String, "accessRoleArn", required: true

    define_shape_methods
  end

  # An answer of the question.
  class Answer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member question_id : ::String, "QuestionId"

    member pillar_id : ::String, "PillarId"

    member question_title : ::String, "QuestionTitle"

    member question_description : ::String, "QuestionDescription"

    member improvement_plan_url : ::String, "ImprovementPlanUrl"

    member helpful_resource_url : ::String, "HelpfulResourceUrl"

    # The helpful resource text to be displayed for a custom lens.
    #
    # This field does not apply to Amazon Web Services official lenses.
    member helpful_resource_display_text : ::String, "HelpfulResourceDisplayText"

    member choices : ::Array(AWS::WellArchitected::Choice), "Choices"

    member selected_choices : ::Array(::String), "SelectedChoices"

    # A list of selected choices to a question in your workload.
    member choice_answers : ::Array(AWS::WellArchitected::ChoiceAnswer), "ChoiceAnswers"

    member is_applicable : ::Bool, "IsApplicable"

    member risk : (AWS::WellArchitected::Risk | ::String), "Risk", converter: AWS::WellArchitected::Converters::Risk

    member notes : ::String, "Notes"

    # The reason why the question is not applicable to your workload.
    member reason : (AWS::WellArchitected::AnswerReason | ::String), "Reason", converter: AWS::WellArchitected::Converters::AnswerReason

    # Configuration of the Jira integration.
    member jira_configuration : AWS::WellArchitected::JiraConfiguration, "JiraConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::AnswerReason, AnswerReason,
    {OutOfScope, "OUT_OF_SCOPE", ""},
    {BusinessPriorities, "BUSINESS_PRIORITIES", ""},
    {ArchitectureConstraints, "ARCHITECTURE_CONSTRAINTS", ""},
    {Other, "OTHER", ""},
    {None, "NONE", ""},
  )

  # An answer summary of a lens review in a workload.
  class AnswerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member question_id : ::String, "QuestionId"

    member pillar_id : ::String, "PillarId"

    member question_title : ::String, "QuestionTitle"

    member choices : ::Array(AWS::WellArchitected::Choice), "Choices"

    member selected_choices : ::Array(::String), "SelectedChoices"

    # A list of selected choices to a question in your workload.
    member choice_answer_summaries : ::Array(AWS::WellArchitected::ChoiceAnswerSummary), "ChoiceAnswerSummaries"

    member is_applicable : ::Bool, "IsApplicable"

    member risk : (AWS::WellArchitected::Risk | ::String), "Risk", converter: AWS::WellArchitected::Converters::Risk

    # The reason why a choice is non-applicable to a question in your
    # workload.
    member reason : (AWS::WellArchitected::AnswerReason | ::String), "Reason", converter: AWS::WellArchitected::Converters::AnswerReason

    # The type of the question.
    member question_type : (AWS::WellArchitected::QuestionType | ::String), "QuestionType", converter: AWS::WellArchitected::Converters::QuestionType

    # Configuration of the Jira integration.
    member jira_configuration : AWS::WellArchitected::JiraConfiguration, "JiraConfiguration"

    define_shape_methods
  end

  # The type of application described by an application context.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::ApplicationType, ApplicationType,
    {Sas, "SAS", ""},
    {DesktopApplication, "DESKTOP_APPLICATION", ""},
    {Other, "OTHER", ""},
  )

  # Input to associate lens reviews.
  class AssociateLensesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    member lens_aliases : ::Array(::String), "LensAliases", required: true

    define_shape_methods
  end

  class AssociateProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    # The list of profile ARNs to associate with the workload.
    member profile_arns : ::Array(::String), "ProfileArns", required: true

    define_shape_methods
  end

  # The per-resource auto-remediation for a single affected resource.
  # Represents one AWS Systems Manager (SSM) runbook execution that targets
  # the resource. Present only when the resource's check is backed by an SSM
  # automation runbook.
  class AutoRemediation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A deep link to the SSM runbook execution page in the AWS Management
    # Console for this resource, with the execution parameters prefilled.
    member deep_link : ::String, "deepLink"

    # The AWS CLI command that triggers the same SSM runbook execution for
    # this resource. You can copy and run this command as-is.
    member cli_command : ::String, "cliCommand"

    define_shape_methods
  end

  # A best practice, or question choice, that has been identified as a risk
  # in this question.
  class BestPractice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member choice_id : ::String, "ChoiceId"

    member choice_title : ::String, "ChoiceTitle"

    define_shape_methods
  end

  # Account details for a Well-Architected best practice in relation to
  # Trusted Advisor checks.
  class CheckDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Trusted Advisor check ID.
    member id : ::String, "Id"

    # Trusted Advisor check name.
    member name : ::String, "Name"

    # Trusted Advisor check description.
    member description : ::String, "Description"

    # Provider of the check related to the best practice.
    member provider : (AWS::WellArchitected::CheckProvider | ::String), "Provider", converter: AWS::WellArchitected::Converters::CheckProvider

    # Well-Architected Lens ARN associated to the check.
    member lens_arn : ::String, "LensArn"

    member pillar_id : ::String, "PillarId"

    member question_id : ::String, "QuestionId"

    member choice_id : ::String, "ChoiceId"

    # Status associated to the check.
    member status : (AWS::WellArchitected::CheckStatus | ::String), "Status", converter: AWS::WellArchitected::Converters::CheckStatus

    member account_id : ::String, "AccountId"

    # Count of flagged resources associated to the check.
    member flagged_resources : ::Int32, "FlaggedResources"

    # Reason associated to the check.
    member reason : (AWS::WellArchitected::CheckFailureReason | ::String), "Reason", converter: AWS::WellArchitected::Converters::CheckFailureReason

    # The date and time when the check was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::CheckFailureReason, CheckFailureReason,
    {AssumeRoleError, "ASSUME_ROLE_ERROR", ""},
    {AccessDenied, "ACCESS_DENIED", ""},
    {UnknownError, "UNKNOWN_ERROR", ""},
    {PremiumSupportRequired, "PREMIUM_SUPPORT_REQUIRED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::CheckProvider, CheckProvider,
    {TrustedAdvisor, "TRUSTED_ADVISOR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::CheckStatus, CheckStatus,
    {Okay, "OKAY", ""},
    {Warning, "WARNING", ""},
    {Error, "ERROR", ""},
    {NotAvailable, "NOT_AVAILABLE", ""},
    {FetchFailed, "FETCH_FAILED", ""},
  )

  # Trusted Advisor check summary.
  class CheckSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Trusted Advisor check ID.
    member id : ::String, "Id"

    # Trusted Advisor check name.
    member name : ::String, "Name"

    # Provider of the check related to the best practice.
    member provider : (AWS::WellArchitected::CheckProvider | ::String), "Provider", converter: AWS::WellArchitected::Converters::CheckProvider

    # Trusted Advisor check description.
    member description : ::String, "Description"

    # The date and time when the check summary was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Well-Architected Lens ARN associated to the check.
    member lens_arn : ::String, "LensArn"

    member pillar_id : ::String, "PillarId"

    member question_id : ::String, "QuestionId"

    member choice_id : ::String, "ChoiceId"

    # Status associated to the check.
    member status : (AWS::WellArchitected::CheckStatus | ::String), "Status", converter: AWS::WellArchitected::Converters::CheckStatus

    # Account summary associated to the check.
    member account_summary : ::Hash((AWS::WellArchitected::CheckStatus | ::String), ::Int32), "AccountSummary", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WellArchitected::CheckStatus, AWS::JSON::IdentityConverter(::Int32))

    define_shape_methods
  end

  # A choice available to answer question.
  class Choice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member choice_id : ::String, "ChoiceId"

    member title : ::String, "Title"

    member description : ::String, "Description"

    # The helpful resource (both text and URL) for a particular choice.
    #
    # This field only applies to custom lenses. Each choice can have only
    # one helpful resource.
    member helpful_resource : AWS::WellArchitected::ChoiceContent, "HelpfulResource"

    # The improvement plan (both text and URL) for a particular choice.
    #
    # This field only applies to custom lenses. Each choice can have only
    # one improvement plan.
    member improvement_plan : AWS::WellArchitected::ChoiceContent, "ImprovementPlan"

    # The additional resources for a choice in a custom lens.
    #
    # A choice can have up to two additional resources: one of type
    # `HELPFUL_RESOURCE`, one of type `IMPROVEMENT_PLAN`, or both.
    member additional_resources : ::Array(AWS::WellArchitected::AdditionalResources), "AdditionalResources"

    define_shape_methods
  end

  # A choice that has been answered on a question in your workload.
  class ChoiceAnswer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member choice_id : ::String, "ChoiceId"

    # The status of a choice.
    member status : (AWS::WellArchitected::ChoiceStatus | ::String), "Status", converter: AWS::WellArchitected::Converters::ChoiceStatus

    # The reason why a choice is non-applicable to a question in your
    # workload.
    member reason : (AWS::WellArchitected::ChoiceReason | ::String), "Reason", converter: AWS::WellArchitected::Converters::ChoiceReason

    # The notes associated with a choice.
    member notes : ::String, "Notes"

    define_shape_methods
  end

  # A choice summary that has been answered on a question in your workload.
  class ChoiceAnswerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member choice_id : ::String, "ChoiceId"

    # The status of a choice.
    member status : (AWS::WellArchitected::ChoiceStatus | ::String), "Status", converter: AWS::WellArchitected::Converters::ChoiceStatus

    # The reason why a choice is non-applicable to a question in your
    # workload.
    member reason : (AWS::WellArchitected::ChoiceReason | ::String), "Reason", converter: AWS::WellArchitected::Converters::ChoiceReason

    define_shape_methods
  end

  # The choice content.
  class ChoiceContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The display text for the choice content.
    member display_text : ::String, "DisplayText"

    # The URL for the choice content.
    member url : ::String, "Url"

    define_shape_methods
  end

  # The choice level improvement plan.
  #
  # This value is only applicable to custom lenses.
  class ChoiceImprovementPlan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member choice_id : ::String, "ChoiceId"

    # The display text for the improvement plan.
    member display_text : ::String, "DisplayText"

    member improvement_plan_url : ::String, "ImprovementPlanUrl"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::ChoiceReason, ChoiceReason,
    {OutOfScope, "OUT_OF_SCOPE", ""},
    {BusinessPriorities, "BUSINESS_PRIORITIES", ""},
    {ArchitectureConstraints, "ARCHITECTURE_CONSTRAINTS", ""},
    {Other, "OTHER", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::ChoiceStatus, ChoiceStatus,
    {Selected, "SELECTED", ""},
    {NotApplicable, "NOT_APPLICABLE", ""},
    {Unselected, "UNSELECTED", ""},
  )

  # A list of choices to be updated.
  class ChoiceUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The status of a choice.
    member status : (AWS::WellArchitected::ChoiceStatus | ::String), "Status", converter: AWS::WellArchitected::Converters::ChoiceStatus, required: true

    # The reason why a choice is non-applicable to a question in your
    # workload.
    member reason : (AWS::WellArchitected::ChoiceReason | ::String), "Reason", converter: AWS::WellArchitected::Converters::ChoiceReason

    # The notes associated with a choice.
    member notes : ::String, "Notes"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    member resource_id : ::String, "ResourceId"

    # **Required.**
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The resource has already been processed, was deleted, or is too large.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # A metric that contributes to the consolidated report.
  class ConsolidatedReportMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metric type of a metric in the consolidated report. Currently only
    # WORKLOAD metric types are supported.
    member metric_type : (AWS::WellArchitected::MetricType | ::String), "MetricType", converter: AWS::WellArchitected::Converters::MetricType

    member risk_counts : ::Hash((AWS::WellArchitected::Risk | ::String), ::Int32), "RiskCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WellArchitected::Risk, AWS::JSON::IdentityConverter(::Int32))

    member workload_id : ::String, "WorkloadId"

    member workload_name : ::String, "WorkloadName"

    member workload_arn : ::String, "WorkloadArn"

    # The date and time when the consolidated report metric was last
    # updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The metrics for the lenses in the workload.
    member lenses : ::Array(AWS::WellArchitected::LensMetric), "Lenses"

    # The total number of lenses applied to the workload.
    member lenses_applied_count : ::Int32, "LensesAppliedCount"

    define_shape_methods
  end

  # Typed content structure for a context. Contains application-specific
  # fields that describe the environment used during recommendation
  # generation.
  class ContextContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Web Services account IDs associated with this application
    # context.
    member account_ids : ::Array(::String), "accountIds"

    # The Amazon Web Services Regions where this application operates.
    member regions : ::Array(::String), "regions"

    # The Amazon Web Services services used by this application.
    member aws_services : ::Array(::String), "awsServices"

    # The Amazon Web Services resource types relevant to this application.
    member resource_types : ::Array(::String), "resourceTypes"

    # Resource tags used to scope this application context.
    member resource_tags : ::Array(AWS::WellArchitected::ContextResourceTag), "resourceTags"

    # The AWS Organizations organizational unit (OU) IDs associated with
    # this application context. Valid only for organizational profiles;
    # rejected for standard profiles.
    member organizational_unit_ids : ::Array(::String), "organizationalUnitIds"

    # A free-form overview of the application.
    member application_overview : ::String, "applicationOverview"

    # The industry vertical for this application.
    member industry : ::String, "industry"

    # The type of the application.
    member application_type : (AWS::WellArchitected::ApplicationType | ::String), "applicationType", converter: AWS::WellArchitected::Converters::ApplicationType

    # The business criticality of the application.
    member criticality : (AWS::WellArchitected::Criticality | ::String), "criticality", converter: AWS::WellArchitected::Converters::Criticality

    # A free-form description of the application architecture.
    member architecture_overview : ::String, "architectureOverview"

    # Additional context not captured by other fields.
    member additional_context : ::String, "additionalContext"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_ids="
      @account_ids.inspect(io)
      io << ", regions="
      @regions.inspect(io)
      io << ", aws_services="
      @aws_services.inspect(io)
      io << ", resource_types="
      @resource_types.inspect(io)
      io << ", resource_tags="
      @resource_tags.inspect(io)
      io << ", organizational_unit_ids="
      @organizational_unit_ids.inspect(io)
      io << ", application_overview="
      io << "[REDACTED]"
      io << ", industry="
      io << "[REDACTED]"
      io << ", application_type="
      @application_type.inspect(io)
      io << ", criticality="
      @criticality.inspect(io)
      io << ", architecture_overview="
      io << "[REDACTED]"
      io << ", additional_context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A key-value pair representing a resource tag used to scope context
  # content.
  class ContextResourceTag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag key.
    member key : ::String, "key", required: true

    # **Required.**
    # The tag value.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # Summary of a context associated with a profile, representing application
  # or environment information used during recommendation generation.
  class ContextSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the context.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the associated profile.
    member profile_arn : ::String, "profileArn", required: true

    # **Required.**
    # The title of the context.
    member title : ::String, "title", required: true

    # **Required.**
    # The type of the context.
    member context_type : (AWS::WellArchitected::ContextType | ::String), "contextType", converter: AWS::WellArchitected::Converters::ContextType, required: true

    # **Required.**
    # The typed content of the context, containing application-specific
    # fields such as account IDs, Regions, services, and resource types.
    member content : AWS::WellArchitected::ContextContent, "content", required: true

    # **Required.**
    # The identifier of the user or system that created this context.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the context was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The type of application described by this context.
    member application_type : (AWS::WellArchitected::ApplicationType | ::String), "applicationType", converter: AWS::WellArchitected::Converters::ApplicationType

    # The business criticality of the application described by this context.
    member criticality : (AWS::WellArchitected::Criticality | ::String), "criticality", converter: AWS::WellArchitected::Converters::Criticality

    # The identifier of the user or system that last modified this context.
    member last_modified_by : ::String, "lastModifiedBy"

    # The timestamp when the context was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", profile_arn="
      @profile_arn.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", context_type="
      @context_type.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", application_type="
      @application_type.inspect(io)
      io << ", criticality="
      @criticality.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ">"
    end
  end

  # The type of a context, describing the kind of application or environment
  # metadata it carries.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::ContextType, ContextType,
    {Application, "APPLICATION", ""},
  )

  # Counts describing the coverage of a completed Organizational Report.
  # Includes the number of accounts in scope, how many had a profile, how
  # many failed, and aggregated recommendation counts by pillar and
  # priority. Returned only by GetAgentOrganizationalReport after the report
  # reaches COMPLETED status. Not returned on the list response.
  class CoverageSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Total number of accounts that were in scope for the report after
    # applying all filters and AWS Organizations membership validation.
    member total_accounts_in_scope : ::Int64, "totalAccountsInScope", required: true

    # **Required.**
    # Number of in-scope accounts that had an Agent Profile and were
    # successfully processed.
    member accounts_with_profile : ::Int64, "accountsWithProfile", required: true

    # **Required.**
    # Number of in-scope accounts that had no Agent Profile at the time of
    # the snapshot.
    member accounts_without_profile : ::Int64, "accountsWithoutProfile", required: true

    # **Required.**
    # Number of in-scope accounts that errored during processing. Equal to
    # the length of failedAccounts.
    member failed_account_count : ::Int64, "failedAccountCount", required: true

    # **Required.**
    # Total number of Agent Profiles contributing to the report.
    member total_profiles : ::Int64, "totalProfiles", required: true

    # **Required.**
    # Total number of recommendations included in the report across all
    # profiles and all pillars.
    member total_recommendations : ::Int64, "totalRecommendations", required: true

    # Recommendation count grouped by Well-Architected pillar. Each entry
    # pairs a Pillar enum value with a non-negative long. The counts sum to
    # totalRecommendations.
    member recommendation_count_by_pillar : ::Array(AWS::WellArchitected::PillarCount), "recommendationCountByPillar"

    # Recommendation count grouped by Priority. Each entry pairs a Priority
    # enum value with a non-negative long. The counts sum to
    # totalRecommendations.
    member recommendation_count_by_priority : ::Array(AWS::WellArchitected::PriorityCount), "recommendationCountByPriority"

    # Accounts that errored during processing and the reason they failed.
    member failed_accounts : ::Array(AWS::WellArchitected::FailedAccount), "failedAccounts"

    # Organizational units named in the report's filters that could not be
    # expanded into their member accounts, along with the reason each
    # failed. A failed OU means the report is missing whatever accounts it
    # contained. Absent or empty when every requested OU expanded
    # successfully.
    member failed_organizational_units : ::Array(AWS::WellArchitected::FailedOrganizationalUnit), "failedOrganizationalUnits"

    define_shape_methods
  end

  class CreateAgentBasicProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Tags to apply to the Basic profile at creation time.
    member tags : ::Array(AWS::WellArchitected::Tag), "tags"

    define_shape_methods
  end

  class CreateAgentBasicProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the user or system that created this resource.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the created Basic profile.
    member arn : ::String, "arn", required: true

    # The identifier of the user or system that last modified this resource.
    member last_modified_by : ::String, "lastModifiedBy"

    # The timestamp when the resource was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class CreateAgentContextRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile to associate the context
    # with.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    # **Required.**
    # The title of the context.
    member title : ::String, "title", required: true

    # **Required.**
    # The type of the context.
    member context_type : (AWS::WellArchitected::ContextType | ::String), "contextType", converter: AWS::WellArchitected::Converters::ContextType, required: true

    # **Required.**
    # The typed content of the context. The structure contains
    # application-specific fields such as account IDs, Regions, services,
    # and resource types.
    member content : AWS::WellArchitected::ContextContent, "content", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", profile_arn="
      @profile_arn.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", context_type="
      @context_type.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateAgentContextResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The created context summary.
    member context : AWS::WellArchitected::ContextSummary, "context", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateAgentGoalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile to associate the goal
    # with.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    # **Required.**
    # The Amazon Web Services Well-Architected Framework pillars to
    # associate with this goal.
    member pillars : ::Array((AWS::WellArchitected::Pillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::Pillar), required: true

    # **Required.**
    # The title of the goal.
    member title : ::String, "title", required: true

    # A description of the goal.
    member description : ::String, "description"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", profile_arn="
      @profile_arn.inspect(io)
      io << ", pillars="
      @pillars.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateAgentGoalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The created goal summary.
    member goal : AWS::WellArchitected::GoalSummary, "goal", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " goal="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateAgentOrganizationalProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The system name of the organizational profile.
    member name : ::String, "name", required: true

    # The display name of the organizational profile shown to users.
    member display_name : ::String, "displayName"

    # A description of the organizational profile.
    member description : ::String, "description"

    # The business overview for this organizational profile.
    member business_overview : ::String, "businessOverview"

    # **Required.**
    # The Amazon Web Services Well-Architected Framework pillars to
    # associate with this organizational profile.
    member pillars : ::Array((AWS::WellArchitected::Pillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::Pillar), required: true

    # Indicates whether deletion protection is enabled for the
    # organizational profile.
    member deletion_protection : ::Bool, "deletionProtection"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # The organizational monitoring boundary. Contains organizational unit
    # or root entries and individual account entries that define the scope
    # for the profile.
    member organizational_aggregation_configuration : AWS::WellArchitected::OrganizationalAggregationConfiguration, "organizationalAggregationConfiguration"

    # The tags to associate with the organizational profile.
    member tags : ::Array(AWS::WellArchitected::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", business_overview="
      io << "[REDACTED]"
      io << ", pillars="
      @pillars.inspect(io)
      io << ", deletion_protection="
      @deletion_protection.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", organizational_aggregation_configuration="
      @organizational_aggregation_configuration.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateAgentOrganizationalProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system name of the created organizational profile.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Web Services Well-Architected Framework pillars associated
    # with the created organizational profile.
    member pillars : ::Array((AWS::WellArchitected::Pillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::Pillar), required: true

    # **Required.**
    # The identifier of the Amazon Web Services Organization this profile
    # belongs to.
    member organization_id : ::String, "organizationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the created organizational profile.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The identifier of the user or system that created this organizational
    # profile.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the organizational profile was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The display name of the created organizational profile.
    member display_name : ::String, "displayName"

    # A description of the created organizational profile.
    member description : ::String, "description"

    # The business overview of the created organizational profile.
    member business_overview : ::String, "businessOverview"

    # Indicates whether deletion protection is enabled.
    member deletion_protection : ::Bool, "deletionProtection", default: true

    # The organizational monitoring boundary for the created profile.
    # Present only for organizational profiles.
    member organizational_aggregation_configuration : AWS::WellArchitected::OrganizationalAggregationConfiguration, "organizationalAggregationConfiguration"

    # Indicates whether the profile is valid for scheduled recommendation
    # generation.
    member eligible_for_scheduled_generation : ::Bool, "eligibleForScheduledGeneration"

    # Indicates whether the profile is valid for manual architecture
    # generation.
    member eligible_for_architecture_generation : ::Bool, "eligibleForArchitectureGeneration"

    # A map of field paths to error messages for invalid or missing input
    # fields.
    member field_errors : ::Hash(::String, ::String), "fieldErrors"

    # The tags associated with the created organizational profile.
    member tags : ::Array(AWS::WellArchitected::Tag), "tags"

    # The identifier of the user or system that last modified this
    # organizational profile.
    member last_modified_by : ::String, "lastModifiedBy"

    # The timestamp when the organizational profile was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", pillars="
      @pillars.inspect(io)
      io << ", organization_id="
      @organization_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", business_overview="
      io << "[REDACTED]"
      io << ", deletion_protection="
      @deletion_protection.inspect(io)
      io << ", organizational_aggregation_configuration="
      @organizational_aggregation_configuration.inspect(io)
      io << ", eligible_for_scheduled_generation="
      @eligible_for_scheduled_generation.inspect(io)
      io << ", eligible_for_architecture_generation="
      @eligible_for_architecture_generation.inspect(io)
      io << ", field_errors="
      @field_errors.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ">"
    end
  end

  class CreateAgentOrganizationalReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A caller-supplied idempotency token. Two create calls sharing the same
    # token within the service's idempotency window return the same
    # reportId.
    member client_token : ::String, "clientToken"

    # Optional human-readable label (1-500 characters) that helps callers
    # distinguish reports created with the same filters. Carried through
    # list and get responses.
    member label : ::String, "label"

    # Optional filters narrowing the report's scope. Absent means the report
    # covers the whole organization.
    member filters : AWS::WellArchitected::OrganizationalReportFilters, "filters"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAgentOrganizationalReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier assigned to the newly-created report.
    member report_id : ::String, "reportId", required: true

    # **Required.**
    # Lifecycle state of the report at the moment the create call returned.
    # For a freshly-created report this is typically DISCOVERING.
    member state : (AWS::WellArchitected::OrganizationalReportState | ::String), "state", converter: AWS::WellArchitected::Converters::OrganizationalReportState, required: true

    define_shape_methods
  end

  class CreateAgentProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The system name of the profile.
    member name : ::String, "name", required: true

    # The display name of the profile shown to users.
    member display_name : ::String, "displayName"

    # A description of the profile.
    member description : ::String, "description"

    # The business overview for this profile.
    member business_overview : ::String, "businessOverview"

    # **Required.**
    # The Amazon Web Services Well-Architected Framework pillars to
    # associate with this profile.
    member pillars : ::Array((AWS::WellArchitected::Pillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::Pillar), required: true

    # Indicates whether deletion protection is enabled for the profile.
    member deletion_protection : ::Bool, "deletionProtection"

    # **Required.**
    # The ARN of the IAM execution role used for recommendation actions.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # **Required.**
    # The aggregation configuration that defines which Amazon Web Services
    # accounts and Regions to analyze.
    member aggregation_configuration : ::Array(AWS::WellArchitected::AggregationConfiguration), "aggregationConfiguration", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # The tags to associate with the profile.
    member tags : ::Array(AWS::WellArchitected::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", business_overview="
      io << "[REDACTED]"
      io << ", pillars="
      @pillars.inspect(io)
      io << ", deletion_protection="
      @deletion_protection.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", aggregation_configuration="
      @aggregation_configuration.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateAgentProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system name of the created profile.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Web Services Well-Architected Framework pillars associated
    # with the created profile.
    member pillars : ::Array((AWS::WellArchitected::Pillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::Pillar), required: true

    # **Required.**
    # The ARN of the IAM execution role.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # **Required.**
    # The aggregation configuration.
    member aggregation_configuration : ::Array(AWS::WellArchitected::AggregationConfiguration), "aggregationConfiguration", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the created profile.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The identifier of the user or system that created this profile.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the profile was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The display name of the created profile.
    member display_name : ::String, "displayName"

    # A description of the created profile.
    member description : ::String, "description"

    # The business overview of the created profile.
    member business_overview : ::String, "businessOverview"

    # Indicates whether deletion protection is enabled.
    member deletion_protection : ::Bool, "deletionProtection", default: true

    # Indicates whether the profile is valid for scheduled recommendation
    # generation.
    member eligible_for_scheduled_generation : ::Bool, "eligibleForScheduledGeneration"

    # Indicates whether the profile is valid for manual architecture
    # generation.
    member eligible_for_architecture_generation : ::Bool, "eligibleForArchitectureGeneration"

    # A map of field paths to error messages for invalid or missing input
    # fields.
    member field_errors : ::Hash(::String, ::String), "fieldErrors"

    # The tags associated with the created profile.
    member tags : ::Array(AWS::WellArchitected::Tag), "tags"

    # The identifier of the user or system that last modified this profile.
    member last_modified_by : ::String, "lastModifiedBy"

    # The timestamp when the profile was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", pillars="
      @pillars.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", aggregation_configuration="
      @aggregation_configuration.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", business_overview="
      io << "[REDACTED]"
      io << ", deletion_protection="
      @deletion_protection.inspect(io)
      io << ", eligible_for_scheduled_generation="
      @eligible_for_scheduled_generation.inspect(io)
      io << ", eligible_for_architecture_generation="
      @eligible_for_architecture_generation.inspect(io)
      io << ", field_errors="
      @field_errors.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ">"
    end
  end

  class CreateLensShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    # **Required.**
    member shared_with : ::String, "SharedWith", required: true

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateLensShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member share_id : ::String, "ShareId"

    define_shape_methods
  end

  class CreateLensVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    # **Required.**
    # The version of the lens being created.
    member lens_version : ::String, "LensVersion", required: true

    # Set to true if this new major lens version.
    member is_major_version : ::Bool, "IsMajorVersion"

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateLensVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the lens.
    member lens_arn : ::String, "LensArn"

    # The version of the lens.
    member lens_version : ::String, "LensVersion"

    define_shape_methods
  end

  # Input for milestone creation.
  class CreateMilestoneRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    member milestone_name : ::String, "MilestoneName", required: true

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output of a create milestone call.
  class CreateMilestoneResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_id : ::String, "WorkloadId"

    member milestone_number : ::Int32, "MilestoneNumber"

    define_shape_methods
  end

  class CreateProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the profile.
    member profile_name : ::String, "ProfileName", required: true

    # **Required.**
    # The profile description.
    member profile_description : ::String, "ProfileDescription", required: true

    # **Required.**
    # The profile questions.
    member profile_questions : ::Array(AWS::WellArchitected::ProfileQuestionUpdate), "ProfileQuestions", required: true

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", required: true

    # The tags assigned to the profile.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The profile ARN.
    member profile_arn : ::String, "ProfileArn"

    # Version of the profile.
    member profile_version : ::String, "ProfileVersion"

    define_shape_methods
  end

  class CreateProfileShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The profile ARN.
    member profile_arn : ::String, "ProfileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileArn"}

    # **Required.**
    member shared_with : ::String, "SharedWith", required: true

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateProfileShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member share_id : ::String, "ShareId"

    # The profile ARN.
    member profile_arn : ::String, "ProfileArn"

    define_shape_methods
  end

  class CreateReviewTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the review template.
    member template_name : ::String, "TemplateName", required: true

    # **Required.**
    # The review template description.
    member description : ::String, "Description", required: true

    # **Required.**
    # Lenses applied to the review template.
    member lenses : ::Array(::String), "Lenses", required: true

    member notes : ::String, "Notes"

    # The tags assigned to the review template.
    member tags : ::Hash(::String, ::String), "Tags"

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateReviewTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The review template ARN.
    member template_arn : ::String, "TemplateArn"

    define_shape_methods
  end

  class CreateTemplateShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The review template ARN.
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    # **Required.**
    member shared_with : ::String, "SharedWith", required: true

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateTemplateShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The review template ARN.
    member template_arn : ::String, "TemplateArn"

    member share_id : ::String, "ShareId"

    define_shape_methods
  end

  # Input for workload creation.
  class CreateWorkloadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_name : ::String, "WorkloadName", required: true

    # **Required.**
    member description : ::String, "Description", required: true

    # **Required.**
    member environment : (AWS::WellArchitected::WorkloadEnvironment | ::String), "Environment", converter: AWS::WellArchitected::Converters::WorkloadEnvironment, required: true

    member account_ids : ::Array(::String), "AccountIds"

    member aws_regions : ::Array(::String), "AwsRegions"

    member non_aws_regions : ::Array(::String), "NonAwsRegions"

    member pillar_priorities : ::Array(::String), "PillarPriorities"

    member architectural_design : ::String, "ArchitecturalDesign"

    member review_owner : ::String, "ReviewOwner"

    member industry_type : ::String, "IndustryType"

    member industry : ::String, "Industry"

    # **Required.**
    member lenses : ::Array(::String), "Lenses", required: true

    member notes : ::String, "Notes"

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", required: true

    # The tags to be associated with the workload.
    member tags : ::Hash(::String, ::String), "Tags"

    # Well-Architected discovery configuration settings associated to the
    # workload.
    member discovery_config : AWS::WellArchitected::WorkloadDiscoveryConfig, "DiscoveryConfig"

    # List of AppRegistry application ARNs associated to the workload.
    member applications : ::Array(::String), "Applications"

    # The list of profile ARNs associated with the workload.
    member profile_arns : ::Array(::String), "ProfileArns"

    # The list of review template ARNs to associate with the workload.
    member review_template_arns : ::Array(::String), "ReviewTemplateArns"

    # Jira configuration settings when creating a workload.
    member jira_configuration : AWS::WellArchitected::WorkloadJiraConfigurationInput, "JiraConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output of a create workload call.
  class CreateWorkloadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_id : ::String, "WorkloadId"

    member workload_arn : ::String, "WorkloadArn"

    define_shape_methods
  end

  # Input for Create Workload Share
  class CreateWorkloadShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    member shared_with : ::String, "SharedWith", required: true

    # **Required.**
    member permission_type : (AWS::WellArchitected::PermissionType | ::String), "PermissionType", converter: AWS::WellArchitected::Converters::PermissionType, required: true

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Input for Create Workload Share
  class CreateWorkloadShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_id : ::String, "WorkloadId"

    member share_id : ::String, "ShareId"

    define_shape_methods
  end

  # The business criticality of an application context.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::Criticality, Criticality,
    {MissionCritical, "MISSION_CRITICAL", ""},
    {BusinessCritical, "BUSINESS_CRITICAL", ""},
    {NonCritical, "NON_CRITICAL", ""},
    {TestDevelopment, "TEST_DEVELOPMENT", ""},
  )

  # A benefit on a different pillar from acting on the recommendation.
  class CrossPillarBenefit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The pillar that would be positively impacted.
    member pillar : (AWS::WellArchitected::Pillar | ::String), "pillar", converter: AWS::WellArchitected::Converters::Pillar, required: true

    # **Required.**
    # A short phrase describing the outcome.
    member title : ::String, "title", required: true

    # **Required.**
    # A description of what changes and why it matters.
    member description : ::String, "description", required: true

    # **Required.**
    # The severity of the benefit.
    member impact : (AWS::WellArchitected::ImpactCategory | ::String), "impact", converter: AWS::WellArchitected::Converters::ImpactCategory, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::DefinitionType, DefinitionType,
    {WorkloadMetadata, "WORKLOAD_METADATA", ""},
    {AppRegistry, "APP_REGISTRY", ""},
  )

  class DeleteAgentContextRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile containing the context.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    # **Required.**
    # The unique identifier of the context to delete.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteAgentContextResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAgentGoalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile containing the goal.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    # **Required.**
    # The unique identifier of the goal to delete.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteAgentGoalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAgentOrganizationalReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the report to delete.
    member report_id : ::String, "reportId", ignore_serialize: true, required: true, http: {location: :label, wire: "reportId"}

    define_shape_methods
  end

  class DeleteAgentOrganizationalReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAgentProfilePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Agent Profile whose policy to delete.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    define_shape_methods
  end

  class DeleteAgentProfilePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAgentProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile to delete.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    define_shape_methods
  end

  class DeleteAgentProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAgentRecommendationPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Agent Recommendation whose policy to delete.
    member recommendation_arn : ::String, "recommendationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "recommendationArn"}

    define_shape_methods
  end

  class DeleteAgentRecommendationPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLensRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", ignore_serialize: true, required: true, http: {location: :query, wire: "ClientRequestToken"}

    # **Required.**
    # The status of the lens to be deleted.
    member lens_status : (AWS::WellArchitected::LensStatusType | ::String), "LensStatus", converter: AWS::WellArchitected::Converters::LensStatusType, ignore_serialize: true, required: true, http: {location: :query, wire: "LensStatus"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteLensShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member share_id : ::String, "ShareId", ignore_serialize: true, required: true, http: {location: :label, wire: "ShareId"}

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", ignore_serialize: true, required: true, http: {location: :query, wire: "ClientRequestToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The profile ARN.
    member profile_arn : ::String, "ProfileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileArn"}

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", ignore_serialize: true, required: true, http: {location: :query, wire: "ClientRequestToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteProfileShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member share_id : ::String, "ShareId", ignore_serialize: true, required: true, http: {location: :label, wire: "ShareId"}

    # **Required.**
    # The profile ARN.
    member profile_arn : ::String, "ProfileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileArn"}

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", ignore_serialize: true, required: true, http: {location: :query, wire: "ClientRequestToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteReviewTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The review template ARN.
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", ignore_serialize: true, required: true, http: {location: :query, wire: "ClientRequestToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteTemplateShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member share_id : ::String, "ShareId", ignore_serialize: true, required: true, http: {location: :label, wire: "ShareId"}

    # **Required.**
    # The review template ARN.
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", ignore_serialize: true, required: true, http: {location: :query, wire: "ClientRequestToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Input for workload deletion.
  class DeleteWorkloadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", ignore_serialize: true, required: true, http: {location: :query, wire: "ClientRequestToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Input for Delete Workload Share
  class DeleteWorkloadShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member share_id : ::String, "ShareId", ignore_serialize: true, required: true, http: {location: :label, wire: "ShareId"}

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", ignore_serialize: true, required: true, http: {location: :query, wire: "ClientRequestToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::DifferenceStatus, DifferenceStatus,
    {Updated, "UPDATED", ""},
    {New, "NEW", ""},
    {Deleted, "DELETED", ""},
  )

  # Input to disassociate lens reviews.
  class DisassociateLensesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    member lens_aliases : ::Array(::String), "LensAliases", required: true

    define_shape_methods
  end

  class DisassociateProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    # The list of profile ARNs to disassociate from the workload.
    member profile_arns : ::Array(::String), "ProfileArns", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::DiscoveryIntegrationStatus, DiscoveryIntegrationStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The level of effort required to implement a recommendation.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::Effort, Effort,
    {Large, "LARGE", ""},
    {Medium, "MEDIUM", ""},
    {Small, "SMALL", ""},
  )

  # Details about an error that occurred during recommendation generation.
  class ErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status code identifying the type of error.
    member code : ::String, "code", required: true

    # **Required.**
    # A human-readable description of the error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class ExportLensRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    # The lens version to be exported.
    member lens_version : ::String, "LensVersion", ignore_serialize: true, http: {location: :query, wire: "LensVersion"}

    define_shape_methods
  end

  class ExportLensResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The JSON representation of a lens.
    member lens_json : ::String, "LensJSON"

    define_shape_methods
  end

  # An account that was in scope for an Organizational Report but could not
  # be processed, along with the reason for the failure.
  class FailedAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The AWS account ID that failed.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # A human-readable explanation of why the account could not be
    # processed.
    member reason : ::String, "reason", required: true

    define_shape_methods
  end

  # An organizational unit that was requested in an Organizational Report's
  # filters but could not be expanded into its member accounts. A failed OU
  # means the report is missing the accounts it contained.
  class FailedOrganizationalUnit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The AWS Organizations OU ID that could not be expanded.
    member organizational_unit_id : ::String, "organizationalUnitId", required: true

    # **Required.**
    # A human-readable explanation of why the organizational unit could not
    # be expanded.
    member reason : ::String, "reason", required: true

    define_shape_methods
  end

  # A category that classifies the specific nature of recommendation
  # feedback. Used to provide structured feedback that the recommendation
  # engine can act upon in subsequent generation cycles.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::FeedbackCategory, FeedbackCategory,
    {Other, "OTHER", ""},
    {RecommendationNotRelevant, "RECOMMENDATION_NOT_RELEVANT", ""},
    {ResourceNotImportant, "RESOURCE_NOT_IMPORTANT", ""},
    {ResourceTypeNotImportant, "RESOURCE_TYPE_NOT_IMPORTANT", ""},
    {RecommendationIncorrect, "RECOMMENDATION_INCORRECT", ""},
  )

  # The status of a recommendation generation process.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::GenerationStatus, GenerationStatus,
    {Queued, "QUEUED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Error, "ERROR", ""},
  )

  # How a recommendation generation was started.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::GenerationType, GenerationType,
    {Ondemand, "ONDEMAND", ""},
    {Scheduled, "SCHEDULED", ""},
    {Basic, "BASIC", ""},
  )

  class GetAgentContextRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile containing the context.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    # **Required.**
    # The unique identifier of the context to retrieve.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetAgentContextResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The retrieved context summary.
    member context : AWS::WellArchitected::ContextSummary, "context", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAgentGoalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile containing the goal.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    # **Required.**
    # The unique identifier of the goal to retrieve.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetAgentGoalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The retrieved goal summary.
    member goal : AWS::WellArchitected::GoalSummary, "goal", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " goal="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAgentOrganizationalReportDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the report whose data is being retrieved.
    member report_id : ::String, "reportId", ignore_serialize: true, required: true, http: {location: :label, wire: "reportId"}

    # **Required.**
    # Format of the returned artifact (CSV, JSON, or PARQUET).
    member format : (AWS::WellArchitected::OrganizationalReportFormat | ::String), "format", converter: AWS::WellArchitected::Converters::OrganizationalReportFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "format"}

    define_shape_methods
  end

  class GetAgentOrganizationalReportDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Presigned URL that can be used to download the artifact.
    member download_url : ::String, "downloadUrl", required: true

    # **Required.**
    # Expiration time of downloadUrl.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class GetAgentOrganizationalReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the report to retrieve.
    member report_id : ::String, "reportId", ignore_serialize: true, required: true, http: {location: :label, wire: "reportId"}

    define_shape_methods
  end

  class GetAgentOrganizationalReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of the Organizational Report assigned by the service
    # at creation time.
    member report_id : ::String, "reportId", required: true

    # **Required.**
    # AWS account ID of the caller that created the report. Only this
    # account or a delegated administrator of the same organization may
    # retrieve or delete the report.
    member owner_account_id : ::String, "ownerAccountId", required: true

    # **Required.**
    # Identifier of the AWS Organization the report belongs to. Derived from
    # the caller's authorization context at creation time and not accepted
    # as a client-supplied input.
    member organization_id : ::String, "organizationId", required: true

    # **Required.**
    # Current lifecycle state of the report.
    member state : (AWS::WellArchitected::OrganizationalReportState | ::String), "state", converter: AWS::WellArchitected::Converters::OrganizationalReportState, required: true

    # **Required.**
    # Timestamp at which the report was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Optional human-readable label supplied by the caller at creation time.
    member label : ::String, "label"

    # Filters captured when the report was created. Absent when no filters
    # were supplied (meaning the report covered the whole organization).
    member filters : AWS::WellArchitected::OrganizationalReportFilters, "filters"

    # Coverage and aggregate counts for the report. Present only after the
    # report reaches COMPLETED.
    member coverage_summary : AWS::WellArchitected::CoverageSummary, "coverageSummary"

    define_shape_methods
  end

  class GetAgentPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetAgentPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The caller's complete set of preferences.
    member preferences : ::Array(AWS::WellArchitected::PreferenceEntry), "preferences", required: true

    define_shape_methods
  end

  class GetAgentProfilePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Agent Profile whose policy to retrieve.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    define_shape_methods
  end

  class GetAgentProfilePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Agent Profile.
    member profile_arn : ::String, "profileArn", required: true

    # **Required.**
    # The IAM resource-based policy document in JSON format.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class GetAgentProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the optimization profile to
    # retrieve.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    define_shape_methods
  end

  class GetAgentProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system name of the profile.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The identifier of the user or system that created this profile.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the profile was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The display name of the profile.
    member display_name : ::String, "displayName"

    # A description of the profile.
    member description : ::String, "description"

    # The business overview of the profile.
    member business_overview : ::String, "businessOverview"

    # The Amazon Web Services Well-Architected Framework pillars associated
    # with the profile. Not present for basic profiles.
    member pillars : ::Array((AWS::WellArchitected::Pillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::Pillar)

    # Indicates whether deletion protection is enabled.
    member deletion_protection : ::Bool, "deletionProtection", default: true

    # The type of the profile.
    member profile_type : (AWS::WellArchitected::ProfileType | ::String), "profileType", converter: AWS::WellArchitected::Converters::ProfileType

    # The ARN of the IAM execution role. Not present for basic profiles.
    member execution_role_arn : ::String, "executionRoleArn"

    # The aggregation configuration. Not present for basic profiles.
    member aggregation_configuration : ::Array(AWS::WellArchitected::AggregationConfiguration), "aggregationConfiguration"

    # Indicates whether the profile is valid for scheduled recommendation
    # generation.
    member eligible_for_scheduled_generation : ::Bool, "eligibleForScheduledGeneration"

    # Indicates whether the profile is valid for manual architecture
    # generation.
    member eligible_for_architecture_generation : ::Bool, "eligibleForArchitectureGeneration"

    # A map of field paths to error messages for invalid or missing input
    # fields.
    member field_errors : ::Hash(::String, ::String), "fieldErrors"

    # The tags associated with the profile.
    member tags : ::Array(AWS::WellArchitected::Tag), "tags"

    # The identifier of the user or system that last modified this profile.
    member last_modified_by : ::String, "lastModifiedBy"

    # The timestamp when the profile was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # The organizational monitoring boundary. Present only for
    # organizational profiles.
    member organizational_aggregation_configuration : AWS::WellArchitected::OrganizationalAggregationConfiguration, "organizationalAggregationConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", business_overview="
      io << "[REDACTED]"
      io << ", pillars="
      @pillars.inspect(io)
      io << ", deletion_protection="
      @deletion_protection.inspect(io)
      io << ", profile_type="
      @profile_type.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", aggregation_configuration="
      @aggregation_configuration.inspect(io)
      io << ", eligible_for_scheduled_generation="
      @eligible_for_scheduled_generation.inspect(io)
      io << ", eligible_for_architecture_generation="
      @eligible_for_architecture_generation.inspect(io)
      io << ", field_errors="
      @field_errors.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ", organizational_aggregation_configuration="
      @organizational_aggregation_configuration.inspect(io)
      io << ">"
    end
  end

  class GetAgentRecommendationGenerationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the optimization profile associated with this generation.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    # **Required.**
    # The unique identifier of the recommendation generation to retrieve.
    member generation_id : ::String, "generationId", ignore_serialize: true, required: true, http: {location: :label, wire: "generationId"}

    define_shape_methods
  end

  class GetAgentRecommendationGenerationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the recommendation generation.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile used for this
    # generation.
    member profile_arn : ::String, "profileArn", required: true

    # **Required.**
    # The current status of the recommendation generation.
    member status : (AWS::WellArchitected::GenerationStatus | ::String), "status", converter: AWS::WellArchitected::Converters::GenerationStatus, required: true

    # **Required.**
    # The identifier of the user or system that started this generation.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the generation was started.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the recommendation generation.
    member name : ::String, "name"

    # The estimated time for the generation to complete.
    member estimated_completion_time : ::Time, "estimatedCompletionTime", converter: AWS::JSON::DateTimeStringConverter

    # The identifier of the user or system that last modified this
    # generation.
    member last_modified_by : ::String, "lastModifiedBy"

    # The timestamp when the generation was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # How the generation was started.
    member generation_type : (AWS::WellArchitected::GenerationType | ::String), "generationType", converter: AWS::WellArchitected::Converters::GenerationType

    # The recommendation types the generation covers.
    member generation_recommendation_types : ::Array((AWS::WellArchitected::RecommendationType | ::String)), "generationRecommendationTypes", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::RecommendationType)

    # The timestamp when the recommendation generation process started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the recommendation generation process completed.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # Details about the error if the generation status is ERROR.
    member error_details : AWS::WellArchitected::ErrorDetails, "errorDetails"

    # The additional context that was provided when the generation was
    # started. For `ARCHITECTURE` generations, this includes the location of
    # the reviewed IaC template and the lenses used.
    member additional_context : ::AWS::Document, "additionalContext"

    # The scope configuration that defines which pillars and goals to focus
    # on during generation.
    member scope : AWS::WellArchitected::Scope, "scope"

    # Current progress information including steps completed and completion
    # percentage.
    member progress : AWS::WellArchitected::Progress, "progress"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", profile_arn="
      @profile_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", estimated_completion_time="
      @estimated_completion_time.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ", generation_type="
      @generation_type.inspect(io)
      io << ", generation_recommendation_types="
      @generation_recommendation_types.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", error_details="
      @error_details.inspect(io)
      io << ", additional_context="
      io << "[REDACTED]"
      io << ", scope="
      @scope.inspect(io)
      io << ", progress="
      @progress.inspect(io)
      io << ">"
    end
  end

  class GetAgentRecommendationPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Agent Recommendation whose policy to retrieve.
    member recommendation_arn : ::String, "recommendationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "recommendationArn"}

    define_shape_methods
  end

  class GetAgentRecommendationPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Agent Recommendation.
    member recommendation_arn : ::String, "recommendationArn", required: true

    # **Required.**
    # The IAM resource-based policy document in JSON format.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class GetAgentRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the recommendation to retrieve.
    member recommendation_arn : ::String, "recommendationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "recommendationArn"}

    # Optional filter on remediation type.
    member remediation_type : (AWS::WellArchitected::RemediationType | ::String), "remediationType", converter: AWS::WellArchitected::Converters::RemediationType, ignore_serialize: true, http: {location: :query, wire: "remediationType"}

    define_shape_methods
  end

  class GetAgentRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the recommendation.
    member recommendation_arn : ::String, "recommendationArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the associated profile.
    member profile_arn : ::String, "profileArn", required: true

    # **Required.**
    # The title of the recommendation.
    member title : ::String, "title", required: true

    # **Required.**
    # A description of the recommendation.
    member description : ::String, "description", required: true

    # **Required.**
    # The type of the recommendation.
    member type_ : (AWS::WellArchitected::RecommendationType | ::String), "type", converter: AWS::WellArchitected::Converters::RecommendationType, required: true

    # **Required.**
    # The Amazon Web Services Well-Architected Framework pillar that the
    # recommendation addresses.
    member pillar : (AWS::WellArchitected::Pillar | ::String), "pillar", converter: AWS::WellArchitected::Converters::Pillar, required: true

    # **Required.**
    # The priority of the recommendation.
    member priority : (AWS::WellArchitected::Priority | ::String), "priority", converter: AWS::WellArchitected::Converters::Priority, required: true

    # **Required.**
    # The effort required to implement the recommendation.
    member effort : (AWS::WellArchitected::Effort | ::String), "effort", converter: AWS::WellArchitected::Converters::Effort, required: true

    # **Required.**
    # The current status of the recommendation.
    member status : (AWS::WellArchitected::RecommendationStatus | ::String), "status", converter: AWS::WellArchitected::Converters::RecommendationStatus, required: true

    # **Required.**
    # The current state of the recommendation.
    member state : (AWS::WellArchitected::RecommendationState | ::String), "state", converter: AWS::WellArchitected::Converters::RecommendationState, required: true

    # **Required.**
    # The severity of the recommendation's impact.
    member impact : (AWS::WellArchitected::ImpactCategory | ::String), "impact", converter: AWS::WellArchitected::Converters::ImpactCategory, required: true

    # **Required.**
    # The return on investment estimate for the recommendation.
    member roi : AWS::WellArchitected::Roi, "roi", required: true

    # **Required.**
    # Detailed impact information for the recommendation.
    member impact_details : ::Array(::String), "impactDetails", required: true

    # **Required.**
    # A list of insights about the recommendation.
    member insights : ::Array(AWS::WellArchitected::Insight), "insights", required: true

    # **Required.**
    # Highlights describing what was detected.
    member highlights : ::Array(::String), "highlights", required: true

    # **Required.**
    # A high-level summary of the recommended remediation.
    member remediation_summary : AWS::WellArchitected::RemediationSummary, "remediationSummary", required: true

    # **Required.**
    # The identifier of the user or system that created this recommendation.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the recommendation was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The identifier of the generation that produced this recommendation.
    member generation_id : ::String, "generationId"

    # The free-text reason associated with the recommendation's most recent
    # status update.
    member update_reason : ::String, "updateReason"

    # The number of Amazon Web Services resources this recommendation
    # affects.
    member number_of_resources : ::Int32, "numberOfResources"

    # The Amazon Web Services services that the recommendation applies to.
    member aws_services : ::Array(::String), "awsServices"

    # The business units that own the affected resources.
    member business_units : ::Array(::String), "businessUnits"

    # The applications that the recommendation targets.
    member applications : ::Array(::String), "applications"

    # Cross-pillar benefits of acting on the recommendation.
    member cross_pillar_benefits : ::Array(AWS::WellArchitected::CrossPillarBenefit), "crossPillarBenefits"

    # Trade-offs of acting on the recommendation.
    member trade_offs : ::Array(AWS::WellArchitected::TradeOff), "tradeOffs"

    # Sources that generated this recommendation.
    member sources : ::Array((AWS::WellArchitected::RecommendationSource | ::String)), "sources", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::RecommendationSource)

    # Goals that this recommendation targets.
    member goals : ::Array(AWS::WellArchitected::RecommendationGoal), "goals"

    # A set of key-value pairs associated with the recommendation, used for
    # cost allocation and access control.
    member tags : ::Array(AWS::WellArchitected::Tag), "tags"

    # The identifier of the user or system that last modified this
    # recommendation.
    member last_modified_by : ::String, "lastModifiedBy"

    # The timestamp when the recommendation was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # A list of remediations for the recommendation.
    member remediations : ::Array(AWS::WellArchitected::AgentRecommendationRemediation), "remediations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommendation_arn="
      @recommendation_arn.inspect(io)
      io << ", profile_arn="
      @profile_arn.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", pillar="
      @pillar.inspect(io)
      io << ", priority="
      @priority.inspect(io)
      io << ", effort="
      @effort.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", impact="
      @impact.inspect(io)
      io << ", roi="
      @roi.inspect(io)
      io << ", impact_details="
      @impact_details.inspect(io)
      io << ", insights="
      @insights.inspect(io)
      io << ", highlights="
      @highlights.inspect(io)
      io << ", remediation_summary="
      @remediation_summary.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", generation_id="
      @generation_id.inspect(io)
      io << ", update_reason="
      io << "[REDACTED]"
      io << ", number_of_resources="
      @number_of_resources.inspect(io)
      io << ", aws_services="
      @aws_services.inspect(io)
      io << ", business_units="
      @business_units.inspect(io)
      io << ", applications="
      @applications.inspect(io)
      io << ", cross_pillar_benefits="
      @cross_pillar_benefits.inspect(io)
      io << ", trade_offs="
      @trade_offs.inspect(io)
      io << ", sources="
      @sources.inspect(io)
      io << ", goals="
      @goals.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ", remediations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input to get answer.
  class GetAnswerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    # **Required.**
    member question_id : ::String, "QuestionId", ignore_serialize: true, required: true, http: {location: :label, wire: "QuestionId"}

    member milestone_number : ::Int32, "MilestoneNumber", ignore_serialize: true, http: {location: :query, wire: "MilestoneNumber"}

    define_shape_methods
  end

  # Output of a get answer call.
  class GetAnswerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_id : ::String, "WorkloadId"

    member milestone_number : ::Int32, "MilestoneNumber"

    member lens_alias : ::String, "LensAlias"

    # The ARN for the lens.
    member lens_arn : ::String, "LensArn"

    member answer : AWS::WellArchitected::Answer, "Answer"

    define_shape_methods
  end

  class GetConsolidatedReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The format of the consolidated report.
    #
    # For `PDF`, `Base64String` is returned. For `JSON`, `Metrics` is
    # returned.
    member format : (AWS::WellArchitected::ReportFormat | ::String), "Format", converter: AWS::WellArchitected::Converters::ReportFormat, ignore_serialize: true, required: true, http: {location: :query, wire: "Format"}

    # Set to `true` to have shared resources included in the report.
    member include_shared_resources : ::Bool, "IncludeSharedResources", ignore_serialize: true, http: {location: :query, wire: "IncludeSharedResources"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return for this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class GetConsolidatedReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metrics that make up the consolidated report.
    #
    # Only returned when `JSON` format is requested.
    member metrics : ::Array(AWS::WellArchitected::ConsolidatedReportMetric), "Metrics"

    member next_token : ::String, "NextToken"

    member base64_string : ::String, "Base64String"

    define_shape_methods
  end

  class GetGlobalSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Web Services Organizations sharing status.
    member organization_sharing_status : (AWS::WellArchitected::OrganizationSharingStatus | ::String), "OrganizationSharingStatus", converter: AWS::WellArchitected::Converters::OrganizationSharingStatus

    # Discovery integration status.
    member discovery_integration_status : (AWS::WellArchitected::DiscoveryIntegrationStatus | ::String), "DiscoveryIntegrationStatus", converter: AWS::WellArchitected::Converters::DiscoveryIntegrationStatus

    # Jira configuration status.
    member jira_configuration : AWS::WellArchitected::AccountJiraConfigurationOutput, "JiraConfiguration"

    define_shape_methods
  end

  class GetLensRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    # The lens version to be retrieved.
    member lens_version : ::String, "LensVersion", ignore_serialize: true, http: {location: :query, wire: "LensVersion"}

    define_shape_methods
  end

  class GetLensResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A lens return object.
    member lens : AWS::WellArchitected::Lens, "Lens"

    define_shape_methods
  end

  # Input to get lens review.
  class GetLensReviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    member milestone_number : ::Int32, "MilestoneNumber", ignore_serialize: true, http: {location: :query, wire: "MilestoneNumber"}

    define_shape_methods
  end

  # Output of a get lens review call.
  class GetLensReviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_id : ::String, "WorkloadId"

    member milestone_number : ::Int32, "MilestoneNumber"

    member lens_review : AWS::WellArchitected::LensReview, "LensReview"

    define_shape_methods
  end

  # Input to get lens review report.
  class GetLensReviewReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    member milestone_number : ::Int32, "MilestoneNumber", ignore_serialize: true, http: {location: :query, wire: "MilestoneNumber"}

    define_shape_methods
  end

  # Output of a get lens review report call.
  class GetLensReviewReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_id : ::String, "WorkloadId"

    member milestone_number : ::Int32, "MilestoneNumber"

    member lens_review_report : AWS::WellArchitected::LensReviewReport, "LensReviewReport"

    define_shape_methods
  end

  class GetLensVersionDifferenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    # The base version of the lens.
    member base_lens_version : ::String, "BaseLensVersion", ignore_serialize: true, http: {location: :query, wire: "BaseLensVersion"}

    # The lens version to target a difference for.
    member target_lens_version : ::String, "TargetLensVersion", ignore_serialize: true, http: {location: :query, wire: "TargetLensVersion"}

    define_shape_methods
  end

  class GetLensVersionDifferenceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member lens_alias : ::String, "LensAlias"

    # The ARN for the lens.
    member lens_arn : ::String, "LensArn"

    # The base version of the lens.
    member base_lens_version : ::String, "BaseLensVersion"

    # The target lens version for the lens.
    member target_lens_version : ::String, "TargetLensVersion"

    # The latest version of the lens.
    member latest_lens_version : ::String, "LatestLensVersion"

    member version_differences : AWS::WellArchitected::VersionDifferences, "VersionDifferences"

    define_shape_methods
  end

  # Input to get a milestone.
  class GetMilestoneRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    member milestone_number : ::Int32, "MilestoneNumber", ignore_serialize: true, required: true, http: {location: :label, wire: "MilestoneNumber"}

    define_shape_methods
  end

  # Output of a get milestone call.
  class GetMilestoneResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_id : ::String, "WorkloadId"

    member milestone : AWS::WellArchitected::Milestone, "Milestone"

    define_shape_methods
  end

  class GetProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The profile ARN.
    member profile_arn : ::String, "ProfileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileArn"}

    # The profile version.
    member profile_version : ::String, "ProfileVersion", ignore_serialize: true, http: {location: :query, wire: "ProfileVersion"}

    define_shape_methods
  end

  class GetProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The profile.
    member profile : AWS::WellArchitected::Profile, "Profile"

    define_shape_methods
  end

  class GetProfileTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetProfileTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The profile template.
    member profile_template : AWS::WellArchitected::ProfileTemplate, "ProfileTemplate"

    define_shape_methods
  end

  class GetReviewTemplateAnswerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The review template ARN.
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    # **Required.**
    member question_id : ::String, "QuestionId", ignore_serialize: true, required: true, http: {location: :label, wire: "QuestionId"}

    define_shape_methods
  end

  class GetReviewTemplateAnswerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The review template ARN.
    member template_arn : ::String, "TemplateArn"

    member lens_alias : ::String, "LensAlias"

    # An answer of the question.
    member answer : AWS::WellArchitected::ReviewTemplateAnswer, "Answer"

    define_shape_methods
  end

  class GetReviewTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The review template ARN.
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    define_shape_methods
  end

  class GetReviewTemplateLensReviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The review template ARN.
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    define_shape_methods
  end

  class GetReviewTemplateLensReviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The review template ARN.
    member template_arn : ::String, "TemplateArn"

    # A lens review of a question.
    member lens_review : AWS::WellArchitected::ReviewTemplateLensReview, "LensReview"

    define_shape_methods
  end

  class GetReviewTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The review template.
    member review_template : AWS::WellArchitected::ReviewTemplate, "ReviewTemplate"

    define_shape_methods
  end

  # Input to get a workload.
  class GetWorkloadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    define_shape_methods
  end

  # Output of a get workload call.
  class GetWorkloadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload : AWS::WellArchitected::Workload, "Workload"

    define_shape_methods
  end

  # Summary of an optimization goal associated with a profile.
  class GoalSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the goal.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the associated profile.
    member profile_arn : ::String, "profileArn", required: true

    # **Required.**
    # The Amazon Web Services Well-Architected Framework pillars associated
    # with this goal.
    member pillars : ::Array((AWS::WellArchitected::Pillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::Pillar), required: true

    # **Required.**
    # The title of the goal.
    member title : ::String, "title", required: true

    # **Required.**
    # The identifier of the user or system that created this goal.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the goal was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A description of the goal.
    member description : ::String, "description"

    # The identifier of the user or system that last modified this goal.
    member last_modified_by : ::String, "lastModifiedBy"

    # The timestamp when the goal was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", profile_arn="
      @profile_arn.inspect(io)
      io << ", pillars="
      @pillars.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ">"
    end
  end

  # The severity of a recommendation's impact.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::ImpactCategory, ImpactCategory,
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
  )

  class ImportLensRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member lens_alias : ::String, "LensAlias"

    # **Required.**
    # The JSON representation of a lens.
    member json_string : ::String, "JSONString", required: true

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", required: true

    # Tags to associate to a lens.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ImportLensResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the lens that was created or updated.
    member lens_arn : ::String, "LensArn"

    # The status of the imported lens.
    member status : (AWS::WellArchitected::ImportLensStatus | ::String), "Status", converter: AWS::WellArchitected::Converters::ImportLensStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::ImportLensStatus, ImportLensStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Complete, "COMPLETE", ""},
    {Error, "ERROR", ""},
  )

  # An improvement summary of a lens review in a workload.
  class ImprovementSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member question_id : ::String, "QuestionId"

    member pillar_id : ::String, "PillarId"

    member question_title : ::String, "QuestionTitle"

    member risk : (AWS::WellArchitected::Risk | ::String), "Risk", converter: AWS::WellArchitected::Converters::Risk

    member improvement_plan_url : ::String, "ImprovementPlanUrl"

    # The improvement plan details.
    #
    # This value is only applicable to custom lenses.
    member improvement_plans : ::Array(AWS::WellArchitected::ChoiceImprovementPlan), "ImprovementPlans"

    # Configuration of the Jira integration.
    member jira_configuration : AWS::WellArchitected::JiraConfiguration, "JiraConfiguration"

    define_shape_methods
  end

  # An insight describing a usage pattern and the signals detected.
  class Insight
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the usage pattern.
    member usage_pattern : ::String, "usagePattern", required: true

    # A description of the signals detected.
    member signals_detected : ::String, "signalsDetected"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::IntegratingService, IntegratingService,
    {Jira, "JIRA", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::IntegrationStatus, IntegrationStatus,
    {Configured, "CONFIGURED", ""},
    {NotConfigured, "NOT_CONFIGURED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::IntegrationStatusInput, IntegrationStatusInput,
    {NotConfigured, "NOT_CONFIGURED", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # There is a problem with the Well-Architected Tool API service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::IssueManagementType, IssueManagementType,
    {Auto, "AUTO", ""},
    {Manual, "MANUAL", ""},
  )

  # Configuration of the Jira integration.
  class JiraConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL of the associated Jira issue.
    member jira_issue_url : ::String, "JiraIssueUrl"

    # The date and time when the Jira configuration was last synced.
    member last_synced_time : ::Time, "LastSyncedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Selected questions in the workload.
  class JiraSelectedQuestionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Selected pillars in the workload.
    member selected_pillars : ::Array(AWS::WellArchitected::SelectedPillar), "SelectedPillars"

    define_shape_methods
  end

  # A lens return object.
  class Lens
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of a lens.
    member lens_arn : ::String, "LensArn"

    # The version of a lens.
    member lens_version : ::String, "LensVersion"

    member name : ::String, "Name"

    member description : ::String, "Description"

    # The Amazon Web Services account ID that owns the lens.
    member owner : ::String, "Owner"

    # The ID assigned to the share invitation.
    member share_invitation_id : ::String, "ShareInvitationId"

    # The tags assigned to the lens.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # A metric for a particular lens in a workload.
  class LensMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The lens ARN.
    member lens_arn : ::String, "LensArn"

    # The metrics for the pillars in a lens.
    member pillars : ::Array(AWS::WellArchitected::PillarMetric), "Pillars"

    member risk_counts : ::Hash((AWS::WellArchitected::Risk | ::String), ::Int32), "RiskCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WellArchitected::Risk, AWS::JSON::IdentityConverter(::Int32))

    define_shape_methods
  end

  # A lens review of a question.
  class LensReview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member lens_alias : ::String, "LensAlias"

    # The ARN for the lens.
    member lens_arn : ::String, "LensArn"

    # The version of the lens.
    member lens_version : ::String, "LensVersion"

    member lens_name : ::String, "LensName"

    # The status of the lens.
    member lens_status : (AWS::WellArchitected::LensStatus | ::String), "LensStatus", converter: AWS::WellArchitected::Converters::LensStatus

    member pillar_review_summaries : ::Array(AWS::WellArchitected::PillarReviewSummary), "PillarReviewSummaries"

    # Jira configuration status of the Lens review.
    member jira_configuration : AWS::WellArchitected::JiraSelectedQuestionConfiguration, "JiraConfiguration"

    # The date and time when the lens review was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    member notes : ::String, "Notes"

    member risk_counts : ::Hash((AWS::WellArchitected::Risk | ::String), ::Int32), "RiskCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WellArchitected::Risk, AWS::JSON::IdentityConverter(::Int32))

    member next_token : ::String, "NextToken"

    # The profiles associated with the workload.
    member profiles : ::Array(AWS::WellArchitected::WorkloadProfile), "Profiles"

    member prioritized_risk_counts : ::Hash((AWS::WellArchitected::Risk | ::String), ::Int32), "PrioritizedRiskCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WellArchitected::Risk, AWS::JSON::IdentityConverter(::Int32))

    define_shape_methods
  end

  # A report of a lens review.
  class LensReviewReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member lens_alias : ::String, "LensAlias"

    # The ARN for the lens.
    member lens_arn : ::String, "LensArn"

    member base64_string : ::String, "Base64String"

    define_shape_methods
  end

  # A lens review summary of a workload.
  class LensReviewSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member lens_alias : ::String, "LensAlias"

    # The ARN for the lens.
    member lens_arn : ::String, "LensArn"

    # The version of the lens.
    member lens_version : ::String, "LensVersion"

    member lens_name : ::String, "LensName"

    # The status of the lens.
    member lens_status : (AWS::WellArchitected::LensStatus | ::String), "LensStatus", converter: AWS::WellArchitected::Converters::LensStatus

    # The date and time when the lens review was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    member risk_counts : ::Hash((AWS::WellArchitected::Risk | ::String), ::Int32), "RiskCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WellArchitected::Risk, AWS::JSON::IdentityConverter(::Int32))

    # The profiles associated with the workload.
    member profiles : ::Array(AWS::WellArchitected::WorkloadProfile), "Profiles"

    member prioritized_risk_counts : ::Hash((AWS::WellArchitected::Risk | ::String), ::Int32), "PrioritizedRiskCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WellArchitected::Risk, AWS::JSON::IdentityConverter(::Int32))

    define_shape_methods
  end

  # A lens share summary return object.
  class LensShareSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member share_id : ::String, "ShareId"

    member shared_with : ::String, "SharedWith"

    member status : (AWS::WellArchitected::ShareStatus | ::String), "Status", converter: AWS::WellArchitected::Converters::ShareStatus

    # Optional message to compliment the Status field.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::LensStatus, LensStatus,
    {Current, "CURRENT", ""},
    {NotCurrent, "NOT_CURRENT", ""},
    {Deprecated, "DEPRECATED", ""},
    {Deleted, "DELETED", ""},
    {Unshared, "UNSHARED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::LensStatusType, LensStatusType,
    {All, "ALL", ""},
    {Draft, "DRAFT", ""},
    {Published, "PUBLISHED", ""},
  )

  # A lens summary of a lens.
  class LensSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the lens.
    member lens_arn : ::String, "LensArn"

    member lens_alias : ::String, "LensAlias"

    member lens_name : ::String, "LensName"

    # The type of the lens.
    member lens_type : (AWS::WellArchitected::LensType | ::String), "LensType", converter: AWS::WellArchitected::Converters::LensType

    member description : ::String, "Description"

    # The date and time when the lens was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the lens was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The version of the lens.
    member lens_version : ::String, "LensVersion"

    member owner : ::String, "Owner"

    # The status of the lens.
    member lens_status : (AWS::WellArchitected::LensStatus | ::String), "LensStatus", converter: AWS::WellArchitected::Converters::LensStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::LensType, LensType,
    {AwsOfficial, "AWS_OFFICIAL", ""},
    {CustomShared, "CUSTOM_SHARED", ""},
    {CustomSelf, "CUSTOM_SELF", ""},
  )

  # Lens upgrade summary return object.
  class LensUpgradeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_id : ::String, "WorkloadId"

    member workload_name : ::String, "WorkloadName"

    member lens_alias : ::String, "LensAlias"

    # The ARN for the lens.
    member lens_arn : ::String, "LensArn"

    # The current version of the lens.
    member current_lens_version : ::String, "CurrentLensVersion"

    # The latest version of the lens.
    member latest_lens_version : ::String, "LatestLensVersion"

    # `ResourceArn` of the lens being upgraded
    member resource_arn : ::String, "ResourceArn"

    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  class ListAgentContextsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile to list contexts for.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    # The maximum number of contexts to return in a single call. Default is
    # 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token returned from a previous call to continue
    # retrieving results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAgentContextsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of context summaries associated with the profile.
    member items : ::Array(AWS::WellArchitected::ContextSummary), "items", required: true

    # A pagination token to retrieve the next set of results, if available.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAgentGoalsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the optimization profile to list
    # goals for.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    # The maximum number of goals to return in a single response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token returned from a previous call to continue
    # retrieving results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAgentGoalsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of goal summaries associated with the profile.
    member items : ::Array(AWS::WellArchitected::GoalSummary), "items", required: true

    # A pagination token to retrieve the next set of results, if available.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAgentOrganizationalReportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of items to return in a single page. Defaults to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token from a previous ListAgentOrganizationalReports
    # response. Absent on the first page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Optional filter restricting the response to reports in a single
    # lifecycle state.
    member state : (AWS::WellArchitected::OrganizationalReportState | ::String), "state", converter: AWS::WellArchitected::Converters::OrganizationalReportState, ignore_serialize: true, http: {location: :query, wire: "state"}

    define_shape_methods
  end

  class ListAgentOrganizationalReportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Page of report summaries, most-recently-created first.
    member items : ::Array(AWS::WellArchitected::OrganizationalReportSummary), "items", required: true

    # Pagination token to supply on the next request, or absent when there
    # are no more pages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgentProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of profiles to return in a single call. Default is
    # 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token returned from a previous call to continue
    # retrieving results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAgentProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of profile summaries.
    member items : ::Array(AWS::WellArchitected::AgentProfileSummary), "items", required: true

    # A pagination token to retrieve the next set of results, if available.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAgentRecommendationGenerationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the optimization profile to list
    # generation processes for.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    # Optional filter by recommendation type.
    member recommendation_type : (AWS::WellArchitected::RecommendationType | ::String), "recommendationType", converter: AWS::WellArchitected::Converters::RecommendationType, ignore_serialize: true, http: {location: :query, wire: "RecommendationType"}

    # The maximum number of generation processes to return in a single
    # response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # A pagination token returned from a previous call to continue
    # retrieving results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListAgentRecommendationGenerationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of recommendation generation summaries.
    member items : ::Array(AWS::WellArchitected::AgentRecommendationGenerationSummary), "items", required: true

    # A pagination token to retrieve the next set of results, if available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgentRecommendationItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the recommendation to list items
    # for.
    member recommendation_arn : ::String, "recommendationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "recommendationArn"}

    # Optional filter to return only recommendation items of the specified
    # type.
    member type_ : (AWS::WellArchitected::RecommendationItemType | ::String), "type", converter: AWS::WellArchitected::Converters::RecommendationItemType, ignore_serialize: true, http: {location: :query, wire: "type"}

    # The maximum number of recommendation items to return in a single
    # response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token returned from a previous call to continue
    # retrieving results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAgentRecommendationItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of recommendation items with their detailed metadata and
    # configuration information.
    member items : ::Array(AWS::WellArchitected::AgentRecommendationItemSummary), "items", required: true

    # A pagination token to retrieve the next set of results, if available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgentRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the optimization profile to list
    # recommendations for.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    # The maximum number of recommendations to return in a single response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token returned from a previous call to continue
    # retrieving results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Optional filter to return only recommendations with the specified
    # state (OPEN or CLOSED).
    member state : (AWS::WellArchitected::RecommendationState | ::String), "state", converter: AWS::WellArchitected::Converters::RecommendationState, ignore_serialize: true, http: {location: :query, wire: "state"}

    # Optional filter to return only recommendations for the specified
    # pillar.
    member pillar : (AWS::WellArchitected::Pillar | ::String), "pillar", converter: AWS::WellArchitected::Converters::Pillar, ignore_serialize: true, http: {location: :query, wire: "pillar"}

    define_shape_methods
  end

  class ListAgentRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of recommendation summaries.
    member items : ::Array(AWS::WellArchitected::AgentRecommendationSummary), "items", required: true

    # A pagination token to retrieve the next set of results, if available.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Input to list answers.
  class ListAnswersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    member pillar_id : ::String, "PillarId", ignore_serialize: true, http: {location: :query, wire: "PillarId"}

    member milestone_number : ::Int32, "MilestoneNumber", ignore_serialize: true, http: {location: :query, wire: "MilestoneNumber"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return for this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The priority of the question.
    member question_priority : (AWS::WellArchitected::QuestionPriority | ::String), "QuestionPriority", converter: AWS::WellArchitected::Converters::QuestionPriority, ignore_serialize: true, http: {location: :query, wire: "QuestionPriority"}

    define_shape_methods
  end

  # Output of a list answers call.
  class ListAnswersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_id : ::String, "WorkloadId"

    member milestone_number : ::Int32, "MilestoneNumber"

    member lens_alias : ::String, "LensAlias"

    # The ARN for the lens.
    member lens_arn : ::String, "LensArn"

    member answer_summaries : ::Array(AWS::WellArchitected::AnswerSummary), "AnswerSummaries"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCheckDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    member next_token : ::String, "NextToken"

    member max_results : ::Int32, "MaxResults"

    # **Required.**
    # Well-Architected Lens ARN.
    member lens_arn : ::String, "LensArn", required: true

    # **Required.**
    member pillar_id : ::String, "PillarId", required: true

    # **Required.**
    member question_id : ::String, "QuestionId", required: true

    # **Required.**
    member choice_id : ::String, "ChoiceId", required: true

    define_shape_methods
  end

  class ListCheckDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details about the Trusted Advisor checks related to the
    # Well-Architected best practice.
    member check_details : ::Array(AWS::WellArchitected::CheckDetail), "CheckDetails"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCheckSummariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    member next_token : ::String, "NextToken"

    member max_results : ::Int32, "MaxResults"

    # **Required.**
    # Well-Architected Lens ARN.
    member lens_arn : ::String, "LensArn", required: true

    # **Required.**
    member pillar_id : ::String, "PillarId", required: true

    # **Required.**
    member question_id : ::String, "QuestionId", required: true

    # **Required.**
    member choice_id : ::String, "ChoiceId", required: true

    define_shape_methods
  end

  class ListCheckSummariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of Trusted Advisor summaries related to the Well-Architected best
    # practice.
    member check_summaries : ::Array(AWS::WellArchitected::CheckSummary), "CheckSummaries"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Input to list lens review improvements.
  class ListLensReviewImprovementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    member pillar_id : ::String, "PillarId", ignore_serialize: true, http: {location: :query, wire: "PillarId"}

    member milestone_number : ::Int32, "MilestoneNumber", ignore_serialize: true, http: {location: :query, wire: "MilestoneNumber"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return for this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The priority of the question.
    member question_priority : (AWS::WellArchitected::QuestionPriority | ::String), "QuestionPriority", converter: AWS::WellArchitected::Converters::QuestionPriority, ignore_serialize: true, http: {location: :query, wire: "QuestionPriority"}

    define_shape_methods
  end

  # Output of a list lens review improvements call.
  class ListLensReviewImprovementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_id : ::String, "WorkloadId"

    member milestone_number : ::Int32, "MilestoneNumber"

    member lens_alias : ::String, "LensAlias"

    # The ARN for the lens.
    member lens_arn : ::String, "LensArn"

    member improvement_summaries : ::Array(AWS::WellArchitected::ImprovementSummary), "ImprovementSummaries"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Input to list lens reviews.
  class ListLensReviewsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    member milestone_number : ::Int32, "MilestoneNumber", ignore_serialize: true, http: {location: :query, wire: "MilestoneNumber"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  # Output of a list lens reviews call.
  class ListLensReviewsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_id : ::String, "WorkloadId"

    member milestone_number : ::Int32, "MilestoneNumber"

    member lens_review_summaries : ::Array(AWS::WellArchitected::LensReviewSummary), "LensReviewSummaries"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLensSharesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    # The Amazon Web Services account ID, organization ID, or organizational
    # unit (OU) ID with which the lens is shared.
    member shared_with_prefix : ::String, "SharedWithPrefix", ignore_serialize: true, http: {location: :query, wire: "SharedWithPrefix"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return for this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    member status : (AWS::WellArchitected::ShareStatus | ::String), "Status", converter: AWS::WellArchitected::Converters::ShareStatus, ignore_serialize: true, http: {location: :query, wire: "Status"}

    define_shape_methods
  end

  class ListLensSharesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of lens share summaries.
    member lens_share_summaries : ::Array(AWS::WellArchitected::LensShareSummary), "LensShareSummaries"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Input to list lenses.
  class ListLensesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The type of lenses to be returned.
    member lens_type : (AWS::WellArchitected::LensType | ::String), "LensType", converter: AWS::WellArchitected::Converters::LensType, ignore_serialize: true, http: {location: :query, wire: "LensType"}

    # The status of lenses to be returned.
    member lens_status : (AWS::WellArchitected::LensStatusType | ::String), "LensStatus", converter: AWS::WellArchitected::Converters::LensStatusType, ignore_serialize: true, http: {location: :query, wire: "LensStatus"}

    member lens_name : ::String, "LensName", ignore_serialize: true, http: {location: :query, wire: "LensName"}

    define_shape_methods
  end

  # Output of a list lenses call.
  class ListLensesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member lens_summaries : ::Array(AWS::WellArchitected::LensSummary), "LensSummaries"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Input to list all milestones for a workload.
  class ListMilestonesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    member next_token : ::String, "NextToken"

    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  # Output of a list milestones call.
  class ListMilestonesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_id : ::String, "WorkloadId"

    member milestone_summaries : ::Array(AWS::WellArchitected::MilestoneSummary), "MilestoneSummaries"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListNotificationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member workload_id : ::String, "WorkloadId"

    member next_token : ::String, "NextToken"

    # The maximum number of results to return for this request.
    member max_results : ::Int32, "MaxResults"

    # The ARN for the related resource for the notification.
    #
    # **Note:**
    #
    # Only one of `WorkloadID` or `ResourceARN` should be specified.
    member resource_arn : ::String, "ResourceArn"

    define_shape_methods
  end

  class ListNotificationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of lens notification summaries in a workload.
    member notification_summaries : ::Array(AWS::WellArchitected::NotificationSummary), "NotificationSummaries"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProfileNotificationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member workload_id : ::String, "WorkloadId", ignore_serialize: true, http: {location: :query, wire: "WorkloadId"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListProfileNotificationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Notification summaries.
    member notification_summaries : ::Array(AWS::WellArchitected::ProfileNotificationSummary), "NotificationSummaries"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProfileSharesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The profile ARN.
    member profile_arn : ::String, "ProfileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileArn"}

    # The Amazon Web Services account ID, organization ID, or organizational
    # unit (OU) ID with which the profile is shared.
    member shared_with_prefix : ::String, "SharedWithPrefix", ignore_serialize: true, http: {location: :query, wire: "SharedWithPrefix"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return for this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    member status : (AWS::WellArchitected::ShareStatus | ::String), "Status", converter: AWS::WellArchitected::Converters::ShareStatus, ignore_serialize: true, http: {location: :query, wire: "Status"}

    define_shape_methods
  end

  class ListProfileSharesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Profile share summaries.
    member profile_share_summaries : ::Array(AWS::WellArchitected::ProfileShareSummary), "ProfileShareSummaries"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional string added to the beginning of each profile name
    # returned in the results.
    member profile_name_prefix : ::String, "ProfileNamePrefix", ignore_serialize: true, http: {location: :query, wire: "ProfileNamePrefix"}

    # Profile owner type.
    member profile_owner_type : (AWS::WellArchitected::ProfileOwnerType | ::String), "ProfileOwnerType", converter: AWS::WellArchitected::Converters::ProfileOwnerType, ignore_serialize: true, http: {location: :query, wire: "ProfileOwnerType"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Profile summaries.
    member profile_summaries : ::Array(AWS::WellArchitected::ProfileSummary), "ProfileSummaries"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListReviewTemplateAnswersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the review template.
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    member pillar_id : ::String, "PillarId", ignore_serialize: true, http: {location: :query, wire: "PillarId"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return for this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListReviewTemplateAnswersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the review template.
    member template_arn : ::String, "TemplateArn"

    member lens_alias : ::String, "LensAlias"

    # List of answer summaries of a lens review in a review template.
    member answer_summaries : ::Array(AWS::WellArchitected::ReviewTemplateAnswerSummary), "AnswerSummaries"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListReviewTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListReviewTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of review templates.
    member review_templates : ::Array(AWS::WellArchitected::ReviewTemplateSummary), "ReviewTemplates"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Input for List Share Invitations
  class ListShareInvitationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member workload_name_prefix : ::String, "WorkloadNamePrefix", ignore_serialize: true, http: {location: :query, wire: "WorkloadNamePrefix"}

    # An optional string added to the beginning of each lens name returned
    # in the results.
    member lens_name_prefix : ::String, "LensNamePrefix", ignore_serialize: true, http: {location: :query, wire: "LensNamePrefix"}

    # The type of share invitations to be returned.
    member share_resource_type : (AWS::WellArchitected::ShareResourceType | ::String), "ShareResourceType", converter: AWS::WellArchitected::Converters::ShareResourceType, ignore_serialize: true, http: {location: :query, wire: "ShareResourceType"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return for this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # An optional string added to the beginning of each profile name
    # returned in the results.
    member profile_name_prefix : ::String, "ProfileNamePrefix", ignore_serialize: true, http: {location: :query, wire: "ProfileNamePrefix"}

    # An optional string added to the beginning of each review template name
    # returned in the results.
    member template_name_prefix : ::String, "TemplateNamePrefix", ignore_serialize: true, http: {location: :query, wire: "TemplateNamePrefix"}

    define_shape_methods
  end

  # Input for List Share Invitations
  class ListShareInvitationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of share invitation summaries in a workload.
    member share_invitation_summaries : ::Array(AWS::WellArchitected::ShareInvitationSummary), "ShareInvitationSummaries"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_arn : ::String, "WorkloadArn", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags for the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class ListTemplateSharesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The review template ARN.
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    # The Amazon Web Services account ID, organization ID, or organizational
    # unit (OU) ID with which the profile is shared.
    member shared_with_prefix : ::String, "SharedWithPrefix", ignore_serialize: true, http: {location: :query, wire: "SharedWithPrefix"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return for this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    member status : (AWS::WellArchitected::ShareStatus | ::String), "Status", converter: AWS::WellArchitected::Converters::ShareStatus, ignore_serialize: true, http: {location: :query, wire: "Status"}

    define_shape_methods
  end

  class ListTemplateSharesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The review template ARN.
    member template_arn : ::String, "TemplateArn"

    # A review template share summary return object.
    member template_share_summaries : ::Array(AWS::WellArchitected::TemplateShareSummary), "TemplateShareSummaries"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Input for List Workload Share
  class ListWorkloadSharesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # The Amazon Web Services account ID, organization ID, or organizational
    # unit (OU) ID with which the workload is shared.
    member shared_with_prefix : ::String, "SharedWithPrefix", ignore_serialize: true, http: {location: :query, wire: "SharedWithPrefix"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return for this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    member status : (AWS::WellArchitected::ShareStatus | ::String), "Status", converter: AWS::WellArchitected::Converters::ShareStatus, ignore_serialize: true, http: {location: :query, wire: "Status"}

    define_shape_methods
  end

  # Input for List Workload Share
  class ListWorkloadSharesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_id : ::String, "WorkloadId"

    member workload_share_summaries : ::Array(AWS::WellArchitected::WorkloadShareSummary), "WorkloadShareSummaries"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Input to list all workloads.
  class ListWorkloadsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member workload_name_prefix : ::String, "WorkloadNamePrefix"

    member next_token : ::String, "NextToken"

    # The maximum number of results to return for this request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  # Output of a list workloads call.
  class ListWorkloadsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_summaries : ::Array(AWS::WellArchitected::WorkloadSummary), "WorkloadSummaries"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::MetricType, MetricType,
    {Workload, "WORKLOAD", ""},
  )

  # A milestone return object.
  class Milestone
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member milestone_number : ::Int32, "MilestoneNumber"

    member milestone_name : ::String, "MilestoneName"

    # The date and time when the milestone was recorded.
    member recorded_at : ::Time, "RecordedAt", converter: AWS::JSON::EpochSecondsConverter

    member workload : AWS::WellArchitected::Workload, "Workload"

    define_shape_methods
  end

  # A milestone summary return object.
  class MilestoneSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member milestone_number : ::Int32, "MilestoneNumber"

    member milestone_name : ::String, "MilestoneName"

    # The date and time when the milestone was recorded.
    member recorded_at : ::Time, "RecordedAt", converter: AWS::JSON::EpochSecondsConverter

    member workload_summary : AWS::WellArchitected::WorkloadSummary, "WorkloadSummary"

    define_shape_methods
  end

  # A notification summary return object.
  class NotificationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of notification.
    member type_ : (AWS::WellArchitected::NotificationType | ::String), "Type", converter: AWS::WellArchitected::Converters::NotificationType

    # Summary of lens upgrade.
    member lens_upgrade_summary : AWS::WellArchitected::LensUpgradeSummary, "LensUpgradeSummary"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::NotificationType, NotificationType,
    {LensVersionUpgraded, "LENS_VERSION_UPGRADED", ""},
    {LensVersionDeprecated, "LENS_VERSION_DEPRECATED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::OrganizationSharingStatus, OrganizationSharingStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # An individual account entry in the organizational monitoring boundary,
  # with its associated regions.
  class OrganizationalAccountEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services account ID to include in the monitoring
    # boundary.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The list of regions to monitor for this account.
    member regions : ::Array(::String), "regions", required: true

    define_shape_methods
  end

  # The organizational monitoring boundary configuration. Contains
  # organizational unit entries and individual account entries, each with
  # their own region selections, that define the scope for organizational
  # profile analysis.
  class OrganizationalAggregationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of organizational unit or root entries that define the
    # organizational scope. Each entry specifies an OU or root ID and the
    # regions to monitor within it.
    member organizational_units : ::Array(AWS::WellArchitected::OrganizationalUnitEntry), "organizationalUnits"

    # A list of individual account entries that define additional accounts
    # to include. Each entry specifies an account ID and the regions to
    # monitor within it.
    member accounts : ::Array(AWS::WellArchitected::OrganizationalAccountEntry), "accounts"

    define_shape_methods
  end

  # Filters narrowing the scope of an Organizational Report. Every member is
  # optional. An absent or empty member places no constraint on that
  # dimension. When the entire structure is absent, the report covers every
  # account and every recommendation in the organization.
  class OrganizationalReportFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # AWS account IDs to include in the report. Absent or empty means all
    # accounts in the organization are in scope. Each supplied account is
    # validated against AWS Organizations membership. Accounts that do not
    # belong to the caller's organization are excluded and recorded on the
    # report's coverage summary.
    member account_ids : ::Array(::String), "accountIds"

    # AWS Organizational Unit IDs whose member accounts are included in the
    # report. Absent or empty means no OU-based scoping is applied. Account
    # and OU filters combine as a union.
    member organizational_unit_ids : ::Array(::String), "organizationalUnitIds"

    # Well-Architected pillars to include. Absent or empty means all
    # pillars.
    member pillars : ::Array((AWS::WellArchitected::Pillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::Pillar)

    # Recommendation types (RESOURCE, ARCHITECTURE, APPLICATION) to include.
    # Absent or empty means all types.
    member recommendation_types : ::Array((AWS::WellArchitected::RecommendationType | ::String)), "recommendationTypes", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::RecommendationType)

    # Recommendation statuses (ACTIVE, SUPPRESSED, COMPLETED) to include.
    # Absent or empty means all statuses.
    member statuses : ::Array((AWS::WellArchitected::RecommendationStatus | ::String)), "statuses", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::RecommendationStatus)

    # Recommendation priorities (HIGH, MEDIUM, LOW) to include. Absent or
    # empty means all priorities.
    member priorities : ::Array((AWS::WellArchitected::Priority | ::String)), "priorities", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::Priority)

    # Inclusive window on recommendation creation time. Absent means no
    # lower or upper bound on createdAt.
    member created_at_range : AWS::WellArchitected::TimeWindow, "createdAtRange"

    # Inclusive window on recommendation last-updated time. Absent means no
    # lower or upper bound on updatedAt.
    member updated_at_range : AWS::WellArchitected::TimeWindow, "updatedAtRange"

    define_shape_methods
  end

  # The output format for an Organizational Report artifact retrieved
  # through GetAgentOrganizationalReportData or delivered through
  # SendAgentOrganizationalReportDataToS3.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::OrganizationalReportFormat, OrganizationalReportFormat,
    {Csv, "CSV", ""},
    {Json, "JSON", ""},
    {Parquet, "PARQUET", ""},
  )

  # The lifecycle state of an Organizational Report. The state advances
  # through the asynchronous pipeline: `DISCOVERING` (expanding the
  # caller-supplied scope into the full list of in-scope accounts and
  # profiles), `SNAPSHOTTING` (materializing per-account profile and
  # recommendation snapshots), `AGGREGATING` (merging snapshots into the
  # final artifact), `COMPRESSING` (writing the final CSV, JSON, or Parquet
  # artifacts to Amazon S3), `COMPLETED` (the report is ready to download),
  # `FAILED` (terminal failure), and `DELETING` (the report is being
  # removed).
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::OrganizationalReportState, OrganizationalReportState,
    {Discovering, "DISCOVERING", ""},
    {Snapshotting, "SNAPSHOTTING", ""},
    {Aggregating, "AGGREGATING", ""},
    {Compressing, "COMPRESSING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Deleting, "DELETING", ""},
  )

  # Summary of an Organizational Report returned in a list response.
  # Includes the core fields of the full report and the optional label, but
  # omits the filters and coverage summary. The filters and coverage summary
  # are available through GetAgentOrganizationalReport. The coverage summary
  # is populated once the report reaches COMPLETED.
  class OrganizationalReportSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier of the Organizational Report assigned by the service
    # at creation time.
    member report_id : ::String, "reportId", required: true

    # **Required.**
    # AWS account ID of the caller that created the report. Only this
    # account or a delegated administrator of the same organization may
    # retrieve or delete the report.
    member owner_account_id : ::String, "ownerAccountId", required: true

    # **Required.**
    # Identifier of the AWS Organization the report belongs to. Derived from
    # the caller's authorization context at creation time and not accepted
    # as a client-supplied input.
    member organization_id : ::String, "organizationId", required: true

    # **Required.**
    # Current lifecycle state of the report.
    member state : (AWS::WellArchitected::OrganizationalReportState | ::String), "state", converter: AWS::WellArchitected::Converters::OrganizationalReportState, required: true

    # **Required.**
    # Timestamp at which the report was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Optional human-readable label supplied by the caller at creation time.
    member label : ::String, "label"

    define_shape_methods
  end

  # An organizational unit or root entry in the organizational monitoring
  # boundary, with its associated regions.
  class OrganizationalUnitEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS Organizations organizational unit ID or root ID. Must match
    # the pattern `r-[a-z0-9]{4,32}` for roots or
    # `ou-[a-z0-9]{4,32}-[a-z0-9]{8,32}` for OUs.
    member organizational_unit_id : ::String, "organizationalUnitId", required: true

    # **Required.**
    # The list of regions to monitor for this organizational unit or root.
    member regions : ::Array(::String), "regions", required: true

    define_shape_methods
  end

  # Permission granted on a share request.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::PermissionType, PermissionType,
    {Readonly, "READONLY", ""},
    {Contributor, "CONTRIBUTOR", ""},
  )

  # **Note:**
  #
  # `OPERATIONAL_EXCELLENCE` can appear in recommendation results but cannot
  # be specified as a request parameter. The requestable values are
  # `COST_OPTIMIZATION`, `SECURITY`, `RESILIENCE`, and `PERFORMANCE`.
  #
  # A pillar of the Amazon Web Services Well-Architected Framework, used to
  # scope recommendation generation.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::Pillar, Pillar,
    {CostOptimization, "COST_OPTIMIZATION", ""},
    {Security, "SECURITY", ""},
    {Resilience, "RESILIENCE", ""},
    {Performance, "PERFORMANCE", ""},
    {OperationalExcellence, "OPERATIONAL_EXCELLENCE", ""},
  )

  # Pair of a Well-Architected pillar and the number of recommendations
  # attributed to it in a CoverageSummary.
  class PillarCount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Well-Architected pillar this count is attributed to.
    member pillar : (AWS::WellArchitected::Pillar | ::String), "pillar", converter: AWS::WellArchitected::Converters::Pillar, required: true

    # **Required.**
    # Non-negative count of recommendations in the report that are
    # attributed to this pillar.
    member count : ::Int64, "count", required: true

    define_shape_methods
  end

  # A pillar difference return object.
  class PillarDifference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member pillar_id : ::String, "PillarId"

    member pillar_name : ::String, "PillarName"

    # Indicates the type of change to the pillar.
    member difference_status : (AWS::WellArchitected::DifferenceStatus | ::String), "DifferenceStatus", converter: AWS::WellArchitected::Converters::DifferenceStatus

    # List of question differences.
    member question_differences : ::Array(AWS::WellArchitected::QuestionDifference), "QuestionDifferences"

    define_shape_methods
  end

  # Item configuration for a specific Amazon Web Services Well-Architected
  # Framework pillar.
  class PillarItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pillar this item configuration applies to.
    member pillar : (AWS::WellArchitected::Pillar | ::String), "pillar", converter: AWS::WellArchitected::Converters::Pillar, required: true

    # **Required.**
    # A list of item IDs to process for this pillar, such as best practice
    # IDs, Amazon Web Services service names, or resource ARNs.
    member ids : ::Array(::String), "ids", required: true

    define_shape_methods
  end

  # A metric for a particular pillar in a lens.
  class PillarMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member pillar_id : ::String, "PillarId"

    member risk_counts : ::Hash((AWS::WellArchitected::Risk | ::String), ::Int32), "RiskCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WellArchitected::Risk, AWS::JSON::IdentityConverter(::Int32))

    # The questions that have been identified as risks in the pillar.
    member questions : ::Array(AWS::WellArchitected::QuestionMetric), "Questions"

    define_shape_methods
  end

  # A pillar review summary of a lens review.
  class PillarReviewSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member pillar_id : ::String, "PillarId"

    member pillar_name : ::String, "PillarName"

    member notes : ::String, "Notes"

    member risk_counts : ::Hash((AWS::WellArchitected::Risk | ::String), ::Int32), "RiskCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WellArchitected::Risk, AWS::JSON::IdentityConverter(::Int32))

    member prioritized_risk_counts : ::Hash((AWS::WellArchitected::Risk | ::String), ::Int32), "PrioritizedRiskCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WellArchitected::Risk, AWS::JSON::IdentityConverter(::Int32))

    define_shape_methods
  end

  # A single Well-Architected Agent preference and its current state.
  class PreferenceEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Which preference this entry describes.
    member key : (AWS::WellArchitected::PreferenceKey | ::String), "key", converter: AWS::WellArchitected::Converters::PreferenceKey, required: true

    # **Required.**
    # Current state of the preference. ENABLED and DISABLED reflect the
    # result of the most recent successful change. FAILED reflects a stored
    # failure surfaced on a read and is accompanied by a detail message.
    member status : (AWS::WellArchitected::PreferenceStatus | ::String), "status", converter: AWS::WellArchitected::Converters::PreferenceStatus, required: true

    # A human-readable explanation present only when status is FAILED,
    # describing what went wrong and how to recover.
    member detail : ::String, "detail"

    define_shape_methods
  end

  # Identifies one of the caller's Well-Architected Agent preferences. A new
  # preference is introduced as a new enum value, which is a
  # backward-compatible change. Existing values are never removed or
  # renamed.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::PreferenceKey, PreferenceKey,
    {OrgIntegration, "ORG_INTEGRATION", ""},
  )

  # **Note:**
  #
  # This is the writable subset of `PreferenceStatus`: you can set a
  # preference to `ENABLED` or `DISABLED`, but you cannot set `FAILED`,
  # which is an observed state only.
  #
  # The settable state of a preference, supplied to `PutAgentPreferences`.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::PreferenceState, PreferenceState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The observed state of a preference. Because enabling and disabling are
  # performed synchronously by `PutAgentPreferences`, this value is both
  # what the caller requested and what the system achieved. `FAILED` is
  # never an accepted input; it reflects a stored failure (for example, an
  # onboarding-time auto-creation that failed) surfaced on a read, and is
  # accompanied by a `statusMessage`.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::PreferenceStatus, PreferenceStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {Failed, "FAILED", ""},
  )

  # A caller's requested change to one preference, supplied to
  # PutAgentPreferences.
  class PreferenceUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Which preference to update.
    member key : (AWS::WellArchitected::PreferenceKey | ::String), "key", converter: AWS::WellArchitected::Converters::PreferenceKey, required: true

    # **Required.**
    # State to set the preference to. FAILED is an observed state only and
    # cannot be requested.
    member state : (AWS::WellArchitected::PreferenceState | ::String), "state", converter: AWS::WellArchitected::Converters::PreferenceState, required: true

    define_shape_methods
  end

  # The priority of a recommendation.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::Priority, Priority,
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
  )

  # Pair of a recommendation Priority and the number of recommendations
  # attributed to it in a CoverageSummary.
  class PriorityCount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Priority this count is attributed to.
    member priority : (AWS::WellArchitected::Priority | ::String), "priority", converter: AWS::WellArchitected::Converters::Priority, required: true

    # **Required.**
    # Non-negative count of recommendations in the report that are
    # attributed to this priority.
    member count : ::Int64, "count", required: true

    define_shape_methods
  end

  # A profile.
  class Profile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The profile ARN.
    member profile_arn : ::String, "ProfileArn"

    # The profile version.
    member profile_version : ::String, "ProfileVersion"

    # The profile name.
    member profile_name : ::String, "ProfileName"

    # The profile description.
    member profile_description : ::String, "ProfileDescription"

    # Profile questions.
    member profile_questions : ::Array(AWS::WellArchitected::ProfileQuestion), "ProfileQuestions"

    member owner : ::String, "Owner"

    # The date and time when the profile was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the profile was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The ID assigned to the share invitation.
    member share_invitation_id : ::String, "ShareInvitationId"

    # The tags assigned to the profile.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # The profile choice.
  class ProfileChoice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member choice_id : ::String, "ChoiceId"

    member choice_title : ::String, "ChoiceTitle"

    member choice_description : ::String, "ChoiceDescription"

    define_shape_methods
  end

  # The profile notification summary.
  class ProfileNotificationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current profile version.
    member current_profile_version : ::String, "CurrentProfileVersion"

    # The latest profile version.
    member latest_profile_version : ::String, "LatestProfileVersion"

    # Type of notification.
    member type_ : (AWS::WellArchitected::ProfileNotificationType | ::String), "Type", converter: AWS::WellArchitected::Converters::ProfileNotificationType

    # The profile ARN.
    member profile_arn : ::String, "ProfileArn"

    # The profile name.
    member profile_name : ::String, "ProfileName"

    member workload_id : ::String, "WorkloadId"

    member workload_name : ::String, "WorkloadName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::ProfileNotificationType, ProfileNotificationType,
    {ProfileAnswersUpdated, "PROFILE_ANSWERS_UPDATED", ""},
    {ProfileDeleted, "PROFILE_DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::ProfileOwnerType, ProfileOwnerType,
    {Self, "SELF", ""},
    {Shared, "SHARED", ""},
  )

  # A profile question.
  class ProfileQuestion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member question_id : ::String, "QuestionId"

    member question_title : ::String, "QuestionTitle"

    member question_description : ::String, "QuestionDescription"

    # The question choices.
    member question_choices : ::Array(AWS::WellArchitected::ProfileChoice), "QuestionChoices"

    # The selected choices.
    member selected_choice_ids : ::Array(::String), "SelectedChoiceIds"

    # The minimum number of selected choices.
    member min_selected_choices : ::Int32, "MinSelectedChoices"

    # The maximum number of selected choices.
    member max_selected_choices : ::Int32, "MaxSelectedChoices"

    define_shape_methods
  end

  # An update to a profile question.
  class ProfileQuestionUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member question_id : ::String, "QuestionId"

    # The selected choices.
    member selected_choice_ids : ::Array(::String), "SelectedChoiceIds"

    define_shape_methods
  end

  # Summary of a profile share.
  class ProfileShareSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member share_id : ::String, "ShareId"

    member shared_with : ::String, "SharedWith"

    member status : (AWS::WellArchitected::ShareStatus | ::String), "Status", converter: AWS::WellArchitected::Converters::ShareStatus

    # Profile share invitation status message.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  # Summary of a profile.
  class ProfileSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The profile ARN.
    member profile_arn : ::String, "ProfileArn"

    # The profile version.
    member profile_version : ::String, "ProfileVersion"

    # The profile name.
    member profile_name : ::String, "ProfileName"

    # The profile description.
    member profile_description : ::String, "ProfileDescription"

    member owner : ::String, "Owner"

    # The date and time when the profile was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the profile was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The profile template.
  class ProfileTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the profile template.
    member template_name : ::String, "TemplateName"

    # Profile template questions.
    member template_questions : ::Array(AWS::WellArchitected::ProfileTemplateQuestion), "TemplateQuestions"

    # The date and time when the profile template was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the profile template was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A profile template choice.
  class ProfileTemplateChoice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member choice_id : ::String, "ChoiceId"

    member choice_title : ::String, "ChoiceTitle"

    member choice_description : ::String, "ChoiceDescription"

    define_shape_methods
  end

  # A profile template question.
  class ProfileTemplateQuestion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member question_id : ::String, "QuestionId"

    member question_title : ::String, "QuestionTitle"

    member question_description : ::String, "QuestionDescription"

    # The question choices.
    member question_choices : ::Array(AWS::WellArchitected::ProfileTemplateChoice), "QuestionChoices"

    # The minimum number of choices selected.
    member min_selected_choices : ::Int32, "MinSelectedChoices"

    # The maximum number of choices selected.
    member max_selected_choices : ::Int32, "MaxSelectedChoices"

    define_shape_methods
  end

  # The type of a profile.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::ProfileType, ProfileType,
    {Standard, "STANDARD", "A standard profile that uses an execution role and aggregation\nconfiguration to analyze resources across one or more Amazon Web Services\naccounts."},
    {Basic, "BASIC", "A zero-configuration profile that generates recommendations without\nrequiring an execution role or aggregation setup. Limited to one basic\nprofile per Region."},
    {Organizational, "ORGANIZATIONAL", "A profile that uses Amazon Web Services Organizations to define its\nmonitoring boundary, enabling analysis across large multi-account\nenvironments without per-account role configuration."},
  )

  # Progress information for a recommendation generation process.
  class Progress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of generation steps that have been completed.
    member steps_completed : ::Int32, "stepsCompleted", required: true

    # **Required.**
    # The total number of steps in the generation process.
    member total_steps : ::Int32, "totalSteps", required: true

    # **Required.**
    # The completion percentage of the generation process (0-100).
    member completion_percentage : ::Float64, "completionPercentage", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  class PutAgentPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Preference updates to apply. A given preference key may appear at most
    # once.
    member preferences : ::Array(AWS::WellArchitected::PreferenceUpdate), "preferences", required: true

    define_shape_methods
  end

  class PutAgentPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutAgentProfilePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Agent Profile to attach the policy to.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    # **Required.**
    # The IAM resource-based policy document in JSON format. Maximum size
    # 50KB.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class PutAgentProfilePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutAgentRecommendationFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the recommendation to provide
    # feedback for.
    member recommendation_arn : ::String, "recommendationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "recommendationArn"}

    # **Required.**
    # The type of feedback being provided.
    member type_ : (AWS::WellArchitected::RecommendationFeedbackType | ::String), "type", converter: AWS::WellArchitected::Converters::RecommendationFeedbackType, required: true

    # Optional category classifying the nature of the feedback.
    member feedback_category : (AWS::WellArchitected::FeedbackCategory | ::String), "feedbackCategory", converter: AWS::WellArchitected::Converters::FeedbackCategory

    # Optional comments providing additional context about the feedback.
    member comments : ::String, "comments"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommendation_arn="
      @recommendation_arn.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", feedback_category="
      @feedback_category.inspect(io)
      io << ", comments="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutAgentRecommendationFeedbackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutAgentRecommendationPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Agent Recommendation to attach the policy to.
    member recommendation_arn : ::String, "recommendationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "recommendationArn"}

    # **Required.**
    # The IAM resource-based policy document in JSON format. Maximum size
    # 50KB.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class PutAgentRecommendationPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::Question, Question,
    {Unanswered, "UNANSWERED", ""},
    {Answered, "ANSWERED", ""},
  )

  # A question difference return object.
  class QuestionDifference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member question_id : ::String, "QuestionId"

    member question_title : ::String, "QuestionTitle"

    # Indicates the type of change to the question.
    member difference_status : (AWS::WellArchitected::DifferenceStatus | ::String), "DifferenceStatus", converter: AWS::WellArchitected::Converters::DifferenceStatus

    define_shape_methods
  end

  # A metric for a particular question in the pillar.
  class QuestionMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member question_id : ::String, "QuestionId"

    member risk : (AWS::WellArchitected::Risk | ::String), "Risk", converter: AWS::WellArchitected::Converters::Risk

    # The best practices, or choices, that have been identified as
    # contributing to risk in a question.
    member best_practices : ::Array(AWS::WellArchitected::BestPractice), "BestPractices"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::QuestionPriority, QuestionPriority,
    {Prioritized, "PRIORITIZED", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::QuestionType, QuestionType,
    {Prioritized, "PRIORITIZED", ""},
    {NonPrioritized, "NON_PRIORITIZED", ""},
  )

  # The type of feedback provided for a recommendation.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::RecommendationFeedbackType, RecommendationFeedbackType,
    {Useful, "USEFUL", ""},
    {NotUseful, "NOT_USEFUL", ""},
  )

  # Contains information about a goal associated with a recommendation.
  class RecommendationGoal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The title of the goal associated with the recommendation.
    member title : ::String, "title", required: true

    define_shape_methods
  end

  # The type of a recommendation item.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::RecommendationItemType, RecommendationItemType,
    {AwsResource, "AWS_RESOURCE", ""},
    {Recommendation, "RECOMMENDATION", ""},
  )

  # The origin system that produced a recommendation.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::RecommendationSource, RecommendationSource,
    {TrustedAdvisor, "TRUSTED_ADVISOR", ""},
    {CostExplorer, "COST_EXPLORER", "Recommendation sourced from Amazon Web Services Cost Explorer analysis."},
    {Cloudwatch, "CLOUDWATCH", "Recommendation sourced from Amazon CloudWatch metrics analysis."},
    {WellArchitectedTool, "WELL_ARCHITECTED_TOOL", "Recommendation sourced from Well-Architected Tool."},
    {WellArchitectedAgent, "WELL_ARCHITECTED_AGENT", "Recommendation sourced from Well-Architected Agent."},
    {CustomerIac, "CUSTOMER_IAC", "Recommendation sourced from customer infrastructure-as-code analysis."},
  )

  # The state of a recommendation.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::RecommendationState, RecommendationState,
    {Open, "OPEN", ""},
    {Closed, "CLOSED", ""},
  )

  # The status of a recommendation.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::RecommendationStatus, RecommendationStatus,
    {Active, "ACTIVE", ""},
    {Suppressed, "SUPPRESSED", ""},
    {Completed, "COMPLETED", ""},
  )

  # The type of a recommendation.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::RecommendationType, RecommendationType,
    {Resource, "RESOURCE", ""},
    {Architecture, "ARCHITECTURE", ""},
    {Application, "APPLICATION", ""},
  )

  # One step within a remediation procedure.
  class RemediationStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The content describing the step, which can include code examples and
    # verification checklists.
    member content : ::String, "content", required: true

    # An optional short label for the step.
    member title : ::String, "title"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ", title="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A high-level remediation summary returned in the detail response.
  class RemediationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A short imperative statement of the recommended action.
    member recommendation : ::String, "recommendation", required: true

    # **Required.**
    # High-level steps to implement the fix.
    member steps : ::Array(::String), "steps", required: true

    define_shape_methods
  end

  # The method by which a recommendation is remediated.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::RemediationType, RemediationType,
    {AutoRemediation, "AUTO_REMEDIATION", ""},
    {Console, "CONSOLE", ""},
    {Cli, "CLI", ""},
    {Sdk, "SDK", ""},
    {Iac, "IAC", ""},
    {Mcp, "MCP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::ReportFormat, ReportFormat,
    {Pdf, "PDF", ""},
    {Json, "JSON", ""},
  )

  # An external reference associated with remediation steps.
  class ResourceLink
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL of the external reference.
    member url : ::String, "url", required: true

    # An optional human-readable title for the link.
    member title : ::String, "title"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    member resource_id : ::String, "ResourceId"

    # **Required.**
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The requested resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # A review template.
  class ReviewTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The review template description.
    member description : ::String, "Description"

    # The lenses applied to the review template.
    member lenses : ::Array(::String), "Lenses"

    member notes : ::String, "Notes"

    # A count of how many total questions are answered and unanswered in the
    # review template.
    member question_counts : ::Hash((AWS::WellArchitected::Question | ::String), ::Int32), "QuestionCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WellArchitected::Question, AWS::JSON::IdentityConverter(::Int32))

    member owner : ::String, "Owner"

    # The date and time when the review template was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The review template ARN.
    member template_arn : ::String, "TemplateArn"

    # The name of the review template.
    member template_name : ::String, "TemplateName"

    # The tags assigned to the review template.
    member tags : ::Hash(::String, ::String), "Tags"

    # The latest status of a review template.
    member update_status : (AWS::WellArchitected::ReviewTemplateUpdateStatus | ::String), "UpdateStatus", converter: AWS::WellArchitected::Converters::ReviewTemplateUpdateStatus

    # The ID assigned to the template share invitation.
    member share_invitation_id : ::String, "ShareInvitationId"

    define_shape_methods
  end

  # An answer of the question.
  class ReviewTemplateAnswer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member question_id : ::String, "QuestionId"

    member pillar_id : ::String, "PillarId"

    member question_title : ::String, "QuestionTitle"

    member question_description : ::String, "QuestionDescription"

    member improvement_plan_url : ::String, "ImprovementPlanUrl"

    member helpful_resource_url : ::String, "HelpfulResourceUrl"

    # The helpful resource text to be displayed for a custom lens.
    #
    # **Note:**
    #
    # This field does not apply to Amazon Web Services official lenses.
    member helpful_resource_display_text : ::String, "HelpfulResourceDisplayText"

    member choices : ::Array(AWS::WellArchitected::Choice), "Choices"

    member selected_choices : ::Array(::String), "SelectedChoices"

    # A list of selected choices to a question in your review template.
    member choice_answers : ::Array(AWS::WellArchitected::ChoiceAnswer), "ChoiceAnswers"

    member is_applicable : ::Bool, "IsApplicable"

    # The status of whether or not this question has been answered.
    member answer_status : (AWS::WellArchitected::ReviewTemplateAnswerStatus | ::String), "AnswerStatus", converter: AWS::WellArchitected::Converters::ReviewTemplateAnswerStatus

    member notes : ::String, "Notes"

    # The reason why the question is not applicable to your review template.
    member reason : (AWS::WellArchitected::AnswerReason | ::String), "Reason", converter: AWS::WellArchitected::Converters::AnswerReason

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::ReviewTemplateAnswerStatus, ReviewTemplateAnswerStatus,
    {Unanswered, "UNANSWERED", ""},
    {Answered, "ANSWERED", ""},
  )

  # The summary of review template answers.
  class ReviewTemplateAnswerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member question_id : ::String, "QuestionId"

    member pillar_id : ::String, "PillarId"

    member question_title : ::String, "QuestionTitle"

    member choices : ::Array(AWS::WellArchitected::Choice), "Choices"

    member selected_choices : ::Array(::String), "SelectedChoices"

    # A list of selected choices to a question in the review template.
    member choice_answer_summaries : ::Array(AWS::WellArchitected::ChoiceAnswerSummary), "ChoiceAnswerSummaries"

    member is_applicable : ::Bool, "IsApplicable"

    # The status of whether or not this question has been answered.
    member answer_status : (AWS::WellArchitected::ReviewTemplateAnswerStatus | ::String), "AnswerStatus", converter: AWS::WellArchitected::Converters::ReviewTemplateAnswerStatus

    # The reason why a choice is not-applicable to a question in the review
    # template.
    member reason : (AWS::WellArchitected::AnswerReason | ::String), "Reason", converter: AWS::WellArchitected::Converters::AnswerReason

    # The type of question.
    member question_type : (AWS::WellArchitected::QuestionType | ::String), "QuestionType", converter: AWS::WellArchitected::Converters::QuestionType

    define_shape_methods
  end

  # The lens review of a review template.
  class ReviewTemplateLensReview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member lens_alias : ::String, "LensAlias"

    # The lens ARN.
    member lens_arn : ::String, "LensArn"

    # The version of the lens.
    member lens_version : ::String, "LensVersion"

    member lens_name : ::String, "LensName"

    # The status of the lens.
    member lens_status : (AWS::WellArchitected::LensStatus | ::String), "LensStatus", converter: AWS::WellArchitected::Converters::LensStatus

    # Pillar review summaries of a lens review.
    member pillar_review_summaries : ::Array(AWS::WellArchitected::ReviewTemplatePillarReviewSummary), "PillarReviewSummaries"

    # The date and time when the review template lens review was last
    # updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    member notes : ::String, "Notes"

    # A count of how many questions are answered and unanswered in the lens
    # review.
    member question_counts : ::Hash((AWS::WellArchitected::Question | ::String), ::Int32), "QuestionCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WellArchitected::Question, AWS::JSON::IdentityConverter(::Int32))

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Summary of a review template.
  class ReviewTemplatePillarReviewSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member pillar_id : ::String, "PillarId"

    member pillar_name : ::String, "PillarName"

    member notes : ::String, "Notes"

    # A count of how many questions are answered and unanswered in the
    # requested pillar of the lens review.
    member question_counts : ::Hash((AWS::WellArchitected::Question | ::String), ::Int32), "QuestionCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WellArchitected::Question, AWS::JSON::IdentityConverter(::Int32))

    define_shape_methods
  end

  # Summary of a review template.
  class ReviewTemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Description of the review template.
    member description : ::String, "Description"

    # Lenses associated with the review template.
    member lenses : ::Array(::String), "Lenses"

    member owner : ::String, "Owner"

    # The date and time when the review template was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The review template ARN.
    member template_arn : ::String, "TemplateArn"

    # The name of the review template.
    member template_name : ::String, "TemplateName"

    # The latest status of a review template.
    member update_status : (AWS::WellArchitected::ReviewTemplateUpdateStatus | ::String), "UpdateStatus", converter: AWS::WellArchitected::Converters::ReviewTemplateUpdateStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::ReviewTemplateUpdateStatus, ReviewTemplateUpdateStatus,
    {Current, "CURRENT", ""},
    {LensNotCurrent, "LENS_NOT_CURRENT", ""},
  )

  # The risk for a given workload, lens review, pillar, or question.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::Risk, Risk,
    {Unanswered, "UNANSWERED", ""},
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {None, "NONE", ""},
    {NotApplicable, "NOT_APPLICABLE", ""},
  )

  # The risk rating for automated remediation.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::RiskRating, RiskRating,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  # A return-on-investment estimate with context.
  class Roi
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A sentence providing context for the estimate.
    member detail : ::String, "detail", required: true

    # A short statistic or key metric. Optional when there is no
    # quantifiable figure.
    member estimate : ::String, "estimate"

    define_shape_methods
  end

  # Defines the scope for recommendation generation, specifying which
  # pillars and goals to focus on.
  class Scope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Well-Architected Framework pillars to include
    # in the generation scope.
    member pillars : ::Array((AWS::WellArchitected::Pillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::Pillar), required: true

    # Specific goal IDs to focus on during recommendation generation. Use
    # `ListAgentGoals` to retrieve goal IDs.
    member goal_ids : ::Array(::String), "goalIds"

    # An optional per-pillar filter. When you specify items, only the listed
    # items are processed for each pillar. When you omit items, all items
    # are processed.
    member items : ::Array(AWS::WellArchitected::PillarItem), "items"

    define_shape_methods
  end

  # The selected pillar.
  class SelectedPillar
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member pillar_id : ::String, "PillarId"

    # Selected question IDs in the selected pillar.
    member selected_question_ids : ::Array(::String), "SelectedQuestionIds"

    define_shape_methods
  end

  class SendAgentOrganizationalReportDataToS3Request
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the report whose data is being delivered.
    member report_id : ::String, "reportId", ignore_serialize: true, required: true, http: {location: :label, wire: "reportId"}

    # **Required.**
    # Format of the delivered artifact (CSV, JSON, or PARQUET).
    member format : (AWS::WellArchitected::OrganizationalReportFormat | ::String), "format", converter: AWS::WellArchitected::Converters::OrganizationalReportFormat, required: true

    # **Required.**
    # ARN of the caller-owned S3 bucket that will receive the artifact.
    member bucket_arn : ::String, "bucketArn", required: true

    # **Required.**
    # S3 object key under bucketArn where the artifact will be written.
    member object_key : ::String, "objectKey", required: true

    define_shape_methods
  end

  class SendAgentOrganizationalReportDataToS3Response
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # S3 URI (format s3://bucket/key) where the artifact was written.
    member delivered_to : ::String, "deliveredTo", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    member resource_id : ::String, "ResourceId"

    member resource_type : ::String, "ResourceType"

    # **Required.**
    member quota_code : ::String, "QuotaCode"

    # **Required.**
    member service_code : ::String, "ServiceCode"

    define_shape_methods
  end

  # The user has reached their resource quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # The share invitation.
  class ShareInvitation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID assigned to the share invitation.
    member share_invitation_id : ::String, "ShareInvitationId"

    # The resource type of the share invitation.
    member share_resource_type : (AWS::WellArchitected::ShareResourceType | ::String), "ShareResourceType", converter: AWS::WellArchitected::Converters::ShareResourceType

    member workload_id : ::String, "WorkloadId"

    member lens_alias : ::String, "LensAlias"

    # The ARN for the lens.
    member lens_arn : ::String, "LensArn"

    # The profile ARN.
    member profile_arn : ::String, "ProfileArn"

    # The review template ARN.
    member template_arn : ::String, "TemplateArn"

    define_shape_methods
  end

  # Share invitation action taken by contributor.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::ShareInvitationAction, ShareInvitationAction,
    {Accept, "ACCEPT", ""},
    {Reject, "REJECT", ""},
  )

  # A share invitation summary return object.
  class ShareInvitationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID assigned to the share invitation.
    member share_invitation_id : ::String, "ShareInvitationId"

    member shared_by : ::String, "SharedBy"

    member shared_with : ::String, "SharedWith"

    member permission_type : (AWS::WellArchitected::PermissionType | ::String), "PermissionType", converter: AWS::WellArchitected::Converters::PermissionType

    # The resource type of the share invitation.
    member share_resource_type : (AWS::WellArchitected::ShareResourceType | ::String), "ShareResourceType", converter: AWS::WellArchitected::Converters::ShareResourceType

    member workload_name : ::String, "WorkloadName"

    member workload_id : ::String, "WorkloadId"

    member lens_name : ::String, "LensName"

    # The ARN for the lens.
    member lens_arn : ::String, "LensArn"

    # The profile name.
    member profile_name : ::String, "ProfileName"

    # The profile ARN.
    member profile_arn : ::String, "ProfileArn"

    # The name of the review template.
    member template_name : ::String, "TemplateName"

    # The review template ARN.
    member template_arn : ::String, "TemplateArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::ShareResourceType, ShareResourceType,
    {Workload, "WORKLOAD", ""},
    {Lens, "LENS", ""},
    {Profile, "PROFILE", ""},
    {Template, "TEMPLATE", ""},
  )

  # The status of the share request.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::ShareStatus, ShareStatus,
    {Accepted, "ACCEPTED", ""},
    {Rejected, "REJECTED", ""},
    {Pending, "PENDING", ""},
    {Revoked, "REVOKED", ""},
    {Expired, "EXPIRED", ""},
    {Associating, "ASSOCIATING", ""},
    {Associated, "ASSOCIATED", ""},
    {Failed, "FAILED", ""},
  )

  class StartAgentRecommendationGenerationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the optimization profile to use for
    # generating recommendations.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    # **Required.**
    # The types of recommendations to generate. You can specify up to two
    # types in a single request. Currently, only `ARCHITECTURE` is supported
    # for this operation.
    member types : ::Array((AWS::WellArchitected::RecommendationType | ::String)), "types", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::RecommendationType), required: true

    # An optional name for this generation that identifies the architecture
    # review in the console and in `ListAgentRecommendationGenerations`
    # results. Applies to `ARCHITECTURE` type only. Must be absent for other
    # types.
    member name : ::String, "name"

    # The location of the infrastructure as code (IaC) template to review,
    # and the lenses to review it against. Required for the `ARCHITECTURE`
    # type. Must be absent for other types. Specify a JSON object with the
    # following members:
    #
    # - `s3Uri`: The Amazon S3 URI of the IaC template, .zip archive, or
    #   folder to review.
    # - `s3VersionId`: The version ID of the Amazon S3 object. If you omit
    #   this member, the current version is used.
    # - `lensArns`: The ARNs of the lenses to review against. Only
    #   `arn:aws:wellarchitected::aws:lens/wellarchitected` is supported.
    member additional_context : ::AWS::Document, "additionalContext"

    # Defines which pillars, goals, and items the review covers. Required
    # for the `ARCHITECTURE` type. Must be absent for other types.
    member scope : AWS::WellArchitected::Scope, "scope"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile_arn="
      @profile_arn.inspect(io)
      io << ", types="
      @types.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", additional_context="
      io << "[REDACTED]"
      io << ", scope="
      @scope.inspect(io)
      io << ">"
    end
  end

  class StartAgentRecommendationGenerationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the recommendation generation.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile used for this
    # generation.
    member profile_arn : ::String, "profileArn", required: true

    # **Required.**
    # The current status of the recommendation generation.
    member status : (AWS::WellArchitected::GenerationStatus | ::String), "status", converter: AWS::WellArchitected::Converters::GenerationStatus, required: true

    # **Required.**
    # The identifier of the user or system that started this generation.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the generation was started.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the recommendation generation.
    member name : ::String, "name"

    # The estimated time for the generation to complete.
    member estimated_completion_time : ::Time, "estimatedCompletionTime", converter: AWS::JSON::DateTimeStringConverter

    # The identifier of the user or system that last modified this
    # generation.
    member last_modified_by : ::String, "lastModifiedBy"

    # The timestamp when the generation was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A key-value pair associated with a resource for cost allocation and
  # access control.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key of the tag.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the tag.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_arn : ::String, "WorkloadArn", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadArn"}

    # **Required.**
    # The tags for the resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Summary of a review template share.
  class TemplateShareSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member share_id : ::String, "ShareId"

    member shared_with : ::String, "SharedWith"

    member status : (AWS::WellArchitected::ShareStatus | ::String), "Status", converter: AWS::WellArchitected::Converters::ShareStatus

    # Review template share invitation status message.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    member quota_code : ::String, "QuotaCode"

    member service_code : ::String, "ServiceCode"

    define_shape_methods
  end

  # Request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  # An inclusive time window used by Organizational Report filters. Both
  # bounds are optional, but at least one of from or to must be set when the
  # structure is present.
  class TimeWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Lower bound of the window (inclusive). Absent means no lower bound.
    member from : ::Time, "from", converter: AWS::JSON::DateTimeStringConverter

    # Upper bound of the window (inclusive). Absent means no upper bound.
    member to : ::Time, "to", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A negative trade-off from acting on the recommendation.
  class TradeOff
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The pillar that could be negatively impacted.
    member pillar : (AWS::WellArchitected::Pillar | ::String), "pillar", converter: AWS::WellArchitected::Converters::Pillar, required: true

    # **Required.**
    # A short phrase describing what is lost or degraded.
    member title : ::String, "title", required: true

    # **Required.**
    # A description of the specific risk and the condition that triggers it.
    member description : ::String, "description", required: true

    # **Required.**
    # The risk rating for the trade-off.
    member risk : (AWS::WellArchitected::RiskRating | ::String), "risk", converter: AWS::WellArchitected::Converters::RiskRating, required: true

    # **Required.**
    # A specific action to mitigate the trade-off and when to take it.
    member mitigation : ::String, "mitigation", required: true

    # An optional explanation providing additional context for the risk
    # rating.
    member risk_explanation : ::String, "riskExplanation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::TrustedAdvisorIntegrationStatus, TrustedAdvisorIntegrationStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_arn : ::String, "WorkloadArn", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadArn"}

    # **Required.**
    # A list of tag keys. Existing tags of the resource whose keys are
    # members of this list are removed from the resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAgentContextRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile containing the context.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    # **Required.**
    # The unique identifier of the context to update.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The updated title of the context.
    member title : ::String, "title"

    # The updated typed content of the context. The structure contains
    # application-specific fields such as account IDs, Regions, services,
    # and resource types.
    member content : AWS::WellArchitected::ContextContent, "content"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", profile_arn="
      @profile_arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAgentContextResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated context summary.
    member context : AWS::WellArchitected::ContextSummary, "context", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAgentGoalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile containing the goal to
    # update.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    # **Required.**
    # The unique identifier of the goal to update.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The updated pillars for the goal. Pillars define the optimization
    # focus areas such as cost, performance, resilience, and operational
    # excellence.
    member pillars : ::Array((AWS::WellArchitected::Pillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::Pillar)

    # The updated title for the goal. Maximum length of 1000 characters.
    member title : ::String, "title"

    # A description of the goal.
    member description : ::String, "description"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", profile_arn="
      @profile_arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", pillars="
      @pillars.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAgentGoalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated goal summary.
    member goal : AWS::WellArchitected::GoalSummary, "goal", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " goal="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAgentOrganizationalProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the organizational profile to
    # update.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    # The updated display name of the organizational profile. Omit this
    # field to keep the current display name. A display name is required, so
    # it cannot be cleared.
    member display_name : ::String, "displayName"

    # The updated description of the organizational profile. Omit this field
    # to keep the current description, or supply an empty string to clear
    # it; a cleared description is read back as absent rather than as an
    # empty string.
    member description : ::String, "description"

    # The updated business overview for the organizational profile. Omit
    # this field to keep the current business overview, or supply an empty
    # string to clear it; a cleared business overview is read back as absent
    # rather than as an empty string.
    member business_overview : ::String, "businessOverview"

    # The updated Amazon Web Services Well-Architected Framework pillars for
    # the organizational profile. Omit this field to keep the current
    # pillars. A profile must target at least one pillar, so an empty list
    # is rejected.
    member pillars : ::Array((AWS::WellArchitected::Pillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::Pillar)

    # Indicates whether deletion protection is enabled for the
    # organizational profile.
    member deletion_protection : ::Bool, "deletionProtection"

    # The organizational monitoring boundary. Contains organizational unit
    # or root entries and individual account entries that define the scope
    # for the profile. Omit this field to keep the current boundary, or
    # supply this structure with both its `organizationalUnits` and
    # `accounts` lists empty to remove every monitored organizational unit
    # and account. The field remains set either way — an emptied boundary
    # is read back as a structure with two empty lists, not as an absent
    # field.
    member organizational_aggregation_configuration : AWS::WellArchitected::OrganizationalAggregationConfiguration, "organizationalAggregationConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", profile_arn="
      @profile_arn.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", business_overview="
      io << "[REDACTED]"
      io << ", pillars="
      @pillars.inspect(io)
      io << ", deletion_protection="
      @deletion_protection.inspect(io)
      io << ", organizational_aggregation_configuration="
      @organizational_aggregation_configuration.inspect(io)
      io << ">"
    end
  end

  class UpdateAgentOrganizationalProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system name of the updated organizational profile.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Web Services Well-Architected Framework pillars associated
    # with the updated organizational profile.
    member pillars : ::Array((AWS::WellArchitected::Pillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::Pillar), required: true

    # **Required.**
    # The identifier of the Amazon Web Services Organization this profile
    # belongs to.
    member organization_id : ::String, "organizationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated organizational profile.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The identifier of the user or system that created this organizational
    # profile.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the organizational profile was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The display name of the updated organizational profile.
    member display_name : ::String, "displayName"

    # A description of the updated organizational profile.
    member description : ::String, "description"

    # The business overview of the updated organizational profile.
    member business_overview : ::String, "businessOverview"

    # Indicates whether deletion protection is enabled.
    member deletion_protection : ::Bool, "deletionProtection", default: true

    # The organizational monitoring boundary for the updated profile.
    member organizational_aggregation_configuration : AWS::WellArchitected::OrganizationalAggregationConfiguration, "organizationalAggregationConfiguration"

    # Indicates whether the profile is valid for scheduled recommendation
    # generation.
    member eligible_for_scheduled_generation : ::Bool, "eligibleForScheduledGeneration"

    # Indicates whether the profile is valid for manual architecture
    # generation.
    member eligible_for_architecture_generation : ::Bool, "eligibleForArchitectureGeneration"

    # A map of field paths to error messages for invalid or missing input
    # fields.
    member field_errors : ::Hash(::String, ::String), "fieldErrors"

    # The identifier of the user or system that last modified this
    # organizational profile.
    member last_modified_by : ::String, "lastModifiedBy"

    # The timestamp when the organizational profile was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", pillars="
      @pillars.inspect(io)
      io << ", organization_id="
      @organization_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", business_overview="
      io << "[REDACTED]"
      io << ", deletion_protection="
      @deletion_protection.inspect(io)
      io << ", organizational_aggregation_configuration="
      @organizational_aggregation_configuration.inspect(io)
      io << ", eligible_for_scheduled_generation="
      @eligible_for_scheduled_generation.inspect(io)
      io << ", eligible_for_architecture_generation="
      @eligible_for_architecture_generation.inspect(io)
      io << ", field_errors="
      @field_errors.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ">"
    end
  end

  class UpdateAgentProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the profile to update.
    member profile_arn : ::String, "profileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "profileArn"}

    # The updated display name of the profile. Omit this field to keep the
    # current display name. A display name is required, so it cannot be
    # cleared.
    member display_name : ::String, "displayName"

    # The updated description of the profile. Omit this field to keep the
    # current description, or supply an empty string to clear it; a cleared
    # description is read back as absent rather than as an empty string.
    member description : ::String, "description"

    # The updated ARN of the IAM execution role. Omit this field to keep the
    # current execution role.
    member execution_role_arn : ::String, "executionRoleArn"

    # The updated aggregation configuration, as a list of per-account
    # entries. Omit this field to keep the current entries, or supply an
    # empty list to remove them all. The field remains set either way — an
    # emptied configuration is read back as an empty list, not as an absent
    # field.
    member aggregation_configuration : ::Array(AWS::WellArchitected::AggregationConfiguration), "aggregationConfiguration"

    # The updated business overview for the profile. Omit this field to keep
    # the current business overview, or supply an empty string to clear it;
    # a cleared business overview is read back as absent rather than as an
    # empty string.
    member business_overview : ::String, "businessOverview"

    # The updated Amazon Web Services Well-Architected Framework pillars for
    # the profile. Omit this field to keep the current pillars. A profile
    # must target at least one pillar, so an empty list is rejected.
    member pillars : ::Array((AWS::WellArchitected::Pillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::Pillar)

    # Indicates whether deletion protection is enabled for the profile.
    member deletion_protection : ::Bool, "deletionProtection"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", profile_arn="
      @profile_arn.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", aggregation_configuration="
      @aggregation_configuration.inspect(io)
      io << ", business_overview="
      io << "[REDACTED]"
      io << ", pillars="
      @pillars.inspect(io)
      io << ", deletion_protection="
      @deletion_protection.inspect(io)
      io << ">"
    end
  end

  class UpdateAgentProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system name of the updated profile.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Web Services Well-Architected Framework pillars associated
    # with the updated profile.
    member pillars : ::Array((AWS::WellArchitected::Pillar | ::String)), "pillars", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::Pillar), required: true

    # **Required.**
    # The ARN of the IAM execution role.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # **Required.**
    # The aggregation configuration.
    member aggregation_configuration : ::Array(AWS::WellArchitected::AggregationConfiguration), "aggregationConfiguration", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated profile.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The identifier of the user or system that created this profile.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The timestamp when the profile was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The display name of the updated profile.
    member display_name : ::String, "displayName"

    # A description of the updated profile.
    member description : ::String, "description"

    # The business overview of the updated profile.
    member business_overview : ::String, "businessOverview"

    # Indicates whether deletion protection is enabled.
    member deletion_protection : ::Bool, "deletionProtection", default: true

    # Indicates whether the profile is valid for scheduled recommendation
    # generation.
    member eligible_for_scheduled_generation : ::Bool, "eligibleForScheduledGeneration"

    # Indicates whether the profile is valid for manual architecture
    # generation.
    member eligible_for_architecture_generation : ::Bool, "eligibleForArchitectureGeneration"

    # A map of field paths to error messages for invalid or missing input
    # fields.
    member field_errors : ::Hash(::String, ::String), "fieldErrors"

    # The identifier of the user or system that last modified this profile.
    member last_modified_by : ::String, "lastModifiedBy"

    # The timestamp when the profile was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", pillars="
      @pillars.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", aggregation_configuration="
      @aggregation_configuration.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", business_overview="
      io << "[REDACTED]"
      io << ", deletion_protection="
      @deletion_protection.inspect(io)
      io << ", eligible_for_scheduled_generation="
      @eligible_for_scheduled_generation.inspect(io)
      io << ", eligible_for_architecture_generation="
      @eligible_for_architecture_generation.inspect(io)
      io << ", field_errors="
      @field_errors.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ">"
    end
  end

  class UpdateAgentRecommendationStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the recommendation to update.
    member recommendation_arn : ::String, "recommendationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "recommendationArn"}

    # **Required.**
    # The new status to assign to the recommendation.
    member status : (AWS::WellArchitected::RecommendationStatus | ::String), "status", converter: AWS::WellArchitected::Converters::RecommendationStatus, required: true

    # A free-text reason explaining this status update.
    member update_reason : ::String, "updateReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommendation_arn="
      @recommendation_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", update_reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAgentRecommendationStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input to update answer.
  class UpdateAnswerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    # **Required.**
    member question_id : ::String, "QuestionId", ignore_serialize: true, required: true, http: {location: :label, wire: "QuestionId"}

    member selected_choices : ::Array(::String), "SelectedChoices"

    # A list of choices to update on a question in your workload. The String
    # key corresponds to the choice ID to be updated.
    member choice_updates : ::Hash(::String, AWS::WellArchitected::ChoiceUpdate), "ChoiceUpdates"

    member notes : ::String, "Notes"

    member is_applicable : ::Bool, "IsApplicable"

    # The reason why a question is not applicable to your workload.
    member reason : (AWS::WellArchitected::AnswerReason | ::String), "Reason", converter: AWS::WellArchitected::Converters::AnswerReason

    define_shape_methods
  end

  # Output of a update answer call.
  class UpdateAnswerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_id : ::String, "WorkloadId"

    member lens_alias : ::String, "LensAlias"

    # The ARN for the lens.
    member lens_arn : ::String, "LensArn"

    member answer : AWS::WellArchitected::Answer, "Answer"

    define_shape_methods
  end

  class UpdateGlobalSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status of organization sharing settings.
    member organization_sharing_status : (AWS::WellArchitected::OrganizationSharingStatus | ::String), "OrganizationSharingStatus", converter: AWS::WellArchitected::Converters::OrganizationSharingStatus

    # The status of discovery support settings.
    member discovery_integration_status : (AWS::WellArchitected::DiscoveryIntegrationStatus | ::String), "DiscoveryIntegrationStatus", converter: AWS::WellArchitected::Converters::DiscoveryIntegrationStatus

    # The status of Jira integration settings.
    member jira_configuration : AWS::WellArchitected::AccountJiraConfigurationInput, "JiraConfiguration"

    define_shape_methods
  end

  class UpdateIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    member client_request_token : ::String, "ClientRequestToken", required: true

    # **Required.**
    # Which integrated service to update.
    member integrating_service : (AWS::WellArchitected::IntegratingService | ::String), "IntegratingService", converter: AWS::WellArchitected::Converters::IntegratingService, required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Input for update lens review.
  class UpdateLensReviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    member lens_notes : ::String, "LensNotes"

    member pillar_notes : ::Hash(::String, ::String), "PillarNotes"

    # Configuration of the Jira integration.
    member jira_configuration : AWS::WellArchitected::JiraSelectedQuestionConfiguration, "JiraConfiguration"

    define_shape_methods
  end

  # Output of a update lens review call.
  class UpdateLensReviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_id : ::String, "WorkloadId"

    member lens_review : AWS::WellArchitected::LensReview, "LensReview"

    define_shape_methods
  end

  class UpdateProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The profile ARN.
    member profile_arn : ::String, "ProfileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileArn"}

    # The profile description.
    member profile_description : ::String, "ProfileDescription"

    # Profile questions.
    member profile_questions : ::Array(AWS::WellArchitected::ProfileQuestionUpdate), "ProfileQuestions"

    define_shape_methods
  end

  class UpdateProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The profile.
    member profile : AWS::WellArchitected::Profile, "Profile"

    define_shape_methods
  end

  class UpdateReviewTemplateAnswerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The review template ARN.
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    # **Required.**
    member question_id : ::String, "QuestionId", ignore_serialize: true, required: true, http: {location: :label, wire: "QuestionId"}

    member selected_choices : ::Array(::String), "SelectedChoices"

    # A list of choices to be updated.
    member choice_updates : ::Hash(::String, AWS::WellArchitected::ChoiceUpdate), "ChoiceUpdates"

    member notes : ::String, "Notes"

    member is_applicable : ::Bool, "IsApplicable"

    # The update reason.
    member reason : (AWS::WellArchitected::AnswerReason | ::String), "Reason", converter: AWS::WellArchitected::Converters::AnswerReason

    define_shape_methods
  end

  class UpdateReviewTemplateAnswerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The review template ARN.
    member template_arn : ::String, "TemplateArn"

    member lens_alias : ::String, "LensAlias"

    # An answer of the question.
    member answer : AWS::WellArchitected::ReviewTemplateAnswer, "Answer"

    define_shape_methods
  end

  class UpdateReviewTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The review template ARN.
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    # The review template name.
    member template_name : ::String, "TemplateName"

    # The review template description.
    member description : ::String, "Description"

    member notes : ::String, "Notes"

    # A list of lens aliases or ARNs to apply to the review template.
    member lenses_to_associate : ::Array(::String), "LensesToAssociate"

    # A list of lens aliases or ARNs to unapply to the review template. The
    # `wellarchitected` lens cannot be unapplied.
    member lenses_to_disassociate : ::Array(::String), "LensesToDisassociate"

    define_shape_methods
  end

  class UpdateReviewTemplateLensReviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The review template ARN.
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    member lens_notes : ::String, "LensNotes"

    member pillar_notes : ::Hash(::String, ::String), "PillarNotes"

    define_shape_methods
  end

  class UpdateReviewTemplateLensReviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The review template ARN.
    member template_arn : ::String, "TemplateArn"

    # A lens review of a question.
    member lens_review : AWS::WellArchitected::ReviewTemplateLensReview, "LensReview"

    define_shape_methods
  end

  class UpdateReviewTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A review template.
    member review_template : AWS::WellArchitected::ReviewTemplate, "ReviewTemplate"

    define_shape_methods
  end

  # Input for Update Share Invitation
  class UpdateShareInvitationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID assigned to the share invitation.
    member share_invitation_id : ::String, "ShareInvitationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ShareInvitationId"}

    # **Required.**
    member share_invitation_action : (AWS::WellArchitected::ShareInvitationAction | ::String), "ShareInvitationAction", converter: AWS::WellArchitected::Converters::ShareInvitationAction, required: true

    define_shape_methods
  end

  class UpdateShareInvitationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated workload or custom lens share invitation.
    member share_invitation : AWS::WellArchitected::ShareInvitation, "ShareInvitation"

    define_shape_methods
  end

  # Input to update a workload.
  class UpdateWorkloadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    member workload_name : ::String, "WorkloadName"

    member description : ::String, "Description"

    member environment : (AWS::WellArchitected::WorkloadEnvironment | ::String), "Environment", converter: AWS::WellArchitected::Converters::WorkloadEnvironment

    member account_ids : ::Array(::String), "AccountIds"

    member aws_regions : ::Array(::String), "AwsRegions"

    member non_aws_regions : ::Array(::String), "NonAwsRegions"

    member pillar_priorities : ::Array(::String), "PillarPriorities"

    member architectural_design : ::String, "ArchitecturalDesign"

    member review_owner : ::String, "ReviewOwner"

    # Flag indicating whether the workload owner has acknowledged that the
    # *Review owner* field is required.
    #
    # If a **Review owner** is not added to the workload within 60 days of
    # acknowledgement, access to the workload is restricted until an owner
    # is added.
    member is_review_owner_update_acknowledged : ::Bool, "IsReviewOwnerUpdateAcknowledged"

    member industry_type : ::String, "IndustryType"

    member industry : ::String, "Industry"

    member notes : ::String, "Notes"

    member improvement_status : (AWS::WellArchitected::WorkloadImprovementStatus | ::String), "ImprovementStatus", converter: AWS::WellArchitected::Converters::WorkloadImprovementStatus

    # Well-Architected discovery configuration settings to associate to the
    # workload.
    member discovery_config : AWS::WellArchitected::WorkloadDiscoveryConfig, "DiscoveryConfig"

    # List of AppRegistry application ARNs to associate to the workload.
    member applications : ::Array(::String), "Applications"

    # Configuration of the Jira integration.
    member jira_configuration : AWS::WellArchitected::WorkloadJiraConfigurationInput, "JiraConfiguration"

    define_shape_methods
  end

  # Output of an update workload call.
  class UpdateWorkloadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload : AWS::WellArchitected::Workload, "Workload"

    define_shape_methods
  end

  # Input for Update Workload Share
  class UpdateWorkloadShareRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member share_id : ::String, "ShareId", ignore_serialize: true, required: true, http: {location: :label, wire: "ShareId"}

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    member permission_type : (AWS::WellArchitected::PermissionType | ::String), "PermissionType", converter: AWS::WellArchitected::Converters::PermissionType, required: true

    define_shape_methods
  end

  # Input for Update Workload Share
  class UpdateWorkloadShareResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_id : ::String, "WorkloadId"

    member workload_share : AWS::WellArchitected::WorkloadShare, "WorkloadShare"

    define_shape_methods
  end

  class UpgradeLensReviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    # **Required.**
    member milestone_name : ::String, "MilestoneName", required: true

    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods
  end

  class UpgradeProfileVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member workload_id : ::String, "WorkloadId", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkloadId"}

    # **Required.**
    # The profile ARN.
    member profile_arn : ::String, "ProfileArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileArn"}

    member milestone_name : ::String, "MilestoneName"

    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpgradeReviewTemplateLensReviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the review template.
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    # **Required.**
    member lens_alias : ::String, "LensAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "LensAlias"}

    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    member reason : (AWS::WellArchitected::ValidationExceptionReason | ::String), "Reason", converter: AWS::WellArchitected::Converters::ValidationExceptionReason

    member fields : ::Array(AWS::WellArchitected::ValidationExceptionField), "Fields"

    define_shape_methods
  end

  # The user input is not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # Stores information about a field passed inside a request that resulted
  # in an exception.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member name : ::String, "Name", required: true

    # **Required.**
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  # The reason why the request failed validation.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UNKNOWN_OPERATION", ""},
    {CannotParse, "CANNOT_PARSE", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {Other, "OTHER", ""},
  )

  # The differences between the base and latest versions of the lens.
  class VersionDifferences
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The differences between the base and latest versions of the lens.
    member pillar_differences : ::Array(AWS::WellArchitected::PillarDifference), "PillarDifferences"

    define_shape_methods
  end

  # A workload return object.
  class Workload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_id : ::String, "WorkloadId"

    member workload_arn : ::String, "WorkloadArn"

    member workload_name : ::String, "WorkloadName"

    member description : ::String, "Description"

    member environment : (AWS::WellArchitected::WorkloadEnvironment | ::String), "Environment", converter: AWS::WellArchitected::Converters::WorkloadEnvironment

    # The date and time when the workload was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    member account_ids : ::Array(::String), "AccountIds"

    member aws_regions : ::Array(::String), "AwsRegions"

    member non_aws_regions : ::Array(::String), "NonAwsRegions"

    member architectural_design : ::String, "ArchitecturalDesign"

    member review_owner : ::String, "ReviewOwner"

    # The review restriction date for the workload.
    member review_restriction_date : ::Time, "ReviewRestrictionDate", converter: AWS::JSON::EpochSecondsConverter

    # Flag indicating whether the workload owner has acknowledged that the
    # *Review owner* field is required.
    #
    # If a **Review owner** is not added to the workload within 60 days of
    # acknowledgement, access to the workload is restricted until an owner
    # is added.
    member is_review_owner_update_acknowledged : ::Bool, "IsReviewOwnerUpdateAcknowledged"

    member industry_type : ::String, "IndustryType"

    member industry : ::String, "Industry"

    member notes : ::String, "Notes"

    member improvement_status : (AWS::WellArchitected::WorkloadImprovementStatus | ::String), "ImprovementStatus", converter: AWS::WellArchitected::Converters::WorkloadImprovementStatus

    member risk_counts : ::Hash((AWS::WellArchitected::Risk | ::String), ::Int32), "RiskCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WellArchitected::Risk, AWS::JSON::IdentityConverter(::Int32))

    member pillar_priorities : ::Array(::String), "PillarPriorities"

    member lenses : ::Array(::String), "Lenses"

    member owner : ::String, "Owner"

    # The ID assigned to the share invitation.
    member share_invitation_id : ::String, "ShareInvitationId"

    # The tags associated with the workload.
    member tags : ::Hash(::String, ::String), "Tags"

    # Discovery configuration associated to the workload.
    member discovery_config : AWS::WellArchitected::WorkloadDiscoveryConfig, "DiscoveryConfig"

    # List of AppRegistry application ARNs associated to the workload.
    member applications : ::Array(::String), "Applications"

    # Profile associated with a workload.
    member profiles : ::Array(AWS::WellArchitected::WorkloadProfile), "Profiles"

    member prioritized_risk_counts : ::Hash((AWS::WellArchitected::Risk | ::String), ::Int32), "PrioritizedRiskCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WellArchitected::Risk, AWS::JSON::IdentityConverter(::Int32))

    # Jira configuration for a specific workload.
    member jira_configuration : AWS::WellArchitected::WorkloadJiraConfigurationOutput, "JiraConfiguration"

    define_shape_methods
  end

  # Discovery configuration associated to the workload.
  class WorkloadDiscoveryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Discovery integration status in respect to Trusted Advisor for the
    # workload.
    member trusted_advisor_integration_status : (AWS::WellArchitected::TrustedAdvisorIntegrationStatus | ::String), "TrustedAdvisorIntegrationStatus", converter: AWS::WellArchitected::Converters::TrustedAdvisorIntegrationStatus

    # The mode to use for identifying resources associated with the
    # workload.
    #
    # You can specify `WORKLOAD_METADATA`, `APP_REGISTRY`, or both.
    member workload_resource_definition : ::Array((AWS::WellArchitected::DefinitionType | ::String)), "WorkloadResourceDefinition", converter: ::JSON::ArrayConverter(AWS::WellArchitected::Converters::DefinitionType)

    define_shape_methods
  end

  # The environment for the workload.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::WorkloadEnvironment, WorkloadEnvironment,
    {Production, "PRODUCTION", ""},
    {Preproduction, "PREPRODUCTION", ""},
  )

  # The improvement status for a workload.
  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::WorkloadImprovementStatus, WorkloadImprovementStatus,
    {NotApplicable, "NOT_APPLICABLE", ""},
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Complete, "COMPLETE", ""},
    {RiskAcknowledged, "RISK_ACKNOWLEDGED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WellArchitected::WorkloadIssueManagementStatus, WorkloadIssueManagementStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {Inherit, "INHERIT", ""},
  )

  # Workload-level: Input for the Jira configuration.
  class WorkloadJiraConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Workload-level: Jira issue management status.
    member issue_management_status : (AWS::WellArchitected::WorkloadIssueManagementStatus | ::String), "IssueManagementStatus", converter: AWS::WellArchitected::Converters::WorkloadIssueManagementStatus

    # Workload-level: Jira issue management type.
    member issue_management_type : (AWS::WellArchitected::IssueManagementType | ::String), "IssueManagementType", converter: AWS::WellArchitected::Converters::IssueManagementType

    # Workload-level: Jira project key to sync workloads to.
    member jira_project_key : ::String, "JiraProjectKey"

    define_shape_methods
  end

  # Workload-level: Output configuration of the Jira integration.
  class WorkloadJiraConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Workload-level: Jira issue management status.
    member issue_management_status : (AWS::WellArchitected::WorkloadIssueManagementStatus | ::String), "IssueManagementStatus", converter: AWS::WellArchitected::Converters::WorkloadIssueManagementStatus

    # Workload-level: Jira issue management type.
    member issue_management_type : (AWS::WellArchitected::IssueManagementType | ::String), "IssueManagementType", converter: AWS::WellArchitected::Converters::IssueManagementType

    # Workload-level: Jira project key to sync workloads to.
    member jira_project_key : ::String, "JiraProjectKey"

    # Workload-level: Status message on configuration of the Jira
    # integration.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  # The profile associated with a workload.
  class WorkloadProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The profile ARN.
    member profile_arn : ::String, "ProfileArn"

    # The profile version.
    member profile_version : ::String, "ProfileVersion"

    define_shape_methods
  end

  # A workload share return object.
  class WorkloadShare
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member share_id : ::String, "ShareId"

    member shared_by : ::String, "SharedBy"

    member shared_with : ::String, "SharedWith"

    member permission_type : (AWS::WellArchitected::PermissionType | ::String), "PermissionType", converter: AWS::WellArchitected::Converters::PermissionType

    member status : (AWS::WellArchitected::ShareStatus | ::String), "Status", converter: AWS::WellArchitected::Converters::ShareStatus

    member workload_name : ::String, "WorkloadName"

    member workload_id : ::String, "WorkloadId"

    define_shape_methods
  end

  # A workload share summary return object.
  class WorkloadShareSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member share_id : ::String, "ShareId"

    member shared_with : ::String, "SharedWith"

    member permission_type : (AWS::WellArchitected::PermissionType | ::String), "PermissionType", converter: AWS::WellArchitected::Converters::PermissionType

    member status : (AWS::WellArchitected::ShareStatus | ::String), "Status", converter: AWS::WellArchitected::Converters::ShareStatus

    # Optional message to compliment the Status field.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  # A workload summary return object.
  class WorkloadSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member workload_id : ::String, "WorkloadId"

    member workload_arn : ::String, "WorkloadArn"

    member workload_name : ::String, "WorkloadName"

    member owner : ::String, "Owner"

    # The date and time when the workload was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    member lenses : ::Array(::String), "Lenses"

    member risk_counts : ::Hash((AWS::WellArchitected::Risk | ::String), ::Int32), "RiskCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WellArchitected::Risk, AWS::JSON::IdentityConverter(::Int32))

    member improvement_status : (AWS::WellArchitected::WorkloadImprovementStatus | ::String), "ImprovementStatus", converter: AWS::WellArchitected::Converters::WorkloadImprovementStatus

    # Profile associated with a workload.
    member profiles : ::Array(AWS::WellArchitected::WorkloadProfile), "Profiles"

    member prioritized_risk_counts : ::Hash((AWS::WellArchitected::Risk | ::String), ::Int32), "PrioritizedRiskCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WellArchitected::Risk, AWS::JSON::IdentityConverter(::Int32))

    define_shape_methods
  end
end
