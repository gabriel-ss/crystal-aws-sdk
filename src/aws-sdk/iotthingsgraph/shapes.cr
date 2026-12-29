require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::IoTThingsGraph
  class AssociateEntityToThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the thing to which the entity is to be associated.
    member thing_name : ::String, "thingName", required: true

    # **Required.**
    # The ID of the device to be associated with the thing.
    #
    # The ID should be in the following format.
    #
    # `urn:tdm:REGION/ACCOUNT ID/default:device:DEVICENAME`
    member entity_id : ::String, "entityId", required: true

    # The version of the user's namespace. Defaults to the latest version of
    # the user's namespace.
    member namespace_version : ::Int64, "namespaceVersion"

    define_shape_methods
  end

  class AssociateEntityToThingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateFlowTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The workflow `DefinitionDocument`.
    member definition : AWS::IoTThingsGraph::DefinitionDocument, "definition", required: true

    # The namespace version in which the workflow is to be created.
    #
    # If no value is specified, the latest version is used by default.
    member compatible_namespace_version : ::Int64, "compatibleNamespaceVersion"

    define_shape_methods
  end

  class CreateFlowTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The summary object that describes the created workflow.
    member summary : AWS::IoTThingsGraph::FlowTemplateSummary, "summary"

    define_shape_methods
  end

  class CreateSystemInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Metadata, consisting of key-value pairs, that can be used to
    # categorize your system instances.
    member tags : ::Array(AWS::IoTThingsGraph::Tag), "tags"

    # **Required.**
    member definition : AWS::IoTThingsGraph::DefinitionDocument, "definition", required: true

    # **Required.**
    # The target type of the deployment. Valid values are `GREENGRASS` and
    # `CLOUD`.
    member target : (AWS::IoTThingsGraph::DeploymentTarget | ::String), "target", converter: AWS::IoTThingsGraph::Converters::DeploymentTarget, required: true

    # The name of the Greengrass group where the system instance will be
    # deployed. This value is required if the value of the `target`
    # parameter is `GREENGRASS`.
    member greengrass_group_name : ::String, "greengrassGroupName"

    # The name of the Amazon Simple Storage Service bucket that will be used
    # to store and deploy the system instance's resource file. This value is
    # required if the value of the `target` parameter is `GREENGRASS`.
    member s3_bucket_name : ::String, "s3BucketName"

    member metrics_configuration : AWS::IoTThingsGraph::MetricsConfiguration, "metricsConfiguration"

    # The ARN of the IAM role that AWS IoT Things Graph will assume when it
    # executes the flow. This role must have read and write access to AWS
    # Lambda and AWS IoT and any other AWS services that the flow uses when
    # it executes. This value is required if the value of the `target`
    # parameter is `CLOUD`.
    member flow_actions_role_arn : ::String, "flowActionsRoleArn"

    define_shape_methods
  end

  class CreateSystemInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The summary object that describes the new system instance.
    member summary : AWS::IoTThingsGraph::SystemInstanceSummary, "summary"

    define_shape_methods
  end

  class CreateSystemTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `DefinitionDocument` used to create the system.
    member definition : AWS::IoTThingsGraph::DefinitionDocument, "definition", required: true

    # The namespace version in which the system is to be created.
    #
    # If no value is specified, the latest version is used by default.
    member compatible_namespace_version : ::Int64, "compatibleNamespaceVersion"

    define_shape_methods
  end

  class CreateSystemTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The summary object that describes the created system.
    member summary : AWS::IoTThingsGraph::SystemTemplateSummary, "summary"

    define_shape_methods
  end

  # A document that defines an entity.
  class DefinitionDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The language used to define the entity. `GRAPHQL` is the only valid
    # value.
    member language : (AWS::IoTThingsGraph::DefinitionLanguage | ::String), "language", converter: AWS::IoTThingsGraph::Converters::DefinitionLanguage, required: true

    # **Required.**
    # The GraphQL text that defines the entity.
    member text : ::String, "text", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTThingsGraph::DefinitionLanguage, DefinitionLanguage,
    {Graphql, "GRAPHQL", ""},
  )

  class DeleteFlowTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the workflow to be deleted.
    #
    # The ID should be in the following format.
    #
    # `urn:tdm:REGION/ACCOUNT ID/default:workflow:WORKFLOWNAME`
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class DeleteFlowTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the namespace to be deleted.
    member namespace_arn : ::String, "namespaceArn"

    # The name of the namespace to be deleted.
    member namespace_name : ::String, "namespaceName"

    define_shape_methods
  end

  class DeleteSystemInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the system instance to be deleted.
    member id : ::String, "id"

    define_shape_methods
  end

  class DeleteSystemInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSystemTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the system to be deleted.
    #
    # The ID should be in the following format.
    #
    # `urn:tdm:REGION/ACCOUNT ID/default:system:SYSTEMNAME`
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class DeleteSystemTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An object that contains the ID and revision number of a workflow or
  # system that is part of a deployment.
  class DependencyRevision
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the workflow or system.
    member id : ::String, "id"

    # The revision number of the workflow or system.
    member revision_number : ::Int64, "revisionNumber"

    define_shape_methods
  end

  class DeploySystemInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the system instance. This value is returned by the
    # `CreateSystemInstance` action.
    #
    # The ID should be in the following format.
    #
    # `urn:tdm:REGION/ACCOUNT ID/default:deployment:DEPLOYMENTNAME`
    member id : ::String, "id"

    define_shape_methods
  end

  class DeploySystemInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object that contains summary information about a system instance
    # that was deployed.
    member summary : AWS::IoTThingsGraph::SystemInstanceSummary, "summary", required: true

    # The ID of the Greengrass deployment used to deploy the system
    # instance.
    member greengrass_deployment_id : ::String, "greengrassDeploymentId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTThingsGraph::DeploymentTarget, DeploymentTarget,
    {Greengrass, "GREENGRASS", ""},
    {Cloud, "CLOUD", ""},
  )

  class DeprecateFlowTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the workflow to be deleted.
    #
    # The ID should be in the following format.
    #
    # `urn:tdm:REGION/ACCOUNT ID/default:workflow:WORKFLOWNAME`
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class DeprecateFlowTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeprecateSystemTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the system to delete.
    #
    # The ID should be in the following format.
    #
    # `urn:tdm:REGION/ACCOUNT ID/default:system:SYSTEMNAME`
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class DeprecateSystemTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the user's namespace. Set this to `aws` to get the public
    # namespace.
    member namespace_name : ::String, "namespaceName"

    define_shape_methods
  end

  class DescribeNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the namespace.
    member namespace_arn : ::String, "namespaceArn"

    # The name of the namespace.
    member namespace_name : ::String, "namespaceName"

    # The name of the public namespace that the latest namespace version is
    # tracking.
    member tracking_namespace_name : ::String, "trackingNamespaceName"

    # The version of the public namespace that the latest version is
    # tracking.
    member tracking_namespace_version : ::Int64, "trackingNamespaceVersion"

    # The version of the user's namespace to describe.
    member namespace_version : ::Int64, "namespaceVersion"

    define_shape_methods
  end

  class DissociateEntityFromThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the thing to disassociate.
    member thing_name : ::String, "thingName", required: true

    # **Required.**
    # The entity type from which to disassociate the thing.
    member entity_type : (AWS::IoTThingsGraph::EntityType | ::String), "entityType", converter: AWS::IoTThingsGraph::Converters::EntityType, required: true

    define_shape_methods
  end

  class DissociateEntityFromThingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Describes the properties of an entity.
  class EntityDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The entity ID.
    member id : ::String, "id"

    # The entity ARN.
    member arn : ::String, "arn"

    # The entity type.
    member type_ : (AWS::IoTThingsGraph::EntityType | ::String), "type", converter: AWS::IoTThingsGraph::Converters::EntityType

    # The time at which the entity was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The definition document of the entity.
    member definition : AWS::IoTThingsGraph::DefinitionDocument, "definition"

    define_shape_methods
  end

  # An object that filters an entity search. Multiple filters function as OR
  # criteria in the search. For example a search that includes a `NAMESPACE`
  # and a `REFERENCED_ENTITY_ID` filter searches for entities in the
  # specified namespace that use the entity specified by the value of
  # `REFERENCED_ENTITY_ID`.
  class EntityFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the entity search filter field. `REFERENCED_ENTITY_ID`
    # filters on entities that are used by the entity in the result set. For
    # example, you can filter on the ID of a property that is used in a
    # state.
    member name : (AWS::IoTThingsGraph::EntityFilterName | ::String), "name", converter: AWS::IoTThingsGraph::Converters::EntityFilterName

    # An array of string values for the search filter field. Multiple values
    # function as AND criteria in the search.
    member value : ::Array(::String), "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTThingsGraph::EntityFilterName, EntityFilterName,
    {Name, "NAME", ""},
    {Namespace, "NAMESPACE", ""},
    {SemanticTypePath, "SEMANTIC_TYPE_PATH", ""},
    {ReferencedEntityId, "REFERENCED_ENTITY_ID", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTThingsGraph::EntityType, EntityType,
    {Device, "DEVICE", ""},
    {Service, "SERVICE", ""},
    {DeviceModel, "DEVICE_MODEL", ""},
    {Capability, "CAPABILITY", ""},
    {State, "STATE", ""},
    {Action, "ACTION", ""},
    {Event, "EVENT", ""},
    {Property, "PROPERTY", ""},
    {Mapping, "MAPPING", ""},
    {Enum, "ENUM", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTThingsGraph::FlowExecutionEventType, FlowExecutionEventType,
    {ExecutionStarted, "EXECUTION_STARTED", ""},
    {ExecutionFailed, "EXECUTION_FAILED", ""},
    {ExecutionAborted, "EXECUTION_ABORTED", ""},
    {ExecutionSucceeded, "EXECUTION_SUCCEEDED", ""},
    {StepStarted, "STEP_STARTED", ""},
    {StepFailed, "STEP_FAILED", ""},
    {StepSucceeded, "STEP_SUCCEEDED", ""},
    {ActivityScheduled, "ACTIVITY_SCHEDULED", ""},
    {ActivityStarted, "ACTIVITY_STARTED", ""},
    {ActivityFailed, "ACTIVITY_FAILED", ""},
    {ActivitySucceeded, "ACTIVITY_SUCCEEDED", ""},
    {StartFlowExecutionTask, "START_FLOW_EXECUTION_TASK", ""},
    {ScheduleNextReadyStepsTask, "SCHEDULE_NEXT_READY_STEPS_TASK", ""},
    {ThingActionTask, "THING_ACTION_TASK", ""},
    {ThingActionTaskFailed, "THING_ACTION_TASK_FAILED", ""},
    {ThingActionTaskSucceeded, "THING_ACTION_TASK_SUCCEEDED", ""},
    {AcknowledgeTaskMessage, "ACKNOWLEDGE_TASK_MESSAGE", ""},
  )

  # An object that contains information about a flow event.
  class FlowExecutionMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the message.
    member message_id : ::String, "messageId"

    # The type of flow event .
    member event_type : (AWS::IoTThingsGraph::FlowExecutionEventType | ::String), "eventType", converter: AWS::IoTThingsGraph::Converters::FlowExecutionEventType

    # The date and time when the message was last updated.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter

    # A string containing information about the flow event.
    member payload : ::String, "payload"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTThingsGraph::FlowExecutionStatus, FlowExecutionStatus,
    {Running, "RUNNING", ""},
    {Aborted, "ABORTED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # An object that contains summary information about a flow execution.
  class FlowExecutionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the flow execution.
    member flow_execution_id : ::String, "flowExecutionId"

    # The current status of the flow execution.
    member status : (AWS::IoTThingsGraph::FlowExecutionStatus | ::String), "status", converter: AWS::IoTThingsGraph::Converters::FlowExecutionStatus

    # The ID of the system instance that contains the flow.
    member system_instance_id : ::String, "systemInstanceId"

    # The ID of the flow.
    member flow_template_id : ::String, "flowTemplateId"

    # The date and time when the flow execution summary was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the flow execution summary was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # An object that contains a workflow's definition and summary information.
  class FlowTemplateDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains summary information about a workflow.
    member summary : AWS::IoTThingsGraph::FlowTemplateSummary, "summary"

    # A workflow's definition document.
    member definition : AWS::IoTThingsGraph::DefinitionDocument, "definition"

    # The version of the user's namespace against which the workflow was
    # validated. Use this value in your system instance.
    member validated_namespace_version : ::Int64, "validatedNamespaceVersion"

    define_shape_methods
  end

  # An object that filters a workflow search.
  class FlowTemplateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the search filter field.
    member name : (AWS::IoTThingsGraph::FlowTemplateFilterName | ::String), "name", converter: AWS::IoTThingsGraph::Converters::FlowTemplateFilterName, required: true

    # **Required.**
    # An array of string values for the search filter field. Multiple values
    # function as AND criteria in the search.
    member value : ::Array(::String), "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTThingsGraph::FlowTemplateFilterName, FlowTemplateFilterName,
    {DeviceModelId, "DEVICE_MODEL_ID", ""},
  )

  # An object that contains summary information about a workflow.
  class FlowTemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the workflow.
    member id : ::String, "id"

    # The ARN of the workflow.
    member arn : ::String, "arn"

    # The revision number of the workflow.
    member revision_number : ::Int64, "revisionNumber"

    # The date when the workflow was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetEntitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of entity IDs.
    #
    # The IDs should be in the following format.
    #
    # `urn:tdm:REGION/ACCOUNT ID/default:device:DEVICENAME`
    member ids : ::Array(::String), "ids", required: true

    # The version of the user's namespace. Defaults to the latest version of
    # the user's namespace.
    member namespace_version : ::Int64, "namespaceVersion"

    define_shape_methods
  end

  class GetEntitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of descriptions for the specified entities.
    member descriptions : ::Array(AWS::IoTThingsGraph::EntityDescription), "descriptions"

    define_shape_methods
  end

  class GetFlowTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the workflow.
    #
    # The ID should be in the following format.
    #
    # `urn:tdm:REGION/ACCOUNT ID/default:workflow:WORKFLOWNAME`
    member id : ::String, "id", required: true

    # The number of the workflow revision to retrieve.
    member revision_number : ::Int64, "revisionNumber"

    define_shape_methods
  end

  class GetFlowTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The object that describes the specified workflow.
    member description : AWS::IoTThingsGraph::FlowTemplateDescription, "description"

    define_shape_methods
  end

  class GetFlowTemplateRevisionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the workflow.
    #
    # The ID should be in the following format.
    #
    # `urn:tdm:REGION/ACCOUNT ID/default:workflow:WORKFLOWNAME`
    member id : ::String, "id", required: true

    # The string that specifies the next page of results. Use this when
    # you're paginating results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetFlowTemplateRevisionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that provide summary data about each revision.
    member summaries : ::Array(AWS::IoTThingsGraph::FlowTemplateSummary), "summaries"

    # The string to specify as `nextToken` when you request the next page of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetNamespaceDeletionStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetNamespaceDeletionStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the namespace that is being deleted.
    member namespace_arn : ::String, "namespaceArn"

    # The name of the namespace that is being deleted.
    member namespace_name : ::String, "namespaceName"

    # The status of the deletion request.
    member status : (AWS::IoTThingsGraph::NamespaceDeletionStatus | ::String), "status", converter: AWS::IoTThingsGraph::Converters::NamespaceDeletionStatus

    # An error code returned by the namespace deletion task.
    member error_code : (AWS::IoTThingsGraph::NamespaceDeletionStatusErrorCodes | ::String), "errorCode", converter: AWS::IoTThingsGraph::Converters::NamespaceDeletionStatusErrorCodes

    # An error code returned by the namespace deletion task.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  class GetSystemInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the system deployment instance. This value is returned by
    # `CreateSystemInstance`.
    #
    # The ID should be in the following format.
    #
    # `urn:tdm:REGION/ACCOUNT ID/default:deployment:DEPLOYMENTNAME`
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class GetSystemInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that describes the system instance.
    member description : AWS::IoTThingsGraph::SystemInstanceDescription, "description"

    define_shape_methods
  end

  class GetSystemTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the system to get. This ID must be in the user's namespace.
    #
    # The ID should be in the following format.
    #
    # `urn:tdm:REGION/ACCOUNT ID/default:system:SYSTEMNAME`
    member id : ::String, "id", required: true

    # The number that specifies the revision of the system to get.
    member revision_number : ::Int64, "revisionNumber"

    define_shape_methods
  end

  class GetSystemTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains summary data about the system.
    member description : AWS::IoTThingsGraph::SystemTemplateDescription, "description"

    define_shape_methods
  end

  class GetSystemTemplateRevisionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the system template.
    #
    # The ID should be in the following format.
    #
    # `urn:tdm:REGION/ACCOUNT ID/default:system:SYSTEMNAME`
    member id : ::String, "id", required: true

    # The string that specifies the next page of results. Use this when
    # you're paginating results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetSystemTemplateRevisionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that contain summary data about the system
    # template revisions.
    member summaries : ::Array(AWS::IoTThingsGraph::SystemTemplateSummary), "summaries"

    # The string to specify as `nextToken` when you request the next page of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetUploadStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the upload. This value is returned by the
    # `UploadEntityDefinitions` action.
    member upload_id : ::String, "uploadId", required: true

    define_shape_methods
  end

  class GetUploadStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the upload.
    member upload_id : ::String, "uploadId", required: true

    # **Required.**
    # The status of the upload. The initial status is `IN_PROGRESS`. The
    # response show all validation failures if the upload fails.
    member upload_status : (AWS::IoTThingsGraph::UploadStatus | ::String), "uploadStatus", converter: AWS::IoTThingsGraph::Converters::UploadStatus, required: true

    # **Required.**
    # The date at which the upload was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The ARN of the upload.
    member namespace_arn : ::String, "namespaceArn"

    # The name of the upload's namespace.
    member namespace_name : ::String, "namespaceName"

    # The version of the user's namespace. Defaults to the latest version of
    # the user's namespace.
    member namespace_version : ::Int64, "namespaceVersion"

    # The reason for an upload failure.
    member failure_reason : ::Array(::String), "failureReason"

    define_shape_methods
  end

  struct InternalFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  class InternalFailureException < ServiceError
    json_error InternalFailureExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListFlowExecutionMessagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the flow execution.
    member flow_execution_id : ::String, "flowExecutionId", required: true

    # The string that specifies the next page of results. Use this when
    # you're paginating results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListFlowExecutionMessagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects that contain information about events in the
    # specified flow execution.
    member messages : ::Array(AWS::IoTThingsGraph::FlowExecutionMessage), "messages"

    # The string to specify as `nextToken` when you request the next page of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of tags to return.
    member max_results : ::Int32, "maxResults"

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource whose tags are to be
    # returned.
    member resource_arn : ::String, "resourceArn", required: true

    # The token that specifies the next page of results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of tags returned by the `ListTagsForResource` operation.
    member tags : ::Array(AWS::IoTThingsGraph::Tag), "tags"

    # The token that specifies the next page of results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # An object that specifies whether cloud metrics are collected in a
  # deployment and, if so, what role is used to collect metrics.
  class MetricsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A Boolean that specifies whether cloud metrics are collected.
    member cloud_metric_enabled : ::Bool, "cloudMetricEnabled", default: false

    # The ARN of the role that is used to collect cloud metrics.
    member metric_rule_role_arn : ::String, "metricRuleRoleArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTThingsGraph::NamespaceDeletionStatus, NamespaceDeletionStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTThingsGraph::NamespaceDeletionStatusErrorCodes, NamespaceDeletionStatusErrorCodes,
    {ValidationFailed, "VALIDATION_FAILED", ""},
  )

  struct ResourceAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  class ResourceAlreadyExistsException < ServiceError
    json_error ResourceAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  class SearchEntitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The entity types for which to search.
    member entity_types : ::Array((AWS::IoTThingsGraph::EntityType | ::String)), "entityTypes", converter: ::JSON::ArrayConverter(AWS::IoTThingsGraph::Converters::EntityType), required: true

    # Optional filter to apply to the search. Valid filters are `NAME`
    # `NAMESPACE`, `SEMANTIC_TYPE_PATH` and `REFERENCED_ENTITY_ID`.
    # `REFERENCED_ENTITY_ID` filters on entities that are used by the entity
    # in the result set. For example, you can filter on the ID of a property
    # that is used in a state.
    #
    # Multiple filters function as OR criteria in the query. Multiple values
    # passed inside the filter function as AND criteria.
    member filters : ::Array(AWS::IoTThingsGraph::EntityFilter), "filters"

    # The string that specifies the next page of results. Use this when
    # you're paginating results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    # The version of the user's namespace. Defaults to the latest version of
    # the user's namespace.
    member namespace_version : ::Int64, "namespaceVersion"

    define_shape_methods
  end

  class SearchEntitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of descriptions for each entity returned in the search
    # result.
    member descriptions : ::Array(AWS::IoTThingsGraph::EntityDescription), "descriptions"

    # The string to specify as `nextToken` when you request the next page of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class SearchFlowExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the system instance that contains the flow.
    member system_instance_id : ::String, "systemInstanceId", required: true

    # The ID of a flow execution.
    member flow_execution_id : ::String, "flowExecutionId"

    # The date and time of the earliest flow execution to return.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time of the latest flow execution to return.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The string that specifies the next page of results. Use this when
    # you're paginating results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class SearchFlowExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that contain summary information about each
    # workflow execution in the result set.
    member summaries : ::Array(AWS::IoTThingsGraph::FlowExecutionSummary), "summaries"

    # The string to specify as `nextToken` when you request the next page of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class SearchFlowTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that limit the result set. The only valid filter
    # is `DEVICE_MODEL_ID`.
    member filters : ::Array(AWS::IoTThingsGraph::FlowTemplateFilter), "filters"

    # The string that specifies the next page of results. Use this when
    # you're paginating results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class SearchFlowTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that contain summary information about each
    # workflow in the result set.
    member summaries : ::Array(AWS::IoTThingsGraph::FlowTemplateSummary), "summaries"

    # The string to specify as `nextToken` when you request the next page of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class SearchSystemInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Optional filter to apply to the search. Valid filters are
    # `SYSTEM_TEMPLATE_ID`, `STATUS`, and `GREENGRASS_GROUP_NAME`.
    #
    # Multiple filters function as OR criteria in the query. Multiple values
    # passed inside the filter function as AND criteria.
    member filters : ::Array(AWS::IoTThingsGraph::SystemInstanceFilter), "filters"

    # The string that specifies the next page of results. Use this when
    # you're paginating results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class SearchSystemInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that contain summary data abour the system
    # instances in the result set.
    member summaries : ::Array(AWS::IoTThingsGraph::SystemInstanceSummary), "summaries"

    # The string to specify as `nextToken` when you request the next page of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class SearchSystemTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of filters that limit the result set. The only valid filter
    # is `FLOW_TEMPLATE_ID`.
    member filters : ::Array(AWS::IoTThingsGraph::SystemTemplateFilter), "filters"

    # The string that specifies the next page of results. Use this when
    # you're paginating results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class SearchSystemTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects that contain summary information about each system
    # deployment in the result set.
    member summaries : ::Array(AWS::IoTThingsGraph::SystemTemplateSummary), "summaries"

    # The string to specify as `nextToken` when you request the next page of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class SearchThingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the entity to which the things are associated.
    #
    # The IDs should be in the following format.
    #
    # `urn:tdm:REGION/ACCOUNT ID/default:device:DEVICENAME`
    member entity_id : ::String, "entityId", required: true

    # The string that specifies the next page of results. Use this when
    # you're paginating results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    # The version of the user's namespace. Defaults to the latest version of
    # the user's namespace.
    member namespace_version : ::Int64, "namespaceVersion"

    define_shape_methods
  end

  class SearchThingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of things in the result set.
    member things : ::Array(AWS::IoTThingsGraph::Thing), "things"

    # The string to specify as `nextToken` when you request the next page of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTThingsGraph::SystemInstanceDeploymentStatus, SystemInstanceDeploymentStatus,
    {NotDeployed, "NOT_DEPLOYED", ""},
    {Bootstrap, "BOOTSTRAP", ""},
    {DeployInProgress, "DEPLOY_IN_PROGRESS", ""},
    {DeployedInTarget, "DEPLOYED_IN_TARGET", ""},
    {UndeployInProgress, "UNDEPLOY_IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {PendingDelete, "PENDING_DELETE", ""},
    {DeletedInTarget, "DELETED_IN_TARGET", ""},
  )

  # An object that contains a system instance definition and summary
  # information.
  class SystemInstanceDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains summary information about a system instance.
    member summary : AWS::IoTThingsGraph::SystemInstanceSummary, "summary"

    member definition : AWS::IoTThingsGraph::DefinitionDocument, "definition"

    # The Amazon Simple Storage Service bucket where information about a
    # system instance is stored.
    member s3_bucket_name : ::String, "s3BucketName"

    member metrics_configuration : AWS::IoTThingsGraph::MetricsConfiguration, "metricsConfiguration"

    # The version of the user's namespace against which the system instance
    # was validated.
    member validated_namespace_version : ::Int64, "validatedNamespaceVersion"

    # A list of objects that contain all of the IDs and revision numbers of
    # workflows and systems that are used in a system instance.
    member validated_dependency_revisions : ::Array(AWS::IoTThingsGraph::DependencyRevision), "validatedDependencyRevisions"

    # The AWS Identity and Access Management (IAM) role that AWS IoT Things
    # Graph assumes during flow execution in a cloud deployment. This role
    # must have read and write permissionss to AWS Lambda and AWS IoT and to
    # any other AWS services that the flow uses.
    member flow_actions_role_arn : ::String, "flowActionsRoleArn"

    define_shape_methods
  end

  # An object that filters a system instance search. Multiple filters
  # function as OR criteria in the search. For example a search that
  # includes a GREENGRASS_GROUP_NAME and a STATUS filter searches for system
  # instances in the specified Greengrass group that have the specified
  # status.
  class SystemInstanceFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the search filter field.
    member name : (AWS::IoTThingsGraph::SystemInstanceFilterName | ::String), "name", converter: AWS::IoTThingsGraph::Converters::SystemInstanceFilterName

    # An array of string values for the search filter field. Multiple values
    # function as AND criteria in the search.
    member value : ::Array(::String), "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTThingsGraph::SystemInstanceFilterName, SystemInstanceFilterName,
    {SystemTemplateId, "SYSTEM_TEMPLATE_ID", ""},
    {Status, "STATUS", ""},
    {GreengrassGroupName, "GREENGRASS_GROUP_NAME", ""},
  )

  # An object that contains summary information about a system instance.
  class SystemInstanceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the system instance.
    member id : ::String, "id"

    # The ARN of the system instance.
    member arn : ::String, "arn"

    # The status of the system instance.
    member status : (AWS::IoTThingsGraph::SystemInstanceDeploymentStatus | ::String), "status", converter: AWS::IoTThingsGraph::Converters::SystemInstanceDeploymentStatus

    # The target of the system instance.
    member target : (AWS::IoTThingsGraph::DeploymentTarget | ::String), "target", converter: AWS::IoTThingsGraph::Converters::DeploymentTarget

    # The ID of the Greengrass group where the system instance is deployed.
    member greengrass_group_name : ::String, "greengrassGroupName"

    # The date when the system instance was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the system instance was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The ID of the Greengrass group where the system instance is deployed.
    member greengrass_group_id : ::String, "greengrassGroupId"

    # The version of the Greengrass group where the system instance is
    # deployed.
    member greengrass_group_version_id : ::String, "greengrassGroupVersionId"

    define_shape_methods
  end

  # An object that contains a system's definition document and summary
  # information.
  class SystemTemplateDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains summary information about a system.
    member summary : AWS::IoTThingsGraph::SystemTemplateSummary, "summary"

    # The definition document of a system.
    member definition : AWS::IoTThingsGraph::DefinitionDocument, "definition"

    # The namespace version against which the system was validated. Use this
    # value in your system instance.
    member validated_namespace_version : ::Int64, "validatedNamespaceVersion"

    define_shape_methods
  end

  # An object that filters a system search.
  class SystemTemplateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the system search filter field.
    member name : (AWS::IoTThingsGraph::SystemTemplateFilterName | ::String), "name", converter: AWS::IoTThingsGraph::Converters::SystemTemplateFilterName, required: true

    # **Required.**
    # An array of string values for the search filter field. Multiple values
    # function as AND criteria in the search.
    member value : ::Array(::String), "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTThingsGraph::SystemTemplateFilterName, SystemTemplateFilterName,
    {FlowTemplateId, "FLOW_TEMPLATE_ID", ""},
  )

  # An object that contains information about a system.
  class SystemTemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the system.
    member id : ::String, "id"

    # The ARN of the system.
    member arn : ::String, "arn"

    # The revision number of the system.
    member revision_number : ::Int64, "revisionNumber"

    # The date when the system was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Metadata assigned to an AWS IoT Things Graph resource consisting of a
  # key-value pair.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The required name of the tag. The string value can be from 1 to 128
    # Unicode characters in length.
    member key : ::String, "key", required: true

    # **Required.**
    # The optional value of the tag. The string value can be from 1 to 256
    # Unicode characters in length.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource whose tags are
    # returned.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # A list of tags to add to the resource.>
    member tags : ::Array(AWS::IoTThingsGraph::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An AWS IoT thing.
  class Thing
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the thing.
    member thing_arn : ::String, "thingArn"

    # The name of the thing.
    member thing_name : ::String, "thingName"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UndeploySystemInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the system instance to remove from its target.
    member id : ::String, "id"

    define_shape_methods
  end

  class UndeploySystemInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains summary information about the system instance
    # that was removed from its target.
    member summary : AWS::IoTThingsGraph::SystemInstanceSummary, "summary"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource whose tags are to be
    # removed.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # A list of tag key names to remove from the resource. You don't specify
    # the value. Both the key and its associated value are removed.
    #
    # This parameter to the API requires a JSON text string argument. For
    # information on how to format a JSON parameter for the various command
    # line tool environments, see [Using JSON for
    # Parameters](https://docs.aws.amazon.com/cli/latest/userguide/cli-usage-parameters.html#cli-using-param-json)
    # in the *AWS CLI User Guide*.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateFlowTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the workflow to be updated.
    #
    # The ID should be in the following format.
    #
    # `urn:tdm:REGION/ACCOUNT ID/default:workflow:WORKFLOWNAME`
    member id : ::String, "id", required: true

    # **Required.**
    # The `DefinitionDocument` that contains the updated workflow
    # definition.
    member definition : AWS::IoTThingsGraph::DefinitionDocument, "definition", required: true

    # The version of the user's namespace.
    #
    # If no value is specified, the latest version is used by default. Use
    # the `GetFlowTemplateRevisions` if you want to find earlier revisions
    # of the flow to update.
    member compatible_namespace_version : ::Int64, "compatibleNamespaceVersion"

    define_shape_methods
  end

  class UpdateFlowTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object containing summary information about the updated workflow.
    member summary : AWS::IoTThingsGraph::FlowTemplateSummary, "summary"

    define_shape_methods
  end

  class UpdateSystemTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the system to be updated.
    #
    # The ID should be in the following format.
    #
    # `urn:tdm:REGION/ACCOUNT ID/default:system:SYSTEMNAME`
    member id : ::String, "id", required: true

    # **Required.**
    # The `DefinitionDocument` that contains the updated system definition.
    member definition : AWS::IoTThingsGraph::DefinitionDocument, "definition", required: true

    # The version of the user's namespace. Defaults to the latest version of
    # the user's namespace.
    #
    # If no value is specified, the latest version is used by default.
    member compatible_namespace_version : ::Int64, "compatibleNamespaceVersion"

    define_shape_methods
  end

  class UpdateSystemTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object containing summary information about the updated system.
    member summary : AWS::IoTThingsGraph::SystemTemplateSummary, "summary"

    define_shape_methods
  end

  class UploadEntityDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `DefinitionDocument` that defines the updated entities.
    member document : AWS::IoTThingsGraph::DefinitionDocument, "document"

    # A Boolean that specifies whether to synchronize with the latest
    # version of the public namespace. If set to `true`, the upload will
    # create a new namespace version.
    member sync_with_public_namespace : ::Bool, "syncWithPublicNamespace"

    # A Boolean that specifies whether to deprecate all entities in the
    # latest version before uploading the new `DefinitionDocument`. If set
    # to `true`, the upload will create a new namespace version.
    member deprecate_existing_entities : ::Bool, "deprecateExistingEntities"

    define_shape_methods
  end

  class UploadEntityDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID that specifies the upload action. You can use this to track the
    # status of the upload.
    member upload_id : ::String, "uploadId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTThingsGraph::UploadStatus, UploadStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )
end
