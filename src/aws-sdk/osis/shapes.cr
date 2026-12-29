require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::OSIS
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have permissions to access the resource.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Options that specify the configuration of a persistent buffer. To
  # configure how OpenSearch Ingestion encrypts this data, set the
  # `EncryptionAtRestOptions`. For more information, see [Persistent
  # buffering](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/osis-features-overview.html#persistent-buffering).
  class BufferOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether persistent buffering should be enabled.
    member persistent_buffer_enabled : ::Bool, "PersistentBufferEnabled", required: true

    define_shape_methods
  end

  # Progress details for a specific stage of a pipeline configuration
  # change.
  class ChangeProgressStage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stage.
    member name : ::String, "Name"

    # The current status of the stage that the change is in.
    member status : (AWS::OSIS::ChangeProgressStageStatuses | ::String), "Status", converter: AWS::OSIS::Converters::ChangeProgressStageStatuses

    # A description of the stage.
    member description : ::String, "Description"

    # The most recent updated timestamp of the stage.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OSIS::ChangeProgressStageStatuses, ChangeProgressStageStatuses,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # The progress details of a pipeline configuration change.
  class ChangeProgressStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time at which the configuration change is made on the pipeline.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The overall status of the pipeline configuration change.
    member status : (AWS::OSIS::ChangeProgressStatuses | ::String), "Status", converter: AWS::OSIS::Converters::ChangeProgressStatuses

    # The total number of stages required for the pipeline configuration
    # change.
    member total_number_of_stages : ::Int32, "TotalNumberOfStages", default: 0

    # Information about the stages that the pipeline is going through to
    # perform the configuration change.
    member change_progress_stages : ::Array(AWS::OSIS::ChangeProgressStage), "ChangeProgressStages"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OSIS::ChangeProgressStatuses, ChangeProgressStatuses,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # The destination for OpenSearch Ingestion logs sent to Amazon CloudWatch.
  class CloudWatchLogDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the CloudWatch Logs group to send pipeline logs to. You
    # can specify an existing log group or create a new one. For example,
    # `/aws/vendedlogs/OpenSearchService/pipelines`.
    member log_group : ::String, "LogGroup", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The client attempted to remove a resource that is currently in use.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreatePipelineEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the pipeline to create the endpoint
    # for.
    member pipeline_arn : ::String, "PipelineArn", required: true

    # **Required.**
    # Container for the VPC configuration for the pipeline endpoint,
    # including subnet IDs and security group IDs.
    member vpc_options : AWS::OSIS::PipelineEndpointVpcOptions, "VpcOptions", required: true

    define_shape_methods
  end

  class CreatePipelineEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the pipeline associated with the
    # endpoint.
    member pipeline_arn : ::String, "PipelineArn"

    # The unique identifier of the pipeline endpoint.
    member endpoint_id : ::String, "EndpointId"

    # The current status of the pipeline endpoint.
    member status : (AWS::OSIS::PipelineEndpointStatus | ::String), "Status", converter: AWS::OSIS::Converters::PipelineEndpointStatus

    # The ID of the VPC where the pipeline endpoint was created.
    member vpc_id : ::String, "VpcId"

    define_shape_methods
  end

  class CreatePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the OpenSearch Ingestion pipeline to create. Pipeline
    # names are unique across the pipelines owned by an account within an
    # Amazon Web Services Region.
    member pipeline_name : ::String, "PipelineName", required: true

    # **Required.**
    # The minimum pipeline capacity, in Ingestion Compute Units (ICUs).
    member min_units : ::Int32, "MinUnits", required: true

    # **Required.**
    # The maximum pipeline capacity, in Ingestion Compute Units (ICUs).
    member max_units : ::Int32, "MaxUnits", required: true

    # **Required.**
    # The pipeline configuration in YAML format. The command accepts the
    # pipeline configuration as a string or within a .yaml file. If you
    # provide the configuration as a string, each new line must be escaped
    # with `\n`.
    member pipeline_configuration_body : ::String, "PipelineConfigurationBody", required: true

    # Key-value pairs to configure log publishing.
    member log_publishing_options : AWS::OSIS::LogPublishingOptions, "LogPublishingOptions"

    # Container for the values required to configure VPC access for the
    # pipeline. If you don't specify these values, OpenSearch Ingestion
    # creates the pipeline with a public endpoint.
    member vpc_options : AWS::OSIS::VpcOptions, "VpcOptions"

    # Key-value pairs to configure persistent buffering for the pipeline.
    member buffer_options : AWS::OSIS::BufferOptions, "BufferOptions"

    # Key-value pairs to configure encryption for data that is written to a
    # persistent buffer.
    member encryption_at_rest_options : AWS::OSIS::EncryptionAtRestOptions, "EncryptionAtRestOptions"

    # List of tags to add to the pipeline upon creation.
    member tags : ::Array(AWS::OSIS::Tag), "Tags"

    # The Amazon Resource Name (ARN) of the IAM role that grants the
    # pipeline permission to access Amazon Web Services resources.
    member pipeline_role_arn : ::String, "PipelineRoleArn"

    define_shape_methods
  end

  class CreatePipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Container for information about the created pipeline.
    member pipeline : AWS::OSIS::Pipeline, "Pipeline"

    define_shape_methods
  end

  class DeletePipelineEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the pipeline endpoint to delete.
    member endpoint_id : ::String, "EndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "EndpointId"}

    define_shape_methods
  end

  class DeletePipelineEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the pipeline to delete.
    member pipeline_name : ::String, "PipelineName", ignore_serialize: true, required: true, http: {location: :label, wire: "PipelineName"}

    define_shape_methods
  end

  class DeletePipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource from which to delete
    # the policy.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct DisabledOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Exception is thrown when an operation has been disabled.
  class DisabledOperationException < ServiceError
    json_error DisabledOperationExceptionPayload, message: message, message_key: "message"
  end

  # Options to control how OpenSearch encrypts buffer data.
  class EncryptionAtRestOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the KMS key used to encrypt buffer data. By default, data
    # is encrypted using an Amazon Web Services owned key.
    member kms_key_arn : ::String, "KmsKeyArn", required: true

    define_shape_methods
  end

  class GetPipelineBlueprintRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the blueprint to retrieve.
    member blueprint_name : ::String, "BlueprintName", ignore_serialize: true, required: true, http: {location: :label, wire: "BlueprintName"}

    # The format format of the blueprint to retrieve.
    member format : ::String, "Format", ignore_serialize: true, http: {location: :query, wire: "format"}

    define_shape_methods
  end

  class GetPipelineBlueprintResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The requested blueprint in YAML format.
    member blueprint : AWS::OSIS::PipelineBlueprint, "Blueprint"

    # The format of the blueprint.
    member format : ::String, "Format"

    define_shape_methods
  end

  class GetPipelineChangeProgressRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the pipeline.
    member pipeline_name : ::String, "PipelineName", ignore_serialize: true, required: true, http: {location: :label, wire: "PipelineName"}

    define_shape_methods
  end

  class GetPipelineChangeProgressResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the change happening on the pipeline.
    member change_progress_statuses : ::Array(AWS::OSIS::ChangeProgressStatus), "ChangeProgressStatuses"

    define_shape_methods
  end

  class GetPipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the pipeline.
    member pipeline_name : ::String, "PipelineName", ignore_serialize: true, required: true, http: {location: :label, wire: "PipelineName"}

    define_shape_methods
  end

  class GetPipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Detailed information about the requested pipeline.
    member pipeline : AWS::OSIS::Pipeline, "Pipeline"

    define_shape_methods
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which to retrieve
    # the policy.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn"

    # The resource-based policy document in JSON format.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  struct InternalExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed because of an unknown error, exception, or failure
  # (the failure is internal to the service).
  class InternalException < ServiceError
    json_error InternalExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidPaginationTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An invalid pagination token provided in the request.
  class InvalidPaginationTokenException < ServiceError
    json_error InvalidPaginationTokenExceptionPayload, message: message, message_key: "message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You attempted to create more than the allowed number of tags.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListPipelineBlueprintsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class ListPipelineBlueprintsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of available blueprints for Data Prepper.
    member blueprints : ::Array(AWS::OSIS::PipelineBlueprintSummary), "Blueprints"

    define_shape_methods
  end

  class ListPipelineEndpointConnectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of pipeline endpoint connections to return in the
    # response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If your initial `ListPipelineEndpointConnections` operation returns a
    # `nextToken`, you can include the returned `nextToken` in subsequent
    # `ListPipelineEndpointConnections` operations, which returns results in
    # the next page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListPipelineEndpointConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    # A list of pipeline endpoint connections.
    member pipeline_endpoint_connections : ::Array(AWS::OSIS::PipelineEndpointConnection), "PipelineEndpointConnections"

    define_shape_methods
  end

  class ListPipelineEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of pipeline endpoints to return in the response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If your initial `ListPipelineEndpoints` operation returns a
    # `NextToken`, you can include the returned `NextToken` in subsequent
    # `ListPipelineEndpoints` operations, which returns results in the next
    # page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListPipelineEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    # A list of pipeline endpoints.
    member pipeline_endpoints : ::Array(AWS::OSIS::PipelineEndpoint), "PipelineEndpoints"

    define_shape_methods
  end

  class ListPipelinesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If your initial `ListPipelines` operation returns a `nextToken`, you
    # can include the returned `nextToken` in subsequent `ListPipelines`
    # operations, which returns results in the next page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListPipelinesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    # A list of all existing Data Prepper pipelines.
    member pipelines : ::Array(AWS::OSIS::PipelineSummary), "Pipelines"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the pipeline to retrieve tags for.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :query, wire: "arn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tags associated with the given pipeline.
    member tags : ::Array(AWS::OSIS::Tag), "Tags"

    define_shape_methods
  end

  # Container for the values required to configure logging for the pipeline.
  # If you don't specify these values, OpenSearch Ingestion will not publish
  # logs from your application to CloudWatch Logs.
  class LogPublishingOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether logs should be published.
    member is_logging_enabled : ::Bool, "IsLoggingEnabled"

    # The destination for OpenSearch Ingestion logs sent to Amazon
    # CloudWatch Logs. This parameter is required if `IsLoggingEnabled` is
    # set to `true`.
    member cloud_watch_log_destination : AWS::OSIS::CloudWatchLogDestination, "CloudWatchLogDestination"

    define_shape_methods
  end

  # Information about an existing OpenSearch Ingestion pipeline.
  class Pipeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the pipeline.
    member pipeline_name : ::String, "PipelineName"

    # The Amazon Resource Name (ARN) of the pipeline.
    member pipeline_arn : ::String, "PipelineArn"

    # The minimum pipeline capacity, in Ingestion Compute Units (ICUs).
    member min_units : ::Int32, "MinUnits", default: 0

    # The maximum pipeline capacity, in Ingestion Compute Units (ICUs).
    member max_units : ::Int32, "MaxUnits", default: 0

    # The current status of the pipeline.
    member status : (AWS::OSIS::PipelineStatus | ::String), "Status", converter: AWS::OSIS::Converters::PipelineStatus

    # The reason for the current status of the pipeline.
    member status_reason : AWS::OSIS::PipelineStatusReason, "StatusReason"

    # The Data Prepper pipeline configuration in YAML format.
    member pipeline_configuration_body : ::String, "PipelineConfigurationBody"

    # The date and time when the pipeline was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the pipeline was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The ingestion endpoints for the pipeline, which you can send data to.
    member ingest_endpoint_urls : ::Array(::String), "IngestEndpointUrls"

    # Key-value pairs that represent log publishing settings.
    member log_publishing_options : AWS::OSIS::LogPublishingOptions, "LogPublishingOptions"

    # The VPC interface endpoints that have access to the pipeline.
    member vpc_endpoints : ::Array(AWS::OSIS::VpcEndpoint), "VpcEndpoints"

    member buffer_options : AWS::OSIS::BufferOptions, "BufferOptions"

    member encryption_at_rest_options : AWS::OSIS::EncryptionAtRestOptions, "EncryptionAtRestOptions"

    # The VPC endpoint service name for the pipeline.
    member vpc_endpoint_service : ::String, "VpcEndpointService"

    # A list of VPC endpoints that OpenSearch Ingestion has created to other
    # Amazon Web Services services.
    member service_vpc_endpoints : ::Array(AWS::OSIS::ServiceVpcEndpoint), "ServiceVpcEndpoints"

    # Destinations to which the pipeline writes data.
    member destinations : ::Array(AWS::OSIS::PipelineDestination), "Destinations"

    # A list of tags associated with the given pipeline.
    member tags : ::Array(AWS::OSIS::Tag), "Tags"

    # The Amazon Resource Name (ARN) of the IAM role that the pipeline uses
    # to access AWS resources.
    member pipeline_role_arn : ::String, "PipelineRoleArn"

    define_shape_methods
  end

  # Container for information about an OpenSearch Ingestion blueprint.
  class PipelineBlueprint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the blueprint.
    member blueprint_name : ::String, "BlueprintName"

    # The YAML configuration of the blueprint.
    member pipeline_configuration_body : ::String, "PipelineConfigurationBody"

    # The display name of the blueprint.
    member display_name : ::String, "DisplayName"

    # A description of the blueprint.
    member display_description : ::String, "DisplayDescription"

    # The name of the service that the blueprint is associated with.
    member service : ::String, "Service"

    # The use case that the blueprint relates to.
    member use_case : ::String, "UseCase"

    define_shape_methods
  end

  # A summary of an OpenSearch Ingestion blueprint.
  class PipelineBlueprintSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the blueprint.
    member blueprint_name : ::String, "BlueprintName"

    # The display name of the blueprint.
    member display_name : ::String, "DisplayName"

    # A description of the blueprint.
    member display_description : ::String, "DisplayDescription"

    # The name of the service that the blueprint is associated with.
    member service : ::String, "Service"

    # The use case that the blueprint relates to.
    member use_case : ::String, "UseCase"

    define_shape_methods
  end

  # An object representing the destination of a pipeline.
  class PipelineDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the service receiving data from the pipeline.
    member service_name : ::String, "ServiceName"

    # The endpoint receiving data from the pipeline.
    member endpoint : ::String, "Endpoint"

    define_shape_methods
  end

  # Represents a VPC endpoint for an OpenSearch Ingestion pipeline, enabling
  # private connectivity between your VPC and the pipeline.
  class PipelineEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the pipeline associated with this
    # endpoint.
    member pipeline_arn : ::String, "PipelineArn"

    # The unique identifier for the pipeline endpoint.
    member endpoint_id : ::String, "EndpointId"

    # The current status of the pipeline endpoint.
    member status : (AWS::OSIS::PipelineEndpointStatus | ::String), "Status", converter: AWS::OSIS::Converters::PipelineEndpointStatus

    # The ID of the VPC where the pipeline endpoint is created.
    member vpc_id : ::String, "VpcId"

    # Configuration options for the VPC endpoint, including subnet and
    # security group settings.
    member vpc_options : AWS::OSIS::PipelineEndpointVpcOptions, "VpcOptions"

    # The URL used to ingest data to the pipeline through the VPC endpoint.
    member ingest_endpoint_url : ::String, "IngestEndpointUrl"

    define_shape_methods
  end

  # Represents a connection to a pipeline endpoint, containing details about
  # the endpoint association.
  class PipelineEndpointConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the pipeline in the endpoint
    # connection.
    member pipeline_arn : ::String, "PipelineArn"

    # The unique identifier of the endpoint in the connection.
    member endpoint_id : ::String, "EndpointId"

    # The current status of the pipeline endpoint connection.
    member status : (AWS::OSIS::PipelineEndpointStatus | ::String), "Status", converter: AWS::OSIS::Converters::PipelineEndpointStatus

    # The Amazon Web Services account ID that owns the VPC endpoint used in
    # this connection.
    member vpc_endpoint_owner : ::String, "VpcEndpointOwner"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OSIS::PipelineEndpointStatus, PipelineEndpointStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Deleting, "DELETING", ""},
    {Revoking, "REVOKING", ""},
    {Revoked, "REVOKED", ""},
  )

  # Configuration settings for the VPC endpoint, specifying network access
  # controls.
  class PipelineEndpointVpcOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of subnet IDs where the pipeline endpoint network interfaces
    # are created.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # A list of security group IDs that control network access to the
    # pipeline endpoint.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OSIS::PipelineStatus, PipelineStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Starting, "STARTING", ""},
    {StartFailed, "START_FAILED", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
  )

  # Information about a pipeline's current status.
  class PipelineStatusReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of why a pipeline has a certain status.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Summary information for an OpenSearch Ingestion pipeline.
  class PipelineSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the pipeline.
    member status : (AWS::OSIS::PipelineStatus | ::String), "Status", converter: AWS::OSIS::Converters::PipelineStatus

    member status_reason : AWS::OSIS::PipelineStatusReason, "StatusReason"

    # The name of the pipeline.
    member pipeline_name : ::String, "PipelineName"

    # The Amazon Resource Name (ARN) of the pipeline.
    member pipeline_arn : ::String, "PipelineArn"

    # The minimum pipeline capacity, in Ingestion Compute Units (ICUs).
    member min_units : ::Int32, "MinUnits"

    # The maximum pipeline capacity, in Ingestion Compute Units (ICUs).
    member max_units : ::Int32, "MaxUnits"

    # The date and time when the pipeline was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the pipeline was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A list of destinations to which the pipeline writes data.
    member destinations : ::Array(AWS::OSIS::PipelineDestination), "Destinations"

    # A list of tags associated with the given pipeline.
    member tags : ::Array(AWS::OSIS::Tag), "Tags"

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to attach the policy
    # to.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The resource-based policy document in JSON format.
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn"

    # The resource-based policy document that was attached to the resource.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  struct ResourceAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You attempted to create a resource that already exists.
  class ResourceAlreadyExistsException < ServiceError
    json_error ResourceAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You attempted to access or delete a resource that does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  class RevokePipelineEndpointConnectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the pipeline from which to revoke
    # endpoint connections.
    member pipeline_arn : ::String, "PipelineArn", required: true

    # **Required.**
    # A list of endpoint IDs for which to revoke access to the pipeline.
    member endpoint_ids : ::Array(::String), "EndpointIds", required: true

    define_shape_methods
  end

  class RevokePipelineEndpointConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the pipeline from which endpoint
    # connections were revoked.
    member pipeline_arn : ::String, "PipelineArn"

    define_shape_methods
  end

  # A container for information about VPC endpoints that were created to
  # other services
  class ServiceVpcEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the service for which a VPC endpoint was created.
    member service_name : (AWS::OSIS::VpcEndpointServiceName | ::String), "ServiceName", converter: AWS::OSIS::Converters::VpcEndpointServiceName

    # The unique identifier of the VPC endpoint that was created.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    define_shape_methods
  end

  class StartPipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the pipeline to start.
    member pipeline_name : ::String, "PipelineName", ignore_serialize: true, required: true, http: {location: :label, wire: "PipelineName"}

    define_shape_methods
  end

  class StartPipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member pipeline : AWS::OSIS::Pipeline, "Pipeline"

    define_shape_methods
  end

  class StopPipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the pipeline to stop.
    member pipeline_name : ::String, "PipelineName", ignore_serialize: true, required: true, http: {location: :label, wire: "PipelineName"}

    define_shape_methods
  end

  class StopPipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member pipeline : AWS::OSIS::Pipeline, "Pipeline"

    define_shape_methods
  end

  # A tag (key-value pair) for an OpenSearch Ingestion pipeline.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag key. Tag keys must be unique for the pipeline to which they
    # are attached.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value assigned to the corresponding tag key. Tag values can be
    # null and don't have to be unique in a tag set. For example, you can
    # have a key value pair in a tag set of `project : Trinity` and
    # `cost-center : Trinity`
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the pipeline to tag.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :query, wire: "arn"}

    # **Required.**
    # The list of key-value tags to add to the pipeline.
    member tags : ::Array(AWS::OSIS::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the pipeline to remove tags from.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :query, wire: "arn"}

    # **Required.**
    # The tag keys to remove.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdatePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the pipeline to update.
    member pipeline_name : ::String, "PipelineName", ignore_serialize: true, required: true, http: {location: :label, wire: "PipelineName"}

    # The minimum pipeline capacity, in Ingestion Compute Units (ICUs).
    member min_units : ::Int32, "MinUnits"

    # The maximum pipeline capacity, in Ingestion Compute Units (ICUs)
    member max_units : ::Int32, "MaxUnits"

    # The pipeline configuration in YAML format. The command accepts the
    # pipeline configuration as a string or within a .yaml file. If you
    # provide the configuration as a string, each new line must be escaped
    # with `\n`.
    member pipeline_configuration_body : ::String, "PipelineConfigurationBody"

    # Key-value pairs to configure log publishing.
    member log_publishing_options : AWS::OSIS::LogPublishingOptions, "LogPublishingOptions"

    # Key-value pairs to configure persistent buffering for the pipeline.
    member buffer_options : AWS::OSIS::BufferOptions, "BufferOptions"

    # Key-value pairs to configure encryption for data that is written to a
    # persistent buffer.
    member encryption_at_rest_options : AWS::OSIS::EncryptionAtRestOptions, "EncryptionAtRestOptions"

    # The Amazon Resource Name (ARN) of the IAM role that grants the
    # pipeline permission to access Amazon Web Services resources.
    member pipeline_role_arn : ::String, "PipelineRoleArn"

    define_shape_methods
  end

  class UpdatePipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Container for information about the updated pipeline.
    member pipeline : AWS::OSIS::Pipeline, "Pipeline"

    define_shape_methods
  end

  class ValidatePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pipeline configuration in YAML format. The command accepts the
    # pipeline configuration as a string or within a .yaml file. If you
    # provide the configuration as a string, each new line must be escaped
    # with `\n`.
    member pipeline_configuration_body : ::String, "PipelineConfigurationBody", required: true

    define_shape_methods
  end

  class ValidatePipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A boolean indicating whether or not the pipeline configuration is
    # valid.
    member is_valid : ::Bool, "isValid"

    # A list of errors if the configuration is invalid.
    member errors : ::Array(AWS::OSIS::ValidationMessage), "Errors"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An exception for missing or invalid input fields.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # A validation message associated with a `ValidatePipeline` request in
  # OpenSearch Ingestion.
  class ValidationMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The validation message.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Options for attaching a VPC to pipeline.
  class VpcAttachmentOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether a VPC is attached to the pipeline.
    member attach_to_vpc : ::Bool, "AttachToVpc", required: true

    # The CIDR block to be reserved for OpenSearch Ingestion to create
    # elastic network interfaces (ENIs).
    member cidr_block : ::String, "CidrBlock"

    define_shape_methods
  end

  # An OpenSearch Ingestion-managed VPC endpoint that will access one or
  # more pipelines.
  class VpcEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the endpoint.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    # The ID for your VPC. Amazon Web Services PrivateLink generates this
    # value when you create a VPC.
    member vpc_id : ::String, "VpcId"

    # Information about the VPC, including associated subnets and security
    # groups.
    member vpc_options : AWS::OSIS::VpcOptions, "VpcOptions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OSIS::VpcEndpointManagement, VpcEndpointManagement,
    {Customer, "CUSTOMER", ""},
    {Service, "SERVICE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OSIS::VpcEndpointServiceName, VpcEndpointServiceName,
    {OpensearchServerless, "OPENSEARCH_SERVERLESS", ""},
  )

  # Options that specify the subnets and security groups for an OpenSearch
  # Ingestion VPC endpoint.
  class VpcOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of subnet IDs associated with the VPC endpoint.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    # A list of security groups associated with the VPC endpoint.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # Options for attaching a VPC to a pipeline.
    member vpc_attachment_options : AWS::OSIS::VpcAttachmentOptions, "VpcAttachmentOptions"

    # Defines whether you or Amazon OpenSearch Ingestion service create and
    # manage the VPC endpoint configured for the pipeline.
    member vpc_endpoint_management : (AWS::OSIS::VpcEndpointManagement | ::String), "VpcEndpointManagement", converter: AWS::OSIS::Converters::VpcEndpointManagement

    define_shape_methods
  end
end
