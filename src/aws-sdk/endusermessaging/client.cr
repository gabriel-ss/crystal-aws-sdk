require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::EndUserMessaging
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("end-user-messaging", config, sdk_id: "EndUserMessaging")
    end

    private RETRYABLE_ERRORS_GETAGREEMENT                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAGREEMENT                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETJOB                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETJOB                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAGREEMENTS                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTAGREEMENTS                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTJOBS                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTJOBS                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SENDNOTIFYCODEVERIFICATION           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SENDNOTIFYCODEVERIFICATION          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_VALIDATENOTIFYCODEVERIFICATION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_VALIDATENOTIFYCODEVERIFICATION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEAGREEMENTACCEPTANCE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEAGREEMENTACCEPTANCE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAGREEMENTACCEPTANCE               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAGREEMENTACCEPTANCE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEAGREEMENTACCEPTANCE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEAGREEMENTACCEPTANCE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAGREEMENTACCEPTANCE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEAGREEMENTACCEPTANCE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAGREEMENTACCEPTANCES             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTAGREEMENTACCEPTANCES            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEBRANDPROFILE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEBRANDPROFILE                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETBRANDPROFILE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETBRANDPROFILE                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEBRANDPROFILE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEBRANDPROFILE                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEBRANDPROFILE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEBRANDPROFILE                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTBRANDPROFILES                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTBRANDPROFILES                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEBRANDPROFILEATTRIBUTES         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEBRANDPROFILEATTRIBUTES        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEREGISTRATIONSFROMBRANDPROFILE  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEREGISTRATIONSFROMBRANDPROFILE = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEBRANDPROFILEATTRIBUTE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEBRANDPROFILEATTRIBUTE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETBRANDPROFILEATTRIBUTE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETBRANDPROFILEATTRIBUTE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTBRANDPROFILEATTRIBUTES           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTBRANDPROFILEATTRIBUTES          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREGISTRATIONSFROMBRANDPROFILE    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTREGISTRATIONSFROMBRANDPROFILE   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEBRANDPROFILEATTRIBUTE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEBRANDPROFILEATTRIBUTE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEBRANDPROFILEFROMREGISTRATION   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEBRANDPROFILEFROMREGISTRATION  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEREGISTRATIONSFROMBRANDPROFILE  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEREGISTRATIONSFROMBRANDPROFILE = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEBRANDPROFILEFROMREGISTRATION   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEBRANDPROFILEFROMREGISTRATION  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATENOTIFYCODECONFIGURATION        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATENOTIFYCODECONFIGURATION       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETNOTIFYCODECONFIGURATION           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETNOTIFYCODECONFIGURATION          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATENOTIFYCODECONFIGURATION        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATENOTIFYCODECONFIGURATION       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETENOTIFYCODECONFIGURATION        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETENOTIFYCODECONFIGURATION       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTNOTIFYCODECONFIGURATIONS         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTNOTIFYCODECONFIGURATIONS        = ::Set(::String){"ThrottlingException"}
    # Retrieves an agreement, including a presigned URL for its document. If
    # the agreement name or version doesn't exist, the operation returns a
    # ValidationException. The operation also returns agreements that aren't
    # active, so that you can preview upcoming features.
    rest_operation get_agreement, "GetAgreement", ::AWS::EndUserMessaging::GetAgreementRequest, ::AWS::EndUserMessaging::GetAgreementResponse, "GET", "/v1/agreements/{agreementName}", path_shape: "GetAgreementInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETAGREEMENT, throttling_error_codes: THROTTLING_ERRORS_GETAGREEMENT}

    # Retrieves the current state of an asynchronous job, including its
    # status and any resources that it created or updated.
    rest_operation get_job, "GetJob", ::AWS::EndUserMessaging::GetJobRequest, ::AWS::EndUserMessaging::Job, "GET", "/v1/jobs/{jobId}", path_shape: "GetJobInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETJOB, throttling_error_codes: THROTTLING_ERRORS_GETJOB}

    # Retrieves a paginated list of agreements. The response doesn't include
    # the agreementUrl of each agreement. To retrieve the document, use
    # GetAgreement. Use the nextToken parameter to retrieve additional
    # results. You can filter by the agreementName and agreementStatus
    # names.
    rest_operation list_agreements, "ListAgreements", ::AWS::EndUserMessaging::ListAgreementsRequest, ::AWS::EndUserMessaging::ListAgreementsResponse, "POST", "/v1/agreements/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTAGREEMENTS, throttling_error_codes: THROTTLING_ERRORS_LISTAGREEMENTS}

    # Retrieves a paginated list of the asynchronous jobs in your account.
    # You can filter the results by status, brand profile, or operation
    # type.
    rest_operation list_jobs, "ListJobs", ::AWS::EndUserMessaging::ListJobsRequest, ::AWS::EndUserMessaging::ListJobsResponse, "GET", "/v1/jobs",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTJOBS, throttling_error_codes: THROTTLING_ERRORS_LISTJOBS}

    # Retrieves the tags that are associated with a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::EndUserMessaging::ListTagsForResourceRequest, ::AWS::EndUserMessaging::ListTagsForResourceResponse, "GET", "/v1/tags/{resourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Generates a one-time passcode and delivers it to a recipient over the
    # requested channel. The passcode policy is captured from the referenced
    # notify code configuration at the time of the request, so later updates
    # to the configuration do not affect verifications that are already in
    # progress.
    rest_operation send_notify_code_verification, "SendNotifyCodeVerification", ::AWS::EndUserMessaging::SendNotifyCodeVerificationRequest, ::AWS::EndUserMessaging::SendNotifyCodeVerificationResponse, "POST", "/v1/notify-code-verifications/send",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDNOTIFYCODEVERIFICATION, throttling_error_codes: THROTTLING_ERRORS_SENDNOTIFYCODEVERIFICATION}

    # Adds or overwrites the tags on a resource.
    rest_operation tag_resource, "TagResource", ::AWS::EndUserMessaging::TagResourceRequest, ::AWS::EndUserMessaging::TagResourceResponse, "POST", "/v1/tags/{resourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes the specified tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::EndUserMessaging::UntagResourceRequest, ::AWS::EndUserMessaging::UntagResourceResponse, "DELETE", "/v1/tags/{resourceArn}", path_shape: "UntagResourceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Validates a one-time passcode that a recipient submitted. Validation
    # succeeds when the passcode matches, the validity period has not
    # elapsed, and the maximum number of attempts has not been exceeded.
    rest_operation validate_notify_code_verification, "ValidateNotifyCodeVerification", ::AWS::EndUserMessaging::ValidateNotifyCodeVerificationRequest, ::AWS::EndUserMessaging::ValidateNotifyCodeVerificationResponse, "POST", "/v1/notify-code-verifications/validate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_VALIDATENOTIFYCODEVERIFICATION, throttling_error_codes: THROTTLING_ERRORS_VALIDATENOTIFYCODEVERIFICATION}

    # Accepts an agreement for your account. An account has at most one
    # agreement acceptance for each agreement, in any status. If you
    # withdrew an acceptance, use UpdateAgreementAcceptance to accept again.
    # If AWS revoked your acceptance, you can't create a new one.
    rest_operation create_agreement_acceptance, "CreateAgreementAcceptance", ::AWS::EndUserMessaging::CreateAgreementAcceptanceRequest, ::AWS::EndUserMessaging::CreateAgreementAcceptanceResponse, "POST", "/v1/agreement-acceptances",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEAGREEMENTACCEPTANCE, throttling_error_codes: THROTTLING_ERRORS_CREATEAGREEMENTACCEPTANCE}

    # Retrieves an agreement acceptance.
    rest_operation get_agreement_acceptance, "GetAgreementAcceptance", ::AWS::EndUserMessaging::GetAgreementAcceptanceRequest, ::AWS::EndUserMessaging::GetAgreementAcceptanceResponse, "GET", "/v1/agreement-acceptances/{acceptanceId+}", path_shape: "GetAgreementAcceptanceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETAGREEMENTACCEPTANCE, throttling_error_codes: THROTTLING_ERRORS_GETAGREEMENTACCEPTANCE}

    # Withdraws an agreement acceptance, accepts again after a withdrawal,
    # or accepts the latest version of the agreement. You can't update an
    # agreement acceptance while its status is REVOKED.
    rest_operation update_agreement_acceptance, "UpdateAgreementAcceptance", ::AWS::EndUserMessaging::UpdateAgreementAcceptanceRequest, ::AWS::EndUserMessaging::UpdateAgreementAcceptanceResponse, "PUT", "/v1/agreement-acceptances/{acceptanceId+}", path_shape: "UpdateAgreementAcceptanceInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEAGREEMENTACCEPTANCE, throttling_error_codes: THROTTLING_ERRORS_UPDATEAGREEMENTACCEPTANCE}

    # Deletes an agreement acceptance. A later CreateAgreementAcceptance
    # returns a new ID. You can't delete an agreement acceptance while its
    # status is REVOKED. To withdraw your acceptance but keep the record
    # visible, use UpdateAgreementAcceptance with an acceptanceStatus of
    # WITHDRAWN.
    rest_operation delete_agreement_acceptance, "DeleteAgreementAcceptance", ::AWS::EndUserMessaging::DeleteAgreementAcceptanceRequest, ::AWS::EndUserMessaging::DeleteAgreementAcceptanceResponse, "DELETE", "/v1/agreement-acceptances/{acceptanceId+}", path_shape: "DeleteAgreementAcceptanceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAGREEMENTACCEPTANCE, throttling_error_codes: THROTTLING_ERRORS_DELETEAGREEMENTACCEPTANCE}

    # Retrieves a paginated list of the agreement acceptances in your
    # account. The response doesn't include the agreements. Use the
    # nextToken parameter to retrieve additional results. You can filter by
    # the agreementName and acceptanceStatus names.
    rest_operation list_agreement_acceptances, "ListAgreementAcceptances", ::AWS::EndUserMessaging::ListAgreementAcceptancesRequest, ::AWS::EndUserMessaging::ListAgreementAcceptancesResponse, "POST", "/v1/agreement-acceptances/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTAGREEMENTACCEPTANCES, throttling_error_codes: THROTTLING_ERRORS_LISTAGREEMENTACCEPTANCES}

    # Creates a brand profile. A brand profile is a lightweight container
    # that holds your brand identity information as flexible attributes.
    # After you create a brand profile, use the CreateBrandProfileAttributes
    # operation to add company information, addresses, compliance documents,
    # and logos.
    rest_operation create_brand_profile, "CreateBrandProfile", ::AWS::EndUserMessaging::CreateBrandProfileRequest, ::AWS::EndUserMessaging::CreateBrandProfileResponse, "POST", "/v1/brand-profiles",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEBRANDPROFILE, throttling_error_codes: THROTTLING_ERRORS_CREATEBRANDPROFILE},
      idempotency_token: true

    # Retrieves the metadata for a brand profile, including its name,
    # status, deletion protection setting, and timestamps. To retrieve the
    # attributes of the profile, use the ListBrandProfileAttributes
    # operation.
    rest_operation get_brand_profile, "GetBrandProfile", ::AWS::EndUserMessaging::GetBrandProfileRequest, ::AWS::EndUserMessaging::GetBrandProfileResponse, "GET", "/v1/brand-profiles/{brandProfileId+}", path_shape: "GetBrandProfileInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETBRANDPROFILE, throttling_error_codes: THROTTLING_ERRORS_GETBRANDPROFILE}

    # Updates the name or the deletion protection setting of a brand
    # profile. To change the information that is stored in the profile, use
    # the brand profile attribute operations.
    rest_operation update_brand_profile, "UpdateBrandProfile", ::AWS::EndUserMessaging::UpdateBrandProfileRequest, ::AWS::EndUserMessaging::UpdateBrandProfileResponse, "PUT", "/v1/brand-profiles/{brandProfileId+}", path_shape: "UpdateBrandProfileInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEBRANDPROFILE, throttling_error_codes: THROTTLING_ERRORS_UPDATEBRANDPROFILE}

    # Deletes a brand profile. This operation also deletes the attributes of
    # the profile and any associated media. The request fails if deletion
    # protection is enabled for the profile.
    rest_operation delete_brand_profile, "DeleteBrandProfile", ::AWS::EndUserMessaging::DeleteBrandProfileRequest, ::AWS::EndUserMessaging::DeleteBrandProfileResponse, "DELETE", "/v1/brand-profiles/{brandProfileId+}", path_shape: "DeleteBrandProfileInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEBRANDPROFILE, throttling_error_codes: THROTTLING_ERRORS_DELETEBRANDPROFILE}

    # Retrieves a paginated list of the brand profiles in your account. Use
    # the nextToken parameter to retrieve additional results.
    rest_operation list_brand_profiles, "ListBrandProfiles", ::AWS::EndUserMessaging::ListBrandProfilesRequest, ::AWS::EndUserMessaging::ListBrandProfilesResponse, "GET", "/v1/brand-profiles",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTBRANDPROFILES, throttling_error_codes: THROTTLING_ERRORS_LISTBRANDPROFILES}

    # Creates up to 10 attributes for a brand profile in a single request.
    # For attributes of type IMAGE or DOCUMENT, the response includes a
    # presigned Amazon S3 URL that you use to upload the media. This
    # operation is atomic: either all of the attributes are created, or none
    # of them are.
    rest_operation create_brand_profile_attributes, "CreateBrandProfileAttributes", ::AWS::EndUserMessaging::CreateBrandProfileAttributesRequest, ::AWS::EndUserMessaging::CreateBrandProfileAttributesResponse, "POST", "/v1/brand-profiles/{brandProfileId}/attributes", path_shape: "CreateBrandProfileAttributesInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEBRANDPROFILEATTRIBUTES, throttling_error_codes: THROTTLING_ERRORS_CREATEBRANDPROFILEATTRIBUTES},
      idempotency_token: true

    # Creates one or more registrations in the DRAFT state and prefills
    # their fields from the attributes of a brand profile. This operation
    # runs asynchronously. Use the GetJob operation to track its progress.
    rest_operation create_registrations_from_brand_profile, "CreateRegistrationsFromBrandProfile", ::AWS::EndUserMessaging::CreateRegistrationsFromBrandProfileRequest, ::AWS::EndUserMessaging::CreateRegistrationsFromBrandProfileResponse, "POST", "/v1/brand-profiles/{brandProfileId}/create-registrations", path_shape: "CreateRegistrationsFromBrandProfileInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEREGISTRATIONSFROMBRANDPROFILE, throttling_error_codes: THROTTLING_ERRORS_CREATEREGISTRATIONSFROMBRANDPROFILE},
      idempotency_token: true

    # Deletes a brand profile attribute. If the attribute stores media, this
    # operation also deletes the associated media.
    rest_operation delete_brand_profile_attribute, "DeleteBrandProfileAttribute", ::AWS::EndUserMessaging::DeleteBrandProfileAttributeRequest, ::AWS::EndUserMessaging::DeleteBrandProfileAttributeResponse, "DELETE", "/v1/brand-profiles/{brandProfileId}/attributes/{attributeName}", path_shape: "DeleteBrandProfileAttributeInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETEBRANDPROFILEATTRIBUTE, throttling_error_codes: THROTTLING_ERRORS_DELETEBRANDPROFILEATTRIBUTE}

    # Retrieves a single brand profile attribute.
    rest_operation get_brand_profile_attribute, "GetBrandProfileAttribute", ::AWS::EndUserMessaging::GetBrandProfileAttributeRequest, ::AWS::EndUserMessaging::GetBrandProfileAttributeResponse, "GET", "/v1/brand-profiles/{brandProfileId}/attributes/{attributeName}", path_shape: "GetBrandProfileAttributeInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETBRANDPROFILEATTRIBUTE, throttling_error_codes: THROTTLING_ERRORS_GETBRANDPROFILEATTRIBUTE}

    # Retrieves a paginated list of the attributes for a brand profile.
    rest_operation list_brand_profile_attributes, "ListBrandProfileAttributes", ::AWS::EndUserMessaging::ListBrandProfileAttributesRequest, ::AWS::EndUserMessaging::ListBrandProfileAttributesResponse, "GET", "/v1/brand-profiles/{brandProfileId}/attributes", path_shape: "ListBrandProfileAttributesInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTBRANDPROFILEATTRIBUTES, throttling_error_codes: THROTTLING_ERRORS_LISTBRANDPROFILEATTRIBUTES}

    # Retrieves a paginated list of the registrations that were created from
    # a brand profile through the synchronization operations.
    rest_operation list_registrations_from_brand_profile, "ListRegistrationsFromBrandProfile", ::AWS::EndUserMessaging::ListRegistrationsFromBrandProfileRequest, ::AWS::EndUserMessaging::ListRegistrationsFromBrandProfileResponse, "GET", "/v1/brand-profiles/{brandProfileId}/registrations", path_shape: "ListRegistrationsFromBrandProfileInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTREGISTRATIONSFROMBRANDPROFILE, throttling_error_codes: THROTTLING_ERRORS_LISTREGISTRATIONSFROMBRANDPROFILE}

    # Updates the value, description, or category of an existing brand
    # profile attribute.
    rest_operation update_brand_profile_attribute, "UpdateBrandProfileAttribute", ::AWS::EndUserMessaging::UpdateBrandProfileAttributeRequest, ::AWS::EndUserMessaging::UpdateBrandProfileAttributeResponse, "PUT", "/v1/brand-profiles/{brandProfileId}/attributes/{attributeName}", path_shape: "UpdateBrandProfileAttributeInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEBRANDPROFILEATTRIBUTE, throttling_error_codes: THROTTLING_ERRORS_UPDATEBRANDPROFILEATTRIBUTE}

    # Imports or refreshes the attributes of an existing brand profile from
    # an existing registration. This operation runs asynchronously. Use the
    # GetJob operation to track its progress.
    rest_operation update_brand_profile_from_registration, "UpdateBrandProfileFromRegistration", ::AWS::EndUserMessaging::UpdateBrandProfileFromRegistrationRequest, ::AWS::EndUserMessaging::UpdateBrandProfileFromRegistrationResponse, "POST", "/v1/brand-profiles/{brandProfileId}/update-from-registration", path_shape: "UpdateBrandProfileFromRegistrationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEBRANDPROFILEFROMREGISTRATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEBRANDPROFILEFROMREGISTRATION},
      idempotency_token: true

    # Repushes the attributes of a brand profile into existing DRAFT
    # registrations. This operation runs asynchronously. Use the GetJob
    # operation to track its progress.
    rest_operation update_registrations_from_brand_profile, "UpdateRegistrationsFromBrandProfile", ::AWS::EndUserMessaging::UpdateRegistrationsFromBrandProfileRequest, ::AWS::EndUserMessaging::UpdateRegistrationsFromBrandProfileResponse, "POST", "/v1/brand-profiles/{brandProfileId}/update-registrations", path_shape: "UpdateRegistrationsFromBrandProfileInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEREGISTRATIONSFROMBRANDPROFILE, throttling_error_codes: THROTTLING_ERRORS_UPDATEREGISTRATIONSFROMBRANDPROFILE},
      idempotency_token: true

    # Creates a brand profile and populates its attributes from an existing
    # registration. This operation runs asynchronously. Use the GetJob
    # operation to track its progress.
    rest_operation create_brand_profile_from_registration, "CreateBrandProfileFromRegistration", ::AWS::EndUserMessaging::CreateBrandProfileFromRegistrationRequest, ::AWS::EndUserMessaging::CreateBrandProfileFromRegistrationResponse, "POST", "/v1/brand-profiles/create-from-registration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEBRANDPROFILEFROMREGISTRATION, throttling_error_codes: THROTTLING_ERRORS_CREATEBRANDPROFILEFROMREGISTRATION},
      idempotency_token: true

    # Creates a notify code configuration. A notify code configuration is a
    # reusable policy that defines how one-time passcodes are generated and
    # rendered, including the code type, length, validity period, maximum
    # number of attempts, and channel templates.
    rest_operation create_notify_code_configuration, "CreateNotifyCodeConfiguration", ::AWS::EndUserMessaging::CreateNotifyCodeConfigurationRequest, ::AWS::EndUserMessaging::CreateNotifyCodeConfigurationResponse, "POST", "/v1/notify-code-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATENOTIFYCODECONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_CREATENOTIFYCODECONFIGURATION},
      idempotency_token: true

    # Retrieves a notify code configuration.
    rest_operation get_notify_code_configuration, "GetNotifyCodeConfiguration", ::AWS::EndUserMessaging::GetNotifyCodeConfigurationRequest, ::AWS::EndUserMessaging::GetNotifyCodeConfigurationResponse, "GET", "/v1/notify-code-configurations/{notifyCodeConfigurationId+}", path_shape: "GetNotifyCodeConfigurationInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETNOTIFYCODECONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_GETNOTIFYCODECONFIGURATION}

    # Updates the mutable fields of a notify code configuration. Only the
    # fields that you supply are changed. For the template and language
    # fields, supplying an empty value clears the currently stored value.
    rest_operation update_notify_code_configuration, "UpdateNotifyCodeConfiguration", ::AWS::EndUserMessaging::UpdateNotifyCodeConfigurationRequest, ::AWS::EndUserMessaging::UpdateNotifyCodeConfigurationResponse, "PUT", "/v1/notify-code-configurations/{notifyCodeConfigurationId+}", path_shape: "UpdateNotifyCodeConfigurationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATENOTIFYCODECONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_UPDATENOTIFYCODECONFIGURATION}

    # Deletes a notify code configuration. Verifications that are already in
    # progress are not affected, because they capture the policy at the time
    # that the passcode was sent.
    rest_operation delete_notify_code_configuration, "DeleteNotifyCodeConfiguration", ::AWS::EndUserMessaging::DeleteNotifyCodeConfigurationRequest, ::AWS::EndUserMessaging::DeleteNotifyCodeConfigurationResponse, "DELETE", "/v1/notify-code-configurations/{notifyCodeConfigurationId+}", path_shape: "DeleteNotifyCodeConfigurationInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETENOTIFYCODECONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_DELETENOTIFYCODECONFIGURATION}

    # Retrieves a paginated list of the notify code configurations in your
    # account.
    rest_operation list_notify_code_configurations, "ListNotifyCodeConfigurations", ::AWS::EndUserMessaging::ListNotifyCodeConfigurationsRequest, ::AWS::EndUserMessaging::ListNotifyCodeConfigurationsResponse, "GET", "/v1/notify-code-configurations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTNOTIFYCODECONFIGURATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTNOTIFYCODECONFIGURATIONS}

    def list_agreements_pages(input : ListAgreementsRequest) : ::Iterator(ListAgreementsResponse)
      Paginators::ListAgreements.new(self, input)
    end

    define_kwargs_overload(:list_agreements_pages, ListAgreementsRequest, ::Iterator(ListAgreementsResponse))

    def list_agreements_each_item(input : ListAgreementsRequest) : ::Iterator(Agreement)
      list_agreements_pages(input).flat_map do |page|
        page.agreements || ::Array(Agreement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agreements_each_item, ListAgreementsRequest, ::Iterator(Agreement))

    def list_jobs_pages(input : ListJobsRequest) : ::Iterator(ListJobsResponse)
      Paginators::ListJobs.new(self, input)
    end

    define_kwargs_overload(:list_jobs_pages, ListJobsRequest, ::Iterator(ListJobsResponse))

    def list_jobs_each_item(input : ListJobsRequest) : ::Iterator(JobSummary)
      list_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(JobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_jobs_each_item, ListJobsRequest, ::Iterator(JobSummary))

    def list_agreement_acceptances_pages(input : ListAgreementAcceptancesRequest) : ::Iterator(ListAgreementAcceptancesResponse)
      Paginators::ListAgreementAcceptances.new(self, input)
    end

    define_kwargs_overload(:list_agreement_acceptances_pages, ListAgreementAcceptancesRequest, ::Iterator(ListAgreementAcceptancesResponse))

    def list_agreement_acceptances_each_item(input : ListAgreementAcceptancesRequest) : ::Iterator(AgreementAcceptance)
      list_agreement_acceptances_pages(input).flat_map do |page|
        page.agreement_acceptances || ::Array(AgreementAcceptance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agreement_acceptances_each_item, ListAgreementAcceptancesRequest, ::Iterator(AgreementAcceptance))

    def list_brand_profiles_pages(input : ListBrandProfilesRequest) : ::Iterator(ListBrandProfilesResponse)
      Paginators::ListBrandProfiles.new(self, input)
    end

    define_kwargs_overload(:list_brand_profiles_pages, ListBrandProfilesRequest, ::Iterator(ListBrandProfilesResponse))

    def list_brand_profiles_each_item(input : ListBrandProfilesRequest) : ::Iterator(BrandProfileInfo)
      list_brand_profiles_pages(input).flat_map do |page|
        page.brand_profiles || ::Array(BrandProfileInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_brand_profiles_each_item, ListBrandProfilesRequest, ::Iterator(BrandProfileInfo))

    def list_brand_profile_attributes_pages(input : ListBrandProfileAttributesRequest) : ::Iterator(ListBrandProfileAttributesResponse)
      Paginators::ListBrandProfileAttributes.new(self, input)
    end

    define_kwargs_overload(:list_brand_profile_attributes_pages, ListBrandProfileAttributesRequest, ::Iterator(ListBrandProfileAttributesResponse))

    def list_brand_profile_attributes_each_item(input : ListBrandProfileAttributesRequest) : ::Iterator(BrandProfileAttributeSummary)
      list_brand_profile_attributes_pages(input).flat_map do |page|
        page.brand_profile_attributes || ::Array(BrandProfileAttributeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_brand_profile_attributes_each_item, ListBrandProfileAttributesRequest, ::Iterator(BrandProfileAttributeSummary))

    def list_registrations_from_brand_profile_pages(input : ListRegistrationsFromBrandProfileRequest) : ::Iterator(ListRegistrationsFromBrandProfileResponse)
      Paginators::ListRegistrationsFromBrandProfile.new(self, input)
    end

    define_kwargs_overload(:list_registrations_from_brand_profile_pages, ListRegistrationsFromBrandProfileRequest, ::Iterator(ListRegistrationsFromBrandProfileResponse))

    def list_registrations_from_brand_profile_each_item(input : ListRegistrationsFromBrandProfileRequest) : ::Iterator(RegistrationAssociationSummary)
      list_registrations_from_brand_profile_pages(input).flat_map do |page|
        page.registration_associations || ::Array(RegistrationAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_registrations_from_brand_profile_each_item, ListRegistrationsFromBrandProfileRequest, ::Iterator(RegistrationAssociationSummary))

    def list_notify_code_configurations_pages(input : ListNotifyCodeConfigurationsRequest) : ::Iterator(ListNotifyCodeConfigurationsResponse)
      Paginators::ListNotifyCodeConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_notify_code_configurations_pages, ListNotifyCodeConfigurationsRequest, ::Iterator(ListNotifyCodeConfigurationsResponse))

    def list_notify_code_configurations_each_item(input : ListNotifyCodeConfigurationsRequest) : ::Iterator(NotifyCodeConfiguration)
      list_notify_code_configurations_pages(input).flat_map do |page|
        page.notify_code_configurations || ::Array(NotifyCodeConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_notify_code_configurations_each_item, ListNotifyCodeConfigurationsRequest, ::Iterator(NotifyCodeConfiguration))

    # Wait until an async job reaches the SUCCESS terminal state.
    def wait_until_job_success(input : GetJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : Job
      AWS::Waiters.poll(
        waiter_name: "JobSuccess",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : Job? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "SUCCESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(Job)
    end

    define_kwargs_overload_for_waiter(:wait_until_job_success, GetJobRequest, Job)

    # Wait until a brand profile reaches the ACTIVE state.
    def wait_until_brand_profile_active(input : GetBrandProfileRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetBrandProfileResponse
      AWS::Waiters.poll(
        waiter_name: "BrandProfileActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetBrandProfileResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_brand_profile(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "BLOCKED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(GetBrandProfileResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_brand_profile_active, GetBrandProfileRequest, GetBrandProfileResponse)
    OPERATIONS = {
      {name: :get_agreement, input: GetAgreementRequest, output: GetAgreementResponse, kind: :request},
      {name: :get_job, input: GetJobRequest, output: Job, kind: :request},
      {name: :list_agreements, input: ListAgreementsRequest, output: ListAgreementsResponse, kind: :request},
      {name: :list_jobs, input: ListJobsRequest, output: ListJobsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :send_notify_code_verification, input: SendNotifyCodeVerificationRequest, output: SendNotifyCodeVerificationResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :validate_notify_code_verification, input: ValidateNotifyCodeVerificationRequest, output: ValidateNotifyCodeVerificationResponse, kind: :request},
      {name: :create_agreement_acceptance, input: CreateAgreementAcceptanceRequest, output: CreateAgreementAcceptanceResponse, kind: :request},
      {name: :get_agreement_acceptance, input: GetAgreementAcceptanceRequest, output: GetAgreementAcceptanceResponse, kind: :request},
      {name: :update_agreement_acceptance, input: UpdateAgreementAcceptanceRequest, output: UpdateAgreementAcceptanceResponse, kind: :request},
      {name: :delete_agreement_acceptance, input: DeleteAgreementAcceptanceRequest, output: DeleteAgreementAcceptanceResponse, kind: :request},
      {name: :list_agreement_acceptances, input: ListAgreementAcceptancesRequest, output: ListAgreementAcceptancesResponse, kind: :request},
      {name: :create_brand_profile, input: CreateBrandProfileRequest, output: CreateBrandProfileResponse, kind: :request},
      {name: :get_brand_profile, input: GetBrandProfileRequest, output: GetBrandProfileResponse, kind: :request},
      {name: :update_brand_profile, input: UpdateBrandProfileRequest, output: UpdateBrandProfileResponse, kind: :request},
      {name: :delete_brand_profile, input: DeleteBrandProfileRequest, output: DeleteBrandProfileResponse, kind: :request},
      {name: :list_brand_profiles, input: ListBrandProfilesRequest, output: ListBrandProfilesResponse, kind: :request},
      {name: :create_brand_profile_attributes, input: CreateBrandProfileAttributesRequest, output: CreateBrandProfileAttributesResponse, kind: :request},
      {name: :create_registrations_from_brand_profile, input: CreateRegistrationsFromBrandProfileRequest, output: CreateRegistrationsFromBrandProfileResponse, kind: :request},
      {name: :delete_brand_profile_attribute, input: DeleteBrandProfileAttributeRequest, output: DeleteBrandProfileAttributeResponse, kind: :request},
      {name: :get_brand_profile_attribute, input: GetBrandProfileAttributeRequest, output: GetBrandProfileAttributeResponse, kind: :request},
      {name: :list_brand_profile_attributes, input: ListBrandProfileAttributesRequest, output: ListBrandProfileAttributesResponse, kind: :request},
      {name: :list_registrations_from_brand_profile, input: ListRegistrationsFromBrandProfileRequest, output: ListRegistrationsFromBrandProfileResponse, kind: :request},
      {name: :update_brand_profile_attribute, input: UpdateBrandProfileAttributeRequest, output: UpdateBrandProfileAttributeResponse, kind: :request},
      {name: :update_brand_profile_from_registration, input: UpdateBrandProfileFromRegistrationRequest, output: UpdateBrandProfileFromRegistrationResponse, kind: :request},
      {name: :update_registrations_from_brand_profile, input: UpdateRegistrationsFromBrandProfileRequest, output: UpdateRegistrationsFromBrandProfileResponse, kind: :request},
      {name: :create_brand_profile_from_registration, input: CreateBrandProfileFromRegistrationRequest, output: CreateBrandProfileFromRegistrationResponse, kind: :request},
      {name: :create_notify_code_configuration, input: CreateNotifyCodeConfigurationRequest, output: CreateNotifyCodeConfigurationResponse, kind: :request},
      {name: :get_notify_code_configuration, input: GetNotifyCodeConfigurationRequest, output: GetNotifyCodeConfigurationResponse, kind: :request},
      {name: :update_notify_code_configuration, input: UpdateNotifyCodeConfigurationRequest, output: UpdateNotifyCodeConfigurationResponse, kind: :request},
      {name: :delete_notify_code_configuration, input: DeleteNotifyCodeConfigurationRequest, output: DeleteNotifyCodeConfigurationResponse, kind: :request},
      {name: :list_notify_code_configurations, input: ListNotifyCodeConfigurationsRequest, output: ListNotifyCodeConfigurationsResponse, kind: :request},
    }
  end
end
