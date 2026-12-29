require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Organizations
  struct AWSOrganizationsNotInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Your account isn't a member of an organization. To make this request,
  # you must use the credentials of an account that belongs to an
  # organization.
  class AWSOrganizationsNotInUseException < ServiceError
    json_error AWSOrganizationsNotInUseExceptionPayload, message: message, message_key: "Message"
  end

  class AcceptHandshakeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the handshake that you want to accept.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for handshake ID
    # string requires "h-" followed by from 8 to 32 lowercase letters or
    # digits.
    member handshake_id : ::String, "HandshakeId", required: true

    # The one-time passcode that we sent to the primary email address of the
    # invited account. Required only when the handshake's `Resources`
    # includes a `VERIFICATION_METHOD` entry with the value
    # `ONE_TIME_PASSCODE`. If you requested a new passcode, specify the most
    # recent one. If you specify this parameter for a handshake that doesn't
    # require a passcode, the operation fails with
    # `ConstraintViolationException` and the reason
    # `ONE_TIME_PASSCODE_NOT_APPLICABLE`.
    member one_time_passcode : ::String, "OneTimePasscode"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " handshake_id="
      @handshake_id.inspect(io)
      io << ", one_time_passcode="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AcceptHandshakeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `Handshake` object. Contains details for the handshake.
    member handshake : AWS::Organizations::Handshake, "Handshake"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " handshake="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You don't have permissions to perform the requested operation. The user
  # or role that is making the request must have at least one IAM
  # permissions policy attached that grants the required permissions. For
  # more information, see [Access
  # Management](https://docs.aws.amazon.com/IAM/latest/UserGuide/access.html)
  # in the *IAM User Guide*.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  struct AccessDeniedForDependencyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member reason : (AWS::Organizations::AccessDeniedForDependencyExceptionReason | ::String), "Reason", converter: AWS::Organizations::Converters::AccessDeniedForDependencyExceptionReason

    define_shape_methods
  end

  # The operation that you attempted requires you to have the
  # `iam:CreateServiceLinkedRole` for `organizations.amazonaws.com`
  # permission so that Organizations can create the required service-linked
  # role. You don't have that permission.
  class AccessDeniedForDependencyException < ServiceError
    json_error AccessDeniedForDependencyExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Organizations::AccessDeniedForDependencyExceptionReason, AccessDeniedForDependencyExceptionReason,
    {AccessDeniedDuringCreateServiceLinkedRole, "ACCESS_DENIED_DURING_CREATE_SERVICE_LINKED_ROLE", ""},
  )

  # Contains information about an Amazon Web Services account that is a
  # member of an organization.
  class Account
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier (ID) of the account.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for an account ID
    # string requires exactly 12 digits.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the account.
    #
    # For more information about ARNs in Organizations, see [ARN Formats
    # Supported by
    # Organizations](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsorganizations.html#awsorganizations-resources-for-iam-policies)
    # in the *Amazon Web Services Service Authorization Reference*.
    member arn : ::String, "Arn"

    # The email address associated with the Amazon Web Services account.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for this
    # parameter is a string of characters that represents a standard
    # internet email address.
    member email : ::String, "Email"

    # The friendly name of the account.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) that is used to
    # validate this parameter is a string of any of the characters in the
    # ASCII character range.
    member name : ::String, "Name"

    # The status of the account in the organization.
    #
    # **Important:**
    #
    # The `Status` parameter in the `Account` object will be retired on
    # September 9, 2026. Although both the account `State` and account
    # `Status` parameters are currently available in the Organizations APIs
    # (`DescribeAccount`, `ListAccounts`, `ListAccountsForParent`), we
    # recommend that you update your scripts or other code to use the
    # `State` parameter instead of `Status` before September 9, 2026.
    member status : (AWS::Organizations::AccountStatus | ::String), "Status", converter: AWS::Organizations::Converters::AccountStatus

    # Each state represents a specific phase in the account lifecycle. Use
    # this information to manage account access, automate workflows, or
    # trigger actions based on account state changes.
    #
    # For more information about account states and their implications, see
    # [Monitor the state of your Amazon Web Services
    # accounts](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_account_state.html)
    # in the *Organizations User Guide*.
    member state : (AWS::Organizations::AccountState | ::String), "State", converter: AWS::Organizations::Converters::AccountState

    # The paths in the organization where the account exists.
    member paths : ::Array(::String), "Paths"

    # The method by which the account joined the organization.
    member joined_method : (AWS::Organizations::AccountJoinedMethod | ::String), "JoinedMethod", converter: AWS::Organizations::Converters::AccountJoinedMethod

    # The date the account became a part of the organization.
    member joined_timestamp : ::Time, "JoinedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", paths="
      @paths.inspect(io)
      io << ", joined_method="
      @joined_method.inspect(io)
      io << ", joined_timestamp="
      @joined_timestamp.inspect(io)
      io << ">"
    end
  end

  struct AccountAlreadyClosedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You attempted to close an account that is already closed.
  class AccountAlreadyClosedException < ServiceError
    json_error AccountAlreadyClosedExceptionPayload, message: message, message_key: "Message"
  end

  struct AccountAlreadyRegisteredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified account is already a delegated administrator for this
  # Amazon Web Services service.
  class AccountAlreadyRegisteredException < ServiceError
    json_error AccountAlreadyRegisteredExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Organizations::AccountJoinedMethod, AccountJoinedMethod,
    {Invited, "INVITED", ""},
    {Created, "CREATED", ""},
  )

  struct AccountNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can't find an Amazon Web Services account with the `AccountId` that
  # you specified, or the account whose credentials you used to make this
  # request isn't a member of an organization.
  class AccountNotFoundException < ServiceError
    json_error AccountNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct AccountNotRegisteredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified account is not a delegated administrator for this Amazon
  # Web Services service.
  class AccountNotRegisteredException < ServiceError
    json_error AccountNotRegisteredExceptionPayload, message: message, message_key: "Message"
  end

  struct AccountOwnerNotVerifiedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You can't invite an existing account to your organization until you
  # verify that you own the email address associated with the management
  # account. For more information, see [Email address
  # verification](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_create.html#about-email-verification)
  # in the *Organizations User Guide*.
  class AccountOwnerNotVerifiedException < ServiceError
    json_error AccountOwnerNotVerifiedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Organizations::AccountState, AccountState,
    {PendingActivation, "PENDING_ACTIVATION", ""},
    {Active, "ACTIVE", ""},
    {Suspended, "SUSPENDED", ""},
    {PendingClosure, "PENDING_CLOSURE", ""},
    {Closed, "CLOSED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Organizations::AccountStatus, AccountStatus,
    {Active, "ACTIVE", ""},
    {Suspended, "SUSPENDED", ""},
    {PendingClosure, "PENDING_CLOSURE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Organizations::ActionType, ActionType,
    {InviteAccountToOrganization, "INVITE", ""},
    {EnableAllFeatures, "ENABLE_ALL_FEATURES", ""},
    {ApproveAllFeatures, "APPROVE_ALL_FEATURES", ""},
    {AddOrganizationsServiceLinkedRole, "ADD_ORGANIZATIONS_SERVICE_LINKED_ROLE", ""},
    {TransferResponsibility, "TRANSFER_RESPONSIBILITY", ""},
  )

  struct AlreadyInOrganizationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # This account is already a member of an organization. An account can
  # belong to only one organization at a time.
  class AlreadyInOrganizationException < ServiceError
    json_error AlreadyInOrganizationExceptionPayload, message: message, message_key: "Message"
  end

  class AttachPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the policy that you want to attach to the target. You can get
    # the ID for the policy by calling the ListPolicies operation.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a policy ID
    # string requires "p-" followed by from 8 to 128 lowercase or uppercase
    # letters, digits, or the underscore character (_).
    member policy_id : ::String, "PolicyId", required: true

    # **Required.**
    # ID for the root, OU, or account that you want to attach the policy to.
    # You can get the ID by calling the ListRoots,
    # ListOrganizationalUnitsForParent, or ListAccounts operations.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a target ID
    # string requires one of the following:
    #
    # - **Root** - A string that begins with "r-" followed by from 4 to 32
    #   lowercase letters or digits.
    # - **Account** - A string that consists of exactly 12 digits.
    # - **Organizational unit (OU)** - A string that begins with "ou-"
    #   followed by from 4 to 32 lowercase letters or digits (the ID of the
    #   root that the OU is in). This string is followed by a second "-"
    #   dash and from 8 to 32 additional lowercase letters or digits.
    member target_id : ::String, "TargetId", required: true

    define_shape_methods
  end

  class CancelHandshakeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the handshake that you want to cancel. You can get the ID from
    # the ListHandshakesForOrganization operation.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for handshake ID
    # string requires "h-" followed by from 8 to 32 lowercase letters or
    # digits.
    member handshake_id : ::String, "HandshakeId", required: true

    define_shape_methods
  end

  class CancelHandshakeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `Handshake` object. Contains for the handshake that you canceled.
    member handshake : AWS::Organizations::Handshake, "Handshake"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " handshake="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains a list of child entities, either OUs or accounts.
  class Child
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier (ID) of this child entity.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a child ID
    # string requires one of the following:
    #
    # - **Account** - A string that consists of exactly 12 digits.
    # - **Organizational unit (OU)** - A string that begins with "ou-"
    #   followed by from 4 to 32 lowercase letters or digits (the ID of the
    #   root that contains the OU). This string is followed by a second "-"
    #   dash and from 8 to 32 additional lowercase letters or digits.
    member id : ::String, "Id"

    # The type of this child entity.
    member type_ : (AWS::Organizations::ChildType | ::String), "Type", converter: AWS::Organizations::Converters::ChildType

    define_shape_methods
  end

  struct ChildNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can't find an organizational unit (OU) or Amazon Web Services account
  # with the `ChildId` that you specified.
  class ChildNotFoundException < ServiceError
    json_error ChildNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Organizations::ChildType, ChildType,
    {Account, "ACCOUNT", ""},
    {OrganizationalUnit, "ORGANIZATIONAL_UNIT", ""},
  )

  class CloseAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Retrieves the Amazon Web Services account Id for the current
    # `CloseAccount` API request.
    member account_id : ::String, "AccountId", required: true

    define_shape_methods
  end

  struct ConcurrentModificationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The target of the operation is currently being modified by a different
  # request. Try again later.
  class ConcurrentModificationException < ServiceError
    json_error ConcurrentModificationExceptionPayload, message: message, message_key: "Message"
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed because it conflicts with the current state of the
  # specified resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  struct ConstraintViolationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member reason : (AWS::Organizations::ConstraintViolationExceptionReason | ::String), "Reason", converter: AWS::Organizations::Converters::ConstraintViolationExceptionReason

    define_shape_methods
  end

  # Performing this operation violates a minimum or maximum value limit. For
  # example, attempting to remove the last service control policy (SCP) from
  # an OU or root, inviting or creating too many accounts to the
  # organization, or attaching too many policies to an account, OU, or root.
  # This exception includes a reason that contains additional information
  # about the violated limit:
  #
  # **Note:**
  #
  # Some of the reasons in the following list might not be applicable to
  # this specific API or operation.
  #
  # - ACCOUNT_CANNOT_LEAVE_ORGANIZATION: You attempted to remove the
  #   management account from the organization. You can't remove the
  #   management account. Instead, after you remove all member accounts,
  #   delete the organization itself.
  # - ACCOUNT_CANNOT_LEAVE_WITHOUT_PHONE_VERIFICATION: You attempted to
  #   remove an account from the organization that doesn't yet have enough
  #   information to exist as a standalone account. This account requires
  #   you to first complete phone verification. Follow the steps at
  #   [Removing a member account from your
  #   organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_remove.html#orgs_manage_accounts_remove-from-master)
  #   in the *Organizations User Guide*.
  # - ACCOUNT_CREATION_RATE_LIMIT_EXCEEDED: You attempted to exceed the
  #   number of accounts that can be in progress at a time.
  # - ACCOUNT_CREATION_NOT_COMPLETE: Your account setup isn't complete or
  #   your account isn't fully active. You must complete the account setup
  #   before you create an organization.
  # - ACCOUNT_NOT_ACTIVE_FOR_TRANSFER_RESPONSIBILITY: Your account setup
  #   isn't complete or your account isn't fully active to invite or accept
  #   a Billing Transfer invitation.
  # - ACTIVE_RESPONSIBILITY_TRANSFER_PROCESS: You cannot delete organization
  #   due to an ongoing responsibility transfer process. For example, a
  #   pending invitation or an in-progress transfer. To delete the
  #   organization, you must resolve the current transfer process.
  # - ACCOUNT_NUMBER_LIMIT_EXCEEDED: You attempted to exceed the limit on
  #   the number of accounts in an organization. If you need more accounts,
  #   contact [Amazon Web Services
  #   Support](https://console.aws.amazon.com/support/home#/) to request an
  #   increase in your limit. Or the number of invitations that you tried to
  #   send would cause you to exceed the limit of accounts in your
  #   organization. Send fewer invitations or contact Amazon Web Services
  #   Support to request an increase in the number of accounts. Deleted and
  #   closed accounts still count toward your limit. If you get this
  #   exception when running a command immediately after creating the
  #   organization, wait one hour and try again. After an hour, if the
  #   command continues to fail with this error, contact [Amazon Web
  #   Services Support](https://console.aws.amazon.com/support/home#/).
  # - ALL_FEATURES_MIGRATION_ORGANIZATION_SIZE_LIMIT_EXCEEDED: Your
  #   organization has more than 5000 accounts, and you can only use the
  #   standard migration process for organizations with less than 5000
  #   accounts. Use the assisted migration process to enable all features
  #   mode, or create a support case for assistance if you are unable to use
  #   assisted migration.
  # - CANNOT_REGISTER_SUSPENDED_ACCOUNT_AS_DELEGATED_ADMINISTRATOR: You
  #   cannot register a suspended account as a delegated administrator.
  # - CANNOT_REGISTER_MASTER_AS_DELEGATED_ADMINISTRATOR: You attempted to
  #   register the management account of the organization as a delegated
  #   administrator for an Amazon Web Services service integrated with
  #   Organizations. You can designate only a member account as a delegated
  #   administrator.
  # - CANNOT_CLOSE_MANAGEMENT_ACCOUNT: You attempted to close the management
  #   account. To close the management account for the organization, you
  #   must first either remove or close all member accounts in the
  #   organization. Follow standard account closure process using root
  #   credentials.​
  # - CANNOT_REMOVE_DELEGATED_ADMINISTRATOR_FROM_ORG: You attempted to
  #   remove an account that is registered as a delegated administrator for
  #   a service integrated with your organization. To complete this
  #   operation, you must first deregister this account as a delegated
  #   administrator.
  # - CLOSE_ACCOUNT_QUOTA_EXCEEDED: You have exceeded close account quota
  #   for the past 30 days.
  # - CLOSE_ACCOUNT_REQUESTS_LIMIT_EXCEEDED: You attempted to exceed the
  #   number of accounts that you can close at a time. ​
  # - CREATE_ORGANIZATION_IN_BILLING_MODE_UNSUPPORTED_REGION: To create an
  #   organization in the specified region, you must enable all features
  #   mode.
  # - DELEGATED_ADMINISTRATOR_EXISTS_FOR_THIS_SERVICE: You attempted to
  #   register an Amazon Web Services account as a delegated administrator
  #   for an Amazon Web Services service that already has a delegated
  #   administrator. To complete this operation, you must first deregister
  #   any existing delegated administrators for this service.
  # - EMAIL_VERIFICATION_CODE_EXPIRED: The email verification code is only
  #   valid for a limited period of time. You must resubmit the request and
  #   generate a new verification code.
  # - HANDSHAKE_RATE_LIMIT_EXCEEDED: You attempted to exceed the number of
  #   handshakes that you can send in one day.
  # - INVALID_PAYMENT_INSTRUMENT: You cannot remove an account because no
  #   supported payment method is associated with the account. Amazon Web
  #   Services does not support cards issued by financial institutions in
  #   Russia or Belarus. For more information, see [Managing your Amazon Web
  #   Services
  #   payments](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/manage-general.html).
  # - INVALID_RESOURCE_STATE: The resource isn't in a valid state for this
  #   request. For example, you can't request a one-time passcode for a
  #   handshake that isn't in the OPEN state.
  # - MASTER_ACCOUNT_ADDRESS_DOES_NOT_MATCH_MARKETPLACE: To create an
  #   account in this organization, you first must migrate the
  #   organization's management account to the marketplace that corresponds
  #   to the management account's address. All accounts in an organization
  #   must be associated with the same marketplace.
  # - MASTER_ACCOUNT_MISSING_BUSINESS_LICENSE: Applies only to the Amazon
  #   Web Services Regions in China. To create an organization, the master
  #   must have a valid business license. For more information, contact
  #   customer support.
  # - MASTER_ACCOUNT_MISSING_CONTACT_INFO: To complete this operation, you
  #   must first provide a valid contact address and phone number for the
  #   management account. Then try the operation again.
  # - MASTER_ACCOUNT_NOT_GOVCLOUD_ENABLED: To complete this operation, the
  #   management account must have an associated account in the Amazon Web
  #   Services GovCloud (US-West) Region. For more information, see
  #   [Organizations](https://docs.aws.amazon.com/govcloud-us/latest/UserGuide/govcloud-organizations.html)
  #   in the *Amazon Web Services GovCloud User Guide*.
  # - MASTER_ACCOUNT_PAYMENT_INSTRUMENT_REQUIRED: To create an organization
  #   with this management account, you first must associate a valid payment
  #   instrument, such as a credit card, with the account. For more
  #   information, see [Considerations before removing an account from an
  #   organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_account-before-remove.html)
  #   in the *Organizations User Guide*.
  # - MAX_DELEGATED_ADMINISTRATORS_FOR_SERVICE_LIMIT_EXCEEDED: You attempted
  #   to register more delegated administrators than allowed for the service
  #   principal.
  # - MAX_POLICY_TYPE_ATTACHMENT_LIMIT_EXCEEDED: You attempted to exceed the
  #   number of policies of a certain type that can be attached to an entity
  #   at one time.
  # - MAX_TAG_LIMIT_EXCEEDED: You have exceeded the number of tags allowed
  #   on this resource.
  # - MEMBER_ACCOUNT_PAYMENT_INSTRUMENT_REQUIRED: To complete this operation
  #   with this member account, you first must associate a valid payment
  #   instrument, such as a credit card, with the account. For more
  #   information, see [Considerations before removing an account from an
  #   organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_account-before-remove.html)
  #   in the *Organizations User Guide*.
  # - MIN_POLICY_TYPE_ATTACHMENT_LIMIT_EXCEEDED: You attempted to detach a
  #   policy from an entity that would cause the entity to have fewer than
  #   the minimum number of policies of a certain type required.
  # - ONE_TIME_PASSCODE_ATTEMPTS_EXCEEDED: Too many incorrect one-time
  #   passcode attempts. Request a new passcode with
  #   `ResendOneTimePasscode`, and then try again.
  # - ONE_TIME_PASSCODE_EXPIRED: The one-time passcode expired. A passcode
  #   is valid for 15 minutes. Request a new passcode with
  #   `ResendOneTimePasscode`, and then try again.
  # - ONE_TIME_PASSCODE_INVALID: The one-time passcode doesn't match. Check
  #   the passcode in the most recent email, and then try again.
  # - ONE_TIME_PASSCODE_NOT_APPLICABLE: One-time passcodes don't apply to
  #   this resource.
  # - ONE_TIME_PASSCODE_REQUIRED: This operation requires a one-time
  #   passcode. In the `OneTimePasscode` parameter, specify the passcode
  #   that we sent to the primary email address of the account.
  # - ONE_TIME_PASSCODE_RESEND_LIMIT_EXCEEDED: You requested the maximum
  #   number of new one-time passcodes for this resource. For next steps,
  #   see the *Organizations User Guide*.
  # - ORGANIZATION_NOT_IN_ALL_FEATURES_MODE: You attempted to perform an
  #   operation that requires the organization to be configured to support
  #   all features. An organization that supports only consolidated billing
  #   features can't perform this operation.
  # - OU_DEPTH_LIMIT_EXCEEDED: You attempted to create an OU tree that is
  #   too many levels deep.
  # - OU_NUMBER_LIMIT_EXCEEDED: You attempted to exceed the number of OUs
  #   that you can have in an organization.
  # - POLICY_CONTENT_LIMIT_EXCEEDED: You attempted to create a policy that
  #   is larger than the maximum size.
  # - POLICY_NUMBER_LIMIT_EXCEEDED: You attempted to exceed the number of
  #   policies that you can have in an organization.
  # - POLICY_TYPE_ENABLED_FOR_THIS_SERVICE: You attempted to disable service
  #   access before you disabled the policy type (for example,
  #   SECURITYHUB_POLICY). To complete this operation, you must first
  #   disable the policy type.
  # - RESPONSIBILITY_TRANSFER_MAX_INBOUND_QUOTA_VIOLATION: You have exceeded
  #   your inbound transfers limit.
  # - RESPONSIBILITY_TRANSFER_MAX_LEVEL_VIOLATION: You have exceeded the
  #   maximum length of your transfer chain.
  # - RESPONSIBILITY_TRANSFER_MAX_OUTBOUND_QUOTA_VIOLATION: You have
  #   exceeded your outbound transfers limit.
  # - RESPONSIBILITY_TRANSFER_MAX_TRANSFERS_QUOTA_VIOLATION: You have
  #   exceeded the maximum number of inbound transfers allowed in a transfer
  #   chain.
  # - SERVICE_ACCESS_NOT_ENABLED: You attempted to register a delegated
  #   administrator before you enabled service access. Call the
  #   `EnableAWSServiceAccess` API first.
  # - You attempted to enable a policy type before you enabled service
  #   access. Call the `EnableAWSServiceAccess` API first.
  #
  # TAG_POLICY_VIOLATION: You attempted to create or update a resource with
  # tags that are not compliant with the tag policy requirements for this
  # account.
  #
  # TRANSFER_RESPONSIBILITY_SOURCE_DELETION_IN_PROGRESS: The source
  # organization cannot accept this transfer invitation because it is marked
  # for deletion.
  #
  # TRANSFER_RESPONSIBILITY_TARGET_DELETION_IN_PROGRESS: The source
  # organization cannot accept this transfer invitation because target
  # organization is marked for deletion.
  #
  # TRANSFER_RESPONSIBILITY_UPDATE_NOT_ALLOWED: You cannot update this
  # transfer because it is no longer active. Transfers that have been
  # withdrawn, declined, expired, or cancelled cannot be modified.
  #
  # UNMET_BILLING_PREREQUISITE: Your current billing configuration is
  # unsupported. Contact Amazon Web Services Support for assistance.
  #
  # UNSUPPORTED_PRICING: Ineligible for Billing Transfer. Your organization
  # is subject to a pricing agreement with Amazon Web Services that Billing
  # Transfer does not support.
  #
  # WAIT_PERIOD_ACTIVE: After you create an Amazon Web Services account, you
  # must wait until at least four days after the account was created.
  # Invited accounts aren't subject to this waiting period.
  class ConstraintViolationException < ServiceError
    json_error ConstraintViolationExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Organizations::ConstraintViolationExceptionReason, ConstraintViolationExceptionReason,
    {AccountNumberLimitExceeded, "ACCOUNT_NUMBER_LIMIT_EXCEEDED", ""},
    {HandshakeRateLimitExceeded, "HANDSHAKE_RATE_LIMIT_EXCEEDED", ""},
    {OuNumberLimitExceeded, "OU_NUMBER_LIMIT_EXCEEDED", ""},
    {OuDepthLimitExceeded, "OU_DEPTH_LIMIT_EXCEEDED", ""},
    {PolicyNumberLimitExceeded, "POLICY_NUMBER_LIMIT_EXCEEDED", ""},
    {PolicyContentLimitExceeded, "POLICY_CONTENT_LIMIT_EXCEEDED", ""},
    {MaxPolicyTypeAttachmentLimitExceeded, "MAX_POLICY_TYPE_ATTACHMENT_LIMIT_EXCEEDED", ""},
    {MinPolicyTypeAttachmentLimitExceeded, "MIN_POLICY_TYPE_ATTACHMENT_LIMIT_EXCEEDED", ""},
    {AccountCannotLeaveOrganization, "ACCOUNT_CANNOT_LEAVE_ORGANIZATION", ""},
    {AccountCannotLeaveWithoutEula, "ACCOUNT_CANNOT_LEAVE_WITHOUT_EULA", ""},
    {AccountCannotLeaveWithoutPhoneVerification, "ACCOUNT_CANNOT_LEAVE_WITHOUT_PHONE_VERIFICATION", ""},
    {MasterAccountPaymentInstrumentRequired, "MASTER_ACCOUNT_PAYMENT_INSTRUMENT_REQUIRED", ""},
    {MemberAccountPaymentInstrumentRequired, "MEMBER_ACCOUNT_PAYMENT_INSTRUMENT_REQUIRED", ""},
    {AccountCreationRateLimitExceeded, "ACCOUNT_CREATION_RATE_LIMIT_EXCEEDED", ""},
    {MasterAccountAddressDoesNotMatchMarketplace, "MASTER_ACCOUNT_ADDRESS_DOES_NOT_MATCH_MARKETPLACE", ""},
    {MasterAccountMissingContactInfo, "MASTER_ACCOUNT_MISSING_CONTACT_INFO", ""},
    {MasterAccountNotGovcloudEnabled, "MASTER_ACCOUNT_NOT_GOVCLOUD_ENABLED", ""},
    {OrganizationNotInAllFeaturesMode, "ORGANIZATION_NOT_IN_ALL_FEATURES_MODE", ""},
    {CreateOrganizationInBillingModeUnsupportedRegion, "CREATE_ORGANIZATION_IN_BILLING_MODE_UNSUPPORTED_REGION", ""},
    {EmailVerificationCodeExpired, "EMAIL_VERIFICATION_CODE_EXPIRED", ""},
    {WaitPeriodActive, "WAIT_PERIOD_ACTIVE", ""},
    {MaxTagLimitExceeded, "MAX_TAG_LIMIT_EXCEEDED", ""},
    {TagPolicyViolation, "TAG_POLICY_VIOLATION", ""},
    {MaxDelegatedAdministratorsForServiceLimitExceeded, "MAX_DELEGATED_ADMINISTRATORS_FOR_SERVICE_LIMIT_EXCEEDED", ""},
    {CannotRegisterMasterAsDelegatedAdministrator, "CANNOT_REGISTER_MASTER_AS_DELEGATED_ADMINISTRATOR", ""},
    {CannotRemoveDelegatedAdministratorFromOrg, "CANNOT_REMOVE_DELEGATED_ADMINISTRATOR_FROM_ORG", ""},
    {DelegatedAdministratorExistsForThisService, "DELEGATED_ADMINISTRATOR_EXISTS_FOR_THIS_SERVICE", ""},
    {PolicyTypeEnabledForThisService, "POLICY_TYPE_ENABLED_FOR_THIS_SERVICE", ""},
    {MasterAccountMissingBusinessLicense, "MASTER_ACCOUNT_MISSING_BUSINESS_LICENSE", ""},
    {CannotCloseManagementAccount, "CANNOT_CLOSE_MANAGEMENT_ACCOUNT", ""},
    {CloseAccountQuotaExceeded, "CLOSE_ACCOUNT_QUOTA_EXCEEDED", ""},
    {CloseAccountRequestsLimitExceeded, "CLOSE_ACCOUNT_REQUESTS_LIMIT_EXCEEDED", ""},
    {ServiceAccessNotEnabled, "SERVICE_ACCESS_NOT_ENABLED", ""},
    {InvalidPaymentInstrument, "INVALID_PAYMENT_INSTRUMENT", ""},
    {AccountCreationNotComplete, "ACCOUNT_CREATION_NOT_COMPLETE", ""},
    {CannotRegisterSuspendedAccountAsDelegatedAdministrator, "CANNOT_REGISTER_SUSPENDED_ACCOUNT_AS_DELEGATED_ADMINISTRATOR", ""},
    {AllFeaturesMigrationOrganizationSizeLimitExceeded, "ALL_FEATURES_MIGRATION_ORGANIZATION_SIZE_LIMIT_EXCEEDED", ""},
    {ResponsibilityTransferMaxLevelViolation, "RESPONSIBILITY_TRANSFER_MAX_LEVEL_VIOLATION", ""},
    {ResponsibilityTransferMaxInboundQuotaViolation, "RESPONSIBILITY_TRANSFER_MAX_INBOUND_QUOTA_VIOLATION", ""},
    {ResponsibilityTransferMaxOutboundQuotaViolation, "RESPONSIBILITY_TRANSFER_MAX_OUTBOUND_QUOTA_VIOLATION", ""},
    {ResponsibilityTransferMaxTransfersQuotaViolation, "RESPONSIBILITY_TRANSFER_MAX_TRANSFERS_QUOTA_VIOLATION", ""},
    {ActiveResponsibilityTransferProcess, "ACTIVE_RESPONSIBILITY_TRANSFER_PROCESS", ""},
    {TransferResponsibilityTargetDeletionInProgress, "TRANSFER_RESPONSIBILITY_TARGET_DELETION_IN_PROGRESS", ""},
    {TransferResponsibilitySourceDeletionInProgress, "TRANSFER_RESPONSIBILITY_SOURCE_DELETION_IN_PROGRESS", ""},
    {UnsupportedPricing, "UNSUPPORTED_PRICING", ""},
    {UnmetBillingPrerequisite, "UNMET_BILLING_PREREQUISITE", ""},
    {AccountNotActiveForTransferResponsibility, "ACCOUNT_NOT_ACTIVE_FOR_TRANSFER_RESPONSIBILITY", ""},
    {TransferResponsibilityUpdateNotAllowed, "TRANSFER_RESPONSIBILITY_UPDATE_NOT_ALLOWED", ""},
    {OneTimePasscodeNotApplicable, "ONE_TIME_PASSCODE_NOT_APPLICABLE", ""},
    {OneTimePasscodeResendLimitExceeded, "ONE_TIME_PASSCODE_RESEND_LIMIT_EXCEEDED", ""},
    {InvalidResourceState, "INVALID_RESOURCE_STATE", ""},
    {OneTimePasscodeRequired, "ONE_TIME_PASSCODE_REQUIRED", ""},
    {OneTimePasscodeInvalid, "ONE_TIME_PASSCODE_INVALID", ""},
    {OneTimePasscodeExpired, "ONE_TIME_PASSCODE_EXPIRED", ""},
    {OneTimePasscodeAttemptsExceeded, "ONE_TIME_PASSCODE_ATTEMPTS_EXCEEDED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Organizations::CreateAccountFailureReason, CreateAccountFailureReason,
    {AccountLimitExceeded, "ACCOUNT_LIMIT_EXCEEDED", ""},
    {EmailAlreadyExists, "EMAIL_ALREADY_EXISTS", ""},
    {InvalidAddress, "INVALID_ADDRESS", ""},
    {InvalidEmail, "INVALID_EMAIL", ""},
    {ConcurrentAccountModification, "CONCURRENT_ACCOUNT_MODIFICATION", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
    {GovcloudAccountAlreadyExists, "GOVCLOUD_ACCOUNT_ALREADY_EXISTS", ""},
    {MissingBusinessValidation, "MISSING_BUSINESS_VALIDATION", ""},
    {FailedBusinessValidation, "FAILED_BUSINESS_VALIDATION", ""},
    {PendingBusinessValidatioNv, "PENDING_BUSINESS_VALIDATION", ""},
    {InvalidIdentityForBusinessValidation, "INVALID_IDENTITY_FOR_BUSINESS_VALIDATION", ""},
    {UnknownBusinessValidation, "UNKNOWN_BUSINESS_VALIDATION", ""},
    {MissingPaymentInstrument, "MISSING_PAYMENT_INSTRUMENT", ""},
    {InvalidPaymentInstrument, "INVALID_PAYMENT_INSTRUMENT", ""},
    {UpdateExistingResourcePolicyWithTagsNotSupported, "UPDATE_EXISTING_RESOURCE_POLICY_WITH_TAGS_NOT_SUPPORTED", ""},
  )

  class CreateAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The email address of the owner to assign to the new member account.
    # This email address must not already be associated with another Amazon
    # Web Services account. You must use a valid email address to complete
    # account creation.
    #
    # The rules for a valid email address:
    #
    # - The address must be a minimum of 6 and a maximum of 64 characters
    #   long.
    # - All characters must be 7-bit ASCII characters.
    # - There must be one and only one @ symbol, which separates the local
    #   name from the domain name.
    # - The local name can't contain any of the following characters:
    #   whitespace, " ' ( ) [ ] : ; , \ | % &
    # - The local name can't begin with a dot (.)
    # - The domain name can consist of only the characters
    #   [a-z],[A-Z],[0-9], hyphen (-), or dot (.)
    # - The domain name can't begin or end with a hyphen (-) or dot (.)
    # - The domain name must contain at least one dot
    #
    # You can't access the root user of the account or remove an account
    # that was created with an invalid email address.
    member email : ::String, "Email", required: true

    # **Required.**
    # The friendly name of the member account.
    member account_name : ::String, "AccountName", required: true

    # The name of an IAM role that Organizations automatically preconfigures
    # in the new member account. This role trusts the management account,
    # allowing users in the management account to assume the role, as
    # permitted by the management account administrator. The role has
    # administrator permissions in the new member account.
    #
    # If you don't specify this parameter, the role name defaults to
    # `OrganizationAccountAccessRole`.
    #
    # For more information about how to use this role to access the member
    # account, see the following links:
    #
    # - [Creating the OrganizationAccountAccessRole in an invited member
    #   account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_access.html#orgs_manage_accounts_create-cross-account-role)
    #   in the *Organizations User Guide*
    # - Steps 2 and 3 in [IAM Tutorial: Delegate access across Amazon Web
    #   Services accounts using IAM
    #   roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/tutorial_cross-account-with-roles.html)
    #   in the *IAM User Guide*
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) that is used to
    # validate this parameter. The pattern can include uppercase letters,
    # lowercase letters, digits with no spaces, and any of the following
    # characters: =,.@-
    member role_name : ::String, "RoleName"

    # If set to `ALLOW`, the new account enables IAM users to access account
    # billing information *if* they have the required permissions. If set to
    # `DENY`, only the root user of the new account can access account
    # billing information. For more information, see [About IAM access to
    # the Billing and Cost Management
    # console](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/grantaccess.html#ControllingAccessWebsite-Activate)
    # in the *Amazon Web Services Billing and Cost Management User Guide*.
    #
    # If you don't specify this parameter, the value defaults to `ALLOW`,
    # and IAM users and roles with the required permissions can access
    # billing information for the new account.
    member iam_user_access_to_billing : (AWS::Organizations::IAMUserAccessToBilling | ::String), "IamUserAccessToBilling", converter: AWS::Organizations::Converters::IAMUserAccessToBilling

    # A list of tags that you want to attach to the newly created account.
    # For each tag in the list, you must specify both a tag key and a value.
    # You can set the value to an empty string, but you can't set it to
    # `null`. For more information about tagging, see [Tagging Organizations
    # resources](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_tagging.html)
    # in the Organizations User Guide.
    #
    # **Note:**
    #
    # If any one of the tags is not valid or if you exceed the maximum
    # allowed number of tags for an account, then the entire request fails
    # and the account is not created.
    member tags : ::Array(AWS::Organizations::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " email="
      io << "[REDACTED]"
      io << ", account_name="
      io << "[REDACTED]"
      io << ", role_name="
      @role_name.inspect(io)
      io << ", iam_user_access_to_billing="
      @iam_user_access_to_billing.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains details about the request to create an
    # account. This response structure might not be fully populated when you
    # first receive it because account creation is an asynchronous process.
    # You can pass the returned `CreateAccountStatus` ID as a parameter to
    # DescribeCreateAccountStatus to get status about the progress of the
    # request at later times. You can also check the CloudTrail log for the
    # `CreateAccountResult` event. For more information, see [Logging and
    # monitoring in
    # Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_security_incident-response.html)
    # in the *Organizations User Guide*.
    member create_account_status : AWS::Organizations::CreateAccountStatus, "CreateAccountStatus"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " create_account_status="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Organizations::CreateAccountState, CreateAccountState,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # Contains the status about a CreateAccount or CreateGovCloudAccount
  # request to create an Amazon Web Services account or an Amazon Web
  # Services GovCloud (US) account in an organization.
  class CreateAccountStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier (ID) that references this request. You get this
    # value from the response of the initial CreateAccount request to create
    # the account.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a create
    # account request ID string requires "car-" followed by from 8 to 32
    # lowercase letters or digits.
    member id : ::String, "Id"

    # The account name given to the account when it was created.
    member account_name : ::String, "AccountName"

    # The status of the asynchronous request to create an Amazon Web
    # Services account.
    member state : (AWS::Organizations::CreateAccountState | ::String), "State", converter: AWS::Organizations::Converters::CreateAccountState

    # The date and time that the request was made for the account creation.
    member requested_timestamp : ::Time, "RequestedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the account was created and the request
    # completed.
    member completed_timestamp : ::Time, "CompletedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # If the account was created successfully, the unique identifier (ID) of
    # the new account.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for an account ID
    # string requires exactly 12 digits.
    member account_id : ::String, "AccountId"

    # If the account was created successfully, the ID for the new account in
    # the Amazon Web Services GovCloud (US) Region.
    member gov_cloud_account_id : ::String, "GovCloudAccountId"

    # If the request failed, a description of the reason for the failure.
    #
    # - ACCOUNT_LIMIT_EXCEEDED: The account couldn't be created because you
    #   reached the limit on the number of accounts in your organization.
    # - CONCURRENT_ACCOUNT_MODIFICATION: You already submitted a request
    #   with the same information.
    # - EMAIL_ALREADY_EXISTS: The account could not be created because
    #   another Amazon Web Services account with that email address already
    #   exists.
    # - FAILED_BUSINESS_VALIDATION: The Amazon Web Services account that
    #   owns your organization failed to receive business license
    #   validation.
    # - GOVCLOUD_ACCOUNT_ALREADY_EXISTS: The account in the Amazon Web
    #   Services GovCloud (US) Region could not be created because this
    #   Region already includes an account with that email address.
    # - IDENTITY_INVALID_BUSINESS_VALIDATION: The Amazon Web Services
    #   account that owns your organization can't complete business license
    #   validation because it doesn't have valid identity data.
    # - INVALID_ADDRESS: The account could not be created because the
    #   address you provided is not valid.
    # - INVALID_EMAIL: The account could not be created because the email
    #   address you provided is not valid.
    # - INVALID_PAYMENT_INSTRUMENT: The Amazon Web Services account that
    #   owns your organization does not have a supported payment method
    #   associated with the account. Amazon Web Services does not support
    #   cards issued by financial institutions in Russia or Belarus. For
    #   more information, see [Managing your Amazon Web Services
    #   payments](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/manage-general.html).
    # - INTERNAL_FAILURE: The account could not be created because of an
    #   internal failure. Try again later. If the problem persists, contact
    #   Amazon Web Services Customer Support.
    # - MISSING_BUSINESS_VALIDATION: The Amazon Web Services account that
    #   owns your organization has not received Business Validation.
    # - MISSING_PAYMENT_INSTRUMENT: You must configure the management
    #   account with a valid payment method, such as a credit card.
    # - PENDING_BUSINESS_VALIDATION: The Amazon Web Services account that
    #   owns your organization is still in the process of completing
    #   business license validation.
    # - UNKNOWN_BUSINESS_VALIDATION: The Amazon Web Services account that
    #   owns your organization has an unknown issue with business license
    #   validation.
    member failure_reason : (AWS::Organizations::CreateAccountFailureReason | ::String), "FailureReason", converter: AWS::Organizations::Converters::CreateAccountFailureReason

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", account_name="
      io << "[REDACTED]"
      io << ", state="
      @state.inspect(io)
      io << ", requested_timestamp="
      @requested_timestamp.inspect(io)
      io << ", completed_timestamp="
      @completed_timestamp.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ", gov_cloud_account_id="
      @gov_cloud_account_id.inspect(io)
      io << ", failure_reason="
      @failure_reason.inspect(io)
      io << ">"
    end
  end

  struct CreateAccountStatusNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can't find an create account request with the
  # `CreateAccountRequestId` that you specified.
  class CreateAccountStatusNotFoundException < ServiceError
    json_error CreateAccountStatusNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  class CreateGovCloudAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the email address of the owner to assign to the new member
    # account in the commercial Region. This email address must not already
    # be associated with another Amazon Web Services account. You must use a
    # valid email address to complete account creation.
    #
    # The rules for a valid email address:
    #
    # - The address must be a minimum of 6 and a maximum of 64 characters
    #   long.
    # - All characters must be 7-bit ASCII characters.
    # - There must be one and only one @ symbol, which separates the local
    #   name from the domain name.
    # - The local name can't contain any of the following characters:
    #   whitespace, " ' ( ) [ ] : ; , \ | % &
    # - The local name can't begin with a dot (.)
    # - The domain name can consist of only the characters
    #   [a-z],[A-Z],[0-9], hyphen (-), or dot (.)
    # - The domain name can't begin or end with a hyphen (-) or dot (.)
    # - The domain name must contain at least one dot
    #
    # You can't access the root user of the account or remove an account
    # that was created with an invalid email address. Like all request
    # parameters for `CreateGovCloudAccount`, the request for the email
    # address for the Amazon Web Services GovCloud (US) account originates
    # from the commercial Region, not from the Amazon Web Services GovCloud
    # (US) Region.
    member email : ::String, "Email", required: true

    # **Required.**
    # The friendly name of the member account.
    #
    # The account name can consist of only the characters [a-z],[A-Z],[0-9],
    # hyphen (-), or dot (.) You can't separate characters with a dash
    # (–).
    member account_name : ::String, "AccountName", required: true

    # (Optional)
    #
    # The name of an IAM role that Organizations automatically preconfigures
    # in the new member accounts in both the Amazon Web Services GovCloud
    # (US) Region and in the commercial Region. This role trusts the
    # management account, allowing users in the management account to assume
    # the role, as permitted by the management account administrator. The
    # role has administrator permissions in the new member account.
    #
    # If you don't specify this parameter, the role name defaults to
    # `OrganizationAccountAccessRole`.
    #
    # For more information about how to use this role to access the member
    # account, see the following links:
    #
    # - [Creating the OrganizationAccountAccessRole in an invited member
    #   account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_access.html#orgs_manage_accounts_create-cross-account-role)
    #   in the *Organizations User Guide*
    # - Steps 2 and 3 in [IAM Tutorial: Delegate access across Amazon Web
    #   Services accounts using IAM
    #   roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/tutorial_cross-account-with-roles.html)
    #   in the *IAM User Guide*
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) that is used to
    # validate this parameter. The pattern can include uppercase letters,
    # lowercase letters, digits with no spaces, and any of the following
    # characters: =,.@-
    member role_name : ::String, "RoleName"

    # If set to `ALLOW`, the new linked account in the commercial Region
    # enables IAM users to access account billing information *if* they have
    # the required permissions. If set to `DENY`, only the root user of the
    # new account can access account billing information. For more
    # information, see [About IAM access to the Billing and Cost Management
    # console](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/grantaccess.html#ControllingAccessWebsite-Activate)
    # in the *Amazon Web Services Billing and Cost Management User Guide*.
    #
    # If you don't specify this parameter, the value defaults to `ALLOW`,
    # and IAM users and roles with the required permissions can access
    # billing information for the new account.
    member iam_user_access_to_billing : (AWS::Organizations::IAMUserAccessToBilling | ::String), "IamUserAccessToBilling", converter: AWS::Organizations::Converters::IAMUserAccessToBilling

    # A list of tags that you want to attach to the newly created account.
    # These tags are attached to the commercial account associated with the
    # GovCloud account, and not to the GovCloud account itself. To add tags
    # to the actual GovCloud account, call the TagResource operation in the
    # GovCloud region after the new GovCloud account exists.
    #
    # For each tag in the list, you must specify both a tag key and a value.
    # You can set the value to an empty string, but you can't set it to
    # `null`. For more information about tagging, see [Tagging Organizations
    # resources](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_tagging.html)
    # in the Organizations User Guide.
    #
    # **Note:**
    #
    # If any one of the tags is not valid or if you exceed the maximum
    # allowed number of tags for an account, then the entire request fails
    # and the account is not created.
    member tags : ::Array(AWS::Organizations::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " email="
      io << "[REDACTED]"
      io << ", account_name="
      io << "[REDACTED]"
      io << ", role_name="
      @role_name.inspect(io)
      io << ", iam_user_access_to_billing="
      @iam_user_access_to_billing.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateGovCloudAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member create_account_status : AWS::Organizations::CreateAccountStatus, "CreateAccountStatus"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " create_account_status="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the feature set supported by the new organization. Each
    # feature set supports different levels of functionality.
    #
    # - `CONSOLIDATED_BILLING`: All member accounts have their bills
    #   consolidated to and paid by the management account. For more
    #   information, see [Consolidated
    #   billing](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#feature-set-cb-only)
    #   in the *Organizations User Guide*. The consolidated billing feature
    #   subset isn't available for organizations in the Amazon Web Services
    #   GovCloud (US) Region.
    # - `ALL`: In addition to all the features supported by the consolidated
    #   billing feature set, the management account can also apply any
    #   policy type to any member account in the organization. For more
    #   information, see [All
    #   features](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#feature-set-all)
    #   in the *Organizations User Guide*.
    member feature_set : (AWS::Organizations::OrganizationFeatureSet | ::String), "FeatureSet", converter: AWS::Organizations::Converters::OrganizationFeatureSet

    define_shape_methods
  end

  class CreateOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains details about the newly created
    # organization.
    member organization : AWS::Organizations::Organization, "Organization"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " organization="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateOrganizationalUnitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the parent root or OU that you want to create the new OU in.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a parent ID
    # string requires one of the following:
    #
    # - **Root** - A string that begins with "r-" followed by from 4 to 32
    #   lowercase letters or digits.
    # - **Organizational unit (OU)** - A string that begins with "ou-"
    #   followed by from 4 to 32 lowercase letters or digits (the ID of the
    #   root that the OU is in). This string is followed by a second "-"
    #   dash and from 8 to 32 additional lowercase letters or digits.
    member parent_id : ::String, "ParentId", required: true

    # **Required.**
    # The friendly name to assign to the new OU.
    member name : ::String, "Name", required: true

    # A list of tags that you want to attach to the newly created OU. For
    # each tag in the list, you must specify both a tag key and a value. You
    # can set the value to an empty string, but you can't set it to `null`.
    # For more information about tagging, see [Tagging Organizations
    # resources](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_tagging.html)
    # in the Organizations User Guide.
    #
    # **Note:**
    #
    # If any one of the tags is not valid or if you exceed the allowed
    # number of tags for an OU, then the entire request fails and the OU is
    # not created.
    member tags : ::Array(AWS::Organizations::Tag), "Tags"

    define_shape_methods
  end

  class CreateOrganizationalUnitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains details about the newly created OU.
    member organizational_unit : AWS::Organizations::OrganizationalUnit, "OrganizationalUnit"

    define_shape_methods
  end

  class CreatePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The policy text content to add to the new policy. The text that you
    # supply must adhere to the rules of the policy type you specify in the
    # `Type` parameter.
    #
    # The maximum size of a policy document depends on the policy's type.
    # For more information, see [Maximum and minimum
    # values](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_reference_limits.html#min-max-values)
    # in the *Organizations User Guide*.
    member content : ::String, "Content", required: true

    # **Required.**
    # An optional description to assign to the policy.
    member description : ::String, "Description", required: true

    # **Required.**
    # The friendly name to assign to the policy.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) that is used to
    # validate this parameter is a string of any of the characters in the
    # ASCII character range.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of policy to create. You can specify one of the following
    # values:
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
    member type_ : (AWS::Organizations::PolicyType | ::String), "Type", converter: AWS::Organizations::Converters::PolicyType, required: true

    # A list of tags that you want to attach to the newly created policy.
    # For each tag in the list, you must specify both a tag key and a value.
    # You can set the value to an empty string, but you can't set it to
    # `null`. For more information about tagging, see [Tagging Organizations
    # resources](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_tagging.html)
    # in the Organizations User Guide.
    #
    # **Note:**
    #
    # If any one of the tags is not valid or if you exceed the allowed
    # number of tags for a policy, then the entire request fails and the
    # policy is not created.
    member tags : ::Array(AWS::Organizations::Tag), "Tags"

    define_shape_methods
  end

  class CreatePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains details about the newly created policy.
    member policy : AWS::Organizations::Policy, "Policy"

    define_shape_methods
  end

  class DeclineHandshakeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the handshake that you want to decline. You can get the ID from
    # the ListHandshakesForAccount operation.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for handshake ID
    # string requires "h-" followed by from 8 to 32 lowercase letters or
    # digits.
    member handshake_id : ::String, "HandshakeId", required: true

    define_shape_methods
  end

  class DeclineHandshakeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `Handshake` object. Contains details for the declined handshake.
    member handshake : AWS::Organizations::Handshake, "Handshake"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " handshake="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about the delegated administrator.
  class DelegatedAdministrator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier (ID) of the delegated administrator's account.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the delegated administrator's
    # account.
    member arn : ::String, "Arn"

    # The email address that is associated with the delegated
    # administrator's Amazon Web Services account.
    member email : ::String, "Email"

    # The friendly name of the delegated administrator's account.
    member name : ::String, "Name"

    # The status of the delegated administrator's account in the
    # organization.
    member status : (AWS::Organizations::AccountStatus | ::String), "Status", converter: AWS::Organizations::Converters::AccountStatus

    # Each state represents a specific phase in the account lifecycle. Use
    # this information to manage account access, automate workflows, or
    # trigger actions based on account state changes.
    #
    # For more information about account states and their implications, see
    # [Monitor the state of your Amazon Web Services
    # accounts](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_account_state.html)
    # in the *Organizations User Guide*.
    member state : (AWS::Organizations::AccountState | ::String), "State", converter: AWS::Organizations::Converters::AccountState

    # The method by which the delegated administrator's account joined the
    # organization.
    member joined_method : (AWS::Organizations::AccountJoinedMethod | ::String), "JoinedMethod", converter: AWS::Organizations::Converters::AccountJoinedMethod

    # The date when the delegated administrator's account became a part of
    # the organization.
    member joined_timestamp : ::Time, "JoinedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The date when the account was made a delegated administrator.
    member delegation_enabled_date : ::Time, "DelegationEnabledDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", joined_method="
      @joined_method.inspect(io)
      io << ", joined_timestamp="
      @joined_timestamp.inspect(io)
      io << ", delegation_enabled_date="
      @delegation_enabled_date.inspect(io)
      io << ">"
    end
  end

  # Contains information about the Amazon Web Services service for which the
  # account is a delegated administrator.
  class DelegatedService
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of an Amazon Web Services service that can request an
    # operation for the specified service. This is typically in the form of
    # a URL, such as: `servicename.amazonaws.com`.
    member service_principal : ::String, "ServicePrincipal"

    # The date that the account became a delegated administrator for this
    # service.
    member delegation_enabled_date : ::Time, "DelegationEnabledDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeleteOrganizationalUnitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the organizational unit that you want to delete. You can get
    # the ID from the ListOrganizationalUnitsForParent operation.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for an
    # organizational unit ID string requires "ou-" followed by from 4 to 32
    # lowercase letters or digits (the ID of the root that contains the OU).
    # This string is followed by a second "-" dash and from 8 to 32
    # additional lowercase letters or digits.
    member organizational_unit_id : ::String, "OrganizationalUnitId", required: true

    define_shape_methods
  end

  class DeletePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the policy that you want to delete. You can get the ID from the
    # ListPolicies or ListPoliciesForTarget operations.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a policy ID
    # string requires "p-" followed by from 8 to 128 lowercase or uppercase
    # letters, digits, or the underscore character (_).
    member policy_id : ::String, "PolicyId", required: true

    define_shape_methods
  end

  class DeregisterDelegatedAdministratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The account ID number of the member account in the organization that
    # you want to deregister as a delegated administrator.
    member account_id : ::String, "AccountId", required: true

    # **Required.**
    # The service principal name of an Amazon Web Services service for which
    # the account is a delegated administrator.
    #
    # Delegated administrator privileges are revoked for only the specified
    # Amazon Web Services service from the member account. If the specified
    # service is the only service for which the member account is a
    # delegated administrator, the operation also revokes Organizations read
    # action permissions.
    member service_principal : ::String, "ServicePrincipal", required: true

    define_shape_methods
  end

  class DescribeAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier (ID) of the Amazon Web Services account that you
    # want information about. You can get the ID from the ListAccounts or
    # ListAccountsForParent operations.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for an account ID
    # string requires exactly 12 digits.
    member account_id : ::String, "AccountId", required: true

    define_shape_methods
  end

  class DescribeAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains information about the requested account.
    #
    # **Important:**
    #
    # The `Status` parameter in the API response will be retired on
    # September 9, 2026. Although both the account `State` and account
    # `Status` parameters are currently available in the Organizations APIs
    # (`DescribeAccount`, `ListAccounts`, `ListAccountsForParent`), we
    # recommend that you update your scripts or other code to use the
    # `State` parameter instead of `Status` before September 9, 2026.
    member account : AWS::Organizations::Account, "Account"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeCreateAccountStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the `Id` value that uniquely identifies the `CreateAccount`
    # request. You can get the value from the `CreateAccountStatus.Id`
    # response in an earlier CreateAccount request, or from the
    # ListCreateAccountStatus operation.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a create
    # account request ID string requires "car-" followed by from 8 to 32
    # lowercase letters or digits.
    member create_account_request_id : ::String, "CreateAccountRequestId", required: true

    define_shape_methods
  end

  class DescribeCreateAccountStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains the current status of an account creation
    # request.
    member create_account_status : AWS::Organizations::CreateAccountStatus, "CreateAccountStatus"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " create_account_status="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeEffectivePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of policy that you want information about. You can specify
    # one of the following values:
    #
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
    member policy_type : (AWS::Organizations::EffectivePolicyType | ::String), "PolicyType", converter: AWS::Organizations::Converters::EffectivePolicyType, required: true

    # When you're signed in as the management account, specify the ID of the
    # account that you want details about. Specifying an organization root
    # or organizational unit (OU) as the target is not supported.
    member target_id : ::String, "TargetId"

    define_shape_methods
  end

  class DescribeEffectivePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The contents of the effective policy.
    member effective_policy : AWS::Organizations::EffectivePolicy, "EffectivePolicy"

    define_shape_methods
  end

  class DescribeHandshakeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the handshake that you want information about.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for handshake ID
    # string requires "h-" followed by from 8 to 32 lowercase letters or
    # digits.
    member handshake_id : ::String, "HandshakeId", required: true

    define_shape_methods
  end

  class DescribeHandshakeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `Handshake` object. Contains details for the handshake.
    member handshake : AWS::Organizations::Handshake, "Handshake"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " handshake="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains information about the organization.
    #
    # **Important:**
    #
    # The `AvailablePolicyTypes` part of the response is deprecated, and you
    # shouldn't use it in your apps. It doesn't include any policy type
    # supported by Organizations other than SCPs. In the China (Ningxia)
    # Region, no policy type is included. To determine which policy types
    # are enabled in your organization, use the `ListRoots` operation.
    member organization : AWS::Organizations::Organization, "Organization"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " organization="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeOrganizationalUnitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the organizational unit that you want details about. You can
    # get the ID from the ListOrganizationalUnitsForParent operation.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for an
    # organizational unit ID string requires "ou-" followed by from 4 to 32
    # lowercase letters or digits (the ID of the root that contains the OU).
    # This string is followed by a second "-" dash and from 8 to 32
    # additional lowercase letters or digits.
    member organizational_unit_id : ::String, "OrganizationalUnitId", required: true

    define_shape_methods
  end

  class DescribeOrganizationalUnitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains details about the specified OU.
    member organizational_unit : AWS::Organizations::OrganizationalUnit, "OrganizationalUnit"

    define_shape_methods
  end

  class DescribePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the policy that you want details about. You can get the ID from
    # the ListPolicies or ListPoliciesForTarget operations.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a policy ID
    # string requires "p-" followed by from 8 to 128 lowercase or uppercase
    # letters, digits, or the underscore character (_).
    member policy_id : ::String, "PolicyId", required: true

    define_shape_methods
  end

  class DescribePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains details about the specified policy.
    member policy : AWS::Organizations::Policy, "Policy"

    define_shape_methods
  end

  class DescribeResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains details about the resource policy.
    member resource_policy : AWS::Organizations::ResourcePolicy, "ResourcePolicy"

    define_shape_methods
  end

  class DescribeResponsibilityTransferRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the transfer.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DescribeResponsibilityTransferResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `ResponsibilityTransfer` object. Contains details for a transfer.
    member responsibility_transfer : AWS::Organizations::ResponsibilityTransfer, "ResponsibilityTransfer"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " responsibility_transfer="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct DestinationParentNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can't find the destination container (a root or OU) with the
  # `ParentId` that you specified.
  class DestinationParentNotFoundException < ServiceError
    json_error DestinationParentNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  class DetachPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the policy you want to detach. You can get the ID from the
    # ListPolicies or ListPoliciesForTarget operations.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a policy ID
    # string requires "p-" followed by from 8 to 128 lowercase or uppercase
    # letters, digits, or the underscore character (_).
    member policy_id : ::String, "PolicyId", required: true

    # **Required.**
    # ID for the root, OU, or account that you want to detach the policy
    # from. You can get the ID from the ListRoots,
    # ListOrganizationalUnitsForParent, or ListAccounts operations.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a target ID
    # string requires one of the following:
    #
    # - **Root** - A string that begins with "r-" followed by from 4 to 32
    #   lowercase letters or digits.
    # - **Account** - A string that consists of exactly 12 digits.
    # - **Organizational unit (OU)** - A string that begins with "ou-"
    #   followed by from 4 to 32 lowercase letters or digits (the ID of the
    #   root that the OU is in). This string is followed by a second "-"
    #   dash and from 8 to 32 additional lowercase letters or digits.
    member target_id : ::String, "TargetId", required: true

    define_shape_methods
  end

  class DisableAWSServiceAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service principal name of the Amazon Web Services service for
    # which you want to disable integration with your organization. This is
    # typically in the form of a URL, such as
    # `service-abbreviation.amazonaws.com`.
    member service_principal : ::String, "ServicePrincipal", required: true

    define_shape_methods
  end

  class DisablePolicyTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the root in which you want to disable a policy type. You can
    # get the ID from the ListRoots operation.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a root ID
    # string requires "r-" followed by from 4 to 32 lowercase letters or
    # digits.
    member root_id : ::String, "RootId", required: true

    # **Required.**
    # The policy type that you want to disable in this root. You can specify
    # one of the following values:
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
    member policy_type : (AWS::Organizations::PolicyType | ::String), "PolicyType", converter: AWS::Organizations::Converters::PolicyType, required: true

    define_shape_methods
  end

  class DisablePolicyTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that shows the root with the updated list of enabled
    # policy types.
    member root : AWS::Organizations::Root, "Root"

    define_shape_methods
  end

  struct DuplicateAccountExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # That account is already present in the specified destination.
  class DuplicateAccountException < ServiceError
    json_error DuplicateAccountExceptionPayload, message: message, message_key: "Message"
  end

  struct DuplicateHandshakeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A handshake with the same action and target already exists. For example,
  # if you invited an account to join your organization, the invited account
  # might already have a pending invitation from this organization. If you
  # intend to resend an invitation to an account, ensure that existing
  # handshakes that might be considered duplicates are canceled or declined.
  class DuplicateHandshakeException < ServiceError
    json_error DuplicateHandshakeExceptionPayload, message: message, message_key: "Message"
  end

  struct DuplicateOrganizationalUnitExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An OU with the same name already exists.
  class DuplicateOrganizationalUnitException < ServiceError
    json_error DuplicateOrganizationalUnitExceptionPayload, message: message, message_key: "Message"
  end

  struct DuplicatePolicyAttachmentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The selected policy is already attached to the specified target.
  class DuplicatePolicyAttachmentException < ServiceError
    json_error DuplicatePolicyAttachmentExceptionPayload, message: message, message_key: "Message"
  end

  struct DuplicatePolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A policy with the same name already exists.
  class DuplicatePolicyException < ServiceError
    json_error DuplicatePolicyExceptionPayload, message: message, message_key: "Message"
  end

  # Contains rules to be applied to the affected accounts. The effective
  # policy is the aggregation of any policies the account inherits, plus any
  # policy directly attached to the account.
  class EffectivePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text content of the policy.
    member policy_content : ::String, "PolicyContent"

    # The time of the last update to this policy.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The account ID of the policy target.
    member target_id : ::String, "TargetId"

    # The policy type.
    member policy_type : (AWS::Organizations::EffectivePolicyType | ::String), "PolicyType", converter: AWS::Organizations::Converters::EffectivePolicyType

    define_shape_methods
  end

  struct EffectivePolicyNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # If you ran this action on the management account, this policy type is
  # not enabled. If you ran the action on a member account, the account
  # doesn't have an effective policy of this type. Contact the administrator
  # of your organization about attaching a policy of this type to the
  # account.
  class EffectivePolicyNotFoundException < ServiceError
    json_error EffectivePolicyNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Organizations::EffectivePolicyType, EffectivePolicyType,
    {TagPolicy, "TAG_POLICY", ""},
    {BackupPolicy, "BACKUP_POLICY", ""},
    {AiservicesOptOutPolicy, "AISERVICES_OPT_OUT_POLICY", ""},
    {ChatbotPolicy, "CHATBOT_POLICY", ""},
    {DeclarativePolicyEc2, "DECLARATIVE_POLICY_EC2", ""},
    {SecurityhubPolicy, "SECURITYHUB_POLICY", ""},
    {SecurityhubCspmPolicy, "SECURITYHUB_CSPM_POLICY", ""},
    {InspectorPolicy, "INSPECTOR_POLICY", ""},
    {UpgradeRolloutPolicy, "UPGRADE_ROLLOUT_POLICY", ""},
    {BedrockPolicy, "BEDROCK_POLICY", ""},
    {S3Policy, "S3_POLICY", ""},
    {NetworkSecurityDirectorPolicy, "NETWORK_SECURITY_DIRECTOR_POLICY", ""},
    {GuarddutyPolicy, "GUARDDUTY_POLICY", ""},
  )

  # Contains details about the validation errors that occurred when
  # generating or enforcing an [effective
  # policy](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_effective.html),
  # such as which policies contributed to the error and location of the
  # error.
  class EffectivePolicyValidationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code for the validation error. For example,
    # `ELEMENTS_TOO_MANY`.
    member error_code : ::String, "ErrorCode"

    # The error message for the validation error.
    member error_message : ::String, "ErrorMessage"

    # The path within the effective policy where the validation error
    # occurred.
    member path_to_error : ::String, "PathToError"

    # The individual policies
    # [inherited](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_inheritance_mgmt.html)
    # and
    # [attached](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_policies_attach.html)
    # to the account which contributed to the validation error.
    member contributing_policies : ::Array(::String), "ContributingPolicies"

    define_shape_methods
  end

  class EnableAWSServiceAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service principal name of the Amazon Web Services service for
    # which you want to enable integration with your organization. This is
    # typically in the form of a URL, such as
    # `service-abbreviation.amazonaws.com`.
    member service_principal : ::String, "ServicePrincipal", required: true

    define_shape_methods
  end

  class EnableAllFeaturesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class EnableAllFeaturesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains details about the handshake created to
    # support this request to enable all features in the organization.
    member handshake : AWS::Organizations::Handshake, "Handshake"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " handshake="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class EnablePolicyTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the root in which you want to enable a policy type. You can get
    # the ID from the ListRoots operation.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a root ID
    # string requires "r-" followed by from 4 to 32 lowercase letters or
    # digits.
    member root_id : ::String, "RootId", required: true

    # **Required.**
    # The policy type that you want to enable. You can specify one of the
    # following values:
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
    member policy_type : (AWS::Organizations::PolicyType | ::String), "PolicyType", converter: AWS::Organizations::Converters::PolicyType, required: true

    define_shape_methods
  end

  class EnablePolicyTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that shows the root with the updated list of enabled
    # policy types.
    member root : AWS::Organizations::Root, "Root"

    define_shape_methods
  end

  # A structure that contains details of a service principal that represents
  # an Amazon Web Services service that is enabled to integrate with
  # Organizations.
  class EnabledServicePrincipal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the service principal. This is typically in the form of a
    # URL, such as: `servicename.amazonaws.com`.
    member service_principal : ::String, "ServicePrincipal"

    # The date that the service principal was enabled for integration with
    # Organizations.
    member date_enabled : ::Time, "DateEnabled", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct FinalizingOrganizationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Organizations couldn't perform the operation because your organization
  # hasn't finished initializing. This can take up to an hour. Try again
  # later. If after one hour you continue to receive this error, contact
  # [Amazon Web Services
  # Support](https://console.aws.amazon.com/support/home#/).
  class FinalizingOrganizationException < ServiceError
    json_error FinalizingOrganizationExceptionPayload, message: message, message_key: "Message"
  end

  # Contains details for a handshake. A handshake is the secure exchange of
  # information between two Amazon Web Services accounts: a sender and a
  # recipient.
  #
  # **Note:** Handshakes that are `CANCELED`, `ACCEPTED`, `DECLINED`, or
  # `EXPIRED` show up in lists for only 30 days after entering that state
  # After that they are deleted.
  class Handshake
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID for the handshake.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for handshake ID
    # string requires "h-" followed by from 8 to 32 lowercase letters or
    # digits.
    member id : ::String, "Id"

    # Amazon Resource Name (ARN) for the handshake.
    #
    # For more information about ARNs in Organizations, see [ARN Formats
    # Supported by
    # Organizations](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsorganizations.html#awsorganizations-resources-for-iam-policies)
    # in the *Amazon Web Services Service Authorization Reference*.
    member arn : ::String, "Arn"

    # An array of `HandshakeParty` objects. Contains details for participant
    # in a handshake.
    member parties : ::Array(AWS::Organizations::HandshakeParty), "Parties"

    # Current state for the handshake.
    #
    # - **REQUESTED**: Handshake awaiting a response from the recipient.
    # - **OPEN**: Handshake sent to multiple recipients and all recipients
    #   have responded. The sender can now complete the handshake action.
    # - **CANCELED**: Handshake canceled by the sender.
    # - **ACCEPTED**: Handshake accepted by the recipient.
    # - **DECLINED**: Handshake declined by the recipient.
    # - **EXPIRED**: Handshake has expired.
    member state : (AWS::Organizations::HandshakeState | ::String), "State", converter: AWS::Organizations::Converters::HandshakeState

    # Timestamp when the handshake request was made.
    member requested_timestamp : ::Time, "RequestedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Timestamp when the handshake expires.
    member expiration_timestamp : ::Time, "ExpirationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The type of handshake:
    #
    # - **INVITE**: Handshake sent to a standalone account requesting that
    #   it to join the sender's organization.
    # - **ENABLE_ALL_FEATURES**: Handshake sent to invited member accounts
    #   to enable all features for the organization.
    # - **APPROVE_ALL_FEATURES**: Handshake sent to the management account
    #   when all invited member accounts have approved to enable all
    #   features.
    # - **TRANSFER_RESPONSIBILITY**: Handshake sent to another
    #   organization's management account requesting that it designate the
    #   sender with the specified responsibilities for recipient's
    #   organization.
    member action : (AWS::Organizations::ActionType | ::String), "Action", converter: AWS::Organizations::Converters::ActionType

    # An array of `HandshakeResource` objects. When needed, contains
    # additional details for a handshake. For example, the email address for
    # the sender.
    member resources : ::Array(AWS::Organizations::HandshakeResource), "Resources"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", parties="
      io << "[REDACTED]"
      io << ", state="
      @state.inspect(io)
      io << ", requested_timestamp="
      @requested_timestamp.inspect(io)
      io << ", expiration_timestamp="
      @expiration_timestamp.inspect(io)
      io << ", action="
      @action.inspect(io)
      io << ", resources="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct HandshakeAlreadyInStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified handshake is already in the requested state. For example,
  # you can't accept a handshake that was already accepted.
  class HandshakeAlreadyInStateException < ServiceError
    json_error HandshakeAlreadyInStateExceptionPayload, message: message, message_key: "Message"
  end

  struct HandshakeConstraintViolationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member reason : (AWS::Organizations::HandshakeConstraintViolationExceptionReason | ::String), "Reason", converter: AWS::Organizations::Converters::HandshakeConstraintViolationExceptionReason

    define_shape_methods
  end

  # The requested operation would violate the constraint identified in the
  # reason code.
  #
  # **Note:**
  #
  # Some of the reasons in the following list might not be applicable to
  # this specific API or operation:
  #
  # - ACCOUNT_NUMBER_LIMIT_EXCEEDED: You attempted to exceed the limit on
  #   the number of accounts in an organization. Note that deleted and
  #   closed accounts still count toward your limit. If you get this
  #   exception immediately after creating the organization, wait one hour
  #   and try again. If after an hour it continues to fail with this error,
  #   contact [Amazon Web Services
  #   Support](https://console.aws.amazon.com/support/home#/).
  # - ALREADY_IN_AN_ORGANIZATION: The handshake request is invalid because
  #   the invited account is already a member of an organization.
  # - HANDSHAKE_RATE_LIMIT_EXCEEDED: You attempted to exceed the number of
  #   handshakes that you can send in one day.
  # - INVITE_DISABLED_DURING_ENABLE_ALL_FEATURES: You can't issue new
  #   invitations to join an organization while it's in the process of
  #   enabling all features. You can resume inviting accounts after you
  #   finalize the process when all accounts have agreed to the change.
  # - LEGACY_PERMISSIONS_STILL_IN_USE: Your organization must migrate to use
  #   the new IAM fine-grained actions for billing, cost management, and
  #   accounts.
  # - ORGANIZATION_ALREADY_HAS_ALL_FEATURES: The handshake request is
  #   invalid because the organization has already enabled all features.
  # - ORGANIZATION_FROM_DIFFERENT_SELLER_OF_RECORD: You can only join an
  #   organization that operates in the same Amazon Web Services partition
  #   as your account.
  # - ORGANIZATION_IS_ALREADY_PENDING_ALL_FEATURES_MIGRATION: The handshake
  #   request is invalid because the organization has already started the
  #   process to enable all features.
  # - ORGANIZATION_MEMBERSHIP_CHANGE_RATE_LIMIT_EXCEEDED: You attempted to
  #   change the membership of an account too quickly after its previous
  #   change.
  # - PAST_DUE_INVOICE: Your organization has an invoice that is past due.
  # - PAYMENT_INSTRUMENT_REQUIRED: You can't complete the operation with an
  #   account that doesn't have a payment instrument, such as a credit card,
  #   associated with it.
  # - RESPONSIBILITY_TRANSFER_ALREADY_EXISTS: You cannot perform this
  #   operation with the current transfer.
  # - SOURCE_AND_TARGET_CANNOT_MATCH: An account can't accept a transfer
  #   invitation if it is both the sender and recipient of the invitation.
  # - TARGET_ACCOUNT_VALIDATION_FAILURE: Billing transfer is not available
  #   for your account. Contact your billing administrator or Amazon Web
  #   Services Support for assistance.
  # - UNUSED_PREPAYMENT_BALANCE: Your organization has an outstanding
  #   pre-payment balance.
  class HandshakeConstraintViolationException < ServiceError
    json_error HandshakeConstraintViolationExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Organizations::HandshakeConstraintViolationExceptionReason, HandshakeConstraintViolationExceptionReason,
    {AccountNumberLimitExceeded, "ACCOUNT_NUMBER_LIMIT_EXCEEDED", ""},
    {HandshakeRateLimitExceeded, "HANDSHAKE_RATE_LIMIT_EXCEEDED", ""},
    {AlreadyInAnOrganization, "ALREADY_IN_AN_ORGANIZATION", ""},
    {OrganizationAlreadyHasAllFeatures, "ORGANIZATION_ALREADY_HAS_ALL_FEATURES", ""},
    {OrganizationIsAlreadyPendingAllFeaturesMigration, "ORGANIZATION_IS_ALREADY_PENDING_ALL_FEATURES_MIGRATION", ""},
    {InviteDisabledDuringEnableAllFeatures, "INVITE_DISABLED_DURING_ENABLE_ALL_FEATURES", ""},
    {PaymentInstrumentRequired, "PAYMENT_INSTRUMENT_REQUIRED", ""},
    {OrganizationFromDifferentSellerOfRecord, "ORGANIZATION_FROM_DIFFERENT_SELLER_OF_RECORD", ""},
    {OrganizationMembershipChangeRateLimitExceeded, "ORGANIZATION_MEMBERSHIP_CHANGE_RATE_LIMIT_EXCEEDED", ""},
    {ManagementAccountEmailNotVerified, "MANAGEMENT_ACCOUNT_EMAIL_NOT_VERIFIED", ""},
    {ResponsibilityTransferAlreadyExists, "RESPONSIBILITY_TRANSFER_ALREADY_EXISTS", ""},
    {SourceAndTargetCannotMatch, "SOURCE_AND_TARGET_CANNOT_MATCH", ""},
    {UnusedPrepaymentBalance, "UNUSED_PREPAYMENT_BALANCE", ""},
    {LegacyPermissionsStillInUse, "LEGACY_PERMISSIONS_STILL_IN_USE", ""},
    {PastDueInvoice, "PAST_DUE_INVOICE", ""},
    {TargetAccountValidationFailure, "TARGET_ACCOUNT_VALIDATION_FAILURE", ""},
  )

  # Contains the filter used to select the handshakes for an operation.
  class HandshakeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of handshake.
    #
    # If you specify `ActionType`, you cannot also specify
    # `ParentHandshakeId`.
    member action_type : (AWS::Organizations::ActionType | ::String), "ActionType", converter: AWS::Organizations::Converters::ActionType

    # The parent handshake. Only used for handshake types that are a child
    # of another type.
    #
    # If you specify `ParentHandshakeId`, you cannot also specify
    # `ActionType`.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for handshake ID
    # string requires "h-" followed by from 8 to 32 lowercase letters or
    # digits.
    member parent_handshake_id : ::String, "ParentHandshakeId"

    define_shape_methods
  end

  struct HandshakeNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can't find a handshake with the `HandshakeId` that you specified.
  class HandshakeNotFoundException < ServiceError
    json_error HandshakeNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Contains details for a participant in a handshake.
  class HandshakeParty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the participant: Acccount ID, organization ID, or email
    # address.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for handshake ID
    # string requires "h-" followed by from 8 to 32 lowercase letters or
    # digits.
    member id : ::String, "Id", required: true

    # **Required.**
    # The type of ID for the participant.
    #
    # **Note:**
    #
    # ORGANIZATION is valid only in the response context (identifying the
    # inviting organization). Valid input values for the Target parameter
    # are ACCOUNT and EMAIL only.
    member type_ : (AWS::Organizations::HandshakePartyType | ::String), "Type", converter: AWS::Organizations::Converters::HandshakePartyType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Organizations::HandshakePartyType, HandshakePartyType,
    {Account, "ACCOUNT", ""},
    {Organization, "ORGANIZATION", ""},
    {Email, "EMAIL", ""},
  )

  # Contains additional details for a handshake.
  class HandshakeResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Additional information for the handshake. The format of the value
    # string must match the requirements of the specified type.
    member value : ::String, "Value"

    # The type of information being passed, specifying how the value is to
    # be interpreted by the other party:
    #
    # - **ACCOUNT**: ID for an Amazon Web Services account.
    # - **ORGANIZATION**: ID for an organization.
    # - **EMAIL**: Email address for the recipient.
    # - **OWNER_EMAIL**: Email address for the sender.
    # - **OWNER_NAME**: Name of the sender.
    # - **NOTES**: Additional text included by the sender for the recipient.
    # - **VERIFICATION_METHOD**: Verification required to accept the
    #   handshake. The value `ONE_TIME_PASSCODE` means the recipient must
    #   specify a one-time passcode in the `OneTimePasscode` parameter of
    #   `AcceptHandshake`.
    member type_ : (AWS::Organizations::HandshakeResourceType | ::String), "Type", converter: AWS::Organizations::Converters::HandshakeResourceType

    # An array of `HandshakeResource` objects. When needed, contains
    # additional details for a handshake. For example, the email address for
    # the sender.
    member resources : ::Array(AWS::Organizations::HandshakeResource), "Resources"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", resources="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Organizations::HandshakeResourceType, HandshakeResourceType,
    {Account, "ACCOUNT", ""},
    {Organization, "ORGANIZATION", ""},
    {OrganizationFeatureSet, "ORGANIZATION_FEATURE_SET", ""},
    {Email, "EMAIL", ""},
    {MasterEmail, "MASTER_EMAIL", ""},
    {MasterName, "MASTER_NAME", ""},
    {Notes, "NOTES", ""},
    {ParentHandshake, "PARENT_HANDSHAKE", ""},
    {ResponsibilityTransfer, "RESPONSIBILITY_TRANSFER", ""},
    {TransferStartTimestamp, "TRANSFER_START_TIMESTAMP", ""},
    {TransferType, "TRANSFER_TYPE", ""},
    {ManagementAccount, "MANAGEMENT_ACCOUNT", ""},
    {ManagementEmail, "MANAGEMENT_EMAIL", ""},
    {ManagementName, "MANAGEMENT_NAME", ""},
    {VerificationMethod, "VERIFICATION_METHOD", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Organizations::HandshakeState, HandshakeState,
    {Requested, "REQUESTED", ""},
    {Open, "OPEN", ""},
    {Canceled, "CANCELED", ""},
    {Accepted, "ACCEPTED", ""},
    {Declined, "DECLINED", ""},
    {Expired, "EXPIRED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Organizations::IAMUserAccessToBilling, IAMUserAccessToBilling,
    {Allow, "ALLOW", ""},
    {Deny, "DENY", ""},
  )

  struct InvalidHandshakeTransitionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You can't perform the operation on the handshake in its current state.
  # For example, you can't cancel a handshake that was already accepted or
  # accept a handshake that was already declined.
  class InvalidHandshakeTransitionException < ServiceError
    json_error InvalidHandshakeTransitionExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidInputExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member reason : (AWS::Organizations::InvalidInputExceptionReason | ::String), "Reason", converter: AWS::Organizations::Converters::InvalidInputExceptionReason

    define_shape_methods
  end

  # The requested operation failed because you provided invalid values for
  # one or more of the request parameters. This exception includes a reason
  # that contains additional information about the violated limit:
  #
  # **Note:**
  #
  # Some of the reasons in the following list might not be applicable to
  # this specific API or operation.
  #
  # - CALLER_REQUIRED_FIELD_MISSING: At least one of the required field is
  #   missing: Caller Account Id, Management Account Id or Organization Id.
  # - DUPLICATE_TAG_KEY: Tag keys must be unique among the tags attached to
  #   the same entity.
  # - END_DATE_NOT_END_OF_MONTH: You provided an invalid end date. The end
  #   date must be the end of the last day of the month (23.59.59.999).
  # - END_DATE_TOO_EARLY: You provided an invalid end date. The end date is
  #   too early.
  # - END_DATE_TOO_LATE: You provided an invalid end date. The end date is
  #   too late.
  # - IMMUTABLE_POLICY: You specified a policy that is managed by Amazon Web
  #   Services and can't be modified.
  # - INPUT_REQUIRED: You must include a value for all required parameters.
  # - INVALID_EMAIL_ADDRESS_TARGET: You specified an invalid email address
  #   for the invited account owner.
  # - INVALID_END_DATE: The selected withdrawal date doesn't meet the
  #   minimum notice period required by your partner agreement. Visit Amazon
  #   Web Services Partner Central or contact your Amazon Web Services
  #   Channel Partner for help.
  # - INVALID_ENUM: You specified an invalid value.
  # - INVALID_ENUM_POLICY_TYPE: You specified an invalid policy type string.
  # - INVALID_FULL_NAME_TARGET: You specified a full name that contains
  #   invalid characters.
  # - INVALID_LIST_MEMBER: You provided a list to a parameter that contains
  #   at least one invalid value.
  # - INVALID_PAGINATION_TOKEN: Get the value for the `NextToken` parameter
  #   from the response to a previous call of the operation.
  # - INVALID_PARTY_TYPE_TARGET: You specified the wrong type of entity
  #   (account, organization, or email) as a party.
  # - INVALID_PATTERN: You provided a value that doesn't match the required
  #   pattern. The service also validates your free-text field values
  #   against common cross-site scripting (XSS) patterns and rejects
  #   requests that contain matching values.
  # - INVALID_PATTERN_TARGET_ID: You specified a policy target ID that
  #   doesn't match the required pattern.
  # - INVALID_PRINCIPAL: You specified an invalid principal element in the
  #   policy.
  # - INVALID_ROLE_NAME: You provided a role name that isn't valid. A role
  #   name can't begin with the reserved prefix `AWSServiceRoleFor`.
  # - INVALID_START_DATE: The start date doesn't meet the minimum
  #   requirements.
  # - INVALID_SYNTAX_ORGANIZATION_ARN: You specified an invalid Amazon
  #   Resource Name (ARN) for the organization.
  # - INVALID_SYNTAX_POLICY_ID: You specified an invalid policy ID.
  # - INVALID_SYSTEM_TAGS_PARAMETER: You specified a tag key that is a
  #   system tag. You can’t add, edit, or delete system tag keys because
  #   they're reserved for Amazon Web Services use. System tags don’t
  #   count against your tags per resource limit.
  # - MAX_FILTER_LIMIT_EXCEEDED: You can specify only one filter parameter
  #   for the operation.
  # - MAX_LENGTH_EXCEEDED: You provided a string parameter that is longer
  #   than allowed.
  # - MAX_VALUE_EXCEEDED: You provided a numeric parameter that has a larger
  #   value than allowed.
  # - MIN_LENGTH_EXCEEDED: You provided a string parameter that is shorter
  #   than allowed.
  # - MIN_VALUE_EXCEEDED: You provided a numeric parameter that has a
  #   smaller value than allowed.
  # - MOVING_ACCOUNT_BETWEEN_DIFFERENT_ROOTS: You can move an account only
  #   between entities in the same root.
  # - NON_DETACHABLE_POLICY: You can't detach this Amazon Web Services
  #   Managed Policy.
  # - START_DATE_NOT_BEGINNING_OF_DAY: You provided an invalid start date.
  #   The start date must be the beginning of the day (00:00:00.000).
  # - START_DATE_NOT_BEGINNING_OF_MONTH: You provided an invalid start date.
  #   The start date must be the first day of the month.
  # - START_DATE_TOO_EARLY: You provided an invalid start date. The start
  #   date is too early.
  # - START_DATE_TOO_LATE: You provided an invalid start date. The start
  #   date is too late.
  # - TARGET_NOT_SUPPORTED: You can't perform the specified operation on
  #   that target entity.
  # - UNRECOGNIZED_SERVICE_PRINCIPAL: You specified a service principal that
  #   isn't recognized.
  # - UNSUPPORTED_ACTION_IN_RESPONSIBILITY_TRANSFER: You provided a value
  #   that is not supported by this operation.
  class InvalidInputException < ServiceError
    json_error InvalidInputExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Organizations::InvalidInputExceptionReason, InvalidInputExceptionReason,
    {InvalidPartyTypeTarget, "INVALID_PARTY_TYPE_TARGET", ""},
    {InvalidSyntaxOrganization, "INVALID_SYNTAX_ORGANIZATION_ARN", ""},
    {InvalidSyntaxPolicy, "INVALID_SYNTAX_POLICY_ID", ""},
    {InvalidEnum, "INVALID_ENUM", ""},
    {InvalidEnumPolicyType, "INVALID_ENUM_POLICY_TYPE", ""},
    {InvalidListMember, "INVALID_LIST_MEMBER", ""},
    {MaxLengthExceeded, "MAX_LENGTH_EXCEEDED", ""},
    {MaxValueExceeded, "MAX_VALUE_EXCEEDED", ""},
    {MinLengthExceeded, "MIN_LENGTH_EXCEEDED", ""},
    {MinValueExceeded, "MIN_VALUE_EXCEEDED", ""},
    {ImmutablePolicy, "IMMUTABLE_POLICY", ""},
    {InvalidPattern, "INVALID_PATTERN", ""},
    {InvalidPatternTargetId, "INVALID_PATTERN_TARGET_ID", ""},
    {InputRequired, "INPUT_REQUIRED", ""},
    {InvalidPaginationToken, "INVALID_NEXT_TOKEN", ""},
    {MaxFilterLimitExceeded, "MAX_LIMIT_EXCEEDED_FILTER", ""},
    {MovingAccountBetweenDifferentRoots, "MOVING_ACCOUNT_BETWEEN_DIFFERENT_ROOTS", ""},
    {InvalidFullNameTarget, "INVALID_FULL_NAME_TARGET", ""},
    {UnrecognizedServicePrincipal, "UNRECOGNIZED_SERVICE_PRINCIPAL", ""},
    {InvalidRoleName, "INVALID_ROLE_NAME", ""},
    {InvalidSystemTagsParameter, "INVALID_SYSTEM_TAGS_PARAMETER", ""},
    {DuplicateTagKey, "DUPLICATE_TAG_KEY", ""},
    {TargetNotSupported, "TARGET_NOT_SUPPORTED", ""},
    {InvalidEmailAddressTarget, "INVALID_EMAIL_ADDRESS_TARGET", ""},
    {InvalidResourcePolicyJson, "INVALID_RESOURCE_POLICY_JSON", ""},
    {InvalidPrincipal, "INVALID_PRINCIPAL", ""},
    {UnsupportedActionInResourcePolicy, "UNSUPPORTED_ACTION_IN_RESOURCE_POLICY", ""},
    {UnsupportedPolicyTypeInResourcePolicy, "UNSUPPORTED_POLICY_TYPE_IN_RESOURCE_POLICY", ""},
    {UnsupportedResourceInResourcePolicy, "UNSUPPORTED_RESOURCE_IN_RESOURCE_POLICY", ""},
    {NonDetachablePolicy, "NON_DETACHABLE_POLICY", ""},
    {CallerRequiredFieldMissing, "CALLER_REQUIRED_FIELD_MISSING", ""},
    {UnsupportedActionInResponsibilityTransfer, "UNSUPPORTED_ACTION_IN_RESPONSIBILITY_TRANSFER", ""},
    {StartDateNotBeginningOfMonth, "START_DATE_NOT_BEGINNING_OF_MONTH", ""},
    {StartDateNotBeginningOfDay, "START_DATE_NOT_BEGINNING_OF_DAY", ""},
    {StartDateTooEarly, "START_DATE_TOO_EARLY", ""},
    {StartDateTooLate, "START_DATE_TOO_LATE", ""},
    {InvalidStartDate, "INVALID_START_DATE", ""},
    {EndDateNotEndOfMonth, "END_DATE_NOT_END_OF_MONTH", ""},
    {EndDateTooEarly, "END_DATE_TOO_EARLY", ""},
    {EndDateTooLate, "END_DATE_TOO_LATE", ""},
    {InvalidEndDate, "INVALID_END_DATE", ""},
  )

  struct InvalidResponsibilityTransferTransitionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The responsibility transfer can't transition to the requested state
  # because it's not in a valid state for this operation.
  class InvalidResponsibilityTransferTransitionException < ServiceError
    json_error InvalidResponsibilityTransferTransitionExceptionPayload, message: message, message_key: "Message"
  end

  class InviteAccountToOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier (ID) of the Amazon Web Services account that you want
    # to invite to join your organization. This is a JSON object that
    # contains the following elements:
    #
    # `{ "Type": "ACCOUNT", "Id": " account id number >" }`
    #
    # If you use the CLI, you can submit this as a single string, similar to
    # the following example:
    #
    # `--target Id=123456789012,Type=ACCOUNT`
    #
    # If you specify `"Type": "ACCOUNT"`, you must provide the Amazon Web
    # Services account ID number as the `Id`. If you specify `"Type":
    # "EMAIL"`, you must specify the email address that is associated with
    # the account.
    #
    # `--target Id=diego@example.com,Type=EMAIL`
    member target : AWS::Organizations::HandshakeParty, "Target", required: true

    # Additional information that you want to include in the generated email
    # to the recipient account owner.
    member notes : ::String, "Notes"

    # A list of tags that you want to attach to the account when it becomes
    # a member of the organization. For each tag in the list, you must
    # specify both a tag key and a value. You can set the value to an empty
    # string, but you can't set it to `null`. For more information about
    # tagging, see [Tagging Organizations
    # resources](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_tagging.html)
    # in the Organizations User Guide.
    #
    # **Important:**
    #
    # Any tags in the request are checked for compliance with any applicable
    # tag policies when the request is made. The request is rejected if the
    # tags in the request don't match the requirements of the policy at that
    # time. Tag policy compliance is ***not*** checked again when the
    # invitation is accepted and the tags are actually attached to the
    # account. That means that if the tag policy changes between the
    # invitation and the acceptance, then that tags could potentially be
    # non-compliant.
    #
    # **Note:**
    #
    # If any one of the tags is not valid or if you exceed the allowed
    # number of tags for an account, then the entire request fails and
    # invitations are not sent.
    member tags : ::Array(AWS::Organizations::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " target="
      io << "[REDACTED]"
      io << ", notes="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class InviteAccountToOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains details about the handshake that is created
    # to support this invitation request.
    member handshake : AWS::Organizations::Handshake, "Handshake"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " handshake="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class InviteOrganizationToTransferResponsibilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of responsibility you want to designate to your organization.
    # Currently, only `BILLING` is supported.
    member type_ : (AWS::Organizations::ResponsibilityTransferType | ::String), "Type", converter: AWS::Organizations::Converters::ResponsibilityTransferType, required: true

    # **Required.**
    # A `HandshakeParty` object. Contains details for the account you want
    # to invite. Currently, only `ACCOUNT` and `EMAIL` are supported.
    member target : AWS::Organizations::HandshakeParty, "Target", required: true

    # Additional information that you want to include in the invitation.
    member notes : ::String, "Notes"

    # **Required.**
    # Timestamp when the recipient will begin managing the specified
    # responsibilities.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Name you want to assign to the transfer.
    member source_name : ::String, "SourceName", required: true

    # A list of tags that you want to attach to the transfer. For each tag
    # in the list, you must specify both a tag key and a value. You can set
    # the value to an empty string, but you can't set it to `null`. For more
    # information about tagging, see [Tagging Organizations
    # resources](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_tagging.html)
    # in the Organizations User Guide.
    #
    # **Important:**
    #
    # Any tags in the request are checked for compliance with any applicable
    # tag policies when the request is made. The request is rejected if the
    # tags in the request don't match the requirements of the policy at that
    # time. Tag policy compliance is ***not*** checked again when the
    # invitation is accepted and the tags are actually attached to the
    # transfer. That means that if the tag policy changes between the
    # invitation and the acceptance, then that tags could potentially be
    # non-compliant.
    #
    # **Note:**
    #
    # If any one of the tags is not valid or if you exceed the allowed
    # number of tags for a transfer, then the entire request fails and
    # invitations are not sent.
    member tags : ::Array(AWS::Organizations::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", target="
      io << "[REDACTED]"
      io << ", notes="
      io << "[REDACTED]"
      io << ", start_timestamp="
      @start_timestamp.inspect(io)
      io << ", source_name="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class InviteOrganizationToTransferResponsibilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member handshake : AWS::Organizations::Handshake, "Handshake"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " handshake="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListAWSServiceAccessForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAWSServiceAccessForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the service principals for the services that are enabled to
    # integrate with your organization. Each principal is a structure that
    # includes the name and the date that it was enabled for integration
    # with Organizations.
    member enabled_service_principals : ::Array(AWS::Organizations::EnabledServicePrincipal), "EnabledServicePrincipals"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAccountsForParentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier (ID) for the parent root or organization unit
    # (OU) whose accounts you want to list.
    member parent_id : ::String, "ParentId", required: true

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAccountsForParentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the accounts in the specified root or OU.
    #
    # **Important:**
    #
    # The `Status` parameter in the API response will be retired on
    # September 9, 2026. Although both the account `State` and account
    # `Status` parameters are currently available in the Organizations APIs
    # (`DescribeAccount`, `ListAccounts`, `ListAccountsForParent`), we
    # recommend that you update your scripts or other code to use the
    # `State` parameter instead of `Status` before September 9, 2026.
    member accounts : ::Array(AWS::Organizations::Account), "Accounts"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " accounts="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects in the organization.
    #
    # **Important:**
    #
    # The `Status` parameter in the API response will be retired on
    # September 9, 2026. Although both the account `State` and account
    # `Status` parameters are currently available in the Organizations APIs
    # (`DescribeAccount`, `ListAccounts`, `ListAccountsForParent`), we
    # recommend that you update your scripts or other code to use the
    # `State` parameter instead of `Status` before September 9, 2026.
    member accounts : ::Array(AWS::Organizations::Account), "Accounts"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " accounts="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAccountsWithInvalidEffectivePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of policy that you want information about. You can specify
    # one of the following values:
    #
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
    member policy_type : (AWS::Organizations::EffectivePolicyType | ::String), "PolicyType", converter: AWS::Organizations::Converters::EffectivePolicyType, required: true

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAccountsWithInvalidEffectivePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The accounts in the organization which have an invalid effective
    # policy for the specified policy type.
    member accounts : ::Array(AWS::Organizations::Account), "Accounts"

    # The specified policy type. One of the following values:
    #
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
    member policy_type : (AWS::Organizations::EffectivePolicyType | ::String), "PolicyType", converter: AWS::Organizations::Converters::EffectivePolicyType

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " accounts="
      io << "[REDACTED]"
      io << ", policy_type="
      @policy_type.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListChildrenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier (ID) for the parent root or OU whose children
    # you want to list.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a parent ID
    # string requires one of the following:
    #
    # - **Root** - A string that begins with "r-" followed by from 4 to 32
    #   lowercase letters or digits.
    # - **Organizational unit (OU)** - A string that begins with "ou-"
    #   followed by from 4 to 32 lowercase letters or digits (the ID of the
    #   root that the OU is in). This string is followed by a second "-"
    #   dash and from 8 to 32 additional lowercase letters or digits.
    member parent_id : ::String, "ParentId", required: true

    # **Required.**
    # Filters the output to include only the specified child type.
    member child_type : (AWS::Organizations::ChildType | ::String), "ChildType", converter: AWS::Organizations::Converters::ChildType, required: true

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListChildrenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of children of the specified parent container.
    member children : ::Array(AWS::Organizations::Child), "Children"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCreateAccountStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of one or more states that you want included in the response.
    # If this parameter isn't present, all requests are included in the
    # response.
    member states : ::Array((AWS::Organizations::CreateAccountState | ::String)), "States", converter: ::JSON::ArrayConverter(AWS::Organizations::Converters::CreateAccountState)

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListCreateAccountStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects with details about the requests. Certain elements,
    # such as the accountId number, are present in the output only after the
    # account has been successfully created.
    member create_account_statuses : ::Array(AWS::Organizations::CreateAccountStatus), "CreateAccountStatuses"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " create_account_statuses="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListDelegatedAdministratorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies a service principal name. If specified, then the operation
    # lists the delegated administrators only for the specified service.
    #
    # If you don't specify a service principal, the operation lists all
    # delegated administrators for all services in your organization.
    member service_principal : ::String, "ServicePrincipal"

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDelegatedAdministratorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of delegated administrators in your organization.
    member delegated_administrators : ::Array(AWS::Organizations::DelegatedAdministrator), "DelegatedAdministrators"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delegated_administrators="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListDelegatedServicesForAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The account ID number of a delegated administrator account in the
    # organization.
    member account_id : ::String, "AccountId", required: true

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDelegatedServicesForAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The services for which the account is a delegated administrator.
    member delegated_services : ::Array(AWS::Organizations::DelegatedService), "DelegatedServices"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEffectivePolicyValidationErrorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the account that you want details about. Specifying an
    # organization root or organizational unit (OU) as the target is not
    # supported.
    member account_id : ::String, "AccountId", required: true

    # **Required.**
    # The type of policy that you want information about. You can specify
    # one of the following values:
    #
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
    member policy_type : (AWS::Organizations::EffectivePolicyType | ::String), "PolicyType", converter: AWS::Organizations::Converters::EffectivePolicyType, required: true

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListEffectivePolicyValidationErrorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the specified account.
    member account_id : ::String, "AccountId"

    # The specified policy type. One of the following values:
    #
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
    member policy_type : (AWS::Organizations::EffectivePolicyType | ::String), "PolicyType", converter: AWS::Organizations::Converters::EffectivePolicyType

    # The path in the organization where the specified account exists.
    member path : ::String, "Path"

    # The time when the latest effective policy was generated for the
    # specified account.
    member evaluation_timestamp : ::Time, "EvaluationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    # The `EffectivePolicyValidationError` object contains details about the
    # validation errors that occurred when generating or enforcing an
    # effective policy, such as which policies contributed to the error and
    # location of the error.
    member effective_policy_validation_errors : ::Array(AWS::Organizations::EffectivePolicyValidationError), "EffectivePolicyValidationErrors"

    define_shape_methods
  end

  class ListHandshakesForAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `HandshakeFilter` object. Contains the filer used to select the
    # handshakes for an operation.
    member filter : AWS::Organizations::HandshakeFilter, "Filter"

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListHandshakesForAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `Handshake`objects. Contains details for a handshake.
    member handshakes : ::Array(AWS::Organizations::Handshake), "Handshakes"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " handshakes="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListHandshakesForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `HandshakeFilter` object. Contains the filer used to select the
    # handshakes for an operation.
    member filter : AWS::Organizations::HandshakeFilter, "Filter"

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListHandshakesForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `Handshake`objects. Contains details for a handshake.
    member handshakes : ::Array(AWS::Organizations::Handshake), "Handshakes"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " handshakes="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListInboundResponsibilityTransfersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of responsibility. Currently, only `BILLING` is supported.
    member type_ : (AWS::Organizations::ResponsibilityTransferType | ::String), "Type", converter: AWS::Organizations::Converters::ResponsibilityTransferType, required: true

    # ID for the transfer.
    member id : ::String, "Id"

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListInboundResponsibilityTransfersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `ResponsibilityTransfers` object. Contains details for a transfer.
    member responsibility_transfers : ::Array(AWS::Organizations::ResponsibilityTransfer), "ResponsibilityTransfers"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " responsibility_transfers="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListOrganizationalUnitsForParentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the root or OU whose child OUs you want to list.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a parent ID
    # string requires one of the following:
    #
    # - **Root** - A string that begins with "r-" followed by from 4 to 32
    #   lowercase letters or digits.
    # - **Organizational unit (OU)** - A string that begins with "ou-"
    #   followed by from 4 to 32 lowercase letters or digits (the ID of the
    #   root that the OU is in). This string is followed by a second "-"
    #   dash and from 8 to 32 additional lowercase letters or digits.
    member parent_id : ::String, "ParentId", required: true

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListOrganizationalUnitsForParentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the OUs in the specified root or parent OU.
    member organizational_units : ::Array(AWS::Organizations::OrganizationalUnit), "OrganizationalUnits"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOutboundResponsibilityTransfersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of responsibility. Currently, only `BILLING` is supported.
    member type_ : (AWS::Organizations::ResponsibilityTransferType | ::String), "Type", converter: AWS::Organizations::Converters::ResponsibilityTransferType, required: true

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListOutboundResponsibilityTransfersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `ResponsibilityTransfer` objects. Contains details for a
    # transfer.
    member responsibility_transfers : ::Array(AWS::Organizations::ResponsibilityTransfer), "ResponsibilityTransfers"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " responsibility_transfers="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListParentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the OU or account whose parent containers you want to list.
    # Don't specify a root.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a child ID
    # string requires one of the following:
    #
    # - **Account** - A string that consists of exactly 12 digits.
    # - **Organizational unit (OU)** - A string that begins with "ou-"
    #   followed by from 4 to 32 lowercase letters or digits (the ID of the
    #   root that contains the OU). This string is followed by a second "-"
    #   dash and from 8 to 32 additional lowercase letters or digits.
    member child_id : ::String, "ChildId", required: true

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListParentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of parents for the specified child account or OU.
    member parents : ::Array(AWS::Organizations::Parent), "Parents"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPoliciesForTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the root, organizational unit, or account whose policies you
    # want to list.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a target ID
    # string requires one of the following:
    #
    # - **Root** - A string that begins with "r-" followed by from 4 to 32
    #   lowercase letters or digits.
    # - **Account** - A string that consists of exactly 12 digits.
    # - **Organizational unit (OU)** - A string that begins with "ou-"
    #   followed by from 4 to 32 lowercase letters or digits (the ID of the
    #   root that the OU is in). This string is followed by a second "-"
    #   dash and from 8 to 32 additional lowercase letters or digits.
    member target_id : ::String, "TargetId", required: true

    # **Required.**
    # The type of policy that you want to include in the returned list. You
    # must specify one of the following values:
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
    member filter : (AWS::Organizations::PolicyType | ::String), "Filter", converter: AWS::Organizations::Converters::PolicyType, required: true

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListPoliciesForTargetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of policies that match the criteria in the request.
    member policies : ::Array(AWS::Organizations::PolicySummary), "Policies"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the type of policy that you want to include in the response.
    # You must specify one of the following values:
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
    member filter : (AWS::Organizations::PolicyType | ::String), "Filter", converter: AWS::Organizations::Converters::PolicyType, required: true

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of policies that match the filter criteria in the request. The
    # output list doesn't include the policy contents. To see the content
    # for a policy, see DescribePolicy.
    member policies : ::Array(AWS::Organizations::PolicySummary), "Policies"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRootsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListRootsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of roots that are defined in an organization.
    member roots : ::Array(AWS::Organizations::Root), "Roots"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the resource with the tags to list.
    #
    # You can specify any of the following taggable resources.
    #
    # - Amazon Web Services account – specify the account ID number.
    # - Organizational unit – specify the OU ID that begins with `ou-` and
    #   looks similar to: `ou-1a2b-34uvwxyz`
    # - Root – specify the root ID that begins with `r-` and looks similar
    #   to: `r-1a2b`
    # - Policy – specify the policy ID that begins with `p-` andlooks
    #   similar to: `p-12abcdefg3`
    member resource_id : ::String, "ResourceId", required: true

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags that are assigned to the resource.
    member tags : ::Array(AWS::Organizations::Tag), "Tags"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTargetsForPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the policy whose attachments you want to know.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a policy ID
    # string requires "p-" followed by from 8 to 128 lowercase or uppercase
    # letters, digits, or the underscore character (_).
    member policy_id : ::String, "PolicyId", required: true

    # The parameter for receiving additional results if you receive a
    # `NextToken` response in a previous request. A `NextToken` response
    # indicates that more output is available. Set this parameter to the
    # value of the previous call's `NextToken` response to indicate where
    # the output should continue from.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return in the response. If more results
    # exist than the specified `MaxResults` value, a token is included in
    # the response so that you can retrieve the remaining results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListTargetsForPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of structures, each of which contains details about one of the
    # entities to which the specified policy is attached.
    member targets : ::Array(AWS::Organizations::PolicyTargetSummary), "Targets"

    # If present, indicates that more output is available than is included
    # in the current response. Use this value in the `NextToken` request
    # parameter in a subsequent call to the operation to get the next part
    # of the output. You should repeat this until the `NextToken` response
    # element comes back as `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct MalformedPolicyDocumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The provided policy document doesn't meet the requirements of the
  # specified policy type. For example, the syntax might be incorrect. For
  # details about service control policy syntax, see [SCP
  # syntax](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scps_syntax.html)
  # in the *Organizations User Guide*.
  class MalformedPolicyDocumentException < ServiceError
    json_error MalformedPolicyDocumentExceptionPayload, message: message, message_key: "Message"
  end

  struct MasterCannotLeaveOrganizationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You can't remove a management account from an organization. If you want
  # the management account to become a member account in another
  # organization, you must first delete the current organization of the
  # management account.
  class MasterCannotLeaveOrganizationException < ServiceError
    json_error MasterCannotLeaveOrganizationExceptionPayload, message: message, message_key: "Message"
  end

  class MoveAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the account that you want to move.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for an account ID
    # string requires exactly 12 digits.
    member account_id : ::String, "AccountId", required: true

    # **Required.**
    # ID for the root or organizational unit that you want to move the
    # account from.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a parent ID
    # string requires one of the following:
    #
    # - **Root** - A string that begins with "r-" followed by from 4 to 32
    #   lowercase letters or digits.
    # - **Organizational unit (OU)** - A string that begins with "ou-"
    #   followed by from 4 to 32 lowercase letters or digits (the ID of the
    #   root that the OU is in). This string is followed by a second "-"
    #   dash and from 8 to 32 additional lowercase letters or digits.
    member source_parent_id : ::String, "SourceParentId", required: true

    # **Required.**
    # ID for the root or organizational unit that you want to move the
    # account to.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a parent ID
    # string requires one of the following:
    #
    # - **Root** - A string that begins with "r-" followed by from 4 to 32
    #   lowercase letters or digits.
    # - **Organizational unit (OU)** - A string that begins with "ou-"
    #   followed by from 4 to 32 lowercase letters or digits (the ID of the
    #   root that the OU is in). This string is followed by a second "-"
    #   dash and from 8 to 32 additional lowercase letters or digits.
    member destination_parent_id : ::String, "DestinationParentId", required: true

    define_shape_methods
  end

  struct OneTimePasscodeResendCooldownExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The date and time when you can request the next one-time passcode.
    member next_passcode_available_at : ::Time, "NextPasscodeAvailableAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # You just requested a one-time passcode. You can request a new one after
  # the time shown in `NextPasscodeAvailableAt`.
  class OneTimePasscodeResendCooldownException < ServiceError
    json_error OneTimePasscodeResendCooldownExceptionPayload, message: message, message_key: "Message"
  end

  # Contains details about an organization. An organization is a collection
  # of accounts that are centrally managed together using consolidated
  # billing, organized hierarchically with organizational units (OUs), and
  # controlled with policies .
  class Organization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier (ID) of an organization.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for an
    # organization ID string requires "o-" followed by from 10 to 32
    # lowercase letters or digits.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of an organization.
    #
    # For more information about ARNs in Organizations, see [ARN Formats
    # Supported by
    # Organizations](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsorganizations.html#awsorganizations-resources-for-iam-policies)
    # in the *Amazon Web Services Service Authorization Reference*.
    member arn : ::String, "Arn"

    # Specifies the functionality that currently is available to the
    # organization. If set to "ALL", then all features are enabled and
    # policies can be applied to accounts in the organization. If set to
    # "CONSOLIDATED_BILLING", then only consolidated billing functionality
    # is available. For more information, see [Enabling all features in your
    # organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html)
    # in the *Organizations User Guide*.
    member feature_set : (AWS::Organizations::OrganizationFeatureSet | ::String), "FeatureSet", converter: AWS::Organizations::Converters::OrganizationFeatureSet

    # The Amazon Resource Name (ARN) of the account that is designated as
    # the management account for the organization.
    #
    # For more information about ARNs in Organizations, see [ARN Formats
    # Supported by
    # Organizations](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsorganizations.html#awsorganizations-resources-for-iam-policies)
    # in the *Amazon Web Services Service Authorization Reference*.
    member master_account_arn : ::String, "MasterAccountArn"

    # The unique identifier (ID) of the management account of an
    # organization.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for an account ID
    # string requires exactly 12 digits.
    member master_account_id : ::String, "MasterAccountId"

    # The email address that is associated with the Amazon Web Services
    # account that is designated as the management account for the
    # organization.
    member master_account_email : ::String, "MasterAccountEmail"

    # **Important:**
    #
    # Do not use. This field is deprecated and doesn't provide complete
    # information about the policies in your organization.
    #
    # To determine the policies that are enabled and available for use in
    # your organization, use the ListRoots operation instead.
    member available_policy_types : ::Array(AWS::Organizations::PolicyTypeSummary), "AvailablePolicyTypes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", feature_set="
      @feature_set.inspect(io)
      io << ", master_account_arn="
      @master_account_arn.inspect(io)
      io << ", master_account_id="
      @master_account_id.inspect(io)
      io << ", master_account_email="
      io << "[REDACTED]"
      io << ", available_policy_types="
      @available_policy_types.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Organizations::OrganizationFeatureSet, OrganizationFeatureSet,
    {All, "ALL", ""},
    {ConsolidatedBilling, "CONSOLIDATED_BILLING", ""},
  )

  struct OrganizationNotEmptyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The organization isn't empty. To delete an organization, you must first
  # remove all accounts except the management account.
  class OrganizationNotEmptyException < ServiceError
    json_error OrganizationNotEmptyExceptionPayload, message: message, message_key: "Message"
  end

  # Contains details about an organizational unit (OU). An OU is a container
  # of Amazon Web Services accounts within a root of an organization.
  # Policies that are attached to an OU apply to all accounts contained in
  # that OU and in any child OUs.
  class OrganizationalUnit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier (ID) associated with this OU. The ID is unique
    # to the organization only.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for an
    # organizational unit ID string requires "ou-" followed by from 4 to 32
    # lowercase letters or digits (the ID of the root that contains the OU).
    # This string is followed by a second "-" dash and from 8 to 32
    # additional lowercase letters or digits.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of this OU.
    #
    # For more information about ARNs in Organizations, see [ARN Formats
    # Supported by
    # Organizations](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsorganizations.html#awsorganizations-resources-for-iam-policies)
    # in the *Amazon Web Services Service Authorization Reference*.
    member arn : ::String, "Arn"

    # The friendly name of this OU.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) that is used to
    # validate this parameter is a string of any of the characters in the
    # ASCII character range.
    member name : ::String, "Name"

    # The path in the organization where this OU exists.
    member path : ::String, "Path"

    define_shape_methods
  end

  struct OrganizationalUnitNotEmptyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified OU is not empty. Move all accounts to another root or to
  # other OUs, remove all child OUs, and try the operation again.
  class OrganizationalUnitNotEmptyException < ServiceError
    json_error OrganizationalUnitNotEmptyExceptionPayload, message: message, message_key: "Message"
  end

  struct OrganizationalUnitNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can't find an OU with the `OrganizationalUnitId` that you specified.
  class OrganizationalUnitNotFoundException < ServiceError
    json_error OrganizationalUnitNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Contains information about either a root or an organizational unit (OU)
  # that can contain OUs or accounts in an organization.
  class Parent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier (ID) of the parent entity.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a parent ID
    # string requires one of the following:
    #
    # - **Root** - A string that begins with "r-" followed by from 4 to 32
    #   lowercase letters or digits.
    # - **Organizational unit (OU)** - A string that begins with "ou-"
    #   followed by from 4 to 32 lowercase letters or digits (the ID of the
    #   root that the OU is in). This string is followed by a second "-"
    #   dash and from 8 to 32 additional lowercase letters or digits.
    member id : ::String, "Id"

    # The type of the parent entity.
    member type_ : (AWS::Organizations::ParentType | ::String), "Type", converter: AWS::Organizations::Converters::ParentType

    define_shape_methods
  end

  struct ParentNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can't find a root or OU with the `ParentId` that you specified.
  class ParentNotFoundException < ServiceError
    json_error ParentNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Organizations::ParentType, ParentType,
    {Root, "ROOT", ""},
    {OrganizationalUnit, "ORGANIZATIONAL_UNIT", ""},
  )

  # Contains rules to be applied to the affected accounts. Policies can be
  # attached directly to accounts, or to roots and OUs to affect all
  # accounts in those hierarchies.
  class Policy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains additional details about the policy.
    member policy_summary : AWS::Organizations::PolicySummary, "PolicySummary"

    # The text content of the policy.
    member content : ::String, "Content"

    define_shape_methods
  end

  struct PolicyChangesInProgressExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Changes to the effective policy are in progress, and its contents can't
  # be returned. Try the operation again later.
  class PolicyChangesInProgressException < ServiceError
    json_error PolicyChangesInProgressExceptionPayload, message: message, message_key: "Message"
  end

  struct PolicyInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The policy is attached to one or more entities. You must detach it from
  # all roots, OUs, and accounts before performing this operation.
  class PolicyInUseException < ServiceError
    json_error PolicyInUseExceptionPayload, message: message, message_key: "Message"
  end

  struct PolicyNotAttachedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The policy isn't attached to the specified target in the specified root.
  class PolicyNotAttachedException < ServiceError
    json_error PolicyNotAttachedExceptionPayload, message: message, message_key: "Message"
  end

  struct PolicyNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can't find a policy with the `PolicyId` that you specified.
  class PolicyNotFoundException < ServiceError
    json_error PolicyNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Contains information about a policy, but does not include the content.
  # To see the content of a policy, see DescribePolicy.
  class PolicySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier (ID) of the policy.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a policy ID
    # string requires "p-" followed by from 8 to 128 lowercase or uppercase
    # letters, digits, or the underscore character (_).
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the policy.
    #
    # For more information about ARNs in Organizations, see [ARN Formats
    # Supported by
    # Organizations](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsorganizations.html#awsorganizations-resources-for-iam-policies)
    # in the *Amazon Web Services Service Authorization Reference*.
    member arn : ::String, "Arn"

    # The friendly name of the policy.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) that is used to
    # validate this parameter is a string of any of the characters in the
    # ASCII character range.
    member name : ::String, "Name"

    # The description of the policy.
    member description : ::String, "Description"

    # The type of policy.
    member type_ : (AWS::Organizations::PolicyType | ::String), "Type", converter: AWS::Organizations::Converters::PolicyType

    # A boolean value that indicates whether the specified policy is an
    # Amazon Web Services managed policy. If true, then you can attach the
    # policy to roots, OUs, or accounts, but you cannot edit it.
    member aws_managed : ::Bool, "AwsManaged", default: false

    define_shape_methods
  end

  # Contains information about a root, OU, or account that a policy is
  # attached to.
  class PolicyTargetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier (ID) of the policy target.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a target ID
    # string requires one of the following:
    #
    # - **Root** - A string that begins with "r-" followed by from 4 to 32
    #   lowercase letters or digits.
    # - **Account** - A string that consists of exactly 12 digits.
    # - **Organizational unit (OU)** - A string that begins with "ou-"
    #   followed by from 4 to 32 lowercase letters or digits (the ID of the
    #   root that the OU is in). This string is followed by a second "-"
    #   dash and from 8 to 32 additional lowercase letters or digits.
    member target_id : ::String, "TargetId"

    # The Amazon Resource Name (ARN) of the policy target.
    #
    # For more information about ARNs in Organizations, see [ARN Formats
    # Supported by
    # Organizations](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsorganizations.html#awsorganizations-resources-for-iam-policies)
    # in the *Amazon Web Services Service Authorization Reference*.
    member arn : ::String, "Arn"

    # The friendly name of the policy target.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) that is used to
    # validate this parameter is a string of any of the characters in the
    # ASCII character range.
    member name : ::String, "Name"

    # The type of the policy target.
    member type_ : (AWS::Organizations::TargetType | ::String), "Type", converter: AWS::Organizations::Converters::TargetType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Organizations::PolicyType, PolicyType,
    {ServiceControlPolicy, "SERVICE_CONTROL_POLICY", ""},
    {ResourceControlPolicy, "RESOURCE_CONTROL_POLICY", ""},
    {TagPolicy, "TAG_POLICY", ""},
    {BackupPolicy, "BACKUP_POLICY", ""},
    {AiservicesOptOutPolicy, "AISERVICES_OPT_OUT_POLICY", ""},
    {ChatbotPolicy, "CHATBOT_POLICY", ""},
    {DeclarativePolicyEc2, "DECLARATIVE_POLICY_EC2", ""},
    {SecurityhubPolicy, "SECURITYHUB_POLICY", ""},
    {SecurityhubCspmPolicy, "SECURITYHUB_CSPM_POLICY", ""},
    {InspectorPolicy, "INSPECTOR_POLICY", ""},
    {UpgradeRolloutPolicy, "UPGRADE_ROLLOUT_POLICY", ""},
    {BedrockPolicy, "BEDROCK_POLICY", ""},
    {S3Policy, "S3_POLICY", ""},
    {NetworkSecurityDirectorPolicy, "NETWORK_SECURITY_DIRECTOR_POLICY", ""},
    {GuarddutyPolicy, "GUARDDUTY_POLICY", ""},
  )

  struct PolicyTypeAlreadyEnabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified policy type is already enabled in the specified root.
  class PolicyTypeAlreadyEnabledException < ServiceError
    json_error PolicyTypeAlreadyEnabledExceptionPayload, message: message, message_key: "Message"
  end

  struct PolicyTypeNotAvailableForOrganizationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You can't use the specified policy type with the feature set currently
  # enabled for this organization. For example, you can enable SCPs only
  # after you enable all features in the organization. For more information,
  # see [Managing Organizations
  # policies](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies.html#enable_policies_on_root)in
  # the *Organizations User Guide*.
  class PolicyTypeNotAvailableForOrganizationException < ServiceError
    json_error PolicyTypeNotAvailableForOrganizationExceptionPayload, message: message, message_key: "Message"
  end

  struct PolicyTypeNotEnabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified policy type isn't currently enabled in this root. You
  # can't attach policies of the specified type to entities in a root until
  # you enable that type in the root. For more information, see [Enabling
  # all features in your
  # organization](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html)
  # in the *Organizations User Guide*.
  class PolicyTypeNotEnabledException < ServiceError
    json_error PolicyTypeNotEnabledExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Organizations::PolicyTypeStatus, PolicyTypeStatus,
    {Enabled, "ENABLED", ""},
    {PendingEnable, "PENDING_ENABLE", ""},
    {PendingDisable, "PENDING_DISABLE", ""},
  )

  # Contains information about a policy type and its status in the
  # associated root.
  class PolicyTypeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the policy type.
    member type_ : (AWS::Organizations::PolicyType | ::String), "Type", converter: AWS::Organizations::Converters::PolicyType

    # The status of the policy type as it relates to the associated root. To
    # attach a policy of the specified type to a root or to an OU or account
    # in that root, it must be available in the organization and enabled for
    # that root.
    member status : (AWS::Organizations::PolicyTypeStatus | ::String), "Status", converter: AWS::Organizations::Converters::PolicyTypeStatus

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # If provided, the new content for the resource policy. The text must be
    # correctly formatted JSON that complies with the syntax for the
    # resource policy's type. For more information, see [SCP
    # syntax](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scps_syntax.html)
    # in the *Organizations User Guide*.
    member content : ::String, "Content", required: true

    # A list of tags that you want to attach to the newly created resource
    # policy. For each tag in the list, you must specify both a tag key and
    # a value. You can set the value to an empty string, but you can't set
    # it to `null`. For more information about tagging, see [Tagging
    # Organizations
    # resources](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_tagging.html)
    # in the Organizations User Guide.
    #
    # **Note:**
    #
    # Calls with tags apply to the initial creation of the resource policy,
    # otherwise an exception is thrown. If any one of the tags is not valid
    # or if you exceed the allowed number of tags for the resource policy,
    # then the entire request fails and the resource policy is not created.
    member tags : ::Array(AWS::Organizations::Tag), "Tags"

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains details about the resource policy.
    member resource_policy : AWS::Organizations::ResourcePolicy, "ResourcePolicy"

    define_shape_methods
  end

  class RegisterDelegatedAdministratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The account ID number of the member account in the organization to
    # register as a delegated administrator.
    member account_id : ::String, "AccountId", required: true

    # **Required.**
    # The service principal of the Amazon Web Services service for which you
    # want to make the member account a delegated administrator.
    member service_principal : ::String, "ServicePrincipal", required: true

    define_shape_methods
  end

  class RemoveAccountFromOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the member account that you want to remove from the
    # organization.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for an account ID
    # string requires exactly 12 digits.
    member account_id : ::String, "AccountId", required: true

    define_shape_methods
  end

  class ResendOneTimePasscodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the resource that you want a new one-time passcode for, such
    # as a handshake that requires one.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for handshake ID
    # string requires "h-" followed by from 8 to 32 lowercase letters or
    # digits.
    member resource_id : ::String, "ResourceId", required: true

    define_shape_methods
  end

  class ResendOneTimePasscodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of new passcodes that you can still request for this
    # resource.
    member passcodes_remaining : ::Int32, "PasscodesRemaining"

    define_shape_methods
  end

  # A structure that contains details about a resource policy.
  class ResourcePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains resource policy ID and Amazon Resource Name
    # (ARN).
    member resource_policy_summary : AWS::Organizations::ResourcePolicySummary, "ResourcePolicySummary"

    # The policy text of the resource policy.
    member content : ::String, "Content"

    define_shape_methods
  end

  struct ResourcePolicyNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can't find a resource policy request with the parameter that you
  # specified.
  class ResourcePolicyNotFoundException < ServiceError
    json_error ResourcePolicyNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # A structure that contains resource policy ID and Amazon Resource Name
  # (ARN).
  class ResourcePolicySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier (ID) of the resource policy.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the resource policy.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # Contains details for a transfer. A *transfer* is the arrangement between
  # two management accounts where one account designates the other with
  # specified responsibilities for their organization.
  class ResponsibilityTransfer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) for the transfer.
    member arn : ::String, "Arn"

    # Name assigned to the transfer.
    member name : ::String, "Name"

    # ID for the transfer.
    member id : ::String, "Id"

    # The type of transfer. Currently, only `BILLING` is supported.
    member type_ : (AWS::Organizations::ResponsibilityTransferType | ::String), "Type", converter: AWS::Organizations::Converters::ResponsibilityTransferType

    # Status for the transfer.
    member status : (AWS::Organizations::ResponsibilityTransferStatus | ::String), "Status", converter: AWS::Organizations::Converters::ResponsibilityTransferStatus

    # Account that allows another account external to its organization to
    # manage the specified responsibilities for the organization.
    member source : AWS::Organizations::TransferParticipant, "Source"

    # Account that manages the specified responsibilities for another
    # organization.
    member target : AWS::Organizations::TransferParticipant, "Target"

    # Timestamp when the transfer starts.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Timestamp when the transfer ends.
    member end_timestamp : ::Time, "EndTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # ID for the handshake of the transfer.
    member active_handshake_id : ::String, "ActiveHandshakeId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", id="
      @id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ", target="
      io << "[REDACTED]"
      io << ", start_timestamp="
      @start_timestamp.inspect(io)
      io << ", end_timestamp="
      @end_timestamp.inspect(io)
      io << ", active_handshake_id="
      @active_handshake_id.inspect(io)
      io << ">"
    end
  end

  struct ResponsibilityTransferAlreadyInStatusExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The responsibility transfer is already in the status that you specified.
  class ResponsibilityTransferAlreadyInStatusException < ServiceError
    json_error ResponsibilityTransferAlreadyInStatusExceptionPayload, message: message, message_key: "Message"
  end

  struct ResponsibilityTransferNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can't find a transfer that you specified.
  class ResponsibilityTransferNotFoundException < ServiceError
    json_error ResponsibilityTransferNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Organizations::ResponsibilityTransferStatus, ResponsibilityTransferStatus,
    {Requested, "REQUESTED", ""},
    {Declined, "DECLINED", ""},
    {Canceled, "CANCELED", ""},
    {Expired, "EXPIRED", ""},
    {Accepted, "ACCEPTED", ""},
    {Withdrawn, "WITHDRAWN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Organizations::ResponsibilityTransferType, ResponsibilityTransferType,
    {Billing, "BILLING", ""},
  )

  # Contains details about a root. A root is a top-level parent node in the
  # hierarchy of an organization that can contain organizational units (OUs)
  # and accounts. The root contains every Amazon Web Services account in the
  # organization.
  class Root
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier (ID) for the root. The ID is unique to the
    # organization only.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a root ID
    # string requires "r-" followed by from 4 to 32 lowercase letters or
    # digits.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the root.
    #
    # For more information about ARNs in Organizations, see [ARN Formats
    # Supported by
    # Organizations](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsorganizations.html#awsorganizations-resources-for-iam-policies)
    # in the *Amazon Web Services Service Authorization Reference*.
    member arn : ::String, "Arn"

    # The friendly name of the root.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) that is used to
    # validate this parameter is a string of any of the characters in the
    # ASCII character range.
    member name : ::String, "Name"

    # The types of policies that are currently enabled for the root and
    # therefore can be attached to the root or to its OUs or accounts.
    #
    # **Note:**
    #
    # Even if a policy type is shown as available in the organization, you
    # can separately enable and disable them at the root level by using
    # EnablePolicyType and DisablePolicyType. Use DescribeOrganization to
    # see the availability of the policy types in that organization.
    member policy_types : ::Array(AWS::Organizations::PolicyTypeSummary), "PolicyTypes"

    define_shape_methods
  end

  struct RootNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can't find a root with the `RootId` that you specified.
  class RootNotFoundException < ServiceError
    json_error RootNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Organizations can't complete your request because of an internal service
  # error. Try again later.
  class ServiceException < ServiceError
    json_error ServiceExceptionPayload, message: message, message_key: "Message"
  end

  struct SourceParentNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can't find a source root or OU with the `ParentId` that you
  # specified.
  class SourceParentNotFoundException < ServiceError
    json_error SourceParentNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # A custom key-value pair associated with a resource within your
  # organization.
  #
  # You can attach tags to any of the following organization resources.
  #
  # - Amazon Web Services account
  # - Organizational unit (OU)
  # - Organization root
  # - Policy
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key identifier, or name, of the tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The string value that's associated with the key of the tag. You can
    # set the value of a tag to an empty string, but you can't set the value
    # of a tag to null.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the resource to add a tag to.
    #
    # You can specify any of the following taggable resources.
    #
    # - Amazon Web Services account – specify the account ID number.
    # - Organizational unit – specify the OU ID that begins with `ou-` and
    #   looks similar to: `ou-1a2b-34uvwxyz`
    # - Root – specify the root ID that begins with `r-` and looks similar
    #   to: `r-1a2b`
    # - Policy – specify the policy ID that begins with `p-` andlooks
    #   similar to: `p-12abcdefg3`
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # A list of tags to add to the specified resource.
    #
    # For each tag in the list, you must specify both a tag key and a value.
    # The value can be an empty string, but you can't set it to `null`.
    #
    # **Note:**
    #
    # If any one of the tags is not valid or if you exceed the maximum
    # allowed number of tags for a resource, then the entire request fails.
    member tags : ::Array(AWS::Organizations::Tag), "Tags", required: true

    define_shape_methods
  end

  struct TargetNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can't find a root, OU, account, or policy with the `TargetId` that
  # you specified.
  class TargetNotFoundException < ServiceError
    json_error TargetNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Organizations::TargetType, TargetType,
    {Account, "ACCOUNT", ""},
    {OrganizationalUnit, "ORGANIZATIONAL_UNIT", ""},
    {Root, "ROOT", ""},
  )

  class TerminateResponsibilityTransferRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the transfer.
    member id : ::String, "Id", required: true

    # Timestamp when the responsibility transfer is to end.
    member end_timestamp : ::Time, "EndTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class TerminateResponsibilityTransferResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `ResponsibilityTransfer` object. Contains details for a transfer.
    member responsibility_transfer : AWS::Organizations::ResponsibilityTransfer, "ResponsibilityTransfer"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " responsibility_transfer="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_ : ::String, "Type"

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have sent too many requests in too short a period of time. The quota
  # helps protect against denial-of-service attacks. Try again later.
  #
  # For information about quotas that affect Organizations, see [Quotas for
  # Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_reference_limits.html)
  # in the *Organizations User Guide*.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "Message"
  end

  # Contains details for a participant in a transfer. A *transfer* is the
  # arrangement between two management accounts where one account designates
  # the other with specified responsibilities for their organization.
  class TransferParticipant
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID for the management account.
    member management_account_id : ::String, "ManagementAccountId"

    # Email address for the management account.
    member management_account_email : ::String, "ManagementAccountEmail"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " management_account_id="
      @management_account_id.inspect(io)
      io << ", management_account_email="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct UnsupportedAPIEndpointExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # This action isn't available in the current Amazon Web Services Region.
  class UnsupportedAPIEndpointException < ServiceError
    json_error UnsupportedAPIEndpointExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the resource to remove a tag from.
    #
    # You can specify any of the following taggable resources.
    #
    # - Amazon Web Services account – specify the account ID number.
    # - Organizational unit – specify the OU ID that begins with `ou-` and
    #   looks similar to: `ou-1a2b-34uvwxyz`
    # - Root – specify the root ID that begins with `r-` and looks similar
    #   to: `r-1a2b`
    # - Policy – specify the policy ID that begins with `p-` andlooks
    #   similar to: `p-12abcdefg3`
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The list of keys for tags to remove from the specified resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UpdateOrganizationalUnitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the OU that you want to rename. You can get the ID from the
    # ListOrganizationalUnitsForParent operation.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for an
    # organizational unit ID string requires "ou-" followed by from 4 to 32
    # lowercase letters or digits (the ID of the root that contains the OU).
    # This string is followed by a second "-" dash and from 8 to 32
    # additional lowercase letters or digits.
    member organizational_unit_id : ::String, "OrganizationalUnitId", required: true

    # The new name that you want to assign to the OU.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) that is used to
    # validate this parameter is a string of any of the characters in the
    # ASCII character range.
    member name : ::String, "Name"

    define_shape_methods
  end

  class UpdateOrganizationalUnitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains the details about the specified OU,
    # including its new name.
    member organizational_unit : AWS::Organizations::OrganizationalUnit, "OrganizationalUnit"

    define_shape_methods
  end

  class UpdatePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the policy that you want to update.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) for a policy ID
    # string requires "p-" followed by from 8 to 128 lowercase or uppercase
    # letters, digits, or the underscore character (_).
    member policy_id : ::String, "PolicyId", required: true

    # If provided, the new name for the policy.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) that is used to
    # validate this parameter is a string of any of the characters in the
    # ASCII character range.
    member name : ::String, "Name"

    # If provided, the new description for the policy.
    member description : ::String, "Description"

    # If provided, the new content for the policy. The text must be
    # correctly formatted JSON that complies with the syntax for the
    # policy's type. For more information, see [SCP
    # syntax](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scps_syntax.html)
    # in the *Organizations User Guide*.
    #
    # The maximum size of a policy document depends on the policy's type.
    # For more information, see [Maximum and minimum
    # values](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_reference_limits.html#min-max-values)
    # in the *Organizations User Guide*.
    member content : ::String, "Content"

    define_shape_methods
  end

  class UpdatePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains details about the updated policy, showing
    # the requested changes.
    member policy : AWS::Organizations::Policy, "Policy"

    define_shape_methods
  end

  class UpdateResponsibilityTransferRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID for the transfer.
    member id : ::String, "Id", required: true

    # **Required.**
    # New name you want to assign to the transfer.
    member name : ::String, "Name", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateResponsibilityTransferResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member responsibility_transfer : AWS::Organizations::ResponsibilityTransfer, "ResponsibilityTransfer"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " responsibility_transfer="
      io << "[REDACTED]"
      io << ">"
    end
  end
end
