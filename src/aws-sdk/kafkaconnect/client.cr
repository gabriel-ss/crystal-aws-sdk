require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::KafkaConnect
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("kafkaconnect", config, sdk_id: "KafkaConnect")
    end

    # Creates a connector using the specified properties.
    rest_operation create_connector, "CreateConnector", ::AWS::KafkaConnect::CreateConnectorRequest, ::AWS::KafkaConnect::CreateConnectorResponse, "POST", "/v1/connectors",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Creates a custom plugin using the specified properties.
    rest_operation create_custom_plugin, "CreateCustomPlugin", ::AWS::KafkaConnect::CreateCustomPluginRequest, ::AWS::KafkaConnect::CreateCustomPluginResponse, "POST", "/v1/custom-plugins",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Creates a worker configuration using the specified properties.
    rest_operation create_worker_configuration, "CreateWorkerConfiguration", ::AWS::KafkaConnect::CreateWorkerConfigurationRequest, ::AWS::KafkaConnect::CreateWorkerConfigurationResponse, "POST", "/v1/worker-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Deletes the specified connector.
    rest_operation delete_connector, "DeleteConnector", ::AWS::KafkaConnect::DeleteConnectorRequest, ::AWS::KafkaConnect::DeleteConnectorResponse, "DELETE", "/v1/connectors/{connectorArn}", path_shape: "DeleteConnectorRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Deletes a custom plugin.
    rest_operation delete_custom_plugin, "DeleteCustomPlugin", ::AWS::KafkaConnect::DeleteCustomPluginRequest, ::AWS::KafkaConnect::DeleteCustomPluginResponse, "DELETE", "/v1/custom-plugins/{customPluginArn}", path_shape: "DeleteCustomPluginRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Deletes the specified worker configuration.
    rest_operation delete_worker_configuration, "DeleteWorkerConfiguration", ::AWS::KafkaConnect::DeleteWorkerConfigurationRequest, ::AWS::KafkaConnect::DeleteWorkerConfigurationResponse, "DELETE", "/v1/worker-configurations/{workerConfigurationArn}", path_shape: "DeleteWorkerConfigurationRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Returns summary information about the connector.
    rest_operation describe_connector, "DescribeConnector", ::AWS::KafkaConnect::DescribeConnectorRequest, ::AWS::KafkaConnect::DescribeConnectorResponse, "GET", "/v1/connectors/{connectorArn}", path_shape: "DescribeConnectorRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Returns information about the specified connector's operations.
    rest_operation describe_connector_operation, "DescribeConnectorOperation", ::AWS::KafkaConnect::DescribeConnectorOperationRequest, ::AWS::KafkaConnect::DescribeConnectorOperationResponse, "GET", "/v1/connectorOperations/{connectorOperationArn}", path_shape: "DescribeConnectorOperationRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # A summary description of the custom plugin.
    rest_operation describe_custom_plugin, "DescribeCustomPlugin", ::AWS::KafkaConnect::DescribeCustomPluginRequest, ::AWS::KafkaConnect::DescribeCustomPluginResponse, "GET", "/v1/custom-plugins/{customPluginArn}", path_shape: "DescribeCustomPluginRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Returns information about a worker configuration.
    rest_operation describe_worker_configuration, "DescribeWorkerConfiguration", ::AWS::KafkaConnect::DescribeWorkerConfigurationRequest, ::AWS::KafkaConnect::DescribeWorkerConfigurationResponse, "GET", "/v1/worker-configurations/{workerConfigurationArn}", path_shape: "DescribeWorkerConfigurationRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Lists information about a connector's operation(s).
    rest_operation list_connector_operations, "ListConnectorOperations", ::AWS::KafkaConnect::ListConnectorOperationsRequest, ::AWS::KafkaConnect::ListConnectorOperationsResponse, "GET", "/v1/connectors/{connectorArn}/operations", path_shape: "ListConnectorOperationsRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Returns a list of all the connectors in this account and Region. The
    # list is limited to connectors whose name starts with the specified
    # prefix. The response also includes a description of each of the listed
    # connectors.
    rest_operation list_connectors, "ListConnectors", ::AWS::KafkaConnect::ListConnectorsRequest, ::AWS::KafkaConnect::ListConnectorsResponse, "GET", "/v1/connectors",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Returns a list of all of the custom plugins in this account and
    # Region.
    rest_operation list_custom_plugins, "ListCustomPlugins", ::AWS::KafkaConnect::ListCustomPluginsRequest, ::AWS::KafkaConnect::ListCustomPluginsResponse, "GET", "/v1/custom-plugins",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Lists all the tags attached to the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::KafkaConnect::ListTagsForResourceRequest, ::AWS::KafkaConnect::ListTagsForResourceResponse, "GET", "/v1/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Returns a list of all of the worker configurations in this account and
    # Region.
    rest_operation list_worker_configurations, "ListWorkerConfigurations", ::AWS::KafkaConnect::ListWorkerConfigurationsRequest, ::AWS::KafkaConnect::ListWorkerConfigurationsResponse, "GET", "/v1/worker-configurations",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Pauses the specified connector. The operation runs asynchronously. To
    # track the pause, pass the connector operation ARN from the response to
    # `DescribeConnectorOperation`.
    rest_operation pause_connector, "PauseConnector", ::AWS::KafkaConnect::PauseConnectorRequest, ::AWS::KafkaConnect::PauseConnectorResponse, "PUT", "/v1/connectors/{connectorArn}/pause", path_shape: "PauseConnectorRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Restarts the specified connector. By default, this operation restarts
    # the connector and all of its tasks. This operation is asynchronous and
    # returns a connector operation ARN that you can pass to
    # `DescribeConnectorOperation` to track the state of the restart.
    rest_operation restart_connector, "RestartConnector", ::AWS::KafkaConnect::RestartConnectorRequest, ::AWS::KafkaConnect::RestartConnectorResponse, "POST", "/v1/connectors/{connectorArn}/restart", path_shape: "RestartConnectorRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Resumes the specified paused connector. The operation runs
    # asynchronously. To track the resume, pass the connector operation ARN
    # from the response to `DescribeConnectorOperation`.
    rest_operation resume_connector, "ResumeConnector", ::AWS::KafkaConnect::ResumeConnectorRequest, ::AWS::KafkaConnect::ResumeConnectorResponse, "PUT", "/v1/connectors/{connectorArn}/resume", path_shape: "ResumeConnectorRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Attaches tags to the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::KafkaConnect::TagResourceRequest, ::AWS::KafkaConnect::TagResourceResponse, "POST", "/v1/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Removes tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::KafkaConnect::UntagResourceRequest, ::AWS::KafkaConnect::UntagResourceResponse, "DELETE", "/v1/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Updates the specified connector. In the request body, you can update
    # either the connector's worker setting or its connector configuration,
    # but not both in the same request. To update the worker setting,
    # specify one or more of `capacity`, `plugins`, `workerConfiguration`,
    # or `useDefaultWorkerConfiguration`. To update the connector
    # configuration, specify only `connectorConfiguration`.
    rest_operation update_connector, "UpdateConnector", ::AWS::KafkaConnect::UpdateConnectorRequest, ::AWS::KafkaConnect::UpdateConnectorResponse, "PUT", "/v1/connectors/{connectorArn}", path_shape: "UpdateConnectorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    def list_connector_operations_pages(input : ListConnectorOperationsRequest) : ::Iterator(ListConnectorOperationsResponse)
      Paginators::ListConnectorOperations.new(self, input)
    end

    define_kwargs_overload(:list_connector_operations_pages, ListConnectorOperationsRequest, ::Iterator(ListConnectorOperationsResponse))

    def list_connector_operations_each_item(input : ListConnectorOperationsRequest) : ::Iterator(ConnectorOperationSummary)
      list_connector_operations_pages(input).flat_map do |page|
        page.connector_operations || ::Array(ConnectorOperationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connector_operations_each_item, ListConnectorOperationsRequest, ::Iterator(ConnectorOperationSummary))

    def list_connectors_pages(input : ListConnectorsRequest) : ::Iterator(ListConnectorsResponse)
      Paginators::ListConnectors.new(self, input)
    end

    define_kwargs_overload(:list_connectors_pages, ListConnectorsRequest, ::Iterator(ListConnectorsResponse))

    def list_connectors_each_item(input : ListConnectorsRequest) : ::Iterator(ConnectorSummary)
      list_connectors_pages(input).flat_map do |page|
        page.connectors || ::Array(ConnectorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connectors_each_item, ListConnectorsRequest, ::Iterator(ConnectorSummary))

    def list_custom_plugins_pages(input : ListCustomPluginsRequest) : ::Iterator(ListCustomPluginsResponse)
      Paginators::ListCustomPlugins.new(self, input)
    end

    define_kwargs_overload(:list_custom_plugins_pages, ListCustomPluginsRequest, ::Iterator(ListCustomPluginsResponse))

    def list_custom_plugins_each_item(input : ListCustomPluginsRequest) : ::Iterator(CustomPluginSummary)
      list_custom_plugins_pages(input).flat_map do |page|
        page.custom_plugins || ::Array(CustomPluginSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_plugins_each_item, ListCustomPluginsRequest, ::Iterator(CustomPluginSummary))

    def list_worker_configurations_pages(input : ListWorkerConfigurationsRequest) : ::Iterator(ListWorkerConfigurationsResponse)
      Paginators::ListWorkerConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_worker_configurations_pages, ListWorkerConfigurationsRequest, ::Iterator(ListWorkerConfigurationsResponse))

    def list_worker_configurations_each_item(input : ListWorkerConfigurationsRequest) : ::Iterator(WorkerConfigurationSummary)
      list_worker_configurations_pages(input).flat_map do |page|
        page.worker_configurations || ::Array(WorkerConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_worker_configurations_each_item, ListWorkerConfigurationsRequest, ::Iterator(WorkerConfigurationSummary))
    OPERATIONS = {
      {name: :create_connector, input: CreateConnectorRequest, output: CreateConnectorResponse, kind: :request},
      {name: :create_custom_plugin, input: CreateCustomPluginRequest, output: CreateCustomPluginResponse, kind: :request},
      {name: :create_worker_configuration, input: CreateWorkerConfigurationRequest, output: CreateWorkerConfigurationResponse, kind: :request},
      {name: :delete_connector, input: DeleteConnectorRequest, output: DeleteConnectorResponse, kind: :request},
      {name: :delete_custom_plugin, input: DeleteCustomPluginRequest, output: DeleteCustomPluginResponse, kind: :request},
      {name: :delete_worker_configuration, input: DeleteWorkerConfigurationRequest, output: DeleteWorkerConfigurationResponse, kind: :request},
      {name: :describe_connector, input: DescribeConnectorRequest, output: DescribeConnectorResponse, kind: :request},
      {name: :describe_connector_operation, input: DescribeConnectorOperationRequest, output: DescribeConnectorOperationResponse, kind: :request},
      {name: :describe_custom_plugin, input: DescribeCustomPluginRequest, output: DescribeCustomPluginResponse, kind: :request},
      {name: :describe_worker_configuration, input: DescribeWorkerConfigurationRequest, output: DescribeWorkerConfigurationResponse, kind: :request},
      {name: :list_connector_operations, input: ListConnectorOperationsRequest, output: ListConnectorOperationsResponse, kind: :request},
      {name: :list_connectors, input: ListConnectorsRequest, output: ListConnectorsResponse, kind: :request},
      {name: :list_custom_plugins, input: ListCustomPluginsRequest, output: ListCustomPluginsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_worker_configurations, input: ListWorkerConfigurationsRequest, output: ListWorkerConfigurationsResponse, kind: :request},
      {name: :pause_connector, input: PauseConnectorRequest, output: PauseConnectorResponse, kind: :request},
      {name: :restart_connector, input: RestartConnectorRequest, output: RestartConnectorResponse, kind: :request},
      {name: :resume_connector, input: ResumeConnectorRequest, output: ResumeConnectorResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_connector, input: UpdateConnectorRequest, output: UpdateConnectorResponse, kind: :request},
    }
  end
end
