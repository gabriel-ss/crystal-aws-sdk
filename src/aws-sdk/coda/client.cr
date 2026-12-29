require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CODA
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("CODA_20261007", "coda", "1.0", config, sdk_id: "CODA")
    end

    private RETRYABLE_ERRORS_ACCEPTDELEGATION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ACCEPTDELEGATION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ACCEPTDELEGATIONRENEWAL      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ACCEPTDELEGATIONRENEWAL     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATECAPABILITYGRANT     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATECAPABILITYGRANT    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELDELEGATION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELDELEGATION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEACCESSGROUP            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEACCESSGROUP           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECAPABILITY             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECAPABILITY            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDELEGATION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDELEGATION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDELEGATIONRENEWAL      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDELEGATIONRENEWAL     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPACKAGE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPACKAGE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEACCESSGROUP            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEACCESSGROUP           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECAPABILITY             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECAPABILITY            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPACKAGE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPACKAGE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATECAPABILITYGRANT  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATECAPABILITYGRANT = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETACCESSGROUP               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETACCESSGROUP              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETACCESSGROUPPOLICY         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETACCESSGROUPPOLICY        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCAPABILITY                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCAPABILITY               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCAPABILITYGRANT           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCAPABILITYGRANT          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDELEGATION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDELEGATION               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETLINKEDACCOUNT             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETLINKEDACCOUNT            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPACKAGE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPACKAGE                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSETTINGS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSETTINGS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTACCESSGROUPS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTACCESSGROUPS            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCAPABILITIES             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCAPABILITIES            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCAPABILITYGRANTS         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCAPABILITYGRANTS        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDELEGATIONS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDELEGATIONS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTLINKEDACCOUNTS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTLINKEDACCOUNTS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPACKAGES                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPACKAGES                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTACCESSGROUPPOLICY         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTACCESSGROUPPOLICY        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REJECTDELEGATION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_REJECTDELEGATION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REJECTDELEGATIONRENEWAL      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_REJECTDELEGATIONRENEWAL     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REVOKEDELEGATION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_REVOKEDELEGATION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEACCESSGROUP            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEACCESSGROUP           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATELINKEDACCOUNT          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATELINKEDACCOUNT         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESETTINGS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESETTINGS              = ::Set(::String){"ThrottlingException"}
    # Accepts a delegation that was offered to your account or organization.
    # Only the customer that the delegation targets can call this operation,
    # and only while the delegation is `REQUESTED`. If the delegation is
    # already `ACCEPTED`, the operation returns it unchanged. For any other
    # status, the operation fails with `ConflictException`.
    #
    # You must have permission to create and view CloudFormation stacks and
    # stack sets and to create the IAM CODA service-linked role in the
    # target account. For an organization or OU target, you must call from
    # the organization's management account and have permission to view the
    # organization, list the accounts in each OU, and activate trusted
    # access for CloudFormation StackSets, which this operation activates if
    # it is not active. If provisioning cannot start, the operation fails
    # with `ValidationException` or `ConflictException`. If acceptance would
    # exceed the service provider's quota for active delegations, the
    # operation fails with `ServiceQuotaExceededException`. In all cases,
    # the delegation remains `REQUESTED`.
    #
    # After acceptance, IAM CODA creates a capability grant for each
    # capability in the delegated package in each account that the
    # delegation covers, and associates the grants with the delegation's
    # default access group.
    json_operation accept_delegation, "AcceptDelegation", ::AWS::CODA::AcceptDelegationRequest, ::AWS::CODA::AcceptDelegationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ACCEPTDELEGATION, throttling_error_codes: THROTTLING_ERRORS_ACCEPTDELEGATION},
      idempotency_token: true

    # Accepts a pending renewal and changes the delegation's expiration to
    # its `ProposedExpiresAt` value. Only the customer that the delegation
    # targets can call this operation, and only while the delegation is
    # `ACCEPTED`, has not expired, and has a pending renewal. Otherwise, the
    # operation fails with `ConflictException`.
    json_operation accept_delegation_renewal, "AcceptDelegationRenewal", ::AWS::CODA::AcceptDelegationRenewalRequest, ::AWS::CODA::AcceptDelegationRenewalResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ACCEPTDELEGATIONRENEWAL, throttling_error_codes: THROTTLING_ERRORS_ACCEPTDELEGATIONRENEWAL},
      idempotency_token: true

    # Associates a capability grant with an access group. The capability
    # grant must be `ACTIVE`.
    json_operation associate_capability_grant, "AssociateCapabilityGrant", ::AWS::CODA::AssociateCapabilityGrantRequest, ::AWS::CODA::AssociateCapabilityGrantResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATECAPABILITYGRANT, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATECAPABILITYGRANT},
      idempotency_token: true

    # Cancels a delegation that you offered. Only the service provider that
    # created the delegation can call this operation, and only while the
    # delegation is `REQUESTED`. If the delegation is already `CANCELLED`,
    # the operation returns it unchanged. For any other status, the
    # operation fails with `ConflictException`.
    json_operation cancel_delegation, "CancelDelegation", ::AWS::CODA::CancelDelegationRequest, ::AWS::CODA::CancelDelegationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CANCELDELEGATION, throttling_error_codes: THROTTLING_ERRORS_CANCELDELEGATION},
      idempotency_token: true

    # Creates an access group. The default resource policy of the access
    # group allows principals in your account to call the IssueGrantContext
    # operation of IAM CODA Access if their identity-based policies also
    # allow it.
    json_operation create_access_group, "CreateAccessGroup", ::AWS::CODA::CreateAccessGroupRequest, ::AWS::CODA::CreateAccessGroupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEACCESSGROUP, throttling_error_codes: THROTTLING_ERRORS_CREATEACCESSGROUP},
      idempotency_token: true

    # Creates a capability: a permission template that you can bundle in a
    # package and delegate. If the request would exceed your quota for
    # capabilities, the operation fails with
    # `ServiceQuotaExceededException`.
    json_operation create_capability, "CreateCapability", ::AWS::CODA::CreateCapabilityRequest, ::AWS::CODA::CreateCapabilityResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECAPABILITY, throttling_error_codes: THROTTLING_ERRORS_CREATECAPABILITY},
      idempotency_token: true

    # Offers a package of capabilities to a customer account, or to an
    # organization or organizational units (OUs) in Organizations. Your
    # account must have an eligible Amazon Web Services Support plan;
    # otherwise, the operation fails with `AccessDeniedException`. The
    # delegation starts in `REQUESTED` status. If the customer does not
    # accept or reject it within 7 days, it moves to `REQUEST_EXPIRED`. If
    # the request would exceed your quota for pending delegations, or for
    # the rate of delegations offered to the same target account, the
    # operation fails with `ServiceQuotaExceededException`.
    json_operation create_delegation, "CreateDelegation", ::AWS::CODA::CreateDelegationRequest, ::AWS::CODA::CreateDelegationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEDELEGATION, throttling_error_codes: THROTTLING_ERRORS_CREATEDELEGATION},
      idempotency_token: true

    # Proposes a new expiration date for a delegation. Only the service
    # provider that created the delegation can call this operation, and only
    # while the delegation is `ACCEPTED`, has not expired, and has no
    # pending renewal. Otherwise, the operation fails with
    # `ConflictException`. Your account must have an eligible Amazon Web
    # Services Support plan; otherwise, the operation fails with
    # `AccessDeniedException`.
    #
    # The customer responds with AcceptDelegationRenewal or
    # RejectDelegationRenewal. While the renewal is pending, the
    # delegation's `RenewalStatus` is `PENDING_RENEWAL` and its `Status`
    # does not change. You cannot replace a pending renewal; propose a new
    # one after the customer accepts or rejects it.
    json_operation create_delegation_renewal, "CreateDelegationRenewal", ::AWS::CODA::CreateDelegationRenewalRequest, ::AWS::CODA::CreateDelegationRenewalResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEDELEGATIONRENEWAL, throttling_error_codes: THROTTLING_ERRORS_CREATEDELEGATIONRENEWAL},
      idempotency_token: true

    # Creates a package bundling one or more capabilities.
    json_operation create_package, "CreatePackage", ::AWS::CODA::CreatePackageRequest, ::AWS::CODA::CreatePackageResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPACKAGE, throttling_error_codes: THROTTLING_ERRORS_CREATEPACKAGE},
      idempotency_token: true

    # Deletes the specified access group. If capability grants are
    # associated with the access group, or a delegation in `REQUESTED`,
    # `ACCEPTED`, or `SUSPENDED` status references it, the operation fails
    # with `ConflictException`.
    json_operation delete_access_group, "DeleteAccessGroup", ::AWS::CODA::DeleteAccessGroupRequest, ::AWS::CODA::DeleteAccessGroupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEACCESSGROUP, throttling_error_codes: THROTTLING_ERRORS_DELETEACCESSGROUP},
      idempotency_token: true

    # Deletes the specified capability. If a package includes the
    # capability, or a delegation in `REQUESTED`, `ACCEPTED`, or `SUSPENDED`
    # status references it, the operation fails with `ConflictException`.
    # You cannot delete an Amazon Web Services managed capability.
    json_operation delete_capability, "DeleteCapability", ::AWS::CODA::DeleteCapabilityRequest, ::AWS::CODA::DeleteCapabilityResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECAPABILITY, throttling_error_codes: THROTTLING_ERRORS_DELETECAPABILITY},
      idempotency_token: true

    # Deletes the specified package. If a delegation in `REQUESTED`,
    # `ACCEPTED`, or `SUSPENDED` status references it, the operation fails
    # with `ConflictException`.
    json_operation delete_package, "DeletePackage", ::AWS::CODA::DeletePackageRequest, ::AWS::CODA::DeletePackageResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPACKAGE, throttling_error_codes: THROTTLING_ERRORS_DELETEPACKAGE},
      idempotency_token: true

    # Disassociates a capability grant from an access group. If the
    # capability grant is not associated with the access group, the
    # operation fails with `ResourceNotFoundException`.
    json_operation disassociate_capability_grant, "DisassociateCapabilityGrant", ::AWS::CODA::DisassociateCapabilityGrantRequest, ::AWS::CODA::DisassociateCapabilityGrantResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATECAPABILITYGRANT, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATECAPABILITYGRANT},
      idempotency_token: true

    # Returns the specified access group.
    json_operation get_access_group, "GetAccessGroup", ::AWS::CODA::GetAccessGroupRequest, ::AWS::CODA::GetAccessGroupResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETACCESSGROUP, throttling_error_codes: THROTTLING_ERRORS_GETACCESSGROUP}

    # Returns the resource policy of the specified access group.
    json_operation get_access_group_policy, "GetAccessGroupPolicy", ::AWS::CODA::GetAccessGroupPolicyRequest, ::AWS::CODA::GetAccessGroupPolicyResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETACCESSGROUPPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETACCESSGROUPPOLICY}

    # Returns the specified capability.
    json_operation get_capability, "GetCapability", ::AWS::CODA::GetCapabilityRequest, ::AWS::CODA::GetCapabilityResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCAPABILITY, throttling_error_codes: THROTTLING_ERRORS_GETCAPABILITY}

    # Returns the specified capability grant.
    json_operation get_capability_grant, "GetCapabilityGrant", ::AWS::CODA::GetCapabilityGrantRequest, ::AWS::CODA::GetCapabilityGrantResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCAPABILITYGRANT, throttling_error_codes: THROTTLING_ERRORS_GETCAPABILITYGRANT}

    # Returns the specified delegation, including the permissions that each
    # capability provisions.
    json_operation get_delegation, "GetDelegation", ::AWS::CODA::GetDelegationRequest, ::AWS::CODA::GetDelegationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETDELEGATION, throttling_error_codes: THROTTLING_ERRORS_GETDELEGATION}

    # Returns the specified linked account.
    json_operation get_linked_account, "GetLinkedAccount", ::AWS::CODA::GetLinkedAccountRequest, ::AWS::CODA::GetLinkedAccountResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETLINKEDACCOUNT, throttling_error_codes: THROTTLING_ERRORS_GETLINKEDACCOUNT}

    # Returns the specified package.
    json_operation get_package, "GetPackage", ::AWS::CODA::GetPackageRequest, ::AWS::CODA::GetPackageResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPACKAGE, throttling_error_codes: THROTTLING_ERRORS_GETPACKAGE}

    # Returns the settings of your service provider account, including the
    # session context mapping.
    json_operation get_settings, "GetSettings", ::AWS::CODA::GetSettingsRequest, ::AWS::CODA::GetSettingsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSETTINGS, throttling_error_codes: THROTTLING_ERRORS_GETSETTINGS}

    # Lists your access groups.
    json_operation list_access_groups, "ListAccessGroups", ::AWS::CODA::ListAccessGroupsRequest, ::AWS::CODA::ListAccessGroupsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTACCESSGROUPS, throttling_error_codes: THROTTLING_ERRORS_LISTACCESSGROUPS}

    # Lists your capabilities or Amazon Web Services managed capabilities.
    json_operation list_capabilities, "ListCapabilities", ::AWS::CODA::ListCapabilitiesRequest, ::AWS::CODA::ListCapabilitiesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCAPABILITIES, throttling_error_codes: THROTTLING_ERRORS_LISTCAPABILITIES}

    # Lists your capability grants. The target account of a delegation can
    # list that delegation's grants; see `CapabilityArn`.
    json_operation list_capability_grants, "ListCapabilityGrants", ::AWS::CODA::ListCapabilityGrantsRequest, ::AWS::CODA::ListCapabilityGrantsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCAPABILITYGRANTS, throttling_error_codes: THROTTLING_ERRORS_LISTCAPABILITYGRANTS}

    # Lists the delegations that you offered (`OUTGOING`) or that target
    # your account (`INCOMING`).
    json_operation list_delegations, "ListDelegations", ::AWS::CODA::ListDelegationsRequest, ::AWS::CODA::ListDelegationsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTDELEGATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTDELEGATIONS}

    # Lists your linked accounts, which are the accounts that you have
    # capability grants for.
    json_operation list_linked_accounts, "ListLinkedAccounts", ::AWS::CODA::ListLinkedAccountsRequest, ::AWS::CODA::ListLinkedAccountsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTLINKEDACCOUNTS, throttling_error_codes: THROTTLING_ERRORS_LISTLINKEDACCOUNTS}

    # Lists your packages.
    json_operation list_packages, "ListPackages", ::AWS::CODA::ListPackagesRequest, ::AWS::CODA::ListPackagesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPACKAGES, throttling_error_codes: THROTTLING_ERRORS_LISTPACKAGES}

    # Lists the tags attached to the specified resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CODA::ListTagsForResourceRequest, ::AWS::CODA::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Sets the resource policy of the specified access group. The change can
    # take a short time to apply to calls to the IssueGrantContext operation
    # of IAM CODA Access.
    #
    # An empty policy document resets the access group to its default
    # policy, which allows principals in the owning account to call that
    # operation if their identity-based policies also allow it.
    json_operation put_access_group_policy, "PutAccessGroupPolicy", ::AWS::CODA::PutAccessGroupPolicyRequest, ::AWS::CODA::PutAccessGroupPolicyResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTACCESSGROUPPOLICY, throttling_error_codes: THROTTLING_ERRORS_PUTACCESSGROUPPOLICY},
      idempotency_token: true

    # Rejects a delegation that was offered to your account or organization.
    # Only the customer that the delegation targets can call this operation,
    # and only while the delegation is `REQUESTED`. If the delegation is
    # already `REJECTED`, the operation returns it unchanged. For any other
    # status, the operation fails with `ConflictException`.
    json_operation reject_delegation, "RejectDelegation", ::AWS::CODA::RejectDelegationRequest, ::AWS::CODA::RejectDelegationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REJECTDELEGATION, throttling_error_codes: THROTTLING_ERRORS_REJECTDELEGATION},
      idempotency_token: true

    # Rejects a pending renewal. The delegation keeps its current
    # `ExpiresAt` value. Only the customer that the delegation targets can
    # call this operation, and only while the delegation is `ACCEPTED` and
    # has a pending renewal. Otherwise, the operation fails with
    # `ConflictException`.
    json_operation reject_delegation_renewal, "RejectDelegationRenewal", ::AWS::CODA::RejectDelegationRenewalRequest, ::AWS::CODA::RejectDelegationRenewalResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REJECTDELEGATIONRENEWAL, throttling_error_codes: THROTTLING_ERRORS_REJECTDELEGATIONRENEWAL},
      idempotency_token: true

    # Revokes a delegation. Only the service provider that created the
    # delegation or the customer that it targets can call this operation,
    # and only while the delegation is `ACCEPTED`. If the delegation is
    # already `REVOKED`, the operation returns it unchanged. For any other
    # status, the operation fails with `ConflictException`.
    json_operation revoke_delegation, "RevokeDelegation", ::AWS::CODA::RevokeDelegationRequest, ::AWS::CODA::RevokeDelegationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REVOKEDELEGATION, throttling_error_codes: THROTTLING_ERRORS_REVOKEDELEGATION},
      idempotency_token: true

    # Adds or overwrites tags on the specified resource.
    json_operation tag_resource, "TagResource", ::AWS::CODA::TagResourceRequest, ::AWS::CODA::TagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE},
      idempotency_token: true

    # Removes the specified tags from the specified resource.
    json_operation untag_resource, "UntagResource", ::AWS::CODA::UntagResourceRequest, ::AWS::CODA::UntagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE},
      idempotency_token: true

    # Updates the name or description of the specified access group.
    json_operation update_access_group, "UpdateAccessGroup", ::AWS::CODA::UpdateAccessGroupRequest, ::AWS::CODA::UpdateAccessGroupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEACCESSGROUP, throttling_error_codes: THROTTLING_ERRORS_UPDATEACCESSGROUP},
      idempotency_token: true

    # Updates the display name of the specified linked account.
    json_operation update_linked_account, "UpdateLinkedAccount", ::AWS::CODA::UpdateLinkedAccountRequest, ::AWS::CODA::UpdateLinkedAccountResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATELINKEDACCOUNT, throttling_error_codes: THROTTLING_ERRORS_UPDATELINKEDACCOUNT},
      idempotency_token: true

    # Replaces the session context mapping of your service provider account.
    # The operation replaces the entire mapping.
    json_operation update_settings, "UpdateSettings", ::AWS::CODA::UpdateSettingsRequest, ::AWS::CODA::UpdateSettingsResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESETTINGS, throttling_error_codes: THROTTLING_ERRORS_UPDATESETTINGS},
      idempotency_token: true

    def list_access_groups_pages(input : ListAccessGroupsRequest) : ::Iterator(ListAccessGroupsResponse)
      Paginators::ListAccessGroups.new(self, input)
    end

    define_kwargs_overload(:list_access_groups_pages, ListAccessGroupsRequest, ::Iterator(ListAccessGroupsResponse))

    def list_access_groups_each_item(input : ListAccessGroupsRequest) : ::Iterator(AccessGroupSummary)
      list_access_groups_pages(input).flat_map do |page|
        page.access_groups || ::Array(AccessGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_groups_each_item, ListAccessGroupsRequest, ::Iterator(AccessGroupSummary))

    def list_capabilities_pages(input : ListCapabilitiesRequest) : ::Iterator(ListCapabilitiesResponse)
      Paginators::ListCapabilities.new(self, input)
    end

    define_kwargs_overload(:list_capabilities_pages, ListCapabilitiesRequest, ::Iterator(ListCapabilitiesResponse))

    def list_capabilities_each_item(input : ListCapabilitiesRequest) : ::Iterator(CapabilitySummary)
      list_capabilities_pages(input).flat_map do |page|
        page.capabilities || ::Array(CapabilitySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_capabilities_each_item, ListCapabilitiesRequest, ::Iterator(CapabilitySummary))

    def list_capability_grants_pages(input : ListCapabilityGrantsRequest) : ::Iterator(ListCapabilityGrantsResponse)
      Paginators::ListCapabilityGrants.new(self, input)
    end

    define_kwargs_overload(:list_capability_grants_pages, ListCapabilityGrantsRequest, ::Iterator(ListCapabilityGrantsResponse))

    def list_capability_grants_each_item(input : ListCapabilityGrantsRequest) : ::Iterator(CapabilityGrantSummary)
      list_capability_grants_pages(input).flat_map do |page|
        page.capability_grants || ::Array(CapabilityGrantSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_capability_grants_each_item, ListCapabilityGrantsRequest, ::Iterator(CapabilityGrantSummary))

    def list_delegations_pages(input : ListDelegationsRequest) : ::Iterator(ListDelegationsResponse)
      Paginators::ListDelegations.new(self, input)
    end

    define_kwargs_overload(:list_delegations_pages, ListDelegationsRequest, ::Iterator(ListDelegationsResponse))

    def list_delegations_each_item(input : ListDelegationsRequest) : ::Iterator(DelegationSummary)
      list_delegations_pages(input).flat_map do |page|
        page.delegations || ::Array(DelegationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_delegations_each_item, ListDelegationsRequest, ::Iterator(DelegationSummary))

    def list_linked_accounts_pages(input : ListLinkedAccountsRequest) : ::Iterator(ListLinkedAccountsResponse)
      Paginators::ListLinkedAccounts.new(self, input)
    end

    define_kwargs_overload(:list_linked_accounts_pages, ListLinkedAccountsRequest, ::Iterator(ListLinkedAccountsResponse))

    def list_linked_accounts_each_item(input : ListLinkedAccountsRequest) : ::Iterator(LinkedAccountSummary)
      list_linked_accounts_pages(input).flat_map do |page|
        page.linked_accounts || ::Array(LinkedAccountSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_linked_accounts_each_item, ListLinkedAccountsRequest, ::Iterator(LinkedAccountSummary))

    def list_packages_pages(input : ListPackagesRequest) : ::Iterator(ListPackagesResponse)
      Paginators::ListPackages.new(self, input)
    end

    define_kwargs_overload(:list_packages_pages, ListPackagesRequest, ::Iterator(ListPackagesResponse))

    def list_packages_each_item(input : ListPackagesRequest) : ::Iterator(PackageSummary)
      list_packages_pages(input).flat_map do |page|
        page.packages || ::Array(PackageSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_packages_each_item, ListPackagesRequest, ::Iterator(PackageSummary))
    OPERATIONS = {
      {name: :accept_delegation, input: AcceptDelegationRequest, output: AcceptDelegationResponse, kind: :request},
      {name: :accept_delegation_renewal, input: AcceptDelegationRenewalRequest, output: AcceptDelegationRenewalResponse, kind: :request},
      {name: :associate_capability_grant, input: AssociateCapabilityGrantRequest, output: AssociateCapabilityGrantResponse, kind: :request},
      {name: :cancel_delegation, input: CancelDelegationRequest, output: CancelDelegationResponse, kind: :request},
      {name: :create_access_group, input: CreateAccessGroupRequest, output: CreateAccessGroupResponse, kind: :request},
      {name: :create_capability, input: CreateCapabilityRequest, output: CreateCapabilityResponse, kind: :request},
      {name: :create_delegation, input: CreateDelegationRequest, output: CreateDelegationResponse, kind: :request},
      {name: :create_delegation_renewal, input: CreateDelegationRenewalRequest, output: CreateDelegationRenewalResponse, kind: :request},
      {name: :create_package, input: CreatePackageRequest, output: CreatePackageResponse, kind: :request},
      {name: :delete_access_group, input: DeleteAccessGroupRequest, output: DeleteAccessGroupResponse, kind: :request},
      {name: :delete_capability, input: DeleteCapabilityRequest, output: DeleteCapabilityResponse, kind: :request},
      {name: :delete_package, input: DeletePackageRequest, output: DeletePackageResponse, kind: :request},
      {name: :disassociate_capability_grant, input: DisassociateCapabilityGrantRequest, output: DisassociateCapabilityGrantResponse, kind: :request},
      {name: :get_access_group, input: GetAccessGroupRequest, output: GetAccessGroupResponse, kind: :request},
      {name: :get_access_group_policy, input: GetAccessGroupPolicyRequest, output: GetAccessGroupPolicyResponse, kind: :request},
      {name: :get_capability, input: GetCapabilityRequest, output: GetCapabilityResponse, kind: :request},
      {name: :get_capability_grant, input: GetCapabilityGrantRequest, output: GetCapabilityGrantResponse, kind: :request},
      {name: :get_delegation, input: GetDelegationRequest, output: GetDelegationResponse, kind: :request},
      {name: :get_linked_account, input: GetLinkedAccountRequest, output: GetLinkedAccountResponse, kind: :request},
      {name: :get_package, input: GetPackageRequest, output: GetPackageResponse, kind: :request},
      {name: :get_settings, input: GetSettingsRequest, output: GetSettingsResponse, kind: :request},
      {name: :list_access_groups, input: ListAccessGroupsRequest, output: ListAccessGroupsResponse, kind: :request},
      {name: :list_capabilities, input: ListCapabilitiesRequest, output: ListCapabilitiesResponse, kind: :request},
      {name: :list_capability_grants, input: ListCapabilityGrantsRequest, output: ListCapabilityGrantsResponse, kind: :request},
      {name: :list_delegations, input: ListDelegationsRequest, output: ListDelegationsResponse, kind: :request},
      {name: :list_linked_accounts, input: ListLinkedAccountsRequest, output: ListLinkedAccountsResponse, kind: :request},
      {name: :list_packages, input: ListPackagesRequest, output: ListPackagesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_access_group_policy, input: PutAccessGroupPolicyRequest, output: PutAccessGroupPolicyResponse, kind: :request},
      {name: :reject_delegation, input: RejectDelegationRequest, output: RejectDelegationResponse, kind: :request},
      {name: :reject_delegation_renewal, input: RejectDelegationRenewalRequest, output: RejectDelegationRenewalResponse, kind: :request},
      {name: :revoke_delegation, input: RevokeDelegationRequest, output: RevokeDelegationResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_access_group, input: UpdateAccessGroupRequest, output: UpdateAccessGroupResponse, kind: :request},
      {name: :update_linked_account, input: UpdateLinkedAccountRequest, output: UpdateLinkedAccountResponse, kind: :request},
      {name: :update_settings, input: UpdateSettingsRequest, output: UpdateSettingsResponse, kind: :request},
    }
  end
end
