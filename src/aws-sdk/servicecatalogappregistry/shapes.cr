require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ServiceCatalogAppRegistry
  # Includes all of the AppRegistry settings.
  class AppRegistryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Includes the definition of a `tagQuery`.
    member tag_query_configuration : AWS::ServiceCatalogAppRegistry::TagQueryConfiguration, "tagQueryConfiguration"

    define_shape_methods
  end

  # Represents a Amazon Web Services Service Catalog AppRegistry application
  # that is the top-level node in a hierarchy of related cloud resource
  # abstractions.
  class Application
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the application.
    member id : ::String, "id"

    # The Amazon resource name (ARN) that specifies the application across
    # services.
    member arn : ::String, "arn"

    # The name of the application. The name must be unique in the region in
    # which you are creating the application.
    member name : ::String, "name"

    # The description of the application.
    member description : ::String, "description"

    # The ISO-8601 formatted timestamp of the moment when the application
    # was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The ISO-8601 formatted timestamp of the moment when the application
    # was last updated.
    member last_update_time : ::Time, "lastUpdateTime", converter: AWS::JSON::DateTimeStringConverter

    # Key-value pairs you can use to associate with the application.
    member tags : ::Hash(::String, ::String), "tags"

    # A key-value pair that identifies an associated resource.
    member application_tag : ::Hash(::String, ::String), "applicationTag"

    define_shape_methods
  end

  # Summary of a Amazon Web Services Service Catalog AppRegistry
  # application.
  class ApplicationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the application.
    member id : ::String, "id"

    # The Amazon resource name (ARN) that specifies the application across
    # services.
    member arn : ::String, "arn"

    # The name of the application. The name must be unique in the region in
    # which you are creating the application.
    member name : ::String, "name"

    # The description of the application.
    member description : ::String, "description"

    # The ISO-8601 formatted timestamp of the moment when the application
    # was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The ISO-8601 formatted timestamp of the moment when the application
    # was last updated.
    member last_update_time : ::Time, "lastUpdateTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The result of the application tag that's applied to a resource.
  class ApplicationTagResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application tag is in the process of being applied to a resource,
    # was successfully applied to a resource, or failed to apply to a
    # resource.
    member application_tag_status : (AWS::ServiceCatalogAppRegistry::ApplicationTagStatus | ::String), "applicationTagStatus", converter: AWS::ServiceCatalogAppRegistry::Converters::ApplicationTagStatus

    # The message returned if the call fails.
    member error_message : ::String, "errorMessage"

    # The resources associated with an application
    member resources : ::Array(AWS::ServiceCatalogAppRegistry::ResourcesListItem), "resources"

    # A unique pagination token for each page of results. Make the call
    # again with the returned token to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalogAppRegistry::ApplicationTagStatus, ApplicationTagStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Success, "SUCCESS", ""},
    {Failure, "FAILURE", ""},
  )

  class AssociateAttributeGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name, ID, or ARN of the application.
    member application : ::String, "application", ignore_serialize: true, required: true, http: {location: :label, wire: "application"}

    # **Required.**
    # The name, ID, or ARN of the attribute group that holds the attributes
    # to describe the application.
    member attribute_group : ::String, "attributeGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "attributeGroup"}

    define_shape_methods
  end

  class AssociateAttributeGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon resource name (ARN) of the application that was augmented
    # with attributes.
    member application_arn : ::String, "applicationArn"

    # The Amazon resource name (ARN) of the attribute group that contains
    # the application's new attributes.
    member attribute_group_arn : ::String, "attributeGroupArn"

    define_shape_methods
  end

  class AssociateResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name, ID, or ARN of the application.
    member application : ::String, "application", ignore_serialize: true, required: true, http: {location: :label, wire: "application"}

    # **Required.**
    # The type of resource of which the application will be associated.
    member resource_type : (AWS::ServiceCatalogAppRegistry::ResourceType | ::String), "resourceType", converter: AWS::ServiceCatalogAppRegistry::Converters::ResourceType, ignore_serialize: true, required: true, http: {location: :label, wire: "resourceType"}

    # **Required.**
    # The name or ID of the resource of which the application will be
    # associated.
    member resource : ::String, "resource", ignore_serialize: true, required: true, http: {location: :label, wire: "resource"}

    # Determines whether an application tag is applied or skipped.
    member options : ::Array((AWS::ServiceCatalogAppRegistry::AssociationOption | ::String)), "options", converter: ::JSON::ArrayConverter(AWS::ServiceCatalogAppRegistry::Converters::AssociationOption)

    define_shape_methods
  end

  class AssociateResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon resource name (ARN) of the application that was augmented
    # with attributes.
    member application_arn : ::String, "applicationArn"

    # The Amazon resource name (ARN) that specifies the resource.
    member resource_arn : ::String, "resourceArn"

    # Determines whether an application tag is applied or skipped.
    member options : ::Array((AWS::ServiceCatalogAppRegistry::AssociationOption | ::String)), "options", converter: ::JSON::ArrayConverter(AWS::ServiceCatalogAppRegistry::Converters::AssociationOption)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalogAppRegistry::AssociationOption, AssociationOption,
    {ApplyApplicationTag, "APPLY_APPLICATION_TAG", ""},
    {SkipApplicationTag, "SKIP_APPLICATION_TAG", ""},
  )

  # Represents a Amazon Web Services Service Catalog AppRegistry attribute
  # group that is rich metadata which describes an application and its
  # components.
  class AttributeGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The globally unique attribute group identifier of the attribute group.
    member id : ::String, "id"

    # The Amazon resource name (ARN) that specifies the attribute group
    # across services.
    member arn : ::String, "arn"

    # The name of the attribute group.
    member name : ::String, "name"

    # The description of the attribute group that the user provides.
    member description : ::String, "description"

    # The ISO-8601 formatted timestamp of the moment the attribute group was
    # created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The ISO-8601 formatted timestamp of the moment the attribute group was
    # last updated. This time is the same as the creationTime for a newly
    # created attribute group.
    member last_update_time : ::Time, "lastUpdateTime", converter: AWS::JSON::DateTimeStringConverter

    # Key-value pairs you can use to associate with the attribute group.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The details related to a specific AttributeGroup.
  class AttributeGroupDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the attribute group.
    member id : ::String, "id"

    # The Amazon resource name (ARN) that specifies the attribute group.
    member arn : ::String, "arn"

    # **Important:**
    #
    # This field is no longer supported. We recommend you don't use the
    # field when using `ListAttributeGroupsForApplication`.
    #
    # The name of the attribute group.
    member name : ::String, "name"

    # The service principal that created the attribute group.
    member created_by : ::String, "createdBy"

    define_shape_methods
  end

  # Summary of a Amazon Web Services Service Catalog AppRegistry attribute
  # group.
  class AttributeGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The globally unique attribute group identifier of the attribute group.
    member id : ::String, "id"

    # The Amazon resource name (ARN) that specifies the attribute group
    # across services.
    member arn : ::String, "arn"

    # The name of the attribute group.
    member name : ::String, "name"

    # The description of the attribute group that the user provides.
    member description : ::String, "description"

    # The ISO-8601 formatted timestamp of the moment the attribute group was
    # created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The ISO-8601 formatted timestamp of the moment the attribute group was
    # last updated. This time is the same as the creationTime for a newly
    # created attribute group.
    member last_update_time : ::Time, "lastUpdateTime", converter: AWS::JSON::DateTimeStringConverter

    # The service principal that created the attribute group.
    member created_by : ::String, "createdBy"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There was a conflict when processing the request (for example, a
  # resource with the given name already exists within the account).
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the application. The name must be unique in the region in
    # which you are creating the application.
    member name : ::String, "name", required: true

    # The description of the application.
    member description : ::String, "description"

    # Key-value pairs you can use to associate with the application.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # A unique identifier that you provide to ensure idempotency. If you
    # retry a request that completed successfully using the same client
    # token and the same parameters, the retry succeeds without performing
    # any further actions. If you retry a successful request using the same
    # client token, but one or more of the parameters are different, the
    # retry fails.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the application.
    member application : AWS::ServiceCatalogAppRegistry::Application, "application"

    define_shape_methods
  end

  class CreateAttributeGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the attribute group.
    member name : ::String, "name", required: true

    # The description of the attribute group that the user provides.
    member description : ::String, "description"

    # **Required.**
    # A JSON string in the form of nested key-value pairs that represent the
    # attributes in the group and describes an application and its
    # components.
    member attributes : ::String, "attributes", required: true

    # Key-value pairs you can use to associate with the attribute group.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # A unique identifier that you provide to ensure idempotency. If you
    # retry a request that completed successfully using the same client
    # token and the same parameters, the retry succeeds without performing
    # any further actions. If you retry a successful request using the same
    # client token, but one or more of the parameters are different, the
    # retry fails.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAttributeGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the attribute group.
    member attribute_group : AWS::ServiceCatalogAppRegistry::AttributeGroup, "attributeGroup"

    define_shape_methods
  end

  class DeleteApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name, ID, or ARN of the application.
    member application : ::String, "application", ignore_serialize: true, required: true, http: {location: :label, wire: "application"}

    define_shape_methods
  end

  class DeleteApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the deleted application.
    member application : AWS::ServiceCatalogAppRegistry::ApplicationSummary, "application"

    define_shape_methods
  end

  class DeleteAttributeGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name, ID, or ARN of the attribute group that holds the attributes
    # to describe the application.
    member attribute_group : ::String, "attributeGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "attributeGroup"}

    define_shape_methods
  end

  class DeleteAttributeGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the deleted attribute group.
    member attribute_group : AWS::ServiceCatalogAppRegistry::AttributeGroupSummary, "attributeGroup"

    define_shape_methods
  end

  class DisassociateAttributeGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name, ID, or ARN of the application.
    member application : ::String, "application", ignore_serialize: true, required: true, http: {location: :label, wire: "application"}

    # **Required.**
    # The name, ID, or ARN of the attribute group that holds the attributes
    # to describe the application.
    member attribute_group : ::String, "attributeGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "attributeGroup"}

    define_shape_methods
  end

  class DisassociateAttributeGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon resource name (ARN) that specifies the application.
    member application_arn : ::String, "applicationArn"

    # The Amazon resource name (ARN) that specifies the attribute group.
    member attribute_group_arn : ::String, "attributeGroupArn"

    define_shape_methods
  end

  class DisassociateResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ID of the application.
    member application : ::String, "application", ignore_serialize: true, required: true, http: {location: :label, wire: "application"}

    # **Required.**
    # The type of the resource that is being disassociated.
    member resource_type : (AWS::ServiceCatalogAppRegistry::ResourceType | ::String), "resourceType", converter: AWS::ServiceCatalogAppRegistry::Converters::ResourceType, ignore_serialize: true, required: true, http: {location: :label, wire: "resourceType"}

    # **Required.**
    # The name or ID of the resource.
    member resource : ::String, "resource", ignore_serialize: true, required: true, http: {location: :label, wire: "resource"}

    define_shape_methods
  end

  class DisassociateResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon resource name (ARN) that specifies the application.
    member application_arn : ::String, "applicationArn"

    # The Amazon resource name (ARN) that specifies the resource.
    member resource_arn : ::String, "resourceArn"

    define_shape_methods
  end

  class GetApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name, ID, or ARN of the application.
    member application : ::String, "application", ignore_serialize: true, required: true, http: {location: :label, wire: "application"}

    define_shape_methods
  end

  class GetApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the application.
    member id : ::String, "id"

    # The Amazon resource name (ARN) that specifies the application across
    # services.
    member arn : ::String, "arn"

    # The name of the application. The name must be unique in the region in
    # which you are creating the application.
    member name : ::String, "name"

    # The description of the application.
    member description : ::String, "description"

    # The ISO-8601 formatted timestamp of the moment when the application
    # was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The ISO-8601 formatted timestamp of the moment when the application
    # was last updated.
    member last_update_time : ::Time, "lastUpdateTime", converter: AWS::JSON::DateTimeStringConverter

    # The number of top-level resources that were registered as part of this
    # application.
    member associated_resource_count : ::Int32, "associatedResourceCount", default: 0

    # Key-value pairs associated with the application.
    member tags : ::Hash(::String, ::String), "tags"

    # The information about the integration of the application with other
    # services, such as Resource Groups.
    member integrations : AWS::ServiceCatalogAppRegistry::Integrations, "integrations"

    # A key-value pair that identifies an associated resource.
    member application_tag : ::Hash(::String, ::String), "applicationTag"

    define_shape_methods
  end

  class GetAssociatedResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name, ID, or ARN of the application.
    member application : ::String, "application", ignore_serialize: true, required: true, http: {location: :label, wire: "application"}

    # **Required.**
    # The type of resource associated with the application.
    member resource_type : (AWS::ServiceCatalogAppRegistry::ResourceType | ::String), "resourceType", converter: AWS::ServiceCatalogAppRegistry::Converters::ResourceType, ignore_serialize: true, required: true, http: {location: :label, wire: "resourceType"}

    # **Required.**
    # The name or ID of the resource associated with the application.
    member resource : ::String, "resource", ignore_serialize: true, required: true, http: {location: :label, wire: "resource"}

    # A unique pagination token for each page of results. Make the call
    # again with the returned token to retrieve the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # States whether an application tag is applied, not applied, in the
    # process of being applied, or skipped.
    member resource_tag_status : ::Array((AWS::ServiceCatalogAppRegistry::ResourceItemStatus | ::String)), "resourceTagStatus", converter: ::JSON::ArrayConverter(AWS::ServiceCatalogAppRegistry::Converters::ResourceItemStatus), ignore_serialize: true, http: {location: :query, wire: "resourceTagStatus", list: true}

    # The maximum number of results to return. If the parameter is omitted,
    # it defaults to 25. The value is optional.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class GetAssociatedResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource associated with the application.
    member resource : AWS::ServiceCatalogAppRegistry::Resource, "resource"

    # Determines whether an application tag is applied or skipped.
    member options : ::Array((AWS::ServiceCatalogAppRegistry::AssociationOption | ::String)), "options", converter: ::JSON::ArrayConverter(AWS::ServiceCatalogAppRegistry::Converters::AssociationOption)

    # The result of the application that's tag applied to a resource.
    member application_tag_result : AWS::ServiceCatalogAppRegistry::ApplicationTagResult, "applicationTagResult"

    define_shape_methods
  end

  class GetAttributeGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name, ID, or ARN of the attribute group that holds the attributes
    # to describe the application.
    member attribute_group : ::String, "attributeGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "attributeGroup"}

    define_shape_methods
  end

  class GetAttributeGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the attribute group.
    member id : ::String, "id"

    # The Amazon resource name (ARN) that specifies the attribute group
    # across services.
    member arn : ::String, "arn"

    # The name of the attribute group.
    member name : ::String, "name"

    # The description of the attribute group that the user provides.
    member description : ::String, "description"

    # A JSON string in the form of nested key-value pairs that represent the
    # attributes in the group and describes an application and its
    # components.
    member attributes : ::String, "attributes"

    # The ISO-8601 formatted timestamp of the moment the attribute group was
    # created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The ISO-8601 formatted timestamp of the moment the attribute group was
    # last updated. This time is the same as the creationTime for a newly
    # created attribute group.
    member last_update_time : ::Time, "lastUpdateTime", converter: AWS::JSON::DateTimeStringConverter

    # Key-value pairs associated with the attribute group.
    member tags : ::Hash(::String, ::String), "tags"

    # The service principal that created the attribute group.
    member created_by : ::String, "createdBy"

    define_shape_methods
  end

  class GetConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Retrieves `TagKey` configuration from an account.
    member configuration : AWS::ServiceCatalogAppRegistry::AppRegistryConfiguration, "configuration"

    define_shape_methods
  end

  # The information about the service integration.
  class Integrations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The information about the resource group integration.
    member resource_group : AWS::ServiceCatalogAppRegistry::ResourceGroup, "resourceGroup"

    member application_tag_resource_group : AWS::ServiceCatalogAppRegistry::ResourceGroup, "applicationTagResourceGroup"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The service is experiencing internal problems.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token to use to get the next page of results after a previous API
    # call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The upper bound of the number of results to return (cannot exceed 25).
    # If this parameter is omitted, it defaults to 25. This value is
    # optional.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This list of applications.
    member applications : ::Array(AWS::ServiceCatalogAppRegistry::ApplicationSummary), "applications"

    # The token to use to get the next page of results after a previous API
    # call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssociatedAttributeGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ID of the application.
    member application : ::String, "application", ignore_serialize: true, required: true, http: {location: :label, wire: "application"}

    # The token to use to get the next page of results after a previous API
    # call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The upper bound of the number of results to return (cannot exceed 25).
    # If this parameter is omitted, it defaults to 25. This value is
    # optional.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAssociatedAttributeGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of attribute group IDs.
    member attribute_groups : ::Array(::String), "attributeGroups"

    # The token to use to get the next page of results after a previous API
    # call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssociatedResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name, ID, or ARN of the application.
    member application : ::String, "application", ignore_serialize: true, required: true, http: {location: :label, wire: "application"}

    # The token to use to get the next page of results after a previous API
    # call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The upper bound of the number of results to return (cannot exceed 25).
    # If this parameter is omitted, it defaults to 25. This value is
    # optional.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAssociatedResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the resources.
    member resources : ::Array(AWS::ServiceCatalogAppRegistry::ResourceInfo), "resources"

    # The token to use to get the next page of results after a previous API
    # call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAttributeGroupsForApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or ID of the application.
    member application : ::String, "application", ignore_serialize: true, required: true, http: {location: :label, wire: "application"}

    # This token retrieves the next page of results after a previous API
    # call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The upper bound of the number of results to return. The value cannot
    # exceed 25. If you omit this parameter, it defaults to 25. This value
    # is optional.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAttributeGroupsForApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details related to a specific attribute group.
    member attribute_groups_details : ::Array(AWS::ServiceCatalogAppRegistry::AttributeGroupDetails), "attributeGroupsDetails"

    # The token to use to get the next page of results after a previous API
    # call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAttributeGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token to use to get the next page of results after a previous API
    # call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The upper bound of the number of results to return (cannot exceed 25).
    # If this parameter is omitted, it defaults to 25. This value is
    # optional.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAttributeGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This list of attribute groups.
    member attribute_groups : ::Array(AWS::ServiceCatalogAppRegistry::AttributeGroupSummary), "attributeGroups"

    # The token to use to get the next page of results after a previous API
    # call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon resource name (ARN) that specifies the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags on the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class PutConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Associates a `TagKey` configuration to an account.
    member configuration : AWS::ServiceCatalogAppRegistry::AppRegistryConfiguration, "configuration", required: true

    define_shape_methods
  end

  # The information about the resource.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource.
    member name : ::String, "name"

    # The Amazon resource name (ARN) of the resource.
    member arn : ::String, "arn"

    # The time the resource was associated with the application.
    member association_time : ::Time, "associationTime", converter: AWS::JSON::DateTimeStringConverter

    # The service integration information about the resource.
    member integrations : AWS::ServiceCatalogAppRegistry::ResourceIntegrations, "integrations"

    define_shape_methods
  end

  # The details related to the resource.
  class ResourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value of the tag.
    member tag_value : ::String, "tagValue"

    define_shape_methods
  end

  # The information about the resource group integration.
  class ResourceGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the propagation process for the resource group. The
    # states includes:
    #
    # `CREATING`if the resource group is in the process of being created.
    #
    # `CREATE_COMPLETE` if the resource group was created successfully.
    #
    # `CREATE_FAILED` if the resource group failed to be created.
    #
    # `UPDATING` if the resource group is in the process of being updated.
    #
    # `UPDATE_COMPLETE` if the resource group updated successfully.
    #
    # `UPDATE_FAILED` if the resource group could not update successfully.
    member state : (AWS::ServiceCatalogAppRegistry::ResourceGroupState | ::String), "state", converter: AWS::ServiceCatalogAppRegistry::Converters::ResourceGroupState

    # The Amazon resource name (ARN) of the resource group.
    member arn : ::String, "arn"

    # The error message that generates when the propagation process for the
    # resource group fails.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalogAppRegistry::ResourceGroupState, ResourceGroupState,
    {Creating, "CREATING", ""},
    {CreateComplete, "CREATE_COMPLETE", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Updating, "UPDATING", ""},
    {UpdateComplete, "UPDATE_COMPLETE", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # The information about the resource.
  class ResourceInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource.
    member name : ::String, "name"

    # The Amazon resource name (ARN) that specifies the resource across
    # services.
    member arn : ::String, "arn"

    # Provides information about the Service Catalog App Registry resource
    # type.
    member resource_type : (AWS::ServiceCatalogAppRegistry::ResourceType | ::String), "resourceType", converter: AWS::ServiceCatalogAppRegistry::Converters::ResourceType

    # The details related to the resource.
    member resource_details : AWS::ServiceCatalogAppRegistry::ResourceDetails, "resourceDetails"

    # Determines whether an application tag is applied or skipped.
    member options : ::Array((AWS::ServiceCatalogAppRegistry::AssociationOption | ::String)), "options", converter: ::JSON::ArrayConverter(AWS::ServiceCatalogAppRegistry::Converters::AssociationOption)

    define_shape_methods
  end

  # The service integration information about the resource.
  class ResourceIntegrations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The information about the integration of Resource Groups.
    member resource_group : AWS::ServiceCatalogAppRegistry::ResourceGroup, "resourceGroup"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalogAppRegistry::ResourceItemStatus, ResourceItemStatus,
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Skipped, "SKIPPED", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalogAppRegistry::ResourceType, ResourceType,
    {CfnStack, "CFN_STACK", ""},
    {ResourceTagValue, "RESOURCE_TAG_VALUE", ""},
  )

  # The resource in a list of resources.
  class ResourcesListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon resource name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn"

    # The message returned if the call fails.
    member error_message : ::String, "errorMessage"

    # The status of the list item.
    member status : ::String, "status"

    # Provides information about the AppRegistry resource type.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of resources per account has been reached.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalogAppRegistry::SyncAction, SyncAction,
    {StartSync, "START_SYNC", ""},
    {NoAction, "NO_ACTION", ""},
  )

  class SyncResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of resource of which the application will be associated.
    member resource_type : (AWS::ServiceCatalogAppRegistry::ResourceType | ::String), "resourceType", converter: AWS::ServiceCatalogAppRegistry::Converters::ResourceType, ignore_serialize: true, required: true, http: {location: :label, wire: "resourceType"}

    # **Required.**
    # An entity you can work with and specify with a name or ID. Examples
    # include an Amazon EC2 instance, an Amazon Web Services CloudFormation
    # stack, or an Amazon S3 bucket.
    member resource : ::String, "resource", ignore_serialize: true, required: true, http: {location: :label, wire: "resource"}

    define_shape_methods
  end

  class SyncResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon resource name (ARN) that specifies the application.
    member application_arn : ::String, "applicationArn"

    # The Amazon resource name (ARN) that specifies the resource.
    member resource_arn : ::String, "resourceArn"

    # The results of the output if an application is associated with an ARN
    # value, which could be `syncStarted` or None.
    member action_taken : (AWS::ServiceCatalogAppRegistry::SyncAction | ::String), "actionTaken", converter: AWS::ServiceCatalogAppRegistry::Converters::SyncAction

    define_shape_methods
  end

  # The definition of `tagQuery`. Specifies which resources are associated
  # with an application.
  class TagQueryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Condition in the IAM policy that associates resources to an
    # application.
    member tag_key : ::String, "tagKey"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon resource name (ARN) that specifies the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The new or modified tags for the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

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

    # **Required.**
    # A message associated with the Throttling exception.
    member message : ::String, "message"

    # The originating service code.
    member service_code : ::String, "serviceCode"

    define_shape_methods
  end

  # The maximum number of API requests has been exceeded.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon resource name (ARN) that specifies the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of the tag keys to remove from the specified resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name, ID, or ARN of the application that will be updated.
    member application : ::String, "application", ignore_serialize: true, required: true, http: {location: :label, wire: "application"}

    # **Deprecated.** Name update for application is deprecated.
    #
    # Deprecated: The new name of the application. The name must be unique
    # in the region in which you are updating the application. Please do not
    # use this field as we have stopped supporting name updates.
    member name : ::String, "name"

    # The new description of the application.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated information of the application.
    member application : AWS::ServiceCatalogAppRegistry::Application, "application"

    define_shape_methods
  end

  class UpdateAttributeGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name, ID, or ARN of the attribute group that holds the attributes
    # to describe the application.
    member attribute_group : ::String, "attributeGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "attributeGroup"}

    # **Deprecated.** Name update for attribute group is deprecated.
    #
    # Deprecated: The new name of the attribute group. The name must be
    # unique in the region in which you are updating the attribute group.
    # Please do not use this field as we have stopped supporting name
    # updates.
    member name : ::String, "name"

    # The description of the attribute group that the user provides.
    member description : ::String, "description"

    # A JSON string in the form of nested key-value pairs that represent the
    # attributes in the group and describes an application and its
    # components.
    member attributes : ::String, "attributes"

    define_shape_methods
  end

  class UpdateAttributeGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated information of the attribute group.
    member attribute_group : AWS::ServiceCatalogAppRegistry::AttributeGroup, "attributeGroup"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request has invalid or missing parameters.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
