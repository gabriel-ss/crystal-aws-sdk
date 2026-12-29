require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Inspector
  ::AWS::Core.define_aws_enum(::AWS::Inspector::AccessDeniedErrorCode, AccessDeniedErrorCode,
    {AccessDeniedToAssessmentTarget, "ACCESS_DENIED_TO_ASSESSMENT_TARGET", ""},
    {AccessDeniedToAssessmentTemplate, "ACCESS_DENIED_TO_ASSESSMENT_TEMPLATE", ""},
    {AccessDeniedToAssessmentRun, "ACCESS_DENIED_TO_ASSESSMENT_RUN", ""},
    {AccessDeniedToFinding, "ACCESS_DENIED_TO_FINDING", ""},
    {AccessDeniedToResourceGroup, "ACCESS_DENIED_TO_RESOURCE_GROUP", ""},
    {AccessDeniedToRulesPackage, "ACCESS_DENIED_TO_RULES_PACKAGE", ""},
    {AccessDeniedToSnsTopic, "ACCESS_DENIED_TO_SNS_TOPIC", ""},
    {AccessDeniedToIamRole, "ACCESS_DENIED_TO_IAM_ROLE", ""},
  )

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details of the exception error.
    member message : ::String, "message"

    # **Required.**
    # Code that indicates the type of error that is generated.
    member error_code : (AWS::Inspector::AccessDeniedErrorCode | ::String), "errorCode", converter: AWS::Inspector::Converters::AccessDeniedErrorCode

    # **Required.**
    # You can immediately retry your request.
    member can_retry : ::Bool, "canRetry"

    define_shape_methods
  end

  # You do not have required permissions to access the requested resource.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  class AddAttributesToFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARNs that specify the findings that you want to assign attributes
    # to.
    member finding_arns : ::Array(::String), "findingArns", required: true

    # **Required.**
    # The array of attributes that you want to assign to specified findings.
    member attributes : ::Array(AWS::Inspector::Attribute), "attributes", required: true

    define_shape_methods
  end

  class AddAttributesToFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Attribute details that cannot be described. An error code is provided
    # for each failed item.
    member failed_items : ::Hash(::String, AWS::Inspector::FailedItemDetails), "failedItems", required: true

    define_shape_methods
  end

  # Used in the exception error that is thrown if you start an assessment
  # run for an assessment target that includes an EC2 instance that is
  # already participating in another started assessment run.
  class AgentAlreadyRunningAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the agent that is running on an EC2 instance that is already
    # participating in another started assessment run.
    member agent_id : ::String, "agentId", required: true

    # **Required.**
    # The ARN of the assessment run that has already been started.
    member assessment_run_arn : ::String, "assessmentRunArn", required: true

    define_shape_methods
  end

  # Contains information about an Amazon Inspector agent. This data type is
  # used as a request parameter in the ListAssessmentRunAgents action.
  class AgentFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current health state of the agent. Values can be set to
    # **HEALTHY** or **UNHEALTHY**.
    member agent_healths : ::Array((AWS::Inspector::AgentHealth | ::String)), "agentHealths", converter: ::JSON::ArrayConverter(AWS::Inspector::Converters::AgentHealth), required: true

    # **Required.**
    # The detailed health state of the agent. Values can be set to **IDLE**,
    # **RUNNING**, **SHUTDOWN**, **UNHEALTHY**, **THROTTLED**, and
    # **UNKNOWN**.
    member agent_health_codes : ::Array((AWS::Inspector::AgentHealthCode | ::String)), "agentHealthCodes", converter: ::JSON::ArrayConverter(AWS::Inspector::Converters::AgentHealthCode), required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector::AgentHealth, AgentHealth,
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
    {Unknown, "UNKNOWN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector::AgentHealthCode, AgentHealthCode,
    {Idle, "IDLE", ""},
    {Running, "RUNNING", ""},
    {Shutdown, "SHUTDOWN", ""},
    {Unhealthy, "UNHEALTHY", ""},
    {Throttled, "THROTTLED", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # Used as a response element in the PreviewAgents action.
  class AgentPreview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the EC2 instance where the agent is installed.
    member agent_id : ::String, "agentId", required: true

    # The hostname of the EC2 instance on which the Amazon Inspector Agent
    # is installed.
    member hostname : ::String, "hostname"

    # The Auto Scaling group for the EC2 instance where the agent is
    # installed.
    member auto_scaling_group : ::String, "autoScalingGroup"

    # The health status of the Amazon Inspector Agent.
    member agent_health : (AWS::Inspector::AgentHealth | ::String), "agentHealth", converter: AWS::Inspector::Converters::AgentHealth

    # The version of the Amazon Inspector Agent.
    member agent_version : ::String, "agentVersion"

    # The operating system running on the EC2 instance on which the Amazon
    # Inspector Agent is installed.
    member operating_system : ::String, "operatingSystem"

    # The kernel version of the operating system running on the EC2 instance
    # on which the Amazon Inspector Agent is installed.
    member kernel_version : ::String, "kernelVersion"

    # The IP address of the EC2 instance on which the Amazon Inspector Agent
    # is installed.
    member ipv4_address : ::String, "ipv4Address"

    define_shape_methods
  end

  struct AgentsAlreadyRunningAssessmentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details of the exception error.
    member message : ::String, "message"

    # **Required.**
    member agents : ::Array(AWS::Inspector::AgentAlreadyRunningAssessment), "agents"

    # **Required.**
    member agents_truncated : ::Bool, "agentsTruncated"

    # **Required.**
    # You can immediately retry your request.
    member can_retry : ::Bool, "canRetry"

    define_shape_methods
  end

  # You started an assessment run, but one of the instances is already
  # participating in another assessment run.
  class AgentsAlreadyRunningAssessmentException < ServiceError
    json_error AgentsAlreadyRunningAssessmentExceptionPayload, message: message, message_key: "message"
  end

  # A snapshot of an Amazon Inspector assessment run that contains the
  # findings of the assessment run .
  #
  # Used as the response element in the DescribeAssessmentRuns action.
  class AssessmentRun
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the assessment run.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The auto-generated name for the assessment run.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the assessment template that is associated with the
    # assessment run.
    member assessment_template_arn : ::String, "assessmentTemplateArn", required: true

    # **Required.**
    # The state of the assessment run.
    member state : (AWS::Inspector::AssessmentRunState | ::String), "state", converter: AWS::Inspector::Converters::AssessmentRunState, required: true

    # **Required.**
    # The duration of the assessment run.
    member duration_in_seconds : ::Int32, "durationInSeconds", required: true

    # **Required.**
    # The rules packages selected for the assessment run.
    member rules_package_arns : ::Array(::String), "rulesPackageArns", required: true

    # **Required.**
    # The user-defined attributes that are assigned to every generated
    # finding.
    member user_attributes_for_findings : ::Array(AWS::Inspector::Attribute), "userAttributesForFindings", required: true

    # **Required.**
    # The time when StartAssessmentRun was called.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The last time when the assessment run's state changed.
    member state_changed_at : ::Time, "stateChangedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A Boolean value (true or false) that specifies whether the process of
    # collecting data from the agents is completed.
    member data_collected : ::Bool, "dataCollected", required: true

    # **Required.**
    # A list of the assessment run state changes.
    member state_changes : ::Array(AWS::Inspector::AssessmentRunStateChange), "stateChanges", required: true

    # **Required.**
    # A list of notifications for the event subscriptions. A notification
    # about a particular generated finding is added to this list only once.
    member notifications : ::Array(AWS::Inspector::AssessmentRunNotification), "notifications", required: true

    # **Required.**
    # Provides a total count of generated findings per severity.
    member finding_counts : ::Hash((AWS::Inspector::Severity | ::String), ::Int32), "findingCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Inspector::Severity, AWS::JSON::IdentityConverter(::Int32)), required: true

    # The time when StartAssessmentRun was called.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The assessment run completion time that corresponds to the rules
    # packages evaluation completion time or failure.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains information about an Amazon Inspector agent. This data type is
  # used as a response element in the ListAssessmentRunAgents action.
  class AssessmentRunAgent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The AWS account of the EC2 instance where the agent is installed.
    member agent_id : ::String, "agentId", required: true

    # **Required.**
    # The ARN of the assessment run that is associated with the agent.
    member assessment_run_arn : ::String, "assessmentRunArn", required: true

    # **Required.**
    # The current health state of the agent.
    member agent_health : (AWS::Inspector::AgentHealth | ::String), "agentHealth", converter: AWS::Inspector::Converters::AgentHealth, required: true

    # **Required.**
    # The detailed health state of the agent.
    member agent_health_code : (AWS::Inspector::AgentHealthCode | ::String), "agentHealthCode", converter: AWS::Inspector::Converters::AgentHealthCode, required: true

    # **Required.**
    # The Amazon Inspector application data metrics that are collected by
    # the agent.
    member telemetry_metadata : ::Array(AWS::Inspector::TelemetryMetadata), "telemetryMetadata", required: true

    # The description for the agent health code.
    member agent_health_details : ::String, "agentHealthDetails"

    # The Auto Scaling group of the EC2 instance that is specified by the
    # agent ID.
    member auto_scaling_group : ::String, "autoScalingGroup"

    define_shape_methods
  end

  # Used as the request parameter in the ListAssessmentRuns action.
  class AssessmentRunFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # For a record to match a filter, an explicit value or a string
    # containing a wildcard that is specified for this data type property
    # must match the value of the **assessmentRunName** property of the
    # AssessmentRun data type.
    member name_pattern : ::String, "namePattern"

    # For a record to match a filter, one of the values specified for this
    # data type property must be the exact match of the value of the
    # **assessmentRunState** property of the AssessmentRun data type.
    member states : ::Array((AWS::Inspector::AssessmentRunState | ::String)), "states", converter: ::JSON::ArrayConverter(AWS::Inspector::Converters::AssessmentRunState)

    # For a record to match a filter, the value that is specified for this
    # data type property must inclusively match any value between the
    # specified minimum and maximum values of the **durationInSeconds**
    # property of the AssessmentRun data type.
    member duration_range : AWS::Inspector::DurationRange, "durationRange"

    # For a record to match a filter, the value that is specified for this
    # data type property must be contained in the list of values of the
    # **rulesPackages** property of the AssessmentRun data type.
    member rules_package_arns : ::Array(::String), "rulesPackageArns"

    # For a record to match a filter, the value that is specified for this
    # data type property must inclusively match any value between the
    # specified minimum and maximum values of the **startTime** property of
    # the AssessmentRun data type.
    member start_time_range : AWS::Inspector::TimestampRange, "startTimeRange"

    # For a record to match a filter, the value that is specified for this
    # data type property must inclusively match any value between the
    # specified minimum and maximum values of the **completedAt** property
    # of the AssessmentRun data type.
    member completion_time_range : AWS::Inspector::TimestampRange, "completionTimeRange"

    # For a record to match a filter, the value that is specified for this
    # data type property must match the **stateChangedAt** property of the
    # AssessmentRun data type.
    member state_change_time_range : AWS::Inspector::TimestampRange, "stateChangeTimeRange"

    define_shape_methods
  end

  struct AssessmentRunInProgressExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details of the exception error.
    member message : ::String, "message"

    # **Required.**
    # The ARNs of the assessment runs that are currently in progress.
    member assessment_run_arns : ::Array(::String), "assessmentRunArns"

    # **Required.**
    # Boolean value that indicates whether the ARN list of the assessment
    # runs is truncated.
    member assessment_run_arns_truncated : ::Bool, "assessmentRunArnsTruncated"

    # **Required.**
    # You can immediately retry your request.
    member can_retry : ::Bool, "canRetry"

    define_shape_methods
  end

  # You cannot perform a specified action if an assessment run is currently
  # in progress.
  class AssessmentRunInProgressException < ServiceError
    json_error AssessmentRunInProgressExceptionPayload, message: message, message_key: "message"
  end

  # Used as one of the elements of the AssessmentRun data type.
  class AssessmentRunNotification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date of the notification.
    member date : ::Time, "date", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The event for which a notification is sent.
    member event : (AWS::Inspector::InspectorEvent | ::String), "event", converter: AWS::Inspector::Converters::InspectorEvent, required: true

    # **Required.**
    # The Boolean value that specifies whether the notification represents
    # an error.
    member error : ::Bool, "error", required: true

    # The message included in the notification.
    member message : ::String, "message"

    # The SNS topic to which the SNS notification is sent.
    member sns_topic_arn : ::String, "snsTopicArn"

    # The status code of the SNS notification.
    member sns_publish_status_code : (AWS::Inspector::AssessmentRunNotificationSnsStatusCode | ::String), "snsPublishStatusCode", converter: AWS::Inspector::Converters::AssessmentRunNotificationSnsStatusCode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector::AssessmentRunNotificationSnsStatusCode, AssessmentRunNotificationSnsStatusCode,
    {Success, "SUCCESS", ""},
    {TopicDoesNotExist, "TOPIC_DOES_NOT_EXIST", ""},
    {AccessDenied, "ACCESS_DENIED", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector::AssessmentRunState, AssessmentRunState,
    {Created, "CREATED", ""},
    {StartDataCollectionPending, "START_DATA_COLLECTION_PENDING", ""},
    {StartDataCollectionInProgress, "START_DATA_COLLECTION_IN_PROGRESS", ""},
    {CollectingData, "COLLECTING_DATA", ""},
    {StopDataCollectionPending, "STOP_DATA_COLLECTION_PENDING", ""},
    {DataCollected, "DATA_COLLECTED", ""},
    {StartEvaluatingRulesPending, "START_EVALUATING_RULES_PENDING", ""},
    {EvaluatingRules, "EVALUATING_RULES", ""},
    {Failed, "FAILED", ""},
    {Error, "ERROR", ""},
    {Completed, "COMPLETED", ""},
    {CompletedWithErrors, "COMPLETED_WITH_ERRORS", ""},
    {Canceled, "CANCELED", ""},
  )

  # Used as one of the elements of the AssessmentRun data type.
  class AssessmentRunStateChange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The last time the assessment run state changed.
    member state_changed_at : ::Time, "stateChangedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The assessment run state.
    member state : (AWS::Inspector::AssessmentRunState | ::String), "state", converter: AWS::Inspector::Converters::AssessmentRunState, required: true

    define_shape_methods
  end

  # Contains information about an Amazon Inspector application. This data
  # type is used as the response element in the DescribeAssessmentTargets
  # action.
  class AssessmentTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the Amazon Inspector assessment target.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the Amazon Inspector assessment target.
    member name : ::String, "name", required: true

    # **Required.**
    # The time at which the assessment target is created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time at which UpdateAssessmentTarget is called.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The ARN that specifies the resource group that is associated with the
    # assessment target.
    member resource_group_arn : ::String, "resourceGroupArn"

    define_shape_methods
  end

  # Used as the request parameter in the ListAssessmentTargets action.
  class AssessmentTargetFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # For a record to match a filter, an explicit value or a string that
    # contains a wildcard that is specified for this data type property must
    # match the value of the **assessmentTargetName** property of the
    # AssessmentTarget data type.
    member assessment_target_name_pattern : ::String, "assessmentTargetNamePattern"

    define_shape_methods
  end

  # Contains information about an Amazon Inspector assessment template. This
  # data type is used as the response element in the
  # DescribeAssessmentTemplates action.
  class AssessmentTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the assessment template.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the assessment template.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the assessment target that corresponds to this assessment
    # template.
    member assessment_target_arn : ::String, "assessmentTargetArn", required: true

    # **Required.**
    # The duration in seconds specified for this assessment template. The
    # default value is 3600 seconds (one hour). The maximum value is 86400
    # seconds (one day).
    member duration_in_seconds : ::Int32, "durationInSeconds", required: true

    # **Required.**
    # The rules packages that are specified for this assessment template.
    member rules_package_arns : ::Array(::String), "rulesPackageArns", required: true

    # **Required.**
    # The user-defined attributes that are assigned to every generated
    # finding from the assessment run that uses this assessment template.
    member user_attributes_for_findings : ::Array(AWS::Inspector::Attribute), "userAttributesForFindings", required: true

    # **Required.**
    # The number of existing assessment runs associated with this assessment
    # template. This value can be zero or a positive integer.
    member assessment_run_count : ::Int32, "assessmentRunCount", required: true

    # **Required.**
    # The time at which the assessment template is created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The Amazon Resource Name (ARN) of the most recent assessment run
    # associated with this assessment template. This value exists only when
    # the value of assessmentRunCount is greaterpa than zero.
    member last_assessment_run_arn : ::String, "lastAssessmentRunArn"

    define_shape_methods
  end

  # Used as the request parameter in the ListAssessmentTemplates action.
  class AssessmentTemplateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # For a record to match a filter, an explicit value or a string that
    # contains a wildcard that is specified for this data type property must
    # match the value of the **assessmentTemplateName** property of the
    # AssessmentTemplate data type.
    member name_pattern : ::String, "namePattern"

    # For a record to match a filter, the value specified for this data type
    # property must inclusively match any value between the specified
    # minimum and maximum values of the **durationInSeconds** property of
    # the AssessmentTemplate data type.
    member duration_range : AWS::Inspector::DurationRange, "durationRange"

    # For a record to match a filter, the values that are specified for this
    # data type property must be contained in the list of values of the
    # **rulesPackageArns** property of the AssessmentTemplate data type.
    member rules_package_arns : ::Array(::String), "rulesPackageArns"

    define_shape_methods
  end

  # A collection of attributes of the host from which the finding is
  # generated.
  class AssetAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The schema version of this data type.
    member schema_version : ::Int32, "schemaVersion", default: 0, required: true

    # The ID of the agent that is installed on the EC2 instance where the
    # finding is generated.
    member agent_id : ::String, "agentId"

    # The Auto Scaling group of the EC2 instance where the finding is
    # generated.
    member auto_scaling_group : ::String, "autoScalingGroup"

    # The ID of the Amazon Machine Image (AMI) that is installed on the EC2
    # instance where the finding is generated.
    member ami_id : ::String, "amiId"

    # The hostname of the EC2 instance where the finding is generated.
    member hostname : ::String, "hostname"

    # The list of IP v4 addresses of the EC2 instance where the finding is
    # generated.
    member ipv4_addresses : ::Array(::String), "ipv4Addresses"

    # The tags related to the EC2 instance where the finding is generated.
    member tags : ::Array(AWS::Inspector::Tag), "tags"

    # An array of the network interfaces interacting with the EC2 instance
    # where the finding is generated.
    member network_interfaces : ::Array(AWS::Inspector::NetworkInterface), "networkInterfaces"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector::AssetType, AssetType,
    {Ec2Instance, "ec2-instance", ""},
  )

  # This data type is used as a request parameter in the
  # AddAttributesToFindings and CreateAssessmentTemplate actions.
  class Attribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The attribute key.
    member key : ::String, "key", required: true

    # The value assigned to the attribute key.
    member value : ::String, "value"

    define_shape_methods
  end

  class CreateAssessmentTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user-defined name that identifies the assessment target that you
    # want to create. The name must be unique within the AWS account.
    member assessment_target_name : ::String, "assessmentTargetName", required: true

    # The ARN that specifies the resource group that is used to create the
    # assessment target. If resourceGroupArn is not specified, all EC2
    # instances in the current AWS account and region are included in the
    # assessment target.
    member resource_group_arn : ::String, "resourceGroupArn"

    define_shape_methods
  end

  class CreateAssessmentTargetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the assessment target that is created.
    member assessment_target_arn : ::String, "assessmentTargetArn", required: true

    define_shape_methods
  end

  class CreateAssessmentTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the assessment target for which you want to
    # create the assessment template.
    member assessment_target_arn : ::String, "assessmentTargetArn", required: true

    # **Required.**
    # The user-defined name that identifies the assessment template that you
    # want to create. You can create several assessment templates for an
    # assessment target. The names of the assessment templates that
    # correspond to a particular assessment target must be unique.
    member assessment_template_name : ::String, "assessmentTemplateName", required: true

    # **Required.**
    # The duration of the assessment run in seconds.
    member duration_in_seconds : ::Int32, "durationInSeconds", required: true

    # **Required.**
    # The ARNs that specify the rules packages that you want to attach to
    # the assessment template.
    member rules_package_arns : ::Array(::String), "rulesPackageArns", required: true

    # The user-defined attributes that are assigned to every finding that is
    # generated by the assessment run that uses this assessment template. An
    # attribute is a key and value pair (an Attribute object). Within an
    # assessment template, each key must be unique.
    member user_attributes_for_findings : ::Array(AWS::Inspector::Attribute), "userAttributesForFindings"

    define_shape_methods
  end

  class CreateAssessmentTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the assessment template that is created.
    member assessment_template_arn : ::String, "assessmentTemplateArn", required: true

    define_shape_methods
  end

  class CreateExclusionsPreviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the assessment template for which you want to
    # create an exclusions preview.
    member assessment_template_arn : ::String, "assessmentTemplateArn", required: true

    define_shape_methods
  end

  class CreateExclusionsPreviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the unique identifier of the requested exclusions preview.
    # You can use the unique identifier to retrieve the exclusions preview
    # when running the GetExclusionsPreview API.
    member preview_token : ::String, "previewToken", required: true

    define_shape_methods
  end

  class CreateResourceGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A collection of keys and an array of possible values,
    # '[{"key":"key1","values":["Value1","Value2"]},{"key":"Key2","values":["Value3"]}]'.
    #
    # For example,'[{"key":"Name","values":["TestEC2Instance"]}]'.
    member resource_group_tags : ::Array(AWS::Inspector::ResourceGroupTag), "resourceGroupTags", required: true

    define_shape_methods
  end

  class CreateResourceGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the resource group that is created.
    member resource_group_arn : ::String, "resourceGroupArn", required: true

    define_shape_methods
  end

  class DeleteAssessmentRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the assessment run that you want to delete.
    member assessment_run_arn : ::String, "assessmentRunArn", required: true

    define_shape_methods
  end

  class DeleteAssessmentTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the assessment target that you want to delete.
    member assessment_target_arn : ::String, "assessmentTargetArn", required: true

    define_shape_methods
  end

  class DeleteAssessmentTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the assessment template that you want to
    # delete.
    member assessment_template_arn : ::String, "assessmentTemplateArn", required: true

    define_shape_methods
  end

  class DescribeAssessmentRunsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the assessment run that you want to describe.
    member assessment_run_arns : ::Array(::String), "assessmentRunArns", required: true

    define_shape_methods
  end

  class DescribeAssessmentRunsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the assessment run.
    member assessment_runs : ::Array(AWS::Inspector::AssessmentRun), "assessmentRuns", required: true

    # **Required.**
    # Assessment run details that cannot be described. An error code is
    # provided for each failed item.
    member failed_items : ::Hash(::String, AWS::Inspector::FailedItemDetails), "failedItems", required: true

    define_shape_methods
  end

  class DescribeAssessmentTargetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARNs that specifies the assessment targets that you want to
    # describe.
    member assessment_target_arns : ::Array(::String), "assessmentTargetArns", required: true

    define_shape_methods
  end

  class DescribeAssessmentTargetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the assessment targets.
    member assessment_targets : ::Array(AWS::Inspector::AssessmentTarget), "assessmentTargets", required: true

    # **Required.**
    # Assessment target details that cannot be described. An error code is
    # provided for each failed item.
    member failed_items : ::Hash(::String, AWS::Inspector::FailedItemDetails), "failedItems", required: true

    define_shape_methods
  end

  class DescribeAssessmentTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member assessment_template_arns : ::Array(::String), "assessmentTemplateArns", required: true

    define_shape_methods
  end

  class DescribeAssessmentTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the assessment templates.
    member assessment_templates : ::Array(AWS::Inspector::AssessmentTemplate), "assessmentTemplates", required: true

    # **Required.**
    # Assessment template details that cannot be described. An error code is
    # provided for each failed item.
    member failed_items : ::Hash(::String, AWS::Inspector::FailedItemDetails), "failedItems", required: true

    define_shape_methods
  end

  class DescribeCrossAccountAccessRoleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the IAM role that Amazon Inspector uses to
    # access your AWS account.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # A Boolean value that specifies whether the IAM role has the necessary
    # policies attached to enable Amazon Inspector to access your AWS
    # account.
    member valid : ::Bool, "valid", required: true

    # **Required.**
    # The date when the cross-account access role was registered.
    member registered_at : ::Time, "registeredAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class DescribeExclusionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of ARNs that specify the exclusions that you want to
    # describe.
    member exclusion_arns : ::Array(::String), "exclusionArns", required: true

    # The locale into which you want to translate the exclusion's title,
    # description, and recommendation.
    member locale : (AWS::Inspector::Locale | ::String), "locale", converter: AWS::Inspector::Converters::Locale

    define_shape_methods
  end

  class DescribeExclusionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the exclusions.
    member exclusions : ::Hash(::String, AWS::Inspector::Exclusion), "exclusions", required: true

    # **Required.**
    # Exclusion details that cannot be described. An error code is provided
    # for each failed item.
    member failed_items : ::Hash(::String, AWS::Inspector::FailedItemDetails), "failedItems", required: true

    define_shape_methods
  end

  class DescribeFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the finding that you want to describe.
    member finding_arns : ::Array(::String), "findingArns", required: true

    # The locale into which you want to translate a finding description,
    # recommendation, and the short description that identifies the finding.
    member locale : (AWS::Inspector::Locale | ::String), "locale", converter: AWS::Inspector::Converters::Locale

    define_shape_methods
  end

  class DescribeFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the finding.
    member findings : ::Array(AWS::Inspector::Finding), "findings", required: true

    # **Required.**
    # Finding details that cannot be described. An error code is provided
    # for each failed item.
    member failed_items : ::Hash(::String, AWS::Inspector::FailedItemDetails), "failedItems", required: true

    define_shape_methods
  end

  class DescribeResourceGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the resource group that you want to describe.
    member resource_group_arns : ::Array(::String), "resourceGroupArns", required: true

    define_shape_methods
  end

  class DescribeResourceGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about a resource group.
    member resource_groups : ::Array(AWS::Inspector::ResourceGroup), "resourceGroups", required: true

    # **Required.**
    # Resource group details that cannot be described. An error code is
    # provided for each failed item.
    member failed_items : ::Hash(::String, AWS::Inspector::FailedItemDetails), "failedItems", required: true

    define_shape_methods
  end

  class DescribeRulesPackagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the rules package that you want to describe.
    member rules_package_arns : ::Array(::String), "rulesPackageArns", required: true

    # The locale that you want to translate a rules package description
    # into.
    member locale : (AWS::Inspector::Locale | ::String), "locale", converter: AWS::Inspector::Converters::Locale

    define_shape_methods
  end

  class DescribeRulesPackagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the rules package.
    member rules_packages : ::Array(AWS::Inspector::RulesPackage), "rulesPackages", required: true

    # **Required.**
    # Rules package details that cannot be described. An error code is
    # provided for each failed item.
    member failed_items : ::Hash(::String, AWS::Inspector::FailedItemDetails), "failedItems", required: true

    define_shape_methods
  end

  # This data type is used in the AssessmentTemplateFilter data type.
  class DurationRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum value of the duration range. Must be greater than zero.
    member min_seconds : ::Int32, "minSeconds"

    # The maximum value of the duration range. Must be less than or equal to
    # 604800 seconds (1 week).
    member max_seconds : ::Int32, "maxSeconds"

    define_shape_methods
  end

  # This data type is used in the Subscription data type.
  class EventSubscription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The event for which Amazon Simple Notification Service (SNS)
    # notifications are sent.
    member event : (AWS::Inspector::InspectorEvent | ::String), "event", converter: AWS::Inspector::Converters::InspectorEvent, required: true

    # **Required.**
    # The time at which SubscribeToEvent is called.
    member subscribed_at : ::Time, "subscribedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Contains information about what was excluded from an assessment run.
  class Exclusion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the exclusion.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the exclusion.
    member title : ::String, "title", required: true

    # **Required.**
    # The description of the exclusion.
    member description : ::String, "description", required: true

    # **Required.**
    # The recommendation for the exclusion.
    member recommendation : ::String, "recommendation", required: true

    # **Required.**
    # The AWS resources for which the exclusion pertains.
    member scopes : ::Array(AWS::Inspector::Scope), "scopes", required: true

    # The system-defined attributes for the exclusion.
    member attributes : ::Array(AWS::Inspector::Attribute), "attributes"

    define_shape_methods
  end

  # Contains information about what is excluded from an assessment run given
  # the current state of the assessment template.
  class ExclusionPreview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the exclusion preview.
    member title : ::String, "title", required: true

    # **Required.**
    # The description of the exclusion preview.
    member description : ::String, "description", required: true

    # **Required.**
    # The recommendation for the exclusion preview.
    member recommendation : ::String, "recommendation", required: true

    # **Required.**
    # The AWS resources for which the exclusion preview pertains.
    member scopes : ::Array(AWS::Inspector::Scope), "scopes", required: true

    # The system-defined attributes for the exclusion preview.
    member attributes : ::Array(AWS::Inspector::Attribute), "attributes"

    define_shape_methods
  end

  # Includes details about the failed items.
  class FailedItemDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status code of a failed item.
    member failure_code : (AWS::Inspector::FailedItemErrorCode | ::String), "failureCode", converter: AWS::Inspector::Converters::FailedItemErrorCode, required: true

    # **Required.**
    # Indicates whether you can immediately retry a request for this item
    # for a specified resource.
    member retryable : ::Bool, "retryable", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector::FailedItemErrorCode, FailedItemErrorCode,
    {InvalidArn, "INVALID_ARN", ""},
    {DuplicateArn, "DUPLICATE_ARN", ""},
    {ItemDoesNotExist, "ITEM_DOES_NOT_EXIST", ""},
    {AccessDenied, "ACCESS_DENIED", ""},
    {LimitExceeded, "LIMIT_EXCEEDED", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  # Contains information about an Amazon Inspector finding. This data type
  # is used as the response element in the DescribeFindings action.
  class Finding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the finding.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The system-defined attributes for the finding.
    member attributes : ::Array(AWS::Inspector::Attribute), "attributes", required: true

    # **Required.**
    # The user-defined attributes that are assigned to the finding.
    member user_attributes : ::Array(AWS::Inspector::Attribute), "userAttributes", required: true

    # **Required.**
    # The time when the finding was generated.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when AddAttributesToFindings is called.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The schema version of this data type.
    member schema_version : ::Int32, "schemaVersion", default: 0

    # The data element is set to "Inspector".
    member service : ::String, "service"

    # This data type is used in the Finding data type.
    member service_attributes : AWS::Inspector::InspectorServiceAttributes, "serviceAttributes"

    # The type of the host from which the finding is generated.
    member asset_type : (AWS::Inspector::AssetType | ::String), "assetType", converter: AWS::Inspector::Converters::AssetType

    # A collection of attributes of the host from which the finding is
    # generated.
    member asset_attributes : AWS::Inspector::AssetAttributes, "assetAttributes"

    # The ID of the finding.
    member id : ::String, "id"

    # The name of the finding.
    member title : ::String, "title"

    # The description of the finding.
    member description : ::String, "description"

    # The recommendation for the finding.
    member recommendation : ::String, "recommendation"

    # The finding severity. Values can be set to High, Medium, Low, and
    # Informational.
    member severity : (AWS::Inspector::Severity | ::String), "severity", converter: AWS::Inspector::Converters::Severity

    # The numeric value of the finding severity.
    member numeric_severity : ::Float64, "numericSeverity", default: 0.0, converter: AWS::JSON::Float64Converter

    # This data element is currently not used.
    member confidence : ::Int32, "confidence", default: 0

    # This data element is currently not used.
    member indicator_of_compromise : ::Bool, "indicatorOfCompromise"

    define_shape_methods
  end

  # This data type is used as a request parameter in the ListFindings
  # action.
  class FindingFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # For a record to match a filter, one of the values that is specified
    # for this data type property must be the exact match of the value of
    # the **agentId** property of the Finding data type.
    member agent_ids : ::Array(::String), "agentIds"

    # For a record to match a filter, one of the values that is specified
    # for this data type property must be the exact match of the value of
    # the **autoScalingGroup** property of the Finding data type.
    member auto_scaling_groups : ::Array(::String), "autoScalingGroups"

    # For a record to match a filter, one of the values that is specified
    # for this data type property must be the exact match of the value of
    # the **ruleName** property of the Finding data type.
    member rule_names : ::Array(::String), "ruleNames"

    # For a record to match a filter, one of the values that is specified
    # for this data type property must be the exact match of the value of
    # the **severity** property of the Finding data type.
    member severities : ::Array((AWS::Inspector::Severity | ::String)), "severities", converter: ::JSON::ArrayConverter(AWS::Inspector::Converters::Severity)

    # For a record to match a filter, one of the values that is specified
    # for this data type property must be the exact match of the value of
    # the **rulesPackageArn** property of the Finding data type.
    member rules_package_arns : ::Array(::String), "rulesPackageArns"

    # For a record to match a filter, the list of values that are specified
    # for this data type property must be contained in the list of values of
    # the **attributes** property of the Finding data type.
    member attributes : ::Array(AWS::Inspector::Attribute), "attributes"

    # For a record to match a filter, the value that is specified for this
    # data type property must be contained in the list of values of the
    # **userAttributes** property of the Finding data type.
    member user_attributes : ::Array(AWS::Inspector::Attribute), "userAttributes"

    # The time range during which the finding is generated.
    member creation_time_range : AWS::Inspector::TimestampRange, "creationTimeRange"

    define_shape_methods
  end

  class GetAssessmentReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the assessment run for which you want to
    # generate a report.
    member assessment_run_arn : ::String, "assessmentRunArn", required: true

    # **Required.**
    # Specifies the file format (html or pdf) of the assessment report that
    # you want to generate.
    member report_file_format : (AWS::Inspector::ReportFileFormat | ::String), "reportFileFormat", converter: AWS::Inspector::Converters::ReportFileFormat, required: true

    # **Required.**
    # Specifies the type of the assessment report that you want to generate.
    # There are two types of assessment reports: a finding report and a full
    # report. For more information, see [Assessment
    # Reports](https://docs.aws.amazon.com/inspector/latest/userguide/inspector_reports.html).
    member report_type : (AWS::Inspector::ReportType | ::String), "reportType", converter: AWS::Inspector::Converters::ReportType, required: true

    define_shape_methods
  end

  class GetAssessmentReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the status of the request to generate an assessment report.
    member status : (AWS::Inspector::ReportStatus | ::String), "status", converter: AWS::Inspector::Converters::ReportStatus, required: true

    # Specifies the URL where you can find the generated assessment report.
    # This parameter is only returned if the report is successfully
    # generated.
    member url : ::String, "url"

    define_shape_methods
  end

  class GetExclusionsPreviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the assessment template for which the
    # exclusions preview was requested.
    member assessment_template_arn : ::String, "assessmentTemplateArn", required: true

    # **Required.**
    # The unique identifier associated of the exclusions preview.
    member preview_token : ::String, "previewToken", required: true

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the
    # GetExclusionsPreviewRequest action. Subsequent calls to the action
    # fill nextToken in the request with the value of nextToken from the
    # previous response to continue listing data.
    member next_token : ::String, "nextToken"

    # You can use this parameter to indicate the maximum number of items you
    # want in the response. The default value is 100. The maximum value is
    # 500.
    member max_results : ::Int32, "maxResults"

    # The locale into which you want to translate the exclusion's title,
    # description, and recommendation.
    member locale : (AWS::Inspector::Locale | ::String), "locale", converter: AWS::Inspector::Converters::Locale

    define_shape_methods
  end

  class GetExclusionsPreviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the status of the request to generate an exclusions preview.
    member preview_status : (AWS::Inspector::PreviewStatus | ::String), "previewStatus", converter: AWS::Inspector::Converters::PreviewStatus, required: true

    # Information about the exclusions included in the preview.
    member exclusion_previews : ::Array(AWS::Inspector::ExclusionPreview), "exclusionPreviews"

    # When a response is generated, if there is more data to be listed, this
    # parameters is present in the response and contains the value to use
    # for the nextToken parameter in a subsequent pagination request. If
    # there is no more data to be listed, this parameter is set to null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetTelemetryMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the assessment run that has the telemetry data
    # that you want to obtain.
    member assessment_run_arn : ::String, "assessmentRunArn", required: true

    define_shape_methods
  end

  class GetTelemetryMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Telemetry details.
    member telemetry_metadata : ::Array(AWS::Inspector::TelemetryMetadata), "telemetryMetadata", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector::InspectorEvent, InspectorEvent,
    {AssessmentRunStarted, "ASSESSMENT_RUN_STARTED", ""},
    {AssessmentRunCompleted, "ASSESSMENT_RUN_COMPLETED", ""},
    {AssessmentRunStateChanged, "ASSESSMENT_RUN_STATE_CHANGED", ""},
    {FindingReported, "FINDING_REPORTED", ""},
    {Other, "OTHER", ""},
  )

  # This data type is used in the Finding data type.
  class InspectorServiceAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The schema version of this data type.
    member schema_version : ::Int32, "schemaVersion", default: 0, required: true

    # The ARN of the assessment run during which the finding is generated.
    member assessment_run_arn : ::String, "assessmentRunArn"

    # The ARN of the rules package that is used to generate the finding.
    member rules_package_arn : ::String, "rulesPackageArn"

    define_shape_methods
  end

  struct InternalExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details of the exception error.
    member message : ::String, "message"

    # **Required.**
    # You can immediately retry your request.
    member can_retry : ::Bool, "canRetry"

    define_shape_methods
  end

  # Internal server error.
  class InternalException < ServiceError
    json_error InternalExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector::InvalidCrossAccountRoleErrorCode, InvalidCrossAccountRoleErrorCode,
    {RoleDoesNotExistOrInvalidTrustRelationship, "ROLE_DOES_NOT_EXIST_OR_INVALID_TRUST_RELATIONSHIP", ""},
    {RoleDoesNotHaveCorrectPolicy, "ROLE_DOES_NOT_HAVE_CORRECT_POLICY", ""},
  )

  struct InvalidCrossAccountRoleExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details of the exception error.
    member message : ::String, "message"

    # **Required.**
    # Code that indicates the type of error that is generated.
    member error_code : (AWS::Inspector::InvalidCrossAccountRoleErrorCode | ::String), "errorCode", converter: AWS::Inspector::Converters::InvalidCrossAccountRoleErrorCode

    # **Required.**
    # You can immediately retry your request.
    member can_retry : ::Bool, "canRetry"

    define_shape_methods
  end

  # Amazon Inspector cannot assume the cross-account role that it needs to
  # list your EC2 instances during the assessment run.
  class InvalidCrossAccountRoleException < ServiceError
    json_error InvalidCrossAccountRoleExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector::InvalidInputErrorCode, InvalidInputErrorCode,
    {InvalidAssessmentTargetArn, "INVALID_ASSESSMENT_TARGET_ARN", ""},
    {InvalidAssessmentTemplateArn, "INVALID_ASSESSMENT_TEMPLATE_ARN", ""},
    {InvalidAssessmentRunArn, "INVALID_ASSESSMENT_RUN_ARN", ""},
    {InvalidFindingArn, "INVALID_FINDING_ARN", ""},
    {InvalidResourceGroupArn, "INVALID_RESOURCE_GROUP_ARN", ""},
    {InvalidRulesPackageArn, "INVALID_RULES_PACKAGE_ARN", ""},
    {InvalidResourceArn, "INVALID_RESOURCE_ARN", ""},
    {InvalidSnsTopicArn, "INVALID_SNS_TOPIC_ARN", ""},
    {InvalidIamRoleArn, "INVALID_IAM_ROLE_ARN", ""},
    {InvalidAssessmentTargetName, "INVALID_ASSESSMENT_TARGET_NAME", ""},
    {InvalidAssessmentTargetNamePattern, "INVALID_ASSESSMENT_TARGET_NAME_PATTERN", ""},
    {InvalidAssessmentTemplateName, "INVALID_ASSESSMENT_TEMPLATE_NAME", ""},
    {InvalidAssessmentTemplateNamePattern, "INVALID_ASSESSMENT_TEMPLATE_NAME_PATTERN", ""},
    {InvalidAssessmentTemplateDuration, "INVALID_ASSESSMENT_TEMPLATE_DURATION", ""},
    {InvalidAssessmentTemplateDurationRange, "INVALID_ASSESSMENT_TEMPLATE_DURATION_RANGE", ""},
    {InvalidAssessmentRunDurationRange, "INVALID_ASSESSMENT_RUN_DURATION_RANGE", ""},
    {InvalidAssessmentRunStartTimeRange, "INVALID_ASSESSMENT_RUN_START_TIME_RANGE", ""},
    {InvalidAssessmentRunCompletionTimeRange, "INVALID_ASSESSMENT_RUN_COMPLETION_TIME_RANGE", ""},
    {InvalidAssessmentRunStateChangeTimeRange, "INVALID_ASSESSMENT_RUN_STATE_CHANGE_TIME_RANGE", ""},
    {InvalidAssessmentRunState, "INVALID_ASSESSMENT_RUN_STATE", ""},
    {InvalidTag, "INVALID_TAG", ""},
    {InvalidTagKey, "INVALID_TAG_KEY", ""},
    {InvalidTagValue, "INVALID_TAG_VALUE", ""},
    {InvalidResourceGroupTagKey, "INVALID_RESOURCE_GROUP_TAG_KEY", ""},
    {InvalidResourceGroupTagValue, "INVALID_RESOURCE_GROUP_TAG_VALUE", ""},
    {InvalidAttribute, "INVALID_ATTRIBUTE", ""},
    {InvalidUserAttribute, "INVALID_USER_ATTRIBUTE", ""},
    {InvalidUserAttributeKey, "INVALID_USER_ATTRIBUTE_KEY", ""},
    {InvalidUserAttributeValue, "INVALID_USER_ATTRIBUTE_VALUE", ""},
    {InvalidPaginationToken, "INVALID_PAGINATION_TOKEN", ""},
    {InvalidMaxResults, "INVALID_MAX_RESULTS", ""},
    {InvalidAgentId, "INVALID_AGENT_ID", ""},
    {InvalidAutoScalingGroup, "INVALID_AUTO_SCALING_GROUP", ""},
    {InvalidRuleName, "INVALID_RULE_NAME", ""},
    {InvalidSeverity, "INVALID_SEVERITY", ""},
    {InvalidLocale, "INVALID_LOCALE", ""},
    {InvalidEvent, "INVALID_EVENT", ""},
    {AssessmentTargetNameAlreadyTaken, "ASSESSMENT_TARGET_NAME_ALREADY_TAKEN", ""},
    {AssessmentTemplateNameAlreadyTaken, "ASSESSMENT_TEMPLATE_NAME_ALREADY_TAKEN", ""},
    {InvalidNumberOfAssessmentTargetArns, "INVALID_NUMBER_OF_ASSESSMENT_TARGET_ARNS", ""},
    {InvalidNumberOfAssessmentTemplateArns, "INVALID_NUMBER_OF_ASSESSMENT_TEMPLATE_ARNS", ""},
    {InvalidNumberOfAssessmentRunArns, "INVALID_NUMBER_OF_ASSESSMENT_RUN_ARNS", ""},
    {InvalidNumberOfFindingArns, "INVALID_NUMBER_OF_FINDING_ARNS", ""},
    {InvalidNumberOfResourceGroupArns, "INVALID_NUMBER_OF_RESOURCE_GROUP_ARNS", ""},
    {InvalidNumberOfRulesPackageArns, "INVALID_NUMBER_OF_RULES_PACKAGE_ARNS", ""},
    {InvalidNumberOfAssessmentRunStates, "INVALID_NUMBER_OF_ASSESSMENT_RUN_STATES", ""},
    {InvalidNumberOfTags, "INVALID_NUMBER_OF_TAGS", ""},
    {InvalidNumberOfResourceGroupTags, "INVALID_NUMBER_OF_RESOURCE_GROUP_TAGS", ""},
    {InvalidNumberOfAttributes, "INVALID_NUMBER_OF_ATTRIBUTES", ""},
    {InvalidNumberOfUserAttributes, "INVALID_NUMBER_OF_USER_ATTRIBUTES", ""},
    {InvalidNumberOfAgentIds, "INVALID_NUMBER_OF_AGENT_IDS", ""},
    {InvalidNumberOfAutoScalingGroups, "INVALID_NUMBER_OF_AUTO_SCALING_GROUPS", ""},
    {InvalidNumberOfRuleNames, "INVALID_NUMBER_OF_RULE_NAMES", ""},
    {InvalidNumberOfSeverities, "INVALID_NUMBER_OF_SEVERITIES", ""},
  )

  struct InvalidInputExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details of the exception error.
    member message : ::String, "message"

    # **Required.**
    # Code that indicates the type of error that is generated.
    member error_code : (AWS::Inspector::InvalidInputErrorCode | ::String), "errorCode", converter: AWS::Inspector::Converters::InvalidInputErrorCode

    # **Required.**
    # You can immediately retry your request.
    member can_retry : ::Bool, "canRetry"

    define_shape_methods
  end

  # The request was rejected because an invalid or out-of-range value was
  # supplied for an input parameter.
  class InvalidInputException < ServiceError
    json_error InvalidInputExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector::LimitExceededErrorCode, LimitExceededErrorCode,
    {AssessmentTargetLimitExceeded, "ASSESSMENT_TARGET_LIMIT_EXCEEDED", ""},
    {AssessmentTemplateLimitExceeded, "ASSESSMENT_TEMPLATE_LIMIT_EXCEEDED", ""},
    {AssessmentRunLimitExceeded, "ASSESSMENT_RUN_LIMIT_EXCEEDED", ""},
    {ResourceGroupLimitExceeded, "RESOURCE_GROUP_LIMIT_EXCEEDED", ""},
    {EventSubscriptionLimitExceeded, "EVENT_SUBSCRIPTION_LIMIT_EXCEEDED", ""},
  )

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details of the exception error.
    member message : ::String, "message"

    # **Required.**
    # Code that indicates the type of error that is generated.
    member error_code : (AWS::Inspector::LimitExceededErrorCode | ::String), "errorCode", converter: AWS::Inspector::Converters::LimitExceededErrorCode

    # **Required.**
    # You can immediately retry your request.
    member can_retry : ::Bool, "canRetry"

    define_shape_methods
  end

  # The request was rejected because it attempted to create resources beyond
  # the current AWS account limits. The error code describes the limit
  # exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListAssessmentRunAgentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the assessment run whose agents you want to
    # list.
    member assessment_run_arn : ::String, "assessmentRunArn", required: true

    # You can use this parameter to specify a subset of data to be included
    # in the action's response.
    #
    # For a record to match a filter, all specified filter attributes must
    # match. When multiple values are specified for a filter attribute, any
    # of the values can match.
    member filter : AWS::Inspector::AgentFilter, "filter"

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the
    # **ListAssessmentRunAgents** action. Subsequent calls to the action
    # fill **nextToken** in the request with the value of **NextToken** from
    # the previous response to continue listing data.
    member next_token : ::String, "nextToken"

    # You can use this parameter to indicate the maximum number of items
    # that you want in the response. The default value is 10. The maximum
    # value is 500.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAssessmentRunAgentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of ARNs that specifies the agents returned by the action.
    member assessment_run_agents : ::Array(AWS::Inspector::AssessmentRunAgent), "assessmentRunAgents", required: true

    # When a response is generated, if there is more data to be listed, this
    # parameter is present in the response and contains the value to use for
    # the **nextToken** parameter in a subsequent pagination request. If
    # there is no more data to be listed, this parameter is set to null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssessmentRunsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARNs that specify the assessment templates whose assessment runs
    # you want to list.
    member assessment_template_arns : ::Array(::String), "assessmentTemplateArns"

    # You can use this parameter to specify a subset of data to be included
    # in the action's response.
    #
    # For a record to match a filter, all specified filter attributes must
    # match. When multiple values are specified for a filter attribute, any
    # of the values can match.
    member filter : AWS::Inspector::AssessmentRunFilter, "filter"

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the
    # **ListAssessmentRuns** action. Subsequent calls to the action fill
    # **nextToken** in the request with the value of **NextToken** from the
    # previous response to continue listing data.
    member next_token : ::String, "nextToken"

    # You can use this parameter to indicate the maximum number of items
    # that you want in the response. The default value is 10. The maximum
    # value is 500.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAssessmentRunsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of ARNs that specifies the assessment runs that are returned by
    # the action.
    member assessment_run_arns : ::Array(::String), "assessmentRunArns", required: true

    # When a response is generated, if there is more data to be listed, this
    # parameter is present in the response and contains the value to use for
    # the **nextToken** parameter in a subsequent pagination request. If
    # there is no more data to be listed, this parameter is set to null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssessmentTargetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # You can use this parameter to specify a subset of data to be included
    # in the action's response.
    #
    # For a record to match a filter, all specified filter attributes must
    # match. When multiple values are specified for a filter attribute, any
    # of the values can match.
    member filter : AWS::Inspector::AssessmentTargetFilter, "filter"

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the
    # **ListAssessmentTargets** action. Subsequent calls to the action fill
    # **nextToken** in the request with the value of **NextToken** from the
    # previous response to continue listing data.
    member next_token : ::String, "nextToken"

    # You can use this parameter to indicate the maximum number of items you
    # want in the response. The default value is 10. The maximum value is
    # 500.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAssessmentTargetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of ARNs that specifies the assessment targets that are returned
    # by the action.
    member assessment_target_arns : ::Array(::String), "assessmentTargetArns", required: true

    # When a response is generated, if there is more data to be listed, this
    # parameter is present in the response and contains the value to use for
    # the **nextToken** parameter in a subsequent pagination request. If
    # there is no more data to be listed, this parameter is set to null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssessmentTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of ARNs that specifies the assessment targets whose assessment
    # templates you want to list.
    member assessment_target_arns : ::Array(::String), "assessmentTargetArns"

    # You can use this parameter to specify a subset of data to be included
    # in the action's response.
    #
    # For a record to match a filter, all specified filter attributes must
    # match. When multiple values are specified for a filter attribute, any
    # of the values can match.
    member filter : AWS::Inspector::AssessmentTemplateFilter, "filter"

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the
    # **ListAssessmentTemplates** action. Subsequent calls to the action
    # fill **nextToken** in the request with the value of **NextToken** from
    # the previous response to continue listing data.
    member next_token : ::String, "nextToken"

    # You can use this parameter to indicate the maximum number of items you
    # want in the response. The default value is 10. The maximum value is
    # 500.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAssessmentTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of ARNs that specifies the assessment templates returned by the
    # action.
    member assessment_template_arns : ::Array(::String), "assessmentTemplateArns", required: true

    # When a response is generated, if there is more data to be listed, this
    # parameter is present in the response and contains the value to use for
    # the **nextToken** parameter in a subsequent pagination request. If
    # there is no more data to be listed, this parameter is set to null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEventSubscriptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the assessment template for which you want to list the
    # existing event subscriptions.
    member resource_arn : ::String, "resourceArn"

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the
    # **ListEventSubscriptions** action. Subsequent calls to the action fill
    # **nextToken** in the request with the value of **NextToken** from the
    # previous response to continue listing data.
    member next_token : ::String, "nextToken"

    # You can use this parameter to indicate the maximum number of items you
    # want in the response. The default value is 10. The maximum value is
    # 500.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListEventSubscriptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details of the returned event subscriptions.
    member subscriptions : ::Array(AWS::Inspector::Subscription), "subscriptions", required: true

    # When a response is generated, if there is more data to be listed, this
    # parameter is present in the response and contains the value to use for
    # the **nextToken** parameter in a subsequent pagination request. If
    # there is no more data to be listed, this parameter is set to null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListExclusionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the assessment run that generated the exclusions that you
    # want to list.
    member assessment_run_arn : ::String, "assessmentRunArn", required: true

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the ListExclusionsRequest
    # action. Subsequent calls to the action fill nextToken in the request
    # with the value of nextToken from the previous response to continue
    # listing data.
    member next_token : ::String, "nextToken"

    # You can use this parameter to indicate the maximum number of items you
    # want in the response. The default value is 100. The maximum value is
    # 500.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListExclusionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of exclusions' ARNs returned by the action.
    member exclusion_arns : ::Array(::String), "exclusionArns", required: true

    # When a response is generated, if there is more data to be listed, this
    # parameters is present in the response and contains the value to use
    # for the nextToken parameter in a subsequent pagination request. If
    # there is no more data to be listed, this parameter is set to null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARNs of the assessment runs that generate the findings that you
    # want to list.
    member assessment_run_arns : ::Array(::String), "assessmentRunArns"

    # You can use this parameter to specify a subset of data to be included
    # in the action's response.
    #
    # For a record to match a filter, all specified filter attributes must
    # match. When multiple values are specified for a filter attribute, any
    # of the values can match.
    member filter : AWS::Inspector::FindingFilter, "filter"

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the **ListFindings**
    # action. Subsequent calls to the action fill **nextToken** in the
    # request with the value of **NextToken** from the previous response to
    # continue listing data.
    member next_token : ::String, "nextToken"

    # You can use this parameter to indicate the maximum number of items you
    # want in the response. The default value is 10. The maximum value is
    # 500.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of ARNs that specifies the findings returned by the action.
    member finding_arns : ::Array(::String), "findingArns", required: true

    # When a response is generated, if there is more data to be listed, this
    # parameter is present in the response and contains the value to use for
    # the **nextToken** parameter in a subsequent pagination request. If
    # there is no more data to be listed, this parameter is set to null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRulesPackagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the **ListRulesPackages**
    # action. Subsequent calls to the action fill **nextToken** in the
    # request with the value of **NextToken** from the previous response to
    # continue listing data.
    member next_token : ::String, "nextToken"

    # You can use this parameter to indicate the maximum number of items you
    # want in the response. The default value is 10. The maximum value is
    # 500.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListRulesPackagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of ARNs that specifies the rules packages returned by the
    # action.
    member rules_package_arns : ::Array(::String), "rulesPackageArns", required: true

    # When a response is generated, if there is more data to be listed, this
    # parameter is present in the response and contains the value to use for
    # the **nextToken** parameter in a subsequent pagination request. If
    # there is no more data to be listed, this parameter is set to null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN that specifies the assessment template whose tags you want to
    # list.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A collection of key and value pairs.
    member tags : ::Array(AWS::Inspector::Tag), "tags", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector::Locale, Locale,
    {EnUs, "EN_US", ""},
  )

  # Contains information about the network interfaces interacting with an
  # EC2 instance. This data type is used as one of the elements of the
  # AssetAttributes data type.
  class NetworkInterface
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the network interface.
    member network_interface_id : ::String, "networkInterfaceId"

    # The ID of a subnet associated with the network interface.
    member subnet_id : ::String, "subnetId"

    # The ID of a VPC associated with the network interface.
    member vpc_id : ::String, "vpcId"

    # The name of a private DNS associated with the network interface.
    member private_dns_name : ::String, "privateDnsName"

    # The private IP address associated with the network interface.
    member private_ip_address : ::String, "privateIpAddress"

    # A list of the private IP addresses associated with the network
    # interface. Includes the privateDnsName and privateIpAddress.
    member private_ip_addresses : ::Array(AWS::Inspector::PrivateIp), "privateIpAddresses"

    # The name of a public DNS associated with the network interface.
    member public_dns_name : ::String, "publicDnsName"

    # The public IP address from which the network interface is reachable.
    member public_ip : ::String, "publicIp"

    # The IP addresses associated with the network interface.
    member ipv6_addresses : ::Array(::String), "ipv6Addresses"

    # A list of the security groups associated with the network interface.
    # Includes the groupId and groupName.
    member security_groups : ::Array(AWS::Inspector::SecurityGroup), "securityGroups"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector::NoSuchEntityErrorCode, NoSuchEntityErrorCode,
    {AssessmentTargetDoesNotExist, "ASSESSMENT_TARGET_DOES_NOT_EXIST", ""},
    {AssessmentTemplateDoesNotExist, "ASSESSMENT_TEMPLATE_DOES_NOT_EXIST", ""},
    {AssessmentRunDoesNotExist, "ASSESSMENT_RUN_DOES_NOT_EXIST", ""},
    {FindingDoesNotExist, "FINDING_DOES_NOT_EXIST", ""},
    {ResourceGroupDoesNotExist, "RESOURCE_GROUP_DOES_NOT_EXIST", ""},
    {RulesPackageDoesNotExist, "RULES_PACKAGE_DOES_NOT_EXIST", ""},
    {SnsTopicDoesNotExist, "SNS_TOPIC_DOES_NOT_EXIST", ""},
    {IamRoleDoesNotExist, "IAM_ROLE_DOES_NOT_EXIST", ""},
  )

  struct NoSuchEntityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details of the exception error.
    member message : ::String, "message"

    # **Required.**
    # Code that indicates the type of error that is generated.
    member error_code : (AWS::Inspector::NoSuchEntityErrorCode | ::String), "errorCode", converter: AWS::Inspector::Converters::NoSuchEntityErrorCode

    # **Required.**
    # You can immediately retry your request.
    member can_retry : ::Bool, "canRetry"

    define_shape_methods
  end

  # The request was rejected because it referenced an entity that does not
  # exist. The error code describes the entity.
  class NoSuchEntityException < ServiceError
    json_error NoSuchEntityExceptionPayload, message: message, message_key: "message"
  end

  class PreviewAgentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the assessment target whose agents you want to preview.
    member preview_agents_arn : ::String, "previewAgentsArn", required: true

    # You can use this parameter when paginating results. Set the value of
    # this parameter to null on your first call to the **PreviewAgents**
    # action. Subsequent calls to the action fill **nextToken** in the
    # request with the value of **NextToken** from the previous response to
    # continue listing data.
    member next_token : ::String, "nextToken"

    # You can use this parameter to indicate the maximum number of items you
    # want in the response. The default value is 10. The maximum value is
    # 500.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class PreviewAgentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resulting list of agents.
    member agent_previews : ::Array(AWS::Inspector::AgentPreview), "agentPreviews", required: true

    # When a response is generated, if there is more data to be listed, this
    # parameter is present in the response and contains the value to use for
    # the **nextToken** parameter in a subsequent pagination request. If
    # there is no more data to be listed, this parameter is set to null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct PreviewGenerationInProgressExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request is rejected. The specified assessment template is currently
  # generating an exclusions preview.
  class PreviewGenerationInProgressException < ServiceError
    json_error PreviewGenerationInProgressExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector::PreviewStatus, PreviewStatus,
    {WorkInProgress, "WORK_IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
  )

  # Contains information about a private IP address associated with a
  # network interface. This data type is used as a response element in the
  # DescribeFindings action.
  class PrivateIp
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DNS name of the private IP address.
    member private_dns_name : ::String, "privateDnsName"

    # The full IP address of the network inteface.
    member private_ip_address : ::String, "privateIpAddress"

    define_shape_methods
  end

  class RegisterCrossAccountAccessRoleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM role that grants Amazon Inspector access to AWS
    # Services needed to perform security assessments.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  class RemoveAttributesFromFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARNs that specify the findings that you want to remove attributes
    # from.
    member finding_arns : ::Array(::String), "findingArns", required: true

    # **Required.**
    # The array of attribute keys that you want to remove from specified
    # findings.
    member attribute_keys : ::Array(::String), "attributeKeys", required: true

    define_shape_methods
  end

  class RemoveAttributesFromFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Attributes details that cannot be described. An error code is provided
    # for each failed item.
    member failed_items : ::Hash(::String, AWS::Inspector::FailedItemDetails), "failedItems", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector::ReportFileFormat, ReportFileFormat,
    {Html, "HTML", ""},
    {Pdf, "PDF", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector::ReportStatus, ReportStatus,
    {WorkInProgress, "WORK_IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Inspector::ReportType, ReportType,
    {Finding, "FINDING", ""},
    {Full, "FULL", ""},
  )

  # Contains information about a resource group. The resource group defines
  # a set of tags that, when queried, identify the AWS resources that make
  # up the assessment target. This data type is used as the response element
  # in the DescribeResourceGroups action.
  class ResourceGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource group.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The tags (key and value pairs) of the resource group. This data type
    # property is used in the CreateResourceGroup action.
    member tags : ::Array(AWS::Inspector::ResourceGroupTag), "tags", required: true

    # **Required.**
    # The time at which resource group is created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # This data type is used as one of the elements of the ResourceGroup data
  # type.
  class ResourceGroupTag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A tag key.
    member key : ::String, "key", required: true

    # The value assigned to a tag key.
    member value : ::String, "value"

    define_shape_methods
  end

  # Contains information about an Amazon Inspector rules package. This data
  # type is used as the response element in the DescribeRulesPackages
  # action.
  class RulesPackage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the rules package.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the rules package.
    member name : ::String, "name", required: true

    # **Required.**
    # The version ID of the rules package.
    member version : ::String, "version", required: true

    # **Required.**
    # The provider of the rules package.
    member provider : ::String, "provider", required: true

    # The description of the rules package.
    member description : ::String, "description"

    define_shape_methods
  end

  # This data type contains key-value pairs that identify various Amazon
  # resources.
  class Scope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the scope.
    member key : (AWS::Inspector::ScopeType | ::String), "key", converter: AWS::Inspector::Converters::ScopeType

    # The resource identifier for the specified scope type.
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector::ScopeType, ScopeType,
    {InstanceId, "INSTANCE_ID", ""},
    {RulesPackageArn, "RULES_PACKAGE_ARN", ""},
  )

  # Contains information about a security group associated with a network
  # interface. This data type is used as one of the elements of the
  # NetworkInterface data type.
  class SecurityGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the security group.
    member group_name : ::String, "groupName"

    # The ID of the security group.
    member group_id : ::String, "groupId"

    define_shape_methods
  end

  struct ServiceTemporarilyUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details of the exception error.
    member message : ::String, "message"

    # **Required.**
    # You can wait and then retry your request.
    member can_retry : ::Bool, "canRetry"

    define_shape_methods
  end

  # The serice is temporary unavailable.
  class ServiceTemporarilyUnavailableException < ServiceError
    json_error ServiceTemporarilyUnavailableExceptionPayload, message: message, message_key: "message"
  end

  class SetTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the assessment template that you want to set tags to.
    member resource_arn : ::String, "resourceArn", required: true

    # A collection of key and value pairs that you want to set to the
    # assessment template.
    member tags : ::Array(AWS::Inspector::Tag), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector::Severity, Severity,
    {Low, "Low", ""},
    {Medium, "Medium", ""},
    {High, "High", ""},
    {Informational, "Informational", ""},
    {Undefined, "Undefined", ""},
  )

  class StartAssessmentRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the assessment template of the assessment run that you want
    # to start.
    member assessment_template_arn : ::String, "assessmentTemplateArn", required: true

    # You can specify the name for the assessment run. The name must be
    # unique for the assessment template whose ARN is used to start the
    # assessment run.
    member assessment_run_name : ::String, "assessmentRunName"

    define_shape_methods
  end

  class StartAssessmentRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the assessment run that has been started.
    member assessment_run_arn : ::String, "assessmentRunArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Inspector::StopAction, StopAction,
    {StartEvaluation, "START_EVALUATION", ""},
    {SkipEvaluation, "SKIP_EVALUATION", ""},
  )

  class StopAssessmentRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the assessment run that you want to stop.
    member assessment_run_arn : ::String, "assessmentRunArn", required: true

    # An input option that can be set to either START_EVALUATION or
    # SKIP_EVALUATION. START_EVALUATION (the default value), stops the AWS
    # agent from collecting data and begins the results evaluation and the
    # findings generation process. SKIP_EVALUATION cancels the assessment
    # run immediately, after which no findings are generated.
    member stop_action : (AWS::Inspector::StopAction | ::String), "stopAction", converter: AWS::Inspector::Converters::StopAction

    define_shape_methods
  end

  class SubscribeToEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the assessment template that is used during the event for
    # which you want to receive SNS notifications.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The event for which you want to receive SNS notifications.
    member event : (AWS::Inspector::InspectorEvent | ::String), "event", converter: AWS::Inspector::Converters::InspectorEvent, required: true

    # **Required.**
    # The ARN of the SNS topic to which the SNS notifications are sent.
    member topic_arn : ::String, "topicArn", required: true

    define_shape_methods
  end

  # This data type is used as a response element in the
  # ListEventSubscriptions action.
  class Subscription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the assessment template that is used during the event for
    # which the SNS notification is sent.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The ARN of the Amazon Simple Notification Service (SNS) topic to which
    # the SNS notifications are sent.
    member topic_arn : ::String, "topicArn", required: true

    # **Required.**
    # The list of existing event subscriptions.
    member event_subscriptions : ::Array(AWS::Inspector::EventSubscription), "eventSubscriptions", required: true

    define_shape_methods
  end

  # A key and value pair. This data type is used as a request parameter in
  # the SetTagsForResource action and a response element in the
  # ListTagsForResource action.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A tag key.
    member key : ::String, "key", required: true

    # A value assigned to a tag key.
    member value : ::String, "value"

    define_shape_methods
  end

  # The metadata about the Amazon Inspector application data metrics
  # collected by the agent. This data type is used as the response element
  # in the GetTelemetryMetadata action.
  class TelemetryMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A specific type of behavioral data that is collected by the agent.
    member message_type : ::String, "messageType", required: true

    # **Required.**
    # The count of messages that the agent sends to the Amazon Inspector
    # service.
    member count : ::Int64, "count", required: true

    # The data size of messages that the agent sends to the Amazon Inspector
    # service.
    member data_size : ::Int64, "dataSize"

    define_shape_methods
  end

  # This data type is used in the AssessmentRunFilter data type.
  class TimestampRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum value of the timestamp range.
    member begin_date : ::Time, "beginDate", converter: AWS::JSON::EpochSecondsConverter

    # The maximum value of the timestamp range.
    member end_date : ::Time, "endDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UnsubscribeFromEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the assessment template that is used during the event for
    # which you want to stop receiving SNS notifications.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The event for which you want to stop receiving SNS notifications.
    member event : (AWS::Inspector::InspectorEvent | ::String), "event", converter: AWS::Inspector::Converters::InspectorEvent, required: true

    # **Required.**
    # The ARN of the SNS topic to which SNS notifications are sent.
    member topic_arn : ::String, "topicArn", required: true

    define_shape_methods
  end

  struct UnsupportedFeatureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    member can_retry : ::Bool, "canRetry"

    define_shape_methods
  end

  # Used by the GetAssessmentReport API. The request was rejected because
  # you tried to generate a report for an assessment run that existed before
  # reporting was supported in Amazon Inspector. You can only generate
  # reports for assessment runs that took place or will take place after
  # generating reports in Amazon Inspector became available.
  class UnsupportedFeatureException < ServiceError
    json_error UnsupportedFeatureExceptionPayload, message: message, message_key: "message"
  end

  class UpdateAssessmentTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the assessment target that you want to update.
    member assessment_target_arn : ::String, "assessmentTargetArn", required: true

    # **Required.**
    # The name of the assessment target that you want to update.
    member assessment_target_name : ::String, "assessmentTargetName", required: true

    # The ARN of the resource group that is used to specify the new resource
    # group to associate with the assessment target.
    member resource_group_arn : ::String, "resourceGroupArn"

    define_shape_methods
  end
end
