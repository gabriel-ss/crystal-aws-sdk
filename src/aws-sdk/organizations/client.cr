require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Organizations
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSOrganizationsV20161128", "organizations", "1.1", config, sdk_id: "Organizations")
    end

    # Accepts a handshake by sending an `ACCEPTED` response to the sender.
    # You can view accepted handshakes in API responses for 30 days before
    # they are deleted.
    #
    # **Only the management account can accept the following handshakes**:
    #
    # - Enable all features final confirmation (`APPROVE_ALL_FEATURES`)
    # - Billing transfer (`TRANSFER_RESPONSIBILITY`)
    #
    # For more information, see [Enabling all
    # features](https://docs.aws.amazon.com/organizations/latest/userguide/manage-begin-all-features-standard-migration.html#manage-approve-all-features-invite)
    # and [Responding to a billing transfer
    # invitation](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_transfer_billing-respond-invitation.html)
    # in the *Organizations User Guide*.
    #
    # **Only a member account can accept the following handshakes**:
    #
    # - Invitation to join (`INVITE`)
    # - Approve all features request (`ENABLE_ALL_FEATURES`)
    #
    # For more information, see [Responding to
    # invitations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_accept-decline-invite.html)
    # and [Enabling all
    # features](https://docs.aws.amazon.com/organizations/latest/userguide/manage-begin-all-features-standard-migration.html#manage-approve-all-features-invite)
    # in the *Organizations User Guide*.
    #
    # Some invitation handshakes require a one-time passcode to join an
    # organization. For these invitations, the handshake's `Resources`
    # includes a `VERIFICATION_METHOD` entry with the value
    # `ONE_TIME_PASSCODE`, and we send a one-time passcode to the primary
    # email address of the invited account. To accept the invitation,
    # specify the passcode in the `OneTimePasscode` parameter. A passcode is
    # valid for 15 minutes. To get a new passcode, call
    # ResendOneTimePasscode.
    #
    # When a handshake is accepted, Organizations logs membership events in
    # CloudTrail, available only in the management account's event history.
    # If the account was standalone and joined a new organization, an
    # `AccountJoinedOrganization` event is logged with
    # `joinedMethod:INVITED` and `joinedTime` fields. If the account
    # departed one organization and joined another, both an
    # `AccountDepartedOrganization` event with `departureMethod:LEFT` and
    # `departureTime` and an `AccountJoinedOrganization` event with
    # `joinedMethod:INVITED` and `joinedTime` are logged in their respective
    # management accounts.
    #
    # When a billing transfer (`TRANSFER_RESPONSIBILITY`) handshake is
    # accepted, Organizations publishes a `ResponsibilityTransferAccepted`
    # service event to CloudTrail. Each affected account receives this
    # event, including upstream participants such as distributors in a
    # chained transfer. For an example log entry, see [Example log entries:
    # AcceptResponsibilityTransfer](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_cloudtrail-integration.html#Log-entries-accept-responsibility-transfer)
    # in the *Organizations User Guide*.
    json_operation accept_handshake, "AcceptHandshake", ::AWS::Organizations::AcceptHandshakeRequest, ::AWS::Organizations::AcceptHandshakeResponse,
      errors: [AccessDeniedException, AccessDeniedForDependencyException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, HandshakeAlreadyInStateException, HandshakeConstraintViolationException, HandshakeNotFoundException, InvalidHandshakeTransitionException, InvalidInputException, MasterCannotLeaveOrganizationException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Attaches a policy to a root, an organizational unit (OU), or an
    # individual account. How the policy affects accounts depends on the
    # type of policy. Refer to the *Organizations User Guide* for
    # information about each policy type:
    #
    # - [SERVICE_CONTROL_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scp.html)
    # - [RESOURCE_CONTROL_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_rcps.html)
    # - [DECLARATIVE_POLICY_EC2](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_declarative.html)
    # - [BACKUP_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_backup.html)
    # - [TAG_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_tag-policies.html)
    # - [CHATBOT_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_chatbot.html)
    # - [AISERVICES_OPT_OUT_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_ai-opt-out.html)
    # - [SECURITYHUB_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_security_hub.html)
    # - [UPGRADE_ROLLOUT_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_upgrade_rollout.html)
    # - [INSPECTOR_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inspector.html)
    # - [BEDROCK_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_bedrock.html)
    # - [S3_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_s3.html)
    # - [NETWORK_SECURITY_DIRECTOR_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_network_security_director.html)
    # - [GUARDDUTY_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_guardduty.html)
    # - [SECURITYHUB_CSPM_POLICY](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_security_hub_cspm.html)
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation attach_policy, "AttachPolicy", ::AWS::Organizations::AttachPolicyRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, DuplicatePolicyAttachmentException, InvalidInputException, PolicyChangesInProgressException, PolicyNotFoundException, PolicyTypeNotEnabledException, ServiceException, TargetNotFoundException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Cancels a Handshake.
    #
    # Only the account that sent a handshake can call this operation. The
    # recipient of the handshake can't cancel it, but can use
    # DeclineHandshake to decline. After a handshake is canceled, the
    # recipient can no longer respond to the handshake.
    #
    # You can view canceled handshakes in API responses for 30 days before
    # they are deleted.
    json_operation cancel_handshake, "CancelHandshake", ::AWS::Organizations::CancelHandshakeRequest, ::AWS::Organizations::CancelHandshakeResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, HandshakeAlreadyInStateException, HandshakeNotFoundException, InvalidHandshakeTransitionException, InvalidInputException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Closes an Amazon Web Services member account within an organization.
    # You can close an account when [all features are
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html).
    # You can't close the management account with this API. This is an
    # asynchronous request that Amazon Web Services performs in the
    # background. Because `CloseAccount` operates asynchronously, it can
    # return a successful completion message even though account closure
    # might still be in progress. You need to wait a few minutes before the
    # account is fully closed. To check the status of the request, do one of
    # the following:
    #
    # - Use the `AccountId` that you sent in the `CloseAccount` request to
    #   provide as a parameter to the DescribeAccount operation. While the
    #   close account request is in progress, Account status will indicate
    #   PENDING_CLOSURE. When the close account request completes, the
    #   status will change to SUSPENDED.
    # - Check the CloudTrail log for the `CloseAccountResult` event that
    #   gets published after the account closes successfully. For
    #   information on using CloudTrail with Organizations, see [Logging and
    #   monitoring in
    #   Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_security_incident-response.html#orgs_cloudtrail-integration)
    #   in the *Organizations User Guide*.
    #
    # **Note:**
    #
    # - Resources remaining within the account after closing will be
    #   automatically deleted after 90 days. During this 90-day period, the
    #   resources won't be available unless you contact Amazon Web Services
    #   Support to reopen the account. After 90 days, you can't reopen an
    #   account. You might still receive a [bill after account
    #   closure](https://repost.aws/knowledge-center/closed-account-bill).
    # - Within a rolling 30 day period you can close the higher of either
    #   250 or 20% of the member accounts in your organization, up to a
    #   maximum of 1,000. This quota is not bound by a calendar month, but
    #   starts when you close an account. After you reach this limit, you
    #   can't close additional accounts. For more information, see [Closing
    #   a member account in your
    #   organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_close.html)
    #   and [Quotas for
    #   Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_reference_limits.html)
    #   in the *Organizations User Guide*.
    # - To reinstate a closed account, contact Amazon Web Services Support
    #   within the 90-day grace period while the account is in SUSPENDED
    #   status.
    # - If the Amazon Web Services account you attempt to close is linked to
    #   an Amazon Web Services GovCloud (US) account, the `CloseAccount`
    #   request will close both accounts. To learn important pre-closure
    #   details, see [Closing an Amazon Web Services GovCloud (US)
    #   account](https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/Closing-govcloud-account.html)
    #   in the *Amazon Web Services GovCloud User Guide*.
    #
    # After the permanent termination of the account after the 90-day
    # waiting period, Organizations logs a membership event in CloudTrail.
    # The event is an `AccountDepartedOrganization` event with
    # `departureMethod:CLEANED` and `departureTime`. This event is available
    # only in the management account's event history.
    json_operation close_account, "CloseAccount", ::AWS::Organizations::CloseAccountRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, AccountAlreadyClosedException, AccountNotFoundException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConflictException, ConstraintViolationException, InvalidInputException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Creates an Amazon Web Services account that is automatically a member
    # of the organization whose credentials made the request. This is an
    # asynchronous request that Amazon Web Services performs in the
    # background. Because `CreateAccount` operates asynchronously, it can
    # return a successful completion message even though account
    # initialization might still be in progress. You might need to wait a
    # few minutes before you can successfully access the account. To check
    # the status of the request, do one of the following:
    #
    # - Use the `Id` value of the `CreateAccountStatus` response element
    #   from this operation to provide as a parameter to the
    #   DescribeCreateAccountStatus operation.
    # - Check the CloudTrail log for the `CreateAccountResult` event. For
    #   information on using CloudTrail with Organizations, see [Logging and
    #   monitoring in
    #   Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_security_incident-response.html#orgs_cloudtrail-integration)
    #   in the *Organizations User Guide*.
    #
    # Additionally, the `AccountJoinedOrganization` event is logged in
    # CloudTrail and is available only in the management account's event
    # history. This event includes `joinedMethod:Created` and `joinedTime`
    # fields to provide context on how and when the account joined the
    # organization.
    #
    # The user who calls the API to create an account must have the
    # `organizations:CreateAccount` permission. If you enabled all features
    # in the organization, Organizations creates the required service-linked
    # role named `AWSServiceRoleForOrganizations`. For more information, see
    # [Organizations and service-linked
    # roles](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html#orgs_integrate_services-using_slrs)
    # in the *Organizations User Guide*.
    #
    # If the request includes tags, then the requester must have the
    # `organizations:TagResource` permission.
    #
    # Organizations preconfigures the new member account with a role (named
    # `OrganizationAccountAccessRole` by default) that grants users in the
    # management account administrator permissions in the new member
    # account. Principals in the management account can assume the role.
    # Organizations clones the company name and address information for the
    # new account from the organization's management account.
    #
    # You can only call this operation from the management account.
    #
    # For more information about creating accounts, see [Creating a member
    # account in your
    # organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_create.html)
    # in the *Organizations User Guide*.
    #
    # **Important:**
    #
    # - When you create an account in an organization using the
    #   Organizations console, API, or CLI commands, the information
    #   required for the account to operate as a standalone account, such as
    #   a payment method is *not* automatically collected. If you must
    #   remove an account from your organization later, you can do so only
    #   after you provide the missing information. For more information, see
    #   [Considerations before removing an account from an
    #   organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_account-before-remove.html)
    #   in the *Organizations User Guide*.
    # - If you get an exception that indicates that you exceeded your
    #   account limits for the organization, contact [Amazon Web Services
    #   Support](https://console.aws.amazon.com/support/home#/).
    # - If you get an exception that indicates that the operation failed
    #   because your organization is still initializing, wait one hour and
    #   then try again. If the error persists, contact [Amazon Web Services
    #   Support](https://console.aws.amazon.com/support/home#/).
    # - It isn't recommended to use `CreateAccount` to create multiple
    #   temporary accounts, and using the `CreateAccount` API to close
    #   accounts is subject to a 30-day usage quota. For information on the
    #   requirements and process for closing an account, see [Closing a
    #   member account in your
    #   organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_close.html)
    #   in the *Organizations User Guide*.
    #
    # **Note:**
    #
    # When you create a member account with this operation, you can choose
    # whether to create the account with the **IAM User and Role Access to
    # Billing Information** switch enabled. If you enable it, IAM users and
    # roles that have appropriate permissions can view billing information
    # for the account. If you disable it, only the account root user can
    # access billing information. For information about how to disable this
    # switch for an account, see [Granting access to your billing
    # information and
    # tools](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/control-access-billing.html#grantaccess).
    json_operation create_account, "CreateAccount", ::AWS::Organizations::CreateAccountRequest, ::AWS::Organizations::CreateAccountResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, FinalizingOrganizationException, InvalidInputException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException],
      traits: {response_contains_sensitive: true}

    # This action is available if all of the following are true:
    #
    # - You're authorized to create accounts in the Amazon Web Services
    #   GovCloud (US) Region. For more information on the Amazon Web
    #   Services GovCloud (US) Region, see the [Amazon Web Services GovCloud
    #   User
    #   Guide.](https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/welcome.html)
    # - You already have an account in the Amazon Web Services GovCloud (US)
    #   Region that is paired with a management account of an organization
    #   in the commercial Region.
    # - You call this action from the management account of your
    #   organization in the commercial Region.
    # - You have the `organizations:CreateGovCloudAccount` permission.
    #
    # Organizations automatically creates the required service-linked role
    # named `AWSServiceRoleForOrganizations`. For more information, see
    # [Organizations and service-linked
    # roles](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html#orgs_integrate_services-using_slrs)
    # in the *Organizations User Guide*.
    #
    # Amazon Web Services automatically enables CloudTrail for Amazon Web
    # Services GovCloud (US) accounts, but you should also do the following:
    #
    # - Verify that CloudTrail is enabled to store logs.
    # - Create an Amazon S3 bucket for CloudTrail log storage. For more
    #   information, see [Verifying CloudTrail Is
    #   Enabled](https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/verifying-cloudtrail.html)
    #   in the *Amazon Web Services GovCloud User Guide*.
    #
    # If the request includes tags, then the requester must have the
    # `organizations:TagResource` permission. The tags are attached to the
    # commercial account associated with the GovCloud account, rather than
    # the GovCloud account itself. To add tags to the GovCloud account, call
    # the TagResource operation in the GovCloud Region after the new
    # GovCloud account exists.
    #
    # You call this action from the management account of your organization
    # in the commercial Region to create a standalone Amazon Web Services
    # account in the Amazon Web Services GovCloud (US) Region. After the
    # account is created, the management account of an organization in the
    # Amazon Web Services GovCloud (US) Region can invite it to that
    # organization. For more information on inviting standalone accounts in
    # the Amazon Web Services GovCloud (US) to join an organization, see
    # [Organizations](https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/govcloud-organizations.html)
    # in the *Amazon Web Services GovCloud User Guide*.
    #
    # Calling `CreateGovCloudAccount` is an asynchronous request that Amazon
    # Web Services performs in the background. Because
    # `CreateGovCloudAccount` operates asynchronously, it can return a
    # successful completion message even though account initialization might
    # still be in progress. You might need to wait a few minutes before you
    # can successfully access the account. To check the status of the
    # request, do one of the following:
    #
    # - Use the `Id` response element from this operation to provide as a
    #   parameter to the DescribeCreateAccountStatus operation.
    # - Check the CloudTrail log for the `CreateAccountResult` event. For
    #   information on using CloudTrail with Organizations, see [Logging and
    #   monitoring in
    #   Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_security_incident-response.html)
    #   in the *Organizations User Guide*.
    #
    # Additionally, the `AccountJoinedOrganization` event is logged in
    # CloudTrail and is available only in the management account's event
    # history only for the linked commercial account. This event includes
    # `joinedMethod:Created` and `joinedTime` fields to provide context on
    # how and when the account joined the organization.
    #
    # When you call the `CreateGovCloudAccount` action, you create two
    # accounts: a standalone account in the Amazon Web Services GovCloud
    # (US) Region and an associated account in the commercial Region for
    # billing and support purposes. The account in the commercial Region is
    # automatically a member of the organization whose credentials made the
    # request. Both accounts are associated with the same email address.
    #
    # A role is created in the new account in the commercial Region that
    # allows the management account in the organization in the commercial
    # Region to assume it. An Amazon Web Services GovCloud (US) account is
    # then created and associated with the commercial account that you just
    # created. A role is also created in the new Amazon Web Services
    # GovCloud (US) account that can be assumed by the Amazon Web Services
    # GovCloud (US) account that is associated with the management account
    # of the commercial organization. For more information and to view a
    # diagram that explains how account access works, see
    # [Organizations](https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/govcloud-organizations.html)
    # in the *Amazon Web Services GovCloud User Guide*.
    #
    # For more information about creating accounts, see [Creating a member
    # account in your
    # organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_create.html)
    # in the *Organizations User Guide*.
    #
    # **Important:**
    #
    # - When you create an account in an organization using the
    #   Organizations console, API, or CLI commands, the information
    #   required for the account to operate as a standalone account is *not*
    #   automatically collected. This includes a payment method and signing
    #   the end user license agreement (EULA). If you must remove an account
    #   from your organization later, you can do so only after you provide
    #   the missing information. For more information, see [Considerations
    #   before removing an account from an
    #   organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_account-before-remove.html)
    #   in the *Organizations User Guide*.
    # - If you get an exception that indicates that you exceeded your
    #   account limits for the organization, contact [Amazon Web Services
    #   Support](https://console.aws.amazon.com/support/home#/).
    # - If you get an exception that indicates that the operation failed
    #   because your organization is still initializing, wait one hour and
    #   then try again. If the error persists, contact [Amazon Web Services
    #   Support](https://console.aws.amazon.com/support/home#/).
    # - Using `CreateGovCloudAccount` to create multiple temporary accounts
    #   isn't recommended. You can only close an account from the Amazon Web
    #   Services Billing and Cost Management console, and you must be signed
    #   in as the root user. For information on the requirements and process
    #   for closing an account, see [Closing a member account in your
    #   organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_close.html)
    #   in the *Organizations User Guide*.
    #
    # **Note:**
    #
    # When you create a member account with this operation, you can choose
    # whether to create the account with the **IAM User and Role Access to
    # Billing Information** switch enabled. If you enable it, IAM users and
    # roles that have appropriate permissions can view billing information
    # for the account. If you disable it, only the account root user can
    # access billing information. For information about how to disable this
    # switch for an account, see [Granting access to your billing
    # information and
    # tools](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/grantaccess.html).
    json_operation create_gov_cloud_account, "CreateGovCloudAccount", ::AWS::Organizations::CreateGovCloudAccountRequest, ::AWS::Organizations::CreateGovCloudAccountResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, FinalizingOrganizationException, InvalidInputException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException],
      traits: {response_contains_sensitive: true}

    # Creates an Amazon Web Services organization. The account whose user is
    # calling the `CreateOrganization` operation automatically becomes the
    # [management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # of the new organization.
    #
    # This operation must be called using credentials from the account that
    # is to become the new organization's management account. The principal
    # must also have the relevant IAM permissions.
    #
    # By default (or if you set the `FeatureSet` parameter to `ALL`), the
    # new organization is created with all features enabled and service
    # control policies automatically enabled in the root. If you instead
    # choose to create the organization supporting only the consolidated
    # billing features by setting the `FeatureSet` parameter to
    # `CONSOLIDATED_BILLING`, no policy types are enabled by default and you
    # can't use organization policies.
    #
    # The `AccountJoinedOrganization` event is logged in CloudTrail and is
    # available only in the management account's event history. This event
    # includes `joinedMethod:INVITED` and `joinedTime` fields to provide
    # context on how and when the account joined the organization.
    json_operation create_organization, "CreateOrganization", ::AWS::Organizations::CreateOrganizationRequest, ::AWS::Organizations::CreateOrganizationResponse,
      errors: [AccessDeniedException, AccessDeniedForDependencyException, AlreadyInOrganizationException, ConcurrentModificationException, ConstraintViolationException, InvalidInputException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Creates an organizational unit (OU) within a root or parent OU. An OU
    # is a container for accounts that enables you to organize your accounts
    # to apply policies according to your business requirements. The number
    # of levels deep that you can nest OUs is dependent upon the policy
    # types enabled for that root. For service control policies, the limit
    # is five.
    #
    # For more information about OUs, see [Managing organizational units
    # (OUs)](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_ous.html)
    # in the *Organizations User Guide*.
    #
    # If the request includes tags, then the requester must have the
    # `organizations:TagResource` permission.
    #
    # You can only call this operation from the management account.
    json_operation create_organizational_unit, "CreateOrganizationalUnit", ::AWS::Organizations::CreateOrganizationalUnitRequest, ::AWS::Organizations::CreateOrganizationalUnitResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, DuplicateOrganizationalUnitException, InvalidInputException, ParentNotFoundException, ServiceException, TooManyRequestsException]

    # Creates a policy of a specified type that you can attach to a root, an
    # organizational unit (OU), or an individual Amazon Web Services
    # account.
    #
    # For more information about policies and their use, see [Managing
    # Organizations
    # policies](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies.html).
    #
    # If the request includes tags, then the requester must have the
    # `organizations:TagResource` permission.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation create_policy, "CreatePolicy", ::AWS::Organizations::CreatePolicyRequest, ::AWS::Organizations::CreatePolicyResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, DuplicatePolicyException, InvalidInputException, MalformedPolicyDocumentException, PolicyTypeNotAvailableForOrganizationException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Declines a Handshake.
    #
    # Only the account that receives a handshake can call this operation.
    # The sender of the handshake can use CancelHandshake to cancel if the
    # handshake hasn't yet been responded to.
    #
    # You can view canceled handshakes in API responses for 30 days before
    # they are deleted.
    json_operation decline_handshake, "DeclineHandshake", ::AWS::Organizations::DeclineHandshakeRequest, ::AWS::Organizations::DeclineHandshakeResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, HandshakeAlreadyInStateException, HandshakeNotFoundException, InvalidHandshakeTransitionException, InvalidInputException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Deletes the organization. You can delete an organization only by using
    # credentials from the management account. The organization must be
    # empty of member accounts.
    #
    # When an organization is deleted, Organizations logs a membership event
    # in CloudTrail. The event is an `AccountDepartedOrganization` event
    # with `departureMethod:LEFT` and `departureTime`. This event is
    # available only in the management account's event history.
    json_operation delete_organization, "DeleteOrganization", nil, nil, return_type: Nil,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, InvalidInputException, OrganizationNotEmptyException, ServiceException, TooManyRequestsException]

    # Deletes an organizational unit (OU) from a root or another OU. You
    # must first remove all accounts and child OUs from the OU that you want
    # to delete.
    #
    # You can only call this operation from the management account.
    json_operation delete_organizational_unit, "DeleteOrganizationalUnit", ::AWS::Organizations::DeleteOrganizationalUnitRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, InvalidInputException, OrganizationalUnitNotEmptyException, OrganizationalUnitNotFoundException, ServiceException, TooManyRequestsException]

    # Deletes the specified policy from your organization. Before you
    # perform this operation, you must first detach the policy from all
    # organizational units (OUs), roots, and accounts.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation delete_policy, "DeletePolicy", ::AWS::Organizations::DeletePolicyRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, InvalidInputException, PolicyInUseException, PolicyNotFoundException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Deletes the resource policy from your organization.
    #
    # You can only call this operation from the management account.
    json_operation delete_resource_policy, "DeleteResourcePolicy", nil, nil, return_type: Nil,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, ResourcePolicyNotFoundException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Removes the specified member Amazon Web Services account as a
    # delegated administrator for the specified Amazon Web Services service.
    #
    # **Important:**
    #
    # Deregistering a delegated administrator can have unintended impacts on
    # the functionality of the enabled Amazon Web Services service. See the
    # documentation for the enabled service before you deregister a
    # delegated administrator so that you understand any potential impacts.
    #
    # You can run this action only for Amazon Web Services services that
    # support this feature. For a current list of services that support it,
    # see the column *Supports Delegated Administrator* in the table at
    # [Amazon Web Services Services that you can use with
    # Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services_list.html)
    # in the *Organizations User Guide.*
    #
    # You can only call this operation from the management account.
    json_operation deregister_delegated_administrator, "DeregisterDelegatedAdministrator", ::AWS::Organizations::DeregisterDelegatedAdministratorRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, AccountNotFoundException, AccountNotRegisteredException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, InvalidInputException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Retrieves Organizations-related information about the specified
    # account.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation describe_account, "DescribeAccount", ::AWS::Organizations::DescribeAccountRequest, ::AWS::Organizations::DescribeAccountResponse,
      errors: [AccessDeniedException, AccountNotFoundException, AWSOrganizationsNotInUseException, InvalidInputException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Retrieves the current status of an asynchronous request to create an
    # account.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation describe_create_account_status, "DescribeCreateAccountStatus", ::AWS::Organizations::DescribeCreateAccountStatusRequest, ::AWS::Organizations::DescribeCreateAccountStatusResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, CreateAccountStatusNotFoundException, InvalidInputException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException],
      traits: {response_contains_sensitive: true}

    # Returns the contents of the effective policy for specified policy type
    # and account. The effective policy is the aggregation of any policies
    # of the specified type that the account inherits, plus any policy of
    # that type that is directly attached to the account.
    #
    # This operation applies only to management policies. It does not apply
    # to authorization policies: service control policies (SCPs) and
    # resource control policies (RCPs).
    #
    # For more information about policy inheritance, see [Understanding
    # management policy
    # inheritance](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inheritance_mgmt.html)
    # in the *Organizations User Guide*.
    #
    # You can call this operation from any account in a organization.
    json_operation describe_effective_policy, "DescribeEffectivePolicy", ::AWS::Organizations::DescribeEffectivePolicyRequest, ::AWS::Organizations::DescribeEffectivePolicyResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConstraintViolationException, EffectivePolicyNotFoundException, InvalidInputException, ServiceException, TargetNotFoundException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Returns details for a handshake. A handshake is the secure exchange of
    # information between two Amazon Web Services accounts: a sender and a
    # recipient.
    #
    # You can view `ACCEPTED`, `DECLINED`, or `CANCELED` handshakes in API
    # Responses for 30 days before they are deleted.
    #
    # You can call this operation from any account in a organization.
    json_operation describe_handshake, "DescribeHandshake", ::AWS::Organizations::DescribeHandshakeRequest, ::AWS::Organizations::DescribeHandshakeResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, HandshakeNotFoundException, InvalidInputException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Retrieves information about the organization that the user's account
    # belongs to.
    #
    # You can call this operation from any account in a organization.
    #
    # **Note:**
    #
    # Even if a policy type is shown as available in the organization, you
    # can disable it separately at the root level with DisablePolicyType.
    # Use ListRoots to see the status of policy types for a specified root.
    json_operation describe_organization, "DescribeOrganization", nil, ::AWS::Organizations::DescribeOrganizationResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Retrieves information about an organizational unit (OU).
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation describe_organizational_unit, "DescribeOrganizationalUnit", ::AWS::Organizations::DescribeOrganizationalUnitRequest, ::AWS::Organizations::DescribeOrganizationalUnitResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, InvalidInputException, OrganizationalUnitNotFoundException, ServiceException, TooManyRequestsException]

    # Retrieves information about a policy.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation describe_policy, "DescribePolicy", ::AWS::Organizations::DescribePolicyRequest, ::AWS::Organizations::DescribePolicyResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, InvalidInputException, PolicyNotFoundException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Retrieves information about a resource policy.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation describe_resource_policy, "DescribeResourcePolicy", nil, ::AWS::Organizations::DescribeResourcePolicyResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConstraintViolationException, ResourcePolicyNotFoundException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Returns details for a transfer. A *transfer* is an arrangement between
    # two management accounts where one account designates the other with
    # specified responsibilities for their organization.
    json_operation describe_responsibility_transfer, "DescribeResponsibilityTransfer", ::AWS::Organizations::DescribeResponsibilityTransferRequest, ::AWS::Organizations::DescribeResponsibilityTransferResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, InvalidInputException, ResponsibilityTransferNotFoundException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException],
      traits: {response_contains_sensitive: true}

    # Detaches a policy from a target root, organizational unit (OU), or
    # account.
    #
    # **Important:**
    #
    # If the policy being detached is a service control policy (SCP), the
    # changes to permissions for Identity and Access Management (IAM) users
    # and roles in affected accounts are immediate.
    #
    # Every root, OU, and account must have at least one SCP attached. If
    # you want to replace the default `FullAWSAccess` policy with an SCP
    # that limits the permissions that can be delegated, you must attach the
    # replacement SCP before you can remove the default SCP. This is the
    # authorization strategy of an "[allow
    # list](https://docs.aws.amazon.com/organizations/latest/userguide/SCP_strategies.html#orgs_policies_allowlist)".
    # If you instead attach a second SCP and leave the `FullAWSAccess` SCP
    # still attached, and specify `"Effect": "Deny"` in the second SCP to
    # override the `"Effect": "Allow"` in the `FullAWSAccess` policy (or any
    # other attached SCP), you're using the authorization strategy of a
    # "[deny
    # list](https://docs.aws.amazon.com/organizations/latest/userguide/SCP_strategies.html#orgs_policies_denylist)".
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation detach_policy, "DetachPolicy", ::AWS::Organizations::DetachPolicyRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, InvalidInputException, PolicyChangesInProgressException, PolicyNotAttachedException, PolicyNotFoundException, ServiceException, TargetNotFoundException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Disables the integration of an Amazon Web Services service (the
    # service that is specified by `ServicePrincipal`) with Organizations.
    # When you disable integration, the specified service no longer can
    # create a [service-linked
    # role](https://docs.aws.amazon.com/IAM/latest/UserGuide/using-service-linked-roles.html)
    # in *new* accounts in your organization. This means the service can't
    # perform operations on your behalf on any new accounts in your
    # organization. The service can still perform operations in older
    # accounts until the service completes its clean-up from Organizations.
    #
    # **Important:**
    #
    # We **strongly recommend** that you don't use this command to disable
    # integration between Organizations and the specified Amazon Web
    # Services service. Instead, use the console or commands that are
    # provided by the specified service. This lets the trusted service
    # perform any required initialization when enabling trusted access, such
    # as creating any required resources and any required clean up of
    # resources when disabling trusted access.
    #
    # For information about how to disable trusted service access to your
    # organization using the trusted service, see the **Learn more** link
    # under the **Supports Trusted Access** column at [Amazon Web Services
    # services that you can use with
    # Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services_list.html).
    # on this page.
    #
    # If you disable access by using this command, it causes the following
    # actions to occur:
    #
    # - The service can no longer create a service-linked role in the
    #   accounts in your organization. This means that the service can't
    #   perform operations on your behalf on any new accounts in your
    #   organization. The service can still perform operations in older
    #   accounts until the service completes its clean-up from
    #   Organizations.
    # - The service can no longer perform tasks in the member accounts in
    #   the organization, unless those operations are explicitly permitted
    #   by the IAM policies that are attached to your roles. This includes
    #   any data aggregation from the member accounts to the management
    #   account, or to a delegated administrator account, where relevant.
    # - Some services detect this and clean up any remaining data or
    #   resources related to the integration, while other services stop
    #   accessing the organization but leave any historical data and
    #   configuration in place to support a possible re-enabling of the
    #   integration.
    #
    # Using the other service's console or commands to disable the
    # integration ensures that the other service is aware that it can clean
    # up any resources that are required only for the integration. How the
    # service cleans up its resources in the organization's accounts depends
    # on that service. For more information, see the documentation for the
    # other Amazon Web Services service.
    #
    # After you perform the `DisableAWSServiceAccess` operation, the
    # specified service can no longer perform operations in your
    # organization's accounts
    #
    # For more information about integrating other services with
    # Organizations, including the list of services that work with
    # Organizations, see [Using Organizations with other Amazon Web Services
    # services](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html)
    # in the *Organizations User Guide*.
    #
    # You can only call this operation from the management account.
    json_operation disable_aws_service_access, "DisableAWSServiceAccess", ::AWS::Organizations::DisableAWSServiceAccessRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, InvalidInputException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Disables an organizational policy type in a root. A policy of a
    # certain type can be attached to entities in a root only if that type
    # is enabled in the root. After you perform this operation, you no
    # longer can attach policies of the specified type to that root or to
    # any organizational unit (OU) or account in that root. You can undo
    # this by using the EnablePolicyType operation.
    #
    # This is an asynchronous request that Amazon Web Services performs in
    # the background. If you disable a policy type for a root, it still
    # appears enabled for the organization if [all
    # features](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html)
    # are enabled for the organization. Amazon Web Services recommends that
    # you first use ListRoots to see the status of policy types for a
    # specified root, and then use this operation.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    #
    # To view the status of available policy types in the organization, use
    # ListRoots.
    json_operation disable_policy_type, "DisablePolicyType", ::AWS::Organizations::DisablePolicyTypeRequest, ::AWS::Organizations::DisablePolicyTypeResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, InvalidInputException, PolicyChangesInProgressException, PolicyTypeNotEnabledException, RootNotFoundException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Enables all features in an organization. This enables the use of
    # organization policies that can restrict the services and actions that
    # can be called in each account. Until you enable all features, you have
    # access only to consolidated billing, and you can't use any of the
    # advanced account administration features that Organizations supports.
    # For more information, see [Enabling all features in your
    # organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html)
    # in the *Organizations User Guide*.
    #
    # **Important:**
    #
    # This operation is required only for organizations that were created
    # explicitly with only the consolidated billing features enabled.
    # Calling this operation sends a handshake to every invited account in
    # the organization. The feature set change can be finalized and the
    # additional features enabled only after all administrators in the
    # invited accounts approve the change by accepting the handshake.
    #
    # After you enable all features, you can separately enable or disable
    # individual policy types in a root using EnablePolicyType and
    # DisablePolicyType. To see the status of policy types in a root, use
    # ListRoots.
    #
    # After all invited member accounts accept the handshake, you finalize
    # the feature set change by accepting the handshake that contains
    # `"Action": "ENABLE_ALL_FEATURES"`. This completes the change.
    #
    # After you enable all features in your organization, the management
    # account in the organization can apply policies on all member accounts.
    # These policies can restrict what users and even administrators in
    # those accounts can do. The management account can apply policies that
    # prevent accounts from leaving the organization. Ensure that your
    # account administrators are aware of this.
    #
    # You can only call this operation from the management account.
    json_operation enable_all_features, "EnableAllFeatures", ::AWS::Organizations::EnableAllFeaturesRequest, ::AWS::Organizations::EnableAllFeaturesResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, HandshakeConstraintViolationException, InvalidInputException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Provides an Amazon Web Services service (the service that is specified
    # by `ServicePrincipal`) with permissions to view the structure of an
    # organization, create a [service-linked
    # role](https://docs.aws.amazon.com/IAM/latest/UserGuide/using-service-linked-roles.html)
    # in all the accounts in the organization, and allow the service to
    # perform operations on behalf of the organization and its accounts.
    # Establishing these permissions can be a first step in enabling the
    # integration of an Amazon Web Services service with Organizations.
    #
    # **Important:**
    #
    # We recommend that you enable integration between Organizations and the
    # specified Amazon Web Services service by using the console or commands
    # that are provided by the specified service. Doing so ensures that the
    # service is aware that it can create the resources that are required
    # for the integration. How the service creates those resources in the
    # organization's accounts depends on that service. For more information,
    # see the documentation for the other Amazon Web Services service.
    #
    # For more information about enabling services to integrate with
    # Organizations, see [Using Organizations with other Amazon Web Services
    # services](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html)
    # in the *Organizations User Guide*.
    #
    # You can only call this operation from the management account.
    json_operation enable_aws_service_access, "EnableAWSServiceAccess", ::AWS::Organizations::EnableAWSServiceAccessRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, InvalidInputException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Enables a policy type in a root. After you enable a policy type in a
    # root, you can attach policies of that type to the root, any
    # organizational unit (OU), or account in that root. You can undo this
    # by using the DisablePolicyType operation.
    #
    # This is an asynchronous request that Amazon Web Services performs in
    # the background. Amazon Web Services recommends that you first use
    # ListRoots to see the status of policy types for a specified root, and
    # then use this operation.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    #
    # You can enable a policy type in a root only if that policy type is
    # available in the organization. To view the status of available policy
    # types in the organization, use ListRoots.
    json_operation enable_policy_type, "EnablePolicyType", ::AWS::Organizations::EnablePolicyTypeRequest, ::AWS::Organizations::EnablePolicyTypeResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, InvalidInputException, PolicyChangesInProgressException, PolicyTypeAlreadyEnabledException, PolicyTypeNotAvailableForOrganizationException, RootNotFoundException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Sends an invitation to another account to join your organization as a
    # member account. Organizations sends email on your behalf to the email
    # address that is associated with the other account's owner. The
    # invitation is implemented as a Handshake whose details are in the
    # response.
    #
    # **Important:**
    #
    # If you receive an exception that indicates that you exceeded your
    # account limits for the organization or that the operation failed
    # because your organization is still initializing, wait one hour and
    # then try again. If the error persists after an hour, contact [Amazon
    # Web Services Support](https://console.aws.amazon.com/support/home#/).
    #
    # If the request includes tags, then the requester must have the
    # `organizations:TagResource` permission.
    #
    # You can only call this operation from the management account.
    json_operation invite_account_to_organization, "InviteAccountToOrganization", ::AWS::Organizations::InviteAccountToOrganizationRequest, ::AWS::Organizations::InviteAccountToOrganizationResponse,
      errors: [AccessDeniedException, AccountOwnerNotVerifiedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, DuplicateHandshakeException, FinalizingOrganizationException, HandshakeConstraintViolationException, InvalidInputException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Sends an invitation to another organization's management account to
    # designate your account with the specified responsibilities for their
    # organization. The invitation is implemented as a Handshake whose
    # details are in the response.
    #
    # You can only call this operation from the management account.
    json_operation invite_organization_to_transfer_responsibility, "InviteOrganizationToTransferResponsibility", ::AWS::Organizations::InviteOrganizationToTransferResponsibilityRequest, ::AWS::Organizations::InviteOrganizationToTransferResponsibilityResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, DuplicateHandshakeException, HandshakeConstraintViolationException, InvalidInputException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException],
      traits: {response_contains_sensitive: true}

    # Removes a member account from its parent organization. This version of
    # the operation is performed by the account that wants to leave. To
    # remove a member account as a user in the management account, use
    # RemoveAccountFromOrganization instead.
    #
    # You can only call from operation from a member account.
    #
    # When an account leaves an organization, Organizations logs a
    # membership event in CloudTrail. The event is an
    # `AccountDepartedOrganization` event with `departureMethod:LEFT` and
    # `departureTime`. This event is available only in the management
    # account's event history.
    #
    # **Important:**
    #
    # - The management account in an organization with all features enabled
    #   can set service control policies (SCPs) that can restrict what
    #   administrators of member accounts can do. This includes preventing
    #   them from successfully calling `LeaveOrganization` and leaving the
    #   organization.
    # - You can leave an organization as a member account only if the
    #   account is configured with the information required to operate as a
    #   standalone account. When you create an account in an organization
    #   using the Organizations console, API, or CLI commands, the
    #   information required of standalone accounts is *not* automatically
    #   collected. For each account that you want to make standalone, you
    #   must perform the following steps. If any of the steps are already
    #   completed for this account, that step doesn't appear. Choose a
    #   support plan
    # - Provide and verify the required contact information
    # - Provide a current payment method
    #
    # Amazon Web Services uses the payment method to charge for any billable
    # (not free tier) Amazon Web Services activity that occurs while the
    # account isn't attached to an organization. For more information, see
    # [Considerations before removing an account from an
    # organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_account-before-remove.html)
    # in the *Organizations User Guide*.
    #
    # The account that you want to leave must not be a delegated
    # administrator account for any Amazon Web Services service enabled for
    # your organization. If the account is a delegated administrator, you
    # must first change the delegated administrator account to another
    # account that is remaining in the organization.
    #
    # After the account leaves the organization, all tags that were attached
    # to the account object in the organization are deleted. Amazon Web
    # Services accounts outside of an organization do not support tags.
    #
    # A newly created account has a waiting period before it can be removed
    # from its organization. You must wait until at least four days after
    # the account was created. Invited accounts aren't subject to this
    # waiting period.
    #
    # If you are using an organization principal to call `LeaveOrganization`
    # across multiple accounts, you can only do this up to 5 accounts per
    # second in a single organization.
    json_operation leave_organization, "LeaveOrganization", nil, nil, return_type: Nil,
      errors: [AccessDeniedException, AccountNotFoundException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, InvalidInputException, MasterCannotLeaveOrganizationException, ServiceException, TooManyRequestsException]

    # Lists all the accounts in the organization. To request only the
    # accounts in a specified root or organizational unit (OU), use the
    # ListAccountsForParent operation instead.
    #
    # **Note:**
    #
    # When calling List* operations, always check the `NextToken` response
    # parameter value, even if you receive an empty result set. These
    # operations can occasionally return an empty set of results even when
    # more results are available. Continue making requests until `NextToken`
    # returns null. A null `NextToken` value indicates that you have
    # retrieved all available results.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation list_accounts, "ListAccounts", ::AWS::Organizations::ListAccountsRequest, ::AWS::Organizations::ListAccountsResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, InvalidInputException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Lists the accounts in an organization that are contained by the
    # specified target root or organizational unit (OU). If you specify the
    # root, you get a list of all the accounts that aren't in any OU. If you
    # specify an OU, you get a list of all the accounts in only that OU and
    # not in any child OUs. To get a list of all accounts in the
    # organization, use the ListAccounts operation.
    #
    # **Note:**
    #
    # When calling List* operations, always check the `NextToken` response
    # parameter value, even if you receive an empty result set. These
    # operations can occasionally return an empty set of results even when
    # more results are available. Continue making requests until `NextToken`
    # returns null. A null `NextToken` value indicates that you have
    # retrieved all available results.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation list_accounts_for_parent, "ListAccountsForParent", ::AWS::Organizations::ListAccountsForParentRequest, ::AWS::Organizations::ListAccountsForParentResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, InvalidInputException, ParentNotFoundException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Lists all the accounts in an organization that have invalid effective
    # policies. An *invalid effective policy* is an [effective
    # policy](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_effective.html)
    # that fails validation checks, resulting in the effective policy not
    # being fully enforced on all the intended accounts within an
    # organization.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation list_accounts_with_invalid_effective_policy, "ListAccountsWithInvalidEffectivePolicy", ::AWS::Organizations::ListAccountsWithInvalidEffectivePolicyRequest, ::AWS::Organizations::ListAccountsWithInvalidEffectivePolicyResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConstraintViolationException, EffectivePolicyNotFoundException, InvalidInputException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException],
      traits: {response_contains_sensitive: true}

    # Returns a list of the Amazon Web Services services that you enabled to
    # integrate with your organization. After a service on this list creates
    # the resources that it requires for the integration, it can perform
    # operations on your organization and its accounts.
    #
    # For more information about integrating other services with
    # Organizations, including the list of services that currently work with
    # Organizations, see [Using Organizations with other Amazon Web Services
    # services](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html)
    # in the *Organizations User Guide*.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation list_aws_service_access_for_organization, "ListAWSServiceAccessForOrganization", ::AWS::Organizations::ListAWSServiceAccessForOrganizationRequest, ::AWS::Organizations::ListAWSServiceAccessForOrganizationResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConstraintViolationException, InvalidInputException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Lists all of the organizational units (OUs) or accounts that are
    # contained in the specified parent OU or root. This operation, along
    # with ListParents enables you to traverse the tree structure that makes
    # up this root.
    #
    # **Note:**
    #
    # When calling List* operations, always check the `NextToken` response
    # parameter value, even if you receive an empty result set. These
    # operations can occasionally return an empty set of results even when
    # more results are available. Continue making requests until `NextToken`
    # returns null. A null `NextToken` value indicates that you have
    # retrieved all available results.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation list_children, "ListChildren", ::AWS::Organizations::ListChildrenRequest, ::AWS::Organizations::ListChildrenResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, InvalidInputException, ParentNotFoundException, ServiceException, TooManyRequestsException]

    # Lists the account creation requests that match the specified status
    # that is currently being tracked for the organization.
    #
    # **Note:**
    #
    # When calling List* operations, always check the `NextToken` response
    # parameter value, even if you receive an empty result set. These
    # operations can occasionally return an empty set of results even when
    # more results are available. Continue making requests until `NextToken`
    # returns null. A null `NextToken` value indicates that you have
    # retrieved all available results.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation list_create_account_status, "ListCreateAccountStatus", ::AWS::Organizations::ListCreateAccountStatusRequest, ::AWS::Organizations::ListCreateAccountStatusResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, InvalidInputException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException],
      traits: {response_contains_sensitive: true}

    # Lists the Amazon Web Services accounts that are designated as
    # delegated administrators in this organization.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation list_delegated_administrators, "ListDelegatedAdministrators", ::AWS::Organizations::ListDelegatedAdministratorsRequest, ::AWS::Organizations::ListDelegatedAdministratorsResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConstraintViolationException, InvalidInputException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException],
      traits: {response_contains_sensitive: true}

    # List the Amazon Web Services services for which the specified account
    # is a delegated administrator.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation list_delegated_services_for_account, "ListDelegatedServicesForAccount", ::AWS::Organizations::ListDelegatedServicesForAccountRequest, ::AWS::Organizations::ListDelegatedServicesForAccountResponse,
      errors: [AccessDeniedException, AccountNotFoundException, AccountNotRegisteredException, AWSOrganizationsNotInUseException, ConstraintViolationException, InvalidInputException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Lists all the validation errors on an [effective
    # policy](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_effective.html)
    # for a specified account and policy type.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation list_effective_policy_validation_errors, "ListEffectivePolicyValidationErrors", ::AWS::Organizations::ListEffectivePolicyValidationErrorsRequest, ::AWS::Organizations::ListEffectivePolicyValidationErrorsResponse,
      errors: [AccessDeniedException, AccountNotFoundException, AWSOrganizationsNotInUseException, ConstraintViolationException, EffectivePolicyNotFoundException, InvalidInputException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Lists the recent handshakes that you have received.
    #
    # You can view `CANCELED`, `ACCEPTED`, `DECLINED`, or `EXPIRED`
    # handshakes in API responses for 30 days before they are deleted.
    #
    # You can call this operation from any account in a organization.
    #
    # **Note:**
    #
    # When calling List* operations, always check the `NextToken` response
    # parameter value, even if you receive an empty result set. These
    # operations can occasionally return an empty set of results even when
    # more results are available. Continue making requests until `NextToken`
    # returns null. A null `NextToken` value indicates that you have
    # retrieved all available results.
    json_operation list_handshakes_for_account, "ListHandshakesForAccount", ::AWS::Organizations::ListHandshakesForAccountRequest, ::AWS::Organizations::ListHandshakesForAccountResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, InvalidInputException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Lists the recent handshakes that you have sent.
    #
    # You can view `CANCELED`, `ACCEPTED`, `DECLINED`, or `EXPIRED`
    # handshakes in API responses for 30 days before they are deleted.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    #
    # **Note:**
    #
    # When calling List* operations, always check the `NextToken` response
    # parameter value, even if you receive an empty result set. These
    # operations can occasionally return an empty set of results even when
    # more results are available. Continue making requests until `NextToken`
    # returns null. A null `NextToken` value indicates that you have
    # retrieved all available results.
    json_operation list_handshakes_for_organization, "ListHandshakesForOrganization", ::AWS::Organizations::ListHandshakesForOrganizationRequest, ::AWS::Organizations::ListHandshakesForOrganizationResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, InvalidInputException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Lists transfers that allow you to manage the specified
    # responsibilities for another organization. This operation returns both
    # transfer invitations and transfers.
    #
    # **Note:**
    #
    # When calling List* operations, always check the `NextToken` response
    # parameter value, even if you receive an empty result set. These
    # operations can occasionally return an empty set of results even when
    # more results are available. Continue making requests until `NextToken`
    # returns null. A null `NextToken` value indicates that you have
    # retrieved all available results.
    json_operation list_inbound_responsibility_transfers, "ListInboundResponsibilityTransfers", ::AWS::Organizations::ListInboundResponsibilityTransfersRequest, ::AWS::Organizations::ListInboundResponsibilityTransfersResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConstraintViolationException, InvalidInputException, ResponsibilityTransferNotFoundException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException],
      traits: {response_contains_sensitive: true}

    # Lists the organizational units (OUs) in a parent organizational unit
    # or root.
    #
    # **Note:**
    #
    # When calling List* operations, always check the `NextToken` response
    # parameter value, even if you receive an empty result set. These
    # operations can occasionally return an empty set of results even when
    # more results are available. Continue making requests until `NextToken`
    # returns null. A null `NextToken` value indicates that you have
    # retrieved all available results.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation list_organizational_units_for_parent, "ListOrganizationalUnitsForParent", ::AWS::Organizations::ListOrganizationalUnitsForParentRequest, ::AWS::Organizations::ListOrganizationalUnitsForParentResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, InvalidInputException, ParentNotFoundException, ServiceException, TooManyRequestsException]

    # Lists transfers that allow an account outside your organization to
    # manage the specified responsibilities for your organization. This
    # operation returns both transfer invitations and transfers.
    #
    # **Note:**
    #
    # When calling List* operations, always check the `NextToken` response
    # parameter value, even if you receive an empty result set. These
    # operations can occasionally return an empty set of results even when
    # more results are available. Continue making requests until `NextToken`
    # returns null. A null `NextToken` value indicates that you have
    # retrieved all available results.
    json_operation list_outbound_responsibility_transfers, "ListOutboundResponsibilityTransfers", ::AWS::Organizations::ListOutboundResponsibilityTransfersRequest, ::AWS::Organizations::ListOutboundResponsibilityTransfersResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConstraintViolationException, InvalidInputException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException],
      traits: {response_contains_sensitive: true}

    # Lists the root or organizational units (OUs) that serve as the
    # immediate parent of the specified child OU or account. This operation,
    # along with ListChildren enables you to traverse the tree structure
    # that makes up this root.
    #
    # **Note:**
    #
    # When calling List* operations, always check the `NextToken` response
    # parameter value, even if you receive an empty result set. These
    # operations can occasionally return an empty set of results even when
    # more results are available. Continue making requests until `NextToken`
    # returns null. A null `NextToken` value indicates that you have
    # retrieved all available results.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    #
    # **Note:**
    #
    # In the current release, a child can have only a single parent.
    json_operation list_parents, "ListParents", ::AWS::Organizations::ListParentsRequest, ::AWS::Organizations::ListParentsResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ChildNotFoundException, InvalidInputException, ServiceException, TooManyRequestsException]

    # Retrieves the list of all policies in an organization of a specified
    # type.
    #
    # **Note:**
    #
    # When calling List* operations, always check the `NextToken` response
    # parameter value, even if you receive an empty result set. These
    # operations can occasionally return an empty set of results even when
    # more results are available. Continue making requests until `NextToken`
    # returns null. A null `NextToken` value indicates that you have
    # retrieved all available results.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation list_policies, "ListPolicies", ::AWS::Organizations::ListPoliciesRequest, ::AWS::Organizations::ListPoliciesResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, InvalidInputException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Lists the policies that are directly attached to the specified target
    # root, organizational unit (OU), or account. You must specify the
    # policy type that you want included in the returned list.
    #
    # **Note:**
    #
    # When calling List* operations, always check the `NextToken` response
    # parameter value, even if you receive an empty result set. These
    # operations can occasionally return an empty set of results even when
    # more results are available. Continue making requests until `NextToken`
    # returns null. A null `NextToken` value indicates that you have
    # retrieved all available results.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation list_policies_for_target, "ListPoliciesForTarget", ::AWS::Organizations::ListPoliciesForTargetRequest, ::AWS::Organizations::ListPoliciesForTargetResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, InvalidInputException, ServiceException, TargetNotFoundException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Lists the roots that are defined in the current organization.
    #
    # **Note:**
    #
    # When calling List* operations, always check the `NextToken` response
    # parameter value, even if you receive an empty result set. These
    # operations can occasionally return an empty set of results even when
    # more results are available. Continue making requests until `NextToken`
    # returns null. A null `NextToken` value indicates that you have
    # retrieved all available results.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    #
    # **Note:**
    #
    # Policy types can be enabled and disabled in roots. This is distinct
    # from whether they're available in the organization. When you enable
    # all features, you make policy types available for use in that
    # organization. Individual policy types can then be enabled and disabled
    # in a root. To see the availability of a policy type in an
    # organization, use DescribeOrganization.
    json_operation list_roots, "ListRoots", ::AWS::Organizations::ListRootsRequest, ::AWS::Organizations::ListRootsResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, InvalidInputException, ServiceException, TooManyRequestsException]

    # Lists tags that are attached to the specified resource.
    #
    # You can attach tags to the following resources in Organizations.
    #
    # - Amazon Web Services account
    # - Organization root
    # - Organizational unit (OU)
    # - Policy (any type)
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Organizations::ListTagsForResourceRequest, ::AWS::Organizations::ListTagsForResourceResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, InvalidInputException, ServiceException, TargetNotFoundException, TooManyRequestsException]

    # Lists all the roots, organizational units (OUs), and accounts that the
    # specified policy is attached to.
    #
    # **Note:**
    #
    # When calling List* operations, always check the `NextToken` response
    # parameter value, even if you receive an empty result set. These
    # operations can occasionally return an empty set of results even when
    # more results are available. Continue making requests until `NextToken`
    # returns null. A null `NextToken` value indicates that you have
    # retrieved all available results.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation list_targets_for_policy, "ListTargetsForPolicy", ::AWS::Organizations::ListTargetsForPolicyRequest, ::AWS::Organizations::ListTargetsForPolicyResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, InvalidInputException, PolicyNotFoundException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Moves an account from its current source parent root or organizational
    # unit (OU) to the specified destination parent root or OU.
    #
    # You can only call this operation from the management account.
    json_operation move_account, "MoveAccount", ::AWS::Organizations::MoveAccountRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, AccountNotFoundException, AWSOrganizationsNotInUseException, ConcurrentModificationException, DestinationParentNotFoundException, DuplicateAccountException, InvalidInputException, ServiceException, SourceParentNotFoundException, TooManyRequestsException]

    # Creates or updates a resource policy.
    #
    # You can only call this operation from the management account..
    json_operation put_resource_policy, "PutResourcePolicy", ::AWS::Organizations::PutResourcePolicyRequest, ::AWS::Organizations::PutResourcePolicyResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, InvalidInputException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Enables the specified member account to administer the Organizations
    # features of the specified Amazon Web Services service. It grants
    # read-only access to Organizations service data. The account still
    # requires IAM permissions to access and administer the Amazon Web
    # Services service.
    #
    # You can run this action only for Amazon Web Services services that
    # support this feature. For a current list of services that support it,
    # see the column *Supports Delegated Administrator* in the table at
    # [Amazon Web Services Services that you can use with
    # Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services_list.html)
    # in the *Organizations User Guide.*
    #
    # You can only call this operation from the management account.
    json_operation register_delegated_administrator, "RegisterDelegatedAdministrator", ::AWS::Organizations::RegisterDelegatedAdministratorRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, AccountAlreadyRegisteredException, AccountNotFoundException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, InvalidInputException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Removes the specified account from the organization.
    #
    # The removed account becomes a standalone account that isn't a member
    # of any organization. It's no longer subject to any policies and is
    # responsible for its own bill payments. The organization's management
    # account is no longer charged for any expenses accrued by the member
    # account after it's removed from the organization.
    #
    # You can only call this operation from the management account. Member
    # accounts can remove themselves with LeaveOrganization instead.
    #
    # When an account is removed from an organization, Organizations logs a
    # membership event in CloudTrail. The event is an
    # `AccountDepartedOrganization` event with `departureMethod:REMOVED` and
    # `departureTime`. This event is available only in the management
    # account's event history.
    #
    # **Important:**
    #
    # - You can remove an account from your organization only if the account
    #   is configured with the information required to operate as a
    #   standalone account. When you create an account in an organization
    #   using the Organizations console, API, or CLI commands, the
    #   information required of standalone accounts is *not* automatically
    #   collected. For more information, see [Considerations before removing
    #   an account from an
    #   organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_account-before-remove.html)
    #   in the *Organizations User Guide*.
    # - The account that you want to leave must not be a delegated
    #   administrator account for any Amazon Web Services service enabled
    #   for your organization. If the account is a delegated administrator,
    #   you must first change the delegated administrator account to another
    #   account that is remaining in the organization.
    # - After the account leaves the organization, all tags that were
    #   attached to the account object in the organization are deleted.
    #   Amazon Web Services accounts outside of an organization do not
    #   support tags.
    json_operation remove_account_from_organization, "RemoveAccountFromOrganization", ::AWS::Organizations::RemoveAccountFromOrganizationRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, AccountNotFoundException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, InvalidInputException, MasterCannotLeaveOrganizationException, ServiceException, TooManyRequestsException]

    # Sends a new one-time passcode for a resource that requires one. We
    # send the passcode to the primary email address of the account. The new
    # passcode replaces the previous one, which no longer works. The new
    # passcode is valid for 15 minutes.
    #
    # You can request up to three new passcodes for each resource. If you
    # request one too soon after the previous one was sent, the operation
    # fails with `OneTimePasscodeResendCooldownException`, which tells you
    # when you can request the next passcode.
    #
    # Only the account that receives the one-time passcode can call this
    # operation.
    json_operation resend_one_time_passcode, "ResendOneTimePasscode", ::AWS::Organizations::ResendOneTimePasscodeRequest, ::AWS::Organizations::ResendOneTimePasscodeResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, ConstraintViolationException, HandshakeNotFoundException, InvalidInputException, OneTimePasscodeResendCooldownException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Adds one or more tags to the specified resource.
    #
    # Currently, you can attach tags to the following resources in
    # Organizations.
    #
    # - Amazon Web Services account
    # - Organization root
    # - Organizational unit (OU)
    # - Policy (any type)
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation tag_resource, "TagResource", ::AWS::Organizations::TagResourceRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, InvalidInputException, ServiceException, TargetNotFoundException, TooManyRequestsException]

    # Ends a transfer. A *transfer* is an arrangement between two management
    # accounts where one account designates the other with specified
    # responsibilities for their organization.
    #
    # When a transfer ends, Organizations publishes a
    # `ResponsibilityTransferTerminated` service event to CloudTrail. Each
    # affected account receives this event, including upstream participants
    # such as distributors in a chained transfer. For an example log entry,
    # see [Example log entries:
    # TerminateResponsibilityTransfer](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_cloudtrail-integration.html#Log-entries-terminate-responsibility-transfer)
    # in the *Organizations User Guide*.
    json_operation terminate_responsibility_transfer, "TerminateResponsibilityTransfer", ::AWS::Organizations::TerminateResponsibilityTransferRequest, ::AWS::Organizations::TerminateResponsibilityTransferResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, InvalidInputException, InvalidResponsibilityTransferTransitionException, ResponsibilityTransferAlreadyInStatusException, ResponsibilityTransferNotFoundException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException],
      traits: {response_contains_sensitive: true}

    # Removes any tags with the specified keys from the specified resource.
    #
    # You can attach tags to the following resources in Organizations.
    #
    # - Amazon Web Services account
    # - Organization root
    # - Organizational unit (OU)
    # - Policy (any type)
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation untag_resource, "UntagResource", ::AWS::Organizations::UntagResourceRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, InvalidInputException, ServiceException, TargetNotFoundException, TooManyRequestsException]

    # Renames the specified organizational unit (OU). The ID and ARN don't
    # change. The child OUs and accounts remain in place, and any attached
    # policies of the OU remain attached.
    #
    # You can only call this operation from the management account.
    json_operation update_organizational_unit, "UpdateOrganizationalUnit", ::AWS::Organizations::UpdateOrganizationalUnitRequest, ::AWS::Organizations::UpdateOrganizationalUnitResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, DuplicateOrganizationalUnitException, InvalidInputException, OrganizationalUnitNotFoundException, ServiceException, TooManyRequestsException]

    # Updates an existing policy with a new name, description, or content.
    # If you don't supply any parameter, that value remains unchanged. You
    # can't change a policy's type.
    #
    # You can only call this operation from the management account or a
    # member account that is a delegated administrator.
    json_operation update_policy, "UpdatePolicy", ::AWS::Organizations::UpdatePolicyRequest, ::AWS::Organizations::UpdatePolicyResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConcurrentModificationException, ConstraintViolationException, DuplicatePolicyException, InvalidInputException, MalformedPolicyDocumentException, PolicyChangesInProgressException, PolicyNotFoundException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException]

    # Updates a transfer. A *transfer* is the arrangement between two
    # management accounts where one account designates the other with
    # specified responsibilities for their organization.
    #
    # You can update the name assigned to a transfer.
    json_operation update_responsibility_transfer, "UpdateResponsibilityTransfer", ::AWS::Organizations::UpdateResponsibilityTransferRequest, ::AWS::Organizations::UpdateResponsibilityTransferResponse,
      errors: [AccessDeniedException, AWSOrganizationsNotInUseException, ConstraintViolationException, InvalidInputException, ResponsibilityTransferNotFoundException, ServiceException, TooManyRequestsException, UnsupportedAPIEndpointException],
      traits: {response_contains_sensitive: true}

    def list_accounts_pages(input : ListAccountsRequest) : ::Iterator(ListAccountsResponse)
      Paginators::ListAccounts.new(self, input)
    end

    define_kwargs_overload(:list_accounts_pages, ListAccountsRequest, ::Iterator(ListAccountsResponse))

    def list_accounts_each_item(input : ListAccountsRequest) : ::Iterator(Account)
      list_accounts_pages(input).flat_map do |page|
        page.accounts || ::Array(Account?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_accounts_each_item, ListAccountsRequest, ::Iterator(Account))

    def list_accounts_for_parent_pages(input : ListAccountsForParentRequest) : ::Iterator(ListAccountsForParentResponse)
      Paginators::ListAccountsForParent.new(self, input)
    end

    define_kwargs_overload(:list_accounts_for_parent_pages, ListAccountsForParentRequest, ::Iterator(ListAccountsForParentResponse))

    def list_accounts_for_parent_each_item(input : ListAccountsForParentRequest) : ::Iterator(Account)
      list_accounts_for_parent_pages(input).flat_map do |page|
        page.accounts || ::Array(Account?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_accounts_for_parent_each_item, ListAccountsForParentRequest, ::Iterator(Account))

    def list_accounts_with_invalid_effective_policy_pages(input : ListAccountsWithInvalidEffectivePolicyRequest) : ::Iterator(ListAccountsWithInvalidEffectivePolicyResponse)
      Paginators::ListAccountsWithInvalidEffectivePolicy.new(self, input)
    end

    define_kwargs_overload(:list_accounts_with_invalid_effective_policy_pages, ListAccountsWithInvalidEffectivePolicyRequest, ::Iterator(ListAccountsWithInvalidEffectivePolicyResponse))

    def list_accounts_with_invalid_effective_policy_each_item(input : ListAccountsWithInvalidEffectivePolicyRequest) : ::Iterator(Account)
      list_accounts_with_invalid_effective_policy_pages(input).flat_map do |page|
        page.accounts || ::Array(Account?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_accounts_with_invalid_effective_policy_each_item, ListAccountsWithInvalidEffectivePolicyRequest, ::Iterator(Account))

    def list_aws_service_access_for_organization_pages(input : ListAWSServiceAccessForOrganizationRequest) : ::Iterator(ListAWSServiceAccessForOrganizationResponse)
      Paginators::ListAWSServiceAccessForOrganization.new(self, input)
    end

    define_kwargs_overload(:list_aws_service_access_for_organization_pages, ListAWSServiceAccessForOrganizationRequest, ::Iterator(ListAWSServiceAccessForOrganizationResponse))

    def list_aws_service_access_for_organization_each_item(input : ListAWSServiceAccessForOrganizationRequest) : ::Iterator(EnabledServicePrincipal)
      list_aws_service_access_for_organization_pages(input).flat_map do |page|
        page.enabled_service_principals || ::Array(EnabledServicePrincipal?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_aws_service_access_for_organization_each_item, ListAWSServiceAccessForOrganizationRequest, ::Iterator(EnabledServicePrincipal))

    def list_children_pages(input : ListChildrenRequest) : ::Iterator(ListChildrenResponse)
      Paginators::ListChildren.new(self, input)
    end

    define_kwargs_overload(:list_children_pages, ListChildrenRequest, ::Iterator(ListChildrenResponse))

    def list_children_each_item(input : ListChildrenRequest) : ::Iterator(Child)
      list_children_pages(input).flat_map do |page|
        page.children || ::Array(Child?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_children_each_item, ListChildrenRequest, ::Iterator(Child))

    def list_create_account_status_pages(input : ListCreateAccountStatusRequest) : ::Iterator(ListCreateAccountStatusResponse)
      Paginators::ListCreateAccountStatus.new(self, input)
    end

    define_kwargs_overload(:list_create_account_status_pages, ListCreateAccountStatusRequest, ::Iterator(ListCreateAccountStatusResponse))

    def list_create_account_status_each_item(input : ListCreateAccountStatusRequest) : ::Iterator(CreateAccountStatus)
      list_create_account_status_pages(input).flat_map do |page|
        page.create_account_statuses || ::Array(CreateAccountStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_create_account_status_each_item, ListCreateAccountStatusRequest, ::Iterator(CreateAccountStatus))

    def list_delegated_administrators_pages(input : ListDelegatedAdministratorsRequest) : ::Iterator(ListDelegatedAdministratorsResponse)
      Paginators::ListDelegatedAdministrators.new(self, input)
    end

    define_kwargs_overload(:list_delegated_administrators_pages, ListDelegatedAdministratorsRequest, ::Iterator(ListDelegatedAdministratorsResponse))

    def list_delegated_administrators_each_item(input : ListDelegatedAdministratorsRequest) : ::Iterator(DelegatedAdministrator)
      list_delegated_administrators_pages(input).flat_map do |page|
        page.delegated_administrators || ::Array(DelegatedAdministrator?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_delegated_administrators_each_item, ListDelegatedAdministratorsRequest, ::Iterator(DelegatedAdministrator))

    def list_delegated_services_for_account_pages(input : ListDelegatedServicesForAccountRequest) : ::Iterator(ListDelegatedServicesForAccountResponse)
      Paginators::ListDelegatedServicesForAccount.new(self, input)
    end

    define_kwargs_overload(:list_delegated_services_for_account_pages, ListDelegatedServicesForAccountRequest, ::Iterator(ListDelegatedServicesForAccountResponse))

    def list_delegated_services_for_account_each_item(input : ListDelegatedServicesForAccountRequest) : ::Iterator(DelegatedService)
      list_delegated_services_for_account_pages(input).flat_map do |page|
        page.delegated_services || ::Array(DelegatedService?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_delegated_services_for_account_each_item, ListDelegatedServicesForAccountRequest, ::Iterator(DelegatedService))

    def list_effective_policy_validation_errors_pages(input : ListEffectivePolicyValidationErrorsRequest) : ::Iterator(ListEffectivePolicyValidationErrorsResponse)
      Paginators::ListEffectivePolicyValidationErrors.new(self, input)
    end

    define_kwargs_overload(:list_effective_policy_validation_errors_pages, ListEffectivePolicyValidationErrorsRequest, ::Iterator(ListEffectivePolicyValidationErrorsResponse))

    def list_effective_policy_validation_errors_each_item(input : ListEffectivePolicyValidationErrorsRequest) : ::Iterator(EffectivePolicyValidationError)
      list_effective_policy_validation_errors_pages(input).flat_map do |page|
        page.effective_policy_validation_errors || ::Array(EffectivePolicyValidationError?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_effective_policy_validation_errors_each_item, ListEffectivePolicyValidationErrorsRequest, ::Iterator(EffectivePolicyValidationError))

    def list_handshakes_for_account_pages(input : ListHandshakesForAccountRequest) : ::Iterator(ListHandshakesForAccountResponse)
      Paginators::ListHandshakesForAccount.new(self, input)
    end

    define_kwargs_overload(:list_handshakes_for_account_pages, ListHandshakesForAccountRequest, ::Iterator(ListHandshakesForAccountResponse))

    def list_handshakes_for_account_each_item(input : ListHandshakesForAccountRequest) : ::Iterator(Handshake)
      list_handshakes_for_account_pages(input).flat_map do |page|
        page.handshakes || ::Array(Handshake?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_handshakes_for_account_each_item, ListHandshakesForAccountRequest, ::Iterator(Handshake))

    def list_handshakes_for_organization_pages(input : ListHandshakesForOrganizationRequest) : ::Iterator(ListHandshakesForOrganizationResponse)
      Paginators::ListHandshakesForOrganization.new(self, input)
    end

    define_kwargs_overload(:list_handshakes_for_organization_pages, ListHandshakesForOrganizationRequest, ::Iterator(ListHandshakesForOrganizationResponse))

    def list_handshakes_for_organization_each_item(input : ListHandshakesForOrganizationRequest) : ::Iterator(Handshake)
      list_handshakes_for_organization_pages(input).flat_map do |page|
        page.handshakes || ::Array(Handshake?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_handshakes_for_organization_each_item, ListHandshakesForOrganizationRequest, ::Iterator(Handshake))

    def list_organizational_units_for_parent_pages(input : ListOrganizationalUnitsForParentRequest) : ::Iterator(ListOrganizationalUnitsForParentResponse)
      Paginators::ListOrganizationalUnitsForParent.new(self, input)
    end

    define_kwargs_overload(:list_organizational_units_for_parent_pages, ListOrganizationalUnitsForParentRequest, ::Iterator(ListOrganizationalUnitsForParentResponse))

    def list_organizational_units_for_parent_each_item(input : ListOrganizationalUnitsForParentRequest) : ::Iterator(OrganizationalUnit)
      list_organizational_units_for_parent_pages(input).flat_map do |page|
        page.organizational_units || ::Array(OrganizationalUnit?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_organizational_units_for_parent_each_item, ListOrganizationalUnitsForParentRequest, ::Iterator(OrganizationalUnit))

    def list_parents_pages(input : ListParentsRequest) : ::Iterator(ListParentsResponse)
      Paginators::ListParents.new(self, input)
    end

    define_kwargs_overload(:list_parents_pages, ListParentsRequest, ::Iterator(ListParentsResponse))

    def list_parents_each_item(input : ListParentsRequest) : ::Iterator(Parent)
      list_parents_pages(input).flat_map do |page|
        page.parents || ::Array(Parent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_parents_each_item, ListParentsRequest, ::Iterator(Parent))

    def list_policies_pages(input : ListPoliciesRequest) : ::Iterator(ListPoliciesResponse)
      Paginators::ListPolicies.new(self, input)
    end

    define_kwargs_overload(:list_policies_pages, ListPoliciesRequest, ::Iterator(ListPoliciesResponse))

    def list_policies_each_item(input : ListPoliciesRequest) : ::Iterator(PolicySummary)
      list_policies_pages(input).flat_map do |page|
        page.policies || ::Array(PolicySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policies_each_item, ListPoliciesRequest, ::Iterator(PolicySummary))

    def list_policies_for_target_pages(input : ListPoliciesForTargetRequest) : ::Iterator(ListPoliciesForTargetResponse)
      Paginators::ListPoliciesForTarget.new(self, input)
    end

    define_kwargs_overload(:list_policies_for_target_pages, ListPoliciesForTargetRequest, ::Iterator(ListPoliciesForTargetResponse))

    def list_policies_for_target_each_item(input : ListPoliciesForTargetRequest) : ::Iterator(PolicySummary)
      list_policies_for_target_pages(input).flat_map do |page|
        page.policies || ::Array(PolicySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policies_for_target_each_item, ListPoliciesForTargetRequest, ::Iterator(PolicySummary))

    def list_roots_pages(input : ListRootsRequest) : ::Iterator(ListRootsResponse)
      Paginators::ListRoots.new(self, input)
    end

    define_kwargs_overload(:list_roots_pages, ListRootsRequest, ::Iterator(ListRootsResponse))

    def list_roots_each_item(input : ListRootsRequest) : ::Iterator(Root)
      list_roots_pages(input).flat_map do |page|
        page.roots || ::Array(Root?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_roots_each_item, ListRootsRequest, ::Iterator(Root))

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

    def list_targets_for_policy_pages(input : ListTargetsForPolicyRequest) : ::Iterator(ListTargetsForPolicyResponse)
      Paginators::ListTargetsForPolicy.new(self, input)
    end

    define_kwargs_overload(:list_targets_for_policy_pages, ListTargetsForPolicyRequest, ::Iterator(ListTargetsForPolicyResponse))

    def list_targets_for_policy_each_item(input : ListTargetsForPolicyRequest) : ::Iterator(PolicyTargetSummary)
      list_targets_for_policy_pages(input).flat_map do |page|
        page.targets || ::Array(PolicyTargetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_targets_for_policy_each_item, ListTargetsForPolicyRequest, ::Iterator(PolicyTargetSummary))
    OPERATIONS = {
      {name: :accept_handshake, input: AcceptHandshakeRequest, output: AcceptHandshakeResponse, kind: :request},
      {name: :attach_policy, input: AttachPolicyRequest, output: Nil, kind: :request},
      {name: :cancel_handshake, input: CancelHandshakeRequest, output: CancelHandshakeResponse, kind: :request},
      {name: :close_account, input: CloseAccountRequest, output: Nil, kind: :request},
      {name: :create_account, input: CreateAccountRequest, output: CreateAccountResponse, kind: :request},
      {name: :create_gov_cloud_account, input: CreateGovCloudAccountRequest, output: CreateGovCloudAccountResponse, kind: :request},
      {name: :create_organization, input: CreateOrganizationRequest, output: CreateOrganizationResponse, kind: :request},
      {name: :create_organizational_unit, input: CreateOrganizationalUnitRequest, output: CreateOrganizationalUnitResponse, kind: :request},
      {name: :create_policy, input: CreatePolicyRequest, output: CreatePolicyResponse, kind: :request},
      {name: :decline_handshake, input: DeclineHandshakeRequest, output: DeclineHandshakeResponse, kind: :request},
      {name: :delete_organization, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :delete_organizational_unit, input: DeleteOrganizationalUnitRequest, output: Nil, kind: :request},
      {name: :delete_policy, input: DeletePolicyRequest, output: Nil, kind: :request},
      {name: :delete_resource_policy, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :deregister_delegated_administrator, input: DeregisterDelegatedAdministratorRequest, output: Nil, kind: :request},
      {name: :describe_account, input: DescribeAccountRequest, output: DescribeAccountResponse, kind: :request},
      {name: :describe_create_account_status, input: DescribeCreateAccountStatusRequest, output: DescribeCreateAccountStatusResponse, kind: :request},
      {name: :describe_effective_policy, input: DescribeEffectivePolicyRequest, output: DescribeEffectivePolicyResponse, kind: :request},
      {name: :describe_handshake, input: DescribeHandshakeRequest, output: DescribeHandshakeResponse, kind: :request},
      {name: :describe_organization, input: ::Nil, output: DescribeOrganizationResponse, kind: :unit_input},
      {name: :describe_organizational_unit, input: DescribeOrganizationalUnitRequest, output: DescribeOrganizationalUnitResponse, kind: :request},
      {name: :describe_policy, input: DescribePolicyRequest, output: DescribePolicyResponse, kind: :request},
      {name: :describe_resource_policy, input: ::Nil, output: DescribeResourcePolicyResponse, kind: :unit_input},
      {name: :describe_responsibility_transfer, input: DescribeResponsibilityTransferRequest, output: DescribeResponsibilityTransferResponse, kind: :request},
      {name: :detach_policy, input: DetachPolicyRequest, output: Nil, kind: :request},
      {name: :disable_aws_service_access, input: DisableAWSServiceAccessRequest, output: Nil, kind: :request},
      {name: :disable_policy_type, input: DisablePolicyTypeRequest, output: DisablePolicyTypeResponse, kind: :request},
      {name: :enable_all_features, input: EnableAllFeaturesRequest, output: EnableAllFeaturesResponse, kind: :request},
      {name: :enable_aws_service_access, input: EnableAWSServiceAccessRequest, output: Nil, kind: :request},
      {name: :enable_policy_type, input: EnablePolicyTypeRequest, output: EnablePolicyTypeResponse, kind: :request},
      {name: :invite_account_to_organization, input: InviteAccountToOrganizationRequest, output: InviteAccountToOrganizationResponse, kind: :request},
      {name: :invite_organization_to_transfer_responsibility, input: InviteOrganizationToTransferResponsibilityRequest, output: InviteOrganizationToTransferResponsibilityResponse, kind: :request},
      {name: :leave_organization, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :list_accounts, input: ListAccountsRequest, output: ListAccountsResponse, kind: :request},
      {name: :list_accounts_for_parent, input: ListAccountsForParentRequest, output: ListAccountsForParentResponse, kind: :request},
      {name: :list_accounts_with_invalid_effective_policy, input: ListAccountsWithInvalidEffectivePolicyRequest, output: ListAccountsWithInvalidEffectivePolicyResponse, kind: :request},
      {name: :list_aws_service_access_for_organization, input: ListAWSServiceAccessForOrganizationRequest, output: ListAWSServiceAccessForOrganizationResponse, kind: :request},
      {name: :list_children, input: ListChildrenRequest, output: ListChildrenResponse, kind: :request},
      {name: :list_create_account_status, input: ListCreateAccountStatusRequest, output: ListCreateAccountStatusResponse, kind: :request},
      {name: :list_delegated_administrators, input: ListDelegatedAdministratorsRequest, output: ListDelegatedAdministratorsResponse, kind: :request},
      {name: :list_delegated_services_for_account, input: ListDelegatedServicesForAccountRequest, output: ListDelegatedServicesForAccountResponse, kind: :request},
      {name: :list_effective_policy_validation_errors, input: ListEffectivePolicyValidationErrorsRequest, output: ListEffectivePolicyValidationErrorsResponse, kind: :request},
      {name: :list_handshakes_for_account, input: ListHandshakesForAccountRequest, output: ListHandshakesForAccountResponse, kind: :request},
      {name: :list_handshakes_for_organization, input: ListHandshakesForOrganizationRequest, output: ListHandshakesForOrganizationResponse, kind: :request},
      {name: :list_inbound_responsibility_transfers, input: ListInboundResponsibilityTransfersRequest, output: ListInboundResponsibilityTransfersResponse, kind: :request},
      {name: :list_organizational_units_for_parent, input: ListOrganizationalUnitsForParentRequest, output: ListOrganizationalUnitsForParentResponse, kind: :request},
      {name: :list_outbound_responsibility_transfers, input: ListOutboundResponsibilityTransfersRequest, output: ListOutboundResponsibilityTransfersResponse, kind: :request},
      {name: :list_parents, input: ListParentsRequest, output: ListParentsResponse, kind: :request},
      {name: :list_policies, input: ListPoliciesRequest, output: ListPoliciesResponse, kind: :request},
      {name: :list_policies_for_target, input: ListPoliciesForTargetRequest, output: ListPoliciesForTargetResponse, kind: :request},
      {name: :list_roots, input: ListRootsRequest, output: ListRootsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_targets_for_policy, input: ListTargetsForPolicyRequest, output: ListTargetsForPolicyResponse, kind: :request},
      {name: :move_account, input: MoveAccountRequest, output: Nil, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :register_delegated_administrator, input: RegisterDelegatedAdministratorRequest, output: Nil, kind: :request},
      {name: :remove_account_from_organization, input: RemoveAccountFromOrganizationRequest, output: Nil, kind: :request},
      {name: :resend_one_time_passcode, input: ResendOneTimePasscodeRequest, output: ResendOneTimePasscodeResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :terminate_responsibility_transfer, input: TerminateResponsibilityTransferRequest, output: TerminateResponsibilityTransferResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_organizational_unit, input: UpdateOrganizationalUnitRequest, output: UpdateOrganizationalUnitResponse, kind: :request},
      {name: :update_policy, input: UpdatePolicyRequest, output: UpdatePolicyResponse, kind: :request},
      {name: :update_responsibility_transfer, input: UpdateResponsibilityTransferRequest, output: UpdateResponsibilityTransferResponse, kind: :request},
    }
  end
end
