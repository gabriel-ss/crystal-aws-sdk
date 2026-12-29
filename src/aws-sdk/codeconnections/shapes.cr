require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CodeConnections
  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeConnections::BlockerStatus, BlockerStatus,
    {Active, "ACTIVE", ""},
    {Resolved, "RESOLVED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeConnections::BlockerType, BlockerType,
    {Automated, "AUTOMATED", ""},
  )

  struct ConcurrentModificationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Exception thrown as a result of concurrent modification to an
  # application. For example, two individuals attempting to edit the same
  # application at the same time.
  class ConcurrentModificationException < ServiceError
    cbor_error ConcurrentModificationExceptionPayload, message: message
  end

  struct ConditionalCheckFailedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The conditional check failed. Try again later.
  class ConditionalCheckFailedException < ServiceError
    cbor_error ConditionalCheckFailedExceptionPayload, message: message
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Two conflicting operations have been made on the same resource.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  # A resource that is used to connect third-party source providers with
  # services like CodePipeline.
  #
  # Note: A connection created through CloudFormation, the CLI, or the SDK
  # is in `PENDING` status by default. You can make its status `AVAILABLE`
  # by updating the connection in the console.
  class Connection
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the connection. Connection names must be unique in an
    # Amazon Web Services account.
    member connection_name : ::String, "ConnectionName"

    # The Amazon Resource Name (ARN) of the connection. The ARN is used as
    # the connection reference when the connection is shared between Amazon
    # Web Services services.
    #
    # **Note:**
    #
    # The ARN is never reused if the connection is deleted.
    member connection_arn : ::String, "ConnectionArn"

    # The name of the external provider where your third-party code
    # repository is configured.
    member provider_type : (AWS::CodeConnections::ProviderType | ::String), "ProviderType", converter: AWS::CodeConnections::Converters::ProviderType

    # The identifier of the external provider where your third-party code
    # repository is configured. For Bitbucket, this is the account ID of the
    # owner of the Bitbucket repository.
    member owner_account_id : ::String, "OwnerAccountId"

    # The current status of the connection.
    member connection_status : (AWS::CodeConnections::ConnectionStatus | ::String), "ConnectionStatus", converter: AWS::CodeConnections::Converters::ConnectionStatus

    # The Amazon Resource Name (ARN) of the host associated with the
    # connection.
    member host_arn : ::String, "HostArn"

    # The endpoint of the ghe.com tenant where your organization resides.
    # This value is populated only for a connection with a `ProviderType` of
    # `GitHubEnterpriseCloudDataResidency`. It is empty for all other
    # provider types.
    member provider_endpoint : ::String, "ProviderEndpoint"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeConnections::ConnectionStatus, ConnectionStatus,
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
    {Error, "ERROR", ""},
  )

  class CreateConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the external provider where your third-party code
    # repository is configured.
    member provider_type : (AWS::CodeConnections::ProviderType | ::String), "ProviderType", converter: AWS::CodeConnections::Converters::ProviderType

    # **Required.**
    # The name of the connection to be created.
    member connection_name : ::String, "ConnectionName", required: true

    # The key-value pair to use when tagging the resource.
    member tags : ::Array(AWS::CodeConnections::Tag), "Tags"

    # The Amazon Resource Name (ARN) of the host associated with the
    # connection to be created.
    member host_arn : ::String, "HostArn"

    # The endpoint of the ghe.com tenant where your organization resides.
    # Provide this parameter only when `ProviderType` is
    # `GitHubEnterpriseCloudDataResidency`. Leave this parameter empty for
    # all other provider types.
    member provider_endpoint : ::String, "ProviderEndpoint"

    define_shape_methods
  end

  class CreateConnectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the connection to be created. The
    # ARN is used as the connection reference when the connection is shared
    # between Amazon Web Services services.
    #
    # **Note:**
    #
    # The ARN is never reused if the connection is deleted.
    member connection_arn : ::String, "ConnectionArn", required: true

    # Specifies the tags applied to the resource.
    member tags : ::Array(AWS::CodeConnections::Tag), "Tags"

    define_shape_methods
  end

  class CreateHostRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the host to be created.
    member name : ::String, "Name", required: true

    # **Required.**
    # The name of the installed provider to be associated with your
    # connection. The host resource represents the infrastructure where your
    # provider type is installed. The valid provider type is GitHub
    # Enterprise Server.
    member provider_type : (AWS::CodeConnections::ProviderType | ::String), "ProviderType", converter: AWS::CodeConnections::Converters::ProviderType, required: true

    # **Required.**
    # The endpoint of the infrastructure to be represented by the host after
    # it is created.
    member provider_endpoint : ::String, "ProviderEndpoint", required: true

    # The VPC configuration to be provisioned for the host. A VPC must be
    # configured and the infrastructure to be represented by the host must
    # already be connected to the VPC.
    member vpc_configuration : AWS::CodeConnections::VpcConfiguration, "VpcConfiguration"

    # Tags for the host to be created.
    member tags : ::Array(AWS::CodeConnections::Tag), "Tags"

    define_shape_methods
  end

  class CreateHostResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the host to be created.
    member host_arn : ::String, "HostArn"

    # Tags for the created host.
    member tags : ::Array(AWS::CodeConnections::Tag), "Tags"

    define_shape_methods
  end

  class CreateRepositoryLinkRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the connection to be associated with
    # the repository link.
    member connection_arn : ::String, "ConnectionArn", required: true

    # **Required.**
    # The owner ID for the repository associated with a specific sync
    # configuration, such as the owner ID in GitHub.
    member owner_id : ::String, "OwnerId", required: true

    # **Required.**
    # The name of the repository to be associated with the repository link.
    member repository_name : ::String, "RepositoryName", required: true

    # The Amazon Resource Name (ARN) encryption key for the repository to be
    # associated with the repository link.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # The tags for the repository to be associated with the repository link.
    member tags : ::Array(AWS::CodeConnections::Tag), "Tags"

    define_shape_methods
  end

  class CreateRepositoryLinkResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The returned information about the created repository link.
    member repository_link_info : AWS::CodeConnections::RepositoryLinkInfo, "RepositoryLinkInfo", required: true

    define_shape_methods
  end

  class CreateSyncConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The branch in the repository from which changes will be synced.
    member branch : ::String, "Branch", required: true

    # **Required.**
    # The file name of the configuration file that manages syncing between
    # the connection and the repository. This configuration file is stored
    # in the repository.
    member config_file : ::String, "ConfigFile", required: true

    # **Required.**
    # The ID of the repository link created for the connection. A repository
    # link allows Git sync to monitor and sync changes to files in a
    # specified Git repository.
    member repository_link_id : ::String, "RepositoryLinkId", required: true

    # **Required.**
    # The name of the Amazon Web Services resource (for example, a
    # CloudFormation stack in the case of CFN_STACK_SYNC) that will be
    # synchronized from the linked repository.
    member resource_name : ::String, "ResourceName", required: true

    # **Required.**
    # The ARN of the IAM role that grants permission for Amazon Web Services
    # to use Git sync to update a given Amazon Web Services resource on your
    # behalf.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The type of sync configuration.
    member sync_type : (AWS::CodeConnections::SyncConfigurationType | ::String), "SyncType", converter: AWS::CodeConnections::Converters::SyncConfigurationType, required: true

    # Whether to enable or disable publishing of deployment status to source
    # providers.
    member publish_deployment_status : (AWS::CodeConnections::PublishDeploymentStatus | ::String), "PublishDeploymentStatus", converter: AWS::CodeConnections::Converters::PublishDeploymentStatus

    # When to trigger Git sync to begin the stack update.
    member trigger_resource_update_on : (AWS::CodeConnections::TriggerResourceUpdateOn | ::String), "TriggerResourceUpdateOn", converter: AWS::CodeConnections::Converters::TriggerResourceUpdateOn

    # A toggle that specifies whether to enable or disable pull request
    # comments for the sync configuration to be created.
    member pull_request_comment : (AWS::CodeConnections::PullRequestComment | ::String), "PullRequestComment", converter: AWS::CodeConnections::Converters::PullRequestComment

    define_shape_methods
  end

  class CreateSyncConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The created sync configuration for the connection. A sync
    # configuration allows Amazon Web Services to sync content from a Git
    # repository to update a specified Amazon Web Services resource.
    member sync_configuration : AWS::CodeConnections::SyncConfiguration, "SyncConfiguration", required: true

    define_shape_methods
  end

  class DeleteConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the connection to be deleted.
    #
    # **Note:**
    #
    # The ARN is never reused if the connection is deleted.
    member connection_arn : ::String, "ConnectionArn", required: true

    define_shape_methods
  end

  class DeleteConnectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteHostRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the host to be deleted.
    member host_arn : ::String, "HostArn", required: true

    define_shape_methods
  end

  class DeleteHostResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteRepositoryLinkRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the repository link to be deleted.
    member repository_link_id : ::String, "RepositoryLinkId", required: true

    define_shape_methods
  end

  class DeleteRepositoryLinkResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteSyncConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of sync configuration to be deleted.
    member sync_type : (AWS::CodeConnections::SyncConfigurationType | ::String), "SyncType", converter: AWS::CodeConnections::Converters::SyncConfigurationType, required: true

    # **Required.**
    # The name of the Amazon Web Services resource associated with the sync
    # configuration to be deleted.
    member resource_name : ::String, "ResourceName", required: true

    define_shape_methods
  end

  class DeleteSyncConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class GetConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of a connection.
    member connection_arn : ::String, "ConnectionArn", required: true

    define_shape_methods
  end

  class GetConnectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The connection details, such as status, owner, and provider type.
    member connection : AWS::CodeConnections::Connection, "Connection"

    define_shape_methods
  end

  class GetHostRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the requested host.
    member host_arn : ::String, "HostArn", required: true

    define_shape_methods
  end

  class GetHostResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the requested host.
    member name : ::String, "Name"

    # The status of the requested host.
    member status : ::String, "Status"

    # The provider type of the requested host, such as GitHub Enterprise
    # Server.
    member provider_type : (AWS::CodeConnections::ProviderType | ::String), "ProviderType", converter: AWS::CodeConnections::Converters::ProviderType

    # The endpoint of the infrastructure represented by the requested host.
    member provider_endpoint : ::String, "ProviderEndpoint"

    # The VPC configuration of the requested host.
    member vpc_configuration : AWS::CodeConnections::VpcConfiguration, "VpcConfiguration"

    define_shape_methods
  end

  class GetRepositoryLinkRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the repository link to get.
    member repository_link_id : ::String, "RepositoryLinkId", required: true

    define_shape_methods
  end

  class GetRepositoryLinkResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The information returned for a specified repository link.
    member repository_link_info : AWS::CodeConnections::RepositoryLinkInfo, "RepositoryLinkInfo", required: true

    define_shape_methods
  end

  class GetRepositorySyncStatusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The branch of the repository link for the requested repository sync
    # status.
    member branch : ::String, "Branch", required: true

    # **Required.**
    # The repository link ID for the requested repository sync status.
    member repository_link_id : ::String, "RepositoryLinkId", required: true

    # **Required.**
    # The sync type of the requested sync status.
    member sync_type : (AWS::CodeConnections::SyncConfigurationType | ::String), "SyncType", converter: AWS::CodeConnections::Converters::SyncConfigurationType, required: true

    define_shape_methods
  end

  class GetRepositorySyncStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The status of the latest sync returned for a specified repository and
    # branch.
    member latest_sync : AWS::CodeConnections::RepositorySyncAttempt, "LatestSync", required: true

    define_shape_methods
  end

  class GetResourceSyncStatusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Amazon Web Services resource for the sync status with
    # the Git repository.
    member resource_name : ::String, "ResourceName", required: true

    # **Required.**
    # The sync type for the sync status with the Git repository.
    member sync_type : (AWS::CodeConnections::SyncConfigurationType | ::String), "SyncType", converter: AWS::CodeConnections::Converters::SyncConfigurationType, required: true

    define_shape_methods
  end

  class GetResourceSyncStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The latest sync for the sync status with the Git repository, whether
    # successful or not.
    member latest_sync : AWS::CodeConnections::ResourceSyncAttempt, "LatestSync", required: true

    # The desired state of the Amazon Web Services resource for the sync
    # status with the Git repository.
    member desired_state : AWS::CodeConnections::Revision, "DesiredState"

    # The latest successful sync for the sync status with the Git
    # repository.
    member latest_successful_sync : AWS::CodeConnections::ResourceSyncAttempt, "LatestSuccessfulSync"

    define_shape_methods
  end

  class GetSyncBlockerSummaryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The sync type for the sync blocker summary.
    member sync_type : (AWS::CodeConnections::SyncConfigurationType | ::String), "SyncType", converter: AWS::CodeConnections::Converters::SyncConfigurationType, required: true

    # **Required.**
    # The name of the Amazon Web Services resource currently blocked from
    # automatically being synced from a Git repository.
    member resource_name : ::String, "ResourceName", required: true

    define_shape_methods
  end

  class GetSyncBlockerSummaryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of sync blockers for a specified resource.
    member sync_blocker_summary : AWS::CodeConnections::SyncBlockerSummary, "SyncBlockerSummary", required: true

    define_shape_methods
  end

  class GetSyncConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The sync type for the sync configuration for which you want to
    # retrieve information.
    member sync_type : (AWS::CodeConnections::SyncConfigurationType | ::String), "SyncType", converter: AWS::CodeConnections::Converters::SyncConfigurationType, required: true

    # **Required.**
    # The name of the Amazon Web Services resource for the sync
    # configuration for which you want to retrieve information.
    member resource_name : ::String, "ResourceName", required: true

    define_shape_methods
  end

  class GetSyncConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The details about the sync configuration for which you want to
    # retrieve information.
    member sync_configuration : AWS::CodeConnections::SyncConfiguration, "SyncConfiguration", required: true

    define_shape_methods
  end

  # A resource that represents the infrastructure where a third-party
  # provider is installed. The host is used when you create connections to
  # an installed third-party provider type, such as GitHub Enterprise
  # Server. You create one host for all connections to that provider.
  #
  # **Note:**
  #
  # A host created through the CLI or the SDK is in `PENDING` status by
  # default. You can make its status `AVAILABLE` by setting up the host in
  # the console.
  class Host
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the host.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the host.
    member host_arn : ::String, "HostArn"

    # The name of the installed provider to be associated with your
    # connection. The host resource represents the infrastructure where your
    # provider type is installed. The valid provider type is GitHub
    # Enterprise Server.
    member provider_type : (AWS::CodeConnections::ProviderType | ::String), "ProviderType", converter: AWS::CodeConnections::Converters::ProviderType

    # The endpoint of the infrastructure where your provider type is
    # installed.
    member provider_endpoint : ::String, "ProviderEndpoint"

    # The VPC configuration provisioned for the host.
    member vpc_configuration : AWS::CodeConnections::VpcConfiguration, "VpcConfiguration"

    # The status of the host, such as PENDING, AVAILABLE,
    # VPC_CONFIG_DELETING, VPC_CONFIG_INITIALIZING, and
    # VPC_CONFIG_FAILED_INITIALIZATION.
    member status : ::String, "Status"

    # The status description for the host.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Received an internal server exception. Try again later.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  struct InvalidInputExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The input is not valid. Verify that the action is typed correctly.
  class InvalidInputException < ServiceError
    cbor_error InvalidInputExceptionPayload, message: message
  end

  struct LimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Exceeded the maximum limit for connections.
  class LimitExceededException < ServiceError
    cbor_error LimitExceededExceptionPayload, message: message
  end

  class ListConnectionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the list of connections to those associated with a specified
    # host.
    member host_arn_filter : ::String, "HostArnFilter"

    # Filters the list of connections to those associated with a specified
    # provider, such as Bitbucket.
    member provider_type_filter : (AWS::CodeConnections::ProviderType | ::String), "ProviderTypeFilter", converter: AWS::CodeConnections::Converters::ProviderType

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned `nextToken`
    # value.
    member max_results : ::Int32, "MaxResults"

    # The token that was returned from the previous `ListConnections` call,
    # which can be used to return the next set of connections in the list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConnectionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of connections and the details for each connection, such as
    # status, owner, and provider type.
    member connections : ::Array(AWS::CodeConnections::Connection), "Connections"

    # A token that can be used in the next `ListConnections` call. To view
    # all items in the list, continue to call this operation with each
    # subsequent token until no more `nextToken` values are returned.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListHostsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of results to return in a single call. To retrieve
    # the remaining results, make another call with the returned `nextToken`
    # value.
    member max_results : ::Int32, "MaxResults"

    # The token that was returned from the previous `ListHosts` call, which
    # can be used to return the next set of hosts in the list.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListHostsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of hosts and the details for each host, such as status,
    # endpoint, and provider type.
    member hosts : ::Array(AWS::CodeConnections::Host), "Hosts"

    # A token that can be used in the next `ListHosts` call. To view all
    # items in the list, continue to call this operation with each
    # subsequent token until no more `nextToken` values are returned.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRepositoryLinksRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A non-zero, non-negative integer used to limit the number of returned
    # results.
    member max_results : ::Int32, "MaxResults"

    # An enumeration token that, when provided in a request, returns the
    # next batch of the results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRepositoryLinksResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Lists the repository links called by the list repository links
    # operation.
    member repository_links : ::Array(AWS::CodeConnections::RepositoryLinkInfo), "RepositoryLinks", required: true

    # An enumeration token that allows the operation to batch the results of
    # the operation.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRepositorySyncDefinitionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the repository link for the sync definition for which you
    # want to retrieve information.
    member repository_link_id : ::String, "RepositoryLinkId", required: true

    # **Required.**
    # The sync type of the repository link for the the sync definition for
    # which you want to retrieve information.
    member sync_type : (AWS::CodeConnections::SyncConfigurationType | ::String), "SyncType", converter: AWS::CodeConnections::Converters::SyncConfigurationType, required: true

    define_shape_methods
  end

  class ListRepositorySyncDefinitionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of repository sync definitions returned by the request. A
    # `RepositorySyncDefinition` is a mapping from a repository branch to
    # all the Amazon Web Services resources that are being synced from that
    # branch.
    member repository_sync_definitions : ::Array(AWS::CodeConnections::RepositorySyncDefinition), "RepositorySyncDefinitions", required: true

    # An enumeration token that, when provided in a request, returns the
    # next batch of the results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSyncConfigurationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A non-zero, non-negative integer used to limit the number of returned
    # results.
    member max_results : ::Int32, "MaxResults"

    # An enumeration token that allows the operation to batch the results of
    # the operation.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The ID of the repository link for the requested list of sync
    # configurations.
    member repository_link_id : ::String, "RepositoryLinkId", required: true

    # **Required.**
    # The sync type for the requested list of sync configurations.
    member sync_type : (AWS::CodeConnections::SyncConfigurationType | ::String), "SyncType", converter: AWS::CodeConnections::Converters::SyncConfigurationType, required: true

    define_shape_methods
  end

  class ListSyncConfigurationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of repository sync definitions returned by the request.
    member sync_configurations : ::Array(AWS::CodeConnections::SyncConfiguration), "SyncConfigurations", required: true

    # An enumeration token that allows the operation to batch the next
    # results of the operation.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which you want to
    # get information about tags, if any.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of tag key and value pairs associated with the specified
    # resource.
    member tags : ::Array(AWS::CodeConnections::Tag), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeConnections::ProviderType, ProviderType,
    {Bitbucket, "Bitbucket", ""},
    {Github, "GitHub", ""},
    {GithubEnterpriseServer, "GitHubEnterpriseServer", ""},
    {Gitlab, "GitLab", ""},
    {GitlabSelfManaged, "GitLabSelfManaged", ""},
    {AzureDevOps, "AzureDevOps", ""},
    {GithubEnterpriseCloudDataResidency, "GitHubEnterpriseCloudDataResidency", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeConnections::PublishDeploymentStatus, PublishDeploymentStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeConnections::PullRequestComment, PullRequestComment,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Information about the repository link resource, such as the repository
  # link ARN, the associated connection ARN, encryption key ARN, and owner
  # ID.
  class RepositoryLinkInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the connection associated with the
    # repository link.
    member connection_arn : ::String, "ConnectionArn", required: true

    # **Required.**
    # The owner ID for the repository associated with the repository link,
    # such as the owner ID in GitHub.
    member owner_id : ::String, "OwnerId", required: true

    # **Required.**
    # The provider type for the connection, such as GitHub, associated with
    # the repository link.
    member provider_type : (AWS::CodeConnections::ProviderType | ::String), "ProviderType", converter: AWS::CodeConnections::Converters::ProviderType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the repository link.
    member repository_link_arn : ::String, "RepositoryLinkArn", required: true

    # **Required.**
    # The ID of the repository link.
    member repository_link_id : ::String, "RepositoryLinkId", required: true

    # **Required.**
    # The name of the repository associated with the repository link.
    member repository_name : ::String, "RepositoryName", required: true

    # The Amazon Resource Name (ARN) of the encryption key for the
    # repository associated with the repository link.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    define_shape_methods
  end

  # Information about a repository sync attempt for a repository with a sync
  # configuration.
  class RepositorySyncAttempt
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The start time of a specific sync attempt.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of a specific sync attempt. The following are valid
    # statuses:
    #
    # - INITIATED - A repository sync attempt has been created and will
    #   begin soon.
    # - IN_PROGRESS - A repository sync attempt has started and work is
    #   being done to reconcile the branch.
    # - SUCCEEDED - The repository sync attempt has completed successfully.
    # - FAILED - The repository sync attempt has failed.
    # - QUEUED - The repository sync attempt didn't execute and was queued.
    member status : (AWS::CodeConnections::RepositorySyncStatus | ::String), "Status", converter: AWS::CodeConnections::Converters::RepositorySyncStatus, required: true

    # **Required.**
    # The events associated with a specific sync attempt.
    member events : ::Array(AWS::CodeConnections::RepositorySyncEvent), "Events", required: true

    define_shape_methods
  end

  # The definition for a repository with a sync configuration.
  class RepositorySyncDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The branch specified for a repository sync definition.
    member branch : ::String, "Branch", required: true

    # **Required.**
    # The configuration file for a repository sync definition. This value
    # comes from creating or updating the `config-file` field of a
    # `sync-configuration`.
    member directory : ::String, "Directory", required: true

    # **Required.**
    # The parent resource specified for a repository sync definition.
    member parent : ::String, "Parent", required: true

    # **Required.**
    # The target resource specified for a repository sync definition. In
    # some cases, such as CFN_STACK_SYNC, the parent and target resource are
    # the same.
    member target : ::String, "Target", required: true

    define_shape_methods
  end

  # Information about a repository sync event.
  class RepositorySyncEvent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A description of a repository sync event.
    member event : ::String, "Event", required: true

    # **Required.**
    # The time that a repository sync event occurred.
    member time : ::Time, "Time", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The event type for a repository sync event.
    member type_ : ::String, "Type", required: true

    # The ID for a repository sync event.
    member external_id : ::String, "ExternalId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeConnections::RepositorySyncStatus, RepositorySyncStatus,
    {Failed, "FAILED", ""},
    {Initiated, "INITIATED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Queued, "QUEUED", ""},
  )

  struct ResourceAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Unable to create resource. Resource already exists.
  class ResourceAlreadyExistsException < ServiceError
    cbor_error ResourceAlreadyExistsExceptionPayload, message: message
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Resource not found. Verify the connection resource ARN and try again.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  # Information about a resource sync attempt.
  class ResourceSyncAttempt
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The events related to a resource sync attempt.
    member events : ::Array(AWS::CodeConnections::ResourceSyncEvent), "Events", required: true

    # **Required.**
    # The current state of the resource as defined in the resource's
    # `config-file` in the linked repository.
    member initial_revision : AWS::CodeConnections::Revision, "InitialRevision", required: true

    # **Required.**
    # The start time for a resource sync attempt.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status for a resource sync attempt. The follow are valid statuses:
    #
    # - SYNC-INITIATED - A resource sync attempt has been created and will
    #   begin soon.
    # - SYNCING - Syncing has started and work is being done to reconcile
    #   state.
    # - SYNCED - Syncing has completed successfully.
    # - SYNC_FAILED - A resource sync attempt has failed.
    member status : (AWS::CodeConnections::ResourceSyncStatus | ::String), "Status", converter: AWS::CodeConnections::Converters::ResourceSyncStatus, required: true

    # **Required.**
    # The desired state of the resource as defined in the resource's
    # `config-file` in the linked repository. Git sync attempts to update
    # the resource to this state.
    member target_revision : AWS::CodeConnections::Revision, "TargetRevision", required: true

    # **Required.**
    # The name of the Amazon Web Services resource that is attempted to be
    # synchronized.
    member target : ::String, "Target", required: true

    define_shape_methods
  end

  # Information about a resource sync event for the resource associated with
  # a sync configuration.
  class ResourceSyncEvent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The event for a resource sync event.
    member event : ::String, "Event", required: true

    # **Required.**
    # The time that a resource sync event occurred.
    member time : ::Time, "Time", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of resource sync event.
    member type_ : ::String, "Type", required: true

    # The ID for a resource sync event.
    member external_id : ::String, "ExternalId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeConnections::ResourceSyncStatus, ResourceSyncStatus,
    {Failed, "FAILED", ""},
    {Initiated, "INITIATED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
  )

  struct ResourceUnavailableExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Resource not found. Verify the ARN for the host resource and try again.
  class ResourceUnavailableException < ServiceError
    cbor_error ResourceUnavailableExceptionPayload, message: message
  end

  struct RetryLatestCommitFailedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Retrying the latest commit failed. Try again later.
  class RetryLatestCommitFailedException < ServiceError
    cbor_error RetryLatestCommitFailedExceptionPayload, message: message
  end

  # Information about the revision for a specific sync event, such as the
  # branch, owner ID, and name of the repository.
  class Revision
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The branch name for a specific revision.
    member branch : ::String, "Branch", required: true

    # **Required.**
    # The directory, if any, for a specific revision.
    member directory : ::String, "Directory", required: true

    # **Required.**
    # The owner ID for a specific revision, such as the GitHub owner ID for
    # a GitHub repository.
    member owner_id : ::String, "OwnerId", required: true

    # **Required.**
    # The repository name for a specific revision.
    member repository_name : ::String, "RepositoryName", required: true

    # **Required.**
    # The provider type for a revision, such as GitHub.
    member provider_type : (AWS::CodeConnections::ProviderType | ::String), "ProviderType", converter: AWS::CodeConnections::Converters::ProviderType, required: true

    # **Required.**
    # The SHA, such as the commit ID, for a specific revision.
    member sha : ::String, "Sha", required: true

    define_shape_methods
  end

  # Information about a blocker for a sync event.
  class SyncBlocker
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID for a specific sync blocker.
    member id : ::String, "Id", required: true

    # **Required.**
    # The sync blocker type.
    member type_ : (AWS::CodeConnections::BlockerType | ::String), "Type", converter: AWS::CodeConnections::Converters::BlockerType, required: true

    # **Required.**
    # The status for a specific sync blocker.
    member status : (AWS::CodeConnections::BlockerStatus | ::String), "Status", converter: AWS::CodeConnections::Converters::BlockerStatus, required: true

    # **Required.**
    # The provided reason for a specific sync blocker.
    member created_reason : ::String, "CreatedReason", required: true

    # **Required.**
    # The creation time for a specific sync blocker.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The contexts for a specific sync blocker.
    member contexts : ::Array(AWS::CodeConnections::SyncBlockerContext), "Contexts"

    # The resolved reason for a specific sync blocker.
    member resolved_reason : ::String, "ResolvedReason"

    # The time that a specific sync blocker was resolved.
    member resolved_at : ::Time, "ResolvedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The context for a specific sync blocker.
  class SyncBlockerContext
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The key provided for a context key-value pair for a specific sync
    # blocker.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value provided for a context key-value pair for a specific sync
    # blocker.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  struct SyncBlockerDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Unable to continue. The sync blocker does not exist.
  class SyncBlockerDoesNotExistException < ServiceError
    cbor_error SyncBlockerDoesNotExistExceptionPayload, message: message
  end

  # A summary for sync blockers.
  class SyncBlockerSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The resource name for sync blocker summary.
    member resource_name : ::String, "ResourceName", required: true

    # The parent resource name for a sync blocker summary.
    member parent_resource_name : ::String, "ParentResourceName"

    # The latest events for a sync blocker summary.
    member latest_blockers : ::Array(AWS::CodeConnections::SyncBlocker), "LatestBlockers"

    define_shape_methods
  end

  # Information, such as repository, branch, provider, and resource names
  # for a specific sync configuration.
  class SyncConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The branch associated with a specific sync configuration.
    member branch : ::String, "Branch", required: true

    # **Required.**
    # The owner ID for the repository associated with a specific sync
    # configuration, such as the owner ID in GitHub.
    member owner_id : ::String, "OwnerId", required: true

    # **Required.**
    # The connection provider type associated with a specific sync
    # configuration, such as GitHub.
    member provider_type : (AWS::CodeConnections::ProviderType | ::String), "ProviderType", converter: AWS::CodeConnections::Converters::ProviderType, required: true

    # **Required.**
    # The ID of the repository link associated with a specific sync
    # configuration.
    member repository_link_id : ::String, "RepositoryLinkId", required: true

    # **Required.**
    # The name of the repository associated with a specific sync
    # configuration.
    member repository_name : ::String, "RepositoryName", required: true

    # **Required.**
    # The name of the connection resource associated with a specific sync
    # configuration.
    member resource_name : ::String, "ResourceName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role associated with a
    # specific sync configuration.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The type of sync for a specific sync configuration.
    member sync_type : (AWS::CodeConnections::SyncConfigurationType | ::String), "SyncType", converter: AWS::CodeConnections::Converters::SyncConfigurationType, required: true

    # The file path to the configuration file associated with a specific
    # sync configuration. The path should point to an actual file in the
    # sync configurations linked repository.
    member config_file : ::String, "ConfigFile"

    # Whether to enable or disable publishing of deployment status to source
    # providers.
    member publish_deployment_status : (AWS::CodeConnections::PublishDeploymentStatus | ::String), "PublishDeploymentStatus", converter: AWS::CodeConnections::Converters::PublishDeploymentStatus

    # When to trigger Git sync to begin the stack update.
    member trigger_resource_update_on : (AWS::CodeConnections::TriggerResourceUpdateOn | ::String), "TriggerResourceUpdateOn", converter: AWS::CodeConnections::Converters::TriggerResourceUpdateOn

    # A toggle that specifies whether to enable or disable pull request
    # comments for the sync configuration to be created.
    member pull_request_comment : (AWS::CodeConnections::PullRequestComment | ::String), "PullRequestComment", converter: AWS::CodeConnections::Converters::PullRequestComment

    define_shape_methods
  end

  struct SyncConfigurationStillExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Unable to continue. The sync blocker still exists.
  class SyncConfigurationStillExistsException < ServiceError
    cbor_error SyncConfigurationStillExistsExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeConnections::SyncConfigurationType, SyncConfigurationType,
    {CfnStackSync, "CFN_STACK_SYNC", ""},
  )

  # A tag is a key-value pair that is used to manage the resource.
  #
  # This tag is available for use by Amazon Web Services services that
  # support tags.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The tag's key.
    member key : ::String, "Key", required: true

    # **Required.**
    # The tag's value.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to which you want to
    # add or update tags.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tags you want to modify or add to the resource.
    member tags : ::Array(AWS::CodeConnections::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeConnections::TriggerResourceUpdateOn, TriggerResourceUpdateOn,
    {AnyChange, "ANY_CHANGE", ""},
    {FileChange, "FILE_CHANGE", ""},
  )

  struct UnsupportedOperationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation is not supported. Check the connection status and try
  # again.
  class UnsupportedOperationException < ServiceError
    cbor_error UnsupportedOperationExceptionPayload, message: message
  end

  struct UnsupportedProviderTypeExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified provider type is not supported for connections.
  class UnsupportedProviderTypeException < ServiceError
    cbor_error UnsupportedProviderTypeExceptionPayload, message: message
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to remove tags from.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The list of keys for the tags to be removed from the resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateHostRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the host to be updated.
    member host_arn : ::String, "HostArn", required: true

    # The URL or endpoint of the host to be updated.
    member provider_endpoint : ::String, "ProviderEndpoint"

    # The VPC configuration of the host to be updated. A VPC must be
    # configured and the infrastructure to be represented by the host must
    # already be connected to the VPC.
    member vpc_configuration : AWS::CodeConnections::VpcConfiguration, "VpcConfiguration"

    define_shape_methods
  end

  class UpdateHostResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct UpdateOutOfSyncExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The update is out of sync. Try syncing again.
  class UpdateOutOfSyncException < ServiceError
    cbor_error UpdateOutOfSyncExceptionPayload, message: message
  end

  class UpdateRepositoryLinkRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the connection for the repository
    # link to be updated. The updated connection ARN must have the same
    # providerType (such as GitHub) as the original connection ARN for the
    # repo link.
    member connection_arn : ::String, "ConnectionArn"

    # The Amazon Resource Name (ARN) of the encryption key for the
    # repository link to be updated.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # **Required.**
    # The ID of the repository link to be updated.
    member repository_link_id : ::String, "RepositoryLinkId", required: true

    define_shape_methods
  end

  class UpdateRepositoryLinkResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Information about the repository link to be updated.
    member repository_link_info : AWS::CodeConnections::RepositoryLinkInfo, "RepositoryLinkInfo", required: true

    define_shape_methods
  end

  class UpdateSyncBlockerRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the sync blocker to be updated.
    member id : ::String, "Id", required: true

    # **Required.**
    # The sync type of the sync blocker to be updated.
    member sync_type : (AWS::CodeConnections::SyncConfigurationType | ::String), "SyncType", converter: AWS::CodeConnections::Converters::SyncConfigurationType, required: true

    # **Required.**
    # The name of the resource for the sync blocker to be updated.
    member resource_name : ::String, "ResourceName", required: true

    # **Required.**
    # The reason for resolving the sync blocker.
    member resolved_reason : ::String, "ResolvedReason", required: true

    define_shape_methods
  end

  class UpdateSyncBlockerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The resource name for the sync blocker.
    member resource_name : ::String, "ResourceName", required: true

    # **Required.**
    # Information about the sync blocker to be updated.
    member sync_blocker : AWS::CodeConnections::SyncBlocker, "SyncBlocker", required: true

    # The parent resource name for the sync blocker.
    member parent_resource_name : ::String, "ParentResourceName"

    define_shape_methods
  end

  class UpdateSyncConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The branch for the sync configuration to be updated.
    member branch : ::String, "Branch"

    # The configuration file for the sync configuration to be updated.
    member config_file : ::String, "ConfigFile"

    # The ID of the repository link for the sync configuration to be
    # updated.
    member repository_link_id : ::String, "RepositoryLinkId"

    # **Required.**
    # The name of the Amazon Web Services resource for the sync
    # configuration to be updated.
    member resource_name : ::String, "ResourceName", required: true

    # The ARN of the IAM role for the sync configuration to be updated.
    member role_arn : ::String, "RoleArn"

    # **Required.**
    # The sync type for the sync configuration to be updated.
    member sync_type : (AWS::CodeConnections::SyncConfigurationType | ::String), "SyncType", converter: AWS::CodeConnections::Converters::SyncConfigurationType, required: true

    # Whether to enable or disable publishing of deployment status to source
    # providers.
    member publish_deployment_status : (AWS::CodeConnections::PublishDeploymentStatus | ::String), "PublishDeploymentStatus", converter: AWS::CodeConnections::Converters::PublishDeploymentStatus

    # When to trigger Git sync to begin the stack update.
    member trigger_resource_update_on : (AWS::CodeConnections::TriggerResourceUpdateOn | ::String), "TriggerResourceUpdateOn", converter: AWS::CodeConnections::Converters::TriggerResourceUpdateOn

    # TA toggle that specifies whether to enable or disable pull request
    # comments for the sync configuration to be updated.
    member pull_request_comment : (AWS::CodeConnections::PullRequestComment | ::String), "PullRequestComment", converter: AWS::CodeConnections::Converters::PullRequestComment

    define_shape_methods
  end

  class UpdateSyncConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The information returned for the sync configuration to be updated.
    member sync_configuration : AWS::CodeConnections::SyncConfiguration, "SyncConfiguration", required: true

    define_shape_methods
  end

  # The VPC configuration provisioned for the host.
  class VpcConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the Amazon VPC connected to the infrastructure where your
    # provider type is installed.
    member vpc_id : ::String, "VpcId", required: true

    # **Required.**
    # The ID of the subnet or subnets associated with the Amazon VPC
    # connected to the infrastructure where your provider type is installed.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    # **Required.**
    # The ID of the security group or security groups associated with the
    # Amazon VPC connected to the infrastructure where your provider type is
    # installed.
    member security_group_ids : ::Array(::String), "SecurityGroupIds", required: true

    # The value of the Transport Layer Security (TLS) certificate associated
    # with the infrastructure where your provider type is installed.
    member tls_certificate : ::String, "TlsCertificate"

    define_shape_methods
  end
end
