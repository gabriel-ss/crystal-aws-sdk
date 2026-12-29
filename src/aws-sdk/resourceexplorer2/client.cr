require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ResourceExplorer2
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("resource-explorer-2", config, sdk_id: "Resource Explorer 2")
    end

    # Retrieves details about a list of views.
    rest_operation batch_get_view, "BatchGetView", ::AWS::ResourceExplorer2::BatchGetViewRequest, ::AWS::ResourceExplorer2::BatchGetViewResponse, "POST", "/BatchGetView",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a Resource Explorer setup configuration across multiple Amazon
    # Web Services Regions. This operation sets up indexes and views in the
    # specified Regions. This operation can also be used to set an
    # aggregator Region for cross-Region resource search.
    rest_operation create_resource_explorer_setup, "CreateResourceExplorerSetup", ::AWS::ResourceExplorer2::CreateResourceExplorerSetupRequest, ::AWS::ResourceExplorer2::CreateResourceExplorerSetupResponse, "POST", "/CreateResourceExplorerSetup",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes a Resource Explorer setup configuration. This operation
    # removes indexes and views from the specified Regions or all Regions
    # where Resource Explorer is configured.
    rest_operation delete_resource_explorer_setup, "DeleteResourceExplorerSetup", ::AWS::ResourceExplorer2::DeleteResourceExplorerSetupRequest, ::AWS::ResourceExplorer2::DeleteResourceExplorerSetupResponse, "POST", "/DeleteResourceExplorerSetup",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # After you call this operation, the affected Amazon Web Services Region
    # no longer has a default view. All Search operations in that Region
    # must explicitly specify a view or the operation fails. You can
    # configure a new default by calling the AssociateDefaultView operation.
    #
    # If an Amazon Web Services Region doesn't have a default view
    # configured, then users must explicitly specify a view with every
    # `Search` operation performed in that Region.
    rest_operation disassociate_default_view, "DisassociateDefaultView", nil, nil, "POST", "/DisassociateDefaultView", return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the status of your account's Amazon Web Services service
    # access, and validates the service linked role required to access the
    # multi-account search feature. Only the management account can invoke
    # this API call.
    rest_operation get_account_level_service_configuration, "GetAccountLevelServiceConfiguration", nil, ::AWS::ResourceExplorer2::GetAccountLevelServiceConfigurationResponse, "POST", "/GetAccountLevelServiceConfiguration",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Retrieves the Amazon Resource Name (ARN) of the view that is the
    # default for the Amazon Web Services Region in which you call this
    # operation. You can then call GetView to retrieve the details of that
    # view.
    rest_operation get_default_view, "GetDefaultView", nil, ::AWS::ResourceExplorer2::GetDefaultViewResponse, "POST", "/GetDefaultView",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves details about the Amazon Web Services Resource Explorer
    # index in the Amazon Web Services Region in which you invoked the
    # operation.
    rest_operation get_index, "GetIndex", nil, ::AWS::ResourceExplorer2::GetIndexResponse, "POST", "/GetIndex",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves details of the specified [Amazon Web Services-managed
    # view](https://docs.aws.amazon.com/resource-explorer/latest/userguide/aws-managed-views.html).
    rest_operation get_managed_view, "GetManagedView", ::AWS::ResourceExplorer2::GetManagedViewRequest, ::AWS::ResourceExplorer2::GetManagedViewResponse, "POST", "/GetManagedView",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves the status and details of a Resource Explorer setup
    # operation. This operation returns information about the progress of
    # creating or deleting Resource Explorer configurations across Regions.
    rest_operation get_resource_explorer_setup, "GetResourceExplorerSetup", ::AWS::ResourceExplorer2::GetResourceExplorerSetupRequest, ::AWS::ResourceExplorer2::GetResourceExplorerSetupResponse, "POST", "/GetResourceExplorerSetup",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves information about the Resource Explorer index in the current
    # Amazon Web Services Region. This operation returns the ARN and type of
    # the index if one exists.
    rest_operation get_service_index, "GetServiceIndex", nil, ::AWS::ResourceExplorer2::GetServiceIndexResponse, "POST", "/GetServiceIndex",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves details about a specific Resource Explorer service view.
    # This operation returns the configuration and properties of the
    # specified view.
    rest_operation get_service_view, "GetServiceView", ::AWS::ResourceExplorer2::GetServiceViewRequest, ::AWS::ResourceExplorer2::GetServiceViewResponse, "POST", "/GetServiceView",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a list of a member's indexes in all Amazon Web Services
    # Regions that are currently collecting resource information for Amazon
    # Web Services Resource Explorer. Only the management account or a
    # delegated administrator with service access enabled can invoke this
    # API call.
    rest_operation list_indexes_for_members, "ListIndexesForMembers", ::AWS::ResourceExplorer2::ListIndexesForMembersRequest, ::AWS::ResourceExplorer2::ListIndexesForMembersResponse, "POST", "/ListIndexesForMembers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the Amazon resource names (ARNs) of the [Amazon Web
    # Services-managed
    # views](https://docs.aws.amazon.com/resource-explorer/latest/userguide/aws-managed-views.html)
    # available in the Amazon Web Services Region in which you call this
    # operation.
    rest_operation list_managed_views, "ListManagedViews", ::AWS::ResourceExplorer2::ListManagedViewsRequest, ::AWS::ResourceExplorer2::ListManagedViewsResponse, "POST", "/ListManagedViews",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, UnauthorizedException, ValidationException]

    # Returns a list of resources and their details that match the specified
    # criteria. This query must use a view. If you don’t explicitly
    # specify a view, then Resource Explorer uses the default view for the
    # Amazon Web Services Region in which you call this operation.
    rest_operation list_resources, "ListResources", ::AWS::ResourceExplorer2::ListResourcesRequest, ::AWS::ResourceExplorer2::ListResourcesResponse, "POST", "/ListResources",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Lists all Resource Explorer indexes across the specified Amazon Web
    # Services Regions. This operation returns information about indexes
    # including their ARNs, types, and Regions.
    rest_operation list_service_indexes, "ListServiceIndexes", ::AWS::ResourceExplorer2::ListServiceIndexesRequest, ::AWS::ResourceExplorer2::ListServiceIndexesResponse, "POST", "/ListServiceIndexes",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists all Resource Explorer service views available in the current
    # Amazon Web Services account. This operation returns the ARNs of
    # available service views.
    rest_operation list_service_views, "ListServiceViews", ::AWS::ResourceExplorer2::ListServiceViewsRequest, ::AWS::ResourceExplorer2::ListServiceViewsResponse, "POST", "/ListServiceViews",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a list of Amazon Web Services services that have been granted
    # streaming access to your Resource Explorer data. Streaming access
    # allows Amazon Web Services services to receive real-time updates about
    # your resources as they are indexed by Resource Explorer.
    rest_operation list_streaming_access_for_services, "ListStreamingAccessForServices", ::AWS::ResourceExplorer2::ListStreamingAccessForServicesRequest, ::AWS::ResourceExplorer2::ListStreamingAccessForServicesResponse, "POST", "/ListStreamingAccessForServices",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Retrieves a list of all resource types currently supported by Amazon
    # Web Services Resource Explorer.
    rest_operation list_supported_resource_types, "ListSupportedResourceTypes", ::AWS::ResourceExplorer2::ListSupportedResourceTypesRequest, ::AWS::ResourceExplorer2::ListSupportedResourceTypesResponse, "POST", "/ListSupportedResourceTypes",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the tags that are attached to the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ResourceExplorer2::ListTagsForResourceRequest, ::AWS::ResourceExplorer2::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Searches for resources and displays details about all resources that
    # match the specified criteria. You must specify a query string.
    #
    # All search queries must use a view. If you don't explicitly specify a
    # view, then Amazon Web Services Resource Explorer uses the default view
    # for the Amazon Web Services Region in which you call this operation.
    # The results are the logical intersection of the results that match
    # both the `QueryString` parameter supplied to this operation and the
    # `SearchFilter` parameter attached to the view.
    #
    # For the complete syntax supported by the `QueryString` parameter, see
    # [Search query syntax reference for Resource
    # Explorer](https://docs.aws.amazon.com/resource-explorer/latest/APIReference/about-query-syntax.html).
    #
    # If your search results are empty, or are missing results that you
    # think should be there, see [Troubleshooting Resource Explorer
    # search](https://docs.aws.amazon.com/resource-explorer/latest/userguide/troubleshooting_search.html).
    rest_operation search, "Search", ::AWS::ResourceExplorer2::SearchRequest, ::AWS::ResourceExplorer2::SearchResponse, "POST", "/Search",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Adds one or more tag key and value pairs to an Amazon Web Services
    # Resource Explorer view or index.
    rest_operation tag_resource, "TagResource", ::AWS::ResourceExplorer2::TagResourceRequest, ::AWS::ResourceExplorer2::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, UnauthorizedException, ValidationException]

    # Removes one or more tag key and value pairs from an Amazon Web
    # Services Resource Explorer view or index.
    rest_operation untag_resource, "UntagResource", ::AWS::ResourceExplorer2::UntagResourceRequest, ::AWS::ResourceExplorer2::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Turns on Amazon Web Services Resource Explorer in the Amazon Web
    # Services Region in which you called this operation by creating an
    # index. Resource Explorer begins discovering the resources in this
    # Region and stores the details about the resources in the index so that
    # they can be queried by using the Search operation. You can create only
    # one index in a Region.
    #
    # **Note:**
    #
    # This operation creates only a *local* index. To promote the local
    # index in one Amazon Web Services Region into the aggregator index for
    # the Amazon Web Services account, use the UpdateIndexType operation.
    # For more information, see [Turning on cross-Region search by creating
    # an aggregator
    # index](https://docs.aws.amazon.com/resource-explorer/latest/userguide/manage-aggregator-region.html)
    # in the *Amazon Web Services Resource Explorer User Guide*.
    #
    # For more details about what happens when you turn on Resource Explorer
    # in an Amazon Web Services Region, see [Turn on Resource Explorer to
    # index your resources in an Amazon Web Services
    # Region](https://docs.aws.amazon.com/resource-explorer/latest/userguide/manage-service-activate.html)
    # in the *Amazon Web Services Resource Explorer User Guide*.
    #
    # If this is the first Amazon Web Services Region in which you've
    # created an index for Resource Explorer, then this operation also
    # [creates a service-linked
    # role](https://docs.aws.amazon.com/resource-explorer/latest/userguide/security_iam_service-linked-roles.html)
    # in your Amazon Web Services account that allows Resource Explorer to
    # enumerate your resources to populate the index.
    #
    # - **Action**: `resource-explorer-2:CreateIndex` **Resource**: The ARN
    #   of the index (as it will exist after the operation completes) in the
    #   Amazon Web Services Region and account in which you're trying to
    #   create the index. Use the wildcard character (`*`) at the end of the
    #   string to match the eventual UUID. For example, the following
    #   `Resource` element restricts the role or user to creating an index
    #   in only the `us-east-2` Region of the specified account.
    #   `"Resource": "arn:aws:resource-explorer-2:us-west-2::index/*"`
    #   Alternatively, you can use `"Resource": "*"` to allow the role or
    #   user to create an index in any Region.
    # - **Action**: `iam:CreateServiceLinkedRole` **Resource**: No specific
    #   resource (*). This permission is required only the first time you
    #   create an index to turn on Resource Explorer in the account.
    #   Resource Explorer uses this to create the [service-linked role
    #   needed to index the resources in your
    #   account](https://docs.aws.amazon.com/resource-explorer/latest/userguide/security_iam_service-linked-roles.html).
    #   Resource Explorer uses the same service-linked role for all
    #   additional indexes you create afterwards.
    rest_operation create_index, "CreateIndex", ::AWS::ResourceExplorer2::CreateIndexRequest, ::AWS::ResourceExplorer2::CreateIndexResponse, "POST", "/CreateIndex",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Changes the type of the index from one of the following types to the
    # other. For more information about indexes and the role they perform in
    # Amazon Web Services Resource Explorer, see [Turning on cross-Region
    # search by creating an aggregator
    # index](https://docs.aws.amazon.com/resource-explorer/latest/userguide/manage-aggregator-region.html)
    # in the *Amazon Web Services Resource Explorer User Guide*.
    #
    # - **`AGGREGATOR` index type** The index contains information about
    #   resources from all Amazon Web Services Regions in the Amazon Web
    #   Services account in which you've created a Resource Explorer index.
    #   Resource information from all other Regions is replicated to this
    #   Region's index. When you change the index type to `AGGREGATOR`,
    #   Resource Explorer turns on replication of all discovered resource
    #   information from the other Amazon Web Services Regions in your
    #   account to this index. You can then, from this Region only, perform
    #   resource search queries that span all Amazon Web Services Regions in
    #   the Amazon Web Services account. Turning on replication from all
    #   other Regions is performed by asynchronous background tasks. You can
    #   check the status of the asynchronous tasks by using the GetIndex
    #   operation. When the asynchronous tasks complete, the `Status`
    #   response of that operation changes from `UPDATING` to `ACTIVE`.
    #   After that, you can start to see results from other Amazon Web
    #   Services Regions in query results. However, it can take several
    #   hours for replication from all other Regions to complete. You can
    #   have only one aggregator index per Amazon Web Services account.
    #   Before you can promote a different index to be the aggregator index
    #   for the account, you must first demote the existing aggregator index
    #   to type `LOCAL`.
    # - **`LOCAL` index type** The index contains information about
    #   resources in only the Amazon Web Services Region in which the index
    #   exists. If an aggregator index in another Region exists, then
    #   information in this local index is replicated to the aggregator
    #   index. When you change the index type to `LOCAL`, Resource Explorer
    #   turns off the replication of resource information from all other
    #   Amazon Web Services Regions in the Amazon Web Services account to
    #   this Region. The aggregator index remains in the `UPDATING` state
    #   until all replication with other Regions successfully stops. You can
    #   check the status of the asynchronous task by using the GetIndex
    #   operation. When Resource Explorer successfully stops all replication
    #   with other Regions, the `Status` response of that operation changes
    #   from `UPDATING` to `ACTIVE`. Separately, the resource information
    #   from other Regions that was previously stored in the index is
    #   deleted within 30 days by another background task. Until that
    #   asynchronous task completes, some results from other Regions can
    #   continue to appear in search results. After you demote an aggregator
    #   index to a local index, you must wait 24 hours before you can
    #   promote another index to be the new aggregator index for the
    #   account.
    rest_operation update_index_type, "UpdateIndexType", ::AWS::ResourceExplorer2::UpdateIndexTypeRequest, ::AWS::ResourceExplorer2::UpdateIndexTypeResponse, "POST", "/UpdateIndexType",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes the specified index and turns off Amazon Web Services Resource
    # Explorer in the specified Amazon Web Services Region. When you delete
    # an index, Resource Explorer stops discovering and indexing resources
    # in that Region. Resource Explorer also deletes all views in that
    # Region. These actions occur as asynchronous background tasks. You can
    # check to see when the actions are complete by using the GetIndex
    # operation and checking the `Status` response value.
    #
    # **Note:**
    #
    # If the index you delete is the aggregator index for the Amazon Web
    # Services account, you must wait 24 hours before you can promote
    # another local index to be the aggregator index for the account. Users
    # can't perform account-wide searches using Resource Explorer until
    # another aggregator index is configured.
    rest_operation delete_index, "DeleteIndex", ::AWS::ResourceExplorer2::DeleteIndexRequest, ::AWS::ResourceExplorer2::DeleteIndexResponse, "POST", "/DeleteIndex",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a list of all of the indexes in Amazon Web Services Regions
    # that are currently collecting resource information for Amazon Web
    # Services Resource Explorer.
    rest_operation list_indexes, "ListIndexes", ::AWS::ResourceExplorer2::ListIndexesRequest, ::AWS::ResourceExplorer2::ListIndexesResponse, "POST", "/ListIndexes",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a view that users can query by using the Search operation.
    # Results from queries that you make using this view include only
    # resources that match the view's `Filters`. For more information about
    # Amazon Web Services Resource Explorer views, see [Managing
    # views](https://docs.aws.amazon.com/resource-explorer/latest/userguide/manage-views.html)
    # in the *Amazon Web Services Resource Explorer User Guide*.
    #
    # Only the principals with an IAM identity-based policy that grants
    # `Allow` to the `Search` action on a `Resource` with the [Amazon
    # resource name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of this view can Search using views you create with this operation.
    rest_operation create_view, "CreateView", ::AWS::ResourceExplorer2::CreateViewRequest, ::AWS::ResourceExplorer2::CreateViewResponse, "POST", "/CreateView",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Retrieves details of the specified view.
    rest_operation get_view, "GetView", ::AWS::ResourceExplorer2::GetViewRequest, ::AWS::ResourceExplorer2::GetViewResponse, "POST", "/GetView",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Modifies some of the details of a view. You can change the filter
    # string and the list of included properties. You can't change the name
    # of the view.
    rest_operation update_view, "UpdateView", ::AWS::ResourceExplorer2::UpdateViewRequest, ::AWS::ResourceExplorer2::UpdateViewResponse, "POST", "/UpdateView",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes the specified view.
    #
    # If the specified view is the default view for its Amazon Web Services
    # Region, then all Search operations in that Region must explicitly
    # specify the view to use until you configure a new default by calling
    # the AssociateDefaultView operation.
    rest_operation delete_view, "DeleteView", ::AWS::ResourceExplorer2::DeleteViewRequest, ::AWS::ResourceExplorer2::DeleteViewResponse, "POST", "/DeleteView",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Lists the [Amazon resource names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the views available in the Amazon Web Services Region in which you
    # call this operation.
    #
    # **Note:**
    #
    # Always check the `NextToken` response parameter for a `null` value
    # when calling a paginated operation. These operations can occasionally
    # return an empty set of results even when there are more results
    # available. The `NextToken` response parameter value is `null` *only*
    # when there are no more results to display.
    rest_operation list_views, "ListViews", ::AWS::ResourceExplorer2::ListViewsRequest, ::AWS::ResourceExplorer2::ListViewsResponse, "POST", "/ListViews",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Sets the specified view as the default for the Amazon Web Services
    # Region in which you call this operation. When a user performs a Search
    # that doesn't explicitly specify which view to use, then Amazon Web
    # Services Resource Explorer automatically chooses this default view for
    # searches performed in this Amazon Web Services Region.
    #
    # If an Amazon Web Services Region doesn't have a default view
    # configured, then users must explicitly specify a view with every
    # `Search` operation performed in that Region.
    rest_operation associate_default_view, "AssociateDefaultView", ::AWS::ResourceExplorer2::AssociateDefaultViewRequest, ::AWS::ResourceExplorer2::AssociateDefaultViewResponse, "POST", "/AssociateDefaultView",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def get_resource_explorer_setup_pages(input : GetResourceExplorerSetupRequest) : ::Iterator(GetResourceExplorerSetupResponse)
      Paginators::GetResourceExplorerSetup.new(self, input)
    end

    define_kwargs_overload(:get_resource_explorer_setup_pages, GetResourceExplorerSetupRequest, ::Iterator(GetResourceExplorerSetupResponse))

    def get_resource_explorer_setup_each_item(input : GetResourceExplorerSetupRequest) : ::Iterator(RegionStatus)
      get_resource_explorer_setup_pages(input).flat_map do |page|
        page.regions || ::Array(RegionStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_resource_explorer_setup_each_item, GetResourceExplorerSetupRequest, ::Iterator(RegionStatus))

    def list_indexes_for_members_pages(input : ListIndexesForMembersRequest) : ::Iterator(ListIndexesForMembersResponse)
      Paginators::ListIndexesForMembers.new(self, input)
    end

    define_kwargs_overload(:list_indexes_for_members_pages, ListIndexesForMembersRequest, ::Iterator(ListIndexesForMembersResponse))

    def list_indexes_for_members_each_item(input : ListIndexesForMembersRequest) : ::Iterator(MemberIndex)
      list_indexes_for_members_pages(input).flat_map do |page|
        page.indexes || ::Array(MemberIndex?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_indexes_for_members_each_item, ListIndexesForMembersRequest, ::Iterator(MemberIndex))

    def list_managed_views_pages(input : ListManagedViewsRequest) : ::Iterator(ListManagedViewsResponse)
      Paginators::ListManagedViews.new(self, input)
    end

    define_kwargs_overload(:list_managed_views_pages, ListManagedViewsRequest, ::Iterator(ListManagedViewsResponse))

    def list_managed_views_each_item(input : ListManagedViewsRequest) : ::Iterator(::String)
      list_managed_views_pages(input).flat_map do |page|
        page.managed_views || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_views_each_item, ListManagedViewsRequest, ::Iterator(::String))

    def list_resources_pages(input : ListResourcesRequest) : ::Iterator(ListResourcesResponse)
      Paginators::ListResources.new(self, input)
    end

    define_kwargs_overload(:list_resources_pages, ListResourcesRequest, ::Iterator(ListResourcesResponse))

    def list_resources_each_item(input : ListResourcesRequest) : ::Iterator(Resource)
      list_resources_pages(input).flat_map do |page|
        page.resources || ::Array(Resource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resources_each_item, ListResourcesRequest, ::Iterator(Resource))

    def list_service_indexes_pages(input : ListServiceIndexesRequest) : ::Iterator(ListServiceIndexesResponse)
      Paginators::ListServiceIndexes.new(self, input)
    end

    define_kwargs_overload(:list_service_indexes_pages, ListServiceIndexesRequest, ::Iterator(ListServiceIndexesResponse))

    def list_service_indexes_each_item(input : ListServiceIndexesRequest) : ::Iterator(Index)
      list_service_indexes_pages(input).flat_map do |page|
        page.indexes || ::Array(Index?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_indexes_each_item, ListServiceIndexesRequest, ::Iterator(Index))

    def list_service_views_pages(input : ListServiceViewsRequest) : ::Iterator(ListServiceViewsResponse)
      Paginators::ListServiceViews.new(self, input)
    end

    define_kwargs_overload(:list_service_views_pages, ListServiceViewsRequest, ::Iterator(ListServiceViewsResponse))

    def list_service_views_each_item(input : ListServiceViewsRequest) : ::Iterator(::String)
      list_service_views_pages(input).flat_map do |page|
        page.service_views || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_views_each_item, ListServiceViewsRequest, ::Iterator(::String))

    def list_streaming_access_for_services_pages(input : ListStreamingAccessForServicesRequest) : ::Iterator(ListStreamingAccessForServicesResponse)
      Paginators::ListStreamingAccessForServices.new(self, input)
    end

    define_kwargs_overload(:list_streaming_access_for_services_pages, ListStreamingAccessForServicesRequest, ::Iterator(ListStreamingAccessForServicesResponse))

    def list_streaming_access_for_services_each_item(input : ListStreamingAccessForServicesRequest) : ::Iterator(StreamingAccessDetails)
      list_streaming_access_for_services_pages(input).flat_map do |page|
        page.streaming_access_for_services || ::Array(StreamingAccessDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_streaming_access_for_services_each_item, ListStreamingAccessForServicesRequest, ::Iterator(StreamingAccessDetails))

    def list_supported_resource_types_pages(input : ListSupportedResourceTypesRequest) : ::Iterator(ListSupportedResourceTypesResponse)
      Paginators::ListSupportedResourceTypes.new(self, input)
    end

    define_kwargs_overload(:list_supported_resource_types_pages, ListSupportedResourceTypesRequest, ::Iterator(ListSupportedResourceTypesResponse))

    def list_supported_resource_types_each_item(input : ListSupportedResourceTypesRequest) : ::Iterator(SupportedResourceType)
      list_supported_resource_types_pages(input).flat_map do |page|
        page.resource_types || ::Array(SupportedResourceType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_supported_resource_types_each_item, ListSupportedResourceTypesRequest, ::Iterator(SupportedResourceType))

    def search_pages(input : SearchRequest) : ::Iterator(SearchResponse)
      Paginators::Search.new(self, input)
    end

    define_kwargs_overload(:search_pages, SearchRequest, ::Iterator(SearchResponse))

    def search_each_item(input : SearchRequest) : ::Iterator(Resource)
      search_pages(input).flat_map do |page|
        page.resources || ::Array(Resource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_each_item, SearchRequest, ::Iterator(Resource))

    def list_indexes_pages(input : ListIndexesRequest) : ::Iterator(ListIndexesResponse)
      Paginators::ListIndexes.new(self, input)
    end

    define_kwargs_overload(:list_indexes_pages, ListIndexesRequest, ::Iterator(ListIndexesResponse))

    def list_indexes_each_item(input : ListIndexesRequest) : ::Iterator(Index)
      list_indexes_pages(input).flat_map do |page|
        page.indexes || ::Array(Index?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_indexes_each_item, ListIndexesRequest, ::Iterator(Index))

    def list_views_pages(input : ListViewsRequest) : ::Iterator(ListViewsResponse)
      Paginators::ListViews.new(self, input)
    end

    define_kwargs_overload(:list_views_pages, ListViewsRequest, ::Iterator(ListViewsResponse))

    def list_views_each_item(input : ListViewsRequest) : ::Iterator(::String)
      list_views_pages(input).flat_map do |page|
        page.views || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_views_each_item, ListViewsRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :batch_get_view, input: BatchGetViewRequest, output: BatchGetViewResponse, kind: :request},
      {name: :create_resource_explorer_setup, input: CreateResourceExplorerSetupRequest, output: CreateResourceExplorerSetupResponse, kind: :request},
      {name: :delete_resource_explorer_setup, input: DeleteResourceExplorerSetupRequest, output: DeleteResourceExplorerSetupResponse, kind: :request},
      {name: :disassociate_default_view, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :get_account_level_service_configuration, input: ::Nil, output: GetAccountLevelServiceConfigurationResponse, kind: :unit_input},
      {name: :get_default_view, input: ::Nil, output: GetDefaultViewResponse, kind: :unit_input},
      {name: :get_index, input: ::Nil, output: GetIndexResponse, kind: :unit_input},
      {name: :get_managed_view, input: GetManagedViewRequest, output: GetManagedViewResponse, kind: :request},
      {name: :get_resource_explorer_setup, input: GetResourceExplorerSetupRequest, output: GetResourceExplorerSetupResponse, kind: :request},
      {name: :get_service_index, input: ::Nil, output: GetServiceIndexResponse, kind: :unit_input},
      {name: :get_service_view, input: GetServiceViewRequest, output: GetServiceViewResponse, kind: :request},
      {name: :list_indexes_for_members, input: ListIndexesForMembersRequest, output: ListIndexesForMembersResponse, kind: :request},
      {name: :list_managed_views, input: ListManagedViewsRequest, output: ListManagedViewsResponse, kind: :request},
      {name: :list_resources, input: ListResourcesRequest, output: ListResourcesResponse, kind: :request},
      {name: :list_service_indexes, input: ListServiceIndexesRequest, output: ListServiceIndexesResponse, kind: :request},
      {name: :list_service_views, input: ListServiceViewsRequest, output: ListServiceViewsResponse, kind: :request},
      {name: :list_streaming_access_for_services, input: ListStreamingAccessForServicesRequest, output: ListStreamingAccessForServicesResponse, kind: :request},
      {name: :list_supported_resource_types, input: ListSupportedResourceTypesRequest, output: ListSupportedResourceTypesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :search, input: SearchRequest, output: SearchResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_index, input: CreateIndexRequest, output: CreateIndexResponse, kind: :request},
      {name: :update_index_type, input: UpdateIndexTypeRequest, output: UpdateIndexTypeResponse, kind: :request},
      {name: :delete_index, input: DeleteIndexRequest, output: DeleteIndexResponse, kind: :request},
      {name: :list_indexes, input: ListIndexesRequest, output: ListIndexesResponse, kind: :request},
      {name: :create_view, input: CreateViewRequest, output: CreateViewResponse, kind: :request},
      {name: :get_view, input: GetViewRequest, output: GetViewResponse, kind: :request},
      {name: :update_view, input: UpdateViewRequest, output: UpdateViewResponse, kind: :request},
      {name: :delete_view, input: DeleteViewRequest, output: DeleteViewResponse, kind: :request},
      {name: :list_views, input: ListViewsRequest, output: ListViewsResponse, kind: :request},
      {name: :associate_default_view, input: AssociateDefaultViewRequest, output: AssociateDefaultViewResponse, kind: :request},
    }
  end
end
