require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::WorkSpaces
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("WorkspacesService", "workspaces", config, sdk_id: "WorkSpaces")
    end

    # Accepts the account link invitation.
    #
    # **Important:**
    #
    # There's currently no unlinking capability after you accept the account
    # linking invitation.
    cbor_operation accept_account_link_invitation, "AcceptAccountLinkInvitation", ::AWS::WorkSpaces::AcceptAccountLinkInvitationRequest, ::AWS::WorkSpaces::AcceptAccountLinkInvitationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Adds models from the supported model catalog to your account's model
    # list. The operation ignores models that are already on the list. You
    # can specify up to 25 models in a request. If a model isn't in the
    # supported model catalog, the operation returns an error. If the
    # request would exceed the maximum number of models on your account's
    # model list, the operation returns `ServiceQuotaExceededException`.
    cbor_operation associate_account_models, "AssociateAccountModels", ::AWS::WorkSpaces::AssociateAccountModelsRequest, ::AWS::WorkSpaces::AssociateAccountModelsResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Associates an agent-enforced policy with the specified WorkSpace,
    # replacing its current agent-enforced policy. If the WorkSpace can't
    # apply the policy, the policy stays associated and the operation
    # returns `PolicyApplyFailedException`. If the WorkSpace is in a state
    # that doesn't allow the change, the policy is being deleted, or another
    # request changed the WorkSpace's agent-enforced policy at the same
    # time, the operation returns `ConflictException`.
    cbor_operation associate_agent_enforced_policy, "AssociateAgentEnforcedPolicy", ::AWS::WorkSpaces::AssociateAgentEnforcedPolicyRequest, ::AWS::WorkSpaces::AssociateAgentEnforcedPolicyResponse,
      errors: [AccessDeniedException, ConflictException, PolicyApplyFailedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates the specified connection alias with the specified directory
    # to enable cross-Region redirection. For more information, see
    # [Cross-Region Redirection for Amazon
    # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html).
    #
    # **Note:**
    #
    # Before performing this operation, call
    # [DescribeConnectionAliases](https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeConnectionAliases.html)
    # to make sure that the current state of the connection alias is
    # `CREATED`.
    cbor_operation associate_connection_alias, "AssociateConnectionAlias", ::AWS::WorkSpaces::AssociateConnectionAliasRequest, ::AWS::WorkSpaces::AssociateConnectionAliasResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, OperationNotSupportedException, ResourceAssociatedException, ResourceNotFoundException]

    # Associates the specified IP access control group with the specified
    # directory.
    cbor_operation associate_ip_groups, "AssociateIpGroups", ::AWS::WorkSpaces::AssociateIpGroupsRequest, ::AWS::WorkSpaces::AssociateIpGroupsResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, OperationNotSupportedException, ResourceLimitExceededException, ResourceNotFoundException]

    # Associates agentic connectors with the specified WorkSpace. The
    # operation ignores connectors that are already associated with the
    # WorkSpace. The connectors must be activated for your account. To
    # activate a connector, call `UpdateAgenticConnectorActivationStatus`. A
    # WorkSpace can have up to 25 connectors. If the request would exceed
    # this limit, the operation returns `ServiceQuotaExceededException`.
    cbor_operation associate_workspace_agentic_connectors, "AssociateWorkspaceAgenticConnectors", ::AWS::WorkSpaces::AssociateWorkspaceAgenticConnectorsRequest, ::AWS::WorkSpaces::AssociateWorkspaceAgenticConnectorsResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Associates agentic contexts with the specified WorkSpace. The
    # operation ignores contexts that are already associated with the
    # WorkSpace. A WorkSpace can have up to 50 contexts. If the request
    # would exceed this limit, the operation returns
    # `ServiceQuotaExceededException`.
    cbor_operation associate_workspace_agentic_contexts, "AssociateWorkspaceAgenticContexts", ::AWS::WorkSpaces::AssociateWorkspaceAgenticContextsRequest, ::AWS::WorkSpaces::AssociateWorkspaceAgenticContextsResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Associates the specified application to the specified WorkSpace.
    cbor_operation associate_workspace_application, "AssociateWorkspaceApplication", ::AWS::WorkSpaces::AssociateWorkspaceApplicationRequest, ::AWS::WorkSpaces::AssociateWorkspaceApplicationResponse,
      errors: [AccessDeniedException, ApplicationNotSupportedException, ComputeNotCompatibleException, IncompatibleApplicationsException, InvalidParameterValuesException, OperatingSystemNotCompatibleException, OperationNotSupportedException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException]

    # Associates a WorkSpace-enforced policy with the specified WorkSpace,
    # replacing its current WorkSpace-enforced policy. If the WorkSpace
    # can't apply the policy, the policy stays associated and the operation
    # returns `PolicyApplyFailedException`. If the WorkSpace is in a state
    # that doesn't allow the change, the policy is being deleted, or another
    # request changed the WorkSpace's WorkSpace-enforced policy at the same
    # time, the operation returns `ConflictException`.
    cbor_operation associate_workspace_enforced_policy, "AssociateWorkspaceEnforcedPolicy", ::AWS::WorkSpaces::AssociateWorkspaceEnforcedPolicyRequest, ::AWS::WorkSpaces::AssociateWorkspaceEnforcedPolicyResponse,
      errors: [AccessDeniedException, ConflictException, PolicyApplyFailedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates models with the specified WorkSpace. The models must be on
    # your account's model list. The operation ignores models that are
    # already associated with the WorkSpace. A WorkSpace can have up to 25
    # models. If the request would exceed this limit, the operation returns
    # `ServiceQuotaExceededException`.
    cbor_operation associate_workspace_models, "AssociateWorkspaceModels", ::AWS::WorkSpaces::AssociateWorkspaceModelsRequest, ::AWS::WorkSpaces::AssociateWorkspaceModelsResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Adds one or more rules to the specified IP access control group.
    #
    # This action gives users permission to access their WorkSpaces from the
    # CIDR address ranges specified in the rules.
    cbor_operation authorize_ip_rules, "AuthorizeIpRules", ::AWS::WorkSpaces::AuthorizeIpRulesRequest, ::AWS::WorkSpaces::AuthorizeIpRulesResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, ResourceLimitExceededException, ResourceNotFoundException]

    # Describes the specified agent-enforced policies.
    cbor_operation batch_get_agent_enforced_policy, "BatchGetAgentEnforcedPolicy", ::AWS::WorkSpaces::BatchGetAgentEnforcedPolicyRequest, ::AWS::WorkSpaces::BatchGetAgentEnforcedPolicyResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Describes the specified agentic connectors.
    cbor_operation batch_get_agentic_connector, "BatchGetAgenticConnector", ::AWS::WorkSpaces::BatchGetAgenticConnectorRequest, ::AWS::WorkSpaces::BatchGetAgenticConnectorResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Describes the specified agentic contexts, without their bodies. To get
    # the body of a context, call `GetAgenticContext`. If you don't have
    # permission to describe any one of the specified contexts, the
    # operation returns `AccessDeniedException` and no results.
    cbor_operation batch_get_agentic_context_metadata, "BatchGetAgenticContextMetadata", ::AWS::WorkSpaces::BatchGetAgenticContextMetadataRequest, ::AWS::WorkSpaces::BatchGetAgenticContextMetadataResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Describes the specified agentic persona configurations. If you don't
    # have permission to describe any one of the specified persona
    # configurations, the operation returns `AccessDeniedException` and no
    # results.
    cbor_operation batch_get_agentic_persona_configuration, "BatchGetAgenticPersonaConfiguration", ::AWS::WorkSpaces::BatchGetAgenticPersonaConfigurationRequest, ::AWS::WorkSpaces::BatchGetAgenticPersonaConfigurationResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Describes the specified agent runtimes.
    cbor_operation batch_get_agent_runtime, "BatchGetAgentRuntime", ::AWS::WorkSpaces::BatchGetAgentRuntimeRequest, ::AWS::WorkSpaces::BatchGetAgentRuntimeResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Describes the specified models from the supported model catalog.
    cbor_operation batch_get_model, "BatchGetModel", ::AWS::WorkSpaces::BatchGetModelRequest, ::AWS::WorkSpaces::BatchGetModelResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Describes the specified WorkSpace-enforced policies.
    cbor_operation batch_get_workspace_enforced_policy, "BatchGetWorkspaceEnforcedPolicy", ::AWS::WorkSpaces::BatchGetWorkspaceEnforcedPolicyRequest, ::AWS::WorkSpaces::BatchGetWorkspaceEnforcedPolicyResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Copies the specified image from the specified Region to the current
    # Region. For more information about copying images, see [Copy a Custom
    # WorkSpaces
    # Image](https://docs.aws.amazon.com/workspaces/latest/adminguide/copy-custom-image.html).
    #
    # In the China (Ningxia) Region, you can copy images only within the
    # same Region.
    #
    # In Amazon Web Services GovCloud (US), to copy images to and from other
    # Regions, contact Amazon Web Services Support.
    #
    # **Important:**
    #
    # Before copying a shared image, be sure to verify that it has been
    # shared from the correct Amazon Web Services account. To determine if
    # an image has been shared and to see the ID of the Amazon Web Services
    # account that owns an image, use the
    # [DescribeWorkSpaceImages](https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeWorkspaceImages.html)
    # and
    # [DescribeWorkspaceImagePermissions](https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeWorkspaceImagePermissions.html)
    # API operations.
    cbor_operation copy_workspace_image, "CopyWorkspaceImage", ::AWS::WorkSpaces::CopyWorkspaceImageRequest, ::AWS::WorkSpaces::CopyWorkspaceImageResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceAlreadyExistsException, ResourceLimitExceededException, ResourceNotFoundException, ResourceUnavailableException]

    # Creates the account link invitation.
    cbor_operation create_account_link_invitation, "CreateAccountLinkInvitation", ::AWS::WorkSpaces::CreateAccountLinkInvitationRequest, ::AWS::WorkSpaces::CreateAccountLinkInvitationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ValidationException]

    # Creates an agent-enforced policy, which the agent on the WorkSpace
    # applies. The name must be unique among the agent-enforced policies in
    # your account. If it isn't, the operation returns `ConflictException`,
    # and its `ResourceId` identifies the existing policy. If your account
    # would exceed its maximum number of agent-enforced policies, the
    # operation returns `ServiceQuotaExceededException`.
    cbor_operation create_agent_enforced_policy, "CreateAgentEnforcedPolicy", ::AWS::WorkSpaces::CreateAgentEnforcedPolicyRequest, ::AWS::WorkSpaces::CreateAgentEnforcedPolicyResponse,
      errors: [AccessDeniedException, ConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates an agentic context, which is Markdown content that the service
    # writes to a file on the WorkSpace for the agent to use. The name must
    # be unique among the contexts in your account. If it isn't, the
    # operation returns `ConflictException`, and its `ResourceId` identifies
    # the existing context. If the tags would exceed the limit of 50 tags
    # per resource, the operation returns `ServiceQuotaExceededException`.
    cbor_operation create_agentic_context, "CreateAgenticContext", ::AWS::WorkSpaces::CreateAgenticContextRequest, ::AWS::WorkSpaces::CreateAgenticContextResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates an Amazon WorkSpaces agentic persona configuration with the
    # specified models, connectors, contexts, and enforced policies. The
    # name must be unique among the persona configurations in your account.
    #
    # If the name is in use, the operation returns `ConflictException`, and
    # its `ResourceId` identifies the existing persona configuration. If you
    # exceed the persona or tag limit, it returns
    # `ServiceQuotaExceededException`.
    cbor_operation create_agentic_persona_configuration, "CreateAgenticPersonaConfiguration", ::AWS::WorkSpaces::CreateAgenticPersonaConfigurationRequest, ::AWS::WorkSpaces::CreateAgenticPersonaConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a client-add-in for Connect Customer within a directory. You
    # can create only one Connect Customer client add-in within a directory.
    #
    # This client add-in allows WorkSpaces users to seamlessly connect to
    # Connect Customer.
    cbor_operation create_connect_client_add_in, "CreateConnectClientAddIn", ::AWS::WorkSpaces::CreateConnectClientAddInRequest, ::AWS::WorkSpaces::CreateConnectClientAddInResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, ResourceAlreadyExistsException, ResourceCreationFailedException, ResourceNotFoundException]

    # Creates the specified connection alias for use with cross-Region
    # redirection. For more information, see [Cross-Region Redirection for
    # Amazon
    # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html).
    cbor_operation create_connection_alias, "CreateConnectionAlias", ::AWS::WorkSpaces::CreateConnectionAliasRequest, ::AWS::WorkSpaces::CreateConnectionAliasResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, OperationNotSupportedException, ResourceAlreadyExistsException, ResourceLimitExceededException]

    # Creates an IP access control group.
    #
    # An IP access control group provides you with the ability to control
    # the IP addresses from which users are allowed to access their
    # WorkSpaces. To specify the CIDR address ranges, add rules to your IP
    # access control group and then associate the group with your directory.
    # You can add rules when you create the group or at any time using
    # AuthorizeIpRules.
    #
    # There is a default IP access control group associated with your
    # directory. If you don't associate an IP access control group with your
    # directory, the default group is used. The default group includes a
    # default rule that allows users to access their WorkSpaces from
    # anywhere. You cannot modify the default IP access control group for
    # your directory.
    cbor_operation create_ip_group, "CreateIpGroup", ::AWS::WorkSpaces::CreateIpGroupRequest, ::AWS::WorkSpaces::CreateIpGroupResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, ResourceAlreadyExistsException, ResourceCreationFailedException, ResourceLimitExceededException]

    # Creates a standby WorkSpace in a secondary Region.
    cbor_operation create_standby_workspaces, "CreateStandbyWorkspaces", ::AWS::WorkSpaces::CreateStandbyWorkspacesRequest, ::AWS::WorkSpaces::CreateStandbyWorkspacesResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceLimitExceededException, ResourceNotFoundException]

    # Creates the specified tags for the specified WorkSpaces resource.
    cbor_operation create_tags, "CreateTags", ::AWS::WorkSpaces::CreateTagsRequest, ::AWS::WorkSpaces::CreateTagsResponse,
      errors: [InvalidParameterValuesException, ResourceLimitExceededException, ResourceNotFoundException]

    # Creates a new updated WorkSpace image based on the specified source
    # image. The new updated WorkSpace image has the latest drivers and
    # other updates required by the Amazon WorkSpaces components.
    #
    # To determine which WorkSpace images need to be updated with the latest
    # Amazon WorkSpaces requirements, use
    # [DescribeWorkspaceImages](https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeWorkspaceImages.html).
    #
    # **Note:**
    #
    # - Only Windows 10, Windows Server 2016, and Windows Server 2019
    #   WorkSpace images can be programmatically updated at this time.
    # - Microsoft Windows updates and other application updates are not
    #   included in the update process.
    # - The source WorkSpace image is not deleted. You can delete the source
    #   image after you've verified your new updated image and created a new
    #   bundle.
    cbor_operation create_updated_workspace_image, "CreateUpdatedWorkspaceImage", ::AWS::WorkSpaces::CreateUpdatedWorkspaceImageRequest, ::AWS::WorkSpaces::CreateUpdatedWorkspaceImageResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, OperationNotSupportedException, ResourceAlreadyExistsException, ResourceLimitExceededException, ResourceNotFoundException]

    # Creates the specified WorkSpace bundle. For more information about
    # creating WorkSpace bundles, see [Create a Custom WorkSpaces Image and
    # Bundle](https://docs.aws.amazon.com/workspaces/latest/adminguide/create-custom-bundle.html).
    cbor_operation create_workspace_bundle, "CreateWorkspaceBundle", ::AWS::WorkSpaces::CreateWorkspaceBundleRequest, ::AWS::WorkSpaces::CreateWorkspaceBundleResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, ResourceAlreadyExistsException, ResourceLimitExceededException, ResourceNotFoundException, ResourceUnavailableException]

    # Creates a WorkSpace-enforced policy, which the WorkSpace applies. The
    # name must be unique among the WorkSpace-enforced policies in your
    # account. If it isn't, the operation returns `ConflictException`, and
    # its `ResourceId` identifies the existing policy. If your account would
    # exceed its maximum number of WorkSpace-enforced policies, the
    # operation returns `ServiceQuotaExceededException`.
    cbor_operation create_workspace_enforced_policy, "CreateWorkspaceEnforcedPolicy", ::AWS::WorkSpaces::CreateWorkspaceEnforcedPolicyRequest, ::AWS::WorkSpaces::CreateWorkspaceEnforcedPolicyResponse,
      errors: [AccessDeniedException, ConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a new WorkSpace image from an existing WorkSpace.
    cbor_operation create_workspace_image, "CreateWorkspaceImage", ::AWS::WorkSpaces::CreateWorkspaceImageRequest, ::AWS::WorkSpaces::CreateWorkspaceImageResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, OperationNotSupportedException, ResourceAlreadyExistsException, ResourceLimitExceededException, ResourceNotFoundException]

    # Creates one or more WorkSpaces.
    #
    # This operation is asynchronous and returns before the WorkSpaces are
    # created.
    #
    # **Note:**
    #
    # - The `MANUAL` running mode value is only supported by Amazon
    #   WorkSpaces Core. Contact your account team to be allow-listed to use
    #   this value. For more information, see [Amazon WorkSpaces
    #   Core](http://aws.amazon.com/workspaces/core/).
    # - You don't need to specify the `PCOIP` protocol for Linux bundles
    #   because DCV (formerly WSP) is the default protocol for those
    #   bundles.
    # - User-decoupled WorkSpaces are only supported by Amazon WorkSpaces
    #   Core.
    # - Review your running mode to ensure you are using one that is optimal
    #   for your needs and budget. For more information on switching running
    #   modes, see [Can I switch between hourly and monthly
    #   billing?](http://aws.amazon.com/workspaces-family/workspaces/faqs/#:~:text=Can%20I%20switch%20between%20hourly%20and%20monthly%20billing%20on%20WorkSpaces%20Personal%3F)
    cbor_operation create_workspaces, "CreateWorkspaces", ::AWS::WorkSpaces::CreateWorkspacesRequest, ::AWS::WorkSpaces::CreateWorkspacesResponse,
      errors: [InvalidParameterValuesException, ResourceLimitExceededException]

    # **Note:**
    #
    # End of support notice: On December 31, 2027, Amazon Web Services will
    # end support for Amazon WorkSpaces Pools. After December 31, 2027, you
    # will no longer be able to access the Amazon WorkSpaces Pools console
    # or Amazon WorkSpaces Pools resources. For more information, see
    # [Amazon WorkSpaces Pools end of
    # support](https://docs.aws.amazon.com/workspaces/latest/adminguide/wsp-pools-end-of-support.html).
    #
    # Creates a pool of WorkSpaces.
    cbor_operation create_workspaces_pool, "CreateWorkspacesPool", ::AWS::WorkSpaces::CreateWorkspacesPoolRequest, ::AWS::WorkSpaces::CreateWorkspacesPoolResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceAlreadyExistsException, ResourceLimitExceededException, ResourceNotFoundException]

    # Deletes the account link invitation.
    cbor_operation delete_account_link_invitation, "DeleteAccountLinkInvitation", ::AWS::WorkSpaces::DeleteAccountLinkInvitationRequest, ::AWS::WorkSpaces::DeleteAccountLinkInvitationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes an agent-enforced policy that you created. You can't undo this
    # action. You can't delete a policy that Amazon owns. If you try, the
    # operation returns `ValidationException`. You can't delete a policy
    # that a persona configuration or a WorkSpace uses. If you try, the
    # operation returns `ConflictException`, and its `ResourceId` identifies
    # a persona configuration or WorkSpace that uses the policy.
    cbor_operation delete_agent_enforced_policy, "DeleteAgentEnforcedPolicy", ::AWS::WorkSpaces::DeleteAgentEnforcedPolicyRequest, ::AWS::WorkSpaces::DeleteAgentEnforcedPolicyResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an agentic context. You can't undo this action. You can't
    # delete a context that a persona configuration or WorkSpace uses. If
    # you try, the operation returns `ConflictException`, and its
    # `ResourceId` identifies a persona configuration or WorkSpace that uses
    # the context.
    cbor_operation delete_agentic_context, "DeleteAgenticContext", ::AWS::WorkSpaces::DeleteAgenticContextRequest, ::AWS::WorkSpaces::DeleteAgenticContextResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an agentic persona configuration. You can't undo this action.
    # Deleting a persona configuration doesn't affect WorkSpaces that you
    # already created with it. If another request is already deleting the
    # persona configuration, the operation returns `ConflictException`.
    cbor_operation delete_agentic_persona_configuration, "DeleteAgenticPersonaConfiguration", ::AWS::WorkSpaces::DeleteAgenticPersonaConfigurationRequest, ::AWS::WorkSpaces::DeleteAgenticPersonaConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes customized client branding. Client branding allows you to
    # customize your WorkSpace's client login portal. You can tailor your
    # login portal company logo, the support email address, support link,
    # link to reset password, and a custom message for users trying to sign
    # in.
    #
    # After you delete your customized client branding, your login portal
    # reverts to the default client branding.
    cbor_operation delete_client_branding, "DeleteClientBranding", ::AWS::WorkSpaces::DeleteClientBrandingRequest, ::AWS::WorkSpaces::DeleteClientBrandingResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, ResourceNotFoundException]

    # Deletes a client-add-in for Connect Customer that is configured within
    # a directory.
    cbor_operation delete_connect_client_add_in, "DeleteConnectClientAddIn", ::AWS::WorkSpaces::DeleteConnectClientAddInRequest, ::AWS::WorkSpaces::DeleteConnectClientAddInResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, ResourceNotFoundException]

    # Deletes the specified connection alias. For more information, see
    # [Cross-Region Redirection for Amazon
    # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html).
    #
    # **Important:**
    #
    # **If you will no longer be using a fully qualified domain name (FQDN)
    # as the registration code for your WorkSpaces users, you must take
    # certain precautions to prevent potential security issues.** For more
    # information, see [Security Considerations if You Stop Using
    # Cross-Region
    # Redirection](https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html#cross-region-redirection-security-considerations).
    #
    # **Note:**
    #
    # To delete a connection alias that has been shared, the shared account
    # must first disassociate the connection alias from any directories it
    # has been associated with. Then you must unshare the connection alias
    # from the account it has been shared with. You can delete a connection
    # alias only after it is no longer shared with any accounts or
    # associated with any directories.
    cbor_operation delete_connection_alias, "DeleteConnectionAlias", ::AWS::WorkSpaces::DeleteConnectionAliasRequest, ::AWS::WorkSpaces::DeleteConnectionAliasResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, OperationNotSupportedException, ResourceAssociatedException, ResourceNotFoundException]

    # Deletes the specified IP access control group.
    #
    # You cannot delete an IP access control group that is associated with a
    # directory.
    cbor_operation delete_ip_group, "DeleteIpGroup", ::AWS::WorkSpaces::DeleteIpGroupRequest, ::AWS::WorkSpaces::DeleteIpGroupResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, ResourceAssociatedException, ResourceNotFoundException]

    # Deletes the specified tags from the specified WorkSpaces resource.
    cbor_operation delete_tags, "DeleteTags", ::AWS::WorkSpaces::DeleteTagsRequest, ::AWS::WorkSpaces::DeleteTagsResponse,
      errors: [InvalidParameterValuesException, ResourceNotFoundException]

    # Deletes the specified WorkSpace bundle. For more information about
    # deleting WorkSpace bundles, see [Delete a Custom WorkSpaces Bundle or
    # Image](https://docs.aws.amazon.com/workspaces/latest/adminguide/delete_bundle.html).
    cbor_operation delete_workspace_bundle, "DeleteWorkspaceBundle", ::AWS::WorkSpaces::DeleteWorkspaceBundleRequest, ::AWS::WorkSpaces::DeleteWorkspaceBundleResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, ResourceAssociatedException, ResourceNotFoundException]

    # Deletes a WorkSpace-enforced policy that you created. You can't undo
    # this action. You can't delete a policy that Amazon owns. If you try,
    # the operation returns `ValidationException`. You can't delete a policy
    # that a persona configuration or a WorkSpace uses. If you try, the
    # operation returns `ConflictException`, and its `ResourceId` identifies
    # a persona configuration or WorkSpace that uses the policy.
    cbor_operation delete_workspace_enforced_policy, "DeleteWorkspaceEnforcedPolicy", ::AWS::WorkSpaces::DeleteWorkspaceEnforcedPolicyRequest, ::AWS::WorkSpaces::DeleteWorkspaceEnforcedPolicyResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the specified image from your account. To delete an image, you
    # must first delete any bundles that are associated with the image and
    # unshare the image if it is shared with other accounts.
    cbor_operation delete_workspace_image, "DeleteWorkspaceImage", ::AWS::WorkSpaces::DeleteWorkspaceImageRequest, ::AWS::WorkSpaces::DeleteWorkspaceImageResponse,
      errors: [AccessDeniedException, InvalidResourceStateException, ResourceAssociatedException]

    # Deploys associated applications to the specified WorkSpace
    cbor_operation deploy_workspace_applications, "DeployWorkspaceApplications", ::AWS::WorkSpaces::DeployWorkspaceApplicationsRequest, ::AWS::WorkSpaces::DeployWorkspaceApplicationsResponse,
      errors: [AccessDeniedException, IncompatibleApplicationsException, InvalidParameterValuesException, OperationNotSupportedException, ResourceInUseException, ResourceNotFoundException]

    # Deregisters the specified directory. This operation is asynchronous
    # and returns before the WorkSpace directory is deregistered. If any
    # WorkSpaces are registered to this directory, you must remove them
    # before you can deregister the directory.
    #
    # **Note:**
    #
    # Simple AD and AD Connector are made available to you free of charge to
    # use with WorkSpaces. If there are no WorkSpaces being used with your
    # Simple AD or AD Connector directory for 30 consecutive days, this
    # directory will be automatically deregistered for use with Amazon
    # WorkSpaces, and you will be charged for this directory as per the
    # [Directory Service pricing
    # terms](http://aws.amazon.com/directoryservice/pricing/).
    #
    # To delete empty directories, see [Delete the Directory for Your
    # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/delete-workspaces-directory.html).
    # If you delete your Simple AD or AD Connector directory, you can always
    # create a new one when you want to start using WorkSpaces again.
    cbor_operation deregister_workspace_directory, "DeregisterWorkspaceDirectory", ::AWS::WorkSpaces::DeregisterWorkspaceDirectoryRequest, ::AWS::WorkSpaces::DeregisterWorkspaceDirectoryResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, OperationNotSupportedException, ResourceNotFoundException]

    # Retrieves a list that describes the configuration of Bring Your Own
    # License (BYOL) for the specified account.
    cbor_operation describe_account, "DescribeAccount", ::AWS::WorkSpaces::DescribeAccountRequest, ::AWS::WorkSpaces::DescribeAccountResponse,
      errors: [AccessDeniedException]

    # Retrieves a list that describes modifications to the configuration of
    # Bring Your Own License (BYOL) for the specified account.
    cbor_operation describe_account_modifications, "DescribeAccountModifications", ::AWS::WorkSpaces::DescribeAccountModificationsRequest, ::AWS::WorkSpaces::DescribeAccountModificationsResponse,
      errors: [AccessDeniedException]

    # Describes the associations between the application and the specified
    # associated resources.
    cbor_operation describe_application_associations, "DescribeApplicationAssociations", ::AWS::WorkSpaces::DescribeApplicationAssociationsRequest, ::AWS::WorkSpaces::DescribeApplicationAssociationsResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceNotFoundException]

    # Describes the specified applications by filtering based on their
    # compute types, license availability, operating systems, and owners.
    cbor_operation describe_applications, "DescribeApplications", ::AWS::WorkSpaces::DescribeApplicationsRequest, ::AWS::WorkSpaces::DescribeApplicationsResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceNotFoundException]

    # Describes the associations between the applications and the specified
    # bundle.
    cbor_operation describe_bundle_associations, "DescribeBundleAssociations", ::AWS::WorkSpaces::DescribeBundleAssociationsRequest, ::AWS::WorkSpaces::DescribeBundleAssociationsResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceNotFoundException]

    # Describes the specified client branding. Client branding allows you to
    # customize the log in page of various device types for your users. You
    # can add your company logo, the support email address, support link,
    # link to reset password, and a custom message for users trying to sign
    # in.
    #
    # **Note:**
    #
    # Only device types that have branding information configured will be
    # shown in the response.
    cbor_operation describe_client_branding, "DescribeClientBranding", ::AWS::WorkSpaces::DescribeClientBrandingRequest, ::AWS::WorkSpaces::DescribeClientBrandingResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, ResourceNotFoundException]

    # Retrieves a list that describes one or more specified Amazon
    # WorkSpaces clients.
    cbor_operation describe_client_properties, "DescribeClientProperties", ::AWS::WorkSpaces::DescribeClientPropertiesRequest, ::AWS::WorkSpaces::DescribeClientPropertiesResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, ResourceNotFoundException]

    # Retrieves a list of Connect Customer client add-ins that have been
    # created.
    cbor_operation describe_connect_client_add_ins, "DescribeConnectClientAddIns", ::AWS::WorkSpaces::DescribeConnectClientAddInsRequest, ::AWS::WorkSpaces::DescribeConnectClientAddInsResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, ResourceNotFoundException]

    # Retrieves a list that describes the connection aliases used for
    # cross-Region redirection. For more information, see [Cross-Region
    # Redirection for Amazon
    # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html).
    cbor_operation describe_connection_aliases, "DescribeConnectionAliases", ::AWS::WorkSpaces::DescribeConnectionAliasesRequest, ::AWS::WorkSpaces::DescribeConnectionAliasesResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException]

    # Describes the permissions that the owner of a connection alias has
    # granted to another Amazon Web Services account for the specified
    # connection alias. For more information, see [Cross-Region Redirection
    # for Amazon
    # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html).
    cbor_operation describe_connection_alias_permissions, "DescribeConnectionAliasPermissions", ::AWS::WorkSpaces::DescribeConnectionAliasPermissionsRequest, ::AWS::WorkSpaces::DescribeConnectionAliasPermissionsResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceNotFoundException]

    # Retrieves information about a WorkSpace BYOL image being imported via
    # ImportCustomWorkspaceImage.
    cbor_operation describe_custom_workspace_image_import, "DescribeCustomWorkspaceImageImport", ::AWS::WorkSpaces::DescribeCustomWorkspaceImageImportRequest, ::AWS::WorkSpaces::DescribeCustomWorkspaceImageImportResponse,
      errors: [AccessDeniedException, ResourceNotFoundException]

    # Describes the associations between the applications and the specified
    # image.
    cbor_operation describe_image_associations, "DescribeImageAssociations", ::AWS::WorkSpaces::DescribeImageAssociationsRequest, ::AWS::WorkSpaces::DescribeImageAssociationsResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceNotFoundException]

    # Describes one or more of your IP access control groups.
    cbor_operation describe_ip_groups, "DescribeIpGroups", ::AWS::WorkSpaces::DescribeIpGroupsRequest, ::AWS::WorkSpaces::DescribeIpGroupsResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException]

    # Describes the specified tags for the specified WorkSpaces resource.
    cbor_operation describe_tags, "DescribeTags", ::AWS::WorkSpaces::DescribeTagsRequest, ::AWS::WorkSpaces::DescribeTagsResponse,
      errors: [ResourceNotFoundException]

    # Describes the associations betweens applications and the specified
    # WorkSpace.
    cbor_operation describe_workspace_associations, "DescribeWorkspaceAssociations", ::AWS::WorkSpaces::DescribeWorkspaceAssociationsRequest, ::AWS::WorkSpaces::DescribeWorkspaceAssociationsResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceNotFoundException]

    # Retrieves a list that describes the available WorkSpace bundles.
    #
    # You can filter the results using either bundle ID or owner, but not
    # both.
    cbor_operation describe_workspace_bundles, "DescribeWorkspaceBundles", ::AWS::WorkSpaces::DescribeWorkspaceBundlesRequest, ::AWS::WorkSpaces::DescribeWorkspaceBundlesResponse,
      errors: [InvalidParameterValuesException]

    # Describes the available directories that are registered with Amazon
    # WorkSpaces.
    cbor_operation describe_workspace_directories, "DescribeWorkspaceDirectories", ::AWS::WorkSpaces::DescribeWorkspaceDirectoriesRequest, ::AWS::WorkSpaces::DescribeWorkspaceDirectoriesResponse,
      errors: [InvalidParameterValuesException]

    # Describes the permissions that the owner of an image has granted to
    # other Amazon Web Services accounts for an image.
    cbor_operation describe_workspace_image_permissions, "DescribeWorkspaceImagePermissions", ::AWS::WorkSpaces::DescribeWorkspaceImagePermissionsRequest, ::AWS::WorkSpaces::DescribeWorkspaceImagePermissionsResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, ResourceNotFoundException]

    # Retrieves a list that describes one or more specified images, if the
    # image identifiers are provided. Otherwise, all images in the account
    # are described.
    cbor_operation describe_workspace_images, "DescribeWorkspaceImages", ::AWS::WorkSpaces::DescribeWorkspaceImagesRequest, ::AWS::WorkSpaces::DescribeWorkspaceImagesResponse,
      errors: [AccessDeniedException]

    # Describes the specified WorkSpaces.
    #
    # You can filter the results by using the bundle identifier, directory
    # identifier, or owner, but you can specify only one filter at a time.
    cbor_operation describe_workspaces, "DescribeWorkspaces", ::AWS::WorkSpaces::DescribeWorkspacesRequest, ::AWS::WorkSpaces::DescribeWorkspacesResponse,
      errors: [InvalidParameterValuesException, ResourceUnavailableException]

    # Describes the connection status of the specified WorkSpaces.
    cbor_operation describe_workspaces_connection_status, "DescribeWorkspacesConnectionStatus", ::AWS::WorkSpaces::DescribeWorkspacesConnectionStatusRequest, ::AWS::WorkSpaces::DescribeWorkspacesConnectionStatusResponse,
      errors: [InvalidParameterValuesException]

    # Describes the snapshots for the specified WorkSpace.
    cbor_operation describe_workspace_snapshots, "DescribeWorkspaceSnapshots", ::AWS::WorkSpaces::DescribeWorkspaceSnapshotsRequest, ::AWS::WorkSpaces::DescribeWorkspaceSnapshotsResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, ResourceNotFoundException]

    # **Note:**
    #
    # End of support notice: On December 31, 2027, Amazon Web Services will
    # end support for Amazon WorkSpaces Pools. After December 31, 2027, you
    # will no longer be able to access the Amazon WorkSpaces Pools console
    # or Amazon WorkSpaces Pools resources. For more information, see
    # [Amazon WorkSpaces Pools end of
    # support](https://docs.aws.amazon.com/workspaces/latest/adminguide/wsp-pools-end-of-support.html).
    #
    # Describes the specified WorkSpaces Pools.
    cbor_operation describe_workspaces_pools, "DescribeWorkspacesPools", ::AWS::WorkSpaces::DescribeWorkspacesPoolsRequest, ::AWS::WorkSpaces::DescribeWorkspacesPoolsResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, ResourceNotFoundException]

    # **Note:**
    #
    # End of support notice: On December 31, 2027, Amazon Web Services will
    # end support for Amazon WorkSpaces Pools. After December 31, 2027, you
    # will no longer be able to access the Amazon WorkSpaces Pools console
    # or Amazon WorkSpaces Pools resources. For more information, see
    # [Amazon WorkSpaces Pools end of
    # support](https://docs.aws.amazon.com/workspaces/latest/adminguide/wsp-pools-end-of-support.html).
    #
    # Retrieves a list that describes the streaming sessions for a specified
    # pool.
    cbor_operation describe_workspaces_pool_sessions, "DescribeWorkspacesPoolSessions", ::AWS::WorkSpaces::DescribeWorkspacesPoolSessionsRequest, ::AWS::WorkSpaces::DescribeWorkspacesPoolSessionsResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, ResourceNotFoundException]

    # Removes models from your account's model list. The operation ignores
    # models that aren't on the list. WorkSpaces and persona configurations
    # that use a removed model continue to reference it in their
    # configuration, but the service blocks requests to the model. Your
    # account must keep at least one model. If the request would remove the
    # last model, the operation returns `ValidationException`.
    cbor_operation disassociate_account_models, "DisassociateAccountModels", ::AWS::WorkSpaces::DisassociateAccountModelsRequest, ::AWS::WorkSpaces::DisassociateAccountModelsResponse,
      errors: [AccessDeniedException, ConflictException, ThrottlingException, ValidationException]

    # Disassociates a connection alias from a directory. Disassociating a
    # connection alias disables cross-Region redirection between two
    # directories in different Regions. For more information, see
    # [Cross-Region Redirection for Amazon
    # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html).
    #
    # **Note:**
    #
    # Before performing this operation, call
    # [DescribeConnectionAliases](https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeConnectionAliases.html)
    # to make sure that the current state of the connection alias is
    # `CREATED`.
    cbor_operation disassociate_connection_alias, "DisassociateConnectionAlias", ::AWS::WorkSpaces::DisassociateConnectionAliasRequest, ::AWS::WorkSpaces::DisassociateConnectionAliasResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, OperationNotSupportedException, ResourceNotFoundException]

    # Disassociates the specified IP access control group from the specified
    # directory.
    cbor_operation disassociate_ip_groups, "DisassociateIpGroups", ::AWS::WorkSpaces::DisassociateIpGroupsRequest, ::AWS::WorkSpaces::DisassociateIpGroupsResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, OperationNotSupportedException, ResourceNotFoundException]

    # Disassociates agentic connectors from the specified WorkSpace. The
    # operation ignores connectors that aren't associated with the
    # WorkSpace. If the WorkSpace is in a state that doesn't allow the
    # change, the operation returns `ConflictException`.
    cbor_operation disassociate_workspace_agentic_connectors, "DisassociateWorkspaceAgenticConnectors", ::AWS::WorkSpaces::DisassociateWorkspaceAgenticConnectorsRequest, ::AWS::WorkSpaces::DisassociateWorkspaceAgenticConnectorsResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates agentic contexts from the specified WorkSpace. The
    # operation ignores contexts that aren't associated with the WorkSpace.
    # If the WorkSpace is in a state that doesn't allow the change, the
    # operation returns `ConflictException`.
    cbor_operation disassociate_workspace_agentic_contexts, "DisassociateWorkspaceAgenticContexts", ::AWS::WorkSpaces::DisassociateWorkspaceAgenticContextsRequest, ::AWS::WorkSpaces::DisassociateWorkspaceAgenticContextsResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates the specified application from a WorkSpace.
    cbor_operation disassociate_workspace_application, "DisassociateWorkspaceApplication", ::AWS::WorkSpaces::DisassociateWorkspaceApplicationRequest, ::AWS::WorkSpaces::DisassociateWorkspaceApplicationResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceInUseException, ResourceNotFoundException]

    # Disassociates models from the specified WorkSpace. The operation
    # ignores models that aren't associated with the WorkSpace. A WorkSpace
    # must keep at least one model. If the request would remove the last
    # model, the operation returns `ValidationException`. If the WorkSpace
    # is in a state that doesn't allow the change, the operation returns
    # `ConflictException`.
    cbor_operation disassociate_workspace_models, "DisassociateWorkspaceModels", ::AWS::WorkSpaces::DisassociateWorkspaceModelsRequest, ::AWS::WorkSpaces::DisassociateWorkspaceModelsResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves account link information.
    cbor_operation get_account_link, "GetAccountLink", ::AWS::WorkSpaces::GetAccountLinkRequest, ::AWS::WorkSpaces::GetAccountLinkResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Describes the agentic setup of your account in the current Region. If
    # you haven't set up your account, the status is `NOT_SET_UP`.
    cbor_operation get_agentic_account_setup, "GetAgenticAccountSetup", ::AWS::WorkSpaces::GetAgenticAccountSetupRequest, ::AWS::WorkSpaces::GetAgenticAccountSetupResponse,
      errors: [AccessDeniedException, ThrottlingException]

    # Describes an agentic context, including its body.
    cbor_operation get_agentic_context, "GetAgenticContext", ::AWS::WorkSpaces::GetAgenticContextRequest, ::AWS::WorkSpaces::GetAgenticContextResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Describes the agentic configuration of the specified WorkSpace,
    # including its models, agent runtime, connectors, contexts, enforced
    # policies, and agent health.
    cbor_operation get_agentic_workspace_configuration, "GetAgenticWorkspaceConfiguration", ::AWS::WorkSpaces::GetAgenticWorkspaceConfigurationRequest, ::AWS::WorkSpaces::GetAgenticWorkspaceConfigurationResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Imports client branding. Client branding allows you to customize your
    # WorkSpace's client login portal. You can tailor your login portal
    # company logo, the support email address, support link, link to reset
    # password, and a custom message for users trying to sign in.
    #
    # After you import client branding, the default branding experience for
    # the specified platform type is replaced with the imported experience
    #
    # **Note:**
    #
    # - You must specify at least one platform type when importing client
    #   branding.
    # - You can import up to 6 MB of data with each request. If your request
    #   exceeds this limit, you can import client branding for different
    #   platform types using separate requests.
    # - In each platform type, the `SupportEmail` and `SupportLink`
    #   parameters are mutually exclusive. You can specify only one
    #   parameter for each platform type, but not both.
    # - Imported data can take up to a minute to appear in the WorkSpaces
    #   client.
    cbor_operation import_client_branding, "ImportClientBranding", ::AWS::WorkSpaces::ImportClientBrandingRequest, ::AWS::WorkSpaces::ImportClientBrandingResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, ResourceLimitExceededException, ResourceNotFoundException]

    # Imports the specified Windows 10 or 11 Bring Your Own License (BYOL)
    # image into Amazon WorkSpaces using EC2 Image Builder. The image must
    # be an already licensed image that is in your Amazon Web Services
    # account, and you must own the image. For more information about
    # creating BYOL images, see [Bring Your Own Windows Desktop
    # Licenses](https://docs.aws.amazon.com/workspaces/latest/adminguide/byol-windows-images.html).
    cbor_operation import_custom_workspace_image, "ImportCustomWorkspaceImage", ::AWS::WorkSpaces::ImportCustomWorkspaceImageRequest, ::AWS::WorkSpaces::ImportCustomWorkspaceImageResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceAlreadyExistsException, ResourceLimitExceededException, ResourceNotFoundException]

    # Imports the specified Windows 10 or 11 Bring Your Own License (BYOL)
    # image into Amazon WorkSpaces. The image must be an already licensed
    # Amazon EC2 image that is in your Amazon Web Services account, and you
    # must own the image. For more information about creating BYOL images,
    # see [Bring Your Own Windows Desktop
    # Licenses](https://docs.aws.amazon.com/workspaces/latest/adminguide/byol-windows-images.html).
    cbor_operation import_workspace_image, "ImportWorkspaceImage", ::AWS::WorkSpaces::ImportWorkspaceImageRequest, ::AWS::WorkSpaces::ImportWorkspaceImageResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceAlreadyExistsException, ResourceLimitExceededException, ResourceNotFoundException]

    # Lists all account links.
    cbor_operation list_account_links, "ListAccountLinks", ::AWS::WorkSpaces::ListAccountLinksRequest, ::AWS::WorkSpaces::ListAccountLinksResponse,
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Lists the models on your account's model list, sorted by model ID.
    # This operation is paginated. To get the next page, pass the
    # `NextToken` from the previous response.
    cbor_operation list_account_models, "ListAccountModels", ::AWS::WorkSpaces::ListAccountModelsRequest, ::AWS::WorkSpaces::ListAccountModelsResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Lists the agent-enforced policies that you can use, including policies
    # that Amazon owns. This operation is paginated. To get the next page,
    # pass the `NextToken` from the previous response.
    cbor_operation list_agent_enforced_policies, "ListAgentEnforcedPolicies", ::AWS::WorkSpaces::ListAgentEnforcedPoliciesRequest, ::AWS::WorkSpaces::ListAgentEnforcedPoliciesResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Lists the agentic connectors available to your account, with their
    # activation status. This operation is paginated. To get the next page,
    # pass the `NextToken` from the previous response.
    cbor_operation list_agentic_connectors, "ListAgenticConnectors", ::AWS::WorkSpaces::ListAgenticConnectorsRequest, ::AWS::WorkSpaces::ListAgenticConnectorsResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Lists the agentic contexts in your account. This operation is
    # paginated. To get the next page, pass the `NextToken` from the
    # previous response.
    cbor_operation list_agentic_contexts, "ListAgenticContexts", ::AWS::WorkSpaces::ListAgenticContextsRequest, ::AWS::WorkSpaces::ListAgenticContextsResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Lists the agentic persona configurations in your account. This
    # operation is paginated. To get the next page, pass the `NextToken`
    # from the previous response.
    cbor_operation list_agentic_persona_configurations, "ListAgenticPersonaConfigurations", ::AWS::WorkSpaces::ListAgenticPersonaConfigurationsRequest, ::AWS::WorkSpaces::ListAgenticPersonaConfigurationsResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Retrieves a list of IP address ranges, specified as IPv4 CIDR blocks,
    # that you can use for the network management interface when you enable
    # Bring Your Own License (BYOL).
    #
    # This operation can be run only by Amazon Web Services accounts that
    # are enabled for BYOL. If your account isn't enabled for BYOL, you'll
    # receive an `AccessDeniedException` error.
    #
    # The management network interface is connected to a secure Amazon
    # WorkSpaces management network. It is used for interactive streaming of
    # the WorkSpace desktop to Amazon WorkSpaces clients, and to allow
    # Amazon WorkSpaces to manage the WorkSpace.
    cbor_operation list_available_management_cidr_ranges, "ListAvailableManagementCidrRanges", ::AWS::WorkSpaces::ListAvailableManagementCidrRangesRequest, ::AWS::WorkSpaces::ListAvailableManagementCidrRangesResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException]

    # Lists the models that you can add to your account's model list, sorted
    # by model ID. This operation is paginated. To get the next page, pass
    # the `NextToken` from the previous response.
    cbor_operation list_supported_models, "ListSupportedModels", ::AWS::WorkSpaces::ListSupportedModelsRequest, ::AWS::WorkSpaces::ListSupportedModelsResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Lists the WorkSpace-enforced policies that you can use, including
    # policies that Amazon owns. This operation is paginated. To get the
    # next page, pass the `NextToken` from the previous response.
    cbor_operation list_workspace_enforced_policies, "ListWorkspaceEnforcedPolicies", ::AWS::WorkSpaces::ListWorkspaceEnforcedPoliciesRequest, ::AWS::WorkSpaces::ListWorkspaceEnforcedPoliciesResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Migrates a WorkSpace from one operating system or bundle type to
    # another, while retaining the data on the user volume.
    #
    # The migration process recreates the WorkSpace by using a new root
    # volume from the target bundle image and the user volume from the last
    # available snapshot of the original WorkSpace. During migration, the
    # original `D:\Users\%USERNAME%` user profile folder is renamed to
    # `D:\Users\%USERNAME%MMddyyTHHmmss%.NotMigrated`. A new
    # `D:\Users\%USERNAME%\` folder is generated by the new OS. Certain
    # files in the old user profile are moved to the new user profile.
    #
    # For available migration scenarios, details about what happens during
    # migration, and best practices, see [Migrate a
    # WorkSpace](https://docs.aws.amazon.com/workspaces/latest/adminguide/migrate-workspaces.html).
    #
    # **Note:**
    #
    # If the source WorkSpace has nested virtualization enabled and the
    # target bundle does not support nested virtualization, the migration
    # fails.
    cbor_operation migrate_workspace, "MigrateWorkspace", ::AWS::WorkSpaces::MigrateWorkspaceRequest, ::AWS::WorkSpaces::MigrateWorkspaceResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationInProgressException, OperationNotSupportedException, ResourceNotFoundException, ResourceUnavailableException]

    # Modifies the configuration of Bring Your Own License (BYOL) for the
    # specified account.
    cbor_operation modify_account, "ModifyAccount", ::AWS::WorkSpaces::ModifyAccountRequest, ::AWS::WorkSpaces::ModifyAccountResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, ResourceNotFoundException, ResourceUnavailableException]

    # Modifies the properties of the certificate-based authentication you
    # want to use with your WorkSpaces.
    cbor_operation modify_certificate_based_auth_properties, "ModifyCertificateBasedAuthProperties", ::AWS::WorkSpaces::ModifyCertificateBasedAuthPropertiesRequest, ::AWS::WorkSpaces::ModifyCertificateBasedAuthPropertiesResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceNotFoundException]

    # Modifies the properties of the specified Amazon WorkSpaces clients.
    cbor_operation modify_client_properties, "ModifyClientProperties", ::AWS::WorkSpaces::ModifyClientPropertiesRequest, ::AWS::WorkSpaces::ModifyClientPropertiesResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceNotFoundException]

    # Modifies the endpoint encryption mode that allows you to configure the
    # specified directory between Standard TLS and FIPS 140-2 validated
    # mode.
    cbor_operation modify_endpoint_encryption_mode, "ModifyEndpointEncryptionMode", ::AWS::WorkSpaces::ModifyEndpointEncryptionModeRequest, ::AWS::WorkSpaces::ModifyEndpointEncryptionModeResponse,
      errors: [AccessDeniedException, OperationNotSupportedException, ResourceNotFoundException]

    # Modifies multiple properties related to SAML 2.0 authentication,
    # including the enablement status, user access URL, and relay state
    # parameter name that are used for configuring federation with an SAML
    # 2.0 identity provider.
    cbor_operation modify_saml_properties, "ModifySamlProperties", ::AWS::WorkSpaces::ModifySamlPropertiesRequest, ::AWS::WorkSpaces::ModifySamlPropertiesResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceNotFoundException]

    # Modifies the self-service WorkSpace management capabilities for your
    # users. For more information, see [Enable Self-Service WorkSpace
    # Management Capabilities for Your
    # Users](https://docs.aws.amazon.com/workspaces/latest/adminguide/enable-user-self-service-workspace-management.html).
    cbor_operation modify_selfservice_permissions, "ModifySelfservicePermissions", ::AWS::WorkSpaces::ModifySelfservicePermissionsRequest, ::AWS::WorkSpaces::ModifySelfservicePermissionsResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceNotFoundException]

    # Modifies the specified streaming properties.
    cbor_operation modify_streaming_properties, "ModifyStreamingProperties", ::AWS::WorkSpaces::ModifyStreamingPropertiesRequest, ::AWS::WorkSpaces::ModifyStreamingPropertiesResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceNotFoundException]

    # Specifies which devices and operating systems users can use to access
    # their WorkSpaces. For more information, see [Control Device
    # Access](https://docs.aws.amazon.com/workspaces/latest/adminguide/update-directory-details.html#control-device-access).
    cbor_operation modify_workspace_access_properties, "ModifyWorkspaceAccessProperties", ::AWS::WorkSpaces::ModifyWorkspaceAccessPropertiesRequest, ::AWS::WorkSpaces::ModifyWorkspaceAccessPropertiesResponse,
      errors: [AccessDeniedException, InvalidParameterCombinationException, InvalidParameterValuesException, OperationNotSupportedException, ResourceNotFoundException]

    # Modify the default properties used to create WorkSpaces.
    cbor_operation modify_workspace_creation_properties, "ModifyWorkspaceCreationProperties", ::AWS::WorkSpaces::ModifyWorkspaceCreationPropertiesRequest, ::AWS::WorkSpaces::ModifyWorkspaceCreationPropertiesResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceNotFoundException]

    # Modifies the IAM role associated with a WorkSpace or with a WorkSpace
    # directory.
    #
    # Specify the identifier of a WorkSpace to set the role for that
    # WorkSpace, or the identifier of a directory to set the default role
    # for the WorkSpaces in that directory. WorkSpaces that have a role of
    # their own keep it; a WorkSpace that has no role of its own uses the
    # default role of its directory.
    #
    # To remove a role instead of replacing it, specify
    # `WORKSPACE_IAM_ROLE_ARN` in `PropertiesToDelete`.
    #
    # **Note:**
    #
    # Removing or replacing a role does not revoke credentials that a
    # WorkSpace already obtained for it. Those credentials remain valid
    # until they expire. To end them sooner, revoke the active sessions for
    # the role in IAM.
    #
    # Revoking sessions affects every use of the role, not only the
    # WorkSpaces that you changed. A WorkSpace that still uses the role
    # obtains new credentials the next time it requests them.
    cbor_operation modify_workspace_iam_properties, "ModifyWorkspaceIamProperties", ::AWS::WorkSpaces::ModifyWorkspaceIamPropertiesRequest, ::AWS::WorkSpaces::ModifyWorkspaceIamPropertiesResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceLimitExceededException, ResourceNotFoundException]

    # Modifies the specified WorkSpace properties. For important information
    # about how to modify the size of the root and user volumes, see [Modify
    # a
    # WorkSpace](https://docs.aws.amazon.com/workspaces/latest/adminguide/modify-workspaces.html).
    #
    # **Note:**
    #
    # The `MANUAL` running mode value is only supported by Amazon WorkSpaces
    # Core. Contact your account team to be allow-listed to use this value.
    # For more information, see [Amazon WorkSpaces
    # Core](http://aws.amazon.com/workspaces/core/).
    cbor_operation modify_workspace_properties, "ModifyWorkspaceProperties", ::AWS::WorkSpaces::ModifyWorkspacePropertiesRequest, ::AWS::WorkSpaces::ModifyWorkspacePropertiesResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, OperationInProgressException, ResourceNotFoundException, ResourceUnavailableException, UnsupportedWorkspaceConfigurationException]

    # Sets the state of the specified WorkSpace.
    #
    # To maintain a WorkSpace without being interrupted, set the WorkSpace
    # state to `ADMIN_MAINTENANCE`. WorkSpaces in this state do not respond
    # to requests to reboot, stop, start, rebuild, or restore. An AutoStop
    # WorkSpace in this state is not stopped. Users cannot log into a
    # WorkSpace in the `ADMIN_MAINTENANCE` state.
    cbor_operation modify_workspace_state, "ModifyWorkspaceState", ::AWS::WorkSpaces::ModifyWorkspaceStateRequest, ::AWS::WorkSpaces::ModifyWorkspaceStateResponse,
      errors: [InvalidParameterValuesException, InvalidResourceStateException, OperationNotSupportedException, ResourceNotFoundException]

    # Reboots the specified WorkSpaces.
    #
    # You cannot reboot a WorkSpace unless its state is `AVAILABLE`,
    # `UNHEALTHY`, or `REBOOTING`. Reboot a WorkSpace in the `REBOOTING`
    # state only if your WorkSpace has been stuck in the `REBOOTING` state
    # for over 20 minutes.
    #
    # This operation is asynchronous and returns before the WorkSpaces have
    # rebooted.
    cbor_operation reboot_workspaces, "RebootWorkspaces", ::AWS::WorkSpaces::RebootWorkspacesRequest, ::AWS::WorkSpaces::RebootWorkspacesResponse,
      errors: [OperationNotSupportedException]

    # Rebuilds the specified WorkSpace.
    #
    # You cannot rebuild a WorkSpace unless its state is `AVAILABLE`,
    # `ERROR`, `UNHEALTHY`, `STOPPED`, or `REBOOTING`.
    #
    # Rebuilding a WorkSpace is a potentially destructive action that can
    # result in the loss of data. For more information, see [Rebuild a
    # WorkSpace](https://docs.aws.amazon.com/workspaces/latest/adminguide/reset-workspace.html).
    #
    # This operation is asynchronous and returns before the WorkSpaces have
    # been completely rebuilt.
    cbor_operation rebuild_workspaces, "RebuildWorkspaces", ::AWS::WorkSpaces::RebuildWorkspacesRequest, ::AWS::WorkSpaces::RebuildWorkspacesResponse,
      errors: [AccessDeniedException, OperationNotSupportedException]

    # Registers the specified directory. This operation is asynchronous and
    # returns before the WorkSpace directory is registered. If this is the
    # first time you are registering a directory, you will need to create
    # the workspaces_DefaultRole role before you can register a directory.
    # For more information, see [Creating the workspaces_DefaultRole
    # Role](https://docs.aws.amazon.com/workspaces/latest/adminguide/workspaces-access-control.html#create-default-role).
    cbor_operation register_workspace_directory, "RegisterWorkspaceDirectory", ::AWS::WorkSpaces::RegisterWorkspaceDirectoryRequest, ::AWS::WorkSpaces::RegisterWorkspaceDirectoryResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, OperationNotSupportedException, ResourceAlreadyExistsException, ResourceLimitExceededException, ResourceNotFoundException, UnsupportedNetworkConfigurationException, WorkspacesDefaultRoleNotFoundException]

    # Rejects the account link invitation.
    cbor_operation reject_account_link_invitation, "RejectAccountLinkInvitation", ::AWS::WorkSpaces::RejectAccountLinkInvitationRequest, ::AWS::WorkSpaces::RejectAccountLinkInvitationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Restores the specified WorkSpace to its last known healthy state.
    #
    # You cannot restore a WorkSpace unless its state is `AVAILABLE`,
    # `ERROR`, `UNHEALTHY`, or `STOPPED`.
    #
    # Restoring a WorkSpace is a potentially destructive action that can
    # result in the loss of data. For more information, see [Restore a
    # WorkSpace](https://docs.aws.amazon.com/workspaces/latest/adminguide/restore-workspace.html).
    #
    # This operation is asynchronous and returns before the WorkSpace is
    # completely restored.
    cbor_operation restore_workspace, "RestoreWorkspace", ::AWS::WorkSpaces::RestoreWorkspaceRequest, ::AWS::WorkSpaces::RestoreWorkspaceResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceNotFoundException]

    # Removes one or more rules from the specified IP access control group.
    cbor_operation revoke_ip_rules, "RevokeIpRules", ::AWS::WorkSpaces::RevokeIpRulesRequest, ::AWS::WorkSpaces::RevokeIpRulesResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, ResourceNotFoundException]

    # Starts setting up Agentic WorkSpaces for your account in the current
    # Region. Setup is asynchronous. To track its progress, call
    # `GetAgenticAccountSetup`. If setup fails, this operation doesn't
    # return an error. Instead, `GetAgenticAccountSetup` returns the
    # `SETUP_FAILED` status.
    cbor_operation start_agentic_account_setup, "StartAgenticAccountSetup", ::AWS::WorkSpaces::StartAgenticAccountSetupRequest, ::AWS::WorkSpaces::StartAgenticAccountSetupResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Starts the specified WorkSpaces.
    #
    # You cannot start a WorkSpace unless it has a running mode of
    # `AutoStop` or `Manual` and a state of `STOPPED`.
    cbor_operation start_workspaces, "StartWorkspaces", ::AWS::WorkSpaces::StartWorkspacesRequest, ::AWS::WorkSpaces::StartWorkspacesResponse

    # **Note:**
    #
    # End of support notice: On December 31, 2027, Amazon Web Services will
    # end support for Amazon WorkSpaces Pools. After December 31, 2027, you
    # will no longer be able to access the Amazon WorkSpaces Pools console
    # or Amazon WorkSpaces Pools resources. For more information, see
    # [Amazon WorkSpaces Pools end of
    # support](https://docs.aws.amazon.com/workspaces/latest/adminguide/wsp-pools-end-of-support.html).
    #
    # Starts the specified pool.
    #
    # You cannot start a pool unless it has a running mode of `AutoStop` and
    # a state of `STOPPED`.
    cbor_operation start_workspaces_pool, "StartWorkspacesPool", ::AWS::WorkSpaces::StartWorkspacesPoolRequest, ::AWS::WorkSpaces::StartWorkspacesPoolResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, OperationInProgressException, OperationNotSupportedException, ResourceLimitExceededException, ResourceNotFoundException]

    # Stops the specified WorkSpaces.
    #
    # You cannot stop a WorkSpace unless it has a running mode of `AutoStop`
    # or `Manual` and a state of `AVAILABLE`, `IMPAIRED`, `UNHEALTHY`, or
    # `ERROR`.
    cbor_operation stop_workspaces, "StopWorkspaces", ::AWS::WorkSpaces::StopWorkspacesRequest, ::AWS::WorkSpaces::StopWorkspacesResponse

    # **Note:**
    #
    # End of support notice: On December 31, 2027, Amazon Web Services will
    # end support for Amazon WorkSpaces Pools. After December 31, 2027, you
    # will no longer be able to access the Amazon WorkSpaces Pools console
    # or Amazon WorkSpaces Pools resources. For more information, see
    # [Amazon WorkSpaces Pools end of
    # support](https://docs.aws.amazon.com/workspaces/latest/adminguide/wsp-pools-end-of-support.html).
    #
    # Stops the specified pool.
    #
    # You cannot stop a WorkSpace pool unless it has a running mode of
    # `AutoStop` and a state of `AVAILABLE`, `IMPAIRED`, `UNHEALTHY`, or
    # `ERROR`.
    cbor_operation stop_workspaces_pool, "StopWorkspacesPool", ::AWS::WorkSpaces::StopWorkspacesPoolRequest, ::AWS::WorkSpaces::StopWorkspacesPoolResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, OperationInProgressException, ResourceNotFoundException]

    # Terminates the specified WorkSpaces.
    #
    # **Important:**
    #
    # Terminating a WorkSpace is a permanent action and cannot be undone.
    # The user's data is destroyed. If you need to archive any user data,
    # contact Amazon Web Services Support before terminating the WorkSpace.
    #
    # You can terminate a WorkSpace that is in any state except `SUSPENDED`.
    #
    # This operation is asynchronous and returns before the WorkSpaces have
    # been completely terminated. After a WorkSpace is terminated, the
    # `TERMINATED` state is returned only briefly before the WorkSpace
    # directory metadata is cleaned up, so this state is rarely returned. To
    # confirm that a WorkSpace is terminated, check for the WorkSpace ID by
    # using
    # [DescribeWorkSpaces](https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeWorkspaces.html).
    # If the WorkSpace ID isn't returned, then the WorkSpace has been
    # successfully terminated.
    #
    # **Note:**
    #
    # Simple AD and AD Connector are made available to you free of charge to
    # use with WorkSpaces. If there are no WorkSpaces being used with your
    # Simple AD or AD Connector directory for 30 consecutive days, this
    # directory will be automatically deregistered for use with Amazon
    # WorkSpaces, and you will be charged for this directory as per the
    # [Directory Service pricing
    # terms](http://aws.amazon.com/directoryservice/pricing/).
    #
    # To delete empty directories, see [Delete the Directory for Your
    # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/delete-workspaces-directory.html).
    # If you delete your Simple AD or AD Connector directory, you can always
    # create a new one when you want to start using WorkSpaces again.
    cbor_operation terminate_workspaces, "TerminateWorkspaces", ::AWS::WorkSpaces::TerminateWorkspacesRequest, ::AWS::WorkSpaces::TerminateWorkspacesResponse

    # **Note:**
    #
    # End of support notice: On December 31, 2027, Amazon Web Services will
    # end support for Amazon WorkSpaces Pools. After December 31, 2027, you
    # will no longer be able to access the Amazon WorkSpaces Pools console
    # or Amazon WorkSpaces Pools resources. For more information, see
    # [Amazon WorkSpaces Pools end of
    # support](https://docs.aws.amazon.com/workspaces/latest/adminguide/wsp-pools-end-of-support.html).
    #
    # Terminates the specified pool.
    cbor_operation terminate_workspaces_pool, "TerminateWorkspacesPool", ::AWS::WorkSpaces::TerminateWorkspacesPoolRequest, ::AWS::WorkSpaces::TerminateWorkspacesPoolResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, OperationInProgressException, ResourceNotFoundException]

    # **Note:**
    #
    # End of support notice: On December 31, 2027, Amazon Web Services will
    # end support for Amazon WorkSpaces Pools. After December 31, 2027, you
    # will no longer be able to access the Amazon WorkSpaces Pools console
    # or Amazon WorkSpaces Pools resources. For more information, see
    # [Amazon WorkSpaces Pools end of
    # support](https://docs.aws.amazon.com/workspaces/latest/adminguide/wsp-pools-end-of-support.html).
    #
    # Terminates the pool session.
    cbor_operation terminate_workspaces_pool_session, "TerminateWorkspacesPoolSession", ::AWS::WorkSpaces::TerminateWorkspacesPoolSessionRequest, ::AWS::WorkSpaces::TerminateWorkspacesPoolSessionResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationInProgressException, OperationNotSupportedException, ResourceNotFoundException]

    # Activates or deactivates an agentic connector for your account. Your
    # account setup must be `READY` first. The change is asynchronous. To
    # track it, check the connector's `ActivationStatus`. You can repeat the
    # same change safely. An account can have up to 25 activated connectors.
    # If activating a connector would exceed this limit, the operation
    # returns `ServiceQuotaExceededException`.
    cbor_operation update_agentic_connector_activation_status, "UpdateAgenticConnectorActivationStatus", ::AWS::WorkSpaces::UpdateAgenticConnectorActivationStatusRequest, ::AWS::WorkSpaces::UpdateAgenticConnectorActivationStatusResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates a Connect Customer client add-in. Use this action to update
    # the name and endpoint URL of a Connect Customer client add-in.
    cbor_operation update_connect_client_add_in, "UpdateConnectClientAddIn", ::AWS::WorkSpaces::UpdateConnectClientAddInRequest, ::AWS::WorkSpaces::UpdateConnectClientAddInResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, ResourceNotFoundException]

    # Shares or unshares a connection alias with one account by specifying
    # whether that account has permission to associate the connection alias
    # with a directory. If the association permission is granted, the
    # connection alias is shared with that account. If the association
    # permission is revoked, the connection alias is unshared with the
    # account. For more information, see [Cross-Region Redirection for
    # Amazon
    # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html).
    #
    # **Note:**
    #
    # - Before performing this operation, call
    #   [DescribeConnectionAliases](https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeConnectionAliases.html)
    #   to make sure that the current state of the connection alias is
    #   `CREATED`.
    # - To delete a connection alias that has been shared, the shared
    #   account must first disassociate the connection alias from any
    #   directories it has been associated with. Then you must unshare the
    #   connection alias from the account it has been shared with. You can
    #   delete a connection alias only after it is no longer shared with any
    #   accounts or associated with any directories.
    cbor_operation update_connection_alias_permission, "UpdateConnectionAliasPermission", ::AWS::WorkSpaces::UpdateConnectionAliasPermissionRequest, ::AWS::WorkSpaces::UpdateConnectionAliasPermissionResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, OperationNotSupportedException, ResourceAssociatedException, ResourceLimitExceededException, ResourceNotFoundException]

    # Replaces the current rules of the specified IP access control group
    # with the specified rules.
    cbor_operation update_rules_of_ip_group, "UpdateRulesOfIpGroup", ::AWS::WorkSpaces::UpdateRulesOfIpGroupRequest, ::AWS::WorkSpaces::UpdateRulesOfIpGroupResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, ResourceLimitExceededException, ResourceNotFoundException]

    # Updates a WorkSpace bundle with a new image. For more information
    # about updating WorkSpace bundles, see [Update a Custom WorkSpaces
    # Bundle](https://docs.aws.amazon.com/workspaces/latest/adminguide/update-custom-bundle.html).
    #
    # **Important:**
    #
    # Existing WorkSpaces aren't automatically updated when you update the
    # bundle that they're based on. To update existing WorkSpaces that are
    # based on a bundle that you've updated, you must either rebuild the
    # WorkSpaces or delete and recreate them.
    cbor_operation update_workspace_bundle, "UpdateWorkspaceBundle", ::AWS::WorkSpaces::UpdateWorkspaceBundleRequest, ::AWS::WorkSpaces::UpdateWorkspaceBundleResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceNotFoundException, ResourceUnavailableException]

    # Shares or unshares an image with one account in the same Amazon Web
    # Services Region by specifying whether that account has permission to
    # copy the image. If the copy image permission is granted, the image is
    # shared with that account. If the copy image permission is revoked, the
    # image is unshared with the account.
    #
    # After an image has been shared, the recipient account can copy the
    # image to other Regions as needed.
    #
    # In the China (Ningxia) Region, you can copy images only within the
    # same Region.
    #
    # In Amazon Web Services GovCloud (US), to copy images to and from other
    # Regions, contact Amazon Web Services Support.
    #
    # For more information about sharing images, see [Share or Unshare a
    # Custom WorkSpaces
    # Image](https://docs.aws.amazon.com/workspaces/latest/adminguide/share-custom-image.html).
    #
    # **Note:**
    #
    # - To delete an image that has been shared, you must unshare the image
    #   before you delete it.
    # - Sharing Bring Your Own License (BYOL) images across Amazon Web
    #   Services accounts isn't supported at this time in Amazon Web
    #   Services GovCloud (US). To share BYOL images across accounts in
    #   Amazon Web Services GovCloud (US), contact Amazon Web Services
    #   Support.
    cbor_operation update_workspace_image_permission, "UpdateWorkspaceImagePermission", ::AWS::WorkSpaces::UpdateWorkspaceImagePermissionRequest, ::AWS::WorkSpaces::UpdateWorkspaceImagePermissionResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, OperationNotSupportedException, ResourceNotFoundException, ResourceUnavailableException]

    # **Note:**
    #
    # End of support notice: On December 31, 2027, Amazon Web Services will
    # end support for Amazon WorkSpaces Pools. After December 31, 2027, you
    # will no longer be able to access the Amazon WorkSpaces Pools console
    # or Amazon WorkSpaces Pools resources. For more information, see
    # [Amazon WorkSpaces Pools end of
    # support](https://docs.aws.amazon.com/workspaces/latest/adminguide/wsp-pools-end-of-support.html).
    #
    # Updates the specified pool.
    cbor_operation update_workspaces_pool, "UpdateWorkspacesPool", ::AWS::WorkSpaces::UpdateWorkspacesPoolRequest, ::AWS::WorkSpaces::UpdateWorkspacesPoolResponse,
      errors: [AccessDeniedException, InvalidParameterValuesException, InvalidResourceStateException, OperationInProgressException, OperationNotSupportedException, ResourceLimitExceededException, ResourceNotFoundException]

    def describe_application_associations_pages(input : DescribeApplicationAssociationsRequest) : ::Iterator(DescribeApplicationAssociationsResponse)
      Paginators::DescribeApplicationAssociations.new(self, input)
    end

    define_kwargs_overload(:describe_application_associations_pages, DescribeApplicationAssociationsRequest, ::Iterator(DescribeApplicationAssociationsResponse))

    def describe_application_associations_each_item(input : DescribeApplicationAssociationsRequest) : ::Iterator(ApplicationResourceAssociation)
      describe_application_associations_pages(input).flat_map do |page|
        page.associations || ::Array(ApplicationResourceAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_application_associations_each_item, DescribeApplicationAssociationsRequest, ::Iterator(ApplicationResourceAssociation))

    def describe_applications_pages(input : DescribeApplicationsRequest) : ::Iterator(DescribeApplicationsResponse)
      Paginators::DescribeApplications.new(self, input)
    end

    define_kwargs_overload(:describe_applications_pages, DescribeApplicationsRequest, ::Iterator(DescribeApplicationsResponse))

    def describe_applications_each_item(input : DescribeApplicationsRequest) : ::Iterator(WorkSpaceApplication)
      describe_applications_pages(input).flat_map do |page|
        page.applications || ::Array(WorkSpaceApplication?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_applications_each_item, DescribeApplicationsRequest, ::Iterator(WorkSpaceApplication))

    def describe_workspace_bundles_pages(input : DescribeWorkspaceBundlesRequest) : ::Iterator(DescribeWorkspaceBundlesResponse)
      Paginators::DescribeWorkspaceBundles.new(self, input)
    end

    define_kwargs_overload(:describe_workspace_bundles_pages, DescribeWorkspaceBundlesRequest, ::Iterator(DescribeWorkspaceBundlesResponse))

    def describe_workspace_bundles_each_item(input : DescribeWorkspaceBundlesRequest) : ::Iterator(WorkspaceBundle)
      describe_workspace_bundles_pages(input).flat_map do |page|
        page.bundles || ::Array(WorkspaceBundle?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_workspace_bundles_each_item, DescribeWorkspaceBundlesRequest, ::Iterator(WorkspaceBundle))

    def describe_workspace_directories_pages(input : DescribeWorkspaceDirectoriesRequest) : ::Iterator(DescribeWorkspaceDirectoriesResponse)
      Paginators::DescribeWorkspaceDirectories.new(self, input)
    end

    define_kwargs_overload(:describe_workspace_directories_pages, DescribeWorkspaceDirectoriesRequest, ::Iterator(DescribeWorkspaceDirectoriesResponse))

    def describe_workspace_directories_each_item(input : DescribeWorkspaceDirectoriesRequest) : ::Iterator(WorkspaceDirectory)
      describe_workspace_directories_pages(input).flat_map do |page|
        page.directories || ::Array(WorkspaceDirectory?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_workspace_directories_each_item, DescribeWorkspaceDirectoriesRequest, ::Iterator(WorkspaceDirectory))

    def describe_workspaces_pages(input : DescribeWorkspacesRequest) : ::Iterator(DescribeWorkspacesResponse)
      Paginators::DescribeWorkspaces.new(self, input)
    end

    define_kwargs_overload(:describe_workspaces_pages, DescribeWorkspacesRequest, ::Iterator(DescribeWorkspacesResponse))

    def describe_workspaces_each_item(input : DescribeWorkspacesRequest) : ::Iterator(Workspace)
      describe_workspaces_pages(input).flat_map do |page|
        page.workspaces || ::Array(Workspace?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_workspaces_each_item, DescribeWorkspacesRequest, ::Iterator(Workspace))

    def list_account_links_pages(input : ListAccountLinksRequest) : ::Iterator(ListAccountLinksResponse)
      Paginators::ListAccountLinks.new(self, input)
    end

    define_kwargs_overload(:list_account_links_pages, ListAccountLinksRequest, ::Iterator(ListAccountLinksResponse))

    def list_account_links_each_item(input : ListAccountLinksRequest) : ::Iterator(AccountLink)
      list_account_links_pages(input).flat_map do |page|
        page.account_links || ::Array(AccountLink?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_account_links_each_item, ListAccountLinksRequest, ::Iterator(AccountLink))

    def list_account_models_pages(input : ListAccountModelsRequest) : ::Iterator(ListAccountModelsResponse)
      Paginators::ListAccountModels.new(self, input)
    end

    define_kwargs_overload(:list_account_models_pages, ListAccountModelsRequest, ::Iterator(ListAccountModelsResponse))

    def list_account_models_each_item(input : ListAccountModelsRequest) : ::Iterator(AccountModel)
      list_account_models_pages(input).flat_map do |page|
        page.models || ::Array(AccountModel?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_account_models_each_item, ListAccountModelsRequest, ::Iterator(AccountModel))

    def list_agent_enforced_policies_pages(input : ListAgentEnforcedPoliciesRequest) : ::Iterator(ListAgentEnforcedPoliciesResponse)
      Paginators::ListAgentEnforcedPolicies.new(self, input)
    end

    define_kwargs_overload(:list_agent_enforced_policies_pages, ListAgentEnforcedPoliciesRequest, ::Iterator(ListAgentEnforcedPoliciesResponse))

    def list_agent_enforced_policies_each_item(input : ListAgentEnforcedPoliciesRequest) : ::Iterator(AgentEnforcedPolicyListSummary)
      list_agent_enforced_policies_pages(input).flat_map do |page|
        page.policy_summaries || ::Array(AgentEnforcedPolicyListSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_enforced_policies_each_item, ListAgentEnforcedPoliciesRequest, ::Iterator(AgentEnforcedPolicyListSummary))

    def list_agentic_connectors_pages(input : ListAgenticConnectorsRequest) : ::Iterator(ListAgenticConnectorsResponse)
      Paginators::ListAgenticConnectors.new(self, input)
    end

    define_kwargs_overload(:list_agentic_connectors_pages, ListAgenticConnectorsRequest, ::Iterator(ListAgenticConnectorsResponse))

    def list_agentic_connectors_each_item(input : ListAgenticConnectorsRequest) : ::Iterator(AgenticConnectorSummary)
      list_agentic_connectors_pages(input).flat_map do |page|
        page.agentic_connector_summaries || ::Array(AgenticConnectorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agentic_connectors_each_item, ListAgenticConnectorsRequest, ::Iterator(AgenticConnectorSummary))

    def list_agentic_contexts_pages(input : ListAgenticContextsRequest) : ::Iterator(ListAgenticContextsResponse)
      Paginators::ListAgenticContexts.new(self, input)
    end

    define_kwargs_overload(:list_agentic_contexts_pages, ListAgenticContextsRequest, ::Iterator(ListAgenticContextsResponse))

    def list_agentic_contexts_each_item(input : ListAgenticContextsRequest) : ::Iterator(AgenticContextSummary)
      list_agentic_contexts_pages(input).flat_map do |page|
        page.agentic_context_summaries || ::Array(AgenticContextSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agentic_contexts_each_item, ListAgenticContextsRequest, ::Iterator(AgenticContextSummary))

    def list_agentic_persona_configurations_pages(input : ListAgenticPersonaConfigurationsRequest) : ::Iterator(ListAgenticPersonaConfigurationsResponse)
      Paginators::ListAgenticPersonaConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_agentic_persona_configurations_pages, ListAgenticPersonaConfigurationsRequest, ::Iterator(ListAgenticPersonaConfigurationsResponse))

    def list_agentic_persona_configurations_each_item(input : ListAgenticPersonaConfigurationsRequest) : ::Iterator(AgenticPersonaConfigurationSummary)
      list_agentic_persona_configurations_pages(input).flat_map do |page|
        page.agentic_persona_configuration_summaries || ::Array(AgenticPersonaConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agentic_persona_configurations_each_item, ListAgenticPersonaConfigurationsRequest, ::Iterator(AgenticPersonaConfigurationSummary))

    def list_supported_models_pages(input : ListSupportedModelsRequest) : ::Iterator(ListSupportedModelsResponse)
      Paginators::ListSupportedModels.new(self, input)
    end

    define_kwargs_overload(:list_supported_models_pages, ListSupportedModelsRequest, ::Iterator(ListSupportedModelsResponse))

    def list_supported_models_each_item(input : ListSupportedModelsRequest) : ::Iterator(ModelSummary)
      list_supported_models_pages(input).flat_map do |page|
        page.model_summaries || ::Array(ModelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_supported_models_each_item, ListSupportedModelsRequest, ::Iterator(ModelSummary))

    def list_workspace_enforced_policies_pages(input : ListWorkspaceEnforcedPoliciesRequest) : ::Iterator(ListWorkspaceEnforcedPoliciesResponse)
      Paginators::ListWorkspaceEnforcedPolicies.new(self, input)
    end

    define_kwargs_overload(:list_workspace_enforced_policies_pages, ListWorkspaceEnforcedPoliciesRequest, ::Iterator(ListWorkspaceEnforcedPoliciesResponse))

    def list_workspace_enforced_policies_each_item(input : ListWorkspaceEnforcedPoliciesRequest) : ::Iterator(WorkspaceEnforcedPolicyListSummary)
      list_workspace_enforced_policies_pages(input).flat_map do |page|
        page.policy_summaries || ::Array(WorkspaceEnforcedPolicyListSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workspace_enforced_policies_each_item, ListWorkspaceEnforcedPoliciesRequest, ::Iterator(WorkspaceEnforcedPolicyListSummary))
    OPERATIONS = {
      {name: :accept_account_link_invitation, input: AcceptAccountLinkInvitationRequest, output: AcceptAccountLinkInvitationResponse, kind: :request},
      {name: :associate_account_models, input: AssociateAccountModelsRequest, output: AssociateAccountModelsResponse, kind: :request},
      {name: :associate_agent_enforced_policy, input: AssociateAgentEnforcedPolicyRequest, output: AssociateAgentEnforcedPolicyResponse, kind: :request},
      {name: :associate_connection_alias, input: AssociateConnectionAliasRequest, output: AssociateConnectionAliasResponse, kind: :request},
      {name: :associate_ip_groups, input: AssociateIpGroupsRequest, output: AssociateIpGroupsResponse, kind: :request},
      {name: :associate_workspace_agentic_connectors, input: AssociateWorkspaceAgenticConnectorsRequest, output: AssociateWorkspaceAgenticConnectorsResponse, kind: :request},
      {name: :associate_workspace_agentic_contexts, input: AssociateWorkspaceAgenticContextsRequest, output: AssociateWorkspaceAgenticContextsResponse, kind: :request},
      {name: :associate_workspace_application, input: AssociateWorkspaceApplicationRequest, output: AssociateWorkspaceApplicationResponse, kind: :request},
      {name: :associate_workspace_enforced_policy, input: AssociateWorkspaceEnforcedPolicyRequest, output: AssociateWorkspaceEnforcedPolicyResponse, kind: :request},
      {name: :associate_workspace_models, input: AssociateWorkspaceModelsRequest, output: AssociateWorkspaceModelsResponse, kind: :request},
      {name: :authorize_ip_rules, input: AuthorizeIpRulesRequest, output: AuthorizeIpRulesResponse, kind: :request},
      {name: :batch_get_agent_enforced_policy, input: BatchGetAgentEnforcedPolicyRequest, output: BatchGetAgentEnforcedPolicyResponse, kind: :request},
      {name: :batch_get_agentic_connector, input: BatchGetAgenticConnectorRequest, output: BatchGetAgenticConnectorResponse, kind: :request},
      {name: :batch_get_agentic_context_metadata, input: BatchGetAgenticContextMetadataRequest, output: BatchGetAgenticContextMetadataResponse, kind: :request},
      {name: :batch_get_agentic_persona_configuration, input: BatchGetAgenticPersonaConfigurationRequest, output: BatchGetAgenticPersonaConfigurationResponse, kind: :request},
      {name: :batch_get_agent_runtime, input: BatchGetAgentRuntimeRequest, output: BatchGetAgentRuntimeResponse, kind: :request},
      {name: :batch_get_model, input: BatchGetModelRequest, output: BatchGetModelResponse, kind: :request},
      {name: :batch_get_workspace_enforced_policy, input: BatchGetWorkspaceEnforcedPolicyRequest, output: BatchGetWorkspaceEnforcedPolicyResponse, kind: :request},
      {name: :copy_workspace_image, input: CopyWorkspaceImageRequest, output: CopyWorkspaceImageResponse, kind: :request},
      {name: :create_account_link_invitation, input: CreateAccountLinkInvitationRequest, output: CreateAccountLinkInvitationResponse, kind: :request},
      {name: :create_agent_enforced_policy, input: CreateAgentEnforcedPolicyRequest, output: CreateAgentEnforcedPolicyResponse, kind: :request},
      {name: :create_agentic_context, input: CreateAgenticContextRequest, output: CreateAgenticContextResponse, kind: :request},
      {name: :create_agentic_persona_configuration, input: CreateAgenticPersonaConfigurationRequest, output: CreateAgenticPersonaConfigurationResponse, kind: :request},
      {name: :create_connect_client_add_in, input: CreateConnectClientAddInRequest, output: CreateConnectClientAddInResponse, kind: :request},
      {name: :create_connection_alias, input: CreateConnectionAliasRequest, output: CreateConnectionAliasResponse, kind: :request},
      {name: :create_ip_group, input: CreateIpGroupRequest, output: CreateIpGroupResponse, kind: :request},
      {name: :create_standby_workspaces, input: CreateStandbyWorkspacesRequest, output: CreateStandbyWorkspacesResponse, kind: :request},
      {name: :create_tags, input: CreateTagsRequest, output: CreateTagsResponse, kind: :request},
      {name: :create_updated_workspace_image, input: CreateUpdatedWorkspaceImageRequest, output: CreateUpdatedWorkspaceImageResponse, kind: :request},
      {name: :create_workspace_bundle, input: CreateWorkspaceBundleRequest, output: CreateWorkspaceBundleResponse, kind: :request},
      {name: :create_workspace_enforced_policy, input: CreateWorkspaceEnforcedPolicyRequest, output: CreateWorkspaceEnforcedPolicyResponse, kind: :request},
      {name: :create_workspace_image, input: CreateWorkspaceImageRequest, output: CreateWorkspaceImageResponse, kind: :request},
      {name: :create_workspaces, input: CreateWorkspacesRequest, output: CreateWorkspacesResponse, kind: :request},
      {name: :create_workspaces_pool, input: CreateWorkspacesPoolRequest, output: CreateWorkspacesPoolResponse, kind: :request},
      {name: :delete_account_link_invitation, input: DeleteAccountLinkInvitationRequest, output: DeleteAccountLinkInvitationResponse, kind: :request},
      {name: :delete_agent_enforced_policy, input: DeleteAgentEnforcedPolicyRequest, output: DeleteAgentEnforcedPolicyResponse, kind: :request},
      {name: :delete_agentic_context, input: DeleteAgenticContextRequest, output: DeleteAgenticContextResponse, kind: :request},
      {name: :delete_agentic_persona_configuration, input: DeleteAgenticPersonaConfigurationRequest, output: DeleteAgenticPersonaConfigurationResponse, kind: :request},
      {name: :delete_client_branding, input: DeleteClientBrandingRequest, output: DeleteClientBrandingResponse, kind: :request},
      {name: :delete_connect_client_add_in, input: DeleteConnectClientAddInRequest, output: DeleteConnectClientAddInResponse, kind: :request},
      {name: :delete_connection_alias, input: DeleteConnectionAliasRequest, output: DeleteConnectionAliasResponse, kind: :request},
      {name: :delete_ip_group, input: DeleteIpGroupRequest, output: DeleteIpGroupResponse, kind: :request},
      {name: :delete_tags, input: DeleteTagsRequest, output: DeleteTagsResponse, kind: :request},
      {name: :delete_workspace_bundle, input: DeleteWorkspaceBundleRequest, output: DeleteWorkspaceBundleResponse, kind: :request},
      {name: :delete_workspace_enforced_policy, input: DeleteWorkspaceEnforcedPolicyRequest, output: DeleteWorkspaceEnforcedPolicyResponse, kind: :request},
      {name: :delete_workspace_image, input: DeleteWorkspaceImageRequest, output: DeleteWorkspaceImageResponse, kind: :request},
      {name: :deploy_workspace_applications, input: DeployWorkspaceApplicationsRequest, output: DeployWorkspaceApplicationsResponse, kind: :request},
      {name: :deregister_workspace_directory, input: DeregisterWorkspaceDirectoryRequest, output: DeregisterWorkspaceDirectoryResponse, kind: :request},
      {name: :describe_account, input: DescribeAccountRequest, output: DescribeAccountResponse, kind: :request},
      {name: :describe_account_modifications, input: DescribeAccountModificationsRequest, output: DescribeAccountModificationsResponse, kind: :request},
      {name: :describe_application_associations, input: DescribeApplicationAssociationsRequest, output: DescribeApplicationAssociationsResponse, kind: :request},
      {name: :describe_applications, input: DescribeApplicationsRequest, output: DescribeApplicationsResponse, kind: :request},
      {name: :describe_bundle_associations, input: DescribeBundleAssociationsRequest, output: DescribeBundleAssociationsResponse, kind: :request},
      {name: :describe_client_branding, input: DescribeClientBrandingRequest, output: DescribeClientBrandingResponse, kind: :request},
      {name: :describe_client_properties, input: DescribeClientPropertiesRequest, output: DescribeClientPropertiesResponse, kind: :request},
      {name: :describe_connect_client_add_ins, input: DescribeConnectClientAddInsRequest, output: DescribeConnectClientAddInsResponse, kind: :request},
      {name: :describe_connection_aliases, input: DescribeConnectionAliasesRequest, output: DescribeConnectionAliasesResponse, kind: :request},
      {name: :describe_connection_alias_permissions, input: DescribeConnectionAliasPermissionsRequest, output: DescribeConnectionAliasPermissionsResponse, kind: :request},
      {name: :describe_custom_workspace_image_import, input: DescribeCustomWorkspaceImageImportRequest, output: DescribeCustomWorkspaceImageImportResponse, kind: :request},
      {name: :describe_image_associations, input: DescribeImageAssociationsRequest, output: DescribeImageAssociationsResponse, kind: :request},
      {name: :describe_ip_groups, input: DescribeIpGroupsRequest, output: DescribeIpGroupsResponse, kind: :request},
      {name: :describe_tags, input: DescribeTagsRequest, output: DescribeTagsResponse, kind: :request},
      {name: :describe_workspace_associations, input: DescribeWorkspaceAssociationsRequest, output: DescribeWorkspaceAssociationsResponse, kind: :request},
      {name: :describe_workspace_bundles, input: DescribeWorkspaceBundlesRequest, output: DescribeWorkspaceBundlesResponse, kind: :request},
      {name: :describe_workspace_directories, input: DescribeWorkspaceDirectoriesRequest, output: DescribeWorkspaceDirectoriesResponse, kind: :request},
      {name: :describe_workspace_image_permissions, input: DescribeWorkspaceImagePermissionsRequest, output: DescribeWorkspaceImagePermissionsResponse, kind: :request},
      {name: :describe_workspace_images, input: DescribeWorkspaceImagesRequest, output: DescribeWorkspaceImagesResponse, kind: :request},
      {name: :describe_workspaces, input: DescribeWorkspacesRequest, output: DescribeWorkspacesResponse, kind: :request},
      {name: :describe_workspaces_connection_status, input: DescribeWorkspacesConnectionStatusRequest, output: DescribeWorkspacesConnectionStatusResponse, kind: :request},
      {name: :describe_workspace_snapshots, input: DescribeWorkspaceSnapshotsRequest, output: DescribeWorkspaceSnapshotsResponse, kind: :request},
      {name: :describe_workspaces_pools, input: DescribeWorkspacesPoolsRequest, output: DescribeWorkspacesPoolsResponse, kind: :request},
      {name: :describe_workspaces_pool_sessions, input: DescribeWorkspacesPoolSessionsRequest, output: DescribeWorkspacesPoolSessionsResponse, kind: :request},
      {name: :disassociate_account_models, input: DisassociateAccountModelsRequest, output: DisassociateAccountModelsResponse, kind: :request},
      {name: :disassociate_connection_alias, input: DisassociateConnectionAliasRequest, output: DisassociateConnectionAliasResponse, kind: :request},
      {name: :disassociate_ip_groups, input: DisassociateIpGroupsRequest, output: DisassociateIpGroupsResponse, kind: :request},
      {name: :disassociate_workspace_agentic_connectors, input: DisassociateWorkspaceAgenticConnectorsRequest, output: DisassociateWorkspaceAgenticConnectorsResponse, kind: :request},
      {name: :disassociate_workspace_agentic_contexts, input: DisassociateWorkspaceAgenticContextsRequest, output: DisassociateWorkspaceAgenticContextsResponse, kind: :request},
      {name: :disassociate_workspace_application, input: DisassociateWorkspaceApplicationRequest, output: DisassociateWorkspaceApplicationResponse, kind: :request},
      {name: :disassociate_workspace_models, input: DisassociateWorkspaceModelsRequest, output: DisassociateWorkspaceModelsResponse, kind: :request},
      {name: :get_account_link, input: GetAccountLinkRequest, output: GetAccountLinkResponse, kind: :request},
      {name: :get_agentic_account_setup, input: GetAgenticAccountSetupRequest, output: GetAgenticAccountSetupResponse, kind: :request},
      {name: :get_agentic_context, input: GetAgenticContextRequest, output: GetAgenticContextResponse, kind: :request},
      {name: :get_agentic_workspace_configuration, input: GetAgenticWorkspaceConfigurationRequest, output: GetAgenticWorkspaceConfigurationResponse, kind: :request},
      {name: :import_client_branding, input: ImportClientBrandingRequest, output: ImportClientBrandingResponse, kind: :request},
      {name: :import_custom_workspace_image, input: ImportCustomWorkspaceImageRequest, output: ImportCustomWorkspaceImageResponse, kind: :request},
      {name: :import_workspace_image, input: ImportWorkspaceImageRequest, output: ImportWorkspaceImageResponse, kind: :request},
      {name: :list_account_links, input: ListAccountLinksRequest, output: ListAccountLinksResponse, kind: :request},
      {name: :list_account_models, input: ListAccountModelsRequest, output: ListAccountModelsResponse, kind: :request},
      {name: :list_agent_enforced_policies, input: ListAgentEnforcedPoliciesRequest, output: ListAgentEnforcedPoliciesResponse, kind: :request},
      {name: :list_agentic_connectors, input: ListAgenticConnectorsRequest, output: ListAgenticConnectorsResponse, kind: :request},
      {name: :list_agentic_contexts, input: ListAgenticContextsRequest, output: ListAgenticContextsResponse, kind: :request},
      {name: :list_agentic_persona_configurations, input: ListAgenticPersonaConfigurationsRequest, output: ListAgenticPersonaConfigurationsResponse, kind: :request},
      {name: :list_available_management_cidr_ranges, input: ListAvailableManagementCidrRangesRequest, output: ListAvailableManagementCidrRangesResponse, kind: :request},
      {name: :list_supported_models, input: ListSupportedModelsRequest, output: ListSupportedModelsResponse, kind: :request},
      {name: :list_workspace_enforced_policies, input: ListWorkspaceEnforcedPoliciesRequest, output: ListWorkspaceEnforcedPoliciesResponse, kind: :request},
      {name: :migrate_workspace, input: MigrateWorkspaceRequest, output: MigrateWorkspaceResponse, kind: :request},
      {name: :modify_account, input: ModifyAccountRequest, output: ModifyAccountResponse, kind: :request},
      {name: :modify_certificate_based_auth_properties, input: ModifyCertificateBasedAuthPropertiesRequest, output: ModifyCertificateBasedAuthPropertiesResponse, kind: :request},
      {name: :modify_client_properties, input: ModifyClientPropertiesRequest, output: ModifyClientPropertiesResponse, kind: :request},
      {name: :modify_endpoint_encryption_mode, input: ModifyEndpointEncryptionModeRequest, output: ModifyEndpointEncryptionModeResponse, kind: :request},
      {name: :modify_saml_properties, input: ModifySamlPropertiesRequest, output: ModifySamlPropertiesResponse, kind: :request},
      {name: :modify_selfservice_permissions, input: ModifySelfservicePermissionsRequest, output: ModifySelfservicePermissionsResponse, kind: :request},
      {name: :modify_streaming_properties, input: ModifyStreamingPropertiesRequest, output: ModifyStreamingPropertiesResponse, kind: :request},
      {name: :modify_workspace_access_properties, input: ModifyWorkspaceAccessPropertiesRequest, output: ModifyWorkspaceAccessPropertiesResponse, kind: :request},
      {name: :modify_workspace_creation_properties, input: ModifyWorkspaceCreationPropertiesRequest, output: ModifyWorkspaceCreationPropertiesResponse, kind: :request},
      {name: :modify_workspace_iam_properties, input: ModifyWorkspaceIamPropertiesRequest, output: ModifyWorkspaceIamPropertiesResponse, kind: :request},
      {name: :modify_workspace_properties, input: ModifyWorkspacePropertiesRequest, output: ModifyWorkspacePropertiesResponse, kind: :request},
      {name: :modify_workspace_state, input: ModifyWorkspaceStateRequest, output: ModifyWorkspaceStateResponse, kind: :request},
      {name: :reboot_workspaces, input: RebootWorkspacesRequest, output: RebootWorkspacesResponse, kind: :request},
      {name: :rebuild_workspaces, input: RebuildWorkspacesRequest, output: RebuildWorkspacesResponse, kind: :request},
      {name: :register_workspace_directory, input: RegisterWorkspaceDirectoryRequest, output: RegisterWorkspaceDirectoryResponse, kind: :request},
      {name: :reject_account_link_invitation, input: RejectAccountLinkInvitationRequest, output: RejectAccountLinkInvitationResponse, kind: :request},
      {name: :restore_workspace, input: RestoreWorkspaceRequest, output: RestoreWorkspaceResponse, kind: :request},
      {name: :revoke_ip_rules, input: RevokeIpRulesRequest, output: RevokeIpRulesResponse, kind: :request},
      {name: :start_agentic_account_setup, input: StartAgenticAccountSetupRequest, output: StartAgenticAccountSetupResponse, kind: :request},
      {name: :start_workspaces, input: StartWorkspacesRequest, output: StartWorkspacesResponse, kind: :request},
      {name: :start_workspaces_pool, input: StartWorkspacesPoolRequest, output: StartWorkspacesPoolResponse, kind: :request},
      {name: :stop_workspaces, input: StopWorkspacesRequest, output: StopWorkspacesResponse, kind: :request},
      {name: :stop_workspaces_pool, input: StopWorkspacesPoolRequest, output: StopWorkspacesPoolResponse, kind: :request},
      {name: :terminate_workspaces, input: TerminateWorkspacesRequest, output: TerminateWorkspacesResponse, kind: :request},
      {name: :terminate_workspaces_pool, input: TerminateWorkspacesPoolRequest, output: TerminateWorkspacesPoolResponse, kind: :request},
      {name: :terminate_workspaces_pool_session, input: TerminateWorkspacesPoolSessionRequest, output: TerminateWorkspacesPoolSessionResponse, kind: :request},
      {name: :update_agentic_connector_activation_status, input: UpdateAgenticConnectorActivationStatusRequest, output: UpdateAgenticConnectorActivationStatusResponse, kind: :request},
      {name: :update_connect_client_add_in, input: UpdateConnectClientAddInRequest, output: UpdateConnectClientAddInResponse, kind: :request},
      {name: :update_connection_alias_permission, input: UpdateConnectionAliasPermissionRequest, output: UpdateConnectionAliasPermissionResponse, kind: :request},
      {name: :update_rules_of_ip_group, input: UpdateRulesOfIpGroupRequest, output: UpdateRulesOfIpGroupResponse, kind: :request},
      {name: :update_workspace_bundle, input: UpdateWorkspaceBundleRequest, output: UpdateWorkspaceBundleResponse, kind: :request},
      {name: :update_workspace_image_permission, input: UpdateWorkspaceImagePermissionRequest, output: UpdateWorkspaceImagePermissionResponse, kind: :request},
      {name: :update_workspaces_pool, input: UpdateWorkspacesPoolRequest, output: UpdateWorkspacesPoolResponse, kind: :request},
    }
  end
end
