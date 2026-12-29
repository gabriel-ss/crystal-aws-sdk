require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Outposts
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("outposts", config, sdk_id: "Outposts")
    end

    # Cancels the capacity task.
    rest_operation cancel_capacity_task, "CancelCapacityTask", ::AWS::Outposts::CancelCapacityTaskRequest, ::AWS::Outposts::CancelCapacityTaskResponse, "POST", "/outposts/{OutpostIdentifier}/capacity/{CapacityTaskId}", path_shape: "CancelCapacityTaskInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, NotFoundException, ValidationException]

    # Cancels the specified order for an Outpost.
    rest_operation cancel_order, "CancelOrder", ::AWS::Outposts::CancelOrderRequest, ::AWS::Outposts::CancelOrderResponse, "POST", "/orders/{OrderId}/cancel", path_shape: "CancelOrderInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, NotFoundException, ValidationException]

    # Creates an order for an Outpost.
    rest_operation create_order, "CreateOrder", ::AWS::Outposts::CreateOrderRequest, ::AWS::Outposts::CreateOrderResponse, "POST", "/orders",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, NotFoundException, ServiceQuotaExceededException, ValidationException]

    # Creates an Outpost.
    #
    # You can specify either an Availability one or an AZ ID.
    rest_operation create_outpost, "CreateOutpost", ::AWS::Outposts::CreateOutpostRequest, ::AWS::Outposts::CreateOutpostResponse, "POST", "/outposts",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, NotFoundException, ServiceQuotaExceededException, ValidationException]

    # Creates the private connectivity configuration for the specified
    # Outpost. Private connectivity establishes a service link VPN
    # connection between the Outpost and its home Amazon Web Services Region
    # using a VPC and subnet that you specify, which allows the service link
    # traffic to flow through your VPC and minimizes public internet
    # exposure.
    rest_operation create_private_connectivity_config, "CreatePrivateConnectivityConfig", ::AWS::Outposts::CreatePrivateConnectivityConfigRequest, ::AWS::Outposts::CreatePrivateConnectivityConfigResponse, "POST", "/outposts/{OutpostId}/privateConnectivity", path_shape: "CreatePrivateConnectivityConfigInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, NotFoundException, ValidationException]

    # Creates a quote for an Outpost. A quote provides pricing and
    # configuration options based on the requested capacity. You can
    # optionally associate the quote with an existing Outpost or create a
    # standalone quote by specifying only the country code and requested
    # capacities.
    rest_operation create_quote, "CreateQuote", ::AWS::Outposts::CreateQuoteRequest, ::AWS::Outposts::CreateQuoteResponse, "POST", "/quotes",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a renewal contract for the specified Outpost.
    rest_operation create_renewal, "CreateRenewal", ::AWS::Outposts::CreateRenewalRequest, ::AWS::Outposts::CreateRenewalResponse, "POST", "/renewals",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException],
      idempotency_token: true

    # Creates a site for an Outpost.
    rest_operation create_site, "CreateSite", ::AWS::Outposts::CreateSiteRequest, ::AWS::Outposts::CreateSiteResponse, "POST", "/sites",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ValidationException]

    # Deletes the specified Outpost.
    rest_operation delete_outpost, "DeleteOutpost", ::AWS::Outposts::DeleteOutpostRequest, ::AWS::Outposts::DeleteOutpostResponse, "DELETE", "/outposts/{OutpostId}", path_shape: "DeleteOutpostInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, NotFoundException, ValidationException]

    # Deletes the specified quote.
    rest_operation delete_quote, "DeleteQuote", ::AWS::Outposts::DeleteQuoteRequest, ::AWS::Outposts::DeleteQuoteResponse, "DELETE", "/quotes/{QuoteIdentifier}", path_shape: "DeleteQuoteInput",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException]

    # Deletes the specified site.
    rest_operation delete_site, "DeleteSite", ::AWS::Outposts::DeleteSiteRequest, ::AWS::Outposts::DeleteSiteResponse, "DELETE", "/sites/{SiteId}", path_shape: "DeleteSiteInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, NotFoundException, ValidationException]

    # Gets details of the specified capacity task.
    rest_operation get_capacity_task, "GetCapacityTask", ::AWS::Outposts::GetCapacityTaskRequest, ::AWS::Outposts::GetCapacityTaskResponse, "GET", "/outposts/{OutpostIdentifier}/capacity/{CapacityTaskId}", path_shape: "GetCapacityTaskInput",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException]

    # Gets information about the specified catalog item.
    rest_operation get_catalog_item, "GetCatalogItem", ::AWS::Outposts::GetCatalogItemRequest, ::AWS::Outposts::GetCatalogItemResponse, "GET", "/catalog/item/{CatalogItemId}", path_shape: "GetCatalogItemInput",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException]

    # **Note:**
    #
    # Amazon Web Services uses this action to install Outpost servers.
    #
    # Gets information about the specified connection.
    #
    # Use CloudTrail to monitor this action or Amazon Web Services managed
    # policy for Amazon Web Services Outposts to secure it. For more
    # information, see [Amazon Web Services managed policies for Amazon Web
    # Services
    # Outposts](https://docs.aws.amazon.com/outposts/latest/userguide/security-iam-awsmanpol.html)
    # and [Logging Amazon Web Services Outposts API calls with Amazon Web
    # Services
    # CloudTrail](https://docs.aws.amazon.com/outposts/latest/userguide/logging-using-cloudtrail.html)
    # in the *Amazon Web Services Outposts User Guide*.
    rest_operation get_connection, "GetConnection", ::AWS::Outposts::GetConnectionRequest, ::AWS::Outposts::GetConnectionResponse, "GET", "/connections/{ConnectionId}", path_shape: "GetConnectionRequest",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException]

    # Gets information about the specified order.
    rest_operation get_order, "GetOrder", ::AWS::Outposts::GetOrderRequest, ::AWS::Outposts::GetOrderResponse, "GET", "/orders/{OrderId}", path_shape: "GetOrderInput",
      errors: [InternalServerException, NotFoundException, ValidationException]

    # Gets information about the specified Outpost.
    rest_operation get_outpost, "GetOutpost", ::AWS::Outposts::GetOutpostRequest, ::AWS::Outposts::GetOutpostResponse, "GET", "/outposts/{OutpostId}", path_shape: "GetOutpostInput",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException]

    # Gets current and historical billing information about the specified
    # Outpost.
    rest_operation get_outpost_billing_information, "GetOutpostBillingInformation", ::AWS::Outposts::GetOutpostBillingInformationRequest, ::AWS::Outposts::GetOutpostBillingInformationResponse, "GET", "/outpost/{OutpostIdentifier}/billing-information", path_shape: "GetOutpostBillingInformationInput",
      errors: [AccessDeniedException, InternalServerException, NotFoundException]

    # Gets the instance types for the specified Outpost.
    rest_operation get_outpost_instance_types, "GetOutpostInstanceTypes", ::AWS::Outposts::GetOutpostInstanceTypesRequest, ::AWS::Outposts::GetOutpostInstanceTypesResponse, "GET", "/outposts/{OutpostId}/instanceTypes", path_shape: "GetOutpostInstanceTypesInput",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException]

    # Gets the instance types that an Outpost can support in
    # `InstanceTypeCapacity`. This will generally include instance types
    # that are not currently configured and therefore cannot be launched
    # with the current Outpost capacity configuration.
    rest_operation get_outpost_supported_instance_types, "GetOutpostSupportedInstanceTypes", ::AWS::Outposts::GetOutpostSupportedInstanceTypesRequest, ::AWS::Outposts::GetOutpostSupportedInstanceTypesResponse, "GET", "/outposts/{OutpostIdentifier}/supportedInstanceTypes", path_shape: "GetOutpostSupportedInstanceTypesInput",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException]

    # Gets the private connectivity configuration for the specified Outpost.
    rest_operation get_private_connectivity_config, "GetPrivateConnectivityConfig", ::AWS::Outposts::GetPrivateConnectivityConfigRequest, ::AWS::Outposts::GetPrivateConnectivityConfigResponse, "GET", "/outposts/{OutpostId}/privateConnectivity", path_shape: "GetPrivateConnectivityConfigInput",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException]

    # Gets information about the specified quote.
    rest_operation get_quote, "GetQuote", ::AWS::Outposts::GetQuoteRequest, ::AWS::Outposts::GetQuoteResponse, "GET", "/quotes/{QuoteIdentifier}", path_shape: "GetQuoteInput",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets all available renewal pricing options for the specified Outpost.
    rest_operation get_renewal_pricing, "GetRenewalPricing", ::AWS::Outposts::GetRenewalPricingRequest, ::AWS::Outposts::GetRenewalPricingResponse, "GET", "/outpost/{OutpostIdentifier}/renewal-pricing", path_shape: "GetRenewalPricingInput",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException]

    # Gets information about the specified Outpost site.
    rest_operation get_site, "GetSite", ::AWS::Outposts::GetSiteRequest, ::AWS::Outposts::GetSiteResponse, "GET", "/sites/{SiteId}", path_shape: "GetSiteInput",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException]

    # Gets the site address of the specified site.
    rest_operation get_site_address, "GetSiteAddress", ::AWS::Outposts::GetSiteAddressRequest, ::AWS::Outposts::GetSiteAddressResponse, "GET", "/sites/{SiteId}/address", path_shape: "GetSiteAddressInput",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # A list of Amazon EC2 instances, belonging to all accounts, running on
    # the specified Outpost. Does not include Amazon EBS or Amazon S3
    # instances.
    rest_operation list_asset_instances, "ListAssetInstances", ::AWS::Outposts::ListAssetInstancesRequest, ::AWS::Outposts::ListAssetInstancesResponse, "GET", "/outposts/{OutpostIdentifier}/assetInstances", path_shape: "ListAssetInstancesInput",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException]

    # Lists the hardware assets for the specified Outpost.
    #
    # Use filters to return specific results. If you specify multiple
    # filters, the results include only the resources that match all of the
    # specified filters. For a filter where you can specify multiple values,
    # the results include items that match any of the values that you
    # specify for the filter.
    rest_operation list_assets, "ListAssets", ::AWS::Outposts::ListAssetsRequest, ::AWS::Outposts::ListAssetsResponse, "GET", "/outposts/{OutpostIdentifier}/assets", path_shape: "ListAssetsInput",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException]

    # A list of Amazon EC2 instances running on the Outpost and belonging to
    # the account that initiated the capacity task. Use this list to specify
    # the instances you cannot stop to free up capacity to run the capacity
    # task.
    rest_operation list_blocking_instances_for_capacity_task, "ListBlockingInstancesForCapacityTask", ::AWS::Outposts::ListBlockingInstancesForCapacityTaskRequest, ::AWS::Outposts::ListBlockingInstancesForCapacityTaskResponse, "GET", "/outposts/{OutpostIdentifier}/capacity/{CapacityTaskId}/blockingInstances", path_shape: "ListBlockingInstancesForCapacityTaskInput",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException]

    # Lists the capacity tasks for your Amazon Web Services account.
    #
    # Use filters to return specific results. If you specify multiple
    # filters, the results include only the resources that match all of the
    # specified filters. For a filter where you can specify multiple values,
    # the results include items that match any of the values that you
    # specify for the filter.
    rest_operation list_capacity_tasks, "ListCapacityTasks", ::AWS::Outposts::ListCapacityTasksRequest, ::AWS::Outposts::ListCapacityTasksResponse, "GET", "/capacity/tasks",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException]

    # Lists the items in the catalog.
    #
    # Use filters to return specific results. If you specify multiple
    # filters, the results include only the resources that match all of the
    # specified filters. For a filter where you can specify multiple values,
    # the results include items that match any of the values that you
    # specify for the filter.
    rest_operation list_catalog_items, "ListCatalogItems", ::AWS::Outposts::ListCatalogItemsRequest, ::AWS::Outposts::ListCatalogItemsResponse, "GET", "/catalog/items",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException]

    # Lists the instance types that can be ordered for an Outpost. You can
    # filter the results by Outpost generation.
    rest_operation list_orderable_instance_types, "ListOrderableInstanceTypes", ::AWS::Outposts::ListOrderableInstanceTypesRequest, ::AWS::Outposts::ListOrderableInstanceTypesResponse, "GET", "/instanceTypes",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException]

    # Lists the Outpost orders for your Amazon Web Services account.
    rest_operation list_orders, "ListOrders", ::AWS::Outposts::ListOrdersRequest, ::AWS::Outposts::ListOrdersResponse, "GET", "/list-orders",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException]

    # Lists the Outposts for your Amazon Web Services account.
    #
    # Use filters to return specific results. If you specify multiple
    # filters, the results include only the resources that match all of the
    # specified filters. For a filter where you can specify multiple values,
    # the results include items that match any of the values that you
    # specify for the filter.
    rest_operation list_outposts, "ListOutposts", ::AWS::Outposts::ListOutpostsRequest, ::AWS::Outposts::ListOutpostsResponse, "GET", "/outposts",
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Lists the quotes for your Amazon Web Services account.
    rest_operation list_quotes, "ListQuotes", ::AWS::Outposts::ListQuotesRequest, ::AWS::Outposts::ListQuotesResponse, "GET", "/quotes",
      errors: [AccessDeniedException, InternalServerException],
      traits: {response_contains_sensitive: true}

    # Lists the Outpost sites for your Amazon Web Services account. Use
    # filters to return specific results.
    #
    # Use filters to return specific results. If you specify multiple
    # filters, the results include only the resources that match all of the
    # specified filters. For a filter where you can specify multiple values,
    # the results include items that match any of the values that you
    # specify for the filter.
    rest_operation list_sites, "ListSites", ::AWS::Outposts::ListSitesRequest, ::AWS::Outposts::ListSitesResponse, "GET", "/sites",
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Lists the tags for the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Outposts::ListTagsForResourceRequest, ::AWS::Outposts::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, NotFoundException, ValidationException]

    # Starts the specified capacity task. You can have one active capacity
    # task for each order and each Outpost.
    rest_operation start_capacity_task, "StartCapacityTask", ::AWS::Outposts::StartCapacityTaskRequest, ::AWS::Outposts::StartCapacityTaskResponse, "POST", "/outposts/{OutpostIdentifier}/capacity", path_shape: "StartCapacityTaskInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, NotFoundException, ValidationException]

    # **Note:**
    #
    # Amazon Web Services uses this action to install Outpost servers.
    #
    # Starts the connection required for Outpost server installation.
    #
    # Use CloudTrail to monitor this action or Amazon Web Services managed
    # policy for Amazon Web Services Outposts to secure it. For more
    # information, see [Amazon Web Services managed policies for Amazon Web
    # Services
    # Outposts](https://docs.aws.amazon.com/outposts/latest/userguide/security-iam-awsmanpol.html)
    # and [Logging Amazon Web Services Outposts API calls with Amazon Web
    # Services
    # CloudTrail](https://docs.aws.amazon.com/outposts/latest/userguide/logging-using-cloudtrail.html)
    # in the *Amazon Web Services Outposts User Guide*.
    rest_operation start_connection, "StartConnection", ::AWS::Outposts::StartConnectionRequest, ::AWS::Outposts::StartConnectionResponse, "POST", "/connections",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException]

    # Starts the decommission process to return the Outposts racks or
    # servers.
    rest_operation start_outpost_decommission, "StartOutpostDecommission", ::AWS::Outposts::StartOutpostDecommissionRequest, ::AWS::Outposts::StartOutpostDecommissionResponse, "POST", "/outposts/{OutpostIdentifier}/decommission", path_shape: "StartOutpostDecommissionInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, NotFoundException, ValidationException]

    # Adds tags to the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::Outposts::TagResourceRequest, ::AWS::Outposts::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, NotFoundException, ValidationException]

    # Removes tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Outposts::UntagResourceRequest, ::AWS::Outposts::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, NotFoundException, ValidationException]

    # Updates an Outpost.
    rest_operation update_outpost, "UpdateOutpost", ::AWS::Outposts::UpdateOutpostRequest, ::AWS::Outposts::UpdateOutpostResponse, "PATCH", "/outposts/{OutpostId}", path_shape: "UpdateOutpostInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, NotFoundException, ValidationException]

    # Updates the specified quote. You can modify the requested capacities,
    # constraints, payment options, payment terms, or Outpost association.
    rest_operation update_quote, "UpdateQuote", ::AWS::Outposts::UpdateQuoteRequest, ::AWS::Outposts::UpdateQuoteResponse, "PATCH", "/quotes/{QuoteIdentifier}", path_shape: "UpdateQuoteInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the specified site.
    rest_operation update_site, "UpdateSite", ::AWS::Outposts::UpdateSiteRequest, ::AWS::Outposts::UpdateSiteResponse, "PATCH", "/sites/{SiteId}", path_shape: "UpdateSiteInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, NotFoundException, ValidationException]

    # Updates the address of the specified site.
    #
    # You can't update a site address if there is an order in progress. You
    # must wait for the order to complete or cancel the order.
    #
    # You can update the operating address before you place an order at the
    # site, or after all Outposts that belong to the site have been
    # deactivated.
    rest_operation update_site_address, "UpdateSiteAddress", ::AWS::Outposts::UpdateSiteAddressRequest, ::AWS::Outposts::UpdateSiteAddressResponse, "PUT", "/sites/{SiteId}/address", path_shape: "UpdateSiteAddressInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, NotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Update the physical and logistical details for a rack at a site. For
    # more information about hardware requirements for racks, see [Network
    # readiness
    # checklist](https://docs.aws.amazon.com/outposts/latest/userguide/outposts-requirements.html#checklist)
    # in the Amazon Web Services Outposts User Guide.
    #
    # To update a rack at a site with an order of `IN_PROGRESS`, you must
    # wait for the order to complete or cancel the order.
    rest_operation update_site_rack_physical_properties, "UpdateSiteRackPhysicalProperties", ::AWS::Outposts::UpdateSiteRackPhysicalPropertiesRequest, ::AWS::Outposts::UpdateSiteRackPhysicalPropertiesResponse, "PATCH", "/sites/{SiteId}/rackPhysicalProperties", path_shape: "UpdateSiteRackPhysicalPropertiesInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, NotFoundException, ValidationException]

    def get_outpost_billing_information_pages(input : GetOutpostBillingInformationRequest) : ::Iterator(GetOutpostBillingInformationResponse)
      Paginators::GetOutpostBillingInformation.new(self, input)
    end

    define_kwargs_overload(:get_outpost_billing_information_pages, GetOutpostBillingInformationRequest, ::Iterator(GetOutpostBillingInformationResponse))

    def get_outpost_billing_information_each_item(input : GetOutpostBillingInformationRequest) : ::Iterator(Subscription)
      get_outpost_billing_information_pages(input).flat_map do |page|
        page.subscriptions || ::Array(Subscription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_outpost_billing_information_each_item, GetOutpostBillingInformationRequest, ::Iterator(Subscription))

    def get_outpost_instance_types_pages(input : GetOutpostInstanceTypesRequest) : ::Iterator(GetOutpostInstanceTypesResponse)
      Paginators::GetOutpostInstanceTypes.new(self, input)
    end

    define_kwargs_overload(:get_outpost_instance_types_pages, GetOutpostInstanceTypesRequest, ::Iterator(GetOutpostInstanceTypesResponse))

    def get_outpost_instance_types_each_item(input : GetOutpostInstanceTypesRequest) : ::Iterator(InstanceTypeItem)
      get_outpost_instance_types_pages(input).flat_map do |page|
        page.instance_types || ::Array(InstanceTypeItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_outpost_instance_types_each_item, GetOutpostInstanceTypesRequest, ::Iterator(InstanceTypeItem))

    def get_outpost_supported_instance_types_pages(input : GetOutpostSupportedInstanceTypesRequest) : ::Iterator(GetOutpostSupportedInstanceTypesResponse)
      Paginators::GetOutpostSupportedInstanceTypes.new(self, input)
    end

    define_kwargs_overload(:get_outpost_supported_instance_types_pages, GetOutpostSupportedInstanceTypesRequest, ::Iterator(GetOutpostSupportedInstanceTypesResponse))

    def get_outpost_supported_instance_types_each_item(input : GetOutpostSupportedInstanceTypesRequest) : ::Iterator(InstanceTypeItem)
      get_outpost_supported_instance_types_pages(input).flat_map do |page|
        page.instance_types || ::Array(InstanceTypeItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_outpost_supported_instance_types_each_item, GetOutpostSupportedInstanceTypesRequest, ::Iterator(InstanceTypeItem))

    def list_asset_instances_pages(input : ListAssetInstancesRequest) : ::Iterator(ListAssetInstancesResponse)
      Paginators::ListAssetInstances.new(self, input)
    end

    define_kwargs_overload(:list_asset_instances_pages, ListAssetInstancesRequest, ::Iterator(ListAssetInstancesResponse))

    def list_asset_instances_each_item(input : ListAssetInstancesRequest) : ::Iterator(AssetInstance)
      list_asset_instances_pages(input).flat_map do |page|
        page.asset_instances || ::Array(AssetInstance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_asset_instances_each_item, ListAssetInstancesRequest, ::Iterator(AssetInstance))

    def list_assets_pages(input : ListAssetsRequest) : ::Iterator(ListAssetsResponse)
      Paginators::ListAssets.new(self, input)
    end

    define_kwargs_overload(:list_assets_pages, ListAssetsRequest, ::Iterator(ListAssetsResponse))

    def list_assets_each_item(input : ListAssetsRequest) : ::Iterator(AssetInfo)
      list_assets_pages(input).flat_map do |page|
        page.assets || ::Array(AssetInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assets_each_item, ListAssetsRequest, ::Iterator(AssetInfo))

    def list_blocking_instances_for_capacity_task_pages(input : ListBlockingInstancesForCapacityTaskRequest) : ::Iterator(ListBlockingInstancesForCapacityTaskResponse)
      Paginators::ListBlockingInstancesForCapacityTask.new(self, input)
    end

    define_kwargs_overload(:list_blocking_instances_for_capacity_task_pages, ListBlockingInstancesForCapacityTaskRequest, ::Iterator(ListBlockingInstancesForCapacityTaskResponse))

    def list_blocking_instances_for_capacity_task_each_item(input : ListBlockingInstancesForCapacityTaskRequest) : ::Iterator(BlockingInstance)
      list_blocking_instances_for_capacity_task_pages(input).flat_map do |page|
        page.blocking_instances || ::Array(BlockingInstance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_blocking_instances_for_capacity_task_each_item, ListBlockingInstancesForCapacityTaskRequest, ::Iterator(BlockingInstance))

    def list_capacity_tasks_pages(input : ListCapacityTasksRequest) : ::Iterator(ListCapacityTasksResponse)
      Paginators::ListCapacityTasks.new(self, input)
    end

    define_kwargs_overload(:list_capacity_tasks_pages, ListCapacityTasksRequest, ::Iterator(ListCapacityTasksResponse))

    def list_capacity_tasks_each_item(input : ListCapacityTasksRequest) : ::Iterator(CapacityTaskSummary)
      list_capacity_tasks_pages(input).flat_map do |page|
        page.capacity_tasks || ::Array(CapacityTaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_capacity_tasks_each_item, ListCapacityTasksRequest, ::Iterator(CapacityTaskSummary))

    def list_catalog_items_pages(input : ListCatalogItemsRequest) : ::Iterator(ListCatalogItemsResponse)
      Paginators::ListCatalogItems.new(self, input)
    end

    define_kwargs_overload(:list_catalog_items_pages, ListCatalogItemsRequest, ::Iterator(ListCatalogItemsResponse))

    def list_catalog_items_each_item(input : ListCatalogItemsRequest) : ::Iterator(CatalogItem)
      list_catalog_items_pages(input).flat_map do |page|
        page.catalog_items || ::Array(CatalogItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_catalog_items_each_item, ListCatalogItemsRequest, ::Iterator(CatalogItem))

    def list_orderable_instance_types_pages(input : ListOrderableInstanceTypesRequest) : ::Iterator(ListOrderableInstanceTypesResponse)
      Paginators::ListOrderableInstanceTypes.new(self, input)
    end

    define_kwargs_overload(:list_orderable_instance_types_pages, ListOrderableInstanceTypesRequest, ::Iterator(ListOrderableInstanceTypesResponse))

    def list_orderable_instance_types_each_item(input : ListOrderableInstanceTypesRequest) : ::Iterator(DetailedInstanceTypeItem)
      list_orderable_instance_types_pages(input).flat_map do |page|
        page.instance_types || ::Array(DetailedInstanceTypeItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_orderable_instance_types_each_item, ListOrderableInstanceTypesRequest, ::Iterator(DetailedInstanceTypeItem))

    def list_orders_pages(input : ListOrdersRequest) : ::Iterator(ListOrdersResponse)
      Paginators::ListOrders.new(self, input)
    end

    define_kwargs_overload(:list_orders_pages, ListOrdersRequest, ::Iterator(ListOrdersResponse))

    def list_orders_each_item(input : ListOrdersRequest) : ::Iterator(OrderSummary)
      list_orders_pages(input).flat_map do |page|
        page.orders || ::Array(OrderSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_orders_each_item, ListOrdersRequest, ::Iterator(OrderSummary))

    def list_outposts_pages(input : ListOutpostsRequest) : ::Iterator(ListOutpostsResponse)
      Paginators::ListOutposts.new(self, input)
    end

    define_kwargs_overload(:list_outposts_pages, ListOutpostsRequest, ::Iterator(ListOutpostsResponse))

    def list_outposts_each_item(input : ListOutpostsRequest) : ::Iterator(Outpost)
      list_outposts_pages(input).flat_map do |page|
        page.outposts || ::Array(Outpost?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_outposts_each_item, ListOutpostsRequest, ::Iterator(Outpost))

    def list_quotes_pages(input : ListQuotesRequest) : ::Iterator(ListQuotesResponse)
      Paginators::ListQuotes.new(self, input)
    end

    define_kwargs_overload(:list_quotes_pages, ListQuotesRequest, ::Iterator(ListQuotesResponse))

    def list_quotes_each_item(input : ListQuotesRequest) : ::Iterator(QuoteSummary)
      list_quotes_pages(input).flat_map do |page|
        page.quotes || ::Array(QuoteSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_quotes_each_item, ListQuotesRequest, ::Iterator(QuoteSummary))

    def list_sites_pages(input : ListSitesRequest) : ::Iterator(ListSitesResponse)
      Paginators::ListSites.new(self, input)
    end

    define_kwargs_overload(:list_sites_pages, ListSitesRequest, ::Iterator(ListSitesResponse))

    def list_sites_each_item(input : ListSitesRequest) : ::Iterator(Site)
      list_sites_pages(input).flat_map do |page|
        page.sites || ::Array(Site?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sites_each_item, ListSitesRequest, ::Iterator(Site))
    OPERATIONS = {
      {name: :cancel_capacity_task, input: CancelCapacityTaskRequest, output: CancelCapacityTaskResponse, kind: :request},
      {name: :cancel_order, input: CancelOrderRequest, output: CancelOrderResponse, kind: :request},
      {name: :create_order, input: CreateOrderRequest, output: CreateOrderResponse, kind: :request},
      {name: :create_outpost, input: CreateOutpostRequest, output: CreateOutpostResponse, kind: :request},
      {name: :create_private_connectivity_config, input: CreatePrivateConnectivityConfigRequest, output: CreatePrivateConnectivityConfigResponse, kind: :request},
      {name: :create_quote, input: CreateQuoteRequest, output: CreateQuoteResponse, kind: :request},
      {name: :create_renewal, input: CreateRenewalRequest, output: CreateRenewalResponse, kind: :request},
      {name: :create_site, input: CreateSiteRequest, output: CreateSiteResponse, kind: :request},
      {name: :delete_outpost, input: DeleteOutpostRequest, output: DeleteOutpostResponse, kind: :request},
      {name: :delete_quote, input: DeleteQuoteRequest, output: DeleteQuoteResponse, kind: :request},
      {name: :delete_site, input: DeleteSiteRequest, output: DeleteSiteResponse, kind: :request},
      {name: :get_capacity_task, input: GetCapacityTaskRequest, output: GetCapacityTaskResponse, kind: :request},
      {name: :get_catalog_item, input: GetCatalogItemRequest, output: GetCatalogItemResponse, kind: :request},
      {name: :get_connection, input: GetConnectionRequest, output: GetConnectionResponse, kind: :request},
      {name: :get_order, input: GetOrderRequest, output: GetOrderResponse, kind: :request},
      {name: :get_outpost, input: GetOutpostRequest, output: GetOutpostResponse, kind: :request},
      {name: :get_outpost_billing_information, input: GetOutpostBillingInformationRequest, output: GetOutpostBillingInformationResponse, kind: :request},
      {name: :get_outpost_instance_types, input: GetOutpostInstanceTypesRequest, output: GetOutpostInstanceTypesResponse, kind: :request},
      {name: :get_outpost_supported_instance_types, input: GetOutpostSupportedInstanceTypesRequest, output: GetOutpostSupportedInstanceTypesResponse, kind: :request},
      {name: :get_private_connectivity_config, input: GetPrivateConnectivityConfigRequest, output: GetPrivateConnectivityConfigResponse, kind: :request},
      {name: :get_quote, input: GetQuoteRequest, output: GetQuoteResponse, kind: :request},
      {name: :get_renewal_pricing, input: GetRenewalPricingRequest, output: GetRenewalPricingResponse, kind: :request},
      {name: :get_site, input: GetSiteRequest, output: GetSiteResponse, kind: :request},
      {name: :get_site_address, input: GetSiteAddressRequest, output: GetSiteAddressResponse, kind: :request},
      {name: :list_asset_instances, input: ListAssetInstancesRequest, output: ListAssetInstancesResponse, kind: :request},
      {name: :list_assets, input: ListAssetsRequest, output: ListAssetsResponse, kind: :request},
      {name: :list_blocking_instances_for_capacity_task, input: ListBlockingInstancesForCapacityTaskRequest, output: ListBlockingInstancesForCapacityTaskResponse, kind: :request},
      {name: :list_capacity_tasks, input: ListCapacityTasksRequest, output: ListCapacityTasksResponse, kind: :request},
      {name: :list_catalog_items, input: ListCatalogItemsRequest, output: ListCatalogItemsResponse, kind: :request},
      {name: :list_orderable_instance_types, input: ListOrderableInstanceTypesRequest, output: ListOrderableInstanceTypesResponse, kind: :request},
      {name: :list_orders, input: ListOrdersRequest, output: ListOrdersResponse, kind: :request},
      {name: :list_outposts, input: ListOutpostsRequest, output: ListOutpostsResponse, kind: :request},
      {name: :list_quotes, input: ListQuotesRequest, output: ListQuotesResponse, kind: :request},
      {name: :list_sites, input: ListSitesRequest, output: ListSitesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :start_capacity_task, input: StartCapacityTaskRequest, output: StartCapacityTaskResponse, kind: :request},
      {name: :start_connection, input: StartConnectionRequest, output: StartConnectionResponse, kind: :request},
      {name: :start_outpost_decommission, input: StartOutpostDecommissionRequest, output: StartOutpostDecommissionResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_outpost, input: UpdateOutpostRequest, output: UpdateOutpostResponse, kind: :request},
      {name: :update_quote, input: UpdateQuoteRequest, output: UpdateQuoteResponse, kind: :request},
      {name: :update_site, input: UpdateSiteRequest, output: UpdateSiteResponse, kind: :request},
      {name: :update_site_address, input: UpdateSiteAddressRequest, output: UpdateSiteAddressResponse, kind: :request},
      {name: :update_site_rack_physical_properties, input: UpdateSiteRackPhysicalPropertiesRequest, output: UpdateSiteRackPhysicalPropertiesResponse, kind: :request},
    }
  end
end
