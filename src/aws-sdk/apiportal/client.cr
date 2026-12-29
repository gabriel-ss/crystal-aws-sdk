require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::APIPortal
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "apiportal", sdk_id: "APIPortal")
    end

    # Gets full details of a single API inventory item.
    rest_operation get_api_inventory_item, "GetApiInventoryItem", ::AWS::APIPortal::GetApiInventoryItemRequest, ::AWS::APIPortal::GetApiInventoryItemResponse, "GET", "/api-inventory/item",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException]

    # Lists discovered API inventory items with filtering and pagination.
    rest_operation list_api_inventory_items, "ListApiInventoryItems", ::AWS::APIPortal::ListApiInventoryItemsRequest, ::AWS::APIPortal::ListApiInventoryItemsResponse, "POST", "/api-inventory",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException]

    # Lists discovery statuses for services.
    rest_operation list_discovery_statuses, "ListDiscoveryStatuses", ::AWS::APIPortal::ListDiscoveryStatusesRequest, ::AWS::APIPortal::ListDiscoveryStatusesResponse, "GET", "/discovery/statuses",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException]

    # Lists the tags for an API Portal resource. One of the three basic
    # tagging operations generated for Tagris integration
    # (ListTagsForResource / TagResource / UntagResource).
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::APIPortal::ListTagsForResourceRequest, ::AWS::APIPortal::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Starts the API discovery process.
    rest_operation start_discovery, "StartDiscovery", ::AWS::APIPortal::StartDiscoveryRequest, nil, "POST", "/discovery/start", return_type: Nil,
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException]

    # Stops the running API discovery process.
    rest_operation stop_discovery, "StopDiscovery", ::AWS::APIPortal::StopDiscoveryRequest, nil, "POST", "/discovery/stop", return_type: Nil,
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException]

    # Adds or updates tags on an API Portal resource. One of the three basic
    # tagging operations generated for Tagris integration
    # (ListTagsForResource / TagResource / UntagResource).
    rest_operation tag_resource, "TagResource", ::AWS::APIPortal::TagResourceRequest, ::AWS::APIPortal::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Removes tags from an API Portal resource. One of the three basic
    # tagging operations generated for Tagris integration
    # (ListTagsForResource / TagResource / UntagResource).
    #
    # tagKeys is a query string parameter: for tag-based access control
    # (TBAC/ABAC) to work correctly, API Gateway requires the keys to be
    # removed to be passed as a query string parameter.
    rest_operation untag_resource, "UntagResource", ::AWS::APIPortal::UntagResourceRequest, ::AWS::APIPortal::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Retrieves the discovery configuration for the account and region.
    rest_operation get_discovery_configuration, "GetDiscoveryConfiguration", ::AWS::APIPortal::GetDiscoveryConfigurationRequest, ::AWS::APIPortal::GetDiscoveryConfigurationResponse, "GET", "/discovery-configuration",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException]

    # Deletes the discovery configuration and stops any running discovery.
    rest_operation delete_discovery_configuration, "DeleteDiscoveryConfiguration", ::AWS::APIPortal::DeleteDiscoveryConfigurationRequest, nil, "DELETE", "/discovery-configuration", return_type: Nil,
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException]

    # Creates or updates the discovery configuration
    rest_operation put_discovery_configuration, "PutDiscoveryConfiguration", ::AWS::APIPortal::PutDiscoveryConfigurationRequest, ::AWS::APIPortal::PutDiscoveryConfigurationResponse, "PUT", "/discovery-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, LimitExceededException]

    # Promote a discovered API in the API inventory into the managed API
    # list.
    rest_operation create_managed_api, "CreateManagedApi", ::AWS::APIPortal::CreateManagedApiRequest, ::AWS::APIPortal::CreateManagedApiResponse, "POST", "/managedapis",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, LimitExceededException]

    # Returns a Managed API, including its security posture findings.
    rest_operation get_managed_api, "GetManagedApi", ::AWS::APIPortal::GetManagedApiRequest, ::AWS::APIPortal::GetManagedApiResponse, "GET", "/managedapis/{managedApiId}", path_shape: "GetManagedApiRequest",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Deletes a Managed API.
    rest_operation delete_managed_api, "DeleteManagedApi", ::AWS::APIPortal::DeleteManagedApiRequest, ::AWS::APIPortal::DeleteManagedApiResponse, "DELETE", "/managedapis/{managedApiId}", path_shape: "DeleteManagedApiRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, LimitExceededException, ResourceNotFoundException]

    # Lists the Managed APIs in your account.
    rest_operation list_managed_apis, "ListManagedApis", ::AWS::APIPortal::ListManagedApisRequest, ::AWS::APIPortal::ListManagedApisResponse, "GET", "/managedapis",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException]

    # Lists API-security events for a single managed API, most recent first.
    # Returns up to 20 of the most recent events (not paginated).
    rest_operation list_managed_api_events, "ListManagedApiEvents", ::AWS::APIPortal::ListManagedApiEventsRequest, ::AWS::APIPortal::ListManagedApiEventsResponse, "GET", "/managedapis/{managedApiId}/events", path_shape: "ListManagedApiEventsRequest",
      errors: [AccessDeniedException, BadRequestException, InternalServerException, LimitExceededException, ResourceNotFoundException]

    # Retrieves the organization-wide discovery configuration. Only the
    # organization management account and registered delegated
    # administrators may call this operation.
    rest_operation get_organization_discovery_configuration, "GetOrganizationDiscoveryConfiguration", ::AWS::APIPortal::GetOrganizationDiscoveryConfigurationRequest, ::AWS::APIPortal::GetOrganizationDiscoveryConfigurationResponse, "GET", "/org-discovery-configuration",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException]

    # Deletes the organization-wide discovery configuration and stops any
    # running discovery across the organization. Only the organization
    # management account may call this operation.
    rest_operation delete_organization_discovery_configuration, "DeleteOrganizationDiscoveryConfiguration", ::AWS::APIPortal::DeleteOrganizationDiscoveryConfigurationRequest, nil, "DELETE", "/org-discovery-configuration", return_type: Nil,
      errors: [AccessDeniedException, BadRequestException, InternalServerException, ResourceNotFoundException]

    # Creates or updates the organization-wide discovery configuration. This
    # is a singleton per organization. Only the organization management
    # account and registered delegated administrators may call this
    # operation.
    rest_operation put_organization_discovery_configuration, "PutOrganizationDiscoveryConfiguration", ::AWS::APIPortal::PutOrganizationDiscoveryConfigurationRequest, ::AWS::APIPortal::PutOrganizationDiscoveryConfigurationResponse, "PUT", "/org-discovery-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, InternalServerException, LimitExceededException]

    # Creates a portal that publishes documentation for the products it
    # includes. Use UpdatePortalPublishStatus to publish it.
    rest_operation create_portal, "CreatePortal", ::AWS::APIPortal::CreatePortalRequest, ::AWS::APIPortal::CreatePortalResponse, "POST", "/portals",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException]

    # Returns the configuration, publish status, and preview status of a
    # portal.
    rest_operation get_portal, "GetPortal", ::AWS::APIPortal::GetPortalRequest, ::AWS::APIPortal::GetPortalResponse, "GET", "/portals/{portalId}", path_shape: "GetPortalRequest",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Updates a portal. Only the fields supplied in the request are changed.
    rest_operation update_portal, "UpdatePortal", ::AWS::APIPortal::UpdatePortalRequest, ::AWS::APIPortal::UpdatePortalResponse, "PATCH", "/portals/{portalId}", path_shape: "UpdatePortalRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, LimitExceededException, ResourceNotFoundException]

    # Deletes a portal.
    rest_operation delete_portal, "DeletePortal", ::AWS::APIPortal::DeletePortalRequest, nil, "DELETE", "/portals/{portalId}", return_type: Nil, path_shape: "DeletePortalRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, LimitExceededException, ResourceNotFoundException]

    # Lists the portals in your account.
    rest_operation list_portals, "ListPortals", ::AWS::APIPortal::ListPortalsRequest, ::AWS::APIPortal::ListPortalsResponse, "GET", "/portals",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException]

    # Starts building a preview of the portal's current content. Use
    # GetPortal to check the preview status and get the preview URL.
    rest_operation create_portal_preview, "CreatePortalPreview", ::AWS::APIPortal::CreatePortalPreviewRequest, nil, "POST", "/portals/{portalId}/preview", return_type: Nil, path_shape: "CreatePortalPreviewRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, LimitExceededException, ResourceNotFoundException]

    # Publishes or disables a portal. The change runs asynchronously. Use
    # GetPortal to track `publishStatus`.
    rest_operation update_portal_publish_status, "UpdatePortalPublishStatus", ::AWS::APIPortal::UpdatePortalPublishStatusRequest, nil, "POST", "/portals/{portalId}/publish", return_type: Nil, path_shape: "UpdatePortalPublishStatusRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, LimitExceededException, ResourceNotFoundException]

    # Creates a product. A product groups Managed APIs with their API pages
    # and product pages so a portal can publish them together.
    rest_operation create_product, "CreateProduct", ::AWS::APIPortal::CreateProductRequest, ::AWS::APIPortal::CreateProductResponse, "POST", "/products",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException]

    # Returns a product. To read a product shared with you by another
    # account, supply `resourceOwnerAccountId`.
    rest_operation get_product, "GetProduct", ::AWS::APIPortal::GetProductRequest, ::AWS::APIPortal::GetProductResponse, "GET", "/products/{productId}", path_shape: "GetProductRequest",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Updates a product. Only the fields supplied in the request are
    # changed.
    rest_operation update_product, "UpdateProduct", ::AWS::APIPortal::UpdateProductRequest, ::AWS::APIPortal::UpdateProductResponse, "PATCH", "/products/{productId}", path_shape: "UpdateProductRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Deletes a product.
    rest_operation delete_product, "DeleteProduct", ::AWS::APIPortal::DeleteProductRequest, nil, "DELETE", "/products/{productId}", return_type: Nil, path_shape: "DeleteProductRequest",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Lists products you own, products shared with you, or both.
    rest_operation list_products, "ListProducts", ::AWS::APIPortal::ListProductsRequest, ::AWS::APIPortal::ListProductsResponse, "GET", "/products",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException]

    # Associate one or more Managed APIs with a product. Best-effort — IDs
    # that fail are returned in {@link
    # AssociateManagedApisResponse#failedItems}; IDs that succeed are
    # omitted. Associating an already-associated Managed API is a no-op (not
    # reported as failure).
    rest_operation associate_managed_apis, "AssociateManagedApis", ::AWS::APIPortal::AssociateManagedApisRequest, ::AWS::APIPortal::AssociateManagedApisResponse, "POST", "/products/{productId}/associate", path_shape: "AssociateManagedApisRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Disassociate one or more Managed APIs from a product. Best-effort —
    # IDs that fail are returned in {@link
    # DisassociateManagedApisResponse#failedItems}; IDs that succeed are
    # omitted. Disassociating an unmapped Managed API is a no-op (not
    # reported as failure).
    rest_operation disassociate_managed_apis, "DisassociateManagedApis", ::AWS::APIPortal::DisassociateManagedApisRequest, ::AWS::APIPortal::DisassociateManagedApisResponse, "POST", "/products/{productId}/disassociate", path_shape: "DisassociateManagedApisRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Creates an API page that documents a Managed API in a product. The
    # page content is generated asynchronously. Use `status` to track it.
    rest_operation create_product_api_page, "CreateProductApiPage", ::AWS::APIPortal::CreateProductApiPageRequest, ::AWS::APIPortal::CreateProductApiPageResponse, "POST", "/products/{productId}/apipages", path_shape: "CreateProductApiPageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Returns an API page, including its body.
    rest_operation get_product_api_page, "GetProductApiPage", ::AWS::APIPortal::GetProductApiPageRequest, ::AWS::APIPortal::GetProductApiPageResponse, "GET", "/products/{productId}/apipages/{productApiPageId}", path_shape: "GetProductApiPageRequest",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Updates an API page. Only the fields supplied in the request are
    # changed.
    rest_operation update_product_api_page, "UpdateProductApiPage", ::AWS::APIPortal::UpdateProductApiPageRequest, ::AWS::APIPortal::UpdateProductApiPageResponse, "PATCH", "/products/{productId}/apipages/{productApiPageId}", path_shape: "UpdateProductApiPageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Deletes an API page.
    rest_operation delete_product_api_page, "DeleteProductApiPage", ::AWS::APIPortal::DeleteProductApiPageRequest, nil, "DELETE", "/products/{productId}/apipages/{productApiPageId}", return_type: Nil, path_shape: "DeleteProductApiPageRequest",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Lists the API pages in a product. The results do not include page
    # bodies.
    rest_operation list_product_api_pages, "ListProductApiPages", ::AWS::APIPortal::ListProductApiPagesRequest, ::AWS::APIPortal::ListProductApiPagesResponse, "GET", "/products/{productId}/apipages", path_shape: "ListProductApiPagesRequest",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Creates a product page with free-form documentation. A product can
    # have up to 40 pages.
    rest_operation create_product_page, "CreateProductPage", ::AWS::APIPortal::CreateProductPageRequest, ::AWS::APIPortal::CreateProductPageResponse, "POST", "/products/{productId}/productpages", path_shape: "CreateProductPageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Returns a product page, including its body.
    rest_operation get_product_page, "GetProductPage", ::AWS::APIPortal::GetProductPageRequest, ::AWS::APIPortal::GetProductPageResponse, "GET", "/products/{productId}/productpages/{productPageId}", path_shape: "GetProductPageRequest",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Updates a product page.
    rest_operation update_product_page, "UpdateProductPage", ::AWS::APIPortal::UpdateProductPageRequest, ::AWS::APIPortal::UpdateProductPageResponse, "PATCH", "/products/{productId}/productpages/{productPageId}", path_shape: "UpdateProductPageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Deletes a product page.
    rest_operation delete_product_page, "DeleteProductPage", ::AWS::APIPortal::DeleteProductPageRequest, nil, "DELETE", "/products/{productId}/productpages/{productPageId}", return_type: Nil, path_shape: "DeleteProductPageRequest",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Lists the product pages in a product. The results do not include page
    # bodies.
    rest_operation list_product_pages, "ListProductPages", ::AWS::APIPortal::ListProductPagesRequest, ::AWS::APIPortal::ListProductPagesResponse, "GET", "/products/{productId}/productpages", path_shape: "ListProductPagesRequest",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Returns the sharing policy of a product.
    rest_operation get_product_sharing_policy, "GetProductSharingPolicy", ::AWS::APIPortal::GetProductSharingPolicyRequest, ::AWS::APIPortal::GetProductSharingPolicyResponse, "GET", "/products/{productId}/sharingpolicy", path_shape: "GetProductSharingPolicyRequest",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Deletes the sharing policy of a product. The product is no longer
    # shared.
    rest_operation delete_product_sharing_policy, "DeleteProductSharingPolicy", ::AWS::APIPortal::DeleteProductSharingPolicyRequest, nil, "DELETE", "/products/{productId}/sharingpolicy", return_type: Nil, path_shape: "DeleteProductSharingPolicyRequest",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    # Creates or replaces the sharing policy of a product. The policy
    # controls which other accounts can read the product.
    rest_operation put_product_sharing_policy, "PutProductSharingPolicy", ::AWS::APIPortal::PutProductSharingPolicyRequest, nil, "PUT", "/products/{productId}/sharingpolicy", return_type: Nil, path_shape: "PutProductSharingPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, LimitExceededException, ResourceNotFoundException]

    def list_api_inventory_items_pages(input : ListApiInventoryItemsRequest) : ::Iterator(ListApiInventoryItemsResponse)
      Paginators::ListApiInventoryItems.new(self, input)
    end

    define_kwargs_overload(:list_api_inventory_items_pages, ListApiInventoryItemsRequest, ::Iterator(ListApiInventoryItemsResponse))

    def list_api_inventory_items_each_item(input : ListApiInventoryItemsRequest) : ::Iterator(ApiInventoryItem)
      list_api_inventory_items_pages(input).flat_map do |page|
        page.items || ::Array(ApiInventoryItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_api_inventory_items_each_item, ListApiInventoryItemsRequest, ::Iterator(ApiInventoryItem))

    def list_discovery_statuses_pages(input : ListDiscoveryStatusesRequest) : ::Iterator(ListDiscoveryStatusesResponse)
      Paginators::ListDiscoveryStatuses.new(self, input)
    end

    define_kwargs_overload(:list_discovery_statuses_pages, ListDiscoveryStatusesRequest, ::Iterator(ListDiscoveryStatusesResponse))

    def list_discovery_statuses_each_item(input : ListDiscoveryStatusesRequest) : ::Iterator(DiscoveryStatus)
      list_discovery_statuses_pages(input).flat_map do |page|
        page.items || ::Array(DiscoveryStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_discovery_statuses_each_item, ListDiscoveryStatusesRequest, ::Iterator(DiscoveryStatus))

    def list_managed_apis_pages(input : ListManagedApisRequest) : ::Iterator(ListManagedApisResponse)
      Paginators::ListManagedApis.new(self, input)
    end

    define_kwargs_overload(:list_managed_apis_pages, ListManagedApisRequest, ::Iterator(ListManagedApisResponse))

    def list_managed_apis_each_item(input : ListManagedApisRequest) : ::Iterator(ManagedApiSummary)
      list_managed_apis_pages(input).flat_map do |page|
        page.items || ::Array(ManagedApiSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_apis_each_item, ListManagedApisRequest, ::Iterator(ManagedApiSummary))

    def list_managed_api_events_pages(input : ListManagedApiEventsRequest) : ::Iterator(ListManagedApiEventsResponse)
      Paginators::ListManagedApiEvents.new(self, input)
    end

    define_kwargs_overload(:list_managed_api_events_pages, ListManagedApiEventsRequest, ::Iterator(ListManagedApiEventsResponse))

    def list_managed_api_events_each_item(input : ListManagedApiEventsRequest) : ::Iterator(ManagedApiEventSummary)
      list_managed_api_events_pages(input).flat_map do |page|
        page.items || ::Array(ManagedApiEventSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_api_events_each_item, ListManagedApiEventsRequest, ::Iterator(ManagedApiEventSummary))

    def list_portals_pages(input : ListPortalsRequest) : ::Iterator(ListPortalsResponse)
      Paginators::ListPortals.new(self, input)
    end

    define_kwargs_overload(:list_portals_pages, ListPortalsRequest, ::Iterator(ListPortalsResponse))

    def list_portals_each_item(input : ListPortalsRequest) : ::Iterator(PortalSummary)
      list_portals_pages(input).flat_map do |page|
        page.items || ::Array(PortalSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_portals_each_item, ListPortalsRequest, ::Iterator(PortalSummary))

    def list_products_pages(input : ListProductsRequest) : ::Iterator(ListProductsResponse)
      Paginators::ListProducts.new(self, input)
    end

    define_kwargs_overload(:list_products_pages, ListProductsRequest, ::Iterator(ListProductsResponse))

    def list_products_each_item(input : ListProductsRequest) : ::Iterator(ProductSummary)
      list_products_pages(input).flat_map do |page|
        page.items || ::Array(ProductSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_products_each_item, ListProductsRequest, ::Iterator(ProductSummary))

    def list_product_api_pages_pages(input : ListProductApiPagesRequest) : ::Iterator(ListProductApiPagesResponse)
      Paginators::ListProductApiPages.new(self, input)
    end

    define_kwargs_overload(:list_product_api_pages_pages, ListProductApiPagesRequest, ::Iterator(ListProductApiPagesResponse))

    def list_product_api_pages_each_item(input : ListProductApiPagesRequest) : ::Iterator(ProductApiPageSummaryNoBody)
      list_product_api_pages_pages(input).flat_map do |page|
        page.items || ::Array(ProductApiPageSummaryNoBody?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_product_api_pages_each_item, ListProductApiPagesRequest, ::Iterator(ProductApiPageSummaryNoBody))

    def list_product_pages_pages(input : ListProductPagesRequest) : ::Iterator(ListProductPagesResponse)
      Paginators::ListProductPages.new(self, input)
    end

    define_kwargs_overload(:list_product_pages_pages, ListProductPagesRequest, ::Iterator(ListProductPagesResponse))

    def list_product_pages_each_item(input : ListProductPagesRequest) : ::Iterator(ProductPageSummaryNoBody)
      list_product_pages_pages(input).flat_map do |page|
        page.items || ::Array(ProductPageSummaryNoBody?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_product_pages_each_item, ListProductPagesRequest, ::Iterator(ProductPageSummaryNoBody))
    OPERATIONS = {
      {name: :get_api_inventory_item, input: GetApiInventoryItemRequest, output: GetApiInventoryItemResponse, kind: :request},
      {name: :list_api_inventory_items, input: ListApiInventoryItemsRequest, output: ListApiInventoryItemsResponse, kind: :request},
      {name: :list_discovery_statuses, input: ListDiscoveryStatusesRequest, output: ListDiscoveryStatusesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :start_discovery, input: StartDiscoveryRequest, output: Nil, kind: :request},
      {name: :stop_discovery, input: StopDiscoveryRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :get_discovery_configuration, input: GetDiscoveryConfigurationRequest, output: GetDiscoveryConfigurationResponse, kind: :request},
      {name: :delete_discovery_configuration, input: DeleteDiscoveryConfigurationRequest, output: Nil, kind: :request},
      {name: :put_discovery_configuration, input: PutDiscoveryConfigurationRequest, output: PutDiscoveryConfigurationResponse, kind: :request},
      {name: :create_managed_api, input: CreateManagedApiRequest, output: CreateManagedApiResponse, kind: :request},
      {name: :get_managed_api, input: GetManagedApiRequest, output: GetManagedApiResponse, kind: :request},
      {name: :delete_managed_api, input: DeleteManagedApiRequest, output: DeleteManagedApiResponse, kind: :request},
      {name: :list_managed_apis, input: ListManagedApisRequest, output: ListManagedApisResponse, kind: :request},
      {name: :list_managed_api_events, input: ListManagedApiEventsRequest, output: ListManagedApiEventsResponse, kind: :request},
      {name: :get_organization_discovery_configuration, input: GetOrganizationDiscoveryConfigurationRequest, output: GetOrganizationDiscoveryConfigurationResponse, kind: :request},
      {name: :delete_organization_discovery_configuration, input: DeleteOrganizationDiscoveryConfigurationRequest, output: Nil, kind: :request},
      {name: :put_organization_discovery_configuration, input: PutOrganizationDiscoveryConfigurationRequest, output: PutOrganizationDiscoveryConfigurationResponse, kind: :request},
      {name: :create_portal, input: CreatePortalRequest, output: CreatePortalResponse, kind: :request},
      {name: :get_portal, input: GetPortalRequest, output: GetPortalResponse, kind: :request},
      {name: :update_portal, input: UpdatePortalRequest, output: UpdatePortalResponse, kind: :request},
      {name: :delete_portal, input: DeletePortalRequest, output: Nil, kind: :request},
      {name: :list_portals, input: ListPortalsRequest, output: ListPortalsResponse, kind: :request},
      {name: :create_portal_preview, input: CreatePortalPreviewRequest, output: Nil, kind: :request},
      {name: :update_portal_publish_status, input: UpdatePortalPublishStatusRequest, output: Nil, kind: :request},
      {name: :create_product, input: CreateProductRequest, output: CreateProductResponse, kind: :request},
      {name: :get_product, input: GetProductRequest, output: GetProductResponse, kind: :request},
      {name: :update_product, input: UpdateProductRequest, output: UpdateProductResponse, kind: :request},
      {name: :delete_product, input: DeleteProductRequest, output: Nil, kind: :request},
      {name: :list_products, input: ListProductsRequest, output: ListProductsResponse, kind: :request},
      {name: :associate_managed_apis, input: AssociateManagedApisRequest, output: AssociateManagedApisResponse, kind: :request},
      {name: :disassociate_managed_apis, input: DisassociateManagedApisRequest, output: DisassociateManagedApisResponse, kind: :request},
      {name: :create_product_api_page, input: CreateProductApiPageRequest, output: CreateProductApiPageResponse, kind: :request},
      {name: :get_product_api_page, input: GetProductApiPageRequest, output: GetProductApiPageResponse, kind: :request},
      {name: :update_product_api_page, input: UpdateProductApiPageRequest, output: UpdateProductApiPageResponse, kind: :request},
      {name: :delete_product_api_page, input: DeleteProductApiPageRequest, output: Nil, kind: :request},
      {name: :list_product_api_pages, input: ListProductApiPagesRequest, output: ListProductApiPagesResponse, kind: :request},
      {name: :create_product_page, input: CreateProductPageRequest, output: CreateProductPageResponse, kind: :request},
      {name: :get_product_page, input: GetProductPageRequest, output: GetProductPageResponse, kind: :request},
      {name: :update_product_page, input: UpdateProductPageRequest, output: UpdateProductPageResponse, kind: :request},
      {name: :delete_product_page, input: DeleteProductPageRequest, output: Nil, kind: :request},
      {name: :list_product_pages, input: ListProductPagesRequest, output: ListProductPagesResponse, kind: :request},
      {name: :get_product_sharing_policy, input: GetProductSharingPolicyRequest, output: GetProductSharingPolicyResponse, kind: :request},
      {name: :delete_product_sharing_policy, input: DeleteProductSharingPolicyRequest, output: Nil, kind: :request},
      {name: :put_product_sharing_policy, input: PutProductSharingPolicyRequest, output: Nil, kind: :request},
    }
  end
end
