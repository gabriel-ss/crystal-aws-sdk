require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::OSIS
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("osis", config, sdk_id: "OSIS")
    end

    # Creates an OpenSearch Ingestion pipeline. For more information, see
    # [Creating Amazon OpenSearch Ingestion
    # pipelines](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/creating-pipeline.html).
    rest_operation create_pipeline, "CreatePipeline", ::AWS::OSIS::CreatePipelineRequest, ::AWS::OSIS::CreatePipelineResponse, "POST", "/2022-01-01/osis/createPipeline",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ValidationException]

    # Creates a VPC endpoint for an OpenSearch Ingestion pipeline. Pipeline
    # endpoints allow you to ingest data from your VPC into pipelines that
    # you have access to.
    rest_operation create_pipeline_endpoint, "CreatePipelineEndpoint", ::AWS::OSIS::CreatePipelineEndpointRequest, ::AWS::OSIS::CreatePipelineEndpointResponse, "POST", "/2022-01-01/osis/createPipelineEndpoint",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Deletes an OpenSearch Ingestion pipeline. For more information, see
    # [Deleting Amazon OpenSearch Ingestion
    # pipelines](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/delete-pipeline.html).
    rest_operation delete_pipeline, "DeletePipeline", ::AWS::OSIS::DeletePipelineRequest, ::AWS::OSIS::DeletePipelineResponse, "DELETE", "/2022-01-01/osis/deletePipeline/{PipelineName}", path_shape: "DeletePipelineRequest",
      errors: [AccessDeniedException, ConflictException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Deletes a VPC endpoint for an OpenSearch Ingestion pipeline.
    rest_operation delete_pipeline_endpoint, "DeletePipelineEndpoint", ::AWS::OSIS::DeletePipelineEndpointRequest, ::AWS::OSIS::DeletePipelineEndpointResponse, "DELETE", "/2022-01-01/osis/deletePipelineEndpoint/{EndpointId}", path_shape: "DeletePipelineEndpointRequest",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, ValidationException]

    # Deletes a resource-based policy from an OpenSearch Ingestion resource.
    rest_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::OSIS::DeleteResourcePolicyRequest, ::AWS::OSIS::DeleteResourcePolicyResponse, "DELETE", "/2022-01-01/osis/resourcePolicy/{ResourceArn}", path_shape: "DeleteResourcePolicyRequest",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Retrieves information about an OpenSearch Ingestion pipeline.
    rest_operation get_pipeline, "GetPipeline", ::AWS::OSIS::GetPipelineRequest, ::AWS::OSIS::GetPipelineResponse, "GET", "/2022-01-01/osis/getPipeline/{PipelineName}", path_shape: "GetPipelineRequest",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Retrieves information about a specific blueprint for OpenSearch
    # Ingestion. Blueprints are templates for the configuration needed for a
    # `CreatePipeline` request. For more information, see [Using blueprints
    # to create a
    # pipeline](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/creating-pipeline.html#pipeline-blueprint).
    rest_operation get_pipeline_blueprint, "GetPipelineBlueprint", ::AWS::OSIS::GetPipelineBlueprintRequest, ::AWS::OSIS::GetPipelineBlueprintResponse, "GET", "/2022-01-01/osis/getPipelineBlueprint/{BlueprintName}", path_shape: "GetPipelineBlueprintRequest",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Returns progress information for the current change happening on an
    # OpenSearch Ingestion pipeline. Currently, this operation only returns
    # information when a pipeline is being created.
    #
    # For more information, see [Tracking the status of pipeline
    # creation](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/creating-pipeline.html#get-pipeline-progress).
    rest_operation get_pipeline_change_progress, "GetPipelineChangeProgress", ::AWS::OSIS::GetPipelineChangeProgressRequest, ::AWS::OSIS::GetPipelineChangeProgressResponse, "GET", "/2022-01-01/osis/getPipelineChangeProgress/{PipelineName}", path_shape: "GetPipelineChangeProgressRequest",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Retrieves the resource-based policy attached to an OpenSearch
    # Ingestion resource.
    rest_operation get_resource_policy, "GetResourcePolicy", ::AWS::OSIS::GetResourcePolicyRequest, ::AWS::OSIS::GetResourcePolicyResponse, "GET", "/2022-01-01/osis/resourcePolicy/{ResourceArn}", path_shape: "GetResourcePolicyRequest",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Retrieves a list of all available blueprints for Data Prepper. For
    # more information, see [Using blueprints to create a
    # pipeline](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/creating-pipeline.html#pipeline-blueprint).
    rest_operation list_pipeline_blueprints, "ListPipelineBlueprints", ::AWS::OSIS::ListPipelineBlueprintsRequest, ::AWS::OSIS::ListPipelineBlueprintsResponse, "POST", "/2022-01-01/osis/listPipelineBlueprints",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, InvalidPaginationTokenException, ValidationException]

    # Lists the pipeline endpoints connected to pipelines in your account.
    rest_operation list_pipeline_endpoint_connections, "ListPipelineEndpointConnections", ::AWS::OSIS::ListPipelineEndpointConnectionsRequest, ::AWS::OSIS::ListPipelineEndpointConnectionsResponse, "GET", "/2022-01-01/osis/listPipelineEndpointConnections",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, LimitExceededException, ValidationException]

    # Lists all pipeline endpoints in your account.
    rest_operation list_pipeline_endpoints, "ListPipelineEndpoints", ::AWS::OSIS::ListPipelineEndpointsRequest, ::AWS::OSIS::ListPipelineEndpointsResponse, "GET", "/2022-01-01/osis/listPipelineEndpoints",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, LimitExceededException, ValidationException]

    # Lists all OpenSearch Ingestion pipelines in the current Amazon Web
    # Services account and Region. For more information, see [Viewing Amazon
    # OpenSearch Ingestion
    # pipelines](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/list-pipeline.html).
    rest_operation list_pipelines, "ListPipelines", ::AWS::OSIS::ListPipelinesRequest, ::AWS::OSIS::ListPipelinesResponse, "GET", "/2022-01-01/osis/listPipelines",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, InvalidPaginationTokenException, ValidationException]

    # Lists all resource tags associated with an OpenSearch Ingestion
    # pipeline. For more information, see [Tagging Amazon OpenSearch
    # Ingestion
    # pipelines](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/tag-pipeline.html).
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::OSIS::ListTagsForResourceRequest, ::AWS::OSIS::ListTagsForResourceResponse, "GET", "/2022-01-01/osis/listTagsForResource",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Attaches a resource-based policy to an OpenSearch Ingestion resource.
    # Resource-based policies grant permissions to principals to perform
    # actions on the resource.
    rest_operation put_resource_policy, "PutResourcePolicy", ::AWS::OSIS::PutResourcePolicyRequest, ::AWS::OSIS::PutResourcePolicyResponse, "PUT", "/2022-01-01/osis/resourcePolicy/{ResourceArn}", path_shape: "PutResourcePolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Revokes pipeline endpoints from specified endpoint IDs.
    rest_operation revoke_pipeline_endpoint_connections, "RevokePipelineEndpointConnections", ::AWS::OSIS::RevokePipelineEndpointConnectionsRequest, ::AWS::OSIS::RevokePipelineEndpointConnectionsResponse, "POST", "/2022-01-01/osis/revokePipelineEndpointConnections",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, LimitExceededException, ValidationException]

    # Starts an OpenSearch Ingestion pipeline. For more information, see
    # [Starting an OpenSearch Ingestion
    # pipeline](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/pipeline--stop-start.html#pipeline--start).
    rest_operation start_pipeline, "StartPipeline", ::AWS::OSIS::StartPipelineRequest, ::AWS::OSIS::StartPipelineResponse, "PUT", "/2022-01-01/osis/startPipeline/{PipelineName}", path_shape: "StartPipelineRequest",
      errors: [AccessDeniedException, ConflictException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Stops an OpenSearch Ingestion pipeline. For more information, see
    # [Stopping an OpenSearch Ingestion
    # pipeline](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/pipeline--stop-start.html#pipeline--stop).
    rest_operation stop_pipeline, "StopPipeline", ::AWS::OSIS::StopPipelineRequest, ::AWS::OSIS::StopPipelineResponse, "PUT", "/2022-01-01/osis/stopPipeline/{PipelineName}", path_shape: "StopPipelineRequest",
      errors: [AccessDeniedException, ConflictException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Tags an OpenSearch Ingestion pipeline. For more information, see
    # [Tagging Amazon OpenSearch Ingestion
    # pipelines](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/tag-pipeline.html).
    rest_operation tag_resource, "TagResource", ::AWS::OSIS::TagResourceRequest, ::AWS::OSIS::TagResourceResponse, "POST", "/2022-01-01/osis/tagResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Removes one or more tags from an OpenSearch Ingestion pipeline. For
    # more information, see [Tagging Amazon OpenSearch Ingestion
    # pipelines](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/tag-pipeline.html).
    rest_operation untag_resource, "UntagResource", ::AWS::OSIS::UntagResourceRequest, ::AWS::OSIS::UntagResourceResponse, "POST", "/2022-01-01/osis/untagResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Updates an OpenSearch Ingestion pipeline. For more information, see
    # [Updating Amazon OpenSearch Ingestion
    # pipelines](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/update-pipeline.html).
    rest_operation update_pipeline, "UpdatePipeline", ::AWS::OSIS::UpdatePipelineRequest, ::AWS::OSIS::UpdatePipelineResponse, "PUT", "/2022-01-01/osis/updatePipeline/{PipelineName}", path_shape: "UpdatePipelineRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DisabledOperationException, InternalException, ResourceNotFoundException, ValidationException]

    # Checks whether an OpenSearch Ingestion pipeline configuration is valid
    # prior to creation. For more information, see [Creating Amazon
    # OpenSearch Ingestion
    # pipelines](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/creating-pipeline.html).
    rest_operation validate_pipeline, "ValidatePipeline", ::AWS::OSIS::ValidatePipelineRequest, ::AWS::OSIS::ValidatePipelineResponse, "POST", "/2022-01-01/osis/validatePipeline",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DisabledOperationException, InternalException, ValidationException]

    def list_pipeline_endpoint_connections_pages(input : ListPipelineEndpointConnectionsRequest) : ::Iterator(ListPipelineEndpointConnectionsResponse)
      Paginators::ListPipelineEndpointConnections.new(self, input)
    end

    define_kwargs_overload(:list_pipeline_endpoint_connections_pages, ListPipelineEndpointConnectionsRequest, ::Iterator(ListPipelineEndpointConnectionsResponse))

    def list_pipeline_endpoint_connections_each_item(input : ListPipelineEndpointConnectionsRequest) : ::Iterator(PipelineEndpointConnection)
      list_pipeline_endpoint_connections_pages(input).flat_map do |page|
        page.pipeline_endpoint_connections || ::Array(PipelineEndpointConnection?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pipeline_endpoint_connections_each_item, ListPipelineEndpointConnectionsRequest, ::Iterator(PipelineEndpointConnection))

    def list_pipeline_endpoints_pages(input : ListPipelineEndpointsRequest) : ::Iterator(ListPipelineEndpointsResponse)
      Paginators::ListPipelineEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_pipeline_endpoints_pages, ListPipelineEndpointsRequest, ::Iterator(ListPipelineEndpointsResponse))

    def list_pipeline_endpoints_each_item(input : ListPipelineEndpointsRequest) : ::Iterator(PipelineEndpoint)
      list_pipeline_endpoints_pages(input).flat_map do |page|
        page.pipeline_endpoints || ::Array(PipelineEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pipeline_endpoints_each_item, ListPipelineEndpointsRequest, ::Iterator(PipelineEndpoint))

    def list_pipelines_pages(input : ListPipelinesRequest) : ::Iterator(ListPipelinesResponse)
      Paginators::ListPipelines.new(self, input)
    end

    define_kwargs_overload(:list_pipelines_pages, ListPipelinesRequest, ::Iterator(ListPipelinesResponse))

    def list_pipelines_each_item(input : ListPipelinesRequest) : ::Iterator(PipelineSummary)
      list_pipelines_pages(input).flat_map do |page|
        page.pipelines || ::Array(PipelineSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pipelines_each_item, ListPipelinesRequest, ::Iterator(PipelineSummary))
    OPERATIONS = {
      {name: :create_pipeline, input: CreatePipelineRequest, output: CreatePipelineResponse, kind: :request},
      {name: :create_pipeline_endpoint, input: CreatePipelineEndpointRequest, output: CreatePipelineEndpointResponse, kind: :request},
      {name: :delete_pipeline, input: DeletePipelineRequest, output: DeletePipelineResponse, kind: :request},
      {name: :delete_pipeline_endpoint, input: DeletePipelineEndpointRequest, output: DeletePipelineEndpointResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :get_pipeline, input: GetPipelineRequest, output: GetPipelineResponse, kind: :request},
      {name: :get_pipeline_blueprint, input: GetPipelineBlueprintRequest, output: GetPipelineBlueprintResponse, kind: :request},
      {name: :get_pipeline_change_progress, input: GetPipelineChangeProgressRequest, output: GetPipelineChangeProgressResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :list_pipeline_blueprints, input: ListPipelineBlueprintsRequest, output: ListPipelineBlueprintsResponse, kind: :request},
      {name: :list_pipeline_endpoint_connections, input: ListPipelineEndpointConnectionsRequest, output: ListPipelineEndpointConnectionsResponse, kind: :request},
      {name: :list_pipeline_endpoints, input: ListPipelineEndpointsRequest, output: ListPipelineEndpointsResponse, kind: :request},
      {name: :list_pipelines, input: ListPipelinesRequest, output: ListPipelinesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :revoke_pipeline_endpoint_connections, input: RevokePipelineEndpointConnectionsRequest, output: RevokePipelineEndpointConnectionsResponse, kind: :request},
      {name: :start_pipeline, input: StartPipelineRequest, output: StartPipelineResponse, kind: :request},
      {name: :stop_pipeline, input: StopPipelineRequest, output: StopPipelineResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_pipeline, input: UpdatePipelineRequest, output: UpdatePipelineResponse, kind: :request},
      {name: :validate_pipeline, input: ValidatePipelineRequest, output: ValidatePipelineResponse, kind: :request},
    }
  end
end
