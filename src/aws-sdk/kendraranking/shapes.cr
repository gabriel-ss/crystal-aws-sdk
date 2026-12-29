require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::KendraRanking
  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # You don’t have sufficient access to perform this action. Please ensure
  # you have the required permission policies and user accounts and try
  # again.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  # Sets additional capacity units configured for your rescore execution
  # plan. A rescore execution plan is an Amazon Kendra Intelligent Ranking
  # resource used for provisioning the `Rescore` API. You can add and remove
  # capacity units to fit your usage requirements.
  class CapacityUnitsConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The amount of extra capacity for your rescore execution plan.
    #
    # A single extra capacity unit for a rescore execution plan provides
    # 0.01 rescore requests per second. You can add up to 1000 extra
    # capacity units.
    member rescore_capacity_units : ::Int32, "RescoreCapacityUnits", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # A conflict occurred with the request. Please fix any inconsistencies
  # with your resources and try again.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  class CreateRescoreExecutionPlanRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A name for the rescore execution plan.
    member name : ::String, "Name", required: true

    # A description for the rescore execution plan.
    member description : ::String, "Description"

    # You can set additional capacity units to meet the needs of your
    # rescore execution plan. You are given a single capacity unit by
    # default. If you want to use the default capacity, you don't set
    # additional capacity units. For more information on the default
    # capacity and additional capacity units, see [Adjusting
    # capacity](https://docs.aws.amazon.com/kendra/latest/dg/adjusting-capacity.html).
    member capacity_units : AWS::KendraRanking::CapacityUnitsConfiguration, "CapacityUnits"

    # A list of key-value pairs that identify or categorize your rescore
    # execution plan. You can also use tags to help control access to the
    # rescore execution plan. Tag keys and values can consist of Unicode
    # letters, digits, white space, and any of the following symbols: _ . :
    # / = + - @.
    member tags : ::Array(AWS::KendraRanking::Tag), "Tags"

    # A token that you provide to identify the request to create a rescore
    # execution plan. Multiple calls to the
    # `CreateRescoreExecutionPlanRequest` API with the same client token
    # will create only one rescore execution plan.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRescoreExecutionPlanResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the rescore execution plan.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the rescore execution plan.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class DeleteRescoreExecutionPlanRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the rescore execution plan that you want to delete.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DescribeRescoreExecutionPlanRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the rescore execution plan that you want to get
    # information on.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DescribeRescoreExecutionPlanResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the rescore execution plan.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the rescore execution plan.
    member arn : ::String, "Arn"

    # The name for the rescore execution plan.
    member name : ::String, "Name"

    # The description for the rescore execution plan.
    member description : ::String, "Description"

    # The capacity units set for the rescore execution plan. A capacity of
    # zero indicates that the rescore execution plan is using the default
    # capacity. For more information on the default capacity and additional
    # capacity units, see [Adjusting
    # capacity](https://docs.aws.amazon.com/kendra/latest/dg/adjusting-capacity.html).
    member capacity_units : AWS::KendraRanking::CapacityUnitsConfiguration, "CapacityUnits"

    # The Unix timestamp of when the rescore execution plan was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp of when the rescore execution plan was last
    # updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the rescore execution plan. When the value is
    # `ACTIVE`, the rescore execution plan is ready for use. If the `Status`
    # field value is `FAILED`, the `ErrorMessage` field contains a message
    # that explains why.
    member status : (AWS::KendraRanking::RescoreExecutionPlanStatus | ::String), "Status", converter: AWS::KendraRanking::Converters::RescoreExecutionPlanStatus

    # When the `Status` field value is `FAILED`, the `ErrorMessage` field
    # contains a message that explains why.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Information about a document from a search service such as OpenSearch
  # (self managed). Amazon Kendra Intelligent Ranking uses this information
  # to rank and score on.
  class Document
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the document from the search service.
    member id : ::String, "Id", required: true

    # **Required.**
    # The original document score or rank from the search service. Amazon
    # Kendra Intelligent Ranking gives the document a new score or rank
    # based on its intelligent search algorithms.
    member original_score : ::Float32, "OriginalScore", converter: AWS::JSON::Float32Converter, required: true

    # The optional group identifier of the document from the search service.
    # Documents with the same group identifier are grouped together and
    # processed as one document within the service.
    member group_id : ::String, "GroupId"

    # The title of the search service's document.
    member title : ::String, "Title"

    # The body text of the search service's document.
    member body : ::String, "Body"

    # The title of the search service's document represented as a list of
    # tokens or words. You must choose to provide `Title` or
    # `TokenizedTitle`. You cannot provide both.
    member tokenized_title : ::Array(::String), "TokenizedTitle"

    # The body text of the search service's document represented as a list
    # of tokens or words. You must choose to provide `Body` or
    # `TokenizedBody`. You cannot provide both.
    member tokenized_body : ::Array(::String), "TokenizedBody"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # An issue occurred with the internal server used for your Amazon Kendra
  # Intelligent Ranking service. Please wait a few minutes and try again, or
  # contact [Support](http://aws.amazon.com/contact-us/) for help.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  class ListRescoreExecutionPlansRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If the response is truncated, Amazon Kendra Intelligent Ranking
    # returns a pagination token in the response. You can use this
    # pagination token to retrieve the next set of rescore execution plans.
    member next_token : ::String, "NextToken"

    # The maximum number of rescore execution plans to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListRescoreExecutionPlansResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of summary information for one or more rescore execution
    # plans.
    member summary_items : ::Array(AWS::KendraRanking::RescoreExecutionPlanSummary), "SummaryItems"

    # If the response is truncated, Amazon Kendra Intelligent Ranking
    # returns a pagination token in the response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The request information for listing tags associated with a rescore
  # execution plan. A rescore execution plan is an Amazon Kendra Intelligent
  # Ranking resource used for provisioning the `Rescore` API.
  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the rescore execution plan to get a
    # list of tags for.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200
  # response.
  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of tags associated with the rescore execution plan.
    member tags : ::Array(AWS::KendraRanking::Tag), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KendraRanking::RescoreExecutionPlanStatus, RescoreExecutionPlanStatus,
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # Summary information for a rescore execution plan. A rescore execution
  # plan is an Amazon Kendra Intelligent Ranking resource used for
  # provisioning the `Rescore` API.
  class RescoreExecutionPlanSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the rescore execution plan.
    member name : ::String, "Name"

    # The identifier of the rescore execution plan.
    member id : ::String, "Id"

    # The Unix timestamp when the rescore execution plan was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the rescore execution plan was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the rescore execution plan. When the value is
    # `ACTIVE`, the rescore execution plan is ready for use.
    member status : (AWS::KendraRanking::RescoreExecutionPlanStatus | ::String), "Status", converter: AWS::KendraRanking::Converters::RescoreExecutionPlanStatus

    define_shape_methods
  end

  class RescoreRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the rescore execution plan. A rescore execution plan
    # is an Amazon Kendra Intelligent Ranking resource used for provisioning
    # the `Rescore` API.
    member rescore_execution_plan_id : ::String, "RescoreExecutionPlanId", required: true

    # **Required.**
    # The input query from the search service.
    member search_query : ::String, "SearchQuery", required: true

    # **Required.**
    # The list of documents for Amazon Kendra Intelligent Ranking to rescore
    # or rank on.
    member documents : ::Array(AWS::KendraRanking::Document), "Documents", required: true

    define_shape_methods
  end

  class RescoreResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier associated with the scores that Amazon Kendra
    # Intelligent Ranking gives to the results. Amazon Kendra Intelligent
    # Ranking rescores or re-ranks the results for the search service.
    member rescore_id : ::String, "RescoreId"

    # A list of result items for documents with new relevancy scores. The
    # results are in descending order.
    member result_items : ::Array(AWS::KendraRanking::RescoreResultItem), "ResultItems"

    define_shape_methods
  end

  # A result item for a document with a new relevancy score.
  class RescoreResultItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the document from the search service.
    member document_id : ::String, "DocumentId"

    # The relevancy score or rank that Amazon Kendra Intelligent Ranking
    # gives to the result.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource you want to use doesn't exist. Please check you have
  # provided the correct resource and try again.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  struct ResourceUnavailableExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource you want to use is unavailable. Please check you have
  # provided the correct resource information and try again.
  class ResourceUnavailableException < ServiceError
    cbor_error ResourceUnavailableExceptionPayload, message: message
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have exceeded the set limits for your Amazon Kendra Intelligent
  # Ranking service. Please see
  # [Quotas](https://docs.aws.amazon.com/kendra/latest/dg/quotas.html) for
  # more information, or contact
  # [Support](http://aws.amazon.com/contact-us/) to inquire about an
  # increase of limits.
  class ServiceQuotaExceededException < ServiceError
    cbor_error ServiceQuotaExceededExceptionPayload, message: message
  end

  # A key-value pair that identifies or categorizes a rescore execution
  # plan. A rescore execution plan is an Amazon Kendra Intelligent Ranking
  # resource used for provisioning the `Rescore` API. You can also use a tag
  # to help control access to a rescore execution plan. A tag key and value
  # can consist of Unicode letters, digits, white space, and any of the
  # following symbols: _ . : / = + - @.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The key for the tag. Keys are not case sensitive and must be unique.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value associated with the tag. The value can be an empty string
    # but it can't be null.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # The request information for tagging a rescore execution plan. A rescore
  # execution plan is an Amazon Kendra Intelligent Ranking resource used for
  # provisioning the `Rescore` API.
  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the rescore execution plan to tag.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of tag keys to add to a rescore execution plan. If a tag
    # already exists, the existing value is replaced with the new value.
    member tags : ::Array(AWS::KendraRanking::Tag), "Tags", required: true

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200 response
  # with an empty HTTP body.
  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied due to request throttling. Please reduce the
  # number of requests and try again.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  # The request information to remove a tag from a rescore execution plan. A
  # rescore execution plan is an Amazon Kendra Intelligent Ranking resource
  # used for provisioning the `Rescore` API.
  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the rescore execution plan to remove
    # the tag.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of tag keys to remove from the rescore execution plan. If a tag
    # key does not exist on the resource, it is ignored.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200 response
  # with an empty HTTP body.
  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateRescoreExecutionPlanRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the rescore execution plan that you want to update.
    member id : ::String, "Id", required: true

    # A new name for the rescore execution plan.
    member name : ::String, "Name"

    # A new description for the rescore execution plan.
    member description : ::String, "Description"

    # You can set additional capacity units to meet the needs of your
    # rescore execution plan. You are given a single capacity unit by
    # default. If you want to use the default capacity, you don't set
    # additional capacity units. For more information on the default
    # capacity and additional capacity units, see [Adjusting
    # capacity](https://docs.aws.amazon.com/kendra/latest/dg/adjusting-capacity.html).
    member capacity_units : AWS::KendraRanking::CapacityUnitsConfiguration, "CapacityUnits"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints set by the Amazon Kendra
  # Intelligent Ranking service. Please provide the correct input and try
  # again.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end
end
