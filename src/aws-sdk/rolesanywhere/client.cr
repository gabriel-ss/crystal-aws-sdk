require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::RolesAnywhere
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "rolesanywhere", sdk_id: "RolesAnywhere")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE       = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_PUTNOTIFICATIONSETTINGS   = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_RESETNOTIFICATIONSETTINGS = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_TAGRESOURCE               = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE             = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_IMPORTCRL                 = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_GETCRL                    = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_UPDATECRL                 = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_DELETECRL                 = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_LISTCRLS                  = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_DISABLECRL                = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_ENABLECRL                 = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_CREATEPROFILE             = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_GETPROFILE                = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_UPDATEPROFILE             = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_DELETEPROFILE             = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_LISTPROFILES              = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_DELETEATTRIBUTEMAPPING    = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_DISABLEPROFILE            = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_ENABLEPROFILE             = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_PUTATTRIBUTEMAPPING       = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_GETSUBJECT                = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_LISTSUBJECTS              = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_CREATETRUSTANCHOR         = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_GETTRUSTANCHOR            = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_UPDATETRUSTANCHOR         = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_DELETETRUSTANCHOR         = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_LISTTRUSTANCHORS          = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_DISABLETRUSTANCHOR        = ::Set(::String){"ServiceUnavailableException"}
    private RETRYABLE_ERRORS_ENABLETRUSTANCHOR         = ::Set(::String){"ServiceUnavailableException"}
    # Lists the tags attached to the resource.
    #
    # **Required permissions:** `rolesanywhere:ListTagsForResource`.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::RolesAnywhere::ListTagsForResourceRequest, ::AWS::RolesAnywhere::ListTagsForResourceResponse, "GET", "/ListTagsForResource",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Attaches a list of *notification settings* to a trust anchor.
    #
    # A notification setting includes information such as event name,
    # threshold, status of the notification setting, and the channel to
    # notify.
    #
    # **Required permissions:** `rolesanywhere:PutNotificationSettings`.
    rest_operation put_notification_settings, "PutNotificationSettings", ::AWS::RolesAnywhere::PutNotificationSettingsRequest, ::AWS::RolesAnywhere::PutNotificationSettingsResponse, "PATCH", "/put-notifications-settings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTNOTIFICATIONSETTINGS}

    # Resets the *custom notification setting* to IAM Roles Anywhere default
    # setting.
    #
    # **Required permissions:** `rolesanywhere:ResetNotificationSettings`.
    rest_operation reset_notification_settings, "ResetNotificationSettings", ::AWS::RolesAnywhere::ResetNotificationSettingsRequest, ::AWS::RolesAnywhere::ResetNotificationSettingsResponse, "PATCH", "/reset-notifications-settings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESETNOTIFICATIONSETTINGS}

    # Attaches tags to a resource.
    #
    # **Required permissions:** `rolesanywhere:TagResource`.
    rest_operation tag_resource, "TagResource", ::AWS::RolesAnywhere::TagResourceRequest, ::AWS::RolesAnywhere::TagResourceResponse, "POST", "/TagResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException, TooManyTagsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Removes tags from the resource.
    #
    # **Required permissions:** `rolesanywhere:UntagResource`.
    rest_operation untag_resource, "UntagResource", ::AWS::RolesAnywhere::UntagResourceRequest, ::AWS::RolesAnywhere::UntagResourceResponse, "POST", "/UntagResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Imports the certificate revocation list (CRL). A CRL is a list of
    # certificates that have been revoked by the issuing certificate
    # Authority (CA).In order to be properly imported, a CRL must be in PEM
    # format. IAM Roles Anywhere validates against the CRL before issuing
    # credentials.
    #
    # **Required permissions:** `rolesanywhere:ImportCrl`.
    rest_operation import_crl, "ImportCrl", ::AWS::RolesAnywhere::ImportCrlRequest, ::AWS::RolesAnywhere::CrlDetailResponse, "POST", "/crls",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ServiceUnavailableException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_IMPORTCRL}

    # Gets a certificate revocation list (CRL).
    #
    # **Required permissions:** `rolesanywhere:GetCrl`.
    rest_operation get_crl, "GetCrl", ::AWS::RolesAnywhere::ScalarCrlRequest, ::AWS::RolesAnywhere::CrlDetailResponse, "GET", "/crl/{crlId}", path_shape: "ScalarCrlRequest",
      errors: [ResourceNotFoundException, ServiceUnavailableException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCRL}

    # Updates the certificate revocation list (CRL). A CRL is a list of
    # certificates that have been revoked by the issuing certificate
    # authority (CA). IAM Roles Anywhere validates against the CRL before
    # issuing credentials.
    #
    # **Required permissions:** `rolesanywhere:UpdateCrl`.
    rest_operation update_crl, "UpdateCrl", ::AWS::RolesAnywhere::UpdateCrlRequest, ::AWS::RolesAnywhere::CrlDetailResponse, "PATCH", "/crl/{crlId}", path_shape: "UpdateCrlRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECRL}

    # Deletes a certificate revocation list (CRL).
    #
    # **Required permissions:** `rolesanywhere:DeleteCrl`.
    rest_operation delete_crl, "DeleteCrl", ::AWS::RolesAnywhere::ScalarCrlRequest, ::AWS::RolesAnywhere::CrlDetailResponse, "DELETE", "/crl/{crlId}", path_shape: "ScalarCrlRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECRL}

    # Lists all certificate revocation lists (CRL) in the authenticated
    # account and Amazon Web Services Region.
    #
    # **Required permissions:** `rolesanywhere:ListCrls`.
    rest_operation list_crls, "ListCrls", ::AWS::RolesAnywhere::ListRequest, ::AWS::RolesAnywhere::ListCrlsResponse, "GET", "/crls",
      errors: [AccessDeniedException, ServiceUnavailableException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCRLS}

    # Disables a certificate revocation list (CRL).
    #
    # **Required permissions:** `rolesanywhere:DisableCrl`.
    rest_operation disable_crl, "DisableCrl", ::AWS::RolesAnywhere::ScalarCrlRequest, ::AWS::RolesAnywhere::CrlDetailResponse, "POST", "/crl/{crlId}/disable", path_shape: "ScalarCrlRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISABLECRL}

    # Enables a certificate revocation list (CRL). When enabled,
    # certificates stored in the CRL are unauthorized to receive session
    # credentials.
    #
    # **Required permissions:** `rolesanywhere:EnableCrl`.
    rest_operation enable_crl, "EnableCrl", ::AWS::RolesAnywhere::ScalarCrlRequest, ::AWS::RolesAnywhere::CrlDetailResponse, "POST", "/crl/{crlId}/enable", path_shape: "ScalarCrlRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ENABLECRL}

    # Creates a *profile*, a list of the roles that Roles Anywhere service
    # is trusted to assume. You use profiles to intersect permissions with
    # IAM managed policies.
    #
    # **Required permissions:** `rolesanywhere:CreateProfile`.
    rest_operation create_profile, "CreateProfile", ::AWS::RolesAnywhere::CreateProfileRequest, ::AWS::RolesAnywhere::ProfileDetailResponse, "POST", "/profiles",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ServiceUnavailableException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPROFILE}

    # Gets a profile.
    #
    # **Required permissions:** `rolesanywhere:GetProfile`.
    rest_operation get_profile, "GetProfile", ::AWS::RolesAnywhere::ScalarProfileRequest, ::AWS::RolesAnywhere::ProfileDetailResponse, "GET", "/profile/{profileId}", path_shape: "ScalarProfileRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPROFILE}

    # Updates a *profile*, a list of the roles that IAM Roles Anywhere
    # service is trusted to assume. You use profiles to intersect
    # permissions with IAM managed policies.
    #
    # **Required permissions:** `rolesanywhere:UpdateProfile`.
    rest_operation update_profile, "UpdateProfile", ::AWS::RolesAnywhere::UpdateProfileRequest, ::AWS::RolesAnywhere::ProfileDetailResponse, "PATCH", "/profile/{profileId}", path_shape: "UpdateProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPROFILE}

    # Deletes a profile.
    #
    # **Required permissions:** `rolesanywhere:DeleteProfile`.
    rest_operation delete_profile, "DeleteProfile", ::AWS::RolesAnywhere::ScalarProfileRequest, ::AWS::RolesAnywhere::ProfileDetailResponse, "DELETE", "/profile/{profileId}", path_shape: "ScalarProfileRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPROFILE}

    # Lists all profiles in the authenticated account and Amazon Web
    # Services Region.
    #
    # **Required permissions:** `rolesanywhere:ListProfiles`.
    rest_operation list_profiles, "ListProfiles", ::AWS::RolesAnywhere::ListRequest, ::AWS::RolesAnywhere::ListProfilesResponse, "GET", "/profiles",
      errors: [AccessDeniedException, ServiceUnavailableException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPROFILES}

    # Delete an entry from the attribute mapping rules enforced by a given
    # profile.
    rest_operation delete_attribute_mapping, "DeleteAttributeMapping", ::AWS::RolesAnywhere::DeleteAttributeMappingRequest, ::AWS::RolesAnywhere::DeleteAttributeMappingResponse, "DELETE", "/profiles/{profileId}/mappings", path_shape: "DeleteAttributeMappingRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEATTRIBUTEMAPPING}

    # Disables a profile. When disabled, temporary credential requests with
    # this profile fail.
    #
    # **Required permissions:** `rolesanywhere:DisableProfile`.
    rest_operation disable_profile, "DisableProfile", ::AWS::RolesAnywhere::ScalarProfileRequest, ::AWS::RolesAnywhere::ProfileDetailResponse, "POST", "/profile/{profileId}/disable", path_shape: "ScalarProfileRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISABLEPROFILE}

    # Enables temporary credential requests for a profile.
    #
    # **Required permissions:** `rolesanywhere:EnableProfile`.
    rest_operation enable_profile, "EnableProfile", ::AWS::RolesAnywhere::ScalarProfileRequest, ::AWS::RolesAnywhere::ProfileDetailResponse, "POST", "/profile/{profileId}/enable", path_shape: "ScalarProfileRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ENABLEPROFILE}

    # Put an entry in the attribute mapping rules that will be enforced by a
    # given profile. A mapping specifies a certificate field and one or more
    # specifiers that have contextual meanings.
    rest_operation put_attribute_mapping, "PutAttributeMapping", ::AWS::RolesAnywhere::PutAttributeMappingRequest, ::AWS::RolesAnywhere::PutAttributeMappingResponse, "PUT", "/profiles/{profileId}/mappings", path_shape: "PutAttributeMappingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTATTRIBUTEMAPPING}

    # Gets a *subject*, which associates a certificate identity with
    # authentication attempts. The subject stores auditing information such
    # as the status of the last authentication attempt, the certificate data
    # used in the attempt, and the last time the associated identity
    # attempted authentication.
    #
    # **Required permissions:** `rolesanywhere:GetSubject`.
    rest_operation get_subject, "GetSubject", ::AWS::RolesAnywhere::ScalarSubjectRequest, ::AWS::RolesAnywhere::SubjectDetailResponse, "GET", "/subject/{subjectId}", path_shape: "ScalarSubjectRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSUBJECT}

    # Lists the subjects in the authenticated account and Amazon Web
    # Services Region.
    #
    # **Required permissions:** `rolesanywhere:ListSubjects`.
    rest_operation list_subjects, "ListSubjects", ::AWS::RolesAnywhere::ListRequest, ::AWS::RolesAnywhere::ListSubjectsResponse, "GET", "/subjects",
      errors: [AccessDeniedException, ServiceUnavailableException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSUBJECTS}

    # Creates a trust anchor to establish trust between IAM Roles Anywhere
    # and your certificate authority (CA). You can define a trust anchor as
    # a reference to an Private Certificate Authority (Private CA) or by
    # uploading a CA certificate. Your Amazon Web Services workloads can
    # authenticate with the trust anchor using certificates issued by the CA
    # in exchange for temporary Amazon Web Services credentials.
    #
    # **Required permissions:** `rolesanywhere:CreateTrustAnchor`.
    rest_operation create_trust_anchor, "CreateTrustAnchor", ::AWS::RolesAnywhere::CreateTrustAnchorRequest, ::AWS::RolesAnywhere::TrustAnchorDetailResponse, "POST", "/trustanchors",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ServiceUnavailableException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATETRUSTANCHOR}

    # Gets a trust anchor.
    #
    # **Required permissions:** `rolesanywhere:GetTrustAnchor`.
    rest_operation get_trust_anchor, "GetTrustAnchor", ::AWS::RolesAnywhere::ScalarTrustAnchorRequest, ::AWS::RolesAnywhere::TrustAnchorDetailResponse, "GET", "/trustanchor/{trustAnchorId}", path_shape: "ScalarTrustAnchorRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTRUSTANCHOR}

    # Updates a trust anchor. You establish trust between IAM Roles Anywhere
    # and your certificate authority (CA) by configuring a trust anchor. You
    # can define a trust anchor as a reference to an Private Certificate
    # Authority (Private CA) or by uploading a CA certificate. Your Amazon
    # Web Services workloads can authenticate with the trust anchor using
    # certificates issued by the CA in exchange for temporary Amazon Web
    # Services credentials.
    #
    # **Required permissions:** `rolesanywhere:UpdateTrustAnchor`.
    rest_operation update_trust_anchor, "UpdateTrustAnchor", ::AWS::RolesAnywhere::UpdateTrustAnchorRequest, ::AWS::RolesAnywhere::TrustAnchorDetailResponse, "PATCH", "/trustanchor/{trustAnchorId}", path_shape: "UpdateTrustAnchorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATETRUSTANCHOR}

    # Deletes a trust anchor.
    #
    # **Required permissions:** `rolesanywhere:DeleteTrustAnchor`.
    rest_operation delete_trust_anchor, "DeleteTrustAnchor", ::AWS::RolesAnywhere::ScalarTrustAnchorRequest, ::AWS::RolesAnywhere::TrustAnchorDetailResponse, "DELETE", "/trustanchor/{trustAnchorId}", path_shape: "ScalarTrustAnchorRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETETRUSTANCHOR}

    # Lists the trust anchors in the authenticated account and Amazon Web
    # Services Region.
    #
    # **Required permissions:** `rolesanywhere:ListTrustAnchors`.
    rest_operation list_trust_anchors, "ListTrustAnchors", ::AWS::RolesAnywhere::ListRequest, ::AWS::RolesAnywhere::ListTrustAnchorsResponse, "GET", "/trustanchors",
      errors: [AccessDeniedException, ServiceUnavailableException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTRUSTANCHORS}

    # Disables a trust anchor. When disabled, temporary credential requests
    # specifying this trust anchor are unauthorized.
    #
    # **Required permissions:** `rolesanywhere:DisableTrustAnchor`.
    rest_operation disable_trust_anchor, "DisableTrustAnchor", ::AWS::RolesAnywhere::ScalarTrustAnchorRequest, ::AWS::RolesAnywhere::TrustAnchorDetailResponse, "POST", "/trustanchor/{trustAnchorId}/disable", path_shape: "ScalarTrustAnchorRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISABLETRUSTANCHOR}

    # Enables a trust anchor. When enabled, certificates in the trust anchor
    # chain are authorized for trust validation.
    #
    # **Required permissions:** `rolesanywhere:EnableTrustAnchor`.
    rest_operation enable_trust_anchor, "EnableTrustAnchor", ::AWS::RolesAnywhere::ScalarTrustAnchorRequest, ::AWS::RolesAnywhere::TrustAnchorDetailResponse, "POST", "/trustanchor/{trustAnchorId}/enable", path_shape: "ScalarTrustAnchorRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceUnavailableException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ENABLETRUSTANCHOR}

    def list_crls_pages(input : ListRequest) : ::Iterator(ListCrlsResponse)
      Paginators::ListCrls.new(self, input)
    end

    define_kwargs_overload(:list_crls_pages, ListRequest, ::Iterator(ListCrlsResponse))

    def list_crls_each_item(input : ListRequest) : ::Iterator(CrlDetail)
      list_crls_pages(input).flat_map do |page|
        page.crls || ::Array(CrlDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_crls_each_item, ListRequest, ::Iterator(CrlDetail))

    def list_profiles_pages(input : ListRequest) : ::Iterator(ListProfilesResponse)
      Paginators::ListProfiles.new(self, input)
    end

    define_kwargs_overload(:list_profiles_pages, ListRequest, ::Iterator(ListProfilesResponse))

    def list_profiles_each_item(input : ListRequest) : ::Iterator(ProfileDetail)
      list_profiles_pages(input).flat_map do |page|
        page.profiles || ::Array(ProfileDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_profiles_each_item, ListRequest, ::Iterator(ProfileDetail))

    def list_subjects_pages(input : ListRequest) : ::Iterator(ListSubjectsResponse)
      Paginators::ListSubjects.new(self, input)
    end

    define_kwargs_overload(:list_subjects_pages, ListRequest, ::Iterator(ListSubjectsResponse))

    def list_subjects_each_item(input : ListRequest) : ::Iterator(SubjectSummary)
      list_subjects_pages(input).flat_map do |page|
        page.subjects || ::Array(SubjectSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_subjects_each_item, ListRequest, ::Iterator(SubjectSummary))

    def list_trust_anchors_pages(input : ListRequest) : ::Iterator(ListTrustAnchorsResponse)
      Paginators::ListTrustAnchors.new(self, input)
    end

    define_kwargs_overload(:list_trust_anchors_pages, ListRequest, ::Iterator(ListTrustAnchorsResponse))

    def list_trust_anchors_each_item(input : ListRequest) : ::Iterator(TrustAnchorDetail)
      list_trust_anchors_pages(input).flat_map do |page|
        page.trust_anchors || ::Array(TrustAnchorDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_trust_anchors_each_item, ListRequest, ::Iterator(TrustAnchorDetail))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_notification_settings, input: PutNotificationSettingsRequest, output: PutNotificationSettingsResponse, kind: :request},
      {name: :reset_notification_settings, input: ResetNotificationSettingsRequest, output: ResetNotificationSettingsResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :import_crl, input: ImportCrlRequest, output: CrlDetailResponse, kind: :request},
      {name: :get_crl, input: ScalarCrlRequest, output: CrlDetailResponse, kind: :request},
      {name: :update_crl, input: UpdateCrlRequest, output: CrlDetailResponse, kind: :request},
      {name: :delete_crl, input: ScalarCrlRequest, output: CrlDetailResponse, kind: :request},
      {name: :list_crls, input: ListRequest, output: ListCrlsResponse, kind: :request},
      {name: :disable_crl, input: ScalarCrlRequest, output: CrlDetailResponse, kind: :request},
      {name: :enable_crl, input: ScalarCrlRequest, output: CrlDetailResponse, kind: :request},
      {name: :create_profile, input: CreateProfileRequest, output: ProfileDetailResponse, kind: :request},
      {name: :get_profile, input: ScalarProfileRequest, output: ProfileDetailResponse, kind: :request},
      {name: :update_profile, input: UpdateProfileRequest, output: ProfileDetailResponse, kind: :request},
      {name: :delete_profile, input: ScalarProfileRequest, output: ProfileDetailResponse, kind: :request},
      {name: :list_profiles, input: ListRequest, output: ListProfilesResponse, kind: :request},
      {name: :delete_attribute_mapping, input: DeleteAttributeMappingRequest, output: DeleteAttributeMappingResponse, kind: :request},
      {name: :disable_profile, input: ScalarProfileRequest, output: ProfileDetailResponse, kind: :request},
      {name: :enable_profile, input: ScalarProfileRequest, output: ProfileDetailResponse, kind: :request},
      {name: :put_attribute_mapping, input: PutAttributeMappingRequest, output: PutAttributeMappingResponse, kind: :request},
      {name: :get_subject, input: ScalarSubjectRequest, output: SubjectDetailResponse, kind: :request},
      {name: :list_subjects, input: ListRequest, output: ListSubjectsResponse, kind: :request},
      {name: :create_trust_anchor, input: CreateTrustAnchorRequest, output: TrustAnchorDetailResponse, kind: :request},
      {name: :get_trust_anchor, input: ScalarTrustAnchorRequest, output: TrustAnchorDetailResponse, kind: :request},
      {name: :update_trust_anchor, input: UpdateTrustAnchorRequest, output: TrustAnchorDetailResponse, kind: :request},
      {name: :delete_trust_anchor, input: ScalarTrustAnchorRequest, output: TrustAnchorDetailResponse, kind: :request},
      {name: :list_trust_anchors, input: ListRequest, output: ListTrustAnchorsResponse, kind: :request},
      {name: :disable_trust_anchor, input: ScalarTrustAnchorRequest, output: TrustAnchorDetailResponse, kind: :request},
      {name: :enable_trust_anchor, input: ScalarTrustAnchorRequest, output: TrustAnchorDetailResponse, kind: :request},
    }
  end
end
