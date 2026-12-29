require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MarketplaceCatalog
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("catalog.marketplace", config, signing_name: "aws-marketplace", sdk_id: "Marketplace Catalog")
    end

    # Returns metadata and content for multiple entities. This is the Batch
    # version of the `DescribeEntity` API and uses the same IAM permission
    # action as `DescribeEntity` API.
    rest_operation batch_describe_entities, "BatchDescribeEntities", ::AWS::MarketplaceCatalog::BatchDescribeEntitiesRequest, ::AWS::MarketplaceCatalog::BatchDescribeEntitiesResponse, "POST", "/BatchDescribeEntities",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, ThrottlingException, ValidationException]

    # Used to cancel an open change request. Must be sent before the status
    # of the request changes to `APPLYING`, the final stage of completing
    # your change request. You can describe a change during the 60-day
    # request history retention period for API calls.
    rest_operation cancel_change_set, "CancelChangeSet", ::AWS::MarketplaceCatalog::CancelChangeSetRequest, ::AWS::MarketplaceCatalog::CancelChangeSetResponse, "PATCH", "/CancelChangeSet",
      errors: [AccessDeniedException, InternalServiceException, ResourceInUseException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a resource-based policy on an entity that is identified by its
    # resource ARN.
    rest_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::MarketplaceCatalog::DeleteResourcePolicyRequest, ::AWS::MarketplaceCatalog::DeleteResourcePolicyResponse, "DELETE", "/DeleteResourcePolicy",
      errors: [AccessDeniedException, InternalServiceException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the metadata and detailed results of a single assessment,
    # including the framework that was evaluated, the overall assessment
    # result, and a paginated list of individual control evaluation results.
    #
    # To list available assessments before describing one, use the
    # `ListAssessments` action.
    rest_operation describe_assessment, "DescribeAssessment", ::AWS::MarketplaceCatalog::DescribeAssessmentRequest, ::AWS::MarketplaceCatalog::DescribeAssessmentResponse, "POST", "/DescribeAssessment",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Provides information about a given change set.
    rest_operation describe_change_set, "DescribeChangeSet", ::AWS::MarketplaceCatalog::DescribeChangeSetRequest, ::AWS::MarketplaceCatalog::DescribeChangeSetResponse, "GET", "/DescribeChangeSet",
      errors: [AccessDeniedException, InternalServiceException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the metadata and content of the entity.
    rest_operation describe_entity, "DescribeEntity", ::AWS::MarketplaceCatalog::DescribeEntityRequest, ::AWS::MarketplaceCatalog::DescribeEntityResponse, "GET", "/DescribeEntity",
      errors: [AccessDeniedException, InternalServiceException, ResourceNotFoundException, ResourceNotSupportedException, ThrottlingException, ValidationException]

    # Gets a resource-based policy of an entity that is identified by its
    # resource ARN.
    rest_operation get_resource_policy, "GetResourcePolicy", ::AWS::MarketplaceCatalog::GetResourcePolicyRequest, ::AWS::MarketplaceCatalog::GetResourcePolicyResponse, "GET", "/GetResourcePolicy",
      errors: [AccessDeniedException, InternalServiceException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a paginated list of assessments associated with an entity or
    # change set in AWS Marketplace. An *assessment* is the result of
    # evaluating a product or change set against a framework, such as AMI
    # Security or Container Security.
    #
    # Use the `AssessmentTargetFilter` to scope results to a specific entity
    # or change set, and use `FrameworkFilters` to scope results to a single
    # framework. To retrieve detailed control-level results for an
    # individual assessment, use the `DescribeAssessment` action.
    #
    # Results are sorted by assessment creation time in descending order.
    rest_operation list_assessments, "ListAssessments", ::AWS::MarketplaceCatalog::ListAssessmentsRequest, ::AWS::MarketplaceCatalog::ListAssessmentsResponse, "POST", "/ListAssessments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, ThrottlingException, ValidationException]

    # Returns the list of change sets owned by the account being used to
    # make the call. You can filter this list by providing any combination
    # of `entityId`, `ChangeSetName`, and status. If you provide more than
    # one filter, the API operation applies a logical AND between the
    # filters.
    #
    # You can describe a change during the 60-day request history retention
    # period for API calls.
    rest_operation list_change_sets, "ListChangeSets", ::AWS::MarketplaceCatalog::ListChangeSetsRequest, ::AWS::MarketplaceCatalog::ListChangeSetsResponse, "POST", "/ListChangeSets",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, ThrottlingException, ValidationException]

    # Provides the list of entities of a given type.
    rest_operation list_entities, "ListEntities", ::AWS::MarketplaceCatalog::ListEntitiesRequest, ::AWS::MarketplaceCatalog::ListEntitiesResponse, "POST", "/ListEntities",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all tags that have been added to a resource (either an
    # [entity](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/welcome.html#catalog-api-entities)
    # or [change
    # set](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/welcome.html#working-with-change-sets)).
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::MarketplaceCatalog::ListTagsForResourceRequest, ::AWS::MarketplaceCatalog::ListTagsForResourceResponse, "POST", "/ListTagsForResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Attaches a resource-based policy to an entity. Examples of an entity
    # include: `AmiProduct` and `ContainerProduct`.
    rest_operation put_resource_policy, "PutResourcePolicy", ::AWS::MarketplaceCatalog::PutResourcePolicyRequest, ::AWS::MarketplaceCatalog::PutResourcePolicyResponse, "POST", "/PutResourcePolicy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Starts an assessment of a product entity against a framework. An
    # *assessment* is the result of evaluating an entity against the
    # controls of a framework. You choose the controls to run and provide
    # the input that each control needs.
    #
    # The assessment runs asynchronously. This action returns the ID of the
    # assessment immediately. To get its status and the results of each
    # control, use the `DescribeAssessment` action. To find assessments that
    # you started earlier, use the `ListAssessments` action.
    rest_operation start_assessment, "StartAssessment", ::AWS::MarketplaceCatalog::StartAssessmentRequest, ::AWS::MarketplaceCatalog::StartAssessmentResponse, "POST", "/StartAssessment",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, ResourceInUseException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Allows you to request changes for your entities. Within a single
    # `ChangeSet`, you can't start the same change type against the same
    # entity multiple times. Additionally, when a `ChangeSet` is running,
    # all the entities targeted by the different changes are locked until
    # the change set has completed (either succeeded, cancelled, or failed).
    # If you try to start a change set containing a change against an entity
    # that is already locked, you will receive a `ResourceInUseException`
    # error.
    #
    # For example, you can't start the `ChangeSet` described in the
    # [example](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/API_StartChangeSet.html#API_StartChangeSet_Examples)
    # later in this topic because it contains two changes to run the same
    # change type (`AddRevisions`) against the same entity (`entity-id@1`).
    #
    # For more information about working with change sets, see [Working with
    # change
    # sets](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/welcome.html#working-with-change-sets).
    # For information about change types for single-AMI products, see
    # [Working with single-AMI
    # products](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/ami-products.html#working-with-single-AMI-products).
    # Also, for more information about change types available for
    # container-based products, see [Working with container
    # products](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/container-products.html#working-with-container-products).
    #
    # To download "DetailsDocument" shapes, see
    # [Python](https://github.com/awslabs/aws-marketplace-catalog-api-shapes-for-python)
    # and
    # [Java](https://github.com/awslabs/aws-marketplace-catalog-api-shapes-for-java/tree/main)
    # shapes on GitHub.
    rest_operation start_change_set, "StartChangeSet", ::AWS::MarketplaceCatalog::StartChangeSetRequest, ::AWS::MarketplaceCatalog::StartChangeSetResponse, "POST", "/StartChangeSet",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, ResourceInUseException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Tags a resource (either an
    # [entity](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/welcome.html#catalog-api-entities)
    # or [change
    # set](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/welcome.html#working-with-change-sets)).
    rest_operation tag_resource, "TagResource", ::AWS::MarketplaceCatalog::TagResourceRequest, ::AWS::MarketplaceCatalog::TagResourceResponse, "POST", "/TagResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes a tag or list of tags from a resource (either an
    # [entity](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/welcome.html#catalog-api-entities)
    # or [change
    # set](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/welcome.html#working-with-change-sets)).
    rest_operation untag_resource, "UntagResource", ::AWS::MarketplaceCatalog::UntagResourceRequest, ::AWS::MarketplaceCatalog::UntagResourceResponse, "POST", "/UntagResource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def describe_assessment_pages(input : DescribeAssessmentRequest) : ::Iterator(DescribeAssessmentResponse)
      Paginators::DescribeAssessment.new(self, input)
    end

    define_kwargs_overload(:describe_assessment_pages, DescribeAssessmentRequest, ::Iterator(DescribeAssessmentResponse))

    def describe_assessment_each_item(input : DescribeAssessmentRequest) : ::Iterator(ControlAssessment)
      describe_assessment_pages(input).flat_map do |page|
        page.control_assessments || ::Array(ControlAssessment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_assessment_each_item, DescribeAssessmentRequest, ::Iterator(ControlAssessment))

    def list_assessments_pages(input : ListAssessmentsRequest) : ::Iterator(ListAssessmentsResponse)
      Paginators::ListAssessments.new(self, input)
    end

    define_kwargs_overload(:list_assessments_pages, ListAssessmentsRequest, ::Iterator(ListAssessmentsResponse))

    def list_assessments_each_item(input : ListAssessmentsRequest) : ::Iterator(AssessmentSummary)
      list_assessments_pages(input).flat_map do |page|
        page.assessment_summary_list || ::Array(AssessmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assessments_each_item, ListAssessmentsRequest, ::Iterator(AssessmentSummary))

    def list_change_sets_pages(input : ListChangeSetsRequest) : ::Iterator(ListChangeSetsResponse)
      Paginators::ListChangeSets.new(self, input)
    end

    define_kwargs_overload(:list_change_sets_pages, ListChangeSetsRequest, ::Iterator(ListChangeSetsResponse))

    def list_change_sets_each_item(input : ListChangeSetsRequest) : ::Iterator(ChangeSetSummaryListItem)
      list_change_sets_pages(input).flat_map do |page|
        page.change_set_summary_list || ::Array(ChangeSetSummaryListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_change_sets_each_item, ListChangeSetsRequest, ::Iterator(ChangeSetSummaryListItem))

    def list_entities_pages(input : ListEntitiesRequest) : ::Iterator(ListEntitiesResponse)
      Paginators::ListEntities.new(self, input)
    end

    define_kwargs_overload(:list_entities_pages, ListEntitiesRequest, ::Iterator(ListEntitiesResponse))

    def list_entities_each_item(input : ListEntitiesRequest) : ::Iterator(EntitySummary)
      list_entities_pages(input).flat_map do |page|
        page.entity_summary_list || ::Array(EntitySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_entities_each_item, ListEntitiesRequest, ::Iterator(EntitySummary))
    OPERATIONS = {
      {name: :batch_describe_entities, input: BatchDescribeEntitiesRequest, output: BatchDescribeEntitiesResponse, kind: :request},
      {name: :cancel_change_set, input: CancelChangeSetRequest, output: CancelChangeSetResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :describe_assessment, input: DescribeAssessmentRequest, output: DescribeAssessmentResponse, kind: :request},
      {name: :describe_change_set, input: DescribeChangeSetRequest, output: DescribeChangeSetResponse, kind: :request},
      {name: :describe_entity, input: DescribeEntityRequest, output: DescribeEntityResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :list_assessments, input: ListAssessmentsRequest, output: ListAssessmentsResponse, kind: :request},
      {name: :list_change_sets, input: ListChangeSetsRequest, output: ListChangeSetsResponse, kind: :request},
      {name: :list_entities, input: ListEntitiesRequest, output: ListEntitiesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :start_assessment, input: StartAssessmentRequest, output: StartAssessmentResponse, kind: :request},
      {name: :start_change_set, input: StartChangeSetRequest, output: StartChangeSetResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
    }
  end
end
