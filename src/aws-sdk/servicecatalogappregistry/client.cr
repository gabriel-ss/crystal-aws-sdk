require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ServiceCatalogAppRegistry
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("servicecatalog-appregistry", config, signing_name: "servicecatalog", sdk_id: "Service Catalog AppRegistry")
    end

    # Associates an attribute group with an application to augment the
    # application's metadata with the group's attributes. This feature
    # enables applications to be described with user-defined details that
    # are machine-readable, such as third-party integrations.
    rest_operation associate_attribute_group, "AssociateAttributeGroup", ::AWS::ServiceCatalogAppRegistry::AssociateAttributeGroupRequest, ::AWS::ServiceCatalogAppRegistry::AssociateAttributeGroupResponse, "PUT", "/applications/{application}/attribute-groups/{attributeGroup}", path_shape: "AssociateAttributeGroupRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Associates a resource with an application. The resource can be
    # specified by its ARN or name. The application can be specified by ARN,
    # ID, or name.
    #
    # **Minimum permissions**
    #
    # You must have the following permissions to associate a resource using
    # the `OPTIONS` parameter set to `APPLY_APPLICATION_TAG`.
    #
    # - `tag:GetResources`
    # - `tag:TagResources`
    #
    # You must also have these additional permissions if you don't use the
    # `AWSServiceCatalogAppRegistryFullAccess` policy. For more information,
    # see
    # [AWSServiceCatalogAppRegistryFullAccess](https://docs.aws.amazon.com/servicecatalog/latest/arguide/full.html)
    # in the AppRegistry Administrator Guide.
    #
    # - `resource-groups:AssociateResource`
    # - `cloudformation:UpdateStack`
    # - `cloudformation:DescribeStacks`
    #
    # **Note:**
    #
    # In addition, you must have the tagging permission defined by the
    # Amazon Web Services service that creates the resource. For more
    # information, see
    # [TagResources](https://docs.aws.amazon.com/resourcegroupstagging/latest/APIReference/API_TagResources.html)
    # in the *Resource Groups Tagging API Reference*.
    rest_operation associate_resource, "AssociateResource", ::AWS::ServiceCatalogAppRegistry::AssociateResourceRequest, ::AWS::ServiceCatalogAppRegistry::AssociateResourceResponse, "PUT", "/applications/{application}/resources/{resourceType}/{resource}", path_shape: "AssociateResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a new application that is the top-level node in a hierarchy of
    # related cloud resource abstractions.
    rest_operation create_application, "CreateApplication", ::AWS::ServiceCatalogAppRegistry::CreateApplicationRequest, ::AWS::ServiceCatalogAppRegistry::CreateApplicationResponse, "POST", "/applications",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a new attribute group as a container for user-defined
    # attributes. This feature enables users to have full control over their
    # cloud application's metadata in a rich machine-readable format to
    # facilitate integration with automated workflows and third-party tools.
    rest_operation create_attribute_group, "CreateAttributeGroup", ::AWS::ServiceCatalogAppRegistry::CreateAttributeGroupRequest, ::AWS::ServiceCatalogAppRegistry::CreateAttributeGroupResponse, "POST", "/attribute-groups",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Deletes an application that is specified either by its application ID,
    # name, or ARN. All associated attribute groups and resources must be
    # disassociated from it before deleting an application.
    rest_operation delete_application, "DeleteApplication", ::AWS::ServiceCatalogAppRegistry::DeleteApplicationRequest, ::AWS::ServiceCatalogAppRegistry::DeleteApplicationResponse, "DELETE", "/applications/{application}", path_shape: "DeleteApplicationRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes an attribute group, specified either by its attribute group
    # ID, name, or ARN.
    rest_operation delete_attribute_group, "DeleteAttributeGroup", ::AWS::ServiceCatalogAppRegistry::DeleteAttributeGroupRequest, ::AWS::ServiceCatalogAppRegistry::DeleteAttributeGroupResponse, "DELETE", "/attribute-groups/{attributeGroup}", path_shape: "DeleteAttributeGroupRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Disassociates an attribute group from an application to remove the
    # extra attributes contained in the attribute group from the
    # application's metadata. This operation reverts
    # `AssociateAttributeGroup`.
    rest_operation disassociate_attribute_group, "DisassociateAttributeGroup", ::AWS::ServiceCatalogAppRegistry::DisassociateAttributeGroupRequest, ::AWS::ServiceCatalogAppRegistry::DisassociateAttributeGroupResponse, "DELETE", "/applications/{application}/attribute-groups/{attributeGroup}", path_shape: "DisassociateAttributeGroupRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Disassociates a resource from application. Both the resource and the
    # application can be specified either by ID or name.
    #
    # **Minimum permissions**
    #
    # You must have the following permissions to remove a resource that's
    # been associated with an application using the `APPLY_APPLICATION_TAG`
    # option for
    # [AssociateResource](https://docs.aws.amazon.com/servicecatalog/latest/dg/API_app-registry_AssociateResource.html).
    #
    # - `tag:GetResources`
    # - `tag:UntagResources`
    #
    # You must also have the following permissions if you don't use the
    # `AWSServiceCatalogAppRegistryFullAccess` policy. For more information,
    # see
    # [AWSServiceCatalogAppRegistryFullAccess](https://docs.aws.amazon.com/servicecatalog/latest/arguide/full.html)
    # in the AppRegistry Administrator Guide.
    #
    # - `resource-groups:DisassociateResource`
    # - `cloudformation:UpdateStack`
    # - `cloudformation:DescribeStacks`
    #
    # **Note:**
    #
    # In addition, you must have the tagging permission defined by the
    # Amazon Web Services service that creates the resource. For more
    # information, see
    # [UntagResources](https://docs.aws.amazon.com/resourcegroupstagging/latest/APIReference/API_UntTagResources.html)
    # in the *Resource Groups Tagging API Reference*.
    rest_operation disassociate_resource, "DisassociateResource", ::AWS::ServiceCatalogAppRegistry::DisassociateResourceRequest, ::AWS::ServiceCatalogAppRegistry::DisassociateResourceResponse, "DELETE", "/applications/{application}/resources/{resourceType}/{resource}", path_shape: "DisassociateResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves metadata information about one of your applications. The
    # application can be specified by its ARN, ID, or name (which is unique
    # within one account in one region at a given point in time). Specify by
    # ARN or ID in automated workflows if you want to make sure that the
    # exact same application is returned or a `ResourceNotFoundException` is
    # thrown, avoiding the ABA addressing problem.
    rest_operation get_application, "GetApplication", ::AWS::ServiceCatalogAppRegistry::GetApplicationRequest, ::AWS::ServiceCatalogAppRegistry::GetApplicationResponse, "GET", "/applications/{application}", path_shape: "GetApplicationRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets the resource associated with the application.
    rest_operation get_associated_resource, "GetAssociatedResource", ::AWS::ServiceCatalogAppRegistry::GetAssociatedResourceRequest, ::AWS::ServiceCatalogAppRegistry::GetAssociatedResourceResponse, "GET", "/applications/{application}/resources/{resourceType}/{resource}", path_shape: "GetAssociatedResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Retrieves an attribute group by its ARN, ID, or name. The attribute
    # group can be specified by its ARN, ID, or name.
    rest_operation get_attribute_group, "GetAttributeGroup", ::AWS::ServiceCatalogAppRegistry::GetAttributeGroupRequest, ::AWS::ServiceCatalogAppRegistry::GetAttributeGroupResponse, "GET", "/attribute-groups/{attributeGroup}", path_shape: "GetAttributeGroupRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Retrieves a `TagKey` configuration from an account.
    rest_operation get_configuration, "GetConfiguration", nil, ::AWS::ServiceCatalogAppRegistry::GetConfigurationResponse, "GET", "/configuration",
      errors: [InternalServerException]

    # Retrieves a list of all of your applications. Results are paginated.
    rest_operation list_applications, "ListApplications", ::AWS::ServiceCatalogAppRegistry::ListApplicationsRequest, ::AWS::ServiceCatalogAppRegistry::ListApplicationsResponse, "GET", "/applications",
      errors: [InternalServerException, ValidationException]

    # Lists all attribute groups that are associated with specified
    # application. Results are paginated.
    rest_operation list_associated_attribute_groups, "ListAssociatedAttributeGroups", ::AWS::ServiceCatalogAppRegistry::ListAssociatedAttributeGroupsRequest, ::AWS::ServiceCatalogAppRegistry::ListAssociatedAttributeGroupsResponse, "GET", "/applications/{application}/attribute-groups", path_shape: "ListAssociatedAttributeGroupsRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists all of the resources that are associated with the specified
    # application. Results are paginated.
    #
    # **Note:**
    #
    # If you share an application, and a consumer account associates a tag
    # query to the application, all of the users who can access the
    # application can also view the tag values in all accounts that are
    # associated with it using this API.
    rest_operation list_associated_resources, "ListAssociatedResources", ::AWS::ServiceCatalogAppRegistry::ListAssociatedResourcesRequest, ::AWS::ServiceCatalogAppRegistry::ListAssociatedResourcesResponse, "GET", "/applications/{application}/resources", path_shape: "ListAssociatedResourcesRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists all attribute groups which you have access to. Results are
    # paginated.
    rest_operation list_attribute_groups, "ListAttributeGroups", ::AWS::ServiceCatalogAppRegistry::ListAttributeGroupsRequest, ::AWS::ServiceCatalogAppRegistry::ListAttributeGroupsResponse, "GET", "/attribute-groups",
      errors: [InternalServerException, ValidationException]

    # Lists the details of all attribute groups associated with a specific
    # application. The results display in pages.
    rest_operation list_attribute_groups_for_application, "ListAttributeGroupsForApplication", ::AWS::ServiceCatalogAppRegistry::ListAttributeGroupsForApplicationRequest, ::AWS::ServiceCatalogAppRegistry::ListAttributeGroupsForApplicationResponse, "GET", "/applications/{application}/attribute-group-details", path_shape: "ListAttributeGroupsForApplicationRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists all of the tags on the resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ServiceCatalogAppRegistry::ListTagsForResourceRequest, ::AWS::ServiceCatalogAppRegistry::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Associates a `TagKey` configuration to an account.
    rest_operation put_configuration, "PutConfiguration", ::AWS::ServiceCatalogAppRegistry::PutConfigurationRequest, nil, "PUT", "/configuration", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ValidationException]

    # Syncs the resource with current AppRegistry records.
    #
    # Specifically, the resource’s AppRegistry system tags sync with its
    # associated application. We remove the resource's AppRegistry system
    # tags if it does not associate with the application. The caller must
    # have permissions to read and update the resource.
    rest_operation sync_resource, "SyncResource", ::AWS::ServiceCatalogAppRegistry::SyncResourceRequest, ::AWS::ServiceCatalogAppRegistry::SyncResourceResponse, "POST", "/sync/{resourceType}/{resource}", path_shape: "SyncResourceRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Assigns one or more tags (key-value pairs) to the specified resource.
    #
    # Each tag consists of a key and an optional value. If a tag with the
    # same key is already associated with the resource, this action updates
    # its value.
    #
    # This operation returns an empty response if the call was successful.
    rest_operation tag_resource, "TagResource", ::AWS::ServiceCatalogAppRegistry::TagResourceRequest, ::AWS::ServiceCatalogAppRegistry::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes tags from a resource.
    #
    # This operation returns an empty response if the call was successful.
    rest_operation untag_resource, "UntagResource", ::AWS::ServiceCatalogAppRegistry::UntagResourceRequest, ::AWS::ServiceCatalogAppRegistry::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates an existing application with new attributes.
    rest_operation update_application, "UpdateApplication", ::AWS::ServiceCatalogAppRegistry::UpdateApplicationRequest, ::AWS::ServiceCatalogAppRegistry::UpdateApplicationResponse, "PATCH", "/applications/{application}", path_shape: "UpdateApplicationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an existing attribute group with new details.
    rest_operation update_attribute_group, "UpdateAttributeGroup", ::AWS::ServiceCatalogAppRegistry::UpdateAttributeGroupRequest, ::AWS::ServiceCatalogAppRegistry::UpdateAttributeGroupResponse, "PATCH", "/attribute-groups/{attributeGroup}", path_shape: "UpdateAttributeGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    def list_applications_pages(input : ListApplicationsRequest) : ::Iterator(ListApplicationsResponse)
      Paginators::ListApplications.new(self, input)
    end

    define_kwargs_overload(:list_applications_pages, ListApplicationsRequest, ::Iterator(ListApplicationsResponse))

    def list_applications_each_item(input : ListApplicationsRequest) : ::Iterator(ApplicationSummary)
      list_applications_pages(input).flat_map do |page|
        page.applications || ::Array(ApplicationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applications_each_item, ListApplicationsRequest, ::Iterator(ApplicationSummary))

    def list_associated_attribute_groups_pages(input : ListAssociatedAttributeGroupsRequest) : ::Iterator(ListAssociatedAttributeGroupsResponse)
      Paginators::ListAssociatedAttributeGroups.new(self, input)
    end

    define_kwargs_overload(:list_associated_attribute_groups_pages, ListAssociatedAttributeGroupsRequest, ::Iterator(ListAssociatedAttributeGroupsResponse))

    def list_associated_attribute_groups_each_item(input : ListAssociatedAttributeGroupsRequest) : ::Iterator(::String)
      list_associated_attribute_groups_pages(input).flat_map do |page|
        page.attribute_groups || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_associated_attribute_groups_each_item, ListAssociatedAttributeGroupsRequest, ::Iterator(::String))

    def list_associated_resources_pages(input : ListAssociatedResourcesRequest) : ::Iterator(ListAssociatedResourcesResponse)
      Paginators::ListAssociatedResources.new(self, input)
    end

    define_kwargs_overload(:list_associated_resources_pages, ListAssociatedResourcesRequest, ::Iterator(ListAssociatedResourcesResponse))

    def list_associated_resources_each_item(input : ListAssociatedResourcesRequest) : ::Iterator(ResourceInfo)
      list_associated_resources_pages(input).flat_map do |page|
        page.resources || ::Array(ResourceInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_associated_resources_each_item, ListAssociatedResourcesRequest, ::Iterator(ResourceInfo))

    def list_attribute_groups_pages(input : ListAttributeGroupsRequest) : ::Iterator(ListAttributeGroupsResponse)
      Paginators::ListAttributeGroups.new(self, input)
    end

    define_kwargs_overload(:list_attribute_groups_pages, ListAttributeGroupsRequest, ::Iterator(ListAttributeGroupsResponse))

    def list_attribute_groups_each_item(input : ListAttributeGroupsRequest) : ::Iterator(AttributeGroupSummary)
      list_attribute_groups_pages(input).flat_map do |page|
        page.attribute_groups || ::Array(AttributeGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_attribute_groups_each_item, ListAttributeGroupsRequest, ::Iterator(AttributeGroupSummary))

    def list_attribute_groups_for_application_pages(input : ListAttributeGroupsForApplicationRequest) : ::Iterator(ListAttributeGroupsForApplicationResponse)
      Paginators::ListAttributeGroupsForApplication.new(self, input)
    end

    define_kwargs_overload(:list_attribute_groups_for_application_pages, ListAttributeGroupsForApplicationRequest, ::Iterator(ListAttributeGroupsForApplicationResponse))

    def list_attribute_groups_for_application_each_item(input : ListAttributeGroupsForApplicationRequest) : ::Iterator(AttributeGroupDetails)
      list_attribute_groups_for_application_pages(input).flat_map do |page|
        page.attribute_groups_details || ::Array(AttributeGroupDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_attribute_groups_for_application_each_item, ListAttributeGroupsForApplicationRequest, ::Iterator(AttributeGroupDetails))
    OPERATIONS = {
      {name: :associate_attribute_group, input: AssociateAttributeGroupRequest, output: AssociateAttributeGroupResponse, kind: :request},
      {name: :associate_resource, input: AssociateResourceRequest, output: AssociateResourceResponse, kind: :request},
      {name: :create_application, input: CreateApplicationRequest, output: CreateApplicationResponse, kind: :request},
      {name: :create_attribute_group, input: CreateAttributeGroupRequest, output: CreateAttributeGroupResponse, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: DeleteApplicationResponse, kind: :request},
      {name: :delete_attribute_group, input: DeleteAttributeGroupRequest, output: DeleteAttributeGroupResponse, kind: :request},
      {name: :disassociate_attribute_group, input: DisassociateAttributeGroupRequest, output: DisassociateAttributeGroupResponse, kind: :request},
      {name: :disassociate_resource, input: DisassociateResourceRequest, output: DisassociateResourceResponse, kind: :request},
      {name: :get_application, input: GetApplicationRequest, output: GetApplicationResponse, kind: :request},
      {name: :get_associated_resource, input: GetAssociatedResourceRequest, output: GetAssociatedResourceResponse, kind: :request},
      {name: :get_attribute_group, input: GetAttributeGroupRequest, output: GetAttributeGroupResponse, kind: :request},
      {name: :get_configuration, input: ::Nil, output: GetConfigurationResponse, kind: :unit_input},
      {name: :list_applications, input: ListApplicationsRequest, output: ListApplicationsResponse, kind: :request},
      {name: :list_associated_attribute_groups, input: ListAssociatedAttributeGroupsRequest, output: ListAssociatedAttributeGroupsResponse, kind: :request},
      {name: :list_associated_resources, input: ListAssociatedResourcesRequest, output: ListAssociatedResourcesResponse, kind: :request},
      {name: :list_attribute_groups, input: ListAttributeGroupsRequest, output: ListAttributeGroupsResponse, kind: :request},
      {name: :list_attribute_groups_for_application, input: ListAttributeGroupsForApplicationRequest, output: ListAttributeGroupsForApplicationResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_configuration, input: PutConfigurationRequest, output: Nil, kind: :request},
      {name: :sync_resource, input: SyncResourceRequest, output: SyncResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_application, input: UpdateApplicationRequest, output: UpdateApplicationResponse, kind: :request},
      {name: :update_attribute_group, input: UpdateAttributeGroupRequest, output: UpdateAttributeGroupResponse, kind: :request},
    }
  end
end
