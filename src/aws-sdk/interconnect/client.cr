require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::Interconnect
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("Interconnect", "interconnect", config, sdk_id: "Interconnect")
    end

    # Accepts a connection proposal which was generated at a supported
    # partner's portal.
    #
    # The proposal contains the Environment and bandwidth that were chosen
    # on the partner's portal and cannot be modified.
    #
    # Upon accepting the proposal a connection will be made between the
    # Amazon Web Services network as accessed via the selected AttachPoint
    # and the network previously selected network on the partner's portal.
    cbor_operation accept_connection_proposal, "AcceptConnectionProposal", ::AWS::Interconnect::AcceptConnectionProposalRequest, ::AWS::Interconnect::AcceptConnectionProposalResponse,
      errors: [AccessDeniedException, ConflictException, InterconnectClientException, InterconnectServerException, InterconnectValidationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Describes the details of a connection proposal generated at a
    # partner's portal. This proposal is delivered in the form of an
    # Activation Key.
    cbor_operation describe_connection_proposal, "DescribeConnectionProposal", ::AWS::Interconnect::DescribeConnectionProposalRequest, ::AWS::Interconnect::DescribeConnectionProposalResponse,
      errors: [AccessDeniedException, ConflictException, InterconnectClientException, InterconnectServerException, InterconnectValidationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Lists all AttachPoint options the caller has access to that are valid
    # for the specified Environment.
    cbor_operation list_attach_points, "ListAttachPoints", ::AWS::Interconnect::ListAttachPointsRequest, ::AWS::Interconnect::ListAttachPointsResponse,
      errors: [AccessDeniedException, ConflictException, InterconnectClientException, InterconnectServerException, InterconnectValidationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # List all current tags on the specified resource.
    #
    # Currently this only supports Connection resources.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Interconnect::ListTagsForResourceRequest, ::AWS::Interconnect::ListTagsForResourceResponse,
      errors: [AccessDeniedException, ConflictException, InterconnectClientException, InterconnectServerException, InterconnectValidationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Starts a search for Last Mile partners that can provide connectivity
    # at the specified address.
    #
    # The search runs in the background. Use GetPartnerAvailabilitySearch
    # with the returned identifier to get the results.
    #
    # **Important:**
    #
    # By calling `StartPartnerAvailabilitySearch`, you authorize Amazon Web
    # Services to share the address, Amazon Web Services Region, and
    # bandwidth in your request with the partners that Amazon Web Services
    # queries for availability. You certify that you have the authority to
    # share this information. Providing the partner with your information
    # might involve transferring it to another country or region.
    cbor_operation start_partner_availability_search, "StartPartnerAvailabilitySearch", ::AWS::Interconnect::StartPartnerAvailabilitySearchRequest, ::AWS::Interconnect::StartPartnerAvailabilitySearchResponse,
      errors: [AccessDeniedException, ConflictException, InterconnectClientException, InterconnectServerException, InterconnectValidationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Add new tags to the specified resource.
    #
    # Currently this only supports Connection resources.
    cbor_operation tag_resource, "TagResource", ::AWS::Interconnect::TagResourceRequest, ::AWS::Interconnect::TagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InterconnectClientException, InterconnectServerException, InterconnectValidationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Removes tags from the specified resource.
    #
    # Currently this only supports Connection resources.
    cbor_operation untag_resource, "UntagResource", ::AWS::Interconnect::UntagResourceRequest, ::AWS::Interconnect::UntagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InterconnectClientException, InterconnectServerException, InterconnectValidationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Initiates the process to create a Connection across the specified
    # Environment.
    #
    # The Environment dictates the specified partner and location to which
    # the other end of the connection should attach. You can see a list of
    # the available Environments by calling ListEnvironments
    #
    # The AttachPoint specifies where within the Amazon Web Services Network
    # your connection will logically connect.
    #
    # After a successful call to this method, the resulting Connection will
    # return an Activation Key which will need to be brought to the specific
    # partner's portal to confirm the Connection on both sides. (See
    # Environment$activationPageUrl for a direct link to the partner
    # portal).
    cbor_operation create_connection, "CreateConnection", ::AWS::Interconnect::CreateConnectionRequest, ::AWS::Interconnect::CreateConnectionResponse,
      errors: [AccessDeniedException, ConflictException, InterconnectClientException, InterconnectServerException, InterconnectValidationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Describes the current state of a Connection resource as specified by
    # the identifier.
    cbor_operation get_connection, "GetConnection", ::AWS::Interconnect::GetConnectionRequest, ::AWS::Interconnect::GetConnectionResponse,
      errors: [AccessDeniedException, ConflictException, InterconnectClientException, InterconnectServerException, InterconnectValidationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Modifies an existing connection. Currently we support modifications to
    # the connection's description and/or bandwidth.
    cbor_operation update_connection, "UpdateConnection", ::AWS::Interconnect::UpdateConnectionRequest, ::AWS::Interconnect::UpdateConnectionResponse,
      errors: [AccessDeniedException, ConflictException, InterconnectClientException, InterconnectServerException, InterconnectValidationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes an existing Connection with the supplied identifier.
    #
    # This operation will also inform the remote partner of your intention
    # to delete your connection. Note, the partner may still require you to
    # delete to fully clean up resources, but the network connectivity
    # provided by the Connection will cease to exist.
    cbor_operation delete_connection, "DeleteConnection", ::AWS::Interconnect::DeleteConnectionRequest, ::AWS::Interconnect::DeleteConnectionResponse,
      errors: [AccessDeniedException, ConflictException, InterconnectClientException, InterconnectServerException, InterconnectValidationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Lists all connection objects to which the caller has access.
    #
    # Allows for optional filtering by the following properties:
    #
    # - `state`
    # - `environmentId`
    # - `provider`
    # - `attach point`
    #
    # Only Connection objects matching all filters will be returned.
    cbor_operation list_connections, "ListConnections", ::AWS::Interconnect::ListConnectionsRequest, ::AWS::Interconnect::ListConnectionsResponse,
      errors: [AccessDeniedException, ConflictException, InterconnectClientException, InterconnectServerException, InterconnectValidationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Describes a specific Environment
    cbor_operation get_environment, "GetEnvironment", ::AWS::Interconnect::GetEnvironmentRequest, ::AWS::Interconnect::GetEnvironmentResponse,
      errors: [AccessDeniedException, ConflictException, InterconnectClientException, InterconnectServerException, InterconnectValidationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Provides the list of all Environment objects known to the service.
    #
    # When creating a Connection, the selected Environment is used to
    # determine the partner and location the resulting connectivity provides
    # access to.
    cbor_operation list_environments, "ListEnvironments", ::AWS::Interconnect::ListEnvironmentsRequest, ::AWS::Interconnect::ListEnvironmentsResponse,
      errors: [AccessDeniedException, ConflictException, InterconnectClientException, InterconnectServerException, InterconnectValidationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Retrieves the status and results of a partner availability search
    # started with StartPartnerAvailabilitySearch.
    #
    # Partners add results as they respond. While the search is still
    # running, the response contains the results received so far.
    #
    # The search and its results remain available for 24 hours after the
    # search starts.
    cbor_operation get_partner_availability_search, "GetPartnerAvailabilitySearch", ::AWS::Interconnect::GetPartnerAvailabilitySearchRequest, ::AWS::Interconnect::GetPartnerAvailabilitySearchResponse,
      errors: [AccessDeniedException, ConflictException, InterconnectClientException, InterconnectServerException, InterconnectValidationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Lists the partner availability searches that you started in the last
    # 24 hours. Each item is a summary that doesn't include the searched
    # address. For more information about the address and the partner
    # results, see GetPartnerAvailabilitySearch.
    #
    # We recommend using pagination to ensure that the operation returns
    # quickly and successfully.
    cbor_operation list_partner_availability_searches, "ListPartnerAvailabilitySearches", ::AWS::Interconnect::ListPartnerAvailabilitySearchesRequest, ::AWS::Interconnect::ListPartnerAvailabilitySearchesResponse,
      errors: [AccessDeniedException, ConflictException, InterconnectClientException, InterconnectServerException, InterconnectValidationException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException]

    def list_attach_points_pages(input : ListAttachPointsRequest) : ::Iterator(ListAttachPointsResponse)
      Paginators::ListAttachPoints.new(self, input)
    end

    define_kwargs_overload(:list_attach_points_pages, ListAttachPointsRequest, ::Iterator(ListAttachPointsResponse))

    def list_attach_points_each_item(input : ListAttachPointsRequest) : ::Iterator(AttachPointDescriptor)
      list_attach_points_pages(input).flat_map do |page|
        page.attach_points || ::Array(AttachPointDescriptor?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_attach_points_each_item, ListAttachPointsRequest, ::Iterator(AttachPointDescriptor))

    def list_connections_pages(input : ListConnectionsRequest) : ::Iterator(ListConnectionsResponse)
      Paginators::ListConnections.new(self, input)
    end

    define_kwargs_overload(:list_connections_pages, ListConnectionsRequest, ::Iterator(ListConnectionsResponse))

    def list_connections_each_item(input : ListConnectionsRequest) : ::Iterator(ConnectionSummary)
      list_connections_pages(input).flat_map do |page|
        page.connections || ::Array(ConnectionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connections_each_item, ListConnectionsRequest, ::Iterator(ConnectionSummary))

    def list_environments_pages(input : ListEnvironmentsRequest) : ::Iterator(ListEnvironmentsResponse)
      Paginators::ListEnvironments.new(self, input)
    end

    define_kwargs_overload(:list_environments_pages, ListEnvironmentsRequest, ::Iterator(ListEnvironmentsResponse))

    def list_environments_each_item(input : ListEnvironmentsRequest) : ::Iterator(Environment)
      list_environments_pages(input).flat_map do |page|
        page.environments || ::Array(Environment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environments_each_item, ListEnvironmentsRequest, ::Iterator(Environment))

    def list_partner_availability_searches_pages(input : ListPartnerAvailabilitySearchesRequest) : ::Iterator(ListPartnerAvailabilitySearchesResponse)
      Paginators::ListPartnerAvailabilitySearches.new(self, input)
    end

    define_kwargs_overload(:list_partner_availability_searches_pages, ListPartnerAvailabilitySearchesRequest, ::Iterator(ListPartnerAvailabilitySearchesResponse))

    def list_partner_availability_searches_each_item(input : ListPartnerAvailabilitySearchesRequest) : ::Iterator(PartnerAvailabilitySearchSummary)
      list_partner_availability_searches_pages(input).flat_map do |page|
        page.items || ::Array(PartnerAvailabilitySearchSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_partner_availability_searches_each_item, ListPartnerAvailabilitySearchesRequest, ::Iterator(PartnerAvailabilitySearchSummary))

    def wait_until_connection_available(input : GetConnectionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetConnectionResponse
      AWS::Waiters.poll(
        waiter_name: "ConnectionAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetConnectionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_connection(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.connection).try(&.state).try { |__v| __v.to_s == "available" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.connection).try(&.state).try { |__v| __v.to_s == "deleted" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.connection).try(&.state).try { |__v| __v.to_s == "down" }))))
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
      end.as(GetConnectionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_connection_available, GetConnectionRequest, GetConnectionResponse)

    def wait_until_connection_deleted(input : GetConnectionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetConnectionResponse
      AWS::Waiters.poll(
        waiter_name: "ConnectionDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetConnectionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_connection(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.connection).try(&.state).try { |__v| __v.to_s == "deleted" }))))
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
      end.as(GetConnectionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_connection_deleted, GetConnectionRequest, GetConnectionResponse)
    OPERATIONS = {
      {name: :accept_connection_proposal, input: AcceptConnectionProposalRequest, output: AcceptConnectionProposalResponse, kind: :request},
      {name: :describe_connection_proposal, input: DescribeConnectionProposalRequest, output: DescribeConnectionProposalResponse, kind: :request},
      {name: :list_attach_points, input: ListAttachPointsRequest, output: ListAttachPointsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :start_partner_availability_search, input: StartPartnerAvailabilitySearchRequest, output: StartPartnerAvailabilitySearchResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_connection, input: CreateConnectionRequest, output: CreateConnectionResponse, kind: :request},
      {name: :get_connection, input: GetConnectionRequest, output: GetConnectionResponse, kind: :request},
      {name: :update_connection, input: UpdateConnectionRequest, output: UpdateConnectionResponse, kind: :request},
      {name: :delete_connection, input: DeleteConnectionRequest, output: DeleteConnectionResponse, kind: :request},
      {name: :list_connections, input: ListConnectionsRequest, output: ListConnectionsResponse, kind: :request},
      {name: :get_environment, input: GetEnvironmentRequest, output: GetEnvironmentResponse, kind: :request},
      {name: :list_environments, input: ListEnvironmentsRequest, output: ListEnvironmentsResponse, kind: :request},
      {name: :get_partner_availability_search, input: GetPartnerAvailabilitySearchRequest, output: GetPartnerAvailabilitySearchResponse, kind: :request},
      {name: :list_partner_availability_searches, input: ListPartnerAvailabilitySearchesRequest, output: ListPartnerAvailabilitySearchesResponse, kind: :request},
    }
  end
end
