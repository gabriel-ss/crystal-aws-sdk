require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MarketplaceCatalog
  # Filters that apply to assessments performed against the AMI Security
  # framework.
  class AMISecurityFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique ID of the delivery option whose AMI Security assessments
    # you want to list.
    member delivery_option_id : ::String, "DeliveryOptionId"

    define_shape_methods
  end

  # The details of the resource assessed under the AMI Security framework.
  class AMISecuritySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the delivery option that was evaluated.
    member delivery_option_id : ::String, "DeliveryOptionId"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Access is denied.
  #
  # HTTP status code: 403
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # An additional resource for a listing, with its type, display text, and
  # URL.
  class AdditionalResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the resource. Currently, the only value that the service
    # returns is `Link`.
    member type_ : ::String, "Type", required: true

    # **Required.**
    # The text to display for the resource.
    member text : ::String, "Text", required: true

    # **Required.**
    # The URL of the resource.
    member url : ::String, "Url", required: true

    define_shape_methods
  end

  # A proposed set of additional resources for a listing.
  class AdditionalResourcesAlternative
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The proposed additional resources.
    member value : ::Array(AWS::MarketplaceCatalog::AdditionalResource), "Value", required: true

    # **Required.**
    # Why this alternative is recommended.
    member rationale : ::String, "Rationale", required: true

    define_shape_methods
  end

  # Object that allows filtering on entity id of an AMI product.
  class AmiProductEntityIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string array of unique entity id values to be filtered on.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Object containing all the filter fields for AMI products. Client can add
  # only one wildcard filter and a maximum of 8 filters in a single
  # `ListEntities` request.
  class AmiProductFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Unique identifier for the AMI product.
    member entity_id : AWS::MarketplaceCatalog::AmiProductEntityIdFilter, "EntityId"

    # The last date on which the AMI product was modified.
    member last_modified_date : AWS::MarketplaceCatalog::AmiProductLastModifiedDateFilter, "LastModifiedDate"

    # The title of the AMI product.
    member product_title : AWS::MarketplaceCatalog::AmiProductTitleFilter, "ProductTitle"

    # The visibility of the AMI product.
    member visibility : AWS::MarketplaceCatalog::AmiProductVisibilityFilter, "Visibility"

    define_shape_methods
  end

  # Object that allows filtering based on the last modified date of AMI
  # products.
  class AmiProductLastModifiedDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Dates between which the AMI product was last modified.
    member date_range : AWS::MarketplaceCatalog::AmiProductLastModifiedDateFilterDateRange, "DateRange"

    define_shape_methods
  end

  # Object that contains date range of the last modified date to be filtered
  # on. You can optionally provide a `BeforeValue` and/or `AfterValue`. Both
  # are inclusive.
  class AmiProductLastModifiedDateFilterDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Date after which the AMI product was last modified.
    member after_value : ::String, "AfterValue"

    # Date before which the AMI product was last modified.
    member before_value : ::String, "BeforeValue"

    define_shape_methods
  end

  # Objects that allows sorting on AMI products based on certain fields and
  # sorting order.
  class AmiProductSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Field to sort the AMI products by.
    member sort_by : (AWS::MarketplaceCatalog::AmiProductSortBy | ::String), "SortBy", converter: AWS::MarketplaceCatalog::Converters::AmiProductSortBy

    # The sorting order. Can be `ASCENDING` or `DESCENDING`. The default
    # value is `DESCENDING`.
    member sort_order : (AWS::MarketplaceCatalog::SortOrder | ::String), "SortOrder", converter: AWS::MarketplaceCatalog::Converters::SortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::AmiProductSortBy, AmiProductSortBy,
    {EntityId, "EntityId", ""},
    {LastModifiedDate, "LastModifiedDate", ""},
    {ProductTitle, "ProductTitle", ""},
    {Visibility, "Visibility", ""},
  )

  # Object that contains summarized information about an AMI product.
  class AmiProductSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The title of the AMI product.
    member product_title : ::String, "ProductTitle"

    # The lifecycle of the AMI product.
    member visibility : (AWS::MarketplaceCatalog::AmiProductVisibilityString | ::String), "Visibility", converter: AWS::MarketplaceCatalog::Converters::AmiProductVisibilityString

    define_shape_methods
  end

  # Object that allows filtering on product title.
  class AmiProductTitleFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string array of unique product title values to be filtered on.
    member value_list : ::Array(::String), "ValueList"

    # A string that will be the `wildCard` input for product tile filter. It
    # matches the provided value as a substring in the actual value.
    member wild_card_value : ::String, "WildCardValue"

    define_shape_methods
  end

  # Object that allows filtering on the visibility of the product in the AWS
  # Marketplace.
  class AmiProductVisibilityFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string array of unique visibility values to be filtered on.
    member value_list : ::Array((AWS::MarketplaceCatalog::AmiProductVisibilityString | ::String)), "ValueList", converter: ::JSON::ArrayConverter(AWS::MarketplaceCatalog::Converters::AmiProductVisibilityString)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::AmiProductVisibilityString, AmiProductVisibilityString,
    {Limited, "Limited", ""},
    {Public, "Public", ""},
    {Restricted, "Restricted", ""},
    {Draft, "Draft", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::AssessmentResult, AssessmentResult,
    {Pass, "PASS", ""},
    {Fail, "FAIL", ""},
  )

  # Summarized information about an assessment.
  class AssessmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN associated with the assessment.
    member assessment_arn : ::String, "AssessmentArn"

    # The unique ID of the assessment.
    member assessment_id : ::String, "AssessmentId"

    # The identifier of the framework that was evaluated by this assessment,
    # in the format `frameworkId@version` (for example, `AMISecurity@1.0`).
    member framework_id : ::String, "FrameworkId"

    # Identifies the entity or change set that was assessed.
    member assessment_target_summary : AWS::MarketplaceCatalog::AssessmentTargetSummary, "AssessmentTargetSummary"

    # The framework-specific details of the assessed resource. The set
    # member corresponds to the framework identified by `FrameworkId`.
    member framework_summary : AWS::MarketplaceCatalog::FrameworkSummary::Type, "FrameworkSummary", converter: AWS::MarketplaceCatalog::FrameworkSummary

    # The overall result of the assessment.
    member assessment_result : (AWS::MarketplaceCatalog::AssessmentResult | ::String), "AssessmentResult", converter: AWS::MarketplaceCatalog::Converters::AssessmentResult

    # The date and time the assessment was created, in ISO 8601 format
    # (`2018-02-27T13:45:22Z`).
    member created_at : ::String, "CreatedAt"

    # The date and time the assessment expires, in ISO 8601 format
    # (`2018-02-27T13:45:22Z`).
    member expires_at : ::String, "ExpiresAt"

    define_shape_methods
  end

  # Filters assessment list results by the resource that was assessed.
  # Provide an entity identifier, a change set identifier, or both.
  class AssessmentTargetFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique ID of the entity whose assessments you want to list.
    member entity_id : ::String, "EntityId"

    # The unique ID of the change set that triggered the assessments you
    # want to list.
    member change_set_id : ::String, "ChangeSetId"

    # A list of up to 50 entity IDs whose assessments you want to list. The
    # response includes only the latest published assessment of each entity.
    # You must also specify `FrameworkId` in the request, and you can't
    # combine `EntityIds` with `EntityId` or `ChangeSetId`.
    member entity_ids : ::Array(::String), "EntityIds"

    define_shape_methods
  end

  # Identifies the entity or change set that was assessed.
  class AssessmentTargetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the entity that was assessed.
    member entity_id : ::String, "EntityId"

    # The unique ID of the change set that was assessed.
    member change_set_id : ::String, "ChangeSetId"

    define_shape_methods
  end

  class BatchDescribeEntitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of entity IDs and the catalogs the entities are present in.
    member entity_request_list : ::Array(AWS::MarketplaceCatalog::EntityRequest), "EntityRequestList", required: true

    define_shape_methods
  end

  class BatchDescribeEntitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about each entity.
    member entity_details : ::Hash(::String, AWS::MarketplaceCatalog::EntityDetail), "EntityDetails"

    # A map of errors returned, with `EntityId` as the key and `errorDetail`
    # as the value.
    member errors : ::Hash(::String, AWS::MarketplaceCatalog::BatchDescribeErrorDetail), "Errors"

    define_shape_methods
  end

  # An object that contains an error code and error message.
  class BatchDescribeErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code returned.
    member error_code : ::String, "ErrorCode"

    # The error message returned.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class CancelChangeSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required. The catalog related to the request. Fixed value:
    # `AWSMarketplace`.
    member catalog : ::String, "Catalog", ignore_serialize: true, required: true, http: {location: :query, wire: "catalog"}

    # **Required.**
    # Required. The unique identifier of the `StartChangeSet` request that
    # you want to cancel.
    member change_set_id : ::String, "ChangeSetId", ignore_serialize: true, required: true, http: {location: :query, wire: "changeSetId"}

    define_shape_methods
  end

  class CancelChangeSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the change set referenced in this request.
    member change_set_id : ::String, "ChangeSetId"

    # The ARN associated with the change set referenced in this request.
    member change_set_arn : ::String, "ChangeSetArn"

    define_shape_methods
  end

  # A proposed set of case studies for a solution.
  class CaseStudiesAlternative
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The proposed case studies.
    member value : ::Array(AWS::MarketplaceCatalog::ListingCaseStudy), "Value", required: true

    # **Required.**
    # Why this set of case studies fits the solution.
    member rationale : ::String, "Rationale", required: true

    define_shape_methods
  end

  # An object that contains the `ChangeType`, `Details`, and `Entity`.
  class Change
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Change types are single string values that describe your intention for
    # the change. Each change type is unique for each `EntityType` provided
    # in the change's scope. For more information about change types
    # available for single-AMI products, see [Working with single-AMI
    # products](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/ami-products.html#working-with-single-AMI-products).
    # Also, for more information about change types available for
    # container-based products, see [Working with container
    # products](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/container-products.html#working-with-container-products).
    member change_type : ::String, "ChangeType", required: true

    # **Required.**
    # The entity to be changed.
    member entity : AWS::MarketplaceCatalog::Entity, "Entity", required: true

    # The tags associated with the change.
    member entity_tags : ::Array(AWS::MarketplaceCatalog::Tag), "EntityTags"

    # This object contains details specific to the change type of the
    # requested change. For more information about change types available
    # for single-AMI products, see [Working with single-AMI
    # products](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/ami-products.html#working-with-single-AMI-products).
    # Also, for more information about change types available for
    # container-based products, see [Working with container
    # products](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/container-products.html#working-with-container-products).
    member details : ::String, "Details"

    # Alternative field that accepts a JSON value instead of a string for
    # `ChangeType` details. You can use either `Details` or
    # `DetailsDocument`, but not both.
    #
    # To download the "DetailsDocument" shapes, see the
    # [Python](https://github.com/awslabs/aws-marketplace-catalog-api-shapes-for-python)
    # and
    # [Java](https://github.com/awslabs/aws-marketplace-catalog-api-shapes-for-java/tree/main)
    # shapes on GitHub.
    member details_document : ::AWS::Document, "DetailsDocument"

    # Optional name for the change.
    member change_name : ::String, "ChangeName"

    define_shape_methods
  end

  # A summary of a change set returned in a list of change sets when the
  # `ListChangeSets` action is called.
  class ChangeSetSummaryListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for a change set.
    member change_set_id : ::String, "ChangeSetId"

    # The ARN associated with the unique identifier for the change set
    # referenced in this request.
    member change_set_arn : ::String, "ChangeSetArn"

    # The non-unique name for the change set.
    member change_set_name : ::String, "ChangeSetName"

    # The time, in ISO 8601 format (2018-02-27T13:45:22Z), when the change
    # set was started.
    member start_time : ::String, "StartTime"

    # The time, in ISO 8601 format (2018-02-27T13:45:22Z), when the change
    # set was finished.
    member end_time : ::String, "EndTime"

    # The current status of the change set.
    member status : (AWS::MarketplaceCatalog::ChangeStatus | ::String), "Status", converter: AWS::MarketplaceCatalog::Converters::ChangeStatus

    # This object is a list of entity IDs (string) that are a part of a
    # change set. The entity ID list is a maximum of 20 entities. It must
    # contain at least one entity.
    member entity_id_list : ::Array(::String), "EntityIdList"

    # Returned if the change set is in `FAILED` status. Can be either
    # `CLIENT_ERROR`, which means that there are issues with the request
    # (see the `ErrorDetailList` of `DescribeChangeSet`), or `SERVER_FAULT`,
    # which means that there is a problem in the system, and you should
    # retry your request.
    member failure_code : (AWS::MarketplaceCatalog::FailureCode | ::String), "FailureCode", converter: AWS::MarketplaceCatalog::Converters::FailureCode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::ChangeStatus, ChangeStatus,
    {Preparing, "PREPARING", ""},
    {Applying, "APPLYING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
  )

  # This object is a container for common summary information about the
  # change. The summary doesn't contain the whole change structure.
  class ChangeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the change.
    member change_type : ::String, "ChangeType"

    # The entity to be changed.
    member entity : AWS::MarketplaceCatalog::Entity, "Entity"

    # This object contains details specific to the change type of the
    # requested change.
    member details : ::String, "Details"

    # The JSON value of the details specific to the change type of the
    # requested change.
    #
    # To download the "DetailsDocument" shapes, see the
    # [Python](https://github.com/awslabs/aws-marketplace-catalog-api-shapes-for-python)
    # and
    # [Java](https://github.com/awslabs/aws-marketplace-catalog-api-shapes-for-java/tree/main)
    # shapes on GitHub.
    member details_document : ::AWS::Document, "DetailsDocument"

    # An array of `ErrorDetail` objects associated with the change.
    member error_detail_list : ::Array(AWS::MarketplaceCatalog::ErrorDetail), "ErrorDetailList"

    # Optional name for the change.
    member change_name : ::String, "ChangeName"

    define_shape_methods
  end

  # Object that allows filtering on entity id of a container product.
  class ContainerProductEntityIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string array of unique entity id values to be filtered on.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Object containing all the filter fields for container products. Client
  # can add only one wildcard filter and a maximum of 8 filters in a single
  # `ListEntities` request.
  class ContainerProductFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Unique identifier for the container product.
    member entity_id : AWS::MarketplaceCatalog::ContainerProductEntityIdFilter, "EntityId"

    # The last date on which the container product was modified.
    member last_modified_date : AWS::MarketplaceCatalog::ContainerProductLastModifiedDateFilter, "LastModifiedDate"

    # The title of the container product.
    member product_title : AWS::MarketplaceCatalog::ContainerProductTitleFilter, "ProductTitle"

    # The visibility of the container product.
    member visibility : AWS::MarketplaceCatalog::ContainerProductVisibilityFilter, "Visibility"

    define_shape_methods
  end

  # Object that allows filtering based on the last modified date of
  # container products.
  class ContainerProductLastModifiedDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Dates between which the container product was last modified.
    member date_range : AWS::MarketplaceCatalog::ContainerProductLastModifiedDateFilterDateRange, "DateRange"

    define_shape_methods
  end

  # Object that contains date range of the last modified date to be filtered
  # on. You can optionally provide a `BeforeValue` and/or `AfterValue`. Both
  # are inclusive.
  class ContainerProductLastModifiedDateFilterDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Date after which the container product was last modified.
    member after_value : ::String, "AfterValue"

    # Date before which the container product was last modified.
    member before_value : ::String, "BeforeValue"

    define_shape_methods
  end

  # Objects that allows sorting on container products based on certain
  # fields and sorting order.
  class ContainerProductSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Field to sort the container products by.
    member sort_by : (AWS::MarketplaceCatalog::ContainerProductSortBy | ::String), "SortBy", converter: AWS::MarketplaceCatalog::Converters::ContainerProductSortBy

    # The sorting order. Can be `ASCENDING` or `DESCENDING`. The default
    # value is `DESCENDING`.
    member sort_order : (AWS::MarketplaceCatalog::SortOrder | ::String), "SortOrder", converter: AWS::MarketplaceCatalog::Converters::SortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::ContainerProductSortBy, ContainerProductSortBy,
    {EntityId, "EntityId", ""},
    {LastModifiedDate, "LastModifiedDate", ""},
    {ProductTitle, "ProductTitle", ""},
    {Visibility, "Visibility", ""},
    {CompatibleAwsServices, "CompatibleAWSServices", ""},
  )

  # Object that contains summarized information about a container product.
  class ContainerProductSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The title of the container product.
    member product_title : ::String, "ProductTitle"

    # The lifecycle of the product.
    member visibility : (AWS::MarketplaceCatalog::ContainerProductVisibilityString | ::String), "Visibility", converter: AWS::MarketplaceCatalog::Converters::ContainerProductVisibilityString

    define_shape_methods
  end

  # Object that allows filtering on product title.
  class ContainerProductTitleFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string array of unique product title values to be filtered on.
    member value_list : ::Array(::String), "ValueList"

    # A string that will be the `wildCard` input for product tile filter. It
    # matches the provided value as a substring in the actual value.
    member wild_card_value : ::String, "WildCardValue"

    define_shape_methods
  end

  # Object that allows filtering on the visibility of the product in the AWS
  # Marketplace.
  class ContainerProductVisibilityFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string array of unique visibility values to be filtered on.
    member value_list : ::Array((AWS::MarketplaceCatalog::ContainerProductVisibilityString | ::String)), "ValueList", converter: ::JSON::ArrayConverter(AWS::MarketplaceCatalog::Converters::ContainerProductVisibilityString)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::ContainerProductVisibilityString, ContainerProductVisibilityString,
    {Limited, "Limited", ""},
    {Public, "Public", ""},
    {Restricted, "Restricted", ""},
    {Draft, "Draft", ""},
  )

  # Filters that apply to assessments performed against the Container
  # Security framework.
  class ContainerSecurityFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique ID of the delivery option whose Container Security
    # assessments you want to list.
    member delivery_option_id : ::String, "DeliveryOptionId"

    define_shape_methods
  end

  # The details of the resource assessed under the Container Security
  # framework.
  class ContainerSecuritySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the delivery option that was evaluated.
    member delivery_option_id : ::String, "DeliveryOptionId"

    define_shape_methods
  end

  # The proposed values for a listing field. Exactly one member is set,
  # depending on the field. The list in that member is empty if the status of
  # the recommendation is `INSUFFICIENT_CONTEXT`.
  module ContentAlternatives
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::Array(AWS::MarketplaceCatalog::TextAlternative)},
        {as_text_list, Variants::TextList, ::Array(AWS::MarketplaceCatalog::TextListAlternative)},
        {as_additional_resources, Variants::AdditionalResources, ::Array(AWS::MarketplaceCatalog::AdditionalResourcesAlternative)},
        {as_use_cases, Variants::UseCases, ::Array(AWS::MarketplaceCatalog::UseCasesAlternative)},
        {as_case_studies, Variants::CaseStudies, ::Array(AWS::MarketplaceCatalog::CaseStudiesAlternative)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The proposed values for a text field, such as `ProductTitle` or
      # `LongDescription`. You can have up to 3 alternatives.
      class Text
        getter value : ::Array(AWS::MarketplaceCatalog::TextAlternative)

        def initialize(@value : ::Array(AWS::MarketplaceCatalog::TextAlternative))
        end

        include Readers
        override_variant_reader(as_text, ::Array(AWS::MarketplaceCatalog::TextAlternative))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::MarketplaceCatalog::TextAlternative
          pull.read_array { arr << AWS::MarketplaceCatalog::TextAlternative.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The proposed values for `Highlights`, `SearchKeywords`, or
      # `Categories`. You can have up to 3 alternatives.
      class TextList
        getter value : ::Array(AWS::MarketplaceCatalog::TextListAlternative)

        def initialize(@value : ::Array(AWS::MarketplaceCatalog::TextListAlternative))
        end

        include Readers
        override_variant_reader(as_text_list, ::Array(AWS::MarketplaceCatalog::TextListAlternative))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::MarketplaceCatalog::TextListAlternative
          pull.read_array { arr << AWS::MarketplaceCatalog::TextListAlternative.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The proposed values for `AdditionalResources`. You can have up to 3
      # alternatives.
      class AdditionalResources
        getter value : ::Array(AWS::MarketplaceCatalog::AdditionalResourcesAlternative)

        def initialize(@value : ::Array(AWS::MarketplaceCatalog::AdditionalResourcesAlternative))
        end

        include Readers
        override_variant_reader(as_additional_resources, ::Array(AWS::MarketplaceCatalog::AdditionalResourcesAlternative))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::MarketplaceCatalog::AdditionalResourcesAlternative
          pull.read_array { arr << AWS::MarketplaceCatalog::AdditionalResourcesAlternative.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The proposed values for `UseCases`. You can have up to 3 alternatives.
      class UseCases
        getter value : ::Array(AWS::MarketplaceCatalog::UseCasesAlternative)

        def initialize(@value : ::Array(AWS::MarketplaceCatalog::UseCasesAlternative))
        end

        include Readers
        override_variant_reader(as_use_cases, ::Array(AWS::MarketplaceCatalog::UseCasesAlternative))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::MarketplaceCatalog::UseCasesAlternative
          pull.read_array { arr << AWS::MarketplaceCatalog::UseCasesAlternative.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The proposed values for `CaseStudies`. You can have up to 3
      # alternatives.
      class CaseStudies
        getter value : ::Array(AWS::MarketplaceCatalog::CaseStudiesAlternative)

        def initialize(@value : ::Array(AWS::MarketplaceCatalog::CaseStudiesAlternative))
        end

        include Readers
        override_variant_reader(as_case_studies, ::Array(AWS::MarketplaceCatalog::CaseStudiesAlternative))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::MarketplaceCatalog::CaseStudiesAlternative
          pull.read_array { arr << AWS::MarketplaceCatalog::CaseStudiesAlternative.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::TextList | Variants::AdditionalResources | Variants::UseCases | Variants::CaseStudies | Unknown

    define_variant_factories(
      {text, Text, ::Array(AWS::MarketplaceCatalog::TextAlternative)},
      {text_list, TextList, ::Array(AWS::MarketplaceCatalog::TextListAlternative)},
      {additional_resources, AdditionalResources, ::Array(AWS::MarketplaceCatalog::AdditionalResourcesAlternative)},
      {use_cases, UseCases, ::Array(AWS::MarketplaceCatalog::UseCasesAlternative)},
      {case_studies, CaseStudies, ::Array(AWS::MarketplaceCatalog::CaseStudiesAlternative)},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "Text"                then Variants::Text.new(pull)
                 when "TextList"            then Variants::TextList.new(pull)
                 when "AdditionalResources" then Variants::AdditionalResources.new(pull)
                 when "UseCases"            then Variants::UseCases.new(pull)
                 when "CaseStudies"         then Variants::CaseStudies.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ContentAlternatives",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ContentAlternatives",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Text                then "Text"
              in Variants::TextList            then "TextList"
              in Variants::AdditionalResources then "AdditionalResources"
              in Variants::UseCases            then "UseCases"
              in Variants::CaseStudies         then "CaseStudies"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceCatalog::ContentAlternatives::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MarketplaceCatalog::ContentAlternatives.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceCatalog::ContentAlternatives.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceCatalog::ContentAlternatives.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceCatalog::ContentAlternatives.to_json(__v, json) } }
        end
      end
    end
  end

  # A recommendation for a listing field.
  class ContentRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the recommendation. Valid values are:
    #
    # - `GENERATED` - The service proposed values for the field.
    # - `INSUFFICIENT_CONTEXT` - The service couldn't propose a value. The
    #   follow-up questions say what is missing.
    member status : (AWS::MarketplaceCatalog::ContentRecommendationStatus | ::String), "Status", converter: AWS::MarketplaceCatalog::Converters::ContentRecommendationStatus, required: true

    # **Required.**
    # The proposed values for the field, in ranked order.
    member alternatives : AWS::MarketplaceCatalog::ContentAlternatives::Type, "Alternatives", converter: AWS::MarketplaceCatalog::ContentAlternatives, required: true

    # **Required.**
    # Questions that you can answer to get a better recommendation. The list
    # is empty if there are none.
    member follow_up_questions : ::Array(AWS::MarketplaceCatalog::FollowUpQuestion), "FollowUpQuestions", required: true

    # **Required.**
    # The checklist of criteria for the field, in ranked order. It includes
    # the criteria that the field passes and the criteria that it fails. The
    # list is empty if there are none.
    member findings : ::Array(AWS::MarketplaceCatalog::ListingFinding), "Findings", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::ContentRecommendationStatus, ContentRecommendationStatus,
    {Generated, "GENERATED", ""},
    {InsufficientContext, "INSUFFICIENT_CONTEXT", ""},
  )

  # The result of evaluating a single control as part of an assessment.
  class ControlAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the control that was evaluated.
    member control_id : ::String, "ControlId"

    # The result of the control evaluation.
    member control_assessment_result : (AWS::MarketplaceCatalog::ControlAssessmentResult | ::String), "ControlAssessmentResult", converter: AWS::MarketplaceCatalog::Converters::ControlAssessmentResult

    # Where the result of the control came from. This value doesn't say
    # whether the control passed. A control that you attested to can still
    # have a result of `PASS`. Valid values are:
    #
    # - `AWS_VERIFIED` - AWS evaluated the control.
    # - `SELF_ATTESTED` - You attested to the result of the control.
    member verification_source : (AWS::MarketplaceCatalog::VerificationSource | ::String), "VerificationSource", converter: AWS::MarketplaceCatalog::Converters::VerificationSource

    # An array of `ControlError` objects associated with the control
    # evaluation.
    member errors : ::Array(AWS::MarketplaceCatalog::ControlError), "Errors"

    # A summary of what the control produced, such as recommendations for
    # the listing.
    member control_summary : AWS::MarketplaceCatalog::ControlSummary::Type, "ControlSummary", converter: AWS::MarketplaceCatalog::ControlSummary

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::ControlAssessmentResult, ControlAssessmentResult,
    {Pass, "PASS", ""},
    {Fail, "FAIL", ""},
    {NotExecuted, "NOT_EXECUTED", ""},
    {ExemptionPass, "EXEMPTION_PASS", ""},
  )

  # An error reported during the evaluation of a single control.
  class ControlError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code that identifies the type of error.
    member code : ::String, "Code"

    # The message for the error.
    member message : ::String, "Message"

    # The list of name-value pairs that identify the resource or attribute
    # that the error applies to.
    member scope : ::Array(AWS::MarketplaceCatalog::ErrorScope), "Scope"

    define_shape_methods
  end

  # A control to run as part of an assessment, and the input to run it with.
  class ControlInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the control to run.
    member control_id : ::String, "ControlId", required: true

    # Optional. The input for the control, as a JSON document. The fields
    # that a control accepts depend on the control.
    member input : ::AWS::Document, "Input"

    define_shape_methods
  end

  # A summary of what a control produced. Exactly one member is set,
  # corresponding to the kind of control.
  module ControlSummary
    module Readers
      define_variant_readers(
        {as_listing_recommendations, Variants::ListingRecommendations, AWS::MarketplaceCatalog::ListingRecommendations::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The recommendations that a listing recommendations control produced
      # for the listing.
      class ListingRecommendations
        getter value : AWS::MarketplaceCatalog::ListingRecommendations::Type

        def initialize(@value : AWS::MarketplaceCatalog::ListingRecommendations::Type)
        end

        include Readers
        override_variant_reader(as_listing_recommendations, AWS::MarketplaceCatalog::ListingRecommendations::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::ListingRecommendations.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::MarketplaceCatalog::ListingRecommendations.to_json(value, json)
        end
      end
    end

    alias Type = Variants::ListingRecommendations | Unknown

    define_variant_factories(
      {listing_recommendations, ListingRecommendations, AWS::MarketplaceCatalog::ListingRecommendations::Type},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "ListingRecommendations" then Variants::ListingRecommendations.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ControlSummary",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ControlSummary",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::ListingRecommendations then "ListingRecommendations"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceCatalog::ControlSummary::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MarketplaceCatalog::ControlSummary.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceCatalog::ControlSummary.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceCatalog::ControlSummary.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceCatalog::ControlSummary.to_json(__v, json) } }
        end
      end
    end
  end

  # Object that allows filtering on entity id of a data product.
  class DataProductEntityIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string array of unique entity id values to be filtered on.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Object containing all the filter fields for data products. Client can
  # add only one wildcard filter and a maximum of 8 filters in a single
  # `ListEntities` request.
  class DataProductFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Unique identifier for the data product.
    member entity_id : AWS::MarketplaceCatalog::DataProductEntityIdFilter, "EntityId"

    # The title of the data product.
    member product_title : AWS::MarketplaceCatalog::DataProductTitleFilter, "ProductTitle"

    # The visibility of the data product.
    member visibility : AWS::MarketplaceCatalog::DataProductVisibilityFilter, "Visibility"

    # The last date on which the data product was modified.
    member last_modified_date : AWS::MarketplaceCatalog::DataProductLastModifiedDateFilter, "LastModifiedDate"

    define_shape_methods
  end

  # Object that allows filtering based on the last modified date of data
  # products.
  class DataProductLastModifiedDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Dates between which the data product was last modified.
    member date_range : AWS::MarketplaceCatalog::DataProductLastModifiedDateFilterDateRange, "DateRange"

    define_shape_methods
  end

  # Object that contains date range of the last modified date to be filtered
  # on. You can optionally provide a `BeforeValue` and/or `AfterValue`. Both
  # are inclusive.
  class DataProductLastModifiedDateFilterDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Date after which the data product was last modified.
    member after_value : ::String, "AfterValue"

    # Date before which the data product was last modified.
    member before_value : ::String, "BeforeValue"

    define_shape_methods
  end

  # Objects that allows sorting on data products based on certain fields and
  # sorting order.
  class DataProductSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Field to sort the data products by.
    member sort_by : (AWS::MarketplaceCatalog::DataProductSortBy | ::String), "SortBy", converter: AWS::MarketplaceCatalog::Converters::DataProductSortBy

    # The sorting order. Can be `ASCENDING` or `DESCENDING`. The default
    # value is `DESCENDING`.
    member sort_order : (AWS::MarketplaceCatalog::SortOrder | ::String), "SortOrder", converter: AWS::MarketplaceCatalog::Converters::SortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::DataProductSortBy, DataProductSortBy,
    {EntityId, "EntityId", ""},
    {ProductTitle, "ProductTitle", ""},
    {Visibility, "Visibility", ""},
    {LastModifiedDate, "LastModifiedDate", ""},
  )

  # Object that contains summarized information about a data product.
  class DataProductSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The title of the data product.
    member product_title : ::String, "ProductTitle"

    # The lifecycle of the data product.
    member visibility : (AWS::MarketplaceCatalog::DataProductVisibilityString | ::String), "Visibility", converter: AWS::MarketplaceCatalog::Converters::DataProductVisibilityString

    define_shape_methods
  end

  # Object that allows filtering on product title.
  class DataProductTitleFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string array of unique product title values to be filtered on.
    member value_list : ::Array(::String), "ValueList"

    # A string that will be the `wildCard` input for product tile filter. It
    # matches the provided value as a substring in the actual value.
    member wild_card_value : ::String, "WildCardValue"

    define_shape_methods
  end

  # Object that allows filtering on the visibility of the product in the AWS
  # Marketplace.
  class DataProductVisibilityFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string array of unique visibility values to be filtered on.
    member value_list : ::Array((AWS::MarketplaceCatalog::DataProductVisibilityString | ::String)), "ValueList", converter: ::JSON::ArrayConverter(AWS::MarketplaceCatalog::Converters::DataProductVisibilityString)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::DataProductVisibilityString, DataProductVisibilityString,
    {Limited, "Limited", ""},
    {Public, "Public", ""},
    {Restricted, "Restricted", ""},
    {Unavailable, "Unavailable", ""},
    {Draft, "Draft", ""},
  )

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the entity resource that is
    # associated with the resource policy.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The catalog related to the request. Fixed value: `AWSMarketplace`
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the assessment to describe. You can provide
    # either the assessment ID (for example, `assessment-12345`) or the full
    # assessment ARN (for example,
    # `arn:aws:aws-marketplace:us-east-1::AWSMarketplace/Assessment/assessment-12345`).
    member assessment_identifier : ::String, "AssessmentIdentifier", required: true

    # Specifies the upper limit of `ControlAssessment` elements returned on
    # a single page. If a value isn't provided, the default value is 50.
    # Valid values range from 1 to 100.
    member max_results : ::Int32, "MaxResults"

    # The value of the next token, if it exists. `null` if there are no more
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN associated with the assessment.
    member assessment_arn : ::String, "AssessmentArn"

    # The unique ID of the assessment.
    member assessment_id : ::String, "AssessmentId"

    # The identifier of the framework that was evaluated by this assessment,
    # in the format `frameworkId@version` (for example, `AMISecurity@1.0`).
    member framework_id : ::String, "FrameworkId"

    # Identifies the entity or change set that was assessed.
    member assessment_target_summary : AWS::MarketplaceCatalog::AssessmentTargetSummary, "AssessmentTargetSummary"

    # The framework-specific details of the assessed resource. The set
    # member corresponds to the framework identified by `FrameworkId`.
    member framework_summary : AWS::MarketplaceCatalog::FrameworkSummary::Type, "FrameworkSummary", converter: AWS::MarketplaceCatalog::FrameworkSummary

    # The overall result of the assessment.
    member assessment_result : (AWS::MarketplaceCatalog::AssessmentResult | ::String), "AssessmentResult", converter: AWS::MarketplaceCatalog::Converters::AssessmentResult

    # The date and time the assessment was created, in ISO 8601 format
    # (`2018-02-27T13:45:22Z`).
    member created_at : ::String, "CreatedAt"

    # The date and time the assessment expires, in ISO 8601 format
    # (`2018-02-27T13:45:22Z`).
    member expires_at : ::String, "ExpiresAt"

    # An array of `ControlAssessment` objects, each containing the result of
    # an individual control evaluated as part of the assessment.
    member control_assessments : ::Array(AWS::MarketplaceCatalog::ControlAssessment), "ControlAssessments"

    # The value of the next token, if it exists. `null` if there are no more
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeChangeSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required. The catalog related to the request. Fixed value:
    # `AWSMarketplace`
    member catalog : ::String, "Catalog", ignore_serialize: true, required: true, http: {location: :query, wire: "catalog"}

    # **Required.**
    # Required. The unique identifier for the `StartChangeSet` request that
    # you want to describe the details for.
    member change_set_id : ::String, "ChangeSetId", ignore_serialize: true, required: true, http: {location: :query, wire: "changeSetId"}

    define_shape_methods
  end

  class DescribeChangeSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Required. The unique identifier for the change set referenced in this
    # request.
    member change_set_id : ::String, "ChangeSetId"

    # The ARN associated with the unique identifier for the change set
    # referenced in this request.
    member change_set_arn : ::String, "ChangeSetArn"

    # The optional name provided in the `StartChangeSet` request. If you do
    # not provide a name, one is set by default.
    member change_set_name : ::String, "ChangeSetName"

    # The optional intent provided in the `StartChangeSet` request. If you
    # do not provide an intent, `APPLY` is set by default.
    member intent : (AWS::MarketplaceCatalog::Intent | ::String), "Intent", converter: AWS::MarketplaceCatalog::Converters::Intent

    # The date and time, in ISO 8601 format (2018-02-27T13:45:22Z), the
    # request started.
    member start_time : ::String, "StartTime"

    # The date and time, in ISO 8601 format (2018-02-27T13:45:22Z), the
    # request transitioned to a terminal state. The change cannot transition
    # to a different state. Null if the request is not in a terminal state.
    member end_time : ::String, "EndTime"

    # The status of the change request.
    member status : (AWS::MarketplaceCatalog::ChangeStatus | ::String), "Status", converter: AWS::MarketplaceCatalog::Converters::ChangeStatus

    # Returned if the change set is in `FAILED` status. Can be either
    # `CLIENT_ERROR`, which means that there are issues with the request
    # (see the `ErrorDetailList`), or `SERVER_FAULT`, which means that there
    # is a problem in the system, and you should retry your request.
    member failure_code : (AWS::MarketplaceCatalog::FailureCode | ::String), "FailureCode", converter: AWS::MarketplaceCatalog::Converters::FailureCode

    # Returned if there is a failure on the change set, but that failure is
    # not related to any of the changes in the request.
    member failure_description : ::String, "FailureDescription"

    # An array of `ChangeSummary` objects.
    member change_set : ::Array(AWS::MarketplaceCatalog::ChangeSummary), "ChangeSet"

    define_shape_methods
  end

  class DescribeEntityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required. The catalog related to the request. Fixed value:
    # `AWSMarketplace`
    member catalog : ::String, "Catalog", ignore_serialize: true, required: true, http: {location: :query, wire: "catalog"}

    # **Required.**
    # Required. The unique ID of the entity to describe.
    member entity_id : ::String, "EntityId", ignore_serialize: true, required: true, http: {location: :query, wire: "entityId"}

    define_shape_methods
  end

  class DescribeEntityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The named type of the entity, in the format of `EntityType@Version`.
    member entity_type : ::String, "EntityType"

    # The identifier of the entity, in the format of `EntityId@RevisionId`.
    member entity_identifier : ::String, "EntityIdentifier"

    # The ARN associated to the unique identifier for the entity referenced
    # in this request.
    member entity_arn : ::String, "EntityArn"

    # The last modified date of the entity, in ISO 8601 format
    # (2018-02-27T13:45:22Z).
    member last_modified_date : ::String, "LastModifiedDate"

    # This stringified JSON object includes the details of the entity.
    member details : ::String, "Details"

    # The JSON value of the details specific to the entity.
    #
    # To download "DetailsDocument" shapes, see the
    # [Python](https://github.com/awslabs/aws-marketplace-catalog-api-shapes-for-python)
    # and
    # [Java](https://github.com/awslabs/aws-marketplace-catalog-api-shapes-for-java/tree/main)
    # shapes on GitHub.
    member details_document : ::AWS::Document, "DetailsDocument"

    define_shape_methods
  end

  # An entity contains data that describes your product, its supported
  # features, and how it can be used or launched by your customer.
  class Entity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of entity.
    member type_ : ::String, "Type", required: true

    # The identifier for the entity.
    member identifier : ::String, "Identifier"

    define_shape_methods
  end

  # An object that contains metadata and details about the entity.
  class EntityDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The entity type of the entity, in the format of `EntityType@Version`.
    member entity_type : ::String, "EntityType"

    # The Amazon Resource Name (ARN) of the entity.
    member entity_arn : ::String, "EntityArn"

    # The ID of the entity, in the format of `EntityId@RevisionId`.
    member entity_identifier : ::String, "EntityIdentifier"

    # The last time the entity was modified.
    member last_modified_date : ::String, "LastModifiedDate"

    # An object that contains all the details of the entity.
    member details_document : ::AWS::Document, "DetailsDocument"

    define_shape_methods
  end

  # An object that contains entity ID and the catalog in which the entity is
  # present.
  class EntityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the catalog the entity is present in. The only value at
    # this time is `AWSMarketplace`.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The ID of the entity.
    member entity_id : ::String, "EntityId", required: true

    define_shape_methods
  end

  # This object is a container for common summary information about the
  # entity. The summary doesn't contain the whole entity structure, but it
  # does contain information common across all entities.
  class EntitySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name for the entity. This value is not unique. It is defined by
    # the seller.
    member name : ::String, "Name"

    # The type of the entity.
    member entity_type : ::String, "EntityType"

    # The unique identifier for the entity.
    member entity_id : ::String, "EntityId"

    # The ARN associated with the unique identifier for the entity.
    member entity_arn : ::String, "EntityArn"

    # The last time the entity was published, using ISO 8601 format
    # (2018-02-27T13:45:22Z).
    member last_modified_date : ::String, "LastModifiedDate"

    # The visibility status of the entity to buyers. This value can be
    # `Public` (everyone can view the entity), `Limited` (the entity is
    # visible to limited accounts only), or `Restricted` (the entity was
    # published and then unpublished and only existing buyers can view it).
    member visibility : ::String, "Visibility"

    # An object that contains summary information about the AMI product.
    member ami_product_summary : AWS::MarketplaceCatalog::AmiProductSummary, "AmiProductSummary"

    # An object that contains summary information about the container
    # product.
    member container_product_summary : AWS::MarketplaceCatalog::ContainerProductSummary, "ContainerProductSummary"

    # An object that contains summary information about the data product.
    member data_product_summary : AWS::MarketplaceCatalog::DataProductSummary, "DataProductSummary"

    # An object that contains summary information about the SaaS product.
    member saa_s_product_summary : AWS::MarketplaceCatalog::SaaSProductSummary, "SaaSProductSummary"

    # An object that contains summary information about the offer.
    member offer_summary : AWS::MarketplaceCatalog::OfferSummary, "OfferSummary"

    # An object that contains summary information about the principal offer.
    member principal_offer_summary : AWS::MarketplaceCatalog::PrincipalOfferSummary, "PrincipalOfferSummary"

    # An object that contains summary information about the Resale
    # Authorization.
    member resale_authorization_summary : AWS::MarketplaceCatalog::ResaleAuthorizationSummary, "ResaleAuthorizationSummary"

    member machine_learning_product_summary : AWS::MarketplaceCatalog::MachineLearningProductSummary, "MachineLearningProductSummary"

    # An object that contains summary information about the offer set.
    member offer_set_summary : AWS::MarketplaceCatalog::OfferSetSummary, "OfferSetSummary"

    # An object that contains summary information about the express private
    # offer configuration.
    member express_private_offer_configuration_summary : AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationSummary, "ExpressPrivateOfferConfigurationSummary"

    # An object that contains summary information about the subsidiary
    # authorization, such as its status and authorized resource, when the
    # entity type is `SubsidiaryAuthorization`.
    member subsidiary_authorization_summary : AWS::MarketplaceCatalog::SubsidiaryAuthorizationSummary, "SubsidiaryAuthorizationSummary"

    define_shape_methods
  end

  # Object containing all the filter fields per entity type.
  module EntityTypeFilters
    module Readers
      define_variant_readers(
        {as_data_product_filters, Variants::DataProductFilters, AWS::MarketplaceCatalog::DataProductFilters},
        {as_saa_s_product_filters, Variants::SaaSProductFilters, AWS::MarketplaceCatalog::SaaSProductFilters},
        {as_ami_product_filters, Variants::AmiProductFilters, AWS::MarketplaceCatalog::AmiProductFilters},
        {as_offer_filters, Variants::OfferFilters, AWS::MarketplaceCatalog::OfferFilters},
        {as_principal_offer_filters, Variants::PrincipalOfferFilters, AWS::MarketplaceCatalog::PrincipalOfferFilters},
        {as_container_product_filters, Variants::ContainerProductFilters, AWS::MarketplaceCatalog::ContainerProductFilters},
        {as_resale_authorization_filters, Variants::ResaleAuthorizationFilters, AWS::MarketplaceCatalog::ResaleAuthorizationFilters},
        {as_machine_learning_product_filters, Variants::MachineLearningProductFilters, AWS::MarketplaceCatalog::MachineLearningProductFilters},
        {as_offer_set_filters, Variants::OfferSetFilters, AWS::MarketplaceCatalog::OfferSetFilters},
        {as_express_private_offer_configuration_filters, Variants::ExpressPrivateOfferConfigurationFilters, AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationFilters},
        {as_subsidiary_authorization_filters, Variants::SubsidiaryAuthorizationFilters, AWS::MarketplaceCatalog::SubsidiaryAuthorizationFilters},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A filter for data products.
      class DataProductFilters
        getter value : AWS::MarketplaceCatalog::DataProductFilters

        def initialize(@value : AWS::MarketplaceCatalog::DataProductFilters)
        end

        include Readers
        override_variant_reader(as_data_product_filters, AWS::MarketplaceCatalog::DataProductFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::DataProductFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A filter for SaaS products.
      class SaaSProductFilters
        getter value : AWS::MarketplaceCatalog::SaaSProductFilters

        def initialize(@value : AWS::MarketplaceCatalog::SaaSProductFilters)
        end

        include Readers
        override_variant_reader(as_saa_s_product_filters, AWS::MarketplaceCatalog::SaaSProductFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::SaaSProductFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A filter for AMI products.
      class AmiProductFilters
        getter value : AWS::MarketplaceCatalog::AmiProductFilters

        def initialize(@value : AWS::MarketplaceCatalog::AmiProductFilters)
        end

        include Readers
        override_variant_reader(as_ami_product_filters, AWS::MarketplaceCatalog::AmiProductFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::AmiProductFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A filter for offers.
      class OfferFilters
        getter value : AWS::MarketplaceCatalog::OfferFilters

        def initialize(@value : AWS::MarketplaceCatalog::OfferFilters)
        end

        include Readers
        override_variant_reader(as_offer_filters, AWS::MarketplaceCatalog::OfferFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::OfferFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A filter for principal offers.
      class PrincipalOfferFilters
        getter value : AWS::MarketplaceCatalog::PrincipalOfferFilters

        def initialize(@value : AWS::MarketplaceCatalog::PrincipalOfferFilters)
        end

        include Readers
        override_variant_reader(as_principal_offer_filters, AWS::MarketplaceCatalog::PrincipalOfferFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::PrincipalOfferFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A filter for container products.
      class ContainerProductFilters
        getter value : AWS::MarketplaceCatalog::ContainerProductFilters

        def initialize(@value : AWS::MarketplaceCatalog::ContainerProductFilters)
        end

        include Readers
        override_variant_reader(as_container_product_filters, AWS::MarketplaceCatalog::ContainerProductFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::ContainerProductFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A filter for Resale Authorizations.
      class ResaleAuthorizationFilters
        getter value : AWS::MarketplaceCatalog::ResaleAuthorizationFilters

        def initialize(@value : AWS::MarketplaceCatalog::ResaleAuthorizationFilters)
        end

        include Readers
        override_variant_reader(as_resale_authorization_filters, AWS::MarketplaceCatalog::ResaleAuthorizationFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::ResaleAuthorizationFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class MachineLearningProductFilters
        getter value : AWS::MarketplaceCatalog::MachineLearningProductFilters

        def initialize(@value : AWS::MarketplaceCatalog::MachineLearningProductFilters)
        end

        include Readers
        override_variant_reader(as_machine_learning_product_filters, AWS::MarketplaceCatalog::MachineLearningProductFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::MachineLearningProductFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A filter for offer sets.
      class OfferSetFilters
        getter value : AWS::MarketplaceCatalog::OfferSetFilters

        def initialize(@value : AWS::MarketplaceCatalog::OfferSetFilters)
        end

        include Readers
        override_variant_reader(as_offer_set_filters, AWS::MarketplaceCatalog::OfferSetFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::OfferSetFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A filter for express private offer configurations.
      class ExpressPrivateOfferConfigurationFilters
        getter value : AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationFilters

        def initialize(@value : AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationFilters)
        end

        include Readers
        override_variant_reader(as_express_private_offer_configuration_filters, AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A filter for subsidiary authorizations.
      class SubsidiaryAuthorizationFilters
        getter value : AWS::MarketplaceCatalog::SubsidiaryAuthorizationFilters

        def initialize(@value : AWS::MarketplaceCatalog::SubsidiaryAuthorizationFilters)
        end

        include Readers
        override_variant_reader(as_subsidiary_authorization_filters, AWS::MarketplaceCatalog::SubsidiaryAuthorizationFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::SubsidiaryAuthorizationFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DataProductFilters | Variants::SaaSProductFilters | Variants::AmiProductFilters | Variants::OfferFilters | Variants::PrincipalOfferFilters | Variants::ContainerProductFilters | Variants::ResaleAuthorizationFilters | Variants::MachineLearningProductFilters | Variants::OfferSetFilters | Variants::ExpressPrivateOfferConfigurationFilters | Variants::SubsidiaryAuthorizationFilters | Unknown

    define_variant_factories(
      {data_product_filters, DataProductFilters, AWS::MarketplaceCatalog::DataProductFilters},
      {saa_s_product_filters, SaaSProductFilters, AWS::MarketplaceCatalog::SaaSProductFilters},
      {ami_product_filters, AmiProductFilters, AWS::MarketplaceCatalog::AmiProductFilters},
      {offer_filters, OfferFilters, AWS::MarketplaceCatalog::OfferFilters},
      {principal_offer_filters, PrincipalOfferFilters, AWS::MarketplaceCatalog::PrincipalOfferFilters},
      {container_product_filters, ContainerProductFilters, AWS::MarketplaceCatalog::ContainerProductFilters},
      {resale_authorization_filters, ResaleAuthorizationFilters, AWS::MarketplaceCatalog::ResaleAuthorizationFilters},
      {machine_learning_product_filters, MachineLearningProductFilters, AWS::MarketplaceCatalog::MachineLearningProductFilters},
      {offer_set_filters, OfferSetFilters, AWS::MarketplaceCatalog::OfferSetFilters},
      {express_private_offer_configuration_filters, ExpressPrivateOfferConfigurationFilters, AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationFilters},
      {subsidiary_authorization_filters, SubsidiaryAuthorizationFilters, AWS::MarketplaceCatalog::SubsidiaryAuthorizationFilters},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "DataProductFilters"                      then Variants::DataProductFilters.new(pull)
                 when "SaaSProductFilters"                      then Variants::SaaSProductFilters.new(pull)
                 when "AmiProductFilters"                       then Variants::AmiProductFilters.new(pull)
                 when "OfferFilters"                            then Variants::OfferFilters.new(pull)
                 when "PrincipalOfferFilters"                   then Variants::PrincipalOfferFilters.new(pull)
                 when "ContainerProductFilters"                 then Variants::ContainerProductFilters.new(pull)
                 when "ResaleAuthorizationFilters"              then Variants::ResaleAuthorizationFilters.new(pull)
                 when "MachineLearningProductFilters"           then Variants::MachineLearningProductFilters.new(pull)
                 when "OfferSetFilters"                         then Variants::OfferSetFilters.new(pull)
                 when "ExpressPrivateOfferConfigurationFilters" then Variants::ExpressPrivateOfferConfigurationFilters.new(pull)
                 when "SubsidiaryAuthorizationFilters"          then Variants::SubsidiaryAuthorizationFilters.new(pull)
                 else                                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EntityTypeFilters",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EntityTypeFilters",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::DataProductFilters                      then "DataProductFilters"
              in Variants::SaaSProductFilters                      then "SaaSProductFilters"
              in Variants::AmiProductFilters                       then "AmiProductFilters"
              in Variants::OfferFilters                            then "OfferFilters"
              in Variants::PrincipalOfferFilters                   then "PrincipalOfferFilters"
              in Variants::ContainerProductFilters                 then "ContainerProductFilters"
              in Variants::ResaleAuthorizationFilters              then "ResaleAuthorizationFilters"
              in Variants::MachineLearningProductFilters           then "MachineLearningProductFilters"
              in Variants::OfferSetFilters                         then "OfferSetFilters"
              in Variants::ExpressPrivateOfferConfigurationFilters then "ExpressPrivateOfferConfigurationFilters"
              in Variants::SubsidiaryAuthorizationFilters          then "SubsidiaryAuthorizationFilters"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceCatalog::EntityTypeFilters::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MarketplaceCatalog::EntityTypeFilters.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceCatalog::EntityTypeFilters.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceCatalog::EntityTypeFilters.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceCatalog::EntityTypeFilters.to_json(__v, json) } }
        end
      end
    end
  end

  # Object containing all the sort fields per entity type.
  module EntityTypeSort
    module Readers
      define_variant_readers(
        {as_data_product_sort, Variants::DataProductSort, AWS::MarketplaceCatalog::DataProductSort},
        {as_saa_s_product_sort, Variants::SaaSProductSort, AWS::MarketplaceCatalog::SaaSProductSort},
        {as_ami_product_sort, Variants::AmiProductSort, AWS::MarketplaceCatalog::AmiProductSort},
        {as_offer_sort, Variants::OfferSort, AWS::MarketplaceCatalog::OfferSort},
        {as_principal_offer_sort, Variants::PrincipalOfferSort, AWS::MarketplaceCatalog::PrincipalOfferSort},
        {as_container_product_sort, Variants::ContainerProductSort, AWS::MarketplaceCatalog::ContainerProductSort},
        {as_resale_authorization_sort, Variants::ResaleAuthorizationSort, AWS::MarketplaceCatalog::ResaleAuthorizationSort},
        {as_machine_learning_product_sort, Variants::MachineLearningProductSort, AWS::MarketplaceCatalog::MachineLearningProductSort},
        {as_offer_set_sort, Variants::OfferSetSort, AWS::MarketplaceCatalog::OfferSetSort},
        {as_express_private_offer_configuration_sort, Variants::ExpressPrivateOfferConfigurationSort, AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationSort},
        {as_subsidiary_authorization_sort, Variants::SubsidiaryAuthorizationSort, AWS::MarketplaceCatalog::SubsidiaryAuthorizationSort},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A sort for data products.
      class DataProductSort
        getter value : AWS::MarketplaceCatalog::DataProductSort

        def initialize(@value : AWS::MarketplaceCatalog::DataProductSort)
        end

        include Readers
        override_variant_reader(as_data_product_sort, AWS::MarketplaceCatalog::DataProductSort)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::DataProductSort.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A sort for SaaS products.
      class SaaSProductSort
        getter value : AWS::MarketplaceCatalog::SaaSProductSort

        def initialize(@value : AWS::MarketplaceCatalog::SaaSProductSort)
        end

        include Readers
        override_variant_reader(as_saa_s_product_sort, AWS::MarketplaceCatalog::SaaSProductSort)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::SaaSProductSort.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A sort for AMI products.
      class AmiProductSort
        getter value : AWS::MarketplaceCatalog::AmiProductSort

        def initialize(@value : AWS::MarketplaceCatalog::AmiProductSort)
        end

        include Readers
        override_variant_reader(as_ami_product_sort, AWS::MarketplaceCatalog::AmiProductSort)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::AmiProductSort.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A sort for offers.
      class OfferSort
        getter value : AWS::MarketplaceCatalog::OfferSort

        def initialize(@value : AWS::MarketplaceCatalog::OfferSort)
        end

        include Readers
        override_variant_reader(as_offer_sort, AWS::MarketplaceCatalog::OfferSort)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::OfferSort.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A sort for principal offers.
      class PrincipalOfferSort
        getter value : AWS::MarketplaceCatalog::PrincipalOfferSort

        def initialize(@value : AWS::MarketplaceCatalog::PrincipalOfferSort)
        end

        include Readers
        override_variant_reader(as_principal_offer_sort, AWS::MarketplaceCatalog::PrincipalOfferSort)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::PrincipalOfferSort.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A sort for container products.
      class ContainerProductSort
        getter value : AWS::MarketplaceCatalog::ContainerProductSort

        def initialize(@value : AWS::MarketplaceCatalog::ContainerProductSort)
        end

        include Readers
        override_variant_reader(as_container_product_sort, AWS::MarketplaceCatalog::ContainerProductSort)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::ContainerProductSort.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A sort for Resale Authorizations.
      class ResaleAuthorizationSort
        getter value : AWS::MarketplaceCatalog::ResaleAuthorizationSort

        def initialize(@value : AWS::MarketplaceCatalog::ResaleAuthorizationSort)
        end

        include Readers
        override_variant_reader(as_resale_authorization_sort, AWS::MarketplaceCatalog::ResaleAuthorizationSort)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::ResaleAuthorizationSort.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class MachineLearningProductSort
        getter value : AWS::MarketplaceCatalog::MachineLearningProductSort

        def initialize(@value : AWS::MarketplaceCatalog::MachineLearningProductSort)
        end

        include Readers
        override_variant_reader(as_machine_learning_product_sort, AWS::MarketplaceCatalog::MachineLearningProductSort)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::MachineLearningProductSort.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A sort for offer sets.
      class OfferSetSort
        getter value : AWS::MarketplaceCatalog::OfferSetSort

        def initialize(@value : AWS::MarketplaceCatalog::OfferSetSort)
        end

        include Readers
        override_variant_reader(as_offer_set_sort, AWS::MarketplaceCatalog::OfferSetSort)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::OfferSetSort.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A sort for express private offer configurations.
      class ExpressPrivateOfferConfigurationSort
        getter value : AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationSort

        def initialize(@value : AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationSort)
        end

        include Readers
        override_variant_reader(as_express_private_offer_configuration_sort, AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationSort)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationSort.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A sort for subsidiary authorizations.
      class SubsidiaryAuthorizationSort
        getter value : AWS::MarketplaceCatalog::SubsidiaryAuthorizationSort

        def initialize(@value : AWS::MarketplaceCatalog::SubsidiaryAuthorizationSort)
        end

        include Readers
        override_variant_reader(as_subsidiary_authorization_sort, AWS::MarketplaceCatalog::SubsidiaryAuthorizationSort)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::SubsidiaryAuthorizationSort.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DataProductSort | Variants::SaaSProductSort | Variants::AmiProductSort | Variants::OfferSort | Variants::PrincipalOfferSort | Variants::ContainerProductSort | Variants::ResaleAuthorizationSort | Variants::MachineLearningProductSort | Variants::OfferSetSort | Variants::ExpressPrivateOfferConfigurationSort | Variants::SubsidiaryAuthorizationSort | Unknown

    define_variant_factories(
      {data_product_sort, DataProductSort, AWS::MarketplaceCatalog::DataProductSort},
      {saa_s_product_sort, SaaSProductSort, AWS::MarketplaceCatalog::SaaSProductSort},
      {ami_product_sort, AmiProductSort, AWS::MarketplaceCatalog::AmiProductSort},
      {offer_sort, OfferSort, AWS::MarketplaceCatalog::OfferSort},
      {principal_offer_sort, PrincipalOfferSort, AWS::MarketplaceCatalog::PrincipalOfferSort},
      {container_product_sort, ContainerProductSort, AWS::MarketplaceCatalog::ContainerProductSort},
      {resale_authorization_sort, ResaleAuthorizationSort, AWS::MarketplaceCatalog::ResaleAuthorizationSort},
      {machine_learning_product_sort, MachineLearningProductSort, AWS::MarketplaceCatalog::MachineLearningProductSort},
      {offer_set_sort, OfferSetSort, AWS::MarketplaceCatalog::OfferSetSort},
      {express_private_offer_configuration_sort, ExpressPrivateOfferConfigurationSort, AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationSort},
      {subsidiary_authorization_sort, SubsidiaryAuthorizationSort, AWS::MarketplaceCatalog::SubsidiaryAuthorizationSort},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "DataProductSort"                      then Variants::DataProductSort.new(pull)
                 when "SaaSProductSort"                      then Variants::SaaSProductSort.new(pull)
                 when "AmiProductSort"                       then Variants::AmiProductSort.new(pull)
                 when "OfferSort"                            then Variants::OfferSort.new(pull)
                 when "PrincipalOfferSort"                   then Variants::PrincipalOfferSort.new(pull)
                 when "ContainerProductSort"                 then Variants::ContainerProductSort.new(pull)
                 when "ResaleAuthorizationSort"              then Variants::ResaleAuthorizationSort.new(pull)
                 when "MachineLearningProductSort"           then Variants::MachineLearningProductSort.new(pull)
                 when "OfferSetSort"                         then Variants::OfferSetSort.new(pull)
                 when "ExpressPrivateOfferConfigurationSort" then Variants::ExpressPrivateOfferConfigurationSort.new(pull)
                 when "SubsidiaryAuthorizationSort"          then Variants::SubsidiaryAuthorizationSort.new(pull)
                 else                                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EntityTypeSort",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EntityTypeSort",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::DataProductSort                      then "DataProductSort"
              in Variants::SaaSProductSort                      then "SaaSProductSort"
              in Variants::AmiProductSort                       then "AmiProductSort"
              in Variants::OfferSort                            then "OfferSort"
              in Variants::PrincipalOfferSort                   then "PrincipalOfferSort"
              in Variants::ContainerProductSort                 then "ContainerProductSort"
              in Variants::ResaleAuthorizationSort              then "ResaleAuthorizationSort"
              in Variants::MachineLearningProductSort           then "MachineLearningProductSort"
              in Variants::OfferSetSort                         then "OfferSetSort"
              in Variants::ExpressPrivateOfferConfigurationSort then "ExpressPrivateOfferConfigurationSort"
              in Variants::SubsidiaryAuthorizationSort          then "SubsidiaryAuthorizationSort"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceCatalog::EntityTypeSort::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MarketplaceCatalog::EntityTypeSort.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceCatalog::EntityTypeSort.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceCatalog::EntityTypeSort.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceCatalog::EntityTypeSort.to_json(__v, json) } }
        end
      end
    end
  end

  # Details about the error.
  class ErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code that identifies the type of error.
    member error_code : ::String, "ErrorCode"

    # The message for the error.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # A name-value pair that identifies the resource or attribute that a
  # `ControlError` applies to.
  class ErrorScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource field the error applies to (for example,
    # `AMI_ID`, `FILE_PATH`, or `PACKAGE_NAME`).
    member name : ::String, "Name"

    # The value of the resource field the error applies to.
    member value : ::String, "Value"

    define_shape_methods
  end

  # The filter for the `EntityId` of an express private offer configuration.
  class ExpressPrivateOfferConfigurationEntityIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of `EntityId` values to filter on.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # The filter fields for the express private offer configuration entity.
  class ExpressPrivateOfferConfigurationFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # You can filter on the `EntityId` of an express private offer
    # configuration.
    member entity_id : AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationEntityIdFilter, "EntityId"

    # You can filter on the `ProductId` of an express private offer
    # configuration.
    member product_id : AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationProductIdFilter, "ProductId"

    # The state of the express private offer configuration to filter on.
    # Valid values are the following:
    #
    # - `ACTIVE` – The configuration is active and you can use it to
    #   generate offers.
    # - `INACTIVE` – The configuration is deprecated or deleted.
    member state : AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationStateFilter, "State"

    define_shape_methods
  end

  # The filter for the `ProductId` of an express private offer
  # configuration.
  class ExpressPrivateOfferConfigurationProductIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of `ProductId` values to filter on.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # The sort fields for express private offer configurations.
  class ExpressPrivateOfferConfigurationSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The field to sort by. Valid values are `EntityId`, `LastModifiedDate`,
    # `ProductId`, and `State`.
    member sort_by : (AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationSortBy | ::String), "SortBy", converter: AWS::MarketplaceCatalog::Converters::ExpressPrivateOfferConfigurationSortBy

    # The sorting order. Valid values are `ASCENDING` and `DESCENDING`.
    member sort_order : (AWS::MarketplaceCatalog::SortOrder | ::String), "SortOrder", converter: AWS::MarketplaceCatalog::Converters::SortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationSortBy, ExpressPrivateOfferConfigurationSortBy,
    {EntityId, "EntityId", ""},
    {LastModifiedDate, "LastModifiedDate", ""},
    {ProductId, "ProductId", ""},
    {State, "State", ""},
  )

  # The filter for the `State` of an express private offer configuration.
  class ExpressPrivateOfferConfigurationStateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of `State` values to filter on. Valid values are `ACTIVE` and
    # `INACTIVE`.
    member value_list : ::Array((AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationStateString | ::String)), "ValueList", converter: ::JSON::ArrayConverter(AWS::MarketplaceCatalog::Converters::ExpressPrivateOfferConfigurationStateString)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationStateString, ExpressPrivateOfferConfigurationStateString,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # Summarized information about an express private offer configuration.
  class ExpressPrivateOfferConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The product ID associated with the express private offer
    # configuration.
    member product_id : ::String, "ProductId"

    # The state of the express private offer configuration. Valid values are
    # the following:
    #
    # - `ACTIVE` – The configuration is active and you can use it to
    #   generate offers.
    # - `INACTIVE` – The configuration is deprecated or deleted.
    member state : (AWS::MarketplaceCatalog::ExpressPrivateOfferConfigurationStateString | ::String), "State", converter: AWS::MarketplaceCatalog::Converters::ExpressPrivateOfferConfigurationStateString

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::FailureCode, FailureCode,
    {ClientError, "CLIENT_ERROR", ""},
    {ServerFault, "SERVER_FAULT", ""},
  )

  # A recommended AWS Marketplace feature for a listing.
  class FeatureRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The feature that is recommended. Valid values are
    # `REQUEST_PRIVATE_OFFER`, `REQUEST_A_DEMO`, `PROMOTIONAL_MEDIA`,
    # `FREE_TRIAL`, and `QUICK_LAUNCH`.
    member feature_id : (AWS::MarketplaceCatalog::RecommendedFeatureId | ::String), "FeatureId", converter: AWS::MarketplaceCatalog::Converters::RecommendedFeatureId, required: true

    # **Required.**
    # What you should do. It might contain a link to the console.
    member action : ::String, "Action", required: true

    # **Required.**
    # Why the feature is recommended.
    member rationale : ::String, "Rationale", required: true

    # **Required.**
    # How much the recommendation blocks the listing. Valid values are
    # `BLOCKING` and `ADVISORY`.
    member severity : (AWS::MarketplaceCatalog::RecommendationSeverity | ::String), "Severity", converter: AWS::MarketplaceCatalog::Converters::RecommendationSeverity, required: true

    # **Required.**
    # Whether the listing has the feature. Valid values are:
    #
    # - `PASS` - The listing already has the feature.
    # - `FAIL` - The feature is one to turn on.
    member status : (AWS::MarketplaceCatalog::RecommendedFeatureStatus | ::String), "Status", converter: AWS::MarketplaceCatalog::Converters::RecommendedFeatureStatus, required: true

    define_shape_methods
  end

  # The feature recommendations for a listing, for a product or a solution.
  class FeatureRecommendations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The recommended features, in ranked order. The list has at most one
    # entry for each feature and up to 5 entries.
    member recommendations : ::Array(AWS::MarketplaceCatalog::FeatureRecommendation), "Recommendations", required: true

    define_shape_methods
  end

  # A filter object, used to optionally filter results from calls to the
  # `ListEntities` and `ListChangeSets` actions.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # For `ListEntities`, the supported value for this is an `EntityId`.
    #
    # For `ListChangeSets`, the supported values are as follows:
    member name : ::String, "Name"

    # `ListEntities` - This is a list of unique `EntityId`s.
    #
    # `ListChangeSets` - The supported filter names and associated
    # `ValueList`s is as follows:
    #
    # - `ChangeSetName` - The supported `ValueList` is a list of non-unique
    #   `ChangeSetName`s. These are defined when you call the
    #   `StartChangeSet` action.
    # - `Status` - The supported `ValueList` is a list of statuses for all
    #   change set requests.
    # - `EntityId` - The supported `ValueList` is a list of unique
    #   `EntityId`s.
    # - `BeforeStartTime` - The supported `ValueList` is a list of all
    #   change sets that started before the filter value.
    # - `AfterStartTime` - The supported `ValueList` is a list of all change
    #   sets that started after the filter value.
    # - `BeforeEndTime` - The supported `ValueList` is a list of all change
    #   sets that ended before the filter value.
    # - `AfterEndTime` - The supported `ValueList` is a list of all change
    #   sets that ended after the filter value.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # A question that you can answer to get a better recommendation, and the
  # reason that it's asked.
  class FollowUpQuestion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The question to answer.
    member question : ::String, "Question", required: true

    # **Required.**
    # Why the question is asked.
    member justification : ::String, "Justification", required: true

    define_shape_methods
  end

  # Framework-specific filters used to scope `ListAssessments` results. Set
  # exactly one member, corresponding to the framework you want to filter by.
  module FrameworkFilters
    module Readers
      define_variant_readers(
        {as_ami_security_filters, Variants::AMISecurityFilters, AWS::MarketplaceCatalog::AMISecurityFilters},
        {as_container_security_filters, Variants::ContainerSecurityFilters, AWS::MarketplaceCatalog::ContainerSecurityFilters},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Filters that apply to assessments performed against the AMI Security
      # framework.
      class AMISecurityFilters
        getter value : AWS::MarketplaceCatalog::AMISecurityFilters

        def initialize(@value : AWS::MarketplaceCatalog::AMISecurityFilters)
        end

        include Readers
        override_variant_reader(as_ami_security_filters, AWS::MarketplaceCatalog::AMISecurityFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::AMISecurityFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filters that apply to assessments performed against the Container
      # Security framework.
      class ContainerSecurityFilters
        getter value : AWS::MarketplaceCatalog::ContainerSecurityFilters

        def initialize(@value : AWS::MarketplaceCatalog::ContainerSecurityFilters)
        end

        include Readers
        override_variant_reader(as_container_security_filters, AWS::MarketplaceCatalog::ContainerSecurityFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::ContainerSecurityFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AMISecurityFilters | Variants::ContainerSecurityFilters | Unknown

    define_variant_factories(
      {ami_security_filters, AMISecurityFilters, AWS::MarketplaceCatalog::AMISecurityFilters},
      {container_security_filters, ContainerSecurityFilters, AWS::MarketplaceCatalog::ContainerSecurityFilters},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "AMISecurityFilters"       then Variants::AMISecurityFilters.new(pull)
                 when "ContainerSecurityFilters" then Variants::ContainerSecurityFilters.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FrameworkFilters",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FrameworkFilters",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::AMISecurityFilters       then "AMISecurityFilters"
              in Variants::ContainerSecurityFilters then "ContainerSecurityFilters"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceCatalog::FrameworkFilters::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MarketplaceCatalog::FrameworkFilters.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceCatalog::FrameworkFilters.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceCatalog::FrameworkFilters.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceCatalog::FrameworkFilters.to_json(__v, json) } }
        end
      end
    end
  end

  # The framework-specific details of the assessed resource. Exactly one
  # member is set, corresponding to the framework that was assessed.
  module FrameworkSummary
    module Readers
      define_variant_readers(
        {as_ami_security_summary, Variants::AMISecuritySummary, AWS::MarketplaceCatalog::AMISecuritySummary},
        {as_container_security_summary, Variants::ContainerSecuritySummary, AWS::MarketplaceCatalog::ContainerSecuritySummary},
        {as_listing_quality_summary, Variants::ListingQualitySummary, AWS::MarketplaceCatalog::ListingQualitySummary},
        {as_listing_recommendations_summary, Variants::ListingRecommendationsSummary, AWS::MarketplaceCatalog::ListingRecommendationsSummary},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The details of the resource assessed under the AMI Security framework.
      class AMISecuritySummary
        getter value : AWS::MarketplaceCatalog::AMISecuritySummary

        def initialize(@value : AWS::MarketplaceCatalog::AMISecuritySummary)
        end

        include Readers
        override_variant_reader(as_ami_security_summary, AWS::MarketplaceCatalog::AMISecuritySummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::AMISecuritySummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The details of the resource assessed under the Container Security
      # framework.
      class ContainerSecuritySummary
        getter value : AWS::MarketplaceCatalog::ContainerSecuritySummary

        def initialize(@value : AWS::MarketplaceCatalog::ContainerSecuritySummary)
        end

        include Readers
        override_variant_reader(as_container_security_summary, AWS::MarketplaceCatalog::ContainerSecuritySummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::ContainerSecuritySummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The details of the resource assessed under the Listing Quality
      # framework.
      class ListingQualitySummary
        getter value : AWS::MarketplaceCatalog::ListingQualitySummary

        def initialize(@value : AWS::MarketplaceCatalog::ListingQualitySummary)
        end

        include Readers
        override_variant_reader(as_listing_quality_summary, AWS::MarketplaceCatalog::ListingQualitySummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::ListingQualitySummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The details of the resource assessed under the Listing Recommendations
      # framework.
      class ListingRecommendationsSummary
        getter value : AWS::MarketplaceCatalog::ListingRecommendationsSummary

        def initialize(@value : AWS::MarketplaceCatalog::ListingRecommendationsSummary)
        end

        include Readers
        override_variant_reader(as_listing_recommendations_summary, AWS::MarketplaceCatalog::ListingRecommendationsSummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::ListingRecommendationsSummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AMISecuritySummary | Variants::ContainerSecuritySummary | Variants::ListingQualitySummary | Variants::ListingRecommendationsSummary | Unknown

    define_variant_factories(
      {ami_security_summary, AMISecuritySummary, AWS::MarketplaceCatalog::AMISecuritySummary},
      {container_security_summary, ContainerSecuritySummary, AWS::MarketplaceCatalog::ContainerSecuritySummary},
      {listing_quality_summary, ListingQualitySummary, AWS::MarketplaceCatalog::ListingQualitySummary},
      {listing_recommendations_summary, ListingRecommendationsSummary, AWS::MarketplaceCatalog::ListingRecommendationsSummary},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "AMISecuritySummary"            then Variants::AMISecuritySummary.new(pull)
                 when "ContainerSecuritySummary"      then Variants::ContainerSecuritySummary.new(pull)
                 when "ListingQualitySummary"         then Variants::ListingQualitySummary.new(pull)
                 when "ListingRecommendationsSummary" then Variants::ListingRecommendationsSummary.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FrameworkSummary",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FrameworkSummary",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::AMISecuritySummary            then "AMISecuritySummary"
              in Variants::ContainerSecuritySummary      then "ContainerSecuritySummary"
              in Variants::ListingQualitySummary         then "ListingQualitySummary"
              in Variants::ListingRecommendationsSummary then "ListingRecommendationsSummary"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceCatalog::FrameworkSummary::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MarketplaceCatalog::FrameworkSummary.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceCatalog::FrameworkSummary.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceCatalog::FrameworkSummary.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceCatalog::FrameworkSummary.to_json(__v, json) } }
        end
      end
    end
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the entity resource that is
    # associated with the resource policy.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policy document to set; formatted in JSON.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::Intent, Intent,
    {Validate, "VALIDATE", ""},
    {Apply, "APPLY", ""},
  )

  struct InternalServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There was an internal service exception.
  #
  # HTTP status code: 500
  class InternalServiceException < ServiceError
    json_error InternalServiceExceptionPayload, message: message, message_key: "Message"
  end

  class ListAssessmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The catalog related to the request. Fixed value: `AWSMarketplace`
    member catalog : ::String, "Catalog", required: true

    # The unique identifier of a framework. When specified, only assessments
    # performed against this framework are returned. For example,
    # `AMISecurity`. Required when you use `EntityIds` in
    # `AssessmentTargetFilter`.
    member framework_id : ::String, "FrameworkId"

    # Filters the list of assessments to those performed against a specific
    # entity or change set.
    member assessment_target_filter : AWS::MarketplaceCatalog::AssessmentTargetFilter, "AssessmentTargetFilter"

    # Framework-specific filters. Set exactly one member to filter results
    # to assessments performed against that framework.
    member framework_filters : AWS::MarketplaceCatalog::FrameworkFilters::Type, "FrameworkFilters", converter: AWS::MarketplaceCatalog::FrameworkFilters

    # Specifies the upper limit of the elements on a single page. If a value
    # isn't provided, the default value is 20. Valid values range from 1 to
    # 100.
    member max_results : ::Int32, "MaxResults"

    # The value of the next token, if it exists. `null` if there are no more
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAssessmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `AssessmentSummary` objects.
    member assessment_summary_list : ::Array(AWS::MarketplaceCatalog::AssessmentSummary), "AssessmentSummaryList"

    # The value of the next token, if it exists. `null` if there are no more
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListChangeSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The catalog related to the request. Fixed value: `AWSMarketplace`
    member catalog : ::String, "Catalog", required: true

    # An array of filter objects.
    member filter_list : ::Array(AWS::MarketplaceCatalog::Filter), "FilterList"

    # An object that contains two attributes, `SortBy` and `SortOrder`.
    member sort : AWS::MarketplaceCatalog::Sort, "Sort"

    # The maximum number of results returned by a single call. This value
    # must be provided in the next call to retrieve the next set of results.
    # By default, this value is 20.
    member max_results : ::Int32, "MaxResults"

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListChangeSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Array of `ChangeSetSummaryListItem` objects.
    member change_set_summary_list : ::Array(AWS::MarketplaceCatalog::ChangeSetSummaryListItem), "ChangeSetSummaryList"

    # The value of the next token, if it exists. Null if there are no more
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEntitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The catalog related to the request. Fixed value: `AWSMarketplace`
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The type of entities to retrieve. Valid values are: `AmiProduct`,
    # `ContainerProduct`, `DataProduct`, `SaaSProduct`, `ProcurementPolicy`,
    # `Experience`, `Audience`, `BrandingSettings`, `Offer`, `OfferSet`,
    # `Seller`, `ResaleAuthorization`, `Solution`,
    # `SubsidiaryAuthorization`.
    member entity_type : ::String, "EntityType", required: true

    # An array of filter objects. Each filter object contains two
    # attributes, `filterName` and `filterValues`.
    member filter_list : ::Array(AWS::MarketplaceCatalog::Filter), "FilterList"

    # An object that contains two attributes, `SortBy` and `SortOrder`.
    member sort : AWS::MarketplaceCatalog::Sort, "Sort"

    # The value of the next token, if it exists. Null if there are no more
    # results.
    member next_token : ::String, "NextToken"

    # Specifies the upper limit of the elements on a single page. If a value
    # isn't provided, the default value is 20.
    member max_results : ::Int32, "MaxResults"

    # Filters the returned set of entities based on their owner. The default
    # is `SELF`. To list entities shared with you through AWS Resource
    # Access Manager (AWS RAM), set to `SHARED`. Entities shared through the
    # AWS Marketplace Catalog API `PutResourcePolicy` operation can't be
    # discovered through the `SHARED` parameter.
    member ownership_type : (AWS::MarketplaceCatalog::OwnershipType | ::String), "OwnershipType", converter: AWS::MarketplaceCatalog::Converters::OwnershipType

    # A Union object containing filter shapes for all `EntityType`s. Each
    # `EntityTypeFilter` shape will have filters applicable for that
    # `EntityType` that can be used to search or filter entities.
    member entity_type_filters : AWS::MarketplaceCatalog::EntityTypeFilters::Type, "EntityTypeFilters", converter: AWS::MarketplaceCatalog::EntityTypeFilters

    # A Union object containing `Sort` shapes for all `EntityType`s. Each
    # `EntityTypeSort` shape will have `SortBy` and `SortOrder` applicable
    # for fields on that `EntityType`. This can be used to sort the results
    # of the filter query.
    member entity_type_sort : AWS::MarketplaceCatalog::EntityTypeSort::Type, "EntityTypeSort", converter: AWS::MarketplaceCatalog::EntityTypeSort

    define_shape_methods
  end

  class ListEntitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Array of `EntitySummary` objects.
    member entity_summary_list : ::Array(AWS::MarketplaceCatalog::EntitySummary), "EntitySummaryList"

    # The value of the next token if it exists. Null if there is no more
    # result.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required. The Amazon Resource Name (ARN) associated with the resource
    # you want to list tags on.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Required. The ARN associated with the resource you want to list tags
    # on.
    member resource_arn : ::String, "ResourceArn"

    # Required. A list of objects specifying each key name and value. Number
    # of objects allowed: 1-50.
    member tags : ::Array(AWS::MarketplaceCatalog::Tag), "Tags"

    define_shape_methods
  end

  # A recommended case study.
  class ListingCaseStudy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the case study entity. Identify a case study by this ID and
    # not by `Title`, which you can edit.
    member id : ::String, "Id", required: true

    # **Required.**
    # The title of the case study.
    member title : ::String, "Title", required: true

    # **Required.**
    # Why this case study was selected.
    member rationale : ::String, "Rationale", required: true

    define_shape_methods
  end

  # One row of the checklist of criteria for a listing field. A row is
  # either a criterion that the field already meets or advice for a
  # criterion that it doesn't.
  class ListingFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # What you should do to meet the criterion.
    member action : ::String, "Action", required: true

    # **Required.**
    # What the criterion asks for. The text is the same for every listing.
    # The reasoning for a specific listing is in the rationale of the
    # alternatives.
    member description : ::String, "Description", required: true

    # **Required.**
    # How much the criterion blocks the listing. It is set on every row. For
    # a row with a status of `PASS`, it is the weight of a criterion that is
    # already met. Valid values are `BLOCKING` and `ADVISORY`.
    member severity : (AWS::MarketplaceCatalog::RecommendationSeverity | ::String), "Severity", converter: AWS::MarketplaceCatalog::Converters::RecommendationSeverity, required: true

    # **Required.**
    # The result for the criterion. Valid values are:
    #
    # - `PASS` - The criterion is met and no action is needed.
    # - `FAIL` - The criterion isn't met or wasn't scored.
    #
    # This value is different from the status of the content recommendation.
    member status : (AWS::MarketplaceCatalog::ListingFindingStatus | ::String), "Status", converter: AWS::MarketplaceCatalog::Converters::ListingFindingStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::ListingFindingStatus, ListingFindingStatus,
    {Pass, "PASS", ""},
    {Fail, "FAIL", ""},
  )

  # The details of the resource assessed under the Listing Quality
  # framework.
  class ListingQualitySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The quality tier of the listing. Valid values are `NEEDS_IMPROVEMENT`,
    # `BASIC`, `STRONG`, and `EXCELLENT`.
    member tier : (AWS::MarketplaceCatalog::ListingQualityTier | ::String), "Tier", converter: AWS::MarketplaceCatalog::Converters::ListingQualityTier, required: true

    # The revision of the entity that the tier was evaluated against. To
    # check whether the tier is out of date, compare this value with the
    # current revision of the entity.
    member entity_revision : ::String, "EntityRevision"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::ListingQualityTier, ListingQualityTier,
    {NeedsImprovement, "NEEDS_IMPROVEMENT", ""},
    {Basic, "BASIC", ""},
    {Strong, "STRONG", ""},
    {Excellent, "EXCELLENT", ""},
  )

  # The recommendations that a listing recommendations control produced.
  # Exactly one member is set, corresponding to the control: content
  # recommendations for a product, content recommendations for a solution, or
  # feature recommendations.
  module ListingRecommendations
    module Readers
      define_variant_readers(
        {as_product_content_recommendations, Variants::ProductContentRecommendations, AWS::MarketplaceCatalog::ProductContentRecommendations},
        {as_solution_content_recommendations, Variants::SolutionContentRecommendations, AWS::MarketplaceCatalog::SolutionContentRecommendations},
        {as_feature_recommendations, Variants::FeatureRecommendations, AWS::MarketplaceCatalog::FeatureRecommendations},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The content recommendations for a product listing.
      class ProductContentRecommendations
        getter value : AWS::MarketplaceCatalog::ProductContentRecommendations

        def initialize(@value : AWS::MarketplaceCatalog::ProductContentRecommendations)
        end

        include Readers
        override_variant_reader(as_product_content_recommendations, AWS::MarketplaceCatalog::ProductContentRecommendations)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::ProductContentRecommendations.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The content recommendations for a solution listing.
      class SolutionContentRecommendations
        getter value : AWS::MarketplaceCatalog::SolutionContentRecommendations

        def initialize(@value : AWS::MarketplaceCatalog::SolutionContentRecommendations)
        end

        include Readers
        override_variant_reader(as_solution_content_recommendations, AWS::MarketplaceCatalog::SolutionContentRecommendations)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::SolutionContentRecommendations.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The recommendations for AWS Marketplace features to use with the
      # listing, for a product or a solution.
      class FeatureRecommendations
        getter value : AWS::MarketplaceCatalog::FeatureRecommendations

        def initialize(@value : AWS::MarketplaceCatalog::FeatureRecommendations)
        end

        include Readers
        override_variant_reader(as_feature_recommendations, AWS::MarketplaceCatalog::FeatureRecommendations)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceCatalog::FeatureRecommendations.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ProductContentRecommendations | Variants::SolutionContentRecommendations | Variants::FeatureRecommendations | Unknown

    define_variant_factories(
      {product_content_recommendations, ProductContentRecommendations, AWS::MarketplaceCatalog::ProductContentRecommendations},
      {solution_content_recommendations, SolutionContentRecommendations, AWS::MarketplaceCatalog::SolutionContentRecommendations},
      {feature_recommendations, FeatureRecommendations, AWS::MarketplaceCatalog::FeatureRecommendations},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "ProductContentRecommendations"  then Variants::ProductContentRecommendations.new(pull)
                 when "SolutionContentRecommendations" then Variants::SolutionContentRecommendations.new(pull)
                 when "FeatureRecommendations"         then Variants::FeatureRecommendations.new(pull)
                 else                                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ListingRecommendations",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ListingRecommendations",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::ProductContentRecommendations  then "ProductContentRecommendations"
              in Variants::SolutionContentRecommendations then "SolutionContentRecommendations"
              in Variants::FeatureRecommendations         then "FeatureRecommendations"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceCatalog::ListingRecommendations::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::MarketplaceCatalog::ListingRecommendations.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceCatalog::ListingRecommendations.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceCatalog::ListingRecommendations.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceCatalog::ListingRecommendations.to_json(__v, json) } }
        end
      end
    end
  end

  # The details of the resource assessed under the Listing Recommendations
  # framework.
  class ListingRecommendationsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The quality tier of the listing. Valid values are `NEEDS_IMPROVEMENT`,
    # `BASIC`, `STRONG`, and `EXCELLENT`.
    member tier : (AWS::MarketplaceCatalog::ListingQualityTier | ::String), "Tier", converter: AWS::MarketplaceCatalog::Converters::ListingQualityTier, required: true

    # The revision of the entity that the recommendations were generated
    # against. To check whether the recommendations are out of date, compare
    # this value with the current revision of the entity.
    member entity_revision : ::String, "EntityRevision"

    define_shape_methods
  end

  # A use case from the AWS Marketplace use case taxonomy.
  class ListingUseCase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the use case.
    member id : ::String, "Id", required: true

    # **Required.**
    # The rank of the use case. A rank of 1 is the strongest match. Valid
    # values range from 1 to 5.
    member rank : ::Int32, "Rank", required: true

    # **Required.**
    # The name of the use case.
    member name : ::String, "Name", required: true

    # **Required.**
    # The group of the use case in the taxonomy.
    member group : ::String, "Group", required: true

    # **Required.**
    # The subgroup of the use case in the taxonomy.
    member subgroup : ::String, "Subgroup", required: true

    # **Required.**
    # Why this use case is recommended.
    member rationale : ::String, "Rationale", required: true

    # How the solution serves the use case.
    member use_case_details : ::String, "UseCaseDetails"

    define_shape_methods
  end

  # The filter for machine learning product entity IDs.
  class MachineLearningProductEntityIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of entity IDs to filter by. The operation returns machine
    # learning products with entity IDs that match the values in this list.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # The filters that you can use with the ListEntities operation to filter
  # machine learning products. You can filter by `EntityId`,
  # `astModifiedDate`, `ProductTitle`, and `Visibility`.
  class MachineLearningProductFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter machine learning products by their entity IDs.
    member entity_id : AWS::MarketplaceCatalog::MachineLearningProductEntityIdFilter, "EntityId"

    # Filter machine learning products by their last modified date.
    member last_modified_date : AWS::MarketplaceCatalog::MachineLearningProductLastModifiedDateFilter, "LastModifiedDate"

    # Filter machine learning products by their product titles.
    member product_title : AWS::MarketplaceCatalog::MachineLearningProductTitleFilter, "ProductTitle"

    # Filter machine learning products by their visibility status.
    member visibility : AWS::MarketplaceCatalog::MachineLearningProductVisibilityFilter, "Visibility"

    define_shape_methods
  end

  # The filter for machine learning product last modified date.
  class MachineLearningProductLastModifiedDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A date range to filter by. The operation returns machine learning
    # products with last modified dates that fall within this range.
    member date_range : AWS::MarketplaceCatalog::MachineLearningProductLastModifiedDateFilterDateRange, "DateRange"

    define_shape_methods
  end

  # A date range for filtering machine learning products by their last
  # modified date.
  class MachineLearningProductLastModifiedDateFilterDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The start date (inclusive) of the date range. The operation returns
    # machine learning products with last modified dates on or after this
    # date.
    member after_value : ::String, "AfterValue"

    # The end date (inclusive) of the date range. The operation returns
    # machine learning products with last modified dates on or before this
    # date.
    member before_value : ::String, "BeforeValue"

    define_shape_methods
  end

  # The sort options for machine learning products.
  class MachineLearningProductSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The field to sort by. Valid values: `EntityId`, `LastModifiedDate`,
    # `ProductTitle`, and `Visibility`.
    member sort_by : (AWS::MarketplaceCatalog::MachineLearningProductSortBy | ::String), "SortBy", converter: AWS::MarketplaceCatalog::Converters::MachineLearningProductSortBy

    # The sort order. Valid values are `ASC` (ascending) and `DESC`
    # (descending).
    member sort_order : (AWS::MarketplaceCatalog::SortOrder | ::String), "SortOrder", converter: AWS::MarketplaceCatalog::Converters::SortOrder

    define_shape_methods
  end

  # The fields that you can sort machine learning products by.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::MachineLearningProductSortBy, MachineLearningProductSortBy,
    {EntityId, "EntityId", ""},
    {LastModifiedDate, "LastModifiedDate", ""},
    {ProductTitle, "ProductTitle", ""},
    {Visibility, "Visibility", ""},
  )

  # A summary of a machine learning product.
  class MachineLearningProductSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The title of the machine learning product.
    member product_title : ::String, "ProductTitle"

    # The visibility status of the machine learning product. Valid values
    # are `Limited`, `Public`, `Restricted`, and `Draft`.
    member visibility : (AWS::MarketplaceCatalog::MachineLearningProductVisibilityString | ::String), "Visibility", converter: AWS::MarketplaceCatalog::Converters::MachineLearningProductVisibilityString

    define_shape_methods
  end

  # The filter for machine learning product titles.
  class MachineLearningProductTitleFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of product titles to filter by. The operation returns machine
    # learning products with titles that exactly match the values in this
    # list.
    member value_list : ::Array(::String), "ValueList"

    # A wildcard value to filter product titles. The operation returns
    # machine learning products with titles that match this wildcard
    # pattern.
    member wild_card_value : ::String, "WildCardValue"

    define_shape_methods
  end

  # The filter for machine learning product visibility status.
  class MachineLearningProductVisibilityFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of visibility values to filter by. The operation returns
    # machine learning products with visibility status that match the values
    # in this list.
    member value_list : ::Array((AWS::MarketplaceCatalog::MachineLearningProductVisibilityString | ::String)), "ValueList", converter: ::JSON::ArrayConverter(AWS::MarketplaceCatalog::Converters::MachineLearningProductVisibilityString)

    define_shape_methods
  end

  # The visibility status of a machine learning product. Valid values are:
  #
  # - `Limited` - The product is available to a limited set of buyers.
  # - `Public` - The product is publicly available to all buyers.
  # - `Restricted` - The product has restricted availability.
  # - `Draft` - The product is in draft state and not yet available to
  #   buyers.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::MachineLearningProductVisibilityString, MachineLearningProductVisibilityString,
    {Limited, "Limited", ""},
    {Public, "Public", ""},
    {Restricted, "Restricted", ""},
    {Draft, "Draft", ""},
  )

  # Allows filtering on the `AvailabilityEndDate` of an offer.
  class OfferAvailabilityEndDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `AvailabilityEndDate` of an offer with date
    # range as input.
    member date_range : AWS::MarketplaceCatalog::OfferAvailabilityEndDateFilterDateRange, "DateRange"

    define_shape_methods
  end

  # Allows filtering on the `AvailabilityEndDate` of an offer with date
  # range as input.
  class OfferAvailabilityEndDateFilterDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `AvailabilityEndDate` of an offer after a
    # date.
    member after_value : ::String, "AfterValue"

    # Allows filtering on the `AvailabilityEndDate` of an offer before a
    # date.
    member before_value : ::String, "BeforeValue"

    define_shape_methods
  end

  # Allows filtering on the `BuyerAccounts` of an offer.
  class OfferBuyerAccountsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `BuyerAccounts` of an offer with wild card
    # input.
    member wild_card_value : ::String, "WildCardValue"

    define_shape_methods
  end

  # Allows filtering on the `CreatedBySource` of an offer.
  class OfferCreatedBySourceFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `CreatedBySource` of an offer with list input.
    member value_list : ::Array((AWS::MarketplaceCatalog::OfferCreatedBySourceString | ::String)), "ValueList", converter: ::JSON::ArrayConverter(AWS::MarketplaceCatalog::Converters::OfferCreatedBySourceString)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::OfferCreatedBySourceString, OfferCreatedBySourceString,
    {Seller, "Seller", ""},
    {AwsMarketplace, "AwsMarketplace", ""},
  )

  # Allows filtering on the entity id of an offer.
  class OfferEntityIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on entity id of an offer with list input.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Object containing all the filter fields for offers entity. Client can
  # add only one wildcard filter and a maximum of 8 filters in a single
  # `ListEntities` request.
  class OfferFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on `EntityId` of an offer.
    member entity_id : AWS::MarketplaceCatalog::OfferEntityIdFilter, "EntityId"

    # Allows filtering on the `Name` of an offer.
    member name : AWS::MarketplaceCatalog::OfferNameFilter, "Name"

    # Allows filtering on the `ProductId` of an offer.
    member product_id : AWS::MarketplaceCatalog::OfferProductIdFilter, "ProductId"

    # Allows filtering on the `ResaleAuthorizationId` of an offer.
    #
    # **Note:**
    #
    # Not all offers have a `ResaleAuthorizationId`. The response will only
    # include offers for which you have permissions.
    member resale_authorization_id : AWS::MarketplaceCatalog::OfferResaleAuthorizationIdFilter, "ResaleAuthorizationId"

    # A filter that matches offers by the ID of the subsidiary authorization
    # that they were created from.
    #
    # **Note:**
    #
    # Not all offers have a `SubsidiaryAuthorizationId`.
    member subsidiary_authorization_id : AWS::MarketplaceCatalog::OfferSubsidiaryAuthorizationIdFilter, "SubsidiaryAuthorizationId"

    # Allows filtering on the `ReleaseDate` of an offer.
    member release_date : AWS::MarketplaceCatalog::OfferReleaseDateFilter, "ReleaseDate"

    # Allows filtering on the `AvailabilityEndDate` of an offer.
    member availability_end_date : AWS::MarketplaceCatalog::OfferAvailabilityEndDateFilter, "AvailabilityEndDate"

    # Allows filtering on the `BuyerAccounts` of an offer.
    member buyer_accounts : AWS::MarketplaceCatalog::OfferBuyerAccountsFilter, "BuyerAccounts"

    # Allows filtering on the `State` of an offer.
    member state : AWS::MarketplaceCatalog::OfferStateFilter, "State"

    # Allows filtering on the `Targeting` of an offer.
    member targeting : AWS::MarketplaceCatalog::OfferTargetingFilter, "Targeting"

    # Allows filtering on the `LastModifiedDate` of an offer.
    member last_modified_date : AWS::MarketplaceCatalog::OfferLastModifiedDateFilter, "LastModifiedDate"

    # Allows filtering on the `OfferSetId` of an offer.
    member offer_set_id : AWS::MarketplaceCatalog::OfferSetIdFilter, "OfferSetId"

    # Allows filtering on the `TargetAgreementId` of an offer.
    member target_agreement_id : AWS::MarketplaceCatalog::OfferTargetAgreementIdFilter, "TargetAgreementId"

    # Allows filtering on the `TargetAgreementIntent` of an offer.
    member target_agreement_intent : AWS::MarketplaceCatalog::OfferTargetAgreementIntentFilter, "TargetAgreementIntent"

    # Allows filtering on the `CreatedBySource` of an offer.
    member created_by_source : AWS::MarketplaceCatalog::OfferCreatedBySourceFilter, "CreatedBySource"

    define_shape_methods
  end

  # Allows filtering on the `LastModifiedDate` of an offer.
  class OfferLastModifiedDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `LastModifiedDate` of an offer with date range
    # as input.
    member date_range : AWS::MarketplaceCatalog::OfferLastModifiedDateFilterDateRange, "DateRange"

    define_shape_methods
  end

  # Allows filtering on the `LastModifiedDate` of an offer with date range
  # as input.
  class OfferLastModifiedDateFilterDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `LastModifiedDate` of an offer after a date.
    member after_value : ::String, "AfterValue"

    # Allows filtering on the `LastModifiedDate` of an offer before a date.
    member before_value : ::String, "BeforeValue"

    define_shape_methods
  end

  # Allows filtering on the `Name` of an offer.
  class OfferNameFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `Name` of an offer with list input.
    member value_list : ::Array(::String), "ValueList"

    # Allows filtering on the `Name` of an offer with wild card input.
    member wild_card_value : ::String, "WildCardValue"

    define_shape_methods
  end

  # Allows filtering on the `ProductId` of an offer.
  class OfferProductIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `ProductId` of an offer with list input.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Allows filtering on the `ReleaseDate` of an offer.
  class OfferReleaseDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `ReleaseDate` of an offer with date range as
    # input.
    member date_range : AWS::MarketplaceCatalog::OfferReleaseDateFilterDateRange, "DateRange"

    define_shape_methods
  end

  # Allows filtering on the `ReleaseDate` of an offer with date range as
  # input.
  class OfferReleaseDateFilterDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `ReleaseDate` of offers after a date.
    member after_value : ::String, "AfterValue"

    # Allows filtering on the `ReleaseDate` of offers before a date.
    member before_value : ::String, "BeforeValue"

    define_shape_methods
  end

  # Allows filtering on the `ResaleAuthorizationId` of an offer.
  #
  # **Note:**
  #
  # Not all offers have a `ResaleAuthorizationId`. The response will only
  # include offers for which you have permissions.
  class OfferResaleAuthorizationIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `ResaleAuthorizationId` of an offer with list
    # input.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Allows filtering on the `AssociatedOfferIds` of an offer set.
  class OfferSetAssociatedOfferIdsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `AssociatedOfferIds` of an offer set with list
    # input.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Allows filtering on the entity id of an offer set.
  class OfferSetEntityIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on entity id of an offer set with list input.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Object containing all the filter fields for offer sets entity. Client
  # can add a maximum of 8 filters in a single `ListEntities` request.
  class OfferSetFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on `EntityId` of an offer set.
    member entity_id : AWS::MarketplaceCatalog::OfferSetEntityIdFilter, "EntityId"

    # Allows filtering on the `Name` of an offer set.
    member name : AWS::MarketplaceCatalog::OfferSetNameFilter, "Name"

    # Allows filtering on the `State` of an offer set.
    member state : AWS::MarketplaceCatalog::OfferSetStateFilter, "State"

    # Allows filtering on the `ReleaseDate` of an offer set.
    member release_date : AWS::MarketplaceCatalog::OfferSetReleaseDateFilter, "ReleaseDate"

    # Allows filtering on the `AssociatedOfferIds` of an offer set.
    member associated_offer_ids : AWS::MarketplaceCatalog::OfferSetAssociatedOfferIdsFilter, "AssociatedOfferIds"

    # Allows filtering on the `SolutionId` of an offer set.
    member solution_id : AWS::MarketplaceCatalog::OfferSetSolutionIdFilter, "SolutionId"

    # Allows filtering on the `LastModifiedDate` of an offer set.
    member last_modified_date : AWS::MarketplaceCatalog::OfferSetLastModifiedDateFilter, "LastModifiedDate"

    define_shape_methods
  end

  # Allows filtering on the `OfferSetId` of an offer.
  class OfferSetIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `OfferSetId` of an offer.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Allows filtering on the `LastModifiedDate` of an offer set.
  class OfferSetLastModifiedDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `LastModifiedDate` of an offer set with date
    # range as input.
    member date_range : AWS::MarketplaceCatalog::OfferSetLastModifiedDateFilterDateRange, "DateRange"

    define_shape_methods
  end

  # Allows filtering on the `LastModifiedDate` of an offer set with date
  # range as input.
  class OfferSetLastModifiedDateFilterDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `LastModifiedDate` of an offer set after a
    # date.
    member after_value : ::String, "AfterValue"

    # Allows filtering on the `LastModifiedDate` of an offer set before a
    # date.
    member before_value : ::String, "BeforeValue"

    define_shape_methods
  end

  # Allows filtering on the `Name` of an offer set.
  class OfferSetNameFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `Name` of an offer set with list input.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Allows filtering on the `ReleaseDate` of an offer set.
  class OfferSetReleaseDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `ReleaseDate` of an offer set with date range
    # as input.
    member date_range : AWS::MarketplaceCatalog::OfferSetReleaseDateFilterDateRange, "DateRange"

    define_shape_methods
  end

  # Allows filtering on the `ReleaseDate` of an offer set with date range as
  # input.
  class OfferSetReleaseDateFilterDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `ReleaseDate` of offer set after a date.
    member after_value : ::String, "AfterValue"

    # Allows filtering on the `ReleaseDate` of offer set before a date.
    member before_value : ::String, "BeforeValue"

    define_shape_methods
  end

  # Allows filtering on the `SolutionId` of an offer set.
  class OfferSetSolutionIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `SolutionId` of an offer set with list input.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Allows to sort offer sets.
  class OfferSetSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows to sort offer sets.
    member sort_by : (AWS::MarketplaceCatalog::OfferSetSortBy | ::String), "SortBy", converter: AWS::MarketplaceCatalog::Converters::OfferSetSortBy

    # Allows to sort offer sets.
    member sort_order : (AWS::MarketplaceCatalog::SortOrder | ::String), "SortOrder", converter: AWS::MarketplaceCatalog::Converters::SortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::OfferSetSortBy, OfferSetSortBy,
    {Name, "Name", ""},
    {State, "State", ""},
    {ReleaseDate, "ReleaseDate", ""},
    {SolutionId, "SolutionId", ""},
    {EntityId, "EntityId", ""},
    {LastModifiedDate, "LastModifiedDate", ""},
  )

  # Allows filtering on the `State` of an offer set.
  class OfferSetStateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `State` of an offer set with list input.
    member value_list : ::Array((AWS::MarketplaceCatalog::OfferSetStateString | ::String)), "ValueList", converter: ::JSON::ArrayConverter(AWS::MarketplaceCatalog::Converters::OfferSetStateString)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::OfferSetStateString, OfferSetStateString,
    {Draft, "Draft", ""},
    {Released, "Released", ""},
  )

  # Summarized information about an offer set.
  class OfferSetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the offer set.
    member name : ::String, "Name"

    # The state of the offer set.
    member state : (AWS::MarketplaceCatalog::OfferSetStateString | ::String), "State", converter: AWS::MarketplaceCatalog::Converters::OfferSetStateString

    # The release date of the offer set.
    member release_date : ::String, "ReleaseDate"

    # The list of offer IDs associated with the offer set.
    member associated_offer_ids : ::Array(::String), "AssociatedOfferIds"

    # The solution ID associated with the offer set.
    member solution_id : ::String, "SolutionId"

    define_shape_methods
  end

  # Allows to sort offers.
  class OfferSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows to sort offers.
    member sort_by : (AWS::MarketplaceCatalog::OfferSortBy | ::String), "SortBy", converter: AWS::MarketplaceCatalog::Converters::OfferSortBy

    # Allows to sort offers.
    member sort_order : (AWS::MarketplaceCatalog::SortOrder | ::String), "SortOrder", converter: AWS::MarketplaceCatalog::Converters::SortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::OfferSortBy, OfferSortBy,
    {EntityId, "EntityId", ""},
    {Name, "Name", ""},
    {ProductId, "ProductId", ""},
    {ResaleAuthorizationId, "ResaleAuthorizationId", ""},
    {SubsidiaryAuthorizationId, "SubsidiaryAuthorizationId", ""},
    {ReleaseDate, "ReleaseDate", ""},
    {AvailabilityEndDate, "AvailabilityEndDate", ""},
    {BuyerAccounts, "BuyerAccounts", ""},
    {State, "State", ""},
    {Targeting, "Targeting", ""},
    {LastModifiedDate, "LastModifiedDate", ""},
    {OfferSetId, "OfferSetId", ""},
    {TargetAgreementId, "TargetAgreementId", ""},
    {TargetAgreementIntent, "TargetAgreementIntent", ""},
    {CreatedBySource, "CreatedBySource", ""},
  )

  # Allows filtering on the `State` of an offer.
  class OfferStateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `State` of an offer with list input.
    member value_list : ::Array((AWS::MarketplaceCatalog::OfferStateString | ::String)), "ValueList", converter: ::JSON::ArrayConverter(AWS::MarketplaceCatalog::Converters::OfferStateString)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::OfferStateString, OfferStateString,
    {Draft, "Draft", ""},
    {Released, "Released", ""},
  )

  # A filter that matches offers by the ID of the subsidiary authorization
  # they were created from.
  #
  # **Note:**
  #
  # Not all offers have a `SubsidiaryAuthorizationId`.
  class OfferSubsidiaryAuthorizationIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of subsidiary authorization IDs to filter offers by. You can
    # include up to 10 subsidiary authorization IDs in this list.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Summarized information about an offer.
  class OfferSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the offer.
    member name : ::String, "Name"

    # The product ID of the offer.
    member product_id : ::String, "ProductId"

    # The ResaleAuthorizationId of the offer.
    member resale_authorization_id : ::String, "ResaleAuthorizationId"

    # The ID of the subsidiary authorization that the offer was created
    # from. The ID begins with `subauthz-` followed by 13 alphanumeric
    # characters.
    member subsidiary_authorization_id : ::String, "SubsidiaryAuthorizationId"

    # The release date of the offer.
    member release_date : ::String, "ReleaseDate"

    # The availability end date of the offer.
    member availability_end_date : ::String, "AvailabilityEndDate"

    # The buyer accounts in the offer.
    member buyer_accounts : ::Array(::String), "BuyerAccounts"

    # The status of the offer.
    member state : (AWS::MarketplaceCatalog::OfferStateString | ::String), "State", converter: AWS::MarketplaceCatalog::Converters::OfferStateString

    # The targeting in the offer.
    member targeting : ::Array((AWS::MarketplaceCatalog::OfferTargetingString | ::String)), "Targeting", converter: ::JSON::ArrayConverter(AWS::MarketplaceCatalog::Converters::OfferTargetingString)

    # The offer set ID of the offer.
    member offer_set_id : ::String, "OfferSetId"

    # The target agreement ID of the offer.
    member target_agreement_id : ::String, "TargetAgreementId"

    # The target agreement intent of the offer.
    member target_agreement_intent : (AWS::MarketplaceCatalog::OfferTargetAgreementIntentString | ::String), "TargetAgreementIntent", converter: AWS::MarketplaceCatalog::Converters::OfferTargetAgreementIntentString

    # The creation source of the offer.
    member created_by_source : (AWS::MarketplaceCatalog::OfferCreatedBySourceString | ::String), "CreatedBySource", converter: AWS::MarketplaceCatalog::Converters::OfferCreatedBySourceString

    define_shape_methods
  end

  # Allows filtering on the `TargetAgreementId` of an offer.
  class OfferTargetAgreementIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `TargetAgreementId` of an offer with list
    # input.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Allows filtering on the `TargetAgreementIntent` of an offer.
  class OfferTargetAgreementIntentFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `TargetAgreementIntent` of an offer with list
    # input.
    member value_list : ::Array((AWS::MarketplaceCatalog::OfferTargetAgreementIntentString | ::String)), "ValueList", converter: ::JSON::ArrayConverter(AWS::MarketplaceCatalog::Converters::OfferTargetAgreementIntentString)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::OfferTargetAgreementIntentString, OfferTargetAgreementIntentString,
    {Renew, "Renew", ""},
    {Amend, "Amend", ""},
  )

  # Allows filtering on the `Targeting` of an offer.
  class OfferTargetingFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `Targeting` of an offer with list input.
    member value_list : ::Array((AWS::MarketplaceCatalog::OfferTargetingString | ::String)), "ValueList", converter: ::JSON::ArrayConverter(AWS::MarketplaceCatalog::Converters::OfferTargetingString)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::OfferTargetingString, OfferTargetingString,
    {BuyerAccounts, "BuyerAccounts", ""},
    {ParticipatingPrograms, "ParticipatingPrograms", ""},
    {CountryCodes, "CountryCodes", ""},
    {None, "None", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::OwnershipType, OwnershipType,
    {Self, "SELF", ""},
    {Shared, "SHARED", ""},
  )

  # Allows filtering on the `AcceptanceStrategy` of a principal offer.
  class PrincipalOfferAcceptanceStrategyFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `AcceptanceStrategy` of a principal offer with
    # list input.
    member value_list : ::Array((AWS::MarketplaceCatalog::PrincipalOfferAcceptanceStrategyString | ::String)), "ValueList", converter: ::JSON::ArrayConverter(AWS::MarketplaceCatalog::Converters::PrincipalOfferAcceptanceStrategyString)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::PrincipalOfferAcceptanceStrategyString, PrincipalOfferAcceptanceStrategyString,
    {AutoAcceptance, "AutoAcceptance", ""},
  )

  # Allows filtering on the `AvailabilityEndDate` of a principal offer.
  class PrincipalOfferAvailabilityEndDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `AvailabilityEndDate` of a principal offer
    # with date range as input.
    member date_range : AWS::MarketplaceCatalog::PrincipalOfferAvailabilityEndDateFilterDateRange, "DateRange"

    define_shape_methods
  end

  # Allows filtering on the `AvailabilityEndDate` of a principal offer with
  # date range as input.
  class PrincipalOfferAvailabilityEndDateFilterDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `AvailabilityEndDate` of a principal offer
    # after a date.
    member after_value : ::String, "AfterValue"

    # Allows filtering on the `AvailabilityEndDate` of a principal offer
    # before a date.
    member before_value : ::String, "BeforeValue"

    define_shape_methods
  end

  # Allows filtering on the `BuyerAccounts` of a principal offer.
  class PrincipalOfferBuyerAccountsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `BuyerAccounts` of a principal offer with wild
    # card input.
    member wild_card_value : ::String, "WildCardValue"

    define_shape_methods
  end

  # Allows filtering on the entity id of a principal offer.
  class PrincipalOfferEntityIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on entity id of a principal offer with list input.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Object containing all the filter fields for principal offers entity.
  # Client can add only one wildcard filter and a maximum of 8 filters in a
  # single `ListEntities` request.
  class PrincipalOfferFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on `EntityId` of a principal offer.
    member entity_id : AWS::MarketplaceCatalog::PrincipalOfferEntityIdFilter, "EntityId"

    # Allows filtering on the `Name` of a principal offer.
    member name : AWS::MarketplaceCatalog::PrincipalOfferNameFilter, "Name"

    # Allows filtering on the `ReleaseDate` of a principal offer.
    member release_date : AWS::MarketplaceCatalog::PrincipalOfferReleaseDateFilter, "ReleaseDate"

    # Allows filtering on the `AvailabilityEndDate` of a principal offer.
    member availability_end_date : AWS::MarketplaceCatalog::PrincipalOfferAvailabilityEndDateFilter, "AvailabilityEndDate"

    # Allows filtering on the `BuyerAccounts` of a principal offer.
    member buyer_accounts : AWS::MarketplaceCatalog::PrincipalOfferBuyerAccountsFilter, "BuyerAccounts"

    # Allows filtering on the `State` of a principal offer.
    member state : AWS::MarketplaceCatalog::PrincipalOfferStateFilter, "State"

    # Allows filtering on the `LastModifiedDate` of a principal offer.
    member last_modified_date : AWS::MarketplaceCatalog::PrincipalOfferLastModifiedDateFilter, "LastModifiedDate"

    # Allows filtering on the `TargetAgreementId` of a principal offer.
    member target_agreement_id : AWS::MarketplaceCatalog::PrincipalOfferTargetAgreementIdFilter, "TargetAgreementId"

    # Allows filtering on the `TargetAgreementIntent` of a principal offer.
    member target_agreement_intent : AWS::MarketplaceCatalog::PrincipalOfferTargetAgreementIntentFilter, "TargetAgreementIntent"

    # Allows filtering on the `AcceptanceStrategy` of a principal offer.
    member acceptance_strategy : AWS::MarketplaceCatalog::PrincipalOfferAcceptanceStrategyFilter, "AcceptanceStrategy"

    define_shape_methods
  end

  # Allows filtering on the `LastModifiedDate` of a principal offer.
  class PrincipalOfferLastModifiedDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `LastModifiedDate` of a principal offer with
    # date range as input.
    member date_range : AWS::MarketplaceCatalog::PrincipalOfferLastModifiedDateFilterDateRange, "DateRange"

    define_shape_methods
  end

  # Allows filtering on the `LastModifiedDate` of a principal offer with
  # date range as input.
  class PrincipalOfferLastModifiedDateFilterDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `LastModifiedDate` of a principal offer after
    # a date.
    member after_value : ::String, "AfterValue"

    # Allows filtering on the `LastModifiedDate` of a principal offer before
    # a date.
    member before_value : ::String, "BeforeValue"

    define_shape_methods
  end

  # Allows filtering on the `Name` of a principal offer.
  class PrincipalOfferNameFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `Name` of a principal offer with list input.
    member value_list : ::Array(::String), "ValueList"

    # Allows filtering on the `Name` of a principal offer with wild card
    # input.
    member wild_card_value : ::String, "WildCardValue"

    define_shape_methods
  end

  # Allows filtering on the `ReleaseDate` of a principal offer.
  class PrincipalOfferReleaseDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `ReleaseDate` of a principal offer with date
    # range as input.
    member date_range : AWS::MarketplaceCatalog::PrincipalOfferReleaseDateFilterDateRange, "DateRange"

    define_shape_methods
  end

  # Allows filtering on the `ReleaseDate` of a principal offer with date
  # range as input.
  class PrincipalOfferReleaseDateFilterDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `ReleaseDate` of principal offers after a
    # date.
    member after_value : ::String, "AfterValue"

    # Allows filtering on the `ReleaseDate` of principal offers before a
    # date.
    member before_value : ::String, "BeforeValue"

    define_shape_methods
  end

  # Allows to sort principal offers.
  class PrincipalOfferSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows to sort principal offers.
    member sort_by : (AWS::MarketplaceCatalog::PrincipalOfferSortBy | ::String), "SortBy", converter: AWS::MarketplaceCatalog::Converters::PrincipalOfferSortBy

    # Allows to sort principal offers.
    member sort_order : (AWS::MarketplaceCatalog::SortOrder | ::String), "SortOrder", converter: AWS::MarketplaceCatalog::Converters::SortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::PrincipalOfferSortBy, PrincipalOfferSortBy,
    {EntityId, "EntityId", ""},
    {Name, "Name", ""},
    {ReleaseDate, "ReleaseDate", ""},
    {AvailabilityEndDate, "AvailabilityEndDate", ""},
    {BuyerAccounts, "BuyerAccounts", ""},
    {State, "State", ""},
    {LastModifiedDate, "LastModifiedDate", ""},
    {TargetAgreementId, "TargetAgreementId", ""},
    {TargetAgreementIntent, "TargetAgreementIntent", ""},
    {AcceptanceStrategy, "AcceptanceStrategy", ""},
  )

  # Allows filtering on the `State` of a principal offer.
  class PrincipalOfferStateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `State` of a principal offer with list input.
    member value_list : ::Array((AWS::MarketplaceCatalog::PrincipalOfferStateString | ::String)), "ValueList", converter: ::JSON::ArrayConverter(AWS::MarketplaceCatalog::Converters::PrincipalOfferStateString)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::PrincipalOfferStateString, PrincipalOfferStateString,
    {Draft, "Draft", ""},
    {Released, "Released", ""},
  )

  # Summarized information about a principal offer.
  class PrincipalOfferSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the principal offer.
    member name : ::String, "Name"

    # The release date of the principal offer.
    member release_date : ::String, "ReleaseDate"

    # The availability end date of the principal offer.
    member availability_end_date : ::String, "AvailabilityEndDate"

    # The buyer accounts in the principal offer.
    member buyer_accounts : ::Array(::String), "BuyerAccounts"

    # The status of the principal offer.
    member state : (AWS::MarketplaceCatalog::PrincipalOfferStateString | ::String), "State", converter: AWS::MarketplaceCatalog::Converters::PrincipalOfferStateString

    # The target agreement ID of the principal offer.
    member target_agreement_id : ::String, "TargetAgreementId"

    # The target agreement intent of the principal offer.
    member target_agreement_intent : (AWS::MarketplaceCatalog::PrincipalOfferTargetAgreementIntentString | ::String), "TargetAgreementIntent", converter: AWS::MarketplaceCatalog::Converters::PrincipalOfferTargetAgreementIntentString

    # The acceptance strategy of the principal offer.
    member acceptance_strategy : (AWS::MarketplaceCatalog::PrincipalOfferAcceptanceStrategyString | ::String), "AcceptanceStrategy", converter: AWS::MarketplaceCatalog::Converters::PrincipalOfferAcceptanceStrategyString

    define_shape_methods
  end

  # Allows filtering on the `TargetAgreementId` of a principal offer.
  class PrincipalOfferTargetAgreementIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `TargetAgreementId` of a principal offer with
    # list input.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Allows filtering on the `TargetAgreementIntent` of a principal offer.
  class PrincipalOfferTargetAgreementIntentFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `TargetAgreementIntent` of a principal offer
    # with list input.
    member value_list : ::Array((AWS::MarketplaceCatalog::PrincipalOfferTargetAgreementIntentString | ::String)), "ValueList", converter: ::JSON::ArrayConverter(AWS::MarketplaceCatalog::Converters::PrincipalOfferTargetAgreementIntentString)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::PrincipalOfferTargetAgreementIntentString, PrincipalOfferTargetAgreementIntentString,
    {Amend, "Amend", ""},
  )

  # The content recommendations for a product listing, with one member for
  # each listing field. A member is absent if nothing is recommended for
  # that field.
  class ProductContentRecommendations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sources that the recommendations are based on. You can have up to
    # 5 sources. The list is empty if there are none.
    member citations : ::Array(AWS::MarketplaceCatalog::RecommendationCitation), "Citations", required: true

    # The recommendation for the product title.
    member product_title : AWS::MarketplaceCatalog::ContentRecommendation, "ProductTitle"

    # The recommendation for the short description.
    member short_description : AWS::MarketplaceCatalog::ContentRecommendation, "ShortDescription"

    # The recommendation for the long description.
    member long_description : AWS::MarketplaceCatalog::ContentRecommendation, "LongDescription"

    # The recommendation for the support description.
    member support_description : AWS::MarketplaceCatalog::ContentRecommendation, "SupportDescription"

    # The recommendation for the highlights.
    member highlights : AWS::MarketplaceCatalog::ContentRecommendation, "Highlights"

    # The recommendation for the search keywords.
    member search_keywords : AWS::MarketplaceCatalog::ContentRecommendation, "SearchKeywords"

    # The recommendation for the categories.
    member categories : AWS::MarketplaceCatalog::ContentRecommendation, "Categories"

    # The recommendation for the additional resources. Each alternative has
    # up to 3 resources.
    member additional_resources : AWS::MarketplaceCatalog::ContentRecommendation, "AdditionalResources"

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the entity resource you want to
    # associate with a resource policy.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The policy document to set; formatted in JSON.
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A source that the recommendations are based on.
  class RecommendationCitation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTPS URL of the source.
    member url : ::String, "Url", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::RecommendationSeverity, RecommendationSeverity,
    {Blocking, "BLOCKING", ""},
    {Advisory, "ADVISORY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::RecommendedFeatureId, RecommendedFeatureId,
    {RequestPrivateOffer, "REQUEST_PRIVATE_OFFER", ""},
    {RequestADemo, "REQUEST_A_DEMO", ""},
    {PromotionalMedia, "PROMOTIONAL_MEDIA", ""},
    {FreeTrial, "FREE_TRIAL", ""},
    {QuickLaunch, "QUICK_LAUNCH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::RecommendedFeatureStatus, RecommendedFeatureStatus,
    {Pass, "PASS", ""},
    {Fail, "FAIL", ""},
  )

  # Allows filtering on `AvailabilityEndDate` of a ResaleAuthorization.
  class ResaleAuthorizationAvailabilityEndDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on `AvailabilityEndDate` of a ResaleAuthorization
    # with date range as input
    member date_range : AWS::MarketplaceCatalog::ResaleAuthorizationAvailabilityEndDateFilterDateRange, "DateRange"

    # Allows filtering on `AvailabilityEndDate` of a ResaleAuthorization
    # with date value as input.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Allows filtering on `AvailabilityEndDate` of a ResaleAuthorization with
  # date range as input.
  class ResaleAuthorizationAvailabilityEndDateFilterDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on `AvailabilityEndDate` of a ResaleAuthorization
    # after a date.
    member after_value : ::String, "AfterValue"

    # Allows filtering on `AvailabilityEndDate` of a ResaleAuthorization
    # before a date.
    member before_value : ::String, "BeforeValue"

    define_shape_methods
  end

  # Allows filtering on `CreatedDate` of a ResaleAuthorization.
  class ResaleAuthorizationCreatedDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on `CreatedDate` of a ResaleAuthorization with date
    # range as input.
    member date_range : AWS::MarketplaceCatalog::ResaleAuthorizationCreatedDateFilterDateRange, "DateRange"

    # Allows filtering on `CreatedDate` of a ResaleAuthorization with date
    # value as input.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Allows filtering on `CreatedDate` of a ResaleAuthorization with date
  # range as input.
  class ResaleAuthorizationCreatedDateFilterDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on `CreatedDate` of a ResaleAuthorization after a
    # date.
    member after_value : ::String, "AfterValue"

    # Allows filtering on `CreatedDate` of a ResaleAuthorization before a
    # date.
    member before_value : ::String, "BeforeValue"

    define_shape_methods
  end

  # Allows filtering on `EntityId` of a ResaleAuthorization.
  class ResaleAuthorizationEntityIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on `EntityId` of a ResaleAuthorization with list
    # input.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Object containing all the filter fields for resale authorization entity.
  # Client can add only one wildcard filter and a maximum of 8 filters in a
  # single `ListEntities` request.
  class ResaleAuthorizationFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `EntityId` of a ResaleAuthorization.
    member entity_id : AWS::MarketplaceCatalog::ResaleAuthorizationEntityIdFilter, "EntityId"

    # Allows filtering on the `Name` of a ResaleAuthorization.
    member name : AWS::MarketplaceCatalog::ResaleAuthorizationNameFilter, "Name"

    # Allows filtering on the `ProductId` of a ResaleAuthorization.
    member product_id : AWS::MarketplaceCatalog::ResaleAuthorizationProductIdFilter, "ProductId"

    # Allows filtering on the `CreatedDate` of a ResaleAuthorization.
    member created_date : AWS::MarketplaceCatalog::ResaleAuthorizationCreatedDateFilter, "CreatedDate"

    # Allows filtering on the `AvailabilityEndDate` of a
    # ResaleAuthorization.
    member availability_end_date : AWS::MarketplaceCatalog::ResaleAuthorizationAvailabilityEndDateFilter, "AvailabilityEndDate"

    # Allows filtering on the `ManufacturerAccountId` of a
    # ResaleAuthorization.
    member manufacturer_account_id : AWS::MarketplaceCatalog::ResaleAuthorizationManufacturerAccountIdFilter, "ManufacturerAccountId"

    # Allows filtering on the `ProductName` of a ResaleAuthorization.
    member product_name : AWS::MarketplaceCatalog::ResaleAuthorizationProductNameFilter, "ProductName"

    # Allows filtering on the `ManufacturerLegalName` of a
    # ResaleAuthorization.
    member manufacturer_legal_name : AWS::MarketplaceCatalog::ResaleAuthorizationManufacturerLegalNameFilter, "ManufacturerLegalName"

    # Allows filtering on the `ResellerAccountID` of a ResaleAuthorization.
    member reseller_account_id : AWS::MarketplaceCatalog::ResaleAuthorizationResellerAccountIDFilter, "ResellerAccountID"

    # Allows filtering on the `ResellerLegalName` of a ResaleAuthorization.
    member reseller_legal_name : AWS::MarketplaceCatalog::ResaleAuthorizationResellerLegalNameFilter, "ResellerLegalName"

    # Allows filtering on the `Status` of a ResaleAuthorization.
    member status : AWS::MarketplaceCatalog::ResaleAuthorizationStatusFilter, "Status"

    # Allows filtering on the `OfferExtendedStatus` of a
    # ResaleAuthorization.
    member offer_extended_status : AWS::MarketplaceCatalog::ResaleAuthorizationOfferExtendedStatusFilter, "OfferExtendedStatus"

    # Allows filtering on the `LastModifiedDate` of a ResaleAuthorization.
    member last_modified_date : AWS::MarketplaceCatalog::ResaleAuthorizationLastModifiedDateFilter, "LastModifiedDate"

    # Allows filtering on the `ResellerRole` of a ResaleAuthorization.
    member reseller_role : AWS::MarketplaceCatalog::ResaleAuthorizationResellerRoleFilter, "ResellerRole"

    # Allows filtering on the `SourceAuthorization` of a
    # ResaleAuthorization.
    member source_authorization : AWS::MarketplaceCatalog::ResaleAuthorizationSourceAuthorizationFilter, "SourceAuthorization"

    # Allows filtering on the `IssuerAccountId` of a ResaleAuthorization.
    member issuer_account_id : AWS::MarketplaceCatalog::ResaleAuthorizationIssuerAccountIdFilter, "IssuerAccountId"

    define_shape_methods
  end

  # Allows filtering on the `IssuerAccountId` of a ResaleAuthorization.
  class ResaleAuthorizationIssuerAccountIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `IssuerAccountId` of a ResaleAuthorization
    # with list input.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Allows filtering on the `LastModifiedDate` of a ResaleAuthorization.
  class ResaleAuthorizationLastModifiedDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `LastModifiedDate` of a ResaleAuthorization
    # with date range as input.
    member date_range : AWS::MarketplaceCatalog::ResaleAuthorizationLastModifiedDateFilterDateRange, "DateRange"

    define_shape_methods
  end

  # Allows filtering on the `LastModifiedDate` of a ResaleAuthorization with
  # date range as input.
  class ResaleAuthorizationLastModifiedDateFilterDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `LastModifiedDate` of a ResaleAuthorization
    # after a date.
    member after_value : ::String, "AfterValue"

    # Allows filtering on the `LastModifiedDate` of a ResaleAuthorization
    # before a date.
    member before_value : ::String, "BeforeValue"

    define_shape_methods
  end

  # Allows filtering on the `ManufacturerAccountId` of a
  # ResaleAuthorization.
  class ResaleAuthorizationManufacturerAccountIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `ManufacturerAccountId` of a
    # ResaleAuthorization with list input.
    member value_list : ::Array(::String), "ValueList"

    # Allows filtering on the `ManufacturerAccountId` of a
    # ResaleAuthorization with wild card input.
    member wild_card_value : ::String, "WildCardValue"

    define_shape_methods
  end

  # Allows filtering on the `ManufacturerLegalName` of a
  # ResaleAuthorization.
  class ResaleAuthorizationManufacturerLegalNameFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `ManufacturerLegalName` of a
    # ResaleAuthorization with list input.
    member value_list : ::Array(::String), "ValueList"

    # Allows filtering on the `ManufacturerLegalName` of a
    # ResaleAuthorization with wild card input.
    member wild_card_value : ::String, "WildCardValue"

    define_shape_methods
  end

  # Allows filtering on the `Name` of a ResaleAuthorization.
  class ResaleAuthorizationNameFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `Name` of a ResaleAuthorization with list
    # input.
    member value_list : ::Array(::String), "ValueList"

    # Allows filtering on the `Name` of a ResaleAuthorization with wild card
    # input.
    member wild_card_value : ::String, "WildCardValue"

    define_shape_methods
  end

  # Allows filtering on the `OfferExtendedStatus` of a ResaleAuthorization.
  class ResaleAuthorizationOfferExtendedStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `OfferExtendedStatus` of a ResaleAuthorization
    # with list input.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Allows filtering on the `ProductId` of a ResaleAuthorization.
  class ResaleAuthorizationProductIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `ProductId` of a ResaleAuthorization with list
    # input.
    member value_list : ::Array(::String), "ValueList"

    # Allows filtering on the `ProductId` of a ResaleAuthorization with wild
    # card input.
    member wild_card_value : ::String, "WildCardValue"

    define_shape_methods
  end

  # Allows filtering on the `ProductName` of a ResaleAuthorization.
  class ResaleAuthorizationProductNameFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `ProductName` of a ResaleAuthorization with
    # list input.
    member value_list : ::Array(::String), "ValueList"

    # Allows filtering on the `ProductName` of a ResaleAuthorization with
    # wild card input.
    member wild_card_value : ::String, "WildCardValue"

    define_shape_methods
  end

  # Allows filtering on the `ResellerAccountID` of a ResaleAuthorization.
  class ResaleAuthorizationResellerAccountIDFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `ResellerAccountID` of a ResaleAuthorization
    # with list input.
    member value_list : ::Array(::String), "ValueList"

    # Allows filtering on the `ResellerAccountID` of a ResaleAuthorization
    # with wild card input.
    member wild_card_value : ::String, "WildCardValue"

    define_shape_methods
  end

  # Allows filtering on the ResellerLegalName of a ResaleAuthorization.
  class ResaleAuthorizationResellerLegalNameFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the ResellerLegalNameProductName of a
    # ResaleAuthorization with list input.
    member value_list : ::Array(::String), "ValueList"

    # Allows filtering on the ResellerLegalName of a ResaleAuthorization
    # with wild card input.
    member wild_card_value : ::String, "WildCardValue"

    define_shape_methods
  end

  # Allows filtering on the `ResellerRole` of a ResaleAuthorization.
  class ResaleAuthorizationResellerRoleFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `ResellerRole` of a ResaleAuthorization with
    # list input.
    member value_list : ::Array((AWS::MarketplaceCatalog::ResaleAuthorizationResellerRoleString | ::String)), "ValueList", converter: ::JSON::ArrayConverter(AWS::MarketplaceCatalog::Converters::ResaleAuthorizationResellerRoleString)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::ResaleAuthorizationResellerRoleString, ResaleAuthorizationResellerRoleString,
    {ChannelPartner, "ChannelPartner", ""},
    {Distributor, "Distributor", ""},
  )

  # Allows to sort ResaleAuthorization.
  class ResaleAuthorizationSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows to sort ResaleAuthorization.
    member sort_by : (AWS::MarketplaceCatalog::ResaleAuthorizationSortBy | ::String), "SortBy", converter: AWS::MarketplaceCatalog::Converters::ResaleAuthorizationSortBy

    # Allows to sort ResaleAuthorization.
    member sort_order : (AWS::MarketplaceCatalog::SortOrder | ::String), "SortOrder", converter: AWS::MarketplaceCatalog::Converters::SortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::ResaleAuthorizationSortBy, ResaleAuthorizationSortBy,
    {EntityId, "EntityId", ""},
    {Name, "Name", ""},
    {ProductId, "ProductId", ""},
    {ProductName, "ProductName", ""},
    {ManufacturerAccountId, "ManufacturerAccountId", ""},
    {ManufacturerLegalName, "ManufacturerLegalName", ""},
    {ResellerAccountid, "ResellerAccountID", ""},
    {ResellerLegalName, "ResellerLegalName", ""},
    {Status, "Status", ""},
    {OfferExtendedStatus, "OfferExtendedStatus", ""},
    {CreatedDate, "CreatedDate", ""},
    {AvailabilityEndDate, "AvailabilityEndDate", ""},
    {LastModifiedDate, "LastModifiedDate", ""},
    {ResellerRole, "ResellerRole", ""},
    {SourceAuthorization, "SourceAuthorization", ""},
    {IssuerAccountId, "IssuerAccountId", ""},
  )

  # Allows filtering on the `SourceAuthorization` of a ResaleAuthorization.
  class ResaleAuthorizationSourceAuthorizationFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `SourceAuthorization` of a ResaleAuthorization
    # with list input.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Allows filtering on the `Status` of a ResaleAuthorization.
  class ResaleAuthorizationStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows filtering on the `Status` of a ResaleAuthorization with list
    # input.
    member value_list : ::Array((AWS::MarketplaceCatalog::ResaleAuthorizationStatusString | ::String)), "ValueList", converter: ::JSON::ArrayConverter(AWS::MarketplaceCatalog::Converters::ResaleAuthorizationStatusString)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::ResaleAuthorizationStatusString, ResaleAuthorizationStatusString,
    {Draft, "Draft", ""},
    {Active, "Active", ""},
    {Restricted, "Restricted", ""},
  )

  # Summarized information about a Resale Authorization.
  class ResaleAuthorizationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the ResaleAuthorization.
    member name : ::String, "Name"

    # The product ID of the ResaleAuthorization.
    member product_id : ::String, "ProductId"

    # The product name of the ResaleAuthorization.
    member product_name : ::String, "ProductName"

    # The manufacturer account ID of the ResaleAuthorization.
    member manufacturer_account_id : ::String, "ManufacturerAccountId"

    # The manufacturer legal name of the ResaleAuthorization.
    member manufacturer_legal_name : ::String, "ManufacturerLegalName"

    # The reseller account ID of the ResaleAuthorization.
    member reseller_account_id : ::String, "ResellerAccountID"

    # The reseller legal name of the ResaleAuthorization
    member reseller_legal_name : ::String, "ResellerLegalName"

    # The status of the ResaleAuthorization.
    member status : (AWS::MarketplaceCatalog::ResaleAuthorizationStatusString | ::String), "Status", converter: AWS::MarketplaceCatalog::Converters::ResaleAuthorizationStatusString

    # The offer extended status of the ResaleAuthorization
    member offer_extended_status : ::String, "OfferExtendedStatus"

    # The created date of the ResaleAuthorization.
    member created_date : ::String, "CreatedDate"

    # The availability end date of the ResaleAuthorization.
    member availability_end_date : ::String, "AvailabilityEndDate"

    # The reseller role of the ResaleAuthorization.
    member reseller_role : (AWS::MarketplaceCatalog::ResaleAuthorizationResellerRoleString | ::String), "ResellerRole", converter: AWS::MarketplaceCatalog::Converters::ResaleAuthorizationResellerRoleString

    # The source authorization of the ResaleAuthorization.
    member source_authorization : ::String, "SourceAuthorization"

    # The issuer account ID of the ResaleAuthorization.
    member issuer_account_id : ::String, "IssuerAccountId"

    define_shape_methods
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource is currently in use.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource wasn't found.
  #
  # HTTP status code: 404
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotSupportedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Currently, the specified resource is not supported.
  class ResourceNotSupportedException < ServiceError
    json_error ResourceNotSupportedExceptionPayload, message: message, message_key: "Message"
  end

  # Object that allows filtering on entity id of a SaaS product.
  class SaaSProductEntityIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string array of unique entity id values to be filtered on.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # Object containing all the filter fields for SaaS products. Client can
  # add only one wildcard filter and a maximum of 8 filters in a single
  # `ListEntities` request.
  class SaaSProductFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Unique identifier for the SaaS product.
    member entity_id : AWS::MarketplaceCatalog::SaaSProductEntityIdFilter, "EntityId"

    # The title of the SaaS product.
    member product_title : AWS::MarketplaceCatalog::SaaSProductTitleFilter, "ProductTitle"

    # The visibility of the SaaS product.
    member visibility : AWS::MarketplaceCatalog::SaaSProductVisibilityFilter, "Visibility"

    # The last date on which the SaaS product was modified.
    member last_modified_date : AWS::MarketplaceCatalog::SaaSProductLastModifiedDateFilter, "LastModifiedDate"

    define_shape_methods
  end

  # Object that allows filtering based on the last modified date of SaaS
  # products
  class SaaSProductLastModifiedDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Dates between which the SaaS product was last modified.
    member date_range : AWS::MarketplaceCatalog::SaaSProductLastModifiedDateFilterDateRange, "DateRange"

    define_shape_methods
  end

  # Object that contains date range of the last modified date to be filtered
  # on. You can optionally provide a `BeforeValue` and/or `AfterValue`. Both
  # are inclusive.
  class SaaSProductLastModifiedDateFilterDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Date after which the SaaS product was last modified.
    member after_value : ::String, "AfterValue"

    # Date before which the SaaS product was last modified.
    member before_value : ::String, "BeforeValue"

    define_shape_methods
  end

  # Objects that allows sorting on SaaS products based on certain fields and
  # sorting order.
  class SaaSProductSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Field to sort the SaaS products by.
    member sort_by : (AWS::MarketplaceCatalog::SaaSProductSortBy | ::String), "SortBy", converter: AWS::MarketplaceCatalog::Converters::SaaSProductSortBy

    # The sorting order. Can be `ASCENDING` or `DESCENDING`. The default
    # value is `DESCENDING`.
    member sort_order : (AWS::MarketplaceCatalog::SortOrder | ::String), "SortOrder", converter: AWS::MarketplaceCatalog::Converters::SortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::SaaSProductSortBy, SaaSProductSortBy,
    {EntityId, "EntityId", ""},
    {ProductTitle, "ProductTitle", ""},
    {Visibility, "Visibility", ""},
    {LastModifiedDate, "LastModifiedDate", ""},
    {DeliveryOptionTypes, "DeliveryOptionTypes", ""},
  )

  # Object that contains summarized information about a SaaS product.
  class SaaSProductSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The title of the SaaS product.
    member product_title : ::String, "ProductTitle"

    # The lifecycle of the SaaS product.
    member visibility : (AWS::MarketplaceCatalog::SaaSProductVisibilityString | ::String), "Visibility", converter: AWS::MarketplaceCatalog::Converters::SaaSProductVisibilityString

    define_shape_methods
  end

  # Object that allows filtering on product title.
  class SaaSProductTitleFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string array of unique product title values to be filtered on.
    member value_list : ::Array(::String), "ValueList"

    # A string that will be the `wildCard` input for product tile filter. It
    # matches the provided value as a substring in the actual value.
    member wild_card_value : ::String, "WildCardValue"

    define_shape_methods
  end

  # Object that allows filtering on the visibility of the product in the AWS
  # Marketplace.
  class SaaSProductVisibilityFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string array of unique visibility values to be filtered on.
    member value_list : ::Array((AWS::MarketplaceCatalog::SaaSProductVisibilityString | ::String)), "ValueList", converter: ::JSON::ArrayConverter(AWS::MarketplaceCatalog::Converters::SaaSProductVisibilityString)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::SaaSProductVisibilityString, SaaSProductVisibilityString,
    {Limited, "Limited", ""},
    {Public, "Public", ""},
    {Restricted, "Restricted", ""},
    {Draft, "Draft", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The maximum number of open requests per account has been exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # The content recommendations for a solution listing, with one member for
  # each listing field. A member is absent if nothing is recommended for
  # that field.
  class SolutionContentRecommendations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sources that the recommendations are based on. You can have up to
    # 5 sources. The list is empty if there are none.
    member citations : ::Array(AWS::MarketplaceCatalog::RecommendationCitation), "Citations", required: true

    # The recommendation for the external title of the solution.
    member title : AWS::MarketplaceCatalog::ContentRecommendation, "Title"

    # The recommendation for the value proposition of the solution.
    member short_description : AWS::MarketplaceCatalog::ContentRecommendation, "ShortDescription"

    # The recommendation for the long description of the solution.
    member long_description : AWS::MarketplaceCatalog::ContentRecommendation, "LongDescription"

    # The recommendation for the integration details of the solution.
    member integration_details : AWS::MarketplaceCatalog::ContentRecommendation, "IntegrationDetails"

    # The recommendation for the additional resources. Each alternative has
    # up to 8 resources.
    member additional_resources : AWS::MarketplaceCatalog::ContentRecommendation, "AdditionalResources"

    # The recommendation for the use cases of the solution.
    member use_cases : AWS::MarketplaceCatalog::ContentRecommendation, "UseCases"

    # The recommendation for the case studies of the solution. Each
    # alternative has up to 20 case studies.
    member case_studies : AWS::MarketplaceCatalog::ContentRecommendation, "CaseStudies"

    define_shape_methods
  end

  # An object that contains two attributes, `SortBy` and `SortOrder`.
  class Sort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # For `ListEntities`, supported attributes include `LastModifiedDate`
    # (default) and `EntityId`. In addition to `LastModifiedDate` and
    # `EntityId`, each `EntityType` might support additional fields.
    #
    # For `ListChangeSets`, supported attributes include `StartTime` and
    # `EndTime`.
    member sort_by : ::String, "SortBy"

    # The sorting order. Can be `ASCENDING` or `DESCENDING`. The default
    # value is `DESCENDING`.
    member sort_order : (AWS::MarketplaceCatalog::SortOrder | ::String), "SortOrder", converter: AWS::MarketplaceCatalog::Converters::SortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  class StartAssessmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The catalog related to the request. Fixed value: `AWSMarketplace`
    member catalog : ::String, "Catalog", required: true

    # A unique token to identify the request to ensure idempotency.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The unique identifier of the framework that defines the controls to
    # run.
    member framework_id : ::String, "FrameworkId", required: true

    # **Required.**
    # The unique ID of the product entity to assess.
    member entity_id : ::String, "EntityId", required: true

    # The controls to provide input for. Every control in the framework is
    # included in the assessment, and a control that you don't specify gets
    # no input. You can specify 1–100 controls.
    member controls : ::Array(AWS::MarketplaceCatalog::ControlInput), "Controls"

    # A map of tags to apply to the assessment when you create it. Each tag
    # is a key-value pair. You can specify 1–200 tags.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartAssessmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the assessment that was started.
    member assessment_id : ::String, "AssessmentId"

    define_shape_methods
  end

  class StartChangeSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The catalog related to the request. Fixed value: `AWSMarketplace`
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Array of `change` object.
    member change_set : ::Array(AWS::MarketplaceCatalog::Change), "ChangeSet", required: true

    # Optional case sensitive string of up to 100 ASCII characters. The
    # change set name can be used to filter the list of change sets.
    member change_set_name : ::String, "ChangeSetName"

    # A unique token to identify the request to ensure idempotency.
    member client_request_token : ::String, "ClientRequestToken"

    # A list of objects specifying each key name and value for the
    # `ChangeSetTags` property.
    member change_set_tags : ::Array(AWS::MarketplaceCatalog::Tag), "ChangeSetTags"

    # The intent related to the request. The default is `APPLY`. To test
    # your request before applying changes to your entities, use `VALIDATE`.
    # This feature is currently available for adding versions to single-AMI
    # products. For more information, see [Add a new
    # version](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/ami-products.html#ami-add-version).
    member intent : (AWS::MarketplaceCatalog::Intent | ::String), "Intent", converter: AWS::MarketplaceCatalog::Converters::Intent

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartChangeSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier generated for the request.
    member change_set_id : ::String, "ChangeSetId"

    # The ARN associated to the unique identifier generated for the request.
    member change_set_arn : ::String, "ChangeSetArn"

    define_shape_methods
  end

  # The filter for the date a subsidiary authorization was created.
  class SubsidiaryAuthorizationCreatedDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A date range to filter by. The operation returns subsidiary
    # authorizations with creation dates that fall within this range.
    member date_range : AWS::MarketplaceCatalog::SubsidiaryAuthorizationCreatedDateFilterDateRange, "DateRange"

    define_shape_methods
  end

  # A date range for filtering subsidiary authorizations by creation date.
  class SubsidiaryAuthorizationCreatedDateFilterDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The start date (inclusive) of the date range. The operation returns
    # subsidiary authorizations created on or after this date.
    member after_value : ::String, "AfterValue"

    # The end date (inclusive) of the date range. The operation returns
    # subsidiary authorizations created on or before this date.
    member before_value : ::String, "BeforeValue"

    define_shape_methods
  end

  # The filter for subsidiary authorization entity IDs. Each ID begins with
  # `subauthz-` followed by 13 alphanumeric characters.
  class SubsidiaryAuthorizationEntityIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of entity IDs to filter by. The operation returns subsidiary
    # authorizations with an entity ID that matches any value in this list.
    # You can include up to 10 entity IDs in this list.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # The filters that you can use with the `ListEntities` operation to filter
  # subsidiary authorizations. You can filter by `EntityId`, `Status`,
  # `ResourceId`, `ResourceName`, `Name`, `SubsidiaryAccountId`,
  # `CreatedDate`, and `LastModifiedDate`. You can add only one wildcard
  # filter in a single `ListEntities` request.
  class SubsidiaryAuthorizationFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A filter that matches subsidiary authorizations by entity ID.
    member entity_id : AWS::MarketplaceCatalog::SubsidiaryAuthorizationEntityIdFilter, "EntityId"

    # A filter that matches subsidiary authorizations by status.
    member status : AWS::MarketplaceCatalog::SubsidiaryAuthorizationStatusFilter, "Status"

    # A filter that matches subsidiary authorizations by the ID of the
    # authorized resource.
    member resource_id : AWS::MarketplaceCatalog::SubsidiaryAuthorizationResourceIdFilter, "ResourceId"

    # A filter that matches subsidiary authorizations by the name of the
    # authorized resource.
    member resource_name : AWS::MarketplaceCatalog::SubsidiaryAuthorizationResourceNameFilter, "ResourceName"

    # A filter that matches subsidiary authorizations by name.
    member name : AWS::MarketplaceCatalog::SubsidiaryAuthorizationNameFilter, "Name"

    # A filter that matches subsidiary authorizations by the AWS account ID
    # of the subsidiary account.
    member subsidiary_account_id : AWS::MarketplaceCatalog::SubsidiaryAuthorizationSubsidiaryAccountIdFilter, "SubsidiaryAccountId"

    # A filter that matches subsidiary authorizations by creation date.
    member created_date : AWS::MarketplaceCatalog::SubsidiaryAuthorizationCreatedDateFilter, "CreatedDate"

    # A filter that matches subsidiary authorizations by last modified date.
    member last_modified_date : AWS::MarketplaceCatalog::SubsidiaryAuthorizationLastModifiedDateFilter, "LastModifiedDate"

    define_shape_methods
  end

  # The filter for the date a subsidiary authorization was last modified.
  class SubsidiaryAuthorizationLastModifiedDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A date range to filter by. The operation returns subsidiary
    # authorizations with last modified dates that fall within this range.
    member date_range : AWS::MarketplaceCatalog::SubsidiaryAuthorizationLastModifiedDateFilterDateRange, "DateRange"

    define_shape_methods
  end

  # A date range for filtering subsidiary authorizations by last modified
  # date.
  class SubsidiaryAuthorizationLastModifiedDateFilterDateRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The start date (inclusive) of the date range. The operation returns
    # subsidiary authorizations last modified on or after this date.
    member after_value : ::String, "AfterValue"

    # The end date (inclusive) of the date range. The operation returns
    # subsidiary authorizations last modified on or before this date.
    member before_value : ::String, "BeforeValue"

    define_shape_methods
  end

  # The filter for subsidiary authorization names.
  class SubsidiaryAuthorizationNameFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of names to filter by. The operation returns subsidiary
    # authorizations with a name that matches any value in this list. You
    # can include up to 10 names in this list.
    member value_list : ::Array(::String), "ValueList"

    # A partial name to filter by. The operation returns subsidiary
    # authorizations whose name contains this value. The value must be at
    # least 3 characters.
    member wild_card_value : ::String, "WildCardValue"

    define_shape_methods
  end

  # The filter for the IDs of resources that subsidiary authorizations apply
  # to.
  class SubsidiaryAuthorizationResourceIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of resource IDs to filter by. The operation returns subsidiary
    # authorizations for resources with an ID that matches any value in this
    # list. You can include up to 10 resource IDs in this list.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # The filter for the names of resources that subsidiary authorizations
  # apply to.
  class SubsidiaryAuthorizationResourceNameFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of resource names to filter by. The operation returns
    # subsidiary authorizations for resources with a name that matches any
    # value in this list. You can include up to 10 resource names in this
    # list.
    member value_list : ::Array(::String), "ValueList"

    # A partial resource name to filter by. The operation returns subsidiary
    # authorizations for resources whose name contains this value. The value
    # must be at least 3 characters.
    member wild_card_value : ::String, "WildCardValue"

    define_shape_methods
  end

  # Specifies the field to sort subsidiary authorizations by and the order
  # (ascending or descending) to apply.
  class SubsidiaryAuthorizationSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The field to sort subsidiary authorizations by. Valid values are
    # `EntityId`, `Status`, `ResourceId`, `SubsidiaryAccountId`,
    # `CreatedDate`, and `LastModifiedDate`.
    member sort_by : (AWS::MarketplaceCatalog::SubsidiaryAuthorizationSortBy | ::String), "SortBy", converter: AWS::MarketplaceCatalog::Converters::SubsidiaryAuthorizationSortBy

    # The sorting order. Can be `ASCENDING` or `DESCENDING`. The default
    # value is `DESCENDING`.
    member sort_order : (AWS::MarketplaceCatalog::SortOrder | ::String), "SortOrder", converter: AWS::MarketplaceCatalog::Converters::SortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::SubsidiaryAuthorizationSortBy, SubsidiaryAuthorizationSortBy,
    {EntityId, "EntityId", ""},
    {Status, "Status", ""},
    {ResourceId, "ResourceId", ""},
    {SubsidiaryAccountId, "SubsidiaryAccountId", ""},
    {CreatedDate, "CreatedDate", ""},
    {LastModifiedDate, "LastModifiedDate", ""},
  )

  # The filter for subsidiary authorization statuses.
  class SubsidiaryAuthorizationStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of statuses to filter by. The operation returns subsidiary
    # authorizations with a status that matches a value in this list. Valid
    # values are:
    #
    # - `Draft` - The subsidiary authorization was created but not yet
    #   released. The subsidiary account can't see it.
    # - `Active` - The subsidiary account can use the subsidiary
    #   authorization to create offers for the authorized product.
    # - `Restricted` - The subsidiary authorization was discarded while in
    #   `Draft` or revoked while `Active`. It can't be used to create new
    #   offers. This status is final.
    member value_list : ::Array((AWS::MarketplaceCatalog::SubsidiaryAuthorizationStatusString | ::String)), "ValueList", converter: ::JSON::ArrayConverter(AWS::MarketplaceCatalog::Converters::SubsidiaryAuthorizationStatusString)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::SubsidiaryAuthorizationStatusString, SubsidiaryAuthorizationStatusString,
    {Draft, "Draft", ""},
    {Active, "Active", ""},
    {Restricted, "Restricted", ""},
  )

  # The filter for the AWS account IDs of subsidiary accounts.
  class SubsidiaryAuthorizationSubsidiaryAccountIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of AWS account IDs to filter by. The operation returns
    # subsidiary authorizations whose subsidiary account ID matches any
    # value in this list. You can include up to 10 account IDs in this list.
    member value_list : ::Array(::String), "ValueList"

    define_shape_methods
  end

  # An object that contains summary information about a subsidiary
  # authorization, including its name, status, authorized resource,
  # subsidiary account, and creation date. A subsidiary authorization lets a
  # seller authorize one of its subsidiary accounts to create offers for one
  # of its products.
  class SubsidiaryAuthorizationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the subsidiary authorization.
    member name : ::String, "Name"

    # The status of the subsidiary authorization. Valid values are:
    #
    # - `Draft` - The subsidiary authorization was created but not yet
    #   released. The subsidiary account can't see it.
    # - `Active` - The subsidiary account can use the subsidiary
    #   authorization to create offers for the authorized product.
    # - `Restricted` - The subsidiary authorization was discarded while in
    #   `Draft` or revoked while `Active`. It can't be used to create new
    #   offers. This status is final.
    member status : ::String, "Status"

    # The ID of the resource that the subsidiary authorization applies to.
    # Currently, this is always a product ID, such as `prod-example123`.
    member resource_id : ::String, "ResourceId"

    # The name of the resource that the subsidiary authorization applies to.
    # Currently, this is always a product name.
    member resource_name : ::String, "ResourceName"

    # The 12-digit AWS account ID of the subsidiary account.
    member subsidiary_account_id : ::String, "SubsidiaryAccountId"

    # The date the subsidiary authorization was created.
    member created_date : ::String, "CreatedDate"

    define_shape_methods
  end

  # A list of objects specifying each key name and value.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key associated with the tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value associated with the tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required. The Amazon Resource Name (ARN) associated with the resource
    # you want to tag.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Required. A list of objects specifying each key name and value. Number
    # of objects allowed: 1-50.
    member tags : ::Array(AWS::MarketplaceCatalog::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A proposed text value for a listing field.
  class TextAlternative
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The proposed text. The limit of the field itself, such as 255
    # characters for a title, applies.
    member value : ::String, "Value", required: true

    # **Required.**
    # Why this alternative is recommended.
    member rationale : ::String, "Rationale", required: true

    define_shape_methods
  end

  # A proposed list of text values for a listing field.
  class TextListAlternative
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The proposed list of text values. The list has 1–15 items.
    member value : ::Array(::String), "Value", required: true

    # **Required.**
    # Why this alternative is recommended.
    member rationale : ::String, "Rationale", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Too many requests.
  #
  # HTTP status code: 429
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required. The Amazon Resource Name (ARN) associated with the resource
    # you want to remove the tag from.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Required. A list of key names of tags to be removed. Number of strings
    # allowed: 0-256.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A proposed set of use cases for a solution.
  class UseCasesAlternative
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The proposed use cases, in ranked order.
    member value : ::Array(AWS::MarketplaceCatalog::ListingUseCase), "Value", required: true

    # **Required.**
    # Why this alternative is recommended.
    member rationale : ::String, "Rationale", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # A list of detailed entries describing the request fields that failed
    # validation. Present when the failure can be attributed to one or more
    # specific fields.
    member validation_exception_field_list : ::Array(AWS::MarketplaceCatalog::ValidationExceptionField), "ValidationExceptionFieldList"

    define_shape_methods
  end

  # An error occurred during validation.
  #
  # HTTP status code: 422
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # Detailed information about a single request field that failed
  # validation, including the field's location, the reason it failed, and a
  # human-readable message.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reason the field failed validation.
    member reason : (AWS::MarketplaceCatalog::ValidationExceptionReason | ::String), "Reason", converter: AWS::MarketplaceCatalog::Converters::ValidationExceptionReason

    # The entity type the failing field applies to, if the field is on a
    # specific entity. For example, `AmiProduct@1.0`.
    member entity_type : ::String, "EntityType"

    # The entity identifier the failing field applies to, if the field is on
    # a specific entity.
    member entity_id : ::String, "EntityId"

    # The change type the failing field applies to, if the field is part of
    # a change request. For example, `AddDeliveryOptions`.
    member change_type : ::String, "ChangeType"

    # The name of the request field that failed validation, expressed as a
    # JSON path (for example, `Details.DeliveryOptions[0].Type`).
    member field : ::String, "Field"

    # A human-readable message describing why the field failed validation.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UnknownOperation", ""},
    {CannotParse, "CannotParse", ""},
    {FieldValidationFailed, "FieldValidationFailed", ""},
    {Other, "Other", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceCatalog::VerificationSource, VerificationSource,
    {AwsVerified, "AWS_VERIFIED", ""},
    {SelfAttested, "SELF_ATTESTED", ""},
  )
end
