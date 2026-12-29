require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::RAM
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("ram", config, sdk_id: "RAM")
    end

    # Accepts an invitation to a resource share from another Amazon Web
    # Services account. After you accept the invitation, the resources
    # included in the resource share are available to interact with in the
    # relevant Amazon Web Services Management Consoles and tools.
    rest_operation accept_resource_share_invitation, "AcceptResourceShareInvitation", ::AWS::RAM::AcceptResourceShareInvitationRequest, ::AWS::RAM::AcceptResourceShareInvitationResponse, "POST", "/acceptresourceshareinvitation",
      body: input.to_json, content_type: "application/json",
      errors: [IdempotentParameterMismatchException, InvalidClientTokenException, MalformedArnException, OperationNotPermittedException, ResourceShareInvitationAlreadyAcceptedException, ResourceShareInvitationAlreadyRejectedException, ResourceShareInvitationArnNotFoundException, ResourceShareInvitationExpiredException, ServerInternalException, ServiceUnavailableException]

    # Adds the specified list of principals, resources, and source
    # constraints to a resource share. Principals that already have access
    # to this resource share immediately receive access to the added
    # resources. Newly added principals immediately receive access to the
    # resources shared in this resource share.
    rest_operation associate_resource_share, "AssociateResourceShare", ::AWS::RAM::AssociateResourceShareRequest, ::AWS::RAM::AssociateResourceShareResponse, "POST", "/associateresourceshare",
      body: input.to_json, content_type: "application/json",
      errors: [IdempotentParameterMismatchException, InvalidClientTokenException, InvalidParameterException, InvalidStateTransitionException, MalformedArnException, OperationNotPermittedException, ResourceShareLimitExceededException, ServerInternalException, ServiceUnavailableException, ThrottlingException, UnknownResourceException]

    # Adds or replaces the RAM permission for a resource type included in a
    # resource share. You can have exactly one permission associated with
    # each resource type in the resource share. You can add a new RAM
    # permission only if there are currently no resources of that resource
    # type currently in the resource share.
    rest_operation associate_resource_share_permission, "AssociateResourceSharePermission", ::AWS::RAM::AssociateResourceSharePermissionRequest, ::AWS::RAM::AssociateResourceSharePermissionResponse, "POST", "/associateresourcesharepermission",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidClientTokenException, InvalidParameterException, MalformedArnException, OperationNotPermittedException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # Creates a customer managed permission for a specified resource type
    # that you can attach to resource shares. It is created in the Amazon
    # Web Services Region in which you call the operation.
    rest_operation create_permission, "CreatePermission", ::AWS::RAM::CreatePermissionRequest, ::AWS::RAM::CreatePermissionResponse, "POST", "/createpermission",
      body: input.to_json, content_type: "application/json",
      errors: [IdempotentParameterMismatchException, InvalidClientTokenException, InvalidParameterException, InvalidPolicyException, MalformedPolicyTemplateException, OperationNotPermittedException, PermissionAlreadyExistsException, PermissionLimitExceededException, ServerInternalException, ServiceUnavailableException]

    # Creates a new version of the specified customer managed permission.
    # The new version is automatically set as the default version of the
    # customer managed permission. New resource shares automatically use the
    # default permission. Existing resource shares continue to use their
    # original permission versions, but you can use
    # ReplacePermissionAssociations to update them.
    #
    # If the specified customer managed permission already has the maximum
    # of 5 versions, then you must delete one of the existing versions
    # before you can create a new one.
    rest_operation create_permission_version, "CreatePermissionVersion", ::AWS::RAM::CreatePermissionVersionRequest, ::AWS::RAM::CreatePermissionVersionResponse, "POST", "/createpermissionversion",
      body: input.to_json, content_type: "application/json",
      errors: [IdempotentParameterMismatchException, InvalidClientTokenException, InvalidParameterException, InvalidPolicyException, MalformedArnException, MalformedPolicyTemplateException, OperationNotPermittedException, PermissionVersionsLimitExceededException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # Creates a resource share. You can provide a list of the [Amazon
    # Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # for the resources that you want to share, a list of principals you
    # want to share the resources with, the permissions to grant those
    # principals, and optionally source constraints to enhance security for
    # service principal sharing.
    #
    # **Note:**
    #
    # Sharing a resource makes it available for use by principals outside of
    # the Amazon Web Services account that created the resource. Sharing
    # doesn't change any permissions or quotas that apply to the resource in
    # the account that created it.
    rest_operation create_resource_share, "CreateResourceShare", ::AWS::RAM::CreateResourceShareRequest, ::AWS::RAM::CreateResourceShareResponse, "POST", "/createresourceshare",
      body: input.to_json, content_type: "application/json",
      errors: [IdempotentParameterMismatchException, InvalidClientTokenException, InvalidParameterException, InvalidStateTransitionException, MalformedArnException, OperationNotPermittedException, ResourceShareLimitExceededException, ServerInternalException, ServiceUnavailableException, TagLimitExceededException, TagPolicyViolationException, ThrottlingException, UnknownResourceException]

    # Deletes the specified customer managed permission in the Amazon Web
    # Services Region in which you call this operation. You can delete a
    # customer managed permission only if it isn't attached to any resource
    # share. The operation deletes all versions associated with the customer
    # managed permission.
    rest_operation delete_permission, "DeletePermission", ::AWS::RAM::DeletePermissionRequest, ::AWS::RAM::DeletePermissionResponse, "DELETE", "/deletepermission",
      errors: [IdempotentParameterMismatchException, InvalidClientTokenException, MalformedArnException, OperationNotPermittedException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # Deletes one version of a customer managed permission. The version you
    # specify must not be attached to any resource share and must not be the
    # default version for the permission.
    #
    # If a customer managed permission has the maximum of 5 versions, then
    # you must delete at least one version before you can create another.
    rest_operation delete_permission_version, "DeletePermissionVersion", ::AWS::RAM::DeletePermissionVersionRequest, ::AWS::RAM::DeletePermissionVersionResponse, "DELETE", "/deletepermissionversion",
      errors: [IdempotentParameterMismatchException, InvalidClientTokenException, InvalidParameterException, MalformedArnException, OperationNotPermittedException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # Deletes the specified resource share.
    #
    # **Important:**
    #
    # This doesn't delete any of the resources that were associated with the
    # resource share; it only stops the sharing of those resources through
    # this resource share.
    rest_operation delete_resource_share, "DeleteResourceShare", ::AWS::RAM::DeleteResourceShareRequest, ::AWS::RAM::DeleteResourceShareResponse, "DELETE", "/deleteresourceshare",
      errors: [IdempotentParameterMismatchException, InvalidClientTokenException, InvalidParameterException, InvalidStateTransitionException, MalformedArnException, OperationNotPermittedException, ServerInternalException, ServiceUnavailableException, ThrottlingException, UnknownResourceException]

    # Removes the specified principals, resources, or source constraints
    # from participating in the specified resource share.
    rest_operation disassociate_resource_share, "DisassociateResourceShare", ::AWS::RAM::DisassociateResourceShareRequest, ::AWS::RAM::DisassociateResourceShareResponse, "POST", "/disassociateresourceshare",
      body: input.to_json, content_type: "application/json",
      errors: [IdempotentParameterMismatchException, InvalidClientTokenException, InvalidParameterException, InvalidStateTransitionException, MalformedArnException, OperationNotPermittedException, ResourceShareLimitExceededException, ServerInternalException, ServiceUnavailableException, ThrottlingException, UnknownResourceException]

    # Removes a managed permission from a resource share. Permission changes
    # take effect immediately. You can remove a managed permission from a
    # resource share only if there are currently no resources of the
    # relevant resource type currently attached to the resource share.
    rest_operation disassociate_resource_share_permission, "DisassociateResourceSharePermission", ::AWS::RAM::DisassociateResourceSharePermissionRequest, ::AWS::RAM::DisassociateResourceSharePermissionResponse, "POST", "/disassociateresourcesharepermission",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidClientTokenException, InvalidParameterException, InvalidStateTransitionException, MalformedArnException, OperationNotPermittedException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # Enables resource sharing within your organization in Organizations.
    # This operation creates a service-linked role called
    # `AWSServiceRoleForResourceAccessManager` that has the IAM managed
    # policy named AWSResourceAccessManagerServiceRolePolicy attached. This
    # role permits RAM to retrieve information about the organization and
    # its structure. This lets you share resources with all of the accounts
    # in the calling account's organization by specifying the organization
    # ID, or all of the accounts in an organizational unit (OU) by
    # specifying the OU ID. Until you enable sharing within the
    # organization, you can specify only individual Amazon Web Services
    # accounts, or for supported resource types, IAM roles and users.
    #
    # You must call this operation from an IAM role or user in the
    # organization's management account.
    rest_operation enable_sharing_with_aws_organization, "EnableSharingWithAwsOrganization", ::AWS::RAM::EnableSharingWithAwsOrganizationRequest, ::AWS::RAM::EnableSharingWithAwsOrganizationResponse, "POST", "/enablesharingwithawsorganization",
      errors: [OperationNotPermittedException, ServerInternalException, ServiceUnavailableException]

    # Retrieves the contents of a managed permission in JSON format.
    #
    # If the permission has template parameters, you can include the
    # `permissionTemplateParameters` parameter in your request. The
    # operation then renders the returned policy with the specified values
    # in place of the template parameter placeholders. If you omit
    # `permissionTemplateParameters`, the operation returns the raw policy
    # template with `@{parameterName}` placeholders unchanged.
    rest_operation get_permission, "GetPermission", ::AWS::RAM::GetPermissionRequest, ::AWS::RAM::GetPermissionResponse, "POST", "/getpermission",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, MalformedArnException, OperationNotPermittedException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # Retrieves the resource policies for the specified resources that you
    # own and have shared.
    #
    # **Note:**
    #
    # Always check the `NextToken` response parameter for a `null` value
    # when calling a paginated operation. These operations can occasionally
    # return an empty set of results even when there are more results
    # available. The `NextToken` response parameter value is `null` *only*
    # when there are no more results to display.
    rest_operation get_resource_policies, "GetResourcePolicies", ::AWS::RAM::GetResourcePoliciesRequest, ::AWS::RAM::GetResourcePoliciesResponse, "POST", "/getresourcepolicies",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidNextTokenException, InvalidParameterException, MalformedArnException, ResourceArnNotFoundException, ServerInternalException, ServiceUnavailableException]

    # Retrieves the lists of resources and principals that associated for
    # resource shares that you own.
    #
    # **Note:**
    #
    # Always check the `NextToken` response parameter for a `null` value
    # when calling a paginated operation. These operations can occasionally
    # return an empty set of results even when there are more results
    # available. The `NextToken` response parameter value is `null` *only*
    # when there are no more results to display.
    rest_operation get_resource_share_associations, "GetResourceShareAssociations", ::AWS::RAM::GetResourceShareAssociationsRequest, ::AWS::RAM::GetResourceShareAssociationsResponse, "POST", "/getresourceshareassociations",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidNextTokenException, InvalidParameterException, MalformedArnException, OperationNotPermittedException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # Retrieves details about invitations that you have received for
    # resource shares.
    #
    # **Note:**
    #
    # Always check the `NextToken` response parameter for a `null` value
    # when calling a paginated operation. These operations can occasionally
    # return an empty set of results even when there are more results
    # available. The `NextToken` response parameter value is `null` *only*
    # when there are no more results to display.
    rest_operation get_resource_share_invitations, "GetResourceShareInvitations", ::AWS::RAM::GetResourceShareInvitationsRequest, ::AWS::RAM::GetResourceShareInvitationsResponse, "POST", "/getresourceshareinvitations",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidMaxResultsException, InvalidNextTokenException, InvalidParameterException, MalformedArnException, ResourceShareInvitationArnNotFoundException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # Retrieves details about the resource shares that you own or that are
    # shared with you.
    #
    # **Note:**
    #
    # Always check the `NextToken` response parameter for a `null` value
    # when calling a paginated operation. These operations can occasionally
    # return an empty set of results even when there are more results
    # available. The `NextToken` response parameter value is `null` *only*
    # when there are no more results to display.
    rest_operation get_resource_shares, "GetResourceShares", ::AWS::RAM::GetResourceSharesRequest, ::AWS::RAM::GetResourceSharesResponse, "POST", "/getresourceshares",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidNextTokenException, InvalidParameterException, MalformedArnException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # Lists the resources in a resource share that is shared with you but
    # for which the invitation is still `PENDING`. That means that you
    # haven't accepted or rejected the invitation and the invitation hasn't
    # expired.
    #
    # **Note:**
    #
    # Always check the `NextToken` response parameter for a `null` value
    # when calling a paginated operation. These operations can occasionally
    # return an empty set of results even when there are more results
    # available. The `NextToken` response parameter value is `null` *only*
    # when there are no more results to display.
    rest_operation list_pending_invitation_resources, "ListPendingInvitationResources", ::AWS::RAM::ListPendingInvitationResourcesRequest, ::AWS::RAM::ListPendingInvitationResourcesResponse, "POST", "/listpendinginvitationresources",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidNextTokenException, InvalidParameterException, MalformedArnException, MissingRequiredParameterException, ResourceShareInvitationAlreadyRejectedException, ResourceShareInvitationArnNotFoundException, ResourceShareInvitationExpiredException, ServerInternalException, ServiceUnavailableException]

    # Lists information about the managed permission and its associations to
    # any resource shares that use this managed permission. This lets you
    # see which resource shares use which versions of the specified managed
    # permission.
    #
    # **Note:**
    #
    # Always check the `NextToken` response parameter for a `null` value
    # when calling a paginated operation. These operations can occasionally
    # return an empty set of results even when there are more results
    # available. The `NextToken` response parameter value is `null` *only*
    # when there are no more results to display.
    rest_operation list_permission_associations, "ListPermissionAssociations", ::AWS::RAM::ListPermissionAssociationsRequest, ::AWS::RAM::ListPermissionAssociationsResponse, "POST", "/listpermissionassociations",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidNextTokenException, InvalidParameterException, MalformedArnException, ServerInternalException, ServiceUnavailableException]

    # Retrieves a list of available RAM permissions that you can use for the
    # supported resource types.
    #
    # **Note:**
    #
    # Always check the `NextToken` response parameter for a `null` value
    # when calling a paginated operation. These operations can occasionally
    # return an empty set of results even when there are more results
    # available. The `NextToken` response parameter value is `null` *only*
    # when there are no more results to display.
    rest_operation list_permissions, "ListPermissions", ::AWS::RAM::ListPermissionsRequest, ::AWS::RAM::ListPermissionsResponse, "POST", "/listpermissions",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidNextTokenException, InvalidParameterException, OperationNotPermittedException, ServerInternalException, ServiceUnavailableException]

    # Lists the available versions of the specified RAM permission.
    #
    # **Note:**
    #
    # Always check the `NextToken` response parameter for a `null` value
    # when calling a paginated operation. These operations can occasionally
    # return an empty set of results even when there are more results
    # available. The `NextToken` response parameter value is `null` *only*
    # when there are no more results to display.
    rest_operation list_permission_versions, "ListPermissionVersions", ::AWS::RAM::ListPermissionVersionsRequest, ::AWS::RAM::ListPermissionVersionsResponse, "POST", "/listpermissionversions",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidNextTokenException, InvalidParameterException, MalformedArnException, OperationNotPermittedException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # Lists the principals that you are sharing resources with or that are
    # sharing resources with you.
    #
    # **Note:**
    #
    # Always check the `NextToken` response parameter for a `null` value
    # when calling a paginated operation. These operations can occasionally
    # return an empty set of results even when there are more results
    # available. The `NextToken` response parameter value is `null` *only*
    # when there are no more results to display.
    rest_operation list_principals, "ListPrincipals", ::AWS::RAM::ListPrincipalsRequest, ::AWS::RAM::ListPrincipalsResponse, "POST", "/listprincipals",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidNextTokenException, InvalidParameterException, MalformedArnException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # Retrieves the current status of the asynchronous tasks performed by
    # RAM when you perform the ReplacePermissionAssociationsWork operation.
    #
    # **Note:**
    #
    # Always check the `NextToken` response parameter for a `null` value
    # when calling a paginated operation. These operations can occasionally
    # return an empty set of results even when there are more results
    # available. The `NextToken` response parameter value is `null` *only*
    # when there are no more results to display.
    rest_operation list_replace_permission_associations_work, "ListReplacePermissionAssociationsWork", ::AWS::RAM::ListReplacePermissionAssociationsWorkRequest, ::AWS::RAM::ListReplacePermissionAssociationsWorkResponse, "POST", "/listreplacepermissionassociationswork",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidNextTokenException, InvalidParameterException, ServerInternalException, ServiceUnavailableException]

    # Lists the resources that you added to a resource share or the
    # resources that are shared with you.
    #
    # **Note:**
    #
    # Always check the `NextToken` response parameter for a `null` value
    # when calling a paginated operation. These operations can occasionally
    # return an empty set of results even when there are more results
    # available. The `NextToken` response parameter value is `null` *only*
    # when there are no more results to display.
    rest_operation list_resources, "ListResources", ::AWS::RAM::ListResourcesRequest, ::AWS::RAM::ListResourcesResponse, "POST", "/listresources",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidNextTokenException, InvalidParameterException, InvalidResourceTypeException, MalformedArnException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # Lists the RAM permissions that are associated with a resource share.
    #
    # **Note:**
    #
    # Always check the `NextToken` response parameter for a `null` value
    # when calling a paginated operation. These operations can occasionally
    # return an empty set of results even when there are more results
    # available. The `NextToken` response parameter value is `null` *only*
    # when there are no more results to display.
    rest_operation list_resource_share_permissions, "ListResourceSharePermissions", ::AWS::RAM::ListResourceSharePermissionsRequest, ::AWS::RAM::ListResourceSharePermissionsResponse, "POST", "/listresourcesharepermissions",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidNextTokenException, InvalidParameterException, MalformedArnException, OperationNotPermittedException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # Lists the resource types that can be shared by RAM.
    rest_operation list_resource_types, "ListResourceTypes", ::AWS::RAM::ListResourceTypesRequest, ::AWS::RAM::ListResourceTypesResponse, "POST", "/listresourcetypes",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidNextTokenException, InvalidParameterException, ServerInternalException, ServiceUnavailableException]

    # Lists source associations for resource shares. Source associations
    # control which sources can be used with service principals in resource
    # shares. This operation provides visibility into source associations
    # for resource share owners.
    #
    # You can filter the results by resource share Amazon Resource Name
    # (ARN), source ID, source type, or association status. We recommend
    # using pagination to ensure that the operation returns quickly and
    # successfully.
    rest_operation list_source_associations, "ListSourceAssociations", ::AWS::RAM::ListSourceAssociationsRequest, ::AWS::RAM::ListSourceAssociationsResponse, "POST", "/listsourceassociations",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidNextTokenException, InvalidParameterException, MalformedArnException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # When you attach a resource-based policy to a resource, RAM
    # automatically creates a resource share of
    # `featureSet`=`CREATED_FROM_POLICY` with a managed permission that has
    # the same IAM permissions as the original resource-based policy.
    # However, this type of managed permission is visible to only the
    # resource share owner, and the associated resource share can't be
    # modified by using RAM.
    #
    # This operation creates a separate, fully manageable customer managed
    # permission that has the same IAM permissions as the original
    # resource-based policy. You can associate this customer managed
    # permission to any resource shares.
    #
    # Before you use PromoteResourceShareCreatedFromPolicy, you should first
    # run this operation to ensure that you have an appropriate customer
    # managed permission that can be associated with the promoted resource
    # share.
    #
    # **Note:**
    #
    # - The original `CREATED_FROM_POLICY` policy isn't deleted, and
    #   resource shares using that original policy aren't automatically
    #   updated.
    # - You can't modify a `CREATED_FROM_POLICY` resource share so you can't
    #   associate the new customer managed permission by using
    #   `ReplacePermsissionAssociations`. However, if you use
    #   PromoteResourceShareCreatedFromPolicy, that operation automatically
    #   associates the fully manageable customer managed permission to the
    #   newly promoted `STANDARD` resource share.
    # - After you promote a resource share, if the original
    #   `CREATED_FROM_POLICY` managed permission has no other associations
    #   to A resource share, then RAM automatically deletes it.
    rest_operation promote_permission_created_from_policy, "PromotePermissionCreatedFromPolicy", ::AWS::RAM::PromotePermissionCreatedFromPolicyRequest, ::AWS::RAM::PromotePermissionCreatedFromPolicyResponse, "POST", "/promotepermissioncreatedfrompolicy",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, InvalidPolicyException, MalformedArnException, MissingRequiredParameterException, OperationNotPermittedException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # When you attach a resource-based policy to a resource, RAM
    # automatically creates a resource share of
    # `featureSet`=`CREATED_FROM_POLICY` with a managed permission that has
    # the same IAM permissions as the original resource-based policy.
    # However, this type of managed permission is visible to only the
    # resource share owner, and the associated resource share can't be
    # modified by using RAM.
    #
    # This operation promotes the resource share to a `STANDARD` resource
    # share that is fully manageable in RAM. When you promote a resource
    # share, you can then manage the resource share in RAM and it becomes
    # visible to all of the principals you shared it with.
    #
    # **Important:**
    #
    # Before you perform this operation, you should first run
    # PromotePermissionCreatedFromPolicyto ensure that you have an
    # appropriate customer managed permission that can be associated with
    # this resource share after its is promoted. If this operation can't
    # find a managed permission that exactly matches the existing
    # `CREATED_FROM_POLICY` permission, then this operation fails.
    rest_operation promote_resource_share_created_from_policy, "PromoteResourceShareCreatedFromPolicy", ::AWS::RAM::PromoteResourceShareCreatedFromPolicyRequest, ::AWS::RAM::PromoteResourceShareCreatedFromPolicyResponse, "POST", "/promoteresourcesharecreatedfrompolicy",
      errors: [InvalidParameterException, InvalidStateTransitionException, MalformedArnException, MissingRequiredParameterException, OperationNotPermittedException, ResourceShareLimitExceededException, ServerInternalException, ServiceUnavailableException, UnknownResourceException, UnmatchedPolicyPermissionException]

    # Rejects an invitation to a resource share from another Amazon Web
    # Services account.
    rest_operation reject_resource_share_invitation, "RejectResourceShareInvitation", ::AWS::RAM::RejectResourceShareInvitationRequest, ::AWS::RAM::RejectResourceShareInvitationResponse, "POST", "/rejectresourceshareinvitation",
      body: input.to_json, content_type: "application/json",
      errors: [IdempotentParameterMismatchException, InvalidClientTokenException, MalformedArnException, OperationNotPermittedException, ResourceShareInvitationAlreadyAcceptedException, ResourceShareInvitationAlreadyRejectedException, ResourceShareInvitationArnNotFoundException, ResourceShareInvitationExpiredException, ServerInternalException, ServiceUnavailableException]

    # Updates all resource shares that use a managed permission to a
    # different managed permission. This operation always applies the
    # default version of the target managed permission. You can optionally
    # specify that the update applies to only resource shares that currently
    # use a specified version. This enables you to update to the latest
    # version, without changing the which managed permission is used.
    #
    # You can use this operation to update all of your resource shares to
    # use the current default version of the permission by specifying the
    # same value for the `fromPermissionArn` and `toPermissionArn`
    # parameters.
    #
    # You can use the optional `fromPermissionVersion` parameter to update
    # only those resources that use a specified version of the managed
    # permission to the new managed permission.
    #
    # **Important:**
    #
    # To successfully perform this operation, you must have permission to
    # update the resource-based policy on all affected resource types.
    rest_operation replace_permission_associations, "ReplacePermissionAssociations", ::AWS::RAM::ReplacePermissionAssociationsRequest, ::AWS::RAM::ReplacePermissionAssociationsResponse, "POST", "/replacepermissionassociations",
      body: input.to_json, content_type: "application/json",
      errors: [IdempotentParameterMismatchException, InvalidClientTokenException, InvalidParameterException, MalformedArnException, OperationNotPermittedException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # Designates the specified version number as the default version for the
    # specified customer managed permission. New resource shares
    # automatically use this new default permission. Existing resource
    # shares continue to use their original permission version, but you can
    # use ReplacePermissionAssociations to update them.
    rest_operation set_default_permission_version, "SetDefaultPermissionVersion", ::AWS::RAM::SetDefaultPermissionVersionRequest, ::AWS::RAM::SetDefaultPermissionVersionResponse, "POST", "/setdefaultpermissionversion",
      body: input.to_json, content_type: "application/json",
      errors: [IdempotentParameterMismatchException, InvalidClientTokenException, InvalidParameterException, MalformedArnException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # Adds the specified tag keys and values to a resource share or managed
    # permission. If you choose a resource share, the tags are attached to
    # only the resource share, not to the resources that are in the resource
    # share.
    #
    # The tags on a managed permission are the same for all versions of the
    # managed permission.
    rest_operation tag_resource, "TagResource", ::AWS::RAM::TagResourceRequest, ::AWS::RAM::TagResourceResponse, "POST", "/tagresource",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, MalformedArnException, ResourceArnNotFoundException, ServerInternalException, ServiceUnavailableException, TagLimitExceededException, TagPolicyViolationException, UnknownResourceException]

    # Removes the specified tag key and value pairs from the specified
    # resource share or managed permission.
    rest_operation untag_resource, "UntagResource", ::AWS::RAM::UntagResourceRequest, ::AWS::RAM::UntagResourceResponse, "POST", "/untagresource",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, MalformedArnException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # Updates the status of the specified customer managed permission.
    #
    # Setting the status to `DEPRECATED` prevents new resource share
    # associations. Setting it to `ATTACHABLE` restores a previously
    # deprecated permission. Existing resource shares that use the
    # permission continue to function.
    rest_operation update_permission, "UpdatePermission", ::AWS::RAM::UpdatePermissionRequest, ::AWS::RAM::UpdatePermissionResponse, "POST", "/updatepermission",
      body: input.to_json, content_type: "application/json",
      errors: [IdempotentParameterMismatchException, InvalidClientTokenException, InvalidParameterException, MalformedArnException, OperationNotPermittedException, PermissionLimitExceededException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    # Modifies some of the properties of the specified resource share.
    rest_operation update_resource_share, "UpdateResourceShare", ::AWS::RAM::UpdateResourceShareRequest, ::AWS::RAM::UpdateResourceShareResponse, "POST", "/updateresourceshare",
      body: input.to_json, content_type: "application/json",
      errors: [IdempotentParameterMismatchException, InvalidClientTokenException, InvalidParameterException, MalformedArnException, MissingRequiredParameterException, OperationNotPermittedException, ServerInternalException, ServiceUnavailableException, UnknownResourceException]

    def get_resource_policies_pages(input : GetResourcePoliciesRequest) : ::Iterator(GetResourcePoliciesResponse)
      Paginators::GetResourcePolicies.new(self, input)
    end

    define_kwargs_overload(:get_resource_policies_pages, GetResourcePoliciesRequest, ::Iterator(GetResourcePoliciesResponse))

    def get_resource_policies_each_item(input : GetResourcePoliciesRequest) : ::Iterator(::String)
      get_resource_policies_pages(input).flat_map do |page|
        page.policies || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_resource_policies_each_item, GetResourcePoliciesRequest, ::Iterator(::String))

    def get_resource_share_associations_pages(input : GetResourceShareAssociationsRequest) : ::Iterator(GetResourceShareAssociationsResponse)
      Paginators::GetResourceShareAssociations.new(self, input)
    end

    define_kwargs_overload(:get_resource_share_associations_pages, GetResourceShareAssociationsRequest, ::Iterator(GetResourceShareAssociationsResponse))

    def get_resource_share_associations_each_item(input : GetResourceShareAssociationsRequest) : ::Iterator(ResourceShareAssociation)
      get_resource_share_associations_pages(input).flat_map do |page|
        page.resource_share_associations || ::Array(ResourceShareAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_resource_share_associations_each_item, GetResourceShareAssociationsRequest, ::Iterator(ResourceShareAssociation))

    def get_resource_share_invitations_pages(input : GetResourceShareInvitationsRequest) : ::Iterator(GetResourceShareInvitationsResponse)
      Paginators::GetResourceShareInvitations.new(self, input)
    end

    define_kwargs_overload(:get_resource_share_invitations_pages, GetResourceShareInvitationsRequest, ::Iterator(GetResourceShareInvitationsResponse))

    def get_resource_share_invitations_each_item(input : GetResourceShareInvitationsRequest) : ::Iterator(ResourceShareInvitation)
      get_resource_share_invitations_pages(input).flat_map do |page|
        page.resource_share_invitations || ::Array(ResourceShareInvitation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_resource_share_invitations_each_item, GetResourceShareInvitationsRequest, ::Iterator(ResourceShareInvitation))

    def get_resource_shares_pages(input : GetResourceSharesRequest) : ::Iterator(GetResourceSharesResponse)
      Paginators::GetResourceShares.new(self, input)
    end

    define_kwargs_overload(:get_resource_shares_pages, GetResourceSharesRequest, ::Iterator(GetResourceSharesResponse))

    def get_resource_shares_each_item(input : GetResourceSharesRequest) : ::Iterator(ResourceShare)
      get_resource_shares_pages(input).flat_map do |page|
        page.resource_shares || ::Array(ResourceShare?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_resource_shares_each_item, GetResourceSharesRequest, ::Iterator(ResourceShare))

    def list_pending_invitation_resources_pages(input : ListPendingInvitationResourcesRequest) : ::Iterator(ListPendingInvitationResourcesResponse)
      Paginators::ListPendingInvitationResources.new(self, input)
    end

    define_kwargs_overload(:list_pending_invitation_resources_pages, ListPendingInvitationResourcesRequest, ::Iterator(ListPendingInvitationResourcesResponse))

    def list_pending_invitation_resources_each_item(input : ListPendingInvitationResourcesRequest) : ::Iterator(Resource)
      list_pending_invitation_resources_pages(input).flat_map do |page|
        page.resources || ::Array(Resource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pending_invitation_resources_each_item, ListPendingInvitationResourcesRequest, ::Iterator(Resource))

    def list_permission_associations_pages(input : ListPermissionAssociationsRequest) : ::Iterator(ListPermissionAssociationsResponse)
      Paginators::ListPermissionAssociations.new(self, input)
    end

    define_kwargs_overload(:list_permission_associations_pages, ListPermissionAssociationsRequest, ::Iterator(ListPermissionAssociationsResponse))

    def list_permission_associations_each_item(input : ListPermissionAssociationsRequest) : ::Iterator(AssociatedPermission)
      list_permission_associations_pages(input).flat_map do |page|
        page.permissions || ::Array(AssociatedPermission?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_permission_associations_each_item, ListPermissionAssociationsRequest, ::Iterator(AssociatedPermission))

    def list_permissions_pages(input : ListPermissionsRequest) : ::Iterator(ListPermissionsResponse)
      Paginators::ListPermissions.new(self, input)
    end

    define_kwargs_overload(:list_permissions_pages, ListPermissionsRequest, ::Iterator(ListPermissionsResponse))

    def list_permissions_each_item(input : ListPermissionsRequest) : ::Iterator(ResourceSharePermissionSummary)
      list_permissions_pages(input).flat_map do |page|
        page.permissions || ::Array(ResourceSharePermissionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_permissions_each_item, ListPermissionsRequest, ::Iterator(ResourceSharePermissionSummary))

    def list_permission_versions_pages(input : ListPermissionVersionsRequest) : ::Iterator(ListPermissionVersionsResponse)
      Paginators::ListPermissionVersions.new(self, input)
    end

    define_kwargs_overload(:list_permission_versions_pages, ListPermissionVersionsRequest, ::Iterator(ListPermissionVersionsResponse))

    def list_permission_versions_each_item(input : ListPermissionVersionsRequest) : ::Iterator(ResourceSharePermissionSummary)
      list_permission_versions_pages(input).flat_map do |page|
        page.permissions || ::Array(ResourceSharePermissionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_permission_versions_each_item, ListPermissionVersionsRequest, ::Iterator(ResourceSharePermissionSummary))

    def list_principals_pages(input : ListPrincipalsRequest) : ::Iterator(ListPrincipalsResponse)
      Paginators::ListPrincipals.new(self, input)
    end

    define_kwargs_overload(:list_principals_pages, ListPrincipalsRequest, ::Iterator(ListPrincipalsResponse))

    def list_principals_each_item(input : ListPrincipalsRequest) : ::Iterator(Principal)
      list_principals_pages(input).flat_map do |page|
        page.principals || ::Array(Principal?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_principals_each_item, ListPrincipalsRequest, ::Iterator(Principal))

    def list_replace_permission_associations_work_pages(input : ListReplacePermissionAssociationsWorkRequest) : ::Iterator(ListReplacePermissionAssociationsWorkResponse)
      Paginators::ListReplacePermissionAssociationsWork.new(self, input)
    end

    define_kwargs_overload(:list_replace_permission_associations_work_pages, ListReplacePermissionAssociationsWorkRequest, ::Iterator(ListReplacePermissionAssociationsWorkResponse))

    def list_replace_permission_associations_work_each_item(input : ListReplacePermissionAssociationsWorkRequest) : ::Iterator(ReplacePermissionAssociationsWork)
      list_replace_permission_associations_work_pages(input).flat_map do |page|
        page.replace_permission_associations_works || ::Array(ReplacePermissionAssociationsWork?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_replace_permission_associations_work_each_item, ListReplacePermissionAssociationsWorkRequest, ::Iterator(ReplacePermissionAssociationsWork))

    def list_resources_pages(input : ListResourcesRequest) : ::Iterator(ListResourcesResponse)
      Paginators::ListResources.new(self, input)
    end

    define_kwargs_overload(:list_resources_pages, ListResourcesRequest, ::Iterator(ListResourcesResponse))

    def list_resources_each_item(input : ListResourcesRequest) : ::Iterator(Resource)
      list_resources_pages(input).flat_map do |page|
        page.resources || ::Array(Resource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resources_each_item, ListResourcesRequest, ::Iterator(Resource))

    def list_resource_share_permissions_pages(input : ListResourceSharePermissionsRequest) : ::Iterator(ListResourceSharePermissionsResponse)
      Paginators::ListResourceSharePermissions.new(self, input)
    end

    define_kwargs_overload(:list_resource_share_permissions_pages, ListResourceSharePermissionsRequest, ::Iterator(ListResourceSharePermissionsResponse))

    def list_resource_share_permissions_each_item(input : ListResourceSharePermissionsRequest) : ::Iterator(ResourceSharePermissionSummary)
      list_resource_share_permissions_pages(input).flat_map do |page|
        page.permissions || ::Array(ResourceSharePermissionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_share_permissions_each_item, ListResourceSharePermissionsRequest, ::Iterator(ResourceSharePermissionSummary))

    def list_resource_types_pages(input : ListResourceTypesRequest) : ::Iterator(ListResourceTypesResponse)
      Paginators::ListResourceTypes.new(self, input)
    end

    define_kwargs_overload(:list_resource_types_pages, ListResourceTypesRequest, ::Iterator(ListResourceTypesResponse))

    def list_resource_types_each_item(input : ListResourceTypesRequest) : ::Iterator(ServiceNameAndResourceType)
      list_resource_types_pages(input).flat_map do |page|
        page.resource_types || ::Array(ServiceNameAndResourceType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_types_each_item, ListResourceTypesRequest, ::Iterator(ServiceNameAndResourceType))

    def list_source_associations_pages(input : ListSourceAssociationsRequest) : ::Iterator(ListSourceAssociationsResponse)
      Paginators::ListSourceAssociations.new(self, input)
    end

    define_kwargs_overload(:list_source_associations_pages, ListSourceAssociationsRequest, ::Iterator(ListSourceAssociationsResponse))

    def list_source_associations_each_item(input : ListSourceAssociationsRequest) : ::Iterator(AssociatedSource)
      list_source_associations_pages(input).flat_map do |page|
        page.source_associations || ::Array(AssociatedSource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_source_associations_each_item, ListSourceAssociationsRequest, ::Iterator(AssociatedSource))
    OPERATIONS = {
      {name: :accept_resource_share_invitation, input: AcceptResourceShareInvitationRequest, output: AcceptResourceShareInvitationResponse, kind: :request},
      {name: :associate_resource_share, input: AssociateResourceShareRequest, output: AssociateResourceShareResponse, kind: :request},
      {name: :associate_resource_share_permission, input: AssociateResourceSharePermissionRequest, output: AssociateResourceSharePermissionResponse, kind: :request},
      {name: :create_permission, input: CreatePermissionRequest, output: CreatePermissionResponse, kind: :request},
      {name: :create_permission_version, input: CreatePermissionVersionRequest, output: CreatePermissionVersionResponse, kind: :request},
      {name: :create_resource_share, input: CreateResourceShareRequest, output: CreateResourceShareResponse, kind: :request},
      {name: :delete_permission, input: DeletePermissionRequest, output: DeletePermissionResponse, kind: :request},
      {name: :delete_permission_version, input: DeletePermissionVersionRequest, output: DeletePermissionVersionResponse, kind: :request},
      {name: :delete_resource_share, input: DeleteResourceShareRequest, output: DeleteResourceShareResponse, kind: :request},
      {name: :disassociate_resource_share, input: DisassociateResourceShareRequest, output: DisassociateResourceShareResponse, kind: :request},
      {name: :disassociate_resource_share_permission, input: DisassociateResourceSharePermissionRequest, output: DisassociateResourceSharePermissionResponse, kind: :request},
      {name: :enable_sharing_with_aws_organization, input: EnableSharingWithAwsOrganizationRequest, output: EnableSharingWithAwsOrganizationResponse, kind: :request},
      {name: :get_permission, input: GetPermissionRequest, output: GetPermissionResponse, kind: :request},
      {name: :get_resource_policies, input: GetResourcePoliciesRequest, output: GetResourcePoliciesResponse, kind: :request},
      {name: :get_resource_share_associations, input: GetResourceShareAssociationsRequest, output: GetResourceShareAssociationsResponse, kind: :request},
      {name: :get_resource_share_invitations, input: GetResourceShareInvitationsRequest, output: GetResourceShareInvitationsResponse, kind: :request},
      {name: :get_resource_shares, input: GetResourceSharesRequest, output: GetResourceSharesResponse, kind: :request},
      {name: :list_pending_invitation_resources, input: ListPendingInvitationResourcesRequest, output: ListPendingInvitationResourcesResponse, kind: :request},
      {name: :list_permission_associations, input: ListPermissionAssociationsRequest, output: ListPermissionAssociationsResponse, kind: :request},
      {name: :list_permissions, input: ListPermissionsRequest, output: ListPermissionsResponse, kind: :request},
      {name: :list_permission_versions, input: ListPermissionVersionsRequest, output: ListPermissionVersionsResponse, kind: :request},
      {name: :list_principals, input: ListPrincipalsRequest, output: ListPrincipalsResponse, kind: :request},
      {name: :list_replace_permission_associations_work, input: ListReplacePermissionAssociationsWorkRequest, output: ListReplacePermissionAssociationsWorkResponse, kind: :request},
      {name: :list_resources, input: ListResourcesRequest, output: ListResourcesResponse, kind: :request},
      {name: :list_resource_share_permissions, input: ListResourceSharePermissionsRequest, output: ListResourceSharePermissionsResponse, kind: :request},
      {name: :list_resource_types, input: ListResourceTypesRequest, output: ListResourceTypesResponse, kind: :request},
      {name: :list_source_associations, input: ListSourceAssociationsRequest, output: ListSourceAssociationsResponse, kind: :request},
      {name: :promote_permission_created_from_policy, input: PromotePermissionCreatedFromPolicyRequest, output: PromotePermissionCreatedFromPolicyResponse, kind: :request},
      {name: :promote_resource_share_created_from_policy, input: PromoteResourceShareCreatedFromPolicyRequest, output: PromoteResourceShareCreatedFromPolicyResponse, kind: :request},
      {name: :reject_resource_share_invitation, input: RejectResourceShareInvitationRequest, output: RejectResourceShareInvitationResponse, kind: :request},
      {name: :replace_permission_associations, input: ReplacePermissionAssociationsRequest, output: ReplacePermissionAssociationsResponse, kind: :request},
      {name: :set_default_permission_version, input: SetDefaultPermissionVersionRequest, output: SetDefaultPermissionVersionResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_permission, input: UpdatePermissionRequest, output: UpdatePermissionResponse, kind: :request},
      {name: :update_resource_share, input: UpdateResourceShareRequest, output: UpdateResourceShareResponse, kind: :request},
    }
  end
end
