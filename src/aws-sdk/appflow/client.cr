require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Appflow
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("appflow", config, sdk_id: "Appflow")
    end

    # Cancels active runs for a flow.
    #
    # You can cancel all of the active runs for a flow, or you can cancel
    # specific runs by providing their IDs.
    #
    # You can cancel a flow run only when the run is in progress. You can't
    # cancel a run that has already completed or failed. You also can't
    # cancel a run that's scheduled to occur but hasn't started yet. To
    # prevent a scheduled run, you can deactivate the flow with the
    # `StopFlow` action.
    #
    # You cannot resume a run after you cancel it.
    #
    # When you send your request, the status for each run becomes
    # `CancelStarted`. When the cancellation completes, the status becomes
    # `Canceled`.
    #
    # **Note:**
    #
    # When you cancel a run, you still incur charges for any data that the
    # run already processed before the cancellation. If the run had already
    # written some data to the flow destination, then that data remains in
    # the destination. If you configured the flow to use a batch API (such
    # as the Salesforce Bulk API 2.0), then the run will finish reading or
    # writing its entire batch of data after the cancellation. For these
    # operations, the data processing charges for Amazon AppFlow apply. For
    # the pricing information, see [Amazon AppFlow
    # pricing](http://aws.amazon.com/appflow/pricing/).
    rest_operation cancel_flow_executions, "CancelFlowExecutions", ::AWS::Appflow::CancelFlowExecutionsRequest, ::AWS::Appflow::CancelFlowExecutionsResponse, "POST", "/cancel-flow-executions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a new connector profile associated with your Amazon Web
    # Services account. There is a soft quota of 100 connector profiles per
    # Amazon Web Services account. If you need more connector profiles than
    # this quota allows, you can submit a request to the Amazon AppFlow team
    # through the Amazon AppFlow support channel. In each connector profile
    # that you create, you can provide the credentials and properties for
    # only one connector.
    rest_operation create_connector_profile, "CreateConnectorProfile", ::AWS::Appflow::CreateConnectorProfileRequest, ::AWS::Appflow::CreateConnectorProfileResponse, "POST", "/create-connector-profile",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ConnectorAuthenticationException, InternalServerException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Enables your application to create a new flow using Amazon AppFlow.
    # You must create a connector profile before calling this API. Please
    # note that the Request Syntax below shows syntax for multiple
    # destinations, however, you can only transfer data to one item in this
    # list at a time. Amazon AppFlow does not currently support flows to
    # multiple destinations at once.
    rest_operation create_flow, "CreateFlow", ::AWS::Appflow::CreateFlowRequest, ::AWS::Appflow::CreateFlowResponse, "POST", "/create-flow",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ConnectorAuthenticationException, ConnectorServerException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Enables you to delete an existing connector profile.
    rest_operation delete_connector_profile, "DeleteConnectorProfile", ::AWS::Appflow::DeleteConnectorProfileRequest, ::AWS::Appflow::DeleteConnectorProfileResponse, "POST", "/delete-connector-profile",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException]

    # Enables your application to delete an existing flow. Before deleting
    # the flow, Amazon AppFlow validates the request by checking the flow
    # configuration and status. You can delete flows one at a time.
    rest_operation delete_flow, "DeleteFlow", ::AWS::Appflow::DeleteFlowRequest, ::AWS::Appflow::DeleteFlowResponse, "POST", "/delete-flow",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException]

    # Describes the given custom connector registered in your Amazon Web
    # Services account. This API can be used for custom connectors that are
    # registered in your account and also for Amazon authored connectors.
    rest_operation describe_connector, "DescribeConnector", ::AWS::Appflow::DescribeConnectorRequest, ::AWS::Appflow::DescribeConnectorResponse, "POST", "/describe-connector",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Provides details regarding the entity used with the connector, with a
    # description of the data model for each field in that entity.
    rest_operation describe_connector_entity, "DescribeConnectorEntity", ::AWS::Appflow::DescribeConnectorEntityRequest, ::AWS::Appflow::DescribeConnectorEntityResponse, "POST", "/describe-connector-entity",
      body: input.to_json, content_type: "application/json",
      errors: [ConnectorAuthenticationException, ConnectorServerException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Returns a list of `connector-profile` details matching the provided
    # `connector-profile` names and `connector-types`. Both input lists are
    # optional, and you can use them to filter the result.
    #
    # If no names or `connector-types` are provided, returns all connector
    # profiles in a paginated form. If there is no match, this operation
    # returns an empty list.
    rest_operation describe_connector_profiles, "DescribeConnectorProfiles", ::AWS::Appflow::DescribeConnectorProfilesRequest, ::AWS::Appflow::DescribeConnectorProfilesResponse, "POST", "/describe-connector-profiles",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Describes the connectors vended by Amazon AppFlow for specified
    # connector types. If you don't specify a connector type, this operation
    # describes all connectors vended by Amazon AppFlow. If there are more
    # connectors than can be returned in one page, the response contains a
    # `nextToken` object, which can be be passed in to the next call to the
    # `DescribeConnectors` API operation to retrieve the next page.
    rest_operation describe_connectors, "DescribeConnectors", ::AWS::Appflow::DescribeConnectorsRequest, ::AWS::Appflow::DescribeConnectorsResponse, "POST", "/describe-connectors",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Provides a description of the specified flow.
    rest_operation describe_flow, "DescribeFlow", ::AWS::Appflow::DescribeFlowRequest, ::AWS::Appflow::DescribeFlowResponse, "POST", "/describe-flow",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException]

    # Fetches the execution history of the flow.
    rest_operation describe_flow_execution_records, "DescribeFlowExecutionRecords", ::AWS::Appflow::DescribeFlowExecutionRecordsRequest, ::AWS::Appflow::DescribeFlowExecutionRecordsResponse, "POST", "/describe-flow-execution-records",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Returns the list of available connector entities supported by Amazon
    # AppFlow. For example, you can query Salesforce for *Account* and
    # *Opportunity* entities, or query ServiceNow for the *Incident* entity.
    rest_operation list_connector_entities, "ListConnectorEntities", ::AWS::Appflow::ListConnectorEntitiesRequest, ::AWS::Appflow::ListConnectorEntitiesResponse, "POST", "/list-connector-entities",
      body: input.to_json, content_type: "application/json",
      errors: [ConnectorAuthenticationException, ConnectorServerException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Returns the list of all registered custom connectors in your Amazon
    # Web Services account. This API lists only custom connectors registered
    # in this account, not the Amazon Web Services authored connectors.
    rest_operation list_connectors, "ListConnectors", ::AWS::Appflow::ListConnectorsRequest, ::AWS::Appflow::ListConnectorsResponse, "POST", "/list-connectors",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Lists all of the flows associated with your account.
    rest_operation list_flows, "ListFlows", ::AWS::Appflow::ListFlowsRequest, ::AWS::Appflow::ListFlowsResponse, "POST", "/list-flows",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Retrieves the tags that are associated with a specified flow.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Appflow::ListTagsForResourceRequest, ::AWS::Appflow::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Registers a new custom connector with your Amazon Web Services
    # account. Before you can register the connector, you must deploy the
    # associated AWS lambda function in your account.
    rest_operation register_connector, "RegisterConnector", ::AWS::Appflow::RegisterConnectorRequest, ::AWS::Appflow::RegisterConnectorResponse, "POST", "/register-connector",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ConnectorAuthenticationException, ConnectorServerException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Resets metadata about your connector entities that Amazon AppFlow
    # stored in its cache. Use this action when you want Amazon AppFlow to
    # return the latest information about the data that you have in a source
    # application.
    #
    # Amazon AppFlow returns metadata about your entities when you use the
    # ListConnectorEntities or DescribeConnectorEntities actions. Following
    # these actions, Amazon AppFlow caches the metadata to reduce the number
    # of API requests that it must send to the source application. Amazon
    # AppFlow automatically resets the cache once every hour, but you can
    # use this action when you want to get the latest metadata right away.
    rest_operation reset_connector_metadata_cache, "ResetConnectorMetadataCache", ::AWS::Appflow::ResetConnectorMetadataCacheRequest, ::AWS::Appflow::ResetConnectorMetadataCacheResponse, "POST", "/reset-connector-metadata-cache",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Activates an existing flow. For on-demand flows, this operation runs
    # the flow immediately. For schedule and event-triggered flows, this
    # operation activates the flow.
    rest_operation start_flow, "StartFlow", ::AWS::Appflow::StartFlowRequest, ::AWS::Appflow::StartFlowResponse, "POST", "/start-flow",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException],
      idempotency_token: true

    # Deactivates the existing flow. For on-demand flows, this operation
    # returns an `unsupportedOperationException` error message. For schedule
    # and event-triggered flows, this operation deactivates the flow.
    rest_operation stop_flow, "StopFlow", ::AWS::Appflow::StopFlowRequest, ::AWS::Appflow::StopFlowResponse, "POST", "/stop-flow",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, UnsupportedOperationException]

    # Applies a tag to the specified flow.
    rest_operation tag_resource, "TagResource", ::AWS::Appflow::TagResourceRequest, ::AWS::Appflow::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Unregisters the custom connector registered in your account that
    # matches the connector label provided in the request.
    rest_operation unregister_connector, "UnregisterConnector", ::AWS::Appflow::UnregisterConnectorRequest, ::AWS::Appflow::UnregisterConnectorResponse, "POST", "/unregister-connector",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException]

    # Removes a tag from the specified flow.
    rest_operation untag_resource, "UntagResource", ::AWS::Appflow::UntagResourceRequest, ::AWS::Appflow::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates a given connector profile associated with your account.
    rest_operation update_connector_profile, "UpdateConnectorProfile", ::AWS::Appflow::UpdateConnectorProfileRequest, ::AWS::Appflow::UpdateConnectorProfileResponse, "POST", "/update-connector-profile",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ConnectorAuthenticationException, InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Updates a custom connector that you've previously registered. This
    # operation updates the connector with one of the following:
    #
    # - The latest version of the AWS Lambda function that's assigned to the
    #   connector
    # - A new AWS Lambda function that you specify
    rest_operation update_connector_registration, "UpdateConnectorRegistration", ::AWS::Appflow::UpdateConnectorRegistrationRequest, ::AWS::Appflow::UpdateConnectorRegistrationResponse, "POST", "/update-connector-registration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ConnectorAuthenticationException, ConnectorServerException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Updates an existing flow.
    rest_operation update_flow, "UpdateFlow", ::AWS::Appflow::UpdateFlowRequest, ::AWS::Appflow::UpdateFlowResponse, "POST", "/update-flow",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ConnectorAuthenticationException, ConnectorServerException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    def describe_connector_profiles_pages(input : DescribeConnectorProfilesRequest) : ::Iterator(DescribeConnectorProfilesResponse)
      Paginators::DescribeConnectorProfiles.new(self, input)
    end

    define_kwargs_overload(:describe_connector_profiles_pages, DescribeConnectorProfilesRequest, ::Iterator(DescribeConnectorProfilesResponse))

    def describe_connector_profiles_each_item(input : DescribeConnectorProfilesRequest) : ::Iterator(ConnectorProfile)
      describe_connector_profiles_pages(input).flat_map do |page|
        page.connector_profile_details || ::Array(ConnectorProfile?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_connector_profiles_each_item, DescribeConnectorProfilesRequest, ::Iterator(ConnectorProfile))

    def describe_connectors_pages(input : DescribeConnectorsRequest) : ::Iterator(DescribeConnectorsResponse)
      Paginators::DescribeConnectors.new(self, input)
    end

    define_kwargs_overload(:describe_connectors_pages, DescribeConnectorsRequest, ::Iterator(DescribeConnectorsResponse))

    def describe_connectors_each_item(input : DescribeConnectorsRequest) : ::Iterator(ConnectorDetail)
      describe_connectors_pages(input).flat_map do |page|
        page.connectors || ::Array(ConnectorDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_connectors_each_item, DescribeConnectorsRequest, ::Iterator(ConnectorDetail))

    def describe_flow_execution_records_pages(input : DescribeFlowExecutionRecordsRequest) : ::Iterator(DescribeFlowExecutionRecordsResponse)
      Paginators::DescribeFlowExecutionRecords.new(self, input)
    end

    define_kwargs_overload(:describe_flow_execution_records_pages, DescribeFlowExecutionRecordsRequest, ::Iterator(DescribeFlowExecutionRecordsResponse))

    def describe_flow_execution_records_each_item(input : DescribeFlowExecutionRecordsRequest) : ::Iterator(ExecutionRecord)
      describe_flow_execution_records_pages(input).flat_map do |page|
        page.flow_executions || ::Array(ExecutionRecord?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_flow_execution_records_each_item, DescribeFlowExecutionRecordsRequest, ::Iterator(ExecutionRecord))

    def list_connectors_pages(input : ListConnectorsRequest) : ::Iterator(ListConnectorsResponse)
      Paginators::ListConnectors.new(self, input)
    end

    define_kwargs_overload(:list_connectors_pages, ListConnectorsRequest, ::Iterator(ListConnectorsResponse))

    def list_connectors_each_item(input : ListConnectorsRequest) : ::Iterator(ConnectorDetail)
      list_connectors_pages(input).flat_map do |page|
        page.connectors || ::Array(ConnectorDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connectors_each_item, ListConnectorsRequest, ::Iterator(ConnectorDetail))

    def list_flows_pages(input : ListFlowsRequest) : ::Iterator(ListFlowsResponse)
      Paginators::ListFlows.new(self, input)
    end

    define_kwargs_overload(:list_flows_pages, ListFlowsRequest, ::Iterator(ListFlowsResponse))

    def list_flows_each_item(input : ListFlowsRequest) : ::Iterator(FlowDefinition)
      list_flows_pages(input).flat_map do |page|
        page.flows || ::Array(FlowDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_flows_each_item, ListFlowsRequest, ::Iterator(FlowDefinition))
    OPERATIONS = {
      {name: :cancel_flow_executions, input: CancelFlowExecutionsRequest, output: CancelFlowExecutionsResponse, kind: :request},
      {name: :create_connector_profile, input: CreateConnectorProfileRequest, output: CreateConnectorProfileResponse, kind: :request},
      {name: :create_flow, input: CreateFlowRequest, output: CreateFlowResponse, kind: :request},
      {name: :delete_connector_profile, input: DeleteConnectorProfileRequest, output: DeleteConnectorProfileResponse, kind: :request},
      {name: :delete_flow, input: DeleteFlowRequest, output: DeleteFlowResponse, kind: :request},
      {name: :describe_connector, input: DescribeConnectorRequest, output: DescribeConnectorResponse, kind: :request},
      {name: :describe_connector_entity, input: DescribeConnectorEntityRequest, output: DescribeConnectorEntityResponse, kind: :request},
      {name: :describe_connector_profiles, input: DescribeConnectorProfilesRequest, output: DescribeConnectorProfilesResponse, kind: :request},
      {name: :describe_connectors, input: DescribeConnectorsRequest, output: DescribeConnectorsResponse, kind: :request},
      {name: :describe_flow, input: DescribeFlowRequest, output: DescribeFlowResponse, kind: :request},
      {name: :describe_flow_execution_records, input: DescribeFlowExecutionRecordsRequest, output: DescribeFlowExecutionRecordsResponse, kind: :request},
      {name: :list_connector_entities, input: ListConnectorEntitiesRequest, output: ListConnectorEntitiesResponse, kind: :request},
      {name: :list_connectors, input: ListConnectorsRequest, output: ListConnectorsResponse, kind: :request},
      {name: :list_flows, input: ListFlowsRequest, output: ListFlowsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :register_connector, input: RegisterConnectorRequest, output: RegisterConnectorResponse, kind: :request},
      {name: :reset_connector_metadata_cache, input: ResetConnectorMetadataCacheRequest, output: ResetConnectorMetadataCacheResponse, kind: :request},
      {name: :start_flow, input: StartFlowRequest, output: StartFlowResponse, kind: :request},
      {name: :stop_flow, input: StopFlowRequest, output: StopFlowResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :unregister_connector, input: UnregisterConnectorRequest, output: UnregisterConnectorResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_connector_profile, input: UpdateConnectorProfileRequest, output: UpdateConnectorProfileResponse, kind: :request},
      {name: :update_connector_registration, input: UpdateConnectorRegistrationRequest, output: UpdateConnectorRegistrationResponse, kind: :request},
      {name: :update_flow, input: UpdateFlowRequest, output: UpdateFlowResponse, kind: :request},
    }
  end
end
