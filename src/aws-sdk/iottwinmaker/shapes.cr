require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::IoTTwinMaker
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Access is denied.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # An error returned by the `BatchPutProperty` action.
  class BatchPutPropertyError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member error_code : ::String, "errorCode", required: true

    # **Required.**
    # The error message.
    member error_message : ::String, "errorMessage", required: true

    # **Required.**
    # An object that contains information about errors returned by the
    # `BatchPutProperty` action.
    member entry : AWS::IoTTwinMaker::PropertyValueEntry, "entry", required: true

    define_shape_methods
  end

  # An object that contains information about errors returned by the
  # `BatchPutProperty` action.
  class BatchPutPropertyErrorEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of objects that contain information about errors returned by
    # the `BatchPutProperty` action.
    member errors : ::Array(AWS::IoTTwinMaker::BatchPutPropertyError), "errors", required: true

    define_shape_methods
  end

  class BatchPutPropertyValuesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace that contains the properties to set.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # An object that maps strings to the property value entries to set. Each
    # string in the mapping must be unique to this object.
    member entries : ::Array(AWS::IoTTwinMaker::PropertyValueEntry), "entries", required: true

    define_shape_methods
  end

  class BatchPutPropertyValuesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Entries that caused errors in the batch put operation.
    member error_entries : ::Array(AWS::IoTTwinMaker::BatchPutPropertyErrorEntry), "errorEntries", required: true

    define_shape_methods
  end

  # Information about the pricing bundle.
  class BundleInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The bundle names.
    member bundle_names : ::Array(::String), "bundleNames", required: true

    # The pricing tier.
    member pricing_tier : (AWS::IoTTwinMaker::PricingTier | ::String), "pricingTier", converter: AWS::IoTTwinMaker::Converters::PricingTier

    define_shape_methods
  end

  class CancelMetadataTransferJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The metadata transfer job Id.
    member metadata_transfer_job_id : ::String, "metadataTransferJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "metadataTransferJobId"}

    define_shape_methods
  end

  class CancelMetadataTransferJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metadata transfer job Id.
    member metadata_transfer_job_id : ::String, "metadataTransferJobId", required: true

    # **Required.**
    # The metadata transfer job ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # Used to update the DateTime property.
    member update_date_time : ::Time, "updateDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The metadata transfer job's status.
    member status : AWS::IoTTwinMaker::MetadataTransferJobStatus, "status", required: true

    # The metadata transfer job's progress.
    member progress : AWS::IoTTwinMaker::MetadataTransferJobProgress, "progress"

    define_shape_methods
  end

  # A description of the column in the query results.
  class ColumnDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the column description.
    member name : ::String, "name"

    # The type of the column description.
    member type_ : (AWS::IoTTwinMaker::ColumnType | ::String), "type", converter: AWS::IoTTwinMaker::Converters::ColumnType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::ColumnType, ColumnType,
    {Node, "NODE", ""},
    {Edge, "EDGE", ""},
    {Value, "VALUE", ""},
  )

  # The component property group request.
  class ComponentPropertyGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The group type.
    member group_type : (AWS::IoTTwinMaker::GroupType | ::String), "groupType", converter: AWS::IoTTwinMaker::Converters::GroupType

    # The property names.
    member property_names : ::Array(::String), "propertyNames"

    # The update type.
    member update_type : (AWS::IoTTwinMaker::PropertyGroupUpdateType | ::String), "updateType", converter: AWS::IoTTwinMaker::Converters::PropertyGroupUpdateType

    define_shape_methods
  end

  # The component property group response.
  class ComponentPropertyGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The group type.
    member group_type : (AWS::IoTTwinMaker::GroupType | ::String), "groupType", converter: AWS::IoTTwinMaker::Converters::GroupType, required: true

    # **Required.**
    # The names of properties
    member property_names : ::Array(::String), "propertyNames", required: true

    # **Required.**
    # A Boolean value that specifies whether the property group is inherited
    # from a parent entity
    member is_inherited : ::Bool, "isInherited", required: true

    define_shape_methods
  end

  # An object that sets information about a component type create or update
  # request.
  class ComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The description of the component request.
    member description : ::String, "description"

    # The ID of the component type.
    member component_type_id : ::String, "componentTypeId"

    # An object that maps strings to the properties to set in the component
    # type. Each string in the mapping must be unique to this object.
    member properties : ::Hash(::String, AWS::IoTTwinMaker::PropertyRequest), "properties"

    # The property groups.
    member property_groups : ::Hash(::String, AWS::IoTTwinMaker::ComponentPropertyGroupRequest), "propertyGroups"

    define_shape_methods
  end

  # An object that returns information about a component type create or
  # update request.
  class ComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the component.
    member component_name : ::String, "componentName"

    # The description of the component type.
    member description : ::String, "description"

    # The ID of the component type.
    member component_type_id : ::String, "componentTypeId"

    # The status of the component type.
    member status : AWS::IoTTwinMaker::Status, "status"

    # The name of the property definition set in the request.
    member defined_in : ::String, "definedIn"

    # An object that maps strings to the properties to set in the component
    # type. Each string in the mapping must be unique to this object.
    member properties : ::Hash(::String, AWS::IoTTwinMaker::PropertyResponse), "properties"

    # The property groups.
    member property_groups : ::Hash(::String, AWS::IoTTwinMaker::ComponentPropertyGroupResponse), "propertyGroups"

    # The syncSource of the sync job, if this entity was created by a sync
    # job.
    member sync_source : ::String, "syncSource"

    # This flag notes whether all properties of the component are returned
    # in the API response. The maximum number of properties returned is 800.
    member are_all_properties_returned : ::Bool, "areAllPropertiesReturned"

    # This lists objects that contain information about the
    # `compositeComponents`.
    member composite_components : ::Hash(::String, AWS::IoTTwinMaker::ComponentSummary), "compositeComponents"

    # This flag notes whether all `compositeComponents` are returned in the
    # API response.
    member are_all_composite_components_returned : ::Bool, "areAllCompositeComponentsReturned"

    define_shape_methods
  end

  # An object that returns information about a component summary.
  class ComponentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the component.
    member component_name : ::String, "componentName", required: true

    # **Required.**
    # The ID of the component type.
    member component_type_id : ::String, "componentTypeId", required: true

    # **Required.**
    # The status of the component type.
    member status : AWS::IoTTwinMaker::Status, "status", required: true

    # The name of the property definition set in the request.
    member defined_in : ::String, "definedIn"

    # The description of the component request.
    member description : ::String, "description"

    # The property groups.
    member property_groups : ::Hash(::String, AWS::IoTTwinMaker::ComponentPropertyGroupResponse), "propertyGroups"

    # The `syncSource` of the sync job, if this entity was created by a sync
    # job.
    member sync_source : ::String, "syncSource"

    # This string specifies the path to the composite component, starting
    # from the top-level component.
    member component_path : ::String, "componentPath"

    define_shape_methods
  end

  # An object that contains information about a component type.
  class ComponentTypeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the component type.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the component type.
    member component_type_id : ::String, "componentTypeId", required: true

    # **Required.**
    # The date and time when the component type was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the component type was last updated.
    member update_date_time : ::Time, "updateDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the component type.
    member description : ::String, "description"

    # The current status of the component type.
    member status : AWS::IoTTwinMaker::Status, "status"

    # The component type name.
    member component_type_name : ::String, "componentTypeName"

    define_shape_methods
  end

  # The component update request.
  class ComponentUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The update type of the component update request.
    member update_type : (AWS::IoTTwinMaker::ComponentUpdateType | ::String), "updateType", converter: AWS::IoTTwinMaker::Converters::ComponentUpdateType

    # The description of the component type.
    member description : ::String, "description"

    # The ID of the component type.
    member component_type_id : ::String, "componentTypeId"

    # An object that maps strings to the properties to set in the component
    # type update. Each string in the mapping must be unique to this object.
    member property_updates : ::Hash(::String, AWS::IoTTwinMaker::PropertyRequest), "propertyUpdates"

    # The property group updates.
    member property_group_updates : ::Hash(::String, AWS::IoTTwinMaker::ComponentPropertyGroupRequest), "propertyGroupUpdates"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::ComponentUpdateType, ComponentUpdateType,
    {Create, "CREATE", ""},
    {Update, "UPDATE", ""},
    {Delete, "DELETE", ""},
  )

  # An object that sets information about the composite component update
  # request.
  class CompositeComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The description of the component type.
    member description : ::String, "description"

    # This is an object that maps strings to the properties to set in the
    # component type. Each string in the mapping must be unique to this
    # object.
    member properties : ::Hash(::String, AWS::IoTTwinMaker::PropertyRequest), "properties"

    # The property groups.
    member property_groups : ::Hash(::String, AWS::IoTTwinMaker::ComponentPropertyGroupRequest), "propertyGroups"

    define_shape_methods
  end

  # An object that sets information about the composite component types of a
  # component type.
  class CompositeComponentTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This is the `componentTypeId` that the `compositeComponentType` refers
    # to.
    member component_type_id : ::String, "componentTypeId"

    define_shape_methods
  end

  # An object that returns information about the composite component types
  # of a component type.
  class CompositeComponentTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This is the `componentTypeId` that this `compositeComponentType`
    # refers to.
    member component_type_id : ::String, "componentTypeId"

    # This boolean indicates whether this `compositeComponentType` is
    # inherited from its parent.
    member is_inherited : ::Bool, "isInherited"

    define_shape_methods
  end

  # An object that sets information about the composite component update
  # request.
  class CompositeComponentUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The update type of the component update request.
    member update_type : (AWS::IoTTwinMaker::ComponentUpdateType | ::String), "updateType", converter: AWS::IoTTwinMaker::Converters::ComponentUpdateType

    # The description of the component type.
    member description : ::String, "description"

    # An object that maps strings to the properties to set in the component
    # type update. Each string in the mapping must be unique to this object.
    member property_updates : ::Hash(::String, AWS::IoTTwinMaker::PropertyRequest), "propertyUpdates"

    # The property group updates.
    member property_group_updates : ::Hash(::String, AWS::IoTTwinMaker::ComponentPropertyGroupRequest), "propertyGroupUpdates"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A conflict occurred.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  struct ConnectorFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The connector failed.
  class ConnectorFailureException < ServiceError
    json_error ConnectorFailureExceptionPayload, message: message, message_key: "message"
  end

  struct ConnectorTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The connector timed out.
  class ConnectorTimeoutException < ServiceError
    json_error ConnectorTimeoutExceptionPayload, message: message, message_key: "message"
  end

  class CreateComponentTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace that contains the component type.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The ID of the component type.
    member component_type_id : ::String, "componentTypeId", ignore_serialize: true, required: true, http: {location: :label, wire: "componentTypeId"}

    # A Boolean value that specifies whether an entity can have more than
    # one component of this type.
    member is_singleton : ::Bool, "isSingleton"

    # The description of the component type.
    member description : ::String, "description"

    # An object that maps strings to the property definitions in the
    # component type. Each string in the mapping must be unique to this
    # object.
    member property_definitions : ::Hash(::String, AWS::IoTTwinMaker::PropertyDefinitionRequest), "propertyDefinitions"

    # Specifies the parent component type to extend.
    member extends_from : ::Array(::String), "extendsFrom"

    # An object that maps strings to the functions in the component type.
    # Each string in the mapping must be unique to this object.
    member functions : ::Hash(::String, AWS::IoTTwinMaker::FunctionRequest), "functions"

    # Metadata that you can use to manage the component type.
    member tags : ::Hash(::String, ::String), "tags"

    member property_groups : ::Hash(::String, AWS::IoTTwinMaker::PropertyGroupRequest), "propertyGroups"

    # A friendly name for the component type.
    member component_type_name : ::String, "componentTypeName"

    # This is an object that maps strings to `compositeComponentTypes` of
    # the `componentType`. `CompositeComponentType` is referenced by
    # `componentTypeId`.
    member composite_component_types : ::Hash(::String, AWS::IoTTwinMaker::CompositeComponentTypeRequest), "compositeComponentTypes"

    define_shape_methods
  end

  class CreateComponentTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the component type.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time when the entity was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current state of the component type.
    member state : (AWS::IoTTwinMaker::State | ::String), "state", converter: AWS::IoTTwinMaker::Converters::State, required: true

    define_shape_methods
  end

  class CreateEntityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace that contains the entity.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The name of the entity.
    member entity_name : ::String, "entityName", required: true

    # The ID of the entity.
    member entity_id : ::String, "entityId"

    # The description of the entity.
    member description : ::String, "description"

    # An object that maps strings to the components in the entity. Each
    # string in the mapping must be unique to this object.
    member components : ::Hash(::String, AWS::IoTTwinMaker::ComponentRequest), "components"

    # This is an object that maps strings to `compositeComponent` updates in
    # the request. Each key of the map represents the `componentPath` of the
    # `compositeComponent`.
    member composite_components : ::Hash(::String, AWS::IoTTwinMaker::CompositeComponentRequest), "compositeComponents"

    # The ID of the entity's parent entity.
    member parent_entity_id : ::String, "parentEntityId"

    # Metadata that you can use to manage the entity.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateEntityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the entity.
    member entity_id : ::String, "entityId", required: true

    # **Required.**
    # The ARN of the entity.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time when the entity was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current state of the entity.
    member state : (AWS::IoTTwinMaker::State | ::String), "state", converter: AWS::IoTTwinMaker::Converters::State, required: true

    define_shape_methods
  end

  class CreateMetadataTransferJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The metadata transfer job Id.
    member metadata_transfer_job_id : ::String, "metadataTransferJobId"

    # The metadata transfer job description.
    member description : ::String, "description"

    # **Required.**
    # The metadata transfer job sources.
    member sources : ::Array(AWS::IoTTwinMaker::SourceConfiguration), "sources", required: true

    # **Required.**
    # The metadata transfer job destination.
    member destination : AWS::IoTTwinMaker::DestinationConfiguration, "destination", required: true

    define_shape_methods
  end

  class CreateMetadataTransferJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metadata transfer job Id.
    member metadata_transfer_job_id : ::String, "metadataTransferJobId", required: true

    # **Required.**
    # The metadata transfer job ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The The metadata transfer job creation DateTime property.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The metadata transfer job response status.
    member status : AWS::IoTTwinMaker::MetadataTransferJobStatus, "status", required: true

    define_shape_methods
  end

  class CreateSceneRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace that contains the scene.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The ID of the scene.
    member scene_id : ::String, "sceneId", required: true

    # **Required.**
    # The relative path that specifies the location of the content
    # definition file.
    member content_location : ::String, "contentLocation", required: true

    # The description for this scene.
    member description : ::String, "description"

    # A list of capabilities that the scene uses to render itself.
    member capabilities : ::Array(::String), "capabilities"

    # Metadata that you can use to manage the scene.
    member tags : ::Hash(::String, ::String), "tags"

    # The request metadata.
    member scene_metadata : ::Hash(::String, ::String), "sceneMetadata"

    define_shape_methods
  end

  class CreateSceneResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the scene.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time when the scene was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class CreateSyncJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The workspace ID.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The sync source.
    #
    # **Note:**
    #
    # Currently the only supported syncSoource is `SITEWISE`.
    member sync_source : ::String, "syncSource", ignore_serialize: true, required: true, http: {location: :label, wire: "syncSource"}

    # **Required.**
    # The SyncJob IAM role. This IAM role is used by the SyncJob to read
    # from the syncSource, and create, update, or delete the corresponding
    # resources.
    member sync_role : ::String, "syncRole", required: true

    # The SyncJob tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateSyncJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The SyncJob ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time for the SyncJob creation.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The SyncJob response state.
    member state : (AWS::IoTTwinMaker::SyncJobState | ::String), "state", converter: AWS::IoTTwinMaker::Converters::SyncJobState, required: true

    define_shape_methods
  end

  class CreateWorkspaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # The description of the workspace.
    member description : ::String, "description"

    # The ARN of the S3 bucket where resources associated with the workspace
    # are stored.
    member s3_location : ::String, "s3Location"

    # The ARN of the execution role associated with the workspace.
    member role : ::String, "role"

    # Metadata that you can use to manage the workspace
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateWorkspaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the workspace.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time when the workspace was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The data connector.
  class DataConnector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Lambda function associated with this data connector.
    member lambda : AWS::IoTTwinMaker::LambdaFunction, "lambda"

    # A Boolean value that specifies whether the data connector is native to
    # IoT TwinMaker.
    member is_native : ::Bool, "isNative"

    define_shape_methods
  end

  # An object that specifies the data type of a property.
  class DataType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The underlying type of the data type.
    member type_ : (AWS::IoTTwinMaker::Type | ::String), "type", converter: AWS::IoTTwinMaker::Converters::Type, required: true

    # The nested type in the data type.
    member nested_type : AWS::IoTTwinMaker::DataType, "nestedType"

    # The allowed values for this data type.
    member allowed_values : ::Array(AWS::IoTTwinMaker::DataValue), "allowedValues"

    # The unit of measure used in this data type.
    member unit_of_measure : ::String, "unitOfMeasure"

    # A relationship that associates a component with another component.
    member relationship : AWS::IoTTwinMaker::Relationship, "relationship"

    define_shape_methods
  end

  # An object that specifies a value for a property.
  class DataValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A Boolean value.
    member boolean_value : ::Bool, "booleanValue"

    # A double value.
    member double_value : ::Float64, "doubleValue", converter: AWS::JSON::Float64Converter

    # An integer value.
    member integer_value : ::Int32, "integerValue"

    # A long value.
    member long_value : ::Int64, "longValue"

    # A string value.
    member string_value : ::String, "stringValue"

    # A list of multiple values.
    member list_value : ::Array(AWS::IoTTwinMaker::DataValue), "listValue"

    # An object that maps strings to multiple `DataValue` objects.
    member map_value : ::Hash(::String, AWS::IoTTwinMaker::DataValue), "mapValue"

    # A value that relates a component to another component.
    member relationship_value : AWS::IoTTwinMaker::RelationshipValue, "relationshipValue"

    # An expression that produces the value.
    member expression : ::String, "expression"

    define_shape_methods
  end

  class DeleteComponentTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace that contains the component type.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The ID of the component type to delete.
    member component_type_id : ::String, "componentTypeId", ignore_serialize: true, required: true, http: {location: :label, wire: "componentTypeId"}

    define_shape_methods
  end

  class DeleteComponentTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current state of the component type to be deleted.
    member state : (AWS::IoTTwinMaker::State | ::String), "state", converter: AWS::IoTTwinMaker::Converters::State, required: true

    define_shape_methods
  end

  class DeleteEntityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace that contains the entity to delete.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The ID of the entity to delete.
    member entity_id : ::String, "entityId", ignore_serialize: true, required: true, http: {location: :label, wire: "entityId"}

    # A Boolean value that specifies whether the operation deletes child
    # entities.
    member is_recursive : ::Bool, "isRecursive", ignore_serialize: true, http: {location: :query, wire: "isRecursive"}

    define_shape_methods
  end

  class DeleteEntityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current state of the deleted entity.
    member state : (AWS::IoTTwinMaker::State | ::String), "state", converter: AWS::IoTTwinMaker::Converters::State, required: true

    define_shape_methods
  end

  class DeleteSceneRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The ID of the scene to delete.
    member scene_id : ::String, "sceneId", ignore_serialize: true, required: true, http: {location: :label, wire: "sceneId"}

    define_shape_methods
  end

  class DeleteSceneResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSyncJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The workspace ID.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The sync source.
    #
    # **Note:**
    #
    # Currently the only supported syncSource is `SITEWISE`.
    member sync_source : ::String, "syncSource", ignore_serialize: true, required: true, http: {location: :label, wire: "syncSource"}

    define_shape_methods
  end

  class DeleteSyncJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The SyncJob response state.
    member state : (AWS::IoTTwinMaker::SyncJobState | ::String), "state", converter: AWS::IoTTwinMaker::Converters::SyncJobState, required: true

    define_shape_methods
  end

  class DeleteWorkspaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to delete.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  class DeleteWorkspaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The string that specifies the delete result for the workspace.
    member message : ::String, "message"

    define_shape_methods
  end

  # The [link to action] metadata transfer job destination configuration.
  class DestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The destination type.
    member type_ : (AWS::IoTTwinMaker::DestinationType | ::String), "type", converter: AWS::IoTTwinMaker::Converters::DestinationType, required: true

    # The metadata transfer job S3 configuration. [need to add S3 entity]
    member s3_configuration : AWS::IoTTwinMaker::S3DestinationConfiguration, "s3Configuration"

    # The metadata transfer job Amazon Web Services IoT TwinMaker
    # configuration.
    member iot_twin_maker_configuration : AWS::IoTTwinMaker::IotTwinMakerDestinationConfiguration, "iotTwinMakerConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::DestinationType, DestinationType,
    {S3, "s3", ""},
    {Iotsitewise, "iotsitewise", ""},
    {Iottwinmaker, "iottwinmaker", ""},
  )

  # An object that uniquely identifies an entity property.
  class EntityPropertyReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the property.
    member property_name : ::String, "propertyName", required: true

    # The name of the component.
    member component_name : ::String, "componentName"

    # This string specifies the path to the composite component, starting
    # from the top-level component.
    member component_path : ::String, "componentPath"

    # A mapping of external IDs to property names. External IDs uniquely
    # identify properties from external data stores.
    member external_id_property : ::Hash(::String, ::String), "externalIdProperty"

    # The ID of the entity.
    member entity_id : ::String, "entityId"

    define_shape_methods
  end

  # An object that contains information about an entity.
  class EntitySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the entity.
    member entity_id : ::String, "entityId", required: true

    # **Required.**
    # The name of the entity.
    member entity_name : ::String, "entityName", required: true

    # **Required.**
    # The ARN of the entity.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The current status of the entity.
    member status : AWS::IoTTwinMaker::Status, "status", required: true

    # **Required.**
    # The date and time when the entity was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The last date and time when the entity was updated.
    member update_date_time : ::Time, "updateDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The ID of the parent entity.
    member parent_entity_id : ::String, "parentEntityId"

    # The description of the entity.
    member description : ::String, "description"

    # An **eventual** Boolean value that specifies whether the entity has
    # child entities or not.
    member has_child_entities : ::Bool, "hasChildEntities"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::ErrorCode, ErrorCode,
    {ValidationError, "VALIDATION_ERROR", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
    {SyncInitializingError, "SYNC_INITIALIZING_ERROR", ""},
    {SyncCreatingError, "SYNC_CREATING_ERROR", ""},
    {SyncProcessingError, "SYNC_PROCESSING_ERROR", ""},
    {SyncDeletingError, "SYNC_DELETING_ERROR", ""},
    {ProcessingError, "PROCESSING_ERROR", ""},
    {CompositeComponentFailure, "COMPOSITE_COMPONENT_FAILURE", ""},
  )

  # The error details.
  class ErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code.
    member code : (AWS::IoTTwinMaker::ErrorCode | ::String), "code", converter: AWS::IoTTwinMaker::Converters::ErrorCode

    # The error message.
    member message : ::String, "message"

    define_shape_methods
  end

  class ExecuteQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace.
    member workspace_id : ::String, "workspaceId", required: true

    # **Required.**
    # The query statement.
    member query_statement : ::String, "queryStatement", required: true

    # The maximum number of results to return at one time. The default is
    # 50.
    member max_results : ::Int32, "maxResults"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ExecuteQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of ColumnDescription objects.
    member column_descriptions : ::Array(AWS::IoTTwinMaker::ColumnDescription), "columnDescriptions"

    # Represents a single row in the query results.
    member rows : ::Array(AWS::IoTTwinMaker::Row), "rows"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Filter by asset. [TwinMaker asset]
  class FilterByAsset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter by asset Id.
    member asset_id : ::String, "assetId"

    # The external-Id property of an asset.
    member asset_external_id : ::String, "assetExternalId"

    # Includes sub-assets.[need description hekp for this]
    member include_offspring : ::Bool, "includeOffspring"

    # Boolean to include the asset model.
    member include_asset_model : ::Bool, "includeAssetModel"

    define_shape_methods
  end

  # Filter by asset model.
  class FilterByAssetModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The asset model Id.
    member asset_model_id : ::String, "assetModelId"

    # The external-Id property of an asset model.
    member asset_model_external_id : ::String, "assetModelExternalId"

    # Include asset offspring. [need desc.]
    member include_offspring : ::Bool, "includeOffspring"

    # Bolean to include assets.
    member include_assets : ::Bool, "includeAssets"

    define_shape_methods
  end

  # Filter by component type.
  class FilterByComponentType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The component type Id.
    member component_type_id : ::String, "componentTypeId", required: true

    define_shape_methods
  end

  # Vilter by entity.
  class FilterByEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The entity Id.
    member entity_id : ::String, "entityId", required: true

    define_shape_methods
  end

  # The function request body.
  class FunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The required properties of the function.
    member required_properties : ::Array(::String), "requiredProperties"

    # The scope of the function.
    member scope : (AWS::IoTTwinMaker::Scope | ::String), "scope", converter: AWS::IoTTwinMaker::Converters::Scope

    # The data connector.
    member implemented_by : AWS::IoTTwinMaker::DataConnector, "implementedBy"

    define_shape_methods
  end

  # The function response.
  class FunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The required properties of the function.
    member required_properties : ::Array(::String), "requiredProperties"

    # The scope of the function.
    member scope : (AWS::IoTTwinMaker::Scope | ::String), "scope", converter: AWS::IoTTwinMaker::Converters::Scope

    # The data connector.
    member implemented_by : AWS::IoTTwinMaker::DataConnector, "implementedBy"

    # Indicates whether this function is inherited.
    member is_inherited : ::Bool, "isInherited"

    define_shape_methods
  end

  class GetComponentTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace that contains the component type.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The ID of the component type.
    member component_type_id : ::String, "componentTypeId", ignore_serialize: true, required: true, http: {location: :label, wire: "componentTypeId"}

    define_shape_methods
  end

  class GetComponentTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the workspace that contains the component type.
    member workspace_id : ::String, "workspaceId", required: true

    # **Required.**
    # The ID of the component type.
    member component_type_id : ::String, "componentTypeId", required: true

    # **Required.**
    # The date and time when the component type was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the component was last updated.
    member update_date_time : ::Time, "updateDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The ARN of the component type.
    member arn : ::String, "arn", required: true

    # A Boolean value that specifies whether an entity can have more than
    # one component of this type.
    member is_singleton : ::Bool, "isSingleton"

    # The description of the component type.
    member description : ::String, "description"

    # An object that maps strings to the property definitions in the
    # component type. Each string in the mapping must be unique to this
    # object.
    member property_definitions : ::Hash(::String, AWS::IoTTwinMaker::PropertyDefinitionResponse), "propertyDefinitions"

    # The name of the parent component type that this component type
    # extends.
    member extends_from : ::Array(::String), "extendsFrom"

    # An object that maps strings to the functions in the component type.
    # Each string in the mapping must be unique to this object.
    member functions : ::Hash(::String, AWS::IoTTwinMaker::FunctionResponse), "functions"

    # A Boolean value that specifies whether the component type is abstract.
    member is_abstract : ::Bool, "isAbstract"

    # A Boolean value that specifies whether the component type has a schema
    # initializer and that the schema initializer has run.
    member is_schema_initialized : ::Bool, "isSchemaInitialized"

    # The current status of the component type.
    member status : AWS::IoTTwinMaker::Status, "status"

    # The maximum number of results to return at one time. The default is
    # 25.
    #
    # Valid Range: Minimum value of 1. Maximum value of 250.
    member property_groups : ::Hash(::String, AWS::IoTTwinMaker::PropertyGroupResponse), "propertyGroups"

    # The syncSource of the SyncJob, if this entity was created by a
    # SyncJob.
    member sync_source : ::String, "syncSource"

    # The component type name.
    member component_type_name : ::String, "componentTypeName"

    # This is an object that maps strings to `compositeComponentTypes` of
    # the `componentType`. `CompositeComponentType` is referenced by
    # `componentTypeId`.
    member composite_component_types : ::Hash(::String, AWS::IoTTwinMaker::CompositeComponentTypeResponse), "compositeComponentTypes"

    define_shape_methods
  end

  class GetEntityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The ID of the entity.
    member entity_id : ::String, "entityId", ignore_serialize: true, required: true, http: {location: :label, wire: "entityId"}

    define_shape_methods
  end

  class GetEntityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the entity.
    member entity_id : ::String, "entityId", required: true

    # **Required.**
    # The name of the entity.
    member entity_name : ::String, "entityName", required: true

    # **Required.**
    # The ARN of the entity.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The current status of the entity.
    member status : AWS::IoTTwinMaker::Status, "status", required: true

    # **Required.**
    # The ID of the workspace.
    member workspace_id : ::String, "workspaceId", required: true

    # **Required.**
    # The ID of the parent entity for this entity.
    member parent_entity_id : ::String, "parentEntityId", required: true

    # **Required.**
    # A Boolean value that specifies whether the entity has associated child
    # entities.
    member has_child_entities : ::Bool, "hasChildEntities", required: true

    # **Required.**
    # The date and time when the entity was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the entity was last updated.
    member update_date_time : ::Time, "updateDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the entity.
    member description : ::String, "description"

    # An object that maps strings to the components in the entity. Each
    # string in the mapping must be unique to this object.
    member components : ::Hash(::String, AWS::IoTTwinMaker::ComponentResponse), "components"

    # The syncSource of the sync job, if this entity was created by a sync
    # job.
    member sync_source : ::String, "syncSource"

    # This flag notes whether all components are returned in the API
    # response. The maximum number of components returned is 30.
    member are_all_components_returned : ::Bool, "areAllComponentsReturned"

    define_shape_methods
  end

  class GetMetadataTransferJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The metadata transfer job Id.
    member metadata_transfer_job_id : ::String, "metadataTransferJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "metadataTransferJobId"}

    define_shape_methods
  end

  class GetMetadataTransferJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metadata transfer job Id.
    member metadata_transfer_job_id : ::String, "metadataTransferJobId", required: true

    # **Required.**
    # The metadata transfer job ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The metadata transfer job's sources.
    member sources : ::Array(AWS::IoTTwinMaker::SourceConfiguration), "sources", required: true

    # **Required.**
    # The metadata transfer job's destination.
    member destination : AWS::IoTTwinMaker::DestinationConfiguration, "destination", required: true

    # **Required.**
    # The metadata transfer job's role.
    member metadata_transfer_job_role : ::String, "metadataTransferJobRole", required: true

    # **Required.**
    # The metadata transfer job's creation DateTime property.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The metadata transfer job's update DateTime property.
    member update_date_time : ::Time, "updateDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The metadata transfer job's status.
    member status : AWS::IoTTwinMaker::MetadataTransferJobStatus, "status", required: true

    # The metadata transfer job description.
    member description : ::String, "description"

    # The metadata transfer job's report URL.
    member report_url : ::String, "reportUrl"

    # The metadata transfer job's progress.
    member progress : AWS::IoTTwinMaker::MetadataTransferJobProgress, "progress"

    define_shape_methods
  end

  class GetPricingPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetPricingPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The chosen pricing plan for the current billing cycle.
    member current_pricing_plan : AWS::IoTTwinMaker::PricingPlan, "currentPricingPlan", required: true

    # The pending pricing plan.
    member pending_pricing_plan : AWS::IoTTwinMaker::PricingPlan, "pendingPricingPlan"

    define_shape_methods
  end

  class GetPropertyValueHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # A list of properties whose value histories the request retrieves.
    member selected_properties : ::Array(::String), "selectedProperties", required: true

    # The ID of the entity.
    member entity_id : ::String, "entityId"

    # The name of the component.
    member component_name : ::String, "componentName"

    # This string specifies the path to the composite component, starting
    # from the top-level component.
    member component_path : ::String, "componentPath"

    # The ID of the component type.
    member component_type_id : ::String, "componentTypeId"

    # A list of objects that filter the property value history request.
    member property_filters : ::Array(AWS::IoTTwinMaker::PropertyFilter), "propertyFilters"

    # **Deprecated.** This field is deprecated and will throw an error in
    # the future. Use startTime instead.
    #
    # The date and time of the earliest property value to return.
    member start_date_time : ::Time, "startDateTime", converter: AWS::JSON::EpochSecondsConverter

    # **Deprecated.** This field is deprecated and will throw an error in
    # the future. Use endTime instead.
    #
    # The date and time of the latest property value to return.
    member end_date_time : ::Time, "endDateTime", converter: AWS::JSON::EpochSecondsConverter

    # An object that specifies the interpolation type and the interval over
    # which to interpolate data.
    member interpolation : AWS::IoTTwinMaker::InterpolationParameters, "interpolation"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return at one time. The default is
    # 25.
    #
    # Valid Range: Minimum value of 1. Maximum value of 250.
    member max_results : ::Int32, "maxResults"

    # The time direction to use in the result order.
    member order_by_time : (AWS::IoTTwinMaker::OrderByTime | ::String), "orderByTime", converter: AWS::IoTTwinMaker::Converters::OrderByTime

    # The ISO8601 DateTime of the earliest property value to return.
    #
    # For more information about the ISO8601 DateTime format, see the data
    # type
    # [PropertyValue](https://docs.aws.amazon.com/iot-twinmaker/latest/apireference/API_PropertyValue.html).
    member start_time : ::String, "startTime"

    # The ISO8601 DateTime of the latest property value to return.
    #
    # For more information about the ISO8601 DateTime format, see the data
    # type
    # [PropertyValue](https://docs.aws.amazon.com/iot-twinmaker/latest/apireference/API_PropertyValue.html).
    member end_time : ::String, "endTime"

    define_shape_methods
  end

  class GetPropertyValueHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object that maps strings to the property definitions in the
    # component type. Each string in the mapping must be unique to this
    # object.
    member property_values : ::Array(AWS::IoTTwinMaker::PropertyValueHistory), "propertyValues", required: true

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetPropertyValueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The properties whose values the operation returns.
    member selected_properties : ::Array(::String), "selectedProperties", required: true

    # **Required.**
    # The ID of the workspace whose values the operation returns.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # The name of the component whose property values the operation returns.
    member component_name : ::String, "componentName"

    # This string specifies the path to the composite component, starting
    # from the top-level component.
    member component_path : ::String, "componentPath"

    # The ID of the component type whose property values the operation
    # returns.
    member component_type_id : ::String, "componentTypeId"

    # The ID of the entity whose property values the operation returns.
    member entity_id : ::String, "entityId"

    # The maximum number of results to return at one time. The default is
    # 25.
    #
    # Valid Range: Minimum value of 1. Maximum value of 250.
    member max_results : ::Int32, "maxResults"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    # The property group name.
    member property_group_name : ::String, "propertyGroupName"

    # The tabular conditions.
    member tabular_conditions : AWS::IoTTwinMaker::TabularConditions, "tabularConditions"

    define_shape_methods
  end

  class GetPropertyValueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that maps strings to the properties and latest property
    # values in the response. Each string in the mapping must be unique to
    # this object.
    member property_values : ::Hash(::String, AWS::IoTTwinMaker::PropertyLatestValue), "propertyValues"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    # A table of property values.
    member tabular_property_values : ::Array(::Array(::Hash(::String, AWS::IoTTwinMaker::DataValue))), "tabularPropertyValues"

    define_shape_methods
  end

  class GetSceneRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace that contains the scene.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The ID of the scene.
    member scene_id : ::String, "sceneId", ignore_serialize: true, required: true, http: {location: :label, wire: "sceneId"}

    define_shape_methods
  end

  class GetSceneResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the workspace that contains the scene.
    member workspace_id : ::String, "workspaceId", required: true

    # **Required.**
    # The ID of the scene.
    member scene_id : ::String, "sceneId", required: true

    # **Required.**
    # The relative path that specifies the location of the content
    # definition file.
    member content_location : ::String, "contentLocation", required: true

    # **Required.**
    # The ARN of the scene.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time when the scene was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the scene was last updated.
    member update_date_time : ::Time, "updateDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the scene.
    member description : ::String, "description"

    # A list of capabilities that the scene uses to render.
    member capabilities : ::Array(::String), "capabilities"

    # The response metadata.
    member scene_metadata : ::Hash(::String, ::String), "sceneMetadata"

    # The generated scene metadata.
    member generated_scene_metadata : ::Hash(::String, ::String), "generatedSceneMetadata"

    # The SceneResponse error.
    member error : AWS::IoTTwinMaker::SceneError, "error"

    define_shape_methods
  end

  class GetSyncJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The sync source.
    #
    # **Note:**
    #
    # Currently the only supported syncSource is `SITEWISE`.
    member sync_source : ::String, "syncSource", ignore_serialize: true, required: true, http: {location: :label, wire: "syncSource"}

    # The workspace ID.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, http: {location: :query, wire: "workspace"}

    define_shape_methods
  end

  class GetSyncJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sync job ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the workspace that contains the sync job.
    member workspace_id : ::String, "workspaceId", required: true

    # **Required.**
    # The sync soucre.
    #
    # **Note:**
    #
    # Currently the only supported syncSource is `SITEWISE`.
    member sync_source : ::String, "syncSource", required: true

    # **Required.**
    # The sync IAM role.
    member sync_role : ::String, "syncRole", required: true

    # **Required.**
    # The SyncJob response status.
    member status : AWS::IoTTwinMaker::SyncJobStatus, "status", required: true

    # **Required.**
    # The creation date and time.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The update date and time.
    member update_date_time : ::Time, "updateDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class GetWorkspaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  class GetWorkspaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the workspace.
    member workspace_id : ::String, "workspaceId", required: true

    # **Required.**
    # The ARN of the workspace.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time when the workspace was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the workspace was last updated.
    member update_date_time : ::Time, "updateDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the workspace.
    member description : ::String, "description"

    # A list of services that are linked to the workspace.
    member linked_services : ::Array(::String), "linkedServices"

    # The ARN of the S3 bucket where resources associated with the workspace
    # are stored.
    member s3_location : ::String, "s3Location"

    # The ARN of the execution role associated with the workspace.
    member role : ::String, "role"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::GroupType, GroupType,
    {Tabular, "TABULAR", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error has occurred.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # An object that specifies how to interpolate data in a list.
  class InterpolationParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The interpolation type.
    member interpolation_type : (AWS::IoTTwinMaker::InterpolationType | ::String), "interpolationType", converter: AWS::IoTTwinMaker::Converters::InterpolationType

    # The interpolation time interval in seconds.
    member interval_in_seconds : ::Int64, "intervalInSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::InterpolationType, InterpolationType,
    {Linear, "LINEAR", ""},
  )

  # The metadata transfer job AWS IoT SiteWise source configuration.
  class IotSiteWiseSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The AWS IoT SiteWise soucre configuration filters.
    member filters : ::Array(AWS::IoTTwinMaker::IotSiteWiseSourceConfigurationFilter::Type), "filters", converter: AWS::IoTTwinMaker::IotSiteWiseSourceConfigurationFilter::JSONArrayConverter

    define_shape_methods
  end

  # The AWS IoT SiteWise soucre configuration filter.[need held with desc
  # here]
  module IotSiteWiseSourceConfigurationFilter
    module Readers
      define_variant_readers(
        {as_filter_by_asset_model, Variants::FilterByAssetModel, AWS::IoTTwinMaker::FilterByAssetModel},
        {as_filter_by_asset, Variants::FilterByAsset, AWS::IoTTwinMaker::FilterByAsset},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Filter by asset model.
      class FilterByAssetModel
        getter value : AWS::IoTTwinMaker::FilterByAssetModel

        def initialize(@value : AWS::IoTTwinMaker::FilterByAssetModel)
        end

        include Readers
        override_variant_reader(as_filter_by_asset_model, AWS::IoTTwinMaker::FilterByAssetModel)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTTwinMaker::FilterByAssetModel.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter by asset.
      class FilterByAsset
        getter value : AWS::IoTTwinMaker::FilterByAsset

        def initialize(@value : AWS::IoTTwinMaker::FilterByAsset)
        end

        include Readers
        override_variant_reader(as_filter_by_asset, AWS::IoTTwinMaker::FilterByAsset)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTTwinMaker::FilterByAsset.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FilterByAssetModel | Variants::FilterByAsset | Unknown

    define_variant_factories(
      {filter_by_asset_model, FilterByAssetModel, AWS::IoTTwinMaker::FilterByAssetModel},
      {filter_by_asset, FilterByAsset, AWS::IoTTwinMaker::FilterByAsset},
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
                 when "filterByAssetModel" then Variants::FilterByAssetModel.new(pull)
                 when "filterByAsset"      then Variants::FilterByAsset.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IotSiteWiseSourceConfigurationFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IotSiteWiseSourceConfigurationFilter",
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
              in Variants::FilterByAssetModel then "filterByAssetModel"
              in Variants::FilterByAsset      then "filterByAsset"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTTwinMaker::IotSiteWiseSourceConfigurationFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTTwinMaker::IotSiteWiseSourceConfigurationFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTTwinMaker::IotSiteWiseSourceConfigurationFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTTwinMaker::IotSiteWiseSourceConfigurationFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTTwinMaker::IotSiteWiseSourceConfigurationFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # The metadata transfer job AWS IoT TwinMaker destination configuration.
  class IotTwinMakerDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IoT TwinMaker workspace.
    member workspace : ::String, "workspace", required: true

    define_shape_methods
  end

  # The metadata transfer job AWS IoT TwinMaker source configuration.
  class IotTwinMakerSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IoT TwinMaker workspace.
    member workspace : ::String, "workspace", required: true

    # The metadata transfer job AWS IoT TwinMaker source configuration
    # filters.
    member filters : ::Array(AWS::IoTTwinMaker::IotTwinMakerSourceConfigurationFilter::Type), "filters", converter: AWS::IoTTwinMaker::IotTwinMakerSourceConfigurationFilter::JSONArrayConverter

    define_shape_methods
  end

  # The metadata transfer job AWS IoT TwinMaker source configuration filter.
  module IotTwinMakerSourceConfigurationFilter
    module Readers
      define_variant_readers(
        {as_filter_by_component_type, Variants::FilterByComponentType, AWS::IoTTwinMaker::FilterByComponentType},
        {as_filter_by_entity, Variants::FilterByEntity, AWS::IoTTwinMaker::FilterByEntity},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Filter by component type.
      class FilterByComponentType
        getter value : AWS::IoTTwinMaker::FilterByComponentType

        def initialize(@value : AWS::IoTTwinMaker::FilterByComponentType)
        end

        include Readers
        override_variant_reader(as_filter_by_component_type, AWS::IoTTwinMaker::FilterByComponentType)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTTwinMaker::FilterByComponentType.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter by entity.
      class FilterByEntity
        getter value : AWS::IoTTwinMaker::FilterByEntity

        def initialize(@value : AWS::IoTTwinMaker::FilterByEntity)
        end

        include Readers
        override_variant_reader(as_filter_by_entity, AWS::IoTTwinMaker::FilterByEntity)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTTwinMaker::FilterByEntity.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FilterByComponentType | Variants::FilterByEntity | Unknown

    define_variant_factories(
      {filter_by_component_type, FilterByComponentType, AWS::IoTTwinMaker::FilterByComponentType},
      {filter_by_entity, FilterByEntity, AWS::IoTTwinMaker::FilterByEntity},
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
                 when "filterByComponentType" then Variants::FilterByComponentType.new(pull)
                 when "filterByEntity"        then Variants::FilterByEntity.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IotTwinMakerSourceConfigurationFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IotTwinMakerSourceConfigurationFilter",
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
              in Variants::FilterByComponentType then "filterByComponentType"
              in Variants::FilterByEntity        then "filterByEntity"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTTwinMaker::IotTwinMakerSourceConfigurationFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTTwinMaker::IotTwinMakerSourceConfigurationFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTTwinMaker::IotTwinMakerSourceConfigurationFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTTwinMaker::IotTwinMakerSourceConfigurationFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTTwinMaker::IotTwinMakerSourceConfigurationFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # The Lambda function.
  class LambdaFunction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Lambda function.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  # An object that filters items in a list of component types.
  #
  # **Note:**
  #
  # Only one object is accepted as a valid input.
  module ListComponentTypesFilter
    module Readers
      define_variant_readers(
        {as_extends_from, Variants::ExtendsFrom, ::String},
        {as_namespace, Variants::Namespace, ::String},
        {as_is_abstract, Variants::IsAbstract, ::Bool},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The component type that the component types in the list extend.
      class ExtendsFrom
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_extends_from, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The namespace to which the component types in the list belong.
      class Namespace
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_namespace, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A Boolean value that specifies whether the component types in the list
      # are abstract.
      class IsAbstract
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_is_abstract, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ExtendsFrom | Variants::Namespace | Variants::IsAbstract | Unknown

    define_variant_factories(
      {extends_from, ExtendsFrom, ::String},
      {namespace, Namespace, ::String},
      {is_abstract, IsAbstract, ::Bool},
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
                 when "extendsFrom" then Variants::ExtendsFrom.new(pull)
                 when "namespace"   then Variants::Namespace.new(pull)
                 when "isAbstract"  then Variants::IsAbstract.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ListComponentTypesFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ListComponentTypesFilter",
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
              in Variants::ExtendsFrom then "extendsFrom"
              in Variants::Namespace   then "namespace"
              in Variants::IsAbstract  then "isAbstract"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTTwinMaker::ListComponentTypesFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTTwinMaker::ListComponentTypesFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTTwinMaker::ListComponentTypesFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTTwinMaker::ListComponentTypesFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTTwinMaker::ListComponentTypesFilter.to_json(__v, json) } }
        end
      end
    end
  end

  class ListComponentTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # A list of objects that filter the request.
    member filters : ::Array(AWS::IoTTwinMaker::ListComponentTypesFilter::Type), "filters", converter: AWS::IoTTwinMaker::ListComponentTypesFilter::JSONArrayConverter

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return at one time. The default is
    # 25.
    #
    # Valid Range: Minimum value of 1. Maximum value of 250.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListComponentTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the workspace.
    member workspace_id : ::String, "workspaceId", required: true

    # **Required.**
    # A list of objects that contain information about the component types.
    member component_type_summaries : ::Array(AWS::IoTTwinMaker::ComponentTypeSummary), "componentTypeSummaries", required: true

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the maximum number of results to display.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListComponentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The workspace ID.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The ID for the entity whose metadata (component/properties) is
    # returned by the operation.
    member entity_id : ::String, "entityId", ignore_serialize: true, required: true, http: {location: :label, wire: "entityId"}

    # This string specifies the path to the composite component, starting
    # from the top-level component.
    member component_path : ::String, "componentPath"

    # The maximum number of results returned at one time. The default is 25.
    member max_results : ::Int32, "maxResults"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListComponentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of objects that contain information about the components.
    member component_summaries : ::Array(AWS::IoTTwinMaker::ComponentSummary), "componentSummaries", required: true

    # The string that specifies the next page of component results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # An object that filters items in a list of entities.
  module ListEntitiesFilter
    module Readers
      define_variant_readers(
        {as_parent_entity_id, Variants::ParentEntityId, ::String},
        {as_component_type_id, Variants::ComponentTypeId, ::String},
        {as_external_id, Variants::ExternalId, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The parent of the entities in the list.
      class ParentEntityId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_parent_entity_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The ID of the component type in the entities in the list.
      class ComponentTypeId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_component_type_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The external-Id property of a component. The external-Id property is
      # the primary key of an external storage system.
      class ExternalId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_external_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ParentEntityId | Variants::ComponentTypeId | Variants::ExternalId | Unknown

    define_variant_factories(
      {parent_entity_id, ParentEntityId, ::String},
      {component_type_id, ComponentTypeId, ::String},
      {external_id, ExternalId, ::String},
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
                 when "parentEntityId"  then Variants::ParentEntityId.new(pull)
                 when "componentTypeId" then Variants::ComponentTypeId.new(pull)
                 when "externalId"      then Variants::ExternalId.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ListEntitiesFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ListEntitiesFilter",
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
              in Variants::ParentEntityId  then "parentEntityId"
              in Variants::ComponentTypeId then "componentTypeId"
              in Variants::ExternalId      then "externalId"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTTwinMaker::ListEntitiesFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTTwinMaker::ListEntitiesFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTTwinMaker::ListEntitiesFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTTwinMaker::ListEntitiesFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTTwinMaker::ListEntitiesFilter.to_json(__v, json) } }
        end
      end
    end
  end

  class ListEntitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # A list of objects that filter the request.
    #
    # **Note:**
    #
    # Only one object is accepted as a valid input.
    member filters : ::Array(AWS::IoTTwinMaker::ListEntitiesFilter::Type), "filters", converter: AWS::IoTTwinMaker::ListEntitiesFilter::JSONArrayConverter

    # The maximum number of results to return at one time. The default is
    # 25.
    #
    # Valid Range: Minimum value of 1. Maximum value of 250.
    member max_results : ::Int32, "maxResults"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEntitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects that contain information about the entities.
    member entity_summaries : ::Array(AWS::IoTTwinMaker::EntitySummary), "entitySummaries"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The ListMetadataTransferJobs filter.
  module ListMetadataTransferJobsFilter
    module Readers
      define_variant_readers(
        {as_workspace_id, Variants::WorkspaceId, ::String},
        {as_state, Variants::State, (AWS::IoTTwinMaker::MetadataTransferJobState | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The workspace Id.
      class WorkspaceId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_workspace_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The filter state.
      class State
        getter value : (AWS::IoTTwinMaker::MetadataTransferJobState | ::String)

        def initialize(@value : (AWS::IoTTwinMaker::MetadataTransferJobState | ::String))
        end

        include Readers
        override_variant_reader(as_state, (AWS::IoTTwinMaker::MetadataTransferJobState | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTTwinMaker::Converters::MetadataTransferJobState.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::IoTTwinMaker::Converters::MetadataTransferJobState.to_json(value, json)
        end
      end
    end

    alias Type = Variants::WorkspaceId | Variants::State | Unknown

    define_variant_factories(
      {workspace_id, WorkspaceId, ::String},
      {state, State, (AWS::IoTTwinMaker::MetadataTransferJobState | ::String)},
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
                 when "workspaceId" then Variants::WorkspaceId.new(pull)
                 when "state"       then Variants::State.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ListMetadataTransferJobsFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ListMetadataTransferJobsFilter",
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
              in Variants::WorkspaceId then "workspaceId"
              in Variants::State       then "state"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTTwinMaker::ListMetadataTransferJobsFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTTwinMaker::ListMetadataTransferJobsFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTTwinMaker::ListMetadataTransferJobsFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTTwinMaker::ListMetadataTransferJobsFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTTwinMaker::ListMetadataTransferJobsFilter.to_json(__v, json) } }
        end
      end
    end
  end

  class ListMetadataTransferJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The metadata transfer job's source type.
    member source_type : (AWS::IoTTwinMaker::SourceType | ::String), "sourceType", converter: AWS::IoTTwinMaker::Converters::SourceType, required: true

    # **Required.**
    # The metadata transfer job's destination type.
    member destination_type : (AWS::IoTTwinMaker::DestinationType | ::String), "destinationType", converter: AWS::IoTTwinMaker::Converters::DestinationType, required: true

    # An object that filters metadata transfer jobs.
    member filters : ::Array(AWS::IoTTwinMaker::ListMetadataTransferJobsFilter::Type), "filters", converter: AWS::IoTTwinMaker::ListMetadataTransferJobsFilter::JSONArrayConverter

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListMetadataTransferJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metadata transfer job summaries.
    member metadata_transfer_job_summaries : ::Array(AWS::IoTTwinMaker::MetadataTransferJobSummary), "metadataTransferJobSummaries", required: true

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPropertiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The workspace ID.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # The name of the component whose properties are returned by the
    # operation.
    member component_name : ::String, "componentName"

    # This string specifies the path to the composite component, starting
    # from the top-level component.
    member component_path : ::String, "componentPath"

    # **Required.**
    # The ID for the entity whose metadata (component/properties) is
    # returned by the operation.
    member entity_id : ::String, "entityId", required: true

    # The maximum number of results returned at one time. The default is 25.
    member max_results : ::Int32, "maxResults"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPropertiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of objects that contain information about the properties.
    member property_summaries : ::Array(AWS::IoTTwinMaker::PropertySummary), "propertySummaries", required: true

    # The string that specifies the next page of property results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListScenesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace that contains the scenes.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # Specifies the maximum number of results to display.
    member max_results : ::Int32, "maxResults"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListScenesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects that contain information about the scenes.
    member scene_summaries : ::Array(AWS::IoTTwinMaker::SceneSummary), "sceneSummaries"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSyncJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace that contains the sync job.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # The maximum number of results to return at one time. The default is
    # 50.
    #
    # Valid Range: Minimum value of 0. Maximum value of 200.
    member max_results : ::Int32, "maxResults"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSyncJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The listed SyncJob summaries.
    member sync_job_summaries : ::Array(AWS::IoTTwinMaker::SyncJobSummary), "syncJobSummaries"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSyncResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace that contains the sync job.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The sync source.
    #
    # **Note:**
    #
    # Currently the only supported syncSource is `SITEWISE`.
    member sync_source : ::String, "syncSource", ignore_serialize: true, required: true, http: {location: :label, wire: "syncSource"}

    # A list of objects that filter the request.
    #
    # The following filter combinations are supported:
    #
    # - Filter with state
    # - Filter with ResourceType and ResourceId
    # - Filter with ResourceType and ExternalId
    member filters : ::Array(AWS::IoTTwinMaker::SyncResourceFilter::Type), "filters", converter: AWS::IoTTwinMaker::SyncResourceFilter::JSONArrayConverter

    # The maximum number of results to return at one time. The default is
    # 50.
    #
    # Valid Range: Minimum value of 0. Maximum value of 200.
    member max_results : ::Int32, "maxResults"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSyncResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The sync resources.
    member sync_resources : ::Array(AWS::IoTTwinMaker::SyncResourceSummary), "syncResources"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceARN", required: true

    # The maximum number of results to return at one time. The default is
    # 25.
    #
    # Valid Range: Minimum value of 1. Maximum value of 250.
    member max_results : ::Int32, "maxResults"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Metadata that you can use to manage a resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkspacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return at one time. The default is
    # 25.
    #
    # Valid Range: Minimum value of 1. Maximum value of 250.
    member max_results : ::Int32, "maxResults"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkspacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects that contain information about the workspaces.
    member workspace_summaries : ::Array(AWS::IoTTwinMaker::WorkspaceSummary), "workspaceSummaries"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The metadata transfer job's progress.
  class MetadataTransferJobProgress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total count. [of what]
    member total_count : ::Int32, "totalCount"

    # The succeeded count.
    member succeeded_count : ::Int32, "succeededCount"

    # The skipped count.
    member skipped_count : ::Int32, "skippedCount"

    # The failed count.
    member failed_count : ::Int32, "failedCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::MetadataTransferJobState, MetadataTransferJobState,
    {Validating, "VALIDATING", ""},
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Cancelling, "CANCELLING", ""},
    {Error, "ERROR", ""},
    {Completed, "COMPLETED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # The metadata transfer job status.
  class MetadataTransferJobStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metadata transfer job state.
    member state : (AWS::IoTTwinMaker::MetadataTransferJobState | ::String), "state", converter: AWS::IoTTwinMaker::Converters::MetadataTransferJobState

    # The metadata transfer job error.
    member error : AWS::IoTTwinMaker::ErrorDetails, "error"

    # The queued position.
    member queued_position : ::Int32, "queuedPosition"

    define_shape_methods
  end

  # The metadata transfer job summary.
  class MetadataTransferJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metadata transfer job summary Id.
    member metadata_transfer_job_id : ::String, "metadataTransferJobId", required: true

    # **Required.**
    # The metadata transfer job summary ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The metadata transfer job summary creation DateTime object.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The metadata transfer job summary update DateTime object
    member update_date_time : ::Time, "updateDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The metadata transfer job summary status.
    member status : AWS::IoTTwinMaker::MetadataTransferJobStatus, "status", required: true

    # The metadata transfer job summary progess.
    member progress : AWS::IoTTwinMaker::MetadataTransferJobProgress, "progress"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::Order, Order,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  # Filter criteria that orders the return output. It can be sorted in
  # ascending or descending order.
  class OrderBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The property name.
    member property_name : ::String, "propertyName", required: true

    # The set order that filters results.
    member order : (AWS::IoTTwinMaker::Order | ::String), "order", converter: AWS::IoTTwinMaker::Converters::Order

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::OrderByTime, OrderByTime,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  # The parent entity update request.
  class ParentEntityUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the update.
    member update_type : (AWS::IoTTwinMaker::ParentEntityUpdateType | ::String), "updateType", converter: AWS::IoTTwinMaker::Converters::ParentEntityUpdateType, required: true

    # The ID of the parent entity.
    member parent_entity_id : ::String, "parentEntityId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::ParentEntityUpdateType, ParentEntityUpdateType,
    {Update, "UPDATE", ""},
    {Delete, "DELETE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::PricingMode, PricingMode,
    {Basic, "BASIC", ""},
    {Standard, "STANDARD", ""},
    {TieredBundle, "TIERED_BUNDLE", ""},
  )

  # The pricing plan.
  class PricingPlan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The effective date and time of the pricing plan.
    member effective_date_time : ::Time, "effectiveDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The pricing mode.
    member pricing_mode : (AWS::IoTTwinMaker::PricingMode | ::String), "pricingMode", converter: AWS::IoTTwinMaker::Converters::PricingMode, required: true

    # **Required.**
    # The set date and time for updating a pricing plan.
    member update_date_time : ::Time, "updateDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The update reason for changing a pricing plan.
    member update_reason : (AWS::IoTTwinMaker::UpdateReason | ::String), "updateReason", converter: AWS::IoTTwinMaker::Converters::UpdateReason, required: true

    # The billable entity count.
    member billable_entity_count : ::Int64, "billableEntityCount"

    # The pricing plan's bundle information.
    member bundle_information : AWS::IoTTwinMaker::BundleInformation, "bundleInformation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::PricingTier, PricingTier,
    {Tier1, "TIER_1", ""},
    {Tier2, "TIER_2", ""},
    {Tier3, "TIER_3", ""},
    {Tier4, "TIER_4", ""},
  )

  # An object that sets information about a property.
  class PropertyDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object that contains information about the data type.
    member data_type : AWS::IoTTwinMaker::DataType, "dataType"

    # A Boolean value that specifies whether the property is required.
    member is_required_in_entity : ::Bool, "isRequiredInEntity"

    # A Boolean value that specifies whether the property ID comes from an
    # external data store.
    member is_external_id : ::Bool, "isExternalId"

    # A Boolean value that specifies whether the property is stored
    # externally.
    member is_stored_externally : ::Bool, "isStoredExternally"

    # A Boolean value that specifies whether the property consists of time
    # series data.
    member is_time_series : ::Bool, "isTimeSeries"

    # An object that contains the default value.
    member default_value : AWS::IoTTwinMaker::DataValue, "defaultValue"

    # A mapping that specifies configuration information about the property.
    # Use this field to specify information that you read from and write to
    # an external source.
    member configuration : ::Hash(::String, ::String), "configuration"

    # A friendly name for the property.
    member display_name : ::String, "displayName"

    define_shape_methods
  end

  # An object that contains response data from a property definition
  # request.
  class PropertyDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object that contains information about the data type.
    member data_type : AWS::IoTTwinMaker::DataType, "dataType", required: true

    # **Required.**
    # A Boolean value that specifies whether the property consists of time
    # series data.
    member is_time_series : ::Bool, "isTimeSeries", required: true

    # **Required.**
    # A Boolean value that specifies whether the property is required in an
    # entity.
    member is_required_in_entity : ::Bool, "isRequiredInEntity", required: true

    # **Required.**
    # A Boolean value that specifies whether the property ID comes from an
    # external data store.
    member is_external_id : ::Bool, "isExternalId", required: true

    # **Required.**
    # A Boolean value that specifies whether the property is stored
    # externally.
    member is_stored_externally : ::Bool, "isStoredExternally", required: true

    # **Required.**
    # A Boolean value that specifies whether the property definition is
    # imported from an external data store.
    member is_imported : ::Bool, "isImported", required: true

    # **Required.**
    # A Boolean value that specifies whether the property definition can be
    # updated.
    member is_final : ::Bool, "isFinal", required: true

    # **Required.**
    # A Boolean value that specifies whether the property definition is
    # inherited from a parent entity.
    member is_inherited : ::Bool, "isInherited", required: true

    # An object that contains the default value.
    member default_value : AWS::IoTTwinMaker::DataValue, "defaultValue"

    # A mapping that specifies configuration information about the property.
    member configuration : ::Hash(::String, ::String), "configuration"

    # A friendly name for the property.
    member display_name : ::String, "displayName"

    define_shape_methods
  end

  # An object that filters items returned by a property request.
  class PropertyFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The property name associated with this property filter.
    member property_name : ::String, "propertyName"

    # The operator associated with this property filter.
    member operator : ::String, "operator"

    # The value associated with this property filter.
    member value : AWS::IoTTwinMaker::DataValue, "value"

    define_shape_methods
  end

  class PropertyGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The group type.
    member group_type : (AWS::IoTTwinMaker::GroupType | ::String), "groupType", converter: AWS::IoTTwinMaker::Converters::GroupType

    # The names of properties.
    member property_names : ::Array(::String), "propertyNames"

    define_shape_methods
  end

  # The property group response
  class PropertyGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The group types.
    member group_type : (AWS::IoTTwinMaker::GroupType | ::String), "groupType", converter: AWS::IoTTwinMaker::Converters::GroupType, required: true

    # **Required.**
    # The names of properties.
    member property_names : ::Array(::String), "propertyNames", required: true

    # **Required.**
    # A Boolean value that specifies whether the property group is inherited
    # from a parent entity
    member is_inherited : ::Bool, "isInherited", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::PropertyGroupUpdateType, PropertyGroupUpdateType,
    {Update, "UPDATE", ""},
    {Delete, "DELETE", ""},
    {Create, "CREATE", ""},
  )

  # The latest value of the property.
  class PropertyLatestValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object that specifies information about a property.
    member property_reference : AWS::IoTTwinMaker::EntityPropertyReference, "propertyReference", required: true

    # The value of the property.
    member property_value : AWS::IoTTwinMaker::DataValue, "propertyValue"

    define_shape_methods
  end

  # An object that sets information about a property.
  class PropertyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object that specifies information about a property.
    member definition : AWS::IoTTwinMaker::PropertyDefinitionRequest, "definition"

    # The value of the property.
    member value : AWS::IoTTwinMaker::DataValue, "value"

    # The update type of the update property request.
    member update_type : (AWS::IoTTwinMaker::PropertyUpdateType | ::String), "updateType", converter: AWS::IoTTwinMaker::Converters::PropertyUpdateType

    define_shape_methods
  end

  # An object that contains information about a property response.
  class PropertyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that specifies information about a property.
    member definition : AWS::IoTTwinMaker::PropertyDefinitionResponse, "definition"

    # The value of the property.
    member value : AWS::IoTTwinMaker::DataValue, "value"

    # This flag notes whether all values of a list or map type property are
    # returned in the API response. The maximum number of values per
    # property returned is 50.
    member are_all_property_values_returned : ::Bool, "areAllPropertyValuesReturned"

    define_shape_methods
  end

  # This is an object that contains the information of a property.
  class PropertySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This is the name of the property.
    member property_name : ::String, "propertyName", required: true

    # This is the schema for the property.
    member definition : AWS::IoTTwinMaker::PropertyDefinitionResponse, "definition"

    # This is the value for the property.
    member value : AWS::IoTTwinMaker::DataValue, "value"

    # This flag notes whether all values of a list or map type property are
    # returned in the API response. The maximum number of values per
    # property returned is 50.
    member are_all_property_values_returned : ::Bool, "areAllPropertyValuesReturned"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::PropertyUpdateType, PropertyUpdateType,
    {Update, "UPDATE", ""},
    {Delete, "DELETE", ""},
    {Create, "CREATE", ""},
    {ResetValue, "RESET_VALUE", ""},
  )

  # An object that contains information about a value for a time series
  # property.
  class PropertyValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An object that specifies a value for a time series property.
    member value : AWS::IoTTwinMaker::DataValue, "value", required: true

    # **Deprecated.** This field is deprecated and will throw an error in
    # the future. Use time instead.
    #
    # The timestamp of a value for a time series property.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter

    # ISO8601 DateTime of a value for a time series property.
    #
    # The time for when the property value was recorded in ISO 8601 format:
    # *YYYY-MM-DDThh:mm:ss[.SSSSSSSSS][Z/±HH:mm]*.
    #
    # - *[YYYY]*: year
    # - *[MM]*: month
    # - *[DD]*: day
    # - *[hh]*: hour
    # - *[mm]*: minute
    # - *[ss]*: seconds
    # - *[.SSSSSSSSS]*: additional precision, where precedence is
    #   maintained. For example: [.573123] is equal to 573123000
    #   nanoseconds.
    # - *Z*: default timezone UTC
    # - *± HH:mm*: time zone offset in Hours and Minutes.
    #
    # *Required sub-fields*: YYYY-MM-DDThh:mm:ss and [Z/±HH:mm]
    member time : ::String, "time"

    define_shape_methods
  end

  # An object that specifies information about time series property values.
  # This object is used and consumed by the
  # [BatchPutPropertyValues](https://docs.aws.amazon.com/iot-twinmaker/latest/apireference/API_BatchPutPropertyValues.html)
  # action.
  class PropertyValueEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An object that contains information about the entity that has the
    # property.
    member entity_property_reference : AWS::IoTTwinMaker::EntityPropertyReference, "entityPropertyReference", required: true

    # A list of objects that specify time series property values.
    member property_values : ::Array(AWS::IoTTwinMaker::PropertyValue), "propertyValues"

    define_shape_methods
  end

  # The history of values for a time series property.
  class PropertyValueHistory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object that uniquely identifies an entity property.
    member entity_property_reference : AWS::IoTTwinMaker::EntityPropertyReference, "entityPropertyReference", required: true

    # A list of objects that contain information about the values in the
    # history of a time series property.
    member values : ::Array(AWS::IoTTwinMaker::PropertyValue), "values"

    define_shape_methods
  end

  struct QueryTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The query timeout exception.
  class QueryTimeoutException < ServiceError
    json_error QueryTimeoutExceptionPayload, message: message, message_key: "message"
  end

  # An object that specifies a relationship with another component type.
  class Relationship
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the target component type associated with this relationship.
    member target_component_type_id : ::String, "targetComponentTypeId"

    # The type of the relationship.
    member relationship_type : ::String, "relationshipType"

    define_shape_methods
  end

  # A value that associates a component and an entity.
  class RelationshipValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the target entity associated with this relationship value.
    member target_entity_id : ::String, "targetEntityId"

    # The name of the target component associated with the relationship
    # value.
    member target_component_name : ::String, "targetComponentName"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource wasn't found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Represents a single row in the query results.
  class Row
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data in a row of query results.
    member row_data : ::Array(::AWS::Document), "rowData"

    define_shape_methods
  end

  # The S3 destination configuration.
  class S3DestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 destination configuration location.
    member location : ::String, "location", required: true

    define_shape_methods
  end

  # The S3 destination source configuration.
  class S3SourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 destination source configuration location.
    member location : ::String, "location", required: true

    define_shape_methods
  end

  # The scene error.
  class SceneError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SceneError code.
    member code : (AWS::IoTTwinMaker::SceneErrorCode | ::String), "code", converter: AWS::IoTTwinMaker::Converters::SceneErrorCode

    # The SceneError message.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::SceneErrorCode, SceneErrorCode,
    {MatterportError, "MATTERPORT_ERROR", ""},
  )

  # An object that contains information about a scene.
  class SceneSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the scene.
    member scene_id : ::String, "sceneId", required: true

    # **Required.**
    # The relative path that specifies the location of the content
    # definition file.
    member content_location : ::String, "contentLocation", required: true

    # **Required.**
    # The ARN of the scene.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time when the scene was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the scene was last updated.
    member update_date_time : ::Time, "updateDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The scene description.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::Scope, Scope,
    {Entity, "ENTITY", ""},
    {Workspace, "WORKSPACE", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The service quota was exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The source configuration.
  class SourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source configuration type.
    member type_ : (AWS::IoTTwinMaker::SourceType | ::String), "type", converter: AWS::IoTTwinMaker::Converters::SourceType, required: true

    # The source configuration S3 configuration.
    member s3_configuration : AWS::IoTTwinMaker::S3SourceConfiguration, "s3Configuration"

    # The source configuration IoT SiteWise configuration.
    member iot_site_wise_configuration : AWS::IoTTwinMaker::IotSiteWiseSourceConfiguration, "iotSiteWiseConfiguration"

    # The source configuration IoT TwinMaker configuration.
    member iot_twin_maker_configuration : AWS::IoTTwinMaker::IotTwinMakerSourceConfiguration, "iotTwinMakerConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::SourceType, SourceType,
    {S3, "s3", ""},
    {Iotsitewise, "iotsitewise", ""},
    {Iottwinmaker, "iottwinmaker", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::State, State,
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Active, "ACTIVE", ""},
    {Error, "ERROR", ""},
  )

  # An object that represents the status of an entity, component, component
  # type, or workspace.
  class Status
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of the entity, component, component type, or
    # workspace.
    member state : (AWS::IoTTwinMaker::State | ::String), "state", converter: AWS::IoTTwinMaker::Converters::State

    # The error message.
    member error : AWS::IoTTwinMaker::ErrorDetails, "error"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::SyncJobState, SyncJobState,
    {Creating, "CREATING", ""},
    {Initializing, "INITIALIZING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Error, "ERROR", ""},
  )

  # The SyncJob status.
  class SyncJobStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SyncJob status state.
    member state : (AWS::IoTTwinMaker::SyncJobState | ::String), "state", converter: AWS::IoTTwinMaker::Converters::SyncJobState

    # The SyncJob error.
    member error : AWS::IoTTwinMaker::ErrorDetails, "error"

    define_shape_methods
  end

  # The SyncJob summary.
  class SyncJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SyncJob summary ARN.
    member arn : ::String, "arn"

    # The ID of the workspace that contains the sync job.
    member workspace_id : ::String, "workspaceId"

    # The sync source.
    member sync_source : ::String, "syncSource"

    # The SyncJob summaries status.
    member status : AWS::IoTTwinMaker::SyncJobStatus, "status"

    # The creation date and time.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The update date and time.
    member update_date_time : ::Time, "updateDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The sync resource filter.
  module SyncResourceFilter
    module Readers
      define_variant_readers(
        {as_state, Variants::State, (AWS::IoTTwinMaker::SyncResourceState | ::String)},
        {as_resource_type, Variants::ResourceType, (AWS::IoTTwinMaker::SyncResourceType | ::String)},
        {as_resource_id, Variants::ResourceId, ::String},
        {as_external_id, Variants::ExternalId, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The sync resource filter's state.
      class State
        getter value : (AWS::IoTTwinMaker::SyncResourceState | ::String)

        def initialize(@value : (AWS::IoTTwinMaker::SyncResourceState | ::String))
        end

        include Readers
        override_variant_reader(as_state, (AWS::IoTTwinMaker::SyncResourceState | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTTwinMaker::Converters::SyncResourceState.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::IoTTwinMaker::Converters::SyncResourceState.to_json(value, json)
        end
      end

      # The sync resource filter resource type
      class ResourceType
        getter value : (AWS::IoTTwinMaker::SyncResourceType | ::String)

        def initialize(@value : (AWS::IoTTwinMaker::SyncResourceType | ::String))
        end

        include Readers
        override_variant_reader(as_resource_type, (AWS::IoTTwinMaker::SyncResourceType | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTTwinMaker::Converters::SyncResourceType.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::IoTTwinMaker::Converters::SyncResourceType.to_json(value, json)
        end
      end

      # The sync resource filter resource ID.
      class ResourceId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_resource_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The external ID.
      class ExternalId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_external_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::State | Variants::ResourceType | Variants::ResourceId | Variants::ExternalId | Unknown

    define_variant_factories(
      {state, State, (AWS::IoTTwinMaker::SyncResourceState | ::String)},
      {resource_type, ResourceType, (AWS::IoTTwinMaker::SyncResourceType | ::String)},
      {resource_id, ResourceId, ::String},
      {external_id, ExternalId, ::String},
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
                 when "state"        then Variants::State.new(pull)
                 when "resourceType" then Variants::ResourceType.new(pull)
                 when "resourceId"   then Variants::ResourceId.new(pull)
                 when "externalId"   then Variants::ExternalId.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SyncResourceFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SyncResourceFilter",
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
              in Variants::State        then "state"
              in Variants::ResourceType then "resourceType"
              in Variants::ResourceId   then "resourceId"
              in Variants::ExternalId   then "externalId"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTTwinMaker::SyncResourceFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTTwinMaker::SyncResourceFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTTwinMaker::SyncResourceFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTTwinMaker::SyncResourceFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTTwinMaker::SyncResourceFilter.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::SyncResourceState, SyncResourceState,
    {Initializing, "INITIALIZING", ""},
    {Processing, "PROCESSING", ""},
    {Deleted, "DELETED", ""},
    {InSync, "IN_SYNC", ""},
    {Error, "ERROR", ""},
  )

  # The sync resource status.
  class SyncResourceStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The sync resource status state.
    member state : (AWS::IoTTwinMaker::SyncResourceState | ::String), "state", converter: AWS::IoTTwinMaker::Converters::SyncResourceState

    # The status error.
    member error : AWS::IoTTwinMaker::ErrorDetails, "error"

    define_shape_methods
  end

  # The sync resource summary.
  class SyncResourceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource type.
    member resource_type : (AWS::IoTTwinMaker::SyncResourceType | ::String), "resourceType", converter: AWS::IoTTwinMaker::Converters::SyncResourceType

    # The external ID.
    member external_id : ::String, "externalId"

    # The resource ID.
    member resource_id : ::String, "resourceId"

    # The sync resource summary status.
    member status : AWS::IoTTwinMaker::SyncResourceStatus, "status"

    # The update date and time.
    member update_date_time : ::Time, "updateDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::SyncResourceType, SyncResourceType,
    {Entity, "ENTITY", ""},
    {ComponentType, "COMPONENT_TYPE", ""},
  )

  # The tabular conditions.
  class TabularConditions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter criteria that orders the output. It can be sorted in ascending
    # or descending order.
    member order_by : ::Array(AWS::IoTTwinMaker::OrderBy), "orderBy"

    # You can filter the request using various logical operators and a
    # key-value format. For example:
    #
    # `{"key": "serverType", "value": "webServer"}`
    member property_filters : ::Array(AWS::IoTTwinMaker::PropertyFilter), "propertyFilters"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceARN", required: true

    # **Required.**
    # Metadata to add to this resource.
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

    member message : ::String, "message"

    define_shape_methods
  end

  # The rate exceeds the limit.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The number of tags exceeds the limit.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::Type, Type,
    {Relationship, "RELATIONSHIP", ""},
    {String, "STRING", ""},
    {Long, "LONG", ""},
    {Boolean, "BOOLEAN", ""},
    {Integer, "INTEGER", ""},
    {Double, "DOUBLE", ""},
    {List, "LIST", ""},
    {Map, "MAP", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceARN", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceARN"}

    # **Required.**
    # A list of tag key names to remove from the resource. You don't specify
    # the value. Both the key and its associated value are removed.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateComponentTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The ID of the component type.
    member component_type_id : ::String, "componentTypeId", ignore_serialize: true, required: true, http: {location: :label, wire: "componentTypeId"}

    # A Boolean value that specifies whether an entity can have more than
    # one component of this type.
    member is_singleton : ::Bool, "isSingleton"

    # The description of the component type.
    member description : ::String, "description"

    # An object that maps strings to the property definitions in the
    # component type. Each string in the mapping must be unique to this
    # object.
    member property_definitions : ::Hash(::String, AWS::IoTTwinMaker::PropertyDefinitionRequest), "propertyDefinitions"

    # Specifies the component type that this component type extends.
    member extends_from : ::Array(::String), "extendsFrom"

    # An object that maps strings to the functions in the component type.
    # Each string in the mapping must be unique to this object.
    member functions : ::Hash(::String, AWS::IoTTwinMaker::FunctionRequest), "functions"

    # The property groups.
    member property_groups : ::Hash(::String, AWS::IoTTwinMaker::PropertyGroupRequest), "propertyGroups"

    # The component type name.
    member component_type_name : ::String, "componentTypeName"

    # This is an object that maps strings to `compositeComponentTypes` of
    # the `componentType`. `CompositeComponentType` is referenced by
    # `componentTypeId`.
    member composite_component_types : ::Hash(::String, AWS::IoTTwinMaker::CompositeComponentTypeRequest), "compositeComponentTypes"

    define_shape_methods
  end

  class UpdateComponentTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the workspace that contains the component type.
    member workspace_id : ::String, "workspaceId", required: true

    # **Required.**
    # The ARN of the component type.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the component type.
    member component_type_id : ::String, "componentTypeId", required: true

    # **Required.**
    # The current state of the component type.
    member state : (AWS::IoTTwinMaker::State | ::String), "state", converter: AWS::IoTTwinMaker::Converters::State, required: true

    define_shape_methods
  end

  class UpdateEntityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace that contains the entity.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The ID of the entity.
    member entity_id : ::String, "entityId", ignore_serialize: true, required: true, http: {location: :label, wire: "entityId"}

    # The name of the entity.
    member entity_name : ::String, "entityName"

    # The description of the entity.
    member description : ::String, "description"

    # An object that maps strings to the component updates in the request.
    # Each string in the mapping must be unique to this object.
    member component_updates : ::Hash(::String, AWS::IoTTwinMaker::ComponentUpdateRequest), "componentUpdates"

    # This is an object that maps strings to `compositeComponent` updates in
    # the request. Each key of the map represents the `componentPath` of the
    # `compositeComponent`.
    member composite_component_updates : ::Hash(::String, AWS::IoTTwinMaker::CompositeComponentUpdateRequest), "compositeComponentUpdates"

    # An object that describes the update request for a parent entity.
    member parent_entity_update : AWS::IoTTwinMaker::ParentEntityUpdateRequest, "parentEntityUpdate"

    define_shape_methods
  end

  class UpdateEntityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time when the entity was last updated.
    member update_date_time : ::Time, "updateDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current state of the entity update.
    member state : (AWS::IoTTwinMaker::State | ::String), "state", converter: AWS::IoTTwinMaker::Converters::State, required: true

    define_shape_methods
  end

  class UpdatePricingPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pricing mode.
    member pricing_mode : (AWS::IoTTwinMaker::PricingMode | ::String), "pricingMode", converter: AWS::IoTTwinMaker::Converters::PricingMode, required: true

    # The bundle names.
    member bundle_names : ::Array(::String), "bundleNames"

    define_shape_methods
  end

  class UpdatePricingPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Update the current pricing plan.
    member current_pricing_plan : AWS::IoTTwinMaker::PricingPlan, "currentPricingPlan", required: true

    # Update the pending pricing plan.
    member pending_pricing_plan : AWS::IoTTwinMaker::PricingPlan, "pendingPricingPlan"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTTwinMaker::UpdateReason, UpdateReason,
    {Default, "DEFAULT", ""},
    {PricingTierUpdate, "PRICING_TIER_UPDATE", ""},
    {EntityCountUpdate, "ENTITY_COUNT_UPDATE", ""},
    {PricingModeUpdate, "PRICING_MODE_UPDATE", ""},
    {Overwritten, "OVERWRITTEN", ""},
  )

  class UpdateSceneRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace that contains the scene.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The ID of the scene.
    member scene_id : ::String, "sceneId", ignore_serialize: true, required: true, http: {location: :label, wire: "sceneId"}

    # The relative path that specifies the location of the content
    # definition file.
    member content_location : ::String, "contentLocation"

    # The description of this scene.
    member description : ::String, "description"

    # A list of capabilities that the scene uses to render.
    member capabilities : ::Array(::String), "capabilities"

    # The scene metadata.
    member scene_metadata : ::Hash(::String, ::String), "sceneMetadata"

    define_shape_methods
  end

  class UpdateSceneResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time when the scene was last updated.
    member update_date_time : ::Time, "updateDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class UpdateWorkspaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # The description of the workspace.
    member description : ::String, "description"

    # The ARN of the execution role associated with the workspace.
    member role : ::String, "role"

    # The ARN of the S3 bucket where resources associated with the workspace
    # are stored.
    member s3_location : ::String, "s3Location"

    define_shape_methods
  end

  class UpdateWorkspaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time of the current update.
    member update_date_time : ::Time, "updateDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Failed
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # An object that contains information about a workspace.
  class WorkspaceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the workspace.
    member workspace_id : ::String, "workspaceId", required: true

    # **Required.**
    # The ARN of the workspace.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time when the workspace was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the workspace was last updated.
    member update_date_time : ::Time, "updateDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the workspace.
    member description : ::String, "description"

    # A list of services that are linked to the workspace.
    member linked_services : ::Array(::String), "linkedServices"

    define_shape_methods
  end
end
