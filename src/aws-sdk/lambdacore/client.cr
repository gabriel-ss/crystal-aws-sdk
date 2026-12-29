require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::LambdaCore
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("lambda", config, sdk_id: "Lambda Core")
    end

    # Creates a customer-managed runtime, a resource providing a centrally
    # managed execution environment for your Lambda functions. The runtime
    # resource is the parent of the runtime version and runtime alias child
    # resources.
    rest_operation create_runtime, "CreateRuntime", ::AWS::LambdaCore::CreateRuntimeRequest, ::AWS::LambdaCore::CreateRuntimeResponse, "POST", "/2026-10-01/runtimes",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ServiceException, ServiceQuotaExceededException, TooManyRequestsException]

    # Retrieves the configuration and metadata of a runtime.
    rest_operation get_runtime, "GetRuntime", ::AWS::LambdaCore::GetRuntimeRequest, ::AWS::LambdaCore::GetRuntimeResponse, "GET", "/2026-10-01/runtimes/{RuntimeName}", path_shape: "GetRuntimeRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Updates the properties of an existing customer-managed runtime, such
    # as its description, license information, or lifecycle information.
    rest_operation update_runtime, "UpdateRuntime", ::AWS::LambdaCore::UpdateRuntimeRequest, ::AWS::LambdaCore::UpdateRuntimeResponse, "PUT", "/2026-10-01/runtimes/{RuntimeName}", path_shape: "UpdateRuntimeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Schedules a customer-managed runtime to be deleted. Runtimes scheduled
    # for deletion enter the PENDING_DELETION state and can be restored
    # during the scheduled deletion window. Runtime versions and aliases
    # must be deleted or scheduled for deletion before deleting the runtime.
    # Function invokes fail for functions using runtime versions or aliases
    # that are deleted or pending deletion.
    rest_operation delete_runtime, "DeleteRuntime", ::AWS::LambdaCore::DeleteRuntimeRequest, ::AWS::LambdaCore::DeleteRuntimeResponse, "DELETE", "/2026-10-01/runtimes/{RuntimeName}", path_shape: "DeleteRuntimeRequest",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Returns a paginated list of runtimes in your account for the current
    # Region.
    rest_operation list_runtimes, "ListRuntimes", ::AWS::LambdaCore::ListRuntimesRequest, ::AWS::LambdaCore::ListRuntimesResponse, "GET", "/2026-10-01/runtimes",
      errors: [InvalidParameterValueException, ServiceException, TooManyRequestsException]

    # Cancels a pending scheduled deletion, returning the resource to the
    # ACTIVE state. Scope is determined by the RuntimeName path parameter
    # plus an optional, mutually exclusive RuntimeVersion or RuntimeAlias
    # query parameter: with neither, the runtime itself is restored; with
    # RuntimeVersion, the named runtime version; with RuntimeAlias, the
    # named runtime alias. Restoring a resource that is already ACTIVE is a
    # no-op success. Restore only works while the target is
    # PENDING_DELETION; once the scheduled deletion has begun executing
    # (DELETING) or has completed, the call fails.
    rest_operation restore_runtime, "RestoreRuntime", ::AWS::LambdaCore::RestoreRuntimeRequest, ::AWS::LambdaCore::RestoreRuntimeResponse, "POST", "/2026-10-01/runtimes/{RuntimeName}/restore", path_shape: "RestoreRuntimeRequest",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Retrieves the configuration, state, and metadata of a runtime alias.
    rest_operation get_runtime_alias, "GetRuntimeAlias", ::AWS::LambdaCore::GetRuntimeAliasRequest, ::AWS::LambdaCore::GetRuntimeAliasResponse, "GET", "/2026-10-01/runtimes/{RuntimeName}/aliases/{Name}", path_shape: "GetRuntimeAliasRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Updates an existing runtime alias to point to a different runtime
    # version or to change its description or lifecycle information.
    rest_operation update_runtime_alias, "UpdateRuntimeAlias", ::AWS::LambdaCore::UpdateRuntimeAliasRequest, ::AWS::LambdaCore::UpdateRuntimeAliasResponse, "PUT", "/2026-10-01/runtimes/{RuntimeName}/aliases/{Name}", path_shape: "UpdateRuntimeAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Schedules a runtime alias to be deleted. Runtime aliases scheduled for
    # deletion enter the PENDING_DELETION state and can be restored during
    # the scheduled deletion window. Function invokes fail for functions
    # using runtime aliases that are deleted or pending deletion.
    rest_operation delete_runtime_alias, "DeleteRuntimeAlias", ::AWS::LambdaCore::DeleteRuntimeAliasRequest, ::AWS::LambdaCore::DeleteRuntimeAliasResponse, "DELETE", "/2026-10-01/runtimes/{RuntimeName}/aliases/{Name}", path_shape: "DeleteRuntimeAliasRequest",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Creates a new customer-managed runtime alias. The alias is a named
    # pointer to a runtime version. Functions consume the customer-managed
    # runtime through the runtime alias.
    rest_operation create_runtime_alias, "CreateRuntimeAlias", ::AWS::LambdaCore::CreateRuntimeAliasRequest, ::AWS::LambdaCore::CreateRuntimeAliasResponse, "POST", "/2026-10-01/runtimes/{RuntimeName}/aliases", path_shape: "CreateRuntimeAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, TooManyRequestsException]

    # Returns a paginated list of aliases for the specified runtime.
    rest_operation list_runtime_aliases, "ListRuntimeAliases", ::AWS::LambdaCore::ListRuntimeAliasesRequest, ::AWS::LambdaCore::ListRuntimeAliasesResponse, "GET", "/2026-10-01/runtimes/{RuntimeName}/aliases", path_shape: "ListRuntimeAliasesRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Retrieves the configuration, state, and metadata of a runtime version.
    rest_operation get_runtime_version, "GetRuntimeVersion", ::AWS::LambdaCore::GetRuntimeVersionRequest, ::AWS::LambdaCore::GetRuntimeVersionResponse, "GET", "/2026-10-01/runtimes/{RuntimeName}/versions/{Name}", path_shape: "GetRuntimeVersionRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Updates the runtime version release notes. The runtime version must be
    # in the ACTIVE state. The runtime version image is immutable. To change
    # the runtime contents, create a new runtime version.
    rest_operation update_runtime_version, "UpdateRuntimeVersion", ::AWS::LambdaCore::UpdateRuntimeVersionRequest, ::AWS::LambdaCore::UpdateRuntimeVersionResponse, "PATCH", "/2026-10-01/runtimes/{RuntimeName}/versions/{Name}", path_shape: "UpdateRuntimeVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Schedules a runtime version to be deleted. Runtime versions scheduled
    # for deletion enter the PENDING_DELETION state and can be restored
    # during the scheduled deletion window. Function invokes fail for
    # functions using a runtime version that is deleted or pending deletion.
    rest_operation delete_runtime_version, "DeleteRuntimeVersion", ::AWS::LambdaCore::DeleteRuntimeVersionRequest, ::AWS::LambdaCore::DeleteRuntimeVersionResponse, "DELETE", "/2026-10-01/runtimes/{RuntimeName}/versions/{Name}", path_shape: "DeleteRuntimeVersionRequest",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Creates a new runtime version. A runtime version defines the function
    # execution environment by referencing a container image. Runtime
    # versions are immutable. To update the runtime, create a new runtime
    # version and migrate functions by updating the runtime aliases to point
    # to the new runtime version.
    rest_operation create_runtime_version, "CreateRuntimeVersion", ::AWS::LambdaCore::CreateRuntimeVersionRequest, ::AWS::LambdaCore::CreateRuntimeVersionResponse, "POST", "/2026-10-01/runtimes/{RuntimeName}/versions", path_shape: "CreateRuntimeVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, TooManyRequestsException]

    # Returns a paginated list of versions for the specified runtime.
    rest_operation list_runtime_versions, "ListRuntimeVersions", ::AWS::LambdaCore::ListRuntimeVersionsRequest, ::AWS::LambdaCore::ListRuntimeVersionsResponse, "GET", "/2026-10-01/runtimes/{RuntimeName}/versions", path_shape: "ListRuntimeVersionsRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Creates a network connector that enables Lambda compute resources to
    # route outbound traffic through your Amazon VPC. The network connector
    # provisions elastic network interfaces (ENIs) in the subnets you
    # specify, providing a managed network path to private resources such as
    # databases, caches, and internal APIs.
    #
    # This operation is asynchronous. The network connector starts in
    # `PENDING` state while ENIs are provisioned in your VPC (provisioning
    # typically takes up to 10 minutes). Use `GetNetworkConnector` to poll
    # the connector state until it reaches `ACTIVE`. Once active, you can
    # attach the connector to supported Lambda compute resources — such as
    # MicroVMs and WebFunctions — at run time. For how to attach a
    # connector, see the documentation for the specific compute type.
    #
    # This operation is idempotent when you provide a `ClientToken` — if
    # you retry a request that completed successfully using the same client
    # token, the operation returns the existing connector without creating a
    # duplicate.
    rest_operation create_network_connector, "CreateNetworkConnector", ::AWS::LambdaCore::CreateNetworkConnectorRequest, ::AWS::LambdaCore::CreateNetworkConnectorResponse, "POST", "/2026-04-04/network-connectors",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, NetworkConnectorLimitExceededException, ResourceConflictException, ServiceException, TooManyRequestsException],
      idempotency_token: true

    # Retrieves the current configuration, state, and metadata of a network
    # connector. The `Identifier` parameter accepts the connector ID, name,
    # or full ARN. Use this operation to poll connector state after creation
    # or update, or to inspect the current VPC configuration and any failure
    # reasons.
    #
    # The response includes the full connector configuration, current state,
    # and — if the connector has been updated — the `LastUpdateStatus`
    # and `LastUpdateStatusReasonCode` fields that indicate whether the most
    # recent update succeeded or failed.
    rest_operation get_network_connector, "GetNetworkConnector", ::AWS::LambdaCore::GetNetworkConnectorRequest, ::AWS::LambdaCore::GetNetworkConnectorResponse, "GET", "/2026-04-04/network-connectors/{Identifier}", path_shape: "GetNetworkConnectorRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Updates the VPC configuration or operator role of an existing network
    # connector. You can modify the subnet IDs, security group IDs, network
    # protocol, or operator role. The connector must be in `ACTIVE` state to
    # accept updates.
    #
    # This operation is asynchronous. The connector remains in `ACTIVE`
    # state during the update — existing workloads that reference this
    # connector are not disrupted. Use `GetNetworkConnector` to monitor the
    # `LastUpdateStatus` field, which transitions through `InProgress` to
    # `Successful` or `Failed`. If the update fails, the
    # `LastUpdateStatusReasonCode` field provides a specific error code for
    # troubleshooting. This operation is idempotent when you provide a
    # `ClientToken`.
    #
    # Each successful configuration change creates a new immutable version.
    # A connector can have a limited number of versions; once that limit is
    # reached, further updates fail with
    # `NetworkConnectorLimitExceededException` until you delete older
    # versions.
    rest_operation update_network_connector, "UpdateNetworkConnector", ::AWS::LambdaCore::UpdateNetworkConnectorRequest, ::AWS::LambdaCore::UpdateNetworkConnectorResponse, "PUT", "/2026-04-04/network-connectors/{Identifier}", path_shape: "UpdateNetworkConnectorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, NetworkConnectorLimitExceededException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException],
      idempotency_token: true

    # Initiates deletion of a network connector. The connector transitions
    # to `DELETING` state while elastic network interfaces are cleaned up
    # asynchronously. After deletion completes, subsequent calls to
    # `GetNetworkConnector` return `ResourceNotFoundException`.
    #
    # This operation is idempotent — calling delete on a connector that is
    # already deleting or has been deleted succeeds without error. You can
    # delete connectors in `ACTIVE` or `FAILED` states. Before deleting a
    # connector, ensure that no Lambda compute resources are using it, as
    # they will lose VPC egress connectivity immediately.
    #
    # Deleting with an unqualified identifier removes the connector and all
    # of its versions. To remove a single historical version, supply its
    # version-qualified ARN; the connector and its remaining versions are
    # unaffected. You can't delete the latest version on its own — delete
    # the connector to remove it.
    rest_operation delete_network_connector, "DeleteNetworkConnector", ::AWS::LambdaCore::DeleteNetworkConnectorRequest, ::AWS::LambdaCore::DeleteNetworkConnectorResponse, "DELETE", "/2026-04-04/network-connectors/{Identifier}", path_shape: "DeleteNetworkConnectorRequest",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Returns a paginated list of network connectors in your account for the
    # current Region. You can optionally filter results by connector state.
    # Use the `Marker` parameter from a previous response to retrieve the
    # next page of results.
    #
    # Each item in the response includes the connector ARN, name, ID, type,
    # current state, and last modified timestamp. To retrieve full
    # configuration details for a specific connector, use
    # `GetNetworkConnector`.
    rest_operation list_network_connectors, "ListNetworkConnectors", ::AWS::LambdaCore::ListNetworkConnectorsRequest, ::AWS::LambdaCore::ListNetworkConnectorsResponse, "GET", "/2026-04-04/network-connectors",
      errors: [InvalidParameterValueException, ServiceException, TooManyRequestsException]

    # Returns a paginated list of the versions of a network connector. Each
    # configuration update creates a new immutable version; this operation
    # lists those versions for the connector you specify. You can optionally
    # filter results by version state. Use the `Marker` parameter from a
    # previous response to retrieve the next page of results.
    #
    # Each item in the response includes the version-qualified ARN, version
    # number, current state, and last modified timestamp for that version.
    # To retrieve the current (latest) configuration of the connector, use
    # `GetNetworkConnector`; to inspect a specific version, call
    # `GetNetworkConnector` with a version-qualified identifier.
    rest_operation list_network_connector_versions, "ListNetworkConnectorVersions", ::AWS::LambdaCore::ListNetworkConnectorVersionsRequest, ::AWS::LambdaCore::ListNetworkConnectorVersionsResponse, "GET", "/2026-04-04/network-connectors/{Identifier}/versions", path_shape: "ListNetworkConnectorVersionsRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    def list_runtimes_pages(input : ListRuntimesRequest) : ::Iterator(ListRuntimesResponse)
      Paginators::ListRuntimes.new(self, input)
    end

    define_kwargs_overload(:list_runtimes_pages, ListRuntimesRequest, ::Iterator(ListRuntimesResponse))

    def list_runtimes_each_item(input : ListRuntimesRequest) : ::Iterator(RuntimeInfo)
      list_runtimes_pages(input).flat_map do |page|
        page.items || ::Array(RuntimeInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_runtimes_each_item, ListRuntimesRequest, ::Iterator(RuntimeInfo))

    def list_runtime_aliases_pages(input : ListRuntimeAliasesRequest) : ::Iterator(ListRuntimeAliasesResponse)
      Paginators::ListRuntimeAliases.new(self, input)
    end

    define_kwargs_overload(:list_runtime_aliases_pages, ListRuntimeAliasesRequest, ::Iterator(ListRuntimeAliasesResponse))

    def list_runtime_aliases_each_item(input : ListRuntimeAliasesRequest) : ::Iterator(RuntimeAliasInfo)
      list_runtime_aliases_pages(input).flat_map do |page|
        page.items || ::Array(RuntimeAliasInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_runtime_aliases_each_item, ListRuntimeAliasesRequest, ::Iterator(RuntimeAliasInfo))

    def list_runtime_versions_pages(input : ListRuntimeVersionsRequest) : ::Iterator(ListRuntimeVersionsResponse)
      Paginators::ListRuntimeVersions.new(self, input)
    end

    define_kwargs_overload(:list_runtime_versions_pages, ListRuntimeVersionsRequest, ::Iterator(ListRuntimeVersionsResponse))

    def list_runtime_versions_each_item(input : ListRuntimeVersionsRequest) : ::Iterator(RuntimeVersionInfo)
      list_runtime_versions_pages(input).flat_map do |page|
        page.items || ::Array(RuntimeVersionInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_runtime_versions_each_item, ListRuntimeVersionsRequest, ::Iterator(RuntimeVersionInfo))

    def list_network_connectors_pages(input : ListNetworkConnectorsRequest) : ::Iterator(ListNetworkConnectorsResponse)
      Paginators::ListNetworkConnectors.new(self, input)
    end

    define_kwargs_overload(:list_network_connectors_pages, ListNetworkConnectorsRequest, ::Iterator(ListNetworkConnectorsResponse))

    def list_network_connectors_each_item(input : ListNetworkConnectorsRequest) : ::Iterator(NetworkConnectorSummary)
      list_network_connectors_pages(input).flat_map do |page|
        page.network_connectors || ::Array(NetworkConnectorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_connectors_each_item, ListNetworkConnectorsRequest, ::Iterator(NetworkConnectorSummary))

    def list_network_connector_versions_pages(input : ListNetworkConnectorVersionsRequest) : ::Iterator(ListNetworkConnectorVersionsResponse)
      Paginators::ListNetworkConnectorVersions.new(self, input)
    end

    define_kwargs_overload(:list_network_connector_versions_pages, ListNetworkConnectorVersionsRequest, ::Iterator(ListNetworkConnectorVersionsResponse))

    def list_network_connector_versions_each_item(input : ListNetworkConnectorVersionsRequest) : ::Iterator(NetworkConnectorVersionSummary)
      list_network_connector_versions_pages(input).flat_map do |page|
        page.network_connector_versions || ::Array(NetworkConnectorVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_connector_versions_each_item, ListNetworkConnectorVersionsRequest, ::Iterator(NetworkConnectorVersionSummary))

    # Wait until a runtime alias has finished provisioning/updating and
    # reached the ACTIVE state.
    def wait_until_runtime_alias_active(input : GetRuntimeAliasRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetRuntimeAliasResponse
      AWS::Waiters.poll(
        waiter_name: "RuntimeAliasActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetRuntimeAliasResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_runtime_alias(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "ACTIVE" }))))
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
      end.as(GetRuntimeAliasResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_runtime_alias_active, GetRuntimeAliasRequest, GetRuntimeAliasResponse)

    # Wait until a runtime version has finished provisioning and reached the
    # ACTIVE state.
    def wait_until_runtime_version_active(input : GetRuntimeVersionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetRuntimeVersionResponse
      AWS::Waiters.poll(
        waiter_name: "RuntimeVersionActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetRuntimeVersionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_runtime_version(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(GetRuntimeVersionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_runtime_version_active, GetRuntimeVersionRequest, GetRuntimeVersionResponse)
    OPERATIONS = {
      {name: :create_runtime, input: CreateRuntimeRequest, output: CreateRuntimeResponse, kind: :request},
      {name: :get_runtime, input: GetRuntimeRequest, output: GetRuntimeResponse, kind: :request},
      {name: :update_runtime, input: UpdateRuntimeRequest, output: UpdateRuntimeResponse, kind: :request},
      {name: :delete_runtime, input: DeleteRuntimeRequest, output: DeleteRuntimeResponse, kind: :request},
      {name: :list_runtimes, input: ListRuntimesRequest, output: ListRuntimesResponse, kind: :request},
      {name: :restore_runtime, input: RestoreRuntimeRequest, output: RestoreRuntimeResponse, kind: :request},
      {name: :get_runtime_alias, input: GetRuntimeAliasRequest, output: GetRuntimeAliasResponse, kind: :request},
      {name: :update_runtime_alias, input: UpdateRuntimeAliasRequest, output: UpdateRuntimeAliasResponse, kind: :request},
      {name: :delete_runtime_alias, input: DeleteRuntimeAliasRequest, output: DeleteRuntimeAliasResponse, kind: :request},
      {name: :create_runtime_alias, input: CreateRuntimeAliasRequest, output: CreateRuntimeAliasResponse, kind: :request},
      {name: :list_runtime_aliases, input: ListRuntimeAliasesRequest, output: ListRuntimeAliasesResponse, kind: :request},
      {name: :get_runtime_version, input: GetRuntimeVersionRequest, output: GetRuntimeVersionResponse, kind: :request},
      {name: :update_runtime_version, input: UpdateRuntimeVersionRequest, output: UpdateRuntimeVersionResponse, kind: :request},
      {name: :delete_runtime_version, input: DeleteRuntimeVersionRequest, output: DeleteRuntimeVersionResponse, kind: :request},
      {name: :create_runtime_version, input: CreateRuntimeVersionRequest, output: CreateRuntimeVersionResponse, kind: :request},
      {name: :list_runtime_versions, input: ListRuntimeVersionsRequest, output: ListRuntimeVersionsResponse, kind: :request},
      {name: :create_network_connector, input: CreateNetworkConnectorRequest, output: CreateNetworkConnectorResponse, kind: :request},
      {name: :get_network_connector, input: GetNetworkConnectorRequest, output: GetNetworkConnectorResponse, kind: :request},
      {name: :update_network_connector, input: UpdateNetworkConnectorRequest, output: UpdateNetworkConnectorResponse, kind: :request},
      {name: :delete_network_connector, input: DeleteNetworkConnectorRequest, output: DeleteNetworkConnectorResponse, kind: :request},
      {name: :list_network_connectors, input: ListNetworkConnectorsRequest, output: ListNetworkConnectorsResponse, kind: :request},
      {name: :list_network_connector_versions, input: ListNetworkConnectorVersionsRequest, output: ListNetworkConnectorVersionsResponse, kind: :request},
    }
  end
end
