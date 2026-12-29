require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Account
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "account", sdk_id: "Account")
    end

    private RETRYABLE_ERRORS_GETACCOUNTINFORMATION          = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_GETACCOUNTINFORMATION         = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_PUTACCOUNTNAME                 = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_PUTACCOUNTNAME                = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETALTERNATECONTACT            = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_GETALTERNATECONTACT           = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEALTERNATECONTACT         = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DELETEALTERNATECONTACT        = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_PUTALTERNATECONTACT            = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_PUTALTERNATECONTACT           = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETGOVCLOUDACCOUNTINFORMATION  = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_GETGOVCLOUDACCOUNTINFORMATION = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETCONTACTINFORMATION          = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_GETCONTACTINFORMATION         = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_PUTCONTACTINFORMATION          = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_PUTCONTACTINFORMATION         = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEMPACONFIGURATION         = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DELETEMPACONFIGURATION        = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETMPACONFIGURATION            = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_GETMPACONFIGURATION           = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_PUTMPACONFIGURATION            = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_PUTMPACONFIGURATION           = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_SENDPHONENUMBERVERIFICATION    = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_SENDPHONENUMBERVERIFICATION   = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_VERIFYPHONENUMBER              = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_VERIFYPHONENUMBER             = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_ACCEPTPRIMARYEMAILUPDATE       = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_ACCEPTPRIMARYEMAILUPDATE      = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETPRIMARYEMAIL                = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_GETPRIMARYEMAIL               = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETPRIMARYEMAILUPDATESTATUS    = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_GETPRIMARYEMAILUPDATESTATUS   = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_STARTPRIMARYEMAILUPDATE        = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_STARTPRIMARYEMAILUPDATE       = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_DISABLEREGION                  = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_DISABLEREGION                 = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_ENABLEREGION                   = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_ENABLEREGION                  = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETREGIONOPTSTATUS             = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_GETREGIONOPTSTATUS            = ::Set(::String){"TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTREGIONS                    = ::Set(::String){"InternalServerException", "TooManyRequestsException"}
    private THROTTLING_ERRORS_LISTREGIONS                   = ::Set(::String){"TooManyRequestsException"}
    # Retrieves information about the specified account including its
    # account name, account ID, account creation date and time, and account
    # state. To use this API, an IAM user or role must have the
    # `account:GetAccountInformation` IAM permission.
    rest_operation get_account_information, "GetAccountInformation", ::AWS::Account::GetAccountInformationRequest, ::AWS::Account::GetAccountInformationResponse, "POST", "/getAccountInformation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETACCOUNTINFORMATION, throttling_error_codes: THROTTLING_ERRORS_GETACCOUNTINFORMATION}

    # Updates the account name of the specified account. To use this API,
    # IAM principals must have the `account:PutAccountName` IAM permission.
    rest_operation put_account_name, "PutAccountName", ::AWS::Account::PutAccountNameRequest, nil, "POST", "/putAccountName", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_PUTACCOUNTNAME, throttling_error_codes: THROTTLING_ERRORS_PUTACCOUNTNAME}

    # Retrieves the specified alternate contact attached to an Amazon Web
    # Services account.
    #
    # For complete details about how to use the alternate contact
    # operations, see [Update the alternate contacts for your Amazon Web
    # Services
    # account](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-alternate.html).
    #
    # **Note:**
    #
    # Before you can update the alternate contact information for an Amazon
    # Web Services account that is managed by Organizations, you must first
    # enable integration between Amazon Web Services Account Management and
    # Organizations. For more information, see [Enable trusted access for
    # Amazon Web Services Account
    # Management](https://docs.aws.amazon.com/accounts/latest/reference/using-orgs-trusted-access.html).
    rest_operation get_alternate_contact, "GetAlternateContact", ::AWS::Account::GetAlternateContactRequest, ::AWS::Account::GetAlternateContactResponse, "POST", "/getAlternateContact",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETALTERNATECONTACT, throttling_error_codes: THROTTLING_ERRORS_GETALTERNATECONTACT}

    # Deletes the specified alternate contact from an Amazon Web Services
    # account.
    #
    # For complete details about how to use the alternate contact
    # operations, see [Update the alternate contacts for your Amazon Web
    # Services
    # account](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-alternate.html).
    #
    # **Note:**
    #
    # Before you can update the alternate contact information for an Amazon
    # Web Services account that is managed by Organizations, you must first
    # enable integration between Amazon Web Services Account Management and
    # Organizations. For more information, see [Enable trusted access for
    # Amazon Web Services Account
    # Management](https://docs.aws.amazon.com/accounts/latest/reference/using-orgs-trusted-access.html).
    rest_operation delete_alternate_contact, "DeleteAlternateContact", ::AWS::Account::DeleteAlternateContactRequest, nil, "POST", "/deleteAlternateContact", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETEALTERNATECONTACT, throttling_error_codes: THROTTLING_ERRORS_DELETEALTERNATECONTACT}

    # Modifies the specified alternate contact attached to an Amazon Web
    # Services account.
    #
    # For complete details about how to use the alternate contact
    # operations, see [Update the alternate contacts for your Amazon Web
    # Services
    # account](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-alternate.html).
    #
    # **Note:**
    #
    # Before you can update the alternate contact information for an Amazon
    # Web Services account that is managed by Organizations, you must first
    # enable integration between Amazon Web Services Account Management and
    # Organizations. For more information, see [Enable trusted access for
    # Amazon Web Services Account
    # Management](https://docs.aws.amazon.com/accounts/latest/reference/using-orgs-trusted-access.html).
    rest_operation put_alternate_contact, "PutAlternateContact", ::AWS::Account::PutAlternateContactRequest, nil, "POST", "/putAlternateContact", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_PUTALTERNATECONTACT, throttling_error_codes: THROTTLING_ERRORS_PUTALTERNATECONTACT}

    # Retrieves information about the GovCloud account linked to the
    # specified standard account (if it exists) including the GovCloud
    # account ID and state. To use this API, an IAM user or role must have
    # the `account:GetGovCloudAccountInformation` IAM permission.
    rest_operation get_gov_cloud_account_information, "GetGovCloudAccountInformation", ::AWS::Account::GetGovCloudAccountInformationRequest, ::AWS::Account::GetGovCloudAccountInformationResponse, "POST", "/getGovCloudAccountInformation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ResourceUnavailableException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETGOVCLOUDACCOUNTINFORMATION, throttling_error_codes: THROTTLING_ERRORS_GETGOVCLOUDACCOUNTINFORMATION}

    # Retrieves the primary contact information of an Amazon Web Services
    # account.
    #
    # For complete details about how to use the primary contact operations,
    # see [Update the primary contact for your Amazon Web Services
    # account](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-primary.html).
    rest_operation get_contact_information, "GetContactInformation", ::AWS::Account::GetContactInformationRequest, ::AWS::Account::GetContactInformationResponse, "POST", "/getContactInformation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCONTACTINFORMATION, throttling_error_codes: THROTTLING_ERRORS_GETCONTACTINFORMATION}

    # Updates the primary contact information of an Amazon Web Services
    # account.
    #
    # Changing the phone number doesn't send a verification code. To verify
    # the new phone number, call SendPhoneNumberVerification.
    #
    # For complete details about how to use the primary contact operations,
    # see [Update the primary contact for your Amazon Web Services
    # account](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-primary.html).
    rest_operation put_contact_information, "PutContactInformation", ::AWS::Account::PutContactInformationRequest, nil, "POST", "/putContactInformation", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_PUTCONTACTINFORMATION, throttling_error_codes: THROTTLING_ERRORS_PUTCONTACTINFORMATION}

    # Removes multi-party approval from the calling management account. This
    # operation starts an approval session for the currently associated team
    # and returns an HTTP 202 response. Multi-party approval stays in effect
    # for your account until the team approves the session.
    rest_operation delete_mpa_configuration, "DeleteMpaConfiguration", ::AWS::Account::DeleteMpaConfigurationRequest, ::AWS::Account::DeleteMpaConfigurationResponse, "POST", "/deleteMpaConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETEMPACONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_DELETEMPACONFIGURATION},
      idempotency_token: true

    # Returns the multi-party approval configuration of the calling account,
    # which must be the management account of an organization. A call from
    # any other account returns an `AccessDeniedException`.
    rest_operation get_mpa_configuration, "GetMpaConfiguration", ::AWS::Account::GetMpaConfigurationRequest, ::AWS::Account::GetMpaConfigurationResponse, "POST", "/getMpaConfiguration",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMPACONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_GETMPACONFIGURATION}

    # Enables multi-party approval for the calling management account, or
    # changes its approval team. The operation starts the required approval
    # sessions and returns an HTTP 202 response. The change takes effect
    # only after every session is approved.
    #
    # To enable multi-party approval, the new team must approve. To change
    # the team, both the new team and the currently associated team must
    # approve.
    #
    # Each approval session lasts 24 hours. If a session is rejected or
    # expires, the configuration doesn't change. The account can have only
    # one pending configuration request at a time.
    #
    # When multi-party approval isn't yet enabled, the request must come
    # from the root user of the management account.
    rest_operation put_mpa_configuration, "PutMpaConfiguration", ::AWS::Account::PutMpaConfigurationRequest, ::AWS::Account::PutMpaConfigurationResponse, "POST", "/putMpaConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_PUTMPACONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_PUTMPACONFIGURATION},
      idempotency_token: true

    # Sends a one-time passcode (OTP) by SMS to the primary contact phone
    # number that is currently associated with the specified Amazon Web
    # Services account, to begin verifying that phone number. You do not
    # supply a phone number in the request; the operation uses the number
    # currently on file for the account. To use this operation, you must
    # have the `account:SendPhoneNumberVerification` IAM permission. After
    # the code is delivered, call VerifyPhoneNumber with that code to
    # complete verification.
    #
    # For complete details about how to use the primary contact operations,
    # see [Update the primary contact for your Amazon Web Services
    # account](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-primary.html).
    rest_operation send_phone_number_verification, "SendPhoneNumberVerification", ::AWS::Account::SendPhoneNumberVerificationRequest, ::AWS::Account::SendPhoneNumberVerificationResponse, "POST", "/sendPhoneNumberVerification",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SENDPHONENUMBERVERIFICATION, throttling_error_codes: THROTTLING_ERRORS_SENDPHONENUMBERVERIFICATION}

    # Completes verification of the primary contact phone number for the
    # specified Amazon Web Services account by submitting the one-time
    # passcode (OTP) that was delivered by SendPhoneNumberVerification. You
    # do not supply a phone number in the request; the operation verifies
    # the number that the code was sent to. To use this operation, you must
    # have the `account:VerifyPhoneNumber` IAM permission.
    #
    # If the primary contact phone number changes after you call
    # SendPhoneNumberVerification, this operation returns a
    # `ConflictException`. Call SendPhoneNumberVerification again to send a
    # code to the current phone number. If the code is incorrect or has
    # expired, request a new code and try again.
    #
    # For complete details about how to use the primary contact operations,
    # see [Update the primary contact for your Amazon Web Services
    # account](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-contact-primary.html).
    rest_operation verify_phone_number, "VerifyPhoneNumber", ::AWS::Account::VerifyPhoneNumberRequest, ::AWS::Account::VerifyPhoneNumberResponse, "POST", "/verifyPhoneNumber",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_VERIFYPHONENUMBER, throttling_error_codes: THROTTLING_ERRORS_VERIFYPHONENUMBER}

    # Accepts the request that originated from StartPrimaryEmailUpdate to
    # update the primary email address (also known as the root user email
    # address) for the specified account.
    rest_operation accept_primary_email_update, "AcceptPrimaryEmailUpdate", ::AWS::Account::AcceptPrimaryEmailUpdateRequest, ::AWS::Account::AcceptPrimaryEmailUpdateResponse, "POST", "/acceptPrimaryEmailUpdate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_ACCEPTPRIMARYEMAILUPDATE, throttling_error_codes: THROTTLING_ERRORS_ACCEPTPRIMARYEMAILUPDATE}

    # Retrieves the primary email address for the specified account.
    rest_operation get_primary_email, "GetPrimaryEmail", ::AWS::Account::GetPrimaryEmailRequest, ::AWS::Account::GetPrimaryEmailResponse, "POST", "/getPrimaryEmail",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPRIMARYEMAIL, throttling_error_codes: THROTTLING_ERRORS_GETPRIMARYEMAIL}

    # Retrieves the status of the most recent primary email update for the
    # specified account. For more information about updating the primary
    # email address, see [Update the primary email address for your AWS
    # account](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-update-root-user-email.html).
    rest_operation get_primary_email_update_status, "GetPrimaryEmailUpdateStatus", ::AWS::Account::GetPrimaryEmailUpdateStatusRequest, ::AWS::Account::GetPrimaryEmailUpdateStatusResponse, "POST", "/getPrimaryEmailUpdateStatus",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPRIMARYEMAILUPDATESTATUS, throttling_error_codes: THROTTLING_ERRORS_GETPRIMARYEMAILUPDATESTATUS}

    # Starts the process to update the primary email address for the
    # specified account.
    rest_operation start_primary_email_update, "StartPrimaryEmailUpdate", ::AWS::Account::StartPrimaryEmailUpdateRequest, ::AWS::Account::StartPrimaryEmailUpdateResponse, "POST", "/startPrimaryEmailUpdate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_STARTPRIMARYEMAILUPDATE, throttling_error_codes: THROTTLING_ERRORS_STARTPRIMARYEMAILUPDATE}

    # Disables (opts-out) a particular Region for an account.
    #
    # **Note:**
    #
    # The act of disabling a Region will remove all IAM access to any
    # resources that reside in that Region.
    rest_operation disable_region, "DisableRegion", ::AWS::Account::DisableRegionRequest, nil, "POST", "/disableRegion", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DISABLEREGION, throttling_error_codes: THROTTLING_ERRORS_DISABLEREGION}

    # Enables (opts-in) a particular Region for an account.
    rest_operation enable_region, "EnableRegion", ::AWS::Account::EnableRegionRequest, nil, "POST", "/enableRegion", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_ENABLEREGION, throttling_error_codes: THROTTLING_ERRORS_ENABLEREGION}

    # Retrieves the opt-in status of a particular Region.
    rest_operation get_region_opt_status, "GetRegionOptStatus", ::AWS::Account::GetRegionOptStatusRequest, ::AWS::Account::GetRegionOptStatusResponse, "POST", "/getRegionOptStatus",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETREGIONOPTSTATUS, throttling_error_codes: THROTTLING_ERRORS_GETREGIONOPTSTATUS}

    # Lists all the Regions for a given account and their respective opt-in
    # statuses. Optionally, this list can be filtered by the
    # `region-opt-status-contains` parameter.
    rest_operation list_regions, "ListRegions", ::AWS::Account::ListRegionsRequest, ::AWS::Account::ListRegionsResponse, "POST", "/listRegions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTREGIONS, throttling_error_codes: THROTTLING_ERRORS_LISTREGIONS}

    def list_regions_pages(input : ListRegionsRequest) : ::Iterator(ListRegionsResponse)
      Paginators::ListRegions.new(self, input)
    end

    define_kwargs_overload(:list_regions_pages, ListRegionsRequest, ::Iterator(ListRegionsResponse))

    def list_regions_each_item(input : ListRegionsRequest) : ::Iterator(Region)
      list_regions_pages(input).flat_map do |page|
        page.regions || ::Array(Region?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_regions_each_item, ListRegionsRequest, ::Iterator(Region))
    OPERATIONS = {
      {name: :get_account_information, input: GetAccountInformationRequest, output: GetAccountInformationResponse, kind: :request},
      {name: :put_account_name, input: PutAccountNameRequest, output: Nil, kind: :request},
      {name: :get_alternate_contact, input: GetAlternateContactRequest, output: GetAlternateContactResponse, kind: :request},
      {name: :delete_alternate_contact, input: DeleteAlternateContactRequest, output: Nil, kind: :request},
      {name: :put_alternate_contact, input: PutAlternateContactRequest, output: Nil, kind: :request},
      {name: :get_gov_cloud_account_information, input: GetGovCloudAccountInformationRequest, output: GetGovCloudAccountInformationResponse, kind: :request},
      {name: :get_contact_information, input: GetContactInformationRequest, output: GetContactInformationResponse, kind: :request},
      {name: :put_contact_information, input: PutContactInformationRequest, output: Nil, kind: :request},
      {name: :delete_mpa_configuration, input: DeleteMpaConfigurationRequest, output: DeleteMpaConfigurationResponse, kind: :request},
      {name: :get_mpa_configuration, input: GetMpaConfigurationRequest, output: GetMpaConfigurationResponse, kind: :request},
      {name: :put_mpa_configuration, input: PutMpaConfigurationRequest, output: PutMpaConfigurationResponse, kind: :request},
      {name: :send_phone_number_verification, input: SendPhoneNumberVerificationRequest, output: SendPhoneNumberVerificationResponse, kind: :request},
      {name: :verify_phone_number, input: VerifyPhoneNumberRequest, output: VerifyPhoneNumberResponse, kind: :request},
      {name: :accept_primary_email_update, input: AcceptPrimaryEmailUpdateRequest, output: AcceptPrimaryEmailUpdateResponse, kind: :request},
      {name: :get_primary_email, input: GetPrimaryEmailRequest, output: GetPrimaryEmailResponse, kind: :request},
      {name: :get_primary_email_update_status, input: GetPrimaryEmailUpdateStatusRequest, output: GetPrimaryEmailUpdateStatusResponse, kind: :request},
      {name: :start_primary_email_update, input: StartPrimaryEmailUpdateRequest, output: StartPrimaryEmailUpdateResponse, kind: :request},
      {name: :disable_region, input: DisableRegionRequest, output: Nil, kind: :request},
      {name: :enable_region, input: EnableRegionRequest, output: Nil, kind: :request},
      {name: :get_region_opt_status, input: GetRegionOptStatusRequest, output: GetRegionOptStatusResponse, kind: :request},
      {name: :list_regions, input: ListRegionsRequest, output: ListRegionsResponse, kind: :request},
    }
  end
end
