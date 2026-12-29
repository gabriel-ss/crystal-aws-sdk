require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CodeCommit
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("CodeCommit_20150413", "codecommit", "1.1", config, sdk_id: "CodeCommit")
    end

    # Creates an association between an approval rule template and a
    # specified repository. Then, the next time a pull request is created in
    # the repository where the destination reference (if specified) matches
    # the destination reference (branch) for the pull request, an approval
    # rule that matches the template conditions is automatically created for
    # that pull request. If no destination references are specified in the
    # template, an approval rule that matches the template contents is
    # created for all pull requests in that repository.
    json_operation associate_approval_rule_template_with_repository, "AssociateApprovalRuleTemplateWithRepository", ::AWS::CodeCommit::AssociateApprovalRuleTemplateWithRepositoryRequest, nil, return_type: Nil,
      errors: [ApprovalRuleTemplateDoesNotExistException, ApprovalRuleTemplateNameRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidApprovalRuleTemplateNameException, InvalidRepositoryNameException, MaximumRuleTemplatesAssociatedWithRepositoryException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Creates an association between an approval rule template and one or
    # more specified repositories.
    json_operation batch_associate_approval_rule_template_with_repositories, "BatchAssociateApprovalRuleTemplateWithRepositories", ::AWS::CodeCommit::BatchAssociateApprovalRuleTemplateWithRepositoriesRequest, ::AWS::CodeCommit::BatchAssociateApprovalRuleTemplateWithRepositoriesResponse,
      errors: [ApprovalRuleTemplateDoesNotExistException, ApprovalRuleTemplateNameRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidApprovalRuleTemplateNameException, MaximumRepositoryNamesExceededException, RepositoryNamesRequiredException]

    # Returns information about one or more merge conflicts in the attempted
    # merge of two commit specifiers using the squash or three-way merge
    # strategy.
    json_operation batch_describe_merge_conflicts, "BatchDescribeMergeConflicts", ::AWS::CodeCommit::BatchDescribeMergeConflictsRequest, ::AWS::CodeCommit::BatchDescribeMergeConflictsResponse,
      errors: [CommitDoesNotExistException, CommitRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidCommitException, InvalidConflictDetailLevelException, InvalidConflictResolutionStrategyException, InvalidContinuationTokenException, InvalidMaxConflictFilesException, InvalidMaxMergeHunksException, InvalidMergeOptionException, InvalidRepositoryNameException, MaximumFileContentToLoadExceededException, MaximumItemsToCompareExceededException, MergeOptionRequiredException, RepositoryDoesNotExistException, RepositoryNameRequiredException, TipsDivergenceExceededException]

    # Removes the association between an approval rule template and one or
    # more specified repositories.
    json_operation batch_disassociate_approval_rule_template_from_repositories, "BatchDisassociateApprovalRuleTemplateFromRepositories", ::AWS::CodeCommit::BatchDisassociateApprovalRuleTemplateFromRepositoriesRequest, ::AWS::CodeCommit::BatchDisassociateApprovalRuleTemplateFromRepositoriesResponse,
      errors: [ApprovalRuleTemplateDoesNotExistException, ApprovalRuleTemplateNameRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidApprovalRuleTemplateNameException, MaximumRepositoryNamesExceededException, RepositoryNamesRequiredException]

    # Returns information about the contents of one or more commits in a
    # repository.
    json_operation batch_get_commits, "BatchGetCommits", ::AWS::CodeCommit::BatchGetCommitsRequest, ::AWS::CodeCommit::BatchGetCommitsResponse,
      errors: [CommitIdsLimitExceededException, CommitIdsListRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Returns information about one or more repositories.
    #
    # **Note:**
    #
    # The description field for a repository accepts all HTML characters and
    # all valid Unicode characters. Applications that do not HTML-encode the
    # description and display it in a webpage can expose users to
    # potentially malicious code. Make sure that you HTML-encode the
    # description field in any application that uses this API to display the
    # repository description on a webpage.
    json_operation batch_get_repositories, "BatchGetRepositories", ::AWS::CodeCommit::BatchGetRepositoriesRequest, ::AWS::CodeCommit::BatchGetRepositoriesResponse,
      errors: [EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidRepositoryNameException, MaximumRepositoryNamesExceededException, RepositoryNamesRequiredException]

    # Creates a template for approval rules that can then be associated with
    # one or more repositories in your Amazon Web Services account. When you
    # associate a template with a repository, CodeCommit creates an approval
    # rule that matches the conditions of the template for all pull requests
    # that meet the conditions of the template. For more information, see
    # AssociateApprovalRuleTemplateWithRepository.
    json_operation create_approval_rule_template, "CreateApprovalRuleTemplate", ::AWS::CodeCommit::CreateApprovalRuleTemplateRequest, ::AWS::CodeCommit::CreateApprovalRuleTemplateResponse,
      errors: [ApprovalRuleTemplateContentRequiredException, ApprovalRuleTemplateNameAlreadyExistsException, ApprovalRuleTemplateNameRequiredException, InvalidApprovalRuleTemplateContentException, InvalidApprovalRuleTemplateDescriptionException, InvalidApprovalRuleTemplateNameException, NumberOfRuleTemplatesExceededException]

    # Creates a branch in a repository and points the branch to a commit.
    #
    # **Note:**
    #
    # Calling the create branch operation does not set a repository's
    # default branch. To do this, call the update default branch operation.
    json_operation create_branch, "CreateBranch", ::AWS::CodeCommit::CreateBranchRequest, nil, return_type: Nil,
      errors: [BranchNameExistsException, BranchNameRequiredException, CommitDoesNotExistException, CommitIdRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidBranchNameException, InvalidCommitIdException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Creates a commit for a repository on the tip of a specified branch.
    json_operation create_commit, "CreateCommit", ::AWS::CodeCommit::CreateCommitRequest, ::AWS::CodeCommit::CreateCommitResponse,
      errors: [BranchDoesNotExistException, BranchNameIsTagNameException, BranchNameRequiredException, CommitMessageLengthExceededException, DirectoryNameConflictsWithFileNameException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, FileContentAndSourceFileSpecifiedException, FileContentSizeLimitExceededException, FileDoesNotExistException, FileEntryRequiredException, FileModeRequiredException, FileNameConflictsWithDirectoryNameException, FilePathConflictsWithSubmodulePathException, FolderContentSizeLimitExceededException, InvalidBranchNameException, InvalidDeletionParameterException, InvalidEmailException, InvalidFileModeException, InvalidParentCommitIdException, InvalidPathException, InvalidRepositoryNameException, MaximumFileEntriesExceededException, NameLengthExceededException, NoChangeException, ParentCommitDoesNotExistException, ParentCommitIdOutdatedException, ParentCommitIdRequiredException, PathRequiredException, PutFileEntryConflictException, RepositoryDoesNotExistException, RepositoryNameRequiredException, RestrictedSourceFileException, SamePathRequestException, SourceFileOrContentRequiredException]

    # Creates a pull request in the specified repository.
    json_operation create_pull_request, "CreatePullRequest", ::AWS::CodeCommit::CreatePullRequestRequest, ::AWS::CodeCommit::CreatePullRequestResponse,
      errors: [ClientRequestTokenRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, IdempotencyParameterMismatchException, InvalidClientRequestTokenException, InvalidDescriptionException, InvalidReferenceNameException, InvalidRepositoryNameException, InvalidTargetException, InvalidTargetsException, InvalidTitleException, MaximumOpenPullRequestsExceededException, MultipleRepositoriesInPullRequestException, ReferenceDoesNotExistException, ReferenceNameRequiredException, ReferenceTypeNotSupportedException, RepositoryDoesNotExistException, RepositoryNameRequiredException, SourceAndDestinationAreSameException, TargetRequiredException, TargetsRequiredException, TitleRequiredException],
      idempotency_token: true

    # Creates an approval rule for a pull request.
    json_operation create_pull_request_approval_rule, "CreatePullRequestApprovalRule", ::AWS::CodeCommit::CreatePullRequestApprovalRuleRequest, ::AWS::CodeCommit::CreatePullRequestApprovalRuleResponse,
      errors: [ApprovalRuleContentRequiredException, ApprovalRuleNameAlreadyExistsException, ApprovalRuleNameRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidApprovalRuleContentException, InvalidApprovalRuleNameException, InvalidPullRequestIdException, NumberOfRulesExceededException, PullRequestAlreadyClosedException, PullRequestDoesNotExistException, PullRequestIdRequiredException]

    # Creates a new, empty repository.
    json_operation create_repository, "CreateRepository", ::AWS::CodeCommit::CreateRepositoryRequest, ::AWS::CodeCommit::CreateRepositoryResponse,
      errors: [EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyInvalidIdException, EncryptionKeyInvalidUsageException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidRepositoryDescriptionException, InvalidRepositoryNameException, InvalidSystemTagUsageException, InvalidTagsMapException, OperationNotAllowedException, RepositoryLimitExceededException, RepositoryNameExistsException, RepositoryNameRequiredException, TagPolicyException, TooManyTagsException]

    # Creates an unreferenced commit that represents the result of merging
    # two branches using a specified merge strategy. This can help you
    # determine the outcome of a potential merge. This API cannot be used
    # with the fast-forward merge strategy because that strategy does not
    # create a merge commit.
    #
    # **Note:**
    #
    # This unreferenced merge commit can only be accessed using the
    # GetCommit API or through git commands such as git fetch. To retrieve
    # this commit, you must specify its commit ID or otherwise reference it.
    json_operation create_unreferenced_merge_commit, "CreateUnreferencedMergeCommit", ::AWS::CodeCommit::CreateUnreferencedMergeCommitRequest, ::AWS::CodeCommit::CreateUnreferencedMergeCommitResponse,
      errors: [CommitDoesNotExistException, CommitMessageLengthExceededException, CommitRequiredException, ConcurrentReferenceUpdateException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, FileContentSizeLimitExceededException, FileModeRequiredException, FolderContentSizeLimitExceededException, InvalidCommitException, InvalidConflictDetailLevelException, InvalidConflictResolutionException, InvalidConflictResolutionStrategyException, InvalidEmailException, InvalidFileModeException, InvalidMergeOptionException, InvalidPathException, InvalidReplacementContentException, InvalidReplacementTypeException, InvalidRepositoryNameException, ManualMergeRequiredException, MaximumConflictResolutionEntriesExceededException, MaximumFileContentToLoadExceededException, MaximumItemsToCompareExceededException, MergeOptionRequiredException, MultipleConflictResolutionEntriesException, NameLengthExceededException, PathRequiredException, ReplacementContentRequiredException, ReplacementTypeRequiredException, RepositoryDoesNotExistException, RepositoryNameRequiredException, TipsDivergenceExceededException]

    # Deletes a specified approval rule template. Deleting a template does
    # not remove approval rules on pull requests already created with the
    # template.
    json_operation delete_approval_rule_template, "DeleteApprovalRuleTemplate", ::AWS::CodeCommit::DeleteApprovalRuleTemplateRequest, ::AWS::CodeCommit::DeleteApprovalRuleTemplateResponse,
      errors: [ApprovalRuleTemplateInUseException, ApprovalRuleTemplateNameRequiredException, InvalidApprovalRuleTemplateNameException]

    # Deletes a branch from a repository, unless that branch is the default
    # branch for the repository.
    json_operation delete_branch, "DeleteBranch", ::AWS::CodeCommit::DeleteBranchRequest, ::AWS::CodeCommit::DeleteBranchResponse,
      errors: [BranchNameRequiredException, DefaultBranchCannotBeDeletedException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidBranchNameException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Deletes the content of a comment made on a change, file, or commit in
    # a repository.
    json_operation delete_comment_content, "DeleteCommentContent", ::AWS::CodeCommit::DeleteCommentContentRequest, ::AWS::CodeCommit::DeleteCommentContentResponse,
      errors: [CommentDeletedException, CommentDoesNotExistException, CommentIdRequiredException, InvalidCommentIdException]

    # Deletes a specified file from a specified branch. A commit is created
    # on the branch that contains the revision. The file still exists in the
    # commits earlier to the commit that contains the deletion.
    json_operation delete_file, "DeleteFile", ::AWS::CodeCommit::DeleteFileRequest, ::AWS::CodeCommit::DeleteFileResponse,
      errors: [BranchDoesNotExistException, BranchNameIsTagNameException, BranchNameRequiredException, CommitMessageLengthExceededException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, FileDoesNotExistException, InvalidBranchNameException, InvalidEmailException, InvalidParentCommitIdException, InvalidPathException, InvalidRepositoryNameException, NameLengthExceededException, ParentCommitDoesNotExistException, ParentCommitIdOutdatedException, ParentCommitIdRequiredException, PathRequiredException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Deletes an approval rule from a specified pull request. Approval rules
    # can be deleted from a pull request only if the pull request is open,
    # and if the approval rule was created specifically for a pull request
    # and not generated from an approval rule template associated with the
    # repository where the pull request was created. You cannot delete an
    # approval rule from a merged or closed pull request.
    json_operation delete_pull_request_approval_rule, "DeletePullRequestApprovalRule", ::AWS::CodeCommit::DeletePullRequestApprovalRuleRequest, ::AWS::CodeCommit::DeletePullRequestApprovalRuleResponse,
      errors: [ApprovalRuleNameRequiredException, CannotDeleteApprovalRuleFromTemplateException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidApprovalRuleNameException, InvalidPullRequestIdException, PullRequestAlreadyClosedException, PullRequestDoesNotExistException, PullRequestIdRequiredException]

    # Deletes a repository. If a specified repository was already deleted, a
    # null repository ID is returned.
    #
    # **Important:**
    #
    # Deleting a repository also deletes all associated objects and
    # metadata. After a repository is deleted, all future push calls to the
    # deleted repository fail.
    json_operation delete_repository, "DeleteRepository", ::AWS::CodeCommit::DeleteRepositoryRequest, ::AWS::CodeCommit::DeleteRepositoryResponse,
      errors: [EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidRepositoryNameException, RepositoryNameRequiredException]

    # Returns information about one or more merge conflicts in the attempted
    # merge of two commit specifiers using the squash or three-way merge
    # strategy. If the merge option for the attempted merge is specified as
    # FAST_FORWARD_MERGE, an exception is thrown.
    json_operation describe_merge_conflicts, "DescribeMergeConflicts", ::AWS::CodeCommit::DescribeMergeConflictsRequest, ::AWS::CodeCommit::DescribeMergeConflictsResponse,
      errors: [CommitDoesNotExistException, CommitRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, FileDoesNotExistException, InvalidCommitException, InvalidConflictDetailLevelException, InvalidConflictResolutionStrategyException, InvalidContinuationTokenException, InvalidMaxMergeHunksException, InvalidMergeOptionException, InvalidPathException, InvalidRepositoryNameException, MaximumFileContentToLoadExceededException, MaximumItemsToCompareExceededException, MergeOptionRequiredException, PathRequiredException, RepositoryDoesNotExistException, RepositoryNameRequiredException, TipsDivergenceExceededException]

    # Returns information about one or more pull request events.
    json_operation describe_pull_request_events, "DescribePullRequestEvents", ::AWS::CodeCommit::DescribePullRequestEventsRequest, ::AWS::CodeCommit::DescribePullRequestEventsResponse,
      errors: [ActorDoesNotExistException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidActorArnException, InvalidContinuationTokenException, InvalidMaxResultsException, InvalidPullRequestEventTypeException, InvalidPullRequestIdException, PullRequestDoesNotExistException, PullRequestIdRequiredException]

    # Removes the association between a template and a repository so that
    # approval rules based on the template are not automatically created
    # when pull requests are created in the specified repository. This does
    # not delete any approval rules previously created for pull requests
    # through the template association.
    json_operation disassociate_approval_rule_template_from_repository, "DisassociateApprovalRuleTemplateFromRepository", ::AWS::CodeCommit::DisassociateApprovalRuleTemplateFromRepositoryRequest, nil, return_type: Nil,
      errors: [ApprovalRuleTemplateDoesNotExistException, ApprovalRuleTemplateNameRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidApprovalRuleTemplateNameException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Evaluates whether a pull request has met all the conditions specified
    # in its associated approval rules.
    json_operation evaluate_pull_request_approval_rules, "EvaluatePullRequestApprovalRules", ::AWS::CodeCommit::EvaluatePullRequestApprovalRulesRequest, ::AWS::CodeCommit::EvaluatePullRequestApprovalRulesResponse,
      errors: [EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidPullRequestIdException, InvalidRevisionIdException, PullRequestDoesNotExistException, PullRequestIdRequiredException, RevisionIdRequiredException, RevisionNotCurrentException]

    # Returns information about a specified approval rule template.
    json_operation get_approval_rule_template, "GetApprovalRuleTemplate", ::AWS::CodeCommit::GetApprovalRuleTemplateRequest, ::AWS::CodeCommit::GetApprovalRuleTemplateResponse,
      errors: [ApprovalRuleTemplateDoesNotExistException, ApprovalRuleTemplateNameRequiredException, InvalidApprovalRuleTemplateNameException]

    # Returns the base-64 encoded content of an individual blob in a
    # repository.
    json_operation get_blob, "GetBlob", ::AWS::CodeCommit::GetBlobRequest, ::AWS::CodeCommit::GetBlobResponse,
      errors: [BlobIdDoesNotExistException, BlobIdRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, FileTooLargeException, InvalidBlobIdException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Returns a structured, line-level diff between two blob versions in a
    # repository. The diff is returned as an ordered list of hunks, where
    # each hunk represents a contiguous run of changed lines together with
    # any surrounding unchanged context lines.
    #
    # Results are paginated. Use `MaxResults` and `NextToken` to retrieve
    # additional pages.
    #
    # For the typical usage workflow, see GetDifferences.
    json_operation get_blob_differences, "GetBlobDifferences", ::AWS::CodeCommit::GetBlobDifferencesRequest, ::AWS::CodeCommit::GetBlobDifferencesResponse,
      errors: [BlobIdDoesNotExistException, BlobIdRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, FileTooLargeException, InvalidBlobIdException, InvalidContinuationTokenException, InvalidMaxResultsException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException, ValidationException]

    # Returns information about a repository branch, including its name and
    # the last commit ID.
    json_operation get_branch, "GetBranch", ::AWS::CodeCommit::GetBranchRequest, ::AWS::CodeCommit::GetBranchResponse,
      errors: [BranchDoesNotExistException, BranchNameRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidBranchNameException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Returns the content of a comment made on a change, file, or commit in
    # a repository.
    #
    # **Note:**
    #
    # Reaction counts might include numbers from user identities who were
    # deleted after the reaction was made. For a count of reactions from
    # active identities, use GetCommentReactions.
    json_operation get_comment, "GetComment", ::AWS::CodeCommit::GetCommentRequest, ::AWS::CodeCommit::GetCommentResponse,
      errors: [CommentDeletedException, CommentDoesNotExistException, CommentIdRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidCommentIdException]

    # Returns information about reactions to a specified comment ID.
    # Reactions from users who have been deleted will not be included in the
    # count.
    json_operation get_comment_reactions, "GetCommentReactions", ::AWS::CodeCommit::GetCommentReactionsRequest, ::AWS::CodeCommit::GetCommentReactionsResponse,
      errors: [CommentDeletedException, CommentDoesNotExistException, CommentIdRequiredException, InvalidCommentIdException, InvalidContinuationTokenException, InvalidMaxResultsException, InvalidReactionUserArnException]

    # Returns information about comments made on the comparison between two
    # commits.
    #
    # **Note:**
    #
    # Reaction counts might include numbers from user identities who were
    # deleted after the reaction was made. For a count of reactions from
    # active identities, use GetCommentReactions.
    json_operation get_comments_for_compared_commit, "GetCommentsForComparedCommit", ::AWS::CodeCommit::GetCommentsForComparedCommitRequest, ::AWS::CodeCommit::GetCommentsForComparedCommitResponse,
      errors: [CommitDoesNotExistException, CommitIdRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidCommitIdException, InvalidContinuationTokenException, InvalidMaxResultsException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Returns comments made on a pull request.
    #
    # **Note:**
    #
    # Reaction counts might include numbers from user identities who were
    # deleted after the reaction was made. For a count of reactions from
    # active identities, use GetCommentReactions.
    json_operation get_comments_for_pull_request, "GetCommentsForPullRequest", ::AWS::CodeCommit::GetCommentsForPullRequestRequest, ::AWS::CodeCommit::GetCommentsForPullRequestResponse,
      errors: [CommitDoesNotExistException, CommitIdRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidCommitIdException, InvalidContinuationTokenException, InvalidMaxResultsException, InvalidPullRequestIdException, InvalidRepositoryNameException, PullRequestDoesNotExistException, PullRequestIdRequiredException, RepositoryDoesNotExistException, RepositoryNameRequiredException, RepositoryNotAssociatedWithPullRequestException]

    # Returns information about a commit, including commit message and
    # committer information.
    json_operation get_commit, "GetCommit", ::AWS::CodeCommit::GetCommitRequest, ::AWS::CodeCommit::GetCommitResponse,
      errors: [CommitIdDoesNotExistException, CommitIdRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidCommitIdException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Returns information about the differences in a valid commit specifier
    # (such as a branch, tag, HEAD, commit ID, or other fully qualified
    # reference). Results can be limited to a specified path.
    #
    # For line-level diff details, pass the `beforeBlob.blobId` and
    # `afterBlob.blobId` values from a `Difference` object to
    # GetBlobDifferences.
    json_operation get_differences, "GetDifferences", ::AWS::CodeCommit::GetDifferencesRequest, ::AWS::CodeCommit::GetDifferencesResponse,
      errors: [CommitDoesNotExistException, CommitRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidCommitException, InvalidCommitIdException, InvalidContinuationTokenException, InvalidMaxResultsException, InvalidPathException, InvalidRepositoryNameException, PathDoesNotExistException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Returns the base-64 encoded contents of a specified file and its
    # metadata.
    json_operation get_file, "GetFile", ::AWS::CodeCommit::GetFileRequest, ::AWS::CodeCommit::GetFileResponse,
      errors: [CommitDoesNotExistException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, FileDoesNotExistException, FileTooLargeException, InvalidCommitException, InvalidPathException, InvalidRepositoryNameException, PathRequiredException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Returns the contents of a specified folder in a repository.
    json_operation get_folder, "GetFolder", ::AWS::CodeCommit::GetFolderRequest, ::AWS::CodeCommit::GetFolderResponse,
      errors: [CommitDoesNotExistException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, FolderDoesNotExistException, InvalidCommitException, InvalidPathException, InvalidRepositoryNameException, PathRequiredException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Returns information about a specified merge commit.
    json_operation get_merge_commit, "GetMergeCommit", ::AWS::CodeCommit::GetMergeCommitRequest, ::AWS::CodeCommit::GetMergeCommitResponse,
      errors: [CommitDoesNotExistException, CommitRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidCommitException, InvalidConflictDetailLevelException, InvalidConflictResolutionStrategyException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Returns information about merge conflicts between the before and after
    # commit IDs for a pull request in a repository.
    json_operation get_merge_conflicts, "GetMergeConflicts", ::AWS::CodeCommit::GetMergeConflictsRequest, ::AWS::CodeCommit::GetMergeConflictsResponse,
      errors: [CommitDoesNotExistException, CommitRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidCommitException, InvalidConflictDetailLevelException, InvalidConflictResolutionStrategyException, InvalidContinuationTokenException, InvalidDestinationCommitSpecifierException, InvalidMaxConflictFilesException, InvalidMergeOptionException, InvalidRepositoryNameException, InvalidSourceCommitSpecifierException, MaximumFileContentToLoadExceededException, MaximumItemsToCompareExceededException, MergeOptionRequiredException, RepositoryDoesNotExistException, RepositoryNameRequiredException, TipsDivergenceExceededException]

    # Returns information about the merge options available for merging two
    # specified branches. For details about why a merge option is not
    # available, use GetMergeConflicts or DescribeMergeConflicts.
    json_operation get_merge_options, "GetMergeOptions", ::AWS::CodeCommit::GetMergeOptionsRequest, ::AWS::CodeCommit::GetMergeOptionsResponse,
      errors: [CommitDoesNotExistException, CommitRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidCommitException, InvalidConflictDetailLevelException, InvalidConflictResolutionStrategyException, InvalidRepositoryNameException, MaximumFileContentToLoadExceededException, MaximumItemsToCompareExceededException, RepositoryDoesNotExistException, RepositoryNameRequiredException, TipsDivergenceExceededException]

    # Gets information about a pull request in a specified repository.
    json_operation get_pull_request, "GetPullRequest", ::AWS::CodeCommit::GetPullRequestRequest, ::AWS::CodeCommit::GetPullRequestResponse,
      errors: [EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidPullRequestIdException, PullRequestDoesNotExistException, PullRequestIdRequiredException]

    # Gets information about the approval states for a specified pull
    # request. Approval states only apply to pull requests that have one or
    # more approval rules applied to them.
    json_operation get_pull_request_approval_states, "GetPullRequestApprovalStates", ::AWS::CodeCommit::GetPullRequestApprovalStatesRequest, ::AWS::CodeCommit::GetPullRequestApprovalStatesResponse,
      errors: [EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidPullRequestIdException, InvalidRevisionIdException, PullRequestDoesNotExistException, PullRequestIdRequiredException, RevisionIdRequiredException]

    # Returns information about whether approval rules have been set aside
    # (overridden) for a pull request, and if so, the Amazon Resource Name
    # (ARN) of the user or identity that overrode the rules and their
    # requirements for the pull request.
    json_operation get_pull_request_override_state, "GetPullRequestOverrideState", ::AWS::CodeCommit::GetPullRequestOverrideStateRequest, ::AWS::CodeCommit::GetPullRequestOverrideStateResponse,
      errors: [EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidPullRequestIdException, InvalidRevisionIdException, PullRequestDoesNotExistException, PullRequestIdRequiredException, RevisionIdRequiredException]

    # Returns information about a repository.
    #
    # **Note:**
    #
    # The description field for a repository accepts all HTML characters and
    # all valid Unicode characters. Applications that do not HTML-encode the
    # description and display it in a webpage can expose users to
    # potentially malicious code. Make sure that you HTML-encode the
    # description field in any application that uses this API to display the
    # repository description on a webpage.
    json_operation get_repository, "GetRepository", ::AWS::CodeCommit::GetRepositoryRequest, ::AWS::CodeCommit::GetRepositoryResponse,
      errors: [EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Gets information about triggers configured for a repository.
    json_operation get_repository_triggers, "GetRepositoryTriggers", ::AWS::CodeCommit::GetRepositoryTriggersRequest, ::AWS::CodeCommit::GetRepositoryTriggersResponse,
      errors: [EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Lists all approval rule templates in the specified Amazon Web Services
    # Region in your Amazon Web Services account. If an Amazon Web Services
    # Region is not specified, the Amazon Web Services Region where you are
    # signed in is used.
    json_operation list_approval_rule_templates, "ListApprovalRuleTemplates", ::AWS::CodeCommit::ListApprovalRuleTemplatesRequest, ::AWS::CodeCommit::ListApprovalRuleTemplatesResponse,
      errors: [InvalidContinuationTokenException, InvalidMaxResultsException]

    # Lists all approval rule templates that are associated with a specified
    # repository.
    json_operation list_associated_approval_rule_templates_for_repository, "ListAssociatedApprovalRuleTemplatesForRepository", ::AWS::CodeCommit::ListAssociatedApprovalRuleTemplatesForRepositoryRequest, ::AWS::CodeCommit::ListAssociatedApprovalRuleTemplatesForRepositoryResponse,
      errors: [EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidContinuationTokenException, InvalidMaxResultsException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Gets information about one or more branches in a repository.
    json_operation list_branches, "ListBranches", ::AWS::CodeCommit::ListBranchesRequest, ::AWS::CodeCommit::ListBranchesResponse,
      errors: [EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidContinuationTokenException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Retrieves a list of commits and changes to a specified file.
    json_operation list_file_commit_history, "ListFileCommitHistory", ::AWS::CodeCommit::ListFileCommitHistoryRequest, ::AWS::CodeCommit::ListFileCommitHistoryResponse,
      errors: [CommitDoesNotExistException, CommitRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidCommitException, InvalidContinuationTokenException, InvalidMaxResultsException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException, TipsDivergenceExceededException]

    # Returns a list of pull requests for a specified repository. The return
    # list can be refined by pull request status or pull request author ARN.
    json_operation list_pull_requests, "ListPullRequests", ::AWS::CodeCommit::ListPullRequestsRequest, ::AWS::CodeCommit::ListPullRequestsResponse,
      errors: [AuthorDoesNotExistException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidAuthorArnException, InvalidContinuationTokenException, InvalidMaxResultsException, InvalidPullRequestStatusException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Gets information about one or more repositories.
    json_operation list_repositories, "ListRepositories", ::AWS::CodeCommit::ListRepositoriesRequest, ::AWS::CodeCommit::ListRepositoriesResponse,
      errors: [InvalidContinuationTokenException, InvalidOrderException, InvalidSortByException]

    # Lists all repositories associated with the specified approval rule
    # template.
    json_operation list_repositories_for_approval_rule_template, "ListRepositoriesForApprovalRuleTemplate", ::AWS::CodeCommit::ListRepositoriesForApprovalRuleTemplateRequest, ::AWS::CodeCommit::ListRepositoriesForApprovalRuleTemplateResponse,
      errors: [ApprovalRuleTemplateDoesNotExistException, ApprovalRuleTemplateNameRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidApprovalRuleTemplateNameException, InvalidContinuationTokenException, InvalidMaxResultsException]

    # Gets information about Amazon Web Servicestags for a specified Amazon
    # Resource Name (ARN) in CodeCommit. For a list of valid resources in
    # CodeCommit, see [CodeCommit Resources and
    # Operations](https://docs.aws.amazon.com/codecommit/latest/userguide/auth-and-access-control-iam-access-control-identity-based.html#arn-formats)
    # in the*CodeCommit User Guide*.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CodeCommit::ListTagsForResourceRequest, ::AWS::CodeCommit::ListTagsForResourceResponse,
      errors: [InvalidRepositoryNameException, InvalidResourceArnException, RepositoryDoesNotExistException, ResourceArnRequiredException]

    # Merges two branches using the fast-forward merge strategy.
    json_operation merge_branches_by_fast_forward, "MergeBranchesByFastForward", ::AWS::CodeCommit::MergeBranchesByFastForwardRequest, ::AWS::CodeCommit::MergeBranchesByFastForwardResponse,
      errors: [BranchDoesNotExistException, BranchNameIsTagNameException, BranchNameRequiredException, CommitDoesNotExistException, CommitRequiredException, ConcurrentReferenceUpdateException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidBranchNameException, InvalidCommitException, InvalidRepositoryNameException, InvalidTargetBranchException, ManualMergeRequiredException, RepositoryDoesNotExistException, RepositoryNameRequiredException, TipsDivergenceExceededException]

    # Merges two branches using the squash merge strategy.
    json_operation merge_branches_by_squash, "MergeBranchesBySquash", ::AWS::CodeCommit::MergeBranchesBySquashRequest, ::AWS::CodeCommit::MergeBranchesBySquashResponse,
      errors: [BranchDoesNotExistException, BranchNameIsTagNameException, BranchNameRequiredException, CommitDoesNotExistException, CommitMessageLengthExceededException, CommitRequiredException, ConcurrentReferenceUpdateException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, FileContentSizeLimitExceededException, FileModeRequiredException, FolderContentSizeLimitExceededException, InvalidBranchNameException, InvalidCommitException, InvalidConflictDetailLevelException, InvalidConflictResolutionException, InvalidConflictResolutionStrategyException, InvalidEmailException, InvalidFileModeException, InvalidPathException, InvalidReplacementContentException, InvalidReplacementTypeException, InvalidRepositoryNameException, InvalidTargetBranchException, ManualMergeRequiredException, MaximumConflictResolutionEntriesExceededException, MaximumFileContentToLoadExceededException, MaximumItemsToCompareExceededException, MultipleConflictResolutionEntriesException, NameLengthExceededException, PathRequiredException, ReplacementContentRequiredException, ReplacementTypeRequiredException, RepositoryDoesNotExistException, RepositoryNameRequiredException, TipsDivergenceExceededException]

    # Merges two specified branches using the three-way merge strategy.
    json_operation merge_branches_by_three_way, "MergeBranchesByThreeWay", ::AWS::CodeCommit::MergeBranchesByThreeWayRequest, ::AWS::CodeCommit::MergeBranchesByThreeWayResponse,
      errors: [BranchDoesNotExistException, BranchNameIsTagNameException, BranchNameRequiredException, CommitDoesNotExistException, CommitMessageLengthExceededException, CommitRequiredException, ConcurrentReferenceUpdateException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, FileContentSizeLimitExceededException, FileModeRequiredException, FolderContentSizeLimitExceededException, InvalidBranchNameException, InvalidCommitException, InvalidConflictDetailLevelException, InvalidConflictResolutionException, InvalidConflictResolutionStrategyException, InvalidEmailException, InvalidFileModeException, InvalidPathException, InvalidReplacementContentException, InvalidReplacementTypeException, InvalidRepositoryNameException, InvalidTargetBranchException, ManualMergeRequiredException, MaximumConflictResolutionEntriesExceededException, MaximumFileContentToLoadExceededException, MaximumItemsToCompareExceededException, MultipleConflictResolutionEntriesException, NameLengthExceededException, PathRequiredException, ReplacementContentRequiredException, ReplacementTypeRequiredException, RepositoryDoesNotExistException, RepositoryNameRequiredException, TipsDivergenceExceededException]

    # Attempts to merge the source commit of a pull request into the
    # specified destination branch for that pull request at the specified
    # commit using the fast-forward merge strategy. If the merge is
    # successful, it closes the pull request.
    json_operation merge_pull_request_by_fast_forward, "MergePullRequestByFastForward", ::AWS::CodeCommit::MergePullRequestByFastForwardRequest, ::AWS::CodeCommit::MergePullRequestByFastForwardResponse,
      errors: [ConcurrentReferenceUpdateException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidCommitIdException, InvalidPullRequestIdException, InvalidRepositoryNameException, ManualMergeRequiredException, PullRequestAlreadyClosedException, PullRequestApprovalRulesNotSatisfiedException, PullRequestDoesNotExistException, PullRequestIdRequiredException, ReferenceDoesNotExistException, RepositoryDoesNotExistException, RepositoryNameRequiredException, RepositoryNotAssociatedWithPullRequestException, TipOfSourceReferenceIsDifferentException]

    # Attempts to merge the source commit of a pull request into the
    # specified destination branch for that pull request at the specified
    # commit using the squash merge strategy. If the merge is successful, it
    # closes the pull request.
    json_operation merge_pull_request_by_squash, "MergePullRequestBySquash", ::AWS::CodeCommit::MergePullRequestBySquashRequest, ::AWS::CodeCommit::MergePullRequestBySquashResponse,
      errors: [CommitMessageLengthExceededException, ConcurrentReferenceUpdateException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, FileContentSizeLimitExceededException, FolderContentSizeLimitExceededException, InvalidCommitIdException, InvalidConflictDetailLevelException, InvalidConflictResolutionException, InvalidConflictResolutionStrategyException, InvalidEmailException, InvalidFileModeException, InvalidPathException, InvalidPullRequestIdException, InvalidReplacementContentException, InvalidReplacementTypeException, InvalidRepositoryNameException, ManualMergeRequiredException, MaximumConflictResolutionEntriesExceededException, MaximumFileContentToLoadExceededException, MaximumItemsToCompareExceededException, MultipleConflictResolutionEntriesException, NameLengthExceededException, PathRequiredException, PullRequestAlreadyClosedException, PullRequestApprovalRulesNotSatisfiedException, PullRequestDoesNotExistException, PullRequestIdRequiredException, ReplacementContentRequiredException, ReplacementTypeRequiredException, RepositoryDoesNotExistException, RepositoryNameRequiredException, RepositoryNotAssociatedWithPullRequestException, TipOfSourceReferenceIsDifferentException, TipsDivergenceExceededException]

    # Attempts to merge the source commit of a pull request into the
    # specified destination branch for that pull request at the specified
    # commit using the three-way merge strategy. If the merge is successful,
    # it closes the pull request.
    json_operation merge_pull_request_by_three_way, "MergePullRequestByThreeWay", ::AWS::CodeCommit::MergePullRequestByThreeWayRequest, ::AWS::CodeCommit::MergePullRequestByThreeWayResponse,
      errors: [CommitMessageLengthExceededException, ConcurrentReferenceUpdateException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, FileContentSizeLimitExceededException, FolderContentSizeLimitExceededException, InvalidCommitIdException, InvalidConflictDetailLevelException, InvalidConflictResolutionException, InvalidConflictResolutionStrategyException, InvalidEmailException, InvalidFileModeException, InvalidPathException, InvalidPullRequestIdException, InvalidReplacementContentException, InvalidReplacementTypeException, InvalidRepositoryNameException, ManualMergeRequiredException, MaximumConflictResolutionEntriesExceededException, MaximumFileContentToLoadExceededException, MaximumItemsToCompareExceededException, MultipleConflictResolutionEntriesException, NameLengthExceededException, PathRequiredException, PullRequestAlreadyClosedException, PullRequestApprovalRulesNotSatisfiedException, PullRequestDoesNotExistException, PullRequestIdRequiredException, ReplacementContentRequiredException, ReplacementTypeRequiredException, RepositoryDoesNotExistException, RepositoryNameRequiredException, RepositoryNotAssociatedWithPullRequestException, TipOfSourceReferenceIsDifferentException, TipsDivergenceExceededException]

    # Sets aside (overrides) all approval rule requirements for a specified
    # pull request.
    json_operation override_pull_request_approval_rules, "OverridePullRequestApprovalRules", ::AWS::CodeCommit::OverridePullRequestApprovalRulesRequest, nil, return_type: Nil,
      errors: [EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidOverrideStatusException, InvalidPullRequestIdException, InvalidRevisionIdException, OverrideAlreadySetException, OverrideStatusRequiredException, PullRequestAlreadyClosedException, PullRequestDoesNotExistException, PullRequestIdRequiredException, RevisionIdRequiredException, RevisionNotCurrentException]

    # Posts a comment on the comparison between two commits.
    json_operation post_comment_for_compared_commit, "PostCommentForComparedCommit", ::AWS::CodeCommit::PostCommentForComparedCommitRequest, ::AWS::CodeCommit::PostCommentForComparedCommitResponse,
      errors: [BeforeCommitIdAndAfterCommitIdAreSameException, ClientRequestTokenRequiredException, CommentContentRequiredException, CommentContentSizeLimitExceededException, CommitDoesNotExistException, CommitIdRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, IdempotencyParameterMismatchException, InvalidClientRequestTokenException, InvalidCommitIdException, InvalidFileLocationException, InvalidFilePositionException, InvalidPathException, InvalidRelativeFileVersionEnumException, InvalidRepositoryNameException, PathDoesNotExistException, PathRequiredException, RepositoryDoesNotExistException, RepositoryNameRequiredException],
      idempotency_token: true

    # Posts a comment on a pull request.
    json_operation post_comment_for_pull_request, "PostCommentForPullRequest", ::AWS::CodeCommit::PostCommentForPullRequestRequest, ::AWS::CodeCommit::PostCommentForPullRequestResponse,
      errors: [BeforeCommitIdAndAfterCommitIdAreSameException, ClientRequestTokenRequiredException, CommentContentRequiredException, CommentContentSizeLimitExceededException, CommitDoesNotExistException, CommitIdRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, IdempotencyParameterMismatchException, InvalidClientRequestTokenException, InvalidCommitIdException, InvalidFileLocationException, InvalidFilePositionException, InvalidPathException, InvalidPullRequestIdException, InvalidRelativeFileVersionEnumException, InvalidRepositoryNameException, PathDoesNotExistException, PathRequiredException, PullRequestDoesNotExistException, PullRequestIdRequiredException, RepositoryDoesNotExistException, RepositoryNameRequiredException, RepositoryNotAssociatedWithPullRequestException],
      idempotency_token: true

    # Posts a comment in reply to an existing comment on a comparison
    # between commits or a pull request.
    json_operation post_comment_reply, "PostCommentReply", ::AWS::CodeCommit::PostCommentReplyRequest, ::AWS::CodeCommit::PostCommentReplyResponse,
      errors: [ClientRequestTokenRequiredException, CommentContentRequiredException, CommentContentSizeLimitExceededException, CommentDoesNotExistException, CommentIdRequiredException, IdempotencyParameterMismatchException, InvalidClientRequestTokenException, InvalidCommentIdException],
      idempotency_token: true

    # Adds or updates a reaction to a specified comment for the user whose
    # identity is used to make the request. You can only add or update a
    # reaction for yourself. You cannot add, modify, or delete a reaction
    # for another user.
    json_operation put_comment_reaction, "PutCommentReaction", ::AWS::CodeCommit::PutCommentReactionRequest, nil, return_type: Nil,
      errors: [CommentDeletedException, CommentDoesNotExistException, CommentIdRequiredException, InvalidCommentIdException, InvalidReactionValueException, ReactionLimitExceededException, ReactionValueRequiredException]

    # Adds or updates a file in a branch in an CodeCommit repository, and
    # generates a commit for the addition in the specified branch.
    json_operation put_file, "PutFile", ::AWS::CodeCommit::PutFileRequest, ::AWS::CodeCommit::PutFileResponse,
      errors: [BranchDoesNotExistException, BranchNameIsTagNameException, BranchNameRequiredException, CommitMessageLengthExceededException, DirectoryNameConflictsWithFileNameException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, FileContentRequiredException, FileContentSizeLimitExceededException, FileNameConflictsWithDirectoryNameException, FilePathConflictsWithSubmodulePathException, FolderContentSizeLimitExceededException, InvalidBranchNameException, InvalidDeletionParameterException, InvalidEmailException, InvalidFileModeException, InvalidParentCommitIdException, InvalidPathException, InvalidRepositoryNameException, NameLengthExceededException, ParentCommitDoesNotExistException, ParentCommitIdOutdatedException, ParentCommitIdRequiredException, PathRequiredException, RepositoryDoesNotExistException, RepositoryNameRequiredException, SameFileContentException]

    # Replaces all triggers for a repository. Used to create or delete
    # triggers.
    json_operation put_repository_triggers, "PutRepositoryTriggers", ::AWS::CodeCommit::PutRepositoryTriggersRequest, ::AWS::CodeCommit::PutRepositoryTriggersResponse,
      errors: [EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidRepositoryNameException, InvalidRepositoryTriggerBranchNameException, InvalidRepositoryTriggerCustomDataException, InvalidRepositoryTriggerDestinationArnException, InvalidRepositoryTriggerEventsException, InvalidRepositoryTriggerNameException, InvalidRepositoryTriggerRegionException, MaximumBranchesExceededException, MaximumRepositoryTriggersExceededException, RepositoryDoesNotExistException, RepositoryNameRequiredException, RepositoryTriggerBranchNameListRequiredException, RepositoryTriggerDestinationArnRequiredException, RepositoryTriggerEventsListRequiredException, RepositoryTriggerNameRequiredException, RepositoryTriggersListRequiredException]

    # Adds or updates tags for a resource in CodeCommit. For a list of valid
    # resources in CodeCommit, see [CodeCommit Resources and
    # Operations](https://docs.aws.amazon.com/codecommit/latest/userguide/auth-and-access-control-iam-access-control-identity-based.html#arn-formats)
    # in the *CodeCommit User Guide*.
    json_operation tag_resource, "TagResource", ::AWS::CodeCommit::TagResourceRequest, nil, return_type: Nil,
      errors: [InvalidRepositoryNameException, InvalidResourceArnException, InvalidSystemTagUsageException, InvalidTagsMapException, RepositoryDoesNotExistException, ResourceArnRequiredException, TagPolicyException, TagsMapRequiredException, TooManyTagsException]

    # Tests the functionality of repository triggers by sending information
    # to the trigger target. If real data is available in the repository,
    # the test sends data from the last commit. If no data is available,
    # sample data is generated.
    json_operation test_repository_triggers, "TestRepositoryTriggers", ::AWS::CodeCommit::TestRepositoryTriggersRequest, ::AWS::CodeCommit::TestRepositoryTriggersResponse,
      errors: [EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidRepositoryNameException, InvalidRepositoryTriggerBranchNameException, InvalidRepositoryTriggerCustomDataException, InvalidRepositoryTriggerDestinationArnException, InvalidRepositoryTriggerEventsException, InvalidRepositoryTriggerNameException, InvalidRepositoryTriggerRegionException, MaximumBranchesExceededException, MaximumRepositoryTriggersExceededException, RepositoryDoesNotExistException, RepositoryNameRequiredException, RepositoryTriggerBranchNameListRequiredException, RepositoryTriggerDestinationArnRequiredException, RepositoryTriggerEventsListRequiredException, RepositoryTriggerNameRequiredException, RepositoryTriggersListRequiredException]

    # Removes tags for a resource in CodeCommit. For a list of valid
    # resources in CodeCommit, see [CodeCommit Resources and
    # Operations](https://docs.aws.amazon.com/codecommit/latest/userguide/auth-and-access-control-iam-access-control-identity-based.html#arn-formats)
    # in the *CodeCommit User Guide*.
    json_operation untag_resource, "UntagResource", ::AWS::CodeCommit::UntagResourceRequest, nil, return_type: Nil,
      errors: [InvalidRepositoryNameException, InvalidResourceArnException, InvalidSystemTagUsageException, InvalidTagKeysListException, RepositoryDoesNotExistException, ResourceArnRequiredException, TagKeysListRequiredException, TagPolicyException, TooManyTagsException]

    # Updates the content of an approval rule template. You can change the
    # number of required approvals, the membership of the approval rule, and
    # whether an approval pool is defined.
    json_operation update_approval_rule_template_content, "UpdateApprovalRuleTemplateContent", ::AWS::CodeCommit::UpdateApprovalRuleTemplateContentRequest, ::AWS::CodeCommit::UpdateApprovalRuleTemplateContentResponse,
      errors: [ApprovalRuleTemplateContentRequiredException, ApprovalRuleTemplateDoesNotExistException, ApprovalRuleTemplateNameRequiredException, InvalidApprovalRuleTemplateContentException, InvalidApprovalRuleTemplateNameException, InvalidRuleContentSha256Exception]

    # Updates the description for a specified approval rule template.
    json_operation update_approval_rule_template_description, "UpdateApprovalRuleTemplateDescription", ::AWS::CodeCommit::UpdateApprovalRuleTemplateDescriptionRequest, ::AWS::CodeCommit::UpdateApprovalRuleTemplateDescriptionResponse,
      errors: [ApprovalRuleTemplateDoesNotExistException, ApprovalRuleTemplateNameRequiredException, InvalidApprovalRuleTemplateDescriptionException, InvalidApprovalRuleTemplateNameException]

    # Updates the name of a specified approval rule template.
    json_operation update_approval_rule_template_name, "UpdateApprovalRuleTemplateName", ::AWS::CodeCommit::UpdateApprovalRuleTemplateNameRequest, ::AWS::CodeCommit::UpdateApprovalRuleTemplateNameResponse,
      errors: [ApprovalRuleTemplateDoesNotExistException, ApprovalRuleTemplateNameAlreadyExistsException, ApprovalRuleTemplateNameRequiredException, InvalidApprovalRuleTemplateNameException]

    # Replaces the contents of a comment.
    json_operation update_comment, "UpdateComment", ::AWS::CodeCommit::UpdateCommentRequest, ::AWS::CodeCommit::UpdateCommentResponse,
      errors: [CommentContentRequiredException, CommentContentSizeLimitExceededException, CommentDeletedException, CommentDoesNotExistException, CommentIdRequiredException, CommentNotCreatedByCallerException, InvalidCommentIdException]

    # Sets or changes the default branch name for the specified repository.
    #
    # **Note:**
    #
    # If you use this operation to change the default branch name to the
    # current default branch name, a success message is returned even though
    # the default branch did not change.
    json_operation update_default_branch, "UpdateDefaultBranch", ::AWS::CodeCommit::UpdateDefaultBranchRequest, nil, return_type: Nil,
      errors: [BranchDoesNotExistException, BranchNameRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidBranchNameException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Updates the structure of an approval rule created specifically for a
    # pull request. For example, you can change the number of required
    # approvers and the approval pool for approvers.
    json_operation update_pull_request_approval_rule_content, "UpdatePullRequestApprovalRuleContent", ::AWS::CodeCommit::UpdatePullRequestApprovalRuleContentRequest, ::AWS::CodeCommit::UpdatePullRequestApprovalRuleContentResponse,
      errors: [ApprovalRuleContentRequiredException, ApprovalRuleDoesNotExistException, ApprovalRuleNameRequiredException, CannotModifyApprovalRuleFromTemplateException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidApprovalRuleContentException, InvalidApprovalRuleNameException, InvalidPullRequestIdException, InvalidRuleContentSha256Exception, PullRequestAlreadyClosedException, PullRequestDoesNotExistException, PullRequestIdRequiredException]

    # Updates the state of a user's approval on a pull request. The user is
    # derived from the signed-in account when the request is made.
    json_operation update_pull_request_approval_state, "UpdatePullRequestApprovalState", ::AWS::CodeCommit::UpdatePullRequestApprovalStateRequest, nil, return_type: Nil,
      errors: [ApprovalStateRequiredException, EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidApprovalStateException, InvalidPullRequestIdException, InvalidRevisionIdException, MaximumNumberOfApprovalsExceededException, PullRequestAlreadyClosedException, PullRequestCannotBeApprovedByAuthorException, PullRequestDoesNotExistException, PullRequestIdRequiredException, RevisionIdRequiredException, RevisionNotCurrentException]

    # Replaces the contents of the description of a pull request.
    json_operation update_pull_request_description, "UpdatePullRequestDescription", ::AWS::CodeCommit::UpdatePullRequestDescriptionRequest, ::AWS::CodeCommit::UpdatePullRequestDescriptionResponse,
      errors: [InvalidDescriptionException, InvalidPullRequestIdException, PullRequestAlreadyClosedException, PullRequestDoesNotExistException, PullRequestIdRequiredException]

    # Updates the status of a pull request.
    json_operation update_pull_request_status, "UpdatePullRequestStatus", ::AWS::CodeCommit::UpdatePullRequestStatusRequest, ::AWS::CodeCommit::UpdatePullRequestStatusResponse,
      errors: [EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidPullRequestIdException, InvalidPullRequestStatusException, InvalidPullRequestStatusUpdateException, PullRequestDoesNotExistException, PullRequestIdRequiredException, PullRequestStatusRequiredException]

    # Replaces the title of a pull request.
    json_operation update_pull_request_title, "UpdatePullRequestTitle", ::AWS::CodeCommit::UpdatePullRequestTitleRequest, ::AWS::CodeCommit::UpdatePullRequestTitleResponse,
      errors: [InvalidPullRequestIdException, InvalidTitleException, PullRequestAlreadyClosedException, PullRequestDoesNotExistException, PullRequestIdRequiredException, TitleRequiredException]

    # Sets or changes the comment or description for a repository.
    #
    # **Note:**
    #
    # The description field for a repository accepts all HTML characters and
    # all valid Unicode characters. Applications that do not HTML-encode the
    # description and display it in a webpage can expose users to
    # potentially malicious code. Make sure that you HTML-encode the
    # description field in any application that uses this API to display the
    # repository description on a webpage.
    json_operation update_repository_description, "UpdateRepositoryDescription", ::AWS::CodeCommit::UpdateRepositoryDescriptionRequest, nil, return_type: Nil,
      errors: [EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyNotFoundException, EncryptionKeyUnavailableException, InvalidRepositoryDescriptionException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Updates the Key Management Service encryption key used to encrypt and
    # decrypt a CodeCommit repository.
    json_operation update_repository_encryption_key, "UpdateRepositoryEncryptionKey", ::AWS::CodeCommit::UpdateRepositoryEncryptionKeyRequest, ::AWS::CodeCommit::UpdateRepositoryEncryptionKeyResponse,
      errors: [EncryptionIntegrityChecksFailedException, EncryptionKeyAccessDeniedException, EncryptionKeyDisabledException, EncryptionKeyInvalidIdException, EncryptionKeyInvalidUsageException, EncryptionKeyNotFoundException, EncryptionKeyRequiredException, EncryptionKeyUnavailableException, InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameRequiredException]

    # Renames a repository. The repository name must be unique across the
    # calling Amazon Web Services account. Repository names are limited to
    # 100 alphanumeric, dash, and underscore characters, and cannot include
    # certain characters. The suffix .git is prohibited. For more
    # information about the limits on repository names, see
    # [Quotas](https://docs.aws.amazon.com/codecommit/latest/userguide/limits.html)
    # in the CodeCommit User Guide.
    json_operation update_repository_name, "UpdateRepositoryName", ::AWS::CodeCommit::UpdateRepositoryNameRequest, nil, return_type: Nil,
      errors: [InvalidRepositoryNameException, RepositoryDoesNotExistException, RepositoryNameExistsException, RepositoryNameRequiredException]

    def describe_merge_conflicts_pages(input : DescribeMergeConflictsRequest) : ::Iterator(DescribeMergeConflictsResponse)
      Paginators::DescribeMergeConflicts.new(self, input)
    end

    define_kwargs_overload(:describe_merge_conflicts_pages, DescribeMergeConflictsRequest, ::Iterator(DescribeMergeConflictsResponse))

    def describe_merge_conflicts_each_item(input : DescribeMergeConflictsRequest) : ::Iterator(MergeHunk)
      describe_merge_conflicts_pages(input).flat_map do |page|
        page.merge_hunks || ::Array(MergeHunk?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_merge_conflicts_each_item, DescribeMergeConflictsRequest, ::Iterator(MergeHunk))

    def describe_pull_request_events_pages(input : DescribePullRequestEventsRequest) : ::Iterator(DescribePullRequestEventsResponse)
      Paginators::DescribePullRequestEvents.new(self, input)
    end

    define_kwargs_overload(:describe_pull_request_events_pages, DescribePullRequestEventsRequest, ::Iterator(DescribePullRequestEventsResponse))

    def describe_pull_request_events_each_item(input : DescribePullRequestEventsRequest) : ::Iterator(PullRequestEvent)
      describe_pull_request_events_pages(input).flat_map do |page|
        page.pull_request_events || ::Array(PullRequestEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_pull_request_events_each_item, DescribePullRequestEventsRequest, ::Iterator(PullRequestEvent))

    def get_blob_differences_pages(input : GetBlobDifferencesRequest) : ::Iterator(GetBlobDifferencesResponse)
      Paginators::GetBlobDifferences.new(self, input)
    end

    define_kwargs_overload(:get_blob_differences_pages, GetBlobDifferencesRequest, ::Iterator(GetBlobDifferencesResponse))

    def get_blob_differences_each_item(input : GetBlobDifferencesRequest) : ::Iterator(DiffHunk)
      get_blob_differences_pages(input).flat_map do |page|
        page.hunks || ::Array(DiffHunk?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_blob_differences_each_item, GetBlobDifferencesRequest, ::Iterator(DiffHunk))

    def get_comment_reactions_pages(input : GetCommentReactionsRequest) : ::Iterator(GetCommentReactionsResponse)
      Paginators::GetCommentReactions.new(self, input)
    end

    define_kwargs_overload(:get_comment_reactions_pages, GetCommentReactionsRequest, ::Iterator(GetCommentReactionsResponse))

    def get_comment_reactions_each_item(input : GetCommentReactionsRequest) : ::Iterator(ReactionForComment)
      get_comment_reactions_pages(input).flat_map do |page|
        page.reactions_for_comment || ::Array(ReactionForComment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_comment_reactions_each_item, GetCommentReactionsRequest, ::Iterator(ReactionForComment))

    def get_comments_for_compared_commit_pages(input : GetCommentsForComparedCommitRequest) : ::Iterator(GetCommentsForComparedCommitResponse)
      Paginators::GetCommentsForComparedCommit.new(self, input)
    end

    define_kwargs_overload(:get_comments_for_compared_commit_pages, GetCommentsForComparedCommitRequest, ::Iterator(GetCommentsForComparedCommitResponse))

    def get_comments_for_compared_commit_each_item(input : GetCommentsForComparedCommitRequest) : ::Iterator(CommentsForComparedCommit)
      get_comments_for_compared_commit_pages(input).flat_map do |page|
        page.comments_for_compared_commit_data || ::Array(CommentsForComparedCommit?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_comments_for_compared_commit_each_item, GetCommentsForComparedCommitRequest, ::Iterator(CommentsForComparedCommit))

    def get_comments_for_pull_request_pages(input : GetCommentsForPullRequestRequest) : ::Iterator(GetCommentsForPullRequestResponse)
      Paginators::GetCommentsForPullRequest.new(self, input)
    end

    define_kwargs_overload(:get_comments_for_pull_request_pages, GetCommentsForPullRequestRequest, ::Iterator(GetCommentsForPullRequestResponse))

    def get_comments_for_pull_request_each_item(input : GetCommentsForPullRequestRequest) : ::Iterator(CommentsForPullRequest)
      get_comments_for_pull_request_pages(input).flat_map do |page|
        page.comments_for_pull_request_data || ::Array(CommentsForPullRequest?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_comments_for_pull_request_each_item, GetCommentsForPullRequestRequest, ::Iterator(CommentsForPullRequest))

    def get_differences_pages(input : GetDifferencesRequest) : ::Iterator(GetDifferencesResponse)
      Paginators::GetDifferences.new(self, input)
    end

    define_kwargs_overload(:get_differences_pages, GetDifferencesRequest, ::Iterator(GetDifferencesResponse))

    def get_differences_each_item(input : GetDifferencesRequest) : ::Iterator(Difference)
      get_differences_pages(input).flat_map do |page|
        page.differences || ::Array(Difference?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_differences_each_item, GetDifferencesRequest, ::Iterator(Difference))

    def get_merge_conflicts_pages(input : GetMergeConflictsRequest) : ::Iterator(GetMergeConflictsResponse)
      Paginators::GetMergeConflicts.new(self, input)
    end

    define_kwargs_overload(:get_merge_conflicts_pages, GetMergeConflictsRequest, ::Iterator(GetMergeConflictsResponse))

    def get_merge_conflicts_each_item(input : GetMergeConflictsRequest) : ::Iterator(ConflictMetadata)
      get_merge_conflicts_pages(input).flat_map do |page|
        page.conflict_metadata_list || ::Array(ConflictMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_merge_conflicts_each_item, GetMergeConflictsRequest, ::Iterator(ConflictMetadata))

    def list_approval_rule_templates_pages(input : ListApprovalRuleTemplatesRequest) : ::Iterator(ListApprovalRuleTemplatesResponse)
      Paginators::ListApprovalRuleTemplates.new(self, input)
    end

    define_kwargs_overload(:list_approval_rule_templates_pages, ListApprovalRuleTemplatesRequest, ::Iterator(ListApprovalRuleTemplatesResponse))

    def list_approval_rule_templates_each_item(input : ListApprovalRuleTemplatesRequest) : ::Iterator(::String)
      list_approval_rule_templates_pages(input).flat_map do |page|
        page.approval_rule_template_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_approval_rule_templates_each_item, ListApprovalRuleTemplatesRequest, ::Iterator(::String))

    def list_associated_approval_rule_templates_for_repository_pages(input : ListAssociatedApprovalRuleTemplatesForRepositoryRequest) : ::Iterator(ListAssociatedApprovalRuleTemplatesForRepositoryResponse)
      Paginators::ListAssociatedApprovalRuleTemplatesForRepository.new(self, input)
    end

    define_kwargs_overload(:list_associated_approval_rule_templates_for_repository_pages, ListAssociatedApprovalRuleTemplatesForRepositoryRequest, ::Iterator(ListAssociatedApprovalRuleTemplatesForRepositoryResponse))

    def list_associated_approval_rule_templates_for_repository_each_item(input : ListAssociatedApprovalRuleTemplatesForRepositoryRequest) : ::Iterator(::String)
      list_associated_approval_rule_templates_for_repository_pages(input).flat_map do |page|
        page.approval_rule_template_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_associated_approval_rule_templates_for_repository_each_item, ListAssociatedApprovalRuleTemplatesForRepositoryRequest, ::Iterator(::String))

    def list_branches_pages(input : ListBranchesRequest) : ::Iterator(ListBranchesResponse)
      Paginators::ListBranches.new(self, input)
    end

    define_kwargs_overload(:list_branches_pages, ListBranchesRequest, ::Iterator(ListBranchesResponse))

    def list_branches_each_item(input : ListBranchesRequest) : ::Iterator(::String)
      list_branches_pages(input).flat_map do |page|
        page.branches || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_branches_each_item, ListBranchesRequest, ::Iterator(::String))

    def list_file_commit_history_pages(input : ListFileCommitHistoryRequest) : ::Iterator(ListFileCommitHistoryResponse)
      Paginators::ListFileCommitHistory.new(self, input)
    end

    define_kwargs_overload(:list_file_commit_history_pages, ListFileCommitHistoryRequest, ::Iterator(ListFileCommitHistoryResponse))

    def list_file_commit_history_each_item(input : ListFileCommitHistoryRequest) : ::Iterator(FileVersion)
      list_file_commit_history_pages(input).flat_map do |page|
        page.revision_dag || ::Array(FileVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_file_commit_history_each_item, ListFileCommitHistoryRequest, ::Iterator(FileVersion))

    def list_pull_requests_pages(input : ListPullRequestsRequest) : ::Iterator(ListPullRequestsResponse)
      Paginators::ListPullRequests.new(self, input)
    end

    define_kwargs_overload(:list_pull_requests_pages, ListPullRequestsRequest, ::Iterator(ListPullRequestsResponse))

    def list_pull_requests_each_item(input : ListPullRequestsRequest) : ::Iterator(::String)
      list_pull_requests_pages(input).flat_map do |page|
        page.pull_request_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pull_requests_each_item, ListPullRequestsRequest, ::Iterator(::String))

    def list_repositories_pages(input : ListRepositoriesRequest) : ::Iterator(ListRepositoriesResponse)
      Paginators::ListRepositories.new(self, input)
    end

    define_kwargs_overload(:list_repositories_pages, ListRepositoriesRequest, ::Iterator(ListRepositoriesResponse))

    def list_repositories_each_item(input : ListRepositoriesRequest) : ::Iterator(RepositoryNameIdPair)
      list_repositories_pages(input).flat_map do |page|
        page.repositories || ::Array(RepositoryNameIdPair?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_repositories_each_item, ListRepositoriesRequest, ::Iterator(RepositoryNameIdPair))

    def list_repositories_for_approval_rule_template_pages(input : ListRepositoriesForApprovalRuleTemplateRequest) : ::Iterator(ListRepositoriesForApprovalRuleTemplateResponse)
      Paginators::ListRepositoriesForApprovalRuleTemplate.new(self, input)
    end

    define_kwargs_overload(:list_repositories_for_approval_rule_template_pages, ListRepositoriesForApprovalRuleTemplateRequest, ::Iterator(ListRepositoriesForApprovalRuleTemplateResponse))

    def list_repositories_for_approval_rule_template_each_item(input : ListRepositoriesForApprovalRuleTemplateRequest) : ::Iterator(::String)
      list_repositories_for_approval_rule_template_pages(input).flat_map do |page|
        page.repository_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_repositories_for_approval_rule_template_each_item, ListRepositoriesForApprovalRuleTemplateRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :associate_approval_rule_template_with_repository, input: AssociateApprovalRuleTemplateWithRepositoryRequest, output: Nil, kind: :request},
      {name: :batch_associate_approval_rule_template_with_repositories, input: BatchAssociateApprovalRuleTemplateWithRepositoriesRequest, output: BatchAssociateApprovalRuleTemplateWithRepositoriesResponse, kind: :request},
      {name: :batch_describe_merge_conflicts, input: BatchDescribeMergeConflictsRequest, output: BatchDescribeMergeConflictsResponse, kind: :request},
      {name: :batch_disassociate_approval_rule_template_from_repositories, input: BatchDisassociateApprovalRuleTemplateFromRepositoriesRequest, output: BatchDisassociateApprovalRuleTemplateFromRepositoriesResponse, kind: :request},
      {name: :batch_get_commits, input: BatchGetCommitsRequest, output: BatchGetCommitsResponse, kind: :request},
      {name: :batch_get_repositories, input: BatchGetRepositoriesRequest, output: BatchGetRepositoriesResponse, kind: :request},
      {name: :create_approval_rule_template, input: CreateApprovalRuleTemplateRequest, output: CreateApprovalRuleTemplateResponse, kind: :request},
      {name: :create_branch, input: CreateBranchRequest, output: Nil, kind: :request},
      {name: :create_commit, input: CreateCommitRequest, output: CreateCommitResponse, kind: :request},
      {name: :create_pull_request, input: CreatePullRequestRequest, output: CreatePullRequestResponse, kind: :request},
      {name: :create_pull_request_approval_rule, input: CreatePullRequestApprovalRuleRequest, output: CreatePullRequestApprovalRuleResponse, kind: :request},
      {name: :create_repository, input: CreateRepositoryRequest, output: CreateRepositoryResponse, kind: :request},
      {name: :create_unreferenced_merge_commit, input: CreateUnreferencedMergeCommitRequest, output: CreateUnreferencedMergeCommitResponse, kind: :request},
      {name: :delete_approval_rule_template, input: DeleteApprovalRuleTemplateRequest, output: DeleteApprovalRuleTemplateResponse, kind: :request},
      {name: :delete_branch, input: DeleteBranchRequest, output: DeleteBranchResponse, kind: :request},
      {name: :delete_comment_content, input: DeleteCommentContentRequest, output: DeleteCommentContentResponse, kind: :request},
      {name: :delete_file, input: DeleteFileRequest, output: DeleteFileResponse, kind: :request},
      {name: :delete_pull_request_approval_rule, input: DeletePullRequestApprovalRuleRequest, output: DeletePullRequestApprovalRuleResponse, kind: :request},
      {name: :delete_repository, input: DeleteRepositoryRequest, output: DeleteRepositoryResponse, kind: :request},
      {name: :describe_merge_conflicts, input: DescribeMergeConflictsRequest, output: DescribeMergeConflictsResponse, kind: :request},
      {name: :describe_pull_request_events, input: DescribePullRequestEventsRequest, output: DescribePullRequestEventsResponse, kind: :request},
      {name: :disassociate_approval_rule_template_from_repository, input: DisassociateApprovalRuleTemplateFromRepositoryRequest, output: Nil, kind: :request},
      {name: :evaluate_pull_request_approval_rules, input: EvaluatePullRequestApprovalRulesRequest, output: EvaluatePullRequestApprovalRulesResponse, kind: :request},
      {name: :get_approval_rule_template, input: GetApprovalRuleTemplateRequest, output: GetApprovalRuleTemplateResponse, kind: :request},
      {name: :get_blob, input: GetBlobRequest, output: GetBlobResponse, kind: :request},
      {name: :get_blob_differences, input: GetBlobDifferencesRequest, output: GetBlobDifferencesResponse, kind: :request},
      {name: :get_branch, input: GetBranchRequest, output: GetBranchResponse, kind: :request},
      {name: :get_comment, input: GetCommentRequest, output: GetCommentResponse, kind: :request},
      {name: :get_comment_reactions, input: GetCommentReactionsRequest, output: GetCommentReactionsResponse, kind: :request},
      {name: :get_comments_for_compared_commit, input: GetCommentsForComparedCommitRequest, output: GetCommentsForComparedCommitResponse, kind: :request},
      {name: :get_comments_for_pull_request, input: GetCommentsForPullRequestRequest, output: GetCommentsForPullRequestResponse, kind: :request},
      {name: :get_commit, input: GetCommitRequest, output: GetCommitResponse, kind: :request},
      {name: :get_differences, input: GetDifferencesRequest, output: GetDifferencesResponse, kind: :request},
      {name: :get_file, input: GetFileRequest, output: GetFileResponse, kind: :request},
      {name: :get_folder, input: GetFolderRequest, output: GetFolderResponse, kind: :request},
      {name: :get_merge_commit, input: GetMergeCommitRequest, output: GetMergeCommitResponse, kind: :request},
      {name: :get_merge_conflicts, input: GetMergeConflictsRequest, output: GetMergeConflictsResponse, kind: :request},
      {name: :get_merge_options, input: GetMergeOptionsRequest, output: GetMergeOptionsResponse, kind: :request},
      {name: :get_pull_request, input: GetPullRequestRequest, output: GetPullRequestResponse, kind: :request},
      {name: :get_pull_request_approval_states, input: GetPullRequestApprovalStatesRequest, output: GetPullRequestApprovalStatesResponse, kind: :request},
      {name: :get_pull_request_override_state, input: GetPullRequestOverrideStateRequest, output: GetPullRequestOverrideStateResponse, kind: :request},
      {name: :get_repository, input: GetRepositoryRequest, output: GetRepositoryResponse, kind: :request},
      {name: :get_repository_triggers, input: GetRepositoryTriggersRequest, output: GetRepositoryTriggersResponse, kind: :request},
      {name: :list_approval_rule_templates, input: ListApprovalRuleTemplatesRequest, output: ListApprovalRuleTemplatesResponse, kind: :request},
      {name: :list_associated_approval_rule_templates_for_repository, input: ListAssociatedApprovalRuleTemplatesForRepositoryRequest, output: ListAssociatedApprovalRuleTemplatesForRepositoryResponse, kind: :request},
      {name: :list_branches, input: ListBranchesRequest, output: ListBranchesResponse, kind: :request},
      {name: :list_file_commit_history, input: ListFileCommitHistoryRequest, output: ListFileCommitHistoryResponse, kind: :request},
      {name: :list_pull_requests, input: ListPullRequestsRequest, output: ListPullRequestsResponse, kind: :request},
      {name: :list_repositories, input: ListRepositoriesRequest, output: ListRepositoriesResponse, kind: :request},
      {name: :list_repositories_for_approval_rule_template, input: ListRepositoriesForApprovalRuleTemplateRequest, output: ListRepositoriesForApprovalRuleTemplateResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :merge_branches_by_fast_forward, input: MergeBranchesByFastForwardRequest, output: MergeBranchesByFastForwardResponse, kind: :request},
      {name: :merge_branches_by_squash, input: MergeBranchesBySquashRequest, output: MergeBranchesBySquashResponse, kind: :request},
      {name: :merge_branches_by_three_way, input: MergeBranchesByThreeWayRequest, output: MergeBranchesByThreeWayResponse, kind: :request},
      {name: :merge_pull_request_by_fast_forward, input: MergePullRequestByFastForwardRequest, output: MergePullRequestByFastForwardResponse, kind: :request},
      {name: :merge_pull_request_by_squash, input: MergePullRequestBySquashRequest, output: MergePullRequestBySquashResponse, kind: :request},
      {name: :merge_pull_request_by_three_way, input: MergePullRequestByThreeWayRequest, output: MergePullRequestByThreeWayResponse, kind: :request},
      {name: :override_pull_request_approval_rules, input: OverridePullRequestApprovalRulesRequest, output: Nil, kind: :request},
      {name: :post_comment_for_compared_commit, input: PostCommentForComparedCommitRequest, output: PostCommentForComparedCommitResponse, kind: :request},
      {name: :post_comment_for_pull_request, input: PostCommentForPullRequestRequest, output: PostCommentForPullRequestResponse, kind: :request},
      {name: :post_comment_reply, input: PostCommentReplyRequest, output: PostCommentReplyResponse, kind: :request},
      {name: :put_comment_reaction, input: PutCommentReactionRequest, output: Nil, kind: :request},
      {name: :put_file, input: PutFileRequest, output: PutFileResponse, kind: :request},
      {name: :put_repository_triggers, input: PutRepositoryTriggersRequest, output: PutRepositoryTriggersResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :test_repository_triggers, input: TestRepositoryTriggersRequest, output: TestRepositoryTriggersResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_approval_rule_template_content, input: UpdateApprovalRuleTemplateContentRequest, output: UpdateApprovalRuleTemplateContentResponse, kind: :request},
      {name: :update_approval_rule_template_description, input: UpdateApprovalRuleTemplateDescriptionRequest, output: UpdateApprovalRuleTemplateDescriptionResponse, kind: :request},
      {name: :update_approval_rule_template_name, input: UpdateApprovalRuleTemplateNameRequest, output: UpdateApprovalRuleTemplateNameResponse, kind: :request},
      {name: :update_comment, input: UpdateCommentRequest, output: UpdateCommentResponse, kind: :request},
      {name: :update_default_branch, input: UpdateDefaultBranchRequest, output: Nil, kind: :request},
      {name: :update_pull_request_approval_rule_content, input: UpdatePullRequestApprovalRuleContentRequest, output: UpdatePullRequestApprovalRuleContentResponse, kind: :request},
      {name: :update_pull_request_approval_state, input: UpdatePullRequestApprovalStateRequest, output: Nil, kind: :request},
      {name: :update_pull_request_description, input: UpdatePullRequestDescriptionRequest, output: UpdatePullRequestDescriptionResponse, kind: :request},
      {name: :update_pull_request_status, input: UpdatePullRequestStatusRequest, output: UpdatePullRequestStatusResponse, kind: :request},
      {name: :update_pull_request_title, input: UpdatePullRequestTitleRequest, output: UpdatePullRequestTitleResponse, kind: :request},
      {name: :update_repository_description, input: UpdateRepositoryDescriptionRequest, output: Nil, kind: :request},
      {name: :update_repository_encryption_key, input: UpdateRepositoryEncryptionKeyRequest, output: UpdateRepositoryEncryptionKeyResponse, kind: :request},
      {name: :update_repository_name, input: UpdateRepositoryNameRequest, output: Nil, kind: :request},
    }
  end
end
