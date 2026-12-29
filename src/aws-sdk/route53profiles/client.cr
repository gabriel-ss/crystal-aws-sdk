require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Route53Profiles
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "route53profiles", sdk_id: "Route53Profiles")
    end

    private RETRYABLE_ERRORS_ASSOCIATEPROFILE                  = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATEPROFILE                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATERESOURCETOPROFILE        = ::Set(::String){"InternalServiceErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATERESOURCETOPROFILE       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPROFILE                     = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPROFILE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPROFILE                     = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPROFILE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEPROFILE               = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATEPROFILE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATERESOURCEFROMPROFILE   = ::Set(::String){"InternalServiceErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATERESOURCEFROMPROFILE  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROFILE                        = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_GETPROFILE                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROFILEASSOCIATION             = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_GETPROFILEASSOCIATION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROFILERESOURCEASSOCIATION     = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_GETPROFILERESOURCEASSOCIATION    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROFILEASSOCIATIONS           = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_LISTPROFILEASSOCIATIONS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROFILERESOURCEASSOCIATIONS   = ::Set(::String){"InternalServiceErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPROFILERESOURCEASSOCIATIONS  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROFILES                      = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_LISTPROFILES                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE               = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                       = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                     = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPROFILEASSOCIATION          = ::Set(::String){"InternalServiceErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPROFILEASSOCIATION         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPROFILERESOURCEASSOCIATION  = ::Set(::String){"InternalServiceErrorException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPROFILERESOURCEASSOCIATION = ::Set(::String){"ThrottlingException"}
    # Associates a Route 53 Profiles profile with a VPC. A VPC can have up
    # to two Profile associations. A Profile can be associated with up to
    # 1,000 VPCs, and you can request a higher quota for the number of VPCs.
    # For more information, see [Quotas on Route 53
    # Profiles](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/DNSLimitations.html#limits-api-entities-route53-profiles).
    #
    # Route 53 VPC Resolver evaluates the Profile associations for a VPC in
    # priority order, starting with the lowest `Priority` value. If the VPC
    # has no other Profile associations, you can omit `Priority`, and the
    # association gets priority 100. When the VPC already has a Profile
    # association, you must specify a `Priority`, and each Profile
    # association for the VPC must have a unique priority. To change the
    # priority of an existing association, use `UpdateProfileAssociation`.
    #
    # The request fails with a `ValidationException` in these cases:
    #
    # - You omit `Priority`, and the VPC already has a Profile association.
    # - Another Profile association for the VPC already uses the priority
    #   that you specify.
    # - The priority is outside the range 100–9900.
    # - The Profile is already associated with the VPC, and you specify a
    #   different `Name` or `Priority`. To change the priority, use
    #   [UpdateProfileAssociation](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53profiles_UpdateProfileAssociation.html).
    #
    # The request fails with a `LimitExceededException` if the VPC already
    # has the maximum number of Profile associations.
    rest_operation associate_profile, "AssociateProfile", ::AWS::Route53Profiles::AssociateProfileRequest, ::AWS::Route53Profiles::AssociateProfileResponse, "POST", "/profileassociation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InvalidParameterException, LimitExceededException, ResourceExistsException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEPROFILE, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATEPROFILE}

    # Associates a DNS resource configuration to a Route 53 Profile.
    rest_operation associate_resource_to_profile, "AssociateResourceToProfile", ::AWS::Route53Profiles::AssociateResourceToProfileRequest, ::AWS::Route53Profiles::AssociateResourceToProfileResponse, "POST", "/profileresourceassociation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceErrorException, InvalidParameterException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATERESOURCETOPROFILE, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATERESOURCETOPROFILE}

    # Creates an empty Route 53 Profile.
    rest_operation create_profile, "CreateProfile", ::AWS::Route53Profiles::CreateProfileRequest, ::AWS::Route53Profiles::CreateProfileResponse, "POST", "/profile",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InvalidParameterException, LimitExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPROFILE, throttling_error_codes: THROTTLING_ERRORS_CREATEPROFILE},
      idempotency_token: true

    # Deletes the specified Route 53 Profile. Before you can delete a
    # profile, you must first disassociate it from all VPCs.
    rest_operation delete_profile, "DeleteProfile", ::AWS::Route53Profiles::DeleteProfileRequest, ::AWS::Route53Profiles::DeleteProfileResponse, "DELETE", "/profile/{ProfileId}", path_shape: "DeleteProfileRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPROFILE, throttling_error_codes: THROTTLING_ERRORS_DELETEPROFILE}

    # Dissociates a specified Route 53 Profile from the specified VPC.
    rest_operation disassociate_profile, "DisassociateProfile", ::AWS::Route53Profiles::DisassociateProfileRequest, ::AWS::Route53Profiles::DisassociateProfileResponse, "DELETE", "/profileassociation/Profileid/{ProfileId}/resourceid/{ResourceId}", path_shape: "DisassociateProfileRequest",
      errors: [AccessDeniedException, InvalidParameterException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEPROFILE, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATEPROFILE}

    # Dissoaciated a specified resource, from the Route 53 Profile.
    rest_operation disassociate_resource_from_profile, "DisassociateResourceFromProfile", ::AWS::Route53Profiles::DisassociateResourceFromProfileRequest, ::AWS::Route53Profiles::DisassociateResourceFromProfileResponse, "DELETE", "/profileresourceassociation/profileid/{ProfileId}/resourcearn/{ResourceArn}", path_shape: "DisassociateResourceFromProfileRequest",
      errors: [AccessDeniedException, ConflictException, InternalServiceErrorException, InvalidParameterException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATERESOURCEFROMPROFILE, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATERESOURCEFROMPROFILE}

    # Returns information about a specified Route 53 Profile, such as
    # whether whether the Profile is shared, and the current status of the
    # Profile.
    rest_operation get_profile, "GetProfile", ::AWS::Route53Profiles::GetProfileRequest, ::AWS::Route53Profiles::GetProfileResponse, "GET", "/profile/{ProfileId}", path_shape: "GetProfileRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPROFILE, throttling_error_codes: THROTTLING_ERRORS_GETPROFILE}

    # Retrieves a Route 53 Profile association for a VPC. A VPC can have up
    # to two Profile associations, and a Profile can be associated with up
    # to 1,000 VPCs.
    rest_operation get_profile_association, "GetProfileAssociation", ::AWS::Route53Profiles::GetProfileAssociationRequest, ::AWS::Route53Profiles::GetProfileAssociationResponse, "GET", "/profileassociation/{ProfileAssociationId}", path_shape: "GetProfileAssociationRequest",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPROFILEASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_GETPROFILEASSOCIATION}

    # Returns information about a specified Route 53 Profile resource
    # association.
    rest_operation get_profile_resource_association, "GetProfileResourceAssociation", ::AWS::Route53Profiles::GetProfileResourceAssociationRequest, ::AWS::Route53Profiles::GetProfileResourceAssociationResponse, "GET", "/profileresourceassociation/{ProfileResourceAssociationId}", path_shape: "GetProfileResourceAssociationRequest",
      errors: [AccessDeniedException, InvalidParameterException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPROFILERESOURCEASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_GETPROFILERESOURCEASSOCIATION}

    # Lists all the VPCs that the specified Route 53 Profile is associated
    # with.
    rest_operation list_profile_associations, "ListProfileAssociations", ::AWS::Route53Profiles::ListProfileAssociationsRequest, ::AWS::Route53Profiles::ListProfileAssociationsResponse, "GET", "/profileassociations",
      errors: [AccessDeniedException, InvalidNextTokenException, InvalidParameterException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPROFILEASSOCIATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTPROFILEASSOCIATIONS}

    # Lists all the resource associations for the specified Route 53
    # Profile.
    rest_operation list_profile_resource_associations, "ListProfileResourceAssociations", ::AWS::Route53Profiles::ListProfileResourceAssociationsRequest, ::AWS::Route53Profiles::ListProfileResourceAssociationsResponse, "GET", "/profileresourceassociations/profileid/{ProfileId}", path_shape: "ListProfileResourceAssociationsRequest",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidNextTokenException, InvalidParameterException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPROFILERESOURCEASSOCIATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTPROFILERESOURCEASSOCIATIONS}

    # Lists all the Route 53 Profiles associated with your Amazon Web
    # Services account.
    rest_operation list_profiles, "ListProfiles", ::AWS::Route53Profiles::ListProfilesRequest, ::AWS::Route53Profiles::ListProfilesResponse, "GET", "/profiles",
      errors: [AccessDeniedException, InvalidNextTokenException, InvalidParameterException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPROFILES, throttling_error_codes: THROTTLING_ERRORS_LISTPROFILES}

    # Lists the tags that you associated with the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Route53Profiles::ListTagsForResourceRequest, ::AWS::Route53Profiles::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Adds one or more tags to a specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::Route53Profiles::TagResourceRequest, ::AWS::Route53Profiles::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes one or more tags from a specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Route53Profiles::UntagResourceRequest, ::AWS::Route53Profiles::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Updates the name or priority of the specified Route 53 Profile
    # association with a VPC. Route 53 VPC Resolver evaluates the Profile
    # associations for a VPC in priority order, starting with the lowest
    # value. Only the account that created the association can update it.
    #
    # When you change the priority, the association status is `UPDATING`
    # until the change propagates, and then `COMPLETE`. While the status is
    # `UPDATING`, Route 53 VPC Resolver might still use the previous
    # priority for some queries. When the status is `COMPLETE`, the new
    # priority applies to all queries from the VPC.
    #
    # The request fails with a `ValidationException` if another Profile
    # association for the VPC already uses the priority that you specify, or
    # if the priority is outside the range 100–9900.
    #
    # You can update an association whose status is `CREATING`, `UPDATING`,
    # or `COMPLETE`. The request fails with a `ConflictException` if the
    # association status is `DELETING`, `DELETED`, or `FAILED`, or if the
    # account that owns the association is inactive.
    rest_operation update_profile_association, "UpdateProfileAssociation", ::AWS::Route53Profiles::UpdateProfileAssociationRequest, ::AWS::Route53Profiles::UpdateProfileAssociationResponse, "PATCH", "/profileassociation/{ProfileAssociationId}", path_shape: "UpdateProfileAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceErrorException, InvalidParameterException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPROFILEASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEPROFILEASSOCIATION}

    # Updates the specified Route 53 Profile resourse association.
    rest_operation update_profile_resource_association, "UpdateProfileResourceAssociation", ::AWS::Route53Profiles::UpdateProfileResourceAssociationRequest, ::AWS::Route53Profiles::UpdateProfileResourceAssociationResponse, "PATCH", "/profileresourceassociation/{ProfileResourceAssociationId}", path_shape: "UpdateProfileResourceAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServiceErrorException, InvalidParameterException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPROFILERESOURCEASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEPROFILERESOURCEASSOCIATION}

    def list_profile_associations_pages(input : ListProfileAssociationsRequest) : ::Iterator(ListProfileAssociationsResponse)
      Paginators::ListProfileAssociations.new(self, input)
    end

    define_kwargs_overload(:list_profile_associations_pages, ListProfileAssociationsRequest, ::Iterator(ListProfileAssociationsResponse))

    def list_profile_associations_each_item(input : ListProfileAssociationsRequest) : ::Iterator(ProfileAssociation)
      list_profile_associations_pages(input).flat_map do |page|
        page.profile_associations || ::Array(ProfileAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_profile_associations_each_item, ListProfileAssociationsRequest, ::Iterator(ProfileAssociation))

    def list_profile_resource_associations_pages(input : ListProfileResourceAssociationsRequest) : ::Iterator(ListProfileResourceAssociationsResponse)
      Paginators::ListProfileResourceAssociations.new(self, input)
    end

    define_kwargs_overload(:list_profile_resource_associations_pages, ListProfileResourceAssociationsRequest, ::Iterator(ListProfileResourceAssociationsResponse))

    def list_profile_resource_associations_each_item(input : ListProfileResourceAssociationsRequest) : ::Iterator(ProfileResourceAssociation)
      list_profile_resource_associations_pages(input).flat_map do |page|
        page.profile_resource_associations || ::Array(ProfileResourceAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_profile_resource_associations_each_item, ListProfileResourceAssociationsRequest, ::Iterator(ProfileResourceAssociation))

    def list_profiles_pages(input : ListProfilesRequest) : ::Iterator(ListProfilesResponse)
      Paginators::ListProfiles.new(self, input)
    end

    define_kwargs_overload(:list_profiles_pages, ListProfilesRequest, ::Iterator(ListProfilesResponse))

    def list_profiles_each_item(input : ListProfilesRequest) : ::Iterator(ProfileSummary)
      list_profiles_pages(input).flat_map do |page|
        page.profile_summaries || ::Array(ProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_profiles_each_item, ListProfilesRequest, ::Iterator(ProfileSummary))
    OPERATIONS = {
      {name: :associate_profile, input: AssociateProfileRequest, output: AssociateProfileResponse, kind: :request},
      {name: :associate_resource_to_profile, input: AssociateResourceToProfileRequest, output: AssociateResourceToProfileResponse, kind: :request},
      {name: :create_profile, input: CreateProfileRequest, output: CreateProfileResponse, kind: :request},
      {name: :delete_profile, input: DeleteProfileRequest, output: DeleteProfileResponse, kind: :request},
      {name: :disassociate_profile, input: DisassociateProfileRequest, output: DisassociateProfileResponse, kind: :request},
      {name: :disassociate_resource_from_profile, input: DisassociateResourceFromProfileRequest, output: DisassociateResourceFromProfileResponse, kind: :request},
      {name: :get_profile, input: GetProfileRequest, output: GetProfileResponse, kind: :request},
      {name: :get_profile_association, input: GetProfileAssociationRequest, output: GetProfileAssociationResponse, kind: :request},
      {name: :get_profile_resource_association, input: GetProfileResourceAssociationRequest, output: GetProfileResourceAssociationResponse, kind: :request},
      {name: :list_profile_associations, input: ListProfileAssociationsRequest, output: ListProfileAssociationsResponse, kind: :request},
      {name: :list_profile_resource_associations, input: ListProfileResourceAssociationsRequest, output: ListProfileResourceAssociationsResponse, kind: :request},
      {name: :list_profiles, input: ListProfilesRequest, output: ListProfilesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_profile_association, input: UpdateProfileAssociationRequest, output: UpdateProfileAssociationResponse, kind: :request},
      {name: :update_profile_resource_association, input: UpdateProfileResourceAssociationRequest, output: UpdateProfileResourceAssociationResponse, kind: :request},
    }
  end
end
