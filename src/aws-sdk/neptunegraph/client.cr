require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::NeptuneGraph
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "neptune-graph", sdk_id: "Neptune Graph")
    end

    private RETRYABLE_ERRORS_CANCELQUERY                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELQUERY                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_EXECUTEQUERY                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_EXECUTEQUERY               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETGRAPHSUMMARY             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETGRAPHSUMMARY            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUERY                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETQUERY                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTQUERIES                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTQUERIES                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEGRAPH                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEGRAPH                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEGRAPH                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEGRAPH                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETGRAPH                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETGRAPH                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTGRAPHS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTGRAPHS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_RESETGRAPH                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_RESETGRAPH                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_RESTOREGRAPHFROMSNAPSHOT    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_RESTOREGRAPHFROMSNAPSHOT   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTGRAPH                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTGRAPH                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STOPGRAPH                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STOPGRAPH                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEGRAPH                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEGRAPH                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPRIVATEGRAPHENDPOINT  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPRIVATEGRAPHENDPOINT = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPRIVATEGRAPHENDPOINT  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPRIVATEGRAPHENDPOINT = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPRIVATEGRAPHENDPOINT     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPRIVATEGRAPHENDPOINT    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPRIVATEGRAPHENDPOINTS   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPRIVATEGRAPHENDPOINTS  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEGRAPHSNAPSHOT         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEGRAPHSNAPSHOT        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEGRAPHSNAPSHOT         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEGRAPHSNAPSHOT        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETGRAPHSNAPSHOT            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETGRAPHSNAPSHOT           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTGRAPHSNAPSHOTS          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTGRAPHSNAPSHOTS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELEXPORTTASK            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELEXPORTTASK           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELIMPORTTASK            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELIMPORTTASK           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEGRAPHUSINGIMPORTTASK  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEGRAPHUSINGIMPORTTASK = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETEXPORTTASK               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETEXPORTTASK              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETIMPORTTASK               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETIMPORTTASK              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTEXPORTTASKS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTEXPORTTASKS            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTIMPORTTASKS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTIMPORTTASKS            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTEXPORTTASK             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTEXPORTTASK            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTIMPORTTASK             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTIMPORTTASK            = ::Set(::String){"ThrottlingException"}
    # Cancels a specified query.
    rest_operation cancel_query, "CancelQuery", ::AWS::NeptuneGraph::CancelQueryRequest, nil, "DELETE", "/queries/{queryId}", return_type: Nil, path_shape: "CancelQueryInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELQUERY, throttling_error_codes: THROTTLING_ERRORS_CANCELQUERY},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "DataPlane"),
      host_prefix: {"", AWS::Core::HttpField.validate_host_label!(AWS::Core::HttpField.to_label(::AWS.required_non_blank_field!(input.graph_identifier, "CancelQueryInput", "graph_identifier")), "CancelQuery", "graph_identifier"), "."}.join("")

    # Execute an openCypher query.
    #
    # When invoking this operation in a Neptune Analytics cluster, the IAM
    # user or role making the request must have a policy attached that
    # allows one of the following IAM actions in that cluster, depending on
    # the query:
    #
    # - neptune-graph:ReadDataViaQuery
    # - neptune-graph:WriteDataViaQuery
    # - neptune-graph:DeleteDataViaQuery
    def execute_query(input : ExecuteQueryRequest, &__user_block : ExecuteQueryResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = "/queries"
      headers = input.make_headers
      body = input.to_json
      stream_exec("POST", path, "ExecuteQuery", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_streaming: true, retryable_error_codes: RETRYABLE_ERRORS_EXECUTEQUERY, throttling_error_codes: THROTTLING_ERRORS_EXECUTEQUERY), endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new, static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "DataPlane"), host_prefix: {"", AWS::Core::HttpField.validate_host_label!(AWS::Core::HttpField.to_label(::AWS.required_non_blank_field!(input.graph_identifier, "ExecuteQueryInput", "graph_identifier")), "ExecuteQuery", "graph_identifier"), "."}.join("")) do |__response|
        if __response.success?
          __user_block.call(ExecuteQueryResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"   then raise AccessDeniedException.from_response(__response, __err_body)
          when "ConflictException"       then raise ConflictException.from_response(__response, __err_body)
          when "InternalServerException" then raise InternalServerException.from_response(__response, __err_body)
          when "ThrottlingException"     then raise ThrottlingException.from_response(__response, __err_body)
          when "UnprocessableException"  then raise UnprocessableException.from_response(__response, __err_body)
          when "ValidationException"     then raise ValidationException.from_response(__response, __err_body)
          else                                raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:execute_query, ::AWS::NeptuneGraph::ExecuteQueryRequest, ::AWS::NeptuneGraph::ExecuteQueryResponse)

    def execute_query(input : ExecuteQueryRequest) : ExecuteQueryResponse
      input.validate! if @config.validate_input?
      path = "/queries"
      headers = input.make_headers
      body = input.to_json
      __captured : ExecuteQueryResponse? = nil
      stream_exec("POST", path, "ExecuteQuery", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_streaming: true, retryable_error_codes: RETRYABLE_ERRORS_EXECUTEQUERY, throttling_error_codes: THROTTLING_ERRORS_EXECUTEQUERY), endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new, static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "DataPlane"), host_prefix: {"", AWS::Core::HttpField.validate_host_label!(AWS::Core::HttpField.to_label(::AWS.required_non_blank_field!(input.graph_identifier, "ExecuteQueryInput", "graph_identifier")), "ExecuteQuery", "graph_identifier"), "."}.join("")) do |__response|
        if __response.success?
          __resp = ExecuteQueryResponse.from_streaming_response(__response)
          if __body = __resp.payload
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.payload = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"   then raise AccessDeniedException.from_response(__response, __err_body)
          when "ConflictException"       then raise ConflictException.from_response(__response, __err_body)
          when "InternalServerException" then raise InternalServerException.from_response(__response, __err_body)
          when "ThrottlingException"     then raise ThrottlingException.from_response(__response, __err_body)
          when "UnprocessableException"  then raise UnprocessableException.from_response(__response, __err_body)
          when "ValidationException"     then raise ValidationException.from_response(__response, __err_body)
          else                                raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:execute_query, ::AWS::NeptuneGraph::ExecuteQueryRequest, ::AWS::NeptuneGraph::ExecuteQueryResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _execute_query_request_parts(input : ExecuteQueryRequest) : ::AWS::PreparedRequest(::AWS::NeptuneGraph::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/queries"
      ::AWS::PreparedRequest(::AWS::NeptuneGraph::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "ExecuteQuery",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new,
        static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "DataPlane"),
        host_prefix: {"", AWS::Core::HttpField.validate_host_label!(AWS::Core::HttpField.to_label(::AWS.required_non_blank_field!(input.graph_identifier, "ExecuteQueryInput", "graph_identifier")), "ExecuteQuery", "graph_identifier"), "."}.join(""),
        body: input.to_json,
        content_type: "application/json",
      )
    end

    # Gets a graph summary for a property graph.
    rest_operation get_graph_summary, "GetGraphSummary", ::AWS::NeptuneGraph::GetGraphSummaryRequest, ::AWS::NeptuneGraph::GetGraphSummaryResponse, "GET", "/summary",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETGRAPHSUMMARY, throttling_error_codes: THROTTLING_ERRORS_GETGRAPHSUMMARY},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "DataPlane"),
      host_prefix: {"", AWS::Core::HttpField.validate_host_label!(AWS::Core::HttpField.to_label(::AWS.required_non_blank_field!(input.graph_identifier, "GetGraphSummaryInput", "graph_identifier")), "GetGraphSummary", "graph_identifier"), "."}.join("")

    # Retrieves the status of a specified query.
    #
    # **Note:**
    #
    # When invoking this operation in a Neptune Analytics cluster, the IAM
    # user or role making the request must have the
    # `neptune-graph:GetQueryStatus` IAM action attached.
    rest_operation get_query, "GetQuery", ::AWS::NeptuneGraph::GetQueryRequest, ::AWS::NeptuneGraph::GetQueryResponse, "GET", "/queries/{queryId}", path_shape: "GetQueryInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUERY, throttling_error_codes: THROTTLING_ERRORS_GETQUERY},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "DataPlane"),
      host_prefix: {"", AWS::Core::HttpField.validate_host_label!(AWS::Core::HttpField.to_label(::AWS.required_non_blank_field!(input.graph_identifier, "GetQueryInput", "graph_identifier")), "GetQuery", "graph_identifier"), "."}.join("")

    # Lists active openCypher queries.
    rest_operation list_queries, "ListQueries", ::AWS::NeptuneGraph::ListQueriesRequest, ::AWS::NeptuneGraph::ListQueriesResponse, "GET", "/queries",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTQUERIES, throttling_error_codes: THROTTLING_ERRORS_LISTQUERIES},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "DataPlane"),
      host_prefix: {"", AWS::Core::HttpField.validate_host_label!(AWS::Core::HttpField.to_label(::AWS.required_non_blank_field!(input.graph_identifier, "ListQueriesInput", "graph_identifier")), "ListQueries", "graph_identifier"), "."}.join("")

    # Lists tags associated with a specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::NeptuneGraph::ListTagsForResourceRequest, ::AWS::NeptuneGraph::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Adds tags to the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::NeptuneGraph::TagResourceRequest, ::AWS::NeptuneGraph::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Removes the specified tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::NeptuneGraph::UntagResourceRequest, ::AWS::NeptuneGraph::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceInput",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Creates a new Neptune Analytics graph.
    #
    # Neptune Analytics supports two types of graphs, selected using
    # `computeConfiguration`:
    #
    # - *Provisioned graphs* use dedicated compute that is always available.
    #   Use provisioned graphs for workloads that require higher memory or
    #   predictable latency.
    # - *Graph sessions* use ephemeral compute that is bootstrapped when a
    #   query is sent to the graph. The compute is automatically stopped
    #   after a few minutes with no traffic. The next query sent to the
    #   graph bootstraps the compute again, so queries that bootstrap the
    #   compute are subject to cold start latency.
    rest_operation create_graph, "CreateGraph", ::AWS::NeptuneGraph::CreateGraphRequest, ::AWS::NeptuneGraph::CreateGraphResponse, "POST", "/graphs",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEGRAPH, throttling_error_codes: THROTTLING_ERRORS_CREATEGRAPH},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Deletes the specified graph. Graphs cannot be deleted if
    # delete-protection is enabled.
    rest_operation delete_graph, "DeleteGraph", ::AWS::NeptuneGraph::DeleteGraphRequest, ::AWS::NeptuneGraph::DeleteGraphResponse, "DELETE", "/graphs/{graphIdentifier}", path_shape: "DeleteGraphInput",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEGRAPH, throttling_error_codes: THROTTLING_ERRORS_DELETEGRAPH},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Gets information about a specified graph.
    rest_operation get_graph, "GetGraph", ::AWS::NeptuneGraph::GetGraphRequest, ::AWS::NeptuneGraph::GetGraphResponse, "GET", "/graphs/{graphIdentifier}", path_shape: "GetGraphInput",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETGRAPH, throttling_error_codes: THROTTLING_ERRORS_GETGRAPH},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Lists available Neptune Analytics graphs.
    rest_operation list_graphs, "ListGraphs", ::AWS::NeptuneGraph::ListGraphsRequest, ::AWS::NeptuneGraph::ListGraphsResponse, "GET", "/graphs",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTGRAPHS, throttling_error_codes: THROTTLING_ERRORS_LISTGRAPHS},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Empties the data from a specified Neptune Analytics graph.
    rest_operation reset_graph, "ResetGraph", ::AWS::NeptuneGraph::ResetGraphRequest, ::AWS::NeptuneGraph::ResetGraphResponse, "PUT", "/graphs/{graphIdentifier}", path_shape: "ResetGraphInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESETGRAPH, throttling_error_codes: THROTTLING_ERRORS_RESETGRAPH},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Restores a graph from a snapshot.
    rest_operation restore_graph_from_snapshot, "RestoreGraphFromSnapshot", ::AWS::NeptuneGraph::RestoreGraphFromSnapshotRequest, ::AWS::NeptuneGraph::RestoreGraphFromSnapshotResponse, "POST", "/snapshots/{snapshotIdentifier}/restore", path_shape: "RestoreGraphFromSnapshotInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESTOREGRAPHFROMSNAPSHOT, throttling_error_codes: THROTTLING_ERRORS_RESTOREGRAPHFROMSNAPSHOT},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Starts the specific graph.
    #
    # **Note:**
    #
    # Graph sessions are started automatically when a query is sent to the
    # graph. While this API is supported for graph sessions, it isn't
    # required.
    rest_operation start_graph, "StartGraph", ::AWS::NeptuneGraph::StartGraphRequest, ::AWS::NeptuneGraph::StartGraphResponse, "POST", "/graphs/{graphIdentifier}/start", path_shape: "StartGraphInput",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTGRAPH, throttling_error_codes: THROTTLING_ERRORS_STARTGRAPH},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Stops the specific graph.
    #
    # **Note:**
    #
    # Graph sessions are stopped automatically after a few minutes with no
    # traffic. While this API is supported for graph sessions, it isn't
    # required.
    rest_operation stop_graph, "StopGraph", ::AWS::NeptuneGraph::StopGraphRequest, ::AWS::NeptuneGraph::StopGraphResponse, "POST", "/graphs/{graphIdentifier}/stop", path_shape: "StopGraphInput",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPGRAPH, throttling_error_codes: THROTTLING_ERRORS_STOPGRAPH},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Updates the configuration of a specified Neptune Analytics graph
    rest_operation update_graph, "UpdateGraph", ::AWS::NeptuneGraph::UpdateGraphRequest, ::AWS::NeptuneGraph::UpdateGraphResponse, "PATCH", "/graphs/{graphIdentifier}", path_shape: "UpdateGraphInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEGRAPH, throttling_error_codes: THROTTLING_ERRORS_UPDATEGRAPH},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Create a private graph endpoint to allow private access to the graph
    # from within a VPC. You can attach security groups to the private graph
    # endpoint.
    #
    # **Note:**
    #
    # VPC endpoint charges apply.
    rest_operation create_private_graph_endpoint, "CreatePrivateGraphEndpoint", ::AWS::NeptuneGraph::CreatePrivateGraphEndpointRequest, ::AWS::NeptuneGraph::CreatePrivateGraphEndpointResponse, "POST", "/graphs/{graphIdentifier}/endpoints/", path_shape: "CreatePrivateGraphEndpointInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPRIVATEGRAPHENDPOINT, throttling_error_codes: THROTTLING_ERRORS_CREATEPRIVATEGRAPHENDPOINT},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Deletes a private graph endpoint.
    rest_operation delete_private_graph_endpoint, "DeletePrivateGraphEndpoint", ::AWS::NeptuneGraph::DeletePrivateGraphEndpointRequest, ::AWS::NeptuneGraph::DeletePrivateGraphEndpointResponse, "DELETE", "/graphs/{graphIdentifier}/endpoints/{vpcId}", path_shape: "DeletePrivateGraphEndpointInput",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPRIVATEGRAPHENDPOINT, throttling_error_codes: THROTTLING_ERRORS_DELETEPRIVATEGRAPHENDPOINT},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Retrieves information about a specified private endpoint.
    rest_operation get_private_graph_endpoint, "GetPrivateGraphEndpoint", ::AWS::NeptuneGraph::GetPrivateGraphEndpointRequest, ::AWS::NeptuneGraph::GetPrivateGraphEndpointResponse, "GET", "/graphs/{graphIdentifier}/endpoints/{vpcId}", path_shape: "GetPrivateGraphEndpointInput",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPRIVATEGRAPHENDPOINT, throttling_error_codes: THROTTLING_ERRORS_GETPRIVATEGRAPHENDPOINT},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Lists private endpoints for a specified Neptune Analytics graph.
    rest_operation list_private_graph_endpoints, "ListPrivateGraphEndpoints", ::AWS::NeptuneGraph::ListPrivateGraphEndpointsRequest, ::AWS::NeptuneGraph::ListPrivateGraphEndpointsResponse, "GET", "/graphs/{graphIdentifier}/endpoints/", path_shape: "ListPrivateGraphEndpointsInput",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPRIVATEGRAPHENDPOINTS, throttling_error_codes: THROTTLING_ERRORS_LISTPRIVATEGRAPHENDPOINTS},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Creates a snapshot of the specific graph.
    rest_operation create_graph_snapshot, "CreateGraphSnapshot", ::AWS::NeptuneGraph::CreateGraphSnapshotRequest, ::AWS::NeptuneGraph::CreateGraphSnapshotResponse, "POST", "/snapshots",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEGRAPHSNAPSHOT, throttling_error_codes: THROTTLING_ERRORS_CREATEGRAPHSNAPSHOT},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Deletes the specified graph snapshot.
    rest_operation delete_graph_snapshot, "DeleteGraphSnapshot", ::AWS::NeptuneGraph::DeleteGraphSnapshotRequest, ::AWS::NeptuneGraph::DeleteGraphSnapshotResponse, "DELETE", "/snapshots/{snapshotIdentifier}", path_shape: "DeleteGraphSnapshotInput",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEGRAPHSNAPSHOT, throttling_error_codes: THROTTLING_ERRORS_DELETEGRAPHSNAPSHOT},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Retrieves a specified graph snapshot.
    rest_operation get_graph_snapshot, "GetGraphSnapshot", ::AWS::NeptuneGraph::GetGraphSnapshotRequest, ::AWS::NeptuneGraph::GetGraphSnapshotResponse, "GET", "/snapshots/{snapshotIdentifier}", path_shape: "GetGraphSnapshotInput",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETGRAPHSNAPSHOT, throttling_error_codes: THROTTLING_ERRORS_GETGRAPHSNAPSHOT},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Lists available snapshots of a specified Neptune Analytics graph.
    rest_operation list_graph_snapshots, "ListGraphSnapshots", ::AWS::NeptuneGraph::ListGraphSnapshotsRequest, ::AWS::NeptuneGraph::ListGraphSnapshotsResponse, "GET", "/snapshots",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTGRAPHSNAPSHOTS, throttling_error_codes: THROTTLING_ERRORS_LISTGRAPHSNAPSHOTS},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Cancel the specified export task.
    rest_operation cancel_export_task, "CancelExportTask", ::AWS::NeptuneGraph::CancelExportTaskRequest, ::AWS::NeptuneGraph::CancelExportTaskResponse, "DELETE", "/exporttasks/{taskIdentifier}", path_shape: "CancelExportTaskInput",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELEXPORTTASK, throttling_error_codes: THROTTLING_ERRORS_CANCELEXPORTTASK},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Deletes the specified import task.
    rest_operation cancel_import_task, "CancelImportTask", ::AWS::NeptuneGraph::CancelImportTaskRequest, ::AWS::NeptuneGraph::CancelImportTaskResponse, "DELETE", "/importtasks/{taskIdentifier}", path_shape: "CancelImportTaskInput",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELIMPORTTASK, throttling_error_codes: THROTTLING_ERRORS_CANCELIMPORTTASK},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Creates a new Neptune Analytics graph and imports data into it, either
    # from Amazon Simple Storage Service (S3) or from a Neptune database or
    # a Neptune database snapshot.
    #
    # The data can be loaded from files in S3 that in either the [Gremlin
    # CSV
    # format](https://docs.aws.amazon.com/neptune/latest/userguide/bulk-load-tutorial-format-gremlin.html)
    # or the [openCypher load
    # format](https://docs.aws.amazon.com/neptune/latest/userguide/bulk-load-tutorial-format-opencypher.html).
    #
    # **Note:**
    #
    # Graph session cannot be created using this API. Create an empty Graph
    # Session using
    # [CreateGraph](https://docs.aws.amazon.com/neptune-analytics/latest/apiref/API_CreateGraph.html)
    # or restore a snapshot as Graph Session using
    # [RestoreGraphFromSnapshot](https://docs.aws.amazon.com/neptune-analytics/latest/apiref/API_RestoreGraphFromSnapshot.html)
    # and use [neptune.load CALL
    # procedure](https://docs.aws.amazon.com/neptune-analytics/latest/userguide/batch-load.html)
    # to load data into the Graph Session instead.
    rest_operation create_graph_using_import_task, "CreateGraphUsingImportTask", ::AWS::NeptuneGraph::CreateGraphUsingImportTaskRequest, ::AWS::NeptuneGraph::CreateGraphUsingImportTaskResponse, "POST", "/importtasks",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEGRAPHUSINGIMPORTTASK, throttling_error_codes: THROTTLING_ERRORS_CREATEGRAPHUSINGIMPORTTASK},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Retrieves a specified export task.
    rest_operation get_export_task, "GetExportTask", ::AWS::NeptuneGraph::GetExportTaskRequest, ::AWS::NeptuneGraph::GetExportTaskResponse, "GET", "/exporttasks/{taskIdentifier}", path_shape: "GetExportTaskInput",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETEXPORTTASK, throttling_error_codes: THROTTLING_ERRORS_GETEXPORTTASK},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Retrieves a specified import task.
    rest_operation get_import_task, "GetImportTask", ::AWS::NeptuneGraph::GetImportTaskRequest, ::AWS::NeptuneGraph::GetImportTaskResponse, "GET", "/importtasks/{taskIdentifier}", path_shape: "GetImportTaskInput",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETIMPORTTASK, throttling_error_codes: THROTTLING_ERRORS_GETIMPORTTASK},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Retrieves a list of export tasks.
    rest_operation list_export_tasks, "ListExportTasks", ::AWS::NeptuneGraph::ListExportTasksRequest, ::AWS::NeptuneGraph::ListExportTasksResponse, "GET", "/exporttasks",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTEXPORTTASKS, throttling_error_codes: THROTTLING_ERRORS_LISTEXPORTTASKS},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Lists import tasks.
    rest_operation list_import_tasks, "ListImportTasks", ::AWS::NeptuneGraph::ListImportTasksRequest, ::AWS::NeptuneGraph::ListImportTasksResponse, "GET", "/importtasks",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTIMPORTTASKS, throttling_error_codes: THROTTLING_ERRORS_LISTIMPORTTASKS},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Export data from an existing Neptune Analytics graph to Amazon S3. The
    # graph state should be `AVAILABLE`.
    rest_operation start_export_task, "StartExportTask", ::AWS::NeptuneGraph::StartExportTaskRequest, ::AWS::NeptuneGraph::StartExportTaskResponse, "POST", "/exporttasks",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTEXPORTTASK, throttling_error_codes: THROTTLING_ERRORS_STARTEXPORTTASK},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    # Import data into existing Neptune Analytics graph from Amazon Simple
    # Storage Service (S3). The graph needs to be empty and in the AVAILABLE
    # state.
    #
    # **Note:**
    #
    # Graph sessions don't support this API. Use [neptune.load CALL
    # procedure](https://docs.aws.amazon.com/neptune-analytics/latest/userguide/batch-load.html)
    # to load data into the Graph Session instead.
    rest_operation start_import_task, "StartImportTask", ::AWS::NeptuneGraph::StartImportTaskRequest, ::AWS::NeptuneGraph::StartImportTaskResponse, "POST", "/graphs/{graphIdentifier}/importtasks", path_shape: "StartImportTaskInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTIMPORTTASK, throttling_error_codes: THROTTLING_ERRORS_STARTIMPORTTASK},
      static_endpoint_params: ::AWS::NeptuneGraph::Client::EndpointParams.new(api_type: "ControlPlane")

    def list_graphs_pages(input : ListGraphsRequest) : ::Iterator(ListGraphsResponse)
      Paginators::ListGraphs.new(self, input)
    end

    define_kwargs_overload(:list_graphs_pages, ListGraphsRequest, ::Iterator(ListGraphsResponse))

    def list_graphs_each_item(input : ListGraphsRequest) : ::Iterator(GraphSummary)
      list_graphs_pages(input).flat_map do |page|
        page.graphs || ::Array(GraphSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_graphs_each_item, ListGraphsRequest, ::Iterator(GraphSummary))

    def list_private_graph_endpoints_pages(input : ListPrivateGraphEndpointsRequest) : ::Iterator(ListPrivateGraphEndpointsResponse)
      Paginators::ListPrivateGraphEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_private_graph_endpoints_pages, ListPrivateGraphEndpointsRequest, ::Iterator(ListPrivateGraphEndpointsResponse))

    def list_private_graph_endpoints_each_item(input : ListPrivateGraphEndpointsRequest) : ::Iterator(PrivateGraphEndpointSummary)
      list_private_graph_endpoints_pages(input).flat_map do |page|
        page.private_graph_endpoints || ::Array(PrivateGraphEndpointSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_private_graph_endpoints_each_item, ListPrivateGraphEndpointsRequest, ::Iterator(PrivateGraphEndpointSummary))

    def list_graph_snapshots_pages(input : ListGraphSnapshotsRequest) : ::Iterator(ListGraphSnapshotsResponse)
      Paginators::ListGraphSnapshots.new(self, input)
    end

    define_kwargs_overload(:list_graph_snapshots_pages, ListGraphSnapshotsRequest, ::Iterator(ListGraphSnapshotsResponse))

    def list_graph_snapshots_each_item(input : ListGraphSnapshotsRequest) : ::Iterator(GraphSnapshotSummary)
      list_graph_snapshots_pages(input).flat_map do |page|
        page.graph_snapshots || ::Array(GraphSnapshotSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_graph_snapshots_each_item, ListGraphSnapshotsRequest, ::Iterator(GraphSnapshotSummary))

    def list_export_tasks_pages(input : ListExportTasksRequest) : ::Iterator(ListExportTasksResponse)
      Paginators::ListExportTasks.new(self, input)
    end

    define_kwargs_overload(:list_export_tasks_pages, ListExportTasksRequest, ::Iterator(ListExportTasksResponse))

    def list_export_tasks_each_item(input : ListExportTasksRequest) : ::Iterator(ExportTaskSummary)
      list_export_tasks_pages(input).flat_map do |page|
        page.tasks || ::Array(ExportTaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_export_tasks_each_item, ListExportTasksRequest, ::Iterator(ExportTaskSummary))

    def list_import_tasks_pages(input : ListImportTasksRequest) : ::Iterator(ListImportTasksResponse)
      Paginators::ListImportTasks.new(self, input)
    end

    define_kwargs_overload(:list_import_tasks_pages, ListImportTasksRequest, ::Iterator(ListImportTasksResponse))

    def list_import_tasks_each_item(input : ListImportTasksRequest) : ::Iterator(ImportTaskSummary)
      list_import_tasks_pages(input).flat_map do |page|
        page.tasks || ::Array(ImportTaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_import_tasks_each_item, ListImportTasksRequest, ::Iterator(ImportTaskSummary))

    # Wait until Graph is Available
    def wait_until_graph_available(input : GetGraphRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetGraphResponse
      AWS::Waiters.poll(
        waiter_name: "GraphAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 28800.seconds,
      ) do
        __output : GetGraphResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_graph(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "AVAILABLE" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetGraphResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_graph_available, GetGraphRequest, GetGraphResponse)

    # Wait until Graph is Deleted
    def wait_until_graph_deleted(input : GetGraphRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "GraphDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 3600.seconds,
      ) do
        __output : GetGraphResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_graph(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__o.try(&.status).try(&.to_s) != "DELETING") == true))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_graph_deleted, GetGraphRequest, ::Nil)

    # Wait until Graph is Stopped
    def wait_until_graph_stopped(input : GetGraphRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetGraphResponse
      AWS::Waiters.poll(
        waiter_name: "GraphStopped",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 20.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : GetGraphResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_graph(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "STOPPED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__o.try(&.status).try(&.to_s) != "STOPPING") == true))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetGraphResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_graph_stopped, GetGraphRequest, GetGraphResponse)

    # Wait until PrivateGraphEndpoint is Available
    def wait_until_private_graph_endpoint_available(input : GetPrivateGraphEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetPrivateGraphEndpointResponse
      AWS::Waiters.poll(
        waiter_name: "PrivateGraphEndpointAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : GetPrivateGraphEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_private_graph_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "AVAILABLE" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetPrivateGraphEndpointResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_private_graph_endpoint_available, GetPrivateGraphEndpointRequest, GetPrivateGraphEndpointResponse)

    # Wait until PrivateGraphEndpoint is Deleted
    def wait_until_private_graph_endpoint_deleted(input : GetPrivateGraphEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "PrivateGraphEndpointDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 1800.seconds,
      ) do
        __output : GetPrivateGraphEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_private_graph_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__o.try(&.status).try(&.to_s) != "DELETING") == true))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_private_graph_endpoint_deleted, GetPrivateGraphEndpointRequest, ::Nil)

    # Wait until GraphSnapshot is Available
    def wait_until_graph_snapshot_available(input : GetGraphSnapshotRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetGraphSnapshotResponse
      AWS::Waiters.poll(
        waiter_name: "GraphSnapshotAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 7200.seconds,
      ) do
        __output : GetGraphSnapshotResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_graph_snapshot(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "AVAILABLE" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetGraphSnapshotResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_graph_snapshot_available, GetGraphSnapshotRequest, GetGraphSnapshotResponse)

    # Wait until GraphSnapshot is Deleted
    def wait_until_graph_snapshot_deleted(input : GetGraphSnapshotRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "GraphSnapshotDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 3600.seconds,
      ) do
        __output : GetGraphSnapshotResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_graph_snapshot(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__o.try(&.status).try(&.to_s) != "DELETING") == true))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_graph_snapshot_deleted, GetGraphSnapshotRequest, ::Nil)

    # Wait until Export Task is Successful
    def wait_until_export_task_successful(input : GetExportTaskRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetExportTaskResponse
      AWS::Waiters.poll(
        waiter_name: "ExportTaskSuccessful",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 28800.seconds,
      ) do
        __output : GetExportTaskResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_export_task(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "SUCCEEDED" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetExportTaskResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_export_task_successful, GetExportTaskRequest, GetExportTaskResponse)

    # Wait until Export Task is Cancelled
    def wait_until_export_task_cancelled(input : GetExportTaskRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetExportTaskResponse
      AWS::Waiters.poll(
        waiter_name: "ExportTaskCancelled",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 3600.seconds,
      ) do
        __output : GetExportTaskResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_export_task(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((((__o.try(&.status).try(&.to_s) != "CANCELLING") && (__o.try(&.status).try(&.to_s) != "CANCELLED")) == true))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLED" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetExportTaskResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_export_task_cancelled, GetExportTaskRequest, GetExportTaskResponse)

    # Wait until Import Task is Successful
    def wait_until_import_task_successful(input : GetImportTaskRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetImportTaskResponse
      AWS::Waiters.poll(
        waiter_name: "ImportTaskSuccessful",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 28800.seconds,
      ) do
        __output : GetImportTaskResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_import_task(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ROLLING_BACK" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "SUCCEEDED" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetImportTaskResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_import_task_successful, GetImportTaskRequest, GetImportTaskResponse)

    # Wait until Import Task is Cancelled
    def wait_until_import_task_cancelled(input : GetImportTaskRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetImportTaskResponse
      AWS::Waiters.poll(
        waiter_name: "ImportTaskCancelled",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 3600.seconds,
      ) do
        __output : GetImportTaskResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_import_task(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((((__o.try(&.status).try(&.to_s) != "CANCELLING") && (__o.try(&.status).try(&.to_s) != "CANCELLED")) == true))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLED" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetImportTaskResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_import_task_cancelled, GetImportTaskRequest, GetImportTaskResponse)
    OPERATIONS = {
      {name: :cancel_query, input: CancelQueryRequest, output: Nil, kind: :request},
      {name: :execute_query, input: ExecuteQueryRequest, output: ExecuteQueryResponse, kind: :streaming},
      {name: :get_graph_summary, input: GetGraphSummaryRequest, output: GetGraphSummaryResponse, kind: :request},
      {name: :get_query, input: GetQueryRequest, output: GetQueryResponse, kind: :request},
      {name: :list_queries, input: ListQueriesRequest, output: ListQueriesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_graph, input: CreateGraphRequest, output: CreateGraphResponse, kind: :request},
      {name: :delete_graph, input: DeleteGraphRequest, output: DeleteGraphResponse, kind: :request},
      {name: :get_graph, input: GetGraphRequest, output: GetGraphResponse, kind: :request},
      {name: :list_graphs, input: ListGraphsRequest, output: ListGraphsResponse, kind: :request},
      {name: :reset_graph, input: ResetGraphRequest, output: ResetGraphResponse, kind: :request},
      {name: :restore_graph_from_snapshot, input: RestoreGraphFromSnapshotRequest, output: RestoreGraphFromSnapshotResponse, kind: :request},
      {name: :start_graph, input: StartGraphRequest, output: StartGraphResponse, kind: :request},
      {name: :stop_graph, input: StopGraphRequest, output: StopGraphResponse, kind: :request},
      {name: :update_graph, input: UpdateGraphRequest, output: UpdateGraphResponse, kind: :request},
      {name: :create_private_graph_endpoint, input: CreatePrivateGraphEndpointRequest, output: CreatePrivateGraphEndpointResponse, kind: :request},
      {name: :delete_private_graph_endpoint, input: DeletePrivateGraphEndpointRequest, output: DeletePrivateGraphEndpointResponse, kind: :request},
      {name: :get_private_graph_endpoint, input: GetPrivateGraphEndpointRequest, output: GetPrivateGraphEndpointResponse, kind: :request},
      {name: :list_private_graph_endpoints, input: ListPrivateGraphEndpointsRequest, output: ListPrivateGraphEndpointsResponse, kind: :request},
      {name: :create_graph_snapshot, input: CreateGraphSnapshotRequest, output: CreateGraphSnapshotResponse, kind: :request},
      {name: :delete_graph_snapshot, input: DeleteGraphSnapshotRequest, output: DeleteGraphSnapshotResponse, kind: :request},
      {name: :get_graph_snapshot, input: GetGraphSnapshotRequest, output: GetGraphSnapshotResponse, kind: :request},
      {name: :list_graph_snapshots, input: ListGraphSnapshotsRequest, output: ListGraphSnapshotsResponse, kind: :request},
      {name: :cancel_export_task, input: CancelExportTaskRequest, output: CancelExportTaskResponse, kind: :request},
      {name: :cancel_import_task, input: CancelImportTaskRequest, output: CancelImportTaskResponse, kind: :request},
      {name: :create_graph_using_import_task, input: CreateGraphUsingImportTaskRequest, output: CreateGraphUsingImportTaskResponse, kind: :request},
      {name: :get_export_task, input: GetExportTaskRequest, output: GetExportTaskResponse, kind: :request},
      {name: :get_import_task, input: GetImportTaskRequest, output: GetImportTaskResponse, kind: :request},
      {name: :list_export_tasks, input: ListExportTasksRequest, output: ListExportTasksResponse, kind: :request},
      {name: :list_import_tasks, input: ListImportTasksRequest, output: ListImportTasksResponse, kind: :request},
      {name: :start_export_task, input: StartExportTaskRequest, output: StartExportTaskResponse, kind: :request},
      {name: :start_import_task, input: StartImportTaskRequest, output: StartImportTaskResponse, kind: :request},
    }
  end
end
