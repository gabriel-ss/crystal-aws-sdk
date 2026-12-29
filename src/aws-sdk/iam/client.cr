require "../core/clients/query"
require "../core/codecs/http_field"
require "../core/codecs/query"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::IAM
  class Client
    include QueryClient

    def initialize(config = Config.default)
      super("iam", "2010-05-08", config, sdk_id: "IAM")
    end

    # Accepts a delegation request, granting the requested temporary access.
    #
    # Once the delegation request is accepted, it is eligible to send the
    # exchange token to the partner. The
    # [SendDelegationToken](https://docs.aws.amazon.com/IAM/latest/APIReference/API_SendDelegationToken.html)
    # API has to be explicitly called to send the delegation token.
    #
    # At the time of acceptance, IAM records the details and the state of
    # the identity that called this API. This is the identity that gets
    # mapped to the delegated credential.
    #
    # An accepted request may be rejected before the exchange token is sent
    # to the partner.
    query_operation accept_delegation_request, "AcceptDelegationRequest", ::AWS::IAM::AcceptDelegationRequestRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Acquires an IAM role from the specified role template, creating the
    # role if it does not already exist in the account. The role takes its
    # configuration—including its name, path, trust policy, inline and
    # managed policies, permissions boundary, tags, and maximum session
    # duration—from the role template version that you specify. For more
    # information about roles, see [IAM
    # roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html)
    # in the *IAM User Guide*.
    #
    # If the template version defines parameters, use the
    # `ReplacementValues` parameter to supply the values that the service
    # substitutes into the role during creation.
    query_operation acquire_role, "AcquireRole", ::AWS::IAM::AcquireRoleRequest, ::AWS::IAM::AcquireRoleResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {MalformedPolicyDocumentException, "MalformedPolicyDocument", "MalformedPolicyDocumentException"}, {NameConflictException, "NameConflict", "NameConflictException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {RoleModifiedException, "RoleModified", "RoleModifiedException"}, {RoleTemplateDisabledException, "RoleTemplateDisabled", "RoleTemplateDisabledException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Adds a new client ID (also known as audience) to the list of client
    # IDs already registered for the specified IAM OpenID Connect (OIDC)
    # provider resource.
    #
    # This operation is idempotent; it does not fail or return an error if
    # you add an existing client ID to the provider.
    query_operation add_client_id_to_open_id_connect_provider, "AddClientIDToOpenIDConnectProvider", ::AWS::IAM::AddClientIDToOpenIDConnectProviderRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Adds the specified IAM role to the specified instance profile. An
    # instance profile can contain only one role, and this quota cannot be
    # increased. You can remove the existing role and then add a different
    # role to an instance profile. You must then wait for the change to
    # appear across all of Amazon Web Services because of [eventual
    # consistency](https://en.wikipedia.org/wiki/Eventual_consistency). To
    # force the change, you must [disassociate the instance
    # profile](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DisassociateIamInstanceProfile.html)
    # and then [associate the instance
    # profile](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_AssociateIamInstanceProfile.html),
    # or you can stop your instance and then restart it.
    #
    # **Note:**
    #
    # The caller of this operation must be granted the `PassRole` permission
    # on the IAM role by a permissions policy.
    #
    # **Important:**
    #
    # When using the
    # [iam:AssociatedResourceArn](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#available-keys-for-iam)
    # condition in a policy to restrict the
    # [PassRole](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use_passrole.html)
    # IAM action, special considerations apply if the policy is intended to
    # define access for the `AddRoleToInstanceProfile` action. In this case,
    # you cannot specify a Region or instance ID in the EC2 instance ARN.
    # The ARN value must be `arn:aws:ec2:*:CallerAccountId:instance/*`.
    # Using any other ARN value may lead to unexpected evaluation results.
    #
    # For more information about roles, see [IAM
    # roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html)
    # in the *IAM User Guide*. For more information about instance profiles,
    # see [Using instance
    # profiles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use_switch-role-ec2_instance-profiles.html)
    # in the *IAM User Guide*.
    query_operation add_role_to_instance_profile, "AddRoleToInstanceProfile", ::AWS::IAM::AddRoleToInstanceProfileRequest, nil, return_type: Nil,
      errors: [{EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}, {UnmodifiableEntityException, "UnmodifiableEntity", "UnmodifiableEntityException"}]

    # Adds the specified user to the specified group.
    query_operation add_user_to_group, "AddUserToGroup", ::AWS::IAM::AddUserToGroupRequest, nil, return_type: Nil,
      errors: [{LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Associates a delegation request with the current identity.
    #
    # If the partner that created the delegation request has specified the
    # owner account during creation, only an identity from that owner
    # account can call the `AssociateDelegationRequest` API for the
    # specified delegation request. Once the `AssociateDelegationRequest`
    # API call is successful, the ARN of the current calling identity will
    # be stored as the `ownerId` of the request.
    #
    # If the partner that created the delegation request has not specified
    # the owner account during creation, any caller from any account can
    # call the `AssociateDelegationRequest` API for the delegation request.
    # Once this API call is successful, the ARN of the current calling
    # identity will be stored as the `ownerId` and the Amazon Web Services
    # account ID of the current calling identity will be stored as the
    # `ownerAccount` of the request.
    #
    # For more details, see [Managing Permissions for Delegation
    # Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies-temporary-delegation.html#temporary-delegation-managing-permissions).
    query_operation associate_delegation_request, "AssociateDelegationRequest", ::AWS::IAM::AssociateDelegationRequestRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Attaches the specified managed policy to the specified IAM group.
    #
    # You use this operation to attach a managed policy to a group. To embed
    # an inline policy in a group, use
    # [`PutGroupPolicy`](https://docs.aws.amazon.com/IAM/latest/APIReference/API_PutGroupPolicy.html).
    #
    # As a best practice, you can validate your IAM policies. To learn more,
    # see [Validating IAM
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_policy-validator.html)
    # in the *IAM User Guide*.
    #
    # For more information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    query_operation attach_group_policy, "AttachGroupPolicy", ::AWS::IAM::AttachGroupPolicyRequest, nil, return_type: Nil,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {PolicyNotAttachableException, "PolicyNotAttachable", "PolicyNotAttachableException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Attaches the specified managed policy to the specified IAM role. When
    # you attach a managed policy to a role, the managed policy becomes part
    # of the role's permission (access) policy.
    #
    # **Note:**
    #
    # You cannot use a managed policy as the role's trust policy. The role's
    # trust policy is created at the same time as the role, using
    # [`CreateRole`](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateRole.html).
    # You can update a role's trust policy using
    # [`UpdateAssumerolePolicy`](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UpdateAssumeRolePolicy.html).
    #
    # Use this operation to attach a *managed* policy to a role. To embed an
    # inline policy in a role, use
    # [`PutRolePolicy`](https://docs.aws.amazon.com/IAM/latest/APIReference/API_PutRolePolicy.html).
    # For more information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    #
    # As a best practice, you can validate your IAM policies. To learn more,
    # see [Validating IAM
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_policy-validator.html)
    # in the *IAM User Guide*.
    query_operation attach_role_policy, "AttachRolePolicy", ::AWS::IAM::AttachRolePolicyRequest, nil, return_type: Nil,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {PolicyNotAttachableException, "PolicyNotAttachable", "PolicyNotAttachableException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}, {UnmodifiableEntityException, "UnmodifiableEntity", "UnmodifiableEntityException"}]

    # Attaches the specified managed policy to the specified user.
    #
    # You use this operation to attach a *managed* policy to a user. To
    # embed an inline policy in a user, use
    # [`PutUserPolicy`](https://docs.aws.amazon.com/IAM/latest/APIReference/API_PutUserPolicy.html).
    #
    # As a best practice, you can validate your IAM policies. To learn more,
    # see [Validating IAM
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_policy-validator.html)
    # in the *IAM User Guide*.
    #
    # For more information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    query_operation attach_user_policy, "AttachUserPolicy", ::AWS::IAM::AttachUserPolicyRequest, nil, return_type: Nil,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {PolicyNotAttachableException, "PolicyNotAttachable", "PolicyNotAttachableException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Changes the password of the IAM user who is calling this operation.
    # This operation can be performed using the CLI, the Amazon Web Services
    # API, or the **My Security Credentials** page in the Amazon Web
    # Services Management Console. The Amazon Web Services account root user
    # password is not affected by this operation.
    #
    # Use
    # [UpdateLoginProfile](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UpdateLoginProfile.html)
    # to use the CLI, the Amazon Web Services API, or the **Users** page in
    # the IAM console to change the password for any IAM user. For more
    # information about modifying passwords, see [Managing
    # passwords](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_ManagingLogins.html)
    # in the *IAM User Guide*.
    query_operation change_password, "ChangePassword", ::AWS::IAM::ChangePasswordRequest, nil, return_type: Nil,
      errors: [{EntityTemporarilyUnmodifiableException, "EntityTemporarilyUnmodifiable", "EntityTemporarilyUnmodifiableException"}, {InvalidUserTypeException, "InvalidUserType", "InvalidUserTypeException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {PasswordPolicyViolationException, "PasswordPolicyViolation", "PasswordPolicyViolationException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Creates a new Amazon Web Services secret access key and corresponding
    # Amazon Web Services access key ID for the specified user. The default
    # status for new keys is `Active`.
    #
    # If you do not specify a user name, IAM determines the user name
    # implicitly based on the Amazon Web Services access key ID signing the
    # request. This operation works for access keys under the Amazon Web
    # Services account. Consequently, you can use this operation to manage
    # Amazon Web Services account root user credentials. This is true even
    # if the Amazon Web Services account has no associated users.
    #
    # For information about quotas on the number of keys you can create, see
    # [IAM and STS
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html)
    # in the *IAM User Guide*.
    #
    # **Important:**
    #
    # To ensure the security of your Amazon Web Services account, the secret
    # access key is accessible only during key and user creation. You must
    # save the key (for example, in a text file) if you want to be able to
    # access it again. If a secret key is lost, you can delete the access
    # keys for the associated user and then create new keys.
    query_operation create_access_key, "CreateAccessKey", ::AWS::IAM::CreateAccessKeyRequest, ::AWS::IAM::CreateAccessKeyResponse,
      errors: [{LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}],
      traits: {response_contains_sensitive: true}

    # Creates an alias for your Amazon Web Services account. For information
    # about using an Amazon Web Services account alias, see [Creating,
    # deleting, and listing an Amazon Web Services account
    # alias](https://docs.aws.amazon.com/signin/latest/userguide/CreateAccountAlias.html)
    # in the *Amazon Web Services Sign-In User Guide*.
    query_operation create_account_alias, "CreateAccountAlias", ::AWS::IAM::CreateAccountAliasRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Creates an IAM delegation request for temporary access delegation.
    #
    # This API is not available for general use. In order to use this API, a
    # caller first need to go through an onboarding process described in the
    # [partner onboarding
    # documentation](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies-temporary-delegation-partner-guide.html).
    query_operation create_delegation_request, "CreateDelegationRequest", ::AWS::IAM::CreateDelegationRequestRequest, ::AWS::IAM::CreateDelegationRequestResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Creates a new group.
    #
    # For information about the number of groups you can create, see [IAM
    # and STS
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html)
    # in the *IAM User Guide*.
    query_operation create_group, "CreateGroup", ::AWS::IAM::CreateGroupRequest, ::AWS::IAM::CreateGroupResponse,
      errors: [{EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Creates a new instance profile. For information about instance
    # profiles, see [Using roles for applications on Amazon
    # EC2](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use_switch-role-ec2.html)
    # in the *IAM User Guide*, and [Instance
    # profiles](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/iam-roles-for-amazon-ec2.html#ec2-instance-profile)
    # in the *Amazon EC2 User Guide*.
    #
    # For information about the number of instance profiles you can create,
    # see [IAM object
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html)
    # in the *IAM User Guide*.
    query_operation create_instance_profile, "CreateInstanceProfile", ::AWS::IAM::CreateInstanceProfileRequest, ::AWS::IAM::CreateInstanceProfileResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Creates a password for the specified IAM user. A password allows an
    # IAM user to access Amazon Web Services services through the Amazon Web
    # Services Management Console.
    #
    # You can use the CLI, the Amazon Web Services API, or the **Users**
    # page in the IAM console to create a password for any IAM user. Use
    # [ChangePassword](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ChangePassword.html)
    # to update your own existing password in the **My Security
    # Credentials** page in the Amazon Web Services Management Console.
    #
    # For more information about managing passwords, see [Managing
    # passwords](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_ManagingLogins.html)
    # in the *IAM User Guide*.
    query_operation create_login_profile, "CreateLoginProfile", ::AWS::IAM::CreateLoginProfileRequest, ::AWS::IAM::CreateLoginProfileResponse,
      errors: [{EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {PasswordPolicyViolationException, "PasswordPolicyViolation", "PasswordPolicyViolationException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Creates an IAM entity to describe an identity provider (IdP) that
    # supports [OpenID Connect (OIDC)](http://openid.net/connect/).
    #
    # The OIDC provider that you create with this operation can be used as a
    # principal in a role's trust policy. Such a policy establishes a trust
    # relationship between Amazon Web Services and the OIDC provider.
    #
    # If you are using an OIDC identity provider from Google, Facebook, or
    # Amazon Cognito, you don't need to create a separate IAM identity
    # provider. These OIDC identity providers are already built-in to Amazon
    # Web Services and are available for your use. Instead, you can move
    # directly to creating new roles using your identity provider. To learn
    # more, see [Creating a role for web identity or OpenID connect
    # federation](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_create_for-idp_oidc.html)
    # in the *IAM User Guide*.
    #
    # When you create the IAM OIDC provider, you specify the following:
    #
    # - The URL of the OIDC identity provider (IdP) to trust
    # - A list of client IDs (also known as audiences) that identify the
    #   application or applications allowed to authenticate using the OIDC
    #   provider
    # - A list of tags that are attached to the specified IAM OIDC provider
    # - A list of thumbprints of one or more server certificates that the
    #   IdP uses
    # - A trusted identity propagation context provider that defines how the
    #   subject is derived and how keys from the provider's token are mapped
    #   into trusted context keys. Specifying a context provider enables
    #   trusted identity propagation for the provider. For more information,
    #   see
    #   [ContextProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ContextProvider.html).
    # - The ARN of an IAM Identity Center instance to associate with the
    #   OIDC provider. If you specify an IAM Identity Center instance, you
    #   must also specify a context provider.
    #
    # You get the URL, client IDs, and thumbprints from the OIDC IdP you
    # want to use to access Amazon Web Services.
    #
    # **Note:**
    #
    # Amazon Web Services secures communication with OIDC identity providers
    # (IdPs) using our library of trusted root certificate authorities (CAs)
    # to verify the JSON Web Key Set (JWKS) endpoint's TLS certificate. If
    # your OIDC IdP relies on a certificate that is not signed by one of
    # these trusted CAs, only then we secure communication using the
    # thumbprints set in the IdP's configuration.
    #
    # **Note:**
    #
    # The trust for the OIDC provider is derived from the IAM provider that
    # this operation creates. Therefore, it is best to limit access to the
    # [CreateOpenIDConnectProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateOpenIDConnectProvider.html)
    # operation to highly privileged users.
    #
    # To control who can configure trusted identity propagation on an OIDC
    # provider, use the
    # [iam:EnableIdentityPropagation](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_EnableIdentityPropagation),
    # [iam:EnableIdentityCenterAssociation](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_EnableIdentityCenterAssociation),
    # [iam:RequestIdentityProviderIssuers](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_RequestIdentityProviderIssuers),
    # [iam:ResourceIdentityProviderIssuers](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_ResourceIdentityProviderIssuers),
    # [iam:RequestIdentityCenterInstanceArn](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_RequestIdentityCenterInstanceArn),
    # and
    # [iam:ResourceIdentityCenterInstanceArn](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_ResourceIdentityCenterInstanceArn)
    # condition keys in IAM policies. The `Request` keys contain the values
    # in the request. The `Resource` keys contain the values stored on the
    # provider.
    query_operation create_open_id_connect_provider, "CreateOpenIDConnectProvider", ::AWS::IAM::CreateOpenIDConnectProviderRequest, ::AWS::IAM::CreateOpenIDConnectProviderResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {OpenIdIdpCommunicationErrorException, "OpenIdIdpCommunicationError", "OpenIdIdpCommunicationErrorException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Creates a new managed policy for your Amazon Web Services account.
    #
    # This operation creates a policy version with a version identifier of
    # `v1` and sets v1 as the policy's default version. For more information
    # about policy versions, see [Versioning for managed
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-versions.html)
    # in the *IAM User Guide*.
    #
    # As a best practice, you can validate your IAM policies. To learn more,
    # see [Validating IAM
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_policy-validator.html)
    # in the *IAM User Guide*.
    #
    # For more information about managed policies in general, see [Managed
    # policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    query_operation create_policy, "CreatePolicy", ::AWS::IAM::CreatePolicyRequest, ::AWS::IAM::CreatePolicyResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {MalformedPolicyDocumentException, "MalformedPolicyDocument", "MalformedPolicyDocumentException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Creates a new version of the specified managed policy. To update a
    # managed policy, you create a new policy version. A managed policy can
    # have up to five versions. If the policy has five versions, you must
    # delete an existing version using
    # [DeletePolicyVersion](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeletePolicyVersion.html)
    # before you create a new version.
    #
    # Optionally, you can set the new version as the policy's default
    # version. The default version is the version that is in effect for the
    # IAM users, groups, and roles to which the policy is attached.
    #
    # For more information about managed policy versions, see [Versioning
    # for managed
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-versions.html)
    # in the *IAM User Guide*.
    query_operation create_policy_version, "CreatePolicyVersion", ::AWS::IAM::CreatePolicyVersionRequest, ::AWS::IAM::CreatePolicyVersionResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {MalformedPolicyDocumentException, "MalformedPolicyDocument", "MalformedPolicyDocumentException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Creates a new role for your Amazon Web Services account.
    #
    # For more information about roles, see [IAM
    # roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html)
    # in the *IAM User Guide*. For information about quotas for role names
    # and the number of roles you can create, see [IAM and STS
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html)
    # in the *IAM User Guide*.
    query_operation create_role, "CreateRole", ::AWS::IAM::CreateRoleRequest, ::AWS::IAM::CreateRoleResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {MalformedPolicyDocumentException, "MalformedPolicyDocument", "MalformedPolicyDocumentException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Creates an IAM resource that describes an identity provider (IdP) that
    # supports SAML 2.0.
    #
    # The SAML provider resource that you create with this operation can be
    # used as a principal in an IAM role's trust policy. Such a policy can
    # enable federated users who sign in using the SAML IdP to assume the
    # role. You can create an IAM role that supports Web-based single
    # sign-on (SSO) to the Amazon Web Services Management Console or one
    # that supports API access to Amazon Web Services.
    #
    # When you create the SAML provider resource, you upload a SAML metadata
    # document that you get from your IdP. That document includes the
    # issuer's name, expiration information, and keys that can be used to
    # validate the SAML authentication response (assertions) that the IdP
    # sends. You must generate the metadata document using the identity
    # management software that is used as your organization's IdP.
    #
    # **Note:**
    #
    # This operation requires [Signature Version
    # 4](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html).
    #
    # For more information, see [Enabling SAML 2.0 federated users to access
    # the Amazon Web Services Management
    # Console](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_enable-console-saml.html)
    # and [About SAML 2.0-based
    # federation](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_saml.html)
    # in the *IAM User Guide*.
    #
    # To control who can configure trusted identity propagation on a SAML
    # provider, use the
    # [iam:EnableIdentityPropagation](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_EnableIdentityPropagation),
    # [iam:EnableIdentityCenterAssociation](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_EnableIdentityCenterAssociation),
    # [iam:RequestIdentityProviderIssuers](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_RequestIdentityProviderIssuers),
    # [iam:ResourceIdentityProviderIssuers](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_ResourceIdentityProviderIssuers),
    # [iam:RequestIdentityCenterInstanceArn](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_RequestIdentityCenterInstanceArn),
    # and
    # [iam:ResourceIdentityCenterInstanceArn](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_ResourceIdentityCenterInstanceArn)
    # condition keys in IAM policies. The `Request` keys contain the values
    # in the request. The `Resource` keys contain the values stored on the
    # provider.
    query_operation create_saml_provider, "CreateSAMLProvider", ::AWS::IAM::CreateSAMLProviderRequest, ::AWS::IAM::CreateSAMLProviderResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Creates an IAM role that is linked to a specific Amazon Web Services
    # service. The service controls the attached policies and when the role
    # can be deleted. This helps ensure that the service is not broken by an
    # unexpectedly changed or deleted role, which could put your Amazon Web
    # Services resources into an unknown state. Allowing the service to
    # control the role helps improve service stability and proper cleanup
    # when a service and its role are no longer needed. For more
    # information, see [Using service-linked
    # roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/using-service-linked-roles.html)
    # in the *IAM User Guide*.
    #
    # To attach a policy to this service-linked role, you must make the
    # request using the Amazon Web Services service that depends on this
    # role.
    query_operation create_service_linked_role, "CreateServiceLinkedRole", ::AWS::IAM::CreateServiceLinkedRoleRequest, ::AWS::IAM::CreateServiceLinkedRoleResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Generates a set of credentials consisting of a user name and password
    # that can be used to access the service specified in the request. These
    # credentials are generated by IAM, and can be used only for the
    # specified service.
    #
    # You can have a maximum of two sets of service-specific credentials for
    # each supported service per user.
    #
    # You can reset the password to a new service-generated value by calling
    # [ResetServiceSpecificCredential](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ResetServiceSpecificCredential.html).
    #
    # For more information about using service-specific credentials to
    # authenticate to an Amazon Web Services service, refer to the following
    # docs:
    #
    # - For service-specific credentials with CodeCommit, refer to [IAM
    #   credentials for CodeCommit: Git credentials, SSH keys, and Amazon
    #   Web Services access
    #   keys](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_ssh-keys.html)
    #   in the *IAM User Guide*.
    # - For service-specific credentials with Amazon Keyspaces (for Apache
    #   Cassandra), refer to [Use IAM with Amazon Keyspaces (for Apache
    #   Cassandra)](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_keyspaces.html)
    #   in the *IAM User Guide*.
    # - For services that support long-term API keys, refer to [API keys for
    #   Amazon Web Services
    #   services](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_api_keys_for_aws_services.html)
    #   in the *IAM User Guide*.
    query_operation create_service_specific_credential, "CreateServiceSpecificCredential", ::AWS::IAM::CreateServiceSpecificCredentialRequest, ::AWS::IAM::CreateServiceSpecificCredentialResponse,
      errors: [{LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceNotSupportedException, "NotSupportedService", "ServiceNotSupportedException"}],
      traits: {response_contains_sensitive: true}

    # Creates a new IAM user for your Amazon Web Services account.
    #
    # For information about quotas for the number of IAM users you can
    # create, see [IAM and STS
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html)
    # in the *IAM User Guide*.
    query_operation create_user, "CreateUser", ::AWS::IAM::CreateUserRequest, ::AWS::IAM::CreateUserResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Creates a new virtual MFA device for the Amazon Web Services account.
    # After creating the virtual MFA, use
    # [EnableMFADevice](https://docs.aws.amazon.com/IAM/latest/APIReference/API_EnableMFADevice.html)
    # to attach the MFA device to an IAM user. For more information about
    # creating and working with virtual MFA devices, see [Using a virtual
    # MFA
    # device](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_VirtualMFA.html)
    # in the *IAM User Guide*.
    #
    # For information about the maximum number of MFA devices you can
    # create, see [IAM and STS
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html)
    # in the *IAM User Guide*.
    #
    # **Important:**
    #
    # The seed information contained in the QR code and the Base32 string
    # should be treated like any other secret access information. In other
    # words, protect the seed information as you would your Amazon Web
    # Services access keys or your passwords. After you provision your
    # virtual device, you should ensure that the information is destroyed
    # following secure procedures.
    query_operation create_virtual_mfa_device, "CreateVirtualMFADevice", ::AWS::IAM::CreateVirtualMFADeviceRequest, ::AWS::IAM::CreateVirtualMFADeviceResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}],
      traits: {response_contains_sensitive: true}

    # Creates a workload identity provider in your account or in your
    # organization, according to `ResourceScope`. A provider is the issuer
    # and the trust boundary for every workload identifier minted under it.
    #
    # The provider's name must be unique within the collection it is created
    # in. A name conflict returns `EntityAlreadyExistsException`.
    #
    # IAM creates one JSON Web Token (JWT) outbound signer for each
    # supported signing algorithm along with the provider.
    query_operation create_workload_identity_provider, "CreateWorkloadIdentityProvider", ::AWS::IAM::CreateWorkloadIdentityProviderRequest, ::AWS::IAM::CreateWorkloadIdentityProviderResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Attaches an Amazon Web Services Private CA certificate authority to a
    # workload identity provider as an X.509 outbound signer, in a slot that
    # is empty. An outbound signer is the signing authority a provider uses
    # to issue credentials of one format. It belongs to its provider and has
    # no ARN of its own. IAM groups X.509 signers into slots by key
    # algorithm.
    #
    # For an organization-scoped provider, only the organization's
    # management account or a delegated administrator can call this
    # operation.
    #
    # The new signer starts in `IN_TRANSITION` and begins signing after
    # `SigningDelayInHours`. Until then, the provider issues no X.509
    # credentials from it. To see the new signer and its `StartSigningTime`,
    # call
    # [GetWorkloadIdentityProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityProvider.html)
    # or
    # [ListWorkloadIdentityProviderOutboundSigners](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListWorkloadIdentityProviderOutboundSigners.html).
    #
    # If the slot for the certificate authority's key algorithm already
    # holds any signer, the request fails with
    # `EntityAlreadyExistsException`. That includes a signer that is
    # disabled, `VALIDATING` or `INACTIVE`. To replace the authority in a
    # slot, use
    # [UpdateWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UpdateWorkloadIdentityProviderOutboundSigner.html).
    # To free the slot, use
    # [DeleteWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteWorkloadIdentityProviderOutboundSigner.html).
    #
    # The certificate authority must meet all of the following requirements,
    # and a certificate authority that fails any of them returns
    # `InvalidInputException`:
    #
    # - It is in the US East (N. Virginia) Amazon Web Services Region,
    #   `us-east-1`.
    # - Its status is `ACTIVE`.
    # - Its type is `ROOT` or `SUBORDINATE`. A subordinate certificate
    #   authority must chain up to a root certificate authority, which is
    #   the certificate IAM publishes as the trust anchor.
    # - Its key algorithm is one of `EC_prime256v1`, `EC_secp384r1`,
    #   `EC_secp521r1`, `RSA_2048`, `RSA_3072` or `RSA_4096`. ML-DSA and SM2
    #   keys are not supported.
    # - It is a service-affiliated certificate authority created for use
    #   with IAM Workload Identity, with a `UsageMode` of
    #   `SERVICE_AFFILIATED` and a service affiliation code of
    #   `IAM_WORKLOAD_IDENTITY`.
    #
    # IAM chooses the signature algorithm from the certificate authority's
    # key algorithm rather than from the certificate authority's configured
    # signing algorithm:
    #
    # - `EC_prime256v1` signs with `ECDSA_SHA_256`.
    # - `EC_secp384r1` signs with `ECDSA_SHA_384`.
    # - `EC_secp521r1` signs with `ECDSA_SHA_512`.
    # - `RSA_2048` signs with `RSASSA_PKCS1_V1_5_SHA_256`.
    # - `RSA_3072` and `RSA_4096` sign with `RSASSA_PKCS1_V1_5_SHA_384`.
    #
    # **Note:**
    #
    # IAM calls Amazon Web Services Private CA with your credentials, so you
    # need the `acm-pca` permissions on the certificate authority. If the
    # certificate authority is in another account, that certificate
    # authority's resource policy must grant them too.
    query_operation create_workload_identity_provider_outbound_signer, "CreateWorkloadIdentityProviderOutboundSigner", ::AWS::IAM::CreateWorkloadIdentityProviderOutboundSignerRequest, ::AWS::IAM::CreateWorkloadIdentityProviderOutboundSignerResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Creates a workload identity template under a workload identity
    # provider.
    #
    # The operation accepts two mutually exclusive modes, and the member you
    # supply decides which one you are in. `TemplateDefinition` puts the
    # request in template definition mode, and `PathPattern` puts it in
    # direct authoring mode.
    #
    # Use template definition mode when a service-owned definition already
    # covers the workload you are onboarding. IAM then renders the pattern
    # and the attestation policy for you, so there is less to get wrong. Use
    # direct authoring mode when no definition covers your case, or when you
    # need a pattern or an attestation policy that the available definitions
    # do not offer.
    #
    # - **Template definition mode** – You name a service-owned definition
    #   through `TemplateDefinition` and supply only the values that
    #   definition leaves open.
    #   [WorkloadIdentityTemplateDefinitionType](https://docs.aws.amazon.com/IAM/latest/APIReference/API_WorkloadIdentityTemplateDefinitionType.html)
    #   carries which values a given definition leaves open and the name it
    #   gives each one. IAM renders `PathPattern` and `AttestationPolicy`
    #   from the definition, so you author neither. In this mode, `Tags` is
    #   the only other request parameter you can supply.
    # - **Direct authoring mode** – You must supply `Name`,
    #   `WorkloadIdentityProviderArn` and `PathPattern` yourself, and you
    #   can supply `Description`, `PathPrefix`, `AttestationPolicy` and
    #   `Tags`.
    #
    # Because the two modes make different members mandatory, no member of
    # this request is unconditionally required, and every parameter below
    # therefore reads `Required: No`. The per-mode rules are what govern.
    # `TemplateDefinition` is required in template definition mode and
    # forbidden in direct authoring mode. `Name`,
    # `WorkloadIdentityProviderArn` and `PathPattern` are required in direct
    # authoring mode and forbidden in template definition mode, where IAM
    # renders all three from the definition.
    #
    # `AttestationPolicy` is optional on this operation. A policy supplied
    # here is equivalent to one supplied later by
    # [PutWorkloadIdentityTemplateAttestationPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_PutWorkloadIdentityTemplateAttestationPolicy.html),
    # and a template created without one admits nothing until a policy is
    # set.
    query_operation create_workload_identity_template, "CreateWorkloadIdentityTemplate", ::AWS::IAM::CreateWorkloadIdentityTemplateRequest, ::AWS::IAM::CreateWorkloadIdentityTemplateResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {MalformedPolicyDocumentException, "MalformedPolicyDocument", "MalformedPolicyDocumentException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deactivates the specified MFA device and removes it from association
    # with the user name for which it was originally enabled.
    #
    # For more information about creating and working with virtual MFA
    # devices, see [Enabling a virtual multi-factor authentication (MFA)
    # device](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_VirtualMFA.html)
    # in the *IAM User Guide*.
    query_operation deactivate_mfa_device, "DeactivateMFADevice", ::AWS::IAM::DeactivateMFADeviceRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {EntityTemporarilyUnmodifiableException, "EntityTemporarilyUnmodifiable", "EntityTemporarilyUnmodifiableException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes the access key pair associated with the specified IAM user.
    #
    # If you do not specify a user name, IAM determines the user name
    # implicitly based on the Amazon Web Services access key ID signing the
    # request. This operation works for access keys under the Amazon Web
    # Services account. Consequently, you can use this operation to manage
    # Amazon Web Services account root user credentials even if the Amazon
    # Web Services account has no associated users.
    query_operation delete_access_key, "DeleteAccessKey", ::AWS::IAM::DeleteAccessKeyRequest, nil, return_type: Nil,
      errors: [{LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes the specified Amazon Web Services account alias. For
    # information about using an Amazon Web Services account alias, see
    # [Creating, deleting, and listing an Amazon Web Services account
    # alias](https://docs.aws.amazon.com/signin/latest/userguide/CreateAccountAlias.html)
    # in the *Amazon Web Services Sign-In User Guide*.
    query_operation delete_account_alias, "DeleteAccountAlias", ::AWS::IAM::DeleteAccountAliasRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes the password policy for the Amazon Web Services account. There
    # are no parameters.
    query_operation delete_account_password_policy, "DeleteAccountPasswordPolicy", nil, nil, return_type: Nil,
      errors: [{LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes the specified IAM group. The group must not contain any users
    # or have any attached policies.
    query_operation delete_group, "DeleteGroup", ::AWS::IAM::DeleteGroupRequest, nil, return_type: Nil,
      errors: [{DeleteConflictException, "DeleteConflict", "DeleteConflictException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes the specified inline policy that is embedded in the specified
    # IAM group.
    #
    # A group can also have managed policies attached to it. To detach a
    # managed policy from a group, use
    # [DetachGroupPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DetachGroupPolicy.html).
    # For more information about policies, refer to [Managed policies and
    # inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    query_operation delete_group_policy, "DeleteGroupPolicy", ::AWS::IAM::DeleteGroupPolicyRequest, nil, return_type: Nil,
      errors: [{LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes the specified instance profile. The instance profile must not
    # have an associated role.
    #
    # **Important:**
    #
    # Make sure that you do not have any Amazon EC2 instances running with
    # the instance profile you are about to delete. Deleting a role or
    # instance profile that is associated with a running instance will break
    # any applications running on the instance.
    #
    # For more information about instance profiles, see [Using instance
    # profiles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use_switch-role-ec2_instance-profiles.html)
    # in the *IAM User Guide*.
    query_operation delete_instance_profile, "DeleteInstanceProfile", ::AWS::IAM::DeleteInstanceProfileRequest, nil, return_type: Nil,
      errors: [{DeleteConflictException, "DeleteConflict", "DeleteConflictException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes the password for the specified IAM user or root user, For more
    # information, see [Managing passwords for IAM
    # users](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_passwords_admin-change-user.html).
    #
    # You can use the CLI, the Amazon Web Services API, or the **Users**
    # page in the IAM console to delete a password for any IAM user. You can
    # use
    # [ChangePassword](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ChangePassword.html)
    # to update, but not delete, your own password in the **My Security
    # Credentials** page in the Amazon Web Services Management Console.
    #
    # **Important:**
    #
    # Deleting a user's password does not prevent a user from accessing
    # Amazon Web Services through the command line interface or the API. To
    # prevent all user access, you must also either make any access keys
    # inactive or delete them. For more information about making keys
    # inactive or deleting them, see
    # [UpdateAccessKey](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UpdateAccessKey.html)
    # and
    # [DeleteAccessKey](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteAccessKey.html).
    query_operation delete_login_profile, "DeleteLoginProfile", ::AWS::IAM::DeleteLoginProfileRequest, nil, return_type: Nil,
      errors: [{EntityTemporarilyUnmodifiableException, "EntityTemporarilyUnmodifiable", "EntityTemporarilyUnmodifiableException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes an OpenID Connect identity provider (IdP) resource object in
    # IAM. Deleting the provider also deletes its trusted identity
    # propagation context provider and removes any IAM Identity Center
    # instance association.
    #
    # Deleting an IAM OIDC provider resource does not update any roles that
    # reference the provider as a principal in their trust policies. Any
    # attempt to assume a role that references a deleted provider fails.
    query_operation delete_open_id_connect_provider, "DeleteOpenIDConnectProvider", ::AWS::IAM::DeleteOpenIDConnectProviderRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes the specified managed policy.
    #
    # Before you can delete a managed policy, you must first detach the
    # policy from all users, groups, and roles that it is attached to. In
    # addition, you must delete all the policy's versions. The following
    # steps describe the process for deleting a managed policy:
    #
    # - Detach the policy from all users, groups, and roles that the policy
    #   is attached to, using
    #   [DetachUserPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DetachUserPolicy.html),
    #   [DetachGroupPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DetachGroupPolicy.html),
    #   or
    #   [DetachRolePolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DetachRolePolicy.html).
    #   To list all the users, groups, and roles that a policy is attached
    #   to, use
    #   [ListEntitiesForPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListEntitiesForPolicy.html).
    # - Delete all versions of the policy using
    #   [DeletePolicyVersion](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeletePolicyVersion.html).
    #   To list the policy's versions, use
    #   [ListPolicyVersions](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListPolicyVersions.html).
    #   You cannot use
    #   [DeletePolicyVersion](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeletePolicyVersion.html)
    #   to delete the version that is marked as the default version. You
    #   delete the policy's default version in the next step of the process.
    # - Delete the policy (this automatically deletes the policy's default
    #   version) using this operation.
    #
    # For information about managed policies, see [Managed policies and
    # inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    query_operation delete_policy, "DeletePolicy", ::AWS::IAM::DeletePolicyRequest, nil, return_type: Nil,
      errors: [{DeleteConflictException, "DeleteConflict", "DeleteConflictException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes the specified version from the specified managed policy.
    #
    # You cannot delete the default version from a policy using this
    # operation. To delete the default version from a policy, use
    # [DeletePolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeletePolicy.html).
    # To find out which version of a policy is marked as the default
    # version, use
    # [ListPolicyVersions](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListPolicyVersions.html).
    #
    # For information about versions for managed policies, see [Versioning
    # for managed
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-versions.html)
    # in the *IAM User Guide*.
    query_operation delete_policy_version, "DeletePolicyVersion", ::AWS::IAM::DeletePolicyVersionRequest, nil, return_type: Nil,
      errors: [{DeleteConflictException, "DeleteConflict", "DeleteConflictException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes the specified role. Unlike the Amazon Web Services Management
    # Console, when you delete a role programmatically, you must delete the
    # items attached to the role manually, or the deletion fails. For more
    # information, see [Deleting an IAM
    # role](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_manage_delete.html#roles-managingrole-deleting-cli).
    # Before attempting to delete a role, remove the following attached
    # items:
    #
    # - Inline policies
    #   ([DeleteRolePolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteRolePolicy.html))
    # - Attached managed policies
    #   ([DetachRolePolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DetachRolePolicy.html))
    # - Instance profile
    #   ([RemoveRoleFromInstanceProfile](https://docs.aws.amazon.com/IAM/latest/APIReference/API_RemoveRoleFromInstanceProfile.html))
    # - Optional – Delete instance profile after detaching from role for
    #   resource clean up
    #   ([DeleteInstanceProfile](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteInstanceProfile.html))
    #
    # **Important:**
    #
    # Make sure that you do not have any Amazon EC2 instances running with
    # the role you are about to delete. Deleting a role or instance profile
    # that is associated with a running instance will break any applications
    # running on the instance.
    query_operation delete_role, "DeleteRole", ::AWS::IAM::DeleteRoleRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {DeleteConflictException, "DeleteConflict", "DeleteConflictException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}, {UnmodifiableEntityException, "UnmodifiableEntity", "UnmodifiableEntityException"}]

    # Deletes the permissions boundary for the specified IAM role.
    #
    # You cannot set the boundary for a service-linked role.
    #
    # **Important:**
    #
    # Deleting the permissions boundary for a role might increase its
    # permissions. For example, it might allow anyone who assumes the role
    # to perform all the actions granted in its permissions policies.
    query_operation delete_role_permissions_boundary, "DeleteRolePermissionsBoundary", ::AWS::IAM::DeleteRolePermissionsBoundaryRequest, nil, return_type: Nil,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}, {UnmodifiableEntityException, "UnmodifiableEntity", "UnmodifiableEntityException"}]

    # Deletes the specified inline policy that is embedded in the specified
    # IAM role.
    #
    # A role can also have managed policies attached to it. To detach a
    # managed policy from a role, use
    # [DetachRolePolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DetachRolePolicy.html).
    # For more information about policies, refer to [Managed policies and
    # inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    query_operation delete_role_policy, "DeleteRolePolicy", ::AWS::IAM::DeleteRolePolicyRequest, nil, return_type: Nil,
      errors: [{LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}, {UnmodifiableEntityException, "UnmodifiableEntity", "UnmodifiableEntityException"}]

    # Deletes a SAML provider resource in IAM.
    #
    # Deleting the provider resource from IAM does not update any roles that
    # reference the SAML provider resource's ARN as a principal in their
    # trust policies. Any attempt to assume a role that references a
    # non-existent provider resource ARN fails.
    #
    # **Note:**
    #
    # This operation requires [Signature Version
    # 4](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html).
    query_operation delete_saml_provider, "DeleteSAMLProvider", ::AWS::IAM::DeleteSAMLProviderRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes the specified server certificate.
    #
    # For more information about working with server certificates, see
    # [Working with server
    # certificates](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_server-certs.html)
    # in the *IAM User Guide*. This topic also includes a list of Amazon Web
    # Services services that can use the server certificates that you manage
    # with IAM.
    #
    # **Important:**
    #
    # If you are using a server certificate with Elastic Load Balancing,
    # deleting the certificate could have implications for your application.
    # If Elastic Load Balancing doesn't detect the deletion of bound
    # certificates, it may continue to use the certificates. This could
    # cause Elastic Load Balancing to stop accepting traffic. We recommend
    # that you remove the reference to the certificate from Elastic Load
    # Balancing before using this command to delete the certificate. For
    # more information, see
    # [DeleteLoadBalancerListeners](https://docs.aws.amazon.com/ElasticLoadBalancing/latest/APIReference/API_DeleteLoadBalancerListeners.html)
    # in the *Elastic Load Balancing API Reference*.
    query_operation delete_server_certificate, "DeleteServerCertificate", ::AWS::IAM::DeleteServerCertificateRequest, nil, return_type: Nil,
      errors: [{DeleteConflictException, "DeleteConflict", "DeleteConflictException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Submits a service-linked role deletion request and returns a
    # `DeletionTaskId`, which you can use to check the status of the
    # deletion. Before you call this operation, confirm that the role has no
    # active sessions and that any resources used by the role in the linked
    # service are deleted. If you call this operation more than once for the
    # same service-linked role and an earlier deletion task is not complete,
    # then the `DeletionTaskId` of the earlier request is returned.
    #
    # If you submit a deletion request for a service-linked role whose
    # linked service is still accessing a resource, then the deletion task
    # fails. If it fails, the
    # [GetServiceLinkedRoleDeletionStatus](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetServiceLinkedRoleDeletionStatus.html)
    # operation returns the reason for the failure, usually including the
    # resources that must be deleted. To delete the service-linked role, you
    # must first remove those resources from the linked service and then
    # submit the deletion request again. Resources are specific to the
    # service that is linked to the role. For more information about
    # removing resources from a service, see the [Amazon Web Services
    # documentation](http://docs.aws.amazon.com/) for your service.
    #
    # For more information about service-linked roles, see [Roles terms and
    # concepts: Amazon Web Services service-linked
    # role](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_terms-and-concepts.html#iam-term-service-linked-role)
    # in the *IAM User Guide*.
    query_operation delete_service_linked_role, "DeleteServiceLinkedRole", ::AWS::IAM::DeleteServiceLinkedRoleRequest, ::AWS::IAM::DeleteServiceLinkedRoleResponse,
      errors: [{LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes the specified service-specific credential.
    query_operation delete_service_specific_credential, "DeleteServiceSpecificCredential", ::AWS::IAM::DeleteServiceSpecificCredentialRequest, nil, return_type: Nil,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}]

    # Deletes a signing certificate associated with the specified IAM user.
    #
    # If you do not specify a user name, IAM determines the user name
    # implicitly based on the Amazon Web Services access key ID signing the
    # request. This operation works for access keys under the Amazon Web
    # Services account. Consequently, you can use this operation to manage
    # Amazon Web Services account root user credentials even if the Amazon
    # Web Services account has no associated IAM users.
    query_operation delete_signing_certificate, "DeleteSigningCertificate", ::AWS::IAM::DeleteSigningCertificateRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes the specified SSH public key.
    #
    # The SSH public key deleted by this operation is used only for
    # authenticating the associated IAM user to an CodeCommit repository.
    # For more information about using SSH keys to authenticate to an
    # CodeCommit repository, see [Set up CodeCommit for SSH
    # connections](https://docs.aws.amazon.com/codecommit/latest/userguide/setting-up-credentials-ssh.html)
    # in the *CodeCommit User Guide*.
    query_operation delete_ssh_public_key, "DeleteSSHPublicKey", ::AWS::IAM::DeleteSSHPublicKeyRequest, nil, return_type: Nil,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}]

    # Deletes the specified IAM user. Unlike the Amazon Web Services
    # Management Console, when you delete a user programmatically, you must
    # delete the items attached to the user manually, or the deletion fails.
    # For more information, see [Deleting an IAM
    # user](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_users_manage.html#id_users_deleting_cli).
    # Before attempting to delete a user, remove the following items:
    #
    # - Password
    #   ([DeleteLoginProfile](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteLoginProfile.html))
    # - Access keys
    #   ([DeleteAccessKey](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteAccessKey.html))
    # - Signing certificate
    #   ([DeleteSigningCertificate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteSigningCertificate.html))
    # - SSH public key
    #   ([DeleteSSHPublicKey](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteSSHPublicKey.html))
    # - Git credentials
    #   ([DeleteServiceSpecificCredential](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteServiceSpecificCredential.html))
    # - Multi-factor authentication (MFA) device
    #   ([DeactivateMFADevice](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeactivateMFADevice.html),
    #   [DeleteVirtualMFADevice](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteVirtualMFADevice.html))
    # - Inline policies
    #   ([DeleteUserPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteUserPolicy.html))
    # - Attached managed policies
    #   ([DetachUserPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DetachUserPolicy.html))
    # - Group memberships
    #   ([RemoveUserFromGroup](https://docs.aws.amazon.com/IAM/latest/APIReference/API_RemoveUserFromGroup.html))
    query_operation delete_user, "DeleteUser", ::AWS::IAM::DeleteUserRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {DeleteConflictException, "DeleteConflict", "DeleteConflictException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes the permissions boundary for the specified IAM user.
    #
    # **Important:**
    #
    # Deleting the permissions boundary for a user might increase its
    # permissions by allowing the user to perform all the actions granted in
    # its permissions policies.
    query_operation delete_user_permissions_boundary, "DeleteUserPermissionsBoundary", ::AWS::IAM::DeleteUserPermissionsBoundaryRequest, nil, return_type: Nil,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes the specified inline policy that is embedded in the specified
    # IAM user.
    #
    # A user can also have managed policies attached to it. To detach a
    # managed policy from a user, use
    # [DetachUserPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DetachUserPolicy.html).
    # For more information about policies, refer to [Managed policies and
    # inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    query_operation delete_user_policy, "DeleteUserPolicy", ::AWS::IAM::DeleteUserPolicyRequest, nil, return_type: Nil,
      errors: [{LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes a virtual MFA device.
    #
    # **Note:**
    #
    # You must deactivate a user's virtual MFA device before you can delete
    # it. For information about deactivating MFA devices, see
    # [DeactivateMFADevice](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeactivateMFADevice.html).
    query_operation delete_virtual_mfa_device, "DeleteVirtualMFADevice", ::AWS::IAM::DeleteVirtualMFADeviceRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {DeleteConflictException, "DeleteConflict", "DeleteConflictException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes a workload identity provider.
    #
    # The provider must be empty first. A workload identity template that
    # still references it causes `DeleteConflictException`. Delete every
    # X.509 outbound signer on the provider before you delete the provider
    # itself. A provider that does not exist returns `NoSuchEntityException`
    # rather than success, so a mis-addressed ARN cannot read as a completed
    # delete.
    #
    # The response carries a `DeletionTaskId`, a unique token that expires
    # 24 hours after the call. Pass it to
    # [GetWorkloadIdentityProviderDeletionStatus](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityProviderDeletionStatus.html)
    # to read the status of the deletion.
    query_operation delete_workload_identity_provider, "DeleteWorkloadIdentityProvider", ::AWS::IAM::DeleteWorkloadIdentityProviderRequest, ::AWS::IAM::DeleteWorkloadIdentityProviderResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {DeleteConflictException, "DeleteConflict", "DeleteConflictException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Permanently removes one X.509 outbound signer entry from a workload
    # identity provider. The provider stops signing with that entry's
    # certificate authority, and IAM stops publishing the entry's trust
    # material. The certificate authority itself is not deleted.
    #
    # For an organization-scoped provider, only the organization's
    # management account or a delegated administrator can call this
    # operation.
    #
    # **Important:**
    #
    # Credentials issued by a deleted signer can no longer be verified. To
    # stop signing while keeping existing credentials verifiable, use
    # [DisableWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DisableWorkloadIdentityProviderOutboundSigner.html)
    # and wait until the signer is `INACTIVE` before you delete it.
    #
    # You can delete a `VALIDATING` or an `INACTIVE` entry. IAM rejects an
    # `ACTIVE` or an `IN_TRANSITION` entry with `InvalidInputException`, so
    # disable the signer first.
    #
    # You identify the entry by its certificate authority, through the
    # identifier and the account. IAM removes only that entry, even if the
    # slot holds others. After you delete the last entry in a slot,
    # [CreateWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateWorkloadIdentityProviderOutboundSigner.html)
    # can fill the slot again.
    #
    # IAM releases the association in Amazon Web Services Private CA using
    # your credentials. If Amazon Web Services Private CA refuses to release
    # the association, IAM removes nothing. If Amazon Web Services Private
    # CA reports that the association is already gone, the deletion goes
    # ahead. In neither case is the certificate authority or its certificate
    # deleted. The certificate authority remains in Amazon Web Services
    # Private CA in your account, and deleting it there is a separate action
    # that you take yourself.
    #
    # Delete every X.509 outbound signer on a provider before you delete the
    # provider itself.
    query_operation delete_workload_identity_provider_outbound_signer, "DeleteWorkloadIdentityProviderOutboundSigner", ::AWS::IAM::DeleteWorkloadIdentityProviderOutboundSignerRequest, ::AWS::IAM::DeleteWorkloadIdentityProviderOutboundSignerResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Removes the resource policy from a workload identity provider and
    # leaves the provider in place.
    #
    # **Important:**
    #
    # Removing the policy while member accounts hold records bound to this
    # provider leaves those members unable to delete their own records,
    # because
    # [DeleteWorkloadIdentityTemplate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteWorkloadIdentityTemplate.html)
    # requires `iam:DisassociateWorkloadIdentityTemplate` permission on the
    # provider.
    query_operation delete_workload_identity_provider_resource_policy, "DeleteWorkloadIdentityProviderResourcePolicy", ::AWS::IAM::DeleteWorkloadIdentityProviderResourcePolicyRequest, ::AWS::IAM::DeleteWorkloadIdentityProviderResourcePolicyResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Deletes a workload identity template, addressed by its own ARN. A
    # template that does not exist returns `NoSuchEntityException` rather
    # than success, so a mis-addressed ARN cannot read as a completed
    # delete.
    query_operation delete_workload_identity_template, "DeleteWorkloadIdentityTemplate", ::AWS::IAM::DeleteWorkloadIdentityTemplateRequest, ::AWS::IAM::DeleteWorkloadIdentityTemplateResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Removes a workload identity template's attestation policy and leaves
    # the template itself in place. The template admits nothing until a
    # policy is set again.
    #
    # A template that holds no policy returns `NoSuchEntityException` rather
    # than success.
    query_operation delete_workload_identity_template_attestation_policy, "DeleteWorkloadIdentityTemplateAttestationPolicy", ::AWS::IAM::DeleteWorkloadIdentityTemplateAttestationPolicyRequest, ::AWS::IAM::DeleteWorkloadIdentityTemplateAttestationPolicyResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Removes the specified managed policy from the specified IAM group.
    #
    # A group can also have inline policies embedded with it. To delete an
    # inline policy, use
    # [DeleteGroupPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteGroupPolicy.html).
    # For information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    query_operation detach_group_policy, "DetachGroupPolicy", ::AWS::IAM::DetachGroupPolicyRequest, nil, return_type: Nil,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Removes the specified managed policy from the specified role.
    #
    # A role can also have inline policies embedded with it. To delete an
    # inline policy, use
    # [DeleteRolePolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteRolePolicy.html).
    # For information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    query_operation detach_role_policy, "DetachRolePolicy", ::AWS::IAM::DetachRolePolicyRequest, nil, return_type: Nil,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}, {UnmodifiableEntityException, "UnmodifiableEntity", "UnmodifiableEntityException"}]

    # Removes the specified managed policy from the specified user.
    #
    # A user can also have inline policies embedded with it. To delete an
    # inline policy, use
    # [DeleteUserPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteUserPolicy.html).
    # For information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    query_operation detach_user_policy, "DetachUserPolicy", ::AWS::IAM::DetachUserPolicyRequest, nil, return_type: Nil,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Disables your organization's ability to create organization-level
    # resources. An organization-level resource is an IAM resource that your
    # organization owns instead of an individual Amazon Web Services account
    # owning it. After you disable this capability, your organization
    # returns to its default state and cannot create organization-level
    # resources until the management account enables the capability again.
    #
    # The organization-level resources that this capability governs include
    # workload identity providers and workload identity templates that you
    # create with a `ResourceScope` of `ORGANIZATION`.
    #
    # Delete your organization's organization-level resources before you
    # call this operation. If any organization-level resource still exists,
    # IAM rejects the request with
    # `OrganizationLevelResourcesExistException`. To delete an
    # organization-scoped workload identity provider or workload identity
    # template, see
    # [DeleteWorkloadIdentityProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteWorkloadIdentityProvider.html)
    # and
    # [DeleteWorkloadIdentityTemplate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteWorkloadIdentityTemplate.html).
    #
    # This operation acts on the organization that the calling account
    # belongs to. Only the management account of that organization can call
    # this operation. A delegated administrator for IAM cannot call it.
    query_operation disable_organization_level_resources, "DisableOrganizationLevelResources", ::AWS::IAM::DisableOrganizationLevelResourcesRequest, ::AWS::IAM::DisableOrganizationLevelResourcesResponse,
      errors: [CallerIsNotManagementAccountException, OrganizationLevelResourcesExistException, OrganizationNotFoundException, OrganizationNotInAllFeaturesModeException, ServiceAccessNotEnabledException, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Disables the management of privileged root user credentials across
    # member accounts in your organization. When you disable this feature,
    # the management account and the delegated administrator for IAM can no
    # longer manage root user credentials for member accounts in your
    # organization.
    query_operation disable_organizations_root_credentials_management, "DisableOrganizationsRootCredentialsManagement", ::AWS::IAM::DisableOrganizationsRootCredentialsManagementRequest, ::AWS::IAM::DisableOrganizationsRootCredentialsManagementResponse,
      errors: [AccountNotManagementOrDelegatedAdministratorException, OrganizationNotFoundException, OrganizationNotInAllFeaturesModeException, ServiceAccessNotEnabledException]

    # Disables root user sessions for privileged tasks across member
    # accounts in your organization. When you disable this feature, the
    # management account and the delegated administrator for IAM can no
    # longer perform privileged tasks on member accounts in your
    # organization.
    query_operation disable_organizations_root_sessions, "DisableOrganizationsRootSessions", ::AWS::IAM::DisableOrganizationsRootSessionsRequest, ::AWS::IAM::DisableOrganizationsRootSessionsResponse,
      errors: [AccountNotManagementOrDelegatedAdministratorException, OrganizationNotFoundException, OrganizationNotInAllFeaturesModeException, ServiceAccessNotEnabledException]

    # Disables the outbound identity federation feature for your Amazon Web
    # Services account. When disabled, IAM principals in the account cannot
    # use the `GetWebIdentityToken` API to obtain JSON Web Tokens (JWTs) for
    # authentication with external services. This operation does not affect
    # tokens that were issued before the feature was disabled.
    query_operation disable_outbound_web_identity_federation, "DisableOutboundWebIdentityFederation", nil, nil, return_type: Nil,
      errors: [{FeatureDisabledException, "FeatureDisabled", "FeatureDisabledException"}]

    # Immediately stops a workload identity provider from issuing X.509
    # credentials.
    #
    # For an organization-scoped provider, only the organization's
    # management account or a delegated administrator can call this
    # operation.
    #
    # - **It stops every X.509 signer that is signing or waiting to sign**
    #   – That includes both halves of a rotation in progress, across all
    #   slots. A signing entry gets an `EndSigningTime` of now, and an entry
    #   still in `IN_TRANSITION` stops before it ever signs.
    # - **It keeps trust material published for 12 hours** – Every stopped
    #   entry gets a `DiscoveryExpirationTime` of now plus 12 hours, so
    #   credentials it already issued keep verifying. Stopped entries become
    #   `VALIDATING`, then `INACTIVE` after 12 hours.
    # - **It removes nothing** – IAM keeps the certificate authority
    #   associations and the signer configuration, so
    #   [EnableWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_EnableWorkloadIdentityProviderOutboundSigner.html)
    #   can resume signing.
    # - **It is idempotent** – Calling it again while a signer is still
    #   `VALIDATING` succeeds and changes nothing.
    query_operation disable_workload_identity_provider_outbound_signer, "DisableWorkloadIdentityProviderOutboundSigner", ::AWS::IAM::DisableWorkloadIdentityProviderOutboundSignerRequest, ::AWS::IAM::DisableWorkloadIdentityProviderOutboundSignerResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Enables the specified MFA device and associates it with the specified
    # IAM user. When enabled, the MFA device is required for every
    # subsequent login by the IAM user associated with the device.
    query_operation enable_mfa_device, "EnableMFADevice", ::AWS::IAM::EnableMFADeviceRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {EntityTemporarilyUnmodifiableException, "EntityTemporarilyUnmodifiable", "EntityTemporarilyUnmodifiableException"}, {InvalidAuthenticationCodeException, "InvalidAuthenticationCode", "InvalidAuthenticationCodeException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Enables your organization to create organization-level resources. An
    # organization-level resource is an IAM resource that your organization
    # owns instead of an individual Amazon Web Services account owning it.
    #
    # Creating organization-level resources is an opt-in capability. Your
    # organization cannot create organization-level resources until the
    # management account enables the capability by calling this operation.
    #
    # The organization-level resources that this capability governs include
    # workload identity providers and workload identity templates that you
    # create with a `ResourceScope` of `ORGANIZATION`. For more information,
    # see
    # [CreateWorkloadIdentityProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateWorkloadIdentityProvider.html)
    # and
    # [CreateWorkloadIdentityTemplate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateWorkloadIdentityTemplate.html).
    #
    # This operation acts on the organization that the calling account
    # belongs to. Only the management account of that organization can call
    # this operation. A delegated administrator for IAM cannot call it.
    #
    # Before you call this operation, your organization must be configured
    # with the following settings:
    #
    # - You must manage your Amazon Web Services accounts in
    #   [Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_introduction.html).
    # - Your organization must have All features enabled. For more
    #   information, see [Available feature
    #   sets](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#feature-set)
    #   in the *Organizations User Guide*.
    # - Enable trusted access for Identity and Access Management in
    #   Organizations. For details, see [IAM and
    #   Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-iam.html)
    #   in the *Organizations User Guide*.
    query_operation enable_organization_level_resources, "EnableOrganizationLevelResources", ::AWS::IAM::EnableOrganizationLevelResourcesRequest, ::AWS::IAM::EnableOrganizationLevelResourcesResponse,
      errors: [CallerIsNotManagementAccountException, OrganizationNotFoundException, OrganizationNotInAllFeaturesModeException, ServiceAccessNotEnabledException, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Enables the management of privileged root user credentials across
    # member accounts in your organization. When you enable root credentials
    # management for [centralized root
    # access](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_root-user.html#id_root-user-access-management),
    # the management account and the delegated administrator for IAM can
    # manage root user credentials for member accounts in your organization.
    #
    # Before you enable centralized root access, you must have an account
    # configured with the following settings:
    #
    # - You must manage your Amazon Web Services accounts in
    #   [Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_introduction.html).
    # - Enable trusted access for Identity and Access Management in
    #   Organizations. For details, see [IAM and
    #   Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-iam.html)
    #   in the *Organizations User Guide*.
    query_operation enable_organizations_root_credentials_management, "EnableOrganizationsRootCredentialsManagement", ::AWS::IAM::EnableOrganizationsRootCredentialsManagementRequest, ::AWS::IAM::EnableOrganizationsRootCredentialsManagementResponse,
      errors: [AccountNotManagementOrDelegatedAdministratorException, CallerIsNotManagementAccountException, OrganizationNotFoundException, OrganizationNotInAllFeaturesModeException, ServiceAccessNotEnabledException]

    # Allows the management account or delegated administrator to perform
    # privileged tasks on member accounts in your organization. For more
    # information, see [Centrally manage root access for member
    # accounts](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_root-user.html#id_root-user-access-management)
    # in the *Identity and Access Management User Guide*.
    #
    # Before you enable this feature, you must have an account configured
    # with the following settings:
    #
    # - You must manage your Amazon Web Services accounts in
    #   [Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_introduction.html).
    # - Enable trusted access for Identity and Access Management in
    #   Organizations. For details, see [IAM and
    #   Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-ra.html)
    #   in the *Organizations User Guide*.
    query_operation enable_organizations_root_sessions, "EnableOrganizationsRootSessions", ::AWS::IAM::EnableOrganizationsRootSessionsRequest, ::AWS::IAM::EnableOrganizationsRootSessionsResponse,
      errors: [AccountNotManagementOrDelegatedAdministratorException, CallerIsNotManagementAccountException, OrganizationNotFoundException, OrganizationNotInAllFeaturesModeException, ServiceAccessNotEnabledException]

    # Enables the outbound identity federation feature for your Amazon Web
    # Services account. When enabled, IAM principals in your account can use
    # the `GetWebIdentityToken` API to obtain JSON Web Tokens (JWTs) for
    # secure authentication with external services. This operation also
    # generates a unique issuer URL for your Amazon Web Services account.
    query_operation enable_outbound_web_identity_federation, "EnableOutboundWebIdentityFederation", nil, ::AWS::IAM::EnableOutboundWebIdentityFederationResponse,
      errors: [{FeatureEnabledException, "FeatureEnabled", "FeatureEnabledException"}]

    # Resumes X.509 signing that was stopped with
    # [DisableWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DisableWorkloadIdentityProviderOutboundSigner.html).
    #
    # For an organization-scoped provider, only the organization's
    # management account or a delegated administrator can call this
    # operation.
    #
    # In each slot, IAM resumes the entry that stopped signing most
    # recently, even if that entry has already become `INACTIVE`. Each
    # resumed entry returns to `IN_TRANSITION` and IAM clears its end and
    # expiration times. The entry starts signing after
    # `SigningDelayInHours`, so its trust material reaches verifiers again
    # first. Other entries keep retiring on their own schedule.
    #
    # Two rules govern which entries IAM can resume. IAM never resumes an
    # entry that a cancelled rotation stopped before it ever signed, and it
    # does resume an entry that you disabled during its `IN_TRANSITION`
    # period.
    #
    # **Important:**
    #
    # IAM does not recheck the certificate authority when it resumes a
    # signer. Confirm that the certificate authority is still active in
    # Amazon Web Services Private CA before you enable the signer.
    # Otherwise, credentials issued after signing resumes fail.
    query_operation enable_workload_identity_provider_outbound_signer, "EnableWorkloadIdentityProviderOutboundSigner", ::AWS::IAM::EnableWorkloadIdentityProviderOutboundSignerRequest, ::AWS::IAM::EnableWorkloadIdentityProviderOutboundSignerResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Generates a credential report for the Amazon Web Services account. For
    # more information about the credential report, see [Getting credential
    # reports](https://docs.aws.amazon.com/IAM/latest/UserGuide/credential-reports.html)
    # in the *IAM User Guide*.
    query_operation generate_credential_report, "GenerateCredentialReport", nil, ::AWS::IAM::GenerateCredentialReportResponse,
      errors: [{LimitExceededException, "LimitExceeded", "LimitExceededException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Generates a report for service last accessed data for Organizations.
    # You can generate a report for any entities (organization root,
    # organizational unit, or account) or policies in your organization.
    #
    # To call this operation, you must be signed in using your Organizations
    # management account credentials. You can use your long-term IAM user or
    # root user credentials, or temporary credentials from assuming an IAM
    # role. SCPs must be enabled for your organization root. You must have
    # the required IAM and Organizations permissions. For more information,
    # see [Refining permissions using service last accessed
    # data](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html)
    # in the *IAM User Guide*.
    #
    # You can generate a service last accessed data report for entities by
    # specifying only the entity's path. This data includes a list of
    # services that are allowed by any service control policies (SCPs) that
    # apply to the entity.
    #
    # You can generate a service last accessed data report for a policy by
    # specifying an entity's path and an optional Organizations policy ID.
    # This data includes a list of services that are allowed by the
    # specified SCP.
    #
    # For each service in both report types, the data includes the most
    # recent account activity that the policy allows to account principals
    # in the entity or the entity's children. For important information
    # about the data, reporting period, permissions required,
    # troubleshooting, and supported Regions see [Reducing permissions using
    # service last accessed
    # data](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html)
    # in the *IAM User Guide*.
    #
    # **Important:**
    #
    # The data includes all attempts to access Amazon Web Services, not just
    # the successful ones. This includes all attempts that were made using
    # the Amazon Web Services Management Console, the Amazon Web Services
    # API through any of the SDKs, or any of the command line tools. An
    # unexpected entry in the service last accessed data does not mean that
    # an account has been compromised, because the request might have been
    # denied. Refer to your CloudTrail logs as the authoritative source for
    # information about all API calls and whether they were successful or
    # denied access. For more information, see [Logging IAM events with
    # CloudTrail](https://docs.aws.amazon.com/IAM/latest/UserGuide/cloudtrail-integration.html)
    # in the *IAM User Guide*.
    #
    # This operation returns a `JobId`. Use this parameter in the
    # `GetOrganizationsAccessReport` operation to check the status of the
    # report generation. To check the status of this request, use the
    # `JobId` parameter in the `GetOrganizationsAccessReport` operation and
    # test the `JobStatus` response parameter. When the job is complete, you
    # can retrieve the report.
    #
    # To generate a service last accessed data report for entities, specify
    # an entity path without specifying the optional Organizations policy
    # ID. The type of entity that you specify determines the data returned
    # in the report.
    #
    # - **Root** – When you specify the organizations root as the entity,
    #   the resulting report lists all of the services allowed by SCPs that
    #   are attached to your root. For each service, the report includes
    #   data for all accounts in your organization except the management
    #   account, because the management account is not limited by SCPs.
    # - **OU** – When you specify an organizational unit (OU) as the
    #   entity, the resulting report lists all of the services allowed by
    #   SCPs that are attached to the OU and its parents. For each service,
    #   the report includes data for all accounts in the OU or its children.
    #   This data excludes the management account, because the management
    #   account is not limited by SCPs.
    # - **management account** – When you specify the management account,
    #   the resulting report lists all Amazon Web Services services, because
    #   the management account is not limited by SCPs. For each service, the
    #   report includes data for only the management account.
    # - **Account** – When you specify another account as the entity, the
    #   resulting report lists all of the services allowed by SCPs that are
    #   attached to the account and its parents. For each service, the
    #   report includes data for only the specified account.
    #
    # To generate a service last accessed data report for policies, specify
    # an entity path and the optional Organizations policy ID. The type of
    # entity that you specify determines the data returned for each service.
    #
    # - **Root** – When you specify the root entity and a policy ID, the
    #   resulting report lists all of the services that are allowed by the
    #   specified SCP. For each service, the report includes data for all
    #   accounts in your organization to which the SCP applies. This data
    #   excludes the management account, because the management account is
    #   not limited by SCPs. If the SCP is not attached to any entities in
    #   the organization, then the report will return a list of services
    #   with no data.
    # - **OU** – When you specify an OU entity and a policy ID, the
    #   resulting report lists all of the services that are allowed by the
    #   specified SCP. For each service, the report includes data for all
    #   accounts in the OU or its children to which the SCP applies. This
    #   means that other accounts outside the OU that are affected by the
    #   SCP might not be included in the data. This data excludes the
    #   management account, because the management account is not limited by
    #   SCPs. If the SCP is not attached to the OU or one of its children,
    #   the report will return a list of services with no data.
    # - **management account** – When you specify the management account,
    #   the resulting report lists all Amazon Web Services services, because
    #   the management account is not limited by SCPs. If you specify a
    #   policy ID in the CLI or API, the policy is ignored. For each
    #   service, the report includes data for only the management account.
    # - **Account** – When you specify another account entity and a policy
    #   ID, the resulting report lists all of the services that are allowed
    #   by the specified SCP. For each service, the report includes data for
    #   only the specified account. This means that other accounts in the
    #   organization that are affected by the SCP might not be included in
    #   the data. If the SCP is not attached to the account, the report will
    #   return a list of services with no data.
    #
    # **Note:**
    #
    # Service last accessed data does not use other policy types when
    # determining whether a principal could access a service. These other
    # policy types include identity-based policies, resource-based policies,
    # access control lists, IAM permissions boundaries, and STS assume role
    # policies. It only applies SCP logic. For more about the evaluation of
    # policy types, see [Evaluating
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_evaluation-logic.html#policy-eval-basics)
    # in the *IAM User Guide*.
    #
    # For more information about service last accessed data, see [Reducing
    # policy scope by viewing user
    # activity](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html)
    # in the *IAM User Guide*.
    query_operation generate_organizations_access_report, "GenerateOrganizationsAccessReport", ::AWS::IAM::GenerateOrganizationsAccessReportRequest, ::AWS::IAM::GenerateOrganizationsAccessReportResponse,
      errors: [{ReportGenerationLimitExceededException, "ReportGenerationLimitExceeded", "ReportGenerationLimitExceededException"}]

    # Generates a report that includes details about when an IAM resource
    # (user, group, role, or policy) was last used in an attempt to access
    # Amazon Web Services services. Recent activity usually appears within
    # four hours. IAM reports activity for at least the last 400 days, or
    # less if your Region began supporting this feature within the last
    # year. For more information, see [Regions where data is
    # tracked](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html#access-advisor_tracking-period).
    # For more information about services and actions for which action last
    # accessed information is displayed, see [IAM action last accessed
    # information services and
    # actions](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor-action-last-accessed.html).
    #
    # **Important:**
    #
    # The service last accessed data includes all attempts to access an
    # Amazon Web Services API, not just the successful ones. This includes
    # all attempts that were made using the Amazon Web Services Management
    # Console, the Amazon Web Services API through any of the SDKs, or any
    # of the command line tools. An unexpected entry in the service last
    # accessed data does not mean that your account has been compromised,
    # because the request might have been denied. Refer to your CloudTrail
    # logs as the authoritative source for information about all API calls
    # and whether they were successful or denied access. For more
    # information, see [Logging IAM events with
    # CloudTrail](https://docs.aws.amazon.com/IAM/latest/UserGuide/cloudtrail-integration.html)
    # in the *IAM User Guide*.
    #
    # The `GenerateServiceLastAccessedDetails` operation returns a `JobId`.
    # Use this parameter in the following operations to retrieve the
    # following details from your report:
    #
    # - [GetServiceLastAccessedDetails](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetServiceLastAccessedDetails.html)
    #   – Use this operation for users, groups, roles, or policies to list
    #   every Amazon Web Services service that the resource could access
    #   using permissions policies. For each service, the response includes
    #   information about the most recent access attempt. The `JobId`
    #   returned by `GenerateServiceLastAccessedDetail` must be used by the
    #   same role within a session, or by the same user when used to call
    #   `GetServiceLastAccessedDetail`.
    # - [GetServiceLastAccessedDetailsWithEntities](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetServiceLastAccessedDetailsWithEntities.html)
    #   – Use this operation for groups and policies to list information
    #   about the associated entities (users or roles) that attempted to
    #   access a specific Amazon Web Services service.
    #
    # To check the status of the `GenerateServiceLastAccessedDetails`
    # request, use the `JobId` parameter in the same operations and test the
    # `JobStatus` response parameter.
    #
    # For additional information about the permissions policies that allow
    # an identity (user, group, or role) to access specific services, use
    # the
    # [ListPoliciesGrantingServiceAccess](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListPoliciesGrantingServiceAccess.html)
    # operation.
    #
    # **Note:**
    #
    # Service last accessed data does not use other policy types when
    # determining whether a resource could access a service. These other
    # policy types include resource-based policies, access control lists,
    # Organizations policies, IAM permissions boundaries, and STS assume
    # role policies. It only applies permissions policy logic. For more
    # about the evaluation of policy types, see [Evaluating
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_evaluation-logic.html#policy-eval-basics)
    # in the *IAM User Guide*.
    #
    # For more information about service and action last accessed data, see
    # [Reducing permissions using service last accessed
    # data](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html)
    # in the *IAM User Guide*.
    query_operation generate_service_last_accessed_details, "GenerateServiceLastAccessedDetails", ::AWS::IAM::GenerateServiceLastAccessedDetailsRequest, ::AWS::IAM::GenerateServiceLastAccessedDetailsResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}]

    # Retrieves information about when the specified access key was last
    # used. The information includes the date and time of last use, along
    # with the Amazon Web Services service and Region that were specified in
    # the last request made with that key.
    query_operation get_access_key_last_used, "GetAccessKeyLastUsed", ::AWS::IAM::GetAccessKeyLastUsedRequest, ::AWS::IAM::GetAccessKeyLastUsedResponse

    # Retrieves information about all IAM users, groups, roles, and policies
    # in your Amazon Web Services account, including their relationships to
    # one another. Use this operation to obtain a snapshot of the
    # configuration of IAM permissions (users, groups, roles, and policies)
    # in your account.
    #
    # **Note:**
    #
    # Policies returned by this operation are URL-encoded compliant with
    # [RFC 3986](https://tools.ietf.org/html/rfc3986). You can use a URL
    # decoding method to convert the policy back to plain JSON text. For
    # example, if you use Java, you can use the `decode` method of the
    # `java.net.URLDecoder` utility class in the Java SDK. Other languages
    # and SDKs provide similar functionality, and some SDKs do this decoding
    # automatically.
    #
    # You can optionally filter the results using the `Filter` parameter.
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters.
    query_operation get_account_authorization_details, "GetAccountAuthorizationDetails", ::AWS::IAM::GetAccountAuthorizationDetailsRequest, ::AWS::IAM::GetAccountAuthorizationDetailsResponse,
      errors: [{ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves the password policy for the Amazon Web Services account.
    # This tells you the complexity requirements and mandatory rotation
    # periods for the IAM user passwords in your account. For more
    # information about using a password policy, see [Managing an IAM
    # password
    # policy](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_ManagingPasswordPolicies.html).
    query_operation get_account_password_policy, "GetAccountPasswordPolicy", nil, ::AWS::IAM::GetAccountPasswordPolicyResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves the account-level properties for the caller's Amazon Web
    # Services account. Account properties are configuration settings that
    # control account-wide IAM features such as Role Manager.
    #
    # The service returns properties as key-value pairs in
    # `Namespace/PropertyName` format. Each namespace groups related
    # configuration settings. Use
    # [PutAccountProperties](https://docs.aws.amazon.com/IAM/latest/APIReference/API_PutAccountProperties.html)
    # to modify these properties.
    query_operation get_account_properties, "GetAccountProperties", ::AWS::IAM::GetAccountPropertiesRequest, ::AWS::IAM::GetAccountPropertiesResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves information about IAM entity usage and IAM quotas in the
    # Amazon Web Services account.
    #
    # For information about IAM quotas, see [IAM and STS
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html)
    # in the *IAM User Guide*.
    query_operation get_account_summary, "GetAccountSummary", nil, ::AWS::IAM::GetAccountSummaryResponse,
      errors: [{ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Gets a list of all of the context keys referenced in the input
    # policies. The policies are supplied as a list of one or more strings.
    # To get the context keys from policies associated with an IAM user,
    # group, or role, use
    # [GetContextKeysForPrincipalPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetContextKeysForPrincipalPolicy.html).
    #
    # Context keys are variables maintained by Amazon Web Services and its
    # services that provide details about the context of an API query
    # request. Context keys can be evaluated by testing against a value
    # specified in an IAM policy. Use `GetContextKeysForCustomPolicy` to
    # understand what key names and values you must supply when you call
    # [SimulateCustomPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_SimulateCustomPolicy.html).
    # Note that all parameters are shown in unencoded form here for clarity
    # but must be URL encoded to be included as a part of a real HTML
    # request.
    query_operation get_context_keys_for_custom_policy, "GetContextKeysForCustomPolicy", ::AWS::IAM::GetContextKeysForCustomPolicyRequest, ::AWS::IAM::GetContextKeysForPolicyResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}]

    # Gets a list of all of the context keys referenced in all the IAM
    # policies that are attached to the specified IAM entity. The entity can
    # be an IAM user, group, or role. If you specify a user, then the
    # request also includes all of the policies attached to groups that the
    # user is a member of.
    #
    # You can optionally include a list of one or more additional policies,
    # specified as strings. If you want to include *only* a list of policies
    # by string, use
    # [GetContextKeysForCustomPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetContextKeysForCustomPolicy.html)
    # instead.
    #
    # **Note:** This operation discloses information about the permissions
    # granted to other users. If you do not want users to see other user's
    # permissions, then consider allowing them to use
    # [GetContextKeysForCustomPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetContextKeysForCustomPolicy.html)
    # instead.
    #
    # Context keys are variables maintained by Amazon Web Services and its
    # services that provide details about the context of an API query
    # request. Context keys can be evaluated by testing against a value in
    # an IAM policy. Use
    # [GetContextKeysForPrincipalPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetContextKeysForPrincipalPolicy.html)
    # to understand what key names and values you must supply when you call
    # [SimulatePrincipalPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_SimulatePrincipalPolicy.html).
    # This operation doesn't return context keys referenced by service
    # control policies (SCPs). Only context keys referenced by the
    # identity-based policies attached to the specified entity, and any
    # additional policies that you provide, are included.
    query_operation get_context_keys_for_principal_policy, "GetContextKeysForPrincipalPolicy", ::AWS::IAM::GetContextKeysForPrincipalPolicyRequest, ::AWS::IAM::GetContextKeysForPolicyResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}]

    # Retrieves a credential report for the Amazon Web Services account. For
    # more information about the credential report, see [Getting credential
    # reports](https://docs.aws.amazon.com/IAM/latest/UserGuide/credential-reports.html)
    # in the *IAM User Guide*.
    query_operation get_credential_report, "GetCredentialReport", nil, ::AWS::IAM::GetCredentialReportResponse,
      errors: [{CredentialReportExpiredException, "ReportExpired", "CredentialReportExpiredException"}, {CredentialReportNotPresentException, "ReportNotPresent", "CredentialReportNotPresentException"}, {CredentialReportNotReadyException, "ReportInProgress", "CredentialReportNotReadyException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves information about a specific delegation request.
    #
    # If a delegation request has no owner or owner account,
    # `GetDelegationRequest` for that delegation request can be called by
    # any account. If the owner account is assigned but there is no owner
    # id, only identities within that owner account can call
    # `GetDelegationRequest` for the delegation request. Once the delegation
    # request is fully owned, the owner of the request gets a default
    # permission to get that delegation request. For more details, see
    # [Managing Permissions for Delegation
    # Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies-temporary-delegation.html#temporary-delegation-managing-permissions).
    query_operation get_delegation_request, "GetDelegationRequest", ::AWS::IAM::GetDelegationRequestRequest, ::AWS::IAM::GetDelegationRequestResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Returns a list of IAM users that are in the specified IAM group. You
    # can paginate the results using the `MaxItems` and `Marker` parameters.
    query_operation get_group, "GetGroup", ::AWS::IAM::GetGroupRequest, ::AWS::IAM::GetGroupResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves the specified inline policy document that is embedded in the
    # specified IAM group.
    #
    # **Note:**
    #
    # Policies returned by this operation are URL-encoded compliant with
    # [RFC 3986](https://tools.ietf.org/html/rfc3986). You can use a URL
    # decoding method to convert the policy back to plain JSON text. For
    # example, if you use Java, you can use the `decode` method of the
    # `java.net.URLDecoder` utility class in the Java SDK. Other languages
    # and SDKs provide similar functionality, and some SDKs do this decoding
    # automatically.
    #
    # An IAM group can also have managed policies attached to it. To
    # retrieve a managed policy document that is attached to a group, use
    # [GetPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetPolicy.html)
    # to determine the policy's default version, then use
    # [GetPolicyVersion](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetPolicyVersion.html)
    # to retrieve the policy document.
    #
    # For more information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    query_operation get_group_policy, "GetGroupPolicy", ::AWS::IAM::GetGroupPolicyRequest, ::AWS::IAM::GetGroupPolicyResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves a human readable summary for a given entity. At this time,
    # the only supported entity type is `delegation-request`
    #
    # This method uses a Large Language Model (LLM) to generate the summary.
    #
    # If a delegation request has no owner or owner account,
    # `GetHumanReadableSummary` for that delegation request can be called by
    # any account. If the owner account is assigned but there is no owner
    # id, only identities within that owner account can call
    # `GetHumanReadableSummary` for the delegation request to retrieve a
    # summary of that request. Once the delegation request is fully owned,
    # the owner of the request gets a default permission to get that
    # delegation request. For more details, read [default permissions
    # granted to delegation requests](). These rules are identical to
    # [GetDelegationRequest](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetDelegationRequest.html)
    # API behavior, such that a party who has permissions to call
    # [GetDelegationRequest](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetDelegationRequest.html)
    # for a given delegation request will always be able to retrieve the
    # human readable summary for that request.
    query_operation get_human_readable_summary, "GetHumanReadableSummary", ::AWS::IAM::GetHumanReadableSummaryRequest, ::AWS::IAM::GetHumanReadableSummaryResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves information about the specified instance profile, including
    # the instance profile's path, GUID, ARN, and role. For more information
    # about instance profiles, see [Using instance
    # profiles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use_switch-role-ec2_instance-profiles.html)
    # in the *IAM User Guide*.
    query_operation get_instance_profile, "GetInstanceProfile", ::AWS::IAM::GetInstanceProfileRequest, ::AWS::IAM::GetInstanceProfileResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves the user name for the specified IAM user. A login profile is
    # created when you create a password for the user to access the Amazon
    # Web Services Management Console. If the user does not exist or does
    # not have a password, the operation returns a 404 (`NoSuchEntity`)
    # error.
    #
    # If you create an IAM user with access to the console, the `CreateDate`
    # reflects the date you created the initial password for the user.
    #
    # If you create an IAM user with programmatic access, and then later add
    # a password for the user to access the Amazon Web Services Management
    # Console, the `CreateDate` reflects the initial password creation date.
    # A user with programmatic access does not have a login profile unless
    # you create a password for the user to access the Amazon Web Services
    # Management Console.
    query_operation get_login_profile, "GetLoginProfile", ::AWS::IAM::GetLoginProfileRequest, ::AWS::IAM::GetLoginProfileResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves information about an MFA device for a specified user.
    query_operation get_mfa_device, "GetMFADevice", ::AWS::IAM::GetMFADeviceRequest, ::AWS::IAM::GetMFADeviceResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Returns information about the specified OpenID Connect (OIDC) provider
    # resource object in IAM.
    query_operation get_open_id_connect_provider, "GetOpenIDConnectProvider", ::AWS::IAM::GetOpenIDConnectProviderRequest, ::AWS::IAM::GetOpenIDConnectProviderResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves the service last accessed data report for Organizations that
    # was previously generated using the `GenerateOrganizationsAccessReport`
    # operation. This operation retrieves the status of your report job and
    # the report contents.
    #
    # Depending on the parameters that you passed when you generated the
    # report, the data returned could include different information. For
    # details, see
    # [GenerateOrganizationsAccessReport](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GenerateOrganizationsAccessReport.html).
    #
    # To call this operation, you must be signed in to the management
    # account in your organization. SCPs must be enabled for your
    # organization root. You must have permissions to perform this
    # operation. For more information, see [Refining permissions using
    # service last accessed
    # data](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html)
    # in the *IAM User Guide*.
    #
    # For each service that principals in an account (root user, IAM users,
    # or IAM roles) could access using SCPs, the operation returns details
    # about the most recent access attempt. If there was no attempt, the
    # service is listed without details about the most recent attempt to
    # access the service. If the operation fails, it returns the reason that
    # it failed.
    #
    # By default, the list is sorted by service namespace.
    query_operation get_organizations_access_report, "GetOrganizationsAccessReport", ::AWS::IAM::GetOrganizationsAccessReportRequest, ::AWS::IAM::GetOrganizationsAccessReportResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}]

    # Retrieves the configuration information for the outbound identity
    # federation feature in your Amazon Web Services account. The response
    # includes the unique issuer URL for your Amazon Web Services account
    # and the current enabled/disabled status of the feature. Use this
    # operation to obtain the issuer URL that you need to configure trust
    # relationships with external services.
    query_operation get_outbound_web_identity_federation_info, "GetOutboundWebIdentityFederationInfo", nil, ::AWS::IAM::GetOutboundWebIdentityFederationInfoResponse,
      errors: [{FeatureDisabledException, "FeatureDisabled", "FeatureDisabledException"}]

    # Retrieves information about the specified managed policy, including
    # the policy's default version and the total number of IAM users,
    # groups, and roles to which the policy is attached. To retrieve the
    # list of the specific users, groups, and roles that the policy is
    # attached to, use
    # [ListEntitiesForPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListEntitiesForPolicy.html).
    # This operation returns metadata about the policy. To retrieve the
    # actual policy document for a specific version of the policy, use
    # [GetPolicyVersion](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetPolicyVersion.html).
    #
    # This operation retrieves information about managed policies. To
    # retrieve information about an inline policy that is embedded with an
    # IAM user, group, or role, use
    # [GetUserPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetUserPolicy.html),
    # [GetGroupPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetGroupPolicy.html),
    # or
    # [GetRolePolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetRolePolicy.html).
    #
    # For more information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    query_operation get_policy, "GetPolicy", ::AWS::IAM::GetPolicyRequest, ::AWS::IAM::GetPolicyResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves information about the specified version of the specified
    # managed policy, including the policy document.
    #
    # **Note:**
    #
    # Policies returned by this operation are URL-encoded compliant with
    # [RFC 3986](https://tools.ietf.org/html/rfc3986). You can use a URL
    # decoding method to convert the policy back to plain JSON text. For
    # example, if you use Java, you can use the `decode` method of the
    # `java.net.URLDecoder` utility class in the Java SDK. Other languages
    # and SDKs provide similar functionality, and some SDKs do this decoding
    # automatically.
    #
    # To list the available versions for a policy, use
    # [ListPolicyVersions](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListPolicyVersions.html).
    #
    # This operation retrieves information about managed policies. To
    # retrieve information about an inline policy that is embedded in a
    # user, group, or role, use
    # [GetUserPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetUserPolicy.html),
    # [GetGroupPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetGroupPolicy.html),
    # or
    # [GetRolePolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetRolePolicy.html).
    #
    # For more information about the types of policies, see [Managed
    # policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    #
    # For more information about managed policy versions, see [Versioning
    # for managed
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-versions.html)
    # in the *IAM User Guide*.
    query_operation get_policy_version, "GetPolicyVersion", ::AWS::IAM::GetPolicyVersionRequest, ::AWS::IAM::GetPolicyVersionResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves information about the specified role, including the role's
    # path, GUID, ARN, and the role's trust policy that grants permission to
    # assume the role. For more information about roles, see [IAM
    # roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # Policies returned by this operation are URL-encoded compliant with
    # [RFC 3986](https://tools.ietf.org/html/rfc3986). You can use a URL
    # decoding method to convert the policy back to plain JSON text. For
    # example, if you use Java, you can use the `decode` method of the
    # `java.net.URLDecoder` utility class in the Java SDK. Other languages
    # and SDKs provide similar functionality, and some SDKs do this decoding
    # automatically.
    query_operation get_role, "GetRole", ::AWS::IAM::GetRoleRequest, ::AWS::IAM::GetRoleResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves the specified inline policy document that is embedded with
    # the specified IAM role.
    #
    # **Note:**
    #
    # Policies returned by this operation are URL-encoded compliant with
    # [RFC 3986](https://tools.ietf.org/html/rfc3986). You can use a URL
    # decoding method to convert the policy back to plain JSON text. For
    # example, if you use Java, you can use the `decode` method of the
    # `java.net.URLDecoder` utility class in the Java SDK. Other languages
    # and SDKs provide similar functionality, and some SDKs do this decoding
    # automatically.
    #
    # An IAM role can also have managed policies attached to it. To retrieve
    # a managed policy document that is attached to a role, use
    # [GetPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetPolicy.html)
    # to determine the policy's default version, then use
    # [GetPolicyVersion](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetPolicyVersion.html)
    # to retrieve the policy document.
    #
    # For more information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    #
    # For more information about roles, see [IAM
    # roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html)
    # in the *IAM User Guide*.
    query_operation get_role_policy, "GetRolePolicy", ::AWS::IAM::GetRolePolicyRequest, ::AWS::IAM::GetRolePolicyResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves information about a version of the specified role template.
    # Role templates define a reusable configuration—including role name
    # and path patterns, trust policy, inline and managed policies,
    # permissions boundary, tags, and maximum session duration—that you
    # use to create IAM roles with
    # [AcquireRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_AcquireRole.html).
    #
    # If you do not specify a minor version, the service returns the
    # template's default minor version.
    query_operation get_role_template_version, "GetRoleTemplateVersion", ::AWS::IAM::GetRoleTemplateVersionRequest, ::AWS::IAM::GetRoleTemplateVersionResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Returns the SAML provider metadocument that was uploaded when the IAM
    # SAML provider resource object was created or updated.
    #
    # **Note:**
    #
    # This operation requires [Signature Version
    # 4](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html).
    query_operation get_saml_provider, "GetSAMLProvider", ::AWS::IAM::GetSAMLProviderRequest, ::AWS::IAM::GetSAMLProviderResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves information about the specified server certificate stored in
    # IAM.
    #
    # For more information about working with server certificates, see
    # [Working with server
    # certificates](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_server-certs.html)
    # in the *IAM User Guide*. This topic includes a list of Amazon Web
    # Services services that can use the server certificates that you manage
    # with IAM.
    query_operation get_server_certificate, "GetServerCertificate", ::AWS::IAM::GetServerCertificateRequest, ::AWS::IAM::GetServerCertificateResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves a service last accessed report that was created using the
    # `GenerateServiceLastAccessedDetails` operation. You can use the
    # `JobId` parameter in `GetServiceLastAccessedDetails` to retrieve the
    # status of your report job. When the report is complete, you can
    # retrieve the generated report. The report includes a list of Amazon
    # Web Services services that the resource (user, group, role, or managed
    # policy) can access.
    #
    # **Note:**
    #
    # Service last accessed data does not use other policy types when
    # determining whether a resource could access a service. These other
    # policy types include resource-based policies, access control lists,
    # Organizations policies, IAM permissions boundaries, and STS assume
    # role policies. It only applies permissions policy logic. For more
    # about the evaluation of policy types, see [Evaluating
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_evaluation-logic.html#policy-eval-basics)
    # in the *IAM User Guide*.
    #
    # For each service that the resource could access using permissions
    # policies, the operation returns details about the most recent access
    # attempt. If there was no attempt, the service is listed without
    # details about the most recent attempt to access the service. If the
    # operation fails, the `GetServiceLastAccessedDetails` operation returns
    # the reason that it failed.
    #
    # The `GetServiceLastAccessedDetails` operation returns a list of
    # services. This list includes the number of entities that have
    # attempted to access the service and the date and time of the last
    # attempt. It also returns the ARN of the following entity, depending on
    # the resource ARN that you used to generate the report:
    #
    # - **User** – Returns the user ARN that you used to generate the
    #   report
    # - **Group** – Returns the ARN of the group member (user) that last
    #   attempted to access the service
    # - **Role** – Returns the role ARN that you used to generate the
    #   report
    # - **Policy** – Returns the ARN of the user or role that last used
    #   the policy to attempt to access the service
    #
    # By default, the list is sorted by service namespace.
    #
    # If you specified `ACTION_LEVEL` granularity when you generated the
    # report, this operation returns service and action last accessed data.
    # This includes the most recent access attempt for each tracked action
    # within a service. Otherwise, this operation returns only service data.
    #
    # For more information about service and action last accessed data, see
    # [Reducing permissions using service last accessed
    # data](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html)
    # in the *IAM User Guide*.
    query_operation get_service_last_accessed_details, "GetServiceLastAccessedDetails", ::AWS::IAM::GetServiceLastAccessedDetailsRequest, ::AWS::IAM::GetServiceLastAccessedDetailsResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}]

    # After you generate a group or policy report using the
    # `GenerateServiceLastAccessedDetails` operation, you can use the
    # `JobId` parameter in `GetServiceLastAccessedDetailsWithEntities`. This
    # operation retrieves the status of your report job and a list of
    # entities that could have used group or policy permissions to access
    # the specified service.
    #
    # - **Group** – For a group report, this operation returns a list of
    #   users in the group that could have used the group’s policies in an
    #   attempt to access the service.
    # - **Policy** – For a policy report, this operation returns a list of
    #   entities (users or roles) that could have used the policy in an
    #   attempt to access the service.
    #
    # You can also use this operation for user or role reports to retrieve
    # details about those entities.
    #
    # If the operation fails, the
    # `GetServiceLastAccessedDetailsWithEntities` operation returns the
    # reason that it failed.
    #
    # By default, the list of associated entities is sorted by date, with
    # the most recent access listed first.
    query_operation get_service_last_accessed_details_with_entities, "GetServiceLastAccessedDetailsWithEntities", ::AWS::IAM::GetServiceLastAccessedDetailsWithEntitiesRequest, ::AWS::IAM::GetServiceLastAccessedDetailsWithEntitiesResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}]

    # Retrieves the status of your service-linked role deletion. After you
    # use
    # [DeleteServiceLinkedRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteServiceLinkedRole.html)
    # to submit a service-linked role for deletion, you can use the
    # `DeletionTaskId` parameter in `GetServiceLinkedRoleDeletionStatus` to
    # check the status of the deletion. If the deletion fails, this
    # operation returns the reason that it failed, if that information is
    # returned by the service.
    query_operation get_service_linked_role_deletion_status, "GetServiceLinkedRoleDeletionStatus", ::AWS::IAM::GetServiceLinkedRoleDeletionStatusRequest, ::AWS::IAM::GetServiceLinkedRoleDeletionStatusResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves the specified SSH public key, including metadata about the
    # key.
    #
    # The SSH public key retrieved by this operation is used only for
    # authenticating the associated IAM user to an CodeCommit repository.
    # For more information about using SSH keys to authenticate to an
    # CodeCommit repository, see [Set up CodeCommit for SSH
    # connections](https://docs.aws.amazon.com/codecommit/latest/userguide/setting-up-credentials-ssh.html)
    # in the *CodeCommit User Guide*.
    query_operation get_ssh_public_key, "GetSSHPublicKey", ::AWS::IAM::GetSSHPublicKeyRequest, ::AWS::IAM::GetSSHPublicKeyResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {UnrecognizedPublicKeyEncodingException, "UnrecognizedPublicKeyEncoding", "UnrecognizedPublicKeyEncodingException"}]

    # Retrieves information about the specified IAM user, including the
    # user's creation date, path, unique ID, and ARN.
    #
    # If you do not specify a user name, IAM determines the user name
    # implicitly based on the Amazon Web Services access key ID used to sign
    # the request to this operation.
    query_operation get_user, "GetUser", ::AWS::IAM::GetUserRequest, ::AWS::IAM::GetUserResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves the specified inline policy document that is embedded in the
    # specified IAM user.
    #
    # **Note:**
    #
    # Policies returned by this operation are URL-encoded compliant with
    # [RFC 3986](https://tools.ietf.org/html/rfc3986). You can use a URL
    # decoding method to convert the policy back to plain JSON text. For
    # example, if you use Java, you can use the `decode` method of the
    # `java.net.URLDecoder` utility class in the Java SDK. Other languages
    # and SDKs provide similar functionality, and some SDKs do this decoding
    # automatically.
    #
    # An IAM user can also have managed policies attached to it. To retrieve
    # a managed policy document that is attached to a user, use
    # [GetPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetPolicy.html)
    # to determine the policy's default version. Then use
    # [GetPolicyVersion](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetPolicyVersion.html)
    # to retrieve the policy document.
    #
    # For more information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    query_operation get_user_policy, "GetUserPolicy", ::AWS::IAM::GetUserPolicyRequest, ::AWS::IAM::GetUserPolicyResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves a workload identity provider by ARN, including its tags and
    # its outbound signers.
    query_operation get_workload_identity_provider, "GetWorkloadIdentityProvider", ::AWS::IAM::GetWorkloadIdentityProviderRequest, ::AWS::IAM::GetWorkloadIdentityProviderResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Reads the status of the deletion whose identifier
    # [DeleteWorkloadIdentityProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteWorkloadIdentityProvider.html)
    # returned. Only the account that sent the delete can read it, and only
    # until the identifier expires.
    query_operation get_workload_identity_provider_deletion_status, "GetWorkloadIdentityProviderDeletionStatus", ::AWS::IAM::GetWorkloadIdentityProviderDeletionStatusRequest, ::AWS::IAM::GetWorkloadIdentityProviderDeletionStatusResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Reads the resource policy on a workload identity provider.
    #
    # `NoSuchEntityException` covers both a provider that does not exist and
    # a provider that has no resource policy.
    query_operation get_workload_identity_provider_resource_policy, "GetWorkloadIdentityProviderResourcePolicy", ::AWS::IAM::GetWorkloadIdentityProviderResourcePolicyRequest, ::AWS::IAM::GetWorkloadIdentityProviderResourcePolicyResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves a workload identity template, including its tags, addressed
    # by its own ARN rather than by any name.
    #
    # The attestation policy is deliberately not returned here. It is read
    # through
    # [GetWorkloadIdentityTemplateAttestationPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityTemplateAttestationPolicy.html),
    # so a principal that is granted the template read does not thereby
    # learn what the template will attest.
    query_operation get_workload_identity_template, "GetWorkloadIdentityTemplate", ::AWS::IAM::GetWorkloadIdentityTemplateRequest, ::AWS::IAM::GetWorkloadIdentityTemplateResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves a workload identity template's attestation policy.
    #
    # `NoSuchEntityException` covers both a template that does not exist and
    # a template that holds no policy.
    query_operation get_workload_identity_template_attestation_policy, "GetWorkloadIdentityTemplateAttestationPolicy", ::AWS::IAM::GetWorkloadIdentityTemplateAttestationPolicyRequest, ::AWS::IAM::GetWorkloadIdentityTemplateAttestationPolicyResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Returns information about the access key IDs associated with the
    # specified IAM user. If there is none, the operation returns an empty
    # list.
    #
    # Although each user is limited to a small number of keys, you can still
    # paginate the results using the `MaxItems` and `Marker` parameters.
    #
    # If the `UserName` is not specified, the user name is determined
    # implicitly based on the Amazon Web Services access key ID used to sign
    # the request. If a temporary access key is used, then `UserName` is
    # required. If a long-term key is assigned to the user, then `UserName`
    # is not required.
    #
    # This operation works for access keys under the Amazon Web Services
    # account. If the Amazon Web Services account has no associated users,
    # the root user returns it's own access key IDs by running this command.
    #
    # **Note:**
    #
    # To ensure the security of your Amazon Web Services account, the secret
    # access key is accessible only during key and user creation.
    query_operation list_access_keys, "ListAccessKeys", ::AWS::IAM::ListAccessKeysRequest, ::AWS::IAM::ListAccessKeysResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the account alias associated with the Amazon Web Services
    # account (Note: you can have only one). For information about using an
    # Amazon Web Services account alias, see [Creating, deleting, and
    # listing an Amazon Web Services account
    # alias](https://docs.aws.amazon.com/IAM/latest/UserGuide/console_account-alias.html#CreateAccountAlias)
    # in the *IAM User Guide*.
    query_operation list_account_aliases, "ListAccountAliases", ::AWS::IAM::ListAccountAliasesRequest, ::AWS::IAM::ListAccountAliasesResponse,
      errors: [{ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists all managed policies that are attached to the specified IAM
    # group.
    #
    # An IAM group can also have inline policies embedded with it. To list
    # the inline policies for a group, use
    # [ListGroupPolicies](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListGroupPolicies.html).
    # For information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters. You can use the `PathPrefix` parameter to limit the list
    # of policies to only those matching the specified path prefix. If there
    # are no policies attached to the specified group (or none that match
    # the specified path prefix), the operation returns an empty list.
    query_operation list_attached_group_policies, "ListAttachedGroupPolicies", ::AWS::IAM::ListAttachedGroupPoliciesRequest, ::AWS::IAM::ListAttachedGroupPoliciesResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists all managed policies that are attached to the specified IAM
    # role.
    #
    # An IAM role can also have inline policies embedded with it. To list
    # the inline policies for a role, use
    # [ListRolePolicies](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListRolePolicies.html).
    # For information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters. You can use the `PathPrefix` parameter to limit the list
    # of policies to only those matching the specified path prefix. If there
    # are no policies attached to the specified role (or none that match the
    # specified path prefix), the operation returns an empty list.
    query_operation list_attached_role_policies, "ListAttachedRolePolicies", ::AWS::IAM::ListAttachedRolePoliciesRequest, ::AWS::IAM::ListAttachedRolePoliciesResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists all managed policies that are attached to the specified IAM
    # user.
    #
    # An IAM user can also have inline policies embedded with it. To list
    # the inline policies for a user, use
    # [ListUserPolicies](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListUserPolicies.html).
    # For information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters. You can use the `PathPrefix` parameter to limit the list
    # of policies to only those matching the specified path prefix. If there
    # are no policies attached to the specified group (or none that match
    # the specified path prefix), the operation returns an empty list.
    query_operation list_attached_user_policies, "ListAttachedUserPolicies", ::AWS::IAM::ListAttachedUserPoliciesRequest, ::AWS::IAM::ListAttachedUserPoliciesResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists delegation requests based on the specified criteria.
    #
    # If a delegation request has no owner, even if it is assigned to a
    # specific account, it will not be part of the `ListDelegationRequests`
    # output for that account.
    #
    # For more details, see [Managing Permissions for Delegation
    # Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies-temporary-delegation.html#temporary-delegation-managing-permissions).
    query_operation list_delegation_requests, "ListDelegationRequests", ::AWS::IAM::ListDelegationRequestsRequest, ::AWS::IAM::ListDelegationRequestsResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists all IAM users, groups, and roles that the specified managed
    # policy is attached to.
    #
    # You can use the optional `EntityFilter` parameter to limit the results
    # to a particular type of entity (users, groups, or roles). For example,
    # to list only the roles that are attached to the specified policy, set
    # `EntityFilter` to `Role`.
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters.
    query_operation list_entities_for_policy, "ListEntitiesForPolicy", ::AWS::IAM::ListEntitiesForPolicyRequest, ::AWS::IAM::ListEntitiesForPolicyResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the names of the inline policies that are embedded in the
    # specified IAM group.
    #
    # An IAM group can also have managed policies attached to it. To list
    # the managed policies that are attached to a group, use
    # [ListAttachedGroupPolicies](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListAttachedGroupPolicies.html).
    # For more information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters. If there are no inline policies embedded with the
    # specified group, the operation returns an empty list.
    query_operation list_group_policies, "ListGroupPolicies", ::AWS::IAM::ListGroupPoliciesRequest, ::AWS::IAM::ListGroupPoliciesResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the IAM groups that have the specified path prefix.
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters.
    query_operation list_groups, "ListGroups", ::AWS::IAM::ListGroupsRequest, ::AWS::IAM::ListGroupsResponse,
      errors: [{ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the IAM groups that the specified IAM user belongs to.
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters.
    query_operation list_groups_for_user, "ListGroupsForUser", ::AWS::IAM::ListGroupsForUserRequest, ::AWS::IAM::ListGroupsForUserResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the instance profiles that have the specified path prefix. If
    # there are none, the operation returns an empty list. For more
    # information about instance profiles, see [Using instance
    # profiles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use_switch-role-ec2_instance-profiles.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # IAM resource-listing operations return a subset of the available
    # attributes for the resource. For example, this operation does not
    # return tags, even though they are an attribute of the returned object.
    # To view all of the information for an instance profile, see
    # [GetInstanceProfile](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetInstanceProfile.html).
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters.
    query_operation list_instance_profiles, "ListInstanceProfiles", ::AWS::IAM::ListInstanceProfilesRequest, ::AWS::IAM::ListInstanceProfilesResponse,
      errors: [{ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the instance profiles that have the specified associated IAM
    # role. If there are none, the operation returns an empty list. For more
    # information about instance profiles, go to [Using instance
    # profiles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use_switch-role-ec2_instance-profiles.html)
    # in the *IAM User Guide*.
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters.
    query_operation list_instance_profiles_for_role, "ListInstanceProfilesForRole", ::AWS::IAM::ListInstanceProfilesForRoleRequest, ::AWS::IAM::ListInstanceProfilesForRoleResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the tags that are attached to the specified IAM instance
    # profile. The returned list of tags is sorted by tag key. For more
    # information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation list_instance_profile_tags, "ListInstanceProfileTags", ::AWS::IAM::ListInstanceProfileTagsRequest, ::AWS::IAM::ListInstanceProfileTagsResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the MFA devices for an IAM user. If the request includes a IAM
    # user name, then this operation lists all the MFA devices associated
    # with the specified user. If you do not specify a user name, IAM
    # determines the user name implicitly based on the Amazon Web Services
    # access key ID signing the request for this operation.
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters.
    query_operation list_mfa_devices, "ListMFADevices", ::AWS::IAM::ListMFADevicesRequest, ::AWS::IAM::ListMFADevicesResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the tags that are attached to the specified IAM virtual
    # multi-factor authentication (MFA) device. The returned list of tags is
    # sorted by tag key. For more information about tagging, see [Tagging
    # IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation list_mfa_device_tags, "ListMFADeviceTags", ::AWS::IAM::ListMFADeviceTagsRequest, ::AWS::IAM::ListMFADeviceTagsResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists information about the IAM OpenID Connect (OIDC) provider
    # resource objects defined in the Amazon Web Services account.
    #
    # **Note:**
    #
    # IAM resource-listing operations return a subset of the available
    # attributes for the resource. For example, this operation does not
    # return tags, even though they are an attribute of the returned object.
    # To view all of the information for an OIDC provider, see
    # [GetOpenIDConnectProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetOpenIDConnectProvider.html).
    query_operation list_open_id_connect_providers, "ListOpenIDConnectProviders", ::AWS::IAM::ListOpenIDConnectProvidersRequest, ::AWS::IAM::ListOpenIDConnectProvidersResponse,
      errors: [{ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the tags that are attached to the specified OpenID Connect
    # (OIDC)-compatible identity provider. The returned list of tags is
    # sorted by tag key. For more information, see [About web identity
    # federation](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_oidc.html).
    #
    # For more information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation list_open_id_connect_provider_tags, "ListOpenIDConnectProviderTags", ::AWS::IAM::ListOpenIDConnectProviderTagsRequest, ::AWS::IAM::ListOpenIDConnectProviderTagsResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the centralized root access features enabled for your
    # organization. For more information, see [Centrally manage root access
    # for member
    # accounts](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_root-user.html#id_root-user-access-management).
    query_operation list_organizations_features, "ListOrganizationsFeatures", ::AWS::IAM::ListOrganizationsFeaturesRequest, ::AWS::IAM::ListOrganizationsFeaturesResponse,
      errors: [AccountNotManagementOrDelegatedAdministratorException, OrganizationNotFoundException, OrganizationNotInAllFeaturesModeException, ServiceAccessNotEnabledException]

    # Lists all the managed policies that are available in your Amazon Web
    # Services account, including your own customer-defined managed policies
    # and all Amazon Web Services managed policies.
    #
    # You can filter the list of policies that is returned using the
    # optional `OnlyAttached`, `Scope`, and `PathPrefix` parameters. For
    # example, to list only the customer managed policies in your Amazon Web
    # Services account, set `Scope` to `Local`. To list only Amazon Web
    # Services managed policies, set `Scope` to `AWS`.
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters.
    #
    # For more information about managed policies, see [Managed policies and
    # inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # IAM resource-listing operations return a subset of the available
    # attributes for the resource. For example, this operation does not
    # return tags, even though they are an attribute of the returned object.
    # To view all of the information for a customer manged policy, see
    # [GetPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetPolicy.html).
    query_operation list_policies, "ListPolicies", ::AWS::IAM::ListPoliciesRequest, ::AWS::IAM::ListPoliciesResponse,
      errors: [{ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Retrieves a list of policies that the IAM identity (user, group, or
    # role) can use to access each specified service.
    #
    # **Note:**
    #
    # This operation does not use other policy types when determining
    # whether a resource could access a service. These other policy types
    # include resource-based policies, access control lists, Organizations
    # policies, IAM permissions boundaries, and STS assume role policies. It
    # only applies permissions policy logic. For more about the evaluation
    # of policy types, see [Evaluating
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_evaluation-logic.html#policy-eval-basics)
    # in the *IAM User Guide*.
    #
    # The list of policies returned by the operation depends on the ARN of
    # the identity that you provide.
    #
    # - **User** – The list of policies includes the managed and inline
    #   policies that are attached to the user directly. The list also
    #   includes any additional managed and inline policies that are
    #   attached to the group to which the user belongs.
    # - **Group** – The list of policies includes only the managed and
    #   inline policies that are attached to the group directly. Policies
    #   that are attached to the group’s user are not included.
    # - **Role** – The list of policies includes only the managed and
    #   inline policies that are attached to the role.
    #
    # For each managed policy, this operation returns the ARN and policy
    # name. For each inline policy, it returns the policy name and the
    # entity to which it is attached. Inline policies do not have an ARN.
    # For more information about these policy types, see [Managed policies
    # and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_managed-vs-inline.html)
    # in the *IAM User Guide*.
    #
    # Policies that are attached to users and roles as permissions
    # boundaries are not returned. To view which managed policy is currently
    # used to set the permissions boundary for a user or role, use the
    # [GetUser](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetUser.html)
    # or
    # [GetRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetRole.html)
    # operations.
    query_operation list_policies_granting_service_access, "ListPoliciesGrantingServiceAccess", ::AWS::IAM::ListPoliciesGrantingServiceAccessRequest, ::AWS::IAM::ListPoliciesGrantingServiceAccessResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}]

    # Lists the tags that are attached to the specified IAM customer managed
    # policy. The returned list of tags is sorted by tag key. For more
    # information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation list_policy_tags, "ListPolicyTags", ::AWS::IAM::ListPolicyTagsRequest, ::AWS::IAM::ListPolicyTagsResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists information about the versions of the specified managed policy,
    # including the version that is currently set as the policy's default
    # version.
    #
    # For more information about managed policies, see [Managed policies and
    # inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    query_operation list_policy_versions, "ListPolicyVersions", ::AWS::IAM::ListPolicyVersionsRequest, ::AWS::IAM::ListPolicyVersionsResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the names of the inline policies that are embedded in the
    # specified IAM role.
    #
    # An IAM role can also have managed policies attached to it. To list the
    # managed policies that are attached to a role, use
    # [ListAttachedRolePolicies](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListAttachedRolePolicies.html).
    # For more information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters. If there are no inline policies embedded with the
    # specified role, the operation returns an empty list.
    query_operation list_role_policies, "ListRolePolicies", ::AWS::IAM::ListRolePoliciesRequest, ::AWS::IAM::ListRolePoliciesResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the IAM roles that have the specified path prefix. If there are
    # none, the operation returns an empty list. For more information about
    # roles, see [IAM
    # roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # IAM resource-listing operations return a subset of the available
    # attributes for the resource. This operation does not return the
    # following attributes, even though they are an attribute of the
    # returned object:
    #
    # - PermissionsBoundary
    # - RoleLastUsed
    # - Tags
    #
    # To view all of the information for a role, see
    # [GetRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetRole.html).
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters.
    query_operation list_roles, "ListRoles", ::AWS::IAM::ListRolesRequest, ::AWS::IAM::ListRolesResponse,
      errors: [{ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the tags that are attached to the specified role. The returned
    # list of tags is sorted by tag key. For more information about tagging,
    # see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation list_role_tags, "ListRoleTags", ::AWS::IAM::ListRoleTagsRequest, ::AWS::IAM::ListRoleTagsResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the SAML provider resource objects defined in IAM in the
    # account. IAM resource-listing operations return a subset of the
    # available attributes for the resource. For example, this operation
    # does not return tags, even though they are an attribute of the
    # returned object. To view all of the information for a SAML provider,
    # see
    # [GetSAMLProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetSAMLProvider.html).
    #
    # **Important:**
    #
    # This operation requires [Signature Version
    # 4](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html).
    query_operation list_saml_providers, "ListSAMLProviders", ::AWS::IAM::ListSAMLProvidersRequest, ::AWS::IAM::ListSAMLProvidersResponse,
      errors: [{ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the tags that are attached to the specified Security Assertion
    # Markup Language (SAML) identity provider. The returned list of tags is
    # sorted by tag key. For more information, see [About SAML 2.0-based
    # federation](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_saml.html).
    #
    # For more information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation list_saml_provider_tags, "ListSAMLProviderTags", ::AWS::IAM::ListSAMLProviderTagsRequest, ::AWS::IAM::ListSAMLProviderTagsResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the server certificates stored in IAM that have the specified
    # path prefix. If none exist, the operation returns an empty list.
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters.
    #
    # For more information about working with server certificates, see
    # [Working with server
    # certificates](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_server-certs.html)
    # in the *IAM User Guide*. This topic also includes a list of Amazon Web
    # Services services that can use the server certificates that you manage
    # with IAM.
    #
    # **Note:**
    #
    # IAM resource-listing operations return a subset of the available
    # attributes for the resource. For example, this operation does not
    # return tags, even though they are an attribute of the returned object.
    # To view all of the information for a servercertificate, see
    # [GetServerCertificate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetServerCertificate.html).
    query_operation list_server_certificates, "ListServerCertificates", ::AWS::IAM::ListServerCertificatesRequest, ::AWS::IAM::ListServerCertificatesResponse,
      errors: [{ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the tags that are attached to the specified IAM server
    # certificate. The returned list of tags is sorted by tag key. For more
    # information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # For certificates in a Region supported by Certificate Manager (ACM),
    # we recommend that you don't use IAM server certificates. Instead, use
    # ACM to provision, manage, and deploy your server certificates. For
    # more information about IAM server certificates, [Working with server
    # certificates](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_server-certs.html)
    # in the *IAM User Guide*.
    query_operation list_server_certificate_tags, "ListServerCertificateTags", ::AWS::IAM::ListServerCertificateTagsRequest, ::AWS::IAM::ListServerCertificateTagsResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Returns information about the service-specific credentials associated
    # with the specified IAM user. If none exists, the operation returns an
    # empty list. The service-specific credentials returned by this
    # operation are used only for authenticating the IAM user to a specific
    # service. For more information about using service-specific credentials
    # to authenticate to an Amazon Web Services service, refer to the
    # following docs:
    #
    # - For service-specific credentials with CodeCommit, refer to [IAM
    #   credentials for CodeCommit: Git credentials, SSH keys, and Amazon
    #   Web Services access
    #   keys](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_ssh-keys.html)
    #   in the *IAM User Guide*.
    # - For service-specific credentials with Amazon Keyspaces (for Apache
    #   Cassandra), refer to [Use IAM with Amazon Keyspaces (for Apache
    #   Cassandra)](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_keyspaces.html)
    #   in the *IAM User Guide*.
    # - For services that support long-term API keys, refer to [API keys for
    #   Amazon Web Services
    #   services](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_api_keys_for_aws_services.html)
    #   in the *IAM User Guide*.
    query_operation list_service_specific_credentials, "ListServiceSpecificCredentials", ::AWS::IAM::ListServiceSpecificCredentialsRequest, ::AWS::IAM::ListServiceSpecificCredentialsResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceNotSupportedException, "NotSupportedService", "ServiceNotSupportedException"}]

    # Returns information about the signing certificates associated with the
    # specified IAM user. If none exists, the operation returns an empty
    # list.
    #
    # Although each user is limited to a small number of signing
    # certificates, you can still paginate the results using the `MaxItems`
    # and `Marker` parameters.
    #
    # If the `UserName` field is not specified, the user name is determined
    # implicitly based on the Amazon Web Services access key ID used to sign
    # the request for this operation. This operation works for access keys
    # under the Amazon Web Services account. Consequently, you can use this
    # operation to manage Amazon Web Services account root user credentials
    # even if the Amazon Web Services account has no associated users.
    query_operation list_signing_certificates, "ListSigningCertificates", ::AWS::IAM::ListSigningCertificatesRequest, ::AWS::IAM::ListSigningCertificatesResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Returns information about the SSH public keys associated with the
    # specified IAM user. If none exists, the operation returns an empty
    # list.
    #
    # The SSH public keys returned by this operation are used only for
    # authenticating the IAM user to an CodeCommit repository. For more
    # information about using SSH keys to authenticate to an CodeCommit
    # repository, see [Set up CodeCommit for SSH
    # connections](https://docs.aws.amazon.com/codecommit/latest/userguide/setting-up-credentials-ssh.html)
    # in the *CodeCommit User Guide*.
    #
    # Although each user is limited to a small number of keys, you can still
    # paginate the results using the `MaxItems` and `Marker` parameters.
    query_operation list_ssh_public_keys, "ListSSHPublicKeys", ::AWS::IAM::ListSSHPublicKeysRequest, ::AWS::IAM::ListSSHPublicKeysResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}]

    # Lists the names of the inline policies embedded in the specified IAM
    # user.
    #
    # An IAM user can also have managed policies attached to it. To list the
    # managed policies that are attached to a user, use
    # [ListAttachedUserPolicies](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListAttachedUserPolicies.html).
    # For more information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters. If there are no inline policies embedded with the
    # specified user, the operation returns an empty list.
    query_operation list_user_policies, "ListUserPolicies", ::AWS::IAM::ListUserPoliciesRequest, ::AWS::IAM::ListUserPoliciesResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the IAM users that have the specified path prefix. If no path
    # prefix is specified, the operation returns all users in the Amazon Web
    # Services account. If there are none, the operation returns an empty
    # list.
    #
    # **Note:**
    #
    # IAM resource-listing operations return a subset of the available
    # attributes for the resource. This operation does not return the
    # following attributes, even though they are an attribute of the
    # returned object:
    #
    # - PermissionsBoundary
    # - Tags
    #
    # To view all of the information for a user, see
    # [GetUser](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetUser.html).
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters.
    query_operation list_users, "ListUsers", ::AWS::IAM::ListUsersRequest, ::AWS::IAM::ListUsersResponse,
      errors: [{ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the tags that are attached to the specified IAM user. The
    # returned list of tags is sorted by tag key. For more information about
    # tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation list_user_tags, "ListUserTags", ::AWS::IAM::ListUserTagsRequest, ::AWS::IAM::ListUserTagsResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the virtual MFA devices defined in the Amazon Web Services
    # account by assignment status. If you do not specify an assignment
    # status, the operation returns a list of all virtual MFA devices.
    # Assignment status can be `Assigned`, `Unassigned`, or `Any`.
    #
    # **Note:**
    #
    # IAM resource-listing operations return a subset of the available
    # attributes for the resource. For example, this operation does not
    # return tags, even though they are an attribute of the returned object.
    # To view tag information for a virtual MFA device, see
    # [ListMFADeviceTags](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListMFADeviceTags.html).
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters.
    query_operation list_virtual_mfa_devices, "ListVirtualMFADevices", ::AWS::IAM::ListVirtualMFADevicesRequest, ::AWS::IAM::ListVirtualMFADevicesResponse,
      traits: {response_contains_sensitive: true}

    # Lists every outbound signer of a workload identity provider: X.509 and
    # JWT, in every status, including retired (`INACTIVE`) entries.
    #
    # For an organization-scoped provider, any account in the organization
    # can call this operation.
    #
    # [GetWorkloadIdentityProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityProvider.html)
    # also returns the provider's signers, but at most ten per credential
    # format and without retired entries. Use this operation to see every
    # entry, for example to find retired entries to delete.
    #
    # - **One flat list** – `SignerType` on each entry tells you its
    #   format and which member of `Configuration` is set.
    # - **Consistent order, not chronological** – Signers are returned in
    #   the same order on every call, but that order is not by signing time,
    #   so a signer recorded later can appear before one recorded earlier.
    #   Sort on `StartSigningTime` if you need time order.
    # - **Consistent paging** – Signers created or deleted between calls
    #   do not shift the page boundary, so each entry appears at most once.
    # - **Markers are tied to the request** – A marker only works with the
    #   same provider ARN, spelled exactly as in the request that returned
    #   it.
    #
    # A provider with no signers returns an empty list with `IsTruncated`
    # set to `false`. You can paginate the results using the `MaxItems` and
    # `Marker` parameters. If `IsTruncated` is `true`, pass the returned
    # `Marker` in the next request to retrieve the next page, and repeat
    # until `IsTruncated` is `false`.
    query_operation list_workload_identity_provider_outbound_signers, "ListWorkloadIdentityProviderOutboundSigners", ::AWS::IAM::ListWorkloadIdentityProviderOutboundSignersRequest, ::AWS::IAM::ListWorkloadIdentityProviderOutboundSignersResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the workload identity providers in one collection. If there are
    # none, the operation returns an empty list.
    #
    # `ResourceScope` selects the collection and defaults to `ACCOUNT`,
    # matching the create default, so you list an organization's providers
    # by passing `ORGANIZATION`.
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters.
    query_operation list_workload_identity_providers, "ListWorkloadIdentityProviders", ::AWS::IAM::ListWorkloadIdentityProvidersRequest, ::AWS::IAM::ListWorkloadIdentityProvidersResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the tags that are attached to the specified workload identity
    # provider. If no tags are attached to the specified resource, the
    # response contains an empty list. For more information about tagging,
    # see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters. If `IsTruncated` is `true`, pass the returned `Marker` in
    # the next request to retrieve the next page.
    query_operation list_workload_identity_provider_tags, "ListWorkloadIdentityProviderTags", ::AWS::IAM::ListWorkloadIdentityProviderTagsRequest, ::AWS::IAM::ListWorkloadIdentityProviderTagsResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the workload identity templates under a workload identity
    # provider. If there are none, the operation returns an empty list.
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters.
    query_operation list_workload_identity_templates, "ListWorkloadIdentityTemplates", ::AWS::IAM::ListWorkloadIdentityTemplatesRequest, ::AWS::IAM::ListWorkloadIdentityTemplatesResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Lists the tags that are attached to the specified workload identity
    # template. If no tags are attached to the specified resource, the
    # response contains an empty list. For more information about tagging,
    # see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    #
    # You can paginate the results using the `MaxItems` and `Marker`
    # parameters. If `IsTruncated` is `true`, pass the returned `Marker` in
    # the next request to retrieve the next page.
    query_operation list_workload_identity_template_tags, "ListWorkloadIdentityTemplateTags", ::AWS::IAM::ListWorkloadIdentityTemplateTagsRequest, ::AWS::IAM::ListWorkloadIdentityTemplateTagsResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Sets account-level properties for the caller's Amazon Web Services
    # account. Account properties are configuration settings that control
    # account-wide IAM features such as Role Manager.
    #
    # Specify properties as key-value pairs in `Namespace/PropertyName`
    # format. All properties in a single request must belong to the same
    # namespace. Use
    # [GetAccountProperties](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetAccountProperties.html)
    # to view the current properties.
    query_operation put_account_properties, "PutAccountProperties", ::AWS::IAM::PutAccountPropertiesRequest, ::AWS::IAM::PutAccountPropertiesResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Adds or updates an inline policy document that is embedded in the
    # specified IAM group.
    #
    # A user can also have managed policies attached to it. To attach a
    # managed policy to a group, use
    # [`AttachGroupPolicy`](https://docs.aws.amazon.com/IAM/latest/APIReference/API_AttachGroupPolicy.html).
    # To create a new managed policy, use
    # [`CreatePolicy`](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreatePolicy.html).
    # For information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    #
    # For information about the maximum number of inline policies that you
    # can embed in a group, see [IAM and STS
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # Because policy documents can be large, you should use POST rather than
    # GET when calling `PutGroupPolicy`. For general information about using
    # the Query API with IAM, see [Making query
    # requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/IAM_UsingQueryAPI.html)
    # in the *IAM User Guide*.
    query_operation put_group_policy, "PutGroupPolicy", ::AWS::IAM::PutGroupPolicyRequest, nil, return_type: Nil,
      errors: [{LimitExceededException, "LimitExceeded", "LimitExceededException"}, {MalformedPolicyDocumentException, "MalformedPolicyDocument", "MalformedPolicyDocumentException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Adds or updates the policy that is specified as the IAM role's
    # permissions boundary. You can use an Amazon Web Services managed
    # policy or a customer managed policy to set the boundary for a role.
    # Use the boundary to control the maximum permissions that the role can
    # have. Setting a permissions boundary is an advanced feature that can
    # affect the permissions for the role.
    #
    # You cannot set the boundary for a service-linked role.
    #
    # **Important:**
    #
    # Policies used as permissions boundaries do not provide permissions.
    # You must also attach a permissions policy to the role. To learn how
    # the effective permissions for a role are evaluated, see [IAM JSON
    # policy evaluation
    # logic](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_evaluation-logic.html)
    # in the IAM User Guide.
    query_operation put_role_permissions_boundary, "PutRolePermissionsBoundary", ::AWS::IAM::PutRolePermissionsBoundaryRequest, nil, return_type: Nil,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {PolicyNotAttachableException, "PolicyNotAttachable", "PolicyNotAttachableException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}, {UnmodifiableEntityException, "UnmodifiableEntity", "UnmodifiableEntityException"}]

    # Adds or updates an inline policy document that is embedded in the
    # specified IAM role.
    #
    # When you embed an inline policy in a role, the inline policy is used
    # as part of the role's access (permissions) policy. The role's trust
    # policy is created at the same time as the role, using
    # [`CreateRole`](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateRole.html).
    # You can update a role's trust policy using
    # [`UpdateAssumeRolePolicy`](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UpdateAssumeRolePolicy.html).
    # For more information about roles, see [IAM
    # roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/roles-toplevel.html)
    # in the *IAM User Guide*.
    #
    # A role can also have a managed policy attached to it. To attach a
    # managed policy to a role, use
    # [`AttachRolePolicy`](https://docs.aws.amazon.com/IAM/latest/APIReference/API_AttachRolePolicy.html).
    # To create a new managed policy, use
    # [`CreatePolicy`](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreatePolicy.html).
    # For information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    #
    # For information about the maximum number of inline policies that you
    # can embed with a role, see [IAM and STS
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # Because policy documents can be large, you should use POST rather than
    # GET when calling `PutRolePolicy`. For general information about using
    # the Query API with IAM, see [Making query
    # requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/IAM_UsingQueryAPI.html)
    # in the *IAM User Guide*.
    query_operation put_role_policy, "PutRolePolicy", ::AWS::IAM::PutRolePolicyRequest, nil, return_type: Nil,
      errors: [{LimitExceededException, "LimitExceeded", "LimitExceededException"}, {MalformedPolicyDocumentException, "MalformedPolicyDocument", "MalformedPolicyDocumentException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}, {UnmodifiableEntityException, "UnmodifiableEntity", "UnmodifiableEntityException"}]

    # Adds or updates the policy that is specified as the IAM user's
    # permissions boundary. You can use an Amazon Web Services managed
    # policy or a customer managed policy to set the boundary for a user.
    # Use the boundary to control the maximum permissions that the user can
    # have. Setting a permissions boundary is an advanced feature that can
    # affect the permissions for the user.
    #
    # **Important:**
    #
    # Policies that are used as permissions boundaries do not provide
    # permissions. You must also attach a permissions policy to the user. To
    # learn how the effective permissions for a user are evaluated, see [IAM
    # JSON policy evaluation
    # logic](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_evaluation-logic.html)
    # in the IAM User Guide.
    query_operation put_user_permissions_boundary, "PutUserPermissionsBoundary", ::AWS::IAM::PutUserPermissionsBoundaryRequest, nil, return_type: Nil,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {PolicyNotAttachableException, "PolicyNotAttachable", "PolicyNotAttachableException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Adds or updates an inline policy document that is embedded in the
    # specified IAM user.
    #
    # An IAM user can also have a managed policy attached to it. To attach a
    # managed policy to a user, use
    # [`AttachUserPolicy`](https://docs.aws.amazon.com/IAM/latest/APIReference/API_AttachUserPolicy.html).
    # To create a new managed policy, use
    # [`CreatePolicy`](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreatePolicy.html).
    # For information about policies, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    #
    # For information about the maximum number of inline policies that you
    # can embed in a user, see [IAM and STS
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # Because policy documents can be large, you should use POST rather than
    # GET when calling `PutUserPolicy`. For general information about using
    # the Query API with IAM, see [Making query
    # requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/IAM_UsingQueryAPI.html)
    # in the *IAM User Guide*.
    query_operation put_user_policy, "PutUserPolicy", ::AWS::IAM::PutUserPolicyRequest, nil, return_type: Nil,
      errors: [{LimitExceededException, "LimitExceeded", "LimitExceededException"}, {MalformedPolicyDocumentException, "MalformedPolicyDocument", "MalformedPolicyDocumentException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Attaches a resource policy to a workload identity provider, or
    # replaces the one attached. A provider carries at most one resource
    # policy, and the policy is a property of the provider rather than a
    # resource of its own.
    #
    # A member account binding to an organization-scoped provider needs a
    # matching `Allow` here for `iam:AssociateWorkloadIdentityTemplate` or
    # `iam:DisassociateWorkloadIdentityTemplate`, in addition to its own
    # identity policy.
    query_operation put_workload_identity_provider_resource_policy, "PutWorkloadIdentityProviderResourcePolicy", ::AWS::IAM::PutWorkloadIdentityProviderResourcePolicyRequest, ::AWS::IAM::PutWorkloadIdentityProviderResourcePolicyResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {MalformedPolicyDocumentException, "MalformedPolicyDocument", "MalformedPolicyDocumentException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Sets a workload identity template's attestation policy. The operation
    # is an upsert, so any previous policy is superseded.
    query_operation put_workload_identity_template_attestation_policy, "PutWorkloadIdentityTemplateAttestationPolicy", ::AWS::IAM::PutWorkloadIdentityTemplateAttestationPolicyRequest, ::AWS::IAM::PutWorkloadIdentityTemplateAttestationPolicyResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {MalformedPolicyDocumentException, "MalformedPolicyDocument", "MalformedPolicyDocumentException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Rejects a delegation request, denying the requested temporary access.
    #
    # Once a request is rejected, it cannot be accepted or updated later.
    # Rejected requests expire after 7 days.
    #
    # When rejecting a request, an optional explanation can be added using
    # the `Notes` request parameter.
    #
    # For more details, see [Managing Permissions for Delegation
    # Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies-temporary-delegation.html#temporary-delegation-managing-permissions).
    query_operation reject_delegation_request, "RejectDelegationRequest", ::AWS::IAM::RejectDelegationRequestRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Removes the specified client ID (also known as audience) from the list
    # of client IDs registered for the specified IAM OpenID Connect (OIDC)
    # provider resource object.
    #
    # This operation is idempotent; it does not fail or return an error if
    # you try to remove a client ID that does not exist.
    query_operation remove_client_id_from_open_id_connect_provider, "RemoveClientIDFromOpenIDConnectProvider", ::AWS::IAM::RemoveClientIDFromOpenIDConnectProviderRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Removes the specified IAM role from the specified Amazon EC2 instance
    # profile.
    #
    # **Important:**
    #
    # Make sure that you do not have any Amazon EC2 instances running with
    # the role you are about to remove from the instance profile. Removing a
    # role from an instance profile that is associated with a running
    # instance might break any applications running on the instance.
    #
    # For more information about roles, see [IAM
    # roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html)
    # in the *IAM User Guide*. For more information about instance profiles,
    # see [Using instance
    # profiles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use_switch-role-ec2_instance-profiles.html)
    # in the *IAM User Guide*.
    query_operation remove_role_from_instance_profile, "RemoveRoleFromInstanceProfile", ::AWS::IAM::RemoveRoleFromInstanceProfileRequest, nil, return_type: Nil,
      errors: [{LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}, {UnmodifiableEntityException, "UnmodifiableEntity", "UnmodifiableEntityException"}]

    # Removes the specified user from the specified group.
    query_operation remove_user_from_group, "RemoveUserFromGroup", ::AWS::IAM::RemoveUserFromGroupRequest, nil, return_type: Nil,
      errors: [{LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Resets the password for a service-specific credential. The new
    # password is Amazon Web Services generated and cryptographically
    # strong. It cannot be configured by the user. Resetting the password
    # immediately invalidates the previous password associated with this
    # user.
    query_operation reset_service_specific_credential, "ResetServiceSpecificCredential", ::AWS::IAM::ResetServiceSpecificCredentialRequest, ::AWS::IAM::ResetServiceSpecificCredentialResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}],
      traits: {response_contains_sensitive: true}

    # Synchronizes the specified MFA device with its IAM resource object on
    # the Amazon Web Services servers.
    #
    # For more information about creating and working with virtual MFA
    # devices, see [Using a virtual MFA
    # device](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_VirtualMFA.html)
    # in the *IAM User Guide*.
    query_operation resync_mfa_device, "ResyncMFADevice", ::AWS::IAM::ResyncMFADeviceRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidAuthenticationCodeException, "InvalidAuthenticationCode", "InvalidAuthenticationCodeException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Sends the exchange token for an accepted delegation request.
    #
    # The exchange token is sent to the partner via an asynchronous
    # notification channel, established by the partner.
    #
    # The delegation request must be in the `ACCEPTED` state when calling
    # this API. After the `SendDelegationToken` API call is successful, the
    # request transitions to a `FINALIZED` state and cannot be rolled back.
    # However, a user may reject an accepted request before the
    # `SendDelegationToken` API is called.
    #
    # For more details, see [Managing Permissions for Delegation
    # Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies-temporary-delegation.html#temporary-delegation-managing-permissions).
    query_operation send_delegation_token, "SendDelegationToken", ::AWS::IAM::SendDelegationTokenRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Sets the specified version of the specified policy as the policy's
    # default (operative) version.
    #
    # This operation affects all users, groups, and roles that the policy is
    # attached to. To list the users, groups, and roles that the policy is
    # attached to, use
    # [ListEntitiesForPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListEntitiesForPolicy.html).
    #
    # For information about managed policies, see [Managed policies and
    # inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
    # in the *IAM User Guide*.
    query_operation set_default_policy_version, "SetDefaultPolicyVersion", ::AWS::IAM::SetDefaultPolicyVersionRequest, nil, return_type: Nil,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Sets the specified version of the global endpoint token as the token
    # version used for the Amazon Web Services account.
    #
    # By default, Security Token Service (STS) is available as a global
    # service, and all STS requests go to a single endpoint at
    # `https://sts.amazonaws.com`. Amazon Web Services recommends using
    # Regional STS endpoints to reduce latency, build in redundancy, and
    # increase session token availability. For information about Regional
    # endpoints for STS, see [Security Token Service endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/sts.html) in the
    # *Amazon Web Services General Reference*.
    #
    # If you make an STS call to the global endpoint, the resulting session
    # tokens might be valid in some Regions but not others. It depends on
    # the version that is set in this operation. Version 1 tokens are valid
    # only in Amazon Web Services Regions that are available by default.
    # These tokens do not work in manually enabled Regions, such as Asia
    # Pacific (Hong Kong). Version 2 tokens are valid in all Regions.
    # However, version 2 tokens are longer and might affect systems where
    # you temporarily store tokens. For information, see [Activating and
    # deactivating STS in an Amazon Web Services
    # Region](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_enable-regions.html)
    # in the *IAM User Guide*.
    #
    # To view the current session token version, see the
    # `GlobalEndpointTokenVersion` entry in the response of the
    # [GetAccountSummary](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetAccountSummary.html)
    # operation.
    query_operation set_security_token_service_preferences, "SetSecurityTokenServicePreferences", ::AWS::IAM::SetSecurityTokenServicePreferencesRequest, nil, return_type: Nil,
      errors: [{ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Simulate how a set of IAM policies and optionally a resource-based
    # policy works with a list of API operations and Amazon Web Services
    # resources to determine the policies' effective permissions. The
    # policies are provided as strings.
    #
    # The simulation does not perform the API operations; it only checks the
    # authorization to determine if the simulated policies allow or deny the
    # operations. You can simulate resources that don't exist in your
    # account.
    #
    # If you want to simulate existing policies that are attached to an IAM
    # user, group, or role, use
    # [SimulatePrincipalPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_SimulatePrincipalPolicy.html)
    # instead.
    #
    # Context keys are variables that are maintained by Amazon Web Services
    # and its services and which provide details about the context of an API
    # query request. You can use the `Condition` element of an IAM policy to
    # evaluate context keys. To get the list of context keys that the
    # policies require for correct simulation, use
    # [GetContextKeysForCustomPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetContextKeysForCustomPolicy.html).
    #
    # If the output is long, you can use `MaxItems` and `Marker` parameters
    # to paginate the results.
    #
    # **Note:**
    #
    # The IAM policy simulator evaluates statements in identity-based
    # policies, service control policies (SCPs) including their condition
    # keys and resource scoping, and the inputs that you provide during
    # simulation. The policy simulator results can differ from your live
    # Amazon Web Services environment. We recommend that you check your
    # policies against your live Amazon Web Services environment after
    # testing using the policy simulator to confirm that you have the
    # desired results. For more information about using the policy
    # simulator, see [Testing IAM policies with the IAM policy
    # simulator](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_testing-policies.html)in
    # the *IAM User Guide*.
    query_operation simulate_custom_policy, "SimulateCustomPolicy", ::AWS::IAM::SimulateCustomPolicyRequest, ::AWS::IAM::SimulatePolicyResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {PolicyEvaluationException, "PolicyEvaluation", "PolicyEvaluationException"}]

    # Simulate how a set of IAM policies attached to an IAM entity works
    # with a list of API operations and Amazon Web Services resources to
    # determine the policies' effective permissions. The entity can be an
    # IAM user, group, or role. If you specify a user, then the simulation
    # also includes all of the policies that are attached to groups that the
    # user belongs to. You can simulate resources that don't exist in your
    # account.
    #
    # You can optionally include a list of one or more additional policies
    # specified as strings to include in the simulation. If you want to
    # simulate only policies specified as strings, use
    # [SimulateCustomPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_SimulateCustomPolicy.html)
    # instead.
    #
    # You can also optionally include one resource-based policy to be
    # evaluated with each of the resources included in the simulation for
    # IAM users only.
    #
    # The simulation does not perform the API operations; it only checks the
    # authorization to determine if the simulated policies allow or deny the
    # operations.
    #
    # For cross-account simulations, `EvalDecisionDetails` returns the
    # decision for each policy type (identity-based policy, resource-based
    # policy, and permissions boundary). This helps you identify which
    # policy type is responsible for an allow or deny decision when policies
    # span multiple accounts.
    #
    # **Note:** This operation discloses information about the permissions
    # granted to other users. If you do not want users to see other user's
    # permissions, then consider allowing them to use
    # [SimulateCustomPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_SimulateCustomPolicy.html)
    # instead.
    #
    # Context keys are variables maintained by Amazon Web Services and its
    # services that provide details about the context of an API query
    # request. You can use the `Condition` element of an IAM policy to
    # evaluate context keys. To get the list of context keys that the
    # policies require for correct simulation, use
    # [GetContextKeysForPrincipalPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetContextKeysForPrincipalPolicy.html).
    #
    # If the output is long, you can use the `MaxItems` and `Marker`
    # parameters to paginate the results.
    #
    # **Note:**
    #
    # The IAM policy simulator evaluates statements in identity-based
    # policies, service control policies (SCPs) including their condition
    # keys and resource scoping, and the inputs that you provide during
    # simulation. The policy simulator results can differ from your live
    # Amazon Web Services environment. We recommend that you check your
    # policies against your live Amazon Web Services environment after
    # testing using the policy simulator to confirm that you have the
    # desired results. For more information about using the policy
    # simulator, see [Testing IAM policies with the IAM policy
    # simulator](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_testing-policies.html)in
    # the *IAM User Guide*.
    query_operation simulate_principal_policy, "SimulatePrincipalPolicy", ::AWS::IAM::SimulatePrincipalPolicyRequest, ::AWS::IAM::SimulatePolicyResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {PolicyEvaluationException, "PolicyEvaluation", "PolicyEvaluationException"}]

    # Adds one or more tags to an IAM instance profile. If a tag with the
    # same key name already exists, then that tag is overwritten with the
    # new value.
    #
    # Each tag consists of a key name and an associated value. By assigning
    # tags to your resources, you can do the following:
    #
    # - **Administrative grouping and discovery** - Attach tags to resources
    #   to aid in organization and search. For example, you could search for
    #   all resources with the key name *Project* and the value
    #   *MyImportantProject*. Or search for all resources with the key name
    #   *Cost Center* and the value *41200*.
    # - **Access control** - Include tags in IAM user-based and
    #   resource-based policies. You can use tags to restrict access to only
    #   an IAM instance profile that has a specified tag attached. For
    #   examples of policies that show how to use tags to control access,
    #   see [Control access using IAM
    #   tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_tags.html)
    #   in the *IAM User Guide*.
    #
    # **Note:**
    #
    # - If any one of the tags is invalid or if you exceed the allowed
    #   maximum number of tags, then the entire request fails and the
    #   resource is not created. For more information about tagging, see
    #   [Tagging IAM
    #   resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    #   in the *IAM User Guide*.
    # - Amazon Web Services always interprets the tag `Value` as a single
    #   string. If you need to store an array, you can store comma-separated
    #   values in the string. However, you must interpret the value in your
    #   code.
    query_operation tag_instance_profile, "TagInstanceProfile", ::AWS::IAM::TagInstanceProfileRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Adds one or more tags to an IAM virtual multi-factor authentication
    # (MFA) device. If a tag with the same key name already exists, then
    # that tag is overwritten with the new value.
    #
    # A tag consists of a key name and an associated value. By assigning
    # tags to your resources, you can do the following:
    #
    # - **Administrative grouping and discovery** - Attach tags to resources
    #   to aid in organization and search. For example, you could search for
    #   all resources with the key name *Project* and the value
    #   *MyImportantProject*. Or search for all resources with the key name
    #   *Cost Center* and the value *41200*.
    # - **Access control** - Include tags in IAM user-based and
    #   resource-based policies. You can use tags to restrict access to only
    #   an IAM virtual MFA device that has a specified tag attached. For
    #   examples of policies that show how to use tags to control access,
    #   see [Control access using IAM
    #   tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_tags.html)
    #   in the *IAM User Guide*.
    #
    # **Note:**
    #
    # - If any one of the tags is invalid or if you exceed the allowed
    #   maximum number of tags, then the entire request fails and the
    #   resource is not created. For more information about tagging, see
    #   [Tagging IAM
    #   resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    #   in the *IAM User Guide*.
    # - Amazon Web Services always interprets the tag `Value` as a single
    #   string. If you need to store an array, you can store comma-separated
    #   values in the string. However, you must interpret the value in your
    #   code.
    query_operation tag_mfa_device, "TagMFADevice", ::AWS::IAM::TagMFADeviceRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Adds one or more tags to an OpenID Connect (OIDC)-compatible identity
    # provider. For more information about these providers, see [About web
    # identity
    # federation](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_oidc.html).
    # If a tag with the same key name already exists, then that tag is
    # overwritten with the new value.
    #
    # A tag consists of a key name and an associated value. By assigning
    # tags to your resources, you can do the following:
    #
    # - **Administrative grouping and discovery** - Attach tags to resources
    #   to aid in organization and search. For example, you could search for
    #   all resources with the key name *Project* and the value
    #   *MyImportantProject*. Or search for all resources with the key name
    #   *Cost Center* and the value *41200*.
    # - **Access control** - Include tags in IAM identity-based and
    #   resource-based policies. You can use tags to restrict access to only
    #   an OIDC provider that has a specified tag attached. For examples of
    #   policies that show how to use tags to control access, see [Control
    #   access using IAM
    #   tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_tags.html)
    #   in the *IAM User Guide*.
    #
    # **Note:**
    #
    # - If any one of the tags is invalid or if you exceed the allowed
    #   maximum number of tags, then the entire request fails and the
    #   resource is not created. For more information about tagging, see
    #   [Tagging IAM
    #   resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    #   in the *IAM User Guide*.
    # - Amazon Web Services always interprets the tag `Value` as a single
    #   string. If you need to store an array, you can store comma-separated
    #   values in the string. However, you must interpret the value in your
    #   code.
    query_operation tag_open_id_connect_provider, "TagOpenIDConnectProvider", ::AWS::IAM::TagOpenIDConnectProviderRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Adds one or more tags to an IAM customer managed policy. If a tag with
    # the same key name already exists, then that tag is overwritten with
    # the new value.
    #
    # A tag consists of a key name and an associated value. By assigning
    # tags to your resources, you can do the following:
    #
    # - **Administrative grouping and discovery** - Attach tags to resources
    #   to aid in organization and search. For example, you could search for
    #   all resources with the key name *Project* and the value
    #   *MyImportantProject*. Or search for all resources with the key name
    #   *Cost Center* and the value *41200*.
    # - **Access control** - Include tags in IAM user-based and
    #   resource-based policies. You can use tags to restrict access to only
    #   an IAM customer managed policy that has a specified tag attached.
    #   For examples of policies that show how to use tags to control
    #   access, see [Control access using IAM
    #   tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_tags.html)
    #   in the *IAM User Guide*.
    #
    # **Note:**
    #
    # - If any one of the tags is invalid or if you exceed the allowed
    #   maximum number of tags, then the entire request fails and the
    #   resource is not created. For more information about tagging, see
    #   [Tagging IAM
    #   resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    #   in the *IAM User Guide*.
    # - Amazon Web Services always interprets the tag `Value` as a single
    #   string. If you need to store an array, you can store comma-separated
    #   values in the string. However, you must interpret the value in your
    #   code.
    query_operation tag_policy, "TagPolicy", ::AWS::IAM::TagPolicyRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Adds one or more tags to an IAM role. The role can be a regular role
    # or a service-linked role. If a tag with the same key name already
    # exists, then that tag is overwritten with the new value.
    #
    # A tag consists of a key name and an associated value. By assigning
    # tags to your resources, you can do the following:
    #
    # - **Administrative grouping and discovery** - Attach tags to resources
    #   to aid in organization and search. For example, you could search for
    #   all resources with the key name *Project* and the value
    #   *MyImportantProject*. Or search for all resources with the key name
    #   *Cost Center* and the value *41200*.
    # - **Access control** - Include tags in IAM user-based and
    #   resource-based policies. You can use tags to restrict access to only
    #   an IAM role that has a specified tag attached. You can also restrict
    #   access to only those resources that have a certain tag attached. For
    #   examples of policies that show how to use tags to control access,
    #   see [Control access using IAM
    #   tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_tags.html)
    #   in the *IAM User Guide*.
    # - **Cost allocation** - Use tags to help track which individuals and
    #   teams are using which Amazon Web Services resources.
    #
    # **Note:**
    #
    # - If any one of the tags is invalid or if you exceed the allowed
    #   maximum number of tags, then the entire request fails and the
    #   resource is not created. For more information about tagging, see
    #   [Tagging IAM
    #   resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    #   in the *IAM User Guide*.
    # - Amazon Web Services always interprets the tag `Value` as a single
    #   string. If you need to store an array, you can store comma-separated
    #   values in the string. However, you must interpret the value in your
    #   code.
    #
    # For more information about tagging, see [Tagging IAM
    # identities](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation tag_role, "TagRole", ::AWS::IAM::TagRoleRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Adds one or more tags to a Security Assertion Markup Language (SAML)
    # identity provider. For more information about these providers, see
    # [About SAML 2.0-based
    # federation](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_saml.html).
    # If a tag with the same key name already exists, then that tag is
    # overwritten with the new value.
    #
    # A tag consists of a key name and an associated value. By assigning
    # tags to your resources, you can do the following:
    #
    # - **Administrative grouping and discovery** - Attach tags to resources
    #   to aid in organization and search. For example, you could search for
    #   all resources with the key name *Project* and the value
    #   *MyImportantProject*. Or search for all resources with the key name
    #   *Cost Center* and the value *41200*.
    # - **Access control** - Include tags in IAM user-based and
    #   resource-based policies. You can use tags to restrict access to only
    #   a SAML identity provider that has a specified tag attached. For
    #   examples of policies that show how to use tags to control access,
    #   see [Control access using IAM
    #   tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_tags.html)
    #   in the *IAM User Guide*.
    #
    # **Note:**
    #
    # - If any one of the tags is invalid or if you exceed the allowed
    #   maximum number of tags, then the entire request fails and the
    #   resource is not created. For more information about tagging, see
    #   [Tagging IAM
    #   resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    #   in the *IAM User Guide*.
    # - Amazon Web Services always interprets the tag `Value` as a single
    #   string. If you need to store an array, you can store comma-separated
    #   values in the string. However, you must interpret the value in your
    #   code.
    query_operation tag_saml_provider, "TagSAMLProvider", ::AWS::IAM::TagSAMLProviderRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Adds one or more tags to an IAM server certificate. If a tag with the
    # same key name already exists, then that tag is overwritten with the
    # new value.
    #
    # **Note:**
    #
    # For certificates in a Region supported by Certificate Manager (ACM),
    # we recommend that you don't use IAM server certificates. Instead, use
    # ACM to provision, manage, and deploy your server certificates. For
    # more information about IAM server certificates, [Working with server
    # certificates](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_server-certs.html)
    # in the *IAM User Guide*.
    #
    # A tag consists of a key name and an associated value. By assigning
    # tags to your resources, you can do the following:
    #
    # - **Administrative grouping and discovery** - Attach tags to resources
    #   to aid in organization and search. For example, you could search for
    #   all resources with the key name *Project* and the value
    #   *MyImportantProject*. Or search for all resources with the key name
    #   *Cost Center* and the value *41200*.
    # - **Access control** - Include tags in IAM user-based and
    #   resource-based policies. You can use tags to restrict access to only
    #   a server certificate that has a specified tag attached. For examples
    #   of policies that show how to use tags to control access, see
    #   [Control access using IAM
    #   tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_tags.html)
    #   in the *IAM User Guide*.
    # - **Cost allocation** - Use tags to help track which individuals and
    #   teams are using which Amazon Web Services resources.
    #
    # **Note:**
    #
    # - If any one of the tags is invalid or if you exceed the allowed
    #   maximum number of tags, then the entire request fails and the
    #   resource is not created. For more information about tagging, see
    #   [Tagging IAM
    #   resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    #   in the *IAM User Guide*.
    # - Amazon Web Services always interprets the tag `Value` as a single
    #   string. If you need to store an array, you can store comma-separated
    #   values in the string. However, you must interpret the value in your
    #   code.
    query_operation tag_server_certificate, "TagServerCertificate", ::AWS::IAM::TagServerCertificateRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Adds one or more tags to an IAM user. If a tag with the same key name
    # already exists, then that tag is overwritten with the new value.
    #
    # A tag consists of a key name and an associated value. By assigning
    # tags to your resources, you can do the following:
    #
    # - **Administrative grouping and discovery** - Attach tags to resources
    #   to aid in organization and search. For example, you could search for
    #   all resources with the key name *Project* and the value
    #   *MyImportantProject*. Or search for all resources with the key name
    #   *Cost Center* and the value *41200*.
    # - **Access control** - Include tags in IAM identity-based and
    #   resource-based policies. You can use tags to restrict access to only
    #   an IAM requesting user that has a specified tag attached. You can
    #   also restrict access to only those resources that have a certain tag
    #   attached. For examples of policies that show how to use tags to
    #   control access, see [Control access using IAM
    #   tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_tags.html)
    #   in the *IAM User Guide*.
    # - **Cost allocation** - Use tags to help track which individuals and
    #   teams are using which Amazon Web Services resources.
    #
    # **Note:**
    #
    # - If any one of the tags is invalid or if you exceed the allowed
    #   maximum number of tags, then the entire request fails and the
    #   resource is not created. For more information about tagging, see
    #   [Tagging IAM
    #   resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    #   in the *IAM User Guide*.
    # - Amazon Web Services always interprets the tag `Value` as a single
    #   string. If you need to store an array, you can store comma-separated
    #   values in the string. However, you must interpret the value in your
    #   code.
    #
    # For more information about tagging, see [Tagging IAM
    # identities](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation tag_user, "TagUser", ::AWS::IAM::TagUserRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Adds tags to the specified workload identity provider. A supplied key
    # replaces the value of an existing tag with that key, and tags with
    # other keys are unchanged. Tag keys are case sensitive. A request that
    # would leave the provider with two tag keys that differ only in case is
    # rejected with `InvalidInputException`, whether both keys are in the
    # request or one is already attached. For more information about
    # tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation tag_workload_identity_provider, "TagWorkloadIdentityProvider", ::AWS::IAM::TagWorkloadIdentityProviderRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Adds tags to the specified workload identity template. A supplied key
    # replaces the value of an existing tag with that key, and tags with
    # other keys are unchanged. Tag keys are case sensitive. A request that
    # would leave the template with two tag keys that differ only in case is
    # rejected with `InvalidInputException`, whether both keys are in the
    # request or one is already attached. For more information about
    # tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation tag_workload_identity_template, "TagWorkloadIdentityTemplate", ::AWS::IAM::TagWorkloadIdentityTemplateRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Removes the specified tags from the IAM instance profile. For more
    # information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation untag_instance_profile, "UntagInstanceProfile", ::AWS::IAM::UntagInstanceProfileRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Removes the specified tags from the IAM virtual multi-factor
    # authentication (MFA) device. For more information about tagging, see
    # [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation untag_mfa_device, "UntagMFADevice", ::AWS::IAM::UntagMFADeviceRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Removes the specified tags from the specified OpenID Connect
    # (OIDC)-compatible identity provider in IAM. For more information about
    # OIDC providers, see [About web identity
    # federation](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_oidc.html).
    # For more information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation untag_open_id_connect_provider, "UntagOpenIDConnectProvider", ::AWS::IAM::UntagOpenIDConnectProviderRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Removes the specified tags from the customer managed policy. For more
    # information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation untag_policy, "UntagPolicy", ::AWS::IAM::UntagPolicyRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Removes the specified tags from the role. For more information about
    # tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation untag_role, "UntagRole", ::AWS::IAM::UntagRoleRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Removes the specified tags from the specified Security Assertion
    # Markup Language (SAML) identity provider in IAM. For more information
    # about these providers, see [About web identity
    # federation](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_oidc.html).
    # For more information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation untag_saml_provider, "UntagSAMLProvider", ::AWS::IAM::UntagSAMLProviderRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Removes the specified tags from the IAM server certificate. For more
    # information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # For certificates in a Region supported by Certificate Manager (ACM),
    # we recommend that you don't use IAM server certificates. Instead, use
    # ACM to provision, manage, and deploy your server certificates. For
    # more information about IAM server certificates, [Working with server
    # certificates](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_server-certs.html)
    # in the *IAM User Guide*.
    query_operation untag_server_certificate, "UntagServerCertificate", ::AWS::IAM::UntagServerCertificateRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Removes the specified tags from the user. For more information about
    # tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation untag_user, "UntagUser", ::AWS::IAM::UntagUserRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Removes the specified tag keys from the workload identity provider. In
    # a valid request, IAM ignores keys that are not attached to the
    # resource. For more information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation untag_workload_identity_provider, "UntagWorkloadIdentityProvider", ::AWS::IAM::UntagWorkloadIdentityProviderRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Removes the specified tag keys from the workload identity template. In
    # a valid request, IAM ignores keys that are not attached to the
    # resource. For more information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    query_operation untag_workload_identity_template, "UntagWorkloadIdentityTemplate", ::AWS::IAM::UntagWorkloadIdentityTemplateRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Changes the status of the specified access key from Active to
    # Inactive, or vice versa. This operation can be used to disable a
    # user's key as part of a key rotation workflow.
    #
    # If the `UserName` is not specified, the user name is determined
    # implicitly based on the Amazon Web Services access key ID used to sign
    # the request. If a temporary access key is used, then `UserName` is
    # required. If a long-term key is assigned to the user, then `UserName`
    # is not required. This operation works for access keys under the Amazon
    # Web Services account. Consequently, you can use this operation to
    # manage Amazon Web Services account root user credentials even if the
    # Amazon Web Services account has no associated users.
    #
    # For information about rotating keys, see [Managing keys and
    # certificates](https://docs.aws.amazon.com/IAM/latest/UserGuide/ManagingCredentials.html)
    # in the *IAM User Guide*.
    query_operation update_access_key, "UpdateAccessKey", ::AWS::IAM::UpdateAccessKeyRequest, nil, return_type: Nil,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Updates the password policy settings for the Amazon Web Services
    # account.
    #
    # **Note:**
    #
    # This operation does not support partial updates. No parameters are
    # required, but if you do not specify a parameter, that parameter's
    # value reverts to its default value. See the **Request Parameters**
    # section for each parameter's default value. Also note that some
    # parameters do not allow the default parameter to be explicitly set.
    # Instead, to invoke the default value, do not include that parameter
    # when you invoke the operation.
    #
    # For more information about using a password policy, see [Managing an
    # IAM password
    # policy](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_ManagingPasswordPolicies.html)
    # in the *IAM User Guide*.
    query_operation update_account_password_policy, "UpdateAccountPasswordPolicy", ::AWS::IAM::UpdateAccountPasswordPolicyRequest, nil, return_type: Nil,
      errors: [{LimitExceededException, "LimitExceeded", "LimitExceededException"}, {MalformedPolicyDocumentException, "MalformedPolicyDocument", "MalformedPolicyDocumentException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Updates the policy that grants an IAM entity permission to assume a
    # role. This is typically referred to as the "role trust policy". For
    # more information about roles, see [Using roles to delegate permissions
    # and federate
    # identities](https://docs.aws.amazon.com/IAM/latest/UserGuide/roles-toplevel.html).
    query_operation update_assume_role_policy, "UpdateAssumeRolePolicy", ::AWS::IAM::UpdateAssumeRolePolicyRequest, nil, return_type: Nil,
      errors: [{LimitExceededException, "LimitExceeded", "LimitExceededException"}, {MalformedPolicyDocumentException, "MalformedPolicyDocument", "MalformedPolicyDocumentException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}, {UnmodifiableEntityException, "UnmodifiableEntity", "UnmodifiableEntityException"}]

    # Updates an existing delegation request with additional information.
    # When the delegation request is updated, it reaches the
    # `PENDING_APPROVAL` state.
    #
    # Once a delegation request has an owner, that owner gets a default
    # permission to update the delegation request. For more details, see
    # [Managing Permissions for Delegation
    # Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies-temporary-delegation.html#temporary-delegation-managing-permissions).
    query_operation update_delegation_request, "UpdateDelegationRequest", ::AWS::IAM::UpdateDelegationRequestRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Updates the name and/or the path of the specified IAM group.
    #
    # **Important:**
    #
    # You should understand the implications of changing a group's path or
    # name. For more information, see [Renaming users and
    # groups](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_WorkingWithGroupsAndUsers.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # The person making the request (the principal), must have permission to
    # change the role group with the old name and the new name. For example,
    # to change the group named `Managers` to `MGRs`, the principal must
    # have a policy that allows them to update both groups. If the principal
    # has permission to update the `Managers` group, but not the `MGRs`
    # group, then the update fails. For more information about permissions,
    # see [Access
    # management](https://docs.aws.amazon.com/IAM/latest/UserGuide/access.html).
    query_operation update_group, "UpdateGroup", ::AWS::IAM::UpdateGroupRequest, nil, return_type: Nil,
      errors: [{EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Changes the password or the maximum sign-in session duration for the
    # specified IAM user. You can use the CLI, the Amazon Web Services API,
    # or the **Users** page in the IAM console to change the password for
    # any IAM user. Use
    # [ChangePassword](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ChangePassword.html)
    # to change your own password in the **My Security Credentials** page in
    # the Amazon Web Services Management Console.
    #
    # For more information about modifying passwords, see [Managing
    # passwords](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_ManagingLogins.html)
    # in the *IAM User Guide*.
    query_operation update_login_profile, "UpdateLoginProfile", ::AWS::IAM::UpdateLoginProfileRequest, nil, return_type: Nil,
      errors: [{EntityTemporarilyUnmodifiableException, "EntityTemporarilyUnmodifiable", "EntityTemporarilyUnmodifiableException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {PasswordPolicyViolationException, "PasswordPolicyViolation", "PasswordPolicyViolationException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Updates the configuration of an existing IAM OpenID Connect (OIDC)
    # identity provider resource object. Use this operation to set, change,
    # or remove the trusted identity propagation context provider, and to
    # associate or disassociate an IAM Identity Center instance with the
    # provider.
    #
    # **Note:**
    #
    # This operation does not update the OIDC provider's server certificate
    # thumbprints. Thumbprints are managed only by the
    # [UpdateOpenIDConnectProviderThumbprint](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UpdateOpenIDConnectProviderThumbprint.html)
    # operation. To change a provider's thumbprints, call that operation
    # instead.
    #
    # To remove a configuration rather than replace it, use the
    # `RemoveContextProvider` and `RemoveIdentityCenterInstance` parameters.
    # For each configuration, provide either the new value or the
    # corresponding `Remove` flag in a single request, but not both. For
    # example, specifying both `ContextProvider` and `RemoveContextProvider`
    # in the same request is not allowed.
    #
    # A single request can change either the context provider or the IAM
    # Identity Center association, but not both. To change both, make
    # separate `UpdateOpenIDConnectProvider` requests. To remove the context
    # provider, first remove the IAM Identity Center association in a
    # separate request.
    #
    # To control who can configure trusted identity propagation on an OIDC
    # provider, use the
    # [iam:EnableIdentityPropagation](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_EnableIdentityPropagation),
    # [iam:EnableIdentityCenterAssociation](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_EnableIdentityCenterAssociation),
    # [iam:ResourceIdentityProviderIssuers](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_ResourceIdentityProviderIssuers),
    # [iam:RequestIdentityCenterInstanceArn](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_RequestIdentityCenterInstanceArn),
    # and
    # [iam:ResourceIdentityCenterInstanceArn](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_ResourceIdentityCenterInstanceArn)
    # condition keys in IAM policies. The `Request` keys contain the values
    # in the request. The `Resource` keys contain the values stored on the
    # provider.
    query_operation update_open_id_connect_provider, "UpdateOpenIDConnectProvider", ::AWS::IAM::UpdateOpenIDConnectProviderRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Replaces the existing list of server certificate thumbprints
    # associated with an OpenID Connect (OIDC) provider resource object with
    # a new list of thumbprints.
    #
    # The list that you pass with this operation completely replaces the
    # existing list of thumbprints. (The lists are not merged.)
    #
    # Typically, you need to update a thumbprint only when the identity
    # provider certificate changes, which occurs rarely. However, if the
    # provider's certificate *does* change, any attempt to assume an IAM
    # role that specifies the OIDC provider as a principal fails until the
    # certificate thumbprint is updated.
    #
    # **Note:**
    #
    # Amazon Web Services secures communication with OIDC identity providers
    # (IdPs) using our library of trusted root certificate authorities (CAs)
    # to verify the JSON Web Key Set (JWKS) endpoint's TLS certificate. If
    # your OIDC IdP relies on a certificate that is not signed by one of
    # these trusted CAs, only then we secure communication using the
    # thumbprints set in the IdP's configuration.
    #
    # **Note:**
    #
    # Trust for the OIDC provider is derived from the provider certificate
    # and is validated by the thumbprint. Therefore, it is best to limit
    # access to the `UpdateOpenIDConnectProviderThumbprint` operation to
    # highly privileged users.
    query_operation update_open_id_connect_provider_thumbprint, "UpdateOpenIDConnectProviderThumbprint", ::AWS::IAM::UpdateOpenIDConnectProviderThumbprintRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Updates the description, maximum session duration, or maximum sign-in
    # session duration of a role. You cannot change the maximum sign-in
    # session duration of a service-linked role.
    query_operation update_role, "UpdateRole", ::AWS::IAM::UpdateRoleRequest, ::AWS::IAM::UpdateRoleResponse,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}, {UnmodifiableEntityException, "UnmodifiableEntity", "UnmodifiableEntityException"}]

    # Use
    # [UpdateRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UpdateRole.html)
    # instead.
    #
    # Modifies only the description of a role. This operation performs the
    # same function as the `Description` parameter in the `UpdateRole`
    # operation.
    query_operation update_role_description, "UpdateRoleDescription", ::AWS::IAM::UpdateRoleDescriptionRequest, ::AWS::IAM::UpdateRoleDescriptionResponse,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}, {UnmodifiableEntityException, "UnmodifiableEntity", "UnmodifiableEntityException"}]

    # Updates the metadata document, SAML encryption settings, and private
    # keys for an existing SAML provider. To rotate private keys, add your
    # new private key and then remove the old key in a separate request.
    #
    # You can also use this operation to set, change, or remove the trusted
    # identity propagation context provider, and to associate or
    # disassociate an IAM Identity Center instance with the provider. To
    # remove a configuration rather than replace it, use the
    # `RemoveContextProvider` and `RemoveIdentityCenterInstance` parameters.
    # For each configuration, provide either the new value or the
    # corresponding `Remove` flag in a single request, but not both.
    #
    # A single request can change either the context provider or the
    # provider metadata, but not both. Provider metadata includes the SAML
    # metadata document, assertion encryption mode, private keys, and IAM
    # Identity Center association. To change both, make separate
    # `UpdateSAMLProvider` requests. To remove the context provider, first
    # remove the IAM Identity Center association in a separate request.
    #
    # To control who can configure trusted identity propagation on a SAML
    # provider, use the
    # [iam:EnableIdentityPropagation](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_EnableIdentityPropagation),
    # [iam:EnableIdentityCenterAssociation](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_EnableIdentityCenterAssociation),
    # [iam:RequestIdentityProviderIssuers](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_RequestIdentityProviderIssuers),
    # [iam:ResourceIdentityProviderIssuers](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_ResourceIdentityProviderIssuers),
    # [iam:RequestIdentityCenterInstanceArn](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_RequestIdentityCenterInstanceArn),
    # and
    # [iam:ResourceIdentityCenterInstanceArn](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_iam-condition-keys.html#ck_ResourceIdentityCenterInstanceArn)
    # condition keys in IAM policies. The `Request` keys contain the values
    # in the request. The `Resource` keys contain the values stored on the
    # provider.
    query_operation update_saml_provider, "UpdateSAMLProvider", ::AWS::IAM::UpdateSAMLProviderRequest, ::AWS::IAM::UpdateSAMLProviderResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Updates the name and/or the path of the specified server certificate
    # stored in IAM.
    #
    # For more information about working with server certificates, see
    # [Working with server
    # certificates](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_server-certs.html)
    # in the *IAM User Guide*. This topic also includes a list of Amazon Web
    # Services services that can use the server certificates that you manage
    # with IAM.
    #
    # **Important:**
    #
    # You should understand the implications of changing a server
    # certificate's path or name. For more information, see [Renaming a
    # server
    # certificate](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_server-certs_manage.html#RenamingServerCerts)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # The person making the request (the principal), must have permission to
    # change the server certificate with the old name and the new name. For
    # example, to change the certificate named `ProductionCert` to
    # `ProdCert`, the principal must have a policy that allows them to
    # update both certificates. If the principal has permission to update
    # the `ProductionCert` group, but not the `ProdCert` certificate, then
    # the update fails. For more information about permissions, see [Access
    # management](https://docs.aws.amazon.com/IAM/latest/UserGuide/access.html)
    # in the *IAM User Guide*.
    query_operation update_server_certificate, "UpdateServerCertificate", ::AWS::IAM::UpdateServerCertificateRequest, nil, return_type: Nil,
      errors: [{EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Sets the status of a service-specific credential to `Active` or
    # `Inactive`. Service-specific credentials that are inactive cannot be
    # used for authentication to the service. This operation can be used to
    # disable a user's service-specific credential as part of a credential
    # rotation work flow.
    query_operation update_service_specific_credential, "UpdateServiceSpecificCredential", ::AWS::IAM::UpdateServiceSpecificCredentialRequest, nil, return_type: Nil,
      errors: [{NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}]

    # Changes the status of the specified user signing certificate from
    # active to disabled, or vice versa. This operation can be used to
    # disable an IAM user's signing certificate as part of a certificate
    # rotation work flow.
    #
    # If the `UserName` field is not specified, the user name is determined
    # implicitly based on the Amazon Web Services access key ID used to sign
    # the request. This operation works for access keys under the Amazon Web
    # Services account. Consequently, you can use this operation to manage
    # Amazon Web Services account root user credentials even if the Amazon
    # Web Services account has no associated users.
    query_operation update_signing_certificate, "UpdateSigningCertificate", ::AWS::IAM::UpdateSigningCertificateRequest, nil, return_type: Nil,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Sets the status of an IAM user's SSH public key to active or inactive.
    # SSH public keys that are inactive cannot be used for authentication.
    # This operation can be used to disable a user's SSH public key as part
    # of a key rotation work flow.
    #
    # The SSH public key affected by this operation is used only for
    # authenticating the associated IAM user to an CodeCommit repository.
    # For more information about using SSH keys to authenticate to an
    # CodeCommit repository, see [Set up CodeCommit for SSH
    # connections](https://docs.aws.amazon.com/codecommit/latest/userguide/setting-up-credentials-ssh.html)
    # in the *CodeCommit User Guide*.
    query_operation update_ssh_public_key, "UpdateSSHPublicKey", ::AWS::IAM::UpdateSSHPublicKeyRequest, nil, return_type: Nil,
      errors: [{InvalidInputException, "InvalidInput", "InvalidInputException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}]

    # Updates the name and/or the path of the specified IAM user.
    #
    # **Important:**
    #
    # You should understand the implications of changing an IAM user's path
    # or name. For more information, see [Renaming an IAM
    # user](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_users_manage.html#id_users_renaming)
    # and [Renaming an IAM
    # group](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_groups_manage_rename.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # To change a user name, the requester must have appropriate permissions
    # on both the source object and the target object. For example, to
    # change Bob to Robert, the entity making the request must have
    # permission on Bob and Robert, or must have permission on all (*). For
    # more information about permissions, see [Permissions and
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/PermissionsAndPolicies.html).
    query_operation update_user, "UpdateUser", ::AWS::IAM::UpdateUserRequest, nil, return_type: Nil,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {EntityTemporarilyUnmodifiableException, "EntityTemporarilyUnmodifiable", "EntityTemporarilyUnmodifiableException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Rotates the X.509 outbound signer in a slot to a different Amazon Web
    # Services Private CA certificate authority with the same key algorithm.
    # You can also use it to cancel or re-time a rotation that is already in
    # progress.
    #
    # For an organization-scoped provider, only the organization's
    # management account or a delegated administrator can call this
    # operation.
    #
    # The certificate authority you specify determines what happens:
    #
    # - **A new authority** – IAM adds a new entry that starts signing
    #   after `SigningDelayInHours`. The current signer keeps signing until
    #   that moment and then stops, so there is no gap and no overlap in
    #   signing. The current signer stays `VALIDATING` for 12 hours after it
    #   stops, then becomes `INACTIVE`.
    # - **The authority that is currently signing** – If a rotation is
    #   pending, IAM cancels it and signing continues without interruption.
    #   If no rotation is pending, the request makes no change.
    # - **The authority that is being rotated in** – This changes the
    #   rotation's timing. Its start time moves to now plus
    #   `SigningDelayInHours`, and the current signer stops at that same
    #   moment. IAM adds no entry. You can shorten the delay, and IAM does
    #   not check that the delay leaves verifiers enough time to obtain the
    #   new trust material.
    # - **An authority whose entry in the slot has stopped signing** – An
    #   entry that is disabled, `VALIDATING` or `INACTIVE` attaches again as
    #   the incoming signer, following the rotation process above.
    #
    # A slot holds at most five entries. When a rotation would exceed that,
    # IAM first deletes the oldest `INACTIVE` entries in the slot, calling
    # [DeleteWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteWorkloadIdentityProviderOutboundSigner.html)
    # on your behalf. Those deletions are permanent even if the rotation
    # then fails. If there are not enough `INACTIVE` entries, the request
    # fails with `LimitExceededException`.
    #
    # This operation only rotates within a slot. The certificate authority
    # must therefore use the same key algorithm as the slot's signer, and it
    # must meet the certificate authority requirements listed under
    # [CreateWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateWorkloadIdentityProviderOutboundSigner.html).
    # To start using a different key algorithm, use
    # `CreateWorkloadIdentityProviderOutboundSigner` to fill that slot.
    query_operation update_workload_identity_provider_outbound_signer, "UpdateWorkloadIdentityProviderOutboundSigner", ::AWS::IAM::UpdateWorkloadIdentityProviderOutboundSignerRequest, ::AWS::IAM::UpdateWorkloadIdentityProviderOutboundSignerResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Uploads a server certificate entity for the Amazon Web Services
    # account. The server certificate entity includes a public key
    # certificate, a private key, and an optional certificate chain, which
    # should all be PEM-encoded.
    #
    # We recommend that you use [Certificate
    # Manager](https://docs.aws.amazon.com/acm/) to provision, manage, and
    # deploy your server certificates. With ACM you can request a
    # certificate, deploy it to Amazon Web Services resources, and let ACM
    # handle certificate renewals for you. Certificates provided by ACM are
    # free. For more information about using ACM, see the [Certificate
    # Manager User
    # Guide](https://docs.aws.amazon.com/acm/latest/userguide/).
    #
    # For more information about working with server certificates, see
    # [Working with server
    # certificates](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_server-certs.html)
    # in the *IAM User Guide*. This topic includes a list of Amazon Web
    # Services services that can use the server certificates that you manage
    # with IAM.
    #
    # For information about the number of server certificates you can
    # upload, see [IAM and STS
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # Because the body of the public key certificate, private key, and the
    # certificate chain can be large, you should use POST rather than GET
    # when calling `UploadServerCertificate`. For information about setting
    # up signatures and authorization through the API, see [Signing Amazon
    # Web Services API
    # requests](https://docs.aws.amazon.com/general/latest/gr/signing_aws_api_requests.html)
    # in the *Amazon Web Services General Reference*. For general
    # information about using the Query API with IAM, see [Calling the API
    # by making HTTP query
    # requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/programming.html)
    # in the *IAM User Guide*.
    query_operation upload_server_certificate, "UploadServerCertificate", ::AWS::IAM::UploadServerCertificateRequest, ::AWS::IAM::UploadServerCertificateResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {InvalidInputException, "InvalidInput", "InvalidInputException"}, {KeyPairMismatchException, "KeyPairMismatch", "KeyPairMismatchException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {MalformedCertificateException, "MalformedCertificate", "MalformedCertificateException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Uploads an X.509 signing certificate and associates it with the
    # specified IAM user. Some Amazon Web Services services require you to
    # use certificates to validate requests that are signed with a
    # corresponding private key. When you upload the certificate, its
    # default status is `Active`.
    #
    # For information about when you would use an X.509 signing certificate,
    # see [Managing server certificates in
    # IAM](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_server-certs.html)
    # in the *IAM User Guide*.
    #
    # If the `UserName` is not specified, the IAM user name is determined
    # implicitly based on the Amazon Web Services access key ID used to sign
    # the request. This operation works for access keys under the Amazon Web
    # Services account. Consequently, you can use this operation to manage
    # Amazon Web Services account root user credentials even if the Amazon
    # Web Services account has no associated users.
    #
    # **Note:**
    #
    # Because the body of an X.509 certificate can be large, you should use
    # POST rather than GET when calling `UploadSigningCertificate`. For
    # information about setting up signatures and authorization through the
    # API, see [Signing Amazon Web Services API
    # requests](https://docs.aws.amazon.com/general/latest/gr/signing_aws_api_requests.html)
    # in the *Amazon Web Services General Reference*. For general
    # information about using the Query API with IAM, see [Making query
    # requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/IAM_UsingQueryAPI.html)
    # in the *IAM User Guide*.
    query_operation upload_signing_certificate, "UploadSigningCertificate", ::AWS::IAM::UploadSigningCertificateRequest, ::AWS::IAM::UploadSigningCertificateResponse,
      errors: [{ConcurrentModificationException, "ConcurrentModification", "ConcurrentModificationException"}, {DuplicateCertificateException, "DuplicateCertificate", "DuplicateCertificateException"}, {EntityAlreadyExistsException, "EntityAlreadyExists", "EntityAlreadyExistsException"}, {InvalidCertificateException, "InvalidCertificate", "InvalidCertificateException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {MalformedCertificateException, "MalformedCertificate", "MalformedCertificateException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {ServiceFailureException, "ServiceFailure", "ServiceFailureException"}]

    # Uploads an SSH public key and associates it with the specified IAM
    # user.
    #
    # The SSH public key uploaded by this operation can be used only for
    # authenticating the associated IAM user to an CodeCommit repository.
    # For more information about using SSH keys to authenticate to an
    # CodeCommit repository, see [Set up CodeCommit for SSH
    # connections](https://docs.aws.amazon.com/codecommit/latest/userguide/setting-up-credentials-ssh.html)
    # in the *CodeCommit User Guide*.
    query_operation upload_ssh_public_key, "UploadSSHPublicKey", ::AWS::IAM::UploadSSHPublicKeyRequest, ::AWS::IAM::UploadSSHPublicKeyResponse,
      errors: [{DuplicateSSHPublicKeyException, "DuplicateSSHPublicKey", "DuplicateSSHPublicKeyException"}, {InvalidPublicKeyException, "InvalidPublicKey", "InvalidPublicKeyException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {NoSuchEntityException, "NoSuchEntity", "NoSuchEntityException"}, {UnrecognizedPublicKeyEncodingException, "UnrecognizedPublicKeyEncoding", "UnrecognizedPublicKeyEncodingException"}]

    def get_account_authorization_details_pages(input : GetAccountAuthorizationDetailsRequest) : ::Iterator(GetAccountAuthorizationDetailsResponse)
      Paginators::GetAccountAuthorizationDetails.new(self, input)
    end

    define_kwargs_overload(:get_account_authorization_details_pages, GetAccountAuthorizationDetailsRequest, ::Iterator(GetAccountAuthorizationDetailsResponse))

    def get_group_pages(input : GetGroupRequest) : ::Iterator(GetGroupResponse)
      Paginators::GetGroup.new(self, input)
    end

    define_kwargs_overload(:get_group_pages, GetGroupRequest, ::Iterator(GetGroupResponse))

    def get_group_each_item(input : GetGroupRequest) : ::Iterator(User)
      get_group_pages(input).flat_map do |page|
        page.users || ::Array(User?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_group_each_item, GetGroupRequest, ::Iterator(User))

    def list_access_keys_pages(input : ListAccessKeysRequest) : ::Iterator(ListAccessKeysResponse)
      Paginators::ListAccessKeys.new(self, input)
    end

    define_kwargs_overload(:list_access_keys_pages, ListAccessKeysRequest, ::Iterator(ListAccessKeysResponse))

    def list_access_keys_each_item(input : ListAccessKeysRequest) : ::Iterator(AccessKeyMetadata)
      list_access_keys_pages(input).flat_map do |page|
        page.access_key_metadata || ::Array(AccessKeyMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_keys_each_item, ListAccessKeysRequest, ::Iterator(AccessKeyMetadata))

    def list_account_aliases_pages(input : ListAccountAliasesRequest) : ::Iterator(ListAccountAliasesResponse)
      Paginators::ListAccountAliases.new(self, input)
    end

    define_kwargs_overload(:list_account_aliases_pages, ListAccountAliasesRequest, ::Iterator(ListAccountAliasesResponse))

    def list_account_aliases_each_item(input : ListAccountAliasesRequest) : ::Iterator(::String)
      list_account_aliases_pages(input).flat_map do |page|
        page.account_aliases || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_account_aliases_each_item, ListAccountAliasesRequest, ::Iterator(::String))

    def list_attached_group_policies_pages(input : ListAttachedGroupPoliciesRequest) : ::Iterator(ListAttachedGroupPoliciesResponse)
      Paginators::ListAttachedGroupPolicies.new(self, input)
    end

    define_kwargs_overload(:list_attached_group_policies_pages, ListAttachedGroupPoliciesRequest, ::Iterator(ListAttachedGroupPoliciesResponse))

    def list_attached_group_policies_each_item(input : ListAttachedGroupPoliciesRequest) : ::Iterator(AttachedPolicy)
      list_attached_group_policies_pages(input).flat_map do |page|
        page.attached_policies || ::Array(AttachedPolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_attached_group_policies_each_item, ListAttachedGroupPoliciesRequest, ::Iterator(AttachedPolicy))

    def list_attached_role_policies_pages(input : ListAttachedRolePoliciesRequest) : ::Iterator(ListAttachedRolePoliciesResponse)
      Paginators::ListAttachedRolePolicies.new(self, input)
    end

    define_kwargs_overload(:list_attached_role_policies_pages, ListAttachedRolePoliciesRequest, ::Iterator(ListAttachedRolePoliciesResponse))

    def list_attached_role_policies_each_item(input : ListAttachedRolePoliciesRequest) : ::Iterator(AttachedPolicy)
      list_attached_role_policies_pages(input).flat_map do |page|
        page.attached_policies || ::Array(AttachedPolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_attached_role_policies_each_item, ListAttachedRolePoliciesRequest, ::Iterator(AttachedPolicy))

    def list_attached_user_policies_pages(input : ListAttachedUserPoliciesRequest) : ::Iterator(ListAttachedUserPoliciesResponse)
      Paginators::ListAttachedUserPolicies.new(self, input)
    end

    define_kwargs_overload(:list_attached_user_policies_pages, ListAttachedUserPoliciesRequest, ::Iterator(ListAttachedUserPoliciesResponse))

    def list_attached_user_policies_each_item(input : ListAttachedUserPoliciesRequest) : ::Iterator(AttachedPolicy)
      list_attached_user_policies_pages(input).flat_map do |page|
        page.attached_policies || ::Array(AttachedPolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_attached_user_policies_each_item, ListAttachedUserPoliciesRequest, ::Iterator(AttachedPolicy))

    def list_entities_for_policy_pages(input : ListEntitiesForPolicyRequest) : ::Iterator(ListEntitiesForPolicyResponse)
      Paginators::ListEntitiesForPolicy.new(self, input)
    end

    define_kwargs_overload(:list_entities_for_policy_pages, ListEntitiesForPolicyRequest, ::Iterator(ListEntitiesForPolicyResponse))

    def list_group_policies_pages(input : ListGroupPoliciesRequest) : ::Iterator(ListGroupPoliciesResponse)
      Paginators::ListGroupPolicies.new(self, input)
    end

    define_kwargs_overload(:list_group_policies_pages, ListGroupPoliciesRequest, ::Iterator(ListGroupPoliciesResponse))

    def list_group_policies_each_item(input : ListGroupPoliciesRequest) : ::Iterator(::String)
      list_group_policies_pages(input).flat_map do |page|
        page.policy_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_group_policies_each_item, ListGroupPoliciesRequest, ::Iterator(::String))

    def list_groups_pages(input : ListGroupsRequest) : ::Iterator(ListGroupsResponse)
      Paginators::ListGroups.new(self, input)
    end

    define_kwargs_overload(:list_groups_pages, ListGroupsRequest, ::Iterator(ListGroupsResponse))

    def list_groups_each_item(input : ListGroupsRequest) : ::Iterator(Group)
      list_groups_pages(input).flat_map do |page|
        page.groups || ::Array(Group?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_groups_each_item, ListGroupsRequest, ::Iterator(Group))

    def list_groups_for_user_pages(input : ListGroupsForUserRequest) : ::Iterator(ListGroupsForUserResponse)
      Paginators::ListGroupsForUser.new(self, input)
    end

    define_kwargs_overload(:list_groups_for_user_pages, ListGroupsForUserRequest, ::Iterator(ListGroupsForUserResponse))

    def list_groups_for_user_each_item(input : ListGroupsForUserRequest) : ::Iterator(Group)
      list_groups_for_user_pages(input).flat_map do |page|
        page.groups || ::Array(Group?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_groups_for_user_each_item, ListGroupsForUserRequest, ::Iterator(Group))

    def list_instance_profiles_pages(input : ListInstanceProfilesRequest) : ::Iterator(ListInstanceProfilesResponse)
      Paginators::ListInstanceProfiles.new(self, input)
    end

    define_kwargs_overload(:list_instance_profiles_pages, ListInstanceProfilesRequest, ::Iterator(ListInstanceProfilesResponse))

    def list_instance_profiles_each_item(input : ListInstanceProfilesRequest) : ::Iterator(InstanceProfile)
      list_instance_profiles_pages(input).flat_map do |page|
        page.instance_profiles || ::Array(InstanceProfile?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_instance_profiles_each_item, ListInstanceProfilesRequest, ::Iterator(InstanceProfile))

    def list_instance_profiles_for_role_pages(input : ListInstanceProfilesForRoleRequest) : ::Iterator(ListInstanceProfilesForRoleResponse)
      Paginators::ListInstanceProfilesForRole.new(self, input)
    end

    define_kwargs_overload(:list_instance_profiles_for_role_pages, ListInstanceProfilesForRoleRequest, ::Iterator(ListInstanceProfilesForRoleResponse))

    def list_instance_profiles_for_role_each_item(input : ListInstanceProfilesForRoleRequest) : ::Iterator(InstanceProfile)
      list_instance_profiles_for_role_pages(input).flat_map do |page|
        page.instance_profiles || ::Array(InstanceProfile?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_instance_profiles_for_role_each_item, ListInstanceProfilesForRoleRequest, ::Iterator(InstanceProfile))

    def list_instance_profile_tags_pages(input : ListInstanceProfileTagsRequest) : ::Iterator(ListInstanceProfileTagsResponse)
      Paginators::ListInstanceProfileTags.new(self, input)
    end

    define_kwargs_overload(:list_instance_profile_tags_pages, ListInstanceProfileTagsRequest, ::Iterator(ListInstanceProfileTagsResponse))

    def list_instance_profile_tags_each_item(input : ListInstanceProfileTagsRequest) : ::Iterator(Tag)
      list_instance_profile_tags_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_instance_profile_tags_each_item, ListInstanceProfileTagsRequest, ::Iterator(Tag))

    def list_mfa_devices_pages(input : ListMFADevicesRequest) : ::Iterator(ListMFADevicesResponse)
      Paginators::ListMFADevices.new(self, input)
    end

    define_kwargs_overload(:list_mfa_devices_pages, ListMFADevicesRequest, ::Iterator(ListMFADevicesResponse))

    def list_mfa_devices_each_item(input : ListMFADevicesRequest) : ::Iterator(MFADevice)
      list_mfa_devices_pages(input).flat_map do |page|
        page.mfa_devices || ::Array(MFADevice?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_mfa_devices_each_item, ListMFADevicesRequest, ::Iterator(MFADevice))

    def list_mfa_device_tags_pages(input : ListMFADeviceTagsRequest) : ::Iterator(ListMFADeviceTagsResponse)
      Paginators::ListMFADeviceTags.new(self, input)
    end

    define_kwargs_overload(:list_mfa_device_tags_pages, ListMFADeviceTagsRequest, ::Iterator(ListMFADeviceTagsResponse))

    def list_mfa_device_tags_each_item(input : ListMFADeviceTagsRequest) : ::Iterator(Tag)
      list_mfa_device_tags_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_mfa_device_tags_each_item, ListMFADeviceTagsRequest, ::Iterator(Tag))

    def list_open_id_connect_provider_tags_pages(input : ListOpenIDConnectProviderTagsRequest) : ::Iterator(ListOpenIDConnectProviderTagsResponse)
      Paginators::ListOpenIDConnectProviderTags.new(self, input)
    end

    define_kwargs_overload(:list_open_id_connect_provider_tags_pages, ListOpenIDConnectProviderTagsRequest, ::Iterator(ListOpenIDConnectProviderTagsResponse))

    def list_open_id_connect_provider_tags_each_item(input : ListOpenIDConnectProviderTagsRequest) : ::Iterator(Tag)
      list_open_id_connect_provider_tags_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_open_id_connect_provider_tags_each_item, ListOpenIDConnectProviderTagsRequest, ::Iterator(Tag))

    def list_policies_pages(input : ListPoliciesRequest) : ::Iterator(ListPoliciesResponse)
      Paginators::ListPolicies.new(self, input)
    end

    define_kwargs_overload(:list_policies_pages, ListPoliciesRequest, ::Iterator(ListPoliciesResponse))

    def list_policies_each_item(input : ListPoliciesRequest) : ::Iterator(Policy)
      list_policies_pages(input).flat_map do |page|
        page.policies || ::Array(Policy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policies_each_item, ListPoliciesRequest, ::Iterator(Policy))

    def list_policy_tags_pages(input : ListPolicyTagsRequest) : ::Iterator(ListPolicyTagsResponse)
      Paginators::ListPolicyTags.new(self, input)
    end

    define_kwargs_overload(:list_policy_tags_pages, ListPolicyTagsRequest, ::Iterator(ListPolicyTagsResponse))

    def list_policy_tags_each_item(input : ListPolicyTagsRequest) : ::Iterator(Tag)
      list_policy_tags_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policy_tags_each_item, ListPolicyTagsRequest, ::Iterator(Tag))

    def list_policy_versions_pages(input : ListPolicyVersionsRequest) : ::Iterator(ListPolicyVersionsResponse)
      Paginators::ListPolicyVersions.new(self, input)
    end

    define_kwargs_overload(:list_policy_versions_pages, ListPolicyVersionsRequest, ::Iterator(ListPolicyVersionsResponse))

    def list_policy_versions_each_item(input : ListPolicyVersionsRequest) : ::Iterator(PolicyVersion)
      list_policy_versions_pages(input).flat_map do |page|
        page.versions || ::Array(PolicyVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policy_versions_each_item, ListPolicyVersionsRequest, ::Iterator(PolicyVersion))

    def list_role_policies_pages(input : ListRolePoliciesRequest) : ::Iterator(ListRolePoliciesResponse)
      Paginators::ListRolePolicies.new(self, input)
    end

    define_kwargs_overload(:list_role_policies_pages, ListRolePoliciesRequest, ::Iterator(ListRolePoliciesResponse))

    def list_role_policies_each_item(input : ListRolePoliciesRequest) : ::Iterator(::String)
      list_role_policies_pages(input).flat_map do |page|
        page.policy_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_role_policies_each_item, ListRolePoliciesRequest, ::Iterator(::String))

    def list_roles_pages(input : ListRolesRequest) : ::Iterator(ListRolesResponse)
      Paginators::ListRoles.new(self, input)
    end

    define_kwargs_overload(:list_roles_pages, ListRolesRequest, ::Iterator(ListRolesResponse))

    def list_roles_each_item(input : ListRolesRequest) : ::Iterator(Role)
      list_roles_pages(input).flat_map do |page|
        page.roles || ::Array(Role?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_roles_each_item, ListRolesRequest, ::Iterator(Role))

    def list_role_tags_pages(input : ListRoleTagsRequest) : ::Iterator(ListRoleTagsResponse)
      Paginators::ListRoleTags.new(self, input)
    end

    define_kwargs_overload(:list_role_tags_pages, ListRoleTagsRequest, ::Iterator(ListRoleTagsResponse))

    def list_role_tags_each_item(input : ListRoleTagsRequest) : ::Iterator(Tag)
      list_role_tags_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_role_tags_each_item, ListRoleTagsRequest, ::Iterator(Tag))

    def list_saml_provider_tags_pages(input : ListSAMLProviderTagsRequest) : ::Iterator(ListSAMLProviderTagsResponse)
      Paginators::ListSAMLProviderTags.new(self, input)
    end

    define_kwargs_overload(:list_saml_provider_tags_pages, ListSAMLProviderTagsRequest, ::Iterator(ListSAMLProviderTagsResponse))

    def list_saml_provider_tags_each_item(input : ListSAMLProviderTagsRequest) : ::Iterator(Tag)
      list_saml_provider_tags_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_saml_provider_tags_each_item, ListSAMLProviderTagsRequest, ::Iterator(Tag))

    def list_server_certificates_pages(input : ListServerCertificatesRequest) : ::Iterator(ListServerCertificatesResponse)
      Paginators::ListServerCertificates.new(self, input)
    end

    define_kwargs_overload(:list_server_certificates_pages, ListServerCertificatesRequest, ::Iterator(ListServerCertificatesResponse))

    def list_server_certificates_each_item(input : ListServerCertificatesRequest) : ::Iterator(ServerCertificateMetadata)
      list_server_certificates_pages(input).flat_map do |page|
        page.server_certificate_metadata_list || ::Array(ServerCertificateMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_server_certificates_each_item, ListServerCertificatesRequest, ::Iterator(ServerCertificateMetadata))

    def list_server_certificate_tags_pages(input : ListServerCertificateTagsRequest) : ::Iterator(ListServerCertificateTagsResponse)
      Paginators::ListServerCertificateTags.new(self, input)
    end

    define_kwargs_overload(:list_server_certificate_tags_pages, ListServerCertificateTagsRequest, ::Iterator(ListServerCertificateTagsResponse))

    def list_server_certificate_tags_each_item(input : ListServerCertificateTagsRequest) : ::Iterator(Tag)
      list_server_certificate_tags_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_server_certificate_tags_each_item, ListServerCertificateTagsRequest, ::Iterator(Tag))

    def list_signing_certificates_pages(input : ListSigningCertificatesRequest) : ::Iterator(ListSigningCertificatesResponse)
      Paginators::ListSigningCertificates.new(self, input)
    end

    define_kwargs_overload(:list_signing_certificates_pages, ListSigningCertificatesRequest, ::Iterator(ListSigningCertificatesResponse))

    def list_signing_certificates_each_item(input : ListSigningCertificatesRequest) : ::Iterator(SigningCertificate)
      list_signing_certificates_pages(input).flat_map do |page|
        page.certificates || ::Array(SigningCertificate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_signing_certificates_each_item, ListSigningCertificatesRequest, ::Iterator(SigningCertificate))

    def list_ssh_public_keys_pages(input : ListSSHPublicKeysRequest) : ::Iterator(ListSSHPublicKeysResponse)
      Paginators::ListSSHPublicKeys.new(self, input)
    end

    define_kwargs_overload(:list_ssh_public_keys_pages, ListSSHPublicKeysRequest, ::Iterator(ListSSHPublicKeysResponse))

    def list_ssh_public_keys_each_item(input : ListSSHPublicKeysRequest) : ::Iterator(SSHPublicKeyMetadata)
      list_ssh_public_keys_pages(input).flat_map do |page|
        page.ssh_public_keys || ::Array(SSHPublicKeyMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ssh_public_keys_each_item, ListSSHPublicKeysRequest, ::Iterator(SSHPublicKeyMetadata))

    def list_user_policies_pages(input : ListUserPoliciesRequest) : ::Iterator(ListUserPoliciesResponse)
      Paginators::ListUserPolicies.new(self, input)
    end

    define_kwargs_overload(:list_user_policies_pages, ListUserPoliciesRequest, ::Iterator(ListUserPoliciesResponse))

    def list_user_policies_each_item(input : ListUserPoliciesRequest) : ::Iterator(::String)
      list_user_policies_pages(input).flat_map do |page|
        page.policy_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_user_policies_each_item, ListUserPoliciesRequest, ::Iterator(::String))

    def list_users_pages(input : ListUsersRequest) : ::Iterator(ListUsersResponse)
      Paginators::ListUsers.new(self, input)
    end

    define_kwargs_overload(:list_users_pages, ListUsersRequest, ::Iterator(ListUsersResponse))

    def list_users_each_item(input : ListUsersRequest) : ::Iterator(User)
      list_users_pages(input).flat_map do |page|
        page.users || ::Array(User?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_users_each_item, ListUsersRequest, ::Iterator(User))

    def list_user_tags_pages(input : ListUserTagsRequest) : ::Iterator(ListUserTagsResponse)
      Paginators::ListUserTags.new(self, input)
    end

    define_kwargs_overload(:list_user_tags_pages, ListUserTagsRequest, ::Iterator(ListUserTagsResponse))

    def list_user_tags_each_item(input : ListUserTagsRequest) : ::Iterator(Tag)
      list_user_tags_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_user_tags_each_item, ListUserTagsRequest, ::Iterator(Tag))

    def list_virtual_mfa_devices_pages(input : ListVirtualMFADevicesRequest) : ::Iterator(ListVirtualMFADevicesResponse)
      Paginators::ListVirtualMFADevices.new(self, input)
    end

    define_kwargs_overload(:list_virtual_mfa_devices_pages, ListVirtualMFADevicesRequest, ::Iterator(ListVirtualMFADevicesResponse))

    def list_virtual_mfa_devices_each_item(input : ListVirtualMFADevicesRequest) : ::Iterator(VirtualMFADevice)
      list_virtual_mfa_devices_pages(input).flat_map do |page|
        page.virtual_mfa_devices || ::Array(VirtualMFADevice?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_virtual_mfa_devices_each_item, ListVirtualMFADevicesRequest, ::Iterator(VirtualMFADevice))

    def list_workload_identity_provider_outbound_signers_pages(input : ListWorkloadIdentityProviderOutboundSignersRequest) : ::Iterator(ListWorkloadIdentityProviderOutboundSignersResponse)
      Paginators::ListWorkloadIdentityProviderOutboundSigners.new(self, input)
    end

    define_kwargs_overload(:list_workload_identity_provider_outbound_signers_pages, ListWorkloadIdentityProviderOutboundSignersRequest, ::Iterator(ListWorkloadIdentityProviderOutboundSignersResponse))

    def list_workload_identity_provider_outbound_signers_each_item(input : ListWorkloadIdentityProviderOutboundSignersRequest) : ::Iterator(WorkloadIdentityOutboundSignerSummary)
      list_workload_identity_provider_outbound_signers_pages(input).flat_map do |page|
        page.outbound_signers || ::Array(WorkloadIdentityOutboundSignerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workload_identity_provider_outbound_signers_each_item, ListWorkloadIdentityProviderOutboundSignersRequest, ::Iterator(WorkloadIdentityOutboundSignerSummary))

    def list_workload_identity_providers_pages(input : ListWorkloadIdentityProvidersRequest) : ::Iterator(ListWorkloadIdentityProvidersResponse)
      Paginators::ListWorkloadIdentityProviders.new(self, input)
    end

    define_kwargs_overload(:list_workload_identity_providers_pages, ListWorkloadIdentityProvidersRequest, ::Iterator(ListWorkloadIdentityProvidersResponse))

    def list_workload_identity_providers_each_item(input : ListWorkloadIdentityProvidersRequest) : ::Iterator(WorkloadIdentityProviderListEntry)
      list_workload_identity_providers_pages(input).flat_map do |page|
        page.workload_identity_providers || ::Array(WorkloadIdentityProviderListEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workload_identity_providers_each_item, ListWorkloadIdentityProvidersRequest, ::Iterator(WorkloadIdentityProviderListEntry))

    def list_workload_identity_provider_tags_pages(input : ListWorkloadIdentityProviderTagsRequest) : ::Iterator(ListWorkloadIdentityProviderTagsResponse)
      Paginators::ListWorkloadIdentityProviderTags.new(self, input)
    end

    define_kwargs_overload(:list_workload_identity_provider_tags_pages, ListWorkloadIdentityProviderTagsRequest, ::Iterator(ListWorkloadIdentityProviderTagsResponse))

    def list_workload_identity_provider_tags_each_item(input : ListWorkloadIdentityProviderTagsRequest) : ::Iterator(Tag)
      list_workload_identity_provider_tags_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workload_identity_provider_tags_each_item, ListWorkloadIdentityProviderTagsRequest, ::Iterator(Tag))

    def list_workload_identity_templates_pages(input : ListWorkloadIdentityTemplatesRequest) : ::Iterator(ListWorkloadIdentityTemplatesResponse)
      Paginators::ListWorkloadIdentityTemplates.new(self, input)
    end

    define_kwargs_overload(:list_workload_identity_templates_pages, ListWorkloadIdentityTemplatesRequest, ::Iterator(ListWorkloadIdentityTemplatesResponse))

    def list_workload_identity_templates_each_item(input : ListWorkloadIdentityTemplatesRequest) : ::Iterator(WorkloadIdentityTemplateSummary)
      list_workload_identity_templates_pages(input).flat_map do |page|
        page.workload_identity_templates || ::Array(WorkloadIdentityTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workload_identity_templates_each_item, ListWorkloadIdentityTemplatesRequest, ::Iterator(WorkloadIdentityTemplateSummary))

    def list_workload_identity_template_tags_pages(input : ListWorkloadIdentityTemplateTagsRequest) : ::Iterator(ListWorkloadIdentityTemplateTagsResponse)
      Paginators::ListWorkloadIdentityTemplateTags.new(self, input)
    end

    define_kwargs_overload(:list_workload_identity_template_tags_pages, ListWorkloadIdentityTemplateTagsRequest, ::Iterator(ListWorkloadIdentityTemplateTagsResponse))

    def list_workload_identity_template_tags_each_item(input : ListWorkloadIdentityTemplateTagsRequest) : ::Iterator(Tag)
      list_workload_identity_template_tags_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workload_identity_template_tags_each_item, ListWorkloadIdentityTemplateTagsRequest, ::Iterator(Tag))

    def simulate_custom_policy_pages(input : SimulateCustomPolicyRequest) : ::Iterator(SimulatePolicyResponse)
      Paginators::SimulateCustomPolicy.new(self, input)
    end

    define_kwargs_overload(:simulate_custom_policy_pages, SimulateCustomPolicyRequest, ::Iterator(SimulatePolicyResponse))

    def simulate_custom_policy_each_item(input : SimulateCustomPolicyRequest) : ::Iterator(EvaluationResult)
      simulate_custom_policy_pages(input).flat_map do |page|
        page.evaluation_results || ::Array(EvaluationResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:simulate_custom_policy_each_item, SimulateCustomPolicyRequest, ::Iterator(EvaluationResult))

    def simulate_principal_policy_pages(input : SimulatePrincipalPolicyRequest) : ::Iterator(SimulatePolicyResponse)
      Paginators::SimulatePrincipalPolicy.new(self, input)
    end

    define_kwargs_overload(:simulate_principal_policy_pages, SimulatePrincipalPolicyRequest, ::Iterator(SimulatePolicyResponse))

    def simulate_principal_policy_each_item(input : SimulatePrincipalPolicyRequest) : ::Iterator(EvaluationResult)
      simulate_principal_policy_pages(input).flat_map do |page|
        page.evaluation_results || ::Array(EvaluationResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:simulate_principal_policy_each_item, SimulatePrincipalPolicyRequest, ::Iterator(EvaluationResult))

    def wait_until_instance_profile_exists(input : GetInstanceProfileRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetInstanceProfileResponse
      AWS::Waiters.poll(
        waiter_name: "InstanceProfileExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetInstanceProfileResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_instance_profile(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && (__succeeded)
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && (__error_code == "NoSuchEntityException" || __error_code == "NoSuchEntity")))
          __matched_state = "retry"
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
      end.as(GetInstanceProfileResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_instance_profile_exists, GetInstanceProfileRequest, GetInstanceProfileResponse)

    def wait_until_policy_exists(input : GetPolicyRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetPolicyResponse
      AWS::Waiters.poll(
        waiter_name: "PolicyExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetPolicyResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_policy(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && (__succeeded)
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && (__error_code == "NoSuchEntity" || __error_code == "NoSuchEntityException")))
          __matched_state = "retry"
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
      end.as(GetPolicyResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_policy_exists, GetPolicyRequest, GetPolicyResponse)

    def wait_until_role_exists(input : GetRoleRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetRoleResponse
      AWS::Waiters.poll(
        waiter_name: "RoleExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetRoleResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_role(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && (__succeeded)
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && (__error_code == "NoSuchEntity" || __error_code == "NoSuchEntityException")))
          __matched_state = "retry"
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
      end.as(GetRoleResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_role_exists, GetRoleRequest, GetRoleResponse)

    def wait_until_user_exists(input : GetUserRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetUserResponse
      AWS::Waiters.poll(
        waiter_name: "UserExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetUserResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_user(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && (__succeeded)
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && (__error_code == "NoSuchEntity" || __error_code == "NoSuchEntityException")))
          __matched_state = "retry"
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
      end.as(GetUserResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_user_exists, GetUserRequest, GetUserResponse)
    OPERATIONS = {
      {name: :accept_delegation_request, input: AcceptDelegationRequestRequest, output: Nil, kind: :request},
      {name: :acquire_role, input: AcquireRoleRequest, output: AcquireRoleResponse, kind: :request},
      {name: :add_client_id_to_open_id_connect_provider, input: AddClientIDToOpenIDConnectProviderRequest, output: Nil, kind: :request},
      {name: :add_role_to_instance_profile, input: AddRoleToInstanceProfileRequest, output: Nil, kind: :request},
      {name: :add_user_to_group, input: AddUserToGroupRequest, output: Nil, kind: :request},
      {name: :associate_delegation_request, input: AssociateDelegationRequestRequest, output: Nil, kind: :request},
      {name: :attach_group_policy, input: AttachGroupPolicyRequest, output: Nil, kind: :request},
      {name: :attach_role_policy, input: AttachRolePolicyRequest, output: Nil, kind: :request},
      {name: :attach_user_policy, input: AttachUserPolicyRequest, output: Nil, kind: :request},
      {name: :change_password, input: ChangePasswordRequest, output: Nil, kind: :request},
      {name: :create_access_key, input: CreateAccessKeyRequest, output: CreateAccessKeyResponse, kind: :request},
      {name: :create_account_alias, input: CreateAccountAliasRequest, output: Nil, kind: :request},
      {name: :create_delegation_request, input: CreateDelegationRequestRequest, output: CreateDelegationRequestResponse, kind: :request},
      {name: :create_group, input: CreateGroupRequest, output: CreateGroupResponse, kind: :request},
      {name: :create_instance_profile, input: CreateInstanceProfileRequest, output: CreateInstanceProfileResponse, kind: :request},
      {name: :create_login_profile, input: CreateLoginProfileRequest, output: CreateLoginProfileResponse, kind: :request},
      {name: :create_open_id_connect_provider, input: CreateOpenIDConnectProviderRequest, output: CreateOpenIDConnectProviderResponse, kind: :request},
      {name: :create_policy, input: CreatePolicyRequest, output: CreatePolicyResponse, kind: :request},
      {name: :create_policy_version, input: CreatePolicyVersionRequest, output: CreatePolicyVersionResponse, kind: :request},
      {name: :create_role, input: CreateRoleRequest, output: CreateRoleResponse, kind: :request},
      {name: :create_saml_provider, input: CreateSAMLProviderRequest, output: CreateSAMLProviderResponse, kind: :request},
      {name: :create_service_linked_role, input: CreateServiceLinkedRoleRequest, output: CreateServiceLinkedRoleResponse, kind: :request},
      {name: :create_service_specific_credential, input: CreateServiceSpecificCredentialRequest, output: CreateServiceSpecificCredentialResponse, kind: :request},
      {name: :create_user, input: CreateUserRequest, output: CreateUserResponse, kind: :request},
      {name: :create_virtual_mfa_device, input: CreateVirtualMFADeviceRequest, output: CreateVirtualMFADeviceResponse, kind: :request},
      {name: :create_workload_identity_provider, input: CreateWorkloadIdentityProviderRequest, output: CreateWorkloadIdentityProviderResponse, kind: :request},
      {name: :create_workload_identity_provider_outbound_signer, input: CreateWorkloadIdentityProviderOutboundSignerRequest, output: CreateWorkloadIdentityProviderOutboundSignerResponse, kind: :request},
      {name: :create_workload_identity_template, input: CreateWorkloadIdentityTemplateRequest, output: CreateWorkloadIdentityTemplateResponse, kind: :request},
      {name: :deactivate_mfa_device, input: DeactivateMFADeviceRequest, output: Nil, kind: :request},
      {name: :delete_access_key, input: DeleteAccessKeyRequest, output: Nil, kind: :request},
      {name: :delete_account_alias, input: DeleteAccountAliasRequest, output: Nil, kind: :request},
      {name: :delete_account_password_policy, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :delete_group, input: DeleteGroupRequest, output: Nil, kind: :request},
      {name: :delete_group_policy, input: DeleteGroupPolicyRequest, output: Nil, kind: :request},
      {name: :delete_instance_profile, input: DeleteInstanceProfileRequest, output: Nil, kind: :request},
      {name: :delete_login_profile, input: DeleteLoginProfileRequest, output: Nil, kind: :request},
      {name: :delete_open_id_connect_provider, input: DeleteOpenIDConnectProviderRequest, output: Nil, kind: :request},
      {name: :delete_policy, input: DeletePolicyRequest, output: Nil, kind: :request},
      {name: :delete_policy_version, input: DeletePolicyVersionRequest, output: Nil, kind: :request},
      {name: :delete_role, input: DeleteRoleRequest, output: Nil, kind: :request},
      {name: :delete_role_permissions_boundary, input: DeleteRolePermissionsBoundaryRequest, output: Nil, kind: :request},
      {name: :delete_role_policy, input: DeleteRolePolicyRequest, output: Nil, kind: :request},
      {name: :delete_saml_provider, input: DeleteSAMLProviderRequest, output: Nil, kind: :request},
      {name: :delete_server_certificate, input: DeleteServerCertificateRequest, output: Nil, kind: :request},
      {name: :delete_service_linked_role, input: DeleteServiceLinkedRoleRequest, output: DeleteServiceLinkedRoleResponse, kind: :request},
      {name: :delete_service_specific_credential, input: DeleteServiceSpecificCredentialRequest, output: Nil, kind: :request},
      {name: :delete_signing_certificate, input: DeleteSigningCertificateRequest, output: Nil, kind: :request},
      {name: :delete_ssh_public_key, input: DeleteSSHPublicKeyRequest, output: Nil, kind: :request},
      {name: :delete_user, input: DeleteUserRequest, output: Nil, kind: :request},
      {name: :delete_user_permissions_boundary, input: DeleteUserPermissionsBoundaryRequest, output: Nil, kind: :request},
      {name: :delete_user_policy, input: DeleteUserPolicyRequest, output: Nil, kind: :request},
      {name: :delete_virtual_mfa_device, input: DeleteVirtualMFADeviceRequest, output: Nil, kind: :request},
      {name: :delete_workload_identity_provider, input: DeleteWorkloadIdentityProviderRequest, output: DeleteWorkloadIdentityProviderResponse, kind: :request},
      {name: :delete_workload_identity_provider_outbound_signer, input: DeleteWorkloadIdentityProviderOutboundSignerRequest, output: DeleteWorkloadIdentityProviderOutboundSignerResponse, kind: :request},
      {name: :delete_workload_identity_provider_resource_policy, input: DeleteWorkloadIdentityProviderResourcePolicyRequest, output: DeleteWorkloadIdentityProviderResourcePolicyResponse, kind: :request},
      {name: :delete_workload_identity_template, input: DeleteWorkloadIdentityTemplateRequest, output: DeleteWorkloadIdentityTemplateResponse, kind: :request},
      {name: :delete_workload_identity_template_attestation_policy, input: DeleteWorkloadIdentityTemplateAttestationPolicyRequest, output: DeleteWorkloadIdentityTemplateAttestationPolicyResponse, kind: :request},
      {name: :detach_group_policy, input: DetachGroupPolicyRequest, output: Nil, kind: :request},
      {name: :detach_role_policy, input: DetachRolePolicyRequest, output: Nil, kind: :request},
      {name: :detach_user_policy, input: DetachUserPolicyRequest, output: Nil, kind: :request},
      {name: :disable_organization_level_resources, input: DisableOrganizationLevelResourcesRequest, output: DisableOrganizationLevelResourcesResponse, kind: :request},
      {name: :disable_organizations_root_credentials_management, input: DisableOrganizationsRootCredentialsManagementRequest, output: DisableOrganizationsRootCredentialsManagementResponse, kind: :request},
      {name: :disable_organizations_root_sessions, input: DisableOrganizationsRootSessionsRequest, output: DisableOrganizationsRootSessionsResponse, kind: :request},
      {name: :disable_outbound_web_identity_federation, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :disable_workload_identity_provider_outbound_signer, input: DisableWorkloadIdentityProviderOutboundSignerRequest, output: DisableWorkloadIdentityProviderOutboundSignerResponse, kind: :request},
      {name: :enable_mfa_device, input: EnableMFADeviceRequest, output: Nil, kind: :request},
      {name: :enable_organization_level_resources, input: EnableOrganizationLevelResourcesRequest, output: EnableOrganizationLevelResourcesResponse, kind: :request},
      {name: :enable_organizations_root_credentials_management, input: EnableOrganizationsRootCredentialsManagementRequest, output: EnableOrganizationsRootCredentialsManagementResponse, kind: :request},
      {name: :enable_organizations_root_sessions, input: EnableOrganizationsRootSessionsRequest, output: EnableOrganizationsRootSessionsResponse, kind: :request},
      {name: :enable_outbound_web_identity_federation, input: ::Nil, output: EnableOutboundWebIdentityFederationResponse, kind: :unit_input},
      {name: :enable_workload_identity_provider_outbound_signer, input: EnableWorkloadIdentityProviderOutboundSignerRequest, output: EnableWorkloadIdentityProviderOutboundSignerResponse, kind: :request},
      {name: :generate_credential_report, input: ::Nil, output: GenerateCredentialReportResponse, kind: :unit_input},
      {name: :generate_organizations_access_report, input: GenerateOrganizationsAccessReportRequest, output: GenerateOrganizationsAccessReportResponse, kind: :request},
      {name: :generate_service_last_accessed_details, input: GenerateServiceLastAccessedDetailsRequest, output: GenerateServiceLastAccessedDetailsResponse, kind: :request},
      {name: :get_access_key_last_used, input: GetAccessKeyLastUsedRequest, output: GetAccessKeyLastUsedResponse, kind: :request},
      {name: :get_account_authorization_details, input: GetAccountAuthorizationDetailsRequest, output: GetAccountAuthorizationDetailsResponse, kind: :request},
      {name: :get_account_password_policy, input: ::Nil, output: GetAccountPasswordPolicyResponse, kind: :unit_input},
      {name: :get_account_properties, input: GetAccountPropertiesRequest, output: GetAccountPropertiesResponse, kind: :request},
      {name: :get_account_summary, input: ::Nil, output: GetAccountSummaryResponse, kind: :unit_input},
      {name: :get_context_keys_for_custom_policy, input: GetContextKeysForCustomPolicyRequest, output: GetContextKeysForPolicyResponse, kind: :request},
      {name: :get_context_keys_for_principal_policy, input: GetContextKeysForPrincipalPolicyRequest, output: GetContextKeysForPolicyResponse, kind: :request},
      {name: :get_credential_report, input: ::Nil, output: GetCredentialReportResponse, kind: :unit_input},
      {name: :get_delegation_request, input: GetDelegationRequestRequest, output: GetDelegationRequestResponse, kind: :request},
      {name: :get_group, input: GetGroupRequest, output: GetGroupResponse, kind: :request},
      {name: :get_group_policy, input: GetGroupPolicyRequest, output: GetGroupPolicyResponse, kind: :request},
      {name: :get_human_readable_summary, input: GetHumanReadableSummaryRequest, output: GetHumanReadableSummaryResponse, kind: :request},
      {name: :get_instance_profile, input: GetInstanceProfileRequest, output: GetInstanceProfileResponse, kind: :request},
      {name: :get_login_profile, input: GetLoginProfileRequest, output: GetLoginProfileResponse, kind: :request},
      {name: :get_mfa_device, input: GetMFADeviceRequest, output: GetMFADeviceResponse, kind: :request},
      {name: :get_open_id_connect_provider, input: GetOpenIDConnectProviderRequest, output: GetOpenIDConnectProviderResponse, kind: :request},
      {name: :get_organizations_access_report, input: GetOrganizationsAccessReportRequest, output: GetOrganizationsAccessReportResponse, kind: :request},
      {name: :get_outbound_web_identity_federation_info, input: ::Nil, output: GetOutboundWebIdentityFederationInfoResponse, kind: :unit_input},
      {name: :get_policy, input: GetPolicyRequest, output: GetPolicyResponse, kind: :request},
      {name: :get_policy_version, input: GetPolicyVersionRequest, output: GetPolicyVersionResponse, kind: :request},
      {name: :get_role, input: GetRoleRequest, output: GetRoleResponse, kind: :request},
      {name: :get_role_policy, input: GetRolePolicyRequest, output: GetRolePolicyResponse, kind: :request},
      {name: :get_role_template_version, input: GetRoleTemplateVersionRequest, output: GetRoleTemplateVersionResponse, kind: :request},
      {name: :get_saml_provider, input: GetSAMLProviderRequest, output: GetSAMLProviderResponse, kind: :request},
      {name: :get_server_certificate, input: GetServerCertificateRequest, output: GetServerCertificateResponse, kind: :request},
      {name: :get_service_last_accessed_details, input: GetServiceLastAccessedDetailsRequest, output: GetServiceLastAccessedDetailsResponse, kind: :request},
      {name: :get_service_last_accessed_details_with_entities, input: GetServiceLastAccessedDetailsWithEntitiesRequest, output: GetServiceLastAccessedDetailsWithEntitiesResponse, kind: :request},
      {name: :get_service_linked_role_deletion_status, input: GetServiceLinkedRoleDeletionStatusRequest, output: GetServiceLinkedRoleDeletionStatusResponse, kind: :request},
      {name: :get_ssh_public_key, input: GetSSHPublicKeyRequest, output: GetSSHPublicKeyResponse, kind: :request},
      {name: :get_user, input: GetUserRequest, output: GetUserResponse, kind: :request},
      {name: :get_user_policy, input: GetUserPolicyRequest, output: GetUserPolicyResponse, kind: :request},
      {name: :get_workload_identity_provider, input: GetWorkloadIdentityProviderRequest, output: GetWorkloadIdentityProviderResponse, kind: :request},
      {name: :get_workload_identity_provider_deletion_status, input: GetWorkloadIdentityProviderDeletionStatusRequest, output: GetWorkloadIdentityProviderDeletionStatusResponse, kind: :request},
      {name: :get_workload_identity_provider_resource_policy, input: GetWorkloadIdentityProviderResourcePolicyRequest, output: GetWorkloadIdentityProviderResourcePolicyResponse, kind: :request},
      {name: :get_workload_identity_template, input: GetWorkloadIdentityTemplateRequest, output: GetWorkloadIdentityTemplateResponse, kind: :request},
      {name: :get_workload_identity_template_attestation_policy, input: GetWorkloadIdentityTemplateAttestationPolicyRequest, output: GetWorkloadIdentityTemplateAttestationPolicyResponse, kind: :request},
      {name: :list_access_keys, input: ListAccessKeysRequest, output: ListAccessKeysResponse, kind: :request},
      {name: :list_account_aliases, input: ListAccountAliasesRequest, output: ListAccountAliasesResponse, kind: :request},
      {name: :list_attached_group_policies, input: ListAttachedGroupPoliciesRequest, output: ListAttachedGroupPoliciesResponse, kind: :request},
      {name: :list_attached_role_policies, input: ListAttachedRolePoliciesRequest, output: ListAttachedRolePoliciesResponse, kind: :request},
      {name: :list_attached_user_policies, input: ListAttachedUserPoliciesRequest, output: ListAttachedUserPoliciesResponse, kind: :request},
      {name: :list_delegation_requests, input: ListDelegationRequestsRequest, output: ListDelegationRequestsResponse, kind: :request},
      {name: :list_entities_for_policy, input: ListEntitiesForPolicyRequest, output: ListEntitiesForPolicyResponse, kind: :request},
      {name: :list_group_policies, input: ListGroupPoliciesRequest, output: ListGroupPoliciesResponse, kind: :request},
      {name: :list_groups, input: ListGroupsRequest, output: ListGroupsResponse, kind: :request},
      {name: :list_groups_for_user, input: ListGroupsForUserRequest, output: ListGroupsForUserResponse, kind: :request},
      {name: :list_instance_profiles, input: ListInstanceProfilesRequest, output: ListInstanceProfilesResponse, kind: :request},
      {name: :list_instance_profiles_for_role, input: ListInstanceProfilesForRoleRequest, output: ListInstanceProfilesForRoleResponse, kind: :request},
      {name: :list_instance_profile_tags, input: ListInstanceProfileTagsRequest, output: ListInstanceProfileTagsResponse, kind: :request},
      {name: :list_mfa_devices, input: ListMFADevicesRequest, output: ListMFADevicesResponse, kind: :request},
      {name: :list_mfa_device_tags, input: ListMFADeviceTagsRequest, output: ListMFADeviceTagsResponse, kind: :request},
      {name: :list_open_id_connect_providers, input: ListOpenIDConnectProvidersRequest, output: ListOpenIDConnectProvidersResponse, kind: :request},
      {name: :list_open_id_connect_provider_tags, input: ListOpenIDConnectProviderTagsRequest, output: ListOpenIDConnectProviderTagsResponse, kind: :request},
      {name: :list_organizations_features, input: ListOrganizationsFeaturesRequest, output: ListOrganizationsFeaturesResponse, kind: :request},
      {name: :list_policies, input: ListPoliciesRequest, output: ListPoliciesResponse, kind: :request},
      {name: :list_policies_granting_service_access, input: ListPoliciesGrantingServiceAccessRequest, output: ListPoliciesGrantingServiceAccessResponse, kind: :request},
      {name: :list_policy_tags, input: ListPolicyTagsRequest, output: ListPolicyTagsResponse, kind: :request},
      {name: :list_policy_versions, input: ListPolicyVersionsRequest, output: ListPolicyVersionsResponse, kind: :request},
      {name: :list_role_policies, input: ListRolePoliciesRequest, output: ListRolePoliciesResponse, kind: :request},
      {name: :list_roles, input: ListRolesRequest, output: ListRolesResponse, kind: :request},
      {name: :list_role_tags, input: ListRoleTagsRequest, output: ListRoleTagsResponse, kind: :request},
      {name: :list_saml_providers, input: ListSAMLProvidersRequest, output: ListSAMLProvidersResponse, kind: :request},
      {name: :list_saml_provider_tags, input: ListSAMLProviderTagsRequest, output: ListSAMLProviderTagsResponse, kind: :request},
      {name: :list_server_certificates, input: ListServerCertificatesRequest, output: ListServerCertificatesResponse, kind: :request},
      {name: :list_server_certificate_tags, input: ListServerCertificateTagsRequest, output: ListServerCertificateTagsResponse, kind: :request},
      {name: :list_service_specific_credentials, input: ListServiceSpecificCredentialsRequest, output: ListServiceSpecificCredentialsResponse, kind: :request},
      {name: :list_signing_certificates, input: ListSigningCertificatesRequest, output: ListSigningCertificatesResponse, kind: :request},
      {name: :list_ssh_public_keys, input: ListSSHPublicKeysRequest, output: ListSSHPublicKeysResponse, kind: :request},
      {name: :list_user_policies, input: ListUserPoliciesRequest, output: ListUserPoliciesResponse, kind: :request},
      {name: :list_users, input: ListUsersRequest, output: ListUsersResponse, kind: :request},
      {name: :list_user_tags, input: ListUserTagsRequest, output: ListUserTagsResponse, kind: :request},
      {name: :list_virtual_mfa_devices, input: ListVirtualMFADevicesRequest, output: ListVirtualMFADevicesResponse, kind: :request},
      {name: :list_workload_identity_provider_outbound_signers, input: ListWorkloadIdentityProviderOutboundSignersRequest, output: ListWorkloadIdentityProviderOutboundSignersResponse, kind: :request},
      {name: :list_workload_identity_providers, input: ListWorkloadIdentityProvidersRequest, output: ListWorkloadIdentityProvidersResponse, kind: :request},
      {name: :list_workload_identity_provider_tags, input: ListWorkloadIdentityProviderTagsRequest, output: ListWorkloadIdentityProviderTagsResponse, kind: :request},
      {name: :list_workload_identity_templates, input: ListWorkloadIdentityTemplatesRequest, output: ListWorkloadIdentityTemplatesResponse, kind: :request},
      {name: :list_workload_identity_template_tags, input: ListWorkloadIdentityTemplateTagsRequest, output: ListWorkloadIdentityTemplateTagsResponse, kind: :request},
      {name: :put_account_properties, input: PutAccountPropertiesRequest, output: PutAccountPropertiesResponse, kind: :request},
      {name: :put_group_policy, input: PutGroupPolicyRequest, output: Nil, kind: :request},
      {name: :put_role_permissions_boundary, input: PutRolePermissionsBoundaryRequest, output: Nil, kind: :request},
      {name: :put_role_policy, input: PutRolePolicyRequest, output: Nil, kind: :request},
      {name: :put_user_permissions_boundary, input: PutUserPermissionsBoundaryRequest, output: Nil, kind: :request},
      {name: :put_user_policy, input: PutUserPolicyRequest, output: Nil, kind: :request},
      {name: :put_workload_identity_provider_resource_policy, input: PutWorkloadIdentityProviderResourcePolicyRequest, output: PutWorkloadIdentityProviderResourcePolicyResponse, kind: :request},
      {name: :put_workload_identity_template_attestation_policy, input: PutWorkloadIdentityTemplateAttestationPolicyRequest, output: PutWorkloadIdentityTemplateAttestationPolicyResponse, kind: :request},
      {name: :reject_delegation_request, input: RejectDelegationRequestRequest, output: Nil, kind: :request},
      {name: :remove_client_id_from_open_id_connect_provider, input: RemoveClientIDFromOpenIDConnectProviderRequest, output: Nil, kind: :request},
      {name: :remove_role_from_instance_profile, input: RemoveRoleFromInstanceProfileRequest, output: Nil, kind: :request},
      {name: :remove_user_from_group, input: RemoveUserFromGroupRequest, output: Nil, kind: :request},
      {name: :reset_service_specific_credential, input: ResetServiceSpecificCredentialRequest, output: ResetServiceSpecificCredentialResponse, kind: :request},
      {name: :resync_mfa_device, input: ResyncMFADeviceRequest, output: Nil, kind: :request},
      {name: :send_delegation_token, input: SendDelegationTokenRequest, output: Nil, kind: :request},
      {name: :set_default_policy_version, input: SetDefaultPolicyVersionRequest, output: Nil, kind: :request},
      {name: :set_security_token_service_preferences, input: SetSecurityTokenServicePreferencesRequest, output: Nil, kind: :request},
      {name: :simulate_custom_policy, input: SimulateCustomPolicyRequest, output: SimulatePolicyResponse, kind: :request},
      {name: :simulate_principal_policy, input: SimulatePrincipalPolicyRequest, output: SimulatePolicyResponse, kind: :request},
      {name: :tag_instance_profile, input: TagInstanceProfileRequest, output: Nil, kind: :request},
      {name: :tag_mfa_device, input: TagMFADeviceRequest, output: Nil, kind: :request},
      {name: :tag_open_id_connect_provider, input: TagOpenIDConnectProviderRequest, output: Nil, kind: :request},
      {name: :tag_policy, input: TagPolicyRequest, output: Nil, kind: :request},
      {name: :tag_role, input: TagRoleRequest, output: Nil, kind: :request},
      {name: :tag_saml_provider, input: TagSAMLProviderRequest, output: Nil, kind: :request},
      {name: :tag_server_certificate, input: TagServerCertificateRequest, output: Nil, kind: :request},
      {name: :tag_user, input: TagUserRequest, output: Nil, kind: :request},
      {name: :tag_workload_identity_provider, input: TagWorkloadIdentityProviderRequest, output: Nil, kind: :request},
      {name: :tag_workload_identity_template, input: TagWorkloadIdentityTemplateRequest, output: Nil, kind: :request},
      {name: :untag_instance_profile, input: UntagInstanceProfileRequest, output: Nil, kind: :request},
      {name: :untag_mfa_device, input: UntagMFADeviceRequest, output: Nil, kind: :request},
      {name: :untag_open_id_connect_provider, input: UntagOpenIDConnectProviderRequest, output: Nil, kind: :request},
      {name: :untag_policy, input: UntagPolicyRequest, output: Nil, kind: :request},
      {name: :untag_role, input: UntagRoleRequest, output: Nil, kind: :request},
      {name: :untag_saml_provider, input: UntagSAMLProviderRequest, output: Nil, kind: :request},
      {name: :untag_server_certificate, input: UntagServerCertificateRequest, output: Nil, kind: :request},
      {name: :untag_user, input: UntagUserRequest, output: Nil, kind: :request},
      {name: :untag_workload_identity_provider, input: UntagWorkloadIdentityProviderRequest, output: Nil, kind: :request},
      {name: :untag_workload_identity_template, input: UntagWorkloadIdentityTemplateRequest, output: Nil, kind: :request},
      {name: :update_access_key, input: UpdateAccessKeyRequest, output: Nil, kind: :request},
      {name: :update_account_password_policy, input: UpdateAccountPasswordPolicyRequest, output: Nil, kind: :request},
      {name: :update_assume_role_policy, input: UpdateAssumeRolePolicyRequest, output: Nil, kind: :request},
      {name: :update_delegation_request, input: UpdateDelegationRequestRequest, output: Nil, kind: :request},
      {name: :update_group, input: UpdateGroupRequest, output: Nil, kind: :request},
      {name: :update_login_profile, input: UpdateLoginProfileRequest, output: Nil, kind: :request},
      {name: :update_open_id_connect_provider, input: UpdateOpenIDConnectProviderRequest, output: Nil, kind: :request},
      {name: :update_open_id_connect_provider_thumbprint, input: UpdateOpenIDConnectProviderThumbprintRequest, output: Nil, kind: :request},
      {name: :update_role, input: UpdateRoleRequest, output: UpdateRoleResponse, kind: :request},
      {name: :update_role_description, input: UpdateRoleDescriptionRequest, output: UpdateRoleDescriptionResponse, kind: :request},
      {name: :update_saml_provider, input: UpdateSAMLProviderRequest, output: UpdateSAMLProviderResponse, kind: :request},
      {name: :update_server_certificate, input: UpdateServerCertificateRequest, output: Nil, kind: :request},
      {name: :update_service_specific_credential, input: UpdateServiceSpecificCredentialRequest, output: Nil, kind: :request},
      {name: :update_signing_certificate, input: UpdateSigningCertificateRequest, output: Nil, kind: :request},
      {name: :update_ssh_public_key, input: UpdateSSHPublicKeyRequest, output: Nil, kind: :request},
      {name: :update_user, input: UpdateUserRequest, output: Nil, kind: :request},
      {name: :update_workload_identity_provider_outbound_signer, input: UpdateWorkloadIdentityProviderOutboundSignerRequest, output: UpdateWorkloadIdentityProviderOutboundSignerResponse, kind: :request},
      {name: :upload_server_certificate, input: UploadServerCertificateRequest, output: UploadServerCertificateResponse, kind: :request},
      {name: :upload_signing_certificate, input: UploadSigningCertificateRequest, output: UploadSigningCertificateResponse, kind: :request},
      {name: :upload_ssh_public_key, input: UploadSSHPublicKeyRequest, output: UploadSSHPublicKeyResponse, kind: :request},
    }
  end
end
