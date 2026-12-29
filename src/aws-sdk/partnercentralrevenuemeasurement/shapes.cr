require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PartnerCentralRevenueMeasurement
  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A human-readable message describing the access denial reason.
    member message : ::String, "Message"

    # **Required.**
    # The reason for the access denial.
    member reason : (AWS::PartnerCentralRevenueMeasurement::AccessDeniedExceptionReason | ::String), "Reason", converter: AWS::PartnerCentralRevenueMeasurement::Converters::AccessDeniedExceptionReason

    define_shape_methods
  end

  # The request was denied due to insufficient permissions.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::AccessDeniedExceptionReason, AccessDeniedExceptionReason,
    {AccessDenied, "ACCESS_DENIED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::AllocationStatus, AllocationStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::AttributionSortBy, AttributionSortBy,
    {LastModifiedDate, "LastModifiedDate", ""},
  )

  # Summary representation of a revenue attribution returned in list
  # operations.
  class AttributionSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The tenancy model for this revenue attribution.
    member tenancy_model : (AWS::PartnerCentralRevenueMeasurement::TenancyModel | ::String), "TenancyModel", converter: AWS::PartnerCentralRevenueMeasurement::Converters::TenancyModel, required: true

    # The Amazon Resource Name (ARN) of the revenue attribution.
    member arn : ::String, "Arn"

    # The unique identifier of the revenue attribution.
    member id : ::String, "Id"

    # The catalog that the revenue attribution belongs to.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName

    # The display name of the revenue attribution.
    member name : ::String, "Name"

    # The AWS Marketplace product attributes associated with this
    # attribution, if set.
    member marketplace_product : AWS::PartnerCentralRevenueMeasurement::MarketplaceProductSummary, "MarketplaceProduct"

    # The date when the revenue attribution was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the revenue attribution was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The latest revision of the revenue attribution resource.
    member latest_revision : ::String, "LatestRevision"

    # The date from which this revenue attribution is effective, derived
    # from the earliest allocation start date (YYYY-MM-DD).
    member effective_from : ::String, "EffectiveFrom"

    # The date until which this revenue attribution is effective, derived
    # from the latest allocation end date (YYYY-MM-DD).
    member effective_until : ::String, "EffectiveUntil"

    # The total number of allocations under this revenue attribution whose
    # Status is ACTIVE.
    member total_active_revenue_attribution_allocation_count : ::Int32, "TotalActiveRevenueAttributionAllocationCount"

    # The total number of allocations under this revenue attribution,
    # counting both ACTIVE and INACTIVE.
    member total_revenue_attribution_allocation_count : ::Int32, "TotalRevenueAttributionAllocationCount"

    # Program-defined key-value attributes for the revenue attribution.
    member context : ::Hash(::String, ::String), "Context"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::CatalogName, CatalogName,
    {Aws, "AWS", ""},
    {Sandbox, "Sandbox", ""},
  )

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A human-readable message describing the conflict that occurred.
    member message : ::String, "Message"

    # **Required.**
    # The reason for the conflict.
    member reason : (AWS::PartnerCentralRevenueMeasurement::ConflictExceptionReason | ::String), "Reason", converter: AWS::PartnerCentralRevenueMeasurement::Converters::ConflictExceptionReason

    define_shape_methods
  end

  # The request could not be completed due to a conflict with the current
  # state of the resource.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::ConflictExceptionReason, ConflictExceptionReason,
    {ConflictClientToken, "CONFLICT_CLIENT_TOKEN", ""},
    {ConcurrentModification, "CONCURRENT_MODIFICATION", ""},
    {ResourceAlreadyExists, "RESOURCE_ALREADY_EXISTS", ""},
    {RevisionMismatch, "REVISION_MISMATCH", ""},
  )

  # Filters revenue attributions by a context key and, optionally, a set of
  # values.
  class ContextFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The context key to filter on.
    member key : ::String, "Key", required: true

    # Matches when the stored value equals any of these values. When
    # omitted, matches when the key is present.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  class CreateMarketplaceRevenueShareAllocationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog in which to create the allocation.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # **Required.**
    # The parent marketplace revenue share, by ID (mrs-...) or ARN.
    member marketplace_revenue_share_identifier : ::String, "MarketplaceRevenueShareIdentifier", required: true

    # A unique token to ensure idempotency of the create request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The revision of the parent marketplace revenue share that the caller
    # last read, for optimistic concurrency control. A stale value returns
    # ConflictException with Reason REVISION_MISMATCH.
    member marketplace_revenue_share_revision : ::String, "MarketplaceRevenueShareRevision", required: true

    # **Required.**
    # The effective start date for the allocation. Must be the first day of
    # a month.
    member effective_from : ::String, "EffectiveFrom", required: true

    # **Required.**
    # The effective end date for the allocation. Must be the last day of a
    # month (YYYY-MM-DD).
    member effective_until : ::String, "EffectiveUntil", required: true

    # **Required.**
    # The revenue share percentage for this allocation.
    member revenue_share_percent : ::String, "RevenueSharePercent", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateMarketplaceRevenueShareAllocationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the newly created allocation.
    member marketplace_revenue_share_allocation_id : ::String, "MarketplaceRevenueShareAllocationId", required: true

    # **Required.**
    # The effective start date of the allocation.
    member effective_from : ::String, "EffectiveFrom", required: true

    # **Required.**
    # The revenue share percentage.
    member revenue_share_percent : ::String, "RevenueSharePercent", required: true

    # **Required.**
    # The status of the allocation.
    member status : (AWS::PartnerCentralRevenueMeasurement::AllocationStatus | ::String), "Status", converter: AWS::PartnerCentralRevenueMeasurement::Converters::AllocationStatus, required: true

    # **Required.**
    # The parent marketplace revenue share, short ID form (mrs-...).
    member marketplace_revenue_share_identifier : ::String, "MarketplaceRevenueShareIdentifier", required: true

    # **Required.**
    # The effective end date of the allocation.
    member effective_until : ::String, "EffectiveUntil", required: true

    # **Required.**
    # The date when the allocation was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date when the allocation was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The revision of the parent marketplace revenue share at which the
    # allocation was created.
    member marketplace_revenue_share_revision : ::String, "MarketplaceRevenueShareRevision", required: true

    # **Required.**
    # The latest revision of the parent marketplace revenue share.
    member marketplace_revenue_share_latest_revision : ::String, "MarketplaceRevenueShareLatestRevision", required: true

    define_shape_methods
  end

  class CreateMarketplaceRevenueShareRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog in which to create the marketplace revenue share.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # A unique token to ensure idempotency of the create request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The products in the marketplace revenue share, each with its typed
    # account lists. 1 to 25 products.
    member products : ::Array(AWS::PartnerCentralRevenueMeasurement::MarketplaceRevenueShareProductEntry), "Products", required: true

    # Tags to associate with the marketplace revenue share upon creation.
    member tags : ::Array(AWS::PartnerCentralRevenueMeasurement::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", products="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateMarketplaceRevenueShareResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the newly created marketplace
    # revenue share.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the newly created marketplace revenue share,
    # short ID form (mrs-...).
    member id : ::String, "Id", required: true

    # **Required.**
    # The catalog that the marketplace revenue share belongs to.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # **Required.**
    # The products in the newly created marketplace revenue share, each with
    # per-type account counts.
    member products : ::Array(AWS::PartnerCentralRevenueMeasurement::MarketplaceRevenueShareProductSummary), "Products", required: true

    # **Required.**
    # The date when the marketplace revenue share was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date when the marketplace revenue share was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The revision of the newly created marketplace revenue share.
    member revision : ::String, "Revision", required: true

    define_shape_methods
  end

  class CreateRevenueAttributionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog in which to create the revenue attribution.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # A unique token to ensure idempotency of the create request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The name of the revenue attribution. Must be unique within the catalog
    # and the partner's account.
    member name : ::String, "Name", required: true

    # A description of the revenue attribution.
    member description : ::String, "Description"

    # **Required.**
    # The tenancy model for this revenue attribution.
    member tenancy_model : (AWS::PartnerCentralRevenueMeasurement::TenancyModel | ::String), "TenancyModel", converter: AWS::PartnerCentralRevenueMeasurement::Converters::TenancyModel, required: true

    # The unique product identifier in AWS Marketplace. Accepts a product
    # entity ID (e.g., prod-abc123def4567) or a product ARN.
    member product_identifier : ::String, "ProductIdentifier"

    # Tags to associate with the revenue attribution upon creation.
    member tags : ::Array(AWS::PartnerCentralRevenueMeasurement::Tag), "Tags"

    # Program-defined key-value attributes for the revenue attribution.
    member context : ::Hash(::String, ::String), "Context"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRevenueAttributionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the newly created revenue attribution.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the newly created revenue
    # attribution.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The tenancy model for this revenue attribution.
    member tenancy_model : (AWS::PartnerCentralRevenueMeasurement::TenancyModel | ::String), "TenancyModel", converter: AWS::PartnerCentralRevenueMeasurement::Converters::TenancyModel, required: true

    # The name of the revenue attribution.
    member name : ::String, "Name"

    # The description of the revenue attribution.
    member description : ::String, "Description"

    # The associated AWS Marketplace product listing, if set at creation.
    member marketplace_product : AWS::PartnerCentralRevenueMeasurement::MarketplaceProductSummary, "MarketplaceProduct"

    # The revision of the newly created attribution resource.
    member revision : ::String, "Revision"

    # Program-defined key-value attributes for the revenue attribution.
    member context : ::Hash(::String, ::String), "Context"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::EntityType, EntityType,
    {Offer, "OFFER", ""},
    {Opportunity, "OPPORTUNITY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::FieldValidationCode, FieldValidationCode,
    {RequiredFieldMissing, "REQUIRED_FIELD_MISSING", ""},
    {DuplicateValue, "DUPLICATE_VALUE", ""},
    {InvalidValue, "INVALID_VALUE", ""},
    {InvalidStringFormat, "INVALID_STRING_FORMAT", ""},
    {TooManyValues, "TOO_MANY_VALUES", ""},
    {ActionNotPermitted, "ACTION_NOT_PERMITTED", ""},
    {InvalidEnumValue, "INVALID_ENUM_VALUE", ""},
    {InvalidNumberFormat, "INVALID_NUMBER_FORMAT", ""},
    {InvalidStringLength, "INVALID_STRING_LENGTH", ""},
  )

  class GetMarketplaceRevenueShareAllocationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog that the allocation belongs to.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # **Required.**
    # The parent marketplace revenue share, by ID (mrs-...) or ARN.
    member marketplace_revenue_share_identifier : ::String, "MarketplaceRevenueShareIdentifier", required: true

    # **Required.**
    # The unique identifier of the allocation to retrieve.
    member marketplace_revenue_share_allocation_id : ::String, "MarketplaceRevenueShareAllocationId", required: true

    # The revision of the parent marketplace revenue share at which to
    # retrieve the allocation. Omit to return the latest.
    member marketplace_revenue_share_revision : ::String, "MarketplaceRevenueShareRevision"

    define_shape_methods
  end

  class GetMarketplaceRevenueShareAllocationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the allocation.
    member marketplace_revenue_share_allocation_id : ::String, "MarketplaceRevenueShareAllocationId", required: true

    # **Required.**
    # The effective start date of the allocation.
    member effective_from : ::String, "EffectiveFrom", required: true

    # **Required.**
    # The revenue share percentage.
    member revenue_share_percent : ::String, "RevenueSharePercent", required: true

    # **Required.**
    # The status of the allocation.
    member status : (AWS::PartnerCentralRevenueMeasurement::AllocationStatus | ::String), "Status", converter: AWS::PartnerCentralRevenueMeasurement::Converters::AllocationStatus, required: true

    # **Required.**
    # The parent marketplace revenue share, short ID form (mrs-...).
    member marketplace_revenue_share_identifier : ::String, "MarketplaceRevenueShareIdentifier", required: true

    # **Required.**
    # The effective end date of the allocation.
    member effective_until : ::String, "EffectiveUntil", required: true

    # **Required.**
    # The date when the allocation was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date when the allocation was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The revision of the parent marketplace revenue share at which the
    # allocation was read.
    member marketplace_revenue_share_revision : ::String, "MarketplaceRevenueShareRevision", required: true

    # **Required.**
    # The latest revision of the parent marketplace revenue share.
    member marketplace_revenue_share_latest_revision : ::String, "MarketplaceRevenueShareLatestRevision", required: true

    define_shape_methods
  end

  class GetMarketplaceRevenueShareRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog that the marketplace revenue share belongs to.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # **Required.**
    # The marketplace revenue share to retrieve, by ID (mrs-...) or ARN.
    member identifier : ::String, "Identifier", required: true

    # The revision of the marketplace revenue share to retrieve. Omit to
    # return the latest revision.
    member revision : ::String, "Revision"

    define_shape_methods
  end

  class GetMarketplaceRevenueShareResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the marketplace revenue share.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The catalog that the marketplace revenue share belongs to.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # **Required.**
    # The unique identifier of the marketplace revenue share, short ID form
    # (mrs-...).
    member id : ::String, "Id", required: true

    # **Required.**
    # The products in the marketplace revenue share, each with its typed
    # account lists and full account IDs. Empty when the share is closed.
    member products : ::Array(AWS::PartnerCentralRevenueMeasurement::MarketplaceRevenueShareProductDetail), "Products", required: true

    # **Required.**
    # The date when the marketplace revenue share was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date when the marketplace revenue share was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The revision of the retrieved marketplace revenue share.
    member revision : ::String, "Revision", required: true

    # **Required.**
    # The latest revision of the marketplace revenue share.
    member latest_revision : ::String, "LatestRevision", required: true

    # The date from which this share is effective, derived from the earliest
    # ACTIVE allocation start date (YYYY-MM-DD). Absent when no ACTIVE
    # allocation remains.
    member effective_from : ::String, "EffectiveFrom"

    # The date until which this share is effective, derived from the latest
    # ACTIVE allocation end date (YYYY-MM-DD). Absent when no ACTIVE
    # allocation remains.
    member effective_until : ::String, "EffectiveUntil"

    # **Required.**
    # The number of active allocations under this marketplace revenue share.
    member total_active_marketplace_revenue_share_allocation_count : ::Int32, "TotalActiveMarketplaceRevenueShareAllocationCount", required: true

    # **Required.**
    # The total number of allocations under this marketplace revenue share.
    member total_marketplace_revenue_share_allocation_count : ::Int32, "TotalMarketplaceRevenueShareAllocationCount", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", products="
      io << "[REDACTED]"
      io << ", created_date="
      @created_date.inspect(io)
      io << ", last_modified_date="
      @last_modified_date.inspect(io)
      io << ", revision="
      @revision.inspect(io)
      io << ", latest_revision="
      @latest_revision.inspect(io)
      io << ", effective_from="
      @effective_from.inspect(io)
      io << ", effective_until="
      @effective_until.inspect(io)
      io << ", total_active_marketplace_revenue_share_allocation_count="
      @total_active_marketplace_revenue_share_allocation_count.inspect(io)
      io << ", total_marketplace_revenue_share_allocation_count="
      @total_marketplace_revenue_share_allocation_count.inspect(io)
      io << ">"
    end
  end

  class GetRevenueAttributionAllocationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog that contains the resource.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # **Required.**
    # The revenue attribution identifier.
    member revenue_attribution_identifier : ::String, "RevenueAttributionIdentifier", required: true

    # **Required.**
    # The allocation identifier.
    member revenue_attribution_allocation_id : ::String, "RevenueAttributionAllocationId", required: true

    # Point-in-time revision number to query.
    member revenue_attribution_revision : ::String, "RevenueAttributionRevision"

    define_shape_methods
  end

  class GetRevenueAttributionAllocationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Unique allocation identifier.
    member revenue_attribution_allocation_id : ::String, "RevenueAttributionAllocationId", required: true

    # **Required.**
    # The revenue attribution identifier.
    member revenue_attribution_identifier : ::String, "RevenueAttributionIdentifier", required: true

    # **Required.**
    # The type of the associated deal entity.
    member entity_type : (AWS::PartnerCentralRevenueMeasurement::EntityType | ::String), "EntityType", converter: AWS::PartnerCentralRevenueMeasurement::Converters::EntityType, required: true

    # **Required.**
    # The unique identifier of the associated deal entity.
    member entity_identifier : ::String, "EntityIdentifier", required: true

    # **Required.**
    # The customer AWS account ID for this associated deal entity.
    member customer_aws_account_id : ::String, "CustomerAwsAccountId", required: true

    # **Required.**
    # Revenue share percentage.
    member revenue_share_percent : ::String, "RevenueSharePercent", required: true

    # **Required.**
    # First day of the effective month.
    member effective_from : ::String, "EffectiveFrom", required: true

    # **Required.**
    # Last day of the effective month.
    member effective_until : ::String, "EffectiveUntil", required: true

    # **Required.**
    # Current allocation status.
    member status : (AWS::PartnerCentralRevenueMeasurement::AllocationStatus | ::String), "Status", converter: AWS::PartnerCentralRevenueMeasurement::Converters::AllocationStatus, required: true

    # **Required.**
    # When the allocation was first created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When the allocation was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The revision of this allocation version.
    member revenue_attribution_revision : ::String, "RevenueAttributionRevision", required: true

    # **Required.**
    # The latest committed revision.
    member revenue_attribution_latest_revision : ::String, "RevenueAttributionLatestRevision", required: true

    # The display name of the associated deal entity.
    member entity_name : ::String, "EntityName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " revenue_attribution_allocation_id="
      @revenue_attribution_allocation_id.inspect(io)
      io << ", revenue_attribution_identifier="
      @revenue_attribution_identifier.inspect(io)
      io << ", entity_type="
      @entity_type.inspect(io)
      io << ", entity_identifier="
      @entity_identifier.inspect(io)
      io << ", customer_aws_account_id="
      io << "[REDACTED]"
      io << ", revenue_share_percent="
      @revenue_share_percent.inspect(io)
      io << ", effective_from="
      @effective_from.inspect(io)
      io << ", effective_until="
      @effective_until.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", last_modified_date="
      @last_modified_date.inspect(io)
      io << ", revenue_attribution_revision="
      @revenue_attribution_revision.inspect(io)
      io << ", revenue_attribution_latest_revision="
      @revenue_attribution_latest_revision.inspect(io)
      io << ", entity_name="
      @entity_name.inspect(io)
      io << ">"
    end
  end

  class GetRevenueAttributionAllocationsTaskRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog that contains the resource.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # **Required.**
    # The revenue attribution identifier.
    member revenue_attribution_identifier : ::String, "RevenueAttributionIdentifier", required: true

    define_shape_methods
  end

  class GetRevenueAttributionAllocationsTaskResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier for the asynchronous task.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # Current task status.
    member status : (AWS::PartnerCentralRevenueMeasurement::RevenueAttributionAllocationTaskStatus | ::String), "Status", converter: AWS::PartnerCentralRevenueMeasurement::Converters::RevenueAttributionAllocationTaskStatus, required: true

    # **Required.**
    # The catalog used for this task.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # **Required.**
    # ARN of the revenue attribution resource.
    member revenue_attribution_arn : ::String, "RevenueAttributionArn", required: true

    # **Required.**
    # When processing started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Total revenue attribution allocation records in the batch.
    member total_revenue_attribution_allocation_records : ::Int32, "TotalRevenueAttributionAllocationRecords", required: true

    # When processing ended. Only present when COMPLETE or FAILED.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::EpochSecondsConverter

    # Human-readable description, if provided at creation.
    member description : ::String, "Description"

    # The revision number assigned to this batch. Only present when
    # COMPLETE.
    member revenue_attribution_latest_revision : ::String, "RevenueAttributionLatestRevision"

    # All errors discovered during async processing. Only present when
    # FAILED.
    member error_detail_list : ::Array(AWS::PartnerCentralRevenueMeasurement::RevenueAttributionAllocationErrorDetail), "ErrorDetailList"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_id="
      @task_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", revenue_attribution_arn="
      @revenue_attribution_arn.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", total_revenue_attribution_allocation_records="
      @total_revenue_attribution_allocation_records.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", revenue_attribution_latest_revision="
      @revenue_attribution_latest_revision.inspect(io)
      io << ", error_detail_list="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetRevenueAttributionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog that the revenue attribution belongs to.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # **Required.**
    # The unique identifier of the revenue attribution to retrieve. Accepts
    # a direct ID or ARN.
    member identifier : ::String, "Identifier", required: true

    # The revision of the attribution to retrieve. Omit to return the latest
    # revision.
    member revision : ::String, "Revision"

    define_shape_methods
  end

  class GetRevenueAttributionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the revenue attribution.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the revenue attribution.
    member id : ::String, "Id", required: true

    # **Required.**
    # The catalog that the revenue attribution belongs to.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # **Required.**
    # The tenancy model for this revenue attribution.
    member tenancy_model : (AWS::PartnerCentralRevenueMeasurement::TenancyModel | ::String), "TenancyModel", converter: AWS::PartnerCentralRevenueMeasurement::Converters::TenancyModel, required: true

    # The display name of the revenue attribution.
    member name : ::String, "Name"

    # A description of the revenue attribution.
    member description : ::String, "Description"

    # The associated AWS Marketplace product listing, if set.
    member marketplace_product : AWS::PartnerCentralRevenueMeasurement::MarketplaceProductSummary, "MarketplaceProduct"

    # The date when the revenue attribution was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the revenue attribution was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The revision of the retrieved attribution.
    member revision : ::String, "Revision"

    # The latest revision of the attribution.
    member latest_revision : ::String, "LatestRevision"

    # The date from which this revenue attribution is effective, derived
    # from the earliest allocation start date (YYYY-MM-DD).
    member effective_from : ::String, "EffectiveFrom"

    # The date until which this revenue attribution is effective, derived
    # from the latest allocation end date (YYYY-MM-DD).
    member effective_until : ::String, "EffectiveUntil"

    # The total number of allocations under this revenue attribution whose
    # Status is ACTIVE.
    member total_active_revenue_attribution_allocation_count : ::Int32, "TotalActiveRevenueAttributionAllocationCount"

    # The total number of allocations under this revenue attribution,
    # counting both ACTIVE and INACTIVE.
    member total_revenue_attribution_allocation_count : ::Int32, "TotalRevenueAttributionAllocationCount"

    # Program-defined key-value attributes for the revenue attribution.
    member context : ::Hash(::String, ::String), "Context"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A human-readable message describing the internal server error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal server error occurred. Retry your request.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  class ListMarketplaceRevenueShareAllocationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog containing the allocations.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # **Required.**
    # The parent marketplace revenue share, by ID (mrs-...) or ARN.
    member marketplace_revenue_share_identifier : ::String, "MarketplaceRevenueShareIdentifier", required: true

    # Filter by allocation status.
    member status_filter : (AWS::PartnerCentralRevenueMeasurement::AllocationStatus | ::String), "StatusFilter", converter: AWS::PartnerCentralRevenueMeasurement::Converters::AllocationStatus

    # Inclusive lower bound for EffectiveFrom date filter.
    member after_effective_from : ::String, "AfterEffectiveFrom"

    # Exclusive upper bound for EffectiveFrom date filter (half-open range).
    member before_effective_from : ::String, "BeforeEffectiveFrom"

    # Inclusive lower bound for EffectiveUntil date filter.
    member after_effective_until : ::String, "AfterEffectiveUntil"

    # Exclusive upper bound for EffectiveUntil date filter (half-open
    # range).
    member before_effective_until : ::String, "BeforeEffectiveUntil"

    # The field to sort marketplace revenue share allocations by.
    member sort_by : (AWS::PartnerCentralRevenueMeasurement::MarketplaceRevenueShareAllocationSortField | ::String), "SortBy", converter: AWS::PartnerCentralRevenueMeasurement::Converters::MarketplaceRevenueShareAllocationSortField

    # The direction to sort results. Defaults to ASCENDING.
    member sort_order : (AWS::PartnerCentralRevenueMeasurement::SortOrder | ::String), "SortOrder", converter: AWS::PartnerCentralRevenueMeasurement::Converters::SortOrder

    # Maximum number of results per page.
    member max_results : ::Int32, "MaxResults"

    # Pagination token from a previous response.
    member next_token : ::String, "NextToken"

    # Optional share revision for historical list. Returns allocations as
    # they existed at this revision.
    member marketplace_revenue_share_revision : ::String, "MarketplaceRevenueShareRevision"

    define_shape_methods
  end

  class ListMarketplaceRevenueShareAllocationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of allocation summaries for the current page.
    member marketplace_revenue_share_allocation_summaries : ::Array(AWS::PartnerCentralRevenueMeasurement::MarketplaceRevenueShareAllocationSummary), "MarketplaceRevenueShareAllocationSummaries", required: true

    # Pagination token for the next page. Absent if no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMarketplaceRevenueSharesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog to list marketplace revenue shares from.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # Filter results to only include these marketplace revenue shares, by ID
    # or ARN. 1 to 100 identifiers. When several filters are sent, a share
    # must match all of them.
    member identifiers : ::Array(::String), "Identifiers"

    # Filter results to the marketplace revenue shares that contain any of
    # these products. 1 to 10 product IDs or product ARNs. Shares the caller
    # does not own are never returned.
    member product_ids : ::Array(::String), "ProductIds"

    # Filter results to the marketplace revenue shares that contain a
    # product with any of these product codes. 1 to 10 product codes.
    member product_codes : ::Array(::String), "ProductCodes"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # Token for pagination. Use the value returned in the previous response
    # to retrieve the next page.
    member next_token : ::String, "NextToken"

    # The field to sort marketplace revenue shares by.
    member sort_by : (AWS::PartnerCentralRevenueMeasurement::MarketplaceRevenueShareSortBy | ::String), "SortBy", converter: AWS::PartnerCentralRevenueMeasurement::Converters::MarketplaceRevenueShareSortBy

    # The direction to sort results.
    member sort_order : (AWS::PartnerCentralRevenueMeasurement::SortOrder | ::String), "SortOrder", converter: AWS::PartnerCentralRevenueMeasurement::Converters::SortOrder

    # Filter results to marketplace revenue shares created at or after this
    # timestamp (inclusive).
    member created_after : ::Time, "CreatedAfter", converter: AWS::JSON::EpochSecondsConverter

    # Filter results to marketplace revenue shares created before this
    # timestamp (exclusive).
    member created_before : ::Time, "CreatedBefore", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class ListMarketplaceRevenueSharesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of marketplace revenue share summaries.
    member marketplace_revenue_share_summaries : ::Array(AWS::PartnerCentralRevenueMeasurement::MarketplaceRevenueShareSummary), "MarketplaceRevenueShareSummaries", required: true

    # Token for pagination. Present if there are more results available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRevenueAttributionAllocationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog that contains the resource.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # **Required.**
    # The revenue attribution identifier to query.
    member revenue_attribution_identifier : ::String, "RevenueAttributionIdentifier", required: true

    # Filter by deal entity types.
    member entity_type_filters : ::Array((AWS::PartnerCentralRevenueMeasurement::EntityType | ::String)), "EntityTypeFilters", converter: ::JSON::ArrayConverter(AWS::PartnerCentralRevenueMeasurement::Converters::EntityType)

    # Filter by deal entity identifiers.
    member entity_identifier_filters : ::Array(::String), "EntityIdentifierFilters"

    # Filter by customer AWS account IDs for associated deal entities.
    member customer_aws_account_id_filters : ::Array(::String), "CustomerAwsAccountIdFilters"

    # Filter by allocation status.
    member status_filter : (AWS::PartnerCentralRevenueMeasurement::AllocationStatus | ::String), "StatusFilter", converter: AWS::PartnerCentralRevenueMeasurement::Converters::AllocationStatus

    # Inclusive lower bound for EffectiveFrom date filter.
    member after_effective_from : ::String, "AfterEffectiveFrom"

    # Exclusive upper bound for EffectiveFrom date filter (half-open range).
    member before_effective_from : ::String, "BeforeEffectiveFrom"

    # Inclusive lower bound for EffectiveUntil date filter.
    member after_effective_until : ::String, "AfterEffectiveUntil"

    # Exclusive upper bound for EffectiveUntil date filter (half-open
    # range).
    member before_effective_until : ::String, "BeforeEffectiveUntil"

    # Field to sort by.
    member sort_by : (AWS::PartnerCentralRevenueMeasurement::RevenueAttributionAllocationSortField | ::String), "SortBy", converter: AWS::PartnerCentralRevenueMeasurement::Converters::RevenueAttributionAllocationSortField

    # Sort direction. Defaults to ASCENDING.
    member sort_order : (AWS::PartnerCentralRevenueMeasurement::SortOrder | ::String), "SortOrder", converter: AWS::PartnerCentralRevenueMeasurement::Converters::SortOrder

    # Point-in-time revision number to query.
    member revenue_attribution_revision : ::String, "RevenueAttributionRevision"

    # Maximum results per page.
    member max_results : ::Int32, "MaxResults"

    # Pagination token from previous response.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", revenue_attribution_identifier="
      @revenue_attribution_identifier.inspect(io)
      io << ", entity_type_filters="
      @entity_type_filters.inspect(io)
      io << ", entity_identifier_filters="
      @entity_identifier_filters.inspect(io)
      io << ", customer_aws_account_id_filters="
      io << "[REDACTED]"
      io << ", status_filter="
      @status_filter.inspect(io)
      io << ", after_effective_from="
      @after_effective_from.inspect(io)
      io << ", before_effective_from="
      @before_effective_from.inspect(io)
      io << ", after_effective_until="
      @after_effective_until.inspect(io)
      io << ", before_effective_until="
      @before_effective_until.inspect(io)
      io << ", sort_by="
      @sort_by.inspect(io)
      io << ", sort_order="
      @sort_order.inspect(io)
      io << ", revenue_attribution_revision="
      @revenue_attribution_revision.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListRevenueAttributionAllocationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Paginated list of allocations matching filters.
    member revenue_attribution_allocation_summaries : ::Array(AWS::PartnerCentralRevenueMeasurement::RevenueAttributionAllocationSummary), "RevenueAttributionAllocationSummaries", required: true

    # Token for next page. Absent if no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " revenue_attribution_allocation_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListRevenueAttributionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog to list revenue attributions from.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # Filter results to only include revenue attributions with the specified
    # identifiers.
    member identifiers : ::Array(::String), "Identifiers"

    # Filter results to only include revenue attributions created after this
    # timestamp.
    member created_after : ::Time, "CreatedAfter", converter: AWS::JSON::EpochSecondsConverter

    # Filter results to only include revenue attributions created before
    # this timestamp.
    member created_before : ::Time, "CreatedBefore", converter: AWS::JSON::EpochSecondsConverter

    # The field to sort revenue attributions by.
    member sort_by : (AWS::PartnerCentralRevenueMeasurement::AttributionSortBy | ::String), "SortBy", converter: AWS::PartnerCentralRevenueMeasurement::Converters::AttributionSortBy

    # The direction to sort results.
    member sort_order : (AWS::PartnerCentralRevenueMeasurement::SortOrder | ::String), "SortOrder", converter: AWS::PartnerCentralRevenueMeasurement::Converters::SortOrder

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # Token for pagination. Use the value returned in the previous response
    # to retrieve the next page.
    member next_token : ::String, "NextToken"

    # Filter results by context. Filters are combined with AND; values
    # within a filter are combined with OR.
    member context_filters : ::Array(AWS::PartnerCentralRevenueMeasurement::ContextFilter), "ContextFilters"

    define_shape_methods
  end

  class ListRevenueAttributionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of revenue attribution summaries.
    member revenue_attribution_summaries : ::Array(AWS::PartnerCentralRevenueMeasurement::AttributionSummary), "RevenueAttributionSummaries"

    # Token for pagination. Present if there are more results available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to list tags for.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The tags associated with the resource.
    member tags : ::Array(AWS::PartnerCentralRevenueMeasurement::Tag), "tags"

    define_shape_methods
  end

  # Read-time AWS Marketplace product attributes returned in revenue
  # attribution responses, including service-resolved fields.
  class MarketplaceProductSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The product identifier provided at attribution creation.
    member product_id : ::String, "ProductId"

    # The AWS Marketplace product code resolved using the product
    # identifier.
    member product_code : ::String, "ProductCode"

    # The display name of the AWS Marketplace product.
    member product_name : ::String, "ProductName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::MarketplaceRevenueShareAllocationSortField, MarketplaceRevenueShareAllocationSortField,
    {EffectiveFrom, "EffectiveFrom", ""},
  )

  # Summary information about a marketplace revenue share allocation.
  class MarketplaceRevenueShareAllocationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the allocation.
    member marketplace_revenue_share_allocation_id : ::String, "MarketplaceRevenueShareAllocationId", required: true

    # **Required.**
    # The effective start date of the allocation.
    member effective_from : ::String, "EffectiveFrom", required: true

    # **Required.**
    # The revenue share percentage.
    member revenue_share_percent : ::String, "RevenueSharePercent", required: true

    # **Required.**
    # The status of the allocation.
    member status : (AWS::PartnerCentralRevenueMeasurement::AllocationStatus | ::String), "Status", converter: AWS::PartnerCentralRevenueMeasurement::Converters::AllocationStatus, required: true

    # **Required.**
    # The parent marketplace revenue share, short ID form (mrs-...).
    member marketplace_revenue_share_identifier : ::String, "MarketplaceRevenueShareIdentifier", required: true

    # **Required.**
    # The effective end date of the allocation.
    member effective_until : ::String, "EffectiveUntil", required: true

    # **Required.**
    # The date when the allocation was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date when the allocation was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # A product in a marketplace revenue share, as returned by
  # GetMarketplaceRevenueShare, with the full typed account lists.
  class MarketplaceRevenueShareProductDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The AWS Marketplace product identifier.
    member product_id : ::String, "ProductId", required: true

    # The AWS Marketplace product code, resolved by the service.
    member product_code : ::String, "ProductCode"

    # The display name of the AWS Marketplace product, resolved by the
    # service.
    member product_name : ::String, "ProductName"

    # The typed account lists for this product, each with its count and full
    # list of IDs.
    member accounts : ::Array(AWS::PartnerCentralRevenueMeasurement::RevenueShareProductAccountDetail), "Accounts"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " product_id="
      @product_id.inspect(io)
      io << ", product_code="
      @product_code.inspect(io)
      io << ", product_name="
      @product_name.inspect(io)
      io << ", accounts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A product and its typed account lists as supplied in a
  # CreateMarketplaceRevenueShare or UpdateMarketplaceRevenueShare request.
  class MarketplaceRevenueShareProductEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The AWS Marketplace product ID or product ARN. The share stores and
    # returns the product ID.
    member product_id : ::String, "ProductId", required: true

    # The typed account lists for this product. Omit to have the service
    # determine the accounts. At most one entry per type; each entry must
    # carry at least one account. An empty list is the same as omitting the
    # field.
    member accounts : ::Array(AWS::PartnerCentralRevenueMeasurement::RevenueShareProductAccountEntry), "Accounts"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " product_id="
      @product_id.inspect(io)
      io << ", accounts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A product in a marketplace revenue share, as returned in Create, Update
  # and List responses, with per-type account counts but no account IDs.
  class MarketplaceRevenueShareProductSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The AWS Marketplace product identifier.
    member product_id : ::String, "ProductId", required: true

    # The AWS Marketplace product code, resolved by the service.
    member product_code : ::String, "ProductCode"

    # The display name of the AWS Marketplace product, resolved by the
    # service.
    member product_name : ::String, "ProductName"

    # Per-type counts of the accounts associated with this product.
    member accounts : ::Array(AWS::PartnerCentralRevenueMeasurement::RevenueShareProductAccountSummary), "Accounts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::MarketplaceRevenueShareSortBy, MarketplaceRevenueShareSortBy,
    {LastModifiedDate, "LastModifiedDate", ""},
  )

  # Summary information about a marketplace revenue share.
  class MarketplaceRevenueShareSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the marketplace revenue share.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the marketplace revenue share, short ID form
    # (mrs-...).
    member id : ::String, "Id", required: true

    # **Required.**
    # The catalog that the marketplace revenue share belongs to.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # **Required.**
    # The products in the marketplace revenue share, each with per-type
    # account counts. Empty when the share is closed.
    member products : ::Array(AWS::PartnerCentralRevenueMeasurement::MarketplaceRevenueShareProductSummary), "Products", required: true

    # **Required.**
    # The date when the marketplace revenue share was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date when the marketplace revenue share was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The latest revision of the marketplace revenue share.
    member latest_revision : ::String, "LatestRevision", required: true

    # The date from which this share is effective, derived from the earliest
    # ACTIVE allocation start date (YYYY-MM-DD). Absent when no ACTIVE
    # allocation remains.
    member effective_from : ::String, "EffectiveFrom"

    # The date until which this share is effective, derived from the latest
    # ACTIVE allocation end date (YYYY-MM-DD). Absent when no ACTIVE
    # allocation remains.
    member effective_until : ::String, "EffectiveUntil"

    # **Required.**
    # The number of active allocations under this share.
    member total_active_marketplace_revenue_share_allocation_count : ::Int32, "TotalActiveMarketplaceRevenueShareAllocationCount", required: true

    # **Required.**
    # The total number of allocations under this share.
    member total_marketplace_revenue_share_allocation_count : ::Int32, "TotalMarketplaceRevenueShareAllocationCount", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A human-readable message describing which resource was not found.
    member message : ::String, "Message"

    # **Required.**
    # The reason the resource was not found.
    member reason : (AWS::PartnerCentralRevenueMeasurement::ResourceNotFoundExceptionReason | ::String), "Reason", converter: AWS::PartnerCentralRevenueMeasurement::Converters::ResourceNotFoundExceptionReason

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::ResourceNotFoundExceptionReason, ResourceNotFoundExceptionReason,
    {ResourceNotFound, "RESOURCE_NOT_FOUND", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::RevenueAttributionAllocationAction, RevenueAttributionAllocationAction,
    {Create, "CREATE", ""},
    {Update, "UPDATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::RevenueAttributionAllocationErrorCode, RevenueAttributionAllocationErrorCode,
    {AllocationCapExceeded, "ALLOCATION_CAP_EXCEEDED", ""},
    {ResourceNotFound, "RESOURCE_NOT_FOUND", ""},
    {ImmutableAllocation, "IMMUTABLE_ALLOCATION", ""},
    {AccessDenied, "ACCESS_DENIED", ""},
    {InvalidValue, "INVALID_VALUE", ""},
    {ConcurrentModification, "CONCURRENT_MODIFICATION", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  # Details of a validation error for a single revenue attribution
  # allocation record.
  class RevenueAttributionAllocationErrorDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The deal entity type of the failing record.
    member entity_type : (AWS::PartnerCentralRevenueMeasurement::EntityType | ::String), "EntityType", converter: AWS::PartnerCentralRevenueMeasurement::Converters::EntityType, required: true

    # **Required.**
    # The deal entity identifier of the failing record.
    member entity_id : ::String, "EntityId", required: true

    # **Required.**
    # The customer AWS account ID of the failing record.
    member customer_aws_account_id : ::String, "CustomerAwsAccountId", required: true

    # **Required.**
    # Effective start date of the failing record.
    member effective_from : ::String, "EffectiveFrom", required: true

    # **Required.**
    # Effective end date of the failing record.
    member effective_until : ::String, "EffectiveUntil", required: true

    # **Required.**
    # The action that was attempted.
    member action : (AWS::PartnerCentralRevenueMeasurement::RevenueAttributionAllocationAction | ::String), "Action", converter: AWS::PartnerCentralRevenueMeasurement::Converters::RevenueAttributionAllocationAction, required: true

    # **Required.**
    # Machine-readable error code.
    member error_code : (AWS::PartnerCentralRevenueMeasurement::RevenueAttributionAllocationErrorCode | ::String), "ErrorCode", converter: AWS::PartnerCentralRevenueMeasurement::Converters::RevenueAttributionAllocationErrorCode, required: true

    # **Required.**
    # Human-readable error description.
    member error_message : ::String, "ErrorMessage", required: true

    # The allocation identifier. Present for UPDATE actions; absent for
    # CREATE actions.
    member revenue_attribution_allocation_id : ::String, "RevenueAttributionAllocationId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entity_type="
      @entity_type.inspect(io)
      io << ", entity_id="
      @entity_id.inspect(io)
      io << ", customer_aws_account_id="
      io << "[REDACTED]"
      io << ", effective_from="
      @effective_from.inspect(io)
      io << ", effective_until="
      @effective_until.inspect(io)
      io << ", action="
      @action.inspect(io)
      io << ", error_code="
      @error_code.inspect(io)
      io << ", error_message="
      @error_message.inspect(io)
      io << ", revenue_attribution_allocation_id="
      @revenue_attribution_allocation_id.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::RevenueAttributionAllocationSortField, RevenueAttributionAllocationSortField,
    {EffectiveFrom, "EffectiveFrom", ""},
  )

  # Summary information about a revenue attribution allocation.
  class RevenueAttributionAllocationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Unique allocation identifier.
    member revenue_attribution_allocation_id : ::String, "RevenueAttributionAllocationId", required: true

    # **Required.**
    # The revenue attribution identifier.
    member revenue_attribution_identifier : ::String, "RevenueAttributionIdentifier", required: true

    # **Required.**
    # The type of the associated deal entity.
    member entity_type : (AWS::PartnerCentralRevenueMeasurement::EntityType | ::String), "EntityType", converter: AWS::PartnerCentralRevenueMeasurement::Converters::EntityType, required: true

    # **Required.**
    # The unique identifier of the associated deal entity.
    member entity_identifier : ::String, "EntityIdentifier", required: true

    # **Required.**
    # The customer AWS account ID for this associated deal entity.
    member customer_aws_account_id : ::String, "CustomerAwsAccountId", required: true

    # **Required.**
    # Revenue share percentage.
    member revenue_share_percent : ::String, "RevenueSharePercent", required: true

    # **Required.**
    # First day of the effective month.
    member effective_from : ::String, "EffectiveFrom", required: true

    # **Required.**
    # Last day of the effective month.
    member effective_until : ::String, "EffectiveUntil", required: true

    # **Required.**
    # Current allocation status.
    member status : (AWS::PartnerCentralRevenueMeasurement::AllocationStatus | ::String), "Status", converter: AWS::PartnerCentralRevenueMeasurement::Converters::AllocationStatus, required: true

    # The display name of the associated deal entity.
    member entity_name : ::String, "EntityName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " revenue_attribution_allocation_id="
      @revenue_attribution_allocation_id.inspect(io)
      io << ", revenue_attribution_identifier="
      @revenue_attribution_identifier.inspect(io)
      io << ", entity_type="
      @entity_type.inspect(io)
      io << ", entity_identifier="
      @entity_identifier.inspect(io)
      io << ", customer_aws_account_id="
      io << "[REDACTED]"
      io << ", revenue_share_percent="
      @revenue_share_percent.inspect(io)
      io << ", effective_from="
      @effective_from.inspect(io)
      io << ", effective_until="
      @effective_until.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", entity_name="
      @entity_name.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::RevenueAttributionAllocationTaskStatus, RevenueAttributionAllocationTaskStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
  )

  # A single allocation change within a batch request.
  class RevenueShareAllocation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The operation type: CREATE or UPDATE.
    member action : (AWS::PartnerCentralRevenueMeasurement::RevenueAttributionAllocationAction | ::String), "Action", converter: AWS::PartnerCentralRevenueMeasurement::Converters::RevenueAttributionAllocationAction, required: true

    # **Required.**
    # The type of the associated deal entity.
    member entity_type : (AWS::PartnerCentralRevenueMeasurement::EntityType | ::String), "EntityType", converter: AWS::PartnerCentralRevenueMeasurement::Converters::EntityType, required: true

    # **Required.**
    # The unique identifier of the associated deal entity.
    member entity_identifier : ::String, "EntityIdentifier", required: true

    # **Required.**
    # The customer AWS account ID for this associated deal entity.
    member customer_aws_account_id : ::String, "CustomerAwsAccountId", required: true

    # **Required.**
    # Revenue share percentage.
    member revenue_share_percent : ::String, "RevenueSharePercent", required: true

    # **Required.**
    # The effective start date for this allocation.
    member effective_from : ::String, "EffectiveFrom", required: true

    # **Required.**
    # The effective end date for this allocation.
    member effective_until : ::String, "EffectiveUntil", required: true

    # The allocation to update. Required when Action is UPDATE.
    member revenue_attribution_allocation_id : ::String, "RevenueAttributionAllocationId"

    # Allocation status. Defaults to ACTIVE on CREATE.
    member status : (AWS::PartnerCentralRevenueMeasurement::AllocationStatus | ::String), "Status", converter: AWS::PartnerCentralRevenueMeasurement::Converters::AllocationStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action="
      @action.inspect(io)
      io << ", entity_type="
      @entity_type.inspect(io)
      io << ", entity_identifier="
      @entity_identifier.inspect(io)
      io << ", customer_aws_account_id="
      io << "[REDACTED]"
      io << ", revenue_share_percent="
      @revenue_share_percent.inspect(io)
      io << ", effective_from="
      @effective_from.inspect(io)
      io << ", effective_until="
      @effective_until.inspect(io)
      io << ", revenue_attribution_allocation_id="
      @revenue_attribution_allocation_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ">"
    end
  end

  # A typed account list returned by GetMarketplaceRevenueShare, with its
  # count and full list of IDs.
  class RevenueShareProductAccountDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of account list.
    member account_type : (AWS::PartnerCentralRevenueMeasurement::RevenueShareProductAccountType | ::String), "AccountType", converter: AWS::PartnerCentralRevenueMeasurement::Converters::RevenueShareProductAccountType, required: true

    # **Required.**
    # The number of accounts of this type.
    member count : ::Int32, "Count", required: true

    # **Required.**
    # The full list of AWS account identifiers of this type.
    member account_ids : ::Array(::String), "AccountIds", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_type="
      @account_type.inspect(io)
      io << ", count="
      @count.inspect(io)
      io << ", account_ids="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A typed account list supplied for a product in a
  # CreateMarketplaceRevenueShare or UpdateMarketplaceRevenueShare request.
  class RevenueShareProductAccountEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of account list.
    member account_type : (AWS::PartnerCentralRevenueMeasurement::RevenueShareProductAccountType | ::String), "AccountType", converter: AWS::PartnerCentralRevenueMeasurement::Converters::RevenueShareProductAccountType, required: true

    # **Required.**
    # The AWS account identifiers for this type. Each ID must be a 12-digit
    # AWS account ID. Account ownership is verified after the request is
    # accepted.
    member account_ids : ::Array(::String), "AccountIds", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_type="
      @account_type.inspect(io)
      io << ", account_ids="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A per-type count of accounts associated with a product.
  class RevenueShareProductAccountSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of account list.
    member account_type : (AWS::PartnerCentralRevenueMeasurement::RevenueShareProductAccountType | ::String), "AccountType", converter: AWS::PartnerCentralRevenueMeasurement::Converters::RevenueShareProductAccountType, required: true

    # **Required.**
    # The number of accounts of this type.
    member count : ::Int32, "Count", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::RevenueShareProductAccountType, RevenueShareProductAccountType,
    {Deployment, "DEPLOYMENT", ""},
    {Organization, "ORGANIZATION", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A human-readable message describing which service quota would be
    # exceeded.
    member message : ::String, "Message"

    # **Required.**
    # The reason the service quota was exceeded.
    member reason : (AWS::PartnerCentralRevenueMeasurement::ServiceQuotaExceededExceptionReason | ::String), "Reason", converter: AWS::PartnerCentralRevenueMeasurement::Converters::ServiceQuotaExceededExceptionReason

    define_shape_methods
  end

  # The request would exceed a service quota limit.
  class ServiceQuotaExceededException < ServiceError
    cbor_error ServiceQuotaExceededExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::ServiceQuotaExceededExceptionReason, ServiceQuotaExceededExceptionReason,
    {AttributionLimitExceeded, "ATTRIBUTION_LIMIT_EXCEEDED", ""},
    {TagLimitExceeded, "TAG_LIMIT_EXCEEDED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  class StartRevenueAttributionAllocationsTaskRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog context for this operation.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # **Required.**
    # The revenue attribution identifier.
    member revenue_attribution_identifier : ::String, "RevenueAttributionIdentifier", required: true

    # **Required.**
    # Current revision of the revenue attribution for optimistic locking.
    member revenue_attribution_revision : ::String, "RevenueAttributionRevision", required: true

    # **Required.**
    # The list of allocation changes to process in this batch.
    member revenue_share_allocations : ::Array(AWS::PartnerCentralRevenueMeasurement::RevenueShareAllocation), "RevenueShareAllocations", required: true

    # Idempotency token for deduplication and retry.
    member client_token : ::String, "ClientToken"

    # Human-readable description of the batch.
    member description : ::String, "Description"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", revenue_attribution_identifier="
      @revenue_attribution_identifier.inspect(io)
      io << ", revenue_attribution_revision="
      @revenue_attribution_revision.inspect(io)
      io << ", revenue_share_allocations="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ">"
    end
  end

  class StartRevenueAttributionAllocationsTaskResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Unique identifier for the submitted task.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # Initial task status. Always IN_PROGRESS on successful submission.
    member status : (AWS::PartnerCentralRevenueMeasurement::RevenueAttributionAllocationTaskStatus | ::String), "Status", converter: AWS::PartnerCentralRevenueMeasurement::Converters::RevenueAttributionAllocationTaskStatus, required: true

    # **Required.**
    # The catalog used for this task.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # **Required.**
    # ARN of the revenue attribution resource.
    member revenue_attribution_arn : ::String, "RevenueAttributionArn", required: true

    # **Required.**
    # When processing started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Total revenue attribution allocation records in the batch.
    member total_revenue_attribution_allocation_records : ::Int32, "TotalRevenueAttributionAllocationRecords", required: true

    define_shape_methods
  end

  # A key-value pair used for organizing and managing resources through
  # metadata tags.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The key portion of the tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value portion of the tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to tag.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tags to add to the resource.
    member tags : ::Array(AWS::PartnerCentralRevenueMeasurement::Tag), "tags", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::TenancyModel, TenancyModel,
    {MultiTenant, "MULTI_TENANT", ""},
    {SingleTenant, "SINGLE_TENANT", ""},
  )

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A human-readable message indicating that the request rate limit has
    # been exceeded.
    member message : ::String, "Message"

    # The service code associated with the throttling error.
    member service_code : ::String, "ServiceCode"

    # The quota code associated with the throttling error.
    member quota_code : ::String, "QuotaCode"

    define_shape_methods
  end

  # The request was throttled due to too many requests. Retry your request.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to remove tags from.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UpdateMarketplaceRevenueShareAllocationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog containing the allocation.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # **Required.**
    # The parent marketplace revenue share, by ID (mrs-...) or ARN.
    member marketplace_revenue_share_identifier : ::String, "MarketplaceRevenueShareIdentifier", required: true

    # **Required.**
    # The identifier of the allocation to update.
    member marketplace_revenue_share_allocation_id : ::String, "MarketplaceRevenueShareAllocationId", required: true

    # **Required.**
    # The current revision of the parent share. Must match for optimistic
    # concurrency control.
    member marketplace_revenue_share_revision : ::String, "MarketplaceRevenueShareRevision", required: true

    # A unique token to ensure idempotency of the update request.
    member client_token : ::String, "ClientToken"

    # The new revenue share percentage. Only modifiable on future-dated
    # allocations.
    member revenue_share_percent : ::String, "RevenueSharePercent"

    # The new status. Set to INACTIVE for soft-delete. Only modifiable on
    # future-dated allocations.
    member status : (AWS::PartnerCentralRevenueMeasurement::AllocationStatus | ::String), "Status", converter: AWS::PartnerCentralRevenueMeasurement::Converters::AllocationStatus

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateMarketplaceRevenueShareAllocationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the updated allocation.
    member marketplace_revenue_share_allocation_id : ::String, "MarketplaceRevenueShareAllocationId", required: true

    # **Required.**
    # The effective start date of the allocation.
    member effective_from : ::String, "EffectiveFrom", required: true

    # **Required.**
    # The revenue share percentage.
    member revenue_share_percent : ::String, "RevenueSharePercent", required: true

    # **Required.**
    # The status of the allocation.
    member status : (AWS::PartnerCentralRevenueMeasurement::AllocationStatus | ::String), "Status", converter: AWS::PartnerCentralRevenueMeasurement::Converters::AllocationStatus, required: true

    # **Required.**
    # The parent marketplace revenue share, short ID form (mrs-...).
    member marketplace_revenue_share_identifier : ::String, "MarketplaceRevenueShareIdentifier", required: true

    # **Required.**
    # The effective end date of the allocation.
    member effective_until : ::String, "EffectiveUntil", required: true

    # **Required.**
    # The date when the allocation was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date when the allocation was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The revision of the parent marketplace revenue share at which the
    # update was committed.
    member marketplace_revenue_share_revision : ::String, "MarketplaceRevenueShareRevision", required: true

    # **Required.**
    # The latest revision of the parent marketplace revenue share after the
    # update.
    member marketplace_revenue_share_latest_revision : ::String, "MarketplaceRevenueShareLatestRevision", required: true

    define_shape_methods
  end

  class UpdateMarketplaceRevenueShareRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog that the marketplace revenue share belongs to.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # **Required.**
    # The marketplace revenue share to update, by ID (mrs-...) or ARN.
    member identifier : ::String, "Identifier", required: true

    # A unique token to ensure idempotency of the update request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The current revision of the marketplace revenue share, for optimistic
    # concurrency control. A stale value returns ConflictException with
    # Reason REVISION_MISMATCH.
    member revision : ::String, "Revision", required: true

    # **Required.**
    # The complete desired set of products in the marketplace revenue share,
    # each with its typed account lists. 0 to 25 products; an empty list
    # closes the marketplace revenue share.
    member products : ::Array(AWS::PartnerCentralRevenueMeasurement::MarketplaceRevenueShareProductEntry), "Products", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", identifier="
      @identifier.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", revision="
      @revision.inspect(io)
      io << ", products="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateMarketplaceRevenueShareResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the updated marketplace revenue share, short
    # ID form (mrs-...).
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated marketplace revenue
    # share.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The products in the marketplace revenue share after the update, each
    # with per-type account counts. Empty when the marketplace revenue share
    # is closed.
    member products : ::Array(AWS::PartnerCentralRevenueMeasurement::MarketplaceRevenueShareProductSummary), "Products", required: true

    # **Required.**
    # The date when the marketplace revenue share was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The latest revision of the marketplace revenue share after the update.
    member latest_revision : ::String, "LatestRevision", required: true

    define_shape_methods
  end

  class UpdateRevenueAttributionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The catalog that the revenue attribution belongs to.
    member catalog : (AWS::PartnerCentralRevenueMeasurement::CatalogName | ::String), "Catalog", converter: AWS::PartnerCentralRevenueMeasurement::Converters::CatalogName, required: true

    # **Required.**
    # The unique identifier of the revenue attribution to update. Accepts a
    # direct ID or ARN.
    member identifier : ::String, "Identifier", required: true

    # A unique token to ensure idempotency of the update request.
    member client_token : ::String, "ClientToken"

    # The updated description of the revenue attribution.
    member description : ::String, "Description"

    # **Required.**
    # The current revision of the revenue attribution. Must match the
    # server's current value.
    member revision : ::String, "Revision", required: true

    # Full-replacement context map. Omit to leave the stored context
    # unchanged; pass an empty map to clear it.
    member context : ::Hash(::String, ::String), "Context"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateRevenueAttributionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the updated revenue attribution.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated revenue attribution.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The date when the attribution was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The updated description of the revenue attribution.
    member description : ::String, "Description"

    # The latest revision of the attribution after the update.
    member latest_revision : ::String, "LatestRevision"

    # The context stored on the revenue attribution after the update.
    member context : ::Hash(::String, ::String), "Context"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A human-readable message describing the validation failure.
    member message : ::String, "Message"

    # **Required.**
    # The reason for the validation failure.
    member reason : (AWS::PartnerCentralRevenueMeasurement::ValidationExceptionReason | ::String), "Reason", converter: AWS::PartnerCentralRevenueMeasurement::Converters::ValidationExceptionReason

    # A list of fields that failed validation.
    member field_list : ::Array(AWS::PartnerCentralRevenueMeasurement::ValidationExceptionField), "FieldList"

    define_shape_methods
  end

  # The request failed validation due to invalid input parameters.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end

  # Details about a specific field that failed validation.
  class ValidationExceptionField
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the field that failed validation.
    member name : ::String, "Name", required: true

    # **Required.**
    # A human-readable message describing why the field validation failed.
    member message : ::String, "Message", required: true

    # **Required.**
    # The specific validation error code indicating the type of validation
    # failure.
    member code : (AWS::PartnerCentralRevenueMeasurement::FieldValidationCode | ::String), "Code", converter: AWS::PartnerCentralRevenueMeasurement::Converters::FieldValidationCode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralRevenueMeasurement::ValidationExceptionReason, ValidationExceptionReason,
    {RequestValidationFailed, "REQUEST_VALIDATION_FAILED", ""},
    {BusinessValidationFailed, "BUSINESS_VALIDATION_FAILED", ""},
  )
end
