require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CloudExtensions
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "cloudextensions", sdk_id: "CloudExtensions")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETEXTENSION           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETEXTENSION          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTEXTENSIONS         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTEXTENSIONS        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTEXTENSIONVERSIONS  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTEXTENSIONVERSIONS = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPROFILE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPROFILE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROFILE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPROFILE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPROFILE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPROFILE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPROFILE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPROFILE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROFILES           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPROFILES          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPROFILEENTRY     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPROFILEENTRY    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROFILEENTRY        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPROFILEENTRY       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPROFILEENTRY     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPROFILEENTRY    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPROFILEENTRY     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPROFILEENTRY    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROFILEENTRIES     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPROFILEENTRIES    = ::Set(::String){"ThrottlingException"}
    # Lists the tags on a profile or profile entry.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CloudExtensions::ListTagsForResourceRequest, ::AWS::CloudExtensions::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Adds tags to a profile or profile entry. A tag whose key the resource
    # already has replaces that tag's value.
    rest_operation tag_resource, "TagResource", ::AWS::CloudExtensions::TagResourceRequest, ::AWS::CloudExtensions::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes tags from a profile or profile entry.
    rest_operation untag_resource, "UntagResource", ::AWS::CloudExtensions::UntagResourceRequest, ::AWS::CloudExtensions::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceInput",
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Retrieves a released extension by its id. By default returns the
    # latest version; use the version parameter to retrieve a specific
    # release.
    rest_operation get_extension, "GetExtension", ::AWS::CloudExtensions::GetExtensionRequest, ::AWS::CloudExtensions::GetExtensionResponse, "GET", "/extensions/{identifier}", path_shape: "GetExtensionInput",
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETEXTENSION, throttling_error_codes: THROTTLING_ERRORS_GETEXTENSION}

    # Lists released extensions. Returns the latest version of each
    # extension.
    rest_operation list_extensions, "ListExtensions", ::AWS::CloudExtensions::ListExtensionsRequest, ::AWS::CloudExtensions::ListExtensionsResponse, "GET", "/extensions",
      errors: [ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTEXTENSIONS, throttling_error_codes: THROTTLING_ERRORS_LISTEXTENSIONS}

    # Lists the released versions of an extension, newest first, optionally
    # filtered by a version selector.
    rest_operation list_extension_versions, "ListExtensionVersions", ::AWS::CloudExtensions::ListExtensionVersionsRequest, ::AWS::CloudExtensions::ListExtensionVersionsResponse, "GET", "/extensions/{identifier}/versions", path_shape: "ListExtensionVersionsInput",
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTEXTENSIONVERSIONS, throttling_error_codes: THROTTLING_ERRORS_LISTEXTENSIONVERSIONS}

    # Creates a new profile. The profile name must be unique within the
    # account.
    rest_operation create_profile, "CreateProfile", ::AWS::CloudExtensions::CreateProfileRequest, ::AWS::CloudExtensions::CreateProfileResponse, "POST", "/profiles",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ServiceQuotaExceededException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEPROFILE, throttling_error_codes: THROTTLING_ERRORS_CREATEPROFILE},
      idempotency_token: true

    # Retrieves a profile by its identifier (id or name).
    rest_operation get_profile, "GetProfile", ::AWS::CloudExtensions::GetProfileRequest, ::AWS::CloudExtensions::GetProfileResponse, "GET", "/profiles/{identifier}", path_shape: "GetProfileInput",
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPROFILE, throttling_error_codes: THROTTLING_ERRORS_GETPROFILE}

    # Updates a profile's mutable properties. Only provided fields are
    # changed; omitted fields remain unchanged.
    rest_operation update_profile, "UpdateProfile", ::AWS::CloudExtensions::UpdateProfileRequest, ::AWS::CloudExtensions::UpdateProfileResponse, "PATCH", "/profiles/{identifier}", path_shape: "UpdateProfileInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEPROFILE, throttling_error_codes: THROTTLING_ERRORS_UPDATEPROFILE}

    # Deletes a profile and its profile entries.
    rest_operation delete_profile, "DeleteProfile", ::AWS::CloudExtensions::DeleteProfileRequest, nil, "DELETE", "/profiles/{identifier}", return_type: Nil, path_shape: "DeleteProfileInput",
      errors: [ConflictException, ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPROFILE, throttling_error_codes: THROTTLING_ERRORS_DELETEPROFILE}

    # Lists profiles in the account, optionally filtered by name.
    rest_operation list_profiles, "ListProfiles", ::AWS::CloudExtensions::ListProfilesRequest, ::AWS::CloudExtensions::ListProfilesResponse, "GET", "/profiles",
      errors: [ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPROFILES, throttling_error_codes: THROTTLING_ERRORS_LISTPROFILES}

    # Creates a profile entry that binds an extension to a profile. The
    # extension must exist and the profile must not already have an entry
    # for that extension.
    rest_operation create_profile_entry, "CreateProfileEntry", ::AWS::CloudExtensions::CreateProfileEntryRequest, ::AWS::CloudExtensions::CreateProfileEntryResponse, "POST", "/profiles/{profileIdentifier}/entries", path_shape: "CreateProfileEntryInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEPROFILEENTRY, throttling_error_codes: THROTTLING_ERRORS_CREATEPROFILEENTRY},
      idempotency_token: true

    # Retrieves a profile entry by its profile identifier and entry
    # identifier.
    rest_operation get_profile_entry, "GetProfileEntry", ::AWS::CloudExtensions::GetProfileEntryRequest, ::AWS::CloudExtensions::GetProfileEntryResponse, "GET", "/profiles/{profileIdentifier}/entries/{identifier}", path_shape: "GetProfileEntryInput",
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPROFILEENTRY, throttling_error_codes: THROTTLING_ERRORS_GETPROFILEENTRY}

    # Updates a profile entry's configuration. Only provided fields are
    # changed; omitted fields remain unchanged.
    rest_operation update_profile_entry, "UpdateProfileEntry", ::AWS::CloudExtensions::UpdateProfileEntryRequest, ::AWS::CloudExtensions::UpdateProfileEntryResponse, "PATCH", "/profiles/{profileIdentifier}/entries/{identifier}", path_shape: "UpdateProfileEntryInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEPROFILEENTRY, throttling_error_codes: THROTTLING_ERRORS_UPDATEPROFILEENTRY}

    # Removes a profile entry, unbinding the extension from the profile.
    rest_operation delete_profile_entry, "DeleteProfileEntry", ::AWS::CloudExtensions::DeleteProfileEntryRequest, nil, "DELETE", "/profiles/{profileIdentifier}/entries/{identifier}", return_type: Nil, path_shape: "DeleteProfileEntryInput",
      errors: [ConflictException, ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPROFILEENTRY, throttling_error_codes: THROTTLING_ERRORS_DELETEPROFILEENTRY}

    # Lists profile entries for a given profile.
    rest_operation list_profile_entries, "ListProfileEntries", ::AWS::CloudExtensions::ListProfileEntriesRequest, ::AWS::CloudExtensions::ListProfileEntriesResponse, "GET", "/profiles/{profileIdentifier}/entries", path_shape: "ListProfileEntriesInput",
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPROFILEENTRIES, throttling_error_codes: THROTTLING_ERRORS_LISTPROFILEENTRIES}

    def list_extensions_pages(input : ListExtensionsRequest) : ::Iterator(ListExtensionsResponse)
      Paginators::ListExtensions.new(self, input)
    end

    define_kwargs_overload(:list_extensions_pages, ListExtensionsRequest, ::Iterator(ListExtensionsResponse))

    def list_extensions_each_item(input : ListExtensionsRequest) : ::Iterator(ExtensionSummary)
      list_extensions_pages(input).flat_map do |page|
        page.items || ::Array(ExtensionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_extensions_each_item, ListExtensionsRequest, ::Iterator(ExtensionSummary))

    def list_extension_versions_pages(input : ListExtensionVersionsRequest) : ::Iterator(ListExtensionVersionsResponse)
      Paginators::ListExtensionVersions.new(self, input)
    end

    define_kwargs_overload(:list_extension_versions_pages, ListExtensionVersionsRequest, ::Iterator(ListExtensionVersionsResponse))

    def list_extension_versions_each_item(input : ListExtensionVersionsRequest) : ::Iterator(ExtensionSummary)
      list_extension_versions_pages(input).flat_map do |page|
        page.items || ::Array(ExtensionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_extension_versions_each_item, ListExtensionVersionsRequest, ::Iterator(ExtensionSummary))

    def list_profiles_pages(input : ListProfilesRequest) : ::Iterator(ListProfilesResponse)
      Paginators::ListProfiles.new(self, input)
    end

    define_kwargs_overload(:list_profiles_pages, ListProfilesRequest, ::Iterator(ListProfilesResponse))

    def list_profiles_each_item(input : ListProfilesRequest) : ::Iterator(ProfileSummary)
      list_profiles_pages(input).flat_map do |page|
        page.items || ::Array(ProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_profiles_each_item, ListProfilesRequest, ::Iterator(ProfileSummary))

    def list_profile_entries_pages(input : ListProfileEntriesRequest) : ::Iterator(ListProfileEntriesResponse)
      Paginators::ListProfileEntries.new(self, input)
    end

    define_kwargs_overload(:list_profile_entries_pages, ListProfileEntriesRequest, ::Iterator(ListProfileEntriesResponse))

    def list_profile_entries_each_item(input : ListProfileEntriesRequest) : ::Iterator(ProfileEntrySummary)
      list_profile_entries_pages(input).flat_map do |page|
        page.items || ::Array(ProfileEntrySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_profile_entries_each_item, ListProfileEntriesRequest, ::Iterator(ProfileEntrySummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :get_extension, input: GetExtensionRequest, output: GetExtensionResponse, kind: :request},
      {name: :list_extensions, input: ListExtensionsRequest, output: ListExtensionsResponse, kind: :request},
      {name: :list_extension_versions, input: ListExtensionVersionsRequest, output: ListExtensionVersionsResponse, kind: :request},
      {name: :create_profile, input: CreateProfileRequest, output: CreateProfileResponse, kind: :request},
      {name: :get_profile, input: GetProfileRequest, output: GetProfileResponse, kind: :request},
      {name: :update_profile, input: UpdateProfileRequest, output: UpdateProfileResponse, kind: :request},
      {name: :delete_profile, input: DeleteProfileRequest, output: Nil, kind: :request},
      {name: :list_profiles, input: ListProfilesRequest, output: ListProfilesResponse, kind: :request},
      {name: :create_profile_entry, input: CreateProfileEntryRequest, output: CreateProfileEntryResponse, kind: :request},
      {name: :get_profile_entry, input: GetProfileEntryRequest, output: GetProfileEntryResponse, kind: :request},
      {name: :update_profile_entry, input: UpdateProfileEntryRequest, output: UpdateProfileEntryResponse, kind: :request},
      {name: :delete_profile_entry, input: DeleteProfileEntryRequest, output: Nil, kind: :request},
      {name: :list_profile_entries, input: ListProfileEntriesRequest, output: ListProfileEntriesResponse, kind: :request},
    }
  end
end
