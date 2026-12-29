require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::CodeConnections
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("CodeConnections_20231201", "codeconnections", config, sdk_id: "CodeConnections")
    end

    # Creates a connection that can then be given to other Amazon Web
    # Services services like CodePipeline so that it can access third-party
    # code repositories. The connection is in pending status until the
    # third-party connection handshake is completed from the console.
    cbor_operation create_connection, "CreateConnection", ::AWS::CodeConnections::CreateConnectionRequest, ::AWS::CodeConnections::CreateConnectionResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceNotFoundException, ResourceUnavailableException, UnsupportedProviderTypeException]

    # Creates a resource that represents the infrastructure where a
    # third-party provider is installed. The host is used when you create
    # connections to an installed third-party provider type, such as GitHub
    # Enterprise Server. You create one host for all connections to that
    # provider.
    #
    # **Note:**
    #
    # A host created through the CLI or the SDK is in `PENDING` status by
    # default. You can make its status `AVAILABLE` by setting up the host in
    # the console.
    cbor_operation create_host, "CreateHost", ::AWS::CodeConnections::CreateHostRequest, ::AWS::CodeConnections::CreateHostResponse,
      errors: [LimitExceededException]

    # Creates a link to a specified external Git repository. A repository
    # link allows Git sync to monitor and sync changes to files in a
    # specified Git repository.
    cbor_operation create_repository_link, "CreateRepositoryLink", ::AWS::CodeConnections::CreateRepositoryLinkRequest, ::AWS::CodeConnections::CreateRepositoryLinkResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, InternalServerException, InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ThrottlingException]

    # Creates a sync configuration which allows Amazon Web Services to sync
    # content from a Git repository to update a specified Amazon Web
    # Services resource. Parameters for the sync configuration are
    # determined by the sync type.
    cbor_operation create_sync_configuration, "CreateSyncConfiguration", ::AWS::CodeConnections::CreateSyncConfigurationRequest, ::AWS::CodeConnections::CreateSyncConfigurationResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, InternalServerException, InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ThrottlingException]

    # The connection to be deleted.
    cbor_operation delete_connection, "DeleteConnection", ::AWS::CodeConnections::DeleteConnectionRequest, ::AWS::CodeConnections::DeleteConnectionResponse,
      errors: [ResourceNotFoundException]

    # The host to be deleted. Before you delete a host, all connections
    # associated to the host must be deleted.
    #
    # **Note:**
    #
    # A host cannot be deleted if it is in the VPC_CONFIG_INITIALIZING or
    # VPC_CONFIG_DELETING state.
    cbor_operation delete_host, "DeleteHost", ::AWS::CodeConnections::DeleteHostRequest, ::AWS::CodeConnections::DeleteHostResponse,
      errors: [ResourceNotFoundException, ResourceUnavailableException]

    # Deletes the association between your connection and a specified
    # external Git repository.
    cbor_operation delete_repository_link, "DeleteRepositoryLink", ::AWS::CodeConnections::DeleteRepositoryLinkRequest, ::AWS::CodeConnections::DeleteRepositoryLinkResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, InternalServerException, InvalidInputException, ResourceNotFoundException, SyncConfigurationStillExistsException, ThrottlingException, UnsupportedProviderTypeException]

    # Deletes the sync configuration for a specified repository and
    # connection.
    cbor_operation delete_sync_configuration, "DeleteSyncConfiguration", ::AWS::CodeConnections::DeleteSyncConfigurationRequest, ::AWS::CodeConnections::DeleteSyncConfigurationResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, InternalServerException, InvalidInputException, LimitExceededException, ThrottlingException]

    # Returns the connection ARN and details such as status, owner, and
    # provider type.
    cbor_operation get_connection, "GetConnection", ::AWS::CodeConnections::GetConnectionRequest, ::AWS::CodeConnections::GetConnectionResponse,
      errors: [ResourceNotFoundException, ResourceUnavailableException]

    # Returns the host ARN and details such as status, provider type,
    # endpoint, and, if applicable, the VPC configuration.
    cbor_operation get_host, "GetHost", ::AWS::CodeConnections::GetHostRequest, ::AWS::CodeConnections::GetHostResponse,
      errors: [ResourceNotFoundException, ResourceUnavailableException]

    # Returns details about a repository link. A repository link allows Git
    # sync to monitor and sync changes from files in a specified Git
    # repository.
    cbor_operation get_repository_link, "GetRepositoryLink", ::AWS::CodeConnections::GetRepositoryLinkRequest, ::AWS::CodeConnections::GetRepositoryLinkResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, InternalServerException, InvalidInputException, ResourceNotFoundException, ThrottlingException]

    # Returns details about the sync status for a repository. A repository
    # sync uses Git sync to push and pull changes from your remote
    # repository.
    cbor_operation get_repository_sync_status, "GetRepositorySyncStatus", ::AWS::CodeConnections::GetRepositorySyncStatusRequest, ::AWS::CodeConnections::GetRepositorySyncStatusResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidInputException, ResourceNotFoundException, ThrottlingException]

    # Returns the status of the sync with the Git repository for a specific
    # Amazon Web Services resource.
    cbor_operation get_resource_sync_status, "GetResourceSyncStatus", ::AWS::CodeConnections::GetResourceSyncStatusRequest, ::AWS::CodeConnections::GetResourceSyncStatusResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidInputException, ResourceNotFoundException, ThrottlingException]

    # Returns a list of the most recent sync blockers.
    cbor_operation get_sync_blocker_summary, "GetSyncBlockerSummary", ::AWS::CodeConnections::GetSyncBlockerSummaryRequest, ::AWS::CodeConnections::GetSyncBlockerSummaryResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidInputException, ResourceNotFoundException, ThrottlingException]

    # Returns details about a sync configuration, including the sync type
    # and resource name. A sync configuration allows the configuration to
    # sync (push and pull) changes from the remote repository for a
    # specified branch in a Git repository.
    cbor_operation get_sync_configuration, "GetSyncConfiguration", ::AWS::CodeConnections::GetSyncConfigurationRequest, ::AWS::CodeConnections::GetSyncConfigurationResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidInputException, ResourceNotFoundException, ThrottlingException]

    # Lists the connections associated with your account.
    cbor_operation list_connections, "ListConnections", ::AWS::CodeConnections::ListConnectionsRequest, ::AWS::CodeConnections::ListConnectionsResponse,
      errors: [ResourceNotFoundException]

    # Lists the hosts associated with your account.
    cbor_operation list_hosts, "ListHosts", ::AWS::CodeConnections::ListHostsRequest, ::AWS::CodeConnections::ListHostsResponse

    # Lists the repository links created for connections in your account.
    cbor_operation list_repository_links, "ListRepositoryLinks", ::AWS::CodeConnections::ListRepositoryLinksRequest, ::AWS::CodeConnections::ListRepositoryLinksResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, InternalServerException, InvalidInputException, ResourceNotFoundException, ThrottlingException]

    # Lists the repository sync definitions for repository links in your
    # account.
    cbor_operation list_repository_sync_definitions, "ListRepositorySyncDefinitions", ::AWS::CodeConnections::ListRepositorySyncDefinitionsRequest, ::AWS::CodeConnections::ListRepositorySyncDefinitionsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidInputException, ResourceNotFoundException, ThrottlingException]

    # Returns a list of sync configurations for a specified repository.
    cbor_operation list_sync_configurations, "ListSyncConfigurations", ::AWS::CodeConnections::ListSyncConfigurationsRequest, ::AWS::CodeConnections::ListSyncConfigurationsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidInputException, ResourceNotFoundException, ThrottlingException]

    # Gets the set of key-value pairs (metadata) that are used to manage the
    # resource.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CodeConnections::ListTagsForResourceRequest, ::AWS::CodeConnections::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException]

    # Adds to or modifies the tags of the given resource. Tags are metadata
    # that can be used to manage a resource.
    cbor_operation tag_resource, "TagResource", ::AWS::CodeConnections::TagResourceRequest, ::AWS::CodeConnections::TagResourceResponse,
      errors: [LimitExceededException, ResourceNotFoundException]

    # Removes tags from an Amazon Web Services resource.
    cbor_operation untag_resource, "UntagResource", ::AWS::CodeConnections::UntagResourceRequest, ::AWS::CodeConnections::UntagResourceResponse,
      errors: [ResourceNotFoundException]

    # Updates a specified host with the provided configurations.
    cbor_operation update_host, "UpdateHost", ::AWS::CodeConnections::UpdateHostRequest, ::AWS::CodeConnections::UpdateHostResponse,
      errors: [ConflictException, ResourceNotFoundException, ResourceUnavailableException, UnsupportedOperationException]

    # Updates the association between your connection and a specified
    # external Git repository. A repository link allows Git sync to monitor
    # and sync changes to files in a specified Git repository.
    cbor_operation update_repository_link, "UpdateRepositoryLink", ::AWS::CodeConnections::UpdateRepositoryLinkRequest, ::AWS::CodeConnections::UpdateRepositoryLinkResponse,
      errors: [AccessDeniedException, ConditionalCheckFailedException, InternalServerException, InvalidInputException, ResourceNotFoundException, ThrottlingException, UpdateOutOfSyncException]

    # Allows you to update the status of a sync blocker, resolving the
    # blocker and allowing syncing to continue.
    cbor_operation update_sync_blocker, "UpdateSyncBlocker", ::AWS::CodeConnections::UpdateSyncBlockerRequest, ::AWS::CodeConnections::UpdateSyncBlockerResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidInputException, ResourceNotFoundException, RetryLatestCommitFailedException, SyncBlockerDoesNotExistException, ThrottlingException]

    # Updates the sync configuration for your connection and a specified
    # external Git repository.
    cbor_operation update_sync_configuration, "UpdateSyncConfiguration", ::AWS::CodeConnections::UpdateSyncConfigurationRequest, ::AWS::CodeConnections::UpdateSyncConfigurationResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, InternalServerException, InvalidInputException, ResourceNotFoundException, ThrottlingException, UpdateOutOfSyncException]

    def list_connections_pages(input : ListConnectionsRequest) : ::Iterator(ListConnectionsResponse)
      Paginators::ListConnections.new(self, input)
    end

    define_kwargs_overload(:list_connections_pages, ListConnectionsRequest, ::Iterator(ListConnectionsResponse))

    def list_connections_each_item(input : ListConnectionsRequest) : ::Iterator(Connection)
      list_connections_pages(input).flat_map do |page|
        page.connections || ::Array(Connection?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connections_each_item, ListConnectionsRequest, ::Iterator(Connection))

    def list_hosts_pages(input : ListHostsRequest) : ::Iterator(ListHostsResponse)
      Paginators::ListHosts.new(self, input)
    end

    define_kwargs_overload(:list_hosts_pages, ListHostsRequest, ::Iterator(ListHostsResponse))

    def list_hosts_each_item(input : ListHostsRequest) : ::Iterator(Host)
      list_hosts_pages(input).flat_map do |page|
        page.hosts || ::Array(Host?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_hosts_each_item, ListHostsRequest, ::Iterator(Host))

    def list_repository_links_pages(input : ListRepositoryLinksRequest) : ::Iterator(ListRepositoryLinksResponse)
      Paginators::ListRepositoryLinks.new(self, input)
    end

    define_kwargs_overload(:list_repository_links_pages, ListRepositoryLinksRequest, ::Iterator(ListRepositoryLinksResponse))

    def list_repository_links_each_item(input : ListRepositoryLinksRequest) : ::Iterator(RepositoryLinkInfo)
      list_repository_links_pages(input).flat_map do |page|
        page.repository_links || ::Array(RepositoryLinkInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_repository_links_each_item, ListRepositoryLinksRequest, ::Iterator(RepositoryLinkInfo))

    def list_sync_configurations_pages(input : ListSyncConfigurationsRequest) : ::Iterator(ListSyncConfigurationsResponse)
      Paginators::ListSyncConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_sync_configurations_pages, ListSyncConfigurationsRequest, ::Iterator(ListSyncConfigurationsResponse))

    def list_sync_configurations_each_item(input : ListSyncConfigurationsRequest) : ::Iterator(SyncConfiguration)
      list_sync_configurations_pages(input).flat_map do |page|
        page.sync_configurations || ::Array(SyncConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sync_configurations_each_item, ListSyncConfigurationsRequest, ::Iterator(SyncConfiguration))
    OPERATIONS = {
      {name: :create_connection, input: CreateConnectionRequest, output: CreateConnectionResponse, kind: :request},
      {name: :create_host, input: CreateHostRequest, output: CreateHostResponse, kind: :request},
      {name: :create_repository_link, input: CreateRepositoryLinkRequest, output: CreateRepositoryLinkResponse, kind: :request},
      {name: :create_sync_configuration, input: CreateSyncConfigurationRequest, output: CreateSyncConfigurationResponse, kind: :request},
      {name: :delete_connection, input: DeleteConnectionRequest, output: DeleteConnectionResponse, kind: :request},
      {name: :delete_host, input: DeleteHostRequest, output: DeleteHostResponse, kind: :request},
      {name: :delete_repository_link, input: DeleteRepositoryLinkRequest, output: DeleteRepositoryLinkResponse, kind: :request},
      {name: :delete_sync_configuration, input: DeleteSyncConfigurationRequest, output: DeleteSyncConfigurationResponse, kind: :request},
      {name: :get_connection, input: GetConnectionRequest, output: GetConnectionResponse, kind: :request},
      {name: :get_host, input: GetHostRequest, output: GetHostResponse, kind: :request},
      {name: :get_repository_link, input: GetRepositoryLinkRequest, output: GetRepositoryLinkResponse, kind: :request},
      {name: :get_repository_sync_status, input: GetRepositorySyncStatusRequest, output: GetRepositorySyncStatusResponse, kind: :request},
      {name: :get_resource_sync_status, input: GetResourceSyncStatusRequest, output: GetResourceSyncStatusResponse, kind: :request},
      {name: :get_sync_blocker_summary, input: GetSyncBlockerSummaryRequest, output: GetSyncBlockerSummaryResponse, kind: :request},
      {name: :get_sync_configuration, input: GetSyncConfigurationRequest, output: GetSyncConfigurationResponse, kind: :request},
      {name: :list_connections, input: ListConnectionsRequest, output: ListConnectionsResponse, kind: :request},
      {name: :list_hosts, input: ListHostsRequest, output: ListHostsResponse, kind: :request},
      {name: :list_repository_links, input: ListRepositoryLinksRequest, output: ListRepositoryLinksResponse, kind: :request},
      {name: :list_repository_sync_definitions, input: ListRepositorySyncDefinitionsRequest, output: ListRepositorySyncDefinitionsResponse, kind: :request},
      {name: :list_sync_configurations, input: ListSyncConfigurationsRequest, output: ListSyncConfigurationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_host, input: UpdateHostRequest, output: UpdateHostResponse, kind: :request},
      {name: :update_repository_link, input: UpdateRepositoryLinkRequest, output: UpdateRepositoryLinkResponse, kind: :request},
      {name: :update_sync_blocker, input: UpdateSyncBlockerRequest, output: UpdateSyncBlockerResponse, kind: :request},
      {name: :update_sync_configuration, input: UpdateSyncConfigurationRequest, output: UpdateSyncConfigurationResponse, kind: :request},
    }
  end
end
