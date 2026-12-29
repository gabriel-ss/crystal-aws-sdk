require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::IoTThingsGraph
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("IotThingsGraphFrontEndService", "iotthingsgraph", "1.1", config, sdk_id: "IoTThingsGraph")
    end

    # **Deprecated.** since: 2022-08-30
    #
    # Associates a device with a concrete thing that is in the user's
    # registry.
    #
    # A thing can be associated with only one device at a time. If you
    # associate a thing with a new device id, its previous association will
    # be removed.
    @[Deprecated("since: 2022-08-30")]
    json_operation associate_entity_to_thing, "AssociateEntityToThing", ::AWS::IoTThingsGraph::AssociateEntityToThingRequest, ::AWS::IoTThingsGraph::AssociateEntityToThingResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Creates a workflow template. Workflows can be created only in the
    # user's namespace. (The public namespace contains only entities.) The
    # workflow can contain only entities in the specified namespace. The
    # workflow is validated against the entities in the latest version of
    # the user's namespace unless another namespace version is specified in
    # the request.
    @[Deprecated("since: 2022-08-30")]
    json_operation create_flow_template, "CreateFlowTemplate", ::AWS::IoTThingsGraph::CreateFlowTemplateRequest, ::AWS::IoTThingsGraph::CreateFlowTemplateResponse,
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Creates a system instance.
    #
    # This action validates the system instance, prepares the
    # deployment-related resources. For Greengrass deployments, it updates
    # the Greengrass group that is specified by the `greengrassGroupName`
    # parameter. It also adds a file to the S3 bucket specified by the
    # `s3BucketName` parameter. You need to call `DeploySystemInstance`
    # after running this action.
    #
    # For Greengrass deployments, since this action modifies and adds
    # resources to a Greengrass group and an S3 bucket on the caller's
    # behalf, the calling identity must have write permissions to both the
    # specified Greengrass group and S3 bucket. Otherwise, the call will
    # fail with an authorization error.
    #
    # For cloud deployments, this action requires a `flowActionsRoleArn`
    # value. This is an IAM role that has permissions to access AWS
    # services, such as AWS Lambda and AWS IoT, that the flow uses when it
    # executes.
    #
    # If the definition document doesn't specify a version of the user's
    # namespace, the latest version will be used by default.
    @[Deprecated("since: 2022-08-30")]
    json_operation create_system_instance, "CreateSystemInstance", ::AWS::IoTThingsGraph::CreateSystemInstanceRequest, ::AWS::IoTThingsGraph::CreateSystemInstanceResponse,
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Creates a system. The system is validated against the entities in the
    # latest version of the user's namespace unless another namespace
    # version is specified in the request.
    @[Deprecated("since: 2022-08-30")]
    json_operation create_system_template, "CreateSystemTemplate", ::AWS::IoTThingsGraph::CreateSystemTemplateRequest, ::AWS::IoTThingsGraph::CreateSystemTemplateResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceAlreadyExistsException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Deletes a workflow. Any new system or deployment that contains this
    # workflow will fail to update or deploy. Existing deployments that
    # contain the workflow will continue to run (since they use a snapshot
    # of the workflow taken at the time of deployment).
    @[Deprecated("since: 2022-08-30")]
    json_operation delete_flow_template, "DeleteFlowTemplate", ::AWS::IoTThingsGraph::DeleteFlowTemplateRequest, ::AWS::IoTThingsGraph::DeleteFlowTemplateResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceInUseException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Deletes the specified namespace. This action deletes all of the
    # entities in the namespace. Delete the systems and flows that use
    # entities in the namespace before performing this action. This action
    # takes no request parameters.
    @[Deprecated("since: 2022-08-30")]
    json_operation delete_namespace, "DeleteNamespace", ::AWS::IoTThingsGraph::DeleteNamespaceRequest, ::AWS::IoTThingsGraph::DeleteNamespaceResponse,
      errors: [InternalFailureException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Deletes a system instance. Only system instances that have never been
    # deployed, or that have been undeployed can be deleted.
    #
    # Users can create a new system instance that has the same ID as a
    # deleted system instance.
    @[Deprecated("since: 2022-08-30")]
    json_operation delete_system_instance, "DeleteSystemInstance", ::AWS::IoTThingsGraph::DeleteSystemInstanceRequest, ::AWS::IoTThingsGraph::DeleteSystemInstanceResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceInUseException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Deletes a system. New deployments can't contain the system after its
    # deletion. Existing deployments that contain the system will continue
    # to work because they use a snapshot of the system that is taken when
    # it is deployed.
    @[Deprecated("since: 2022-08-30")]
    json_operation delete_system_template, "DeleteSystemTemplate", ::AWS::IoTThingsGraph::DeleteSystemTemplateRequest, ::AWS::IoTThingsGraph::DeleteSystemTemplateResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceInUseException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # **Greengrass and Cloud Deployments**
    #
    # Deploys the system instance to the target specified in
    # `CreateSystemInstance`.
    #
    # **Greengrass Deployments**
    #
    # If the system or any workflows and entities have been updated before
    # this action is called, then the deployment will create a new Amazon
    # Simple Storage Service resource file and then deploy it.
    #
    # Since this action creates a Greengrass deployment on the caller's
    # behalf, the calling identity must have write permissions to the
    # specified Greengrass group. Otherwise, the call will fail with an
    # authorization error.
    #
    # For information about the artifacts that get added to your Greengrass
    # core device when you use this API, see [AWS IoT Things Graph and AWS
    # IoT
    # Greengrass](https://docs.aws.amazon.com/thingsgraph/latest/ug/iot-tg-greengrass.html).
    @[Deprecated("since: 2022-08-30")]
    json_operation deploy_system_instance, "DeploySystemInstance", ::AWS::IoTThingsGraph::DeploySystemInstanceRequest, ::AWS::IoTThingsGraph::DeploySystemInstanceResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Deprecates the specified workflow. This action marks the workflow for
    # deletion. Deprecated flows can't be deployed, but existing deployments
    # will continue to run.
    @[Deprecated("since: 2022-08-30")]
    json_operation deprecate_flow_template, "DeprecateFlowTemplate", ::AWS::IoTThingsGraph::DeprecateFlowTemplateRequest, ::AWS::IoTThingsGraph::DeprecateFlowTemplateResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Deprecates the specified system.
    @[Deprecated("since: 2022-08-30")]
    json_operation deprecate_system_template, "DeprecateSystemTemplate", ::AWS::IoTThingsGraph::DeprecateSystemTemplateRequest, ::AWS::IoTThingsGraph::DeprecateSystemTemplateResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Gets the latest version of the user's namespace and the public version
    # that it is tracking.
    @[Deprecated("since: 2022-08-30")]
    json_operation describe_namespace, "DescribeNamespace", ::AWS::IoTThingsGraph::DescribeNamespaceRequest, ::AWS::IoTThingsGraph::DescribeNamespaceResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Dissociates a device entity from a concrete thing. The action takes
    # only the type of the entity that you need to dissociate because only
    # one entity of a particular type can be associated with a thing.
    @[Deprecated("since: 2022-08-30")]
    json_operation dissociate_entity_from_thing, "DissociateEntityFromThing", ::AWS::IoTThingsGraph::DissociateEntityFromThingRequest, ::AWS::IoTThingsGraph::DissociateEntityFromThingResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Gets definitions of the specified entities. Uses the latest version of
    # the user's namespace by default. This API returns the following TDM
    # entities.
    #
    # - Properties
    # - States
    # - Events
    # - Actions
    # - Capabilities
    # - Mappings
    # - Devices
    # - Device Models
    # - Services
    #
    # This action doesn't return definitions for systems, flows, and
    # deployments.
    @[Deprecated("since: 2022-08-30")]
    json_operation get_entities, "GetEntities", ::AWS::IoTThingsGraph::GetEntitiesRequest, ::AWS::IoTThingsGraph::GetEntitiesResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Gets the latest version of the `DefinitionDocument` and
    # `FlowTemplateSummary` for the specified workflow.
    @[Deprecated("since: 2022-08-30")]
    json_operation get_flow_template, "GetFlowTemplate", ::AWS::IoTThingsGraph::GetFlowTemplateRequest, ::AWS::IoTThingsGraph::GetFlowTemplateResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Gets revisions of the specified workflow. Only the last 100 revisions
    # are stored. If the workflow has been deprecated, this action will
    # return revisions that occurred before the deprecation. This action
    # won't work for workflows that have been deleted.
    @[Deprecated("since: 2022-08-30")]
    json_operation get_flow_template_revisions, "GetFlowTemplateRevisions", ::AWS::IoTThingsGraph::GetFlowTemplateRevisionsRequest, ::AWS::IoTThingsGraph::GetFlowTemplateRevisionsResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Gets the status of a namespace deletion task.
    @[Deprecated("since: 2022-08-30")]
    json_operation get_namespace_deletion_status, "GetNamespaceDeletionStatus", ::AWS::IoTThingsGraph::GetNamespaceDeletionStatusRequest, ::AWS::IoTThingsGraph::GetNamespaceDeletionStatusResponse,
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Gets a system instance.
    @[Deprecated("since: 2022-08-30")]
    json_operation get_system_instance, "GetSystemInstance", ::AWS::IoTThingsGraph::GetSystemInstanceRequest, ::AWS::IoTThingsGraph::GetSystemInstanceResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Gets a system.
    @[Deprecated("since: 2022-08-30")]
    json_operation get_system_template, "GetSystemTemplate", ::AWS::IoTThingsGraph::GetSystemTemplateRequest, ::AWS::IoTThingsGraph::GetSystemTemplateResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Gets revisions made to the specified system template. Only the
    # previous 100 revisions are stored. If the system has been deprecated,
    # this action will return the revisions that occurred before its
    # deprecation. This action won't work with systems that have been
    # deleted.
    @[Deprecated("since: 2022-08-30")]
    json_operation get_system_template_revisions, "GetSystemTemplateRevisions", ::AWS::IoTThingsGraph::GetSystemTemplateRevisionsRequest, ::AWS::IoTThingsGraph::GetSystemTemplateRevisionsResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Gets the status of the specified upload.
    @[Deprecated("since: 2022-08-30")]
    json_operation get_upload_status, "GetUploadStatus", ::AWS::IoTThingsGraph::GetUploadStatusRequest, ::AWS::IoTThingsGraph::GetUploadStatusResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Returns a list of objects that contain information about events in a
    # flow execution.
    @[Deprecated("since: 2022-08-30")]
    json_operation list_flow_execution_messages, "ListFlowExecutionMessages", ::AWS::IoTThingsGraph::ListFlowExecutionMessagesRequest, ::AWS::IoTThingsGraph::ListFlowExecutionMessagesResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Lists all tags on an AWS IoT Things Graph resource.
    @[Deprecated("since: 2022-08-30")]
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::IoTThingsGraph::ListTagsForResourceRequest, ::AWS::IoTThingsGraph::ListTagsForResourceResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceAlreadyExistsException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Searches for entities of the specified type. You can search for
    # entities in your namespace and the public namespace that you're
    # tracking.
    @[Deprecated("since: 2022-08-30")]
    json_operation search_entities, "SearchEntities", ::AWS::IoTThingsGraph::SearchEntitiesRequest, ::AWS::IoTThingsGraph::SearchEntitiesResponse,
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Searches for AWS IoT Things Graph workflow execution instances.
    @[Deprecated("since: 2022-08-30")]
    json_operation search_flow_executions, "SearchFlowExecutions", ::AWS::IoTThingsGraph::SearchFlowExecutionsRequest, ::AWS::IoTThingsGraph::SearchFlowExecutionsResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Searches for summary information about workflows.
    @[Deprecated("since: 2022-08-30")]
    json_operation search_flow_templates, "SearchFlowTemplates", ::AWS::IoTThingsGraph::SearchFlowTemplatesRequest, ::AWS::IoTThingsGraph::SearchFlowTemplatesResponse,
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Searches for system instances in the user's account.
    @[Deprecated("since: 2022-08-30")]
    json_operation search_system_instances, "SearchSystemInstances", ::AWS::IoTThingsGraph::SearchSystemInstancesRequest, ::AWS::IoTThingsGraph::SearchSystemInstancesResponse,
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Searches for summary information about systems in the user's account.
    # You can filter by the ID of a workflow to return only systems that use
    # the specified workflow.
    @[Deprecated("since: 2022-08-30")]
    json_operation search_system_templates, "SearchSystemTemplates", ::AWS::IoTThingsGraph::SearchSystemTemplatesRequest, ::AWS::IoTThingsGraph::SearchSystemTemplatesResponse,
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Searches for things associated with the specified entity. You can
    # search by both device and device model.
    #
    # For example, if two different devices, camera1 and camera2, implement
    # the camera device model, the user can associate thing1 to camera1 and
    # thing2 to camera2. `SearchThings(camera2)` will return only thing2,
    # but `SearchThings(camera)` will return both thing1 and thing2.
    #
    # This action searches for exact matches and doesn't perform partial
    # text matching.
    @[Deprecated("since: 2022-08-30")]
    json_operation search_things, "SearchThings", ::AWS::IoTThingsGraph::SearchThingsRequest, ::AWS::IoTThingsGraph::SearchThingsResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Creates a tag for the specified resource.
    @[Deprecated("since: 2022-08-30")]
    json_operation tag_resource, "TagResource", ::AWS::IoTThingsGraph::TagResourceRequest, ::AWS::IoTThingsGraph::TagResourceResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceAlreadyExistsException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Removes a system instance from its target (Cloud or Greengrass).
    @[Deprecated("since: 2022-08-30")]
    json_operation undeploy_system_instance, "UndeploySystemInstance", ::AWS::IoTThingsGraph::UndeploySystemInstanceRequest, ::AWS::IoTThingsGraph::UndeploySystemInstanceResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Removes a tag from the specified resource.
    @[Deprecated("since: 2022-08-30")]
    json_operation untag_resource, "UntagResource", ::AWS::IoTThingsGraph::UntagResourceRequest, ::AWS::IoTThingsGraph::UntagResourceResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceAlreadyExistsException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Updates the specified workflow. All deployed systems and system
    # instances that use the workflow will see the changes in the flow when
    # it is redeployed. If you don't want this behavior, copy the workflow
    # (creating a new workflow with a different ID), and update the copy.
    # The workflow can contain only entities in the specified namespace.
    @[Deprecated("since: 2022-08-30")]
    json_operation update_flow_template, "UpdateFlowTemplate", ::AWS::IoTThingsGraph::UpdateFlowTemplateRequest, ::AWS::IoTThingsGraph::UpdateFlowTemplateResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Updates the specified system. You don't need to run this action after
    # updating a workflow. Any deployment that uses the system will see the
    # changes in the system when it is redeployed.
    @[Deprecated("since: 2022-08-30")]
    json_operation update_system_template, "UpdateSystemTemplate", ::AWS::IoTThingsGraph::UpdateSystemTemplateRequest, ::AWS::IoTThingsGraph::UpdateSystemTemplateResponse,
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # **Deprecated.** since: 2022-08-30
    #
    # Asynchronously uploads one or more entity definitions to the user's
    # namespace. The `document` parameter is required if
    # `syncWithPublicNamespace` and `deleteExistingEntites` are false. If
    # the `syncWithPublicNamespace` parameter is set to `true`, the user's
    # namespace will synchronize with the latest version of the public
    # namespace. If `deprecateExistingEntities` is set to true, all entities
    # in the latest version will be deleted before the new
    # `DefinitionDocument` is uploaded.
    #
    # When a user uploads entity definitions for the first time, the service
    # creates a new namespace for the user. The new namespace tracks the
    # public namespace. Currently users can have only one namespace. The
    # namespace version increments whenever a user uploads entity
    # definitions that are backwards-incompatible and whenever a user sets
    # the `syncWithPublicNamespace` parameter or the
    # `deprecateExistingEntities` parameter to `true`.
    #
    # The IDs for all of the entities should be in URN format. Each entity
    # must be in the user's namespace. Users can't create entities in the
    # public namespace, but entity definitions can refer to entities in the
    # public namespace.
    #
    # Valid entities are `Device`, `DeviceModel`, `Service`, `Capability`,
    # `State`, `Action`, `Event`, `Property`, `Mapping`, `Enum`.
    @[Deprecated("since: 2022-08-30")]
    json_operation upload_entity_definitions, "UploadEntityDefinitions", ::AWS::IoTThingsGraph::UploadEntityDefinitionsRequest, ::AWS::IoTThingsGraph::UploadEntityDefinitionsResponse,
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException]

    def get_flow_template_revisions_pages(input : GetFlowTemplateRevisionsRequest) : ::Iterator(GetFlowTemplateRevisionsResponse)
      Paginators::GetFlowTemplateRevisions.new(self, input)
    end

    define_kwargs_overload(:get_flow_template_revisions_pages, GetFlowTemplateRevisionsRequest, ::Iterator(GetFlowTemplateRevisionsResponse))

    def get_flow_template_revisions_each_item(input : GetFlowTemplateRevisionsRequest) : ::Iterator(FlowTemplateSummary)
      get_flow_template_revisions_pages(input).flat_map do |page|
        page.summaries || ::Array(FlowTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_flow_template_revisions_each_item, GetFlowTemplateRevisionsRequest, ::Iterator(FlowTemplateSummary))

    def get_system_template_revisions_pages(input : GetSystemTemplateRevisionsRequest) : ::Iterator(GetSystemTemplateRevisionsResponse)
      Paginators::GetSystemTemplateRevisions.new(self, input)
    end

    define_kwargs_overload(:get_system_template_revisions_pages, GetSystemTemplateRevisionsRequest, ::Iterator(GetSystemTemplateRevisionsResponse))

    def get_system_template_revisions_each_item(input : GetSystemTemplateRevisionsRequest) : ::Iterator(SystemTemplateSummary)
      get_system_template_revisions_pages(input).flat_map do |page|
        page.summaries || ::Array(SystemTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_system_template_revisions_each_item, GetSystemTemplateRevisionsRequest, ::Iterator(SystemTemplateSummary))

    def list_flow_execution_messages_pages(input : ListFlowExecutionMessagesRequest) : ::Iterator(ListFlowExecutionMessagesResponse)
      Paginators::ListFlowExecutionMessages.new(self, input)
    end

    define_kwargs_overload(:list_flow_execution_messages_pages, ListFlowExecutionMessagesRequest, ::Iterator(ListFlowExecutionMessagesResponse))

    def list_flow_execution_messages_each_item(input : ListFlowExecutionMessagesRequest) : ::Iterator(FlowExecutionMessage)
      list_flow_execution_messages_pages(input).flat_map do |page|
        page.messages || ::Array(FlowExecutionMessage?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_flow_execution_messages_each_item, ListFlowExecutionMessagesRequest, ::Iterator(FlowExecutionMessage))

    def list_tags_for_resource_pages(input : ListTagsForResourceRequest) : ::Iterator(ListTagsForResourceResponse)
      Paginators::ListTagsForResource.new(self, input)
    end

    define_kwargs_overload(:list_tags_for_resource_pages, ListTagsForResourceRequest, ::Iterator(ListTagsForResourceResponse))

    def list_tags_for_resource_each_item(input : ListTagsForResourceRequest) : ::Iterator(Tag)
      list_tags_for_resource_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_for_resource_each_item, ListTagsForResourceRequest, ::Iterator(Tag))

    def search_entities_pages(input : SearchEntitiesRequest) : ::Iterator(SearchEntitiesResponse)
      Paginators::SearchEntities.new(self, input)
    end

    define_kwargs_overload(:search_entities_pages, SearchEntitiesRequest, ::Iterator(SearchEntitiesResponse))

    def search_entities_each_item(input : SearchEntitiesRequest) : ::Iterator(EntityDescription)
      search_entities_pages(input).flat_map do |page|
        page.descriptions || ::Array(EntityDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_entities_each_item, SearchEntitiesRequest, ::Iterator(EntityDescription))

    def search_flow_executions_pages(input : SearchFlowExecutionsRequest) : ::Iterator(SearchFlowExecutionsResponse)
      Paginators::SearchFlowExecutions.new(self, input)
    end

    define_kwargs_overload(:search_flow_executions_pages, SearchFlowExecutionsRequest, ::Iterator(SearchFlowExecutionsResponse))

    def search_flow_executions_each_item(input : SearchFlowExecutionsRequest) : ::Iterator(FlowExecutionSummary)
      search_flow_executions_pages(input).flat_map do |page|
        page.summaries || ::Array(FlowExecutionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_flow_executions_each_item, SearchFlowExecutionsRequest, ::Iterator(FlowExecutionSummary))

    def search_flow_templates_pages(input : SearchFlowTemplatesRequest) : ::Iterator(SearchFlowTemplatesResponse)
      Paginators::SearchFlowTemplates.new(self, input)
    end

    define_kwargs_overload(:search_flow_templates_pages, SearchFlowTemplatesRequest, ::Iterator(SearchFlowTemplatesResponse))

    def search_flow_templates_each_item(input : SearchFlowTemplatesRequest) : ::Iterator(FlowTemplateSummary)
      search_flow_templates_pages(input).flat_map do |page|
        page.summaries || ::Array(FlowTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_flow_templates_each_item, SearchFlowTemplatesRequest, ::Iterator(FlowTemplateSummary))

    def search_system_instances_pages(input : SearchSystemInstancesRequest) : ::Iterator(SearchSystemInstancesResponse)
      Paginators::SearchSystemInstances.new(self, input)
    end

    define_kwargs_overload(:search_system_instances_pages, SearchSystemInstancesRequest, ::Iterator(SearchSystemInstancesResponse))

    def search_system_instances_each_item(input : SearchSystemInstancesRequest) : ::Iterator(SystemInstanceSummary)
      search_system_instances_pages(input).flat_map do |page|
        page.summaries || ::Array(SystemInstanceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_system_instances_each_item, SearchSystemInstancesRequest, ::Iterator(SystemInstanceSummary))

    def search_system_templates_pages(input : SearchSystemTemplatesRequest) : ::Iterator(SearchSystemTemplatesResponse)
      Paginators::SearchSystemTemplates.new(self, input)
    end

    define_kwargs_overload(:search_system_templates_pages, SearchSystemTemplatesRequest, ::Iterator(SearchSystemTemplatesResponse))

    def search_system_templates_each_item(input : SearchSystemTemplatesRequest) : ::Iterator(SystemTemplateSummary)
      search_system_templates_pages(input).flat_map do |page|
        page.summaries || ::Array(SystemTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_system_templates_each_item, SearchSystemTemplatesRequest, ::Iterator(SystemTemplateSummary))

    def search_things_pages(input : SearchThingsRequest) : ::Iterator(SearchThingsResponse)
      Paginators::SearchThings.new(self, input)
    end

    define_kwargs_overload(:search_things_pages, SearchThingsRequest, ::Iterator(SearchThingsResponse))

    def search_things_each_item(input : SearchThingsRequest) : ::Iterator(Thing)
      search_things_pages(input).flat_map do |page|
        page.things || ::Array(Thing?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_things_each_item, SearchThingsRequest, ::Iterator(Thing))
    OPERATIONS = {
      {name: :associate_entity_to_thing, input: AssociateEntityToThingRequest, output: AssociateEntityToThingResponse, kind: :request},
      {name: :create_flow_template, input: CreateFlowTemplateRequest, output: CreateFlowTemplateResponse, kind: :request},
      {name: :create_system_instance, input: CreateSystemInstanceRequest, output: CreateSystemInstanceResponse, kind: :request},
      {name: :create_system_template, input: CreateSystemTemplateRequest, output: CreateSystemTemplateResponse, kind: :request},
      {name: :delete_flow_template, input: DeleteFlowTemplateRequest, output: DeleteFlowTemplateResponse, kind: :request},
      {name: :delete_namespace, input: DeleteNamespaceRequest, output: DeleteNamespaceResponse, kind: :request},
      {name: :delete_system_instance, input: DeleteSystemInstanceRequest, output: DeleteSystemInstanceResponse, kind: :request},
      {name: :delete_system_template, input: DeleteSystemTemplateRequest, output: DeleteSystemTemplateResponse, kind: :request},
      {name: :deploy_system_instance, input: DeploySystemInstanceRequest, output: DeploySystemInstanceResponse, kind: :request},
      {name: :deprecate_flow_template, input: DeprecateFlowTemplateRequest, output: DeprecateFlowTemplateResponse, kind: :request},
      {name: :deprecate_system_template, input: DeprecateSystemTemplateRequest, output: DeprecateSystemTemplateResponse, kind: :request},
      {name: :describe_namespace, input: DescribeNamespaceRequest, output: DescribeNamespaceResponse, kind: :request},
      {name: :dissociate_entity_from_thing, input: DissociateEntityFromThingRequest, output: DissociateEntityFromThingResponse, kind: :request},
      {name: :get_entities, input: GetEntitiesRequest, output: GetEntitiesResponse, kind: :request},
      {name: :get_flow_template, input: GetFlowTemplateRequest, output: GetFlowTemplateResponse, kind: :request},
      {name: :get_flow_template_revisions, input: GetFlowTemplateRevisionsRequest, output: GetFlowTemplateRevisionsResponse, kind: :request},
      {name: :get_namespace_deletion_status, input: GetNamespaceDeletionStatusRequest, output: GetNamespaceDeletionStatusResponse, kind: :request},
      {name: :get_system_instance, input: GetSystemInstanceRequest, output: GetSystemInstanceResponse, kind: :request},
      {name: :get_system_template, input: GetSystemTemplateRequest, output: GetSystemTemplateResponse, kind: :request},
      {name: :get_system_template_revisions, input: GetSystemTemplateRevisionsRequest, output: GetSystemTemplateRevisionsResponse, kind: :request},
      {name: :get_upload_status, input: GetUploadStatusRequest, output: GetUploadStatusResponse, kind: :request},
      {name: :list_flow_execution_messages, input: ListFlowExecutionMessagesRequest, output: ListFlowExecutionMessagesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :search_entities, input: SearchEntitiesRequest, output: SearchEntitiesResponse, kind: :request},
      {name: :search_flow_executions, input: SearchFlowExecutionsRequest, output: SearchFlowExecutionsResponse, kind: :request},
      {name: :search_flow_templates, input: SearchFlowTemplatesRequest, output: SearchFlowTemplatesResponse, kind: :request},
      {name: :search_system_instances, input: SearchSystemInstancesRequest, output: SearchSystemInstancesResponse, kind: :request},
      {name: :search_system_templates, input: SearchSystemTemplatesRequest, output: SearchSystemTemplatesResponse, kind: :request},
      {name: :search_things, input: SearchThingsRequest, output: SearchThingsResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :undeploy_system_instance, input: UndeploySystemInstanceRequest, output: UndeploySystemInstanceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_flow_template, input: UpdateFlowTemplateRequest, output: UpdateFlowTemplateResponse, kind: :request},
      {name: :update_system_template, input: UpdateSystemTemplateRequest, output: UpdateSystemTemplateResponse, kind: :request},
      {name: :upload_entity_definitions, input: UploadEntityDefinitionsRequest, output: UploadEntityDefinitionsResponse, kind: :request},
    }
  end
end
