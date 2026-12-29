require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Transfer
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("TransferService", "transfer", "1.1", config, sdk_id: "Transfer")
    end

    # Used by administrators to choose which groups in the directory should
    # have access to upload and download files over the enabled protocols
    # using Transfer Family. For example, a Microsoft Active Directory might
    # contain 50,000 users, but only a small fraction might need the ability
    # to transfer files to the server. An administrator can use
    # `CreateAccess` to limit the access to the correct set of users who
    # need this ability.
    json_operation create_access, "CreateAccess", ::AWS::Transfer::CreateAccessRequest, ::AWS::Transfer::CreateAccessResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceExistsException, ResourceNotFoundException, ServiceUnavailableException]

    # Allows you to delete the access specified in the `ServerID` and
    # `ExternalID` parameters.
    json_operation delete_access, "DeleteAccess", ::AWS::Transfer::DeleteAccessRequest, nil, return_type: Nil,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Deletes the host key that's specified in the `HostKeyId` parameter.
    json_operation delete_host_key, "DeleteHostKey", ::AWS::Transfer::DeleteHostKeyRequest, nil, return_type: Nil,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Deletes a user's Secure Shell (SSH) public key.
    json_operation delete_ssh_public_key, "DeleteSshPublicKey", ::AWS::Transfer::DeleteSshPublicKeyRequest, nil, return_type: Nil,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Describes the access that is assigned to the specific file transfer
    # protocol-enabled server, as identified by its `ServerId` property and
    # its `ExternalId`.
    #
    # The response from this call returns the properties of the access that
    # is associated with the `ServerId` value that was specified.
    json_operation describe_access, "DescribeAccess", ::AWS::Transfer::DescribeAccessRequest, ::AWS::Transfer::DescribeAccessResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # You can use `DescribeExecution` to check the details of the execution
    # of the specified workflow.
    #
    # **Note:**
    #
    # This API call only returns details for in-progress workflows.
    #
    # If you provide an ID for an execution that is not in progress, or if
    # the execution doesn't match the specified workflow ID, you receive a
    # `ResourceNotFound` exception.
    json_operation describe_execution, "DescribeExecution", ::AWS::Transfer::DescribeExecutionRequest, ::AWS::Transfer::DescribeExecutionResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns the details of the host key that's specified by the
    # `HostKeyId` and `ServerId`.
    json_operation describe_host_key, "DescribeHostKey", ::AWS::Transfer::DescribeHostKeyRequest, ::AWS::Transfer::DescribeHostKeyResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Describes the security policy that is attached to your server or SFTP
    # connector. The response contains a description of the security
    # policy's properties. For more information about security policies, see
    # [Working with security policies for
    # servers](https://docs.aws.amazon.com/transfer/latest/userguide/security-policies.html)
    # or [Working with security policies for SFTP
    # connectors](https://docs.aws.amazon.com/transfer/latest/userguide/security-policies-connectors.html).
    json_operation describe_security_policy, "DescribeSecurityPolicy", ::AWS::Transfer::DescribeSecurityPolicyRequest, ::AWS::Transfer::DescribeSecurityPolicyResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Adds a host key to the server that's specified by the `ServerId`
    # parameter.
    json_operation import_host_key, "ImportHostKey", ::AWS::Transfer::ImportHostKeyRequest, ::AWS::Transfer::ImportHostKeyResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceExistsException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Adds a Secure Shell (SSH) public key to a Transfer Family user
    # identified by a `UserName` value assigned to the specific file
    # transfer protocol-enabled server, identified by `ServerId`.
    #
    # The response returns the `UserName` value, the `ServerId` value, and
    # the name of the `SshPublicKeyId`.
    json_operation import_ssh_public_key, "ImportSshPublicKey", ::AWS::Transfer::ImportSshPublicKeyRequest, ::AWS::Transfer::ImportSshPublicKeyResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceExistsException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Lists the details for all the accesses you have on your server.
    json_operation list_accesses, "ListAccesses", ::AWS::Transfer::ListAccessesRequest, ::AWS::Transfer::ListAccessesResponse,
      errors: [InternalServiceError, InvalidNextTokenException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Lists all in-progress executions for the specified workflow.
    #
    # **Note:**
    #
    # If the specified workflow ID cannot be found, `ListExecutions` returns
    # a `ResourceNotFound` exception.
    json_operation list_executions, "ListExecutions", ::AWS::Transfer::ListExecutionsRequest, ::AWS::Transfer::ListExecutionsResponse,
      errors: [InternalServiceError, InvalidNextTokenException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns real-time updates and detailed information on the status of
    # each individual file being transferred in a specific file transfer
    # operation. You specify the file transfer by providing its
    # `ConnectorId` and its `TransferId`.
    #
    # **Note:**
    #
    # File transfer results are available up to 7 days after an operation
    # has been requested.
    json_operation list_file_transfer_results, "ListFileTransferResults", ::AWS::Transfer::ListFileTransferResultsRequest, ::AWS::Transfer::ListFileTransferResultsResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns a list of host keys for the server that's specified by the
    # `ServerId` parameter.
    json_operation list_host_keys, "ListHostKeys", ::AWS::Transfer::ListHostKeysRequest, ::AWS::Transfer::ListHostKeysResponse,
      errors: [InternalServiceError, InvalidNextTokenException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Lists the security policies that are attached to your servers and SFTP
    # connectors. For more information about security policies, see [Working
    # with security policies for
    # servers](https://docs.aws.amazon.com/transfer/latest/userguide/security-policies.html)
    # or [Working with security policies for SFTP
    # connectors](https://docs.aws.amazon.com/transfer/latest/userguide/security-policies-connectors.html).
    json_operation list_security_policies, "ListSecurityPolicies", ::AWS::Transfer::ListSecurityPoliciesRequest, ::AWS::Transfer::ListSecurityPoliciesResponse,
      errors: [InternalServiceError, InvalidNextTokenException, InvalidRequestException, ServiceUnavailableException]

    # Lists all of the tags associated with the Amazon Resource Name (ARN)
    # that you specify. The resource can be a user, server, or role.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Transfer::ListTagsForResourceRequest, ::AWS::Transfer::ListTagsForResourceResponse,
      errors: [InternalServiceError, InvalidNextTokenException, InvalidRequestException, ServiceUnavailableException]

    # Sends a callback for asynchronous custom steps.
    #
    # The `ExecutionId`, `WorkflowId`, and `Token` are passed to the target
    # resource during execution of a custom step of a workflow. You must
    # include those with their callback as well as providing a status.
    json_operation send_workflow_step_state, "SendWorkflowStepState", ::AWS::Transfer::SendWorkflowStepStateRequest, ::AWS::Transfer::SendWorkflowStepStateResponse,
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Retrieves a list of the contents of a directory from a remote SFTP
    # server. You specify the connector ID, the output path, and the remote
    # directory path. You can also specify the optional `MaxItems` value to
    # control the maximum number of items that are listed from the remote
    # directory. This API returns a list of all files and directories in the
    # remote directory (up to the maximum value), but does not return files
    # or folders in sub-directories. That is, it only returns a list of
    # files and directories one-level deep.
    #
    # After you receive the listing file, you can provide the files that you
    # want to transfer to the `RetrieveFilePaths` parameter of the
    # `StartFileTransfer` API call.
    #
    # The naming convention for the output file is
    # `connector-ID-listing-ID.json`. The output file contains the following
    # information:
    #
    # - `filePath`: the complete path of a remote file, relative to the
    #   directory of the listing request for your SFTP connector on the
    #   remote server.
    # - `modifiedTimestamp`: the last time the file was modified, in UTC
    #   time format. This field is optional. If the remote file attributes
    #   don't contain a timestamp, it is omitted from the file listing.
    # - `size`: the size of the file, in bytes. This field is optional. If
    #   the remote file attributes don't contain a file size, it is omitted
    #   from the file listing.
    # - `path`: the complete path of a remote directory, relative to the
    #   directory of the listing request for your SFTP connector on the
    #   remote server.
    # - `truncated`: a flag indicating whether the list output contains all
    #   of the items contained in the remote directory or not. If your
    #   `Truncated` output value is true, you can increase the value
    #   provided in the optional `max-items` input attribute to be able to
    #   list more items (up to the maximum allowed list size of 200,000
    #   items).
    json_operation start_directory_listing, "StartDirectoryListing", ::AWS::Transfer::StartDirectoryListingRequest, ::AWS::Transfer::StartDirectoryListingResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Begins a file transfer between local Amazon Web Services storage and a
    # remote AS2 or SFTP server.
    #
    # - For an AS2 connector, you specify the `ConnectorId` and one or more
    #   `SendFilePaths` to identify the files you want to transfer.
    # - For an SFTP connector, the file transfer can be either outbound or
    #   inbound. In both cases, you specify the `ConnectorId`. Depending on
    #   the direction of the transfer, you also specify the following items:
    #   If you are transferring file from a partner's SFTP server to Amazon
    #   Web Services storage, you specify one or more `RetrieveFilePaths` to
    #   identify the files you want to transfer, and a `LocalDirectoryPath`
    #   to specify the destination folder.
    # - If you are transferring file to a partner's SFTP server from Amazon
    #   Web Services storage, you specify one or more `SendFilePaths` to
    #   identify the files you want to transfer, and a `RemoteDirectoryPath`
    #   to specify the destination folder.
    json_operation start_file_transfer, "StartFileTransfer", ::AWS::Transfer::StartFileTransferRequest, ::AWS::Transfer::StartFileTransferResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Deletes a file or directory on the remote SFTP server.
    json_operation start_remote_delete, "StartRemoteDelete", ::AWS::Transfer::StartRemoteDeleteRequest, ::AWS::Transfer::StartRemoteDeleteResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Moves or renames a file or directory on the remote SFTP server.
    json_operation start_remote_move, "StartRemoteMove", ::AWS::Transfer::StartRemoteMoveRequest, ::AWS::Transfer::StartRemoteMoveResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Changes the state of a file transfer protocol-enabled server from
    # `OFFLINE` to `ONLINE`. It has no impact on a server that is already
    # `ONLINE`. An `ONLINE` server can accept and process file transfer
    # jobs.
    #
    # The state of `STARTING` indicates that the server is in an
    # intermediate state, either not fully able to respond, or not fully
    # online. The values of `START_FAILED` can indicate an error condition.
    #
    # No response is returned from this call.
    json_operation start_server, "StartServer", ::AWS::Transfer::StartServerRequest, nil, return_type: Nil,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Changes the state of a file transfer protocol-enabled server from
    # `ONLINE` to `OFFLINE`. An `OFFLINE` server cannot accept and process
    # file transfer jobs. Information tied to your server, such as server
    # and user properties, are not affected by stopping your server.
    #
    # **Note:**
    #
    # Stopping the server does not reduce or impact your file transfer
    # protocol endpoint billing; you must delete the server to stop being
    # billed.
    #
    # The state of `STOPPING` indicates that the server is in an
    # intermediate state, either not fully able to respond, or not fully
    # offline. The values of `STOP_FAILED` can indicate an error condition.
    #
    # No response is returned from this call.
    json_operation stop_server, "StopServer", ::AWS::Transfer::StopServerRequest, nil, return_type: Nil,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Attaches a key-value pair to a resource, as identified by its Amazon
    # Resource Name (ARN). Resources are users, servers, roles, and other
    # entities.
    #
    # There is no response returned from this call.
    json_operation tag_resource, "TagResource", ::AWS::Transfer::TagResourceRequest, nil, return_type: Nil,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Tests whether your SFTP connector is set up successfully. We highly
    # recommend that you call this operation to test your ability to
    # transfer files between local Amazon Web Services storage and a trading
    # partner's SFTP server.
    json_operation test_connection, "TestConnection", ::AWS::Transfer::TestConnectionRequest, ::AWS::Transfer::TestConnectionResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # If the `IdentityProviderType` of a file transfer protocol-enabled
    # server is `AWS_DIRECTORY_SERVICE` or `API_Gateway`, tests whether your
    # identity provider is set up successfully. We highly recommend that you
    # call this operation to test your authentication method as soon as you
    # create your server. By doing so, you can troubleshoot issues with the
    # identity provider integration to ensure that your users can
    # successfully use the service.
    #
    # The `ServerId` and `UserName` parameters are required. The
    # `ServerProtocol`, `SourceIp`, and `UserPassword` are all optional.
    #
    # Note the following:
    #
    # - You cannot use `TestIdentityProvider` if the `IdentityProviderType`
    #   of your server is `SERVICE_MANAGED`.
    # - `TestIdentityProvider` does not work with keys: it only accepts
    #   passwords.
    # - `TestIdentityProvider` can test the password operation for a custom
    #   Identity Provider that handles keys and passwords.
    # - If you provide any incorrect values for any parameters, the
    #   `Response` field is empty.
    # - If you provide a server ID for a server that uses service-managed
    #   users, you get an error: `An error occurred
    #   (InvalidRequestException) when calling the TestIdentityProvider
    #   operation: s-server-ID not configured for external auth`
    # - If you enter a Server ID for the `--server-id` parameter that does
    #   not identify an actual Transfer server, you receive the following
    #   error: `An error occurred (ResourceNotFoundException) when calling
    #   the TestIdentityProvider operation: Unknown server`. It is possible
    #   your sever is in a different region. You can specify a region by
    #   adding the following: `--region region-code`, such as `--region
    #   us-east-2` to specify a server in **US East (Ohio)**.
    json_operation test_identity_provider, "TestIdentityProvider", ::AWS::Transfer::TestIdentityProviderRequest, ::AWS::Transfer::TestIdentityProviderResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Detaches a key-value pair from a resource, as identified by its Amazon
    # Resource Name (ARN). Resources are users, servers, roles, and other
    # entities.
    #
    # No response is returned from this call.
    json_operation untag_resource, "UntagResource", ::AWS::Transfer::UntagResourceRequest, nil, return_type: Nil,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Allows you to update parameters for the access specified in the
    # `ServerID` and `ExternalID` parameters.
    json_operation update_access, "UpdateAccess", ::AWS::Transfer::UpdateAccessRequest, ::AWS::Transfer::UpdateAccessResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceExistsException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Updates the host key that's specified by the `ServerId` and
    # `HostKeyId` parameters. You can update the description of the host
    # key, change where the host key is stored by specifying the
    # `StorageType`, and specify the KMS key used to encrypt the host key
    # when it's stored in Secrets Manager.
    #
    # To change a host key's storage type from `SERVICE_MANAGED` to
    # `SECRETS_MANAGER`, you must have the `transfer:ExportHostKey`
    # permission. `transfer:ExportHostKey` is a permission-only action that
    # has no corresponding API operation.
    json_operation update_host_key, "UpdateHostKey", ::AWS::Transfer::UpdateHostKeyRequest, ::AWS::Transfer::UpdateHostKeyResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Creates an agreement. An agreement is a bilateral trading partner
    # agreement, or partnership, between an Transfer Family server and an
    # AS2 process. The agreement defines the file and message transfer
    # relationship between the server and the AS2 process. To define an
    # agreement, Transfer Family combines a server, local profile, partner
    # profile, certificate, and other attributes.
    #
    # The partner is identified with the `PartnerProfileId`, and the AS2
    # process is identified with the `LocalProfileId`.
    #
    # **Note:**
    #
    # Specify *either* `BaseDirectory` or `CustomDirectories`, but not both.
    # Specifying both causes the command to fail.
    json_operation create_agreement, "CreateAgreement", ::AWS::Transfer::CreateAgreementRequest, ::AWS::Transfer::CreateAgreementResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceExistsException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Describes the agreement that's identified by the `AgreementId`.
    json_operation describe_agreement, "DescribeAgreement", ::AWS::Transfer::DescribeAgreementRequest, ::AWS::Transfer::DescribeAgreementResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Updates some of the parameters for an existing agreement. Provide the
    # `AgreementId` and the `ServerId` for the agreement that you want to
    # update, along with the new values for the parameters to update.
    #
    # **Note:**
    #
    # Specify *either* `BaseDirectory` or `CustomDirectories`, but not both.
    # Specifying both causes the command to fail.
    #
    # If you update an agreement from using base directory to custom
    # directories, the base directory is no longer used. Similarly, if you
    # change from custom directories to a base directory, the custom
    # directories are no longer used.
    json_operation update_agreement, "UpdateAgreement", ::AWS::Transfer::UpdateAgreementRequest, ::AWS::Transfer::UpdateAgreementResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceExistsException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Delete the agreement that's specified in the provided `AgreementId`.
    json_operation delete_agreement, "DeleteAgreement", ::AWS::Transfer::DeleteAgreementRequest, nil, return_type: Nil,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns a list of the agreements for the server that's identified by
    # the `ServerId` that you supply. If you want to limit the results to a
    # certain number, supply a value for the `MaxResults` parameter. If you
    # ran the command previously and received a value for `NextToken`, you
    # can supply that value to continue listing agreements from where you
    # left off.
    json_operation list_agreements, "ListAgreements", ::AWS::Transfer::ListAgreementsRequest, ::AWS::Transfer::ListAgreementsResponse,
      errors: [InternalServiceError, InvalidNextTokenException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Imports the signing and encryption certificates that you need to
    # create local (AS2) profiles and partner profiles.
    #
    # You can import both the certificate and its chain in the `Certificate`
    # parameter.
    #
    # After importing a certificate, Transfer Family automatically creates a
    # Amazon CloudWatch metric called `DaysUntilExpiry` that tracks the
    # number of days until the certificate expires. The metric is based on
    # the `InactiveDate` parameter and is published daily in the
    # `AWS/Transfer` namespace.
    #
    # **Important:**
    #
    # It can take up to a full day after importing a certificate for
    # Transfer Family to emit the `DaysUntilExpiry` metric to your account.
    #
    # **Note:**
    #
    # If you use the `Certificate` parameter to upload both the certificate
    # and its chain, don't use the `CertificateChain` parameter.
    #
    # **CloudWatch monitoring**
    #
    # The `DaysUntilExpiry` metric includes the following specifications:
    #
    # - **Units:** Count (days)
    # - **Dimensions:** `CertificateId` (always present), `Description` (if
    #   provided during certificate import)
    # - **Statistics:** Minimum, Maximum, Average
    # - **Frequency:** Published daily
    json_operation import_certificate, "ImportCertificate", ::AWS::Transfer::ImportCertificateRequest, ::AWS::Transfer::ImportCertificateResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Describes the certificate that's identified by the `CertificateId`.
    #
    # **Note:**
    #
    # Transfer Family automatically publishes a Amazon CloudWatch metric
    # called `DaysUntilExpiry` for imported certificates. This metric tracks
    # the number of days until the certificate expires based on the
    # `InactiveDate`. The metric is available in the `AWS/Transfer`
    # namespace and includes the `CertificateId` as a dimension.
    json_operation describe_certificate, "DescribeCertificate", ::AWS::Transfer::DescribeCertificateRequest, ::AWS::Transfer::DescribeCertificateResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {response_contains_sensitive: true}

    # Updates the active and inactive dates for a certificate.
    json_operation update_certificate, "UpdateCertificate", ::AWS::Transfer::UpdateCertificateRequest, ::AWS::Transfer::UpdateCertificateResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Deletes the certificate that's specified in the `CertificateId`
    # parameter.
    json_operation delete_certificate, "DeleteCertificate", ::AWS::Transfer::DeleteCertificateRequest, nil, return_type: Nil,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns a list of the current certificates that have been imported
    # into Transfer Family. If you want to limit the results to a certain
    # number, supply a value for the `MaxResults` parameter. If you ran the
    # command previously and received a value for the `NextToken` parameter,
    # you can supply that value to continue listing certificates from where
    # you left off.
    json_operation list_certificates, "ListCertificates", ::AWS::Transfer::ListCertificatesRequest, ::AWS::Transfer::ListCertificatesResponse,
      errors: [InternalServiceError, InvalidNextTokenException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Creates the connector, which captures the parameters for a connection
    # for the AS2 or SFTP protocol. For AS2, the connector is required for
    # sending files to an externally hosted AS2 server. For SFTP, the
    # connector is required when sending files to an SFTP server or
    # receiving files from an SFTP server. For more details about
    # connectors, see [Configure AS2
    # connectors](https://docs.aws.amazon.com/transfer/latest/userguide/configure-as2-connector.html)
    # and [Create SFTP
    # connectors](https://docs.aws.amazon.com/transfer/latest/userguide/configure-sftp-connector.html).
    #
    # **Note:**
    #
    # You must specify exactly one configuration object: either for AS2
    # (`As2Config`) or SFTP (`SftpConfig`).
    json_operation create_connector, "CreateConnector", ::AWS::Transfer::CreateConnectorRequest, ::AWS::Transfer::CreateConnectorResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceExistsException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Describes the connector that's identified by the `ConnectorId.`
    json_operation describe_connector, "DescribeConnector", ::AWS::Transfer::DescribeConnectorRequest, ::AWS::Transfer::DescribeConnectorResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {response_contains_sensitive: true}

    # Updates some of the parameters for an existing connector. Provide the
    # `ConnectorId` for the connector that you want to update, along with
    # the new values for the parameters to update.
    json_operation update_connector, "UpdateConnector", ::AWS::Transfer::UpdateConnectorRequest, ::AWS::Transfer::UpdateConnectorResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceExistsException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Deletes the connector that's specified in the provided `ConnectorId`.
    json_operation delete_connector, "DeleteConnector", ::AWS::Transfer::DeleteConnectorRequest, nil, return_type: Nil,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Lists the connectors for the specified Region.
    json_operation list_connectors, "ListConnectors", ::AWS::Transfer::ListConnectorsRequest, ::AWS::Transfer::ListConnectorsResponse,
      errors: [InternalServiceError, InvalidNextTokenException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Creates the local or partner profile to use for AS2 transfers.
    json_operation create_profile, "CreateProfile", ::AWS::Transfer::CreateProfileRequest, ::AWS::Transfer::CreateProfileResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Returns the details of the profile that's specified by the
    # `ProfileId`.
    json_operation describe_profile, "DescribeProfile", ::AWS::Transfer::DescribeProfileRequest, ::AWS::Transfer::DescribeProfileResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Updates some of the parameters for an existing profile. Provide the
    # `ProfileId` for the profile that you want to update, along with the
    # new values for the parameters to update.
    json_operation update_profile, "UpdateProfile", ::AWS::Transfer::UpdateProfileRequest, ::AWS::Transfer::UpdateProfileResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Deletes the profile that's specified in the `ProfileId` parameter.
    json_operation delete_profile, "DeleteProfile", ::AWS::Transfer::DeleteProfileRequest, nil, return_type: Nil,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Returns a list of the profiles for your system. If you want to limit
    # the results to a certain number, supply a value for the `MaxResults`
    # parameter. If you ran the command previously and received a value for
    # `NextToken`, you can supply that value to continue listing profiles
    # from where you left off.
    json_operation list_profiles, "ListProfiles", ::AWS::Transfer::ListProfilesRequest, ::AWS::Transfer::ListProfilesResponse,
      errors: [InternalServiceError, InvalidNextTokenException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Instantiates an auto-scaling virtual server based on the selected file
    # transfer protocol in Amazon Web Services. When you make updates to
    # your file transfer protocol-enabled server or when you work with
    # users, use the service-generated `ServerId` property that is assigned
    # to the newly created server.
    json_operation create_server, "CreateServer", ::AWS::Transfer::CreateServerRequest, ::AWS::Transfer::CreateServerResponse,
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceExistsException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Describes a file transfer protocol-enabled server that you specify by
    # passing the `ServerId` parameter.
    #
    # The response contains a description of a server's properties. When you
    # set `EndpointType` to VPC, the response will contain the
    # `EndpointDetails`.
    json_operation describe_server, "DescribeServer", ::AWS::Transfer::DescribeServerRequest, ::AWS::Transfer::DescribeServerResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Updates the file transfer protocol-enabled server's properties after
    # that server has been created.
    #
    # The `UpdateServer` call returns the `ServerId` of the server you
    # updated.
    json_operation update_server, "UpdateServer", ::AWS::Transfer::UpdateServerRequest, ::AWS::Transfer::UpdateServerResponse,
      errors: [AccessDeniedException, ConflictException, InternalServiceError, InvalidRequestException, ResourceExistsException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Deletes the file transfer protocol-enabled server that you specify.
    #
    # No response returns from this operation.
    json_operation delete_server, "DeleteServer", ::AWS::Transfer::DeleteServerRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Lists the file transfer protocol-enabled servers that are associated
    # with your Amazon Web Services account.
    json_operation list_servers, "ListServers", ::AWS::Transfer::ListServersRequest, ::AWS::Transfer::ListServersResponse,
      errors: [InternalServiceError, InvalidNextTokenException, InvalidRequestException, ServiceUnavailableException]

    # Describes the user assigned to the specific file transfer
    # protocol-enabled server, as identified by its `ServerId` property.
    #
    # The response from this call returns the properties of the user
    # associated with the `ServerId` value that was specified.
    json_operation describe_user, "DescribeUser", ::AWS::Transfer::DescribeUserRequest, ::AWS::Transfer::DescribeUserResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Assigns new properties to a user. Parameters you pass modify any or
    # all of the following: the home directory, role, and policy for the
    # `UserName` and `ServerId` you specify.
    #
    # The response returns the `ServerId` and the `UserName` for the updated
    # user.
    #
    # In the console, you can select *Restricted* when you create or update
    # a user. This ensures that the user can't access anything outside of
    # their home directory. The programmatic way to configure this behavior
    # is to update the user. Set their `HomeDirectoryType` to `LOGICAL`, and
    # specify `HomeDirectoryMappings` with `Entry` as root (`/`) and
    # `Target` as their home directory.
    #
    # For example, if the user's home directory is `/test/admin-user`, the
    # following command updates the user so that their configuration in the
    # console shows the *Restricted* flag as selected.
    #
    # `aws transfer update-user --server-id --user-name admin-user
    # --home-directory-type LOGICAL --home-directory-mappings
    # "[{\"Entry\":\"/\", \"Target\":\"/test/admin-user\"}]"`
    json_operation update_user, "UpdateUser", ::AWS::Transfer::UpdateUserRequest, ::AWS::Transfer::UpdateUserResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Deletes the user belonging to a file transfer protocol-enabled server
    # you specify.
    #
    # No response returns from this operation.
    #
    # **Note:**
    #
    # When you delete a user from a server, the user's information is lost.
    json_operation delete_user, "DeleteUser", ::AWS::Transfer::DeleteUserRequest, nil, return_type: Nil,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Creates a user and associates them with an existing file transfer
    # protocol-enabled server. You can only create and associate users with
    # servers that have the `IdentityProviderType` set to `SERVICE_MANAGED`.
    # Using parameters for `CreateUser`, you can specify the user name, set
    # the home directory, store the user's public key, and assign the user's
    # Identity and Access Management (IAM) role. You can also optionally add
    # a session policy, and assign metadata with tags that can be used to
    # group and search for users.
    json_operation create_user, "CreateUser", ::AWS::Transfer::CreateUserRequest, ::AWS::Transfer::CreateUserResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceExistsException, ResourceNotFoundException, ServiceUnavailableException]

    # Lists the users for a file transfer protocol-enabled server that you
    # specify by passing the `ServerId` parameter.
    json_operation list_users, "ListUsers", ::AWS::Transfer::ListUsersRequest, ::AWS::Transfer::ListUsersResponse,
      errors: [InternalServiceError, InvalidNextTokenException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Describes the web app customization object that's identified by
    # `WebAppId`.
    json_operation describe_web_app_customization, "DescribeWebAppCustomization", ::AWS::Transfer::DescribeWebAppCustomizationRequest, ::AWS::Transfer::DescribeWebAppCustomizationResponse,
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Assigns new customization properties to a web app. You can modify the
    # icon file, logo file, and title.
    json_operation update_web_app_customization, "UpdateWebAppCustomization", ::AWS::Transfer::UpdateWebAppCustomizationRequest, ::AWS::Transfer::UpdateWebAppCustomizationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes the `WebAppCustomization` object that corresponds to the web
    # app ID specified.
    json_operation delete_web_app_customization, "DeleteWebAppCustomization", ::AWS::Transfer::DeleteWebAppCustomizationRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Creates a web app based on specified parameters, and returns the ID
    # for the new web app. You can configure the web app to be publicly
    # accessible or hosted within a VPC.
    #
    # For more information about using VPC endpoints with Transfer Family,
    # see [Create a Transfer Family web app in a
    # VPC](https://docs.aws.amazon.com/transfer/latest/userguide/create-webapp-in-vpc.html).
    json_operation create_web_app, "CreateWebApp", ::AWS::Transfer::CreateWebAppRequest, ::AWS::Transfer::CreateWebAppResponse,
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Describes the web app that's identified by `WebAppId`. The response
    # includes endpoint configuration details such as whether the web app is
    # publicly accessible or VPC hosted.
    #
    # For more information about using VPC endpoints with Transfer Family,
    # see [Create a Transfer Family web app in a
    # VPC](https://docs.aws.amazon.com/transfer/latest/userguide/create-webapp-in-vpc.html).
    json_operation describe_web_app, "DescribeWebApp", ::AWS::Transfer::DescribeWebAppRequest, ::AWS::Transfer::DescribeWebAppResponse,
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Assigns new properties to a web app. You can modify the access point,
    # identity provider details, endpoint configuration, and the web app
    # units.
    #
    # For more information about using VPC endpoints with Transfer Family,
    # see [Create a Transfer Family web app in a
    # VPC](https://docs.aws.amazon.com/transfer/latest/userguide/create-webapp-in-vpc.html).
    json_operation update_web_app, "UpdateWebApp", ::AWS::Transfer::UpdateWebAppRequest, ::AWS::Transfer::UpdateWebAppResponse,
      errors: [AccessDeniedException, ConflictException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes the specified web app.
    json_operation delete_web_app, "DeleteWebApp", ::AWS::Transfer::DeleteWebAppRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Lists all web apps associated with your Amazon Web Services account
    # for your current region. The response includes the endpoint type for
    # each web app, showing whether it is publicly accessible or VPC hosted.
    #
    # For more information about using VPC endpoints with Transfer Family,
    # see [Create a Transfer Family web app in a
    # VPC](https://docs.aws.amazon.com/transfer/latest/userguide/create-webapp-in-vpc.html).
    json_operation list_web_apps, "ListWebApps", ::AWS::Transfer::ListWebAppsRequest, ::AWS::Transfer::ListWebAppsResponse,
      errors: [InternalServiceError, InvalidNextTokenException, InvalidRequestException, ThrottlingException]

    # Allows you to create a workflow with specified steps and step details
    # the workflow invokes after file transfer completes. After creating a
    # workflow, you can associate the workflow created with any transfer
    # servers by specifying the `workflow-details` field in `CreateServer`
    # and `UpdateServer` operations.
    json_operation create_workflow, "CreateWorkflow", ::AWS::Transfer::CreateWorkflowRequest, ::AWS::Transfer::CreateWorkflowResponse,
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceExistsException, ServiceUnavailableException, ThrottlingException]

    # Describes the specified workflow.
    json_operation describe_workflow, "DescribeWorkflow", ::AWS::Transfer::DescribeWorkflowRequest, ::AWS::Transfer::DescribeWorkflowResponse,
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Deletes the specified workflow.
    json_operation delete_workflow, "DeleteWorkflow", ::AWS::Transfer::DeleteWorkflowRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, InternalServiceError, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException]

    # Lists all workflows associated with your Amazon Web Services account
    # for your current region.
    json_operation list_workflows, "ListWorkflows", ::AWS::Transfer::ListWorkflowsRequest, ::AWS::Transfer::ListWorkflowsResponse,
      errors: [InternalServiceError, InvalidNextTokenException, InvalidRequestException, ServiceUnavailableException]

    def list_accesses_pages(input : ListAccessesRequest) : ::Iterator(ListAccessesResponse)
      Paginators::ListAccesses.new(self, input)
    end

    define_kwargs_overload(:list_accesses_pages, ListAccessesRequest, ::Iterator(ListAccessesResponse))

    def list_accesses_each_item(input : ListAccessesRequest) : ::Iterator(ListedAccess)
      list_accesses_pages(input).flat_map do |page|
        page.accesses || ::Array(ListedAccess?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_accesses_each_item, ListAccessesRequest, ::Iterator(ListedAccess))

    def list_executions_pages(input : ListExecutionsRequest) : ::Iterator(ListExecutionsResponse)
      Paginators::ListExecutions.new(self, input)
    end

    define_kwargs_overload(:list_executions_pages, ListExecutionsRequest, ::Iterator(ListExecutionsResponse))

    def list_executions_each_item(input : ListExecutionsRequest) : ::Iterator(ListedExecution)
      list_executions_pages(input).flat_map do |page|
        page.executions || ::Array(ListedExecution?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_executions_each_item, ListExecutionsRequest, ::Iterator(ListedExecution))

    def list_file_transfer_results_pages(input : ListFileTransferResultsRequest) : ::Iterator(ListFileTransferResultsResponse)
      Paginators::ListFileTransferResults.new(self, input)
    end

    define_kwargs_overload(:list_file_transfer_results_pages, ListFileTransferResultsRequest, ::Iterator(ListFileTransferResultsResponse))

    def list_file_transfer_results_each_item(input : ListFileTransferResultsRequest) : ::Iterator(ConnectorFileTransferResult)
      list_file_transfer_results_pages(input).flat_map do |page|
        page.file_transfer_results || ::Array(ConnectorFileTransferResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_file_transfer_results_each_item, ListFileTransferResultsRequest, ::Iterator(ConnectorFileTransferResult))

    def list_security_policies_pages(input : ListSecurityPoliciesRequest) : ::Iterator(ListSecurityPoliciesResponse)
      Paginators::ListSecurityPolicies.new(self, input)
    end

    define_kwargs_overload(:list_security_policies_pages, ListSecurityPoliciesRequest, ::Iterator(ListSecurityPoliciesResponse))

    def list_security_policies_each_item(input : ListSecurityPoliciesRequest) : ::Iterator(::String)
      list_security_policies_pages(input).flat_map do |page|
        page.security_policy_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_security_policies_each_item, ListSecurityPoliciesRequest, ::Iterator(::String))

    def list_tags_for_resource_pages(input : ListTagsForResourceRequest) : ::Iterator(ListTagsForResourceResponse)
      Paginators::ListTagsForResource.new(self, input)
    end

    define_kwargs_overload(:list_tags_for_resource_pages, ListTagsForResourceRequest, ::Iterator(ListTagsForResourceResponse))

    def list_tags_for_resource_each_item(input : ListTagsForResourceRequest) : ::Iterator(Tag)
      list_tags_for_resource_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_for_resource_each_item, ListTagsForResourceRequest, ::Iterator(Tag))

    def list_agreements_pages(input : ListAgreementsRequest) : ::Iterator(ListAgreementsResponse)
      Paginators::ListAgreements.new(self, input)
    end

    define_kwargs_overload(:list_agreements_pages, ListAgreementsRequest, ::Iterator(ListAgreementsResponse))

    def list_agreements_each_item(input : ListAgreementsRequest) : ::Iterator(ListedAgreement)
      list_agreements_pages(input).flat_map do |page|
        page.agreements || ::Array(ListedAgreement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agreements_each_item, ListAgreementsRequest, ::Iterator(ListedAgreement))

    def list_certificates_pages(input : ListCertificatesRequest) : ::Iterator(ListCertificatesResponse)
      Paginators::ListCertificates.new(self, input)
    end

    define_kwargs_overload(:list_certificates_pages, ListCertificatesRequest, ::Iterator(ListCertificatesResponse))

    def list_certificates_each_item(input : ListCertificatesRequest) : ::Iterator(ListedCertificate)
      list_certificates_pages(input).flat_map do |page|
        page.certificates || ::Array(ListedCertificate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_certificates_each_item, ListCertificatesRequest, ::Iterator(ListedCertificate))

    def list_connectors_pages(input : ListConnectorsRequest) : ::Iterator(ListConnectorsResponse)
      Paginators::ListConnectors.new(self, input)
    end

    define_kwargs_overload(:list_connectors_pages, ListConnectorsRequest, ::Iterator(ListConnectorsResponse))

    def list_connectors_each_item(input : ListConnectorsRequest) : ::Iterator(ListedConnector)
      list_connectors_pages(input).flat_map do |page|
        page.connectors || ::Array(ListedConnector?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connectors_each_item, ListConnectorsRequest, ::Iterator(ListedConnector))

    def list_profiles_pages(input : ListProfilesRequest) : ::Iterator(ListProfilesResponse)
      Paginators::ListProfiles.new(self, input)
    end

    define_kwargs_overload(:list_profiles_pages, ListProfilesRequest, ::Iterator(ListProfilesResponse))

    def list_profiles_each_item(input : ListProfilesRequest) : ::Iterator(ListedProfile)
      list_profiles_pages(input).flat_map do |page|
        page.profiles || ::Array(ListedProfile?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_profiles_each_item, ListProfilesRequest, ::Iterator(ListedProfile))

    def list_servers_pages(input : ListServersRequest) : ::Iterator(ListServersResponse)
      Paginators::ListServers.new(self, input)
    end

    define_kwargs_overload(:list_servers_pages, ListServersRequest, ::Iterator(ListServersResponse))

    def list_servers_each_item(input : ListServersRequest) : ::Iterator(ListedServer)
      list_servers_pages(input).flat_map do |page|
        page.servers || ::Array(ListedServer?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_servers_each_item, ListServersRequest, ::Iterator(ListedServer))

    def list_users_pages(input : ListUsersRequest) : ::Iterator(ListUsersResponse)
      Paginators::ListUsers.new(self, input)
    end

    define_kwargs_overload(:list_users_pages, ListUsersRequest, ::Iterator(ListUsersResponse))

    def list_users_each_item(input : ListUsersRequest) : ::Iterator(ListedUser)
      list_users_pages(input).flat_map do |page|
        page.users || ::Array(ListedUser?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_users_each_item, ListUsersRequest, ::Iterator(ListedUser))

    def list_web_apps_pages(input : ListWebAppsRequest) : ::Iterator(ListWebAppsResponse)
      Paginators::ListWebApps.new(self, input)
    end

    define_kwargs_overload(:list_web_apps_pages, ListWebAppsRequest, ::Iterator(ListWebAppsResponse))

    def list_web_apps_each_item(input : ListWebAppsRequest) : ::Iterator(ListedWebApp)
      list_web_apps_pages(input).flat_map do |page|
        page.web_apps || ::Array(ListedWebApp?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_web_apps_each_item, ListWebAppsRequest, ::Iterator(ListedWebApp))

    def list_workflows_pages(input : ListWorkflowsRequest) : ::Iterator(ListWorkflowsResponse)
      Paginators::ListWorkflows.new(self, input)
    end

    define_kwargs_overload(:list_workflows_pages, ListWorkflowsRequest, ::Iterator(ListWorkflowsResponse))

    def list_workflows_each_item(input : ListWorkflowsRequest) : ::Iterator(ListedWorkflow)
      list_workflows_pages(input).flat_map do |page|
        page.workflows || ::Array(ListedWorkflow?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflows_each_item, ListWorkflowsRequest, ::Iterator(ListedWorkflow))

    def wait_until_server_offline(input : DescribeServerRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeServerResponse
      AWS::Waiters.poll(
        waiter_name: "ServerOffline",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 3600.seconds,
      ) do
        __output : DescribeServerResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_server(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.server).try(&.state).try { |__v| __v.to_s == "OFFLINE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.server).try(&.state).try { |__v| __v.to_s == "STOP_FAILED" }))))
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
      end.as(DescribeServerResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_server_offline, DescribeServerRequest, DescribeServerResponse)

    def wait_until_server_online(input : DescribeServerRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeServerResponse
      AWS::Waiters.poll(
        waiter_name: "ServerOnline",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 3600.seconds,
      ) do
        __output : DescribeServerResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_server(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.server).try(&.state).try { |__v| __v.to_s == "ONLINE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.server).try(&.state).try { |__v| __v.to_s == "START_FAILED" }))))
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
      end.as(DescribeServerResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_server_online, DescribeServerRequest, DescribeServerResponse)
    OPERATIONS = {
      {name: :create_access, input: CreateAccessRequest, output: CreateAccessResponse, kind: :request},
      {name: :delete_access, input: DeleteAccessRequest, output: Nil, kind: :request},
      {name: :delete_host_key, input: DeleteHostKeyRequest, output: Nil, kind: :request},
      {name: :delete_ssh_public_key, input: DeleteSshPublicKeyRequest, output: Nil, kind: :request},
      {name: :describe_access, input: DescribeAccessRequest, output: DescribeAccessResponse, kind: :request},
      {name: :describe_execution, input: DescribeExecutionRequest, output: DescribeExecutionResponse, kind: :request},
      {name: :describe_host_key, input: DescribeHostKeyRequest, output: DescribeHostKeyResponse, kind: :request},
      {name: :describe_security_policy, input: DescribeSecurityPolicyRequest, output: DescribeSecurityPolicyResponse, kind: :request},
      {name: :import_host_key, input: ImportHostKeyRequest, output: ImportHostKeyResponse, kind: :request},
      {name: :import_ssh_public_key, input: ImportSshPublicKeyRequest, output: ImportSshPublicKeyResponse, kind: :request},
      {name: :list_accesses, input: ListAccessesRequest, output: ListAccessesResponse, kind: :request},
      {name: :list_executions, input: ListExecutionsRequest, output: ListExecutionsResponse, kind: :request},
      {name: :list_file_transfer_results, input: ListFileTransferResultsRequest, output: ListFileTransferResultsResponse, kind: :request},
      {name: :list_host_keys, input: ListHostKeysRequest, output: ListHostKeysResponse, kind: :request},
      {name: :list_security_policies, input: ListSecurityPoliciesRequest, output: ListSecurityPoliciesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :send_workflow_step_state, input: SendWorkflowStepStateRequest, output: SendWorkflowStepStateResponse, kind: :request},
      {name: :start_directory_listing, input: StartDirectoryListingRequest, output: StartDirectoryListingResponse, kind: :request},
      {name: :start_file_transfer, input: StartFileTransferRequest, output: StartFileTransferResponse, kind: :request},
      {name: :start_remote_delete, input: StartRemoteDeleteRequest, output: StartRemoteDeleteResponse, kind: :request},
      {name: :start_remote_move, input: StartRemoteMoveRequest, output: StartRemoteMoveResponse, kind: :request},
      {name: :start_server, input: StartServerRequest, output: Nil, kind: :request},
      {name: :stop_server, input: StopServerRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :test_connection, input: TestConnectionRequest, output: TestConnectionResponse, kind: :request},
      {name: :test_identity_provider, input: TestIdentityProviderRequest, output: TestIdentityProviderResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_access, input: UpdateAccessRequest, output: UpdateAccessResponse, kind: :request},
      {name: :update_host_key, input: UpdateHostKeyRequest, output: UpdateHostKeyResponse, kind: :request},
      {name: :create_agreement, input: CreateAgreementRequest, output: CreateAgreementResponse, kind: :request},
      {name: :describe_agreement, input: DescribeAgreementRequest, output: DescribeAgreementResponse, kind: :request},
      {name: :update_agreement, input: UpdateAgreementRequest, output: UpdateAgreementResponse, kind: :request},
      {name: :delete_agreement, input: DeleteAgreementRequest, output: Nil, kind: :request},
      {name: :list_agreements, input: ListAgreementsRequest, output: ListAgreementsResponse, kind: :request},
      {name: :import_certificate, input: ImportCertificateRequest, output: ImportCertificateResponse, kind: :request},
      {name: :describe_certificate, input: DescribeCertificateRequest, output: DescribeCertificateResponse, kind: :request},
      {name: :update_certificate, input: UpdateCertificateRequest, output: UpdateCertificateResponse, kind: :request},
      {name: :delete_certificate, input: DeleteCertificateRequest, output: Nil, kind: :request},
      {name: :list_certificates, input: ListCertificatesRequest, output: ListCertificatesResponse, kind: :request},
      {name: :create_connector, input: CreateConnectorRequest, output: CreateConnectorResponse, kind: :request},
      {name: :describe_connector, input: DescribeConnectorRequest, output: DescribeConnectorResponse, kind: :request},
      {name: :update_connector, input: UpdateConnectorRequest, output: UpdateConnectorResponse, kind: :request},
      {name: :delete_connector, input: DeleteConnectorRequest, output: Nil, kind: :request},
      {name: :list_connectors, input: ListConnectorsRequest, output: ListConnectorsResponse, kind: :request},
      {name: :create_profile, input: CreateProfileRequest, output: CreateProfileResponse, kind: :request},
      {name: :describe_profile, input: DescribeProfileRequest, output: DescribeProfileResponse, kind: :request},
      {name: :update_profile, input: UpdateProfileRequest, output: UpdateProfileResponse, kind: :request},
      {name: :delete_profile, input: DeleteProfileRequest, output: Nil, kind: :request},
      {name: :list_profiles, input: ListProfilesRequest, output: ListProfilesResponse, kind: :request},
      {name: :create_server, input: CreateServerRequest, output: CreateServerResponse, kind: :request},
      {name: :describe_server, input: DescribeServerRequest, output: DescribeServerResponse, kind: :request},
      {name: :update_server, input: UpdateServerRequest, output: UpdateServerResponse, kind: :request},
      {name: :delete_server, input: DeleteServerRequest, output: Nil, kind: :request},
      {name: :list_servers, input: ListServersRequest, output: ListServersResponse, kind: :request},
      {name: :describe_user, input: DescribeUserRequest, output: DescribeUserResponse, kind: :request},
      {name: :update_user, input: UpdateUserRequest, output: UpdateUserResponse, kind: :request},
      {name: :delete_user, input: DeleteUserRequest, output: Nil, kind: :request},
      {name: :create_user, input: CreateUserRequest, output: CreateUserResponse, kind: :request},
      {name: :list_users, input: ListUsersRequest, output: ListUsersResponse, kind: :request},
      {name: :describe_web_app_customization, input: DescribeWebAppCustomizationRequest, output: DescribeWebAppCustomizationResponse, kind: :request},
      {name: :update_web_app_customization, input: UpdateWebAppCustomizationRequest, output: UpdateWebAppCustomizationResponse, kind: :request},
      {name: :delete_web_app_customization, input: DeleteWebAppCustomizationRequest, output: Nil, kind: :request},
      {name: :create_web_app, input: CreateWebAppRequest, output: CreateWebAppResponse, kind: :request},
      {name: :describe_web_app, input: DescribeWebAppRequest, output: DescribeWebAppResponse, kind: :request},
      {name: :update_web_app, input: UpdateWebAppRequest, output: UpdateWebAppResponse, kind: :request},
      {name: :delete_web_app, input: DeleteWebAppRequest, output: Nil, kind: :request},
      {name: :list_web_apps, input: ListWebAppsRequest, output: ListWebAppsResponse, kind: :request},
      {name: :create_workflow, input: CreateWorkflowRequest, output: CreateWorkflowResponse, kind: :request},
      {name: :describe_workflow, input: DescribeWorkflowRequest, output: DescribeWorkflowResponse, kind: :request},
      {name: :delete_workflow, input: DeleteWorkflowRequest, output: Nil, kind: :request},
      {name: :list_workflows, input: ListWorkflowsRequest, output: ListWorkflowsResponse, kind: :request},
    }
  end
end
