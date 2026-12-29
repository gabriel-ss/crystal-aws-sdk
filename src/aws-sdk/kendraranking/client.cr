require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::KendraRanking
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("AWSKendraRerankingFrontendService", "kendra-ranking", config, sdk_id: "Kendra Ranking")
    end

    # Creates a rescore execution plan. A rescore execution plan is an
    # Amazon Kendra Intelligent Ranking resource used for provisioning the
    # `Rescore` API. You set the number of capacity units that you require
    # for Amazon Kendra Intelligent Ranking to rescore or re-rank a search
    # service's results.
    #
    # For an example of using the `CreateRescoreExecutionPlan` API,
    # including using the Python and Java SDKs, see [Semantically ranking a
    # search service's
    # results](https://docs.aws.amazon.com/kendra/latest/dg/search-service-rerank.html).
    cbor_operation create_rescore_execution_plan, "CreateRescoreExecutionPlan", ::AWS::KendraRanking::CreateRescoreExecutionPlanRequest, ::AWS::KendraRanking::CreateRescoreExecutionPlanResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a rescore execution plan. A rescore execution plan is an
    # Amazon Kendra Intelligent Ranking resource used for provisioning the
    # `Rescore` API.
    cbor_operation delete_rescore_execution_plan, "DeleteRescoreExecutionPlan", ::AWS::KendraRanking::DeleteRescoreExecutionPlanRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a rescore execution plan. A rescore execution
    # plan is an Amazon Kendra Intelligent Ranking resource used for
    # provisioning the `Rescore` API.
    cbor_operation describe_rescore_execution_plan, "DescribeRescoreExecutionPlan", ::AWS::KendraRanking::DescribeRescoreExecutionPlanRequest, ::AWS::KendraRanking::DescribeRescoreExecutionPlanResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists your rescore execution plans. A rescore execution plan is an
    # Amazon Kendra Intelligent Ranking resource used for provisioning the
    # `Rescore` API.
    cbor_operation list_rescore_execution_plans, "ListRescoreExecutionPlans", ::AWS::KendraRanking::ListRescoreExecutionPlansRequest, ::AWS::KendraRanking::ListRescoreExecutionPlansResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Gets a list of tags associated with a specified resource. A rescore
    # execution plan is an example of a resource that can have tags
    # associated with it.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::KendraRanking::ListTagsForResourceRequest, ::AWS::KendraRanking::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceUnavailableException, ThrottlingException, ValidationException]

    # Rescores or re-ranks search results from a search service such as
    # OpenSearch (self managed). You use the semantic search capabilities of
    # Amazon Kendra Intelligent Ranking to improve the search service's
    # results.
    cbor_operation rescore, "Rescore", ::AWS::KendraRanking::RescoreRequest, ::AWS::KendraRanking::RescoreResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds a specified tag to a specified rescore execution plan. A rescore
    # execution plan is an Amazon Kendra Intelligent Ranking resource used
    # for provisioning the `Rescore` API. If the tag already exists, the
    # existing value is replaced with the new value.
    cbor_operation tag_resource, "TagResource", ::AWS::KendraRanking::TagResourceRequest, ::AWS::KendraRanking::TagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceUnavailableException, ThrottlingException, ValidationException]

    # Removes a tag from a rescore execution plan. A rescore execution plan
    # is an Amazon Kendra Intelligent Ranking resource used for provisioning
    # the `Rescore` operation.
    cbor_operation untag_resource, "UntagResource", ::AWS::KendraRanking::UntagResourceRequest, ::AWS::KendraRanking::UntagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceUnavailableException, ThrottlingException, ValidationException]

    # Updates a rescore execution plan. A rescore execution plan is an
    # Amazon Kendra Intelligent Ranking resource used for provisioning the
    # `Rescore` API. You can update the number of capacity units you require
    # for Amazon Kendra Intelligent Ranking to rescore or re-rank a search
    # service's results.
    cbor_operation update_rescore_execution_plan, "UpdateRescoreExecutionPlan", ::AWS::KendraRanking::UpdateRescoreExecutionPlanRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    def list_rescore_execution_plans_pages(input : ListRescoreExecutionPlansRequest) : ::Iterator(ListRescoreExecutionPlansResponse)
      Paginators::ListRescoreExecutionPlans.new(self, input)
    end

    define_kwargs_overload(:list_rescore_execution_plans_pages, ListRescoreExecutionPlansRequest, ::Iterator(ListRescoreExecutionPlansResponse))

    def list_rescore_execution_plans_each_item(input : ListRescoreExecutionPlansRequest) : ::Iterator(RescoreExecutionPlanSummary)
      list_rescore_execution_plans_pages(input).flat_map do |page|
        page.summary_items || ::Array(RescoreExecutionPlanSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rescore_execution_plans_each_item, ListRescoreExecutionPlansRequest, ::Iterator(RescoreExecutionPlanSummary))
    OPERATIONS = {
      {name: :create_rescore_execution_plan, input: CreateRescoreExecutionPlanRequest, output: CreateRescoreExecutionPlanResponse, kind: :request},
      {name: :delete_rescore_execution_plan, input: DeleteRescoreExecutionPlanRequest, output: Nil, kind: :request},
      {name: :describe_rescore_execution_plan, input: DescribeRescoreExecutionPlanRequest, output: DescribeRescoreExecutionPlanResponse, kind: :request},
      {name: :list_rescore_execution_plans, input: ListRescoreExecutionPlansRequest, output: ListRescoreExecutionPlansResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :rescore, input: RescoreRequest, output: RescoreResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_rescore_execution_plan, input: UpdateRescoreExecutionPlanRequest, output: Nil, kind: :request},
    }
  end
end
