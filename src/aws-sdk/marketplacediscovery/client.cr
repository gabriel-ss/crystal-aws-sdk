require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MarketplaceDiscovery
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("discovery-marketplace", config, signing_name: "aws-marketplace", sdk_id: "Marketplace Discovery")
    end

    # Retrieves multiple offers in one call. The operation returns partial
    # results: the offers that were found are in `offers`, and failures for
    # individual offer IDs are in `errors`. An empty `errors` list means
    # that every requested offer was returned.
    rest_operation batch_get_offer, "BatchGetOffer", ::AWS::MarketplaceDiscovery::BatchGetOfferRequest, ::AWS::MarketplaceDiscovery::BatchGetOfferResponse, "POST", "/2026-02-05/batchGetOffer",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves multiple products in one call. The operation returns partial
    # results: the products that were found are in `products`, and failures
    # for individual product IDs are in `errors`. An empty `errors` list
    # means that every requested product was returned.
    rest_operation batch_get_product, "BatchGetProduct", ::AWS::MarketplaceDiscovery::BatchGetProductRequest, ::AWS::MarketplaceDiscovery::BatchGetProductResponse, "POST", "/2026-02-05/batchGetProduct",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Provides details about a listing, such as descriptions, badges,
    # categories, pricing model summaries, reviews, and associated products
    # and offers.
    rest_operation get_listing, "GetListing", ::AWS::MarketplaceDiscovery::GetListingRequest, ::AWS::MarketplaceDiscovery::GetListingResponse, "POST", "/2026-02-05/getListing",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Provides details about an offer, such as the pricing model, seller of
    # record, availability dates, badges, and associated products.
    rest_operation get_offer, "GetOffer", ::AWS::MarketplaceDiscovery::GetOfferRequest, ::AWS::MarketplaceDiscovery::GetOfferResponse, "POST", "/2026-02-05/getOffer",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Provides details about an offer set, which is a bundle of offers
    # across multiple products. Includes the seller, availability dates,
    # buyer notes, and associated product-offer pairs.
    rest_operation get_offer_set, "GetOfferSet", ::AWS::MarketplaceDiscovery::GetOfferSetRequest, ::AWS::MarketplaceDiscovery::GetOfferSetResponse, "POST", "/2026-02-05/getOfferSet",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves the terms attached to an offer, such as pricing terms
    # (usage-based, contract, Bring Your Own License (BYOL), free trial),
    # legal terms, payment schedules, validity terms, support terms, and
    # renewal terms. The operation returns results in pages. Use `nextToken`
    # to retrieve the next page.
    rest_operation get_offer_terms, "GetOfferTerms", ::AWS::MarketplaceDiscovery::GetOfferTermsRequest, ::AWS::MarketplaceDiscovery::GetOfferTermsResponse, "POST", "/2026-02-05/getOfferTerms",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Provides details about a principal offer, such as the seller of
    # record, availability dates, and badges.
    rest_operation get_principal_offer, "GetPrincipalOffer", ::AWS::MarketplaceDiscovery::GetPrincipalOfferRequest, ::AWS::MarketplaceDiscovery::GetPrincipalOfferResponse, "POST", "/2026-02-05/getPrincipalOffer",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves the terms attached to a principal offer, such as discount
    # pricing terms, validity terms, and legal terms. The operation returns
    # results in pages. Use `nextToken` to retrieve the next page.
    rest_operation get_principal_offer_terms, "GetPrincipalOfferTerms", ::AWS::MarketplaceDiscovery::GetPrincipalOfferTermsRequest, ::AWS::MarketplaceDiscovery::GetPrincipalOfferTermsResponse, "POST", "/2026-02-05/getPrincipalOfferTerms",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Provides details about a product, such as descriptions, highlights,
    # categories, fulfillment option summaries, promotional media, and
    # seller engagement options.
    rest_operation get_product, "GetProduct", ::AWS::MarketplaceDiscovery::GetProductRequest, ::AWS::MarketplaceDiscovery::GetProductResponse, "POST", "/2026-02-05/getProduct",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves the fulfillment options available for a product, including
    # deployment details such as version information, operating systems,
    # usage instructions, and release notes. The operation returns results
    # in pages. Use `nextToken` to retrieve the next page.
    rest_operation list_fulfillment_options, "ListFulfillmentOptions", ::AWS::MarketplaceDiscovery::ListFulfillmentOptionsRequest, ::AWS::MarketplaceDiscovery::ListFulfillmentOptionsResponse, "POST", "/2026-02-05/listFulfillmentOptions",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves the requested attributes for a listing, including case
    # studies and trust center information. The operation returns results in
    # pages. Use `nextToken` to retrieve the next page.
    #
    # **Important:**
    #
    # **Do not depend on the order of attribute types in the response.** The
    # order does not follow the order of the values in `attributeTypes`. The
    # service does not guarantee any order between attribute types, and the
    # order can change without notice. You should identify each entry by the
    # attribute type it contains instead of relying on its position in the
    # list.
    rest_operation list_listing_attributes, "ListListingAttributes", ::AWS::MarketplaceDiscovery::ListListingAttributesRequest, ::AWS::MarketplaceDiscovery::ListListingAttributesResponse, "POST", "/2026-02-05/listListingAttributes",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves the purchase options (offers, offer sets, and principal
    # offers) available to you. You can filter results by product, seller,
    # purchase option type, visibility scope, and availability status. The
    # operation returns results in pages. Use `nextToken` to retrieve the
    # next page.
    #
    # **Note:**
    #
    # You must include at least one of the following filters in the request:
    # a `PRODUCT_ID` filter to specify the product for which to retrieve
    # purchase options, or a `VISIBILITY_SCOPE` filter to retrieve purchase
    # options by visibility.
    rest_operation list_purchase_options, "ListPurchaseOptions", ::AWS::MarketplaceDiscovery::ListPurchaseOptionsRequest, ::AWS::MarketplaceDiscovery::ListPurchaseOptionsResponse, "POST", "/2026-02-05/listPurchaseOptions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves the available facet values for filtering listings, such as
    # categories, pricing models, fulfillment option types, publishers, and
    # customer ratings. Each facet value includes a count of matching
    # listings.
    rest_operation search_facets, "SearchFacets", ::AWS::MarketplaceDiscovery::SearchFacetsRequest, ::AWS::MarketplaceDiscovery::SearchFacetsResponse, "POST", "/2026-02-05/searchFacets",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Searches for listings that match your search criteria and filters. You
    # can search by keyword, filter by category, pricing model, fulfillment
    # type, and other attributes, and sort results by relevance or customer
    # rating. The operation returns results in pages. Use `nextToken` to
    # retrieve the next page.
    rest_operation search_listings, "SearchListings", ::AWS::MarketplaceDiscovery::SearchListingsRequest, ::AWS::MarketplaceDiscovery::SearchListingsResponse, "POST", "/2026-02-05/searchListings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    def get_offer_terms_pages(input : GetOfferTermsRequest) : ::Iterator(GetOfferTermsResponse)
      Paginators::GetOfferTerms.new(self, input)
    end

    define_kwargs_overload(:get_offer_terms_pages, GetOfferTermsRequest, ::Iterator(GetOfferTermsResponse))

    def get_offer_terms_each_item(input : GetOfferTermsRequest) : ::Iterator(OfferTerm::Type)
      get_offer_terms_pages(input).flat_map do |page|
        page.offer_terms || ::Array(OfferTerm::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_offer_terms_each_item, GetOfferTermsRequest, ::Iterator(OfferTerm::Type))

    def get_principal_offer_terms_pages(input : GetPrincipalOfferTermsRequest) : ::Iterator(GetPrincipalOfferTermsResponse)
      Paginators::GetPrincipalOfferTerms.new(self, input)
    end

    define_kwargs_overload(:get_principal_offer_terms_pages, GetPrincipalOfferTermsRequest, ::Iterator(GetPrincipalOfferTermsResponse))

    def get_principal_offer_terms_each_item(input : GetPrincipalOfferTermsRequest) : ::Iterator(PrincipalOfferTerm::Type)
      get_principal_offer_terms_pages(input).flat_map do |page|
        page.terms || ::Array(PrincipalOfferTerm::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_principal_offer_terms_each_item, GetPrincipalOfferTermsRequest, ::Iterator(PrincipalOfferTerm::Type))

    def list_fulfillment_options_pages(input : ListFulfillmentOptionsRequest) : ::Iterator(ListFulfillmentOptionsResponse)
      Paginators::ListFulfillmentOptions.new(self, input)
    end

    define_kwargs_overload(:list_fulfillment_options_pages, ListFulfillmentOptionsRequest, ::Iterator(ListFulfillmentOptionsResponse))

    def list_fulfillment_options_each_item(input : ListFulfillmentOptionsRequest) : ::Iterator(FulfillmentOption::Type)
      list_fulfillment_options_pages(input).flat_map do |page|
        page.fulfillment_options || ::Array(FulfillmentOption::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_fulfillment_options_each_item, ListFulfillmentOptionsRequest, ::Iterator(FulfillmentOption::Type))

    def list_listing_attributes_pages(input : ListListingAttributesRequest) : ::Iterator(ListListingAttributesResponse)
      Paginators::ListListingAttributes.new(self, input)
    end

    define_kwargs_overload(:list_listing_attributes_pages, ListListingAttributesRequest, ::Iterator(ListListingAttributesResponse))

    def list_listing_attributes_each_item(input : ListListingAttributesRequest) : ::Iterator(ListingAttributeResults::Type)
      list_listing_attributes_pages(input).flat_map do |page|
        page.listing_attributes || ::Array(ListingAttributeResults::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_listing_attributes_each_item, ListListingAttributesRequest, ::Iterator(ListingAttributeResults::Type))

    def list_purchase_options_pages(input : ListPurchaseOptionsRequest) : ::Iterator(ListPurchaseOptionsResponse)
      Paginators::ListPurchaseOptions.new(self, input)
    end

    define_kwargs_overload(:list_purchase_options_pages, ListPurchaseOptionsRequest, ::Iterator(ListPurchaseOptionsResponse))

    def list_purchase_options_each_item(input : ListPurchaseOptionsRequest) : ::Iterator(PurchaseOptionSummary)
      list_purchase_options_pages(input).flat_map do |page|
        page.purchase_options || ::Array(PurchaseOptionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_purchase_options_each_item, ListPurchaseOptionsRequest, ::Iterator(PurchaseOptionSummary))

    def search_facets_pages(input : SearchFacetsRequest) : ::Iterator(SearchFacetsResponse)
      Paginators::SearchFacets.new(self, input)
    end

    define_kwargs_overload(:search_facets_pages, SearchFacetsRequest, ::Iterator(SearchFacetsResponse))

    def search_listings_pages(input : SearchListingsRequest) : ::Iterator(SearchListingsResponse)
      Paginators::SearchListings.new(self, input)
    end

    define_kwargs_overload(:search_listings_pages, SearchListingsRequest, ::Iterator(SearchListingsResponse))

    def search_listings_each_item(input : SearchListingsRequest) : ::Iterator(ListingSummary)
      search_listings_pages(input).flat_map do |page|
        page.listing_summaries || ::Array(ListingSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_listings_each_item, SearchListingsRequest, ::Iterator(ListingSummary))
    OPERATIONS = {
      {name: :batch_get_offer, input: BatchGetOfferRequest, output: BatchGetOfferResponse, kind: :request},
      {name: :batch_get_product, input: BatchGetProductRequest, output: BatchGetProductResponse, kind: :request},
      {name: :get_listing, input: GetListingRequest, output: GetListingResponse, kind: :request},
      {name: :get_offer, input: GetOfferRequest, output: GetOfferResponse, kind: :request},
      {name: :get_offer_set, input: GetOfferSetRequest, output: GetOfferSetResponse, kind: :request},
      {name: :get_offer_terms, input: GetOfferTermsRequest, output: GetOfferTermsResponse, kind: :request},
      {name: :get_principal_offer, input: GetPrincipalOfferRequest, output: GetPrincipalOfferResponse, kind: :request},
      {name: :get_principal_offer_terms, input: GetPrincipalOfferTermsRequest, output: GetPrincipalOfferTermsResponse, kind: :request},
      {name: :get_product, input: GetProductRequest, output: GetProductResponse, kind: :request},
      {name: :list_fulfillment_options, input: ListFulfillmentOptionsRequest, output: ListFulfillmentOptionsResponse, kind: :request},
      {name: :list_listing_attributes, input: ListListingAttributesRequest, output: ListListingAttributesResponse, kind: :request},
      {name: :list_purchase_options, input: ListPurchaseOptionsRequest, output: ListPurchaseOptionsResponse, kind: :request},
      {name: :search_facets, input: SearchFacetsRequest, output: SearchFacetsResponse, kind: :request},
      {name: :search_listings, input: SearchListingsRequest, output: SearchListingsResponse, kind: :request},
    }
  end
end
