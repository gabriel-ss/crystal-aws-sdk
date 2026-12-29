require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CodeGuruReviewer
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruReviewer::AnalysisType, AnalysisType,
    {Security, "Security", ""},
    {CodeQuality, "CodeQuality", ""},
  )

  class AssociateRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The repository to associate.
    member repository : AWS::CodeGuruReviewer::Repository, "Repository", required: true

    # Amazon CodeGuru Reviewer uses this value to prevent the accidental
    # creation of duplicate repository associations if there are failures
    # and retries.
    member client_request_token : ::String, "ClientRequestToken"

    # An array of key-value pairs used to tag an associated repository. A
    # tag is a custom attribute label with two parts:
    #
    # - A *tag key* (for example, `CostCenter`, `Environment`, `Project`, or
    #   `Secret`). Tag keys are case sensitive.
    # - An optional field known as a *tag value* (for example,
    #   `111122223333`, `Production`, or a team name). Omitting the tag
    #   value is the same as using an empty string. Like tag keys, tag
    #   values are case sensitive.
    member tags : ::Hash(::String, ::String), "Tags"

    # A `KMSKeyDetails` object that contains:
    #
    # - The encryption option for this repository association. It is either
    #   owned by Amazon Web Services Key Management Service (KMS)
    #   (`AWS_OWNED_CMK`) or customer managed (`CUSTOMER_MANAGED_CMK`).
    # - The ID of the Amazon Web Services KMS key that is associated with
    #   this repository association.
    member kms_key_details : AWS::CodeGuruReviewer::KMSKeyDetails, "KMSKeyDetails"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class AssociateRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the repository association.
    member repository_association : AWS::CodeGuruReviewer::RepositoryAssociation, "RepositoryAssociation"

    # An array of key-value pairs used to tag an associated repository. A
    # tag is a custom attribute label with two parts:
    #
    # - A *tag key* (for example, `CostCenter`, `Environment`, `Project`, or
    #   `Secret`). Tag keys are case sensitive.
    # - An optional field known as a *tag value* (for example,
    #   `111122223333`, `Production`, or a team name). Omitting the tag
    #   value is the same as using an empty string. Like tag keys, tag
    #   values are case sensitive.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # A type of
  # [SourceCodeType](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_SourceCodeType)
  # that specifies a code diff between a source and destination branch in an
  # associated repository.
  class BranchDiffSourceCodeType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source branch for a diff in an associated repository.
    member source_branch_name : ::String, "SourceBranchName", required: true

    # **Required.**
    # The destination branch for a diff in an associated repository.
    member destination_branch_name : ::String, "DestinationBranchName", required: true

    define_shape_methods
  end

  # Code artifacts are source code artifacts and build artifacts used in a
  # repository analysis or a pull request review.
  #
  # - Source code artifacts are source code files in a Git repository that
  #   are compressed into a .zip file.
  # - Build artifacts are .jar or .class files that are compressed in a .zip
  #   file.
  class CodeArtifacts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 object key for a source code .zip file. This is required for
    # all code reviews.
    member source_code_artifacts_object_key : ::String, "SourceCodeArtifactsObjectKey", required: true

    # The S3 object key for a build artifacts .zip file that contains .jar
    # or .class files. This is required for a code review with security
    # analysis. For more information, see [Create code reviews with GitHub
    # Actions](https://docs.aws.amazon.com/codeguru/latest/reviewer-ug/working-with-cicd.html)
    # in the *Amazon CodeGuru Reviewer User Guide*.
    member build_artifacts_object_key : ::String, "BuildArtifactsObjectKey"

    define_shape_methods
  end

  # Information about an Amazon Web Services CodeCommit repository. The
  # CodeCommit repository must be in the same Amazon Web Services Region and
  # Amazon Web Services account where its CodeGuru Reviewer code reviews are
  # configured.
  class CodeCommitRepository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon Web Services CodeCommit repository. For more
    # information, see
    # [repositoryName](https://docs.aws.amazon.com/codecommit/latest/APIReference/API_GetRepository.html#CodeCommit-GetRepository-request-repositoryName)
    # in the *Amazon Web Services CodeCommit API Reference*.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # Information about a code review. A code review belongs to the associated
  # repository that contains the reviewed code.
  class CodeReview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the code review.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the
    # [CodeReview](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_CodeReview.html)
    # object.
    member code_review_arn : ::String, "CodeReviewArn"

    # The name of the repository.
    member repository_name : ::String, "RepositoryName"

    # The owner of the repository. For an Amazon Web Services CodeCommit
    # repository, this is the Amazon Web Services account ID of the account
    # that owns the repository. For a GitHub, GitHub Enterprise Server, or
    # Bitbucket repository, this is the username for the account that owns
    # the repository. For an S3 repository, it can be the username or Amazon
    # Web Services account ID.
    member owner : ::String, "Owner"

    # The type of repository that contains the reviewed code (for example,
    # GitHub or Bitbucket).
    member provider_type : (AWS::CodeGuruReviewer::ProviderType | ::String), "ProviderType", converter: AWS::CodeGuruReviewer::Converters::ProviderType

    # The valid code review states are:
    #
    # - `Completed`: The code review is complete.
    # - `Pending`: The code review started and has not completed or failed.
    # - `Failed`: The code review failed.
    # - `Deleting`: The code review is being deleted.
    member state : (AWS::CodeGuruReviewer::JobState | ::String), "State", converter: AWS::CodeGuruReviewer::Converters::JobState

    # The reason for the state of the code review.
    member state_reason : ::String, "StateReason"

    # The time, in milliseconds since the epoch, when the code review was
    # created.
    member created_time_stamp : ::Time, "CreatedTimeStamp", converter: AWS::JSON::EpochSecondsConverter

    # The time, in milliseconds since the epoch, when the code review was
    # last updated.
    member last_updated_time_stamp : ::Time, "LastUpdatedTimeStamp", converter: AWS::JSON::EpochSecondsConverter

    # The type of code review.
    member type_ : (AWS::CodeGuruReviewer::Type | ::String), "Type", converter: AWS::CodeGuruReviewer::Converters::Type

    # The pull request ID for the code review.
    member pull_request_id : ::String, "PullRequestId"

    # The type of the source code for the code review.
    member source_code_type : AWS::CodeGuruReviewer::SourceCodeType, "SourceCodeType"

    # The Amazon Resource Name (ARN) of the
    # [RepositoryAssociation](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_RepositoryAssociation.html)
    # that contains the reviewed source code. You can retrieve associated
    # repository ARNs by calling
    # [ListRepositoryAssociations](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_ListRepositoryAssociations.html).
    member association_arn : ::String, "AssociationArn"

    # The statistics from the code review.
    member metrics : AWS::CodeGuruReviewer::Metrics, "Metrics"

    # The types of analysis performed during a repository analysis or a pull
    # request review. You can specify either `Security`, `CodeQuality`, or
    # both.
    member analysis_types : ::Array((AWS::CodeGuruReviewer::AnalysisType | ::String)), "AnalysisTypes", converter: ::JSON::ArrayConverter(AWS::CodeGuruReviewer::Converters::AnalysisType)

    # The state of the `aws-codeguru-reviewer.yml` configuration file that
    # allows the configuration of the CodeGuru Reviewer analysis. The file
    # either exists, doesn't exist, or exists with errors at the root
    # directory of your repository.
    member config_file_state : (AWS::CodeGuruReviewer::ConfigFileState | ::String), "ConfigFileState", converter: AWS::CodeGuruReviewer::Converters::ConfigFileState

    define_shape_methods
  end

  # Information about the summary of the code review.
  class CodeReviewSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the code review.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the
    # [CodeReview](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_CodeReview.html)
    # object.
    member code_review_arn : ::String, "CodeReviewArn"

    # The name of the repository.
    member repository_name : ::String, "RepositoryName"

    # The owner of the repository. For an Amazon Web Services CodeCommit
    # repository, this is the Amazon Web Services account ID of the account
    # that owns the repository. For a GitHub, GitHub Enterprise Server, or
    # Bitbucket repository, this is the username for the account that owns
    # the repository. For an S3 repository, it can be the username or Amazon
    # Web Services account ID.
    member owner : ::String, "Owner"

    # The provider type of the repository association.
    member provider_type : (AWS::CodeGuruReviewer::ProviderType | ::String), "ProviderType", converter: AWS::CodeGuruReviewer::Converters::ProviderType

    # The state of the code review.
    #
    # The valid code review states are:
    #
    # - `Completed`: The code review is complete.
    # - `Pending`: The code review started and has not completed or failed.
    # - `Failed`: The code review failed.
    # - `Deleting`: The code review is being deleted.
    member state : (AWS::CodeGuruReviewer::JobState | ::String), "State", converter: AWS::CodeGuruReviewer::Converters::JobState

    # The time, in milliseconds since the epoch, when the code review was
    # created.
    member created_time_stamp : ::Time, "CreatedTimeStamp", converter: AWS::JSON::EpochSecondsConverter

    # The time, in milliseconds since the epoch, when the code review was
    # last updated.
    member last_updated_time_stamp : ::Time, "LastUpdatedTimeStamp", converter: AWS::JSON::EpochSecondsConverter

    # The type of the code review.
    member type_ : (AWS::CodeGuruReviewer::Type | ::String), "Type", converter: AWS::CodeGuruReviewer::Converters::Type

    # The pull request ID for the code review.
    member pull_request_id : ::String, "PullRequestId"

    # The statistics from the code review.
    member metrics_summary : AWS::CodeGuruReviewer::MetricsSummary, "MetricsSummary"

    member source_code_type : AWS::CodeGuruReviewer::SourceCodeType, "SourceCodeType"

    define_shape_methods
  end

  # The type of a code review. There are two code review types:
  #
  # - `PullRequest` - A code review that is automatically triggered by a
  #   pull request on an associated repository.
  # - `RepositoryAnalysis` - A code review that analyzes all code under a
  #   specified branch in an associated repository. The associated
  #   repository is specified using its ARN in
  #   [CreateCodeReview](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_CreateCodeReview).
  class CodeReviewType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A code review that analyzes all code under a specified branch in an
    # associated repository. The associated repository is specified using
    # its ARN in
    # [CreateCodeReview](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_CreateCodeReview).
    member repository_analysis : AWS::CodeGuruReviewer::RepositoryAnalysis, "RepositoryAnalysis", required: true

    # They types of analysis performed during a repository analysis or a
    # pull request review. You can specify either `Security`, `CodeQuality`,
    # or both.
    member analysis_types : ::Array((AWS::CodeGuruReviewer::AnalysisType | ::String)), "AnalysisTypes", converter: ::JSON::ArrayConverter(AWS::CodeGuruReviewer::Converters::AnalysisType)

    define_shape_methods
  end

  # A type of
  # [SourceCodeType](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_SourceCodeType)
  # that specifies the commit diff for a pull request on an associated
  # repository. The `SourceCommit` and `DestinationCommit` fields are
  # required to do a pull request code review.
  class CommitDiffSourceCodeType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The SHA of the source commit used to generate a commit diff. This
    # field is required for a pull request code review.
    member source_commit : ::String, "SourceCommit"

    # The SHA of the destination commit used to generate a commit diff. This
    # field is required for a pull request code review.
    member destination_commit : ::String, "DestinationCommit"

    # The SHA of the merge base of a commit.
    member merge_base_commit : ::String, "MergeBaseCommit"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruReviewer::ConfigFileState, ConfigFileState,
    {Present, "Present", ""},
    {Absent, "Absent", ""},
    {PresentWithErrors, "PresentWithErrors", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested operation would cause a conflict with the current state of
  # a service resource associated with the request. Resolve the conflict
  # before retrying this request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateCodeReviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the code review. The name of each code review in your
    # Amazon Web Services account must be unique.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # [RepositoryAssociation](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_RepositoryAssociation.html)
    # object. You can retrieve this ARN by calling
    # [ListRepositoryAssociations](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_ListRepositoryAssociations.html).
    #
    # A code review can only be created on an associated repository. This is
    # the ARN of the associated repository.
    member repository_association_arn : ::String, "RepositoryAssociationArn", required: true

    # **Required.**
    # The type of code review to create. This is specified using a
    # [CodeReviewType](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_CodeReviewType.html)
    # object. You can create a code review only of type
    # `RepositoryAnalysis`.
    member type_ : AWS::CodeGuruReviewer::CodeReviewType, "Type", required: true

    # Amazon CodeGuru Reviewer uses this value to prevent the accidental
    # creation of duplicate code reviews if there are failures and retries.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCodeReviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code_review : AWS::CodeGuruReviewer::CodeReview, "CodeReview"

    define_shape_methods
  end

  class DescribeCodeReviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # [CodeReview](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_CodeReview.html)
    # object.
    member code_review_arn : ::String, "CodeReviewArn", ignore_serialize: true, required: true, http: {location: :label, wire: "CodeReviewArn"}

    define_shape_methods
  end

  class DescribeCodeReviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the code review.
    member code_review : AWS::CodeGuruReviewer::CodeReview, "CodeReview"

    define_shape_methods
  end

  class DescribeRecommendationFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # [CodeReview](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_CodeReview.html)
    # object.
    member code_review_arn : ::String, "CodeReviewArn", ignore_serialize: true, required: true, http: {location: :label, wire: "CodeReviewArn"}

    # **Required.**
    # The recommendation ID that can be used to track the provided
    # recommendations and then to collect the feedback.
    member recommendation_id : ::String, "RecommendationId", ignore_serialize: true, required: true, http: {location: :query, wire: "RecommendationId"}

    # Optional parameter to describe the feedback for a given user. If this
    # is not supplied, it defaults to the user making the request.
    #
    # The `UserId` is an IAM principal that can be specified as an Amazon
    # Web Services account ID or an Amazon Resource Name (ARN). For more
    # information, see [Specifying a
    # Principal](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html#Principal_specifying)
    # in the *Amazon Web Services Identity and Access Management User
    # Guide*.
    member user_id : ::String, "UserId", ignore_serialize: true, http: {location: :query, wire: "UserId"}

    define_shape_methods
  end

  class DescribeRecommendationFeedbackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The recommendation feedback given by the user.
    member recommendation_feedback : AWS::CodeGuruReviewer::RecommendationFeedback, "RecommendationFeedback"

    define_shape_methods
  end

  class DescribeRepositoryAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # [RepositoryAssociation](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_RepositoryAssociation.html)
    # object. You can retrieve this ARN by calling
    # [ListRepositoryAssociations](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_ListRepositoryAssociations.html).
    member association_arn : ::String, "AssociationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AssociationArn"}

    define_shape_methods
  end

  class DescribeRepositoryAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the repository association.
    member repository_association : AWS::CodeGuruReviewer::RepositoryAssociation, "RepositoryAssociation"

    # An array of key-value pairs used to tag an associated repository. A
    # tag is a custom attribute label with two parts:
    #
    # - A *tag key* (for example, `CostCenter`, `Environment`, `Project`, or
    #   `Secret`). Tag keys are case sensitive.
    # - An optional field known as a *tag value* (for example,
    #   `111122223333`, `Production`, or a team name). Omitting the tag
    #   value is the same as using an empty string. Like tag keys, tag
    #   values are case sensitive.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class DisassociateRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # [RepositoryAssociation](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_RepositoryAssociation.html)
    # object. You can retrieve this ARN by calling
    # [ListRepositoryAssociations](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_ListRepositoryAssociations.html).
    member association_arn : ::String, "AssociationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AssociationArn"}

    define_shape_methods
  end

  class DisassociateRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the disassociated repository.
    member repository_association : AWS::CodeGuruReviewer::RepositoryAssociation, "RepositoryAssociation"

    # An array of key-value pairs used to tag an associated repository. A
    # tag is a custom attribute label with two parts:
    #
    # - A *tag key* (for example, `CostCenter`, `Environment`, `Project`, or
    #   `Secret`). Tag keys are case sensitive.
    # - An optional field known as a *tag value* (for example,
    #   `111122223333`, `Production`, or a team name). Omitting the tag
    #   value is the same as using an empty string. Like tag keys, tag
    #   values are case sensitive.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruReviewer::EncryptionOption, EncryptionOption,
    {AoCmk, "AWS_OWNED_CMK", ""},
    {CmCmk, "CUSTOMER_MANAGED_CMK", ""},
  )

  # Information about an event. The event might be a push, pull request,
  # scheduled request, or another type of event.
  class EventInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the event. The possible names are `pull_request`,
    # `workflow_dispatch`, `schedule`, and `push`
    member name : ::String, "Name"

    # The state of an event. The state might be open, closed, or another
    # state.
    member state : ::String, "State"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The server encountered an internal error and is unable to complete the
  # request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruReviewer::JobState, JobState,
    {Completed, "Completed", ""},
    {Pending, "Pending", ""},
    {Failed, "Failed", ""},
    {Deleting, "Deleting", ""},
  )

  # An object that contains:
  #
  # - The encryption option for a repository association. It is either owned
  #   by Amazon Web Services Key Management Service (KMS) (`AWS_OWNED_CMK`)
  #   or customer managed (`CUSTOMER_MANAGED_CMK`).
  # - The ID of the Amazon Web Services KMS key that is associated with a
  #   repository association.
  class KMSKeyDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the Amazon Web Services KMS key that is associated with a
    # repository association.
    member kms_key_id : ::String, "KMSKeyId"

    # The encryption option for a repository association. It is either owned
    # by Amazon Web Services Key Management Service (KMS) (`AWS_OWNED_CMK`)
    # or customer managed (`CUSTOMER_MANAGED_CMK`).
    member encryption_option : (AWS::CodeGuruReviewer::EncryptionOption | ::String), "EncryptionOption", converter: AWS::CodeGuruReviewer::Converters::EncryptionOption

    define_shape_methods
  end

  class ListCodeReviewsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of provider types for filtering that needs to be applied before
    # displaying the result. For example, `providerTypes=[GitHub]` lists
    # code reviews from GitHub.
    member provider_types : ::Array((AWS::CodeGuruReviewer::ProviderType | ::String)), "ProviderTypes", converter: ::JSON::ArrayConverter(AWS::CodeGuruReviewer::Converters::ProviderType), ignore_serialize: true, http: {location: :query, wire: "ProviderTypes", list: true}

    # List of states for filtering that needs to be applied before
    # displaying the result. For example, `states=[Pending]` lists code
    # reviews in the Pending state.
    #
    # The valid code review states are:
    #
    # - `Completed`: The code review is complete.
    # - `Pending`: The code review started and has not completed or failed.
    # - `Failed`: The code review failed.
    # - `Deleting`: The code review is being deleted.
    member states : ::Array((AWS::CodeGuruReviewer::JobState | ::String)), "States", converter: ::JSON::ArrayConverter(AWS::CodeGuruReviewer::Converters::JobState), ignore_serialize: true, http: {location: :query, wire: "States", list: true}

    # List of repository names for filtering that needs to be applied before
    # displaying the result.
    member repository_names : ::Array(::String), "RepositoryNames", ignore_serialize: true, http: {location: :query, wire: "RepositoryNames", list: true}

    # **Required.**
    # The type of code reviews to list in the response.
    member type_ : (AWS::CodeGuruReviewer::Type | ::String), "Type", converter: AWS::CodeGuruReviewer::Converters::Type, ignore_serialize: true, required: true, http: {location: :query, wire: "Type"}

    # The maximum number of results that are returned per call. The default
    # is 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListCodeReviewsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of code reviews that meet the criteria of the request.
    member code_review_summaries : ::Array(AWS::CodeGuruReviewer::CodeReviewSummary), "CodeReviewSummaries"

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRecommendationFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results that are returned per call. The default
    # is 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # [CodeReview](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_CodeReview.html)
    # object.
    member code_review_arn : ::String, "CodeReviewArn", ignore_serialize: true, required: true, http: {location: :label, wire: "CodeReviewArn"}

    # An Amazon Web Services user's account ID or Amazon Resource Name
    # (ARN). Use this ID to query the recommendation feedback for a code
    # review from that user.
    #
    # The `UserId` is an IAM principal that can be specified as an Amazon
    # Web Services account ID or an Amazon Resource Name (ARN). For more
    # information, see [Specifying a
    # Principal](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html#Principal_specifying)
    # in the *Amazon Web Services Identity and Access Management User
    # Guide*.
    member user_ids : ::Array(::String), "UserIds", ignore_serialize: true, http: {location: :query, wire: "UserIds", list: true}

    # Used to query the recommendation feedback for a given recommendation.
    member recommendation_ids : ::Array(::String), "RecommendationIds", ignore_serialize: true, http: {location: :query, wire: "RecommendationIds", list: true}

    define_shape_methods
  end

  class ListRecommendationFeedbackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Recommendation feedback summaries corresponding to the code review
    # ARN.
    member recommendation_feedback_summaries : ::Array(AWS::CodeGuruReviewer::RecommendationFeedbackSummary), "RecommendationFeedbackSummaries"

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Pagination token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results that are returned per call. The default
    # is 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # [CodeReview](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_CodeReview.html)
    # object.
    member code_review_arn : ::String, "CodeReviewArn", ignore_serialize: true, required: true, http: {location: :label, wire: "CodeReviewArn"}

    define_shape_methods
  end

  class ListRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of recommendations for the requested code review.
    member recommendation_summaries : ::Array(AWS::CodeGuruReviewer::RecommendationSummary), "RecommendationSummaries"

    # Pagination token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRepositoryAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of provider types to use as a filter.
    member provider_types : ::Array((AWS::CodeGuruReviewer::ProviderType | ::String)), "ProviderTypes", converter: ::JSON::ArrayConverter(AWS::CodeGuruReviewer::Converters::ProviderType), ignore_serialize: true, http: {location: :query, wire: "ProviderType", list: true}

    # List of repository association states to use as a filter.
    #
    # The valid repository association states are:
    #
    # - **Associated**: The repository association is complete.
    # - **Associating**: CodeGuru Reviewer is: Setting up pull request
    #   notifications. This is required for pull requests to trigger a
    #   CodeGuru Reviewer review. If your repository `ProviderType` is
    #   `GitHub`, `GitHub Enterprise Server`, or `Bitbucket`, CodeGuru
    #   Reviewer creates webhooks in your repository to trigger CodeGuru
    #   Reviewer reviews. If you delete these webhooks, reviews of code in
    #   your repository cannot be triggered.
    # - Setting up source code access. This is required for CodeGuru
    #   Reviewer to securely clone code in your repository.
    #
    # **Failed**: The repository failed to associate or disassociate.
    #
    # **Disassociating**: CodeGuru Reviewer is removing the repository's
    # pull request notifications and source code access.
    #
    # **Disassociated**: CodeGuru Reviewer successfully disassociated the
    # repository. You can create a new association with this repository if
    # you want to review source code in it later. You can control access to
    # code reviews created in anassociated repository with tags after it has
    # been disassociated. For more information, see [Using tags to control
    # access to associated
    # repositories](https://docs.aws.amazon.com/codeguru/latest/reviewer-ug/auth-and-access-control-using-tags.html)
    # in the *Amazon CodeGuru Reviewer User Guide*.
    member states : ::Array((AWS::CodeGuruReviewer::RepositoryAssociationState | ::String)), "States", converter: ::JSON::ArrayConverter(AWS::CodeGuruReviewer::Converters::RepositoryAssociationState), ignore_serialize: true, http: {location: :query, wire: "State", list: true}

    # List of repository names to use as a filter.
    member names : ::Array(::String), "Names", ignore_serialize: true, http: {location: :query, wire: "Name", list: true}

    # List of owners to use as a filter. For Amazon Web Services CodeCommit,
    # it is the name of the CodeCommit account that was used to associate
    # the repository. For other repository source providers, such as
    # Bitbucket and GitHub Enterprise Server, this is name of the account
    # that was used to associate the repository.
    member owners : ::Array(::String), "Owners", ignore_serialize: true, http: {location: :query, wire: "Owner", list: true}

    # The maximum number of repository association results returned by
    # `ListRepositoryAssociations` in paginated output. When this parameter
    # is used, `ListRepositoryAssociations` only returns `maxResults`
    # results in a single page with a `nextToken` response element. The
    # remaining results of the initial request can be seen by sending
    # another `ListRepositoryAssociations` request with the returned
    # `nextToken` value. This value can be between 1 and 100. If this
    # parameter is not used, `ListRepositoryAssociations` returns up to 100
    # results and a `nextToken` value if applicable.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The `nextToken` value returned from a previous paginated
    # `ListRepositoryAssociations` request where `maxResults` was used and
    # the results exceeded the value of that parameter. Pagination continues
    # from the end of the previous results that returned the `nextToken`
    # value.
    #
    # **Note:**
    #
    # Treat this token as an opaque identifier that is only used to retrieve
    # the next items in a list and not for other programmatic purposes.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListRepositoryAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of repository associations that meet the criteria of the
    # request.
    member repository_association_summaries : ::Array(AWS::CodeGuruReviewer::RepositoryAssociationSummary), "RepositoryAssociationSummaries"

    # The `nextToken` value to include in a future `ListRecommendations`
    # request. When the results of a `ListRecommendations` request exceed
    # `maxResults`, this value can be used to retrieve the next page of
    # results. This value is `null` when there are no more results to
    # return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # [RepositoryAssociation](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_RepositoryAssociation.html)
    # object. You can retrieve this ARN by calling
    # [ListRepositoryAssociations](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_ListRepositoryAssociations.html).
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key-value pairs used to tag an associated repository. A
    # tag is a custom attribute label with two parts:
    #
    # - A *tag key* (for example, `CostCenter`, `Environment`, `Project`, or
    #   `Secret`). Tag keys are case sensitive.
    # - An optional field known as a *tag value* (for example,
    #   `111122223333`, `Production`, or a team name). Omitting the tag
    #   value is the same as using an empty string. Like tag keys, tag
    #   values are case sensitive.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # Information about the statistics from the code review.
  class Metrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # `MeteredLinesOfCodeCount` is the number of lines of code in the
    # repository where the code review happened. This does not include
    # non-code lines such as comments and blank lines.
    member metered_lines_of_code_count : ::Int64, "MeteredLinesOfCodeCount"

    # `SuppressedLinesOfCodeCount` is the number of lines of code in the
    # repository where the code review happened that CodeGuru Reviewer did
    # not analyze. The lines suppressed in the analysis is based on the
    # `excludeFiles` variable in the `aws-codeguru-reviewer.yml` file. This
    # number does not include non-code lines such as comments and blank
    # lines.
    member suppressed_lines_of_code_count : ::Int64, "SuppressedLinesOfCodeCount"

    # Total number of recommendations found in the code review.
    member findings_count : ::Int64, "FindingsCount"

    define_shape_methods
  end

  # Information about metrics summaries.
  class MetricsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lines of code metered in the code review. For the initial code review
    # pull request and all subsequent revisions, this includes all lines of
    # code in the files added to the pull request. In subsequent revisions,
    # for files that already existed in the pull request, this includes only
    # the changed lines of code. In both cases, this does not include
    # non-code lines such as comments and import statements. For example, if
    # you submit a pull request containing 5 files, each with 500 lines of
    # code, and in a subsequent revision you added a new file with 200 lines
    # of code, and also modified a total of 25 lines across the initial 5
    # files, `MeteredLinesOfCodeCount` includes the first 5 files (5 * 500 =
    # 2,500 lines), the new file (200 lines) and the 25 changed lines of
    # code for a total of 2,725 lines of code.
    member metered_lines_of_code_count : ::Int64, "MeteredLinesOfCodeCount"

    # Lines of code suppressed in the code review based on the
    # `excludeFiles` element in the `aws-codeguru-reviewer.yml` file. For
    # full repository analyses, this number includes all lines of code in
    # the files that are suppressed. For pull requests, this number only
    # includes the *changed* lines of code that are suppressed. In both
    # cases, this number does not include non-code lines such as comments
    # and import statements. For example, if you initiate a full repository
    # analysis on a repository containing 5 files, each file with 100 lines
    # of code, and 2 files are listed as excluded in the
    # `aws-codeguru-reviewer.yml` file, then `SuppressedLinesOfCodeCount`
    # returns 200 (2 * 100) as the total number of lines of code suppressed.
    # However, if you submit a pull request for the same repository, then
    # `SuppressedLinesOfCodeCount` only includes the lines in the 2 files
    # that changed. If only 1 of the 2 files changed in the pull request,
    # then `SuppressedLinesOfCodeCount` returns 100 (1 * 100) as the total
    # number of lines of code suppressed.
    member suppressed_lines_of_code_count : ::Int64, "SuppressedLinesOfCodeCount"

    # Total number of recommendations found in the code review.
    member findings_count : ::Int64, "FindingsCount"

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource specified in the request was not found.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruReviewer::ProviderType, ProviderType,
    {CodeCommit, "CodeCommit", ""},
    {GitHub, "GitHub", ""},
    {Bitbucket, "Bitbucket", ""},
    {GitHubEnterpriseServer, "GitHubEnterpriseServer", ""},
    {S3Bucket, "S3Bucket", ""},
  )

  class PutRecommendationFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # [CodeReview](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_CodeReview.html)
    # object.
    member code_review_arn : ::String, "CodeReviewArn", required: true

    # **Required.**
    # The recommendation ID that can be used to track the provided
    # recommendations and then to collect the feedback.
    member recommendation_id : ::String, "RecommendationId", required: true

    # **Required.**
    # List for storing reactions. Reactions are utf-8 text code for emojis.
    # If you send an empty list it clears all your feedback.
    member reactions : ::Array((AWS::CodeGuruReviewer::Reaction | ::String)), "Reactions", converter: ::JSON::ArrayConverter(AWS::CodeGuruReviewer::Converters::Reaction), required: true

    define_shape_methods
  end

  class PutRecommendationFeedbackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruReviewer::Reaction, Reaction,
    {ThumbsUp, "ThumbsUp", ""},
    {ThumbsDown, "ThumbsDown", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruReviewer::RecommendationCategory, RecommendationCategory,
    {AwsBestPractices, "AWSBestPractices", ""},
    {AwsCloudformationIssues, "AWSCloudFormationIssues", ""},
    {DuplicateCode, "DuplicateCode", ""},
    {CodeMaintenanceIssues, "CodeMaintenanceIssues", ""},
    {ConcurrencyIssues, "ConcurrencyIssues", ""},
    {InputValidations, "InputValidations", ""},
    {PythonBestPractices, "PythonBestPractices", ""},
    {JavaBestPractices, "JavaBestPractices", ""},
    {ResourceLeaks, "ResourceLeaks", ""},
    {SecurityIssues, "SecurityIssues", ""},
    {CodeInconsistencies, "CodeInconsistencies", ""},
  )

  # Information about the recommendation feedback.
  class RecommendationFeedback
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the
    # [CodeReview](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_CodeReview.html)
    # object.
    member code_review_arn : ::String, "CodeReviewArn"

    # The recommendation ID that can be used to track the provided
    # recommendations. Later on it can be used to collect the feedback.
    member recommendation_id : ::String, "RecommendationId"

    # List for storing reactions. Reactions are utf-8 text code for emojis.
    # You can send an empty list to clear off all your feedback.
    member reactions : ::Array((AWS::CodeGuruReviewer::Reaction | ::String)), "Reactions", converter: ::JSON::ArrayConverter(AWS::CodeGuruReviewer::Converters::Reaction)

    # The ID of the user that made the API call.
    #
    # The `UserId` is an IAM principal that can be specified as an Amazon
    # Web Services account ID or an Amazon Resource Name (ARN). For more
    # information, see [Specifying a
    # Principal](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html#Principal_specifying)
    # in the *Amazon Web Services Identity and Access Management User
    # Guide*.
    member user_id : ::String, "UserId"

    # The time at which the feedback was created.
    member created_time_stamp : ::Time, "CreatedTimeStamp", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the feedback was last updated.
    member last_updated_time_stamp : ::Time, "LastUpdatedTimeStamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Information about recommendation feedback summaries.
  class RecommendationFeedbackSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The recommendation ID that can be used to track the provided
    # recommendations. Later on it can be used to collect the feedback.
    member recommendation_id : ::String, "RecommendationId"

    # List for storing reactions. Reactions are utf-8 text code for emojis.
    member reactions : ::Array((AWS::CodeGuruReviewer::Reaction | ::String)), "Reactions", converter: ::JSON::ArrayConverter(AWS::CodeGuruReviewer::Converters::Reaction)

    # The ID of the user that gave the feedback.
    #
    # The `UserId` is an IAM principal that can be specified as an Amazon
    # Web Services account ID or an Amazon Resource Name (ARN). For more
    # information, see [Specifying a
    # Principal](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html#Principal_specifying)
    # in the *Amazon Web Services Identity and Access Management User
    # Guide*.
    member user_id : ::String, "UserId"

    define_shape_methods
  end

  # Information about recommendations.
  class RecommendationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the file on which a recommendation is provided.
    member file_path : ::String, "FilePath"

    # The recommendation ID that can be used to track the provided
    # recommendations. Later on it can be used to collect the feedback.
    member recommendation_id : ::String, "RecommendationId"

    # Start line from where the recommendation is applicable in the source
    # commit or source branch.
    member start_line : ::Int32, "StartLine"

    # Last line where the recommendation is applicable in the source commit
    # or source branch. For a single line comment the start line and end
    # line values are the same.
    member end_line : ::Int32, "EndLine"

    # A description of the recommendation generated by CodeGuru Reviewer for
    # the lines of code between the start line and the end line.
    member description : ::String, "Description"

    # The type of a recommendation.
    member recommendation_category : (AWS::CodeGuruReviewer::RecommendationCategory | ::String), "RecommendationCategory", converter: AWS::CodeGuruReviewer::Converters::RecommendationCategory

    # Metadata about a rule. Rule metadata includes an ID, a name, a list of
    # tags, and a short and long description. CodeGuru Reviewer uses rules
    # to analyze code. A rule's recommendation is included in analysis
    # results if code is detected that violates the rule.
    member rule_metadata : AWS::CodeGuruReviewer::RuleMetadata, "RuleMetadata"

    # The severity of the issue in the code that generated this
    # recommendation.
    member severity : (AWS::CodeGuruReviewer::Severity | ::String), "Severity", converter: AWS::CodeGuruReviewer::Converters::Severity

    define_shape_methods
  end

  # Information about an associated Amazon Web Services CodeCommit
  # repository or an associated repository that is managed by Amazon Web
  # Services CodeStar Connections (for example, Bitbucket). This
  # `Repository` object is not used if your source code is in an associated
  # GitHub repository.
  class Repository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Information about an Amazon Web Services CodeCommit repository.
    member code_commit : AWS::CodeGuruReviewer::CodeCommitRepository, "CodeCommit"

    # Information about a Bitbucket repository.
    member bitbucket : AWS::CodeGuruReviewer::ThirdPartySourceRepository, "Bitbucket"

    # Information about a GitHub Enterprise Server repository.
    member git_hub_enterprise_server : AWS::CodeGuruReviewer::ThirdPartySourceRepository, "GitHubEnterpriseServer"

    member s3_bucket : AWS::CodeGuruReviewer::S3Repository, "S3Bucket"

    define_shape_methods
  end

  # A code review type that analyzes all code under a specified branch in an
  # associated repository. The associated repository is specified using its
  # ARN when you call
  # [CreateCodeReview](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_CreateCodeReview).
  class RepositoryAnalysis
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A
    # [SourceCodeType](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_SourceCodeType)
    # that specifies the tip of a branch in an associated repository.
    member repository_head : AWS::CodeGuruReviewer::RepositoryHeadSourceCodeType, "RepositoryHead"

    member source_code_type : AWS::CodeGuruReviewer::SourceCodeType, "SourceCodeType"

    define_shape_methods
  end

  # Information about a repository association. The
  # [DescribeRepositoryAssociation](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_DescribeRepositoryAssociation.html)
  # operation returns a `RepositoryAssociation` object.
  class RepositoryAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the repository association.
    member association_id : ::String, "AssociationId"

    # The Amazon Resource Name (ARN) identifying the repository association.
    member association_arn : ::String, "AssociationArn"

    # The Amazon Resource Name (ARN) of an Amazon Web Services CodeStar
    # Connections connection. Its format is
    # `arn:aws:codestar-connections:region-id:aws-account_id:connection/connection-id`.
    # For more information, see
    # [Connection](https://docs.aws.amazon.com/codestar-connections/latest/APIReference/API_Connection.html)
    # in the *Amazon Web Services CodeStar Connections API Reference*.
    member connection_arn : ::String, "ConnectionArn"

    # The name of the repository.
    member name : ::String, "Name"

    # The owner of the repository. For an Amazon Web Services CodeCommit
    # repository, this is the Amazon Web Services account ID of the account
    # that owns the repository. For a GitHub, GitHub Enterprise Server, or
    # Bitbucket repository, this is the username for the account that owns
    # the repository. For an S3 repository, it can be the username or Amazon
    # Web Services account ID.
    member owner : ::String, "Owner"

    # The provider type of the repository association.
    member provider_type : (AWS::CodeGuruReviewer::ProviderType | ::String), "ProviderType", converter: AWS::CodeGuruReviewer::Converters::ProviderType

    # The state of the repository association.
    #
    # The valid repository association states are:
    #
    # - **Associated**: The repository association is complete.
    # - **Associating**: CodeGuru Reviewer is: Setting up pull request
    #   notifications. This is required for pull requests to trigger a
    #   CodeGuru Reviewer review. If your repository `ProviderType` is
    #   `GitHub`, `GitHub Enterprise Server`, or `Bitbucket`, CodeGuru
    #   Reviewer creates webhooks in your repository to trigger CodeGuru
    #   Reviewer reviews. If you delete these webhooks, reviews of code in
    #   your repository cannot be triggered.
    # - Setting up source code access. This is required for CodeGuru
    #   Reviewer to securely clone code in your repository.
    #
    # **Failed**: The repository failed to associate or disassociate.
    #
    # **Disassociating**: CodeGuru Reviewer is removing the repository's
    # pull request notifications and source code access.
    #
    # **Disassociated**: CodeGuru Reviewer successfully disassociated the
    # repository. You can create a new association with this repository if
    # you want to review source code in it later. You can control access to
    # code reviews created in anassociated repository with tags after it has
    # been disassociated. For more information, see [Using tags to control
    # access to associated
    # repositories](https://docs.aws.amazon.com/codeguru/latest/reviewer-ug/auth-and-access-control-using-tags.html)
    # in the *Amazon CodeGuru Reviewer User Guide*.
    member state : (AWS::CodeGuruReviewer::RepositoryAssociationState | ::String), "State", converter: AWS::CodeGuruReviewer::Converters::RepositoryAssociationState

    # A description of why the repository association is in the current
    # state.
    member state_reason : ::String, "StateReason"

    # The time, in milliseconds since the epoch, when the repository
    # association was last updated.
    member last_updated_time_stamp : ::Time, "LastUpdatedTimeStamp", converter: AWS::JSON::EpochSecondsConverter

    # The time, in milliseconds since the epoch, when the repository
    # association was created.
    member created_time_stamp : ::Time, "CreatedTimeStamp", converter: AWS::JSON::EpochSecondsConverter

    # A `KMSKeyDetails` object that contains:
    #
    # - The encryption option for this repository association. It is either
    #   owned by Amazon Web Services Key Management Service (KMS)
    #   (`AWS_OWNED_CMK`) or customer managed (`CUSTOMER_MANAGED_CMK`).
    # - The ID of the Amazon Web Services KMS key that is associated with
    #   this repository association.
    member kms_key_details : AWS::CodeGuruReviewer::KMSKeyDetails, "KMSKeyDetails"

    member s3_repository_details : AWS::CodeGuruReviewer::S3RepositoryDetails, "S3RepositoryDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruReviewer::RepositoryAssociationState, RepositoryAssociationState,
    {Associated, "Associated", ""},
    {Associating, "Associating", ""},
    {Failed, "Failed", ""},
    {Disassociating, "Disassociating", ""},
    {Disassociated, "Disassociated", ""},
  )

  # Summary information about a repository association. The
  # [ListRepositoryAssociations](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_ListRepositoryAssociations.html)
  # operation returns a list of `RepositoryAssociationSummary` objects.
  class RepositoryAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the
    # [RepositoryAssociation](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_RepositoryAssociation.html)
    # object. You can retrieve this ARN by calling
    # [ListRepositoryAssociations](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_ListRepositoryAssociations.html).
    member association_arn : ::String, "AssociationArn"

    # The Amazon Resource Name (ARN) of an Amazon Web Services CodeStar
    # Connections connection. Its format is
    # `arn:aws:codestar-connections:region-id:aws-account_id:connection/connection-id`.
    # For more information, see
    # [Connection](https://docs.aws.amazon.com/codestar-connections/latest/APIReference/API_Connection.html)
    # in the *Amazon Web Services CodeStar Connections API Reference*.
    member connection_arn : ::String, "ConnectionArn"

    # The time, in milliseconds since the epoch, since the repository
    # association was last updated.
    member last_updated_time_stamp : ::Time, "LastUpdatedTimeStamp", converter: AWS::JSON::EpochSecondsConverter

    # The repository association ID.
    member association_id : ::String, "AssociationId"

    # The name of the repository association.
    member name : ::String, "Name"

    # The owner of the repository. For an Amazon Web Services CodeCommit
    # repository, this is the Amazon Web Services account ID of the account
    # that owns the repository. For a GitHub, GitHub Enterprise Server, or
    # Bitbucket repository, this is the username for the account that owns
    # the repository. For an S3 repository, it can be the username or Amazon
    # Web Services account ID.
    member owner : ::String, "Owner"

    # The provider type of the repository association.
    member provider_type : (AWS::CodeGuruReviewer::ProviderType | ::String), "ProviderType", converter: AWS::CodeGuruReviewer::Converters::ProviderType

    # The state of the repository association.
    #
    # The valid repository association states are:
    #
    # - **Associated**: The repository association is complete.
    # - **Associating**: CodeGuru Reviewer is: Setting up pull request
    #   notifications. This is required for pull requests to trigger a
    #   CodeGuru Reviewer review. If your repository `ProviderType` is
    #   `GitHub`, `GitHub Enterprise Server`, or `Bitbucket`, CodeGuru
    #   Reviewer creates webhooks in your repository to trigger CodeGuru
    #   Reviewer reviews. If you delete these webhooks, reviews of code in
    #   your repository cannot be triggered.
    # - Setting up source code access. This is required for CodeGuru
    #   Reviewer to securely clone code in your repository.
    #
    # **Failed**: The repository failed to associate or disassociate.
    #
    # **Disassociating**: CodeGuru Reviewer is removing the repository's
    # pull request notifications and source code access.
    #
    # **Disassociated**: CodeGuru Reviewer successfully disassociated the
    # repository. You can create a new association with this repository if
    # you want to review source code in it later. You can control access to
    # code reviews created in anassociated repository with tags after it has
    # been disassociated. For more information, see [Using tags to control
    # access to associated
    # repositories](https://docs.aws.amazon.com/codeguru/latest/reviewer-ug/auth-and-access-control-using-tags.html)
    # in the *Amazon CodeGuru Reviewer User Guide*.
    member state : (AWS::CodeGuruReviewer::RepositoryAssociationState | ::String), "State", converter: AWS::CodeGuruReviewer::Converters::RepositoryAssociationState

    define_shape_methods
  end

  # A
  # [SourceCodeType](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_SourceCodeType)
  # that specifies the tip of a branch in an associated repository.
  class RepositoryHeadSourceCodeType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the branch in an associated repository. The
    # `RepositoryHeadSourceCodeType` specifies the tip of this branch.
    member branch_name : ::String, "BranchName", required: true

    define_shape_methods
  end

  # Metadata that is associated with a code review. This applies to both
  # pull request and repository analysis code reviews.
  class RequestMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the request. This is required for a pull request code
    # review.
    member request_id : ::String, "RequestId"

    # An identifier, such as a name or account ID, that is associated with
    # the requester. The `Requester` is used to capture the `author/actor`
    # name of the event request.
    member requester : ::String, "Requester"

    # Information about the event associated with a code review.
    member event_info : AWS::CodeGuruReviewer::EventInfo, "EventInfo"

    # The name of the repository vendor used to upload code to an S3 bucket
    # for a CI/CD code review. For example, if code and artifacts are
    # uploaded to an S3 bucket for a CI/CD code review by GitHub scripts
    # from a GitHub repository, then the repository association's
    # `ProviderType` is `S3Bucket` and the CI/CD repository vendor name is
    # GitHub. For more information, see the definition for `ProviderType` in
    # [RepositoryAssociation](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_RepositoryAssociation.html).
    member vendor_name : (AWS::CodeGuruReviewer::VendorName | ::String), "VendorName", converter: AWS::CodeGuruReviewer::Converters::VendorName

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource specified in the request was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Metadata about a rule. Rule metadata includes an ID, a name, a list of
  # tags, and a short and long description. CodeGuru Reviewer uses rules to
  # analyze code. A rule's recommendation is included in analysis results if
  # code is detected that violates the rule.
  class RuleMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the rule.
    member rule_id : ::String, "RuleId"

    # The name of the rule.
    member rule_name : ::String, "RuleName"

    # A short description of the rule.
    member short_description : ::String, "ShortDescription"

    # A long description of the rule.
    member long_description : ::String, "LongDescription"

    # Tags that are associated with the rule.
    member rule_tags : ::Array(::String), "RuleTags"

    define_shape_methods
  end

  # Information about an associated repository in an S3 bucket. The
  # associated repository contains a source code .zip file and a build
  # artifacts .zip file that contains .jar or .class files.
  class S3BucketRepository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the repository when the `ProviderType` is `S3Bucket`.
    member name : ::String, "Name", required: true

    # An `S3RepositoryDetails` object that specifies the name of an S3
    # bucket and a `CodeArtifacts` object. The `CodeArtifacts` object
    # includes the S3 object keys for a source code .zip file and for a
    # build artifacts .zip file.
    member details : AWS::CodeGuruReviewer::S3RepositoryDetails, "Details"

    define_shape_methods
  end

  # Information about a repository in an S3 bucket.
  class S3Repository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the repository in the S3 bucket.
    member name : ::String, "Name", required: true

    # **Required.**
    # The name of the S3 bucket used for associating a new S3 repository. It
    # must begin with `codeguru-reviewer-`.
    member bucket_name : ::String, "BucketName", required: true

    define_shape_methods
  end

  # Specifies the name of an S3 bucket and a `CodeArtifacts` object that
  # contains the S3 object keys for a source code .zip file and for a build
  # artifacts .zip file that contains .jar or .class files.
  class S3RepositoryDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the S3 bucket used for associating a new S3 repository. It
    # must begin with `codeguru-reviewer-`.
    member bucket_name : ::String, "BucketName"

    # A `CodeArtifacts` object. The `CodeArtifacts` object includes the S3
    # object key for a source code .zip file and for a build artifacts .zip
    # file that contains .jar or .class files.
    member code_artifacts : AWS::CodeGuruReviewer::CodeArtifacts, "CodeArtifacts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruReviewer::Severity, Severity,
    {Info, "Info", ""},
    {Low, "Low", ""},
    {Medium, "Medium", ""},
    {High, "High", ""},
    {Critical, "Critical", ""},
  )

  # Specifies the source code that is analyzed in a code review.
  class SourceCodeType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A
    # [SourceCodeType](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_SourceCodeType)
    # that specifies a commit diff created by a pull request on an
    # associated repository.
    member commit_diff : AWS::CodeGuruReviewer::CommitDiffSourceCodeType, "CommitDiff"

    member repository_head : AWS::CodeGuruReviewer::RepositoryHeadSourceCodeType, "RepositoryHead"

    # A type of
    # [SourceCodeType](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_SourceCodeType)
    # that specifies a source branch name and a destination branch name in
    # an associated repository.
    member branch_diff : AWS::CodeGuruReviewer::BranchDiffSourceCodeType, "BranchDiff"

    # Information about an associated repository in an S3 bucket that
    # includes its name and an `S3RepositoryDetails` object. The
    # `S3RepositoryDetails` object includes the name of an S3 bucket, an S3
    # key for a source code .zip file, and an S3 key for a build artifacts
    # .zip file. `S3BucketRepository` is required in
    # [SourceCodeType](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_SourceCodeType)
    # for `S3BucketRepository` based code reviews.
    member s3_bucket_repository : AWS::CodeGuruReviewer::S3BucketRepository, "S3BucketRepository"

    # Metadata that is associated with a code review. This applies to any
    # type of code review supported by CodeGuru Reviewer. The
    # `RequestMetadaa` field captures any event metadata. For example, it
    # might capture metadata associated with an event trigger, such as a
    # push or a pull request.
    member request_metadata : AWS::CodeGuruReviewer::RequestMetadata, "RequestMetadata"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # [RepositoryAssociation](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_RepositoryAssociation.html)
    # object. You can retrieve this ARN by calling
    # [ListRepositoryAssociations](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_ListRepositoryAssociations.html).
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # An array of key-value pairs used to tag an associated repository. A
    # tag is a custom attribute label with two parts:
    #
    # - A *tag key* (for example, `CostCenter`, `Environment`, `Project`, or
    #   `Secret`). Tag keys are case sensitive.
    # - An optional field known as a *tag value* (for example,
    #   `111122223333`, `Production`, or a team name). Omitting the tag
    #   value is the same as using an empty string. Like tag keys, tag
    #   values are case sensitive.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information about a third-party source repository connected to CodeGuru
  # Reviewer.
  class ThirdPartySourceRepository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the third party source repository.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an Amazon Web Services CodeStar
    # Connections connection. Its format is
    # `arn:aws:codestar-connections:region-id:aws-account_id:connection/connection-id`.
    # For more information, see
    # [Connection](https://docs.aws.amazon.com/codestar-connections/latest/APIReference/API_Connection.html)
    # in the *Amazon Web Services CodeStar Connections API Reference*.
    member connection_arn : ::String, "ConnectionArn", required: true

    # **Required.**
    # The owner of the repository. For a GitHub, GitHub Enterprise, or
    # Bitbucket repository, this is the username for the account that owns
    # the repository. For an S3 repository, this can be the username or
    # Amazon Web Services account ID
    member owner : ::String, "Owner", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruReviewer::Type, Type,
    {PullRequest, "PullRequest", ""},
    {RepositoryAnalysis, "RepositoryAnalysis", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # [RepositoryAssociation](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_RepositoryAssociation.html)
    # object. You can retrieve this ARN by calling
    # [ListRepositoryAssociations](https://docs.aws.amazon.com/codeguru/latest/reviewer-api/API_ListRepositoryAssociations.html).
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of the keys for each tag you want to remove from an associated
    # repository.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The input fails to satisfy the specified constraints.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruReviewer::VendorName, VendorName,
    {Github, "GitHub", ""},
    {Gitlab, "GitLab", ""},
    {NativeS3, "NativeS3", ""},
  )
end
