require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ResilienceHub
  # Indicates the grouping recommendation you have accepted to include in
  # your application.
  class AcceptGroupingRecommendationEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates the identifier of the grouping recommendation.
    member grouping_recommendation_id : ::String, "groupingRecommendationId", required: true

    define_shape_methods
  end

  class AcceptResourceGroupingRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # List of resource grouping recommendations you want to include in your
    # application.
    member entries : ::Array(AWS::ResilienceHub::AcceptGroupingRecommendationEntry), "entries", required: true

    define_shape_methods
  end

  class AcceptResourceGroupingRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # List of resource grouping recommendations that could not be included
    # in your application.
    member failed_entries : ::Array(AWS::ResilienceHub::FailedGroupingRecommendationEntry), "failedEntries", required: true

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have permissions to perform the requested operation. The user
  # or role that is making the request must have at least one IAM
  # permissions policy attached that grants the required permissions.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  class AddDraftAppVersionResourceMappingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Mappings used to map logical resources from the template to physical
    # resources. You can use the mapping type `CFN_STACK` if the application
    # template uses a logical stack name. Or you can map individual
    # resources by using the mapping type `RESOURCE`. We recommend using the
    # mapping type `CFN_STACK` if the application is backed by a
    # CloudFormation stack.
    member resource_mappings : ::Array(AWS::ResilienceHub::ResourceMapping), "resourceMappings", required: true

    define_shape_methods
  end

  class AddDraftAppVersionResourceMappingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The version of the application.
    member app_version : ::String, "appVersion", required: true

    # **Required.**
    # List of sources that are used to map a logical resource from the
    # template to a physical resource. You can use sources such as
    # CloudFormation, Terraform state files, AppRegistry applications, or
    # Amazon EKS.
    member resource_mappings : ::Array(AWS::ResilienceHub::ResourceMapping), "resourceMappings", required: true

    define_shape_methods
  end

  # Indicates the Amazon CloudWatch alarm detected while running an
  # assessment.
  class Alarm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the Amazon CloudWatch alarm.
    member alarm_arn : ::String, "alarmArn"

    # Indicates the source of the Amazon CloudWatch alarm. That is, it
    # indicates if the alarm was created using Resilience Hub recommendation
    # (`AwsResilienceHub`), or if you had created the alarm in Amazon
    # CloudWatch (`Customer`).
    member source : ::String, "source"

    define_shape_methods
  end

  # Defines a recommendation for a CloudWatch alarm.
  class AlarmRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Identifier of the alarm recommendation.
    member recommendation_id : ::String, "recommendationId", required: true

    # **Required.**
    # Reference identifier of the alarm recommendation.
    member reference_id : ::String, "referenceId", required: true

    # **Required.**
    # Name of the alarm recommendation.
    member name : ::String, "name", required: true

    # **Required.**
    # Type of alarm recommendation.
    member type_ : (AWS::ResilienceHub::AlarmType | ::String), "type", converter: AWS::ResilienceHub::Converters::AlarmType, required: true

    # Description of the alarm recommendation.
    member description : ::String, "description"

    # **Deprecated.** An alarm recommendation can be attached to multiple
    # Application Components, hence this property will be replaced by the
    # new property 'appComponentNames'.
    #
    # Application Component name for the CloudWatch alarm recommendation.
    # This name is saved as the first item in the `appComponentNames` list.
    member app_component_name : ::String, "appComponentName"

    # List of CloudWatch alarm recommendations.
    member items : ::Array(AWS::ResilienceHub::RecommendationItem), "items"

    # The prerequisite for the alarm recommendation.
    member prerequisite : ::String, "prerequisite"

    # List of Application Component names for the CloudWatch alarm
    # recommendation.
    member app_component_names : ::Array(::String), "appComponentNames"

    # Status of the recommended Amazon CloudWatch alarm.
    member recommendation_status : (AWS::ResilienceHub::RecommendationStatus | ::String), "recommendationStatus", converter: AWS::ResilienceHub::Converters::RecommendationStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::AlarmType, AlarmType,
    {Metric, "Metric", ""},
    {Composite, "Composite", ""},
    {Canary, "Canary", ""},
    {Logs, "Logs", ""},
    {Event, "Event", ""},
  )

  # Defines an Resilience Hub application.
  class App
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Name for the application.
    member name : ::String, "name", required: true

    # **Required.**
    # Date and time when the application was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Optional description for an application.
    member description : ::String, "description"

    # Amazon Resource Name (ARN) of the resiliency policy. The format for
    # this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:resiliency-policy/`policy-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member policy_arn : ::String, "policyArn"

    # Status of the application.
    member status : (AWS::ResilienceHub::AppStatusType | ::String), "status", converter: AWS::ResilienceHub::Converters::AppStatusType

    # Current status of compliance for the resiliency policy.
    member compliance_status : (AWS::ResilienceHub::AppComplianceStatusType | ::String), "complianceStatus", converter: AWS::ResilienceHub::Converters::AppComplianceStatusType

    # Date and time the most recent compliance evaluation.
    member last_app_compliance_evaluation_time : ::Time, "lastAppComplianceEvaluationTime", converter: AWS::JSON::EpochSecondsConverter

    # Current resiliency score for the application.
    member resiliency_score : ::Float64, "resiliencyScore", default: 0.0, converter: AWS::JSON::Float64Converter

    # Date and time the most recent resiliency score evaluation.
    member last_resiliency_score_evaluation_time : ::Time, "lastResiliencyScoreEvaluationTime", converter: AWS::JSON::EpochSecondsConverter

    # Tags assigned to the resource. A tag is a label that you assign to an
    # Amazon Web Services resource. Each tag consists of a key/value pair.
    member tags : ::Hash(::String, ::String), "tags"

    # Assessment execution schedule with 'Daily' or 'Disabled' values.
    member assessment_schedule : (AWS::ResilienceHub::AppAssessmentScheduleType | ::String), "assessmentSchedule", converter: AWS::ResilienceHub::Converters::AppAssessmentScheduleType

    # Defines the roles and credentials that Resilience Hub would use while
    # creating the application, importing its resources, and running an
    # assessment.
    member permission_model : AWS::ResilienceHub::PermissionModel, "permissionModel"

    # The list of events you would like to subscribe and get notification
    # for. Currently, Resilience Hub supports notifications only for **Drift
    # detected** and **Scheduled assessment failure** events.
    member event_subscriptions : ::Array(AWS::ResilienceHub::EventSubscription), "eventSubscriptions"

    # Indicates if compliance drifts (deviations) were detected while
    # running an assessment for your application.
    member drift_status : (AWS::ResilienceHub::AppDriftStatusType | ::String), "driftStatus", converter: AWS::ResilienceHub::Converters::AppDriftStatusType

    # Indicates the last time that a drift was evaluated.
    member last_drift_evaluation_time : ::Time, "lastDriftEvaluationTime", converter: AWS::JSON::EpochSecondsConverter

    # Recovery Time Objective (RTO) in seconds.
    member rto_in_secs : ::Int32, "rtoInSecs"

    # Recovery Point Objective (RPO) in seconds.
    member rpo_in_secs : ::Int32, "rpoInSecs"

    # Amazon Resource Name (ARN) of Resource Groups group that is integrated
    # with an AppRegistry application. For more information about ARNs, see
    # [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member aws_application_arn : ::String, "awsApplicationArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_arn="
      @app_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", policy_arn="
      @policy_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", compliance_status="
      @compliance_status.inspect(io)
      io << ", last_app_compliance_evaluation_time="
      @last_app_compliance_evaluation_time.inspect(io)
      io << ", resiliency_score="
      @resiliency_score.inspect(io)
      io << ", last_resiliency_score_evaluation_time="
      @last_resiliency_score_evaluation_time.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", assessment_schedule="
      @assessment_schedule.inspect(io)
      io << ", permission_model="
      @permission_model.inspect(io)
      io << ", event_subscriptions="
      @event_subscriptions.inspect(io)
      io << ", drift_status="
      @drift_status.inspect(io)
      io << ", last_drift_evaluation_time="
      @last_drift_evaluation_time.inspect(io)
      io << ", rto_in_secs="
      @rto_in_secs.inspect(io)
      io << ", rpo_in_secs="
      @rpo_in_secs.inspect(io)
      io << ", aws_application_arn="
      @aws_application_arn.inspect(io)
      io << ">"
    end
  end

  # Defines an application assessment.
  class AppAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The entity that invoked the assessment.
    member invoker : (AWS::ResilienceHub::AssessmentInvoker | ::String), "invoker", converter: AWS::ResilienceHub::Converters::AssessmentInvoker, required: true

    # **Required.**
    # Current status of the assessment for the resiliency policy.
    member assessment_status : (AWS::ResilienceHub::AssessmentStatus | ::String), "assessmentStatus", converter: AWS::ResilienceHub::Converters::AssessmentStatus, required: true

    # **Required.**
    # Amazon Resource Name (ARN) of the assessment. The format for this ARN
    # is:
    # arn:`partition`:resiliencehub:`region`:`account`:app-assessment/`app-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member assessment_arn : ::String, "assessmentArn", required: true

    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn"

    # Version of an application.
    member app_version : ::String, "appVersion"

    # Cost for the application.
    member cost : AWS::ResilienceHub::Cost, "cost"

    # Current resiliency score for an application.
    member resiliency_score : AWS::ResilienceHub::ResiliencyScore, "resiliencyScore"

    # Application compliance against the resiliency policy.
    member compliance : ::Hash((AWS::ResilienceHub::DisruptionType | ::String), AWS::ResilienceHub::DisruptionCompliance), "compliance", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ResilienceHub::DisruptionType, AWS::JSON::IdentityConverter(AWS::ResilienceHub::DisruptionCompliance))

    # Current status of the compliance for the resiliency policy.
    member compliance_status : (AWS::ResilienceHub::ComplianceStatus | ::String), "complianceStatus", converter: AWS::ResilienceHub::Converters::ComplianceStatus

    # Starting time for the action.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # End time for the action.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # Error or warning message from the assessment execution
    member message : ::String, "message"

    # Name of the assessment.
    member assessment_name : ::String, "assessmentName"

    # Resiliency policy of an application.
    member policy : AWS::ResilienceHub::ResiliencyPolicy, "policy"

    # Tags assigned to the resource. A tag is a label that you assign to an
    # Amazon Web Services resource. Each tag consists of a key/value pair.
    member tags : ::Hash(::String, ::String), "tags"

    # A resource error object containing a list of errors retrieving an
    # application's resources.
    member resource_errors_details : AWS::ResilienceHub::ResourceErrorsDetails, "resourceErrorsDetails"

    # Version name of the published application.
    member version_name : ::String, "versionName"

    # Indicates if compliance drifts (deviations) were detected while
    # running an assessment for your application.
    member drift_status : (AWS::ResilienceHub::DriftStatus | ::String), "driftStatus", converter: AWS::ResilienceHub::Converters::DriftStatus

    # Indicates the AI-generated summary for the Resilience Hub assessment,
    # providing a concise overview that highlights the top risks and
    # recommendations.
    #
    # **Note:**
    #
    # This property is available only in the US East (N. Virginia) Region.
    member summary : AWS::ResilienceHub::AssessmentSummary, "summary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " invoker="
      @invoker.inspect(io)
      io << ", assessment_status="
      @assessment_status.inspect(io)
      io << ", assessment_arn="
      @assessment_arn.inspect(io)
      io << ", app_arn="
      @app_arn.inspect(io)
      io << ", app_version="
      @app_version.inspect(io)
      io << ", cost="
      @cost.inspect(io)
      io << ", resiliency_score="
      @resiliency_score.inspect(io)
      io << ", compliance="
      @compliance.inspect(io)
      io << ", compliance_status="
      @compliance_status.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", message="
      @message.inspect(io)
      io << ", assessment_name="
      @assessment_name.inspect(io)
      io << ", policy="
      io << "[REDACTED]"
      io << ", tags="
      io << "[REDACTED]"
      io << ", resource_errors_details="
      @resource_errors_details.inspect(io)
      io << ", version_name="
      @version_name.inspect(io)
      io << ", drift_status="
      @drift_status.inspect(io)
      io << ", summary="
      @summary.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::AppAssessmentScheduleType, AppAssessmentScheduleType,
    {Disabled, "Disabled", ""},
    {Daily, "Daily", ""},
  )

  # Defines an application assessment summary.
  class AppAssessmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Current status of the assessment for the resiliency policy.
    member assessment_status : (AWS::ResilienceHub::AssessmentStatus | ::String), "assessmentStatus", converter: AWS::ResilienceHub::Converters::AssessmentStatus, required: true

    # **Required.**
    # Amazon Resource Name (ARN) of the assessment. The format for this ARN
    # is:
    # arn:`partition`:resiliencehub:`region`:`account`:app-assessment/`app-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member assessment_arn : ::String, "assessmentArn", required: true

    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn"

    # Version of an application.
    member app_version : ::String, "appVersion"

    # Entity that invoked the assessment.
    member invoker : (AWS::ResilienceHub::AssessmentInvoker | ::String), "invoker", converter: AWS::ResilienceHub::Converters::AssessmentInvoker

    # Starting time for the action.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # End time for the action.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # Message from the assessment run.
    member message : ::String, "message"

    # Name of the assessment.
    member assessment_name : ::String, "assessmentName"

    # Current status of compliance for the resiliency policy.
    member compliance_status : (AWS::ResilienceHub::ComplianceStatus | ::String), "complianceStatus", converter: AWS::ResilienceHub::Converters::ComplianceStatus

    # Cost for an application.
    member cost : AWS::ResilienceHub::Cost, "cost"

    # Current resiliency score for the application.
    member resiliency_score : ::Float64, "resiliencyScore", default: 0.0, converter: AWS::JSON::Float64Converter

    # Name of an application version.
    member version_name : ::String, "versionName"

    # Indicates if compliance drifts (deviations) were detected while
    # running an assessment for your application.
    member drift_status : (AWS::ResilienceHub::DriftStatus | ::String), "driftStatus", converter: AWS::ResilienceHub::Converters::DriftStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::AppComplianceStatusType, AppComplianceStatusType,
    {PolicyBreached, "PolicyBreached", ""},
    {PolicyMet, "PolicyMet", ""},
    {NotAssessed, "NotAssessed", ""},
    {ChangesDetected, "ChangesDetected", ""},
    {NotApplicable, "NotApplicable", ""},
    {MissingPolicy, "MissingPolicy", ""},
  )

  # Defines an Application Component.
  class AppComponent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the Application Component.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of Application Component.
    member type_ : ::String, "type", required: true

    # Identifier of the Application Component.
    member id : ::String, "id"

    # Additional configuration parameters for an Resilience Hub application.
    # If you want to implement `additionalInfo` through the Resilience Hub
    # console rather than using an API call, see [Configure the application
    # configuration
    # parameters](https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html).
    #
    # **Note:**
    #
    # Currently, this parameter accepts a key-value mapping (in a string
    # format) of only one failover region and one associated account.
    #
    # Key: `"failover-regions"`
    #
    # Value: `"[{"region":"", "accounts":[{"id":""}]}]"`
    member additional_info : ::Hash(::String, ::Array(::String)), "additionalInfo"

    define_shape_methods
  end

  # Defines the compliance of an Application Component against the
  # resiliency policy.
  class AppComponentCompliance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cost for the application.
    member cost : AWS::ResilienceHub::Cost, "cost"

    # Name of the Application Component.
    member app_component_name : ::String, "appComponentName"

    # The compliance of the Application Component against the resiliency
    # policy.
    member compliance : ::Hash((AWS::ResilienceHub::DisruptionType | ::String), AWS::ResilienceHub::DisruptionCompliance), "compliance", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ResilienceHub::DisruptionType, AWS::JSON::IdentityConverter(AWS::ResilienceHub::DisruptionCompliance))

    # The compliance message.
    member message : ::String, "message"

    # Status of the action.
    member status : (AWS::ResilienceHub::ComplianceStatus | ::String), "status", converter: AWS::ResilienceHub::Converters::ComplianceStatus

    # The current resiliency score for the application.
    member resiliency_score : AWS::ResilienceHub::ResiliencyScore, "resiliencyScore"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::AppDriftStatusType, AppDriftStatusType,
    {NotChecked, "NotChecked", ""},
    {NotDetected, "NotDetected", ""},
    {Detected, "Detected", ""},
  )

  # The list of Resilience Hub application input sources.
  class AppInputSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource type of the input source.
    member import_type : (AWS::ResilienceHub::ResourceMappingType | ::String), "importType", converter: AWS::ResilienceHub::Converters::ResourceMappingType, required: true

    # The name of the input source.
    member source_name : ::String, "sourceName"

    # The Amazon Resource Name (ARN) of the input source. For more
    # information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member source_arn : ::String, "sourceArn"

    # The name of the Terraform s3 state ﬁle.
    member terraform_source : AWS::ResilienceHub::TerraformSource, "terraformSource"

    # The number of resources.
    member resource_count : ::Int32, "resourceCount", default: 0

    # The namespace on your Amazon Elastic Kubernetes Service cluster.
    member eks_source_cluster_namespace : AWS::ResilienceHub::EksSourceClusterNamespace, "eksSourceClusterNamespace"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::AppStatusType, AppStatusType,
    {Active, "Active", ""},
    {Deleting, "Deleting", ""},
  )

  # Defines an application summary.
  class AppSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The name of the application.
    member name : ::String, "name", required: true

    # **Required.**
    # Date and time when the app was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The optional description for an app.
    member description : ::String, "description"

    # The current status of compliance for the resiliency policy.
    member compliance_status : (AWS::ResilienceHub::AppComplianceStatusType | ::String), "complianceStatus", converter: AWS::ResilienceHub::Converters::AppComplianceStatusType

    # The current resiliency score for the application.
    member resiliency_score : ::Float64, "resiliencyScore", default: 0.0, converter: AWS::JSON::Float64Converter

    # Assessment execution schedule with 'Daily' or 'Disabled' values.
    member assessment_schedule : (AWS::ResilienceHub::AppAssessmentScheduleType | ::String), "assessmentSchedule", converter: AWS::ResilienceHub::Converters::AppAssessmentScheduleType

    # Status of the application.
    member status : (AWS::ResilienceHub::AppStatusType | ::String), "status", converter: AWS::ResilienceHub::Converters::AppStatusType

    # Indicates if compliance drifts (deviations) were detected while
    # running an assessment for your application.
    member drift_status : (AWS::ResilienceHub::AppDriftStatusType | ::String), "driftStatus", converter: AWS::ResilienceHub::Converters::AppDriftStatusType

    # Date and time of the most recent compliance evaluation.
    member last_app_compliance_evaluation_time : ::Time, "lastAppComplianceEvaluationTime", converter: AWS::JSON::EpochSecondsConverter

    # Recovery Time Objective (RTO) in seconds.
    member rto_in_secs : ::Int32, "rtoInSecs"

    # Recovery Point Objective (RPO) in seconds.
    member rpo_in_secs : ::Int32, "rpoInSecs"

    # Amazon Resource Name (ARN) of Resource Groups group that is integrated
    # with an AppRegistry application. For more information about ARNs, see
    # [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member aws_application_arn : ::String, "awsApplicationArn"

    define_shape_methods
  end

  # Version of an application.
  class AppVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Version of an application.
    member app_version : ::String, "appVersion", required: true

    # Identifier of the application version.
    member identifier : ::Int64, "identifier"

    # Creation time of the application version.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # Name of the application version.
    member version_name : ::String, "versionName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::AssessmentInvoker, AssessmentInvoker,
    {User, "User", ""},
    {System, "System", ""},
  )

  # Indicates a specific risk identified in the Resilience Hub assessment
  # and the corresponding recommendation provided to address that risk.
  #
  # **Note:**
  #
  # The assessment summary generated by large language models (LLMs) on
  # Amazon Bedrock are only suggestions. The current level of generative AI
  # technology is not perfect and LLMs are not infallible. Bias and
  # incorrect answers, although rare, should be expected. Review each
  # recommendation in the assessment summary before you use the output from
  # an LLM.
  #
  # **Note:**
  #
  # This property is available only in the US East (N. Virginia) Region.
  class AssessmentRiskRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the description of the potential risk identified in the
    # application as part of the Resilience Hub assessment.
    #
    # **Note:**
    #
    # This property is available only in the US East (N. Virginia) Region.
    member risk : ::String, "risk"

    # Indicates the recommendation provided by the Resilience Hub to address
    # the identified risks in the application.
    #
    # **Note:**
    #
    # This property is available only in the US East (N. Virginia) Region.
    member recommendation : ::String, "recommendation"

    # Indicates the Application Components (AppComponents) that were
    # assessed as part of the assessment and are associated with the
    # identified risk and recommendation.
    #
    # **Note:**
    #
    # This property is available only in the US East (N. Virginia) Region.
    member app_components : ::Array(::String), "appComponents"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::AssessmentStatus, AssessmentStatus,
    {Pending, "Pending", ""},
    {Inprogress, "InProgress", ""},
    {Failed, "Failed", ""},
    {Success, "Success", ""},
  )

  # Indicates the AI-generated summary for the Resilience Hub assessment,
  # providing a concise overview that highlights the top risks and
  # recommendations.
  #
  # **Note:**
  #
  # This property is available only in the US East (N. Virginia) Region.
  class AssessmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates a concise summary that provides an overview of the
    # Resilience Hub assessment.
    #
    # **Note:**
    #
    # This property is available only in the US East (N. Virginia) Region.
    member summary : ::String, "summary"

    # Indicates the top risks and recommendations identified by the
    # Resilience Hub assessment, each representing a specific risk and the
    # corresponding recommendation to address it.
    #
    # **Note:**
    #
    # This property is available only in the US East (N. Virginia) Region.
    member risk_recommendations : ::Array(AWS::ResilienceHub::AssessmentRiskRecommendation), "riskRecommendations"

    define_shape_methods
  end

  # List of operational recommendations that did not get included or
  # excluded.
  class BatchUpdateRecommendationStatusFailedEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An identifier of an entry in this batch that is used to communicate
    # the result.
    #
    # **Note:**
    #
    # The `entryId`s of a batch request need to be unique within a request.
    member entry_id : ::String, "entryId", required: true

    # **Required.**
    # Indicates the error that occurred while excluding an operational
    # recommendation.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  class BatchUpdateRecommendationStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Defines the list of operational recommendations that need to be
    # included or excluded.
    member request_entries : ::Array(AWS::ResilienceHub::UpdateRecommendationStatusRequestEntry), "requestEntries", required: true

    define_shape_methods
  end

  class BatchUpdateRecommendationStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # A list of items that were included or excluded.
    member successful_entries : ::Array(AWS::ResilienceHub::BatchUpdateRecommendationStatusSuccessfulEntry), "successfulEntries", required: true

    # **Required.**
    # A list of items with error details about each item, which could not be
    # included or excluded.
    member failed_entries : ::Array(AWS::ResilienceHub::BatchUpdateRecommendationStatusFailedEntry), "failedEntries", required: true

    define_shape_methods
  end

  # List of operational recommendations that were successfully included or
  # excluded.
  class BatchUpdateRecommendationStatusSuccessfulEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An identifier for an entry in this batch that is used to communicate
    # the result.
    #
    # **Note:**
    #
    # The `entryId`s of a batch request need to be unique within a request.
    member entry_id : ::String, "entryId", required: true

    # **Required.**
    # Reference identifier of the operational recommendation.
    member reference_id : ::String, "referenceId", required: true

    # **Required.**
    # Indicates if the operational recommendation was successfully excluded.
    member excluded : ::Bool, "excluded", required: true

    # The operational recommendation item.
    member item : AWS::ResilienceHub::UpdateRecommendationStatusItem, "item"

    # Indicates the identifier of an AppComponent.
    member app_component_id : ::String, "appComponentId"

    # Indicates the reason for excluding an operational recommendation.
    member exclude_reason : (AWS::ResilienceHub::ExcludeRecommendationReason | ::String), "excludeReason", converter: AWS::ResilienceHub::Converters::ExcludeRecommendationReason

    define_shape_methods
  end

  # Indicates the compliance drifts (recovery time objective (RTO) and
  # recovery point objective (RPO)) that were detected for an assessed
  # entity.
  class ComplianceDrift
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifier of an entity in which drift was detected. For compliance
    # drift, the entity ID can be either application ID or the AppComponent
    # ID.
    member entity_id : ::String, "entityId"

    # The type of entity in which drift was detected. For compliance drifts,
    # Resilience Hub supports `AWS::ResilienceHub::AppComponent` and
    # `AWS::ResilienceHub::Application`.
    member entity_type : ::String, "entityType"

    # The type of drift detected. Currently, Resilience Hub supports only
    # **ApplicationCompliance** drift type.
    member drift_type : (AWS::ResilienceHub::DriftType | ::String), "driftType", converter: AWS::ResilienceHub::Converters::DriftType

    # Identifier of your application.
    member app_id : ::String, "appId"

    # Published version of your application on which drift was detected.
    member app_version : ::String, "appVersion"

    # Assessment identifier of a previous assessment of the same application
    # version. Resilience Hub uses the previous assessment (associated with
    # the reference identifier) to compare the compliance with the current
    # assessment to identify drifts.
    member expected_reference_id : ::String, "expectedReferenceId"

    # The expected compliance value of an entity.
    member expected_value : ::Hash((AWS::ResilienceHub::DisruptionType | ::String), AWS::ResilienceHub::DisruptionCompliance), "expectedValue", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ResilienceHub::DisruptionType, AWS::JSON::IdentityConverter(AWS::ResilienceHub::DisruptionCompliance))

    # Assessment identifier that is associated with this drift item.
    member actual_reference_id : ::String, "actualReferenceId"

    # Actual compliance value of the entity.
    member actual_value : ::Hash((AWS::ResilienceHub::DisruptionType | ::String), AWS::ResilienceHub::DisruptionCompliance), "actualValue", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ResilienceHub::DisruptionType, AWS::JSON::IdentityConverter(AWS::ResilienceHub::DisruptionCompliance))

    # Difference type between actual and expected recovery point objective
    # (RPO) and recovery time objective (RTO) values. Currently, Resilience
    # Hub supports only `NotEqual` difference type.
    member diff_type : (AWS::ResilienceHub::DifferenceType | ::String), "diffType", converter: AWS::ResilienceHub::Converters::DifferenceType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::ComplianceStatus, ComplianceStatus,
    {PolicyBreached, "PolicyBreached", ""},
    {PolicyMet, "PolicyMet", ""},
    {NotApplicable, "NotApplicable", ""},
    {MissingPolicy, "MissingPolicy", ""},
  )

  # Defines recommendations for an Resilience Hub Application Component,
  # returned as an object. This object contains component names,
  # configuration recommendations, and recommendation statuses.
  class ComponentRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the Application Component.
    member app_component_name : ::String, "appComponentName", required: true

    # **Required.**
    # Status of the recommendation.
    member recommendation_status : (AWS::ResilienceHub::RecommendationComplianceStatus | ::String), "recommendationStatus", converter: AWS::ResilienceHub::Converters::RecommendationComplianceStatus, required: true

    # **Required.**
    # List of recommendations.
    member config_recommendations : ::Array(AWS::ResilienceHub::ConfigRecommendation), "configRecommendations", required: true

    define_shape_methods
  end

  # Indicates the condition based on which you want to filter the metrics.
  class Condition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates the field in the metric.
    member field : ::String, "field", required: true

    # **Required.**
    # Indicates the type of operator or comparison to be used when
    # evaluating a condition against the specified field.
    member operator : (AWS::ResilienceHub::ConditionOperatorType | ::String), "operator", converter: AWS::ResilienceHub::Converters::ConditionOperatorType, required: true

    # Indicates the value or data against which a condition is evaluated.
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::ConditionOperatorType, ConditionOperatorType,
    {Equals, "Equals", ""},
    {NotEquals, "NotEquals", ""},
    {GreaterThen, "GreaterThen", ""},
    {GreaterOrEquals, "GreaterOrEquals", ""},
    {LessThen, "LessThen", ""},
    {LessOrEquals, "LessOrEquals", ""},
  )

  # Defines a recommendation configuration.
  class ConfigRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of optimization.
    member optimization_type : (AWS::ResilienceHub::ConfigRecommendationOptimizationType | ::String), "optimizationType", converter: AWS::ResilienceHub::Converters::ConfigRecommendationOptimizationType, required: true

    # **Required.**
    # The name of the recommendation configuration.
    member name : ::String, "name", required: true

    # **Required.**
    # Reference identifier for the recommendation configuration.
    member reference_id : ::String, "referenceId", required: true

    # The cost for the application.
    member cost : AWS::ResilienceHub::Cost, "cost"

    # Name of the Application Component.
    member app_component_name : ::String, "appComponentName"

    # The current compliance against the resiliency policy before applying
    # the configuration change.
    member compliance : ::Hash((AWS::ResilienceHub::DisruptionType | ::String), AWS::ResilienceHub::DisruptionCompliance), "compliance", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ResilienceHub::DisruptionType, AWS::JSON::IdentityConverter(AWS::ResilienceHub::DisruptionCompliance))

    # The expected compliance against the resiliency policy after applying
    # the configuration change.
    member recommendation_compliance : ::Hash((AWS::ResilienceHub::DisruptionType | ::String), AWS::ResilienceHub::RecommendationDisruptionCompliance), "recommendationCompliance", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ResilienceHub::DisruptionType, AWS::JSON::IdentityConverter(AWS::ResilienceHub::RecommendationDisruptionCompliance))

    # The optional description for an app.
    member description : ::String, "description"

    # List of the suggested configuration changes.
    member suggested_changes : ::Array(::String), "suggestedChanges"

    # The architecture type.
    member ha_architecture : (AWS::ResilienceHub::HaArchitecture | ::String), "haArchitecture", converter: AWS::ResilienceHub::Converters::HaArchitecture

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::ConfigRecommendationOptimizationType, ConfigRecommendationOptimizationType,
    {LeastCost, "LeastCost", ""},
    {LeastChange, "LeastChange", ""},
    {BestAzRecovery, "BestAZRecovery", ""},
    {LeastErrors, "LeastErrors", ""},
    {BestAttainable, "BestAttainable", ""},
    {BestRegionRecovery, "BestRegionRecovery", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The identifier of the resource that the exception applies to.
    member resource_id : ::String, "resourceId"

    # The type of the resource that the exception applies to.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # This exception occurs when a conflict with a previous successful write
  # is detected. This generally occurs when the previous write did not have
  # time to propagate to the host serving the current request. A retry (with
  # appropriate backoff logic) is the recommended response to this
  # exception.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Defines a cost object.
  class Cost
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cost amount.
    member amount : ::Float64, "amount", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The cost currency, for example `USD`.
    member currency : ::String, "currency", required: true

    # **Required.**
    # The cost frequency.
    member frequency : (AWS::ResilienceHub::CostFrequency | ::String), "frequency", converter: AWS::ResilienceHub::Converters::CostFrequency, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::CostFrequency, CostFrequency,
    {Hourly, "Hourly", ""},
    {Daily, "Daily", ""},
    {Monthly, "Monthly", ""},
    {Yearly, "Yearly", ""},
  )

  class CreateAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the application.
    member name : ::String, "name", required: true

    # The optional description for an app.
    member description : ::String, "description"

    # Amazon Resource Name (ARN) of the resiliency policy. The format for
    # this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:resiliency-policy/`policy-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member policy_arn : ::String, "policyArn"

    # Tags assigned to the resource. A tag is a label that you assign to an
    # Amazon Web Services resource. Each tag consists of a key/value pair.
    member tags : ::Hash(::String, ::String), "tags"

    # Used for an idempotency token. A client token is a unique,
    # case-sensitive string of up to 64 ASCII characters. You should not
    # reuse the same client token for other API requests.
    member client_token : ::String, "clientToken"

    # Assessment execution schedule with 'Daily' or 'Disabled' values.
    member assessment_schedule : (AWS::ResilienceHub::AppAssessmentScheduleType | ::String), "assessmentSchedule", converter: AWS::ResilienceHub::Converters::AppAssessmentScheduleType

    # Defines the roles and credentials that Resilience Hub would use while
    # creating the application, importing its resources, and running an
    # assessment.
    member permission_model : AWS::ResilienceHub::PermissionModel, "permissionModel"

    # The list of events you would like to subscribe and get notification
    # for. Currently, Resilience Hub supports only **Drift detected** and
    # **Scheduled assessment failure** events notification.
    member event_subscriptions : ::Array(AWS::ResilienceHub::EventSubscription), "eventSubscriptions"

    # Amazon Resource Name (ARN) of Resource Groups group that is integrated
    # with an AppRegistry application. For more information about ARNs, see
    # [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member aws_application_arn : ::String, "awsApplicationArn"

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
      io << ", policy_arn="
      @policy_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", assessment_schedule="
      @assessment_schedule.inspect(io)
      io << ", permission_model="
      @permission_model.inspect(io)
      io << ", event_subscriptions="
      @event_subscriptions.inspect(io)
      io << ", aws_application_arn="
      @aws_application_arn.inspect(io)
      io << ">"
    end
  end

  class CreateAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The created application returned as an object with details including
    # compliance status, creation time, description, resiliency score, and
    # more.
    member app : AWS::ResilienceHub::App, "app", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateAppVersionAppComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Name of the Application Component.
    member name : ::String, "name", required: true

    # **Required.**
    # Type of Application Component. For more information about the types of
    # Application Component, see [Grouping resources in an
    # AppComponent](https://docs.aws.amazon.com/resilience-hub/latest/userguide/AppComponent.grouping.html).
    member type_ : ::String, "type", required: true

    # Identifier of the Application Component.
    member id : ::String, "id"

    # Currently, there is no supported additional information for
    # Application Components.
    member additional_info : ::Hash(::String, ::Array(::String)), "additionalInfo"

    # Used for an idempotency token. A client token is a unique,
    # case-sensitive string of up to 64 ASCII characters. You should not
    # reuse the same client token for other API requests.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAppVersionAppComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Resilience Hub application version.
    member app_version : ::String, "appVersion", required: true

    # List of Application Components that belong to this resource.
    member app_component : AWS::ResilienceHub::AppComponent, "appComponent"

    define_shape_methods
  end

  class CreateAppVersionResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Logical identifier of the resource.
    member logical_resource_id : AWS::ResilienceHub::LogicalResourceId, "logicalResourceId", required: true

    # **Required.**
    # Physical identifier of the resource.
    member physical_resource_id : ::String, "physicalResourceId", required: true

    # **Required.**
    # Type of resource.
    member resource_type : ::String, "resourceType", required: true

    # **Required.**
    # List of Application Components that this resource belongs to. If an
    # Application Component is not part of the Resilience Hub application,
    # it will be added.
    member app_components : ::Array(::String), "appComponents", required: true

    # Name of the resource.
    member resource_name : ::String, "resourceName"

    # Amazon Web Services region that owns the physical resource.
    member aws_region : ::String, "awsRegion"

    # Amazon Web Services account that owns the physical resource.
    member aws_account_id : ::String, "awsAccountId"

    # Currently, there is no supported additional information for resources.
    member additional_info : ::Hash(::String, ::Array(::String)), "additionalInfo"

    # Used for an idempotency token. A client token is a unique,
    # case-sensitive string of up to 64 ASCII characters. You should not
    # reuse the same client token for other API requests.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAppVersionResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Resilience Hub application version.
    member app_version : ::String, "appVersion", required: true

    # Defines a physical resource. A physical resource is a resource that
    # exists in your account. It can be identified using an Amazon Resource
    # Name (ARN) or a Resilience Hub-native identifier.
    member physical_resource : AWS::ResilienceHub::PhysicalResource, "physicalResource"

    define_shape_methods
  end

  class CreateRecommendationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the assessment. The format for this ARN
    # is:
    # arn:`partition`:resiliencehub:`region`:`account`:app-assessment/`app-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member assessment_arn : ::String, "assessmentArn", required: true

    # **Required.**
    # The name for the recommendation template.
    member name : ::String, "name", required: true

    # Identifiers for the recommendations used to create a recommendation
    # template.
    member recommendation_ids : ::Array(::String), "recommendationIds"

    # The format for the recommendation template.
    #
    # CfnJson
    #
    # The template is CloudFormation JSON.
    #
    # CfnYaml
    #
    # The template is CloudFormation YAML.
    member format : (AWS::ResilienceHub::TemplateFormat | ::String), "format", converter: AWS::ResilienceHub::Converters::TemplateFormat

    # An array of strings that specify the recommendation template type or
    # types.
    #
    # Alarm
    #
    # The template is an AlarmRecommendation template.
    #
    # Sop
    #
    # The template is a SopRecommendation template.
    #
    # Test
    #
    # The template is a TestRecommendation template.
    member recommendation_types : ::Array((AWS::ResilienceHub::RenderRecommendationType | ::String)), "recommendationTypes", converter: ::JSON::ArrayConverter(AWS::ResilienceHub::Converters::RenderRecommendationType)

    # Used for an idempotency token. A client token is a unique,
    # case-sensitive string of up to 64 ASCII characters. You should not
    # reuse the same client token for other API requests.
    member client_token : ::String, "clientToken"

    # Tags assigned to the resource. A tag is a label that you assign to an
    # Amazon Web Services resource. Each tag consists of a key/value pair.
    member tags : ::Hash(::String, ::String), "tags"

    # The name of the Amazon S3 bucket that will contain the recommendation
    # template.
    member bucket_name : ::String, "bucketName"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment_arn="
      @assessment_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", recommendation_ids="
      @recommendation_ids.inspect(io)
      io << ", format="
      @format.inspect(io)
      io << ", recommendation_types="
      @recommendation_types.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", bucket_name="
      @bucket_name.inspect(io)
      io << ">"
    end
  end

  class CreateRecommendationTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The newly created recommendation template, returned as an object. This
    # object includes the template's name, format, status, tags, Amazon S3
    # bucket location, and more.
    member recommendation_template : AWS::ResilienceHub::RecommendationTemplate, "recommendationTemplate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommendation_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateResiliencyPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the resiliency policy.
    member policy_name : ::String, "policyName", required: true

    # **Required.**
    # The tier for this resiliency policy, ranging from the highest severity
    # (`MissionCritical`) to lowest (`NonCritical`).
    member tier : (AWS::ResilienceHub::ResiliencyPolicyTier | ::String), "tier", converter: AWS::ResilienceHub::Converters::ResiliencyPolicyTier, required: true

    # **Required.**
    # The type of resiliency policy to be created, including the recovery
    # time objective (RTO) and recovery point objective (RPO) in seconds.
    member policy : ::Hash((AWS::ResilienceHub::DisruptionType | ::String), AWS::ResilienceHub::FailurePolicy), "policy", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ResilienceHub::DisruptionType, AWS::JSON::IdentityConverter(AWS::ResilienceHub::FailurePolicy)), required: true

    # Description of the resiliency policy.
    member policy_description : ::String, "policyDescription"

    # Specifies a high-level geographical location constraint for where your
    # resilience policy data can be stored.
    member data_location_constraint : (AWS::ResilienceHub::DataLocationConstraint | ::String), "dataLocationConstraint", converter: AWS::ResilienceHub::Converters::DataLocationConstraint

    # Used for an idempotency token. A client token is a unique,
    # case-sensitive string of up to 64 ASCII characters. You should not
    # reuse the same client token for other API requests.
    member client_token : ::String, "clientToken"

    # Tags assigned to the resource. A tag is a label that you assign to an
    # Amazon Web Services resource. Each tag consists of a key/value pair.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_name="
      @policy_name.inspect(io)
      io << ", tier="
      @tier.inspect(io)
      io << ", policy="
      @policy.inspect(io)
      io << ", policy_description="
      @policy_description.inspect(io)
      io << ", data_location_constraint="
      @data_location_constraint.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateResiliencyPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of resiliency policy that was created, including the recovery
    # time objective (RTO) and recovery point objective (RPO) in seconds.
    member policy : AWS::ResilienceHub::ResiliencyPolicy, "policy", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::DataLocationConstraint, DataLocationConstraint,
    {AnyLocation, "AnyLocation", ""},
    {SameContinent, "SameContinent", ""},
    {SameCountry, "SameCountry", ""},
  )

  class DeleteAppAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the assessment. The format for this ARN
    # is:
    # arn:`partition`:resiliencehub:`region`:`account`:app-assessment/`app-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member assessment_arn : ::String, "assessmentArn", required: true

    # Used for an idempotency token. A client token is a unique,
    # case-sensitive string of up to 64 ASCII characters. You should not
    # reuse the same client token for other API requests.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteAppAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the assessment. The format for this ARN
    # is:
    # arn:`partition`:resiliencehub:`region`:`account`:app-assessment/`app-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member assessment_arn : ::String, "assessmentArn", required: true

    # **Required.**
    # The current status of the assessment for the resiliency policy.
    member assessment_status : (AWS::ResilienceHub::AssessmentStatus | ::String), "assessmentStatus", converter: AWS::ResilienceHub::Converters::AssessmentStatus, required: true

    define_shape_methods
  end

  class DeleteAppInputSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # The Amazon Resource Name (ARN) of the imported resource you want to
    # remove from the Resilience Hub application. For more information about
    # ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member source_arn : ::String, "sourceArn"

    # The imported Terraform s3 state ﬁle you want to remove from the
    # Resilience Hub application.
    member terraform_source : AWS::ResilienceHub::TerraformSource, "terraformSource"

    # Used for an idempotency token. A client token is a unique,
    # case-sensitive string of up to 64 ASCII characters. You should not
    # reuse the same client token for other API requests.
    member client_token : ::String, "clientToken"

    # The namespace on your Amazon Elastic Kubernetes Service cluster that
    # you want to delete from the Resilience Hub application.
    member eks_source_cluster_namespace : AWS::ResilienceHub::EksSourceClusterNamespace, "eksSourceClusterNamespace"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteAppInputSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn"

    # Name of the input source from where the application resource is
    # imported from.
    member app_input_source : AWS::ResilienceHub::AppInputSource, "appInputSource"

    define_shape_methods
  end

  class DeleteAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # A boolean option to force the deletion of an Resilience Hub
    # application.
    member force_delete : ::Bool, "forceDelete"

    # Used for an idempotency token. A client token is a unique,
    # case-sensitive string of up to 64 ASCII characters. You should not
    # reuse the same client token for other API requests.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    define_shape_methods
  end

  class DeleteAppVersionAppComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Identifier of the Application Component.
    member id : ::String, "id", required: true

    # Used for an idempotency token. A client token is a unique,
    # case-sensitive string of up to 64 ASCII characters. You should not
    # reuse the same client token for other API requests.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteAppVersionAppComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Resilience Hub application version.
    member app_version : ::String, "appVersion", required: true

    # List of Application Components that belong to this resource.
    member app_component : AWS::ResilienceHub::AppComponent, "appComponent"

    define_shape_methods
  end

  class DeleteAppVersionResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # Name of the resource.
    member resource_name : ::String, "resourceName"

    # Logical identifier of the resource.
    member logical_resource_id : AWS::ResilienceHub::LogicalResourceId, "logicalResourceId"

    # Physical identifier of the resource.
    member physical_resource_id : ::String, "physicalResourceId"

    # Amazon Web Services region that owns the physical resource.
    member aws_region : ::String, "awsRegion"

    # Amazon Web Services account that owns the physical resource.
    member aws_account_id : ::String, "awsAccountId"

    # Used for an idempotency token. A client token is a unique,
    # case-sensitive string of up to 64 ASCII characters. You should not
    # reuse the same client token for other API requests.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteAppVersionResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Resilience Hub application version.
    member app_version : ::String, "appVersion", required: true

    # Defines a physical resource. A physical resource is a resource that
    # exists in your account. It can be identified using an Amazon Resource
    # Name (ARN) or a Resilience Hub-native identifier.
    member physical_resource : AWS::ResilienceHub::PhysicalResource, "physicalResource"

    define_shape_methods
  end

  class DeleteRecommendationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for a recommendation template.
    member recommendation_template_arn : ::String, "recommendationTemplateArn", required: true

    # Used for an idempotency token. A client token is a unique,
    # case-sensitive string of up to 64 ASCII characters. You should not
    # reuse the same client token for other API requests.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteRecommendationTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for a recommendation template.
    member recommendation_template_arn : ::String, "recommendationTemplateArn", required: true

    # **Required.**
    # Status of the action.
    member status : (AWS::ResilienceHub::RecommendationTemplateStatus | ::String), "status", converter: AWS::ResilienceHub::Converters::RecommendationTemplateStatus, required: true

    define_shape_methods
  end

  class DeleteResiliencyPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the resiliency policy. The format for
    # this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:resiliency-policy/`policy-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member policy_arn : ::String, "policyArn", required: true

    # Used for an idempotency token. A client token is a unique,
    # case-sensitive string of up to 64 ASCII characters. You should not
    # reuse the same client token for other API requests.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteResiliencyPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the resiliency policy. The format for
    # this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:resiliency-policy/`policy-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member policy_arn : ::String, "policyArn", required: true

    define_shape_methods
  end

  class DescribeAppAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the assessment. The format for this ARN
    # is:
    # arn:`partition`:resiliencehub:`region`:`account`:app-assessment/`app-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member assessment_arn : ::String, "assessmentArn", required: true

    define_shape_methods
  end

  class DescribeAppAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The assessment for an Resilience Hub application, returned as an
    # object. This object includes Amazon Resource Names (ARNs), compliance
    # information, compliance status, cost, messages, resiliency scores, and
    # more.
    member assessment : AWS::ResilienceHub::AppAssessment, "assessment", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    define_shape_methods
  end

  class DescribeAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The specified application, returned as an object with details
    # including compliance status, creation time, description, resiliency
    # score, and more.
    member app : AWS::ResilienceHub::App, "app", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeAppVersionAppComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Resilience Hub application version.
    member app_version : ::String, "appVersion", required: true

    # **Required.**
    # Identifier of the Application Component.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class DescribeAppVersionAppComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Resilience Hub application version.
    member app_version : ::String, "appVersion", required: true

    # List of Application Components that belong to this resource.
    member app_component : AWS::ResilienceHub::AppComponent, "appComponent"

    define_shape_methods
  end

  class DescribeAppVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Resilience Hub application version.
    member app_version : ::String, "appVersion", required: true

    define_shape_methods
  end

  class DescribeAppVersionResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Resilience Hub application version.
    member app_version : ::String, "appVersion", required: true

    # Name of the resource.
    member resource_name : ::String, "resourceName"

    # Logical identifier of the resource.
    member logical_resource_id : AWS::ResilienceHub::LogicalResourceId, "logicalResourceId"

    # Physical identifier of the resource.
    member physical_resource_id : ::String, "physicalResourceId"

    # Amazon Web Services region that owns the physical resource.
    member aws_region : ::String, "awsRegion"

    # Amazon Web Services account that owns the physical resource.
    member aws_account_id : ::String, "awsAccountId"

    define_shape_methods
  end

  class DescribeAppVersionResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Resilience Hub application version.
    member app_version : ::String, "appVersion", required: true

    # Defines a physical resource. A physical resource is a resource that
    # exists in your account. It can be identified using an Amazon Resource
    # Name (ARN) or a Resilience Hub-native identifier.
    member physical_resource : AWS::ResilienceHub::PhysicalResource, "physicalResource"

    define_shape_methods
  end

  class DescribeAppVersionResourcesResolutionStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The version of the application.
    member app_version : ::String, "appVersion", required: true

    # The identifier for a specific resolution.
    member resolution_id : ::String, "resolutionId"

    define_shape_methods
  end

  class DescribeAppVersionResourcesResolutionStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The version of the application.
    member app_version : ::String, "appVersion", required: true

    # **Required.**
    # The identifier for a specific resolution.
    member resolution_id : ::String, "resolutionId", required: true

    # **Required.**
    # Status of the action.
    member status : (AWS::ResilienceHub::ResourceResolutionStatusType | ::String), "status", converter: AWS::ResilienceHub::Converters::ResourceResolutionStatusType, required: true

    # The returned error message for the request.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  class DescribeAppVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Resilience Hub application version.
    member app_version : ::String, "appVersion", required: true

    # Additional configuration parameters for an Resilience Hub application.
    # If you want to implement `additionalInfo` through the Resilience Hub
    # console rather than using an API call, see [Configure the application
    # configuration
    # parameters](https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html).
    #
    # **Note:**
    #
    # Currently, this parameter supports only failover region and account.
    member additional_info : ::Hash(::String, ::Array(::String)), "additionalInfo"

    define_shape_methods
  end

  class DescribeAppVersionTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The version of the application.
    member app_version : ::String, "appVersion", required: true

    define_shape_methods
  end

  class DescribeAppVersionTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The version of the application.
    member app_version : ::String, "appVersion", required: true

    # **Required.**
    # A JSON string that provides information about your application
    # structure. To learn more about the `appTemplateBody` template, see the
    # sample template provided in the *Examples* section.
    #
    # The `appTemplateBody` JSON string has the following structure:
    #
    # - **`resources`** The list of logical resources that must be included
    #   in the Resilience Hub application. Type: Array Don't add the
    #   resources that you want to exclude. Each `resources` array item
    #   includes the following fields: *`logicalResourceId`* Logical
    #   identifier of the resource. Type: Object Each `logicalResourceId`
    #   object includes the following fields: `identifier` Identifier of the
    #   resource. Type: String
    # - `logicalStackName` The name of the CloudFormation stack this
    #   resource belongs to. Type: String
    # - `resourceGroupName` The name of the resource group this resource
    #   belongs to. Type: String
    # - `terraformSourceName` The name of the Terraform S3 state file this
    #   resource belongs to. Type: String
    # - `eksSourceName` Name of the Amazon Elastic Kubernetes Service
    #   cluster and namespace this resource belongs to. This parameter
    #   accepts values in "eks-cluster/namespace" format. Type: String
    #
    # *`type`*
    #
    # The type of resource.
    #
    # Type: string
    #
    # *`name`*
    #
    # The name of the resource.
    #
    # Type: String
    #
    # `additionalInfo`
    #
    # Additional configuration parameters for an Resilience Hub application.
    # If you want to implement `additionalInfo` through the Resilience Hub
    # console rather than using an API call, see [Configure the application
    # configuration
    # parameters](https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html).
    #
    # **Note:**
    #
    # Currently, this parameter accepts a key-value mapping (in a string
    # format) of only one failover region and one associated account.
    #
    # Key: `"failover-regions"`
    #
    # Value: `"[{"region":"", "accounts":[{"id":""}]}]"`
    #
    # **`appComponents`**
    #
    # List of Application Components that this resource belongs to. If an
    # Application Component is not part of the Resilience Hub application,
    # it will be added.
    #
    # Type: Array
    #
    # Each `appComponents` array item includes the following fields:
    #
    # - `name` Name of the Application Component. Type: String
    # - `type` Type of Application Component. For more information about the
    #   types of Application Component, see [Grouping resources in an
    #   AppComponent](https://docs.aws.amazon.com/resilience-hub/latest/userguide/AppComponent.grouping.html).
    #   Type: String
    # - `resourceNames` The list of included resources that are assigned to
    #   the Application Component. Type: Array of strings
    # - `additionalInfo` Additional configuration parameters for an
    #   Resilience Hub application. If you want to implement
    #   `additionalInfo` through the Resilience Hub console rather than
    #   using an API call, see [Configure the application configuration
    #   parameters](https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html).
    #   Currently, this parameter accepts a key-value mapping (in a string
    #   format) of only one failover region and one associated account. Key:
    #   `"failover-regions"` Value: `"[{"region":"",
    #   "accounts":[{"id":""}]}]"`
    #
    # **`excludedResources`**
    #
    # The list of logical resource identifiers to be excluded from the
    # application.
    #
    # Type: Array
    #
    # **Note:**
    #
    # Don't add the resources that you want to include.
    #
    # Each `excludedResources` array item includes the following fields:
    #
    # - *`logicalResourceIds`* Logical identifier of the resource. Type:
    #   Object You can configure only one of the following fields:
    #   `logicalStackName`
    # - `resourceGroupName`
    # - `terraformSourceName`
    # - `eksSourceName`
    #
    # Each `logicalResourceIds` object includes the following fields:
    #
    # - `identifier` Identifier of the resource. Type: String
    # - `logicalStackName` The name of the CloudFormation stack this
    #   resource belongs to. Type: String
    # - `resourceGroupName` The name of the resource group this resource
    #   belongs to. Type: String
    # - `terraformSourceName` The name of the Terraform S3 state file this
    #   resource belongs to. Type: String
    # - `eksSourceName` Name of the Amazon Elastic Kubernetes Service
    #   cluster and namespace this resource belongs to. This parameter
    #   accepts values in "eks-cluster/namespace" format. Type: String
    #
    # **`version`**
    #
    # Resilience Hub application version.
    #
    # `additionalInfo`
    #
    # Additional configuration parameters for an Resilience Hub application.
    # If you want to implement `additionalInfo` through the Resilience Hub
    # console rather than using an API call, see [Configure the application
    # configuration
    # parameters](https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html).
    #
    # **Note:**
    #
    # Currently, this parameter accepts a key-value mapping (in a string
    # format) of only one failover region and one associated account.
    #
    # Key: `"failover-regions"`
    #
    # Value: `"[{"region":"", "accounts":[{"id":""}]}]"`
    member app_template_body : ::String, "appTemplateBody", required: true

    define_shape_methods
  end

  class DescribeDraftAppVersionResourcesImportStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    define_shape_methods
  end

  class DescribeDraftAppVersionResourcesImportStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The version of the application.
    member app_version : ::String, "appVersion", required: true

    # **Required.**
    # Status of the action.
    member status : (AWS::ResilienceHub::ResourceImportStatusType | ::String), "status", converter: AWS::ResilienceHub::Converters::ResourceImportStatusType, required: true

    # **Required.**
    # The time when the status last changed.
    member status_change_time : ::Time, "statusChangeTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The error message returned for the resource request.
    member error_message : ::String, "errorMessage"

    # List of errors that were encountered while importing resources.
    member error_details : ::Array(AWS::ResilienceHub::ErrorDetail), "errorDetails"

    define_shape_methods
  end

  class DescribeMetricsExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the metrics export task.
    member metrics_export_id : ::String, "metricsExportId", required: true

    define_shape_methods
  end

  class DescribeMetricsExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Identifier for the metrics export task.
    member metrics_export_id : ::String, "metricsExportId", required: true

    # **Required.**
    # Indicates the status of the metrics export task.
    member status : (AWS::ResilienceHub::MetricsExportStatusType | ::String), "status", converter: AWS::ResilienceHub::Converters::MetricsExportStatusType, required: true

    # Specifies the name of the Amazon S3 bucket where the exported metrics
    # is stored.
    member export_location : AWS::ResilienceHub::S3Location, "exportLocation"

    # Explains the error that occurred while exporting the metrics.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  class DescribeResiliencyPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the resiliency policy. The format for
    # this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:resiliency-policy/`policy-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member policy_arn : ::String, "policyArn", required: true

    define_shape_methods
  end

  class DescribeResiliencyPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the specific resiliency policy, returned as an
    # object. This object includes creation time, data location constraints,
    # its name, description, tags, the recovery time objective (RTO) and
    # recovery point objective (RPO) in seconds, and more.
    member policy : AWS::ResilienceHub::ResiliencyPolicy, "policy", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeResourceGroupingRecommendationTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # Identifier of the grouping recommendation task.
    member grouping_id : ::String, "groupingId"

    define_shape_methods
  end

  class DescribeResourceGroupingRecommendationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Identifier of the grouping recommendation task.
    member grouping_id : ::String, "groupingId", required: true

    # **Required.**
    # Status of the action.
    member status : (AWS::ResilienceHub::ResourcesGroupingRecGenStatusType | ::String), "status", converter: AWS::ResilienceHub::Converters::ResourcesGroupingRecGenStatusType, required: true

    # Error that occurred while generating a grouping recommendation.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::DifferenceType, DifferenceType,
    {NotEqual, "NotEqual", ""},
    {Added, "Added", ""},
    {Removed, "Removed", ""},
  )

  # Defines the compliance against the resiliency policy for a disruption.
  class DisruptionCompliance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of compliance for the resiliency policy.
    member compliance_status : (AWS::ResilienceHub::ComplianceStatus | ::String), "complianceStatus", converter: AWS::ResilienceHub::Converters::ComplianceStatus, required: true

    # The Recovery Time Objective (RTO) that is achievable, in seconds
    member achievable_rto_in_secs : ::Int32, "achievableRtoInSecs", default: 0

    # The current RTO, in seconds.
    member current_rto_in_secs : ::Int32, "currentRtoInSecs", default: 0

    # Reference identifier of the RTO.
    member rto_reference_id : ::String, "rtoReferenceId"

    # The RTO description.
    member rto_description : ::String, "rtoDescription"

    # The current RPO, in seconds.
    member current_rpo_in_secs : ::Int32, "currentRpoInSecs", default: 0

    # Reference identifier of the RPO .
    member rpo_reference_id : ::String, "rpoReferenceId"

    # The RPO description.
    member rpo_description : ::String, "rpoDescription"

    # The Recovery Point Objective (RPO) that is achievable, in seconds.
    member achievable_rpo_in_secs : ::Int32, "achievableRpoInSecs", default: 0

    # The disruption compliance message.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::DisruptionType, DisruptionType,
    {Software, "Software", ""},
    {Hardware, "Hardware", ""},
    {Az, "AZ", ""},
    {Region, "Region", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::DriftStatus, DriftStatus,
    {NotChecked, "NotChecked", ""},
    {NotDetected, "NotDetected", ""},
    {Detected, "Detected", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::DriftType, DriftType,
    {ApplicationCompliance, "ApplicationCompliance", ""},
    {AppComponentResiliencyComplianceStatus, "AppComponentResiliencyComplianceStatus", ""},
  )

  # The input source of the Amazon Elastic Kubernetes Service cluster.
  class EksSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Amazon Elastic Kubernetes Service
    # cluster. The format for this ARN is:
    # arn:`aws`:eks:`region`:`account-id`:cluster/`cluster-name`. For more
    # information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member eks_cluster_arn : ::String, "eksClusterArn", required: true

    # **Required.**
    # The list of namespaces located on your Amazon Elastic Kubernetes
    # Service cluster.
    member namespaces : ::Array(::String), "namespaces", required: true

    define_shape_methods
  end

  # The input source of the namespace that is located on your Amazon Elastic
  # Kubernetes Service cluster.
  class EksSourceClusterNamespace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Amazon Elastic Kubernetes Service
    # cluster. The format for this ARN is:
    # arn:`aws`:eks:`region`:`account-id`:cluster/`cluster-name`. For more
    # information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member eks_cluster_arn : ::String, "eksClusterArn", required: true

    # **Required.**
    # Name of the namespace that is located on your Amazon Elastic
    # Kubernetes Service cluster.
    member namespace : ::String, "namespace", required: true

    define_shape_methods
  end

  # Indicates the error that was encountered while importing a resource.
  class ErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides additional information about the error.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::EstimatedCostTier, EstimatedCostTier,
    {L1, "L1", ""},
    {L2, "L2", ""},
    {L3, "L3", ""},
    {L4, "L4", ""},
  )

  # Indicates an event you would like to subscribe and get notification for.
  # Currently, Resilience Hub supports notifications only for **Drift
  # detected** and **Scheduled assessment failure** events.
  class EventSubscription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique name to identify an event subscription.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of event you would like to subscribe and get notification
    # for. Currently, Resilience Hub supports notifications only for **Drift
    # detected** (`DriftDetected`) and **Scheduled assessment failure**
    # (`ScheduledAssessmentFailure`) events.
    member event_type : (AWS::ResilienceHub::EventType | ::String), "eventType", converter: AWS::ResilienceHub::Converters::EventType, required: true

    # Amazon Resource Name (ARN) of the Amazon Simple Notification Service
    # topic. The format for this ARN is:
    # `arn:partition:sns:region:account:topic-name`. For more information
    # about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member sns_topic_arn : ::String, "snsTopicArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::EventType, EventType,
    {ScheduledAssessmentFailure, "ScheduledAssessmentFailure", ""},
    {DriftDetected, "DriftDetected", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::ExcludeRecommendationReason, ExcludeRecommendationReason,
    {AlreadyImplemented, "AlreadyImplemented", ""},
    {NotRelevant, "NotRelevant", ""},
    {ComplexityOfImplementation, "ComplexityOfImplementation", ""},
  )

  # Indicates the FIS experiment detected while running an assessment.
  class Experiment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the FIS experiment.
    member experiment_arn : ::String, "experimentArn"

    # Identifier of the FIS experiment template.
    member experiment_template_id : ::String, "experimentTemplateId"

    define_shape_methods
  end

  # Indicates the accepted grouping recommendation whose implementation
  # failed.
  class FailedGroupingRecommendationEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the identifier of the grouping recommendation.
    member grouping_recommendation_id : ::String, "groupingRecommendationId", required: true

    # **Required.**
    # Indicates the error that occurred while implementing a grouping
    # recommendation.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  # Defines a failure policy.
  class FailurePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Recovery Time Objective (RTO) in seconds.
    member rto_in_secs : ::Int32, "rtoInSecs", default: 0, required: true

    # **Required.**
    # Recovery Point Objective (RPO) in seconds.
    member rpo_in_secs : ::Int32, "rpoInSecs", default: 0, required: true

    define_shape_methods
  end

  # Indicates the field or attribute of a resource or data structure on
  # which a condition is being applied or evaluated.
  class Field
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the field.
    member name : ::String, "name", required: true

    # (Optional) Indicates the type of aggregation or summary operation
    # (such as Sum, Average, and so on) to be performed on a particular
    # field or set of data.
    member aggregation : (AWS::ResilienceHub::FieldAggregationType | ::String), "aggregation", converter: AWS::ResilienceHub::Converters::FieldAggregationType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::FieldAggregationType, FieldAggregationType,
    {Min, "Min", ""},
    {Max, "Max", ""},
    {Sum, "Sum", ""},
    {Avg, "Avg", ""},
    {Count, "Count", ""},
  )

  # Creates a new recommended Application Component (AppComponent).
  class GroupingAppComponent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the identifier of an AppComponent.
    member app_component_id : ::String, "appComponentId", required: true

    # **Required.**
    # Indicates the type of an AppComponent.
    member app_component_type : ::String, "appComponentType", required: true

    # **Required.**
    # Indicates the name of an AppComponent.
    member app_component_name : ::String, "appComponentName", required: true

    define_shape_methods
  end

  # Creates a new grouping recommendation.
  class GroupingRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates all the reasons available for rejecting a grouping
    # recommendation.
    member grouping_recommendation_id : ::String, "groupingRecommendationId", required: true

    # **Required.**
    # Indicates the name of the recommended Application Component
    # (AppComponent).
    member grouping_app_component : AWS::ResilienceHub::GroupingAppComponent, "groupingAppComponent", required: true

    # **Required.**
    # Indicates the resources that are grouped in a recommended
    # AppComponent.
    member resources : ::Array(AWS::ResilienceHub::GroupingResource), "resources", required: true

    # **Required.**
    # Indicates the confidence level of the grouping recommendation.
    member score : ::Float64, "score", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Indicates all the reasons available for rejecting a grouping
    # recommendation.
    member recommendation_reasons : ::Array(::String), "recommendationReasons", required: true

    # **Required.**
    # Indicates the status of grouping resources into AppComponents.
    member status : (AWS::ResilienceHub::GroupingRecommendationStatusType | ::String), "status", converter: AWS::ResilienceHub::Converters::GroupingRecommendationStatusType, required: true

    # **Required.**
    # Indicates the confidence level of Resilience Hub on the grouping
    # recommendation.
    member confidence_level : (AWS::ResilienceHub::GroupingRecommendationConfidenceLevel | ::String), "confidenceLevel", converter: AWS::ResilienceHub::Converters::GroupingRecommendationConfidenceLevel, required: true

    # **Required.**
    # Indicates the creation time of the grouping recommendation.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Indicates the reason you had selected while rejecting a grouping
    # recommendation.
    member rejection_reason : (AWS::ResilienceHub::GroupingRecommendationRejectionReason | ::String), "rejectionReason", converter: AWS::ResilienceHub::Converters::GroupingRecommendationRejectionReason

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::GroupingRecommendationConfidenceLevel, GroupingRecommendationConfidenceLevel,
    {High, "High", ""},
    {Medium, "Medium", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::GroupingRecommendationRejectionReason, GroupingRecommendationRejectionReason,
    {DistinctBusinessPurpose, "DistinctBusinessPurpose", ""},
    {SeparateDataConcern, "SeparateDataConcern", ""},
    {DistinctUserGroupHandling, "DistinctUserGroupHandling", ""},
    {Other, "Other", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::GroupingRecommendationStatusType, GroupingRecommendationStatusType,
    {Accepted, "Accepted", ""},
    {Rejected, "Rejected", ""},
    {PendingDecision, "PendingDecision", ""},
  )

  # Indicates the resource that will be grouped in the recommended
  # Application Component (AppComponent).
  class GroupingResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the resource name.
    member resource_name : ::String, "resourceName", required: true

    # **Required.**
    # Indicates the resource type.
    member resource_type : ::String, "resourceType", required: true

    # **Required.**
    # Indicates the physical identifier of the resource.
    member physical_resource_id : AWS::ResilienceHub::PhysicalResourceId, "physicalResourceId", required: true

    # **Required.**
    # Indicates the logical identifier of the resource.
    member logical_resource_id : AWS::ResilienceHub::LogicalResourceId, "logicalResourceId", required: true

    # **Required.**
    # Indicates the identifier of the source AppComponents in which the
    # resources were previously grouped into.
    member source_app_component_ids : ::Array(::String), "sourceAppComponentIds", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::HaArchitecture, HaArchitecture,
    {MultiSite, "MultiSite", ""},
    {WarmStandby, "WarmStandby", ""},
    {PilotLight, "PilotLight", ""},
    {BackupAndRestore, "BackupAndRestore", ""},
    {NoRecoveryPlan, "NoRecoveryPlan", ""},
  )

  class ImportResourcesToDraftAppVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # The Amazon Resource Names (ARNs) for the resources.
    member source_arns : ::Array(::String), "sourceArns"

    # A list of terraform file s3 URLs you need to import.
    member terraform_sources : ::Array(AWS::ResilienceHub::TerraformSource), "terraformSources"

    # The import strategy you would like to set to import resources into
    # Resilience Hub application.
    member import_strategy : (AWS::ResilienceHub::ResourceImportStrategyType | ::String), "importStrategy", converter: AWS::ResilienceHub::Converters::ResourceImportStrategyType

    # The input sources of the Amazon Elastic Kubernetes Service resources
    # you need to import.
    member eks_sources : ::Array(AWS::ResilienceHub::EksSource), "eksSources"

    define_shape_methods
  end

  class ImportResourcesToDraftAppVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The version of the application.
    member app_version : ::String, "appVersion", required: true

    # **Required.**
    # Status of the action.
    member status : (AWS::ResilienceHub::ResourceImportStatusType | ::String), "status", converter: AWS::ResilienceHub::Converters::ResourceImportStatusType, required: true

    # The Amazon Resource Names (ARNs) for the resources you have imported.
    member source_arns : ::Array(::String), "sourceArns"

    # A list of terraform file s3 URLs you have imported.
    member terraform_sources : ::Array(AWS::ResilienceHub::TerraformSource), "terraformSources"

    # The input sources of the Amazon Elastic Kubernetes Service resources
    # you have imported.
    member eks_sources : ::Array(AWS::ResilienceHub::EksSource), "eksSources"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception occurs when there is an internal failure in the
  # Resilience Hub service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListAlarmRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the assessment. The format for this ARN
    # is:
    # arn:`partition`:resiliencehub:`region`:`account`:app-assessment/`app-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member assessment_arn : ::String, "assessmentArn", required: true

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    # Maximum number of results to include in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAlarmRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The alarm recommendations for an Resilience Hub application, returned
    # as an object. This object includes Application Component names,
    # descriptions, information about whether a recommendation has already
    # been implemented or not, prerequisites, and more.
    member alarm_recommendations : ::Array(AWS::ResilienceHub::AlarmRecommendation), "alarmRecommendations", required: true

    # Token for the next set of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAppAssessmentComplianceDriftsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the assessment. The format for this ARN
    # is:
    # arn:`partition`:resiliencehub:`region`:`account`:app-assessment/`app-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member assessment_arn : ::String, "assessmentArn", required: true

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    # Maximum number of compliance drifts requested.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAppAssessmentComplianceDriftsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates compliance drifts (recovery time objective (RTO) and
    # recovery point objective (RPO)) detected for an assessed entity.
    member compliance_drifts : ::Array(AWS::ResilienceHub::ComplianceDrift), "complianceDrifts", required: true

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAppAssessmentResourceDriftsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the assessment. The format for this ARN
    # is:
    # arn:`partition`:resiliencehub:`region`:`account`:app-assessment/`app-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member assessment_arn : ::String, "assessmentArn", required: true

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    # Maximum number of drift results to include in the response. If more
    # results exist than the specified `MaxResults` value, a token is
    # included in the response so that the remaining results can be
    # retrieved.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAppAssessmentResourceDriftsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates all the resource drifts detected for an assessed entity.
    member resource_drifts : ::Array(AWS::ResilienceHub::ResourceDrift), "resourceDrifts", required: true

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAppAssessmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", ignore_serialize: true, http: {location: :query, wire: "appArn"}

    # The name for the assessment.
    member assessment_name : ::String, "assessmentName", ignore_serialize: true, http: {location: :query, wire: "assessmentName"}

    # The current status of the assessment for the resiliency policy.
    member assessment_status : ::Array((AWS::ResilienceHub::AssessmentStatus | ::String)), "assessmentStatus", converter: ::JSON::ArrayConverter(AWS::ResilienceHub::Converters::AssessmentStatus), ignore_serialize: true, http: {location: :query, wire: "assessmentStatus", list: true}

    # The current status of compliance for the resiliency policy.
    member compliance_status : (AWS::ResilienceHub::ComplianceStatus | ::String), "complianceStatus", converter: AWS::ResilienceHub::Converters::ComplianceStatus, ignore_serialize: true, http: {location: :query, wire: "complianceStatus"}

    # Specifies the entity that invoked a specific assessment, either a
    # `User` or the `System`.
    member invoker : (AWS::ResilienceHub::AssessmentInvoker | ::String), "invoker", converter: AWS::ResilienceHub::Converters::AssessmentInvoker, ignore_serialize: true, http: {location: :query, wire: "invoker"}

    # The default is to sort by ascending **startTime**. To sort by
    # descending **startTime**, set reverseOrder to `true`.
    member reverse_order : ::Bool, "reverseOrder", ignore_serialize: true, http: {location: :query, wire: "reverseOrder"}

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Maximum number of results to include in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAppAssessmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summaries for the specified assessments, returned as an object.
    # This object includes application versions, associated Amazon Resource
    # Numbers (ARNs), cost, messages, resiliency scores, and more.
    member assessment_summaries : ::Array(AWS::ResilienceHub::AppAssessmentSummary), "assessmentSummaries", required: true

    # Token for the next set of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAppComponentCompliancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the assessment. The format for this ARN
    # is:
    # arn:`partition`:resiliencehub:`region`:`account`:app-assessment/`app-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member assessment_arn : ::String, "assessmentArn", required: true

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    # Maximum number of results to include in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAppComponentCompliancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The compliances for an Resilience Hub Application Component, returned
    # as an object. This object contains the names of the Application
    # Components, compliances, costs, resiliency scores, outage scores, and
    # more.
    member component_compliances : ::Array(AWS::ResilienceHub::AppComponentCompliance), "componentCompliances", required: true

    # Token for the next set of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAppComponentRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the assessment. The format for this ARN
    # is:
    # arn:`partition`:resiliencehub:`region`:`account`:app-assessment/`app-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member assessment_arn : ::String, "assessmentArn", required: true

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    # Maximum number of results to include in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAppComponentRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The recommendations for an Resilience Hub Application Component,
    # returned as an object. This object contains the names of the
    # Application Components, configuration recommendations, and
    # recommendation statuses.
    member component_recommendations : ::Array(AWS::ResilienceHub::ComponentRecommendation), "componentRecommendations", required: true

    # Token for the next set of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAppInputSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Resilience Hub application version.
    member app_version : ::String, "appVersion", required: true

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    # Maximum number of input sources to be displayed per Resilience Hub
    # application.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAppInputSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of Resilience Hub application input sources.
    member app_input_sources : ::Array(AWS::ResilienceHub::AppInputSource), "appInputSources", required: true

    # Token for the next set of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAppVersionAppComponentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Version of the Application Component.
    member app_version : ::String, "appVersion", required: true

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    # Maximum number of Application Components to be displayed per
    # Resilience Hub application version.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAppVersionAppComponentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Resilience Hub application version.
    member app_version : ::String, "appVersion", required: true

    # Defines an Application Component.
    member app_components : ::Array(AWS::ResilienceHub::AppComponent), "appComponents"

    # Token for the next set of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAppVersionResourceMappingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The version of the application.
    member app_version : ::String, "appVersion", required: true

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    # Maximum number of results to include in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAppVersionResourceMappingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Mappings used to map logical resources from the template to physical
    # resources. You can use the mapping type `CFN_STACK` if the application
    # template uses a logical stack name. Or you can map individual
    # resources by using the mapping type `RESOURCE`. We recommend using the
    # mapping type `CFN_STACK` if the application is backed by a
    # CloudFormation stack.
    member resource_mappings : ::Array(AWS::ResilienceHub::ResourceMapping), "resourceMappings", required: true

    # Token for the next set of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAppVersionResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The version of the application.
    member app_version : ::String, "appVersion", required: true

    # The identifier for a specific resolution.
    member resolution_id : ::String, "resolutionId"

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    # Maximum number of results to include in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAppVersionResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The physical resources in the application version.
    member physical_resources : ::Array(AWS::ResilienceHub::PhysicalResource), "physicalResources", required: true

    # **Required.**
    # The ID for a specific resolution.
    member resolution_id : ::String, "resolutionId", required: true

    # Token for the next set of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAppVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    # Maximum number of results to include in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "maxResults"

    # Lower limit of the time range to filter the application versions.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # Upper limit of the time range to filter the application versions.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class ListAppVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version of the application.
    member app_versions : ::Array(AWS::ResilienceHub::AppVersionSummary), "appVersions", required: true

    # Token for the next set of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAppsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Maximum number of results to include in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The name for the one of the listed applications.
    member name : ::String, "name", ignore_serialize: true, http: {location: :query, wire: "name"}

    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", ignore_serialize: true, http: {location: :query, wire: "appArn"}

    # Lower limit of the range that is used to filter applications based on
    # their last assessment times.
    member from_last_assessment_time : ::Time, "fromLastAssessmentTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "fromLastAssessmentTime"}

    # Upper limit of the range that is used to filter the applications based
    # on their last assessment times.
    member to_last_assessment_time : ::Time, "toLastAssessmentTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "toLastAssessmentTime"}

    # The application list is sorted based on the values of
    # `lastAppComplianceEvaluationTime` field. By default, application list
    # is sorted in ascending order. To sort the application list in
    # descending order, set this field to `True`.
    member reverse_order : ::Bool, "reverseOrder", ignore_serialize: true, http: {location: :query, wire: "reverseOrder"}

    # Amazon Resource Name (ARN) of Resource Groups group that is integrated
    # with an AppRegistry application. For more information about ARNs, see
    # [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member aws_application_arn : ::String, "awsApplicationArn", ignore_serialize: true, http: {location: :query, wire: "awsApplicationArn"}

    define_shape_methods
  end

  class ListAppsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summaries for the Resilience Hub application.
    member app_summaries : ::Array(AWS::ResilienceHub::AppSummary), "appSummaries", required: true

    # Token for the next set of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    # Maximum number of results to include in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "maxResults"

    # Indicates the list of fields in the data source.
    member fields : ::Array(AWS::ResilienceHub::Field), "fields"

    # Indicates the data source of the metrics.
    member data_source : ::String, "dataSource"

    # Indicates the list of all the conditions that were applied on the
    # metrics.
    member conditions : ::Array(AWS::ResilienceHub::Condition), "conditions"

    # (Optional) Indicates the order in which you want to sort the fields in
    # the metrics. By default, the fields are sorted in the ascending order.
    member sorts : ::Array(AWS::ResilienceHub::Sort), "sorts"

    define_shape_methods
  end

  class ListMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies all the list of metric values for each row of metrics.
    member rows : ::Array(::Array(::String)), "rows", required: true

    # Token for the next set of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecommendationTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon Resource Name (ARN) of the assessment. The format for this ARN
    # is:
    # arn:`partition`:resiliencehub:`region`:`account`:app-assessment/`app-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member assessment_arn : ::String, "assessmentArn", ignore_serialize: true, http: {location: :query, wire: "assessmentArn"}

    # The default is to sort by ascending **startTime**. To sort by
    # descending **startTime**, set reverseOrder to `true`.
    member reverse_order : ::Bool, "reverseOrder", ignore_serialize: true, http: {location: :query, wire: "reverseOrder"}

    # Status of the action.
    member status : ::Array((AWS::ResilienceHub::RecommendationTemplateStatus | ::String)), "status", converter: ::JSON::ArrayConverter(AWS::ResilienceHub::Converters::RecommendationTemplateStatus), ignore_serialize: true, http: {location: :query, wire: "status", list: true}

    # The Amazon Resource Name (ARN) for a recommendation template.
    member recommendation_template_arn : ::String, "recommendationTemplateArn", ignore_serialize: true, http: {location: :query, wire: "recommendationTemplateArn"}

    # The name for one of the listed recommendation templates.
    member name : ::String, "name", ignore_serialize: true, http: {location: :query, wire: "name"}

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Maximum number of results to include in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListRecommendationTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Token for the next set of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    # The recommendation templates for the Resilience Hub applications.
    member recommendation_templates : ::Array(AWS::ResilienceHub::RecommendationTemplate), "recommendationTemplates"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", recommendation_templates="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListResiliencyPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Name of the resiliency policy.
    member policy_name : ::String, "policyName", ignore_serialize: true, http: {location: :query, wire: "policyName"}

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Maximum number of results to include in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListResiliencyPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resiliency policies for the Resilience Hub applications.
    member resiliency_policies : ::Array(AWS::ResilienceHub::ResiliencyPolicy), "resiliencyPolicies", required: true

    # Token for the next set of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resiliency_policies="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListResourceGroupingRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", ignore_serialize: true, http: {location: :query, wire: "appArn"}

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Maximum number of grouping recommendations to be displayed per
    # Resilience Hub application.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListResourceGroupingRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of resource grouping recommendations generated by Resilience Hub.
    member grouping_recommendations : ::Array(AWS::ResilienceHub::GroupingRecommendation), "groupingRecommendations", required: true

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSopRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the assessment. The format for this ARN
    # is:
    # arn:`partition`:resiliencehub:`region`:`account`:app-assessment/`app-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member assessment_arn : ::String, "assessmentArn", required: true

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    # Maximum number of results to include in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListSopRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The standard operating procedure (SOP) recommendations for the
    # Resilience Hub applications.
    member sop_recommendations : ::Array(AWS::ResilienceHub::SopRecommendation), "sopRecommendations", required: true

    # Token for the next set of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSuggestedResiliencyPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Maximum number of results to include in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListSuggestedResiliencyPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The suggested resiliency policies for the Resilience Hub applications.
    member resiliency_policies : ::Array(AWS::ResilienceHub::ResiliencyPolicy), "resiliencyPolicies", required: true

    # Token for the next set of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resiliency_policies="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for a specific resource in your
    # Resilience Hub application.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Tags assigned to the resource. A tag is a label that you assign to an
    # Amazon Web Services resource. Each tag consists of a key/value pair.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListTestRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the assessment. The format for this ARN
    # is:
    # arn:`partition`:resiliencehub:`region`:`account`:app-assessment/`app-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member assessment_arn : ::String, "assessmentArn", required: true

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    # Maximum number of results to include in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListTestRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The test recommendations for the Resilience Hub application.
    member test_recommendations : ::Array(AWS::ResilienceHub::TestRecommendation), "testRecommendations", required: true

    # Token for the next set of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListUnsupportedAppVersionResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The version of the application.
    member app_version : ::String, "appVersion", required: true

    # The identifier for a specific resolution.
    member resolution_id : ::String, "resolutionId"

    # Null, or the token from a previous call to get the next set of
    # results.
    member next_token : ::String, "nextToken"

    # Maximum number of results to include in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListUnsupportedAppVersionResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unsupported resources for the application.
    member unsupported_resources : ::Array(AWS::ResilienceHub::UnsupportedResource), "unsupportedResources", required: true

    # **Required.**
    # The identifier for a specific resolution.
    member resolution_id : ::String, "resolutionId", required: true

    # Token for the next set of results, or null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Defines a logical resource identifier.
  class LogicalResourceId
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the resource.
    member identifier : ::String, "identifier", required: true

    # The name of the CloudFormation stack this resource belongs to.
    member logical_stack_name : ::String, "logicalStackName"

    # The name of the resource group that this resource belongs to.
    member resource_group_name : ::String, "resourceGroupName"

    # The name of the Terraform S3 state file this resource belongs to.
    member terraform_source_name : ::String, "terraformSourceName"

    # Name of the Amazon Elastic Kubernetes Service cluster and namespace
    # this resource belongs to.
    #
    # **Note:**
    #
    # This parameter accepts values in "eks-cluster/namespace" format.
    member eks_source_name : ::String, "eksSourceName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::MetricsExportStatusType, MetricsExportStatusType,
    {Pending, "Pending", ""},
    {InProgress, "InProgress", ""},
    {Failed, "Failed", ""},
    {Success, "Success", ""},
  )

  # Defines the roles and credentials that Resilience Hub would use while
  # creating the application, importing its resources, and running an
  # assessment.
  class PermissionModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Defines how Resilience Hub scans your resources. It can scan for the
    # resources by using a pre-existing role in your Amazon Web Services
    # account, or by using the credentials of the current IAM user.
    member type_ : (AWS::ResilienceHub::PermissionModelType | ::String), "type", converter: AWS::ResilienceHub::Converters::PermissionModelType, required: true

    # Existing Amazon Web Services IAM role name in the primary Amazon Web
    # Services account that will be assumed by Resilience Hub Service
    # Principle to obtain a read-only access to your application resources
    # while running an assessment.
    #
    # If your IAM role includes a path, you must include the path in the
    # `invokerRoleName` parameter. For example, if your IAM role's ARN is
    # `arn:aws:iam:123456789012:role/my-path/role-name`, you should pass
    # `my-path/role-name`.
    #
    # **Note:**
    #
    # - You must have `iam:passRole` permission for this role while creating
    #   or updating the application.
    # - Currently, `invokerRoleName` accepts only `[A-Za-z0-9_+=,.@-]`
    #   characters.
    member invoker_role_name : ::String, "invokerRoleName"

    # Defines a list of role Amazon Resource Names (ARNs) to be used in
    # other accounts. These ARNs are used for querying purposes while
    # importing resources and assessing your application.
    #
    # **Note:**
    #
    # - These ARNs are required only when your resources are in other
    #   accounts and you have different role name in these accounts. Else,
    #   the invoker role name will be used in the other accounts.
    # - These roles must have a trust policy with `iam:AssumeRole`
    #   permission to the invoker role in the primary account.
    member cross_account_role_arns : ::Array(::String), "crossAccountRoleArns"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::PermissionModelType, PermissionModelType,
    {LegacyIamUser, "LegacyIAMUser", ""},
    {RoleBased, "RoleBased", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::PhysicalIdentifierType, PhysicalIdentifierType,
    {Arn, "Arn", ""},
    {Native, "Native", ""},
  )

  # Defines a physical resource. A physical resource is a resource that
  # exists in your account. It can be identified using an Amazon Resource
  # Name (ARN) or an Resilience Hub-native identifier.
  class PhysicalResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Logical identifier of the resource.
    member logical_resource_id : AWS::ResilienceHub::LogicalResourceId, "logicalResourceId", required: true

    # **Required.**
    # Identifier of the physical resource.
    member physical_resource_id : AWS::ResilienceHub::PhysicalResourceId, "physicalResourceId", required: true

    # **Required.**
    # Type of resource.
    member resource_type : ::String, "resourceType", required: true

    # The name of the resource.
    member resource_name : ::String, "resourceName"

    # The application components that belong to this resource.
    member app_components : ::Array(AWS::ResilienceHub::AppComponent), "appComponents"

    # Additional configuration parameters for an Resilience Hub application.
    # If you want to implement `additionalInfo` through the Resilience Hub
    # console rather than using an API call, see [Configure the application
    # configuration
    # parameters](https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html).
    #
    # **Note:**
    #
    # Currently, this parameter accepts a key-value mapping (in a string
    # format) of only one failover region and one associated account.
    #
    # Key: `"failover-regions"`
    #
    # Value: `"[{"region":"", "accounts":[{"id":""}]}]"`
    member additional_info : ::Hash(::String, ::Array(::String)), "additionalInfo"

    # Indicates if a resource is included or excluded from the assessment.
    member excluded : ::Bool, "excluded"

    # Type of input source.
    member source_type : (AWS::ResilienceHub::ResourceSourceType | ::String), "sourceType", converter: AWS::ResilienceHub::Converters::ResourceSourceType

    # Name of the parent resource.
    member parent_resource_name : ::String, "parentResourceName"

    define_shape_methods
  end

  # Defines a physical resource identifier.
  class PhysicalResourceId
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the physical resource.
    member identifier : ::String, "identifier", required: true

    # **Required.**
    # Specifies the type of physical resource identifier.
    #
    # Arn
    #
    # The resource identifier is an Amazon Resource Name (ARN) and it can
    # identify the following list of resources:
    #
    # - `AWS::ECS::Service`
    # - `AWS::EFS::FileSystem`
    # - `AWS::ElasticLoadBalancingV2::LoadBalancer`
    # - `AWS::Lambda::Function`
    # - `AWS::SNS::Topic`
    #
    # Native
    #
    # The resource identifier is an Resilience Hub-native identifier and it
    # can identify the following list of resources:
    #
    # - `AWS::ApiGateway::RestApi`
    # - `AWS::ApiGatewayV2::Api`
    # - `AWS::AutoScaling::AutoScalingGroup`
    # - `AWS::DocDB::DBCluster`
    # - `AWS::DocDB::DBGlobalCluster`
    # - `AWS::DocDB::DBInstance`
    # - `AWS::DynamoDB::GlobalTable`
    # - `AWS::DynamoDB::Table`
    # - `AWS::EC2::EC2Fleet`
    # - `AWS::EC2::Instance`
    # - `AWS::EC2::NatGateway`
    # - `AWS::EC2::Volume`
    # - `AWS::ElasticLoadBalancing::LoadBalancer`
    # - `AWS::RDS::DBCluster`
    # - `AWS::RDS::DBInstance`
    # - `AWS::RDS::GlobalCluster`
    # - `AWS::Route53::RecordSet`
    # - `AWS::S3::Bucket`
    # - `AWS::SQS::Queue`
    member type_ : (AWS::ResilienceHub::PhysicalIdentifierType | ::String), "type", converter: AWS::ResilienceHub::Converters::PhysicalIdentifierType, required: true

    # The Amazon Web Services Region that the physical resource is located
    # in.
    member aws_region : ::String, "awsRegion"

    # The Amazon Web Services account that owns the physical resource.
    member aws_account_id : ::String, "awsAccountId"

    define_shape_methods
  end

  class PublishAppVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # Name of the application version.
    member version_name : ::String, "versionName"

    define_shape_methods
  end

  class PublishAppVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # The version of the application.
    member app_version : ::String, "appVersion"

    # Identifier of the application version.
    member identifier : ::Int64, "identifier"

    # Name of the application version.
    member version_name : ::String, "versionName"

    define_shape_methods
  end

  class PutDraftAppVersionTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # A JSON string that provides information about your application
    # structure. To learn more about the `appTemplateBody` template, see the
    # sample template provided in the *Examples* section.
    #
    # The `appTemplateBody` JSON string has the following structure:
    #
    # - **`resources`** The list of logical resources that must be included
    #   in the Resilience Hub application. Type: Array Don't add the
    #   resources that you want to exclude. Each `resources` array item
    #   includes the following fields: *`logicalResourceId`* Logical
    #   identifier of the resource. Type: Object Each `logicalResourceId`
    #   object includes the following fields: `identifier` Identifier of the
    #   resource. Type: String
    # - `logicalStackName` The name of the CloudFormation stack this
    #   resource belongs to. Type: String
    # - `resourceGroupName` The name of the resource group this resource
    #   belongs to. Type: String
    # - `terraformSourceName` The name of the Terraform S3 state file this
    #   resource belongs to. Type: String
    # - `eksSourceName` Name of the Amazon Elastic Kubernetes Service
    #   cluster and namespace this resource belongs to. This parameter
    #   accepts values in "eks-cluster/namespace" format. Type: String
    #
    # *`type`*
    #
    # The type of resource.
    #
    # Type: string
    #
    # *`name`*
    #
    # The name of the resource.
    #
    # Type: String
    #
    # `additionalInfo`
    #
    # Additional configuration parameters for an Resilience Hub application.
    # If you want to implement `additionalInfo` through the Resilience Hub
    # console rather than using an API call, see [Configure the application
    # configuration
    # parameters](https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html).
    #
    # **Note:**
    #
    # Currently, this parameter accepts a key-value mapping (in a string
    # format) of only one failover region and one associated account.
    #
    # Key: `"failover-regions"`
    #
    # Value: `"[{"region":"", "accounts":[{"id":""}]}]"`
    #
    # **`appComponents`**
    #
    # List of Application Components that this resource belongs to. If an
    # Application Component is not part of the Resilience Hub application,
    # it will be added.
    #
    # Type: Array
    #
    # Each `appComponents` array item includes the following fields:
    #
    # - `name` Name of the Application Component. Type: String
    # - `type` Type of Application Component. For more information about the
    #   types of Application Component, see [Grouping resources in an
    #   AppComponent](https://docs.aws.amazon.com/resilience-hub/latest/userguide/AppComponent.grouping.html).
    #   Type: String
    # - `resourceNames` The list of included resources that are assigned to
    #   the Application Component. Type: Array of strings
    # - `additionalInfo` Additional configuration parameters for an
    #   Resilience Hub application. If you want to implement
    #   `additionalInfo` through the Resilience Hub console rather than
    #   using an API call, see [Configure the application configuration
    #   parameters](https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html).
    #   Currently, this parameter accepts a key-value mapping (in a string
    #   format) of only one failover region and one associated account. Key:
    #   `"failover-regions"` Value: `"[{"region":"",
    #   "accounts":[{"id":""}]}]"`
    #
    # **`excludedResources`**
    #
    # The list of logical resource identifiers to be excluded from the
    # application.
    #
    # Type: Array
    #
    # **Note:**
    #
    # Don't add the resources that you want to include.
    #
    # Each `excludedResources` array item includes the following fields:
    #
    # - *`logicalResourceIds`* Logical identifier of the resource. Type:
    #   Object You can configure only one of the following fields:
    #   `logicalStackName`
    # - `resourceGroupName`
    # - `terraformSourceName`
    # - `eksSourceName`
    #
    # Each `logicalResourceIds` object includes the following fields:
    #
    # - `identifier` Identifier of the resource. Type: String
    # - `logicalStackName` The name of the CloudFormation stack this
    #   resource belongs to. Type: String
    # - `resourceGroupName` The name of the resource group this resource
    #   belongs to. Type: String
    # - `terraformSourceName` The name of the Terraform S3 state file this
    #   resource belongs to. Type: String
    # - `eksSourceName` Name of the Amazon Elastic Kubernetes Service
    #   cluster and namespace this resource belongs to. This parameter
    #   accepts values in "eks-cluster/namespace" format. Type: String
    #
    # **`version`**
    #
    # Resilience Hub application version.
    #
    # `additionalInfo`
    #
    # Additional configuration parameters for an Resilience Hub application.
    # If you want to implement `additionalInfo` through the Resilience Hub
    # console rather than using an API call, see [Configure the application
    # configuration
    # parameters](https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html).
    #
    # **Note:**
    #
    # Currently, this parameter accepts a key-value mapping (in a string
    # format) of only one failover region and one associated account.
    #
    # Key: `"failover-regions"`
    #
    # Value: `"[{"region":"", "accounts":[{"id":""}]}]"`
    member app_template_body : ::String, "appTemplateBody", required: true

    define_shape_methods
  end

  class PutDraftAppVersionTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn"

    # The version of the application.
    member app_version : ::String, "appVersion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::RecommendationComplianceStatus, RecommendationComplianceStatus,
    {BreachedUnattainable, "BreachedUnattainable", ""},
    {BreachedCanMeet, "BreachedCanMeet", ""},
    {MetCanImprove, "MetCanImprove", ""},
    {MissingPolicy, "MissingPolicy", ""},
  )

  # Defines a disruption compliance recommendation.
  class RecommendationDisruptionCompliance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The expected compliance status after applying the recommended
    # configuration change.
    member expected_compliance_status : (AWS::ResilienceHub::ComplianceStatus | ::String), "expectedComplianceStatus", converter: AWS::ResilienceHub::Converters::ComplianceStatus, required: true

    # The expected RTO after applying the recommended configuration change.
    member expected_rto_in_secs : ::Int32, "expectedRtoInSecs", default: 0

    # The expected Recovery Time Objective (RTO) description after applying
    # the recommended configuration change.
    member expected_rto_description : ::String, "expectedRtoDescription"

    # The expected RPO after applying the recommended configuration change.
    member expected_rpo_in_secs : ::Int32, "expectedRpoInSecs", default: 0

    # The expected Recovery Point Objective (RPO) description after applying
    # the recommended configuration change.
    member expected_rpo_description : ::String, "expectedRpoDescription"

    define_shape_methods
  end

  # Defines a recommendation.
  class RecommendationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifier of the resource.
    member resource_id : ::String, "resourceId"

    # Identifier of the target account.
    member target_account_id : ::String, "targetAccountId"

    # The target region.
    member target_region : ::String, "targetRegion"

    # Specifies if the recommendation has already been implemented.
    member already_implemented : ::Bool, "alreadyImplemented"

    # Indicates if an operational recommendation item is excluded.
    member excluded : ::Bool, "excluded"

    # Indicates the reason for excluding an operational recommendation.
    member exclude_reason : (AWS::ResilienceHub::ExcludeRecommendationReason | ::String), "excludeReason", converter: AWS::ResilienceHub::Converters::ExcludeRecommendationReason

    # Indicates the experiment created in FIS that was discovered by
    # Resilience Hub, which matches the recommendation.
    member latest_discovered_experiment : AWS::ResilienceHub::Experiment, "latestDiscoveredExperiment"

    # Indicates the previously implemented Amazon CloudWatch alarm
    # discovered by Resilience Hub.
    member discovered_alarm : AWS::ResilienceHub::Alarm, "discoveredAlarm"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::RecommendationStatus, RecommendationStatus,
    {Implemented, "Implemented", ""},
    {Inactive, "Inactive", ""},
    {NotImplemented, "NotImplemented", ""},
    {Excluded, "Excluded", ""},
  )

  # Defines a recommendation template created with the
  # CreateRecommendationTemplate action.
  class RecommendationTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the assessment. The format for this ARN
    # is:
    # arn:`partition`:resiliencehub:`region`:`account`:app-assessment/`app-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member assessment_arn : ::String, "assessmentArn", required: true

    # **Required.**
    # An array of strings that specify the recommendation template type or
    # types.
    #
    # Alarm
    #
    # The template is an AlarmRecommendation template.
    #
    # Sop
    #
    # The template is a SopRecommendation template.
    #
    # Test
    #
    # The template is a TestRecommendation template.
    member recommendation_types : ::Array((AWS::ResilienceHub::RenderRecommendationType | ::String)), "recommendationTypes", converter: ::JSON::ArrayConverter(AWS::ResilienceHub::Converters::RenderRecommendationType), required: true

    # **Required.**
    # Format of the recommendation template.
    #
    # CfnJson
    #
    # The template is CloudFormation JSON.
    #
    # CfnYaml
    #
    # The template is CloudFormation YAML.
    member format : (AWS::ResilienceHub::TemplateFormat | ::String), "format", converter: AWS::ResilienceHub::Converters::TemplateFormat, required: true

    # **Required.**
    # Amazon Resource Name (ARN) for the recommendation template.
    member recommendation_template_arn : ::String, "recommendationTemplateArn", required: true

    # **Required.**
    # Status of the action.
    member status : (AWS::ResilienceHub::RecommendationTemplateStatus | ::String), "status", converter: AWS::ResilienceHub::Converters::RecommendationTemplateStatus, required: true

    # **Required.**
    # Name for the recommendation template.
    member name : ::String, "name", required: true

    # The file location of the template.
    member templates_location : AWS::ResilienceHub::S3Location, "templatesLocation"

    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn"

    # Identifiers for the recommendations used in the recommendation
    # template.
    member recommendation_ids : ::Array(::String), "recommendationIds"

    # Message for the recommendation template.
    member message : ::String, "message"

    # The start time for the action.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time for the action.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # Tags assigned to the resource. A tag is a label that you assign to an
    # Amazon Web Services resource. Each tag consists of a key/value pair.
    member tags : ::Hash(::String, ::String), "tags"

    # Indicates if replacements are needed.
    member needs_replacements : ::Bool, "needsReplacements"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment_arn="
      @assessment_arn.inspect(io)
      io << ", recommendation_types="
      @recommendation_types.inspect(io)
      io << ", format="
      @format.inspect(io)
      io << ", recommendation_template_arn="
      @recommendation_template_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", templates_location="
      @templates_location.inspect(io)
      io << ", app_arn="
      @app_arn.inspect(io)
      io << ", recommendation_ids="
      @recommendation_ids.inspect(io)
      io << ", message="
      @message.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", needs_replacements="
      @needs_replacements.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::RecommendationTemplateStatus, RecommendationTemplateStatus,
    {Pending, "Pending", ""},
    {InProgress, "InProgress", ""},
    {Failed, "Failed", ""},
    {Success, "Success", ""},
  )

  # Indicates the rejected grouping recommendation.
  class RejectGroupingRecommendationEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates the identifier of the grouping recommendation.
    member grouping_recommendation_id : ::String, "groupingRecommendationId", required: true

    # Indicates the reason you had selected while rejecting a grouping
    # recommendation.
    member rejection_reason : (AWS::ResilienceHub::GroupingRecommendationRejectionReason | ::String), "rejectionReason", converter: AWS::ResilienceHub::Converters::GroupingRecommendationRejectionReason

    define_shape_methods
  end

  class RejectResourceGroupingRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # List of resource grouping recommendations you have selected to exclude
    # from your application.
    member entries : ::Array(AWS::ResilienceHub::RejectGroupingRecommendationEntry), "entries", required: true

    define_shape_methods
  end

  class RejectResourceGroupingRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # List of resource grouping recommendations that failed to get excluded
    # in your application.
    member failed_entries : ::Array(AWS::ResilienceHub::FailedGroupingRecommendationEntry), "failedEntries", required: true

    define_shape_methods
  end

  class RemoveDraftAppVersionResourceMappingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # The names of the resources you want to remove from the resource
    # mappings.
    member resource_names : ::Array(::String), "resourceNames"

    # The names of the CloudFormation stacks you want to remove from the
    # resource mappings.
    member logical_stack_names : ::Array(::String), "logicalStackNames"

    # The names of the registered applications you want to remove from the
    # resource mappings.
    member app_registry_app_names : ::Array(::String), "appRegistryAppNames"

    # The names of the resource groups you want to remove from the resource
    # mappings.
    member resource_group_names : ::Array(::String), "resourceGroupNames"

    # The names of the Terraform sources you want to remove from the
    # resource mappings.
    member terraform_source_names : ::Array(::String), "terraformSourceNames"

    # The names of the Amazon Elastic Kubernetes Service clusters and
    # namespaces you want to remove from the resource mappings.
    #
    # **Note:**
    #
    # This parameter accepts values in "eks-cluster/namespace" format.
    member eks_source_names : ::Array(::String), "eksSourceNames"

    define_shape_methods
  end

  class RemoveDraftAppVersionResourceMappingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn"

    # The version of the application.
    member app_version : ::String, "appVersion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::RenderRecommendationType, RenderRecommendationType,
    {Alarm, "Alarm", ""},
    {Sop, "Sop", ""},
    {Test, "Test", ""},
  )

  # Defines a resiliency policy.
  #
  # **Note:**
  #
  # Resilience Hub allows you to provide a value of zero for `rtoInSecs` and
  # `rpoInSecs` of your resiliency policy. But, while assessing your
  # application, the lowest possible assessment result is near zero. Hence,
  # if you provide value zero for `rtoInSecs` and `rpoInSecs`, the estimated
  # workload RTO and estimated workload RPO result will be near zero and the
  # **Compliance status** for your application will be set to **Policy
  # breached**.
  class ResiliencyPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the resiliency policy. The format for
    # this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:resiliency-policy/`policy-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member policy_arn : ::String, "policyArn"

    # The name of the policy
    member policy_name : ::String, "policyName"

    # Description of the resiliency policy.
    member policy_description : ::String, "policyDescription"

    # Specifies a high-level geographical location constraint for where your
    # resilience policy data can be stored.
    member data_location_constraint : (AWS::ResilienceHub::DataLocationConstraint | ::String), "dataLocationConstraint", converter: AWS::ResilienceHub::Converters::DataLocationConstraint

    # The tier for this resiliency policy, ranging from the highest severity
    # (`MissionCritical`) to lowest (`NonCritical`).
    member tier : (AWS::ResilienceHub::ResiliencyPolicyTier | ::String), "tier", converter: AWS::ResilienceHub::Converters::ResiliencyPolicyTier

    # Specifies the estimated cost tier of the resiliency policy.
    member estimated_cost_tier : (AWS::ResilienceHub::EstimatedCostTier | ::String), "estimatedCostTier", converter: AWS::ResilienceHub::Converters::EstimatedCostTier

    # The resiliency policy.
    member policy : ::Hash((AWS::ResilienceHub::DisruptionType | ::String), AWS::ResilienceHub::FailurePolicy), "policy", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ResilienceHub::DisruptionType, AWS::JSON::IdentityConverter(AWS::ResilienceHub::FailurePolicy))

    # Date and time when the resiliency policy was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::EpochSecondsConverter

    # Tags assigned to the resource. A tag is a label that you assign to an
    # Amazon Web Services resource. Each tag consists of a key/value pair.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_arn="
      @policy_arn.inspect(io)
      io << ", policy_name="
      @policy_name.inspect(io)
      io << ", policy_description="
      @policy_description.inspect(io)
      io << ", data_location_constraint="
      @data_location_constraint.inspect(io)
      io << ", tier="
      @tier.inspect(io)
      io << ", estimated_cost_tier="
      @estimated_cost_tier.inspect(io)
      io << ", policy="
      @policy.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::ResiliencyPolicyTier, ResiliencyPolicyTier,
    {MissionCritical, "MissionCritical", ""},
    {Critical, "Critical", ""},
    {Important, "Important", ""},
    {CoreServices, "CoreServices", ""},
    {NonCritical, "NonCritical", ""},
    {NotApplicable, "NotApplicable", ""},
  )

  # The overall resiliency score, returned as an object that includes the
  # disruption score and outage score.
  class ResiliencyScore
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The outage score for a valid key.
    member score : ::Float64, "score", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The disruption score for a valid key.
    member disruption_score : ::Hash((AWS::ResilienceHub::DisruptionType | ::String), ::Float64), "disruptionScore", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ResilienceHub::DisruptionType, AWS::JSON::Float64Converter), required: true

    # The score generated by Resilience Hub for the scoring component after
    # running an assessment.
    #
    # For example, if the `score` is 25 points, it indicates the overall
    # score of your application generated by Resilience Hub after running an
    # assessment.
    member component_score : ::Hash((AWS::ResilienceHub::ResiliencyScoreType | ::String), AWS::ResilienceHub::ScoringComponentResiliencyScore), "componentScore", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ResilienceHub::ResiliencyScoreType, AWS::JSON::IdentityConverter(AWS::ResilienceHub::ScoringComponentResiliencyScore))

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::ResiliencyScoreType, ResiliencyScoreType,
    {Compliance, "Compliance", ""},
    {Test, "Test", ""},
    {Alarm, "Alarm", ""},
    {Sop, "Sop", ""},
  )

  class ResolveAppVersionResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The version of the application.
    member app_version : ::String, "appVersion", required: true

    define_shape_methods
  end

  class ResolveAppVersionResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The version of the application.
    member app_version : ::String, "appVersion", required: true

    # **Required.**
    # The identifier for a specific resolution.
    member resolution_id : ::String, "resolutionId", required: true

    # **Required.**
    # Status of the action.
    member status : (AWS::ResilienceHub::ResourceResolutionStatusType | ::String), "status", converter: AWS::ResilienceHub::Converters::ResourceResolutionStatusType, required: true

    define_shape_methods
  end

  # Indicates the resources that have drifted in the current application
  # version.
  class ResourceDrift
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the application whose resources have
    # drifted. The format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app-assessment/`app-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn"

    # Version of the application whose resources have drifted.
    member app_version : ::String, "appVersion"

    # Reference identifier of the resource drift.
    member reference_id : ::String, "referenceId"

    # Identifier of the drifted resource.
    member resource_identifier : AWS::ResilienceHub::ResourceIdentifier, "resourceIdentifier"

    # Indicates if the resource was added or removed.
    member diff_type : (AWS::ResilienceHub::DifferenceType | ::String), "diffType", converter: AWS::ResilienceHub::Converters::DifferenceType

    define_shape_methods
  end

  # Defines application resource errors.
  class ResourceError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifier of the logical resource.
    member logical_resource_id : ::String, "logicalResourceId"

    # Identifier of the physical resource.
    member physical_resource_id : ::String, "physicalResourceId"

    # This is the error message.
    member reason : ::String, "reason"

    define_shape_methods
  end

  # A list of errors retrieving an application's resources.
  class ResourceErrorsDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of errors retrieving an application's resources.
    member resource_errors : ::Array(AWS::ResilienceHub::ResourceError), "resourceErrors"

    # This indicates if there are more errors not listed in the
    # `resourceErrors` list.
    member has_more_errors : ::Bool, "hasMoreErrors"

    define_shape_methods
  end

  # Defines a resource identifier for the drifted resource.
  class ResourceIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Logical identifier of the drifted resource.
    member logical_resource_id : AWS::ResilienceHub::LogicalResourceId, "logicalResourceId"

    # Type of the drifted resource.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::ResourceImportStatusType, ResourceImportStatusType,
    {Pending, "Pending", ""},
    {InProgress, "InProgress", ""},
    {Failed, "Failed", ""},
    {Success, "Success", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::ResourceImportStrategyType, ResourceImportStrategyType,
    {AddOnly, "AddOnly", ""},
    {ReplaceAll, "ReplaceAll", ""},
  )

  # Defines a resource mapping.
  class ResourceMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the type of resource mapping.
    member mapping_type : (AWS::ResilienceHub::ResourceMappingType | ::String), "mappingType", converter: AWS::ResilienceHub::Converters::ResourceMappingType, required: true

    # **Required.**
    # Identifier of the physical resource.
    member physical_resource_id : AWS::ResilienceHub::PhysicalResourceId, "physicalResourceId", required: true

    # Name of the resource that this resource is mapped to when the
    # `mappingType` is `Resource`.
    member resource_name : ::String, "resourceName"

    # Name of the CloudFormation stack this resource is mapped to when the
    # `mappingType` is `CfnStack`.
    member logical_stack_name : ::String, "logicalStackName"

    # Name of the application this resource is mapped to when the
    # `mappingType` is `AppRegistryApp`.
    member app_registry_app_name : ::String, "appRegistryAppName"

    # Name of the Resource Groups that this resource is mapped to when the
    # `mappingType` is `ResourceGroup`.
    member resource_group_name : ::String, "resourceGroupName"

    # Name of the Terraform source that this resource is mapped to when the
    # `mappingType` is `Terraform`.
    member terraform_source_name : ::String, "terraformSourceName"

    # Name of the Amazon Elastic Kubernetes Service cluster and namespace
    # that this resource is mapped to when the `mappingType` is `EKS`.
    #
    # **Note:**
    #
    # This parameter accepts values in "eks-cluster/namespace" format.
    member eks_source_name : ::String, "eksSourceName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::ResourceMappingType, ResourceMappingType,
    {CfnStack, "CfnStack", ""},
    {Resource, "Resource", ""},
    {AppRegistryApp, "AppRegistryApp", ""},
    {ResourceGroup, "ResourceGroup", ""},
    {Terraform, "Terraform", ""},
    {Eks, "EKS", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The identifier of the resource that the exception applies to.
    member resource_id : ::String, "resourceId"

    # The type of the resource that the exception applies to.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # This exception occurs when the specified resource could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::ResourceResolutionStatusType, ResourceResolutionStatusType,
    {Pending, "Pending", ""},
    {InProgress, "InProgress", ""},
    {Failed, "Failed", ""},
    {Success, "Success", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::ResourceSourceType, ResourceSourceType,
    {AppTemplate, "AppTemplate", ""},
    {Discovered, "Discovered", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::ResourcesGroupingRecGenStatusType, ResourcesGroupingRecGenStatusType,
    {Pending, "Pending", ""},
    {InProgress, "InProgress", ""},
    {Failed, "Failed", ""},
    {Success, "Success", ""},
  )

  # The location of the Amazon S3 bucket.
  class S3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon S3 bucket.
    member bucket : ::String, "bucket"

    # The prefix for the Amazon S3 bucket.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # Resiliency score of each scoring component. For more information about
  # scoring component, see [Calculating resiliency
  # score](https://docs.aws.amazon.com/resilience-hub/latest/userguide/calculate-score.html).
  class ScoringComponentResiliencyScore
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Resiliency score points given for the scoring component. The score is
    # always less than or equal to the `possibleScore`.
    member score : ::Float64, "score", default: 0.0, converter: AWS::JSON::Float64Converter

    # Maximum possible score that can be obtained for the scoring component.
    #
    # For example, if the `possibleScore` is 20 points, it indicates the
    # maximum possible score you can achieve for the scoring component when
    # you run a new assessment after implementing all the Resilience Hub
    # recommendations.
    member possible_score : ::Float64, "possibleScore", default: 0.0, converter: AWS::JSON::Float64Converter

    # Number of recommendations that must be implemented to obtain the
    # maximum possible score for the scoring component. For SOPs, alarms,
    # and tests, these are the number of recommendations that must be
    # implemented. For compliance, these are the number of Application
    # Components that have breached the resiliency policy.
    #
    # For example, if the `outstandingCount` for Alarms coverage scoring
    # component is 5, it indicates that 5 Amazon CloudWatch alarms need to
    # be implemented to achieve the maximum possible score.
    member outstanding_count : ::Int64, "outstandingCount", default: 0_i64

    # Number of recommendations that were excluded from the assessment.
    #
    # For example, if the `excludedCount` for Alarms coverage scoring
    # component is 7, it indicates that 7 Amazon CloudWatch alarms are
    # excluded from the assessment.
    member excluded_count : ::Int64, "excludedCount", default: 0_i64

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception occurs when you have exceeded your service quota. To
  # perform the requested action, remove some of the relevant resources, or
  # use Service Quotas to request a service quota increase.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Defines a standard operating procedure (SOP) recommendation.
  class SopRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service type.
    member service_type : (AWS::ResilienceHub::SopServiceType | ::String), "serviceType", converter: AWS::ResilienceHub::Converters::SopServiceType, required: true

    # **Required.**
    # Identifier for the SOP recommendation.
    member recommendation_id : ::String, "recommendationId", required: true

    # **Required.**
    # Reference identifier for the SOP recommendation.
    member reference_id : ::String, "referenceId", required: true

    # Name of the Application Component.
    member app_component_name : ::String, "appComponentName"

    # Description of the SOP recommendation.
    member description : ::String, "description"

    # Name of the SOP recommendation.
    member name : ::String, "name"

    # The recommendation items.
    member items : ::Array(AWS::ResilienceHub::RecommendationItem), "items"

    # Prerequisite for the SOP recommendation.
    member prerequisite : ::String, "prerequisite"

    # Status of the recommended standard operating procedure.
    member recommendation_status : (AWS::ResilienceHub::RecommendationStatus | ::String), "recommendationStatus", converter: AWS::ResilienceHub::Converters::RecommendationStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::SopServiceType, SopServiceType,
    {Ssm, "SSM", ""},
  )

  # Indicates the sorting order of the fields in the metrics.
  class Sort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates the order in which you want to sort the metrics. By default,
    # the list is sorted in ascending order. To sort the list in descending
    # order, set this field to False.
    member field : ::String, "field", required: true

    # Indicates the name or identifier of the field or attribute that should
    # be used as the basis for sorting the metrics.
    member ascending : ::Bool, "ascending"

    define_shape_methods
  end

  class StartAppAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The version of the application.
    member app_version : ::String, "appVersion", required: true

    # **Required.**
    # The name for the assessment.
    member assessment_name : ::String, "assessmentName", required: true

    # Used for an idempotency token. A client token is a unique,
    # case-sensitive string of up to 64 ASCII characters. You should not
    # reuse the same client token for other API requests.
    member client_token : ::String, "clientToken"

    # Tags assigned to the resource. A tag is a label that you assign to an
    # Amazon Web Services resource. Each tag consists of a key/value pair.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_arn="
      @app_arn.inspect(io)
      io << ", app_version="
      @app_version.inspect(io)
      io << ", assessment_name="
      @assessment_name.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartAppAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The assessment created.
    member assessment : AWS::ResilienceHub::AppAssessment, "assessment", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartMetricsExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # (Optional) Specifies the name of the Amazon Simple Storage Service
    # bucket where the exported metrics will be stored.
    member bucket_name : ::String, "bucketName"

    # Used for an idempotency token. A client token is a unique,
    # case-sensitive string of up to 64 ASCII characters. You should not
    # reuse the same client token for other API requests.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartMetricsExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Identifier of the metrics export task.
    member metrics_export_id : ::String, "metricsExportId", required: true

    # **Required.**
    # Indicates the status of the metrics export task.
    member status : (AWS::ResilienceHub::MetricsExportStatusType | ::String), "status", converter: AWS::ResilienceHub::Converters::MetricsExportStatusType, required: true

    define_shape_methods
  end

  class StartResourceGroupingRecommendationTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    define_shape_methods
  end

  class StartResourceGroupingRecommendationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Identifier of the grouping recommendation task.
    member grouping_id : ::String, "groupingId", required: true

    # **Required.**
    # Status of the action.
    member status : (AWS::ResilienceHub::ResourcesGroupingRecGenStatusType | ::String), "status", converter: AWS::ResilienceHub::Converters::ResourcesGroupingRecGenStatusType, required: true

    # Error that occurred while executing a grouping recommendation task.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags to assign to the resource. Each tag consists of a key/value
    # pair.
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

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::TemplateFormat, TemplateFormat,
    {CfnYaml, "CfnYaml", ""},
    {CfnJson, "CfnJson", ""},
  )

  # The Terraform s3 state file you need to import.
  class TerraformSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL of the Terraform s3 state file you need to import.
    member s3_state_file_url : ::String, "s3StateFileUrl", required: true

    define_shape_methods
  end

  # Defines a test recommendation.
  class TestRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Reference identifier for the test recommendation.
    member reference_id : ::String, "referenceId", required: true

    # Identifier for the test recommendation.
    member recommendation_id : ::String, "recommendationId"

    # Indicates the identifier of the AppComponent.
    member app_component_id : ::String, "appComponentId"

    # Name of the Application Component.
    member app_component_name : ::String, "appComponentName"

    # Name of the test recommendation.
    member name : ::String, "name"

    # Intent of the test recommendation.
    member intent : ::String, "intent"

    # Level of risk for this test recommendation.
    member risk : (AWS::ResilienceHub::TestRisk | ::String), "risk", converter: AWS::ResilienceHub::Converters::TestRisk

    # Type of test recommendation.
    member type_ : (AWS::ResilienceHub::TestType | ::String), "type", converter: AWS::ResilienceHub::Converters::TestType

    # Description for the test recommendation.
    member description : ::String, "description"

    # The test recommendation items.
    member items : ::Array(AWS::ResilienceHub::RecommendationItem), "items"

    # Prerequisite of the test recommendation.
    member prerequisite : ::String, "prerequisite"

    # A list of recommended alarms that are used in the test and must be
    # exported before or with the test.
    member depends_on_alarms : ::Array(::String), "dependsOnAlarms"

    # Status of the recommended test.
    member recommendation_status : (AWS::ResilienceHub::RecommendationStatus | ::String), "recommendationStatus", converter: AWS::ResilienceHub::Converters::RecommendationStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::TestRisk, TestRisk,
    {Small, "Small", ""},
    {Medium, "Medium", ""},
    {High, "High", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ResilienceHub::TestType, TestType,
    {Software, "Software", ""},
    {Hardware, "Hardware", ""},
    {Az, "AZ", ""},
    {Region, "Region", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The number of seconds to wait before retrying the operation.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # This exception occurs when you have exceeded the limit on the number of
  # requests per second.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Defines a resource that is not supported by Resilience Hub.
  class UnsupportedResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Logical resource identifier for the unsupported resource.
    member logical_resource_id : AWS::ResilienceHub::LogicalResourceId, "logicalResourceId", required: true

    # **Required.**
    # Physical resource identifier for the unsupported resource.
    member physical_resource_id : AWS::ResilienceHub::PhysicalResourceId, "physicalResourceId", required: true

    # **Required.**
    # The type of resource.
    member resource_type : ::String, "resourceType", required: true

    # The status of the unsupported resource.
    member unsupported_resource_status : ::String, "unsupportedResourceStatus"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The keys of the tags you want to remove.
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

  class UpdateAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # The optional description for an app.
    member description : ::String, "description"

    # Amazon Resource Name (ARN) of the resiliency policy. The format for
    # this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:resiliency-policy/`policy-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member policy_arn : ::String, "policyArn"

    # Specifies if the resiliency policy ARN should be cleared.
    member clear_resiliency_policy_arn : ::Bool, "clearResiliencyPolicyArn"

    # Assessment execution schedule with 'Daily' or 'Disabled' values.
    member assessment_schedule : (AWS::ResilienceHub::AppAssessmentScheduleType | ::String), "assessmentSchedule", converter: AWS::ResilienceHub::Converters::AppAssessmentScheduleType

    # Defines the roles and credentials that Resilience Hub would use while
    # creating an application, importing its resources, and running an
    # assessment.
    member permission_model : AWS::ResilienceHub::PermissionModel, "permissionModel"

    # The list of events you would like to subscribe and get notification
    # for. Currently, Resilience Hub supports notifications only for **Drift
    # detected** and **Scheduled assessment failure** events.
    member event_subscriptions : ::Array(AWS::ResilienceHub::EventSubscription), "eventSubscriptions"

    define_shape_methods
  end

  class UpdateAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The specified application, returned as an object with details
    # including compliance status, creation time, description, resiliency
    # score, and more.
    member app : AWS::ResilienceHub::App, "app", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAppVersionAppComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Identifier of the Application Component.
    member id : ::String, "id", required: true

    # Name of the Application Component.
    member name : ::String, "name"

    # Type of Application Component. For more information about the types of
    # Application Component, see [Grouping resources in an
    # AppComponent](https://docs.aws.amazon.com/resilience-hub/latest/userguide/AppComponent.grouping.html).
    member type_ : ::String, "type"

    # Currently, there is no supported additional information for
    # Application Components.
    member additional_info : ::Hash(::String, ::Array(::String)), "additionalInfo"

    define_shape_methods
  end

  class UpdateAppVersionAppComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Resilience Hub application version.
    member app_version : ::String, "appVersion", required: true

    # List of Application Components that belong to this resource.
    member app_component : AWS::ResilienceHub::AppComponent, "appComponent"

    define_shape_methods
  end

  class UpdateAppVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # Additional configuration parameters for an Resilience Hub application.
    # If you want to implement `additionalInfo` through the Resilience Hub
    # console rather than using an API call, see [Configure the application
    # configuration
    # parameters](https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html).
    #
    # **Note:**
    #
    # Currently, this parameter accepts a key-value mapping (in a string
    # format) of only one failover region and one associated account.
    #
    # Key: `"failover-regions"`
    #
    # Value: `"[{"region":"", "accounts":[{"id":""}]}]"`
    member additional_info : ::Hash(::String, ::Array(::String)), "additionalInfo"

    define_shape_methods
  end

  class UpdateAppVersionResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # Name of the resource.
    member resource_name : ::String, "resourceName"

    # Logical identifier of the resource.
    member logical_resource_id : AWS::ResilienceHub::LogicalResourceId, "logicalResourceId"

    # Physical identifier of the resource.
    member physical_resource_id : ::String, "physicalResourceId"

    # Amazon Web Services region that owns the physical resource.
    member aws_region : ::String, "awsRegion"

    # Amazon Web Services account that owns the physical resource.
    member aws_account_id : ::String, "awsAccountId"

    # Type of resource.
    member resource_type : ::String, "resourceType"

    # List of Application Components that this resource belongs to. If an
    # Application Component is not part of the Resilience Hub application,
    # it will be added.
    member app_components : ::Array(::String), "appComponents"

    # Currently, there is no supported additional information for resources.
    member additional_info : ::Hash(::String, ::Array(::String)), "additionalInfo"

    # Indicates if a resource is excluded from an Resilience Hub
    # application.
    #
    # **Note:**
    #
    # You can exclude only imported resources from an Resilience Hub
    # application.
    member excluded : ::Bool, "excluded"

    define_shape_methods
  end

  class UpdateAppVersionResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Resilience Hub application version.
    member app_version : ::String, "appVersion", required: true

    # Defines a physical resource. A physical resource is a resource that
    # exists in your account. It can be identified using an Amazon Resource
    # Name (ARN) or a Resilience Hub-native identifier.
    member physical_resource : AWS::ResilienceHub::PhysicalResource, "physicalResource"

    define_shape_methods
  end

  class UpdateAppVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Resilience Hub application. The
    # format for this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:app/`app-id`. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # Resilience Hub application version.
    member app_version : ::String, "appVersion", required: true

    # Additional configuration parameters for an Resilience Hub application.
    # If you want to implement `additionalInfo` through the Resilience Hub
    # console rather than using an API call, see [Configure the application
    # configuration
    # parameters](https://docs.aws.amazon.com/resilience-hub/latest/userguide/app-config-param.html).
    #
    # **Note:**
    #
    # Currently, this parameter supports only failover region and account.
    member additional_info : ::Hash(::String, ::Array(::String)), "additionalInfo"

    define_shape_methods
  end

  # Defines the operational recommendation item that needs a status update.
  class UpdateRecommendationStatusItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Resource identifier of the operational recommendation item.
    member resource_id : ::String, "resourceId"

    # Identifier of the target Amazon Web Services account.
    member target_account_id : ::String, "targetAccountId"

    # Identifier of the target Amazon Web Services Region.
    member target_region : ::String, "targetRegion"

    define_shape_methods
  end

  # Defines the operational recommendation item that is to be included or
  # excluded.
  class UpdateRecommendationStatusRequestEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An identifier for an entry in this batch that is used to communicate
    # the result.
    #
    # **Note:**
    #
    # The `entryId`s of a batch request need to be unique within a request.
    member entry_id : ::String, "entryId", required: true

    # **Required.**
    # Reference identifier of the operational recommendation item.
    member reference_id : ::String, "referenceId", required: true

    # **Required.**
    # Indicates if the operational recommendation needs to be excluded. If
    # set to True, the operational recommendation will be excluded.
    member excluded : ::Bool, "excluded", required: true

    # The operational recommendation item.
    member item : AWS::ResilienceHub::UpdateRecommendationStatusItem, "item"

    # Indicates the identifier of the AppComponent.
    member app_component_id : ::String, "appComponentId"

    # Indicates the reason for excluding an operational recommendation.
    member exclude_reason : (AWS::ResilienceHub::ExcludeRecommendationReason | ::String), "excludeReason", converter: AWS::ResilienceHub::Converters::ExcludeRecommendationReason

    define_shape_methods
  end

  class UpdateResiliencyPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the resiliency policy. The format for
    # this ARN is:
    # arn:`partition`:resiliencehub:`region`:`account`:resiliency-policy/`policy-id`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference* guide.
    member policy_arn : ::String, "policyArn", required: true

    # Name of the resiliency policy.
    member policy_name : ::String, "policyName"

    # Description of the resiliency policy.
    member policy_description : ::String, "policyDescription"

    # Specifies a high-level geographical location constraint for where your
    # resilience policy data can be stored.
    member data_location_constraint : (AWS::ResilienceHub::DataLocationConstraint | ::String), "dataLocationConstraint", converter: AWS::ResilienceHub::Converters::DataLocationConstraint

    # The tier for this resiliency policy, ranging from the highest severity
    # (`MissionCritical`) to lowest (`NonCritical`).
    member tier : (AWS::ResilienceHub::ResiliencyPolicyTier | ::String), "tier", converter: AWS::ResilienceHub::Converters::ResiliencyPolicyTier

    # Resiliency policy to be created, including the recovery time objective
    # (RTO) and recovery point objective (RPO) in seconds.
    member policy : ::Hash((AWS::ResilienceHub::DisruptionType | ::String), AWS::ResilienceHub::FailurePolicy), "policy", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ResilienceHub::DisruptionType, AWS::JSON::IdentityConverter(AWS::ResilienceHub::FailurePolicy))

    define_shape_methods
  end

  class UpdateResiliencyPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resiliency policy that was updated, including the recovery time
    # objective (RTO) and recovery point objective (RPO) in seconds.
    member policy : AWS::ResilienceHub::ResiliencyPolicy, "policy", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception occurs when a request is not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
