require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::IoTSiteWise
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

  # Contains an access policy that defines an identity's access to an IoT
  # SiteWise Monitor resource.
  class AccessPolicySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the access policy.
    member id : ::String, "id", required: true

    # **Required.**
    # The identity (an IAM Identity Center user, an IAM Identity Center
    # group, or an IAM user).
    member identity : AWS::IoTSiteWise::Identity, "identity", required: true

    # **Required.**
    # The IoT SiteWise Monitor resource (a portal or project).
    member resource : AWS::IoTSiteWise::Resource, "resource", required: true

    # **Required.**
    # The permissions for the access policy. Note that a project
    # `ADMINISTRATOR` is also known as a project owner.
    member permission : (AWS::IoTSiteWise::Permission | ::String), "permission", converter: AWS::IoTSiteWise::Converters::Permission, required: true

    # The date the access policy was created, in Unix epoch time.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the access policy was last updated, in Unix epoch time.
    member last_update_date : ::Time, "lastUpdateDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains a definition for an action.
  class ActionDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the action definition.
    member action_definition_id : ::String, "actionDefinitionId", required: true

    # **Required.**
    # The name of the action definition.
    member action_name : ::String, "actionName", required: true

    # **Required.**
    # The type of the action definition.
    member action_type : ::String, "actionType", required: true

    define_shape_methods
  end

  # The JSON payload of the action.
  class ActionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The payload of the action in a JSON string.
    member string_value : ::String, "stringValue", required: true

    define_shape_methods
  end

  # Contains the summary of the actions, including information about where
  # the action resolves to.
  class ActionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the action.
    member action_id : ::String, "actionId"

    # The ID of the action definition.
    member action_definition_id : ::String, "actionDefinitionId"

    # The resource the action will be taken on.
    member target_resource : AWS::IoTSiteWise::TargetResource, "targetResource"

    # The detailed resource this action resolves to.
    member resolve_to : AWS::IoTSiteWise::ResolveTo, "resolveTo"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::AggregateType, AggregateType,
    {Average, "AVERAGE", ""},
    {Count, "COUNT", ""},
    {Maximum, "MAXIMUM", ""},
    {Minimum, "MINIMUM", ""},
    {Sum, "SUM", ""},
    {StandardDeviation, "STANDARD_DEVIATION", ""},
  )

  # Contains aggregated asset property values (for example, average,
  # minimum, and maximum).
  class AggregatedValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date the aggregating computations occurred, in Unix epoch time.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The value of the aggregates.
    member value : AWS::IoTSiteWise::Aggregates, "value", required: true

    # The quality of the aggregated data.
    member quality : (AWS::IoTSiteWise::Quality | ::String), "quality", converter: AWS::IoTSiteWise::Converters::Quality

    define_shape_methods
  end

  # Contains the (pre-calculated) aggregate values for an asset property.
  class Aggregates
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The average (mean) value of the time series over a time interval
    # window.
    member average : ::Float64, "average", converter: AWS::JSON::Float64Converter

    # The count of data points in the time series over a time interval
    # window.
    member count : ::Float64, "count", converter: AWS::JSON::Float64Converter

    # The maximum value of the time series over a time interval window.
    member maximum : ::Float64, "maximum", converter: AWS::JSON::Float64Converter

    # The minimum value of the time series over a time interval window.
    member minimum : ::Float64, "minimum", converter: AWS::JSON::Float64Converter

    # The sum of the time series over a time interval window.
    member sum : ::Float64, "sum", converter: AWS::JSON::Float64Converter

    # The standard deviation of the time series over a time interval window.
    member standard_deviation : ::Float64, "standardDeviation", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Contains the configuration information of an alarm created in an IoT
  # SiteWise Monitor portal. You can use the alarm to monitor an asset
  # property and get notified when the asset property value is outside a
  # specified range. For more information, see [Monitoring with
  # alarms](https://docs.aws.amazon.com/iot-sitewise/latest/appguide/monitor-alarms.html)
  # in the *IoT SiteWise Application Guide*.
  class Alarms
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the IAM role that allows the alarm to perform actions and access
    # Amazon Web Services resources and services, such as IoT Events.
    member alarm_role_arn : ::String, "alarmRoleArn", required: true

    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the Lambda function that manages alarm notifications. For more
    # information, see [Managing alarm
    # notifications](https://docs.aws.amazon.com/iotevents/latest/developerguide/lambda-support.html)
    # in the *IoT Events Developer Guide*.
    member notification_lambda_arn : ::String, "notificationLambdaArn"

    define_shape_methods
  end

  # The annotation format configuration for bulk import files.
  class Annotation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Current status of the application
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ApplicationStatus, ApplicationStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
  )

  # Summary of an application for list operations
  class ApplicationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the application
    member arn : ::String, "arn", required: true

    # **Required.**
    # Unique identifier of the application
    member id : ::String, "id", required: true

    # **Required.**
    # Name of the application
    member name : ::String, "name", required: true

    # **Required.**
    # Current status of the application
    member status : (AWS::IoTSiteWise::ApplicationStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::ApplicationStatus, required: true

    # **Required.**
    # Timestamp when the application was created
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Name of the workspace this application belongs to
    member workspace_name : ::String, "workspaceName", required: true

    define_shape_methods
  end

  # Configures how long artifacts from failed pipeline executions are
  # retained.
  class ArtifactsPersistenceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The number of hours to retain artifacts from a failed pipeline
    # execution. Specify 0 to delete artifacts when the execution fails.
    member failed_execution_retention_in_hours : ::Int32, "failedExecutionRetentionInHours", required: true

    define_shape_methods
  end

  # The status of a pipeline execution's retained artifacts.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ArtifactsPersistenceStatus, ArtifactsPersistenceStatus,
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # A filter used to match data bindings based on a specific asset. This
  # filter identifies all computation models referencing a particular asset
  # in their data bindings.
  class AssetBindingValueFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset to filter data bindings by. Only data bindings
    # referencing this specific asset are matched.
    member asset_id : ::String, "assetId", required: true

    define_shape_methods
  end

  # Contains information about a composite model in an asset. This object
  # contains the asset's properties that you define in the composite model.
  class AssetCompositeModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the composite model.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the composite model. For alarm composite models, this type
    # is `AWS/ALARM`.
    member type_ : ::String, "type", required: true

    # **Required.**
    # The asset properties that this composite model defines.
    member properties : ::Array(AWS::IoTSiteWise::AssetProperty), "properties", required: true

    # The description of the composite model.
    member description : ::String, "description"

    # The ID of the asset composite model.
    member id : ::String, "id"

    # The external ID of the asset composite model. For more information,
    # see [Using external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  # Represents one level between a composite model and the root of the
  # asset.
  class AssetCompositeModelPathSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the path segment.
    member id : ::String, "id"

    # The name of the path segment.
    member name : ::String, "name"

    define_shape_methods
  end

  # Contains a summary of the composite model for a specific asset.
  class AssetCompositeModelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the composite model that this summary describes.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the composite model that this summary describes.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of asset model.
    #
    # - **ASSET_MODEL** – (default) An asset model that you can use to
    #   create assets. Can't be included as a component in another asset
    #   model.
    # - **COMPONENT_MODEL** – A reusable component that you can include in
    #   the composite models of other asset models. You can't create assets
    #   directly from this type of asset model.
    member type_ : ::String, "type", required: true

    # **Required.**
    # A description of the composite model that this summary describes.
    member description : ::String, "description", required: true

    # **Required.**
    # The path that includes all the components of the asset model for the
    # asset.
    member path : ::Array(AWS::IoTSiteWise::AssetCompositeModelPathSegment), "path", required: true

    # An external ID to assign to the asset model.
    #
    # If the composite model is a derived composite model, or one nested
    # inside a component model, you can only set the external ID using
    # `UpdateAssetModelCompositeModel` and specifying the derived ID of the
    # model or property from the created model it's a part of.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::AssetErrorCode, AssetErrorCode,
    {InternalFailure, "INTERNAL_FAILURE", ""},
  )

  # Contains error details for the requested associate project asset action.
  class AssetErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asset, in UUID format.
    member asset_id : ::String, "assetId", required: true

    # **Required.**
    # The error code.
    member code : (AWS::IoTSiteWise::AssetErrorCode | ::String), "code", converter: AWS::IoTSiteWise::Converters::AssetErrorCode, required: true

    # **Required.**
    # The error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # Describes an asset hierarchy that contains a hierarchy's name and ID.
  class AssetHierarchy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The hierarchy name provided in the
    # [CreateAssetModel](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CreateAssetModel.html)
    # or
    # [UpdateAssetModel](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html)
    # API operation.
    member name : ::String, "name", required: true

    # The ID of the hierarchy. This ID is a `hierarchyId`.
    member id : ::String, "id"

    # The external ID of the hierarchy, if it has one. When you update an
    # asset hierarchy, you may assign an external ID if it doesn't already
    # have one. You can't change the external ID of an asset hierarchy that
    # already has one. For more information, see [Using external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  # Contains information about a parent asset and a child asset that are
  # related through an asset hierarchy.
  class AssetHierarchyInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the parent asset in this asset relationship.
    member parent_asset_id : ::String, "parentAssetId"

    # The ID of the child asset in this asset relationship.
    member child_asset_id : ::String, "childAssetId"

    define_shape_methods
  end

  # A filter used to match data bindings based on a specific asset model.
  # This filter identifies all computation models referencing a particular
  # asset model in their data bindings.
  class AssetModelBindingValueFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset model to filter data bindings by. Only data
    # bindings referemncing this specific asset model are matched.
    member asset_model_id : ::String, "assetModelId", required: true

    define_shape_methods
  end

  # Contains information about a composite model in an asset model. This
  # object contains the asset property definitions that you define in the
  # composite model.
  class AssetModelCompositeModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the composite model.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the composite model. For alarm composite models, this type
    # is `AWS/ALARM`.
    member type_ : ::String, "type", required: true

    # The description of the composite model.
    member description : ::String, "description"

    # The asset property definitions for this composite model.
    member properties : ::Array(AWS::IoTSiteWise::AssetModelProperty), "properties"

    # The ID of the asset model composite model.
    member id : ::String, "id"

    # The external ID of the asset model composite model. For more
    # information, see [Using external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  # Contains a composite model definition in an asset model. This composite
  # model definition is applied to all assets created from the asset model.
  class AssetModelCompositeModelDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the composite model.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the composite model. For alarm composite models, this type
    # is `AWS/ALARM`.
    member type_ : ::String, "type", required: true

    # The ID to assign to the composite model, if desired. IoT SiteWise
    # automatically generates a unique ID for you, so this parameter is
    # never required. However, if you prefer to supply your own ID instead,
    # you can specify it here in UUID format. If you specify your own ID, it
    # must be globally unique.
    member id : ::String, "id"

    # An external ID to assign to the composite model. The external ID must
    # be unique among composite models within this asset model. For more
    # information, see [Using external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member external_id : ::String, "externalId"

    # The description of the composite model.
    member description : ::String, "description"

    # The asset property definitions for this composite model.
    member properties : ::Array(AWS::IoTSiteWise::AssetModelPropertyDefinition), "properties"

    define_shape_methods
  end

  # Represents one level between a composite model and the root of the asset
  # model.
  class AssetModelCompositeModelPathSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the path segment.
    member id : ::String, "id"

    # The name of the path segment.
    member name : ::String, "name"

    define_shape_methods
  end

  # Contains a summary of the composite model.
  class AssetModelCompositeModelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the composite model that this summary describes..
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the composite model that this summary describes..
    member name : ::String, "name", required: true

    # **Required.**
    # The composite model type. Valid values are `AWS/ALARM`, `CUSTOM`, or
    # `AWS/L4E_ANOMALY`.
    member type_ : ::String, "type", required: true

    # The external ID of a composite model on this asset model. For more
    # information, see [Using external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member external_id : ::String, "externalId"

    # The description of the composite model that this summary describes..
    member description : ::String, "description"

    # The path that includes all the pieces that make up the composite
    # model.
    member path : ::Array(AWS::IoTSiteWise::AssetModelCompositeModelPathSegment), "path"

    define_shape_methods
  end

  # Describes an asset hierarchy that contains a hierarchy's name, ID, and
  # child asset model ID that specifies the type of asset that can be in
  # this hierarchy.
  class AssetModelHierarchy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the asset model hierarchy that you specify by using the
    # [CreateAssetModel](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CreateAssetModel.html)
    # or
    # [UpdateAssetModel](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html)
    # API operation.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the asset model, in UUID format. All assets in this
    # hierarchy must be instances of the `childAssetModelId` asset model.
    # IoT SiteWise will always return the actual asset model ID for this
    # value. However, when you are specifying this value as part of a call
    # to
    # [UpdateAssetModel](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html),
    # you may provide either the asset model ID or else `externalId:`
    # followed by the asset model's external ID. For more information, see
    # [Using external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member child_asset_model_id : ::String, "childAssetModelId", required: true

    # The ID of the asset model hierarchy. This ID is a `hierarchyId`.
    #
    # - If you are callling
    #   [UpdateAssetModel](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html)
    #   to create a *new* hierarchy: You can specify its ID here, if
    #   desired. IoT SiteWise automatically generates a unique ID for you,
    #   so this parameter is never required. However, if you prefer to
    #   supply your own ID instead, you can specify it here in UUID format.
    #   If you specify your own ID, it must be globally unique.
    # - If you are calling UpdateAssetModel to modify an *existing*
    #   hierarchy: This can be either the actual ID in UUID format, or else
    #   `externalId:` followed by the external ID, if it has one. For more
    #   information, see [Referencing objects with external
    #   IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    #   in the *IoT SiteWise User Guide*.
    member id : ::String, "id"

    # The external ID (if any) provided in the
    # [CreateAssetModel](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CreateAssetModel.html)
    # or
    # [UpdateAssetModel](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html)
    # operation. You can assign an external ID by specifying this value as
    # part of a call to
    # [UpdateAssetModel](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html).
    # However, you can't change the external ID if one is already assigned.
    # For more information, see [Using external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  # Contains an asset model hierarchy used in asset model creation. An asset
  # model hierarchy determines the kind (or type) of asset that can belong
  # to a hierarchy.
  class AssetModelHierarchyDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the asset model hierarchy definition (as specified in the
    # [CreateAssetModel](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CreateAssetModel.html)
    # or
    # [UpdateAssetModel](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html)
    # API operation).
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of an asset model for this hierarchy. This can be either the
    # actual ID in UUID format, or else `externalId:` followed by the
    # external ID, if it has one. For more information, see [Referencing
    # objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member child_asset_model_id : ::String, "childAssetModelId", required: true

    # The ID to assign to the asset model hierarchy, if desired. IoT
    # SiteWise automatically generates a unique ID for you, so this
    # parameter is never required. However, if you prefer to supply your own
    # ID instead, you can specify it here in UUID format. If you specify
    # your own ID, it must be globally unique.
    member id : ::String, "id"

    # An external ID to assign to the asset model hierarchy. The external ID
    # must be unique among asset model hierarchies within this asset model.
    # For more information, see [Using external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  # Contains information about an asset model property.
  class AssetModelProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the asset model property.
    member name : ::String, "name", required: true

    # **Required.**
    # The data type of the asset model property.
    #
    # The `VIDEO`, `ANNOTATION`, and `JSON` data types aren't supported for
    # asset model properties. These types are used only by time series that
    # store data for datasets in a workspace.
    #
    # If you specify `STRUCT`, you must also specify `dataTypeSpec` to
    # identify the type of the structure for this property.
    member data_type : (AWS::IoTSiteWise::PropertyDataType | ::String), "dataType", converter: AWS::IoTSiteWise::Converters::PropertyDataType, required: true

    # **Required.**
    # The property type (see `PropertyType`).
    member type_ : AWS::IoTSiteWise::PropertyType, "type", required: true

    # The ID of the asset model property.
    #
    # - If you are callling
    #   [UpdateAssetModel](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html)
    #   to create a *new* property: You can specify its ID here, if desired.
    #   IoT SiteWise automatically generates a unique ID for you, so this
    #   parameter is never required. However, if you prefer to supply your
    #   own ID instead, you can specify it here in UUID format. If you
    #   specify your own ID, it must be globally unique.
    # - If you are calling UpdateAssetModel to modify an *existing*
    #   property: This can be either the actual ID in UUID format, or else
    #   `externalId:` followed by the external ID, if it has one. For more
    #   information, see [Referencing objects with external
    #   IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    #   in the *IoT SiteWise User Guide*.
    member id : ::String, "id"

    # The external ID (if any) provided in the
    # [CreateAssetModel](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CreateAssetModel.html)
    # or
    # [UpdateAssetModel](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html)
    # operation. You can assign an external ID by specifying this value as
    # part of a call to
    # [UpdateAssetModel](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetModel.html).
    # However, you can't change the external ID if one is already assigned.
    # For more information, see [Using external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member external_id : ::String, "externalId"

    # The data type of the structure for this property. This parameter
    # exists on properties that have the `STRUCT` data type.
    member data_type_spec : ::String, "dataTypeSpec"

    # The unit of the asset model property, such as `Newtons` or `RPM`.
    member unit : ::String, "unit"

    # The structured path to the property from the root of the asset model.
    member path : ::Array(AWS::IoTSiteWise::AssetModelPropertyPathSegment), "path"

    define_shape_methods
  end

  # Contains information about an `assetModelProperty` binding value.
  class AssetModelPropertyBindingValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset model, in UUID format.
    member asset_model_id : ::String, "assetModelId", required: true

    # **Required.**
    # The ID of the asset model property used in data binding value.
    member property_id : ::String, "propertyId", required: true

    define_shape_methods
  end

  # A filter used to match data bindings based on a specific asset model
  # property. This filter identifies all computation models that reference a
  # particular property of an asset model in their data bindings.
  class AssetModelPropertyBindingValueFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset model containing the filter property. This
    # identifies the specific asset model that contains the property of
    # interest.
    member asset_model_id : ::String, "assetModelId", required: true

    # **Required.**
    # The ID of the property within the asset model to filter by. Only data
    # bindings referencing this specific property of the specified asset
    # model are matched.
    member property_id : ::String, "propertyId", required: true

    define_shape_methods
  end

  # Contains an asset model property definition. This property definition is
  # applied to all assets created from the asset model.
  class AssetModelPropertyDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the property definition.
    member name : ::String, "name", required: true

    # **Required.**
    # The data type of the property definition.
    #
    # The `VIDEO`, `ANNOTATION`, and `JSON` data types aren't supported for
    # asset model properties. These types are used only by time series that
    # store data for datasets in a workspace.
    #
    # If you specify `STRUCT`, you must also specify `dataTypeSpec` to
    # identify the type of the structure for this property.
    member data_type : (AWS::IoTSiteWise::PropertyDataType | ::String), "dataType", converter: AWS::IoTSiteWise::Converters::PropertyDataType, required: true

    # **Required.**
    # The property definition type (see `PropertyType`). You can only
    # specify one type in a property definition.
    member type_ : AWS::IoTSiteWise::PropertyType, "type", required: true

    # The ID to assign to the asset model property, if desired. IoT SiteWise
    # automatically generates a unique ID for you, so this parameter is
    # never required. However, if you prefer to supply your own ID instead,
    # you can specify it here in UUID format. If you specify your own ID, it
    # must be globally unique.
    member id : ::String, "id"

    # An external ID to assign to the property definition. The external ID
    # must be unique among property definitions within this asset model. For
    # more information, see [Using external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member external_id : ::String, "externalId"

    # The data type of the structure for this property. This parameter is
    # required on properties that have the `STRUCT` data type.
    #
    # The options for this parameter depend on the type of the composite
    # model in which you define this property. Use `AWS/ALARM_STATE` for
    # alarm state in alarm composite models.
    member data_type_spec : ::String, "dataTypeSpec"

    # The unit of the property definition, such as `Newtons` or `RPM`.
    member unit : ::String, "unit"

    define_shape_methods
  end

  # Represents one level between a property and the root of the asset model.
  class AssetModelPropertyPathSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the path segment.
    member id : ::String, "id"

    # The name of the path segment.
    member name : ::String, "name"

    define_shape_methods
  end

  # Contains a summary of a property associated with a model. This includes
  # information about which interfaces the property belongs to, if any.
  class AssetModelPropertySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the property.
    member name : ::String, "name", required: true

    # **Required.**
    # The data type of the property.
    member data_type : (AWS::IoTSiteWise::PropertyDataType | ::String), "dataType", converter: AWS::IoTSiteWise::Converters::PropertyDataType, required: true

    # **Required.**
    member type_ : AWS::IoTSiteWise::PropertyType, "type", required: true

    # The ID of the property.
    member id : ::String, "id"

    # The external ID of the property. For more information, see [Using
    # external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member external_id : ::String, "externalId"

    # The data type of the structure for this property. This parameter
    # exists on properties that have the `STRUCT` data type.
    member data_type_spec : ::String, "dataTypeSpec"

    # The unit (such as `Newtons` or `RPM`) of the property.
    member unit : ::String, "unit"

    # The ID of the composite model that contains the asset model property.
    member asset_model_composite_model_id : ::String, "assetModelCompositeModelId"

    # The structured path to the property from the root of the asset model.
    member path : ::Array(AWS::IoTSiteWise::AssetModelPropertyPathSegment), "path"

    # A list of interface summaries that describe which interfaces this
    # property belongs to, including the interface asset model ID and the
    # corresponding property ID in the interface.
    member interface_summaries : ::Array(AWS::IoTSiteWise::InterfaceSummary), "interfaceSummaries"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::AssetModelState, AssetModelState,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Propagating, "PROPAGATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # Contains current status information for an asset model. For more
  # information, see [Asset and model
  # states](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-and-model-states.html)
  # in the *IoT SiteWise User Guide*.
  class AssetModelStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current state of the asset model.
    member state : (AWS::IoTSiteWise::AssetModelState | ::String), "state", converter: AWS::IoTSiteWise::Converters::AssetModelState, required: true

    # Contains associated error information, if any.
    member error : AWS::IoTSiteWise::ErrorDetails, "error"

    define_shape_methods
  end

  # Contains a summary of an asset model.
  class AssetModelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asset model (used with IoT SiteWise API operations).
    member id : ::String, "id", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the asset model, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:asset-model/${AssetModelId}`
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the asset model.
    member name : ::String, "name", required: true

    # **Required.**
    # The asset model description.
    member description : ::String, "description", required: true

    # **Required.**
    # The date the asset model was created, in Unix epoch time.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date the asset model was last updated, in Unix epoch time.
    member last_update_date : ::Time, "lastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the asset model.
    member status : AWS::IoTSiteWise::AssetModelStatus, "status", required: true

    # The external ID of the asset model. For more information, see [Using
    # external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member external_id : ::String, "externalId"

    # The type of asset model.
    #
    # - **ASSET_MODEL** – (default) An asset model that you can use to
    #   create assets. Can't be included as a component in another asset
    #   model.
    # - **COMPONENT_MODEL** – A reusable component that you can include in
    #   the composite models of other asset models. You can't create assets
    #   directly from this type of asset model.
    member asset_model_type : (AWS::IoTSiteWise::AssetModelType | ::String), "assetModelType", converter: AWS::IoTSiteWise::Converters::AssetModelType

    # The version number of the asset model.
    member version : ::String, "version"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::AssetModelType, AssetModelType,
    {AssetModel, "ASSET_MODEL", ""},
    {ComponentModel, "COMPONENT_MODEL", ""},
    {Interface, "INTERFACE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::AssetModelVersionType, AssetModelVersionType,
    {Latest, "LATEST", ""},
    {Active, "ACTIVE", ""},
  )

  # Contains asset property information.
  class AssetProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asset property.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the property.
    member name : ::String, "name", required: true

    # **Required.**
    # The data type of the asset property.
    member data_type : (AWS::IoTSiteWise::PropertyDataType | ::String), "dataType", converter: AWS::IoTSiteWise::Converters::PropertyDataType, required: true

    # The external ID of the asset property. For more information, see
    # [Using external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member external_id : ::String, "externalId"

    # The alias that identifies the property, such as an OPC-UA server data
    # stream path (for example,
    # `/company/windfarm/3/turbine/7/temperature`). For more information,
    # see [Mapping industrial data streams to asset
    # properties](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html)
    # in the *IoT SiteWise User Guide*.
    member alias_ : ::String, "alias"

    # The asset property's notification topic and state. For more
    # information, see
    # [UpdateAssetProperty](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html).
    member notification : AWS::IoTSiteWise::PropertyNotification, "notification"

    # The data type of the structure for this property. This parameter
    # exists on properties that have the `STRUCT` data type.
    member data_type_spec : ::String, "dataTypeSpec"

    # The unit (such as `Newtons` or `RPM`) of the asset property.
    member unit : ::String, "unit"

    # The structured path to the property from the root of the asset.
    member path : ::Array(AWS::IoTSiteWise::AssetPropertyPathSegment), "path"

    define_shape_methods
  end

  # Represents a data binding value referencing a specific asset property.
  # It's used to bind computation model variables to actual asset property
  # values for processing.
  class AssetPropertyBindingValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset containing the property. This identifies the
    # specific asset instance's property value used in the computation
    # model.
    member asset_id : ::String, "assetId", required: true

    # **Required.**
    # The ID of the property within the asset. This identifies the specific
    # property's value used in the computation model.
    member property_id : ::String, "propertyId", required: true

    define_shape_methods
  end

  # A filter used to match data bindings based on a specific asset property.
  # This filter helps identify all computation models referencing a
  # particular property of an asset in their data bindings.
  class AssetPropertyBindingValueFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset containing the property to filter by. This
    # identifies the specific asset instance containing the property of
    # interest.
    member asset_id : ::String, "assetId", required: true

    # **Required.**
    # The ID of the property within the asset to filter by. Only data
    # bindings referencing this specific property of the specified asset are
    # matched.
    member property_id : ::String, "propertyId", required: true

    define_shape_methods
  end

  # Represents one level between a property and the root of the asset.
  class AssetPropertyPathSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the path segment.
    member id : ::String, "id"

    # The name of the path segment.
    member name : ::String, "name"

    define_shape_methods
  end

  # Contains a summary of a property associated with an asset.
  class AssetPropertySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the property.
    member id : ::String, "id", required: true

    # The external ID of the property. For more information, see [Using
    # external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member external_id : ::String, "externalId"

    # The alias that identifies the property, such as an OPC-UA server data
    # stream path (for example,
    # `/company/windfarm/3/turbine/7/temperature`). For more information,
    # see [Mapping industrial data streams to asset
    # properties](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html)
    # in the *IoT SiteWise User Guide*.
    member alias_ : ::String, "alias"

    # The unit of measure (such as Newtons or RPM) of the asset property.
    member unit : ::String, "unit"

    member notification : AWS::IoTSiteWise::PropertyNotification, "notification"

    # The ID of the composite model that contains the asset property.
    member asset_composite_model_id : ::String, "assetCompositeModelId"

    # The structured path to the property from the root of the asset.
    member path : ::Array(AWS::IoTSiteWise::AssetPropertyPathSegment), "path"

    define_shape_methods
  end

  # Contains asset property value information.
  class AssetPropertyValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The value of the asset property (see `Variant`).
    member value : AWS::IoTSiteWise::Variant, "value", required: true

    # **Required.**
    # The timestamp of the asset property value.
    member timestamp : AWS::IoTSiteWise::TimeInNanos, "timestamp", required: true

    # The quality of the asset property value.
    member quality : (AWS::IoTSiteWise::Quality | ::String), "quality", converter: AWS::IoTSiteWise::Converters::Quality

    define_shape_methods
  end

  # Contains information about assets that are related to one another.
  class AssetRelationshipSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The relationship type of the assets in this relationship. This value
    # is one of the following:
    #
    # - `HIERARCHY` – The assets are related through an asset hierarchy.
    #   If you specify this relationship type, this asset relationship
    #   includes the `hierarchyInfo` object.
    member relationship_type : (AWS::IoTSiteWise::AssetRelationshipType | ::String), "relationshipType", converter: AWS::IoTSiteWise::Converters::AssetRelationshipType, required: true

    # The assets that are related through an asset hierarchy.
    #
    # This object is present if the `relationshipType` is `HIERARCHY`.
    member hierarchy_info : AWS::IoTSiteWise::AssetHierarchyInfo, "hierarchyInfo"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::AssetRelationshipType, AssetRelationshipType,
    {Hierarchy, "HIERARCHY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::AssetState, AssetState,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # Contains information about the current status of an asset. For more
  # information, see [Asset and model
  # states](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-and-model-states.html)
  # in the *IoT SiteWise User Guide*.
  class AssetStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the asset.
    member state : (AWS::IoTSiteWise::AssetState | ::String), "state", converter: AWS::IoTSiteWise::Converters::AssetState, required: true

    # Contains associated error information, if any.
    member error : AWS::IoTSiteWise::ErrorDetails, "error"

    define_shape_methods
  end

  # Contains a summary of an asset.
  class AssetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asset, in UUID format.
    member id : ::String, "id", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the asset, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:asset/${AssetId}`
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the asset.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the asset model used to create this asset.
    member asset_model_id : ::String, "assetModelId", required: true

    # **Required.**
    # The date the asset was created, in Unix epoch time.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date the asset was last updated, in Unix epoch time.
    member last_update_date : ::Time, "lastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the asset.
    member status : AWS::IoTSiteWise::AssetStatus, "status", required: true

    # **Required.**
    # A list of asset hierarchies that each contain a `hierarchyId`. A
    # hierarchy specifies allowed parent/child asset relationships.
    member hierarchies : ::Array(AWS::IoTSiteWise::AssetHierarchy), "hierarchies", required: true

    # The external ID of the asset. For more information, see [Using
    # external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member external_id : ::String, "externalId"

    # A description for the asset.
    member description : ::String, "description"

    define_shape_methods
  end

  class AssociateAssetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the parent asset. This can be either the actual ID in UUID
    # format, or else `externalId:` followed by the external ID, if it has
    # one. For more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # **Required.**
    # The ID of a hierarchy in the parent asset's model. (This can be either
    # the actual ID in UUID format, or else `externalId:` followed by the
    # external ID, if it has one. For more information, see [Referencing
    # objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.) Hierarchies allow different
    # groupings of assets to be formed that all come from the same asset
    # model. For more information, see [Asset
    # hierarchies](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-hierarchies.html)
    # in the *IoT SiteWise User Guide*.
    member hierarchy_id : ::String, "hierarchyId", required: true

    # **Required.**
    # The ID of the child asset to be associated. This can be either the
    # actual ID in UUID format, or else `externalId:` followed by the
    # external ID, if it has one. For more information, see [Referencing
    # objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member child_asset_id : ::String, "childAssetId", required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Contains information about a data segment entry to associate with a
  # dataset.
  class AssociateDataSegmentEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the source dataset that contains the data segment.
    member source_dataset_id : ::String, "sourceDatasetId", required: true

    # **Required.**
    # The ID of the time series.
    member time_series_id : ::String, "timeSeriesId", required: true

    # **Required.**
    # The nanosecond-precision start time of the data segment to associate.
    member start_timestamp : AWS::IoTSiteWise::TimeInNanos, "startTimestamp", required: true

    # **Required.**
    # The nanosecond-precision end time of the data segment to associate.
    member end_timestamp : AWS::IoTSiteWise::TimeInNanos, "endTimestamp", required: true

    define_shape_methods
  end

  class AssociateTimeSeriesToAssetPropertyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The alias that identifies the time series.
    member alias_ : ::String, "alias", ignore_serialize: true, required: true, http: {location: :query, wire: "alias"}

    # **Required.**
    # The ID of the asset in which the asset property was created. This can
    # be either the actual ID in UUID format, or else `externalId:` followed
    # by the external ID, if it has one. For more information, see
    # [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :query, wire: "assetId"}

    # **Required.**
    # The ID of the asset property. This can be either the actual ID in UUID
    # format, or else `externalId:` followed by the external ID, if it has
    # one. For more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member property_id : ::String, "propertyId", ignore_serialize: true, required: true, http: {location: :query, wire: "propertyId"}

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Contains a summary of an associated asset.
  class AssociatedAssetsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asset, in UUID format.
    member id : ::String, "id", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the asset, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:asset/${AssetId}`
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the asset.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the asset model used to create the asset.
    member asset_model_id : ::String, "assetModelId", required: true

    # **Required.**
    # The date the asset was created, in Unix epoch time.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date the asset was last updated, in Unix epoch time.
    member last_update_date : ::Time, "lastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the asset.
    member status : AWS::IoTSiteWise::AssetStatus, "status", required: true

    # **Required.**
    # A list of asset hierarchies that each contain a `hierarchyId`. A
    # hierarchy specifies allowed parent/child asset relationships.
    member hierarchies : ::Array(AWS::IoTSiteWise::AssetHierarchy), "hierarchies", required: true

    # The external ID of the asset. For more information, see [Using
    # external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member external_id : ::String, "externalId"

    # A description for the asset.
    member description : ::String, "description"

    define_shape_methods
  end

  # Contains an asset attribute property. For more information, see
  # [Attributes](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-properties.html#attributes)
  # in the *IoT SiteWise User Guide*.
  class Attribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The default value of the asset model property attribute. All assets
    # that you create from the asset model contain this attribute value. You
    # can update an attribute's value after you create an asset. For more
    # information, see [Updating attribute
    # values](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/update-attribute-values.html)
    # in the *IoT SiteWise User Guide*.
    member default_value : ::String, "defaultValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::AuthMode, AuthMode,
    {Iam, "IAM", ""},
    {Sso, "SSO", ""},
  )

  class BatchAssociateDataSegmentsToDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the curated dataset to associate data segments with.
    member dataset_id : ::String, "datasetId", ignore_serialize: true, required: true, http: {location: :label, wire: "datasetId"}

    # **Required.**
    # The name of the workspace that contains the dataset.
    member workspace_name : ::String, "workspaceName", required: true

    # **Required.**
    # The list of data segment entries to associate with the dataset.
    member associate_data_segment_entries : ::Array(AWS::IoTSiteWise::AssociateDataSegmentEntry), "associateDataSegmentEntries", required: true

    # A unique, case-sensitive identifier that you provide to ensure that
    # the request is idempotent. If you retry a request that completed
    # successfully using the same client token, the retry succeeds without
    # performing any further actions.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class BatchAssociateDataSegmentsToDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the dataset.
    member dataset_id : ::String, "datasetId", required: true

    # **Required.**
    # The version of the dataset after association.
    member dataset_version : ::String, "datasetVersion", required: true

    # **Required.**
    # A list of data segment associations that failed.
    member failed_associations : ::Array(AWS::IoTSiteWise::FailedDataSegmentAssociation), "failedAssociations", required: true

    define_shape_methods
  end

  class BatchAssociateProjectAssetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the project to which to associate the assets.
    member project_id : ::String, "projectId", ignore_serialize: true, required: true, http: {location: :label, wire: "projectId"}

    # **Required.**
    # The IDs of the assets to be associated to the project.
    member asset_ids : ::Array(::String), "assetIds", required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class BatchAssociateProjectAssetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of associated error information, if any.
    member errors : ::Array(AWS::IoTSiteWise::AssetErrorDetails), "errors"

    define_shape_methods
  end

  class BatchDeleteDatasetDataSegmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the session dataset from which to delete data segments.
    member dataset_id : ::String, "datasetId", ignore_serialize: true, required: true, http: {location: :label, wire: "datasetId"}

    # **Required.**
    # The name of the workspace that contains the dataset.
    member workspace_name : ::String, "workspaceName", required: true

    # **Required.**
    # The list of data segment entries to delete.
    member delete_data_segment_entries : ::Array(AWS::IoTSiteWise::DeleteDataSegmentEntry), "deleteDataSegmentEntries", required: true

    # A unique, case-sensitive identifier that you provide to ensure that
    # the request is idempotent. If you retry a request that completed
    # successfully using the same client token, the retry succeeds without
    # performing any further actions.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class BatchDeleteDatasetDataSegmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the dataset.
    member dataset_id : ::String, "datasetId", required: true

    # **Required.**
    # The version of the dataset after deletion.
    member dataset_version : ::String, "datasetVersion", required: true

    # **Required.**
    # A list of data segment deletions that failed.
    member errors : ::Array(AWS::IoTSiteWise::FailedDataSegmentDeletion), "errors", required: true

    define_shape_methods
  end

  class BatchDisassociateDataSegmentsFromDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the curated dataset to disassociate data segments from.
    member dataset_id : ::String, "datasetId", ignore_serialize: true, required: true, http: {location: :label, wire: "datasetId"}

    # **Required.**
    # The name of the workspace that contains the dataset.
    member workspace_name : ::String, "workspaceName", required: true

    # **Required.**
    # The list of data segment entries to disassociate from the dataset.
    member disassociate_data_segment_entries : ::Array(AWS::IoTSiteWise::DisassociateDataSegmentEntry), "disassociateDataSegmentEntries", required: true

    # A unique, case-sensitive identifier that you provide to ensure that
    # the request is idempotent. If you retry a request that completed
    # successfully using the same client token, the retry succeeds without
    # performing any further actions.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class BatchDisassociateDataSegmentsFromDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the dataset.
    member dataset_id : ::String, "datasetId", required: true

    # **Required.**
    # The version of the dataset after disassociation.
    member dataset_version : ::String, "datasetVersion", required: true

    # **Required.**
    # A list of data segment disassociations that failed.
    member failed_disassociations : ::Array(AWS::IoTSiteWise::FailedDataSegmentDisassociation), "failedDisassociations", required: true

    define_shape_methods
  end

  class BatchDisassociateProjectAssetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the project from which to disassociate the assets.
    member project_id : ::String, "projectId", ignore_serialize: true, required: true, http: {location: :label, wire: "projectId"}

    # **Required.**
    # The IDs of the assets to be disassociated from the project.
    member asset_ids : ::Array(::String), "assetIds", required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class BatchDisassociateProjectAssetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of associated error information, if any.
    member errors : ::Array(AWS::IoTSiteWise::AssetErrorDetails), "errors"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::BatchEntryCompletionStatus, BatchEntryCompletionStatus,
    {Success, "SUCCESS", ""},
    {Error, "ERROR", ""},
  )

  # Contains information for an asset property aggregate entry that is
  # associated with the
  # [BatchGetAssetPropertyAggregates](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyAggregates.html)
  # API.
  #
  # To identify an asset property, you must specify one of the following:
  #
  # - The `assetId` and `propertyId` of an asset property.
  # - A `propertyAlias`, which is a data stream alias (for example,
  #   `/company/windfarm/3/turbine/7/temperature`). To define an asset
  #   property's alias, see
  #   [UpdateAssetProperty](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html).
  class BatchGetAssetPropertyAggregatesEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the entry.
    member entry_id : ::String, "entryId", required: true

    # **Required.**
    # The data aggregating function.
    member aggregate_types : ::Array((AWS::IoTSiteWise::AggregateType | ::String)), "aggregateTypes", converter: ::JSON::ArrayConverter(AWS::IoTSiteWise::Converters::AggregateType), required: true

    # **Required.**
    # The time interval over which to aggregate data.
    member resolution : ::String, "resolution", required: true

    # **Required.**
    # The exclusive start of the range from which to query historical data,
    # expressed in seconds in Unix epoch time.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The inclusive end of the range from which to query historical data,
    # expressed in seconds in Unix epoch time.
    member end_date : ::Time, "endDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The ID of the asset in which the asset property was created.
    member asset_id : ::String, "assetId"

    # The ID of the asset property, in UUID format.
    member property_id : ::String, "propertyId"

    # The alias that identifies the property, such as an OPC-UA server data
    # stream path (for example,
    # `/company/windfarm/3/turbine/7/temperature`). For more information,
    # see [Mapping industrial data streams to asset
    # properties](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html)
    # in the *IoT SiteWise User Guide*.
    member property_alias : ::String, "propertyAlias"

    # The quality by which to filter asset data.
    member qualities : ::Array((AWS::IoTSiteWise::Quality | ::String)), "qualities", converter: ::JSON::ArrayConverter(AWS::IoTSiteWise::Converters::Quality)

    # The chronological sorting order of the requested information.
    #
    # Default: `ASCENDING`
    member time_ordering : (AWS::IoTSiteWise::TimeOrdering | ::String), "timeOrdering", converter: AWS::IoTSiteWise::Converters::TimeOrdering

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::BatchGetAssetPropertyAggregatesErrorCode, BatchGetAssetPropertyAggregatesErrorCode,
    {ResourceNotFoundException, "ResourceNotFoundException", ""},
    {InvalidRequestException, "InvalidRequestException", ""},
    {AccessDeniedException, "AccessDeniedException", ""},
  )

  # Contains error information for an asset property aggregate entry that is
  # associated with the
  # [BatchGetAssetPropertyAggregates](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyAggregates.html)
  # API.
  class BatchGetAssetPropertyAggregatesErrorEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member error_code : (AWS::IoTSiteWise::BatchGetAssetPropertyAggregatesErrorCode | ::String), "errorCode", converter: AWS::IoTSiteWise::Converters::BatchGetAssetPropertyAggregatesErrorCode, required: true

    # **Required.**
    # The associated error message.
    member error_message : ::String, "errorMessage", required: true

    # **Required.**
    # The ID of the entry.
    member entry_id : ::String, "entryId", required: true

    define_shape_methods
  end

  # Contains the error code and the timestamp for an asset property
  # aggregate entry that is associated with the
  # [BatchGetAssetPropertyAggregates](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyAggregates.html)
  # API.
  class BatchGetAssetPropertyAggregatesErrorInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member error_code : (AWS::IoTSiteWise::BatchGetAssetPropertyAggregatesErrorCode | ::String), "errorCode", converter: AWS::IoTSiteWise::Converters::BatchGetAssetPropertyAggregatesErrorCode, required: true

    # **Required.**
    # The date the error occurred, in Unix epoch time.
    member error_timestamp : ::Time, "errorTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class BatchGetAssetPropertyAggregatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of asset property aggregate entries for the batch get
    # request. You can specify up to 16 entries per request.
    member entries : ::Array(AWS::IoTSiteWise::BatchGetAssetPropertyAggregatesEntry), "entries", required: true

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return for each paginated request. A
    # result set is returned in the two cases, whichever occurs first.
    #
    # - The size of the result set is equal to 1 MB.
    # - The number of data points in the result set is equal to the value of
    #   `maxResults`. The maximum value of `maxResults` is 4000.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class BatchGetAssetPropertyAggregatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of the errors (if any) associated with the batch request. Each
    # error entry contains the `entryId` of the entry that failed.
    member error_entries : ::Array(AWS::IoTSiteWise::BatchGetAssetPropertyAggregatesErrorEntry), "errorEntries", required: true

    # **Required.**
    # A list of entries that were processed successfully by this batch
    # request. Each success entry contains the `entryId` of the entry that
    # succeeded and the latest query result.
    member success_entries : ::Array(AWS::IoTSiteWise::BatchGetAssetPropertyAggregatesSuccessEntry), "successEntries", required: true

    # **Required.**
    # A list of entries that were not processed by this batch request.
    # because these entries had been completely processed by previous
    # paginated requests. Each skipped entry contains the `entryId` of the
    # entry that skipped.
    member skipped_entries : ::Array(AWS::IoTSiteWise::BatchGetAssetPropertyAggregatesSkippedEntry), "skippedEntries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Contains information for an entry that has been processed by the
  # previous
  # [BatchGetAssetPropertyAggregates](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyAggregates.html)
  # request.
  class BatchGetAssetPropertyAggregatesSkippedEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the entry.
    member entry_id : ::String, "entryId", required: true

    # **Required.**
    # The completion status of each entry that is associated with the
    # [BatchGetAssetPropertyAggregates](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyAggregates.html)
    # API.
    member completion_status : (AWS::IoTSiteWise::BatchEntryCompletionStatus | ::String), "completionStatus", converter: AWS::IoTSiteWise::Converters::BatchEntryCompletionStatus, required: true

    # The error information, such as the error code and the timestamp.
    member error_info : AWS::IoTSiteWise::BatchGetAssetPropertyAggregatesErrorInfo, "errorInfo"

    define_shape_methods
  end

  # Contains success information for an entry that is associated with the
  # [BatchGetAssetPropertyAggregates](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyAggregates.html)
  # API.
  class BatchGetAssetPropertyAggregatesSuccessEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the entry.
    member entry_id : ::String, "entryId", required: true

    # **Required.**
    # The requested aggregated asset property values (for example, average,
    # minimum, and maximum).
    member aggregated_values : ::Array(AWS::IoTSiteWise::AggregatedValue), "aggregatedValues", required: true

    define_shape_methods
  end

  # Contains information for an asset property value entry that is
  # associated with the
  # [BatchGetAssetPropertyValue](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyValue.html)
  # API.
  #
  # To identify an asset property, you must specify one of the following:
  #
  # - The `assetId` and `propertyId` of an asset property.
  # - A `propertyAlias`, which is a data stream alias (for example,
  #   `/company/windfarm/3/turbine/7/temperature`). To define an asset
  #   property's alias, see
  #   [UpdateAssetProperty](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html).
  class BatchGetAssetPropertyValueEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the entry.
    member entry_id : ::String, "entryId", required: true

    # The ID of the asset in which the asset property was created.
    member asset_id : ::String, "assetId"

    # The ID of the asset property, in UUID format.
    member property_id : ::String, "propertyId"

    # The alias that identifies the property, such as an OPC-UA server data
    # stream path (for example,
    # `/company/windfarm/3/turbine/7/temperature`). For more information,
    # see [Mapping industrial data streams to asset
    # properties](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html)
    # in the *IoT SiteWise User Guide*.
    member property_alias : ::String, "propertyAlias"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::BatchGetAssetPropertyValueErrorCode, BatchGetAssetPropertyValueErrorCode,
    {ResourceNotFoundException, "ResourceNotFoundException", ""},
    {InvalidRequestException, "InvalidRequestException", ""},
    {AccessDeniedException, "AccessDeniedException", ""},
  )

  # Contains error information for an asset property value entry that is
  # associated with the
  # [BatchGetAssetPropertyValue](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyValue.html)
  # API.
  class BatchGetAssetPropertyValueErrorEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member error_code : (AWS::IoTSiteWise::BatchGetAssetPropertyValueErrorCode | ::String), "errorCode", converter: AWS::IoTSiteWise::Converters::BatchGetAssetPropertyValueErrorCode, required: true

    # **Required.**
    # The associated error message.
    member error_message : ::String, "errorMessage", required: true

    # **Required.**
    # The ID of the entry.
    member entry_id : ::String, "entryId", required: true

    define_shape_methods
  end

  # The error information, such as the error code and the timestamp.
  class BatchGetAssetPropertyValueErrorInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member error_code : (AWS::IoTSiteWise::BatchGetAssetPropertyValueErrorCode | ::String), "errorCode", converter: AWS::IoTSiteWise::Converters::BatchGetAssetPropertyValueErrorCode, required: true

    # **Required.**
    # The date the error occurred, in Unix epoch time.
    member error_timestamp : ::Time, "errorTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Contains information for an asset property historical value entry that
  # is associated with the
  # [BatchGetAssetPropertyValueHistory](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyValue.html)
  # API.
  #
  # To identify an asset property, you must specify one of the following:
  #
  # - The `assetId` and `propertyId` of an asset property.
  # - A `propertyAlias`, which is a data stream alias (for example,
  #   `/company/windfarm/3/turbine/7/temperature`). To define an asset
  #   property's alias, see
  #   [UpdateAssetProperty](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html).
  class BatchGetAssetPropertyValueHistoryEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the entry.
    member entry_id : ::String, "entryId", required: true

    # The ID of the asset in which the asset property was created.
    member asset_id : ::String, "assetId"

    # The ID of the asset property, in UUID format.
    member property_id : ::String, "propertyId"

    # The alias that identifies the property, such as an OPC-UA server data
    # stream path (for example,
    # `/company/windfarm/3/turbine/7/temperature`). For more information,
    # see [Mapping industrial data streams to asset
    # properties](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html)
    # in the *IoT SiteWise User Guide*.
    member property_alias : ::String, "propertyAlias"

    # The exclusive start of the range from which to query historical data,
    # expressed in seconds in Unix epoch time.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter

    # The inclusive end of the range from which to query historical data,
    # expressed in seconds in Unix epoch time.
    member end_date : ::Time, "endDate", converter: AWS::JSON::EpochSecondsConverter

    # The quality by which to filter asset data.
    member qualities : ::Array((AWS::IoTSiteWise::Quality | ::String)), "qualities", converter: ::JSON::ArrayConverter(AWS::IoTSiteWise::Converters::Quality)

    # The chronological sorting order of the requested information.
    #
    # Default: `ASCENDING`
    member time_ordering : (AWS::IoTSiteWise::TimeOrdering | ::String), "timeOrdering", converter: AWS::IoTSiteWise::Converters::TimeOrdering

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::BatchGetAssetPropertyValueHistoryErrorCode, BatchGetAssetPropertyValueHistoryErrorCode,
    {ResourceNotFoundException, "ResourceNotFoundException", ""},
    {InvalidRequestException, "InvalidRequestException", ""},
    {AccessDeniedException, "AccessDeniedException", ""},
  )

  # A list of the errors (if any) associated with the batch request. Each
  # error entry contains the `entryId` of the entry that failed.
  class BatchGetAssetPropertyValueHistoryErrorEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member error_code : (AWS::IoTSiteWise::BatchGetAssetPropertyValueHistoryErrorCode | ::String), "errorCode", converter: AWS::IoTSiteWise::Converters::BatchGetAssetPropertyValueHistoryErrorCode, required: true

    # **Required.**
    # The associated error message.
    member error_message : ::String, "errorMessage", required: true

    # **Required.**
    # The ID of the entry.
    member entry_id : ::String, "entryId", required: true

    define_shape_methods
  end

  # The error information, such as the error code and the timestamp.
  class BatchGetAssetPropertyValueHistoryErrorInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member error_code : (AWS::IoTSiteWise::BatchGetAssetPropertyValueHistoryErrorCode | ::String), "errorCode", converter: AWS::IoTSiteWise::Converters::BatchGetAssetPropertyValueHistoryErrorCode, required: true

    # **Required.**
    # The date the error occurred, in Unix epoch time.
    member error_timestamp : ::Time, "errorTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class BatchGetAssetPropertyValueHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of asset property historical value entries for the batch get
    # request. You can specify up to 16 entries per request.
    member entries : ::Array(AWS::IoTSiteWise::BatchGetAssetPropertyValueHistoryEntry), "entries", required: true

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return for each paginated request. A
    # result set is returned in the two cases, whichever occurs first.
    #
    # - The size of the result set is equal to 4 MB.
    # - The number of data points in the result set is equal to the value of
    #   `maxResults`. The maximum value of `maxResults` is 20000.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class BatchGetAssetPropertyValueHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of the errors (if any) associated with the batch request. Each
    # error entry contains the `entryId` of the entry that failed.
    member error_entries : ::Array(AWS::IoTSiteWise::BatchGetAssetPropertyValueHistoryErrorEntry), "errorEntries", required: true

    # **Required.**
    # A list of entries that were processed successfully by this batch
    # request. Each success entry contains the `entryId` of the entry that
    # succeeded and the latest query result.
    member success_entries : ::Array(AWS::IoTSiteWise::BatchGetAssetPropertyValueHistorySuccessEntry), "successEntries", required: true

    # **Required.**
    # A list of entries that were not processed by this batch request.
    # because these entries had been completely processed by previous
    # paginated requests. Each skipped entry contains the `entryId` of the
    # entry that skipped.
    member skipped_entries : ::Array(AWS::IoTSiteWise::BatchGetAssetPropertyValueHistorySkippedEntry), "skippedEntries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Contains information for an entry that has been processed by the
  # previous
  # [BatchGetAssetPropertyValueHistory](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyValue.html)
  # request.
  class BatchGetAssetPropertyValueHistorySkippedEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the entry.
    member entry_id : ::String, "entryId", required: true

    # **Required.**
    # The completion status of each entry that is associated with the
    # [BatchGetAssetPropertyValueHistory](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyValueHistory.html)
    # API.
    member completion_status : (AWS::IoTSiteWise::BatchEntryCompletionStatus | ::String), "completionStatus", converter: AWS::IoTSiteWise::Converters::BatchEntryCompletionStatus, required: true

    # The error information, such as the error code and the timestamp.
    member error_info : AWS::IoTSiteWise::BatchGetAssetPropertyValueHistoryErrorInfo, "errorInfo"

    define_shape_methods
  end

  # Contains success information for an entry that is associated with the
  # [BatchGetAssetPropertyValueHistory](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyValue.html)
  # API.
  class BatchGetAssetPropertyValueHistorySuccessEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the entry.
    member entry_id : ::String, "entryId", required: true

    # **Required.**
    # The requested historical values for the specified asset property.
    member asset_property_value_history : ::Array(AWS::IoTSiteWise::AssetPropertyValue), "assetPropertyValueHistory", required: true

    define_shape_methods
  end

  class BatchGetAssetPropertyValueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of asset property value entries for the batch get request.
    # You can specify up to 128 entries per request.
    member entries : ::Array(AWS::IoTSiteWise::BatchGetAssetPropertyValueEntry), "entries", required: true

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class BatchGetAssetPropertyValueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of the errors (if any) associated with the batch request. Each
    # error entry contains the `entryId` of the entry that failed.
    member error_entries : ::Array(AWS::IoTSiteWise::BatchGetAssetPropertyValueErrorEntry), "errorEntries", required: true

    # **Required.**
    # A list of entries that were processed successfully by this batch
    # request. Each success entry contains the `entryId` of the entry that
    # succeeded and the latest query result.
    member success_entries : ::Array(AWS::IoTSiteWise::BatchGetAssetPropertyValueSuccessEntry), "successEntries", required: true

    # **Required.**
    # A list of entries that were not processed by this batch request.
    # because these entries had been completely processed by previous
    # paginated requests. Each skipped entry contains the `entryId` of the
    # entry that skipped.
    member skipped_entries : ::Array(AWS::IoTSiteWise::BatchGetAssetPropertyValueSkippedEntry), "skippedEntries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Contains information for an entry that has been processed by the
  # previous
  # [BatchGetAssetPropertyValue](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyValue.html)
  # request.
  class BatchGetAssetPropertyValueSkippedEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the entry.
    member entry_id : ::String, "entryId", required: true

    # **Required.**
    # The completion status of each entry that is associated with the
    # [BatchGetAssetPropertyValue](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyValue.html)
    # request.
    member completion_status : (AWS::IoTSiteWise::BatchEntryCompletionStatus | ::String), "completionStatus", converter: AWS::IoTSiteWise::Converters::BatchEntryCompletionStatus, required: true

    # The error information, such as the error code and the timestamp.
    member error_info : AWS::IoTSiteWise::BatchGetAssetPropertyValueErrorInfo, "errorInfo"

    define_shape_methods
  end

  # Contains success information for an entry that is associated with the
  # [BatchGetAssetPropertyValue](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchGetAssetPropertyValue.html)
  # API.
  class BatchGetAssetPropertyValueSuccessEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the entry.
    member entry_id : ::String, "entryId", required: true

    member asset_property_value : AWS::IoTSiteWise::AssetPropertyValue, "assetPropertyValue"

    define_shape_methods
  end

  # Contains error information from updating a batch of asset property
  # values.
  class BatchPutAssetPropertyError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member error_code : (AWS::IoTSiteWise::BatchPutAssetPropertyValueErrorCode | ::String), "errorCode", converter: AWS::IoTSiteWise::Converters::BatchPutAssetPropertyValueErrorCode, required: true

    # **Required.**
    # The associated error message.
    member error_message : ::String, "errorMessage", required: true

    # **Required.**
    # A list of timestamps for each error, if any.
    member timestamps : ::Array(AWS::IoTSiteWise::TimeInNanos), "timestamps", required: true

    define_shape_methods
  end

  # Contains error information for asset property value entries that are
  # associated with the
  # [BatchPutAssetPropertyValue](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchPutAssetPropertyValue.html)
  # API.
  class BatchPutAssetPropertyErrorEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the failed entry.
    member entry_id : ::String, "entryId", required: true

    # **Required.**
    # The list of update property value errors.
    member errors : ::Array(AWS::IoTSiteWise::BatchPutAssetPropertyError), "errors", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::BatchPutAssetPropertyValueErrorCode, BatchPutAssetPropertyValueErrorCode,
    {ResourceNotFoundException, "ResourceNotFoundException", ""},
    {InvalidRequestException, "InvalidRequestException", ""},
    {InternalFailureException, "InternalFailureException", ""},
    {ServiceUnavailableException, "ServiceUnavailableException", ""},
    {ThrottlingException, "ThrottlingException", ""},
    {LimitExceededException, "LimitExceededException", ""},
    {ConflictingOperationException, "ConflictingOperationException", ""},
    {TimestampOutOfRangeException, "TimestampOutOfRangeException", ""},
    {AccessDeniedException, "AccessDeniedException", ""},
  )

  class BatchPutAssetPropertyValueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This setting enables partial ingestion at entry-level. If set to
    # `true`, we ingest all TQVs not resulting in an error. If set to
    # `false`, an invalid TQV fails ingestion of the entire entry that
    # contains it.
    member enable_partial_entry_processing : ::Bool, "enablePartialEntryProcessing"

    # **Required.**
    # The list of asset property value entries for the batch put request.
    # You can specify up to 10 entries per request.
    member entries : ::Array(AWS::IoTSiteWise::PutAssetPropertyValueEntry), "entries", required: true

    define_shape_methods
  end

  class BatchPutAssetPropertyValueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of the errors (if any) associated with the batch put request.
    # Each error entry contains the `entryId` of the entry that failed.
    member error_entries : ::Array(AWS::IoTSiteWise::BatchPutAssetPropertyErrorEntry), "errorEntries", required: true

    define_shape_methods
  end

  class CancelEnrichmentJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the IoT SiteWise workspace containing the enrichment job
    # to cancel.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The unique identifier of the enrichment job to cancel. This is the
    # jobId returned by CreateEnrichmentJob.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  class CancelEnrichmentJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the cancelled enrichment job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The status of the enrichment job after cancellation. This will be
    # CANCELLED, indicating the job was successfully cancelled or was
    # already in CANCELLED state (idempotent behavior).
    member status : (AWS::IoTSiteWise::EnrichmentJobStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::EnrichmentJobStatus, required: true

    define_shape_methods
  end

  # Request structure for CancelPipelineExecution operation.
  class CancelPipelineExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The name of the pipeline.
    member pipeline_name : ::String, "pipelineName", ignore_serialize: true, required: true, http: {location: :label, wire: "pipelineName"}

    # **Required.**
    # The unique identifier of the pipeline execution.
    member pipeline_execution_id : ::String, "pipelineExecutionId", ignore_serialize: true, required: true, http: {location: :label, wire: "pipelineExecutionId"}

    # A message describing why the pipeline execution is being cancelled.
    member reason : ::String, "reason"

    define_shape_methods
  end

  # Response structure for CancelPipelineExecution operation.
  class CancelPipelineExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current execution state of the pipeline. Can only be CANCELLING or
    # CANCELLED.
    member state : (AWS::IoTSiteWise::PipelineExecutionState | ::String), "state", converter: AWS::IoTSiteWise::Converters::PipelineExecutionState, required: true

    define_shape_methods
  end

  class CancelQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace associated with the query.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The unique identifier for the query execution to cancel.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    define_shape_methods
  end

  # Contains the response for the CancelQuery operation.
  class CancelQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the cancelled query.
    member query_id : ::String, "queryId", required: true

    # **Required.**
    # The current query status.
    member status : (AWS::IoTSiteWise::QueryStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::QueryStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::CapabilitySyncStatus, CapabilitySyncStatus,
    {InSync, "IN_SYNC", ""},
    {OutOfSync, "OUT_OF_SYNC", ""},
    {SyncFailed, "SYNC_FAILED", ""},
    {Unknown, "UNKNOWN", ""},
    {NotApplicable, "NOT_APPLICABLE", ""},
  )

  # Contains text content to which the SiteWise Assistant refers to, and
  # generate the final response. It also contains information about the
  # source.
  class Citation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains information about the data source.
    member reference : AWS::IoTSiteWise::Reference, "reference"

    # Contains the cited text from the data source.
    member content : AWS::IoTSiteWise::Content, "content"

    define_shape_methods
  end

  # A description of the column in the query results.
  class ColumnInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the column description.
    member name : ::String, "name"

    # The type of the column description.
    member type_ : AWS::IoTSiteWise::ColumnType, "type"

    define_shape_methods
  end

  # Contains metadata about a column in the query results.
  class ColumnInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the column.
    member name : ::String, "name", required: true

    # **Required.**
    # The data type of the column. Valid values are STRING, DOUBLE, BOOLEAN,
    # INTEGER, TIMESTAMP, and VARIANT.
    member type_ : ::String, "type", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ColumnName, ColumnName,
    {Alias, "ALIAS", ""},
    {AssetId, "ASSET_ID", ""},
    {PropertyId, "PROPERTY_ID", ""},
    {DataType, "DATA_TYPE", ""},
    {TimestampSeconds, "TIMESTAMP_SECONDS", ""},
    {TimestampNanoOffset, "TIMESTAMP_NANO_OFFSET", ""},
    {Quality, "QUALITY", ""},
    {Value, "VALUE", ""},
  )

  # The data type of the column.
  class ColumnType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The allowed data types that the column has as it's value.
    member scalar_type : (AWS::IoTSiteWise::ScalarType | ::String), "scalarType", converter: AWS::IoTSiteWise::Converters::ScalarType

    define_shape_methods
  end

  # Contains information about a composite model property on an asset.
  class CompositeModelProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the property.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the composite model that defines this property.
    member type_ : ::String, "type", required: true

    # **Required.**
    member asset_property : AWS::IoTSiteWise::Property, "assetProperty", required: true

    # The ID of the composite model that contains the property.
    member id : ::String, "id"

    # The external ID of the composite model that contains the property. For
    # more information, see [Using external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  # Metadata for the composition relationship established by using
  # `composedAssetModelId` in
  # [`CreateAssetModelCompositeModel`](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CreateAssetModelCompositeModel.html).
  class CompositionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array detailing the composition relationship for this composite
    # model.
    member composition_relationship : ::Array(AWS::IoTSiteWise::CompositionRelationshipItem), "compositionRelationship"

    define_shape_methods
  end

  # Represents a composite model that composed an asset model of type
  # `COMPONENT_MODEL`.
  class CompositionRelationshipItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the component.
    member id : ::String, "id"

    define_shape_methods
  end

  # Contains a summary of the components of the composite model.
  class CompositionRelationshipSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asset model, in UUID format.
    member asset_model_id : ::String, "assetModelId", required: true

    # **Required.**
    # The ID of a composite model on this asset model.
    member asset_model_composite_model_id : ::String, "assetModelCompositeModelId", required: true

    # **Required.**
    # The composite model type. Valid values are `AWS/ALARM`, `CUSTOM`, or
    # `AWS/L4E_ANOMALY`.
    member asset_model_composite_model_type : ::String, "assetModelCompositeModelType", required: true

    define_shape_methods
  end

  # Contains the configuration of the type of anomaly detection computation
  # model.
  class ComputationModelAnomalyDetectionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Define the variable name associated with input properties, with the
    # following format `${VariableName}`.
    member input_properties : ::String, "inputProperties", required: true

    # **Required.**
    # Define the variable name associated with the result property, and the
    # following format `${VariableName}`.
    member result_property : ::String, "resultProperty", required: true

    define_shape_methods
  end

  # The configuration for the computation model.
  class ComputationModelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configuration for the anomaly detection type of computation model.
    member anomaly_detection : AWS::IoTSiteWise::ComputationModelAnomalyDetectionConfiguration, "anomalyDetection"

    define_shape_methods
  end

  # A summary of how a specific data binding is used across computation
  # models. This tracks dependencies between data sources and computation
  # models, allowing you to understand the impact of changes to data
  # sources.
  class ComputationModelDataBindingUsageSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of computation model IDs that use this data binding. This
    # allows identification of all computation models affected by changes to
    # the referenced data source.
    member computation_model_ids : ::Array(::String), "computationModelIds", required: true

    # **Required.**
    # The data binding matched by the filter criteria. Contains details
    # about specific data binding values used by the computation models.
    member matched_data_binding : AWS::IoTSiteWise::MatchedDataBinding, "matchedDataBinding", required: true

    define_shape_methods
  end

  # Contains computation model data binding value information, which can be
  # one of `assetModelProperty`, `list`.
  class ComputationModelDataBindingValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies an asset model property data binding value.
    member asset_model_property : AWS::IoTSiteWise::AssetModelPropertyBindingValue, "assetModelProperty"

    # The asset property value used for computation model data binding.
    member asset_property : AWS::IoTSiteWise::AssetPropertyBindingValue, "assetProperty"

    # Specifies a list of data binding value.
    member list : ::Array(AWS::IoTSiteWise::ComputationModelDataBindingValue), "list"

    define_shape_methods
  end

  # A summary of the resource that a computation model resolves to.
  class ComputationModelResolveToResourceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member resolve_to : AWS::IoTSiteWise::ResolveTo, "resolveTo"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ComputationModelState, ComputationModelState,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # Contains current status information for a computation model.
  class ComputationModelStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current state of the computation model.
    member state : (AWS::IoTSiteWise::ComputationModelState | ::String), "state", converter: AWS::IoTSiteWise::Converters::ComputationModelState, required: true

    member error : AWS::IoTSiteWise::ErrorDetails, "error"

    define_shape_methods
  end

  # Contains a summary of a computation model.
  class ComputationModelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the computation model.
    member id : ::String, "id", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the computation model, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:computation-model/${ComputationModelId}`
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the computation model.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the computation model.
    member type_ : (AWS::IoTSiteWise::ComputationModelType | ::String), "type", converter: AWS::IoTSiteWise::Converters::ComputationModelType, required: true

    # **Required.**
    # The model creation date, in Unix epoch time.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the model was last updated, in Unix epoch time.
    member last_update_date : ::Time, "lastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the computation model.
    member status : AWS::IoTSiteWise::ComputationModelStatus, "status", required: true

    # **Required.**
    # The version of the computation model.
    member version : ::String, "version", required: true

    # The description of the computation model.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ComputationModelType, ComputationModelType,
    {AnomalyDetection, "ANOMALY_DETECTION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ComputeLocation, ComputeLocation,
    {Edge, "EDGE", ""},
    {Cloud, "CLOUD", ""},
  )

  # A single compute node in a pipeline DAG. Each compute node references a
  # task and can declare dependencies on other nodes.
  class ComputeNode
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name for this compute node within the pipeline.
    member compute_node_name : ::String, "computeNodeName", required: true

    # **Required.**
    # The name of the task to execute for this compute node.
    member task_name : ::String, "taskName", required: true

    # Environment variables specific to this compute node. These override
    # pipeline-level environment variables with the same key.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # A list of compute node names that must complete successfully before
    # this node can start.
    member depends_on : ::Array(::String), "dependsOn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " compute_node_name="
      @compute_node_name.inspect(io)
      io << ", task_name="
      @task_name.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ", depends_on="
      @depends_on.inspect(io)
      io << ">"
    end
  end

  # Classification of a compute node execution failure.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ComputeNodeErrorCode, ComputeNodeErrorCode,
    {ValidationError, "VALIDATION_ERROR", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
    {ExecutionError, "EXECUTION_ERROR", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  # Contains detailed execution information for a compute node within a
  # pipeline execution.
  class ComputeNodeExecutionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the compute node.
    member compute_node_name : ::String, "computeNodeName", required: true

    # **Required.**
    # The name of the task executed for this compute node.
    member task_name : ::String, "taskName", required: true

    # **Required.**
    # The ARN of the task.
    member task_arn : ::String, "taskArn", required: true

    # **Required.**
    # The task version that executed for this compute node.
    member task_version : ::String, "taskVersion", required: true

    # **Required.**
    # A list of compute node names that this node depends on.
    member depends_on : ::Array(::String), "dependsOn", required: true

    # **Required.**
    # The current execution status of the compute node.
    member status : AWS::IoTSiteWise::ComputeNodeExecutionStatus, "status", required: true

    # The attempt number for this compute node execution. The first attempt
    # is 1, and the value increases each time the compute node is re-driven.
    member attempt_number : ::Int32, "attemptNumber"

    # The time the compute node execution started, in Unix epoch time.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the compute node execution completed, in Unix epoch time.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The fully resolved environment variables used for this compute node
    # execution.
    member execution_environment_variables : ::Hash(::String, ::String), "executionEnvironmentVariables"

    # The fully resolved mounts used for this compute node execution, after
    # merging task-defined mounts with any execution-level mount overrides.
    # Each mount attaches an external data source to the container
    # filesystem at a relative path under the service-owned mount root.
    member execution_mounts : ::Array(AWS::IoTSiteWise::Mount), "executionMounts"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " compute_node_name="
      @compute_node_name.inspect(io)
      io << ", task_name="
      @task_name.inspect(io)
      io << ", task_arn="
      @task_arn.inspect(io)
      io << ", task_version="
      @task_version.inspect(io)
      io << ", depends_on="
      @depends_on.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", attempt_number="
      @attempt_number.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", execution_environment_variables="
      io << "[REDACTED]"
      io << ", execution_mounts="
      @execution_mounts.inspect(io)
      io << ">"
    end
  end

  # The state of an individual compute node execution.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ComputeNodeExecutionState, ComputeNodeExecutionState,
    {NotStarted, "NOT_STARTED", ""},
    {Queued, "QUEUED", ""},
    {Running, "RUNNING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # Additional information about a compute node that has failed.
  class ComputeNodeExecutionStateDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Classification of the failure.
    member code : (AWS::IoTSiteWise::ComputeNodeErrorCode | ::String), "code", converter: AWS::IoTSiteWise::Converters::ComputeNodeErrorCode, required: true

    # **Required.**
    # Human-readable description of why the compute node failed.
    member message : ::String, "message", required: true

    # Detailed error entries to help diagnose the failure.
    member details : ::Array(AWS::IoTSiteWise::DetailedPipelineError), "details"

    define_shape_methods
  end

  # Current execution status of a compute node within a pipeline execution.
  class ComputeNodeExecutionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Current state of the compute node execution.
    member state : (AWS::IoTSiteWise::ComputeNodeExecutionState | ::String), "state", converter: AWS::IoTSiteWise::Converters::ComputeNodeExecutionState, required: true

    # Additional information about the compute node's failure. Populated
    # when the compute node has failed.
    member state_details : AWS::IoTSiteWise::ComputeNodeExecutionStateDetails, "stateDetails"

    define_shape_methods
  end

  # Contains the details of an IoT SiteWise configuration error.
  class ConfigurationErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member code : (AWS::IoTSiteWise::ErrorCode | ::String), "code", converter: AWS::IoTSiteWise::Converters::ErrorCode, required: true

    # **Required.**
    # The error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ConfigurationState, ConfigurationState,
    {Active, "ACTIVE", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # Contains current status information for the configuration.
  class ConfigurationStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current state of the configuration.
    member state : (AWS::IoTSiteWise::ConfigurationState | ::String), "state", converter: AWS::IoTSiteWise::Converters::ConfigurationState, required: true

    # Contains associated error information, if any.
    member error : AWS::IoTSiteWise::ConfigurationErrorDetails, "error"

    define_shape_methods
  end

  struct ConflictingOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource that conflicts with this operation.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The ARN of the resource that conflicts with this operation.
    member resource_arn : ::String, "resourceArn"

    define_shape_methods
  end

  # Your request has conflicting operations. This can occur if you're trying
  # to perform more than one operation on the same resource at the same
  # time.
  class ConflictingOperationException < ServiceError
    json_error ConflictingOperationExceptionPayload, message: message, message_key: "message"
  end

  # Configuration for a container task, including the container image, IAM
  # role, and compute settings.
  class ContainerTaskConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon ECR image URI for the task container.
    member ecr_uri : ::String, "ecrUri", required: true

    # **Required.**
    # The ARN of the IAM role that grants the containerized workload
    # permissions to access AWS resources.
    member task_execution_role : ::String, "taskExecutionRole", required: true

    # **Required.**
    # The processing type for compute resources.
    member processing_type : (AWS::IoTSiteWise::ProcessingType | ::String), "processingType", converter: AWS::IoTSiteWise::Converters::ProcessingType, required: true

    # **Required.**
    # The processing unit allocation that determines the vCPU, memory, and
    # GPU resources.
    member processing_unit : (AWS::IoTSiteWise::ProcessingUnit | ::String), "processingUnit", converter: AWS::IoTSiteWise::Converters::ProcessingUnit, required: true

    # Ephemeral storage configuration for the container task.
    member ephemeral_storage_configuration : AWS::IoTSiteWise::EphemeralStorageConfiguration, "ephemeralStorageConfiguration"

    # The command to execute in the container.
    member command : ::Array(::String), "command"

    # The timeout in seconds for task execution. Default: 3600 (1 hour).
    member timeout_seconds : ::Int64, "timeoutSeconds"

    # Environment variables passed to the container at runtime.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # Mounts attached to the container filesystem. Each mount exposes an
    # external data source as a local directory inside the container. The
    # service assigns each mount a container path based on the mount name.
    # The container reads files through that path as if the data were on the
    # local filesystem.
    member mounts : ::Array(AWS::IoTSiteWise::Mount), "mounts"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ecr_uri="
      io << "[REDACTED]"
      io << ", task_execution_role="
      io << "[REDACTED]"
      io << ", processing_type="
      @processing_type.inspect(io)
      io << ", processing_unit="
      @processing_unit.inspect(io)
      io << ", ephemeral_storage_configuration="
      @ephemeral_storage_configuration.inspect(io)
      io << ", command="
      io << "[REDACTED]"
      io << ", timeout_seconds="
      @timeout_seconds.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ", mounts="
      @mounts.inspect(io)
      io << ">"
    end
  end

  # Contains the cited text from the data source.
  class Content
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cited text from the data source.
    member text : ::String, "text"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::CoreDeviceOperatingSystem, CoreDeviceOperatingSystem,
    {LinuxAarch64, "LINUX_AARCH64", ""},
    {LinuxAmd64, "LINUX_AMD64", ""},
    {WindowsAmd64, "WINDOWS_AMD64", ""},
  )

  class CreateAccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identity for this access policy. Choose an IAM Identity Center
    # user, an IAM Identity Center group, or an IAM user.
    member access_policy_identity : AWS::IoTSiteWise::Identity, "accessPolicyIdentity", required: true

    # **Required.**
    # The IoT SiteWise Monitor resource for this access policy. Choose
    # either a portal or a project.
    member access_policy_resource : AWS::IoTSiteWise::Resource, "accessPolicyResource", required: true

    # **Required.**
    # The permission level for this access policy. Note that a project
    # `ADMINISTRATOR` is also known as a project owner.
    member access_policy_permission : (AWS::IoTSiteWise::Permission | ::String), "accessPolicyPermission", converter: AWS::IoTSiteWise::Converters::Permission, required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    # A list of key-value pairs that contain metadata for the access policy.
    # For more information, see [Tagging your IoT SiteWise
    # resources](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html)
    # in the *IoT SiteWise User Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAccessPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the access policy.
    member access_policy_id : ::String, "accessPolicyId", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the access policy, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:access-policy/${AccessPolicyId}`
    member access_policy_arn : ::String, "accessPolicyArn", required: true

    define_shape_methods
  end

  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Unique client token for idempotent request handling
    member client_token : ::String, "clientToken"

    # **Required.**
    # Identity Center Instance ARN to create the application in
    member idc_instance_arn : ::String, "idcInstanceArn", required: true

    # **Required.**
    # Name of the workspace to associate with the underlying Application
    member workspace_name : ::String, "workspaceName", required: true

    # **Required.**
    # Name of the application
    member name : ::String, "name", required: true

    # Description of the application
    member description : ::String, "description"

    # A list of key-value pairs that contain metadata for the application.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the application
    member arn : ::String, "arn", required: true

    # **Required.**
    # Unique identifier of the application
    member id : ::String, "id", required: true

    # **Required.**
    # DNS subdomain for the application
    member dns_subdomain : ::String, "dnsSubdomain", required: true

    # **Required.**
    # Name of the application
    member name : ::String, "name", required: true

    # **Required.**
    # Current status of the application
    member status : (AWS::IoTSiteWise::ApplicationStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::ApplicationStatus, required: true

    define_shape_methods
  end

  class CreateAssetModelCompositeModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset model this composite model is a part of.
    member asset_model_id : ::String, "assetModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetModelId"}

    # An external ID to assign to the composite model.
    #
    # If the composite model is a derived composite model, or one nested
    # inside a component model, you can only set the external ID using
    # `UpdateAssetModelCompositeModel` and specifying the derived ID of the
    # model or property from the created model it's a part of.
    member asset_model_composite_model_external_id : ::String, "assetModelCompositeModelExternalId"

    # The ID of the parent composite model in this asset model relationship.
    member parent_asset_model_composite_model_id : ::String, "parentAssetModelCompositeModelId"

    # The ID of the composite model. IoT SiteWise automatically generates a
    # unique ID for you, so this parameter is never required. However, if
    # you prefer to supply your own ID instead, you can specify it here in
    # UUID format. If you specify your own ID, it must be globally unique.
    member asset_model_composite_model_id : ::String, "assetModelCompositeModelId"

    # A description for the composite model.
    member asset_model_composite_model_description : ::String, "assetModelCompositeModelDescription"

    # **Required.**
    # A unique name for the composite model.
    member asset_model_composite_model_name : ::String, "assetModelCompositeModelName", required: true

    # **Required.**
    # The composite model type. Valid values are `AWS/ALARM`, `CUSTOM`, or
    # `AWS/L4E_ANOMALY`.
    member asset_model_composite_model_type : ::String, "assetModelCompositeModelType", required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    # The ID of a component model which is reused to create this composite
    # model.
    member composed_asset_model_id : ::String, "composedAssetModelId"

    # The property definitions of the composite model. For more information,
    # see [Inline custom composite
    # models](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/custom-composite-models.html#inline-composite-models)
    # in the *IoT SiteWise User Guide*.
    #
    # You can specify up to 200 properties per composite model. For more
    # information, see
    # [Quotas](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html)
    # in the *IoT SiteWise User Guide*.
    member asset_model_composite_model_properties : ::Array(AWS::IoTSiteWise::AssetModelPropertyDefinition), "assetModelCompositeModelProperties"

    # The expected current entity tag (ETag) for the asset model’s latest
    # or active version (specified using `matchForVersionType`). The create
    # request is rejected if the tag does not match the latest or active
    # version's current entity tag. See [Optimistic locking for asset model
    # writes](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/opt-locking-for-model.html)
    # in the *IoT SiteWise User Guide*.
    member if_match : ::String, "ifMatch", ignore_serialize: true, http: {location: :header, wire: "If-Match"}

    # Accepts ***** to reject the create request if an active version
    # (specified using `matchForVersionType` as `ACTIVE`) already exists for
    # the asset model.
    member if_none_match : ::String, "ifNoneMatch", ignore_serialize: true, http: {location: :header, wire: "If-None-Match"}

    # Specifies the asset model version type (`LATEST` or `ACTIVE`) used in
    # conjunction with `If-Match` or `If-None-Match` headers to determine
    # the target ETag for the create operation.
    member match_for_version_type : (AWS::IoTSiteWise::AssetModelVersionType | ::String), "matchForVersionType", converter: AWS::IoTSiteWise::Converters::AssetModelVersionType, ignore_serialize: true, http: {location: :header, wire: "Match-For-Version-Type"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAssetModelCompositeModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the composed asset model. You can use this ID when you call
    # other IoT SiteWise APIs.
    member asset_model_composite_model_id : ::String, "assetModelCompositeModelId", required: true

    # **Required.**
    # The path to the composite model listing the parent composite models.
    member asset_model_composite_model_path : ::Array(AWS::IoTSiteWise::AssetModelCompositeModelPathSegment), "assetModelCompositeModelPath", required: true

    # **Required.**
    member asset_model_status : AWS::IoTSiteWise::AssetModelStatus, "assetModelStatus", required: true

    # The ID of the asset model.
    member asset_model_id : ::String, "assetModelId"

    define_shape_methods
  end

  class CreateAssetModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique name for the asset model.
    member asset_model_name : ::String, "assetModelName", required: true

    # The type of asset model.
    #
    # - **ASSET_MODEL** – (default) An asset model that you can use to
    #   create assets. Can't be included as a component in another asset
    #   model.
    # - **COMPONENT_MODEL** – A reusable component that you can include in
    #   the composite models of other asset models. You can't create assets
    #   directly from this type of asset model.
    member asset_model_type : (AWS::IoTSiteWise::AssetModelType | ::String), "assetModelType", converter: AWS::IoTSiteWise::Converters::AssetModelType

    # The ID to assign to the asset model, if desired. IoT SiteWise
    # automatically generates a unique ID for you, so this parameter is
    # never required. However, if you prefer to supply your own ID instead,
    # you can specify it here in UUID format. If you specify your own ID, it
    # must be globally unique.
    member asset_model_id : ::String, "assetModelId"

    # An external ID to assign to the asset model. The external ID must be
    # unique within your Amazon Web Services account. For more information,
    # see [Using external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member asset_model_external_id : ::String, "assetModelExternalId"

    # A description for the asset model.
    member asset_model_description : ::String, "assetModelDescription"

    # The property definitions of the asset model. For more information, see
    # [Asset
    # properties](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-properties.html)
    # in the *IoT SiteWise User Guide*.
    #
    # You can specify up to 200 properties per asset model. For more
    # information, see
    # [Quotas](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html)
    # in the *IoT SiteWise User Guide*.
    member asset_model_properties : ::Array(AWS::IoTSiteWise::AssetModelPropertyDefinition), "assetModelProperties"

    # The hierarchy definitions of the asset model. Each hierarchy specifies
    # an asset model whose assets can be children of any other assets
    # created from this asset model. For more information, see [Asset
    # hierarchies](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-hierarchies.html)
    # in the *IoT SiteWise User Guide*.
    #
    # You can specify up to 10 hierarchies per asset model. For more
    # information, see
    # [Quotas](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html)
    # in the *IoT SiteWise User Guide*.
    member asset_model_hierarchies : ::Array(AWS::IoTSiteWise::AssetModelHierarchyDefinition), "assetModelHierarchies"

    # The composite models that are part of this asset model. It groups
    # properties (such as attributes, measurements, transforms, and metrics)
    # and child composite models that model parts of your industrial
    # equipment. Each composite model has a type that defines the properties
    # that the composite model supports. Use composite models to define
    # alarms on this asset model.
    #
    # **Note:**
    #
    # When creating custom composite models, you need to use
    # [CreateAssetModelCompositeModel](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CreateAssetModelCompositeModel.html).
    # For more information, see [Creating custom composite models
    # (Components)](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/create-custom-composite-models.html)
    # in the *IoT SiteWise User Guide*.
    member asset_model_composite_models : ::Array(AWS::IoTSiteWise::AssetModelCompositeModelDefinition), "assetModelCompositeModels"

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    # A list of key-value pairs that contain metadata for the asset model.
    # For more information, see [Tagging your IoT SiteWise
    # resources](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html)
    # in the *IoT SiteWise User Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAssetModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asset model, in UUID format. You can use this ID when
    # you call other IoT SiteWise API operations.
    member asset_model_id : ::String, "assetModelId", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the asset model, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:asset-model/${AssetModelId}`
    member asset_model_arn : ::String, "assetModelArn", required: true

    # **Required.**
    # The status of the asset model, which contains a state (`CREATING`
    # after successfully calling this operation) and any error message.
    member asset_model_status : AWS::IoTSiteWise::AssetModelStatus, "assetModelStatus", required: true

    define_shape_methods
  end

  class CreateAssetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A friendly name for the asset.
    member asset_name : ::String, "assetName", required: true

    # **Required.**
    # The ID of the asset model from which to create the asset. This can be
    # either the actual ID in UUID format, or else `externalId:` followed by
    # the external ID, if it has one. For more information, see [Referencing
    # objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_model_id : ::String, "assetModelId", required: true

    # The ID to assign to the asset, if desired. IoT SiteWise automatically
    # generates a unique ID for you, so this parameter is never required.
    # However, if you prefer to supply your own ID instead, you can specify
    # it here in UUID format. If you specify your own ID, it must be
    # globally unique.
    member asset_id : ::String, "assetId"

    # An external ID to assign to the asset. The external ID must be unique
    # within your Amazon Web Services account. For more information, see
    # [Using external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member asset_external_id : ::String, "assetExternalId"

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    # A list of key-value pairs that contain metadata for the asset. For
    # more information, see [Tagging your IoT SiteWise
    # resources](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html)
    # in the *IoT SiteWise User Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    # A description for the asset.
    member asset_description : ::String, "assetDescription"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAssetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asset, in UUID format. This ID uniquely identifies the
    # asset within IoT SiteWise and can be used with other IoT SiteWise API
    # operations.
    member asset_id : ::String, "assetId", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the asset, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:asset/${AssetId}`
    member asset_arn : ::String, "assetArn", required: true

    # **Required.**
    # The status of the asset, which contains a state (`CREATING` after
    # successfully calling this operation) and any error message.
    member asset_status : AWS::IoTSiteWise::AssetStatus, "assetStatus", required: true

    define_shape_methods
  end

  class CreateBulkImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name that helps identify the job request.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the IAM role that allows IoT SiteWise to read Amazon S3 data.
    member job_role_arn : ::String, "jobRoleArn", required: true

    # **Required.**
    # The files in the specified Amazon S3 bucket that contain your data.
    # You can specify up to 100 files for each bulk import job. Each file
    # supports the following size limits:
    #
    # - Parquet files – Up to 256 MiB.
    # - Other file formats – Up to 5 GiB.
    member files : ::Array(AWS::IoTSiteWise::File), "files", required: true

    # **Required.**
    # The Amazon S3 destination where errors associated with the job
    # creation request are saved.
    member error_report_location : AWS::IoTSiteWise::ErrorReportLocation, "errorReportLocation", required: true

    # Contains the configuration information of a job, such as the file
    # format used to save data in Amazon S3.
    member job_configuration : AWS::IoTSiteWise::JobConfiguration, "jobConfiguration"

    # If set to true, ingest new data into IoT SiteWise storage.
    # Measurements with notifications, metrics and transforms are computed.
    # If set to false, historical data is ingested into IoT SiteWise as is.
    member adaptive_ingestion : ::Bool, "adaptiveIngestion"

    # If set to true, your data files is deleted from S3, after ingestion
    # into IoT SiteWise storage.
    member delete_files_after_import : ::Bool, "deleteFilesAfterImport"

    # The ID of the session dataset to ingest data into. Specify this field,
    # together with `workspaceName`, to ingest data into a session dataset
    # in a workspace.
    member dataset_id : ::String, "datasetId"

    # The name of the workspace that contains the session dataset. Specify
    # this field together with `datasetId`.
    member workspace_name : ::String, "workspaceName"

    define_shape_methods
  end

  class CreateBulkImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The unique name that helps identify the job request.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # The status of the bulk import job can be one of following values:
    #
    # - `PENDING` – IoT SiteWise is waiting for the current bulk import
    #   job to finish.
    # - `CANCELLED` – The bulk import job has been canceled.
    # - `RUNNING` – IoT SiteWise is processing your request to import your
    #   data from Amazon S3.
    # - `COMPLETED` – IoT SiteWise successfully completed your request to
    #   import data from Amazon S3.
    # - `FAILED` – IoT SiteWise couldn't process your request to import
    #   data from Amazon S3. You can use logs saved in the specified error
    #   report location in Amazon S3 to troubleshoot issues.
    # - `COMPLETED_WITH_FAILURES` – IoT SiteWise completed your request to
    #   import data from Amazon S3 with errors. You can use logs saved in
    #   the specified error report location in Amazon S3 to troubleshoot
    #   issues.
    member job_status : (AWS::IoTSiteWise::JobStatus | ::String), "jobStatus", converter: AWS::IoTSiteWise::Converters::JobStatus, required: true

    define_shape_methods
  end

  class CreateComputationModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the computation model.
    member computation_model_name : ::String, "computationModelName", required: true

    # The description of the computation model.
    member computation_model_description : ::String, "computationModelDescription"

    # **Required.**
    # The configuration for the computation model.
    member computation_model_configuration : AWS::IoTSiteWise::ComputationModelConfiguration, "computationModelConfiguration", required: true

    # **Required.**
    # The data binding for the computation model. Key is a variable name
    # defined in configuration. Value is a
    # `ComputationModelDataBindingValue` referenced by the variable.
    member computation_model_data_binding : ::Hash(::String, AWS::IoTSiteWise::ComputationModelDataBindingValue), "computationModelDataBinding", required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    # A list of key-value pairs that contain metadata for the asset. For
    # more information, see [Tagging your IoT SiteWise
    # resources](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html)
    # in the *IoT SiteWise User Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateComputationModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the computation model.
    member computation_model_id : ::String, "computationModelId", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the computation model, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:computation-model/${ComputationModelId}`
    member computation_model_arn : ::String, "computationModelArn", required: true

    # **Required.**
    # The status of the computation model, containing a state (CREATING
    # after successfully calling this operation) and any error messages.
    member computation_model_status : AWS::IoTSiteWise::ComputationModelStatus, "computationModelStatus", required: true

    define_shape_methods
  end

  class CreateDashboardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the project in which to create the dashboard.
    member project_id : ::String, "projectId", required: true

    # **Required.**
    # A friendly name for the dashboard.
    member dashboard_name : ::String, "dashboardName", required: true

    # A description for the dashboard.
    member dashboard_description : ::String, "dashboardDescription"

    # **Required.**
    # The dashboard definition specified in a JSON literal.
    #
    # - IoT SiteWise Monitor (Classic) see [Create dashboards
    #   (CLI)](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/create-dashboards-using-aws-cli.html)
    # - IoT SiteWise Monitor (AI-aware) see [Create dashboards
    #   (CLI)](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/create-dashboards-ai-dashboard-cli.html)
    #
    # in the *IoT SiteWise User Guide*
    member dashboard_definition : ::String, "dashboardDefinition", required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    # A list of key-value pairs that contain metadata for the dashboard. For
    # more information, see [Tagging your IoT SiteWise
    # resources](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html)
    # in the *IoT SiteWise User Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDashboardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the dashboard.
    member dashboard_id : ::String, "dashboardId", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the dashboard, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:dashboard/${DashboardId}`
    member dashboard_arn : ::String, "dashboardArn", required: true

    define_shape_methods
  end

  # Request to create a dataset export job.
  class CreateDatasetExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace in which to create the dataset export job.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. The AWS SDKs and CLI populate this
    # automatically.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The S3 URI where output clips will be written.
    member destination_s3_uri : ::String, "destinationS3Uri", required: true

    # **Required.**
    # The processing input source.
    member input : AWS::IoTSiteWise::ProcessingInput::Type, "input", converter: AWS::IoTSiteWise::ProcessingInput, required: true

    # An optional name for the export job. When omitted, one will be created
    # based on type of job and start time.
    member job_name : ::String, "jobName"

    # **Required.**
    # The location where the error report will be written on failure.
    member error_report_location : AWS::IoTSiteWise::ExportErrorReportLocation, "errorReportLocation", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Response for create dataset export job request.
  class CreateDatasetExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the dataset export job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The name of the workspace in which the dataset export job was created.
    member workspace_name : ::String, "workspaceName", required: true

    define_shape_methods
  end

  class CreateDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the dataset.
    member dataset_id : ::String, "datasetId"

    # **Required.**
    # The name of the dataset.
    member dataset_name : ::String, "datasetName", required: true

    # A description about the dataset, and its functionality.
    member dataset_description : ::String, "datasetDescription"

    # The type of dataset: a session dataset, a curated dataset, or a
    # connection to an external datasource.
    member dataset_type : (AWS::IoTSiteWise::DatasetTypeEnum | ::String), "datasetType", converter: AWS::IoTSiteWise::Converters::DatasetTypeEnum

    # The configuration for the dataset.
    member dataset_config : AWS::IoTSiteWise::DatasetConfig, "datasetConfig"

    # The name of the workspace that contains the dataset. Required for
    # session and curated datasets. Omit this field for datasets that
    # connect to an external datasource.
    member workspace_name : ::String, "workspaceName"

    # The metadata for the dataset, provided as key-value pairs.
    member metadata : ::Hash(::String, ::String), "metadata"

    # **Required.**
    # The data source for the dataset.
    member dataset_source : AWS::IoTSiteWise::DatasetSource, "datasetSource", required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    # A list of key-value pairs that contain metadata for the access policy.
    # For more information, see [Tagging your IoT SiteWise
    # resources](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html)
    # in the *IoT SiteWise User Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the dataset.
    member dataset_id : ::String, "datasetId", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # of the dataset. The format is
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:dataset/${DatasetId}`.
    member dataset_arn : ::String, "datasetArn", required: true

    # **Required.**
    # The status of the dataset. This contains the state and any error
    # messages. State is `CREATING` after a successfull call to this API,
    # and any associated error message. The state is `ACTIVE` when ready to
    # use.
    member dataset_status : AWS::IoTSiteWise::DatasetStatus, "datasetStatus", required: true

    define_shape_methods
  end

  class CreateEnrichmentJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the IoT SiteWise workspace containing the video data to
    # analyze.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # Configuration defining the type of enrichment analysis to perform and
    # which video data to analyze. Currently supports eventDetection for
    # generating embeddings from video data for semantic search.
    member job_configuration : AWS::IoTSiteWise::EnrichmentJobConfiguration::Type, "jobConfiguration", converter: AWS::IoTSiteWise::EnrichmentJobConfiguration, required: true

    # Optional unique token that makes the operation idempotent. If you
    # submit the same request with the same token within the idempotency
    # window, the service returns the original job without creating a
    # duplicate. Use a UUID or timestamp-based token for each unique
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateEnrichmentJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier for the enrichment job. Use this ID with
    # DescribeEnrichmentJob to monitor progress or with CancelEnrichmentJob
    # to cancel the job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # Initial status of the enrichment job, typically PENDING. The job will
    # transition to RUNNING when processing begins, then to a terminal state
    # (COMPLETED, FAILED, TIMED_OUT, or CANCELLED). Use
    # DescribeEnrichmentJob to track status changes.
    member status : (AWS::IoTSiteWise::EnrichmentJobStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::EnrichmentJobStatus, required: true

    # **Required.**
    # Timestamp when the enrichment job was created in ISO 8601 format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class CreateGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique name for the gateway.
    member gateway_name : ::String, "gatewayName", required: true

    # **Required.**
    # The gateway's platform. You can only specify one platform in a
    # gateway.
    member gateway_platform : AWS::IoTSiteWise::GatewayPlatform, "gatewayPlatform", required: true

    # The version of the gateway to create. Specify `3` to create an
    # MQTT-enabled, V3 gateway and `2` to create a Classic streams, V2
    # gateway. If not specified, the default is `2` (Classic streams, V2
    # gateway).
    #
    # **Note:**
    #
    # When creating a V3 gateway (`gatewayVersion=3`) with the
    # `GreengrassV2` platform, you must also specify the
    # `coreDeviceOperatingSystem` parameter.
    #
    # We recommend creating an MQTT-enabled gateway for self-hosted gateways
    # and Siemens Industrial Edge gateways. For more information on gateway
    # versions, see [Use Amazon Web Services IoT SiteWise Edge Edge
    # gateways](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/gateways.html).
    member gateway_version : ::String, "gatewayVersion"

    # A list of key-value pairs that contain metadata for the gateway. For
    # more information, see [Tagging your IoT SiteWise
    # resources](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html)
    # in the *IoT SiteWise User Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the gateway device. You can use this ID when you call other
    # IoT SiteWise API operations.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the gateway, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:gateway/${GatewayId}`
    member gateway_arn : ::String, "gatewayArn", required: true

    define_shape_methods
  end

  # Request structure for CreatePipeline operation.
  class CreatePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The name of the pipeline to create. Must be unique within the
    # workspace.
    member pipeline_name : ::String, "pipelineName", required: true

    # A description of the pipeline.
    member description : ::String, "description"

    # Environment variables shared across all compute nodes in the pipeline.
    # Individual compute nodes can override these values with their own
    # environment variables.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # Configures how long artifacts from failed executions of this pipeline
    # are retained. If omitted, failed execution artifacts are not retained.
    member artifacts_persistence_configuration : AWS::IoTSiteWise::ArtifactsPersistenceConfiguration, "artifactsPersistenceConfiguration"

    # **Required.**
    # The list of compute nodes that form the pipeline DAG. Each compute
    # node references a task and can declare dependencies on other nodes.
    member computations : ::Array(AWS::IoTSiteWise::ComputeNode), "computations", required: true

    # A list of key-value pairs that contain metadata for the pipeline. For
    # more information, see [Tagging your AWS IoT SiteWise
    # resources](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html)
    # in the AWS IoT SiteWise User Guide.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token, the server returns the
    # cached result from the original successful request without performing
    # the operation again.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workspace_name="
      @workspace_name.inspect(io)
      io << ", pipeline_name="
      @pipeline_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ", artifacts_persistence_configuration="
      @artifacts_persistence_configuration.inspect(io)
      io << ", computations="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  # Response structure for CreatePipeline operation.
  class CreatePipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the created pipeline.
    member pipeline_name : ::String, "pipelineName", required: true

    # **Required.**
    # The ARN of the created pipeline.
    member pipeline_arn : ::String, "pipelineArn", required: true

    # **Required.**
    # The version of the newly created pipeline.
    member version : ::String, "version", required: true

    # **Required.**
    # The current lifecycle status of the pipeline.
    member status : AWS::IoTSiteWise::ResourceStatus, "status", required: true

    define_shape_methods
  end

  class CreatePortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A friendly name for the portal.
    member portal_name : ::String, "portalName", required: true

    # A description for the portal.
    member portal_description : ::String, "portalDescription"

    # **Required.**
    # The Amazon Web Services administrator's contact email address.
    member portal_contact_email : ::String, "portalContactEmail", required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    # A logo image to display in the portal. Upload a square,
    # high-resolution image. The image is displayed on a dark background.
    member portal_logo_image_file : AWS::IoTSiteWise::ImageFile, "portalLogoImageFile"

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of a service role that allows the portal's users to access your IoT
    # SiteWise resources on your behalf. For more information, see [Using
    # service roles for IoT SiteWise
    # Monitor](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/monitor-service-role.html)
    # in the *IoT SiteWise User Guide*.
    member role_arn : ::String, "roleArn", required: true

    # A list of key-value pairs that contain metadata for the portal. For
    # more information, see [Tagging your IoT SiteWise
    # resources](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html)
    # in the *IoT SiteWise User Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    # The service to use to authenticate users to the portal. Choose from
    # the following options:
    #
    # - `SSO` – The portal uses IAM Identity Center to authenticate users
    #   and manage user permissions. Before you can create a portal that
    #   uses IAM Identity Center, you must enable IAM Identity Center. For
    #   more information, see [Enabling IAM Identity
    #   Center](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/monitor-get-started.html#mon-gs-sso)
    #   in the *IoT SiteWise User Guide*. This option is only available in
    #   Amazon Web Services Regions other than the China Regions.
    # - `IAM` – The portal uses Identity and Access Management to
    #   authenticate users and manage user permissions.
    #
    # You can't change this value after you create a portal.
    #
    # Default: `SSO`
    member portal_auth_mode : (AWS::IoTSiteWise::AuthMode | ::String), "portalAuthMode", converter: AWS::IoTSiteWise::Converters::AuthMode

    # The email address that sends alarm notifications.
    #
    # **Important:**
    #
    # If you use the [IoT Events managed Lambda
    # function](https://docs.aws.amazon.com/iotevents/latest/developerguide/lambda-support.html)
    # to manage your emails, you must [verify the sender email address in
    # Amazon
    # SES](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/verify-email-addresses.html).
    member notification_sender_email : ::String, "notificationSenderEmail"

    # Contains the configuration information of an alarm created in an IoT
    # SiteWise Monitor portal. You can use the alarm to monitor an asset
    # property and get notified when the asset property value is outside a
    # specified range. For more information, see [Monitoring with
    # alarms](https://docs.aws.amazon.com/iot-sitewise/latest/appguide/monitor-alarms.html)
    # in the *IoT SiteWise Application Guide*.
    member alarms : AWS::IoTSiteWise::Alarms, "alarms"

    # Define the type of portal. The value for IoT SiteWise Monitor
    # (Classic) is `SITEWISE_PORTAL_V1`. The value for IoT SiteWise Monitor
    # (AI-aware) is `SITEWISE_PORTAL_V2`.
    member portal_type : (AWS::IoTSiteWise::PortalType | ::String), "portalType", converter: AWS::IoTSiteWise::Converters::PortalType

    # The configuration entry associated with the specific portal type. The
    # value for IoT SiteWise Monitor (Classic) is `SITEWISE_PORTAL_V1`. The
    # value for IoT SiteWise Monitor (AI-aware) is `SITEWISE_PORTAL_V2`.
    member portal_type_configuration : ::Hash(::String, AWS::IoTSiteWise::PortalTypeEntry), "portalTypeConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " portal_name="
      @portal_name.inspect(io)
      io << ", portal_description="
      @portal_description.inspect(io)
      io << ", portal_contact_email="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", portal_logo_image_file="
      @portal_logo_image_file.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", portal_auth_mode="
      @portal_auth_mode.inspect(io)
      io << ", notification_sender_email="
      io << "[REDACTED]"
      io << ", alarms="
      @alarms.inspect(io)
      io << ", portal_type="
      @portal_type.inspect(io)
      io << ", portal_type_configuration="
      @portal_type_configuration.inspect(io)
      io << ">"
    end
  end

  class CreatePortalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the created portal.
    member portal_id : ::String, "portalId", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the portal, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:portal/${PortalId}`
    member portal_arn : ::String, "portalArn", required: true

    # **Required.**
    # The URL for the IoT SiteWise Monitor portal. You can use this URL to
    # access portals that use IAM Identity Center for authentication. For
    # portals that use IAM for authentication, you must use the IoT SiteWise
    # console to get a URL that you can use to access the portal.
    member portal_start_url : ::String, "portalStartUrl", required: true

    # **Required.**
    # The status of the portal, which contains a state (`CREATING` after
    # successfully calling this operation) and any error message.
    member portal_status : AWS::IoTSiteWise::PortalStatus, "portalStatus", required: true

    # **Required.**
    # The associated IAM Identity Center application ID, if the portal uses
    # IAM Identity Center.
    member sso_application_id : ::String, "ssoApplicationId", required: true

    define_shape_methods
  end

  class CreateProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the portal in which to create the project.
    member portal_id : ::String, "portalId", required: true

    # **Required.**
    # A friendly name for the project.
    member project_name : ::String, "projectName", required: true

    # A description for the project.
    member project_description : ::String, "projectDescription"

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    # A list of key-value pairs that contain metadata for the project. For
    # more information, see [Tagging your IoT SiteWise
    # resources](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html)
    # in the *IoT SiteWise User Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the project.
    member project_id : ::String, "projectId", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the project, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:project/${ProjectId}`
    member project_arn : ::String, "projectArn", required: true

    define_shape_methods
  end

  # Request structure for CreateTask operation.
  class CreateTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The name of the task to create. Must be unique within the workspace.
    member task_name : ::String, "taskName", required: true

    # A description of the task.
    member description : ::String, "description"

    # **Required.**
    # The task execution configuration. Specify a
    # [containerTaskConfiguration](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_ContainerTaskConfiguration.html)
    # for custom container workloads.
    member task_configuration : AWS::IoTSiteWise::TaskConfiguration::Type, "taskConfiguration", converter: AWS::IoTSiteWise::TaskConfiguration, required: true

    # A list of key-value pairs that contain metadata for the task. For more
    # information, see [Tagging your AWS IoT SiteWise
    # resources](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html)
    # in the AWS IoT SiteWise User Guide.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token, the server returns the
    # cached result from the original successful request without performing
    # the operation again.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workspace_name="
      @workspace_name.inspect(io)
      io << ", task_name="
      @task_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", task_configuration="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  # Response structure for CreateTask operation.
  class CreateTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the created task.
    member task_name : ::String, "taskName", required: true

    # **Required.**
    # The ARN of the created task.
    member task_arn : ::String, "taskArn", required: true

    # **Required.**
    # The version of the newly created task.
    member version : ::String, "version", required: true

    # **Required.**
    # The current lifecycle status of the task.
    member status : AWS::IoTSiteWise::ResourceStatus, "status", required: true

    define_shape_methods
  end

  class CreateWorkspaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace to create.
    member workspace_name : ::String, "workspaceName", required: true

    # A description for the workspace.
    member workspace_description : ::String, "workspaceDescription"

    # **Required.**
    # The encryption configuration for the workspace.
    member encryption_configuration : AWS::IoTSiteWise::WorkspaceEncryptionConfiguration, "encryptionConfiguration", required: true

    # A list of key-value pairs that contain metadata for the workspace. For
    # more information, see [Tagging your IoT SiteWise
    # resources](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html)
    # in the *IoT SiteWise User Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique, case-sensitive identifier that you provide to ensure that
    # the request is idempotent. If you retry a request that completed
    # successfully using the same client token, the retry succeeds without
    # performing any further actions.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateWorkspaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", required: true

    # **Required.**
    # The ARN of the workspace.
    member workspace_arn : ::String, "workspaceArn", required: true

    # **Required.**
    # The status of the workspace, which is `CREATING` when the operation
    # returns.
    member workspace_status : AWS::IoTSiteWise::WorkspaceStatus, "workspaceStatus", required: true

    define_shape_methods
  end

  # A .CSV file.
  class Csv
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The column names specified in the .csv file.
    member column_names : ::Array((AWS::IoTSiteWise::ColumnName | ::String)), "columnNames", converter: ::JSON::ArrayConverter(AWS::IoTSiteWise::Converters::ColumnName), required: true

    define_shape_methods
  end

  # Contains information about a customer managed Amazon S3 bucket.
  class CustomerManagedS3Storage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the Amazon S3 object. For more information about how to find the
    # ARN for an Amazon S3 object, see [Amazon S3
    # resources](https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-arn-format.html)
    # in the *Amazon Simple Storage Service User Guide*.
    member s3_resource_arn : ::String, "s3ResourceArn", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the Identity and Access Management role that allows IoT SiteWise to
    # send data to Amazon S3.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  # Contains a dashboard summary.
  class DashboardSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the dashboard.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the dashboard
    member name : ::String, "name", required: true

    # The dashboard's description.
    member description : ::String, "description"

    # The date the dashboard was created, in Unix epoch time.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the dashboard was last updated, in Unix epoch time.
    member last_update_date : ::Time, "lastUpdateDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Represents a value used in a data binding. It can be an asset property
  # or an asset model property.
  class DataBindingValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member asset_model_property : AWS::IoTSiteWise::AssetModelPropertyBindingValue, "assetModelProperty"

    # The asset property value used in the data binding.
    member asset_property : AWS::IoTSiteWise::AssetPropertyBindingValue, "assetProperty"

    define_shape_methods
  end

  # A filter used to match specific data binding values based on criteria.
  # This filter allows searching for data bindings by asset, asset model,
  # asset property, or asset model property.
  class DataBindingValueFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter criteria for matching data bindings based on a specific asset.
    # Used to list all data bindings referencing a particular asset or its
    # properties.
    member asset : AWS::IoTSiteWise::AssetBindingValueFilter, "asset"

    # Filter criteria for matching data bindings based on a specific asset
    # model. Used to list all data bindings referencing a particular asset
    # model or its properties.
    member asset_model : AWS::IoTSiteWise::AssetModelBindingValueFilter, "assetModel"

    # Filter criteria for matching data bindings based on a specific asset
    # property. Used to list all data bindings referencing a particular
    # property of an asset.
    member asset_property : AWS::IoTSiteWise::AssetPropertyBindingValueFilter, "assetProperty"

    # Filter criteria for matching data bindings based on a specific asset
    # model property. Used to list all data bindings referencing a
    # particular property of an asset model.
    member asset_model_property : AWS::IoTSiteWise::AssetModelPropertyBindingValueFilter, "assetModelProperty"

    define_shape_methods
  end

  # Contains enrichment status information for a data segment.
  class DataSegmentEnrichment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The enrichment status of the data segment.
    member status : (AWS::IoTSiteWise::EnrichmentStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::EnrichmentStatus, required: true

    # The date the data segment was last enriched, in Unix epoch time.
    member last_enriched_at : ::Time, "lastEnrichedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::DataSegmentErrorCode, DataSegmentErrorCode,
    {InternalFailure, "INTERNAL_FAILURE", ""},
    {ValidationError, "VALIDATION_ERROR", ""},
    {ResourceNotFound, "RESOURCE_NOT_FOUND", ""},
    {LimitExceeded, "LIMIT_EXCEEDED", ""},
    {ConflictingOperation, "CONFLICTING_OPERATION", ""},
  )

  # Contains summary information about a data segment relationship between a
  # source session dataset that contains the data and a curated dataset that
  # references it, including the time series and timestamp range.
  class DataSegmentRelationshipSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the curated dataset that references the data segment.
    member target_dataset_id : ::String, "targetDatasetId", required: true

    # **Required.**
    # The ID of the source session dataset that contains the data segment.
    member source_dataset_id : ::String, "sourceDatasetId", required: true

    # **Required.**
    # The ID of the time series.
    member time_series_id : ::String, "timeSeriesId", required: true

    # **Required.**
    # The nanosecond-precision start time of the data segment.
    member start_timestamp : AWS::IoTSiteWise::TimeInNanos, "startTimestamp", required: true

    # **Required.**
    # The nanosecond-precision end time of the data segment.
    member end_timestamp : AWS::IoTSiteWise::TimeInNanos, "endTimestamp", required: true

    define_shape_methods
  end

  # Contains summary information about a data segment, including its source
  # dataset, time series, timestamp range, and enrichment status.
  class DataSegmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the source dataset that contains the data segment.
    member source_dataset_id : ::String, "sourceDatasetId", required: true

    # **Required.**
    # The ID of the time series.
    member time_series_id : ::String, "timeSeriesId", required: true

    # **Required.**
    # The nanosecond-precision start time of the data segment.
    member start_timestamp : AWS::IoTSiteWise::TimeInNanos, "startTimestamp", required: true

    # **Required.**
    # The nanosecond-precision end time of the data segment.
    member end_timestamp : AWS::IoTSiteWise::TimeInNanos, "endTimestamp", required: true

    # **Required.**
    # The alias of the time series.
    member alias_ : ::String, "alias", required: true

    # **Required.**
    # The data type of the time series.
    member data_type : (AWS::IoTSiteWise::PropertyDataType | ::String), "dataType", converter: AWS::IoTSiteWise::Converters::PropertyDataType, required: true

    # The enrichment information for the data segment.
    member enrichment : AWS::IoTSiteWise::DataSegmentEnrichment, "enrichment"

    define_shape_methods
  end

  # Contains information about the dataset use and it's source.
  class DataSetReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The
    # [ARN](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # of the dataset. The format is
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:dataset/${DatasetId}`.
    member dataset_arn : ::String, "datasetArn"

    # The data source for the dataset.
    member source : AWS::IoTSiteWise::Source, "source"

    define_shape_methods
  end

  # Contains the configuration for a dataset.
  class DatasetConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The session configuration for a session-type dataset.
    member session : AWS::IoTSiteWise::SessionConfig, "session"

    define_shape_methods
  end

  # Contains the enrichment status information for a dataset across data
  # types.
  class DatasetEnrichment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The enrichment status for video data in the dataset.
    member video : AWS::IoTSiteWise::DatasetEnrichmentEntry, "video"

    define_shape_methods
  end

  # Contains enrichment status information for a specific data type in a
  # dataset.
  class DatasetEnrichmentEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The enrichment status of the data type in the dataset.
    member status : (AWS::IoTSiteWise::DatasetEnrichmentStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::DatasetEnrichmentStatus, required: true

    # The date the data was last enriched, in Unix epoch time.
    member last_enriched_at : ::Time, "lastEnrichedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::DatasetEnrichmentStatus, DatasetEnrichmentStatus,
    {FullyEnriched, "FULLY_ENRICHED", ""},
    {PartiallyEnriched, "PARTIALLY_ENRICHED", ""},
    {NotEnriched, "NOT_ENRICHED", ""},
  )

  # Filter for ListDatasetExportJobs. ALL returns jobs in any status;
  # otherwise returns jobs in the specified status.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::DatasetExportJobFilter, DatasetExportJobFilter,
    {All, "ALL", ""},
    {Submitted, "SUBMITTED", ""},
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {CompletedWithErrors, "COMPLETED_WITH_ERRORS", ""},
    {Failed, "FAILED", ""},
  )

  # The status of a dataset export job.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::DatasetExportJobStatus, DatasetExportJobStatus,
    {Submitted, "SUBMITTED", ""},
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {CompletedWithErrors, "COMPLETED_WITH_ERRORS", ""},
    {Failed, "FAILED", ""},
  )

  # A dataset to process.
  class DatasetItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the dataset.
    member dataset_id : ::String, "datasetId", required: true

    # The trim settings applied to all items in the dataset. When omitted,
    # the full dataset time range is used.
    member trim_settings : AWS::IoTSiteWise::TrimSettings, "trimSettings"

    # The optional subset of data types to export. If omitted, all data
    # types are exported.
    member export_data_types : ::Array((AWS::IoTSiteWise::ExportDataType | ::String)), "exportDataTypes", converter: ::JSON::ArrayConverter(AWS::IoTSiteWise::Converters::ExportDataType)

    define_shape_methods
  end

  # The data source for the dataset.
  class DatasetSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of data source for the dataset.
    member source_type : (AWS::IoTSiteWise::DatasetSourceType | ::String), "sourceType", converter: AWS::IoTSiteWise::Converters::DatasetSourceType, required: true

    # **Required.**
    # The format of the dataset source associated with the dataset.
    member source_format : (AWS::IoTSiteWise::DatasetSourceFormat | ::String), "sourceFormat", converter: AWS::IoTSiteWise::Converters::DatasetSourceFormat, required: true

    # The details of the dataset source associated with the dataset.
    member source_detail : AWS::IoTSiteWise::SourceDetail, "sourceDetail"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::DatasetSourceFormat, DatasetSourceFormat,
    {KnowledgeBase, "KNOWLEDGE_BASE", ""},
    {Timeseries, "TIMESERIES", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::DatasetSourceType, DatasetSourceType,
    {Kendra, "KENDRA", ""},
    {Sitewise, "SITEWISE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::DatasetState, DatasetState,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # The status of the dataset. This contains the state and any error
  # messages. The state is `ACTIVE` when ready to use.
  class DatasetStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the dataset.
    member state : (AWS::IoTSiteWise::DatasetState | ::String), "state", converter: AWS::IoTSiteWise::Converters::DatasetState, required: true

    member error : AWS::IoTSiteWise::ErrorDetails, "error"

    define_shape_methods
  end

  # The summary details for the dataset.
  class DatasetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the dataset.
    member id : ::String, "id", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # of the dataset. The format is
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:dataset/${DatasetId}`.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the dataset.
    member name : ::String, "name", required: true

    # **Required.**
    # A description about the dataset, and its functionality.
    member description : ::String, "description", required: true

    # **Required.**
    # The dataset creation date, in Unix epoch time.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date the dataset was last updated, in Unix epoch time.
    member last_update_date : ::Time, "lastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the dataset. This contains the state and any error
    # messages. The state is `ACTIVE` when ready to use.
    member status : AWS::IoTSiteWise::DatasetStatus, "status", required: true

    # The data source type of the dataset.
    member source_type : (AWS::IoTSiteWise::DatasetSourceType | ::String), "sourceType", converter: AWS::IoTSiteWise::Converters::DatasetSourceType

    # The type of dataset: a session dataset, a curated dataset, or a
    # connection to an external datasource.
    member dataset_type : (AWS::IoTSiteWise::DatasetTypeEnum | ::String), "datasetType", converter: AWS::IoTSiteWise::Converters::DatasetTypeEnum

    # The enrichment status of the dataset.
    member enrichment_status : AWS::IoTSiteWise::DatasetEnrichment, "enrichmentStatus"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::DatasetTypeEnum, DatasetTypeEnum,
    {Session, "SESSION", ""},
    {Curated, "CURATED", ""},
    {External, "EXTERNAL", ""},
  )

  # Represents a single data point in a query result.
  class Datum
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates if the data point is a scalar value such as integer, string,
    # double, or Boolean.
    member scalar_value : ::String, "scalarValue"

    # Indicates if the data point is an array.
    member array_value : ::Array(AWS::IoTSiteWise::Datum), "arrayValue"

    # Indicates if the data point is a row.
    member row_value : AWS::IoTSiteWise::Row, "rowValue"

    # Indicates if the data point is null.
    member null_value : ::Bool, "nullValue"

    define_shape_methods
  end

  class DeleteAccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the access policy to be deleted.
    member access_policy_id : ::String, "accessPolicyId", ignore_serialize: true, required: true, http: {location: :label, wire: "accessPolicyId"}

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteAccessPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the workspace to associate with the underlying Application
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # ID of the Application to delete
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAssetModelCompositeModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset model, in UUID format.
    member asset_model_id : ::String, "assetModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetModelId"}

    # **Required.**
    # The ID of a composite model on this asset model.
    member asset_model_composite_model_id : ::String, "assetModelCompositeModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetModelCompositeModelId"}

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    # The expected current entity tag (ETag) for the asset model’s latest
    # or active version (specified using `matchForVersionType`). The delete
    # request is rejected if the tag does not match the latest or active
    # version's current entity tag. See [Optimistic locking for asset model
    # writes](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/opt-locking-for-model.html)
    # in the *IoT SiteWise User Guide*.
    member if_match : ::String, "ifMatch", ignore_serialize: true, http: {location: :header, wire: "If-Match"}

    # Accepts ***** to reject the delete request if an active version
    # (specified using `matchForVersionType` as `ACTIVE`) already exists for
    # the asset model.
    member if_none_match : ::String, "ifNoneMatch", ignore_serialize: true, http: {location: :header, wire: "If-None-Match"}

    # Specifies the asset model version type (`LATEST` or `ACTIVE`) used in
    # conjunction with `If-Match` or `If-None-Match` headers to determine
    # the target ETag for the delete operation.
    member match_for_version_type : (AWS::IoTSiteWise::AssetModelVersionType | ::String), "matchForVersionType", converter: AWS::IoTSiteWise::Converters::AssetModelVersionType, ignore_serialize: true, http: {location: :header, wire: "Match-For-Version-Type"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteAssetModelCompositeModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member asset_model_status : AWS::IoTSiteWise::AssetModelStatus, "assetModelStatus", required: true

    # The ID of the asset model.
    member asset_model_id : ::String, "assetModelId"

    define_shape_methods
  end

  class DeleteAssetModelInterfaceRelationshipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset model. This can be either the actual ID in UUID
    # format, or else externalId: followed by the external ID.
    member asset_model_id : ::String, "assetModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetModelId"}

    # **Required.**
    # The ID of the interface asset model. This can be either the actual ID
    # in UUID format, or else externalId: followed by the external ID.
    member interface_asset_model_id : ::String, "interfaceAssetModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "interfaceAssetModelId"}

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteAssetModelInterfaceRelationshipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asset model.
    member asset_model_id : ::String, "assetModelId", required: true

    # **Required.**
    # The ID of the interface asset model.
    member interface_asset_model_id : ::String, "interfaceAssetModelId", required: true

    # **Required.**
    # The ARN of the asset model, which has the following format.
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:asset-model/${AssetModelId}`
    member asset_model_arn : ::String, "assetModelArn", required: true

    # **Required.**
    member asset_model_status : AWS::IoTSiteWise::AssetModelStatus, "assetModelStatus", required: true

    define_shape_methods
  end

  class DeleteAssetModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset model to delete. This can be either the actual ID
    # in UUID format, or else `externalId:` followed by the external ID, if
    # it has one. For more information, see [Referencing objects with
    # external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_model_id : ::String, "assetModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetModelId"}

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    # The expected current entity tag (ETag) for the asset model’s latest
    # or active version (specified using `matchForVersionType`). The delete
    # request is rejected if the tag does not match the latest or active
    # version's current entity tag. See [Optimistic locking for asset model
    # writes](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/opt-locking-for-model.html)
    # in the *IoT SiteWise User Guide*.
    member if_match : ::String, "ifMatch", ignore_serialize: true, http: {location: :header, wire: "If-Match"}

    # Accepts ***** to reject the delete request if an active version
    # (specified using `matchForVersionType` as `ACTIVE`) already exists for
    # the asset model.
    member if_none_match : ::String, "ifNoneMatch", ignore_serialize: true, http: {location: :header, wire: "If-None-Match"}

    # Specifies the asset model version type (`LATEST` or `ACTIVE`) used in
    # conjunction with `If-Match` or `If-None-Match` headers to determine
    # the target ETag for the delete operation.
    member match_for_version_type : (AWS::IoTSiteWise::AssetModelVersionType | ::String), "matchForVersionType", converter: AWS::IoTSiteWise::Converters::AssetModelVersionType, ignore_serialize: true, http: {location: :header, wire: "Match-For-Version-Type"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteAssetModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the asset model, which contains a state (`DELETING`
    # after successfully calling this operation) and any error message.
    member asset_model_status : AWS::IoTSiteWise::AssetModelStatus, "assetModelStatus", required: true

    # The ID of the asset model.
    member asset_model_id : ::String, "assetModelId"

    define_shape_methods
  end

  class DeleteAssetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset to delete. This can be either the actual ID in
    # UUID format, or else `externalId:` followed by the external ID, if it
    # has one. For more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteAssetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the asset, which contains a state (`DELETING` after
    # successfully calling this operation) and any error message.
    member asset_status : AWS::IoTSiteWise::AssetStatus, "assetStatus", required: true

    # The ID of the asset.
    member asset_id : ::String, "assetId"

    define_shape_methods
  end

  class DeleteComputationModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the computation model.
    member computation_model_id : ::String, "computationModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "computationModelId"}

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteComputationModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the computation model. It contains a state (DELETING
    # after successfully calling this operation) and any error messages.
    member computation_model_status : AWS::IoTSiteWise::ComputationModelStatus, "computationModelStatus", required: true

    define_shape_methods
  end

  class DeleteDashboardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the dashboard to delete.
    member dashboard_id : ::String, "dashboardId", ignore_serialize: true, required: true, http: {location: :label, wire: "dashboardId"}

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteDashboardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains information about a data segment entry to delete.
  class DeleteDataSegmentEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the time series.
    member time_series_id : ::String, "timeSeriesId", required: true

    # **Required.**
    # The nanosecond-precision start time of the data segment to delete.
    member start_timestamp : AWS::IoTSiteWise::TimeInNanos, "startTimestamp", required: true

    # **Required.**
    # The nanosecond-precision end time of the data segment to delete.
    member end_timestamp : AWS::IoTSiteWise::TimeInNanos, "endTimestamp", required: true

    define_shape_methods
  end

  class DeleteDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the dataset.
    member dataset_id : ::String, "datasetId", ignore_serialize: true, required: true, http: {location: :label, wire: "datasetId"}

    # The name of the workspace that contains the dataset.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, http: {location: :query, wire: "workspaceName"}

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the dataset. This contains the state and any error
    # messages. State is `DELETING` after a successfull call to this API,
    # and any associated error message.
    member dataset_status : AWS::IoTSiteWise::DatasetStatus, "datasetStatus", required: true

    define_shape_methods
  end

  class DeleteGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the gateway to delete.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    define_shape_methods
  end

  # Request structure for DeletePipelineExecutionArtifacts operation.
  class DeletePipelineExecutionArtifactsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The name of the pipeline.
    member pipeline_name : ::String, "pipelineName", ignore_serialize: true, required: true, http: {location: :label, wire: "pipelineName"}

    # **Required.**
    # The unique identifier of the failed pipeline execution whose retained
    # artifacts to delete.
    member pipeline_execution_id : ::String, "pipelineExecutionId", ignore_serialize: true, required: true, http: {location: :label, wire: "pipelineExecutionId"}

    define_shape_methods
  end

  # Response structure for DeletePipelineExecutionArtifacts operation.
  class DeletePipelineExecutionArtifactsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The deletion status of the pipeline execution's retained artifacts.
    # Can only be DELETING or DELETED.
    member artifacts_persistence_status : (AWS::IoTSiteWise::ArtifactsPersistenceStatus | ::String), "artifactsPersistenceStatus", converter: AWS::IoTSiteWise::Converters::ArtifactsPersistenceStatus, required: true

    define_shape_methods
  end

  # Request structure for DeletePipeline operation.
  class DeletePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The name of the pipeline to delete.
    member pipeline_name : ::String, "pipelineName", ignore_serialize: true, required: true, http: {location: :label, wire: "pipelineName"}

    define_shape_methods
  end

  # Response structure for DeletePipeline operation.
  class DeletePipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current lifecycle status of the pipeline.
    member status : AWS::IoTSiteWise::ResourceStatus, "status", required: true

    define_shape_methods
  end

  class DeletePortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the portal to delete.
    member portal_id : ::String, "portalId", ignore_serialize: true, required: true, http: {location: :label, wire: "portalId"}

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeletePortalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the portal, which contains a state (`DELETING` after
    # successfully calling this operation) and any error message.
    member portal_status : AWS::IoTSiteWise::PortalStatus, "portalStatus", required: true

    define_shape_methods
  end

  class DeleteProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the project.
    member project_id : ::String, "projectId", ignore_serialize: true, required: true, http: {location: :label, wire: "projectId"}

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Request structure for DeleteTask operation.
  class DeleteTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The name of the task to delete.
    member task_name : ::String, "taskName", ignore_serialize: true, required: true, http: {location: :label, wire: "taskName"}

    define_shape_methods
  end

  # Response structure for DeleteTask operation.
  class DeleteTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current lifecycle status of the task.
    member status : AWS::IoTSiteWise::ResourceStatus, "status", required: true

    define_shape_methods
  end

  class DeleteTimeSeriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The alias that identifies the time series.
    member alias_ : ::String, "alias", ignore_serialize: true, http: {location: :query, wire: "alias"}

    # The ID of the asset in which the asset property was created. This can
    # be either the actual ID in UUID format, or else `externalId:` followed
    # by the external ID, if it has one. For more information, see
    # [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_id : ::String, "assetId", ignore_serialize: true, http: {location: :query, wire: "assetId"}

    # The ID of the asset property. This can be either the actual ID in UUID
    # format, or else `externalId:` followed by the external ID, if it has
    # one. For more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member property_id : ::String, "propertyId", ignore_serialize: true, http: {location: :query, wire: "propertyId"}

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, http: {location: :query, wire: "workspaceName"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteWorkspaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace to delete.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # A unique, case-sensitive identifier that you provide to ensure that
    # the request is idempotent. If you retry a request that completed
    # successfully using the same client token, the retry succeeds without
    # performing any further actions.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteWorkspaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the workspace after the deletion request, which is
    # `DELETING` when the operation returns.
    member workspace_status : AWS::IoTSiteWise::WorkspaceStatus, "workspaceStatus", required: true

    define_shape_methods
  end

  class DescribeAccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the access policy.
    member access_policy_id : ::String, "accessPolicyId", ignore_serialize: true, required: true, http: {location: :label, wire: "accessPolicyId"}

    define_shape_methods
  end

  class DescribeAccessPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the access policy.
    member access_policy_id : ::String, "accessPolicyId", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the access policy, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:access-policy/${AccessPolicyId}`
    member access_policy_arn : ::String, "accessPolicyArn", required: true

    # **Required.**
    # The identity (IAM Identity Center user, IAM Identity Center group, or
    # IAM user) to which this access policy applies.
    member access_policy_identity : AWS::IoTSiteWise::Identity, "accessPolicyIdentity", required: true

    # **Required.**
    # The IoT SiteWise Monitor resource (portal or project) to which this
    # access policy provides access.
    member access_policy_resource : AWS::IoTSiteWise::Resource, "accessPolicyResource", required: true

    # **Required.**
    # The access policy permission. Note that a project `ADMINISTRATOR` is
    # also known as a project owner.
    member access_policy_permission : (AWS::IoTSiteWise::Permission | ::String), "accessPolicyPermission", converter: AWS::IoTSiteWise::Converters::Permission, required: true

    # **Required.**
    # The date the access policy was created, in Unix epoch time.
    member access_policy_creation_date : ::Time, "accessPolicyCreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date the access policy was last updated, in Unix epoch time.
    member access_policy_last_update_date : ::Time, "accessPolicyLastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class DescribeActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the action.
    member action_id : ::String, "actionId", ignore_serialize: true, required: true, http: {location: :label, wire: "actionId"}

    define_shape_methods
  end

  class DescribeActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the action.
    member action_id : ::String, "actionId", required: true

    # **Required.**
    # The resource the action will be taken on.
    member target_resource : AWS::IoTSiteWise::TargetResource, "targetResource", required: true

    # **Required.**
    # The ID of the action definition.
    member action_definition_id : ::String, "actionDefinitionId", required: true

    # **Required.**
    # The JSON payload of the action.
    member action_payload : AWS::IoTSiteWise::ActionPayload, "actionPayload", required: true

    # **Required.**
    # The time the action was executed.
    member execution_time : ::Time, "executionTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The detailed resource this action resolves to.
    member resolve_to : AWS::IoTSiteWise::ResolveTo, "resolveTo"

    define_shape_methods
  end

  class DescribeApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the workspace to associate with the underlying Application
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # ID of the Application
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DescribeApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the application
    member arn : ::String, "arn", required: true

    # **Required.**
    # Timestamp when the application was created
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # DNS subdomain for the application
    member dns_subdomain : ::String, "dnsSubdomain", required: true

    # **Required.**
    # Unique identifier of the application
    member id : ::String, "id", required: true

    # **Required.**
    # Identity Center Application ARN associated with this application
    member idc_application_arn : ::String, "idcApplicationArn", required: true

    # **Required.**
    # Name of the application
    member name : ::String, "name", required: true

    # **Required.**
    # Current status of the application
    member status : (AWS::IoTSiteWise::ApplicationStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::ApplicationStatus, required: true

    # **Required.**
    # Timestamp when the application was last updated
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Name of the workspace this application belongs to
    member workspace_name : ::String, "workspaceName", required: true

    # Description of the application
    member description : ::String, "description"

    define_shape_methods
  end

  class DescribeAssetCompositeModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset. This can be either the actual ID in UUID format,
    # or else `externalId:` followed by the external ID, if it has one. For
    # more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # **Required.**
    # The ID of a composite model on this asset. This can be either the
    # actual ID in UUID format, or else `externalId:` followed by the
    # external ID, if it has one. For more information, see [Referencing
    # objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_composite_model_id : ::String, "assetCompositeModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetCompositeModelId"}

    define_shape_methods
  end

  class DescribeAssetCompositeModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asset, in UUID format. This ID uniquely identifies the
    # asset within IoT SiteWise and can be used with other IoT SiteWise
    # APIs.
    member asset_id : ::String, "assetId", required: true

    # **Required.**
    # The ID of a composite model on this asset.
    member asset_composite_model_id : ::String, "assetCompositeModelId", required: true

    # **Required.**
    # The path to the composite model listing the parent composite models.
    member asset_composite_model_path : ::Array(AWS::IoTSiteWise::AssetCompositeModelPathSegment), "assetCompositeModelPath", required: true

    # **Required.**
    # The unique, friendly name for the composite model.
    member asset_composite_model_name : ::String, "assetCompositeModelName", required: true

    # **Required.**
    # A description for the composite model.
    member asset_composite_model_description : ::String, "assetCompositeModelDescription", required: true

    # **Required.**
    # The composite model type. Valid values are `AWS/ALARM`, `CUSTOM`, or
    # `AWS/L4E_ANOMALY`.
    member asset_composite_model_type : ::String, "assetCompositeModelType", required: true

    # **Required.**
    # The property definitions of the composite model that was used to
    # create the asset.
    member asset_composite_model_properties : ::Array(AWS::IoTSiteWise::AssetProperty), "assetCompositeModelProperties", required: true

    # **Required.**
    # The list of composite model summaries.
    member asset_composite_model_summaries : ::Array(AWS::IoTSiteWise::AssetCompositeModelSummary), "assetCompositeModelSummaries", required: true

    # An external ID to assign to the asset model.
    #
    # If the composite model is a component-based composite model, or one
    # nested inside a component model, you can only set the external ID
    # using `UpdateAssetModelCompositeModel` and specifying the derived ID
    # of the model or property from the created model it's a part of.
    member asset_composite_model_external_id : ::String, "assetCompositeModelExternalId"

    # The available actions for a composite model on this asset.
    member action_definitions : ::Array(AWS::IoTSiteWise::ActionDefinition), "actionDefinitions"

    define_shape_methods
  end

  class DescribeAssetModelCompositeModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset model. This can be either the actual ID in UUID
    # format, or else `externalId:` followed by the external ID, if it has
    # one. For more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_model_id : ::String, "assetModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetModelId"}

    # **Required.**
    # The ID of a composite model on this asset model. This can be either
    # the actual ID in UUID format, or else `externalId:` followed by the
    # external ID, if it has one. For more information, see [Referencing
    # objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_model_composite_model_id : ::String, "assetModelCompositeModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetModelCompositeModelId"}

    # The version alias that specifies the latest or active version of the
    # asset model. The details are returned in the response. The default
    # value is `LATEST`. See [Asset model
    # versions](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/model-active-version.html)
    # in the *IoT SiteWise User Guide*.
    member asset_model_version : ::String, "assetModelVersion", ignore_serialize: true, http: {location: :query, wire: "assetModelVersion"}

    define_shape_methods
  end

  class DescribeAssetModelCompositeModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asset model, in UUID format.
    member asset_model_id : ::String, "assetModelId", required: true

    # **Required.**
    # The ID of a composite model on this asset model.
    member asset_model_composite_model_id : ::String, "assetModelCompositeModelId", required: true

    # **Required.**
    # The path to the composite model listing the parent composite models.
    member asset_model_composite_model_path : ::Array(AWS::IoTSiteWise::AssetModelCompositeModelPathSegment), "assetModelCompositeModelPath", required: true

    # **Required.**
    # The unique, friendly name for the composite model.
    member asset_model_composite_model_name : ::String, "assetModelCompositeModelName", required: true

    # **Required.**
    # The description for the composite model.
    member asset_model_composite_model_description : ::String, "assetModelCompositeModelDescription", required: true

    # **Required.**
    # The composite model type. Valid values are `AWS/ALARM`, `CUSTOM`, or
    # `AWS/L4E_ANOMALY`.
    member asset_model_composite_model_type : ::String, "assetModelCompositeModelType", required: true

    # **Required.**
    # The property definitions of the composite model.
    member asset_model_composite_model_properties : ::Array(AWS::IoTSiteWise::AssetModelProperty), "assetModelCompositeModelProperties", required: true

    # **Required.**
    # The list of composite model summaries for the composite model.
    member asset_model_composite_model_summaries : ::Array(AWS::IoTSiteWise::AssetModelCompositeModelSummary), "assetModelCompositeModelSummaries", required: true

    # The external ID of a composite model on this asset model.
    member asset_model_composite_model_external_id : ::String, "assetModelCompositeModelExternalId"

    # Metadata for the composition relationship established by using
    # `composedAssetModelId` in
    # [`CreateAssetModelCompositeModel`](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CreateAssetModelCompositeModel.html).
    # For instance, an array detailing the path of the composition
    # relationship for this composite model.
    member composition_details : AWS::IoTSiteWise::CompositionDetails, "compositionDetails"

    # The available actions for a composite model on this asset model.
    member action_definitions : ::Array(AWS::IoTSiteWise::ActionDefinition), "actionDefinitions"

    define_shape_methods
  end

  class DescribeAssetModelInterfaceRelationshipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset model. This can be either the actual ID in UUID
    # format, or else externalId: followed by the external ID.
    member asset_model_id : ::String, "assetModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetModelId"}

    # **Required.**
    # The ID of the interface asset model. This can be either the actual ID
    # in UUID format, or else externalId: followed by the external ID.
    member interface_asset_model_id : ::String, "interfaceAssetModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "interfaceAssetModelId"}

    define_shape_methods
  end

  class DescribeAssetModelInterfaceRelationshipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asset model.
    member asset_model_id : ::String, "assetModelId", required: true

    # **Required.**
    # The ID of the interface asset model.
    member interface_asset_model_id : ::String, "interfaceAssetModelId", required: true

    # **Required.**
    # A list of property mappings between the interface asset model and the
    # asset model where the interface is applied.
    member property_mappings : ::Array(AWS::IoTSiteWise::PropertyMapping), "propertyMappings", required: true

    # **Required.**
    # A list of hierarchy mappings between the interface asset model and the
    # asset model where the interface is applied.
    member hierarchy_mappings : ::Array(AWS::IoTSiteWise::HierarchyMapping), "hierarchyMappings", required: true

    define_shape_methods
  end

  class DescribeAssetModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset model. This can be either the actual ID in UUID
    # format, or else `externalId:` followed by the external ID, if it has
    # one. For more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_model_id : ::String, "assetModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetModelId"}

    # Whether or not to exclude asset model properties from the response.
    member exclude_properties : ::Bool, "excludeProperties", ignore_serialize: true, http: {location: :query, wire: "excludeProperties"}

    # The version alias that specifies the latest or active version of the
    # asset model. The details are returned in the response. The default
    # value is `LATEST`. See [Asset model
    # versions](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/model-active-version.html)
    # in the *IoT SiteWise User Guide*.
    member asset_model_version : ::String, "assetModelVersion", ignore_serialize: true, http: {location: :query, wire: "assetModelVersion"}

    define_shape_methods
  end

  class DescribeAssetModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset model, in UUID format.
    member asset_model_id : ::String, "assetModelId", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the asset model, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:asset-model/${AssetModelId}`
    member asset_model_arn : ::String, "assetModelArn", required: true

    # **Required.**
    # The name of the asset model.
    member asset_model_name : ::String, "assetModelName", required: true

    # **Required.**
    # The asset model's description.
    member asset_model_description : ::String, "assetModelDescription", required: true

    # **Required.**
    # The list of asset properties for the asset model.
    #
    # This object doesn't include properties that you define in composite
    # models. You can find composite model properties in the
    # `assetModelCompositeModels` object.
    member asset_model_properties : ::Array(AWS::IoTSiteWise::AssetModelProperty), "assetModelProperties", required: true

    # **Required.**
    # A list of asset model hierarchies that each contain a
    # `childAssetModelId` and a `hierarchyId` (named `id`). A hierarchy
    # specifies allowed parent/child asset relationships for an asset model.
    member asset_model_hierarchies : ::Array(AWS::IoTSiteWise::AssetModelHierarchy), "assetModelHierarchies", required: true

    # **Required.**
    # The date the asset model was created, in Unix epoch time.
    member asset_model_creation_date : ::Time, "assetModelCreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date the asset model was last updated, in Unix epoch time.
    member asset_model_last_update_date : ::Time, "assetModelLastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the asset model, which contains a state and any
    # error message.
    member asset_model_status : AWS::IoTSiteWise::AssetModelStatus, "assetModelStatus", required: true

    # The external ID of the asset model, if any.
    member asset_model_external_id : ::String, "assetModelExternalId"

    # The type of asset model.
    #
    # - **ASSET_MODEL** – (default) An asset model that you can use to
    #   create assets. Can't be included as a component in another asset
    #   model.
    # - **COMPONENT_MODEL** – A reusable component that you can include in
    #   the composite models of other asset models. You can't create assets
    #   directly from this type of asset model.
    member asset_model_type : (AWS::IoTSiteWise::AssetModelType | ::String), "assetModelType", converter: AWS::IoTSiteWise::Converters::AssetModelType

    # The list of built-in composite models for the asset model, such as
    # those with those of type `AWS/ALARMS`.
    member asset_model_composite_models : ::Array(AWS::IoTSiteWise::AssetModelCompositeModel), "assetModelCompositeModels"

    # The list of the immediate child custom composite model summaries for
    # the asset model.
    member asset_model_composite_model_summaries : ::Array(AWS::IoTSiteWise::AssetModelCompositeModelSummary), "assetModelCompositeModelSummaries"

    # The version of the asset model. See [Asset model
    # versions](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/model-active-version.html)
    # in the *IoT SiteWise User Guide*.
    member asset_model_version : ::String, "assetModelVersion"

    # A list of interface details that describe the interfaces implemented
    # by this asset model, including interface asset model IDs and property
    # mappings.
    member interface_details : ::Array(AWS::IoTSiteWise::InterfaceRelationship), "interfaceDetails"

    # The entity tag (ETag) is a hash of the retrieved version of the asset
    # model. It's used to make concurrent updates safely to the resource.
    # See [Optimistic locking for asset model
    # writes](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/opt-locking-for-model.html)
    # in the *IoT SiteWise User Guide*.
    #
    # See [Optimistic locking for asset model
    # writes](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/opt-locking-for-model.html)
    # in the *IoT SiteWise User Guide*.
    member e_tag : ::String, "eTag", ignore_serialize: true, http: {location: :header, wire: "ETag"}

    define_shape_methods
  end

  class DescribeAssetPropertyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset. This can be either the actual ID in UUID format,
    # or else `externalId:` followed by the external ID, if it has one. For
    # more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # **Required.**
    # The ID of the asset property. This can be either the actual ID in UUID
    # format, or else `externalId:` followed by the external ID, if it has
    # one. For more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member property_id : ::String, "propertyId", ignore_serialize: true, required: true, http: {location: :label, wire: "propertyId"}

    define_shape_methods
  end

  class DescribeAssetPropertyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asset, in UUID format.
    member asset_id : ::String, "assetId", required: true

    # **Required.**
    # The name of the asset.
    member asset_name : ::String, "assetName", required: true

    # **Required.**
    # The ID of the asset model, in UUID format.
    member asset_model_id : ::String, "assetModelId", required: true

    # The external ID of the asset. For more information, see [Using
    # external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member asset_external_id : ::String, "assetExternalId"

    # The asset property's definition, alias, and notification state.
    #
    # This response includes this object for normal asset properties. If you
    # describe an asset property in a composite model, this response
    # includes the asset property information in `compositeModel`.
    member asset_property : AWS::IoTSiteWise::Property, "assetProperty"

    # The composite model that declares this asset property, if this asset
    # property exists in a composite model.
    member composite_model : AWS::IoTSiteWise::CompositeModelProperty, "compositeModel"

    define_shape_methods
  end

  class DescribeAssetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset. This can be either the actual ID in UUID format,
    # or else `externalId:` followed by the external ID, if it has one. For
    # more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # Whether or not to exclude asset properties from the response.
    member exclude_properties : ::Bool, "excludeProperties", ignore_serialize: true, http: {location: :query, wire: "excludeProperties"}

    define_shape_methods
  end

  class DescribeAssetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asset, in UUID format.
    member asset_id : ::String, "assetId", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the asset, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:asset/${AssetId}`
    member asset_arn : ::String, "assetArn", required: true

    # **Required.**
    # The name of the asset.
    member asset_name : ::String, "assetName", required: true

    # **Required.**
    # The ID of the asset model that was used to create the asset.
    member asset_model_id : ::String, "assetModelId", required: true

    # **Required.**
    # The list of asset properties for the asset.
    #
    # This object doesn't include properties that you define in composite
    # models. You can find composite model properties in the
    # `assetCompositeModels` object.
    member asset_properties : ::Array(AWS::IoTSiteWise::AssetProperty), "assetProperties", required: true

    # **Required.**
    # A list of asset hierarchies that each contain a `hierarchyId`. A
    # hierarchy specifies allowed parent/child asset relationships.
    member asset_hierarchies : ::Array(AWS::IoTSiteWise::AssetHierarchy), "assetHierarchies", required: true

    # **Required.**
    # The date the asset was created, in Unix epoch time.
    member asset_creation_date : ::Time, "assetCreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date the asset was last updated, in Unix epoch time.
    member asset_last_update_date : ::Time, "assetLastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the asset, which contains a state and any error
    # message.
    member asset_status : AWS::IoTSiteWise::AssetStatus, "assetStatus", required: true

    # The external ID of the asset, if any.
    member asset_external_id : ::String, "assetExternalId"

    # The composite models for the asset.
    member asset_composite_models : ::Array(AWS::IoTSiteWise::AssetCompositeModel), "assetCompositeModels"

    # A description for the asset.
    member asset_description : ::String, "assetDescription"

    # The list of the immediate child custom composite model summaries for
    # the asset.
    member asset_composite_model_summaries : ::Array(AWS::IoTSiteWise::AssetCompositeModelSummary), "assetCompositeModelSummaries"

    define_shape_methods
  end

  class DescribeBulkImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the job.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, http: {location: :query, wire: "workspaceName"}

    define_shape_methods
  end

  class DescribeBulkImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The unique name that helps identify the job request.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # The status of the bulk import job can be one of following values:
    #
    # - `PENDING` – IoT SiteWise is waiting for the current bulk import
    #   job to finish.
    # - `CANCELLED` – The bulk import job has been canceled.
    # - `RUNNING` – IoT SiteWise is processing your request to import your
    #   data from Amazon S3.
    # - `COMPLETED` – IoT SiteWise successfully completed your request to
    #   import data from Amazon S3.
    # - `FAILED` – IoT SiteWise couldn't process your request to import
    #   data from Amazon S3. You can use logs saved in the specified error
    #   report location in Amazon S3 to troubleshoot issues.
    # - `COMPLETED_WITH_FAILURES` – IoT SiteWise completed your request to
    #   import data from Amazon S3 with errors. You can use logs saved in
    #   the specified error report location in Amazon S3 to troubleshoot
    #   issues.
    member job_status : (AWS::IoTSiteWise::JobStatus | ::String), "jobStatus", converter: AWS::IoTSiteWise::Converters::JobStatus, required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the IAM role that allows IoT SiteWise to read Amazon S3 data.
    member job_role_arn : ::String, "jobRoleArn", required: true

    # **Required.**
    # The files in the specified Amazon S3 bucket that contain your data.
    # You can specify up to 100 files for each bulk import job. Each file
    # supports the following size limits:
    #
    # - Parquet files – Up to 256 MiB.
    # - Other file formats – Up to 5 GiB.
    member files : ::Array(AWS::IoTSiteWise::File), "files", required: true

    # **Required.**
    # The Amazon S3 destination where errors associated with the job
    # creation request are saved.
    member error_report_location : AWS::IoTSiteWise::ErrorReportLocation, "errorReportLocation", required: true

    # **Required.**
    # The date the job was created, in Unix epoch TIME.
    member job_creation_date : ::Time, "jobCreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date the job was last updated, in Unix epoch time.
    member job_last_update_date : ::Time, "jobLastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Contains the configuration information of a job, such as the file
    # format used to save data in Amazon S3.
    member job_configuration : AWS::IoTSiteWise::JobConfiguration, "jobConfiguration"

    # If set to true, ingest new data into IoT SiteWise storage.
    # Measurements with notifications, metrics and transforms are computed.
    # If set to false, historical data is ingested into IoT SiteWise as is.
    member adaptive_ingestion : ::Bool, "adaptiveIngestion"

    # If set to true, your data files is deleted from S3, after ingestion
    # into IoT SiteWise storage.
    member delete_files_after_import : ::Bool, "deleteFilesAfterImport"

    # The ID of the dataset.
    member dataset_id : ::String, "datasetId"

    # The name of the workspace.
    member workspace_name : ::String, "workspaceName"

    define_shape_methods
  end

  class DescribeComputationModelExecutionSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the computation model.
    member computation_model_id : ::String, "computationModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "computationModelId"}

    # The type of the resolved resource.
    member resolve_to_resource_type : (AWS::IoTSiteWise::ResolveToResourceType | ::String), "resolveToResourceType", converter: AWS::IoTSiteWise::Converters::ResolveToResourceType, ignore_serialize: true, http: {location: :query, wire: "resolveToResourceType"}

    # The ID of the resolved resource.
    member resolve_to_resource_id : ::String, "resolveToResourceId", ignore_serialize: true, http: {location: :query, wire: "resolveToResourceId"}

    define_shape_methods
  end

  class DescribeComputationModelExecutionSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the computation model.
    member computation_model_id : ::String, "computationModelId", required: true

    # **Required.**
    # Contains the execution summary of the computation model.
    member computation_model_execution_summary : ::Hash(::String, ::String), "computationModelExecutionSummary", required: true

    # The detailed resource this execution summary resolves to.
    member resolve_to : AWS::IoTSiteWise::ResolveTo, "resolveTo"

    define_shape_methods
  end

  class DescribeComputationModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the computation model.
    member computation_model_id : ::String, "computationModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "computationModelId"}

    # The version of the computation model.
    member computation_model_version : ::String, "computationModelVersion", ignore_serialize: true, http: {location: :query, wire: "computationModelVersion"}

    define_shape_methods
  end

  class DescribeComputationModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the computation model.
    member computation_model_id : ::String, "computationModelId", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the computation model, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:computation-model/${ComputationModelId}`
    member computation_model_arn : ::String, "computationModelArn", required: true

    # **Required.**
    # The name of the computation model.
    member computation_model_name : ::String, "computationModelName", required: true

    # **Required.**
    # The configuration for the computation model.
    member computation_model_configuration : AWS::IoTSiteWise::ComputationModelConfiguration, "computationModelConfiguration", required: true

    # **Required.**
    # The data binding for the computation model. Key is a variable name
    # defined in configuration. Value is a
    # `ComputationModelDataBindingValue` referenced by the variable.
    member computation_model_data_binding : ::Hash(::String, AWS::IoTSiteWise::ComputationModelDataBindingValue), "computationModelDataBinding", required: true

    # **Required.**
    # The model creation date, in Unix epoch time.
    member computation_model_creation_date : ::Time, "computationModelCreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date the model was last updated, in Unix epoch time.
    member computation_model_last_update_date : ::Time, "computationModelLastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the asset model, which contains a state and an
    # error message if any.
    member computation_model_status : AWS::IoTSiteWise::ComputationModelStatus, "computationModelStatus", required: true

    # **Required.**
    # The version of the computation model.
    member computation_model_version : ::String, "computationModelVersion", required: true

    # **Required.**
    # The available actions for this computation model.
    member action_definitions : ::Array(AWS::IoTSiteWise::ActionDefinition), "actionDefinitions", required: true

    # The description of the computation model.
    member computation_model_description : ::String, "computationModelDescription"

    define_shape_methods
  end

  class DescribeDashboardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the dashboard.
    member dashboard_id : ::String, "dashboardId", ignore_serialize: true, required: true, http: {location: :label, wire: "dashboardId"}

    define_shape_methods
  end

  class DescribeDashboardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the dashboard.
    member dashboard_id : ::String, "dashboardId", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the dashboard, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:dashboard/${DashboardId}`
    member dashboard_arn : ::String, "dashboardArn", required: true

    # **Required.**
    # The name of the dashboard.
    member dashboard_name : ::String, "dashboardName", required: true

    # **Required.**
    # The ID of the project that the dashboard is in.
    member project_id : ::String, "projectId", required: true

    # **Required.**
    # The dashboard's definition JSON literal. For detailed information, see
    # [Creating dashboards
    # (CLI)](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/create-dashboards-using-aws-cli.html)
    # in the *IoT SiteWise User Guide*.
    member dashboard_definition : ::String, "dashboardDefinition", required: true

    # **Required.**
    # The date the dashboard was created, in Unix epoch time.
    member dashboard_creation_date : ::Time, "dashboardCreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date the dashboard was last updated, in Unix epoch time.
    member dashboard_last_update_date : ::Time, "dashboardLastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The dashboard's description.
    member dashboard_description : ::String, "dashboardDescription"

    define_shape_methods
  end

  # Request to describe a dataset export job.
  class DescribeDatasetExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace that contains the dataset export job.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The unique identifier for the dataset export job.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  # Response for describe dataset export job request.
  class DescribeDatasetExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the dataset export job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The name of the workspace that contains the dataset export job.
    member workspace_name : ::String, "workspaceName", required: true

    # **Required.**
    # The current status of the dataset export job.
    member status : (AWS::IoTSiteWise::DatasetExportJobStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::DatasetExportJobStatus, required: true

    # **Required.**
    # The timestamp when the job started processing.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The S3 URI where output clips are written.
    member destination_s3_uri : ::String, "destinationS3Uri", required: true

    # **Required.**
    # The location where the error report will be written on failure.
    member error_report_location : AWS::IoTSiteWise::ExportErrorReportLocation, "errorReportLocation", required: true

    # **Required.**
    # The processing input that was provided in the CreateDatasetExportJob
    # request.
    member input : AWS::IoTSiteWise::ProcessingInput::Type, "input", converter: AWS::IoTSiteWise::ProcessingInput, required: true

    # The name of the dataset export job.
    member job_name : ::String, "jobName"

    # The timestamp when the job completed, or null if the job is still
    # running.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the dataset.
    member dataset_id : ::String, "datasetId", ignore_serialize: true, required: true, http: {location: :label, wire: "datasetId"}

    # The name of the workspace that contains the dataset.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, http: {location: :query, wire: "workspaceName"}

    # The version of the dataset.
    member dataset_version : ::String, "datasetVersion", ignore_serialize: true, http: {location: :query, wire: "datasetVersion"}

    define_shape_methods
  end

  class DescribeDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the dataset.
    member dataset_id : ::String, "datasetId", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # of the dataset. The format is
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:dataset/${DatasetId}`.
    member dataset_arn : ::String, "datasetArn", required: true

    # **Required.**
    # The name of the dataset.
    member dataset_name : ::String, "datasetName", required: true

    # **Required.**
    # A description about the dataset, and its functionality.
    member dataset_description : ::String, "datasetDescription", required: true

    # **Required.**
    # The data source for the dataset.
    member dataset_source : AWS::IoTSiteWise::DatasetSource, "datasetSource", required: true

    # **Required.**
    # The status of the dataset. This contains the state and any error
    # messages. State is `CREATING` after a successfull call to this API,
    # and any associated error message. The state is `ACTIVE` when ready to
    # use.
    member dataset_status : AWS::IoTSiteWise::DatasetStatus, "datasetStatus", required: true

    # **Required.**
    # The dataset creation date, in Unix epoch time.
    member dataset_creation_date : ::Time, "datasetCreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date the dataset was last updated, in Unix epoch time.
    member dataset_last_update_date : ::Time, "datasetLastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The type of dataset: a session dataset, a curated dataset, or a
    # connection to an external datasource.
    member dataset_type : (AWS::IoTSiteWise::DatasetTypeEnum | ::String), "datasetType", converter: AWS::IoTSiteWise::Converters::DatasetTypeEnum

    # The configuration for the dataset.
    member dataset_config : AWS::IoTSiteWise::DatasetConfig, "datasetConfig"

    # The name of the workspace that contains the dataset.
    member workspace_name : ::String, "workspaceName"

    # The metadata for the dataset.
    member metadata : ::Hash(::String, ::String), "metadata"

    # The version of the dataset.
    member dataset_version : ::String, "datasetVersion"

    # The enrichment status of the dataset.
    member enrichment_status : AWS::IoTSiteWise::DatasetEnrichment, "enrichmentStatus"

    define_shape_methods
  end

  class DescribeDefaultEncryptionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DescribeDefaultEncryptionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of encryption used for the encryption configuration.
    member encryption_type : (AWS::IoTSiteWise::EncryptionType | ::String), "encryptionType", converter: AWS::IoTSiteWise::Converters::EncryptionType, required: true

    # **Required.**
    # The status of the account configuration. This contains the
    # `ConfigurationState`. If there's an error, it also contains the
    # `ErrorDetails`.
    member configuration_status : AWS::IoTSiteWise::ConfigurationStatus, "configurationStatus", required: true

    # The key ARN of the customer managed key used for KMS encryption if you
    # use `KMS_BASED_ENCRYPTION`.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  class DescribeEnrichmentJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the IoT SiteWise workspace containing the enrichment job.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The unique identifier of the enrichment job to retrieve. This is the
    # jobId returned by CreateEnrichmentJob.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  class DescribeEnrichmentJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the enrichment job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # Current status of the enrichment job. Possible values:
    #
    # - PENDING: Job is waiting to start processing
    # - RUNNING: Job is actively processing video data
    # - COMPLETED: Job finished successfully; embeddings available in IoT
    #   SiteWise
    # - FAILED: Job encountered an error; see failureMessage for details
    # - TIMED_OUT: Job exceeded maximum processing time limit
    # - CANCELLED: Job was cancelled by user request
    member status : (AWS::IoTSiteWise::EnrichmentJobStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::EnrichmentJobStatus, required: true

    # **Required.**
    # The name of the IoT SiteWise workspace containing the job.
    member workspace_name : ::String, "workspaceName", required: true

    # **Required.**
    # The type of enrichment job, derived from the job configuration.
    # Currently EVENT_DETECTION is the only supported type.
    member job_type : (AWS::IoTSiteWise::JobType | ::String), "jobType", converter: AWS::IoTSiteWise::Converters::JobType, required: true

    # **Required.**
    # The complete job configuration as originally submitted, including the
    # analysis type and parameters. For event detection jobs, this includes
    # the dataset ID, time series identifier, and trim settings defining the
    # analysis time range.
    member job_configuration : AWS::IoTSiteWise::EnrichmentJobConfiguration::Type, "jobConfiguration", converter: AWS::IoTSiteWise::EnrichmentJobConfiguration, required: true

    # **Required.**
    # Timestamp when the enrichment job was created in ISO 8601 format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Timestamp when the job status was last updated in ISO 8601 format.
    # Useful for tracking recent activity.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Timestamp when the job completed successfully in ISO 8601 format. Only
    # present if status is COMPLETED.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::EpochSecondsConverter

    # Timestamp when the job was cancelled in ISO 8601 format. Only present
    # if status is CANCELLED.
    member cancelled_at : ::Time, "cancelledAt", converter: AWS::JSON::EpochSecondsConverter

    # Human-readable error message explaining why the job failed. Only
    # present if status is FAILED. Use this information to diagnose
    # configuration issues, permission problems, or data processing errors.
    member failure_message : ::String, "failureMessage"

    define_shape_methods
  end

  class DescribeExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the execution.
    member execution_id : ::String, "executionId", ignore_serialize: true, required: true, http: {location: :label, wire: "executionId"}

    define_shape_methods
  end

  class DescribeExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the execution.
    member execution_id : ::String, "executionId", required: true

    # **Required.**
    member target_resource : AWS::IoTSiteWise::TargetResource, "targetResource", required: true

    # **Required.**
    # The version of the target resource.
    member target_resource_version : ::String, "targetResourceVersion", required: true

    # **Required.**
    # The time the process started.
    member execution_start_time : ::Time, "executionStartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the execution process.
    member execution_status : AWS::IoTSiteWise::ExecutionStatus, "executionStatus", required: true

    # The type of action exectued.
    member action_type : ::String, "actionType"

    # The detailed resource this execution resolves to.
    member resolve_to : AWS::IoTSiteWise::ResolveTo, "resolveTo"

    # The time the process ended.
    member execution_end_time : ::Time, "executionEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The result of the execution.
    member execution_result : ::Hash(::String, ::String), "executionResult"

    # Provides detailed information about the execution of your anomaly
    # detection models. This includes model metrics and training timestamps
    # for both training and inference actions.
    #
    # - The training action (Amazon Web
    #   Services/ANOMALY_DETECTION_TRAINING), includes performance metrics
    #   that help you compare different versions of your anomaly detection
    #   models. These metrics provide insights into the model's performance
    #   during the training process.
    # - The inference action (Amazon Web
    #   Services/ANOMALY_DETECTION_INFERENCE), includes information about
    #   the results of executing your anomaly detection models. This helps
    #   you understand the output of your models and assess their
    #   performance.
    member execution_details : ::Hash(::String, ::String), "executionDetails"

    # Entity version used for the execution.
    member execution_entity_version : ::String, "executionEntityVersion"

    define_shape_methods
  end

  class DescribeGatewayCapabilityConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the gateway that defines the capability configuration.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The namespace of the capability configuration. For example, if you
    # configure OPC UA sources for an MQTT-enabled gateway, your OPC-UA
    # capability configuration has the namespace
    # `iotsitewise:opcuacollector:3`.
    member capability_namespace : ::String, "capabilityNamespace", ignore_serialize: true, required: true, http: {location: :label, wire: "capabilityNamespace"}

    define_shape_methods
  end

  class DescribeGatewayCapabilityConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the gateway that defines the capability configuration.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The namespace of the gateway capability.
    member capability_namespace : ::String, "capabilityNamespace", required: true

    # **Required.**
    # The JSON document that defines the gateway capability's configuration.
    # For more information, see [Configuring data sources
    # (CLI)](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/configure-sources.html#configure-source-cli)
    # in the *IoT SiteWise User Guide*.
    member capability_configuration : ::String, "capabilityConfiguration", required: true

    # **Required.**
    # The synchronization status of the gateway capability configuration.
    # The sync status can be one of the following:
    #
    # - `IN_SYNC` - The gateway is running with the latest configuration.
    # - `OUT_OF_SYNC` - The gateway hasn't received the latest
    #   configuration.
    # - `SYNC_FAILED` - The gateway rejected the latest configuration.
    # - `UNKNOWN` - The gateway hasn't reported its sync status.
    # - `NOT_APPLICABLE` - The gateway doesn't support this capability. This
    #   is most common when integrating partner data sources, because the
    #   data integration is handled externally by the partner.
    member capability_sync_status : (AWS::IoTSiteWise::CapabilitySyncStatus | ::String), "capabilitySyncStatus", converter: AWS::IoTSiteWise::Converters::CapabilitySyncStatus, required: true

    define_shape_methods
  end

  class DescribeGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the gateway device.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    define_shape_methods
  end

  class DescribeGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the gateway device.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The name of the gateway.
    member gateway_name : ::String, "gatewayName", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the gateway, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:gateway/${GatewayId}`
    member gateway_arn : ::String, "gatewayArn", required: true

    # **Required.**
    # A list of gateway capability summaries that each contain a namespace
    # and status. Each gateway capability defines data sources for the
    # gateway. To retrieve a capability configuration's definition, use
    # [DescribeGatewayCapabilityConfiguration](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_DescribeGatewayCapabilityConfiguration.html).
    member gateway_capability_summaries : ::Array(AWS::IoTSiteWise::GatewayCapabilitySummary), "gatewayCapabilitySummaries", required: true

    # **Required.**
    # The date the gateway was created, in Unix epoch time.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date the gateway was last updated, in Unix epoch time.
    member last_update_date : ::Time, "lastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The gateway's platform.
    member gateway_platform : AWS::IoTSiteWise::GatewayPlatform, "gatewayPlatform"

    # The version of the gateway. A value of `3` indicates an MQTT-enabled,
    # V3 gateway, while `2` indicates a Classic streams, V2 gateway.
    member gateway_version : ::String, "gatewayVersion"

    define_shape_methods
  end

  class DescribeLoggingOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, http: {location: :query, wire: "workspaceName"}

    define_shape_methods
  end

  class DescribeLoggingOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current logging options.
    member logging_options : AWS::IoTSiteWise::LoggingOptions, "loggingOptions", required: true

    define_shape_methods
  end

  # Request structure for DescribePipelineExecution operation.
  class DescribePipelineExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The name of the pipeline.
    member pipeline_name : ::String, "pipelineName", ignore_serialize: true, required: true, http: {location: :label, wire: "pipelineName"}

    # **Required.**
    # The unique identifier of the pipeline execution.
    member pipeline_execution_id : ::String, "pipelineExecutionId", ignore_serialize: true, required: true, http: {location: :label, wire: "pipelineExecutionId"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of compute nodes to return per request. This is an
    # upper bound; the actual number of results may be less. Default: 50.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # Response structure for DescribePipelineExecution operation.
  class DescribePipelineExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the pipeline execution.
    member pipeline_execution_id : ::String, "pipelineExecutionId", required: true

    # **Required.**
    # The name of the pipeline.
    member pipeline_name : ::String, "pipelineName", required: true

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", required: true

    # **Required.**
    # The pipeline version this execution ran against.
    member pipeline_version : ::String, "pipelineVersion", required: true

    # **Required.**
    # The current execution status of the pipeline.
    member status : AWS::IoTSiteWise::PipelineExecutionStatus, "status", required: true

    # **Required.**
    # The environment variables provided as input for the pipeline
    # execution.
    member request_environment_variables : AWS::IoTSiteWise::ExecutionEnvironmentVariables, "requestEnvironmentVariables", required: true

    # **Required.**
    # A list of compute node execution details within this pipeline
    # execution.
    member compute_node_execution_details : ::Array(AWS::IoTSiteWise::ComputeNodeExecutionDetails), "computeNodeExecutionDetails", required: true

    # The time the pipeline execution started, in Unix epoch time.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the pipeline execution completed, in Unix epoch time.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The mount overrides provided as input for the pipeline execution.
    # Present when mount overrides were supplied at execution time.
    member request_mount_overrides : AWS::IoTSiteWise::MountOverrides, "requestMountOverrides"

    # Scheduling priority for the execution. When not specified, defaults to
    # lowest priority.
    member execution_priority : ::Int32, "executionPriority"

    # The effective artifacts persistence configuration captured when this
    # execution was started. This value is unaffected by subsequent updates
    # to the pipeline.
    member artifacts_persistence_configuration : AWS::IoTSiteWise::ArtifactsPersistenceConfiguration, "artifactsPersistenceConfiguration"

    # The current status of the pipeline execution's retained artifacts. Use
    # this value to monitor deletion after calling
    # DeletePipelineExecutionArtifacts. This field is absent for executions
    # that do not participate in retained-artifact lifecycle management.
    member artifacts_persistence_status : (AWS::IoTSiteWise::ArtifactsPersistenceStatus | ::String), "artifactsPersistenceStatus", converter: AWS::IoTSiteWise::Converters::ArtifactsPersistenceStatus

    # The timestamp when the pipeline execution's retained artifacts expire.
    # This field is present after an expiration time has been assigned to
    # the execution.
    member artifacts_persistence_expires_at : ::Time, "artifactsPersistenceExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pipeline_execution_id="
      @pipeline_execution_id.inspect(io)
      io << ", pipeline_name="
      @pipeline_name.inspect(io)
      io << ", workspace_name="
      @workspace_name.inspect(io)
      io << ", pipeline_version="
      @pipeline_version.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", request_environment_variables="
      io << "[REDACTED]"
      io << ", compute_node_execution_details="
      io << "[REDACTED]"
      io << ", start_time="
      @start_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", request_mount_overrides="
      @request_mount_overrides.inspect(io)
      io << ", execution_priority="
      @execution_priority.inspect(io)
      io << ", artifacts_persistence_configuration="
      @artifacts_persistence_configuration.inspect(io)
      io << ", artifacts_persistence_status="
      @artifacts_persistence_status.inspect(io)
      io << ", artifacts_persistence_expires_at="
      @artifacts_persistence_expires_at.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Request structure for DescribePipeline operation.
  class DescribePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The name of the pipeline.
    member pipeline_name : ::String, "pipelineName", ignore_serialize: true, required: true, http: {location: :label, wire: "pipelineName"}

    # The version number of the pipeline to retrieve. If not specified,
    # returns the latest version.
    member pipeline_version : ::String, "pipelineVersion", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  # Response structure for DescribePipeline operation.
  class DescribePipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique name of the pipeline within the workspace.
    member pipeline_name : ::String, "pipelineName", required: true

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", required: true

    # **Required.**
    # The ARN of the pipeline.
    member pipeline_arn : ::String, "pipelineArn", required: true

    # **Required.**
    # The version of the pipeline.
    member version : ::String, "version", required: true

    # **Required.**
    # The list of compute nodes that form the pipeline DAG.
    member computations : ::Array(AWS::IoTSiteWise::ComputeNode), "computations", required: true

    # **Required.**
    # The current lifecycle status of the pipeline.
    member status : AWS::IoTSiteWise::ResourceStatus, "status", required: true

    # **Required.**
    # The time the pipeline was created, in Unix epoch time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the pipeline was last updated, in Unix epoch time.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the pipeline.
    member description : ::String, "description"

    # The environment variables shared across all compute nodes in the
    # pipeline.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # The configured retention period for artifacts from failed executions.
    # This field is omitted if the configuration was not set on the
    # pipeline.
    member artifacts_persistence_configuration : AWS::IoTSiteWise::ArtifactsPersistenceConfiguration, "artifactsPersistenceConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pipeline_name="
      @pipeline_name.inspect(io)
      io << ", workspace_name="
      @workspace_name.inspect(io)
      io << ", pipeline_arn="
      @pipeline_arn.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", computations="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ", artifacts_persistence_configuration="
      @artifacts_persistence_configuration.inspect(io)
      io << ">"
    end
  end

  class DescribePortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the portal.
    member portal_id : ::String, "portalId", ignore_serialize: true, required: true, http: {location: :label, wire: "portalId"}

    define_shape_methods
  end

  class DescribePortalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the portal.
    member portal_id : ::String, "portalId", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the portal, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:portal/${PortalId}`
    member portal_arn : ::String, "portalArn", required: true

    # **Required.**
    # The name of the portal.
    member portal_name : ::String, "portalName", required: true

    # **Required.**
    # The IAM Identity Center application generated client ID (used with IAM
    # Identity Center API operations). IoT SiteWise includes
    # `portalClientId` for only portals that use IAM Identity Center to
    # authenticate users.
    member portal_client_id : ::String, "portalClientId", required: true

    # **Required.**
    # The URL for the IoT SiteWise Monitor portal. You can use this URL to
    # access portals that use IAM Identity Center for authentication. For
    # portals that use IAM for authentication, you must use the IoT SiteWise
    # console to get a URL that you can use to access the portal.
    member portal_start_url : ::String, "portalStartUrl", required: true

    # **Required.**
    # The Amazon Web Services administrator's contact email address.
    member portal_contact_email : ::String, "portalContactEmail", required: true

    # **Required.**
    # The current status of the portal, which contains a state and any error
    # message.
    member portal_status : AWS::IoTSiteWise::PortalStatus, "portalStatus", required: true

    # **Required.**
    # The date the portal was created, in Unix epoch time.
    member portal_creation_date : ::Time, "portalCreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date the portal was last updated, in Unix epoch time.
    member portal_last_update_date : ::Time, "portalLastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The portal's description.
    member portal_description : ::String, "portalDescription"

    # The portal's logo image, which is available at a URL.
    member portal_logo_image_location : AWS::IoTSiteWise::ImageLocation, "portalLogoImageLocation"

    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the service role that allows the portal's users to access your IoT
    # SiteWise resources on your behalf. For more information, see [Using
    # service roles for IoT SiteWise
    # Monitor](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/monitor-service-role.html)
    # in the *IoT SiteWise User Guide*.
    member role_arn : ::String, "roleArn"

    # The service to use to authenticate users to the portal.
    member portal_auth_mode : (AWS::IoTSiteWise::AuthMode | ::String), "portalAuthMode", converter: AWS::IoTSiteWise::Converters::AuthMode

    # The email address that sends alarm notifications.
    member notification_sender_email : ::String, "notificationSenderEmail"

    # Contains the configuration information of an alarm created in an IoT
    # SiteWise Monitor portal.
    member alarms : AWS::IoTSiteWise::Alarms, "alarms"

    # Define the type of portal. The value for IoT SiteWise Monitor
    # (Classic) is `SITEWISE_PORTAL_V1`. The value for IoT SiteWise Monitor
    # (AI-aware) is `SITEWISE_PORTAL_V2`.
    member portal_type : (AWS::IoTSiteWise::PortalType | ::String), "portalType", converter: AWS::IoTSiteWise::Converters::PortalType

    # The configuration entry associated with the specific portal type. The
    # value for IoT SiteWise Monitor (Classic) is `SITEWISE_PORTAL_V1`. The
    # value for IoT SiteWise Monitor (AI-aware) is `SITEWISE_PORTAL_V2`.
    member portal_type_configuration : ::Hash(::String, AWS::IoTSiteWise::PortalTypeEntry), "portalTypeConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " portal_id="
      @portal_id.inspect(io)
      io << ", portal_arn="
      @portal_arn.inspect(io)
      io << ", portal_name="
      @portal_name.inspect(io)
      io << ", portal_client_id="
      @portal_client_id.inspect(io)
      io << ", portal_start_url="
      @portal_start_url.inspect(io)
      io << ", portal_contact_email="
      io << "[REDACTED]"
      io << ", portal_status="
      @portal_status.inspect(io)
      io << ", portal_creation_date="
      @portal_creation_date.inspect(io)
      io << ", portal_last_update_date="
      @portal_last_update_date.inspect(io)
      io << ", portal_description="
      @portal_description.inspect(io)
      io << ", portal_logo_image_location="
      @portal_logo_image_location.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", portal_auth_mode="
      @portal_auth_mode.inspect(io)
      io << ", notification_sender_email="
      io << "[REDACTED]"
      io << ", alarms="
      @alarms.inspect(io)
      io << ", portal_type="
      @portal_type.inspect(io)
      io << ", portal_type_configuration="
      @portal_type_configuration.inspect(io)
      io << ">"
    end
  end

  class DescribeProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the project.
    member project_id : ::String, "projectId", ignore_serialize: true, required: true, http: {location: :label, wire: "projectId"}

    define_shape_methods
  end

  class DescribeProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the project.
    member project_id : ::String, "projectId", required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the project, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:project/${ProjectId}`
    member project_arn : ::String, "projectArn", required: true

    # **Required.**
    # The name of the project.
    member project_name : ::String, "projectName", required: true

    # **Required.**
    # The ID of the portal that the project is in.
    member portal_id : ::String, "portalId", required: true

    # **Required.**
    # The date the project was created, in Unix epoch time.
    member project_creation_date : ::Time, "projectCreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date the project was last updated, in Unix epoch time.
    member project_last_update_date : ::Time, "projectLastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The project's description.
    member project_description : ::String, "projectDescription"

    define_shape_methods
  end

  class DescribeQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace associated with the query.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The unique identifier for the query execution.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    define_shape_methods
  end

  # Contains the response for the DescribeQuery operation.
  class DescribeQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the query execution.
    member query_id : ::String, "queryId", required: true

    # **Required.**
    # The current query status.
    member status : (AWS::IoTSiteWise::QueryStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::QueryStatus, required: true

    # **Required.**
    # The date and time when the query was submitted, in Unix epoch time.
    member submitted_at : ::Time, "submittedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The date and time when the query reached a terminal state, in Unix
    # epoch time. This field is present when the query status is COMPLETED,
    # FAILED, or CANCELED.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::EpochSecondsConverter

    # The query execution statistics. This field is present when the query
    # status is COMPLETED.
    member statistics : AWS::IoTSiteWise::QueryStatistics, "statistics"

    # A human-readable error description. This field is present when the
    # query status is FAILED.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  # Input for the DescribeSearch operation.
  class DescribeSearchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace the search belongs to.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The identifier of the search to describe.
    member search_id : ::String, "searchId", ignore_serialize: true, required: true, http: {location: :label, wire: "searchId"}

    define_shape_methods
  end

  # Output of the DescribeSearch operation.
  class DescribeSearchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the search.
    member search_id : ::String, "searchId", required: true

    # **Required.**
    # The name of the workspace the search runs against.
    member workspace_name : ::String, "workspaceName", required: true

    # **Required.**
    # The current status of the search.
    member status : (AWS::IoTSiteWise::SearchStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::SearchStatus, required: true

    # **Required.**
    # The natural-language query that was submitted for the search.
    member query_statement : ::String, "queryStatement", required: true

    # **Required.**
    # The search strategy used for the search.
    member search_type : (AWS::IoTSiteWise::SearchType | ::String), "searchType", converter: AWS::IoTSiteWise::Converters::SearchType, required: true

    # A human-readable explanation of the current status. Populated when the
    # search has `FAILED`.
    member status_reason : ::String, "statusReason"

    # The time at which the search was started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The group identifier associated with the search, if one was supplied
    # on the request.
    member group_id : ::String, "groupId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " search_id="
      @search_id.inspect(io)
      io << ", workspace_name="
      @workspace_name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", query_statement="
      io << "[REDACTED]"
      io << ", search_type="
      @search_type.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", group_id="
      @group_id.inspect(io)
      io << ">"
    end
  end

  class DescribeStorageConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DescribeStorageConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The storage tier that you specified for your data. The `storageType`
    # parameter can be one of the following values:
    #
    # - `SITEWISE_DEFAULT_STORAGE` – IoT SiteWise saves your data into the
    #   hot tier. The hot tier is a service-managed database.
    # - `MULTI_LAYER_STORAGE` – IoT SiteWise saves your data in both the
    #   cold tier and the hot tier. The cold tier is a customer-managed
    #   Amazon S3 bucket.
    member storage_type : (AWS::IoTSiteWise::StorageType | ::String), "storageType", converter: AWS::IoTSiteWise::Converters::StorageType, required: true

    # **Required.**
    member configuration_status : AWS::IoTSiteWise::ConfigurationStatus, "configurationStatus", required: true

    # Contains information about the storage destination.
    member multi_layer_storage : AWS::IoTSiteWise::MultiLayerStorage, "multiLayerStorage"

    # Contains the storage configuration for time series (data streams) that
    # aren't associated with asset properties. The
    # `disassociatedDataStorage` can be one of the following values:
    #
    # - `ENABLED` – IoT SiteWise accepts time series that aren't
    #   associated with asset properties. After the
    #   `disassociatedDataStorage` is enabled, you can't disable it.
    # - `DISABLED` – IoT SiteWise doesn't accept time series (data
    #   streams) that aren't associated with asset properties.
    #
    # For more information, see [Data
    # streams](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/data-streams.html)
    # in the *IoT SiteWise User Guide*.
    member disassociated_data_storage : (AWS::IoTSiteWise::DisassociatedDataStorageState | ::String), "disassociatedDataStorage", converter: AWS::IoTSiteWise::Converters::DisassociatedDataStorageState

    # The number of days your data is kept in the hot tier. By default, your
    # data is kept indefinitely in the hot tier.
    member retention_period : AWS::IoTSiteWise::RetentionPeriod, "retentionPeriod"

    # The date the storage configuration was last updated, in Unix epoch
    # time.
    member last_update_date : ::Time, "lastUpdateDate", converter: AWS::JSON::EpochSecondsConverter

    # A service managed storage tier optimized for analytical queries. It
    # stores periodically uploaded, buffered and historical data ingested
    # with the CreaeBulkImportJob API.
    member warm_tier : (AWS::IoTSiteWise::WarmTierState | ::String), "warmTier", converter: AWS::IoTSiteWise::Converters::WarmTierState

    # Set this period to specify how long your data is stored in the warm
    # tier before it is deleted. You can set this only if cold tier is
    # enabled.
    member warm_tier_retention_period : AWS::IoTSiteWise::WarmTierRetentionPeriod, "warmTierRetentionPeriod"

    # Describes the configuration for ingesting NULL and NaN data. By
    # default the feature is allowed. The feature is disallowed if the value
    # is `true`.
    member disallow_ingest_null_na_n : ::Bool, "disallowIngestNullNaN"

    define_shape_methods
  end

  # Request structure for DescribeTask operation.
  class DescribeTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The name of the task.
    member task_name : ::String, "taskName", ignore_serialize: true, required: true, http: {location: :label, wire: "taskName"}

    # The version number of the task to retrieve. If not specified, returns
    # the latest version.
    member task_version : ::String, "taskVersion", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  # Response structure for DescribeTask operation.
  class DescribeTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", required: true

    # **Required.**
    # The name of the task.
    member task_name : ::String, "taskName", required: true

    # **Required.**
    # The ARN of the task.
    member task_arn : ::String, "taskArn", required: true

    # **Required.**
    # The version of the task.
    member version : ::String, "version", required: true

    # **Required.**
    # The task execution configuration. Contains a
    # [containerTaskConfiguration](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_ContainerTaskConfiguration.html)
    # for custom container workloads.
    member task_configuration : AWS::IoTSiteWise::TaskConfiguration::Type, "taskConfiguration", converter: AWS::IoTSiteWise::TaskConfiguration, required: true

    # **Required.**
    # The current lifecycle status of the task.
    member status : AWS::IoTSiteWise::ResourceStatus, "status", required: true

    # **Required.**
    # The time the task was created, in Unix epoch time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the task was last updated, in Unix epoch time.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the task.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workspace_name="
      @workspace_name.inspect(io)
      io << ", task_name="
      @task_name.inspect(io)
      io << ", task_arn="
      @task_arn.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", task_configuration="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ">"
    end
  end

  class DescribeTimeSeriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The alias that identifies the time series.
    member alias_ : ::String, "alias", ignore_serialize: true, http: {location: :query, wire: "alias"}

    # The ID of the asset in which the asset property was created. This can
    # be either the actual ID in UUID format, or else `externalId:` followed
    # by the external ID, if it has one. For more information, see
    # [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_id : ::String, "assetId", ignore_serialize: true, http: {location: :query, wire: "assetId"}

    # The ID of the asset property. This can be either the actual ID in UUID
    # format, or else `externalId:` followed by the external ID, if it has
    # one. For more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member property_id : ::String, "propertyId", ignore_serialize: true, http: {location: :query, wire: "propertyId"}

    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, http: {location: :query, wire: "workspaceName"}

    define_shape_methods
  end

  class DescribeTimeSeriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the time series.
    member time_series_id : ::String, "timeSeriesId", required: true

    # **Required.**
    # The data type of the time series.
    #
    # If you specify `STRUCT`, you must also specify `dataTypeSpec` to
    # identify the type of the structure for this time series.
    member data_type : (AWS::IoTSiteWise::PropertyDataType | ::String), "dataType", converter: AWS::IoTSiteWise::Converters::PropertyDataType, required: true

    # **Required.**
    # The date that the time series was created, in Unix epoch time.
    member time_series_creation_date : ::Time, "timeSeriesCreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date that the time series was last updated, in Unix epoch time.
    member time_series_last_update_date : ::Time, "timeSeriesLastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the time series, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:time-series/${TimeSeriesId}`
    member time_series_arn : ::String, "timeSeriesArn", required: true

    # The ID of the asset in which the asset property was created.
    member asset_id : ::String, "assetId"

    # The ID of the asset property, in UUID format.
    member property_id : ::String, "propertyId"

    # The alias that identifies the time series.
    member alias_ : ::String, "alias"

    # The data type of the structure for this time series. This parameter is
    # required for time series that have the `STRUCT` data type.
    #
    # The options for this parameter depend on the type of the composite
    # model in which you created the asset property that is associated with
    # your time series. Use `AWS/ALARM_STATE` for alarm state in alarm
    # composite models.
    member data_type_spec : ::String, "dataTypeSpec"

    # The name of the workspace.
    member workspace_name : ::String, "workspaceName"

    define_shape_methods
  end

  class DescribeWorkspaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    define_shape_methods
  end

  class DescribeWorkspaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the workspace.
    member workspace_arn : ::String, "workspaceArn", required: true

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", required: true

    # **Required.**
    # The status of the workspace, which contains the state and any error
    # message.
    member workspace_status : AWS::IoTSiteWise::WorkspaceStatus, "workspaceStatus", required: true

    # **Required.**
    # The date the workspace was created, in Unix epoch time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date the workspace was last updated, in Unix epoch time.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the workspace.
    member workspace_description : ::String, "workspaceDescription"

    # The encryption configuration information for the workspace.
    member encryption_configuration : AWS::IoTSiteWise::WorkspaceEncryptionConfigurationInfo, "encryptionConfiguration"

    define_shape_methods
  end

  # Contains detailed error information.
  class DetailedError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member code : (AWS::IoTSiteWise::DetailedErrorCode | ::String), "code", converter: AWS::IoTSiteWise::Converters::DetailedErrorCode, required: true

    # **Required.**
    # The error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::DetailedErrorCode, DetailedErrorCode,
    {IncompatibleComputeLocation, "INCOMPATIBLE_COMPUTE_LOCATION", ""},
    {IncompatibleForwardingConfiguration, "INCOMPATIBLE_FORWARDING_CONFIGURATION", ""},
  )

  # Contains a detailed error entry for granular troubleshooting of pipeline
  # failures.
  class DetailedPipelineError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member code : (AWS::IoTSiteWise::DetailedPipelineErrorCode | ::String), "code", converter: AWS::IoTSiteWise::Converters::DetailedPipelineErrorCode, required: true

    # **Required.**
    # The associated error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # The error code for a detailed pipeline error entry.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::DetailedPipelineErrorCode, DetailedPipelineErrorCode,
    {ValidationError, "VALIDATION_ERROR", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
    {ExecutionError, "EXECUTION_ERROR", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  class DisassociateAssetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the parent asset from which to disassociate the child asset.
    # This can be either the actual ID in UUID format, or else `externalId:`
    # followed by the external ID, if it has one. For more information, see
    # [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # **Required.**
    # The ID of a hierarchy in the parent asset's model. (This can be either
    # the actual ID in UUID format, or else `externalId:` followed by the
    # external ID, if it has one. For more information, see [Referencing
    # objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.) Hierarchies allow different
    # groupings of assets to be formed that all come from the same asset
    # model. You can use the hierarchy ID to identify the correct asset to
    # disassociate. For more information, see [Asset
    # hierarchies](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-hierarchies.html)
    # in the *IoT SiteWise User Guide*.
    member hierarchy_id : ::String, "hierarchyId", required: true

    # **Required.**
    # The ID of the child asset to disassociate. This can be either the
    # actual ID in UUID format, or else `externalId:` followed by the
    # external ID, if it has one. For more information, see [Referencing
    # objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member child_asset_id : ::String, "childAssetId", required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Contains information about a data segment entry to disassociate from a
  # dataset.
  class DisassociateDataSegmentEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the source dataset that contains the data segment.
    member source_dataset_id : ::String, "sourceDatasetId", required: true

    # **Required.**
    # The ID of the time series.
    member time_series_id : ::String, "timeSeriesId", required: true

    # **Required.**
    # The nanosecond-precision start time of the data segment to
    # disassociate.
    member start_timestamp : AWS::IoTSiteWise::TimeInNanos, "startTimestamp", required: true

    # **Required.**
    # The nanosecond-precision end time of the data segment to disassociate.
    member end_timestamp : AWS::IoTSiteWise::TimeInNanos, "endTimestamp", required: true

    define_shape_methods
  end

  class DisassociateTimeSeriesFromAssetPropertyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The alias that identifies the time series.
    member alias_ : ::String, "alias", ignore_serialize: true, required: true, http: {location: :query, wire: "alias"}

    # **Required.**
    # The ID of the asset in which the asset property was created. This can
    # be either the actual ID in UUID format, or else `externalId:` followed
    # by the external ID, if it has one. For more information, see
    # [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :query, wire: "assetId"}

    # **Required.**
    # The ID of the asset property. This can be either the actual ID in UUID
    # format, or else `externalId:` followed by the external ID, if it has
    # one. For more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member property_id : ::String, "propertyId", ignore_serialize: true, required: true, http: {location: :query, wire: "propertyId"}

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::DisassociatedDataStorageState, DisassociatedDataStorageState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::EncryptionType, EncryptionType,
    {SitewiseDefaultEncryption, "SITEWISE_DEFAULT_ENCRYPTION", ""},
    {KmsBasedEncryption, "KMS_BASED_ENCRYPTION", ""},
  )

  # Configuration for the enrichment job defining which analysis type to
  # perform on video time-series data. Currently supports event detection
  # enrichment. Exactly one member must be specified.
  module EnrichmentJobConfiguration
    module Readers
      define_variant_readers(
        {as_event_detection, Variants::EventDetection, AWS::IoTSiteWise::EventDetection},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Event detection configuration that generates embeddings from video
      # time-series data enabling natural language similarity search on
      # events. The service processes video data and creates embeddings stored
      # in IoT SiteWise for semantic querying.
      class EventDetection
        getter value : AWS::IoTSiteWise::EventDetection

        def initialize(@value : AWS::IoTSiteWise::EventDetection)
        end

        include Readers
        override_variant_reader(as_event_detection, AWS::IoTSiteWise::EventDetection)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTSiteWise::EventDetection.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::EventDetection | Unknown

    define_variant_factories(
      {event_detection, EventDetection, AWS::IoTSiteWise::EventDetection},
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
                 when "eventDetection" then Variants::EventDetection.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EnrichmentJobConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EnrichmentJobConfiguration",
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
              in Variants::EventDetection then "eventDetection"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTSiteWise::EnrichmentJobConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTSiteWise::EnrichmentJobConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTSiteWise::EnrichmentJobConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTSiteWise::EnrichmentJobConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTSiteWise::EnrichmentJobConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Status of an enrichment job throughout its lifecycle.
  #
  # Status progression: PENDING → RUNNING → {COMPLETED, FAILED,
  # TIMED_OUT, CANCELLED}
  #
  # - PENDING: Job has been accepted and is waiting to start processing
  # - RUNNING: Job is actively processing video data to generate embeddings
  # - COMPLETED: Job finished successfully; embeddings are available in IoT
  #   SiteWise
  # - FAILED: Job encountered an error during processing
  # - TIMED_OUT: Job exceeded the maximum processing time limit
  # - CANCELLED: Job was cancelled via CancelEnrichmentJob
  #
  # Terminal states (job will not change status): COMPLETED, FAILED,
  # TIMED_OUT, CANCELLED
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::EnrichmentJobStatus, EnrichmentJobStatus,
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Summary information for an enrichment job returned by
  # ListEnrichmentJobs. This lightweight representation includes
  # identifiers, status, and key metadata without the full job
  # configuration.
  #
  # Use DescribeEnrichmentJob to retrieve:
  #
  # - Complete job configuration (trim settings, full parameters)
  # - Detailed timestamps (completedAt, cancelledAt)
  # - Failure messages for failed jobs
  #
  # The summary is optimized for display in lists and dashboards, providing
  # enough information to identify and filter jobs without the overhead of
  # full configuration details.
  class EnrichmentJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier for the enrichment job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # Current status of the job: PENDING, RUNNING, COMPLETED, FAILED,
    # TIMED_OUT, or CANCELLED. Use this to quickly identify active jobs or
    # jobs requiring attention.
    member status : (AWS::IoTSiteWise::EnrichmentJobStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::EnrichmentJobStatus, required: true

    # **Required.**
    # The name of the IoT SiteWise workspace containing this job.
    member workspace_name : ::String, "workspaceName", required: true

    # **Required.**
    # The type of enrichment job. Currently EVENT_DETECTION is the only
    # supported type.
    member job_type : (AWS::IoTSiteWise::JobType | ::String), "jobType", converter: AWS::IoTSiteWise::Converters::JobType, required: true

    # **Required.**
    # The dataset being enriched. Useful for filtering and identifying jobs
    # without fetching the full configuration. This allows you to quickly
    # find all jobs related to a specific dataset.
    member dataset_id : ::String, "datasetId", required: true

    # **Required.**
    # Timestamp when the job was created in ISO 8601 format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The property alias (human-readable sensor name) of the time series
    # being enriched. Present when the job was created using a
    # propertyAlias. Use this to identify which sensor the job analyzes.
    member property_alias : ::String, "propertyAlias"

    # The system identifier of the time series being enriched. Present when
    # the job was created using a timeSeriesId. Use this to identify which
    # time series the job analyzes.
    member time_series_id : ::String, "timeSeriesId"

    # Timestamp of the last job status change in ISO 8601 format. Use this
    # to track recent activity and identify stale jobs. For active jobs,
    # this shows the last time the job transitioned to a new status.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::EnrichmentStatus, EnrichmentStatus,
    {Enriched, "ENRICHED", ""},
    {NotEnriched, "NOT_ENRICHED", ""},
  )

  # Time range settings for extracting a specific window of video
  # time-series data to process.
  #
  # Trim settings define the time bounds for enrichment and must satisfy:
  #
  # - Start and end times must be within the dataset's time bounds
  # - Trim settings retrieve fully contained data segments within the
  #   specified time range
  # - endTime must be greater than startTime
  # - Both times should represent valid data ranges in the dataset
  #
  # Trim settings are required to:
  #
  # - Prevent accidentally analyzing unbounded datasets
  # - Ensure predictable processing time and costs
  # - Allow focused analysis on specific time periods of interest
  class EnrichmentTrimSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Start time for the video analysis time range in nanoseconds since Unix
    # epoch (TimeInNanos format). Data segments at or after this time are
    # included in the enrichment. Must be within the dataset's time bounds.
    #
    # Example (JavaScript): Date.parse('2024-01-01T00:00:00Z') * 1000000
    # Example (Python): int(datetime.timestamp() * 1e9)
    member start_time : AWS::IoTSiteWise::TimeInNanos, "startTime", required: true

    # **Required.**
    # End time for the video analysis time range in nanoseconds since Unix
    # epoch (TimeInNanos format). Data segments at or before this time are
    # included in the enrichment. Must be greater than startTime and within
    # the dataset's time bounds.
    member end_time : AWS::IoTSiteWise::TimeInNanos, "endTime", required: true

    define_shape_methods
  end

  # Configuration for ephemeral storage attached to the container task.
  class EphemeralStorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Storage type that determines I/O performance family and level.
    member storage_class : (AWS::IoTSiteWise::StorageClass | ::String), "storageClass", converter: AWS::IoTSiteWise::Converters::StorageClass, required: true

    # **Required.**
    # Storage volume size in GiB.
    member storage_size_in_gi_b : ::Int32, "storageSizeInGiB", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ErrorCode, ErrorCode,
    {ValidationError, "VALIDATION_ERROR", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
  )

  # Contains the details of an IoT SiteWise error.
  class ErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member code : (AWS::IoTSiteWise::ErrorCode | ::String), "code", converter: AWS::IoTSiteWise::Converters::ErrorCode, required: true

    # **Required.**
    # The error message.
    member message : ::String, "message", required: true

    # A list of detailed errors.
    member details : ::Array(AWS::IoTSiteWise::DetailedError), "details"

    define_shape_methods
  end

  # The Amazon S3 destination where errors associated with the job creation
  # request are saved.
  class ErrorReportLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon S3 bucket to which errors associated with the
    # bulk import job are sent.
    member bucket : ::String, "bucket", required: true

    # **Required.**
    # Amazon S3 uses the prefix as a folder name to organize data in the
    # bucket. Each Amazon S3 object has a key that is its unique identifier
    # in the bucket. Each object in a bucket has exactly one key. The prefix
    # must end with a forward slash (/). For more information, see
    # [Organizing objects using
    # prefixes](https://docs.aws.amazon.com/AmazonS3/latest/userguide/using-prefixes.html)
    # in the *Amazon Simple Storage Service User Guide*.
    member prefix : ::String, "prefix", required: true

    define_shape_methods
  end

  # Configuration for event detection enrichment on video time-series data.
  #
  # Event detection generates embeddings from video data enabling natural
  # language similarity search on events. This allows customers to:
  #
  # - Query video events using semantic search after enrichment completes
  # - Find relevant video segments through natural language queries
  # - Search across video time-series data stored in IoT SiteWise
  #
  # You must specify the dataset, exactly one time-series identifier
  # (timeSeriesId OR propertyAlias), and trim settings defining the video
  # time window to process.
  class EventDetection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IoT SiteWise dataset ID containing the video time-series data to
    # analyze. Query IoT SiteWise to discover available datasets in your
    # workspace.
    member dataset_id : ::String, "datasetId", required: true

    # **Required.**
    # Time range settings defining which portion of the video time-series
    # data to process. Required to ensure predictable processing time and
    # prevent analyzing unbounded datasets. Start and end times must be
    # within the dataset's time bounds.
    member trim_settings : AWS::IoTSiteWise::EnrichmentTrimSettings, "trimSettings", required: true

    # Unique system identifier for the video time series to analyze. Specify
    # either timeSeriesId or propertyAlias, but not both. Use this when you
    # have the system-generated time series identifier from IoT SiteWise.
    member time_series_id : ::String, "timeSeriesId"

    # Human-readable alias for the video time series to analyze (e.g.,
    # /camera/warehouse/zone-a). Specify either propertyAlias or
    # timeSeriesId, but not both. Use this when you have configured friendly
    # aliases in IoT SiteWise for better readability.
    member property_alias : ::String, "propertyAlias"

    define_shape_methods
  end

  class ExecuteActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource the action will be taken on.
    member target_resource : AWS::IoTSiteWise::TargetResource, "targetResource", required: true

    # **Required.**
    # The ID of the action definition.
    member action_definition_id : ::String, "actionDefinitionId", required: true

    # **Required.**
    # The JSON payload of the action.
    member action_payload : AWS::IoTSiteWise::ActionPayload, "actionPayload", required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    # The detailed resource this action resolves to.
    member resolve_to : AWS::IoTSiteWise::ResolveTo, "resolveTo"

    define_shape_methods
  end

  class ExecuteActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the action.
    member action_id : ::String, "actionId", required: true

    define_shape_methods
  end

  class ExecuteQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IoT SiteWise query statement.
    member query_statement : ::String, "queryStatement", required: true

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return at one time.
    #
    # - Minimum is 1
    # - Maximum is 20000
    # - Default is 20000
    member max_results : ::Int32, "maxResults"

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_statement="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class ExecuteQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents a single column in the query results.
    member columns : ::Array(AWS::IoTSiteWise::ColumnInfo), "columns"

    # Represents a single row in the query results.
    member rows : ::Array(AWS::IoTSiteWise::Row), "rows"

    # The string that specifies the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Environment variables provided as input for a pipeline execution.
  class ExecutionEnvironmentVariables
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Global environment variables that apply to all compute nodes in the
    # pipeline execution.
    member global : ::Hash(::String, ::String), "global"

    # Per-compute-node environment variable overrides. Each entry maps a
    # compute node name to its environment variable overrides.
    member compute_nodes : ::Hash(::String, ::Hash(::String, ::String)), "computeNodes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " global="
      io << "[REDACTED]"
      io << ", compute_nodes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ExecutionState, ExecutionState,
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # The status of the execution.
  class ExecutionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current state of the computation model.
    member state : (AWS::IoTSiteWise::ExecutionState | ::String), "state", converter: AWS::IoTSiteWise::Converters::ExecutionState, required: true

    define_shape_methods
  end

  # Contains the execution summary of the computation model.
  class ExecutionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the execution.
    member execution_id : ::String, "executionId", required: true

    # **Required.**
    member target_resource : AWS::IoTSiteWise::TargetResource, "targetResource", required: true

    # **Required.**
    # The version of the target resource.
    member target_resource_version : ::String, "targetResourceVersion", required: true

    # **Required.**
    # The time the process started.
    member execution_start_time : ::Time, "executionStartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the execution process.
    member execution_status : AWS::IoTSiteWise::ExecutionStatus, "executionStatus", required: true

    # The type of action exectued.
    member action_type : ::String, "actionType"

    # The detailed resource this execution resolves to.
    member resolve_to : AWS::IoTSiteWise::ResolveTo, "resolveTo"

    # The time the process ended.
    member execution_end_time : ::Time, "executionEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The execution entity version associated with the summary.
    member execution_entity_version : ::String, "executionEntityVersion"

    define_shape_methods
  end

  # Data types that can be exported from a dataset.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ExportDataType, ExportDataType,
    {Video, "VIDEO", ""},
    {Telemetry, "TELEMETRY", ""},
    {Annotation, "ANNOTATION", ""},
  )

  # Contains the location where error reports will be written on failure.
  class ExportErrorReportLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 URI prefix for the error report.
    member s3_uri : ::String, "s3Uri", required: true

    define_shape_methods
  end

  # Contains summary information about a dataset export job.
  class ExportJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the dataset export job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The current status of the dataset export job.
    member status : (AWS::IoTSiteWise::DatasetExportJobStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::DatasetExportJobStatus, required: true

    # **Required.**
    # The timestamp when the job started processing.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The S3 URI where output clips are written.
    member destination_s3_uri : ::String, "destinationS3Uri", required: true

    # The name of the dataset export job.
    member job_name : ::String, "jobName"

    # The timestamp when the job completed, or null if the job is still
    # running.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains expression variable information.
  class ExpressionVariable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The friendly name of the variable to be used in the expression.
    member name : ::String, "name", required: true

    # **Required.**
    # The variable that identifies an asset property from which to use
    # values.
    member value : AWS::IoTSiteWise::VariableValue, "value", required: true

    define_shape_methods
  end

  # Contains error information for a data segment association that failed.
  class FailedDataSegmentAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the source dataset.
    member source_dataset_id : ::String, "sourceDatasetId", required: true

    # **Required.**
    # The ID of the time series.
    member time_series_id : ::String, "timeSeriesId", required: true

    # **Required.**
    # The nanosecond-precision start time of the data segment.
    member start_timestamp : AWS::IoTSiteWise::TimeInNanos, "startTimestamp", required: true

    # **Required.**
    # The nanosecond-precision end time of the data segment.
    member end_timestamp : AWS::IoTSiteWise::TimeInNanos, "endTimestamp", required: true

    # **Required.**
    # The error code for the failed association.
    member error_code : (AWS::IoTSiteWise::DataSegmentErrorCode | ::String), "errorCode", converter: AWS::IoTSiteWise::Converters::DataSegmentErrorCode, required: true

    # **Required.**
    # The error message for the failed association.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  # Contains error information for a data segment deletion that failed.
  class FailedDataSegmentDeletion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the time series.
    member time_series_id : ::String, "timeSeriesId", required: true

    # **Required.**
    # The nanosecond-precision start time of the data segment.
    member start_timestamp : AWS::IoTSiteWise::TimeInNanos, "startTimestamp", required: true

    # **Required.**
    # The nanosecond-precision end time of the data segment.
    member end_timestamp : AWS::IoTSiteWise::TimeInNanos, "endTimestamp", required: true

    # **Required.**
    # The error code for the failed deletion.
    member error_code : (AWS::IoTSiteWise::DataSegmentErrorCode | ::String), "errorCode", converter: AWS::IoTSiteWise::Converters::DataSegmentErrorCode, required: true

    # **Required.**
    # The error message for the failed deletion.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  # Contains error information for a data segment disassociation that
  # failed.
  class FailedDataSegmentDisassociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the source dataset.
    member source_dataset_id : ::String, "sourceDatasetId", required: true

    # **Required.**
    # The ID of the time series.
    member time_series_id : ::String, "timeSeriesId", required: true

    # **Required.**
    # The nanosecond-precision start time of the data segment.
    member start_timestamp : AWS::IoTSiteWise::TimeInNanos, "startTimestamp", required: true

    # **Required.**
    # The nanosecond-precision end time of the data segment.
    member end_timestamp : AWS::IoTSiteWise::TimeInNanos, "endTimestamp", required: true

    # **Required.**
    # The error code for the failed disassociation.
    member error_code : (AWS::IoTSiteWise::DataSegmentErrorCode | ::String), "errorCode", converter: AWS::IoTSiteWise::Converters::DataSegmentErrorCode, required: true

    # **Required.**
    # The error message for the failed disassociation.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  # The file in Amazon S3 where your data is saved.
  class File
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon S3 bucket from which data is imported.
    member bucket : ::String, "bucket", required: true

    # **Required.**
    # The key of the Amazon S3 object that contains your data. Each object
    # has a key that is a unique identifier. Each object has exactly one
    # key.
    member key : ::String, "key", required: true

    # The version ID to identify a specific version of the Amazon S3 object
    # that contains your data.
    member version_id : ::String, "versionId"

    # The alias associated with the file's time series.
    member alias_ : ::String, "alias"

    # The nanosecond-precision start time for the file data.
    member start_time : AWS::IoTSiteWise::TimeInNanos, "startTime"

    # The file format of the data in S3.
    member file_format : AWS::IoTSiteWise::FileFormat, "fileFormat"

    define_shape_methods
  end

  # The file format of the data in S3.
  class FileFormat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The file is in .CSV format.
    member csv : AWS::IoTSiteWise::Csv, "csv"

    # The file is in parquet format.
    member parquet : AWS::IoTSiteWise::Parquet, "parquet"

    # The MP4 format configuration.
    member mp4 : AWS::IoTSiteWise::Mp4, "mp4"

    # The annotation format configuration.
    member annotation_ : AWS::IoTSiteWise::Annotation, "annotation"

    define_shape_methods
  end

  # Contains the output format configuration for video processing.
  class FormatSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The target frame rate for the output.
    member frames_per_second : ::Int32, "framesPerSecond"

    # The target width of the output, in pixels.
    member width_in_pixels : ::Int32, "widthInPixels"

    # The target height of the output, in pixels.
    member height_in_pixels : ::Int32, "heightInPixels"

    define_shape_methods
  end

  # The forwarding configuration for a given property.
  class ForwardingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The forwarding state for the given property.
    member state : (AWS::IoTSiteWise::ForwardingConfigState | ::String), "state", converter: AWS::IoTSiteWise::Converters::ForwardingConfigState, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ForwardingConfigState, ForwardingConfigState,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Contains a summary of a gateway capability configuration.
  class GatewayCapabilitySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The namespace of the capability configuration. For example, if you
    # configure OPC UA sources for an MQTT-enabled gateway, your OPC-UA
    # capability configuration has the namespace
    # `iotsitewise:opcuacollector:3`.
    member capability_namespace : ::String, "capabilityNamespace", required: true

    # **Required.**
    # The synchronization status of the gateway capability configuration.
    # The sync status can be one of the following:
    #
    # - `IN_SYNC` - The gateway is running with the latest configuration.
    # - `OUT_OF_SYNC` - The gateway hasn't received the latest
    #   configuration.
    # - `SYNC_FAILED` - The gateway rejected the latest configuration.
    # - `UNKNOWN` - The gateway hasn't reported its sync status.
    # - `NOT_APPLICABLE` - The gateway doesn't support this capability. This
    #   is most common when integrating partner data sources, because the
    #   data integration is handled externally by the partner.
    member capability_sync_status : (AWS::IoTSiteWise::CapabilitySyncStatus | ::String), "capabilitySyncStatus", converter: AWS::IoTSiteWise::Converters::CapabilitySyncStatus, required: true

    define_shape_methods
  end

  # The gateway's platform configuration. You can only specify one platform
  # type in a gateway.
  #
  # (Legacy only) For Greengrass V1 gateways, specify the `greengrass`
  # parameter with a valid Greengrass group ARN.
  #
  # For Greengrass V2 gateways, specify the `greengrassV2` parameter with a
  # valid core device thing name. If creating a V3 gateway
  # (`gatewayVersion=3`), you must also specify the
  # `coreDeviceOperatingSystem`.
  #
  # For Siemens Industrial Edge gateways, specify the `siemensIE` parameter
  # with a valid IoT Core thing name.
  class GatewayPlatform
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A gateway that runs on IoT Greengrass.
    member greengrass : AWS::IoTSiteWise::Greengrass, "greengrass"

    # A gateway that runs on IoT Greengrass V2.
    member greengrass_v2 : AWS::IoTSiteWise::GreengrassV2, "greengrassV2"

    # A SiteWise Edge gateway that runs on a Siemens Industrial Edge Device.
    member siemens_ie : AWS::IoTSiteWise::SiemensIE, "siemensIE"

    define_shape_methods
  end

  # Contains a summary of a gateway.
  class GatewaySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the gateway device.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The name of the gateway.
    member gateway_name : ::String, "gatewayName", required: true

    # **Required.**
    # The date the gateway was created, in Unix epoch time.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date the gateway was last updated, in Unix epoch time.
    member last_update_date : ::Time, "lastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    member gateway_platform : AWS::IoTSiteWise::GatewayPlatform, "gatewayPlatform"

    # The version of the gateway. A value of `3` indicates an MQTT-enabled,
    # V3 gateway, while `2` indicates a Classic streams, V2 gateway.
    member gateway_version : ::String, "gatewayVersion"

    # A list of gateway capability summaries that each contain a namespace
    # and status. Each gateway capability defines data sources for the
    # gateway. To retrieve a capability configuration's definition, use
    # [DescribeGatewayCapabilityConfiguration](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_DescribeGatewayCapabilityConfiguration.html).
    member gateway_capability_summaries : ::Array(AWS::IoTSiteWise::GatewayCapabilitySummary), "gatewayCapabilitySummaries"

    define_shape_methods
  end

  class GetAssetPropertyAggregatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the asset, in UUID format.
    member asset_id : ::String, "assetId", ignore_serialize: true, http: {location: :query, wire: "assetId"}

    # The ID of the asset property, in UUID format.
    member property_id : ::String, "propertyId", ignore_serialize: true, http: {location: :query, wire: "propertyId"}

    # The alias that identifies the property, such as an OPC-UA server data
    # stream path (for example,
    # `/company/windfarm/3/turbine/7/temperature`). For more information,
    # see [Mapping industrial data streams to asset
    # properties](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html)
    # in the *IoT SiteWise User Guide*.
    member property_alias : ::String, "propertyAlias", ignore_serialize: true, http: {location: :query, wire: "propertyAlias"}

    # **Required.**
    # The data aggregating function.
    member aggregate_types : ::Array((AWS::IoTSiteWise::AggregateType | ::String)), "aggregateTypes", converter: ::JSON::ArrayConverter(AWS::IoTSiteWise::Converters::AggregateType), ignore_serialize: true, required: true, http: {location: :query, wire: "aggregateTypes", list: true}

    # **Required.**
    # The time interval over which to aggregate data.
    member resolution : ::String, "resolution", ignore_serialize: true, required: true, http: {location: :query, wire: "resolution"}

    # The quality by which to filter asset data.
    member qualities : ::Array((AWS::IoTSiteWise::Quality | ::String)), "qualities", converter: ::JSON::ArrayConverter(AWS::IoTSiteWise::Converters::Quality), ignore_serialize: true, http: {location: :query, wire: "qualities", list: true}

    # **Required.**
    # The exclusive start of the range from which to query historical data,
    # expressed in seconds in Unix epoch time.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "startDate"}

    # **Required.**
    # The inclusive end of the range from which to query historical data,
    # expressed in seconds in Unix epoch time.
    member end_date : ::Time, "endDate", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "endDate"}

    # The chronological sorting order of the requested information.
    #
    # Default: `ASCENDING`
    member time_ordering : (AWS::IoTSiteWise::TimeOrdering | ::String), "timeOrdering", converter: AWS::IoTSiteWise::Converters::TimeOrdering, ignore_serialize: true, http: {location: :query, wire: "timeOrdering"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request. A
    # result set is returned in the two cases, whichever occurs first.
    #
    # - The size of the result set is equal to 1 MB.
    # - The number of data points in the result set is equal to the value of
    #   `maxResults`. The maximum value of `maxResults` is 2500.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class GetAssetPropertyAggregatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested aggregated values.
    member aggregated_values : ::Array(AWS::IoTSiteWise::AggregatedValue), "aggregatedValues", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetAssetPropertyValueHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the asset, in UUID format.
    member asset_id : ::String, "assetId", ignore_serialize: true, http: {location: :query, wire: "assetId"}

    # The ID of the asset property, in UUID format.
    member property_id : ::String, "propertyId", ignore_serialize: true, http: {location: :query, wire: "propertyId"}

    # The alias that identifies the property, such as an OPC-UA server data
    # stream path (for example,
    # `/company/windfarm/3/turbine/7/temperature`). For more information,
    # see [Mapping industrial data streams to asset
    # properties](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html)
    # in the *IoT SiteWise User Guide*.
    member property_alias : ::String, "propertyAlias", ignore_serialize: true, http: {location: :query, wire: "propertyAlias"}

    # The exclusive start of the range from which to query historical data,
    # expressed in seconds in Unix epoch time.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "startDate"}

    # The inclusive end of the range from which to query historical data,
    # expressed in seconds in Unix epoch time.
    member end_date : ::Time, "endDate", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "endDate"}

    # The quality by which to filter asset data.
    member qualities : ::Array((AWS::IoTSiteWise::Quality | ::String)), "qualities", converter: ::JSON::ArrayConverter(AWS::IoTSiteWise::Converters::Quality), ignore_serialize: true, http: {location: :query, wire: "qualities", list: true}

    # The chronological sorting order of the requested information.
    #
    # Default: `ASCENDING`
    member time_ordering : (AWS::IoTSiteWise::TimeOrdering | ::String), "timeOrdering", converter: AWS::IoTSiteWise::Converters::TimeOrdering, ignore_serialize: true, http: {location: :query, wire: "timeOrdering"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request. A
    # result set is returned in the two cases, whichever occurs first.
    #
    # - The size of the result set is equal to 4 MB.
    # - The number of data points in the result set is equal to the value of
    #   `maxResults`. The maximum value of `maxResults` is 20000.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class GetAssetPropertyValueHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The asset property's value history.
    member asset_property_value_history : ::Array(AWS::IoTSiteWise::AssetPropertyValue), "assetPropertyValueHistory", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetAssetPropertyValueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the asset, in UUID format.
    member asset_id : ::String, "assetId", ignore_serialize: true, http: {location: :query, wire: "assetId"}

    # The ID of the asset property, in UUID format.
    member property_id : ::String, "propertyId", ignore_serialize: true, http: {location: :query, wire: "propertyId"}

    # The alias that identifies the property, such as an OPC-UA server data
    # stream path (for example,
    # `/company/windfarm/3/turbine/7/temperature`). For more information,
    # see [Mapping industrial data streams to asset
    # properties](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html)
    # in the *IoT SiteWise User Guide*.
    member property_alias : ::String, "propertyAlias", ignore_serialize: true, http: {location: :query, wire: "propertyAlias"}

    define_shape_methods
  end

  class GetAssetPropertyValueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current asset property value.
    member property_value : AWS::IoTSiteWise::AssetPropertyValue, "propertyValue"

    define_shape_methods
  end

  # Request to retrieve video data for a specific time range. Exactly one of
  # timeSeriesId or propertyAlias must be provided.
  class GetCaptureDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace that contains the capture source.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The start time for the video data range.
    member start_time : AWS::IoTSiteWise::TimeInNanos, "startTime", required: true

    # **Required.**
    # The end time for the video data range. Must be greater than startTime.
    member end_time : AWS::IoTSiteWise::TimeInNanos, "endTime", required: true

    # The time series ID that identifies the capture source. Mutually
    # exclusive with propertyAlias.
    member time_series_id : ::String, "timeSeriesId"

    # The property alias that identifies the capture source. Mutually
    # exclusive with timeSeriesId.
    member property_alias : ::String, "propertyAlias"

    # The optional format settings for the output.
    member format_settings : AWS::IoTSiteWise::FormatSettings, "formatSettings"

    # The token from a previous response used to continue retrieving data.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Response containing the video data.
  class GetCaptureDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The binary video data.
    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The actual start time of the returned data.
    member start_time : AWS::IoTSiteWise::TimeInNanos, "startTime", required: true

    # **Required.**
    # The actual end time of the returned data.
    member end_time : AWS::IoTSiteWise::TimeInNanos, "endTime", required: true

    # **Required.**
    # The type of the returned data.
    member data_type : (AWS::IoTSiteWise::VideoDataType | ::String), "dataType", converter: AWS::IoTSiteWise::Converters::VideoDataType, required: true

    # The token used to retrieve the next chunk. Absent if no more data is
    # available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetInterpolatedAssetPropertyValuesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the asset, in UUID format.
    member asset_id : ::String, "assetId", ignore_serialize: true, http: {location: :query, wire: "assetId"}

    # The ID of the asset property, in UUID format.
    member property_id : ::String, "propertyId", ignore_serialize: true, http: {location: :query, wire: "propertyId"}

    # The alias that identifies the property, such as an OPC-UA server data
    # stream path (for example,
    # `/company/windfarm/3/turbine/7/temperature`). For more information,
    # see [Mapping industrial data streams to asset
    # properties](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html)
    # in the *IoT SiteWise User Guide*.
    member property_alias : ::String, "propertyAlias", ignore_serialize: true, http: {location: :query, wire: "propertyAlias"}

    # **Required.**
    # The exclusive start of the range from which to interpolate data,
    # expressed in seconds in Unix epoch time.
    member start_time_in_seconds : ::Int64, "startTimeInSeconds", ignore_serialize: true, required: true, http: {location: :query, wire: "startTimeInSeconds"}

    # The nanosecond offset converted from `startTimeInSeconds`.
    member start_time_offset_in_nanos : ::Int32, "startTimeOffsetInNanos", ignore_serialize: true, http: {location: :query, wire: "startTimeOffsetInNanos"}

    # **Required.**
    # The inclusive end of the range from which to interpolate data,
    # expressed in seconds in Unix epoch time.
    member end_time_in_seconds : ::Int64, "endTimeInSeconds", ignore_serialize: true, required: true, http: {location: :query, wire: "endTimeInSeconds"}

    # The nanosecond offset converted from `endTimeInSeconds`.
    member end_time_offset_in_nanos : ::Int32, "endTimeOffsetInNanos", ignore_serialize: true, http: {location: :query, wire: "endTimeOffsetInNanos"}

    # **Required.**
    # The quality of the asset property value. You can use this parameter as
    # a filter to choose only the asset property values that have a specific
    # quality.
    member quality : (AWS::IoTSiteWise::Quality | ::String), "quality", converter: AWS::IoTSiteWise::Converters::Quality, ignore_serialize: true, required: true, http: {location: :query, wire: "quality"}

    # **Required.**
    # The time interval in seconds over which to interpolate data. Each
    # interval starts when the previous one ends.
    member interval_in_seconds : ::Int64, "intervalInSeconds", ignore_serialize: true, required: true, http: {location: :query, wire: "intervalInSeconds"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request. If
    # not specified, the default value is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The interpolation type.
    #
    # Valid values: `LINEAR_INTERPOLATION | LOCF_INTERPOLATION`
    #
    # - `LINEAR_INTERPOLATION` – Estimates missing data using [linear
    #   interpolation](https://en.wikipedia.org/wiki/Linear_interpolation).
    #   For example, you can use this operation to return the interpolated
    #   temperature values for a wind turbine every 24 hours over a duration
    #   of 7 days. If the interpolation starts July 1, 2021, at 9 AM, IoT
    #   SiteWise returns the first interpolated value on July 2, 2021, at 9
    #   AM, the second interpolated value on July 3, 2021, at 9 AM, and so
    #   on.
    # - `LOCF_INTERPOLATION` – Estimates missing data using last
    #   observation carried forward interpolation If no data point is found
    #   for an interval, IoT SiteWise returns the last observed data point
    #   for the previous interval and carries forward this interpolated
    #   value until a new data point is found. For example, you can get the
    #   state of an on-off valve every 24 hours over a duration of 7 days.
    #   If the interpolation starts July 1, 2021, at 9 AM, IoT SiteWise
    #   returns the last observed data point between July 1, 2021, at 9 AM
    #   and July 2, 2021, at 9 AM as the first interpolated value. If a data
    #   point isn't found after 9 AM on July 2, 2021, IoT SiteWise uses the
    #   same interpolated value for the rest of the days.
    member type_ : ::String, "type", ignore_serialize: true, required: true, http: {location: :query, wire: "type"}

    # The query interval for the window, in seconds. IoT SiteWise computes
    # each interpolated value by using data points from the timestamp of
    # each interval, minus the window to the timestamp of each interval plus
    # the window. If not specified, the window ranges between the start time
    # minus the interval and the end time plus the interval.
    #
    # **Note:**
    #
    # - If you specify a value for the `intervalWindowInSeconds` parameter,
    #   the value for the `type` parameter must be `LINEAR_INTERPOLATION`.
    # - If a data point isn't found during the specified query window, IoT
    #   SiteWise won't return an interpolated value for the interval. This
    #   indicates that there's a gap in the ingested data points.
    #
    # For example, you can get the interpolated temperature values for a
    # wind turbine every 24 hours over a duration of 7 days. If the
    # interpolation starts on July 1, 2021, at 9 AM with a window of 2
    # hours, IoT SiteWise uses the data points from 7 AM (9 AM minus 2
    # hours) to 11 AM (9 AM plus 2 hours) on July 2, 2021 to compute the
    # first interpolated value. Next, IoT SiteWise uses the data points from
    # 7 AM (9 AM minus 2 hours) to 11 AM (9 AM plus 2 hours) on July 3, 2021
    # to compute the second interpolated value, and so on.
    member interval_window_in_seconds : ::Int64, "intervalWindowInSeconds", ignore_serialize: true, http: {location: :query, wire: "intervalWindowInSeconds"}

    define_shape_methods
  end

  class GetInterpolatedAssetPropertyValuesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested interpolated values.
    member interpolated_asset_property_values : ::Array(AWS::IoTSiteWise::InterpolatedAssetPropertyValue), "interpolatedAssetPropertyValues", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetQueryResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace associated with the query.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The unique identifier for the query execution.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    # The maximum number of results to return for each paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Contains the response for the GetQueryResults operation.
  class GetQueryResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of column metadata for the query results. Each entry contains
    # the column name and data type. Present when the query status is
    # COMPLETED.
    member column_info : ::Array(AWS::IoTSiteWise::ColumnInformation), "columnInfo"

    # The result rows. Each row is a list of string column values,
    # positional to match the columnInfo order. Present when the query
    # status is COMPLETED.
    member rows : ::Array(::Array(::String?)), "rows"

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for the GetSearchResults operation.
  class GetSearchResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the search whose results are retrieved.
    member search_id : ::String, "searchId", ignore_serialize: true, required: true, http: {location: :label, wire: "searchId"}

    # **Required.**
    # The name of the workspace the search belongs to.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # The maximum number of results to return in a single page. Valid range
    # is 1 to 10,000; if omitted, a service-defined default is used.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned by a previous GetSearchResults call.
    # Provide it to retrieve the next page of results; omit it to retrieve
    # the first page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Output of the GetSearchResults operation.
  class GetSearchResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A page of search results, ordered by descending relevance score.
    member search_results : ::Array(AWS::IoTSiteWise::SearchResult), "searchResults", required: true

    # The pagination token to use in a subsequent GetSearchResults call to
    # retrieve the next page. Absent when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Contains details for a gateway that runs on IoT Greengrass. To create a
  # gateway that runs on IoT Greengrass, you must add the IoT SiteWise
  # connector to a Greengrass group and deploy it. Your Greengrass group
  # must also have permissions to upload data to IoT SiteWise. For more
  # information, see [Ingesting data using a
  # gateway](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/gateway-connector.html)
  # in the *IoT SiteWise User Guide*.
  class Greengrass
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the Greengrass group. For more information about how to find a
    # group's ARN, see
    # [ListGroups](https://docs.aws.amazon.com/greengrass/v1/apireference/listgroups-get.html)
    # and
    # [GetGroup](https://docs.aws.amazon.com/greengrass/v1/apireference/getgroup-get.html)
    # in the *IoT Greengrass V1 API Reference*.
    member group_arn : ::String, "groupArn", required: true

    define_shape_methods
  end

  # Contains details for a gateway that runs on IoT Greengrass V2. To create
  # a gateway that runs on IoT Greengrass V2, you must deploy the IoT
  # SiteWise Edge component to your gateway device. Your [Greengrass device
  # role](https://docs.aws.amazon.com/greengrass/v2/developerguide/device-service-role.html)
  # must use the `AWSIoTSiteWiseEdgeAccess` policy. For more information,
  # see [Using IoT SiteWise at the
  # edge](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/sw-gateways.html)
  # in the *IoT SiteWise User Guide*.
  class GreengrassV2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the IoT thing for your IoT Greengrass V2 core device.
    member core_device_thing_name : ::String, "coreDeviceThingName", required: true

    # The operating system of the core device in IoT Greengrass V2.
    # Specifying the operating system is required for MQTT-enabled, V3
    # gateways (`gatewayVersion` `3`) and not applicable for Classic stream,
    # V2 gateways (`gatewayVersion` `2`).
    member core_device_operating_system : (AWS::IoTSiteWise::CoreDeviceOperatingSystem | ::String), "coreDeviceOperatingSystem", converter: AWS::IoTSiteWise::Converters::CoreDeviceOperatingSystem

    define_shape_methods
  end

  # Contains information for a group identity in an access policy.
  class GroupIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IAM Identity Center ID of the group.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  # Maps a hierarchy from an interface asset model to a hierarchy in the
  # asset model where the interface is applied.
  class HierarchyMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the hierarchy in the asset model where the interface is
    # applied.
    member asset_model_hierarchy_id : ::String, "assetModelHierarchyId", required: true

    # **Required.**
    # The ID of the hierarchy in the interface asset model.
    member interface_asset_model_hierarchy_id : ::String, "interfaceAssetModelHierarchyId", required: true

    define_shape_methods
  end

  # Contains information about an Identity and Access Management role. For
  # more information, see [IAM
  # roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html)
  # in the *IAM User Guide*.
  class IAMRoleIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the IAM role. For more information, see [IAM
    # ARNs](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html)
    # in the *IAM User Guide*.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  # Contains information about an Identity and Access Management user.
  class IAMUserIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the IAM user. For more information, see [IAM
    # ARNs](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # If you delete the IAM user, access policies that contain this identity
    # include an empty `arn`. You can delete the access policy for the IAM
    # user that no longer exists.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  # Contains an identity that can access an IoT SiteWise Monitor resource.
  #
  # **Note:**
  #
  # Currently, you can't use Amazon Web Services API operations to retrieve
  # IAM Identity Center identity IDs. You can find the IAM Identity Center
  # identity IDs in the URL of user and group pages in the [IAM Identity
  # Center console](https://console.aws.amazon.com/singlesignon).
  class Identity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An IAM Identity Center user identity.
    member user : AWS::IoTSiteWise::UserIdentity, "user"

    # An IAM Identity Center group identity.
    member group : AWS::IoTSiteWise::GroupIdentity, "group"

    # An IAM user identity.
    member iam_user : AWS::IoTSiteWise::IAMUserIdentity, "iamUser"

    # An IAM role identity.
    member iam_role : AWS::IoTSiteWise::IAMRoleIdentity, "iamRole"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::IdentityType, IdentityType,
    {User, "USER", ""},
    {Group, "GROUP", ""},
    {Iam, "IAM", ""},
  )

  # Contains an image that is one of the following:
  #
  # - An image file. Choose this option to upload a new image.
  # - The ID of an existing image. Choose this option to keep an existing
  #   image.
  class Image
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of an existing image. Specify this parameter to keep an
    # existing image.
    member id : ::String, "id"

    member file : AWS::IoTSiteWise::ImageFile, "file"

    define_shape_methods
  end

  # Contains an image file.
  class ImageFile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The image file contents, represented as a base64-encoded string. The
    # file size must be less than 1 MB.
    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The file type of the image.
    member type_ : (AWS::IoTSiteWise::ImageFileType | ::String), "type", converter: AWS::IoTSiteWise::Converters::ImageFileType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ImageFileType, ImageFileType,
    {Png, "PNG", ""},
  )

  # Contains an image that is uploaded to IoT SiteWise and available at a
  # URL.
  class ImageLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the image.
    member id : ::String, "id", required: true

    # **Required.**
    # The URL where the image is available. The URL is valid for 15 minutes
    # so that you can view and download the image
    member url : ::String, "url", required: true

    define_shape_methods
  end

  # Contains information about the relationship between an asset model and
  # an interface asset model that is applied to it.
  class InterfaceRelationship
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asset model that has the interface applied to it.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  # Contains summary information about an interface relationship, which
  # defines how an interface is applied to an asset model. This summary
  # provides the essential identifiers needed to retrieve detailed
  # information about the relationship.
  class InterfaceRelationshipSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asset model that has the interface applied to it.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  # Contains summary information about an interface that a property belongs
  # to.
  class InterfaceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the interface asset model that contains this property.
    member interface_asset_model_id : ::String, "interfaceAssetModelId", required: true

    # **Required.**
    # The ID of the property in the interface asset model that corresponds
    # to this property.
    member interface_asset_model_property_id : ::String, "interfaceAssetModelPropertyId", required: true

    define_shape_methods
  end

  struct InternalFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # IoT SiteWise can't process your request right now. Try again later.
  class InternalFailureException < ServiceError
    json_error InternalFailureExceptionPayload, message: message, message_key: "message"
  end

  # Contains information about an interpolated asset property value.
  class InterpolatedAssetPropertyValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member timestamp : AWS::IoTSiteWise::TimeInNanos, "timestamp", required: true

    # **Required.**
    member value : AWS::IoTSiteWise::Variant, "value", required: true

    define_shape_methods
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request isn't valid. This can occur if your request contains
  # malformed JSON or unsupported characters. Check your request and try
  # again.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "message"
  end

  # This contains the SiteWise Assistant's response and the corresponding
  # citation.
  class InvocationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text message of the SiteWise Assistant's response.
    member message : ::String, "message"

    # A list of citations, and related information for the SiteWise
    # Assistant's response.
    member citations : ::Array(AWS::IoTSiteWise::Citation), "citations"

    define_shape_methods
  end

  class InvokeAssistantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID assigned to a conversation. IoT SiteWise automatically
    # generates a unique ID for you, and this parameter is never required.
    # However, if you prefer to have your own ID, you must specify it here
    # in UUID format. If you specify your own ID, it must be globally
    # unique.
    member conversation_id : ::String, "conversationId"

    # **Required.**
    # A text message sent to the SiteWise Assistant by the user.
    member message : ::String, "message", required: true

    # Specifies if to turn trace on or not. It is used to track the SiteWise
    # Assistant's reasoning, and data access process.
    member enable_trace : ::Bool, "enableTrace"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " conversation_id="
      @conversation_id.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ", enable_trace="
      @enable_trace.inspect(io)
      io << ">"
    end
  end

  class InvokeAssistantResponse
    include ::JSON::Serializable

    # **Required.**
    @[::JSON::Field(key: "body", ignore: true)]
    @body : ::AWS::Core::EventStream::EventStream(AWS::IoTSiteWise::ResponseStream::Type)? = nil
    define_field_accessors(body, ::AWS::Core::EventStream::EventStream(AWS::IoTSiteWise::ResponseStream::Type))

    # **Required.**
    # The ID of the conversation, in UUID format. This ID uniquely
    # identifies the conversation within IoT SiteWise.
    @[::JSON::Field(key: "conversationId", ignore_serialize: true)]
    @conversation_id : ::String? = nil
    define_field_accessors(conversation_id, ::String)

    def initialize(
      @body : ::AWS::Core::EventStream::EventStream(AWS::IoTSiteWise::ResponseStream::Type)? = nil,
      @conversation_id : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @conversation_id = "" if @conversation_id.nil?
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::IoTSiteWise::ResponseStream::Type)) : self
      result = new
      result.body = event_stream
      result.conversation_id = AWS::Core::HttpField.from_header(response.headers["x-amz-iotsitewise-assistant-conversation-id"]?, ::String)
      result
    end
  end

  # Contains the configuration information of a job, such as the file format
  # used to save data in Amazon S3.
  class JobConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The file format of the data in S3.
    member file_format : AWS::IoTSiteWise::FileFormat, "fileFormat"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::JobStatus, JobStatus,
    {Pending, "PENDING", ""},
    {Cancelled, "CANCELLED", ""},
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {CompletedWithFailures, "COMPLETED_WITH_FAILURES", ""},
  )

  # Contains the job summary information.
  class JobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the job.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique name that helps identify the job request.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the bulk import job can be one of following values:
    #
    # - `PENDING` – IoT SiteWise is waiting for the current bulk import
    #   job to finish.
    # - `CANCELLED` – The bulk import job has been canceled.
    # - `RUNNING` – IoT SiteWise is processing your request to import your
    #   data from Amazon S3.
    # - `COMPLETED` – IoT SiteWise successfully completed your request to
    #   import data from Amazon S3.
    # - `FAILED` – IoT SiteWise couldn't process your request to import
    #   data from Amazon S3. You can use logs saved in the specified error
    #   report location in Amazon S3 to troubleshoot issues.
    # - `COMPLETED_WITH_FAILURES` – IoT SiteWise completed your request to
    #   import data from Amazon S3 with errors. You can use logs saved in
    #   the specified error report location in Amazon S3 to troubleshoot
    #   issues.
    member status : (AWS::IoTSiteWise::JobStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::JobStatus, required: true

    define_shape_methods
  end

  # The type of enrichment job, derived from the job configuration union
  # member
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::JobType, JobType,
    {EventDetection, "EVENT_DETECTION", ""},
  )

  # The source details for the Kendra dataset source.
  class KendraSourceDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `knowledgeBaseArn` details for the Kendra dataset source.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The `roleARN` details for the Kendra dataset source.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You've reached the quota for a resource. For example, this can occur if
  # you're trying to associate more than the allowed number of child assets
  # or attempting to create more than the allowed number of properties for
  # an asset model.
  #
  # For more information, see
  # [Quotas](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html)
  # in the *IoT SiteWise User Guide*.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListAccessPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of identity (IAM Identity Center user, IAM Identity Center
    # group, or IAM user). This parameter is required if you specify
    # `identityId`.
    member identity_type : (AWS::IoTSiteWise::IdentityType | ::String), "identityType", converter: AWS::IoTSiteWise::Converters::IdentityType, ignore_serialize: true, http: {location: :query, wire: "identityType"}

    # The ID of the identity. This parameter is required if you specify
    # `USER` or `GROUP` for `identityType`.
    member identity_id : ::String, "identityId", ignore_serialize: true, http: {location: :query, wire: "identityId"}

    # The type of resource (portal or project). This parameter is required
    # if you specify `resourceId`.
    member resource_type : (AWS::IoTSiteWise::ResourceType | ::String), "resourceType", converter: AWS::IoTSiteWise::Converters::ResourceType, ignore_serialize: true, http: {location: :query, wire: "resourceType"}

    # The ID of the resource. This parameter is required if you specify
    # `resourceType`.
    member resource_id : ::String, "resourceId", ignore_serialize: true, http: {location: :query, wire: "resourceId"}

    # The ARN of the IAM user. For more information, see [IAM
    # ARNs](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html)
    # in the *IAM User Guide*. This parameter is required if you specify
    # `IAM` for `identityType`.
    member iam_arn : ::String, "iamArn", ignore_serialize: true, http: {location: :query, wire: "iamArn"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    #
    # Default: 50
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAccessPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes each access policy.
    member access_policy_summaries : ::Array(AWS::IoTSiteWise::AccessPolicySummary), "accessPolicySummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of resource.
    member target_resource_type : (AWS::IoTSiteWise::TargetResourceType | ::String), "targetResourceType", converter: AWS::IoTSiteWise::Converters::TargetResourceType, ignore_serialize: true, required: true, http: {location: :query, wire: "targetResourceType"}

    # **Required.**
    # The ID of the target resource.
    member target_resource_id : ::String, "targetResourceId", ignore_serialize: true, required: true, http: {location: :query, wire: "targetResourceId"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The type of the resolved resource.
    member resolve_to_resource_type : (AWS::IoTSiteWise::ResolveToResourceType | ::String), "resolveToResourceType", converter: AWS::IoTSiteWise::Converters::ResolveToResourceType, ignore_serialize: true, http: {location: :query, wire: "resolveToResourceType"}

    # The ID of the resolved resource.
    member resolve_to_resource_id : ::String, "resolveToResourceId", ignore_serialize: true, http: {location: :query, wire: "resolveToResourceId"}

    define_shape_methods
  end

  class ListActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes the actions associated with the specified
    # asset.
    member action_summaries : ::Array(AWS::IoTSiteWise::ActionSummary), "actionSummaries", required: true

    # **Required.**
    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken", required: true

    define_shape_methods
  end

  class ListApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of results to return
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Next Page Token
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of applications
    member applications : ::Array(AWS::IoTSiteWise::ApplicationSummary), "applications", required: true

    # Next Page Token
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssetModelCompositeModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset model. This can be either the actual ID in UUID
    # format, or else `externalId:` followed by the external ID, if it has
    # one. For more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_model_id : ::String, "assetModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetModelId"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    #
    # Default: 50
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The version alias that specifies the latest or active version of the
    # asset model. The details are returned in the response. The default
    # value is `LATEST`. See [Asset model
    # versions](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/model-active-version.html)
    # in the *IoT SiteWise User Guide*.
    member asset_model_version : ::String, "assetModelVersion", ignore_serialize: true, http: {location: :query, wire: "assetModelVersion"}

    define_shape_methods
  end

  class ListAssetModelCompositeModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes each composite model.
    member asset_model_composite_model_summaries : ::Array(AWS::IoTSiteWise::AssetModelCompositeModelSummary), "assetModelCompositeModelSummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ListAssetModelPropertiesFilter, ListAssetModelPropertiesFilter,
    {All, "ALL", ""},
    {Base, "BASE", ""},
  )

  class ListAssetModelPropertiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset model. This can be either the actual ID in UUID
    # format, or else `externalId:` followed by the external ID, if it has
    # one. For more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_model_id : ::String, "assetModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetModelId"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request. If
    # not specified, the default value is 50.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Filters the requested list of asset model properties. You can choose
    # one of the following options:
    #
    # - `ALL` – The list includes all asset model properties for a given
    #   asset model ID.
    # - `BASE` – The list includes only base asset model properties for a
    #   given asset model ID.
    #
    # Default: `BASE`
    member filter : (AWS::IoTSiteWise::ListAssetModelPropertiesFilter | ::String), "filter", converter: AWS::IoTSiteWise::Converters::ListAssetModelPropertiesFilter, ignore_serialize: true, http: {location: :query, wire: "filter"}

    # The version alias that specifies the latest or active version of the
    # asset model. The details are returned in the response. The default
    # value is `LATEST`. See [Asset model
    # versions](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/model-active-version.html)
    # in the *IoT SiteWise User Guide*.
    member asset_model_version : ::String, "assetModelVersion", ignore_serialize: true, http: {location: :query, wire: "assetModelVersion"}

    define_shape_methods
  end

  class ListAssetModelPropertiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes the properties associated with the specified
    # asset model.
    member asset_model_property_summaries : ::Array(AWS::IoTSiteWise::AssetModelPropertySummary), "assetModelPropertySummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssetModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of asset model. If you don't provide an `assetModelTypes`,
    # all types of asset models are returned.
    #
    # - **ASSET_MODEL** – An asset model that you can use to create
    #   assets. Can't be included as a component in another asset model.
    # - **COMPONENT_MODEL** – A reusable component that you can include in
    #   the composite models of other asset models. You can't create assets
    #   directly from this type of asset model.
    # - **INTERFACE** – An interface is a type of model that defines a
    #   standard structure that can be applied to different asset models.
    member asset_model_types : ::Array((AWS::IoTSiteWise::AssetModelType | ::String)), "assetModelTypes", converter: ::JSON::ArrayConverter(AWS::IoTSiteWise::Converters::AssetModelType), ignore_serialize: true, http: {location: :query, wire: "assetModelTypes", list: true}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    #
    # Default: 50
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The version alias that specifies the latest or active version of the
    # asset model. The details are returned in the response. The default
    # value is `LATEST`. See [Asset model
    # versions](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/model-active-version.html)
    # in the *IoT SiteWise User Guide*.
    member asset_model_version : ::String, "assetModelVersion", ignore_serialize: true, http: {location: :query, wire: "assetModelVersion"}

    define_shape_methods
  end

  class ListAssetModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes each asset model.
    member asset_model_summaries : ::Array(AWS::IoTSiteWise::AssetModelSummary), "assetModelSummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ListAssetPropertiesFilter, ListAssetPropertiesFilter,
    {All, "ALL", ""},
    {Base, "BASE", ""},
  )

  class ListAssetPropertiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset. This can be either the actual ID in UUID format,
    # or else `externalId:` followed by the external ID, if it has one. For
    # more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request. If
    # not specified, the default value is 50.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Filters the requested list of asset properties. You can choose one of
    # the following options:
    #
    # - `ALL` – The list includes all asset properties for a given asset
    #   model ID.
    # - `BASE` – The list includes only base asset properties for a given
    #   asset model ID.
    #
    # Default: `BASE`
    member filter : (AWS::IoTSiteWise::ListAssetPropertiesFilter | ::String), "filter", converter: AWS::IoTSiteWise::Converters::ListAssetPropertiesFilter, ignore_serialize: true, http: {location: :query, wire: "filter"}

    define_shape_methods
  end

  class ListAssetPropertiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes the properties associated with the specified
    # asset.
    member asset_property_summaries : ::Array(AWS::IoTSiteWise::AssetPropertySummary), "assetPropertySummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssetRelationshipsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset. This can be either the actual ID in UUID format,
    # or else `externalId:` followed by the external ID, if it has one. For
    # more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # **Required.**
    # The type of traversal to use to identify asset relationships. Choose
    # the following option:
    #
    # - `PATH_TO_ROOT` – Identify the asset's parent assets up to the root
    #   asset. The asset that you specify in `assetId` is the first result
    #   in the list of `assetRelationshipSummaries`, and the root asset is
    #   the last result.
    member traversal_type : (AWS::IoTSiteWise::TraversalType | ::String), "traversalType", converter: AWS::IoTSiteWise::Converters::TraversalType, ignore_serialize: true, required: true, http: {location: :query, wire: "traversalType"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAssetRelationshipsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes each asset relationship.
    member asset_relationship_summaries : ::Array(AWS::IoTSiteWise::AssetRelationshipSummary), "assetRelationshipSummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ListAssetsFilter, ListAssetsFilter,
    {All, "ALL", ""},
    {TopLevel, "TOP_LEVEL", ""},
  )

  class ListAssetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    #
    # Default: 50
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The ID of the asset model by which to filter the list of assets. This
    # parameter is required if you choose `ALL` for `filter`. This can be
    # either the actual ID in UUID format, or else `externalId:` followed by
    # the external ID, if it has one. For more information, see [Referencing
    # objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_model_id : ::String, "assetModelId", ignore_serialize: true, http: {location: :query, wire: "assetModelId"}

    # The filter for the requested list of assets. Choose one of the
    # following options:
    #
    # - `ALL` – The list includes all assets for a given asset model ID.
    #   The `assetModelId` parameter is required if you filter by `ALL`.
    # - `TOP_LEVEL` – The list includes only top-level assets in the asset
    #   hierarchy tree.
    #
    # Default: `ALL`
    member filter : (AWS::IoTSiteWise::ListAssetsFilter | ::String), "filter", converter: AWS::IoTSiteWise::Converters::ListAssetsFilter, ignore_serialize: true, http: {location: :query, wire: "filter"}

    define_shape_methods
  end

  class ListAssetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes each asset.
    member asset_summaries : ::Array(AWS::IoTSiteWise::AssetSummary), "assetSummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssociatedAssetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset to query. This can be either the actual ID in UUID
    # format, or else `externalId:` followed by the external ID, if it has
    # one. For more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # (Optional) If you don't provide a `hierarchyId`, all the immediate
    # assets in the `traversalDirection` will be returned.
    #
    # The ID of the hierarchy by which child assets are associated to the
    # asset. (This can be either the actual ID in UUID format, or else
    # `externalId:` followed by the external ID, if it has one. For more
    # information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.)
    #
    # For more information, see [Asset
    # hierarchies](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-hierarchies.html)
    # in the *IoT SiteWise User Guide*.
    member hierarchy_id : ::String, "hierarchyId", ignore_serialize: true, http: {location: :query, wire: "hierarchyId"}

    # The direction to list associated assets. Choose one of the following
    # options:
    #
    # - `CHILD` – The list includes all child assets associated to the
    #   asset.
    # - `PARENT` – The list includes the asset's parent asset.
    #
    # Default: `CHILD`
    member traversal_direction : (AWS::IoTSiteWise::TraversalDirection | ::String), "traversalDirection", converter: AWS::IoTSiteWise::Converters::TraversalDirection, ignore_serialize: true, http: {location: :query, wire: "traversalDirection"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    #
    # Default: 50
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAssociatedAssetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes the associated assets.
    member asset_summaries : ::Array(AWS::IoTSiteWise::AssociatedAssetsSummary), "assetSummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ListBulkImportJobsFilter, ListBulkImportJobsFilter,
    {All, "ALL", ""},
    {Pending, "PENDING", ""},
    {Running, "RUNNING", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
    {CompletedWithFailures, "COMPLETED_WITH_FAILURES", ""},
    {Completed, "COMPLETED", ""},
  )

  class ListBulkImportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # You can use a filter to select the bulk import jobs that you want to
    # retrieve.
    member filter : (AWS::IoTSiteWise::ListBulkImportJobsFilter | ::String), "filter", converter: AWS::IoTSiteWise::Converters::ListBulkImportJobsFilter, ignore_serialize: true, http: {location: :query, wire: "filter"}

    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, http: {location: :query, wire: "workspaceName"}

    define_shape_methods
  end

  class ListBulkImportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One or more job summaries to list.
    member job_summaries : ::Array(AWS::IoTSiteWise::JobSummary), "jobSummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCompositionRelationshipsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset model. This can be either the actual ID in UUID
    # format, or else `externalId:` followed by the external ID, if it has
    # one. For more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_model_id : ::String, "assetModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetModelId"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    #
    # Default: 50
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListCompositionRelationshipsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes each composition relationship.
    member composition_relationship_summaries : ::Array(AWS::IoTSiteWise::CompositionRelationshipSummary), "compositionRelationshipSummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListComputationModelDataBindingUsagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A filter used to limit the returned data binding usages based on
    # specific data binding values. You can filter by asset, asset model,
    # asset property, or asset model property to find all computation models
    # using these specific data sources.
    member data_binding_value_filter : AWS::IoTSiteWise::DataBindingValueFilter, "dataBindingValueFilter", required: true

    # The token used for the next set of paginated results.
    member next_token : ::String, "nextToken"

    # The maximum number of results returned for each paginated request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListComputationModelDataBindingUsagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of summaries describing the data binding usages across
    # computation models. Each summary includes the computation model IDs
    # and the matched data binding details.
    member data_binding_usage_summaries : ::Array(AWS::IoTSiteWise::ComputationModelDataBindingUsageSummary), "dataBindingUsageSummaries", required: true

    # The token for the next set of paginated results, or null if there are
    # no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListComputationModelResolveToResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the computation model for which to list resolved resources.
    member computation_model_id : ::String, "computationModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "computationModelId"}

    # The token used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results returned for each paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListComputationModelResolveToResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of summaries describing the distinct resources that this
    # computation model resolves to when actions were executed.
    member computation_model_resolve_to_resource_summaries : ::Array(AWS::IoTSiteWise::ComputationModelResolveToResourceSummary), "computationModelResolveToResourceSummaries", required: true

    # The token for the next set of paginated results, or null if there are
    # no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListComputationModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of computation model. If a `computationModelType` is not
    # provided, all types of computation models are returned.
    member computation_model_type : (AWS::IoTSiteWise::ComputationModelType | ::String), "computationModelType", converter: AWS::IoTSiteWise::Converters::ComputationModelType, ignore_serialize: true, http: {location: :query, wire: "computationModelType"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListComputationModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list summarizing each computation model.
    member computation_model_summaries : ::Array(AWS::IoTSiteWise::ComputationModelSummary), "computationModelSummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDashboardsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the project.
    member project_id : ::String, "projectId", ignore_serialize: true, required: true, http: {location: :query, wire: "projectId"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    #
    # Default: 50
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListDashboardsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes each dashboard in the project.
    member dashboard_summaries : ::Array(AWS::IoTSiteWise::DashboardSummary), "dashboardSummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDatasetDataSegmentRelationshipsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the session dataset to list data segment relationships for.
    member dataset_id : ::String, "datasetId", ignore_serialize: true, required: true, http: {location: :label, wire: "datasetId"}

    # **Required.**
    # The name of the workspace that contains the dataset.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :query, wire: "workspaceName"}

    # The maximum number of results to return for each paginated request.
    # Default: 50.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDatasetDataSegmentRelationshipsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes each data segment relationship.
    member data_segment_relationship_summaries : ::Array(AWS::IoTSiteWise::DataSegmentRelationshipSummary), "dataSegmentRelationshipSummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDatasetDataSegmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the dataset.
    member dataset_id : ::String, "datasetId", ignore_serialize: true, required: true, http: {location: :label, wire: "datasetId"}

    # **Required.**
    # The name of the workspace that contains the dataset.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :query, wire: "workspaceName"}

    # The version of the dataset to list data segments for.
    member dataset_version : ::String, "datasetVersion", ignore_serialize: true, http: {location: :query, wire: "datasetVersion"}

    # The maximum number of results to return for each paginated request.
    # Default: 50.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDatasetDataSegmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes each data segment.
    member data_segments : ::Array(AWS::IoTSiteWise::DataSegmentSummary), "dataSegments", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Request to list dataset export jobs for a workspace.
  class ListDatasetExportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace whose dataset export jobs should be listed.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # The optional filter that returns only jobs matching the given filter
    # value. Defaults to ALL.
    member filter : (AWS::IoTSiteWise::DatasetExportJobFilter | ::String), "filter", converter: AWS::IoTSiteWise::Converters::DatasetExportJobFilter, ignore_serialize: true, http: {location: :query, wire: "filter"}

    # The maximum number of results to return for each paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Response for list dataset export jobs request.
  class ListDatasetExportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of dataset export job summaries.
    member jobs : ::Array(AWS::IoTSiteWise::ExportJobSummary), "jobs", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDatasetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of data source for the dataset.
    member source_type : (AWS::IoTSiteWise::DatasetSourceType | ::String), "sourceType", converter: AWS::IoTSiteWise::Converters::DatasetSourceType, ignore_serialize: true, required: true, http: {location: :query, wire: "sourceType"}

    # The name of the workspace to filter datasets by.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, http: {location: :query, wire: "workspaceName"}

    # The type of dataset to filter by: a session dataset, a curated
    # dataset, or a connection to an external datasource.
    member dataset_type : (AWS::IoTSiteWise::DatasetTypeEnum | ::String), "datasetType", converter: AWS::IoTSiteWise::Converters::DatasetTypeEnum, ignore_serialize: true, http: {location: :query, wire: "datasetType"}

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListDatasetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes the dataset response.
    member dataset_summaries : ::Array(AWS::IoTSiteWise::DatasetSummary), "datasetSummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    # The name of the workspace.
    member workspace_name : ::String, "workspaceName"

    define_shape_methods
  end

  class ListEnrichmentJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the IoT SiteWise workspace to list enrichment jobs from.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # Filter jobs by dataset ID. Returns only jobs analyzing data from the
    # specified dataset.
    member dataset_id : ::String, "datasetId", ignore_serialize: true, http: {location: :query, wire: "datasetId"}

    # Filter by property alias (human-readable sensor name). Specify either
    # propertyAlias or timeSeriesId, but not both. Returns only jobs
    # analyzing the specified property alias.
    member property_alias : ::String, "propertyAlias", ignore_serialize: true, http: {location: :query, wire: "propertyAlias"}

    # Filter by time series ID (system identifier). Specify either
    # timeSeriesId or propertyAlias, but not both. Returns only jobs
    # analyzing the specified time series.
    member time_series_id : ::String, "timeSeriesId", ignore_serialize: true, http: {location: :query, wire: "timeSeriesId"}

    # Filter by job status. Returns only jobs in the specified status. Use
    # RUNNING to find active jobs, or FAILED to identify jobs requiring
    # attention.
    member status : (AWS::IoTSiteWise::EnrichmentJobStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::EnrichmentJobStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # Filter by enrichment job type. Currently only EVENT_DETECTION is
    # supported. Use this filter to future-proof queries when additional job
    # types are added.
    member job_type : (AWS::IoTSiteWise::JobType | ::String), "jobType", converter: AWS::IoTSiteWise::Converters::JobType, ignore_serialize: true, http: {location: :query, wire: "jobType"}

    # The exclusive start of the date range for filtering jobs by creation
    # time. Jobs created after this timestamp are included. Use ISO 8601
    # format (e.g., 2024-01-01T00:00:00Z).
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "startDate"}

    # The inclusive end of the date range for filtering jobs by creation
    # time. Jobs created on or before this timestamp are included. Use ISO
    # 8601 format (e.g., 2024-01-31T23:59:59Z).
    member end_date : ::Time, "endDate", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "endDate"}

    # Maximum number of jobs to return per page. Defaults to 50 if not
    # specified. Use smaller values for faster responses, larger values to
    # reduce API calls.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token from a previous ListEnrichmentJobs response. Include
    # this token to retrieve the next page of results. Omit for the first
    # request.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListEnrichmentJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Array of job summaries matching the filter criteria, ordered by
    # creation time descending (newest first). Each summary includes key
    # identifiers (jobId, datasetId, propertyAlias/timeSeriesId) and status
    # information without the full job configuration. Use
    # DescribeEnrichmentJob to retrieve complete details.
    member jobs : ::Array(AWS::IoTSiteWise::EnrichmentJobSummary), "jobs", required: true

    # Pagination token to retrieve the next page of results. If present,
    # more jobs exist that match the filter criteria. Include this token in
    # a subsequent ListEnrichmentJobs request to retrieve the next page. If
    # absent, you have retrieved all matching jobs.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the target resource.
    member target_resource_type : (AWS::IoTSiteWise::TargetResourceType | ::String), "targetResourceType", converter: AWS::IoTSiteWise::Converters::TargetResourceType, ignore_serialize: true, required: true, http: {location: :query, wire: "targetResourceType"}

    # **Required.**
    # The ID of the target resource.
    member target_resource_id : ::String, "targetResourceId", ignore_serialize: true, required: true, http: {location: :query, wire: "targetResourceId"}

    # The type of the resolved resource.
    member resolve_to_resource_type : (AWS::IoTSiteWise::ResolveToResourceType | ::String), "resolveToResourceType", converter: AWS::IoTSiteWise::Converters::ResolveToResourceType, ignore_serialize: true, http: {location: :query, wire: "resolveToResourceType"}

    # The ID of the resolved resource.
    member resolve_to_resource_id : ::String, "resolveToResourceId", ignore_serialize: true, http: {location: :query, wire: "resolveToResourceId"}

    # The token used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results returned for each paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The type of action exectued.
    member action_type : ::String, "actionType", ignore_serialize: true, http: {location: :query, wire: "actionType"}

    define_shape_methods
  end

  class ListExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains the list of execution summaries of the computation models.
    member execution_summaries : ::Array(AWS::IoTSiteWise::ExecutionSummary), "executionSummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListGatewaysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    #
    # Default: 50
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListGatewaysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes each gateway.
    member gateway_summaries : ::Array(AWS::IoTSiteWise::GatewaySummary), "gatewaySummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListInterfaceRelationshipsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the interface asset model. This can be either the actual ID
    # in UUID format, or else externalId: followed by the external ID.
    member interface_asset_model_id : ::String, "interfaceAssetModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "interfaceAssetModelId"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    # Default: 50
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListInterfaceRelationshipsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes each interface relationship.
    member interface_relationship_summaries : ::Array(AWS::IoTSiteWise::InterfaceRelationshipSummary), "interfaceRelationshipSummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Request structure for ListPipelineExecutions operation.
  class ListPipelineExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The name of the pipeline.
    member pipeline_name : ::String, "pipelineName", ignore_serialize: true, required: true, http: {location: :label, wire: "pipelineName"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per request. This is an upper
    # bound; the actual number of results may be less. Default: 50.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Filter by execution state. If not specified, executions in all states
    # are returned.
    member state : (AWS::IoTSiteWise::PipelineExecutionState | ::String), "state", converter: AWS::IoTSiteWise::Converters::PipelineExecutionState, ignore_serialize: true, http: {location: :query, wire: "state"}

    # Inclusive lower bound on execution start time (ISO-8601). Only
    # executions with startTime >= startTimeAfter are returned. Cannot be
    # combined with endTimeAfter or endTimeBefore.
    member start_time_after : ::Time, "startTimeAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "startTimeAfter"}

    # Exclusive upper bound on execution start time (ISO-8601). Only
    # executions with startTime < startTimeBefore are returned. Cannot be
    # combined with endTimeAfter or endTimeBefore.
    member start_time_before : ::Time, "startTimeBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "startTimeBefore"}

    # Inclusive lower bound on execution end time (ISO-8601). Only
    # executions with endTime >= endTimeAfter are returned. Cannot be
    # combined with startTimeAfter or startTimeBefore. Only matches
    # executions in terminal states.
    member end_time_after : ::Time, "endTimeAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "endTimeAfter"}

    # Exclusive upper bound on execution end time (ISO-8601). Only
    # executions with endTime < endTimeBefore are returned. Cannot be
    # combined with startTimeAfter or startTimeBefore. Only matches
    # executions in terminal states.
    member end_time_before : ::Time, "endTimeBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "endTimeBefore"}

    define_shape_methods
  end

  # Response structure for ListPipelineExecutions operation.
  class ListPipelineExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes each pipeline execution.
    member pipeline_execution_summaries : ::Array(AWS::IoTSiteWise::PipelineExecutionSummary), "pipelineExecutionSummaries", required: true

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Request structure for ListPipelines operation.
  class ListPipelinesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    # Default: 50.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # Response structure for ListPipelines operation.
  class ListPipelinesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes each pipeline in the workspace.
    member pipeline_summaries : ::Array(AWS::IoTSiteWise::PipelineSummary), "pipelineSummaries", required: true

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPortalsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    #
    # Default: 50
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListPortalsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list that summarizes each portal.
    member portal_summaries : ::Array(AWS::IoTSiteWise::PortalSummary), "portalSummaries"

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProjectAssetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the project.
    member project_id : ::String, "projectId", ignore_serialize: true, required: true, http: {location: :label, wire: "projectId"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    #
    # Default: 50
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListProjectAssetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that contains the IDs of each asset associated with the
    # project.
    member asset_ids : ::Array(::String), "assetIds", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProjectsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the portal.
    member portal_id : ::String, "portalId", ignore_serialize: true, required: true, http: {location: :query, wire: "portalId"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    #
    # Default: 50
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListProjectsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes each project in the portal.
    member project_summaries : ::Array(AWS::IoTSiteWise::ProjectSummary), "projectSummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListQueriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace to list queries for.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # An optional filter to return only queries with the specified status.
    # The value must be one of the supported query statuses: SUBMITTED,
    # RUNNING, COMPLETED, FAILED, CANCELED, or CANCELING.
    member filter : ::String, "filter", ignore_serialize: true, http: {location: :query, wire: "filter"}

    # The maximum number of results to return for each paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Contains the response for the ListQueries operation.
  class ListQueriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of query summaries for the workspace.
    member queries : ::Array(AWS::IoTSiteWise::QuerySummary), "queries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Optional filters for ListSearches. When multiple filters are set, a
  # search must match all of them.
  class ListSearchesFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Returns only searches whose status is one of the listed values.
    member status_filter : ::Array((AWS::IoTSiteWise::SearchStatus | ::String)), "statusFilter", converter: ::JSON::ArrayConverter(AWS::IoTSiteWise::Converters::SearchStatus)

    # Returns only searches started at or after this time.
    member started_after : ::Time, "startedAfter", converter: AWS::JSON::EpochSecondsConverter

    # Returns only searches started at or before this time.
    member started_before : ::Time, "startedBefore", converter: AWS::JSON::EpochSecondsConverter

    # Returns only searches whose `groupId` is one of the listed values.
    member group_id_filter : ::Array(::String), "groupIdFilter"

    # Returns only searches whose `searchType` is one of the listed values.
    member search_type_filter : ::Array((AWS::IoTSiteWise::SearchType | ::String)), "searchTypeFilter", converter: ::JSON::ArrayConverter(AWS::IoTSiteWise::Converters::SearchType)

    define_shape_methods
  end

  # Input for the ListSearches operation.
  class ListSearchesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace whose searches are listed.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # The maximum number of searches to return in a single page. Valid range
    # is 1 to 1,000; if omitted, a service-defined default is used.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous ListSearches call. Provide
    # it to retrieve the next page; omit it to retrieve the first page.
    member next_token : ::String, "nextToken"

    # Optional filters that restrict which searches are returned.
    member list_searches_filters : AWS::IoTSiteWise::ListSearchesFilters, "listSearchesFilters"

    define_shape_methods
  end

  # Output of the ListSearches operation.
  class ListSearchesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A page of search summaries, most recently started first.
    member search_summaries : ::Array(AWS::IoTSiteWise::SearchSummary), "searchSummaries", required: true

    # The pagination token to use in a subsequent ListSearches call to
    # retrieve the next page. Absent when there are no more searches.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " search_summaries="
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
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of key-value pairs that contain metadata for the resource.
    # For more information, see [Tagging your IoT SiteWise
    # resources](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html)
    # in the *IoT SiteWise User Guide*.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Request structure for ListTasks operation.
  class ListTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    # Default: 50.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # Response structure for ListTasks operation.
  class ListTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes each task in the workspace.
    member task_summaries : ::Array(AWS::IoTSiteWise::TaskSummary), "taskSummaries", required: true

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTimeSeriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The ID of the asset in which the asset property was created. This can
    # be either the actual ID in UUID format, or else `externalId:` followed
    # by the external ID, if it has one. For more information, see
    # [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_id : ::String, "assetId", ignore_serialize: true, http: {location: :query, wire: "assetId"}

    # The alias prefix of the time series.
    member alias_prefix : ::String, "aliasPrefix", ignore_serialize: true, http: {location: :query, wire: "aliasPrefix"}

    # The type of the time series. The time series type can be one of the
    # following values:
    #
    # - `ASSOCIATED` – The time series is associated with an asset
    #   property.
    # - `DISASSOCIATED` – The time series isn't associated with any asset
    #   property.
    member time_series_type : (AWS::IoTSiteWise::ListTimeSeriesType | ::String), "timeSeriesType", converter: AWS::IoTSiteWise::Converters::ListTimeSeriesType, ignore_serialize: true, http: {location: :query, wire: "timeSeriesType"}

    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, http: {location: :query, wire: "workspaceName"}

    define_shape_methods
  end

  class ListTimeSeriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One or more time series summaries to list.
    member time_series_summaries : ::Array(AWS::IoTSiteWise::TimeSeriesSummary), "TimeSeriesSummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    # The name of the workspace.
    member workspace_name : ::String, "workspaceName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ListTimeSeriesType, ListTimeSeriesType,
    {Associated, "ASSOCIATED", ""},
    {Disassociated, "DISASSOCIATED", ""},
  )

  class ListWorkspacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token to be used for the next set of paginated results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each paginated request.
    # Default: 50.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListWorkspacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that summarizes each workspace.
    member workspace_summaries : ::Array(AWS::IoTSiteWise::WorkspaceSummary), "workspaceSummaries", required: true

    # The token for the next set of results, or null if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Contains location information about the cited text and where it's
  # stored.
  class Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URI of the location.
    member uri : ::String, "uri"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::LoggingLevel, LoggingLevel,
    {Error, "ERROR", ""},
    {Info, "INFO", ""},
    {Off, "OFF", ""},
  )

  # Contains logging options.
  class LoggingOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IoT SiteWise logging verbosity level.
    member level : (AWS::IoTSiteWise::LoggingLevel | ::String), "level", converter: AWS::IoTSiteWise::Converters::LoggingLevel, required: true

    define_shape_methods
  end

  # Represents a data binding that matches the specified filter criteria.
  class MatchedDataBinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value of the matched data binding.
    member value : AWS::IoTSiteWise::DataBindingValue, "value", required: true

    define_shape_methods
  end

  # Contains an asset measurement property. For more information, see
  # [Measurements](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-properties.html#measurements)
  # in the *IoT SiteWise User Guide*.
  class Measurement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The processing configuration for the given measurement property. You
    # can configure measurements to be kept at the edge or forwarded to the
    # Amazon Web Services Cloud. By default, measurements are forwarded to
    # the cloud.
    member processing_config : AWS::IoTSiteWise::MeasurementProcessingConfig, "processingConfig"

    define_shape_methods
  end

  # The processing configuration for the given measurement property. You can
  # configure measurements to be kept at the edge or forwarded to the Amazon
  # Web Services Cloud. By default, measurements are forwarded to the cloud.
  class MeasurementProcessingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The forwarding configuration for the given measurement property.
    member forwarding_config : AWS::IoTSiteWise::ForwardingConfig, "forwardingConfig", required: true

    define_shape_methods
  end

  # Contains an asset metric property. With metrics, you can calculate
  # aggregate functions, such as an average, maximum, or minimum, as
  # specified through an expression. A metric maps several values to a
  # single value (such as a sum).
  #
  # The maximum number of dependent/cascading variables used in any one
  # metric calculation is 10. Therefore, a *root* metric can have up to 10
  # cascading metrics in its computational dependency tree. Additionally, a
  # metric can only have a data type of `DOUBLE` and consume properties with
  # data types of `INTEGER` or `DOUBLE`.
  #
  # For more information, see
  # [Metrics](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-properties.html#metrics)
  # in the *IoT SiteWise User Guide*.
  class Metric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The window (time interval) over which IoT SiteWise computes the
    # metric's aggregation expression. IoT SiteWise computes one data point
    # per `window`.
    member window : AWS::IoTSiteWise::MetricWindow, "window", required: true

    # The mathematical expression that defines the metric aggregation
    # function. You can specify up to 10 variables per expression. You can
    # specify up to 10 functions per expression.
    #
    # For more information, see
    # [Quotas](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html)
    # in the *IoT SiteWise User Guide*.
    member expression : ::String, "expression", default: ""

    # The list of variables used in the expression.
    member variables : ::Array(AWS::IoTSiteWise::ExpressionVariable), "variables", default: ::Array(AWS::IoTSiteWise::ExpressionVariable).new

    # The processing configuration for the given metric property. You can
    # configure metrics to be computed at the edge or in the Amazon Web
    # Services Cloud. By default, metrics are forwarded to the cloud.
    member processing_config : AWS::IoTSiteWise::MetricProcessingConfig, "processingConfig"

    define_shape_methods
  end

  # The processing configuration for the given metric property. You can
  # configure metrics to be computed at the edge or in the Amazon Web
  # Services Cloud. By default, metrics are forwarded to the cloud.
  class MetricProcessingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The compute location for the given metric property.
    member compute_location : (AWS::IoTSiteWise::ComputeLocation | ::String), "computeLocation", converter: AWS::IoTSiteWise::Converters::ComputeLocation, required: true

    define_shape_methods
  end

  # Contains a time interval window used for data aggregate computations
  # (for example, average, sum, count, and so on).
  class MetricWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The tumbling time interval window.
    member tumbling : AWS::IoTSiteWise::TumblingWindow, "tumbling"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::MonitorErrorCode, MonitorErrorCode,
    {InternalFailure, "INTERNAL_FAILURE", ""},
    {ValidationError, "VALIDATION_ERROR", ""},
    {LimitExceeded, "LIMIT_EXCEEDED", ""},
  )

  # Contains IoT SiteWise Monitor error details.
  class MonitorErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code.
    member code : (AWS::IoTSiteWise::MonitorErrorCode | ::String), "code", converter: AWS::IoTSiteWise::Converters::MonitorErrorCode

    # The error message.
    member message : ::String, "message"

    define_shape_methods
  end

  # Attaches a data source to the container filesystem for a task at a
  # customer-supplied relative path under the service-owned mount root.
  class Mount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique name for the mount within the task.
    member name : ::String, "name", required: true

    # **Required.**
    # The relative path under the service-owned mount root where this mount
    # is attached inside the container.
    member relative_path : ::String, "relativePath", required: true

    # **Required.**
    # The data source for the mount.
    member source : AWS::IoTSiteWise::MountSource::Type, "source", converter: AWS::IoTSiteWise::MountSource, required: true

    # **Required.**
    # The type of storage used for the mount.
    member storage_type : (AWS::IoTSiteWise::MountStorageType | ::String), "storageType", converter: AWS::IoTSiteWise::Converters::MountStorageType, required: true

    define_shape_methods
  end

  # Runtime mount overrides applied to a single pipeline execution.
  # Overrides are transient — they do not modify the stored task
  # configuration.
  class MountOverrides
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The mount overrides for each compute node, keyed by compute node name.
    member compute_nodes : ::Hash(::String, ::Array(AWS::IoTSiteWise::Mount)), "computeNodes", required: true

    define_shape_methods
  end

  # The data source configuration for a mount. Specify exactly one of the
  # following.
  module MountSource
    module Readers
      define_variant_readers(
        {as_s3_access_point, Variants::S3AccessPoint, AWS::IoTSiteWise::S3AccessPointSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for a mount that reads from an Amazon S3 access point.
      class S3AccessPoint
        getter value : AWS::IoTSiteWise::S3AccessPointSource

        def initialize(@value : AWS::IoTSiteWise::S3AccessPointSource)
        end

        include Readers
        override_variant_reader(as_s3_access_point, AWS::IoTSiteWise::S3AccessPointSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTSiteWise::S3AccessPointSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3AccessPoint | Unknown

    define_variant_factories(
      {s3_access_point, S3AccessPoint, AWS::IoTSiteWise::S3AccessPointSource},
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
                 when "s3AccessPoint" then Variants::S3AccessPoint.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MountSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MountSource",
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
              in Variants::S3AccessPoint then "s3AccessPoint"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTSiteWise::MountSource::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTSiteWise::MountSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTSiteWise::MountSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTSiteWise::MountSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTSiteWise::MountSource.to_json(__v, json) } }
        end
      end
    end
  end

  # The type of storage used for a mount inside the container.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::MountStorageType, MountStorageType,
    {SharedStorage, "SHARED_STORAGE", ""},
  )

  # The MP4 video format configuration for bulk import files.
  class Mp4
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Contains information about the storage destination.
  class MultiLayerStorage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains information about a customer managed Amazon S3 bucket.
    member customer_managed_s3_storage : AWS::IoTSiteWise::CustomerManagedS3Storage, "customerManagedS3Storage", required: true

    define_shape_methods
  end

  # A parquet file.
  class Parquet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::Permission, Permission,
    {Administrator, "ADMINISTRATOR", ""},
    {Viewer, "VIEWER", ""},
  )

  # Classification of a pipeline execution failure.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::PipelineErrorCode, PipelineErrorCode,
    {ValidationError, "VALIDATION_ERROR", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
    {ExecutionError, "EXECUTION_ERROR", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  # The state of a pipeline execution.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::PipelineExecutionState, PipelineExecutionState,
    {NotStarted, "NOT_STARTED", ""},
    {Running, "RUNNING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Additional information about the current execution status. Populated
  # when the execution has terminated.
  class PipelineExecutionStateDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Human-readable description of the outcome. For a failed execution,
    # this describes why it failed; for a cancelled execution, this is the
    # reason you supplied when calling CancelPipelineExecution.
    member message : ::String, "message", required: true

    # Classification of the failure. Present when the execution failed.
    member code : (AWS::IoTSiteWise::PipelineErrorCode | ::String), "code", converter: AWS::IoTSiteWise::Converters::PipelineErrorCode

    # Per-step error entries to help diagnose a failed execution. Present
    # when the execution failed.
    member details : ::Array(AWS::IoTSiteWise::DetailedPipelineError), "details"

    define_shape_methods
  end

  # Current execution status of a pipeline.
  class PipelineExecutionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Current state of the pipeline execution.
    member state : (AWS::IoTSiteWise::PipelineExecutionState | ::String), "state", converter: AWS::IoTSiteWise::Converters::PipelineExecutionState, required: true

    # Additional information about the execution outcome. Populated when the
    # execution has terminated (failed or cancelled).
    member state_details : AWS::IoTSiteWise::PipelineExecutionStateDetails, "stateDetails"

    define_shape_methods
  end

  # Contains summary information about a pipeline execution.
  class PipelineExecutionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the pipeline execution.
    member pipeline_execution_id : ::String, "pipelineExecutionId", required: true

    # **Required.**
    # The pipeline version this execution ran against.
    member pipeline_version : ::String, "pipelineVersion", required: true

    # **Required.**
    # The current execution status of the pipeline.
    member status : AWS::IoTSiteWise::PipelineExecutionStatus, "status", required: true

    # Scheduling priority for the execution. When not specified, defaults to
    # lowest priority.
    member execution_priority : ::Int32, "executionPriority"

    # The time the pipeline execution started, in Unix epoch time.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the pipeline execution completed, in Unix epoch time.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains summary information about a pipeline.
  class PipelineSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the pipeline.
    member pipeline_name : ::String, "pipelineName", required: true

    # **Required.**
    # The ARN of the pipeline.
    member pipeline_arn : ::String, "pipelineArn", required: true

    # **Required.**
    # The version of the pipeline.
    member version : ::String, "version", required: true

    # **Required.**
    # The current lifecycle status of the pipeline.
    member status : AWS::IoTSiteWise::ResourceStatus, "status", required: true

    # **Required.**
    # The time the pipeline was created, in Unix epoch time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the pipeline was last updated, in Unix epoch time.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the pipeline.
    member description : ::String, "description"

    define_shape_methods
  end

  # Identifies an IoT SiteWise Monitor portal.
  class PortalResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the portal.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::PortalState, PortalState,
    {Creating, "CREATING", ""},
    {Pending, "PENDING", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Active, "ACTIVE", ""},
    {Failed, "FAILED", ""},
  )

  # Contains information about the current status of a portal.
  class PortalStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current state of the portal.
    member state : (AWS::IoTSiteWise::PortalState | ::String), "state", converter: AWS::IoTSiteWise::Converters::PortalState, required: true

    # Contains associated error information, if any.
    member error : AWS::IoTSiteWise::MonitorErrorDetails, "error"

    define_shape_methods
  end

  # Contains a portal summary.
  class PortalSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the portal.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the portal.
    member name : ::String, "name", required: true

    # **Required.**
    # The URL for the IoT SiteWise Monitor portal. You can use this URL to
    # access portals that use IAM Identity Center for authentication. For
    # portals that use IAM for authentication, you must use the IoT SiteWise
    # console to get a URL that you can use to access the portal.
    member start_url : ::String, "startUrl", required: true

    # **Required.**
    member status : AWS::IoTSiteWise::PortalStatus, "status", required: true

    # The portal's description.
    member description : ::String, "description"

    # The date the portal was created, in Unix epoch time.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the portal was last updated, in Unix epoch time.
    member last_update_date : ::Time, "lastUpdateDate", converter: AWS::JSON::EpochSecondsConverter

    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the service role that allows the portal's users to access your IoT
    # SiteWise resources on your behalf. For more information, see [Using
    # service roles for IoT SiteWise
    # Monitor](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/monitor-service-role.html)
    # in the *IoT SiteWise User Guide*.
    member role_arn : ::String, "roleArn"

    # Define the type of portal. The value for IoT SiteWise Monitor
    # (Classic) is `SITEWISE_PORTAL_V1`. The value for IoT SiteWise Monitor
    # (AI-aware) is `SITEWISE_PORTAL_V2`.
    member portal_type : (AWS::IoTSiteWise::PortalType | ::String), "portalType", converter: AWS::IoTSiteWise::Converters::PortalType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::PortalType, PortalType,
    {SitewisePortalV1, "SITEWISE_PORTAL_V1", ""},
    {SitewisePortalV2, "SITEWISE_PORTAL_V2", ""},
  )

  # The configuration entry associated with the specific portal type. The
  # `portalTypeConfiguration` is a map of the `portalTypeKey` to the
  # `PortalTypeEntry`.
  class PortalTypeEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The array of tools associated with the specified portal type. The
    # possible values are `ASSISTANT` and `DASHBOARD`.
    member portal_tools : ::Array(::String), "portalTools"

    define_shape_methods
  end

  struct PreconditionFailedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource on which precondition failed with this
    # operation.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The ARN of the resource on which precondition failed with this
    # operation.
    member resource_arn : ::String, "resourceArn"

    define_shape_methods
  end

  # The precondition in one or more of the request-header fields evaluated
  # to `FALSE`.
  class PreconditionFailedException < ServiceError
    json_error PreconditionFailedExceptionPayload, message: message, message_key: "message"
  end

  # Input source for processing. Specify exactly one option.
  module ProcessingInput
    module Readers
      define_variant_readers(
        {as_timeseries, Variants::Timeseries, ::Array(AWS::IoTSiteWise::TimeseriesItem)},
        {as_dataset, Variants::Dataset, AWS::IoTSiteWise::DatasetItem},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # List of individual timeseries items to process.
      class Timeseries
        getter value : ::Array(AWS::IoTSiteWise::TimeseriesItem)

        def initialize(@value : ::Array(AWS::IoTSiteWise::TimeseriesItem))
        end

        include Readers
        override_variant_reader(as_timeseries, ::Array(AWS::IoTSiteWise::TimeseriesItem))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::IoTSiteWise::TimeseriesItem
          pull.read_array { arr << AWS::IoTSiteWise::TimeseriesItem.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A dataset containing multiple items to process.
      class Dataset
        getter value : AWS::IoTSiteWise::DatasetItem

        def initialize(@value : AWS::IoTSiteWise::DatasetItem)
        end

        include Readers
        override_variant_reader(as_dataset, AWS::IoTSiteWise::DatasetItem)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTSiteWise::DatasetItem.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Timeseries | Variants::Dataset | Unknown

    define_variant_factories(
      {timeseries, Timeseries, ::Array(AWS::IoTSiteWise::TimeseriesItem)},
      {dataset, Dataset, AWS::IoTSiteWise::DatasetItem},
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
                 when "timeseries" then Variants::Timeseries.new(pull)
                 when "dataset"    then Variants::Dataset.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProcessingInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProcessingInput",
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
              in Variants::Timeseries then "timeseries"
              in Variants::Dataset    then "dataset"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTSiteWise::ProcessingInput::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTSiteWise::ProcessingInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTSiteWise::ProcessingInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTSiteWise::ProcessingInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTSiteWise::ProcessingInput.to_json(__v, json) } }
        end
      end
    end
  end

  # The processing type for compute resources. Determines whether the task
  # runs on standard CPU or GPU-accelerated hardware.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ProcessingType, ProcessingType,
    {GenericComputeProcessing, "GENERIC_COMPUTE_PROCESSING", ""},
    {HardwareAcceleratedProcessing, "HARDWARE_ACCELERATED_PROCESSING", ""},
  )

  # The processing unit allocation that determines the vCPU, memory, and GPU
  # resources assigned to a task. Available units depend on the processing
  # type.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ProcessingUnit, ProcessingUnit,
    {Units2, "UNITS_2", ""},
    {Units4, "UNITS_4", ""},
    {Units8, "UNITS_8", ""},
    {Units12, "UNITS_12", ""},
    {Units16, "UNITS_16", ""},
    {Units24, "UNITS_24", ""},
    {Units32, "UNITS_32", ""},
    {Units36, "UNITS_36", ""},
    {Units48, "UNITS_48", ""},
    {Units60, "UNITS_60", ""},
    {Units64, "UNITS_64", ""},
    {Units72, "UNITS_72", ""},
    {Units84, "UNITS_84", ""},
    {Units96, "UNITS_96", ""},
  )

  # Identifies a specific IoT SiteWise Monitor project.
  class ProjectResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the project.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  # Contains project summary information.
  class ProjectSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the project.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the project.
    member name : ::String, "name", required: true

    # The project's description.
    member description : ::String, "description"

    # The date the project was created, in Unix epoch time.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the project was last updated, in Unix epoch time.
    member last_update_date : ::Time, "lastUpdateDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains asset property information.
  class Property
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asset property.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the property.
    member name : ::String, "name", required: true

    # **Required.**
    # The property data type.
    member data_type : (AWS::IoTSiteWise::PropertyDataType | ::String), "dataType", converter: AWS::IoTSiteWise::Converters::PropertyDataType, required: true

    # The external ID of the asset property. For more information, see
    # [Using external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member external_id : ::String, "externalId"

    # The alias that identifies the property, such as an OPC-UA server data
    # stream path (for example,
    # `/company/windfarm/3/turbine/7/temperature`). For more information,
    # see [Mapping industrial data streams to asset
    # properties](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html)
    # in the *IoT SiteWise User Guide*.
    member alias_ : ::String, "alias"

    # The asset property's notification topic and state. For more
    # information, see
    # [UpdateAssetProperty](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html).
    member notification : AWS::IoTSiteWise::PropertyNotification, "notification"

    # The unit (such as `Newtons` or `RPM`) of the asset property.
    member unit : ::String, "unit"

    # The property type (see `PropertyType`). A property contains one type.
    member type_ : AWS::IoTSiteWise::PropertyType, "type"

    # The structured path to the property from the root of the asset.
    member path : ::Array(AWS::IoTSiteWise::AssetPropertyPathSegment), "path"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::PropertyDataType, PropertyDataType,
    {String, "STRING", ""},
    {Integer, "INTEGER", ""},
    {Double, "DOUBLE", ""},
    {Boolean, "BOOLEAN", ""},
    {Struct, "STRUCT", ""},
    {Video, "VIDEO", ""},
    {Annotation, "ANNOTATION", ""},
    {Json, "JSON", ""},
  )

  # Maps a property from an interface asset model to a property in the asset
  # model where the interface is applied.
  class PropertyMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the property in the asset model where the interface is
    # applied.
    member asset_model_property_id : ::String, "assetModelPropertyId", required: true

    # **Required.**
    # The ID of the property in the interface asset model.
    member interface_asset_model_property_id : ::String, "interfaceAssetModelPropertyId", required: true

    define_shape_methods
  end

  # Contains configuration options for mapping properties from an interface
  # asset model to an asset model where the interface is applied.
  class PropertyMappingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If true, properties are matched by name between the interface asset
    # model and the asset model where the interface is applied.
    member match_by_property_name : ::Bool, "matchByPropertyName", default: false

    # If true, missing properties from the interface asset model are
    # automatically created in the asset model where the interface is
    # applied.
    member create_missing_property : ::Bool, "createMissingProperty", default: false

    # A list of specific property mappings that override the automatic
    # mapping by name when an interface is applied to an asset model.
    member overrides : ::Array(AWS::IoTSiteWise::PropertyMapping), "overrides"

    define_shape_methods
  end

  # Contains asset property value notification information. When the
  # notification state is enabled, IoT SiteWise publishes property value
  # updates to a unique MQTT topic. For more information, see [Interacting
  # with other
  # services](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/interact-with-other-services.html)
  # in the *IoT SiteWise User Guide*.
  class PropertyNotification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The MQTT topic to which IoT SiteWise publishes property value update
    # notifications.
    member topic : ::String, "topic", required: true

    # **Required.**
    # The current notification state.
    member state : (AWS::IoTSiteWise::PropertyNotificationState | ::String), "state", converter: AWS::IoTSiteWise::Converters::PropertyNotificationState, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::PropertyNotificationState, PropertyNotificationState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains a property type, which can be one of `attribute`,
  # `measurement`, `metric`, or `transform`.
  class PropertyType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies an asset attribute property. An attribute generally contains
    # static information, such as the serial number of an
    # [IIoT](https://en.wikipedia.org/wiki/Internet_of_things#Industrial_applications)
    # wind turbine.
    member attribute : AWS::IoTSiteWise::Attribute, "attribute"

    # Specifies an asset measurement property. A measurement represents a
    # device's raw sensor data stream, such as timestamped temperature
    # values or timestamped power values.
    member measurement : AWS::IoTSiteWise::Measurement, "measurement"

    # Specifies an asset transform property. A transform contains a
    # mathematical expression that maps a property's data points from one
    # form to another, such as a unit conversion from Celsius to Fahrenheit.
    member transform : AWS::IoTSiteWise::Transform, "transform"

    # Specifies an asset metric property. A metric contains a mathematical
    # expression that uses aggregate functions to process all input data
    # points over a time interval and output a single data point, such as to
    # calculate the average hourly temperature.
    member metric : AWS::IoTSiteWise::Metric, "metric"

    define_shape_methods
  end

  # The value type of null asset property data with BAD and UNCERTAIN
  # qualities.
  class PropertyValueNullValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of null asset property data.
    member value_type : (AWS::IoTSiteWise::RawValueType | ::String), "valueType", converter: AWS::IoTSiteWise::Converters::RawValueType, required: true

    define_shape_methods
  end

  class PutAssetModelInterfaceRelationshipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset model. This can be either the actual ID in UUID
    # format, or else externalId: followed by the external ID.
    member asset_model_id : ::String, "assetModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetModelId"}

    # **Required.**
    # The ID of the interface asset model. This can be either the actual ID
    # in UUID format, or else externalId: followed by the external ID.
    member interface_asset_model_id : ::String, "interfaceAssetModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "interfaceAssetModelId"}

    # **Required.**
    # The configuration for mapping properties from the interface asset
    # model to the asset model where the interface is applied. This
    # configuration controls how properties are matched and created during
    # the interface application process.
    member property_mapping_configuration : AWS::IoTSiteWise::PropertyMappingConfiguration, "propertyMappingConfiguration", required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class PutAssetModelInterfaceRelationshipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asset model.
    member asset_model_id : ::String, "assetModelId", required: true

    # **Required.**
    # The ID of the interface asset model.
    member interface_asset_model_id : ::String, "interfaceAssetModelId", required: true

    # **Required.**
    # The ARN of the asset model, which has the following format.
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:asset-model/${AssetModelId}`
    member asset_model_arn : ::String, "assetModelArn", required: true

    # **Required.**
    member asset_model_status : AWS::IoTSiteWise::AssetModelStatus, "assetModelStatus", required: true

    define_shape_methods
  end

  # Contains a list of value updates for an asset property in the list of
  # asset entries consumed by the
  # [BatchPutAssetPropertyValue](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_BatchPutAssetPropertyValue.html)
  # API operation.
  class PutAssetPropertyValueEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The user specified ID for the entry. You can use this ID to identify
    # which entries failed.
    member entry_id : ::String, "entryId", required: true

    # **Required.**
    # The list of property values to upload. You can specify up to 10
    # `propertyValues` array elements.
    member property_values : ::Array(AWS::IoTSiteWise::AssetPropertyValue), "propertyValues", required: true

    # The ID of the asset to update.
    member asset_id : ::String, "assetId"

    # The ID of the asset property for this entry.
    member property_id : ::String, "propertyId"

    # The alias that identifies the property, such as an OPC-UA server data
    # stream path (for example,
    # `/company/windfarm/3/turbine/7/temperature`). For more information,
    # see [Mapping industrial data streams to asset
    # properties](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html)
    # in the *IoT SiteWise User Guide*.
    member property_alias : ::String, "propertyAlias"

    define_shape_methods
  end

  class PutDefaultEncryptionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of encryption used for the encryption configuration.
    member encryption_type : (AWS::IoTSiteWise::EncryptionType | ::String), "encryptionType", converter: AWS::IoTSiteWise::Converters::EncryptionType, required: true

    # The Key ID of the customer managed key used for KMS encryption. This
    # is required if you use `KMS_BASED_ENCRYPTION`.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  class PutDefaultEncryptionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of encryption used for the encryption configuration.
    member encryption_type : (AWS::IoTSiteWise::EncryptionType | ::String), "encryptionType", converter: AWS::IoTSiteWise::Converters::EncryptionType, required: true

    # **Required.**
    # The status of the account configuration. This contains the
    # `ConfigurationState`. If there is an error, it also contains the
    # `ErrorDetails`.
    member configuration_status : AWS::IoTSiteWise::ConfigurationStatus, "configurationStatus", required: true

    # The Key ARN of the KMS key used for KMS encryption if you use
    # `KMS_BASED_ENCRYPTION`.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  class PutLoggingOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The logging options to set.
    member logging_options : AWS::IoTSiteWise::LoggingOptions, "loggingOptions", required: true

    # The name of the workspace.
    member workspace_name : ::String, "workspaceName"

    define_shape_methods
  end

  class PutLoggingOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutStorageConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The storage tier that you specified for your data. The `storageType`
    # parameter can be one of the following values:
    #
    # - `SITEWISE_DEFAULT_STORAGE` – IoT SiteWise saves your data into the
    #   hot tier. The hot tier is a service-managed database.
    # - `MULTI_LAYER_STORAGE` – IoT SiteWise saves your data in both the
    #   cold tier and the hot tier. The cold tier is a customer-managed
    #   Amazon S3 bucket.
    member storage_type : (AWS::IoTSiteWise::StorageType | ::String), "storageType", converter: AWS::IoTSiteWise::Converters::StorageType, required: true

    # Identifies a storage destination. If you specified
    # `MULTI_LAYER_STORAGE` for the storage type, you must specify a
    # `MultiLayerStorage` object.
    member multi_layer_storage : AWS::IoTSiteWise::MultiLayerStorage, "multiLayerStorage"

    # Contains the storage configuration for time series (data streams) that
    # aren't associated with asset properties. The
    # `disassociatedDataStorage` can be one of the following values:
    #
    # - `ENABLED` – IoT SiteWise accepts time series that aren't
    #   associated with asset properties. After the
    #   `disassociatedDataStorage` is enabled, you can't disable it.
    # - `DISABLED` – IoT SiteWise doesn't accept time series (data
    #   streams) that aren't associated with asset properties.
    #
    # For more information, see [Data
    # streams](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/data-streams.html)
    # in the *IoT SiteWise User Guide*.
    member disassociated_data_storage : (AWS::IoTSiteWise::DisassociatedDataStorageState | ::String), "disassociatedDataStorage", converter: AWS::IoTSiteWise::Converters::DisassociatedDataStorageState

    member retention_period : AWS::IoTSiteWise::RetentionPeriod, "retentionPeriod"

    # A service managed storage tier optimized for analytical queries. It
    # stores periodically uploaded, buffered and historical data ingested
    # with the CreaeBulkImportJob API.
    member warm_tier : (AWS::IoTSiteWise::WarmTierState | ::String), "warmTier", converter: AWS::IoTSiteWise::Converters::WarmTierState

    # Set this period to specify how long your data is stored in the warm
    # tier before it is deleted. You can set this only if cold tier is
    # enabled.
    member warm_tier_retention_period : AWS::IoTSiteWise::WarmTierRetentionPeriod, "warmTierRetentionPeriod"

    # Describes the configuration for ingesting NULL and NaN data. By
    # default the feature is allowed. The feature is disallowed if the value
    # is `true`.
    member disallow_ingest_null_na_n : ::Bool, "disallowIngestNullNaN"

    define_shape_methods
  end

  class PutStorageConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The storage tier that you specified for your data. The `storageType`
    # parameter can be one of the following values:
    #
    # - `SITEWISE_DEFAULT_STORAGE` – IoT SiteWise saves your data into the
    #   hot tier. The hot tier is a service-managed database.
    # - `MULTI_LAYER_STORAGE` – IoT SiteWise saves your data in both the
    #   cold tier and the hot tier. The cold tier is a customer-managed
    #   Amazon S3 bucket.
    member storage_type : (AWS::IoTSiteWise::StorageType | ::String), "storageType", converter: AWS::IoTSiteWise::Converters::StorageType, required: true

    # **Required.**
    member configuration_status : AWS::IoTSiteWise::ConfigurationStatus, "configurationStatus", required: true

    # Contains information about the storage destination.
    member multi_layer_storage : AWS::IoTSiteWise::MultiLayerStorage, "multiLayerStorage"

    # Contains the storage configuration for time series (data streams) that
    # aren't associated with asset properties. The
    # `disassociatedDataStorage` can be one of the following values:
    #
    # - `ENABLED` – IoT SiteWise accepts time series that aren't
    #   associated with asset properties. After the
    #   `disassociatedDataStorage` is enabled, you can't disable it.
    # - `DISABLED` – IoT SiteWise doesn't accept time series (data
    #   streams) that aren't associated with asset properties.
    #
    # For more information, see [Data
    # streams](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/data-streams.html)
    # in the *IoT SiteWise User Guide*.
    member disassociated_data_storage : (AWS::IoTSiteWise::DisassociatedDataStorageState | ::String), "disassociatedDataStorage", converter: AWS::IoTSiteWise::Converters::DisassociatedDataStorageState

    member retention_period : AWS::IoTSiteWise::RetentionPeriod, "retentionPeriod"

    # A service managed storage tier optimized for analytical queries. It
    # stores periodically uploaded, buffered and historical data ingested
    # with the CreaeBulkImportJob API.
    member warm_tier : (AWS::IoTSiteWise::WarmTierState | ::String), "warmTier", converter: AWS::IoTSiteWise::Converters::WarmTierState

    # Set this period to specify how long your data is stored in the warm
    # tier before it is deleted. You can set this only if cold tier is
    # enabled.
    member warm_tier_retention_period : AWS::IoTSiteWise::WarmTierRetentionPeriod, "warmTierRetentionPeriod"

    # Describes the configuration for ingesting NULL and NaN data. By
    # default the feature is allowed. The feature is disallowed if the value
    # is `true`.
    member disallow_ingest_null_na_n : ::Bool, "disallowIngestNullNaN"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::Quality, Quality,
    {Good, "GOOD", ""},
    {Bad, "BAD", ""},
    {Uncertain, "UNCERTAIN", ""},
  )

  # Contains statistics about a completed query execution.
  class QueryStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total number of rows returned by the query.
    member row_count : ::Int64, "rowCount", required: true

    # **Required.**
    # The total number of bytes scanned during query execution.
    member bytes_scanned : ::Int64, "bytesScanned", required: true

    # **Required.**
    # The total query execution time, in milliseconds.
    member execution_time_in_millis : ::Int64, "executionTimeInMillis", required: true

    define_shape_methods
  end

  # The status of a query execution.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::QueryStatus, QueryStatus,
    {Submitted, "SUBMITTED", ""},
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Canceled, "CANCELED", ""},
    {Canceling, "CANCELING", ""},
  )

  # Contains summary information about a query.
  class QuerySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the query execution.
    member query_id : ::String, "queryId", required: true

    # **Required.**
    # The current query status.
    member status : (AWS::IoTSiteWise::QueryStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::QueryStatus, required: true

    # **Required.**
    # The date and time when the query was submitted, in Unix epoch time.
    member submitted_at : ::Time, "submittedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The date and time when the query reached a terminal state, in Unix
    # epoch time.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct QueryTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The query timed out.
  class QueryTimeoutException < ServiceError
    json_error QueryTimeoutExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::RawValueType, RawValueType,
    {Double, "D", ""},
    {Boolean, "B", ""},
    {String, "S", ""},
    {Integer, "I", ""},
    {Unknown, "U", ""},
  )

  # Request structure for RedrivePipelineExecution operation.
  class RedrivePipelineExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The name of the pipeline.
    member pipeline_name : ::String, "pipelineName", ignore_serialize: true, required: true, http: {location: :label, wire: "pipelineName"}

    # **Required.**
    # The unique identifier of the pipeline execution to re-drive.
    member pipeline_execution_id : ::String, "pipelineExecutionId", ignore_serialize: true, required: true, http: {location: :label, wire: "pipelineExecutionId"}

    # The names of the failed compute nodes to re-run. When omitted, every
    # compute node that is FAILED at the time of the call is re-run.
    member compute_node_names : ::Array(::String), "computeNodeNames"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token, the server returns the
    # cached result from the original successful request without performing
    # the operation again.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Response structure for RedrivePipelineExecution operation.
  class RedrivePipelineExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the pipeline execution that was re-driven.
    member pipeline_execution_id : ::String, "pipelineExecutionId", required: true

    # **Required.**
    # The names of the compute nodes accepted for re-drive: the compute
    # nodes that were FAILED at the time of the call.
    member compute_node_names : ::Array(::String), "computeNodeNames", required: true

    define_shape_methods
  end

  # Contains the reference information.
  class Reference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the dataset reference information.
    member dataset : AWS::IoTSiteWise::DataSetReference, "dataset"

    define_shape_methods
  end

  # The detailed resource this execution summary resolves to.
  class ResolveTo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset that the resource resolves to.
    member asset_id : ::String, "assetId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ResolveToResourceType, ResolveToResourceType,
    {Asset, "ASSET", ""},
  )

  # Contains an IoT SiteWise Monitor resource ID for a portal or project.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A portal resource.
    member portal : AWS::IoTSiteWise::PortalResource, "portal"

    # A project resource.
    member project : AWS::IoTSiteWise::ProjectResource, "project"

    define_shape_methods
  end

  struct ResourceAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource that already exists.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The ARN of the resource that already exists.
    member resource_arn : ::String, "resourceArn"

    define_shape_methods
  end

  # The resource already exists.
  class ResourceAlreadyExistsException < ServiceError
    json_error ResourceAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  # Contains the details of a resource error.
  class ResourceError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code.
    member code : (AWS::IoTSiteWise::ResourceErrorCode | ::String), "code", converter: AWS::IoTSiteWise::Converters::ResourceErrorCode

    # The error message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The error code.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ResourceErrorCode, ResourceErrorCode,
    {ValidationError, "VALIDATION_ERROR", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested resource can't be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The lifecycle state of a resource.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ResourceState, ResourceState,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # Contains information about the current status of a resource.
  class ResourceStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains associated error information, if any.
    member error : AWS::IoTSiteWise::ResourceError, "error"

    # The current status of the resource.
    member state : (AWS::IoTSiteWise::ResourceState | ::String), "state", converter: AWS::IoTSiteWise::Converters::ResourceState

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ResourceType, ResourceType,
    {Portal, "PORTAL", ""},
    {Project, "PROJECT", ""},
  )

  # Contains the response, citation, and trace from the SiteWise Assistant.
  module ResponseStream
    module Readers
      define_variant_readers(
        {as_trace, Variants::Trace, AWS::IoTSiteWise::Trace},
        {as_output, Variants::Output, AWS::IoTSiteWise::InvocationOutput},
        {as_access_denied_exception, Variants::AccessDeniedException, AWS::IoTSiteWise::AccessDeniedException},
        {as_conflicting_operation_exception, Variants::ConflictingOperationException, AWS::IoTSiteWise::ConflictingOperationException},
        {as_internal_failure_exception, Variants::InternalFailureException, AWS::IoTSiteWise::InternalFailureException},
        {as_invalid_request_exception, Variants::InvalidRequestException, AWS::IoTSiteWise::InvalidRequestException},
        {as_limit_exceeded_exception, Variants::LimitExceededException, AWS::IoTSiteWise::LimitExceededException},
        {as_resource_not_found_exception, Variants::ResourceNotFoundException, AWS::IoTSiteWise::ResourceNotFoundException},
        {as_throttling_exception, Variants::ThrottlingException, AWS::IoTSiteWise::ThrottlingException},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains tracing information of the SiteWise Assistant's reasoning and
      # data access.
      class Trace
        getter value : AWS::IoTSiteWise::Trace

        def initialize(@value : AWS::IoTSiteWise::Trace)
        end

        include Readers
        override_variant_reader(as_trace, AWS::IoTSiteWise::Trace)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTSiteWise::Trace.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains the SiteWise Assistant's response.
      class Output
        getter value : AWS::IoTSiteWise::InvocationOutput

        def initialize(@value : AWS::IoTSiteWise::InvocationOutput)
        end

        include Readers
        override_variant_reader(as_output, AWS::IoTSiteWise::InvocationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTSiteWise::InvocationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class AccessDeniedException
        getter value : AWS::IoTSiteWise::AccessDeniedException

        def initialize(@value : AWS::IoTSiteWise::AccessDeniedException)
        end

        include Readers
        override_variant_reader(as_access_denied_exception, AWS::IoTSiteWise::AccessDeniedException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTSiteWise::AccessDeniedException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ConflictingOperationException
        getter value : AWS::IoTSiteWise::ConflictingOperationException

        def initialize(@value : AWS::IoTSiteWise::ConflictingOperationException)
        end

        include Readers
        override_variant_reader(as_conflicting_operation_exception, AWS::IoTSiteWise::ConflictingOperationException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTSiteWise::ConflictingOperationException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class InternalFailureException
        getter value : AWS::IoTSiteWise::InternalFailureException

        def initialize(@value : AWS::IoTSiteWise::InternalFailureException)
        end

        include Readers
        override_variant_reader(as_internal_failure_exception, AWS::IoTSiteWise::InternalFailureException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTSiteWise::InternalFailureException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class InvalidRequestException
        getter value : AWS::IoTSiteWise::InvalidRequestException

        def initialize(@value : AWS::IoTSiteWise::InvalidRequestException)
        end

        include Readers
        override_variant_reader(as_invalid_request_exception, AWS::IoTSiteWise::InvalidRequestException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTSiteWise::InvalidRequestException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class LimitExceededException
        getter value : AWS::IoTSiteWise::LimitExceededException

        def initialize(@value : AWS::IoTSiteWise::LimitExceededException)
        end

        include Readers
        override_variant_reader(as_limit_exceeded_exception, AWS::IoTSiteWise::LimitExceededException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTSiteWise::LimitExceededException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ResourceNotFoundException
        getter value : AWS::IoTSiteWise::ResourceNotFoundException

        def initialize(@value : AWS::IoTSiteWise::ResourceNotFoundException)
        end

        include Readers
        override_variant_reader(as_resource_not_found_exception, AWS::IoTSiteWise::ResourceNotFoundException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTSiteWise::ResourceNotFoundException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ThrottlingException
        getter value : AWS::IoTSiteWise::ThrottlingException

        def initialize(@value : AWS::IoTSiteWise::ThrottlingException)
        end

        include Readers
        override_variant_reader(as_throttling_exception, AWS::IoTSiteWise::ThrottlingException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTSiteWise::ThrottlingException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Trace | Variants::Output | Variants::AccessDeniedException | Variants::ConflictingOperationException | Variants::InternalFailureException | Variants::InvalidRequestException | Variants::LimitExceededException | Variants::ResourceNotFoundException | Variants::ThrottlingException | Unknown

    define_variant_factories(
      {trace, Trace, AWS::IoTSiteWise::Trace},
      {output, Output, AWS::IoTSiteWise::InvocationOutput},
      {access_denied_exception, AccessDeniedException, AWS::IoTSiteWise::AccessDeniedException},
      {conflicting_operation_exception, ConflictingOperationException, AWS::IoTSiteWise::ConflictingOperationException},
      {internal_failure_exception, InternalFailureException, AWS::IoTSiteWise::InternalFailureException},
      {invalid_request_exception, InvalidRequestException, AWS::IoTSiteWise::InvalidRequestException},
      {limit_exceeded_exception, LimitExceededException, AWS::IoTSiteWise::LimitExceededException},
      {resource_not_found_exception, ResourceNotFoundException, AWS::IoTSiteWise::ResourceNotFoundException},
      {throttling_exception, ThrottlingException, AWS::IoTSiteWise::ThrottlingException},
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
                 when "trace"                         then Variants::Trace.new(pull)
                 when "output"                        then Variants::Output.new(pull)
                 when "accessDeniedException"         then Variants::AccessDeniedException.new(pull)
                 when "conflictingOperationException" then Variants::ConflictingOperationException.new(pull)
                 when "internalFailureException"      then Variants::InternalFailureException.new(pull)
                 when "invalidRequestException"       then Variants::InvalidRequestException.new(pull)
                 when "limitExceededException"        then Variants::LimitExceededException.new(pull)
                 when "resourceNotFoundException"     then Variants::ResourceNotFoundException.new(pull)
                 when "throttlingException"           then Variants::ThrottlingException.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResponseStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResponseStream",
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
              in Variants::Trace                         then "trace"
              in Variants::Output                        then "output"
              in Variants::AccessDeniedException         then "accessDeniedException"
              in Variants::ConflictingOperationException then "conflictingOperationException"
              in Variants::InternalFailureException      then "internalFailureException"
              in Variants::InvalidRequestException       then "invalidRequestException"
              in Variants::LimitExceededException        then "limitExceededException"
              in Variants::ResourceNotFoundException     then "resourceNotFoundException"
              in Variants::ThrottlingException           then "throttlingException"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTSiteWise::ResponseStream::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTSiteWise::ResponseStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTSiteWise::ResponseStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTSiteWise::ResponseStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTSiteWise::ResponseStream.to_json(__v, json) } }
        end
      end
    end
  end

  # The number of days your data is kept in the hot tier. By default, your
  # data is kept indefinitely in the hot tier.
  class RetentionPeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of days that your data is kept.
    #
    # **Note:**
    #
    # If you specified a value for this parameter, the `unlimited` parameter
    # must be `false`.
    member number_of_days : ::Int32, "numberOfDays"

    # If true, your data is kept indefinitely.
    #
    # **Note:**
    #
    # If configured to `true`, you must not specify a value for the
    # `numberOfDays` parameter.
    member unlimited : ::Bool, "unlimited"

    define_shape_methods
  end

  # Represents a single row in the query results.
  class Row
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of data points in a single row of the result set.
    member data : ::Array(AWS::IoTSiteWise::Datum), "data", required: true

    define_shape_methods
  end

  # Configures a mount that reads from an Amazon S3 access point.
  class S3AccessPointSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 access point.
    member access_point_arn : ::String, "accessPointArn", required: true

    # An optional key prefix to scope the mount to a subset of objects at
    # the access point.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::ScalarType, ScalarType,
    {Boolean, "BOOLEAN", ""},
    {Int, "INT", ""},
    {Double, "DOUBLE", ""},
    {Timestamp, "TIMESTAMP", ""},
    {String, "STRING", ""},
  )

  # Optional filters that restrict a search to a subset of the workspace's
  # data.
  class SearchFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Restricts the search to these time series.
    member time_series_ids : ::Array(::String), "timeSeriesIds"

    # Restricts the search to these datasets.
    member dataset_ids : ::Array(::String), "datasetIds"

    # Restricts the search to these time intervals.
    member time_intervals : ::Array(AWS::IoTSiteWise::TimeInterval), "timeIntervals"

    define_shape_methods
  end

  # A single matching segment of time-series data returned by a search.
  class SearchResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the search that produced this result.
    member search_id : ::String, "searchId", required: true

    # **Required.**
    # The name of the workspace the search ran against.
    member workspace_name : ::String, "workspaceName", required: true

    # **Required.**
    # The identifier of the dataset that contains the matching data.
    member dataset_id : ::String, "datasetId", required: true

    # **Required.**
    # The identifier of the time series that contains the matching data.
    member time_series_id : ::String, "timeSeriesId", required: true

    # **Required.**
    # The start of the matching time-series segment, in nanoseconds since
    # the Unix epoch.
    member start_timestamp : AWS::IoTSiteWise::TimeInNanos, "startTimestamp", required: true

    # **Required.**
    # The end of the matching time-series segment, in nanoseconds since the
    # Unix epoch.
    member end_timestamp : AWS::IoTSiteWise::TimeInNanos, "endTimestamp", required: true

    # **Required.**
    # The timestamp of the most relevant point within the matching segment,
    # in nanoseconds since the Unix epoch.
    member top_timestamp : AWS::IoTSiteWise::TimeInNanos, "topTimestamp", required: true

    # **Required.**
    # The relevance score of this result. Higher scores indicate a stronger
    # match.
    member score : ::Float32, "score", converter: AWS::JSON::Float32Converter, required: true

    define_shape_methods
  end

  # The lifecycle status of a search.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::SearchStatus, SearchStatus,
    {Queued, "QUEUED", ""},
    {Running, "RUNNING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # A summary of a single search as returned by ListSearches.
  class SearchSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the search.
    member search_id : ::String, "searchId", required: true

    # **Required.**
    # The name of the workspace the search runs against.
    member workspace_name : ::String, "workspaceName", required: true

    # **Required.**
    # The current status of the search.
    member status : (AWS::IoTSiteWise::SearchStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::SearchStatus, required: true

    # **Required.**
    # The natural-language query that was submitted for the search.
    member query_statement : ::String, "queryStatement", required: true

    # **Required.**
    # The search strategy used for the search.
    member search_type : (AWS::IoTSiteWise::SearchType | ::String), "searchType", converter: AWS::IoTSiteWise::Converters::SearchType, required: true

    # A human-readable explanation of the current status. Populated when the
    # search has `FAILED`.
    member status_reason : ::String, "statusReason"

    # The time at which the search was started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The group identifier associated with the search, if one was supplied
    # on the request.
    member group_id : ::String, "groupId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " search_id="
      @search_id.inspect(io)
      io << ", workspace_name="
      @workspace_name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", query_statement="
      io << "[REDACTED]"
      io << ", search_type="
      @search_type.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", group_id="
      @group_id.inspect(io)
      io << ">"
    end
  end

  # The search strategy, which trades off latency against recall. `DEEP`
  # runs the full semantic and structured search for the highest-quality
  # matches; `QUICK` returns faster, lower-recall results. When `searchType`
  # is omitted on a request, the search defaults to `QUICK`.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::SearchType, SearchType,
    {Deep, "DEEP", ""},
    {Quick, "QUICK", ""},
  )

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested service is unavailable.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # Contains the session configuration for a session-type dataset.
  class SessionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The nanosecond-precision start time of the session.
    member session_start_timestamp : AWS::IoTSiteWise::TimeInNanos, "sessionStartTimestamp", required: true

    # **Required.**
    # The nanosecond-precision end time of the session.
    member session_end_timestamp : AWS::IoTSiteWise::TimeInNanos, "sessionEndTimestamp", required: true

    define_shape_methods
  end

  # Contains details for a SiteWise Edge gateway that runs on a Siemens
  # Industrial Edge Device.
  class SiemensIE
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the IoT Thing for your SiteWise Edge gateway.
    member iot_core_thing_name : ::String, "iotCoreThingName", required: true

    define_shape_methods
  end

  # The data source for the dataset.
  class Source
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the ARN of the dataset. If the source is Kendra, it's the ARN
    # of the Kendra index.
    member arn : ::String, "arn"

    # Contains the location information where the cited text is originally
    # stored. For example, if the data source is Kendra, and the text
    # synchronized is from an S3 bucket, then the location refers to an S3
    # object.
    member location : AWS::IoTSiteWise::Location, "location"

    define_shape_methods
  end

  # The details of the dataset source associated with the dataset.
  class SourceDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains details about the Kendra dataset source.
    member kendra : AWS::IoTSiteWise::KendraSourceDetail, "kendra"

    define_shape_methods
  end

  # Request structure for StartPipelineExecution operation.
  class StartPipelineExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace containing the pipeline.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The name of the pipeline to execute.
    member pipeline_name : ::String, "pipelineName", ignore_serialize: true, required: true, http: {location: :label, wire: "pipelineName"}

    # Runtime environment variable overrides for the execution. Includes
    # global variables that apply to all compute nodes and computeNodes for
    # per-node overrides. These take the highest priority in the environment
    # variable hierarchy.
    member execution_environment_variable_overrides : AWS::IoTSiteWise::ExecutionEnvironmentVariables, "executionEnvironmentVariableOverrides"

    # Runtime mount overrides for the execution. Overrides are merged by
    # mount name into each listed compute node's task-defined mounts: a
    # matching name replaces the task-defined mount, a new name adds a
    # mount, and task-defined mounts not referenced remain unchanged.
    # Compute nodes not listed use their task-defined mounts as-is.
    member execution_mount_overrides : AWS::IoTSiteWise::MountOverrides, "executionMountOverrides"

    # Scheduling priority for the execution. Lower values indicate higher
    # priority. Defaults to 2 when not specified.
    member execution_priority : ::Int32, "executionPriority"

    # Overrides the pipeline's artifacts persistence configuration for this
    # execution. When omitted, the execution uses the configuration defined
    # on the pipeline.
    member execution_artifacts_persistence_configuration_overrides : AWS::IoTSiteWise::ArtifactsPersistenceConfiguration, "executionArtifactsPersistenceConfigurationOverrides"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token, the server returns the
    # cached result from the original successful request without performing
    # the operation again.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workspace_name="
      @workspace_name.inspect(io)
      io << ", pipeline_name="
      @pipeline_name.inspect(io)
      io << ", execution_environment_variable_overrides="
      io << "[REDACTED]"
      io << ", execution_mount_overrides="
      @execution_mount_overrides.inspect(io)
      io << ", execution_priority="
      @execution_priority.inspect(io)
      io << ", execution_artifacts_persistence_configuration_overrides="
      @execution_artifacts_persistence_configuration_overrides.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  # Response structure for StartPipelineExecution operation.
  class StartPipelineExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the created pipeline execution.
    member pipeline_execution_id : ::String, "pipelineExecutionId", required: true

    define_shape_methods
  end

  class StartQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The name of the workspace to query.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The SQL query to execute against the workspace telemetry, annotations,
    # data segment, and dataset data.
    member query_statement : ::String, "queryStatement", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", workspace_name="
      @workspace_name.inspect(io)
      io << ", query_statement="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the response for the StartQuery operation.
  class StartQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the query execution.
    member query_id : ::String, "queryId", required: true

    # **Required.**
    # The initial query status. The value is always SUBMITTED upon creation.
    member status : (AWS::IoTSiteWise::QueryStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::QueryStatus, required: true

    define_shape_methods
  end

  # Input for the StartSearch operation.
  class StartSearchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace whose data is searched.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The natural-language query describing the data to search for.
    member query_statement : ::String, "queryStatement", required: true

    # A unique, case-sensitive identifier you provide to ensure the request
    # is idempotent. Repeating a StartSearch call with the same
    # `clientToken` returns the original search rather than starting a new
    # one. If omitted, the SDK autogenerates one.
    member client_token : ::String, "clientToken"

    # The search strategy to use. Defaults to `QUICK` when omitted.
    member search_type : (AWS::IoTSiteWise::SearchType | ::String), "searchType", converter: AWS::IoTSiteWise::Converters::SearchType

    # Optional filters that restrict the search to a subset of the
    # workspace's data.
    member search_filters : AWS::IoTSiteWise::SearchFilters, "searchFilters"

    # An optional caller-supplied identifier used to group related searches
    # together.
    member group_id : ::String, "groupId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workspace_name="
      @workspace_name.inspect(io)
      io << ", query_statement="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", search_type="
      @search_type.inspect(io)
      io << ", search_filters="
      @search_filters.inspect(io)
      io << ", group_id="
      @group_id.inspect(io)
      io << ">"
    end
  end

  # Output of the StartSearch operation.
  class StartSearchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier assigned to the newly started search.
    member search_id : ::String, "searchId", required: true

    # **Required.**
    # The name of the workspace the search runs against.
    member workspace_name : ::String, "workspaceName", required: true

    # **Required.**
    # The initial status of the search. A newly started search is `QUEUED`.
    member status : (AWS::IoTSiteWise::SearchStatus | ::String), "status", converter: AWS::IoTSiteWise::Converters::SearchStatus, required: true

    # The group identifier associated with the search, if one was supplied
    # on the request.
    member group_id : ::String, "groupId"

    define_shape_methods
  end

  # The storage type that determines I/O performance characteristics. Family
  # name indicates workload pattern, level number indicates performance
  # within that family.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::StorageClass, StorageClass,
    {Standard1, "STANDARD_1", ""},
    {Standard2, "STANDARD_2", ""},
    {Throughput1, "THROUGHPUT_1", ""},
    {Throughput2, "THROUGHPUT_2", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::StorageType, StorageType,
    {SitewiseDefaultStorage, "SITEWISE_DEFAULT_STORAGE", ""},
    {MultiLayerStorage, "MULTI_LAYER_STORAGE", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    # **Required.**
    # A list of key-value pairs that contain metadata for the resource. For
    # more information, see [Tagging your IoT SiteWise
    # resources](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/tag-resources.html)
    # in the *IoT SiteWise User Guide*.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The resource the action will be taken on. This can include asset-based
  # resources and computation model resources.
  class TargetResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the asset, in UUID format.
    member asset_id : ::String, "assetId"

    # The ID of the computation model.
    member computation_model_id : ::String, "computationModelId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::TargetResourceType, TargetResourceType,
    {Asset, "ASSET", ""},
    {ComputationModel, "COMPUTATION_MODEL", ""},
  )

  # The task execution configuration. Specify a
  # [containerTaskConfiguration](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_ContainerTaskConfiguration.html)
  # for a custom container workload.
  module TaskConfiguration
    module Readers
      define_variant_readers(
        {as_container_task_configuration, Variants::ContainerTaskConfiguration, AWS::IoTSiteWise::ContainerTaskConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for running a custom container image on managed compute.
      class ContainerTaskConfiguration
        getter value : AWS::IoTSiteWise::ContainerTaskConfiguration

        def initialize(@value : AWS::IoTSiteWise::ContainerTaskConfiguration)
        end

        include Readers
        override_variant_reader(as_container_task_configuration, AWS::IoTSiteWise::ContainerTaskConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::IoTSiteWise::ContainerTaskConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ContainerTaskConfiguration | Unknown

    define_variant_factories(
      {container_task_configuration, ContainerTaskConfiguration, AWS::IoTSiteWise::ContainerTaskConfiguration},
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
                 when "containerTaskConfiguration" then Variants::ContainerTaskConfiguration.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TaskConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TaskConfiguration",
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
              in Variants::ContainerTaskConfiguration then "containerTaskConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoTSiteWise::TaskConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::IoTSiteWise::TaskConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoTSiteWise::TaskConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoTSiteWise::TaskConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoTSiteWise::TaskConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains summary information about a task.
  class TaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the task.
    member task_name : ::String, "taskName", required: true

    # **Required.**
    # The ARN of the task.
    member task_arn : ::String, "taskArn", required: true

    # **Required.**
    # The version of the task.
    member version : ::String, "version", required: true

    # **Required.**
    # The current lifecycle status of the task.
    member status : AWS::IoTSiteWise::ResourceStatus, "status", required: true

    # **Required.**
    # The time the task was created, in Unix epoch time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the task was last updated, in Unix epoch time.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the task.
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

  # Your request exceeded a rate limit. For example, you might have exceeded
  # the number of IoT SiteWise assets that can be created per second, the
  # allowed number of messages per second, and so on.
  #
  # For more information, see
  # [Quotas](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html)
  # in the *IoT SiteWise User Guide*.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Contains a timestamp with optional nanosecond granularity.
  class TimeInNanos
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The timestamp date, in seconds, in the Unix epoch format. Fractional
    # nanosecond data is provided by `offsetInNanos`.
    member time_in_seconds : ::Int64, "timeInSeconds", required: true

    # The nanosecond offset from `timeInSeconds`.
    member offset_in_nanos : ::Int32, "offsetInNanos"

    define_shape_methods
  end

  # Contains a time interval with a start time and an end time. Use a time
  # interval to restrict an operation, such as a search, to a specific time
  # range.
  class TimeInterval
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start of the time interval.
    member start_time : AWS::IoTSiteWise::TimeInNanos, "startTime", required: true

    # **Required.**
    # The end of the time interval.
    member end_time : AWS::IoTSiteWise::TimeInNanos, "endTime", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::TimeOrdering, TimeOrdering,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  # Contains a summary of a time series (data stream).
  class TimeSeriesSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the time series.
    member time_series_id : ::String, "timeSeriesId", required: true

    # **Required.**
    # The data type of the time series.
    #
    # If you specify `STRUCT`, you must also specify `dataTypeSpec` to
    # identify the type of the structure for this time series.
    member data_type : (AWS::IoTSiteWise::PropertyDataType | ::String), "dataType", converter: AWS::IoTSiteWise::Converters::PropertyDataType, required: true

    # **Required.**
    # The date that the time series was created, in Unix epoch time.
    member time_series_creation_date : ::Time, "timeSeriesCreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date that the time series was last updated, in Unix epoch time.
    member time_series_last_update_date : ::Time, "timeSeriesLastUpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the time series, which has the following format.
    #
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:time-series/${TimeSeriesId}`
    member time_series_arn : ::String, "timeSeriesArn", required: true

    # The ID of the asset in which the asset property was created.
    member asset_id : ::String, "assetId"

    # The ID of the asset property, in UUID format.
    member property_id : ::String, "propertyId"

    # The alias that identifies the time series.
    member alias_ : ::String, "alias"

    # The data type of the structure for this time series. This parameter is
    # required for time series that have the `STRUCT` data type.
    #
    # The options for this parameter depend on the type of the composite
    # model in which you created the asset property that is associated with
    # your time series. Use `AWS/ALARM_STATE` for alarm state in alarm
    # composite models.
    member data_type_spec : ::String, "dataTypeSpec"

    define_shape_methods
  end

  # A single timeseries item to process. Exactly one of timeSeriesId or
  # propertyAlias must be provided.
  class TimeseriesItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier for the timeseries. Mutually exclusive with
    # propertyAlias.
    member time_series_id : ::String, "timeSeriesId"

    # The customer-friendly alias for the timeseries. Mutually exclusive
    # with timeSeriesId.
    member property_alias : ::String, "propertyAlias"

    # The trim settings for the time range to export. Required for VIDEO and
    # TELEMETRY data types; optional for ANNOTATION data types.
    member trim_settings : AWS::IoTSiteWise::TrimSettings, "trimSettings"

    # The optional format settings for the output.
    member format_settings : AWS::IoTSiteWise::FormatSettings, "formatSettings"

    define_shape_methods
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The name of the resource with too many tags.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # You've reached the quota for the number of tags allowed for a resource.
  # For more information, see [Tag naming limits and
  # requirements](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html#tag-conventions)
  # in the *Amazon Web Services General Reference*.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  # Contains tracing information of the SiteWise Assistant's reasoning and
  # data access.
  class Trace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cited text from the data source.
    member text : ::String, "text"

    define_shape_methods
  end

  # Contains an asset transform property. A transform is a one-to-one
  # mapping of a property's data points from one form to another. For
  # example, you can use a transform to convert a Celsius data stream to
  # Fahrenheit by applying the transformation expression to each data point
  # of the Celsius stream. A transform can only have a data type of `DOUBLE`
  # and consume properties with data types of `INTEGER` or `DOUBLE`.
  #
  # For more information, see
  # [Transforms](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-properties.html#transforms)
  # in the *IoT SiteWise User Guide*.
  class Transform
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The mathematical expression that defines the transformation function.
    # You can specify up to 10 variables per expression. You can specify up
    # to 10 functions per expression.
    #
    # For more information, see
    # [Quotas](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html)
    # in the *IoT SiteWise User Guide*.
    member expression : ::String, "expression", required: true

    # **Required.**
    # The list of variables used in the expression.
    member variables : ::Array(AWS::IoTSiteWise::ExpressionVariable), "variables", required: true

    # The processing configuration for the given transform property. You can
    # configure transforms to be kept at the edge or forwarded to the Amazon
    # Web Services Cloud. You can also configure transforms to be computed
    # at the edge or in the cloud.
    member processing_config : AWS::IoTSiteWise::TransformProcessingConfig, "processingConfig"

    define_shape_methods
  end

  # The processing configuration for the given transform property. You can
  # configure transforms to be kept at the edge or forwarded to the Amazon
  # Web Services Cloud. You can also configure transforms to be computed at
  # the edge or in the cloud.
  class TransformProcessingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The compute location for the given transform property.
    member compute_location : (AWS::IoTSiteWise::ComputeLocation | ::String), "computeLocation", converter: AWS::IoTSiteWise::Converters::ComputeLocation, required: true

    member forwarding_config : AWS::IoTSiteWise::ForwardingConfig, "forwardingConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::TraversalDirection, TraversalDirection,
    {Parent, "PARENT", ""},
    {Child, "CHILD", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::TraversalType, TraversalType,
    {PathToRoot, "PATH_TO_ROOT", ""},
  )

  # Contains settings for trimming content to a specific time range.
  class TrimSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start time for the trim range.
    member start_time : AWS::IoTSiteWise::TimeInNanos, "startTime", required: true

    # **Required.**
    # The end time for the trim range. Must be greater than startTime.
    member end_time : AWS::IoTSiteWise::TimeInNanos, "endTime", required: true

    define_shape_methods
  end

  # Contains a tumbling window, which is a repeating fixed-sized,
  # non-overlapping, and contiguous time window. You can use this window in
  # metrics to aggregate data from properties and other assets.
  #
  # You can use `m`, `h`, `d`, and `w` when you specify an interval or
  # offset. Note that `m` represents minutes, `h` represents hours, `d`
  # represents days, and `w` represents weeks. You can also use `s` to
  # represent seconds in `offset`.
  #
  # The `interval` and `offset` parameters support the [ISO 8601
  # format](https://en.wikipedia.org/wiki/ISO_8601). For example, `PT5S`
  # represents 5 seconds, `PT5M` represents 5 minutes, and `PT5H` represents
  # 5 hours.
  class TumblingWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The time interval for the tumbling window. The interval time must be
    # between 1 minute and 1 week.
    #
    # IoT SiteWise computes the `1w` interval the end of Sunday at midnight
    # each week (UTC), the `1d` interval at the end of each day at midnight
    # (UTC), the `1h` interval at the end of each hour, and so on.
    #
    # When IoT SiteWise aggregates data points for metric computations, the
    # start of each interval is exclusive and the end of each interval is
    # inclusive. IoT SiteWise places the computed data point at the end of
    # the interval.
    member interval : ::String, "interval", required: true

    # The offset for the tumbling window. The `offset` parameter accepts the
    # following:
    #
    # - The offset time. For example, if you specify `18h` for `offset` and
    #   `1d` for `interval`, IoT SiteWise aggregates data in one of the
    #   following ways: If you create the metric before or at 6 PM (UTC),
    #   you get the first aggregation result at 6 PM (UTC) on the day when
    #   you create the metric.
    # - If you create the metric after 6 PM (UTC), you get the first
    #   aggregation result at 6 PM (UTC) the next day.
    #
    # The ISO 8601 format.
    #
    # For example, if you specify `PT18H` for `offset` and `1d` for
    # `interval`, IoT SiteWise aggregates data in one of the following ways:
    #
    # - If you create the metric before or at 6 PM (UTC), you get the first
    #   aggregation result at 6 PM (UTC) on the day when you create the
    #   metric.
    # - If you create the metric after 6 PM (UTC), you get the first
    #   aggregation result at 6 PM (UTC) the next day.
    #
    # The 24-hour clock.
    #
    # For example, if you specify `00:03:00` for `offset`, `5m` for
    # `interval`, and you create the metric at 2 PM (UTC), you get the first
    # aggregation result at 2:03 PM (UTC). You get the second aggregation
    # result at 2:08 PM (UTC).
    #
    # The offset time zone.
    #
    # For example, if you specify `2021-07-23T18:00-08` for `offset` and
    # `1d` for `interval`, IoT SiteWise aggregates data in one of the
    # following ways:
    #
    # - If you create the metric before or at 6 PM (PST), you get the first
    #   aggregation result at 6 PM (PST) on the day when you create the
    #   metric.
    # - If you create the metric after 6 PM (PST), you get the first
    #   aggregation result at 6 PM (PST) the next day.
    member offset : ::String, "offset"

    define_shape_methods
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You are not authorized.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the resource to untag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    # **Required.**
    # A list of keys for tags to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the access policy.
    member access_policy_id : ::String, "accessPolicyId", ignore_serialize: true, required: true, http: {location: :label, wire: "accessPolicyId"}

    # **Required.**
    # The identity for this access policy. Choose an IAM Identity Center
    # user, an IAM Identity Center group, or an IAM user.
    member access_policy_identity : AWS::IoTSiteWise::Identity, "accessPolicyIdentity", required: true

    # **Required.**
    # The IoT SiteWise Monitor resource for this access policy. Choose
    # either a portal or a project.
    member access_policy_resource : AWS::IoTSiteWise::Resource, "accessPolicyResource", required: true

    # **Required.**
    # The permission level for this access policy. Note that a project
    # `ADMINISTRATOR` is also known as a project owner.
    member access_policy_permission : (AWS::IoTSiteWise::Permission | ::String), "accessPolicyPermission", converter: AWS::IoTSiteWise::Converters::Permission, required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateAccessPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAssetModelCompositeModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset model, in UUID format.
    member asset_model_id : ::String, "assetModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetModelId"}

    # **Required.**
    # The ID of a composite model on this asset model.
    member asset_model_composite_model_id : ::String, "assetModelCompositeModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetModelCompositeModelId"}

    # An external ID to assign to the asset model. You can only set the
    # external ID of the asset model if it wasn't set when it was created,
    # or you're setting it to the exact same thing as when it was created.
    member asset_model_composite_model_external_id : ::String, "assetModelCompositeModelExternalId"

    # A description for the composite model.
    member asset_model_composite_model_description : ::String, "assetModelCompositeModelDescription"

    # **Required.**
    # A unique name for the composite model.
    member asset_model_composite_model_name : ::String, "assetModelCompositeModelName", required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    # The property definitions of the composite model. For more information,
    # see [Inline custom composite
    # models](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/custom-composite-models.html#inline-composite-models)
    # in the *IoT SiteWise User Guide*.
    #
    # You can specify up to 200 properties per composite model. For more
    # information, see
    # [Quotas](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html)
    # in the *IoT SiteWise User Guide*.
    member asset_model_composite_model_properties : ::Array(AWS::IoTSiteWise::AssetModelProperty), "assetModelCompositeModelProperties"

    # The expected current entity tag (ETag) for the asset model’s latest
    # or active version (specified using `matchForVersionType`). The update
    # request is rejected if the tag does not match the latest or active
    # version's current entity tag. See [Optimistic locking for asset model
    # writes](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/opt-locking-for-model.html)
    # in the *IoT SiteWise User Guide*.
    member if_match : ::String, "ifMatch", ignore_serialize: true, http: {location: :header, wire: "If-Match"}

    # Accepts ***** to reject the update request if an active version
    # (specified using `matchForVersionType` as `ACTIVE`) already exists for
    # the asset model.
    member if_none_match : ::String, "ifNoneMatch", ignore_serialize: true, http: {location: :header, wire: "If-None-Match"}

    # Specifies the asset model version type (`LATEST` or `ACTIVE`) used in
    # conjunction with `If-Match` or `If-None-Match` headers to determine
    # the target ETag for the update operation.
    member match_for_version_type : (AWS::IoTSiteWise::AssetModelVersionType | ::String), "matchForVersionType", converter: AWS::IoTSiteWise::Converters::AssetModelVersionType, ignore_serialize: true, http: {location: :header, wire: "Match-For-Version-Type"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateAssetModelCompositeModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path to the composite model listing the parent composite models.
    member asset_model_composite_model_path : ::Array(AWS::IoTSiteWise::AssetModelCompositeModelPathSegment), "assetModelCompositeModelPath", required: true

    # **Required.**
    member asset_model_status : AWS::IoTSiteWise::AssetModelStatus, "assetModelStatus", required: true

    # The ID of the asset model.
    member asset_model_id : ::String, "assetModelId"

    define_shape_methods
  end

  class UpdateAssetModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset model to update. This can be either the actual ID
    # in UUID format, or else `externalId:` followed by the external ID, if
    # it has one. For more information, see [Referencing objects with
    # external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_model_id : ::String, "assetModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetModelId"}

    # An external ID to assign to the asset model. The asset model must not
    # already have an external ID. The external ID must be unique within
    # your Amazon Web Services account. For more information, see [Using
    # external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member asset_model_external_id : ::String, "assetModelExternalId"

    # **Required.**
    # A unique name for the asset model.
    member asset_model_name : ::String, "assetModelName", required: true

    # A description for the asset model.
    member asset_model_description : ::String, "assetModelDescription"

    # The updated property definitions of the asset model. For more
    # information, see [Asset
    # properties](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-properties.html)
    # in the *IoT SiteWise User Guide*.
    #
    # You can specify up to 200 properties per asset model. For more
    # information, see
    # [Quotas](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html)
    # in the *IoT SiteWise User Guide*.
    member asset_model_properties : ::Array(AWS::IoTSiteWise::AssetModelProperty), "assetModelProperties"

    # The updated hierarchy definitions of the asset model. Each hierarchy
    # specifies an asset model whose assets can be children of any other
    # assets created from this asset model. For more information, see [Asset
    # hierarchies](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-hierarchies.html)
    # in the *IoT SiteWise User Guide*.
    #
    # You can specify up to 10 hierarchies per asset model. For more
    # information, see
    # [Quotas](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/quotas.html)
    # in the *IoT SiteWise User Guide*.
    member asset_model_hierarchies : ::Array(AWS::IoTSiteWise::AssetModelHierarchy), "assetModelHierarchies"

    # The composite models that are part of this asset model. It groups
    # properties (such as attributes, measurements, transforms, and metrics)
    # and child composite models that model parts of your industrial
    # equipment. Each composite model has a type that defines the properties
    # that the composite model supports. Use composite models to define
    # alarms on this asset model.
    #
    # **Note:**
    #
    # When creating custom composite models, you need to use
    # [CreateAssetModelCompositeModel](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CreateAssetModelCompositeModel.html).
    # For more information, see [Creating custom composite models
    # (Components)](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/create-custom-composite-models.html)
    # in the *IoT SiteWise User Guide*.
    member asset_model_composite_models : ::Array(AWS::IoTSiteWise::AssetModelCompositeModel), "assetModelCompositeModels"

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    # The expected current entity tag (ETag) for the asset model’s latest
    # or active version (specified using `matchForVersionType`). The update
    # request is rejected if the tag does not match the latest or active
    # version's current entity tag. See [Optimistic locking for asset model
    # writes](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/opt-locking-for-model.html)
    # in the *IoT SiteWise User Guide*.
    member if_match : ::String, "ifMatch", ignore_serialize: true, http: {location: :header, wire: "If-Match"}

    # Accepts ***** to reject the update request if an active version
    # (specified using `matchForVersionType` as `ACTIVE`) already exists for
    # the asset model.
    member if_none_match : ::String, "ifNoneMatch", ignore_serialize: true, http: {location: :header, wire: "If-None-Match"}

    # Specifies the asset model version type (`LATEST` or `ACTIVE`) used in
    # conjunction with `If-Match` or `If-None-Match` headers to determine
    # the target ETag for the update operation.
    member match_for_version_type : (AWS::IoTSiteWise::AssetModelVersionType | ::String), "matchForVersionType", converter: AWS::IoTSiteWise::Converters::AssetModelVersionType, ignore_serialize: true, http: {location: :header, wire: "Match-For-Version-Type"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateAssetModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the asset model, which contains a state (`UPDATING`
    # after successfully calling this operation) and any error message.
    member asset_model_status : AWS::IoTSiteWise::AssetModelStatus, "assetModelStatus", required: true

    # The ID of the asset model.
    member asset_model_id : ::String, "assetModelId"

    define_shape_methods
  end

  class UpdateAssetPropertyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset to be updated. This can be either the actual ID in
    # UUID format, or else `externalId:` followed by the external ID, if it
    # has one. For more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # **Required.**
    # The ID of the asset property to be updated. This can be either the
    # actual ID in UUID format, or else `externalId:` followed by the
    # external ID, if it has one. For more information, see [Referencing
    # objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member property_id : ::String, "propertyId", ignore_serialize: true, required: true, http: {location: :label, wire: "propertyId"}

    # The alias that identifies the property, such as an OPC-UA server data
    # stream path (for example,
    # `/company/windfarm/3/turbine/7/temperature`). For more information,
    # see [Mapping industrial data streams to asset
    # properties](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/connect-data-streams.html)
    # in the *IoT SiteWise User Guide*.
    #
    # If you omit this parameter, the alias is removed from the property.
    member property_alias : ::String, "propertyAlias"

    # The MQTT notification state (enabled or disabled) for this asset
    # property. When the notification state is enabled, IoT SiteWise
    # publishes property value updates to a unique MQTT topic. For more
    # information, see [Interacting with other
    # services](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/interact-with-other-services.html)
    # in the *IoT SiteWise User Guide*.
    #
    # If you omit this parameter, the notification state is set to
    # `DISABLED`.
    member property_notification_state : (AWS::IoTSiteWise::PropertyNotificationState | ::String), "propertyNotificationState", converter: AWS::IoTSiteWise::Converters::PropertyNotificationState

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    # The unit of measure (such as Newtons or RPM) of the asset property. If
    # you don't specify a value for this parameter, the service uses the
    # value of the `assetModelProperty` in the asset model.
    member property_unit : ::String, "propertyUnit"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateAssetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asset to update. This can be either the actual ID in
    # UUID format, or else `externalId:` followed by the external ID, if it
    # has one. For more information, see [Referencing objects with external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-id-references)
    # in the *IoT SiteWise User Guide*.
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # An external ID to assign to the asset. The asset must not already have
    # an external ID. The external ID must be unique within your Amazon Web
    # Services account. For more information, see [Using external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member asset_external_id : ::String, "assetExternalId"

    # **Required.**
    # A friendly name for the asset.
    member asset_name : ::String, "assetName", required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    # A description for the asset.
    member asset_description : ::String, "assetDescription"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateAssetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the asset, which contains a state (`UPDATING` after
    # successfully calling this operation) and any error message.
    member asset_status : AWS::IoTSiteWise::AssetStatus, "assetStatus", required: true

    # The ID of the asset.
    member asset_id : ::String, "assetId"

    define_shape_methods
  end

  class UpdateComputationModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the computation model.
    member computation_model_id : ::String, "computationModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "computationModelId"}

    # **Required.**
    # The name of the computation model.
    member computation_model_name : ::String, "computationModelName", required: true

    # The description of the computation model.
    member computation_model_description : ::String, "computationModelDescription"

    # **Required.**
    # The configuration for the computation model.
    member computation_model_configuration : AWS::IoTSiteWise::ComputationModelConfiguration, "computationModelConfiguration", required: true

    # **Required.**
    # The data binding for the computation model. Key is a variable name
    # defined in configuration. Value is a
    # `ComputationModelDataBindingValue` referenced by the variable.
    member computation_model_data_binding : ::Hash(::String, AWS::IoTSiteWise::ComputationModelDataBindingValue), "computationModelDataBinding", required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateComputationModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the computation model. It contains a state (UPDATING
    # after successfully calling this operation) and an error message if
    # any.
    member computation_model_status : AWS::IoTSiteWise::ComputationModelStatus, "computationModelStatus", required: true

    define_shape_methods
  end

  class UpdateDashboardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the dashboard to update.
    member dashboard_id : ::String, "dashboardId", ignore_serialize: true, required: true, http: {location: :label, wire: "dashboardId"}

    # **Required.**
    # A new friendly name for the dashboard.
    member dashboard_name : ::String, "dashboardName", required: true

    # A new description for the dashboard.
    member dashboard_description : ::String, "dashboardDescription"

    # **Required.**
    # The new dashboard definition, as specified in a JSON literal.
    #
    # - IoT SiteWise Monitor (Classic) see [Create dashboards
    #   (CLI)](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/create-dashboards-using-aws-cli.html)
    # - IoT SiteWise Monitor (AI-aware) see [Create dashboards
    #   (CLI)](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/create-dashboards-ai-dashboard-cli.html)
    #
    # in the *IoT SiteWise User Guide*
    member dashboard_definition : ::String, "dashboardDefinition", required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateDashboardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the dataset.
    member dataset_id : ::String, "datasetId", ignore_serialize: true, required: true, http: {location: :label, wire: "datasetId"}

    # The name of the workspace that contains the dataset.
    member workspace_name : ::String, "workspaceName"

    # **Required.**
    # The name of the dataset.
    member dataset_name : ::String, "datasetName", required: true

    # A description about the dataset, and its functionality.
    member dataset_description : ::String, "datasetDescription"

    # The updated configuration for the dataset.
    member dataset_config : AWS::IoTSiteWise::DatasetConfig, "datasetConfig"

    # The updated metadata for the dataset.
    member metadata : ::Hash(::String, ::String), "metadata"

    # **Required.**
    # The data source for the dataset.
    member dataset_source : AWS::IoTSiteWise::DatasetSource, "datasetSource", required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the dataset.
    member dataset_id : ::String, "datasetId"

    # The
    # [ARN](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html)
    # of the dataset. The format is
    # `arn:${Partition}:iotsitewise:${Region}:${Account}:dataset/${DatasetId}`.
    member dataset_arn : ::String, "datasetArn"

    # The status of the dataset. This contains the state and any error
    # messages. State is `UPDATING` after a successfull call to this API,
    # and any associated error message. The state is `ACTIVE` when ready to
    # use.
    member dataset_status : AWS::IoTSiteWise::DatasetStatus, "datasetStatus"

    define_shape_methods
  end

  class UpdateGatewayCapabilityConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the gateway to be updated.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The namespace of the gateway capability configuration to be updated.
    # For example, if you configure OPC UA sources for an MQTT-enabled
    # gateway, your OPC-UA capability configuration has the namespace
    # `iotsitewise:opcuacollector:3`.
    member capability_namespace : ::String, "capabilityNamespace", required: true

    # **Required.**
    # The JSON document that defines the configuration for the gateway
    # capability. For more information, see [Configuring data sources
    # (CLI)](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/configure-sources.html#configure-source-cli)
    # in the *IoT SiteWise User Guide*.
    member capability_configuration : ::String, "capabilityConfiguration", required: true

    define_shape_methods
  end

  class UpdateGatewayCapabilityConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The namespace of the gateway capability.
    member capability_namespace : ::String, "capabilityNamespace", required: true

    # **Required.**
    # The synchronization status of the gateway capability configuration.
    # The sync status can be one of the following:
    #
    # - `IN_SYNC` - The gateway is running with the latest configuration.
    # - `OUT_OF_SYNC` - The gateway hasn't received the latest
    #   configuration.
    # - `SYNC_FAILED` - The gateway rejected the latest configuration.
    # - `UNKNOWN` - The gateway hasn't reported its sync status.
    # - `NOT_APPLICABLE` - The gateway doesn't support this capability. This
    #   is most common when integrating partner data sources, because the
    #   data integration is handled externally by the partner.
    #
    # After you update a capability configuration, its sync status is
    # `OUT_OF_SYNC` until the gateway receives and applies or rejects the
    # updated configuration.
    member capability_sync_status : (AWS::IoTSiteWise::CapabilitySyncStatus | ::String), "capabilitySyncStatus", converter: AWS::IoTSiteWise::Converters::CapabilitySyncStatus, required: true

    define_shape_methods
  end

  class UpdateGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the gateway to update.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # A unique name for the gateway.
    member gateway_name : ::String, "gatewayName", required: true

    define_shape_methods
  end

  # Request structure for UpdatePipeline operation.
  class UpdatePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The name of the pipeline to update.
    member pipeline_name : ::String, "pipelineName", ignore_serialize: true, required: true, http: {location: :label, wire: "pipelineName"}

    # A new description for the pipeline.
    member description : ::String, "description"

    # Updated environment variables shared across all compute nodes.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # Updated configuration for retaining artifacts from failed executions.
    # If omitted, the existing configuration is preserved.
    member artifacts_persistence_configuration : AWS::IoTSiteWise::ArtifactsPersistenceConfiguration, "artifactsPersistenceConfiguration"

    # Updated list of compute nodes forming the pipeline DAG.
    member computations : ::Array(AWS::IoTSiteWise::ComputeNode), "computations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workspace_name="
      @workspace_name.inspect(io)
      io << ", pipeline_name="
      @pipeline_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ", artifacts_persistence_configuration="
      @artifacts_persistence_configuration.inspect(io)
      io << ", computations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Response structure for UpdatePipeline operation.
  class UpdatePipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The new version of the pipeline created by this update.
    member version : ::String, "version", required: true

    # **Required.**
    # The current lifecycle status of the pipeline.
    member status : AWS::IoTSiteWise::ResourceStatus, "status", required: true

    define_shape_methods
  end

  class UpdatePortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the portal to update.
    member portal_id : ::String, "portalId", ignore_serialize: true, required: true, http: {location: :label, wire: "portalId"}

    # **Required.**
    # A new friendly name for the portal.
    member portal_name : ::String, "portalName", required: true

    # A new description for the portal.
    member portal_description : ::String, "portalDescription"

    # **Required.**
    # The Amazon Web Services administrator's contact email address.
    member portal_contact_email : ::String, "portalContactEmail", required: true

    member portal_logo_image : AWS::IoTSiteWise::Image, "portalLogoImage"

    # **Required.**
    # The
    # [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of a service role that allows the portal's users to access your IoT
    # SiteWise resources on your behalf. For more information, see [Using
    # service roles for IoT SiteWise
    # Monitor](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/monitor-service-role.html)
    # in the *IoT SiteWise User Guide*.
    member role_arn : ::String, "roleArn", required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    # The email address that sends alarm notifications.
    member notification_sender_email : ::String, "notificationSenderEmail"

    # Contains the configuration information of an alarm created in an IoT
    # SiteWise Monitor portal. You can use the alarm to monitor an asset
    # property and get notified when the asset property value is outside a
    # specified range. For more information, see [Monitoring with
    # alarms](https://docs.aws.amazon.com/iot-sitewise/latest/appguide/monitor-alarms.html)
    # in the *IoT SiteWise Application Guide*.
    member alarms : AWS::IoTSiteWise::Alarms, "alarms"

    # Define the type of portal. The value for IoT SiteWise Monitor
    # (Classic) is `SITEWISE_PORTAL_V1`. The value for IoT SiteWise Monitor
    # (AI-aware) is `SITEWISE_PORTAL_V2`.
    member portal_type : (AWS::IoTSiteWise::PortalType | ::String), "portalType", converter: AWS::IoTSiteWise::Converters::PortalType

    # The configuration entry associated with the specific portal type. The
    # value for IoT SiteWise Monitor (Classic) is `SITEWISE_PORTAL_V1`. The
    # value for IoT SiteWise Monitor (AI-aware) is `SITEWISE_PORTAL_V2`.
    member portal_type_configuration : ::Hash(::String, AWS::IoTSiteWise::PortalTypeEntry), "portalTypeConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " portal_id="
      @portal_id.inspect(io)
      io << ", portal_name="
      @portal_name.inspect(io)
      io << ", portal_description="
      @portal_description.inspect(io)
      io << ", portal_contact_email="
      io << "[REDACTED]"
      io << ", portal_logo_image="
      @portal_logo_image.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", notification_sender_email="
      io << "[REDACTED]"
      io << ", alarms="
      @alarms.inspect(io)
      io << ", portal_type="
      @portal_type.inspect(io)
      io << ", portal_type_configuration="
      @portal_type_configuration.inspect(io)
      io << ">"
    end
  end

  class UpdatePortalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the portal, which contains a state (`UPDATING` after
    # successfully calling this operation) and any error message.
    member portal_status : AWS::IoTSiteWise::PortalStatus, "portalStatus", required: true

    define_shape_methods
  end

  class UpdateProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the project to update.
    member project_id : ::String, "projectId", ignore_serialize: true, required: true, http: {location: :label, wire: "projectId"}

    # **Required.**
    # A new friendly name for the project.
    member project_name : ::String, "projectName", required: true

    # A new description for the project.
    member project_description : ::String, "projectDescription"

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Request structure for UpdateTask operation.
  class UpdateTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # **Required.**
    # The name of the task to update.
    member task_name : ::String, "taskName", ignore_serialize: true, required: true, http: {location: :label, wire: "taskName"}

    # A new description for the task.
    member description : ::String, "description"

    # The updated task execution configuration.
    member task_configuration : AWS::IoTSiteWise::TaskConfiguration::Type, "taskConfiguration", converter: AWS::IoTSiteWise::TaskConfiguration

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workspace_name="
      @workspace_name.inspect(io)
      io << ", task_name="
      @task_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", task_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Response structure for UpdateTask operation.
  class UpdateTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The new version of the task created by this update.
    member version : ::String, "version", required: true

    # **Required.**
    # The current lifecycle status of the task.
    member status : AWS::IoTSiteWise::ResourceStatus, "status", required: true

    define_shape_methods
  end

  class UpdateWorkspaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace to update.
    member workspace_name : ::String, "workspaceName", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceName"}

    # A new description for the workspace.
    member workspace_description : ::String, "workspaceDescription"

    # The encryption configuration for the workspace. Omit this field to
    # leave encryption unchanged. After a customer managed key configuration
    # becomes active, the key can't be changed; supplying the same key is
    # accepted.
    member encryption_configuration : AWS::IoTSiteWise::WorkspaceEncryptionConfiguration, "encryptionConfiguration"

    # A unique, case-sensitive identifier that you provide to ensure that
    # the request is idempotent. If you retry a request that completed
    # successfully using the same client token, the retry succeeds without
    # performing any further actions.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateWorkspaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the workspace after the update, which is `UPDATING` when
    # the operation returns.
    member workspace_status : AWS::IoTSiteWise::WorkspaceStatus, "workspaceStatus", required: true

    define_shape_methods
  end

  # Contains information for a user identity in an access policy.
  class UserIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IAM Identity Center ID of the user.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The validation failed for this query.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Identifies a property value used in an expression.
  class VariableValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the property to use as the variable. You can use the
    # property `name` if it's from the same asset model. If the property has
    # an external ID, you can specify `externalId:` followed by the external
    # ID. For more information, see [Using external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    member property_id : ::String, "propertyId"

    # The ID of the hierarchy to query for the property ID. You can use the
    # hierarchy's name instead of the hierarchy's ID. If the hierarchy has
    # an external ID, you can specify `externalId:` followed by the external
    # ID. For more information, see [Using external
    # IDs](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/object-ids.html#external-ids)
    # in the *IoT SiteWise User Guide*.
    #
    # You use a hierarchy ID instead of a model ID because you can have
    # several hierarchies using the same model and therefore the same
    # `propertyId`. For example, you might have separately grouped assets
    # that come from the same asset model. For more information, see [Asset
    # hierarchies](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/asset-hierarchies.html)
    # in the *IoT SiteWise User Guide*.
    member hierarchy_id : ::String, "hierarchyId"

    # The path of the property.
    member property_path : ::Array(AWS::IoTSiteWise::AssetModelPropertyPathSegment), "propertyPath"

    define_shape_methods
  end

  # Contains an asset property value (of a single type only).
  class Variant
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Asset property data of type string (sequence of characters). The
    # allowed pattern: "^$|[^\u0000-\u001F\u007F]+". The max length is 1024.
    member string_value : ::String, "stringValue"

    # Asset property data of type integer (whole number).
    member integer_value : ::Int32, "integerValue"

    # Asset property data of type double (floating point number). The min
    # value is -10^10. The max value is 10^10. Double.NaN is allowed.
    member double_value : ::Float64, "doubleValue", converter: AWS::JSON::Float64Converter

    # Asset property data of type Boolean (true or false).
    member boolean_value : ::Bool, "booleanValue"

    # The type of null asset property data with BAD and UNCERTAIN qualities.
    member null_value : AWS::IoTSiteWise::PropertyValueNullValue, "nullValue"

    define_shape_methods
  end

  # The allowed video data types.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::VideoDataType, VideoDataType,
    {Mp4, "VIDEO-MP4", ""},
  )

  # Set this period to specify how long your data is stored in the warm tier
  # before it is deleted. You can set this only if cold tier is enabled.
  class WarmTierRetentionPeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of days the data is stored in the warm tier.
    member number_of_days : ::Int32, "numberOfDays"

    # If set to true, the data is stored indefinitely in the warm tier.
    member unlimited : ::Bool, "unlimited"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::WarmTierState, WarmTierState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains the encryption configuration for a workspace.
  class WorkspaceEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The encryption scheme for the workspace. `SITEWISE_DEFAULT_ENCRYPTION`
    # encrypts data with the IoT SiteWise default key.
    # `KMS_BASED_ENCRYPTION` encrypts data with the customer managed KMS key
    # identified by `kmsKeyId`.
    member encryption_type : (AWS::IoTSiteWise::EncryptionType | ::String), "encryptionType", converter: AWS::IoTSiteWise::Converters::EncryptionType, required: true

    # The customer managed KMS key used when `encryptionType` is
    # `KMS_BASED_ENCRYPTION`. Accepts a key ID, key ARN, or key alias.
    # Required for `KMS_BASED_ENCRYPTION`; must be omitted for
    # `SITEWISE_DEFAULT_ENCRYPTION`. After a workspace's customer managed
    # key configuration becomes active, the key can't be changed.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  # Contains the encryption configuration information for a workspace.
  class WorkspaceEncryptionConfigurationInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of encryption used for the workspace.
    member encryption_type : (AWS::IoTSiteWise::EncryptionType | ::String), "encryptionType", converter: AWS::IoTSiteWise::Converters::EncryptionType, required: true

    # The key ARN of the KMS key used for KMS encryption if `encryptionType`
    # is `KMS_BASED_ENCRYPTION`.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  # Contains the details of an error associated with a workspace.
  class WorkspaceErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member code : (AWS::IoTSiteWise::ErrorCode | ::String), "code", converter: AWS::IoTSiteWise::Converters::ErrorCode, required: true

    # **Required.**
    # The error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # The current state of a workspace. The state changes as the workspace is
  # created, updated, or deleted.
  ::AWS::Core.define_aws_enum(::AWS::IoTSiteWise::WorkspaceState, WorkspaceState,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # Contains information about the current status of a workspace.
  class WorkspaceStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current state of the workspace.
    member state : (AWS::IoTSiteWise::WorkspaceState | ::String), "state", converter: AWS::IoTSiteWise::Converters::WorkspaceState, required: true

    # Contains associated error information, if any.
    member error : AWS::IoTSiteWise::WorkspaceErrorDetails, "error"

    define_shape_methods
  end

  # Contains summary information about a workspace, including its name, ARN,
  # status, and creation and update timestamps.
  class WorkspaceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workspace.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the workspace.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the workspace.
    member status : AWS::IoTSiteWise::WorkspaceStatus, "status", required: true

    # **Required.**
    # The date the workspace was created, in Unix epoch time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date the workspace was last updated, in Unix epoch time.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end
end
