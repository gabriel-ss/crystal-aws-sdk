require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Account
  class AcceptPrimaryEmailUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the 12-digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation. To use
    # this parameter, the caller must be an identity in the [organization's
    # management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account. The specified account ID must be
    # a member account in the same organization. The organization must have
    # [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # admin](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # This operation can only be called from the management account or the
    # delegated administrator account of an organization for a member
    # account.
    #
    # The `AccountId` is optional. If you omit it, the operation applies to
    # the calling account. Omitting `AccountId` is supported when the caller
    # is the management account of an organization that has multi-party
    # approval enabled.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`.
    member account_id : ::String, "AccountId"

    # **Required.**
    # The new primary email address for use with the specified account. This
    # must match the `PrimaryEmail` from the `StartPrimaryEmailUpdate` API
    # call.
    member primary_email : ::String, "PrimaryEmail", required: true

    # **Required.**
    # The OTP code sent to the `PrimaryEmail` specified on the
    # `StartPrimaryEmailUpdate` API call.
    member otp : ::String, "Otp", required: true

    # An optional comment, up to 200 characters. When multi-party approval
    # protects the account, accepting the update starts an approval session
    # for the associated team, and the approvers see this comment with the
    # approval request.
    member requester_comment : ::String, "RequesterComment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", primary_email="
      io << "[REDACTED]"
      io << ", otp="
      io << "[REDACTED]"
      io << ", requester_comment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AcceptPrimaryEmailUpdateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Retrieves the status of the accepted primary email update request.
    # When the account is protected by multi-party approval, accepting the
    # update starts an approval session and the status is
    # `PENDING_APPROVAL`, which means the update is waiting for approval
    # from the account's multi-party approval team. The primary email
    # address changes only after the approval session is approved.
    member status : (AWS::Account::PrimaryEmailUpdateStatus | ::String), "Status", converter: AWS::Account::Converters::PrimaryEmailUpdateStatus

    # The Amazon Resource Name (ARN) of the approval session started for the
    # associated team. This member is present only when the update requires
    # approval. When the update requires approval, the `Status` is
    # `PENDING_APPROVAL` and the primary email address changes only after
    # the session is approved.
    member mpa_session_arn : ::String, "MpaSessionArn"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The value populated to the `x-amzn-ErrorType` response header by API
    # Gateway.
    member error_type : ::String, "errorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The operation failed because the calling identity doesn't have the
  # minimum required permissions.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::Account::AccountState, AccountState,
    {PendingActivation, "PENDING_ACTIVATION", ""},
    {Active, "ACTIVE", ""},
    {Suspended, "SUSPENDED", ""},
    {Closed, "CLOSED", ""},
  )

  # A structure that contains the details of an alternate contact associated
  # with an Amazon Web Services account
  class AlternateContact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name associated with this alternate contact.
    member name : ::String, "Name"

    # The title associated with this alternate contact.
    member title : ::String, "Title"

    # The email address associated with this alternate contact.
    member email_address : ::String, "EmailAddress"

    # The phone number associated with this alternate contact.
    member phone_number : ::String, "PhoneNumber"

    # The type of alternate contact.
    member alternate_contact_type : (AWS::Account::AlternateContactType | ::String), "AlternateContactType", converter: AWS::Account::Converters::AlternateContactType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", title="
      io << "[REDACTED]"
      io << ", email_address="
      io << "[REDACTED]"
      io << ", phone_number="
      io << "[REDACTED]"
      io << ", alternate_contact_type="
      @alternate_contact_type.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Account::AlternateContactType, AlternateContactType,
    {Billing, "BILLING", ""},
    {Operations, "OPERATIONS", ""},
    {Security, "SECURITY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Account::AwsAccountState, AwsAccountState,
    {PendingActivation, "PENDING_ACTIVATION", ""},
    {Active, "ACTIVE", ""},
    {Suspended, "SUSPENDED", ""},
    {Closed, "CLOSED", ""},
  )

  # Describes a request to change the multi-party approval configuration of
  # an account.
  class ConfigurationRequestDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the approval session for the team
    # that was associated with the account when the request started. This
    # member is omitted when the request enables multi-party approval.
    member current_team_session_arn : ::String, "CurrentTeamSessionArn"

    # The Amazon Resource Name (ARN) of the approval session for the
    # requested team. This member is omitted for `DeleteMpaConfiguration`.
    member new_team_session_arn : ::String, "NewTeamSessionArn"

    # The operation that created the request, either `PutMpaConfiguration`
    # or `DeleteMpaConfiguration`.
    member operation : (AWS::Account::Operation | ::String), "Operation", converter: AWS::Account::Converters::Operation

    # The status of the configuration request. Valid values:
    #
    # - `PENDING`: The request is waiting for one or more approvals.
    # - `APPROVED`: The request received every required approval, and the
    #   change took effect.
    # - `FAILED` or `CANCELLED`: The request ended without the change taking
    #   effect.
    member status : (AWS::Account::RequestStatus | ::String), "Status", converter: AWS::Account::Converters::RequestStatus

    # For `PutMpaConfiguration`, the Amazon Resource Name (ARN) of the team
    # that the request associates with the account. This member is omitted
    # for `DeleteMpaConfiguration`.
    member requested_team_arn : ::String, "RequestedTeamArn"

    # For `PutMpaConfiguration`, the version of protected actions that the
    # request applies.
    member requested_protected_actions_version : (AWS::Account::ProtectedActionsVersion | ::String), "RequestedProtectedActionsVersion", converter: AWS::Account::Converters::ProtectedActionsVersion

    # The date and time when the request started, in ISO 8601 format.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time when the request ended, in ISO 8601 format. This
    # member is omitted while the request is pending.
    member completed_at : ::Time, "CompletedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The value populated to the `x-amzn-ErrorType` response header by API
    # Gateway.
    member error_type : ::String, "errorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The request could not be processed because of a conflict in the current
  # status of the resource. This happens in cases such as the following:
  #
  # - You try to enable a Region that is currently being disabled (in a
  #   status of DISABLING).
  # - You try to change an account’s root user email to an email address
  #   that is already in use.
  # - The primary contact phone number changes after you call
  #   `SendPhoneNumberVerification` and before you call `VerifyPhoneNumber`.
  # - You call `PutMpaConfiguration` or `DeleteMpaConfiguration` while the
  #   account has a pending multi-party approval configuration request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message", http: true
  end

  # Contains the details of the primary contact information associated with
  # an Amazon Web Services account.
  class ContactInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The full name of the primary contact address.
    member full_name : ::String, "FullName", required: true

    # **Required.**
    # The first line of the primary contact address.
    member address_line1 : ::String, "AddressLine1", required: true

    # **Required.**
    # The city of the primary contact address.
    member city : ::String, "City", required: true

    # **Required.**
    # The postal code of the primary contact address.
    member postal_code : ::String, "PostalCode", required: true

    # **Required.**
    # The ISO-3166 two-letter country code for the primary contact address.
    member country_code : ::String, "CountryCode", required: true

    # **Required.**
    # The phone number of the primary contact information. The number will
    # be validated and, in some countries, checked for activation.
    member phone_number : ::String, "PhoneNumber", required: true

    # The second line of the primary contact address, if any.
    member address_line2 : ::String, "AddressLine2"

    # The third line of the primary contact address, if any.
    member address_line3 : ::String, "AddressLine3"

    # The state or region of the primary contact address. If the mailing
    # address is within the United States (US), the value in this field can
    # be either a two character state code (for example, `NJ`) or the full
    # state name (for example, `New Jersey`). This field is required in the
    # following countries: `US`, `CA`, `GB`, `DE`, `JP`, `IN`, and `BR`.
    member state_or_region : ::String, "StateOrRegion"

    # The district or county of the primary contact address, if any.
    member district_or_county : ::String, "DistrictOrCounty"

    # The name of the company associated with the primary contact
    # information, if any.
    member company_name : ::String, "CompanyName"

    # The URL of the website associated with the primary contact
    # information, if any.
    member website_url : ::String, "WebsiteUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " full_name="
      io << "[REDACTED]"
      io << ", address_line1="
      io << "[REDACTED]"
      io << ", city="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ", country_code="
      io << "[REDACTED]"
      io << ", phone_number="
      io << "[REDACTED]"
      io << ", address_line2="
      io << "[REDACTED]"
      io << ", address_line3="
      io << "[REDACTED]"
      io << ", state_or_region="
      io << "[REDACTED]"
      io << ", district_or_county="
      io << "[REDACTED]"
      io << ", company_name="
      io << "[REDACTED]"
      io << ", website_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteAlternateContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies which of the alternate contacts to delete.
    member alternate_contact_type : (AWS::Account::AlternateContactType | ::String), "AlternateContactType", converter: AWS::Account::Converters::AlternateContactType, required: true

    # Specifies the 12 digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation.
    #
    # If you do not specify this parameter, it defaults to the Amazon Web
    # Services account of the identity used to call the operation.
    #
    # To use this parameter, the caller must be an identity in the
    # [organization's management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account, and the specified account ID
    # must be a member account in the same organization. The organization
    # must have [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # administrator](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`; it must call
    # the operation in standalone context by not including the `AccountId`
    # parameter.
    #
    # To call this operation on an account that is not a member of an
    # organization, then don't specify this parameter, and call the
    # operation using an identity belonging to the account whose contacts
    # you wish to retrieve or modify.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class DeleteMpaConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request with the same
    # client token and the same parameters, the operation returns the result
    # of the original request without an error and doesn't start a new
    # approval session. If you use the same client token with different
    # parameters, the operation returns a `ConflictException`. Amazon Web
    # Services SDKs generate a client token for you if you don't specify
    # one.
    member client_token : ::String, "ClientToken"

    # An optional comment, up to 200 characters, that the approvers see with
    # the approval request. Use it to explain why you're removing
    # multi-party approval.
    member requester_comment : ::String, "RequesterComment"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", requester_comment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteMpaConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the approval session for the
    # currently associated team.
    member mpa_session_arn : ::String, "MpaSessionArn"

    define_shape_methods
  end

  class DisableRegionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the 12-digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation. If you
    # don't specify this parameter, it defaults to the Amazon Web Services
    # account of the identity used to call the operation. To use this
    # parameter, the caller must be an identity in the [organization's
    # management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account. The specified account ID must be
    # a member account in the same organization. The organization must have
    # [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # admin](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`. It must call
    # the operation in standalone context by not including the `AccountId`
    # parameter.
    #
    # To call this operation on an account that is not a member of an
    # organization, don't specify this parameter. Instead, call the
    # operation using an identity belonging to the account whose contacts
    # you wish to retrieve or modify.
    member account_id : ::String, "AccountId"

    # **Required.**
    # Specifies the Region-code for a given Region name (for example,
    # `af-south-1`). When you disable a Region, Amazon Web Services performs
    # actions to deactivate that Region in your account, such as destroying
    # IAM resources in the Region. This process takes a few minutes for most
    # accounts, but this can take several hours. You cannot enable the
    # Region until the disabling process is fully completed.
    member region_name : ::String, "RegionName", required: true

    define_shape_methods
  end

  class EnableRegionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the 12-digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation. If you
    # don't specify this parameter, it defaults to the Amazon Web Services
    # account of the identity used to call the operation. To use this
    # parameter, the caller must be an identity in the [organization's
    # management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account. The specified account ID must be
    # a member account in the same organization. The organization must have
    # [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # admin](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`. It must call
    # the operation in standalone context by not including the `AccountId`
    # parameter.
    #
    # To call this operation on an account that is not a member of an
    # organization, don't specify this parameter. Instead, call the
    # operation using an identity belonging to the account whose contacts
    # you wish to retrieve or modify.
    member account_id : ::String, "AccountId"

    # **Required.**
    # Specifies the Region-code for a given Region name (for example,
    # `af-south-1`). When you enable a Region, Amazon Web Services performs
    # actions to prepare your account in that Region, such as distributing
    # your IAM resources to the Region. This process takes a few minutes for
    # most accounts, but it can take several hours. You cannot use the
    # Region until this process is complete. Furthermore, you cannot disable
    # the Region until the enabling process is fully completed.
    member region_name : ::String, "RegionName", required: true

    define_shape_methods
  end

  class GetAccountInformationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the 12 digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation.
    #
    # If you do not specify this parameter, it defaults to the Amazon Web
    # Services account of the identity used to call the operation.
    #
    # To use this parameter, the caller must be an identity in the
    # [organization's management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account, and the specified account ID
    # must be a member account in the same organization. The organization
    # must have [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # administrator](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`; it must call
    # the operation in standalone context by not including the `AccountId`
    # parameter.
    #
    # To call this operation on an account that is not a member of an
    # organization, then don't specify this parameter, and call the
    # operation using an identity belonging to the account whose contacts
    # you wish to retrieve or modify.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class GetAccountInformationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the 12-digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation. To use
    # this parameter, the caller must be an identity in the [organization's
    # management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account. The specified account ID must be
    # a member account in the same organization. The organization must have
    # [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # admin](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # This operation can only be called from the management account or the
    # delegated administrator account of an organization for a member
    # account.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`.
    member account_id : ::String, "AccountId"

    # The name of the account.
    member account_name : ::String, "AccountName"

    # The date and time the account was created.
    member account_created_date : ::Time, "AccountCreatedDate", converter: AWS::JSON::DateTimeStringConverter

    # The state of the account. Each account state represents a specific
    # phase in the account lifecycle. Use this information to manage account
    # access, automate workflows, or trigger actions based on account state
    # changes.
    member account_state : (AWS::Account::AccountState | ::String), "AccountState", converter: AWS::Account::Converters::AccountState

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", account_name="
      io << "[REDACTED]"
      io << ", account_created_date="
      @account_created_date.inspect(io)
      io << ", account_state="
      @account_state.inspect(io)
      io << ">"
    end
  end

  class GetAlternateContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies which alternate contact you want to retrieve.
    member alternate_contact_type : (AWS::Account::AlternateContactType | ::String), "AlternateContactType", converter: AWS::Account::Converters::AlternateContactType, required: true

    # Specifies the 12 digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation.
    #
    # If you do not specify this parameter, it defaults to the Amazon Web
    # Services account of the identity used to call the operation.
    #
    # To use this parameter, the caller must be an identity in the
    # [organization's management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account, and the specified account ID
    # must be a member account in the same organization. The organization
    # must have [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # administrator](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`; it must call
    # the operation in standalone context by not including the `AccountId`
    # parameter.
    #
    # To call this operation on an account that is not a member of an
    # organization, then don't specify this parameter, and call the
    # operation using an identity belonging to the account whose contacts
    # you wish to retrieve or modify.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class GetAlternateContactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains the details for the specified alternate
    # contact.
    member alternate_contact : AWS::Account::AlternateContact, "AlternateContact"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " alternate_contact="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetContactInformationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the 12-digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation. If you
    # don't specify this parameter, it defaults to the Amazon Web Services
    # account of the identity used to call the operation. To use this
    # parameter, the caller must be an identity in the [organization's
    # management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account. The specified account ID must be
    # a member account in the same organization. The organization must have
    # [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # admin](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`. It must call
    # the operation in standalone context by not including the `AccountId`
    # parameter.
    #
    # To call this operation on an account that is not a member of an
    # organization, don't specify this parameter. Instead, call the
    # operation using an identity belonging to the account whose contacts
    # you wish to retrieve or modify.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class GetContactInformationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the details of the primary contact information associated
    # with an Amazon Web Services account.
    member contact_information : AWS::Account::ContactInformation, "ContactInformation"

    # The verification status of the primary contact phone number that is
    # currently associated with the account. Valid values:
    #
    # - `VERIFIED`: The phone number currently on file is verified.
    # - `UNVERIFIED`: The phone number currently on file isn't verified. If
    #   you change the phone number, the status describes the new number.
    # - `NOT_SUPPORTED`: Phone number verification isn't available for this
    #   account.
    #
    # This operation doesn't return `PENDING`. After you call
    # SendPhoneNumberVerification, the status remains `UNVERIFIED` until
    # VerifyPhoneNumber succeeds. In partitions where phone number
    # verification isn't offered, the response doesn't include this field.
    member verification_status : (AWS::Account::PhoneNumberVerificationStatus | ::String), "VerificationStatus", converter: AWS::Account::Converters::PhoneNumberVerificationStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " contact_information="
      io << "[REDACTED]"
      io << ", verification_status="
      @verification_status.inspect(io)
      io << ">"
    end
  end

  class GetGovCloudAccountInformationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the 12 digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation.
    #
    # If you do not specify this parameter, it defaults to the Amazon Web
    # Services account of the identity used to call the operation.
    #
    # To use this parameter, the caller must be an identity in the
    # [organization's management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account, and the specified account ID
    # must be a member account in the same organization. The organization
    # must have [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # administrator](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`; it must call
    # the operation in standalone context by not including the `AccountId`
    # parameter.
    #
    # To call this operation on an account that is not a member of an
    # organization, then don't specify this parameter, and call the
    # operation using an identity belonging to the account whose contacts
    # you wish to retrieve or modify.
    member standard_account_id : ::String, "StandardAccountId"

    define_shape_methods
  end

  class GetGovCloudAccountInformationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The 12-digit account ID number of the linked GovCloud account.
    member gov_cloud_account_id : ::String, "GovCloudAccountId", required: true

    # **Required.**
    # The account state of the linked GovCloud account.
    member account_state : (AWS::Account::AwsAccountState | ::String), "AccountState", converter: AWS::Account::Converters::AwsAccountState, required: true

    define_shape_methods
  end

  class GetMpaConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetMpaConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the multi-party approval team
    # associated with the account. This member is omitted when multi-party
    # approval isn't enabled.
    member mpa_approval_team_arn : ::String, "MpaApprovalTeamArn"

    # The version of protected actions in effect for the account. This
    # member is omitted when multi-party approval isn't enabled.
    member protected_actions_version : (AWS::Account::ProtectedActionsVersion | ::String), "ProtectedActionsVersion", converter: AWS::Account::Converters::ProtectedActionsVersion

    # The pending configuration request, if one exists. Otherwise, the most
    # recent completed configuration request. This member is omitted if the
    # account has never made a configuration request.
    member configuration_request : AWS::Account::ConfigurationRequestDetails, "ConfigurationRequest"

    define_shape_methods
  end

  class GetPrimaryEmailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the 12-digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation. To use
    # this parameter, the caller must be an identity in the [organization's
    # management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account. The specified account ID must be
    # a member account in the same organization. The organization must have
    # [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # admin](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # This operation can only be called from the management account or the
    # delegated administrator account of an organization for a member
    # account.
    #
    # The `AccountId` is optional. If you omit it, the operation returns the
    # primary email address of the calling account. Omitting `AccountId` is
    # supported when the caller is the management account of an organization
    # that has multi-party approval enabled.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class GetPrimaryEmailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Retrieves the primary email address associated with the specified
    # account.
    member primary_email : ::String, "PrimaryEmail"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " primary_email="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetPrimaryEmailUpdateStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the 12-digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation. To use
    # this parameter, the caller must be an identity in the [organization's
    # management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account. The specified account ID must be
    # a member account in the same organization. The organization must have
    # [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # admin](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # This operation can only be called from the management account or the
    # delegated administrator account of an organization for a member
    # account.
    #
    # The `AccountId` is optional. If you omit it, the operation returns the
    # status of the most recent primary email update request for the calling
    # account.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class GetPrimaryEmailUpdateStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the most recent primary email update request. A status
    # of `PENDING_APPROVAL` means the update is waiting for approval from
    # the account's multi-party approval team.
    member status : (AWS::Account::PrimaryEmailUpdateStatus | ::String), "Status", converter: AWS::Account::Converters::PrimaryEmailUpdateStatus, required: true

    # The date and time that the most recent primary email update status was
    # last changed.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The approval session for the primary email update, with its Amazon
    # Resource Name (ARN) and status. This member is present only when the
    # update required multi-party approval.
    member mpa_status : AWS::Account::PrimaryEmailMpaStatus, "MpaStatus"

    define_shape_methods
  end

  class GetRegionOptStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the 12-digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation. If you
    # don't specify this parameter, it defaults to the Amazon Web Services
    # account of the identity used to call the operation. To use this
    # parameter, the caller must be an identity in the [organization's
    # management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account. The specified account ID must be
    # a member account in the same organization. The organization must have
    # [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # admin](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`. It must call
    # the operation in standalone context by not including the `AccountId`
    # parameter.
    #
    # To call this operation on an account that is not a member of an
    # organization, don't specify this parameter. Instead, call the
    # operation using an identity belonging to the account whose contacts
    # you wish to retrieve or modify.
    member account_id : ::String, "AccountId"

    # **Required.**
    # Specifies the Region-code for a given Region name (for example,
    # `af-south-1`). This function will return the status of whatever Region
    # you pass into this parameter.
    member region_name : ::String, "RegionName", required: true

    define_shape_methods
  end

  class GetRegionOptStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Region code that was passed in.
    member region_name : ::String, "RegionName"

    # One of the potential statuses a Region can undergo (Enabled, Enabling,
    # Disabled, Disabling, Enabled_By_Default).
    member region_opt_status : (AWS::Account::RegionOptStatus | ::String), "RegionOptStatus", converter: AWS::Account::Converters::RegionOptStatus

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The value populated to the `x-amzn-ErrorType` response header by API
    # Gateway.
    member error_type : ::String, "errorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The operation failed because of an error internal to Amazon Web
  # Services. Try your operation again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  class ListRegionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the 12-digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation. If you
    # don't specify this parameter, it defaults to the Amazon Web Services
    # account of the identity used to call the operation. To use this
    # parameter, the caller must be an identity in the [organization's
    # management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account. The specified account ID must be
    # a member account in the same organization. The organization must have
    # [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # admin](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`. It must call
    # the operation in standalone context by not including the `AccountId`
    # parameter.
    #
    # To call this operation on an account that is not a member of an
    # organization, don't specify this parameter. Instead, call the
    # operation using an identity belonging to the account whose contacts
    # you wish to retrieve or modify.
    member account_id : ::String, "AccountId"

    # The total number of items to return in the command’s output. If the
    # total number of items available is more than the value specified, a
    # `NextToken` is provided in the command’s output. To resume
    # pagination, provide the `NextToken` value in the `starting-token`
    # argument of a subsequent command. Do not use the `NextToken` response
    # element directly outside of the Amazon Web Services CLI. For usage
    # examples, see
    # [Pagination](http://docs.aws.amazon.com/cli/latest/userguide/pagination.html)
    # in the *Amazon Web Services Command Line Interface User Guide*.
    member max_results : ::Int32, "MaxResults"

    # A token used to specify where to start paginating. This is the
    # `NextToken` from a previously truncated response. For usage examples,
    # see
    # [Pagination](http://docs.aws.amazon.com/cli/latest/userguide/pagination.html)
    # in the *Amazon Web Services Command Line Interface User Guide*.
    member next_token : ::String, "NextToken"

    # A list of Region statuses (Enabling, Enabled, Disabling, Disabled,
    # Enabled_by_default) to use to filter the list of Regions for a given
    # account. For example, passing in a value of ENABLING will only return
    # a list of Regions with a Region status of ENABLING.
    member region_opt_status_contains : ::Array((AWS::Account::RegionOptStatus | ::String)), "RegionOptStatusContains", converter: ::JSON::ArrayConverter(AWS::Account::Converters::RegionOptStatus)

    define_shape_methods
  end

  class ListRegionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If there is more data to be returned, this will be populated. It
    # should be passed into the `next-token` request parameter of
    # `list-regions`.
    member next_token : ::String, "NextToken"

    # This is a list of Regions for a given account, or if the filtered
    # parameter was used, a list of Regions that match the filter criteria
    # set in the `filter` parameter.
    member regions : ::Array(AWS::Account::Region), "Regions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Account::Operation, Operation,
    {PutMpaConfiguration, "PutMpaConfiguration", ""},
    {DeleteMpaConfiguration, "DeleteMpaConfiguration", ""},
  )

  # The status of phone number verification for an Amazon Web Services
  # account's primary contact phone number. Valid values:
  #
  # - `PENDING`: A verification code has been sent and is awaiting entry.
  #   Returned by SendPhoneNumberVerification.
  # - `VERIFIED`: The phone number currently on file is verified.
  # - `UNVERIFIED`: The phone number currently on file isn't verified.
  # - `NOT_SUPPORTED`: Phone number verification isn't available for this
  #   account.
  ::AWS::Core.define_aws_enum(::AWS::Account::PhoneNumberVerificationStatus, PhoneNumberVerificationStatus,
    {Pending, "PENDING", ""},
    {Verified, "VERIFIED", ""},
    {Unverified, "UNVERIFIED", ""},
    {NotSupported, "NOT_SUPPORTED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Account::PrimaryEmailMpaSessionStatus, PrimaryEmailMpaSessionStatus,
    {PendingApproval, "PENDING_APPROVAL", ""},
    {Approved, "APPROVED", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
  )

  # Describes the multi-party approval status of a primary email update.
  # This structure is present only when the update required multi-party
  # approval.
  class PrimaryEmailMpaStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the approval session.
    member session_arn : ::String, "SessionArn"

    # The status of the approval session. Valid values:
    #
    # - `PENDING_APPROVAL`: The approval session is waiting for a decision
    #   from the account's multi-party approval team.
    # - `APPROVED`: The approval session ended with the team's approval.
    # - `CANCELLED`: The approval session was canceled.
    # - `FAILED`: The approval session failed.
    member status : (AWS::Account::PrimaryEmailMpaSessionStatus | ::String), "Status", converter: AWS::Account::Converters::PrimaryEmailMpaSessionStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Account::PrimaryEmailUpdateStatus, PrimaryEmailUpdateStatus,
    {Pending, "PENDING", ""},
    {Accepted, "ACCEPTED", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {PendingApproval, "PENDING_APPROVAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Account::ProtectedActionsVersion, ProtectedActionsVersion,
    {V1, "V1", ""},
  )

  class PutAccountNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the account.
    member account_name : ::String, "AccountName", required: true

    # Specifies the 12 digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation.
    #
    # If you do not specify this parameter, it defaults to the Amazon Web
    # Services account of the identity used to call the operation.
    #
    # To use this parameter, the caller must be an identity in the
    # [organization's management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account, and the specified account ID
    # must be a member account in the same organization. The organization
    # must have [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # administrator](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`; it must call
    # the operation in standalone context by not including the `AccountId`
    # parameter.
    #
    # To call this operation on an account that is not a member of an
    # organization, then don't specify this parameter, and call the
    # operation using an identity belonging to the account whose contacts
    # you wish to retrieve or modify.
    member account_id : ::String, "AccountId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_name="
      io << "[REDACTED]"
      io << ", account_id="
      @account_id.inspect(io)
      io << ">"
    end
  end

  class PutAlternateContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies a name for the alternate contact.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies a title for the alternate contact.
    member title : ::String, "Title", required: true

    # **Required.**
    # Specifies an email address for the alternate contact.
    member email_address : ::String, "EmailAddress", required: true

    # **Required.**
    # Specifies a phone number for the alternate contact.
    member phone_number : ::String, "PhoneNumber", required: true

    # **Required.**
    # Specifies which alternate contact you want to create or update.
    member alternate_contact_type : (AWS::Account::AlternateContactType | ::String), "AlternateContactType", converter: AWS::Account::Converters::AlternateContactType, required: true

    # Specifies the 12 digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation.
    #
    # If you do not specify this parameter, it defaults to the Amazon Web
    # Services account of the identity used to call the operation.
    #
    # To use this parameter, the caller must be an identity in the
    # [organization's management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account, and the specified account ID
    # must be a member account in the same organization. The organization
    # must have [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # administrator](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`; it must call
    # the operation in standalone context by not including the `AccountId`
    # parameter.
    #
    # To call this operation on an account that is not a member of an
    # organization, then don't specify this parameter, and call the
    # operation using an identity belonging to the account whose contacts
    # you wish to retrieve or modify.
    member account_id : ::String, "AccountId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", title="
      io << "[REDACTED]"
      io << ", email_address="
      io << "[REDACTED]"
      io << ", phone_number="
      io << "[REDACTED]"
      io << ", alternate_contact_type="
      @alternate_contact_type.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ">"
    end
  end

  class PutContactInformationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains the details of the primary contact information associated
    # with an Amazon Web Services account.
    member contact_information : AWS::Account::ContactInformation, "ContactInformation", required: true

    # Specifies the 12-digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation. If you
    # don't specify this parameter, it defaults to the Amazon Web Services
    # account of the identity used to call the operation. To use this
    # parameter, the caller must be an identity in the [organization's
    # management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account. The specified account ID must be
    # a member account in the same organization. The organization must have
    # [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # administrator](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`. It must call
    # the operation in standalone context by not including the `AccountId`
    # parameter.
    #
    # To call this operation on an account that is not a member of an
    # organization, don't specify this parameter. Instead, call the
    # operation using an identity belonging to the account whose contacts
    # you wish to retrieve or modify.
    member account_id : ::String, "AccountId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " contact_information="
      io << "[REDACTED]"
      io << ", account_id="
      @account_id.inspect(io)
      io << ">"
    end
  end

  class PutMpaConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the multi-party approval team to
    # associate with the account. The team must be an
    # `AWS::MPA::ApprovalTeam` in the calling account, must be active, and
    # must not be pending deletion. It must be different from the team that
    # is currently associated with the account.
    member mpa_approval_team_arn : ::String, "MpaApprovalTeamArn", required: true

    # **Required.**
    # The version of protected actions to apply to the account. When you
    # enable multi-party approval, including when you re-enable it after
    # removing it, you must specify the newest version (`V1`). When you
    # change an existing configuration, you can keep the current version or
    # move to a newer version. You can't move to an older version.
    member protected_actions_version : (AWS::Account::ProtectedActionsVersion | ::String), "ProtectedActionsVersion", converter: AWS::Account::Converters::ProtectedActionsVersion, required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request with the same
    # client token and the same parameters, the operation returns the result
    # of the original request without an error and doesn't start new
    # approval sessions. If you use the same client token with different
    # parameters, the operation returns a `ConflictException`. Amazon Web
    # Services SDKs generate a client token for you if you don't specify
    # one.
    member client_token : ::String, "ClientToken"

    # An optional comment, up to 200 characters, that the approvers see with
    # the approval request. Use it to explain why you're making the change.
    member requester_comment : ::String, "RequesterComment"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " mpa_approval_team_arn="
      @mpa_approval_team_arn.inspect(io)
      io << ", protected_actions_version="
      @protected_actions_version.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", requester_comment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutMpaConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the approval session for the
    # currently associated team. This member is present only when you change
    # an existing team.
    member current_team_session_arn : ::String, "CurrentTeamSessionArn"

    # The Amazon Resource Name (ARN) of the approval session for the new
    # team.
    member new_team_session_arn : ::String, "NewTeamSessionArn"

    define_shape_methods
  end

  # This is a structure that expresses the Region for a given account,
  # consisting of a name and opt-in status.
  class Region
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Region code of a given Region (for example, `us-east-1`).
    member region_name : ::String, "RegionName"

    # One of potential statuses a Region can undergo (Enabled, Enabling,
    # Disabled, Disabling, Enabled_By_Default).
    member region_opt_status : (AWS::Account::RegionOptStatus | ::String), "RegionOptStatus", converter: AWS::Account::Converters::RegionOptStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Account::RegionOptStatus, RegionOptStatus,
    {Enabled, "ENABLED", ""},
    {Enabling, "ENABLING", ""},
    {Disabling, "DISABLING", ""},
    {Disabled, "DISABLED", ""},
    {EnabledByDefault, "ENABLED_BY_DEFAULT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Account::RequestStatus, RequestStatus,
    {Pending, "PENDING", ""},
    {Approved, "APPROVED", ""},
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The value populated to the `x-amzn-ErrorType` response header by API
    # Gateway.
    member error_type : ::String, "errorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The operation failed because it specified a resource that can't be
  # found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message", http: true
  end

  struct ResourceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The value populated to the `x-amzn-ErrorType` response header by API
    # Gateway.
    member error_type : ::String, "errorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The operation failed because it specified a resource that is not
  # currently available.
  class ResourceUnavailableException < ServiceError
    json_error ResourceUnavailableExceptionPayload, message: message, message_key: "message", http: true
  end

  class SendPhoneNumberVerificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the 12 digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation.
    #
    # If you do not specify this parameter, it defaults to the Amazon Web
    # Services account of the identity used to call the operation.
    #
    # To use this parameter, the caller must be an identity in the
    # [organization's management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account, and the specified account ID
    # must be a member account in the same organization. The organization
    # must have [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # administrator](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`; it must call
    # the operation in standalone context by not including the `AccountId`
    # parameter.
    #
    # To call this operation on an account that is not a member of an
    # organization, then don't specify this parameter, and call the
    # operation using an identity belonging to the account whose contacts
    # you wish to retrieve or modify.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class SendPhoneNumberVerificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The verification status of the phone number. On a successful call, the
    # value is `PENDING`: a verification code has been sent to the account's
    # primary contact phone number and is awaiting entry through
    # VerifyPhoneNumber.
    member status : (AWS::Account::PhoneNumberVerificationStatus | ::String), "Status", converter: AWS::Account::Converters::PhoneNumberVerificationStatus

    define_shape_methods
  end

  class StartPrimaryEmailUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the 12-digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation. To use
    # this parameter, the caller must be an identity in the [organization's
    # management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account. The specified account ID must be
    # a member account in the same organization. The organization must have
    # [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # admin](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # This operation can only be called from the management account or the
    # delegated administrator account of an organization for a member
    # account.
    #
    # The `AccountId` is optional. If you omit it, the operation applies to
    # the calling account. Omitting `AccountId` is supported when the caller
    # is the management account of an organization that has multi-party
    # approval enabled.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`.
    member account_id : ::String, "AccountId"

    # **Required.**
    # The new primary email address (also known as the root user email
    # address) to use in the specified account.
    member primary_email : ::String, "PrimaryEmail", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", primary_email="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartPrimaryEmailUpdateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the primary email update request.
    member status : (AWS::Account::PrimaryEmailUpdateStatus | ::String), "Status", converter: AWS::Account::Converters::PrimaryEmailUpdateStatus

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The value populated to the `x-amzn-ErrorType` response header by API
    # Gateway.
    member error_type : ::String, "errorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The operation failed because it was called too frequently and exceeded a
  # throttle limit.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message", http: true
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The message that informs you about what was invalid about the request.
    member message : ::String, "message"

    # The reason that validation failed.
    member reason : (AWS::Account::ValidationExceptionReason | ::String), "reason", converter: AWS::Account::Converters::ValidationExceptionReason

    # The field where the invalid entry was detected.
    member field_list : ::Array(AWS::Account::ValidationExceptionField), "fieldList"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ", reason="
      @reason.inspect(io)
      io << ", field_list="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The operation failed because one of the input parameters was invalid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The input failed to meet the constraints specified by the Amazon Web
  # Services service in a specified field.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field name where the invalid entry was detected.
    member name : ::String, "name", required: true

    # **Required.**
    # A message about the validation exception.
    member message : ::String, "message", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Account::ValidationExceptionReason, ValidationExceptionReason,
    {InvalidRegionOptTarget, "invalidRegionOptTarget", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
  )

  class VerifyPhoneNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the 12 digit account ID number of the Amazon Web Services
    # account that you want to access or modify with this operation.
    #
    # If you do not specify this parameter, it defaults to the Amazon Web
    # Services account of the identity used to call the operation.
    #
    # To use this parameter, the caller must be an identity in the
    # [organization's management
    # account](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#account)
    # or a delegated administrator account, and the specified account ID
    # must be a member account in the same organization. The organization
    # must have [all features
    # enabled](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_org_support-all-features.html),
    # and the organization must have [trusted
    # access](https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-account.html)
    # enabled for the Account Management service, and optionally a
    # [delegated
    # administrator](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#delegated-admin)
    # account assigned.
    #
    # **Note:**
    #
    # The management account can't specify its own `AccountId`; it must call
    # the operation in standalone context by not including the `AccountId`
    # parameter.
    #
    # To call this operation on an account that is not a member of an
    # organization, then don't specify this parameter, and call the
    # operation using an identity belonging to the account whose contacts
    # you wish to retrieve or modify.
    member account_id : ::String, "AccountId"

    # **Required.**
    # The one-time passcode (OTP) that was sent by SMS to the account's
    # primary contact phone number by a call to SendPhoneNumberVerification.
    # The code expires 5 minutes after it is sent. If you call
    # SendPhoneNumberVerification again, codes that were sent earlier no
    # longer work.
    member otp : ::String, "Otp", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", otp="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class VerifyPhoneNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The verification status of the phone number. On a successful call, the
    # value is `VERIFIED`: the passcode matched and the account's primary
    # contact phone number is now verified.
    member status : (AWS::Account::PhoneNumberVerificationStatus | ::String), "Status", converter: AWS::Account::Converters::PhoneNumberVerificationStatus

    define_shape_methods
  end
end
