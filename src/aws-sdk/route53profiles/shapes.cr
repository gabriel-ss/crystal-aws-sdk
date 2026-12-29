require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Route53Profiles
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The current account doesn't have the IAM permissions required to perform
  # the specified operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  class AssociateProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Profile.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # The ID of the VPC.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # A name for the association.
    member name : ::String, "Name", required: true

    # A list of the tag keys and values that you want to identify the
    # Profile association.
    member tags : ::Array(AWS::Route53Profiles::Tag), "Tags"

    # The priority of the Profile association. Route 53 VPC Resolver
    # evaluates the Profile associations for a VPC in priority order,
    # starting with the lowest value.
    #
    # When the VPC already has a Profile association, you must specify a
    # priority that no other Profile association for the VPC uses. If you
    # omit the priority for the first association with a VPC, the
    # association gets priority 100.
    member priority : ::Int32, "Priority"

    define_shape_methods
  end

  class AssociateProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The association that you just created. The association has an ID that
    # you can use to identify it in other requests, such as update and
    # delete.
    member profile_association : AWS::Route53Profiles::ProfileAssociation, "ProfileAssociation"

    define_shape_methods
  end

  class AssociateResourceToProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Profile.
    member profile_id : ::String, "ProfileId", required: true

    # **Required.**
    # Amazon resource number, ARN, of the resource to associate. Either a
    # private hosted zone, DNS Firewall rule group, Resolver rule, or an
    # interface VPC endpoint.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Name for the resource association.
    member name : ::String, "Name", required: true

    # If you are adding a DNS Firewall rule group, include also a priority.
    # The priority indicates the processing order for the rule groups,
    # starting with the priority assinged the lowest value.
    #
    # The allowed values for priority are between 100 and 9900.
    member resource_properties : ::String, "ResourceProperties"

    define_shape_methods
  end

  class AssociateResourceToProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Infromation about the `AssociateResourceToProfile`, including a status
    # message.
    member profile_resource_association : AWS::Route53Profiles::ProfileResourceAssociation, "ProfileResourceAssociation"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request you submitted conflicts with an existing request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the Profile.
    member name : ::String, "Name", required: true

    # **Required.**
    # `ClientToken` is an idempotency token that ensures a call to
    # `CreateProfile` completes only once. You choose the value to pass. For
    # example, an issue might prevent you from getting a response from
    # `CreateProfile`. In this case, safely retry your call to
    # `CreateProfile` by using the same `CreateProfile` parameter value.
    member client_token : ::String, "ClientToken", required: true

    # A list of the tag keys and values that you want to associate with the
    # Route 53 Profile.
    member tags : ::Array(AWS::Route53Profiles::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Profile that you just created.
    member profile : AWS::Route53Profiles::Profile, "Profile"

    define_shape_methods
  end

  class DeleteProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Profile that you want to delete.
    member profile_id : ::String, "ProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileId"}

    define_shape_methods
  end

  class DeleteProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the `DeleteProfile` request, including the status of
    # the request.
    member profile : AWS::Route53Profiles::Profile, "Profile"

    define_shape_methods
  end

  class DisassociateProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Profile.
    member profile_id : ::String, "ProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileId"}

    # **Required.**
    # The ID of the VPC.
    member resource_id : ::String, "ResourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceId"}

    define_shape_methods
  end

  class DisassociateProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the `DisassociateProfile` request.
    member profile_association : AWS::Route53Profiles::ProfileAssociation, "ProfileAssociation"

    define_shape_methods
  end

  class DisassociateResourceFromProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Profile.
    member profile_id : ::String, "ProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileId"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class DisassociateResourceFromProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the `DisassociateResourceFromProfile` request,
    # including the status of the request.
    member profile_resource_association : AWS::Route53Profiles::ProfileResourceAssociation, "ProfileResourceAssociation"

    define_shape_methods
  end

  class GetProfileAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the association you want to get information about.
    member profile_association_id : ::String, "ProfileAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileAssociationId"}

    define_shape_methods
  end

  class GetProfileAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the Profile association that you specified in a
    # `GetProfileAssociation` request.
    member profile_association : AWS::Route53Profiles::ProfileAssociation, "ProfileAssociation"

    define_shape_methods
  end

  class GetProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the Profile.
    member profile_id : ::String, "ProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileId"}

    define_shape_methods
  end

  class GetProfileResourceAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the profile resource association that you want to get
    # information about.
    member profile_resource_association_id : ::String, "ProfileResourceAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileResourceAssociationId"}

    define_shape_methods
  end

  class GetProfileResourceAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the Profile resource association that you specified
    # in a `GetProfileResourceAssociation` request.
    member profile_resource_association : AWS::Route53Profiles::ProfileResourceAssociation, "ProfileResourceAssociation"

    define_shape_methods
  end

  class GetProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the Profile, including the status of the Profile.
    member profile : AWS::Route53Profiles::Profile, "Profile"

    define_shape_methods
  end

  struct InternalServiceErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal server error occured. Retry your request.
  class InternalServiceErrorException < ServiceError
    json_error InternalServiceErrorExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The `NextToken` you provided isn;t valid.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # The parameter field name for the invalid parameter exception.
    member field_name : ::String, "FieldName"

    define_shape_methods
  end

  # One or more parameters in this request are not valid.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "Message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The resource type that caused the limits to be exceeded.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The request caused one or more limits to be exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class ListProfileAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # ID of the VPC.
    member resource_id : ::String, "ResourceId", ignore_serialize: true, http: {location: :query, wire: "resourceId"}

    # ID of the Profile.
    member profile_id : ::String, "ProfileId", ignore_serialize: true, http: {location: :query, wire: "profileId"}

    # The maximum number of objects that you want to return for this
    # request. If more objects are available, in the response, a `NextToken`
    # value, which you can use in a subsequent call to get the next batch of
    # objects, is provided.
    #
    # If you don't specify a value for `MaxResults`, up to 100 objects are
    # returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # For the first call to this list request, omit this value.
    #
    # When you request a list of objects, at most the number of objects
    # specified by `MaxResults` is returned. If more objects are available
    # for retrieval, a `NextToken` value is returned in the response. To
    # retrieve the next batch of objects, use the token that was returned
    # for the prior request in your next request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListProfileAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A complex type that containts settings information about the profile's
    # VPC associations.
    member profile_associations : ::Array(AWS::Route53Profiles::ProfileAssociation), "ProfileAssociations"

    # If more than `MaxResults` profile associations match the specified
    # criteria, you can submit another `ListProfileAssociations` request to
    # get the next group of results. In the next request, specify the value
    # of `NextToken` from the previous response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProfileResourceAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Profile.
    member profile_id : ::String, "ProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileId"}

    # ID of a resource if you want information on only one type.
    member resource_type : ::String, "ResourceType", ignore_serialize: true, http: {location: :query, wire: "resourceType"}

    # The Amazon Resource Name (ARN) of a resource. If you specify this
    # parameter, only the association with that resource is returned.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, http: {location: :query, wire: "resourceArn"}

    # The maximum number of objects that you want to return for this
    # request. If more objects are available, in the response, a `NextToken`
    # value, which you can use in a subsequent call to get the next batch of
    # objects, is provided.
    #
    # If you don't specify a value for `MaxResults`, up to 100 objects are
    # returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # For the first call to this list request, omit this value.
    #
    # When you request a list of objects, at most the number of objects
    # specified by `MaxResults` is returned. If more objects are available
    # for retrieval, a `NextToken` value is returned in the response. To
    # retrieve the next batch of objects, use the token that was returned
    # for the prior request in your next request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListProfileResourceAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the profile resource association that you specified
    # in a `GetProfileResourceAssociation` request.
    member profile_resource_associations : ::Array(AWS::Route53Profiles::ProfileResourceAssociation), "ProfileResourceAssociations"

    # If more than `MaxResults` resource associations match the specified
    # criteria, you can submit another `ListProfileResourceAssociations`
    # request to get the next group of results. In the next request, specify
    # the value of `NextToken` from the previous response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of objects that you want to return for this
    # request. If more objects are available, in the response, a `NextToken`
    # value, which you can use in a subsequent call to get the next batch of
    # objects, is provided.
    #
    # If you don't specify a value for `MaxResults`, up to 100 objects are
    # returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # For the first call to this list request, omit this value.
    #
    # When you request a list of objects, at most the number of objects
    # specified by `MaxResults` is returned. If more objects are available
    # for retrieval, a `NextToken` value is returned in the response. To
    # retrieve the next batch of objects, use the token that was returned
    # for the prior request in your next request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary information about the Profiles.
    member profile_summaries : ::Array(AWS::Route53Profiles::ProfileSummary), "ProfileSummaries"

    # If more than `MaxResults` resource associations match the specified
    # criteria, you can submit another `ListProfiles` request to get the
    # next group of results. In the next request, specify the value of
    # `NextToken` from the previous response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the resource that you want to list
    # the tags for.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tags that are associated with the resource that you specified in
    # the `ListTagsForResource` request.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  # A complex type that includes settings for a Route 53 Profile.
  class Profile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the Profile.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the Profile.
    member arn : ::String, "Arn"

    # Name of the Profile.
    member name : ::String, "Name"

    # Amazon Web Services account ID of the Profile owner.
    member owner_id : ::String, "OwnerId"

    # The status for the Profile.
    member status : (AWS::Route53Profiles::ProfileStatus | ::String), "Status", converter: AWS::Route53Profiles::Converters::ProfileStatus

    # Status message that includes additiona information about the Profile.
    member status_message : ::String, "StatusMessage"

    # Sharing status for the Profile.
    member share_status : (AWS::Route53Profiles::ShareStatus | ::String), "ShareStatus", converter: AWS::Route53Profiles::Converters::ShareStatus

    # The date and time that the Profile was created, in Unix time format
    # and Coordinated Universal Time (UTC).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the Profile was modified, in Unix time format
    # and Coordinated Universal Time (UTC).
    member modification_time : ::Time, "ModificationTime", converter: AWS::JSON::EpochSecondsConverter

    # The `ClientToken` value that was assigned when the Profile was
    # created.
    member client_token : ::String, "ClientToken"

    define_shape_methods
  end

  # An association between a Route 53 Profile and a VPC.
  class ProfileAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the Profile association.
    member id : ::String, "Id"

    # Name of the Profile association.
    member name : ::String, "Name"

    # Amazon Web Services account ID of the Profile association owner.
    member owner_id : ::String, "OwnerId"

    # ID of the Profile.
    member profile_id : ::String, "ProfileId"

    # The Amazon Resource Name (ARN) of the VPC.
    member resource_id : ::String, "ResourceId"

    # Status of the Profile association.
    member status : (AWS::Route53Profiles::ProfileStatus | ::String), "Status", converter: AWS::Route53Profiles::Converters::ProfileStatus

    # Additional information about the Profile association.
    member status_message : ::String, "StatusMessage"

    # The date and time that the Profile association was created, in Unix
    # time format and Coordinated Universal Time (UTC).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the Profile association was modified, in Unix
    # time format and Coordinated Universal Time (UTC).
    member modification_time : ::Time, "ModificationTime", converter: AWS::JSON::EpochSecondsConverter

    # The priority of the Profile association. Route 53 VPC Resolver
    # evaluates the Profile associations for a VPC in priority order,
    # starting with the lowest value. Associations created without a
    # priority have priority 100.
    member priority : ::Int32, "Priority"

    define_shape_methods
  end

  # The association between a Route 53 Profile and resources.
  class ProfileResourceAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the Profile resource association.
    member id : ::String, "Id"

    # Name of the Profile resource association.
    member name : ::String, "Name"

    # Amazon Web Services account ID of the Profile resource association
    # owner.
    member owner_id : ::String, "OwnerId"

    # Profile ID of the Profile that the resources are associated with.
    member profile_id : ::String, "ProfileId"

    # The Amazon Resource Name (ARN) of the resource association.
    member resource_arn : ::String, "ResourceArn"

    # Resource type, such as a private hosted zone, interface VPC endpoint,
    # Resolver query log configuration, or DNS Firewall rule group.
    member resource_type : ::String, "ResourceType"

    # If the DNS resource is a DNS Firewall rule group, this indicates the
    # priority.
    member resource_properties : ::String, "ResourceProperties"

    # Status of the Profile resource association.
    member status : (AWS::Route53Profiles::ProfileStatus | ::String), "Status", converter: AWS::Route53Profiles::Converters::ProfileStatus

    # Additional information about the Profile resource association.
    member status_message : ::String, "StatusMessage"

    # The date and time that the Profile resource association was created,
    # in Unix time format and Coordinated Universal Time (UTC).
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the Profile resource association was modified,
    # in Unix time format and Coordinated Universal Time (UTC).
    member modification_time : ::Time, "ModificationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Profiles::ProfileStatus, ProfileStatus,
    {Complete, "COMPLETE", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
    {Creating, "CREATING", ""},
    {Deleted, "DELETED", ""},
    {Failed, "FAILED", ""},
  )

  # Summary information about a Route 53 Profile.
  class ProfileSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the Profile.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the Profile.
    member arn : ::String, "Arn"

    # Name of the Profile.
    member name : ::String, "Name"

    # Share status of the Profile.
    member share_status : (AWS::Route53Profiles::ShareStatus | ::String), "ShareStatus", converter: AWS::Route53Profiles::Converters::ShareStatus

    define_shape_methods
  end

  struct ResourceExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The resource type that caused the resource exists exception.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The resource you are trying to associate, has already been associated.
  class ResourceExistsException < ServiceError
    json_error ResourceExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The resource type that caused the resource not found exception.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The resource you are associating is not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53Profiles::ShareStatus, ShareStatus,
    {NotShared, "NOT_SHARED", ""},
    {SharedWithMe, "SHARED_WITH_ME", ""},
    {SharedByMe, "SHARED_BY_ME", ""},
  )

  # Tag for the Profile.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Key associated with the `Tag`.
    member key : ::String, "Key", required: true

    # **Required.**
    # Value for the Tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the resource that you want to add
    # tags to.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tags that you want to add to the specified resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was throttled. Try again in a few minutes.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the resource that you want to
    # remove tags from.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tags that you want to remove to the specified resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateProfileAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Profile association to update.
    member profile_association_id : ::String, "ProfileAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileAssociationId"}

    # The name of the Profile association.
    member name : ::String, "Name"

    # The new priority of the Profile association. Route 53 VPC Resolver
    # evaluates the Profile associations for a VPC in priority order,
    # starting with the lowest value.
    #
    # The priority must be unique among the Profile associations for the
    # VPC.
    member priority : ::Int32, "Priority"

    define_shape_methods
  end

  class UpdateProfileAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the `UpdateProfileAssociation` request, including a
    # status message.
    member profile_association : AWS::Route53Profiles::ProfileAssociation, "ProfileAssociation", required: true

    define_shape_methods
  end

  class UpdateProfileResourceAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the resource association.
    member profile_resource_association_id : ::String, "ProfileResourceAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProfileResourceAssociationId"}

    # Name of the resource association.
    member name : ::String, "Name"

    # If you are adding a DNS Firewall rule group, include also a priority.
    # The priority indicates the processing order for the rule groups,
    # starting with the priority assinged the lowest value.
    #
    # The allowed values for priority are between 100 and 9900.
    member resource_properties : ::String, "ResourceProperties"

    define_shape_methods
  end

  class UpdateProfileResourceAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the `UpdateProfileResourceAssociation` request,
    # including a status message.
    member profile_resource_association : AWS::Route53Profiles::ProfileResourceAssociation, "ProfileResourceAssociation"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have provided an invalid command.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
