require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CodeGuruReviewer
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("codeguru-reviewer", config, sdk_id: "CodeGuru Reviewer")
    end

    # Use to associate an Amazon Web Services CodeCommit repository or a
    # repository managed by Amazon Web Services CodeStar Connections with
    # Amazon CodeGuru Reviewer. When you associate a repository, CodeGuru
    # Reviewer reviews source code changes in the repository's pull requests
    # and provides automatic recommendations. You can view recommendations
    # using the CodeGuru Reviewer console. For more information, see
    # [Recommendations in Amazon CodeGuru
    # Reviewer](https://docs.aws.amazon.com/codeguru/latest/reviewer-ug/recommendations.html)
    # in the *Amazon CodeGuru Reviewer User Guide.*
    #
    # If you associate a CodeCommit or S3 repository, it must be in the same
    # Amazon Web Services Region and Amazon Web Services account where its
    # CodeGuru Reviewer code reviews are configured.
    #
    # Bitbucket and GitHub Enterprise Server repositories are managed by
    # Amazon Web Services CodeStar Connections to connect to CodeGuru
    # Reviewer. For more information, see [Associate a
    # repository](https://docs.aws.amazon.com/codeguru/latest/reviewer-ug/getting-started-associate-repository.html)
    # in the *Amazon CodeGuru Reviewer User Guide.*
    #
    # **Note:**
    #
    # You cannot use the CodeGuru Reviewer SDK or the Amazon Web Services
    # CLI to associate a GitHub repository with Amazon CodeGuru Reviewer. To
    # associate a GitHub repository, use the console. For more information,
    # see [Getting started with CodeGuru
    # Reviewer](https://docs.aws.amazon.com/codeguru/latest/reviewer-ug/getting-started-with-guru.html)
    # in the *CodeGuru Reviewer User Guide.*
    rest_operation associate_repository, "AssociateRepository", ::AWS::CodeGuruReviewer::AssociateRepositoryRequest, ::AWS::CodeGuruReviewer::AssociateRepositoryResponse, "POST", "/associations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Use to create a code review with a
    # [CodeReviewType](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_CodeReviewType.html)
    # of `RepositoryAnalysis`. This type of code review analyzes all code
    # under a specified branch in an associated repository. `PullRequest`
    # code reviews are automatically triggered by a pull request.
    rest_operation create_code_review, "CreateCodeReview", ::AWS::CodeGuruReviewer::CreateCodeReviewRequest, ::AWS::CodeGuruReviewer::CreateCodeReviewResponse, "POST", "/codereviews",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Returns the metadata associated with the code review along with its
    # status.
    rest_operation describe_code_review, "DescribeCodeReview", ::AWS::CodeGuruReviewer::DescribeCodeReviewRequest, ::AWS::CodeGuruReviewer::DescribeCodeReviewResponse, "GET", "/codereviews/{CodeReviewArn}", path_shape: "DescribeCodeReviewRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Describes the customer feedback for a CodeGuru Reviewer
    # recommendation.
    rest_operation describe_recommendation_feedback, "DescribeRecommendationFeedback", ::AWS::CodeGuruReviewer::DescribeRecommendationFeedbackRequest, ::AWS::CodeGuruReviewer::DescribeRecommendationFeedbackResponse, "GET", "/feedback/{CodeReviewArn}", path_shape: "DescribeRecommendationFeedbackRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a
    # [RepositoryAssociation](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_RepositoryAssociation.html)
    # object that contains information about the requested repository
    # association.
    rest_operation describe_repository_association, "DescribeRepositoryAssociation", ::AWS::CodeGuruReviewer::DescribeRepositoryAssociationRequest, ::AWS::CodeGuruReviewer::DescribeRepositoryAssociationResponse, "GET", "/associations/{AssociationArn}", path_shape: "DescribeRepositoryAssociationRequest",
      errors: [AccessDeniedException, InternalServerException, NotFoundException, ThrottlingException, ValidationException]

    # Removes the association between Amazon CodeGuru Reviewer and a
    # repository.
    rest_operation disassociate_repository, "DisassociateRepository", ::AWS::CodeGuruReviewer::DisassociateRepositoryRequest, ::AWS::CodeGuruReviewer::DisassociateRepositoryResponse, "DELETE", "/associations/{AssociationArn}", path_shape: "DisassociateRepositoryRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, NotFoundException, ThrottlingException, ValidationException]

    # Lists all the code reviews that the customer has created in the past
    # 90 days.
    rest_operation list_code_reviews, "ListCodeReviews", ::AWS::CodeGuruReviewer::ListCodeReviewsRequest, ::AWS::CodeGuruReviewer::ListCodeReviewsResponse, "GET", "/codereviews",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a list of
    # [RecommendationFeedbackSummary](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_RecommendationFeedbackSummary.html)
    # objects that contain customer recommendation feedback for all CodeGuru
    # Reviewer users.
    rest_operation list_recommendation_feedback, "ListRecommendationFeedback", ::AWS::CodeGuruReviewer::ListRecommendationFeedbackRequest, ::AWS::CodeGuruReviewer::ListRecommendationFeedbackResponse, "GET", "/feedback/{CodeReviewArn}/RecommendationFeedback", path_shape: "ListRecommendationFeedbackRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the list of all recommendations for a completed code review.
    rest_operation list_recommendations, "ListRecommendations", ::AWS::CodeGuruReviewer::ListRecommendationsRequest, ::AWS::CodeGuruReviewer::ListRecommendationsResponse, "GET", "/codereviews/{CodeReviewArn}/Recommendations", path_shape: "ListRecommendationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of
    # [RepositoryAssociationSummary](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_RepositoryAssociationSummary.html)
    # objects that contain summary information about a repository
    # association. You can filter the returned list by
    # [ProviderType](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_RepositoryAssociationSummary.html#reviewer-Type-RepositoryAssociationSummary-ProviderType),
    # [Name](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_RepositoryAssociationSummary.html#reviewer-Type-RepositoryAssociationSummary-Name),
    # [State](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_RepositoryAssociationSummary.html#reviewer-Type-RepositoryAssociationSummary-State),
    # and
    # [Owner](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_RepositoryAssociationSummary.html#reviewer-Type-RepositoryAssociationSummary-Owner).
    rest_operation list_repository_associations, "ListRepositoryAssociations", ::AWS::CodeGuruReviewer::ListRepositoryAssociationsRequest, ::AWS::CodeGuruReviewer::ListRepositoryAssociationsResponse, "GET", "/associations",
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # Returns the list of tags associated with an associated repository
    # resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CodeGuruReviewer::ListTagsForResourceRequest, ::AWS::CodeGuruReviewer::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Stores customer feedback for a CodeGuru Reviewer recommendation. When
    # this API is called again with different reactions the previous
    # feedback is overwritten.
    rest_operation put_recommendation_feedback, "PutRecommendationFeedback", ::AWS::CodeGuruReviewer::PutRecommendationFeedbackRequest, ::AWS::CodeGuruReviewer::PutRecommendationFeedbackResponse, "PUT", "/feedback",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds one or more tags to an associated repository.
    rest_operation tag_resource, "TagResource", ::AWS::CodeGuruReviewer::TagResourceRequest, ::AWS::CodeGuruReviewer::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes a tag from an associated repository.
    rest_operation untag_resource, "UntagResource", ::AWS::CodeGuruReviewer::UntagResourceRequest, ::AWS::CodeGuruReviewer::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    def list_code_reviews_pages(input : ListCodeReviewsRequest) : ::Iterator(ListCodeReviewsResponse)
      Paginators::ListCodeReviews.new(self, input)
    end

    define_kwargs_overload(:list_code_reviews_pages, ListCodeReviewsRequest, ::Iterator(ListCodeReviewsResponse))

    def list_code_reviews_each_item(input : ListCodeReviewsRequest) : ::Iterator(CodeReviewSummary)
      list_code_reviews_pages(input).flat_map do |page|
        page.code_review_summaries || ::Array(CodeReviewSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_code_reviews_each_item, ListCodeReviewsRequest, ::Iterator(CodeReviewSummary))

    def list_recommendation_feedback_pages(input : ListRecommendationFeedbackRequest) : ::Iterator(ListRecommendationFeedbackResponse)
      Paginators::ListRecommendationFeedback.new(self, input)
    end

    define_kwargs_overload(:list_recommendation_feedback_pages, ListRecommendationFeedbackRequest, ::Iterator(ListRecommendationFeedbackResponse))

    def list_recommendation_feedback_each_item(input : ListRecommendationFeedbackRequest) : ::Iterator(RecommendationFeedbackSummary)
      list_recommendation_feedback_pages(input).flat_map do |page|
        page.recommendation_feedback_summaries || ::Array(RecommendationFeedbackSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommendation_feedback_each_item, ListRecommendationFeedbackRequest, ::Iterator(RecommendationFeedbackSummary))

    def list_recommendations_pages(input : ListRecommendationsRequest) : ::Iterator(ListRecommendationsResponse)
      Paginators::ListRecommendations.new(self, input)
    end

    define_kwargs_overload(:list_recommendations_pages, ListRecommendationsRequest, ::Iterator(ListRecommendationsResponse))

    def list_recommendations_each_item(input : ListRecommendationsRequest) : ::Iterator(RecommendationSummary)
      list_recommendations_pages(input).flat_map do |page|
        page.recommendation_summaries || ::Array(RecommendationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommendations_each_item, ListRecommendationsRequest, ::Iterator(RecommendationSummary))

    def list_repository_associations_pages(input : ListRepositoryAssociationsRequest) : ::Iterator(ListRepositoryAssociationsResponse)
      Paginators::ListRepositoryAssociations.new(self, input)
    end

    define_kwargs_overload(:list_repository_associations_pages, ListRepositoryAssociationsRequest, ::Iterator(ListRepositoryAssociationsResponse))

    def list_repository_associations_each_item(input : ListRepositoryAssociationsRequest) : ::Iterator(RepositoryAssociationSummary)
      list_repository_associations_pages(input).flat_map do |page|
        page.repository_association_summaries || ::Array(RepositoryAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_repository_associations_each_item, ListRepositoryAssociationsRequest, ::Iterator(RepositoryAssociationSummary))

    # Wait until a code review is complete.
    def wait_until_code_review_completed(input : DescribeCodeReviewRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeCodeReviewResponse
      AWS::Waiters.poll(
        waiter_name: "CodeReviewCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeCodeReviewResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_code_review(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.code_review).try(&.state).try { |__v| __v.to_s == "Completed" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.code_review).try(&.state).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.code_review).try(&.state).try { |__v| __v.to_s == "Pending" }))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeCodeReviewResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_code_review_completed, DescribeCodeReviewRequest, DescribeCodeReviewResponse)

    # Wait until a repository association is complete.
    def wait_until_repository_association_succeeded(input : DescribeRepositoryAssociationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeRepositoryAssociationResponse
      AWS::Waiters.poll(
        waiter_name: "RepositoryAssociationSucceeded",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeRepositoryAssociationResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_repository_association(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.repository_association).try(&.state).try { |__v| __v.to_s == "Associated" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.repository_association).try(&.state).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.repository_association).try(&.state).try { |__v| __v.to_s == "Associating" }))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeRepositoryAssociationResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_repository_association_succeeded, DescribeRepositoryAssociationRequest, DescribeRepositoryAssociationResponse)
    OPERATIONS = {
      {name: :associate_repository, input: AssociateRepositoryRequest, output: AssociateRepositoryResponse, kind: :request},
      {name: :create_code_review, input: CreateCodeReviewRequest, output: CreateCodeReviewResponse, kind: :request},
      {name: :describe_code_review, input: DescribeCodeReviewRequest, output: DescribeCodeReviewResponse, kind: :request},
      {name: :describe_recommendation_feedback, input: DescribeRecommendationFeedbackRequest, output: DescribeRecommendationFeedbackResponse, kind: :request},
      {name: :describe_repository_association, input: DescribeRepositoryAssociationRequest, output: DescribeRepositoryAssociationResponse, kind: :request},
      {name: :disassociate_repository, input: DisassociateRepositoryRequest, output: DisassociateRepositoryResponse, kind: :request},
      {name: :list_code_reviews, input: ListCodeReviewsRequest, output: ListCodeReviewsResponse, kind: :request},
      {name: :list_recommendation_feedback, input: ListRecommendationFeedbackRequest, output: ListRecommendationFeedbackResponse, kind: :request},
      {name: :list_recommendations, input: ListRecommendationsRequest, output: ListRecommendationsResponse, kind: :request},
      {name: :list_repository_associations, input: ListRepositoryAssociationsRequest, output: ListRepositoryAssociationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_recommendation_feedback, input: PutRecommendationFeedbackRequest, output: PutRecommendationFeedbackResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
    }
  end
end
