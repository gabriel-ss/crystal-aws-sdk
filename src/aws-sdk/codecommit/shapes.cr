require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CodeCommit
  struct ActorDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified Amazon Resource Name (ARN) does not exist in the Amazon
  # Web Services account.
  class ActorDoesNotExistException < ServiceError
    json_error ActorDoesNotExistExceptionPayload, message: message, message_key: "message"
  end

  # Returns information about a specific approval on a pull request.
  class Approval
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the user.
    member user_arn : ::String, "userArn"

    # The state of the approval, APPROVE or REVOKE. REVOKE states are not
    # stored.
    member approval_state : (AWS::CodeCommit::ApprovalState | ::String), "approvalState", converter: AWS::CodeCommit::Converters::ApprovalState

    define_shape_methods
  end

  # Returns information about an approval rule.
  class ApprovalRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated ID of the approval rule.
    member approval_rule_id : ::String, "approvalRuleId"

    # The name of the approval rule.
    member approval_rule_name : ::String, "approvalRuleName"

    # The content of the approval rule.
    member approval_rule_content : ::String, "approvalRuleContent"

    # The SHA-256 hash signature for the content of the approval rule.
    member rule_content_sha256 : ::String, "ruleContentSha256"

    # The date the approval rule was most recently changed, in timestamp
    # format.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the approval rule was created, in timestamp format.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the user who made the most recent
    # changes to the approval rule.
    member last_modified_user : ::String, "lastModifiedUser"

    # The approval rule template used to create the rule.
    member origin_approval_rule_template : AWS::CodeCommit::OriginApprovalRuleTemplate, "originApprovalRuleTemplate"

    define_shape_methods
  end

  struct ApprovalRuleContentRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The content for the approval rule is empty. You must provide some
  # content for an approval rule. The content cannot be null.
  class ApprovalRuleContentRequiredException < ServiceError
    json_error ApprovalRuleContentRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct ApprovalRuleDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified approval rule does not exist.
  class ApprovalRuleDoesNotExistException < ServiceError
    json_error ApprovalRuleDoesNotExistExceptionPayload, message: message, message_key: "message"
  end

  # Returns information about an event for an approval rule.
  class ApprovalRuleEventMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the approval rule.
    member approval_rule_name : ::String, "approvalRuleName"

    # The system-generated ID of the approval rule.
    member approval_rule_id : ::String, "approvalRuleId"

    # The content of the approval rule.
    member approval_rule_content : ::String, "approvalRuleContent"

    define_shape_methods
  end

  struct ApprovalRuleNameAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # An approval rule with that name already exists. Approval rule names must
  # be unique within the scope of a pull request.
  class ApprovalRuleNameAlreadyExistsException < ServiceError
    json_error ApprovalRuleNameAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  struct ApprovalRuleNameRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # An approval rule name is required, but was not specified.
  class ApprovalRuleNameRequiredException < ServiceError
    json_error ApprovalRuleNameRequiredExceptionPayload, message: message, message_key: "message"
  end

  # Returns information about an override event for approval rules for a
  # pull request.
  class ApprovalRuleOverriddenEventMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The revision ID of the pull request when the override event occurred.
    member revision_id : ::String, "revisionId"

    # The status of the override event.
    member override_status : (AWS::CodeCommit::OverrideStatus | ::String), "overrideStatus", converter: AWS::CodeCommit::Converters::OverrideStatus

    define_shape_methods
  end

  # Returns information about an approval rule template.
  class ApprovalRuleTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated ID of the approval rule template.
    member approval_rule_template_id : ::String, "approvalRuleTemplateId"

    # The name of the approval rule template.
    member approval_rule_template_name : ::String, "approvalRuleTemplateName"

    # The description of the approval rule template.
    member approval_rule_template_description : ::String, "approvalRuleTemplateDescription"

    # The content of the approval rule template.
    member approval_rule_template_content : ::String, "approvalRuleTemplateContent"

    # The SHA-256 hash signature for the content of the approval rule
    # template.
    member rule_content_sha256 : ::String, "ruleContentSha256"

    # The date the approval rule template was most recently changed, in
    # timestamp format.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the approval rule template was created, in timestamp format.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the user who made the most recent
    # changes to the approval rule template.
    member last_modified_user : ::String, "lastModifiedUser"

    define_shape_methods
  end

  struct ApprovalRuleTemplateContentRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The content for the approval rule template is empty. You must provide
  # some content for an approval rule template. The content cannot be null.
  class ApprovalRuleTemplateContentRequiredException < ServiceError
    json_error ApprovalRuleTemplateContentRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct ApprovalRuleTemplateDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified approval rule template does not exist. Verify that the
  # name is correct and that you are signed in to the Amazon Web Services
  # Region where the template was created, and then try again.
  class ApprovalRuleTemplateDoesNotExistException < ServiceError
    json_error ApprovalRuleTemplateDoesNotExistExceptionPayload, message: message, message_key: "message"
  end

  struct ApprovalRuleTemplateInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The approval rule template is associated with one or more repositories.
  # You cannot delete a template that is associated with a repository.
  # Remove all associations, and then try again.
  class ApprovalRuleTemplateInUseException < ServiceError
    json_error ApprovalRuleTemplateInUseExceptionPayload, message: message, message_key: "message"
  end

  struct ApprovalRuleTemplateNameAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # You cannot create an approval rule template with that name because a
  # template with that name already exists in this Amazon Web Services
  # Region for your Amazon Web Services account. Approval rule template
  # names must be unique.
  class ApprovalRuleTemplateNameAlreadyExistsException < ServiceError
    json_error ApprovalRuleTemplateNameAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  struct ApprovalRuleTemplateNameRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # An approval rule template name is required, but was not specified.
  class ApprovalRuleTemplateNameRequiredException < ServiceError
    json_error ApprovalRuleTemplateNameRequiredExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCommit::ApprovalState, ApprovalState,
    {Approve, "APPROVE", ""},
    {Revoke, "REVOKE", ""},
  )

  # Returns information about a change in the approval state for a pull
  # request.
  class ApprovalStateChangedEventMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The revision ID of the pull request when the approval state changed.
    member revision_id : ::String, "revisionId"

    # The approval status for the pull request.
    member approval_status : (AWS::CodeCommit::ApprovalState | ::String), "approvalStatus", converter: AWS::CodeCommit::Converters::ApprovalState

    define_shape_methods
  end

  struct ApprovalStateRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # An approval state is required, but was not specified.
  class ApprovalStateRequiredException < ServiceError
    json_error ApprovalStateRequiredExceptionPayload, message: message, message_key: "message"
  end

  class AssociateApprovalRuleTemplateWithRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the approval rule template.
    member approval_rule_template_name : ::String, "approvalRuleTemplateName", required: true

    # **Required.**
    # The name of the repository that you want to associate with the
    # template.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  struct AuthorDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified Amazon Resource Name (ARN) does not exist in the Amazon
  # Web Services account.
  class AuthorDoesNotExistException < ServiceError
    json_error AuthorDoesNotExistExceptionPayload, message: message, message_key: "message"
  end

  # Returns information about errors in a
  # BatchAssociateApprovalRuleTemplateWithRepositories operation.
  class BatchAssociateApprovalRuleTemplateWithRepositoriesError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the repository where the association was not made.
    member repository_name : ::String, "repositoryName"

    # An error code that specifies whether the repository name was not valid
    # or not found.
    member error_code : ::String, "errorCode"

    # An error message that provides details about why the repository name
    # was not found or not valid.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  class BatchAssociateApprovalRuleTemplateWithRepositoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the template you want to associate with one or more
    # repositories.
    member approval_rule_template_name : ::String, "approvalRuleTemplateName", required: true

    # **Required.**
    # The names of the repositories you want to associate with the template.
    #
    # **Note:**
    #
    # The length constraint limit is for each string in the array. The array
    # itself can be empty.
    member repository_names : ::Array(::String), "repositoryNames", required: true

    define_shape_methods
  end

  class BatchAssociateApprovalRuleTemplateWithRepositoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of names of the repositories that have been associated with the
    # template.
    member associated_repository_names : ::Array(::String), "associatedRepositoryNames", required: true

    # **Required.**
    # A list of any errors that might have occurred while attempting to
    # create the association between the template and the repositories.
    member errors : ::Array(AWS::CodeCommit::BatchAssociateApprovalRuleTemplateWithRepositoriesError), "errors", required: true

    define_shape_methods
  end

  # Returns information about errors in a BatchDescribeMergeConflicts
  # operation.
  class BatchDescribeMergeConflictsError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path to the file.
    member file_path : ::String, "filePath", required: true

    # **Required.**
    # The name of the exception.
    member exception_name : ::String, "exceptionName", required: true

    # **Required.**
    # The message provided by the exception.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchDescribeMergeConflictsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository that contains the merge conflicts you want
    # to review.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, a branch name or a full commit ID).
    member destination_commit_specifier : ::String, "destinationCommitSpecifier", required: true

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, a branch name or a full commit ID).
    member source_commit_specifier : ::String, "sourceCommitSpecifier", required: true

    # **Required.**
    # The merge option or strategy you want to use to merge the code.
    member merge_option : (AWS::CodeCommit::MergeOptionTypeEnum | ::String), "mergeOption", converter: AWS::CodeCommit::Converters::MergeOptionTypeEnum, required: true

    # The maximum number of merge hunks to include in the output.
    member max_merge_hunks : ::Int32, "maxMergeHunks"

    # The maximum number of files to include in the output.
    member max_conflict_files : ::Int32, "maxConflictFiles"

    # The path of the target files used to describe the conflicts. If not
    # specified, the default is all conflict files.
    member file_paths : ::Array(::String), "filePaths"

    # The level of conflict detail to use. If unspecified, the default
    # FILE_LEVEL is used, which returns a not-mergeable result if the same
    # file has differences in both branches. If LINE_LEVEL is specified, a
    # conflict is considered not mergeable if the same file in both branches
    # has differences on the same line.
    member conflict_detail_level : (AWS::CodeCommit::ConflictDetailLevelTypeEnum | ::String), "conflictDetailLevel", converter: AWS::CodeCommit::Converters::ConflictDetailLevelTypeEnum

    # Specifies which branch to use when resolving conflicts, or whether to
    # attempt automatically merging two versions of a file. The default is
    # NONE, which requires any conflicts to be resolved manually before the
    # merge operation is successful.
    member conflict_resolution_strategy : (AWS::CodeCommit::ConflictResolutionStrategyTypeEnum | ::String), "conflictResolutionStrategy", converter: AWS::CodeCommit::Converters::ConflictResolutionStrategyTypeEnum

    # An enumeration token that, when provided in a request, returns the
    # next batch of the results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class BatchDescribeMergeConflictsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of conflicts for each file, including the conflict metadata and
    # the hunks of the differences between the files.
    member conflicts : ::Array(AWS::CodeCommit::Conflict), "conflicts", required: true

    # **Required.**
    # The commit ID of the destination commit specifier that was used in the
    # merge evaluation.
    member destination_commit_id : ::String, "destinationCommitId", required: true

    # **Required.**
    # The commit ID of the source commit specifier that was used in the
    # merge evaluation.
    member source_commit_id : ::String, "sourceCommitId", required: true

    # An enumeration token that can be used in a request to return the next
    # batch of the results.
    member next_token : ::String, "nextToken"

    # A list of any errors returned while describing the merge conflicts for
    # each file.
    member errors : ::Array(AWS::CodeCommit::BatchDescribeMergeConflictsError), "errors"

    # The commit ID of the merge base.
    member base_commit_id : ::String, "baseCommitId"

    define_shape_methods
  end

  # Returns information about errors in a
  # BatchDisassociateApprovalRuleTemplateFromRepositories operation.
  class BatchDisassociateApprovalRuleTemplateFromRepositoriesError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the repository where the association with the template was
    # not able to be removed.
    member repository_name : ::String, "repositoryName"

    # An error code that specifies whether the repository name was not valid
    # or not found.
    member error_code : ::String, "errorCode"

    # An error message that provides details about why the repository name
    # was either not found or not valid.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  class BatchDisassociateApprovalRuleTemplateFromRepositoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the template that you want to disassociate from one or
    # more repositories.
    member approval_rule_template_name : ::String, "approvalRuleTemplateName", required: true

    # **Required.**
    # The repository names that you want to disassociate from the approval
    # rule template.
    #
    # **Note:**
    #
    # The length constraint limit is for each string in the array. The array
    # itself can be empty.
    member repository_names : ::Array(::String), "repositoryNames", required: true

    define_shape_methods
  end

  class BatchDisassociateApprovalRuleTemplateFromRepositoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of repository names that have had their association with the
    # template removed.
    member disassociated_repository_names : ::Array(::String), "disassociatedRepositoryNames", required: true

    # **Required.**
    # A list of any errors that might have occurred while attempting to
    # remove the association between the template and the repositories.
    member errors : ::Array(AWS::CodeCommit::BatchDisassociateApprovalRuleTemplateFromRepositoriesError), "errors", required: true

    define_shape_methods
  end

  # Returns information about errors in a BatchGetCommits operation.
  class BatchGetCommitsError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A commit ID that either could not be found or was not in a valid
    # format.
    member commit_id : ::String, "commitId"

    # An error code that specifies whether the commit ID was not valid or
    # not found.
    member error_code : ::String, "errorCode"

    # An error message that provides detail about why the commit ID either
    # was not found or was not valid.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  class BatchGetCommitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The full commit IDs of the commits to get information about.
    #
    # **Note:**
    #
    # You must supply the full SHA IDs of each commit. You cannot use
    # shortened SHA IDs.
    member commit_ids : ::Array(::String), "commitIds", required: true

    # **Required.**
    # The name of the repository that contains the commits.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  class BatchGetCommitsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of commit data type objects, each of which contains
    # information about a specified commit.
    member commits : ::Array(AWS::CodeCommit::Commit), "commits"

    # Returns any commit IDs for which information could not be found. For
    # example, if one of the commit IDs was a shortened SHA ID or that
    # commit was not found in the specified repository, the ID returns an
    # error object with more information.
    member errors : ::Array(AWS::CodeCommit::BatchGetCommitsError), "errors"

    define_shape_methods
  end

  # Returns information about errors in a BatchGetRepositories operation.
  class BatchGetRepositoriesError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a repository that either could not be found or was not in a
    # valid state.
    member repository_id : ::String, "repositoryId"

    # The name of a repository that either could not be found or was not in
    # a valid state.
    member repository_name : ::String, "repositoryName"

    # An error code that specifies the type of failure.
    member error_code : (AWS::CodeCommit::BatchGetRepositoriesErrorCodeEnum | ::String), "errorCode", converter: AWS::CodeCommit::Converters::BatchGetRepositoriesErrorCodeEnum

    # An error message that provides detail about why the repository either
    # was not found or was not in a valid state.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCommit::BatchGetRepositoriesErrorCodeEnum, BatchGetRepositoriesErrorCodeEnum,
    {EncryptionIntegrityChecksFailedException, "EncryptionIntegrityChecksFailedException", ""},
    {EncryptionKeyAccessDeniedException, "EncryptionKeyAccessDeniedException", ""},
    {EncryptionKeyDisabledException, "EncryptionKeyDisabledException", ""},
    {EncryptionKeyNotFoundException, "EncryptionKeyNotFoundException", ""},
    {EncryptionKeyUnavailableException, "EncryptionKeyUnavailableException", ""},
    {RepositoryDoesNotExistException, "RepositoryDoesNotExistException", ""},
  )

  # Represents the input of a batch get repositories operation.
  class BatchGetRepositoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The names of the repositories to get information about.
    #
    # **Note:**
    #
    # The length constraint limit is for each string in the array. The array
    # itself can be empty.
    member repository_names : ::Array(::String), "repositoryNames", required: true

    define_shape_methods
  end

  # Represents the output of a batch get repositories operation.
  class BatchGetRepositoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of repositories returned by the batch get repositories
    # operation.
    member repositories : ::Array(AWS::CodeCommit::RepositoryMetadata), "repositories"

    # Returns a list of repository names for which information could not be
    # found.
    member repositories_not_found : ::Array(::String), "repositoriesNotFound"

    # Returns information about any errors returned when attempting to
    # retrieve information about the repositories.
    member errors : ::Array(AWS::CodeCommit::BatchGetRepositoriesError), "errors"

    define_shape_methods
  end

  struct BeforeCommitIdAndAfterCommitIdAreSameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The before commit ID and the after commit ID are the same, which is not
  # valid. The before commit ID and the after commit ID must be different
  # commit IDs.
  class BeforeCommitIdAndAfterCommitIdAreSameException < ServiceError
    json_error BeforeCommitIdAndAfterCommitIdAreSameExceptionPayload, message: message, message_key: "message"
  end

  struct BlobIdDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified blob does not exist.
  class BlobIdDoesNotExistException < ServiceError
    json_error BlobIdDoesNotExistExceptionPayload, message: message, message_key: "message"
  end

  struct BlobIdRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A blob ID is required, but was not specified.
  class BlobIdRequiredException < ServiceError
    json_error BlobIdRequiredExceptionPayload, message: message, message_key: "message"
  end

  # Returns information about a specific Git blob object.
  class BlobMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full ID of the blob.
    member blob_id : ::String, "blobId"

    # The path to the blob and associated file name, if any.
    member path : ::String, "path"

    # The file mode permissions of the blob. File mode permission codes
    # include:
    #
    # - `100644` indicates read/write
    # - `100755` indicates read/write/execute
    # - `160000` indicates a submodule
    # - `120000` indicates a symlink
    member mode : ::String, "mode"

    define_shape_methods
  end

  struct BranchDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified branch does not exist.
  class BranchDoesNotExistException < ServiceError
    json_error BranchDoesNotExistExceptionPayload, message: message, message_key: "message"
  end

  # Returns information about a branch.
  class BranchInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the branch.
    member branch_name : ::String, "branchName"

    # The ID of the last commit made to the branch.
    member commit_id : ::String, "commitId"

    define_shape_methods
  end

  struct BranchNameExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # Cannot create the branch with the specified name because the commit
  # conflicts with an existing branch with the same name.
  #
  # Branch names must be unique.
  class BranchNameExistsException < ServiceError
    json_error BranchNameExistsExceptionPayload, message: message, message_key: "message"
  end

  struct BranchNameIsTagNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified branch name is not valid because it is a tag name. Enter
  # the name of a branch in the repository. For a list of valid branch
  # names, use ListBranches.
  class BranchNameIsTagNameException < ServiceError
    json_error BranchNameIsTagNameExceptionPayload, message: message, message_key: "message"
  end

  struct BranchNameRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A branch name is required, but was not specified.
  class BranchNameRequiredException < ServiceError
    json_error BranchNameRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct CannotDeleteApprovalRuleFromTemplateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The approval rule cannot be deleted from the pull request because it was
  # created by an approval rule template and applied to the pull request
  # automatically.
  class CannotDeleteApprovalRuleFromTemplateException < ServiceError
    json_error CannotDeleteApprovalRuleFromTemplateExceptionPayload, message: message, message_key: "message"
  end

  struct CannotModifyApprovalRuleFromTemplateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The approval rule cannot be modified for the pull request because it was
  # created by an approval rule template and applied to the pull request
  # automatically.
  class CannotModifyApprovalRuleFromTemplateException < ServiceError
    json_error CannotModifyApprovalRuleFromTemplateExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCommit::ChangeTypeEnum, ChangeTypeEnum,
    {Added, "A", ""},
    {Modified, "M", ""},
    {Deleted, "D", ""},
  )

  struct ClientRequestTokenRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A client request token is required. A client request token is an unique,
  # client-generated idempotency token that, when provided in a request,
  # ensures the request cannot be repeated with a changed parameter. If a
  # request is received with the same parameters and a token is included,
  # the request returns information about the initial request that used that
  # token.
  class ClientRequestTokenRequiredException < ServiceError
    json_error ClientRequestTokenRequiredExceptionPayload, message: message, message_key: "message"
  end

  # Returns information about a specific comment.
  class Comment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated comment ID.
    member comment_id : ::String, "commentId"

    # The content of the comment.
    member content : ::String, "content"

    # The ID of the comment for which this comment is a reply, if any.
    member in_reply_to : ::String, "inReplyTo"

    # The date and time the comment was created, in timestamp format.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the comment was most recently modified, in timestamp
    # format.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the person who posted the comment.
    member author_arn : ::String, "authorArn"

    # A Boolean value indicating whether the comment has been deleted.
    member deleted : ::Bool, "deleted", default: false

    # A unique, client-generated idempotency token that, when provided in a
    # request, ensures the request cannot be repeated with a changed
    # parameter. If a request is received with the same parameters and a
    # token is included, the request returns information about the initial
    # request that used that token.
    member client_request_token : ::String, "clientRequestToken"

    # The emoji reactions to a comment, if any, submitted by the user whose
    # credentials are associated with the call to the API.
    member caller_reactions : ::Array(::String), "callerReactions"

    # A string to integer map that represents the number of individual users
    # who have responded to a comment with the specified reactions.
    member reaction_counts : ::Hash(::String, ::Int32), "reactionCounts"

    define_shape_methods
  end

  struct CommentContentRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The comment is empty. You must provide some content for a comment. The
  # content cannot be null.
  class CommentContentRequiredException < ServiceError
    json_error CommentContentRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct CommentContentSizeLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The comment is too large. Comments are limited to 10,240 characters.
  class CommentContentSizeLimitExceededException < ServiceError
    json_error CommentContentSizeLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  struct CommentDeletedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # This comment has already been deleted. You cannot edit or delete a
  # deleted comment.
  class CommentDeletedException < ServiceError
    json_error CommentDeletedExceptionPayload, message: message, message_key: "message"
  end

  struct CommentDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # No comment exists with the provided ID. Verify that you have used the
  # correct ID, and then try again.
  class CommentDoesNotExistException < ServiceError
    json_error CommentDoesNotExistExceptionPayload, message: message, message_key: "message"
  end

  struct CommentIdRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The comment ID is missing or null. A comment ID is required.
  class CommentIdRequiredException < ServiceError
    json_error CommentIdRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct CommentNotCreatedByCallerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # You cannot modify or delete this comment. Only comment authors can
  # modify or delete their comments.
  class CommentNotCreatedByCallerException < ServiceError
    json_error CommentNotCreatedByCallerExceptionPayload, message: message, message_key: "message"
  end

  # Returns information about comments on the comparison between two
  # commits.
  class CommentsForComparedCommit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the repository that contains the compared commits.
    member repository_name : ::String, "repositoryName"

    # The full commit ID of the commit used to establish the before of the
    # comparison.
    member before_commit_id : ::String, "beforeCommitId"

    # The full commit ID of the commit used to establish the after of the
    # comparison.
    member after_commit_id : ::String, "afterCommitId"

    # The full blob ID of the commit used to establish the before of the
    # comparison.
    member before_blob_id : ::String, "beforeBlobId"

    # The full blob ID of the commit used to establish the after of the
    # comparison.
    member after_blob_id : ::String, "afterBlobId"

    # Location information about the comment on the comparison, including
    # the file name, line number, and whether the version of the file where
    # the comment was made is BEFORE or AFTER.
    member location : AWS::CodeCommit::Location, "location"

    # An array of comment objects. Each comment object contains information
    # about a comment on the comparison between commits.
    member comments : ::Array(AWS::CodeCommit::Comment), "comments"

    define_shape_methods
  end

  # Returns information about comments on a pull request.
  class CommentsForPullRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated ID of the pull request.
    member pull_request_id : ::String, "pullRequestId"

    # The name of the repository that contains the pull request.
    member repository_name : ::String, "repositoryName"

    # The full commit ID of the commit that was the tip of the destination
    # branch when the pull request was created. This commit is superceded by
    # the after commit in the source branch when and if you merge the source
    # branch into the destination branch.
    member before_commit_id : ::String, "beforeCommitId"

    # The full commit ID of the commit that was the tip of the source branch
    # at the time the comment was made.
    member after_commit_id : ::String, "afterCommitId"

    # The full blob ID of the file on which you want to comment on the
    # destination commit.
    member before_blob_id : ::String, "beforeBlobId"

    # The full blob ID of the file on which you want to comment on the
    # source commit.
    member after_blob_id : ::String, "afterBlobId"

    # Location information about the comment on the pull request, including
    # the file name, line number, and whether the version of the file where
    # the comment was made is BEFORE (destination branch) or AFTER (source
    # branch).
    member location : AWS::CodeCommit::Location, "location"

    # An array of comment objects. Each comment object contains information
    # about a comment on the pull request.
    member comments : ::Array(AWS::CodeCommit::Comment), "comments"

    define_shape_methods
  end

  # Returns information about a specific commit.
  class Commit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full SHA ID of the specified commit.
    member commit_id : ::String, "commitId"

    # Tree information for the specified commit.
    member tree_id : ::String, "treeId"

    # A list of parent commits for the specified commit. Each parent commit
    # ID is the full commit ID.
    member parents : ::Array(::String), "parents"

    # The commit message associated with the specified commit.
    member message : ::String, "message"

    # Information about the author of the specified commit. Information
    # includes the date in timestamp format with GMT offset, the name of the
    # author, and the email address for the author, as configured in Git.
    member author : AWS::CodeCommit::UserInfo, "author"

    # Information about the person who committed the specified commit, also
    # known as the committer. Information includes the date in timestamp
    # format with GMT offset, the name of the committer, and the email
    # address for the committer, as configured in Git.
    #
    # For more information about the difference between an author and a
    # committer in Git, see [Viewing the Commit
    # History](http://git-scm.com/book/ch2-3.html) in Pro Git by Scott
    # Chacon and Ben Straub.
    member committer : AWS::CodeCommit::UserInfo, "committer"

    # Any other data associated with the specified commit.
    member additional_data : ::String, "additionalData"

    define_shape_methods
  end

  struct CommitDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified commit does not exist or no commit was specified, and the
  # specified repository has no default branch.
  class CommitDoesNotExistException < ServiceError
    json_error CommitDoesNotExistExceptionPayload, message: message, message_key: "message"
  end

  struct CommitIdDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified commit ID does not exist.
  class CommitIdDoesNotExistException < ServiceError
    json_error CommitIdDoesNotExistExceptionPayload, message: message, message_key: "message"
  end

  struct CommitIdRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A commit ID was not specified.
  class CommitIdRequiredException < ServiceError
    json_error CommitIdRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct CommitIdsLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of allowed commit IDs in a batch request is 100.
  # Verify that your batch requests contains no more than 100 commit IDs,
  # and then try again.
  class CommitIdsLimitExceededException < ServiceError
    json_error CommitIdsLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  struct CommitIdsListRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A list of commit IDs is required, but was either not specified or the
  # list was empty.
  class CommitIdsListRequiredException < ServiceError
    json_error CommitIdsListRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct CommitMessageLengthExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The commit message is too long. Provide a shorter string.
  class CommitMessageLengthExceededException < ServiceError
    json_error CommitMessageLengthExceededExceptionPayload, message: message, message_key: "message"
  end

  struct CommitRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A commit was not specified.
  class CommitRequiredException < ServiceError
    json_error CommitRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct ConcurrentReferenceUpdateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The merge cannot be completed because the target branch has been
  # modified. Another user might have modified the target branch while the
  # merge was in progress. Wait a few minutes, and then try again.
  class ConcurrentReferenceUpdateException < ServiceError
    json_error ConcurrentReferenceUpdateExceptionPayload, message: message, message_key: "message"
  end

  # Information about conflicts in a merge operation.
  class Conflict
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Metadata about a conflict in a merge operation.
    member conflict_metadata : AWS::CodeCommit::ConflictMetadata, "conflictMetadata"

    # A list of hunks that contain the differences between files or lines
    # causing the conflict.
    member merge_hunks : ::Array(AWS::CodeCommit::MergeHunk), "mergeHunks"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCommit::ConflictDetailLevelTypeEnum, ConflictDetailLevelTypeEnum,
    {FileLevel, "FILE_LEVEL", ""},
    {LineLevel, "LINE_LEVEL", ""},
  )

  # Information about the metadata for a conflict in a merge operation.
  class ConflictMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The path of the file that contains conflicts.
    member file_path : ::String, "filePath"

    # The file sizes of the file in the source, destination, and base of the
    # merge.
    member file_sizes : AWS::CodeCommit::FileSizes, "fileSizes"

    # The file modes of the file in the source, destination, and base of the
    # merge.
    member file_modes : AWS::CodeCommit::FileModes, "fileModes"

    # Information about any object type conflicts in a merge operation.
    member object_types : AWS::CodeCommit::ObjectTypes, "objectTypes"

    # The number of conflicts, including both hunk conflicts and metadata
    # conflicts.
    member number_of_conflicts : ::Int32, "numberOfConflicts", default: 0

    # A boolean value (true or false) indicating whether the file is binary
    # or textual in the source, destination, and base of the merge.
    member is_binary_file : AWS::CodeCommit::IsBinaryFile, "isBinaryFile"

    # A boolean value indicating whether there are conflicts in the content
    # of a file.
    member content_conflict : ::Bool, "contentConflict", default: false

    # A boolean value indicating whether there are conflicts in the file
    # mode of a file.
    member file_mode_conflict : ::Bool, "fileModeConflict", default: false

    # A boolean value (true or false) indicating whether there are conflicts
    # between the branches in the object type of a file, folder, or
    # submodule.
    member object_type_conflict : ::Bool, "objectTypeConflict", default: false

    # Whether an add, modify, or delete operation caused the conflict
    # between the source and destination of the merge.
    member merge_operations : AWS::CodeCommit::MergeOperations, "mergeOperations"

    define_shape_methods
  end

  # If AUTOMERGE is the conflict resolution strategy, a list of inputs to
  # use when resolving conflicts during a merge.
  class ConflictResolution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Files to have content replaced as part of the merge conflict
    # resolution.
    member replace_contents : ::Array(AWS::CodeCommit::ReplaceContentEntry), "replaceContents"

    # Files to be deleted as part of the merge conflict resolution.
    member delete_files : ::Array(AWS::CodeCommit::DeleteFileEntry), "deleteFiles"

    # File modes that are set as part of the merge conflict resolution.
    member set_file_modes : ::Array(AWS::CodeCommit::SetFileModeEntry), "setFileModes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCommit::ConflictResolutionStrategyTypeEnum, ConflictResolutionStrategyTypeEnum,
    {None, "NONE", ""},
    {AcceptSource, "ACCEPT_SOURCE", ""},
    {AcceptDestination, "ACCEPT_DESTINATION", ""},
    {Automerge, "AUTOMERGE", ""},
  )

  class CreateApprovalRuleTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the approval rule template. Provide descriptive names,
    # because this name is applied to the approval rules created
    # automatically in associated repositories.
    member approval_rule_template_name : ::String, "approvalRuleTemplateName", required: true

    # **Required.**
    # The content of the approval rule that is created on pull requests in
    # associated repositories. If you specify one or more destination
    # references (branches), approval rules are created in an associated
    # repository only if their destination references (branches) match those
    # specified in the template.
    #
    # **Note:**
    #
    # When you create the content of the approval rule template, you can
    # specify approvers in an approval pool in one of two ways:
    #
    # - **CodeCommitApprovers**: This option only requires an Amazon Web
    #   Services account and a resource. It can be used for both IAM users
    #   and federated access users whose name matches the provided resource
    #   name. This is a very powerful option that offers a great deal of
    #   flexibility. For example, if you specify the Amazon Web Services
    #   account *123456789012* and *Mary_Major*, all of the following are
    #   counted as approvals coming from that user: An IAM user in the
    #   account (arn:aws:iam::*123456789012*:user/*Mary_Major*)
    # - A federated user identified in IAM as Mary_Major
    #   (arn:aws:sts::*123456789012*:federated-user/*Mary_Major*)
    #
    # This option does not recognize an active session of someone assuming
    # the role of CodeCommitReview with a role session name of *Mary_Major*
    # (arn:aws:sts::*123456789012*:assumed-role/CodeCommitReview/*Mary_Major*)
    # unless you include a wildcard (*Mary_Major).
    #
    # **Fully qualified ARN**: This option allows you to specify the fully
    # qualified Amazon Resource Name (ARN) of the IAM user or role.
    #
    # For more information about IAM ARNs, wildcards, and formats, see [IAM
    # Identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html)
    # in the *IAM User Guide*.
    member approval_rule_template_content : ::String, "approvalRuleTemplateContent", required: true

    # The description of the approval rule template. Consider providing a
    # description that explains what this template does and when it might be
    # appropriate to associate it with repositories.
    member approval_rule_template_description : ::String, "approvalRuleTemplateDescription"

    define_shape_methods
  end

  class CreateApprovalRuleTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The content and structure of the created approval rule template.
    member approval_rule_template : AWS::CodeCommit::ApprovalRuleTemplate, "approvalRuleTemplate", required: true

    define_shape_methods
  end

  # Represents the input of a create branch operation.
  class CreateBranchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository in which you want to create the new branch.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The name of the new branch to create.
    member branch_name : ::String, "branchName", required: true

    # **Required.**
    # The ID of the commit to point the new branch to.
    member commit_id : ::String, "commitId", required: true

    define_shape_methods
  end

  class CreateCommitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository where you create the commit.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The name of the branch where you create the commit.
    member branch_name : ::String, "branchName", required: true

    # The ID of the commit that is the parent of the commit you create. Not
    # required if this is an empty repository.
    member parent_commit_id : ::String, "parentCommitId"

    # The name of the author who created the commit. This information is
    # used as both the author and committer for the commit.
    member author_name : ::String, "authorName"

    # The email address of the person who created the commit.
    member email : ::String, "email"

    # The commit message you want to include in the commit. Commit messages
    # are limited to 256 KB. If no message is specified, a default message
    # is used.
    member commit_message : ::String, "commitMessage"

    # If the commit contains deletions, whether to keep a folder or folder
    # structure if the changes leave the folders empty. If true, a ..gitkeep
    # file is created for empty folders. The default is false.
    member keep_empty_folders : ::Bool, "keepEmptyFolders"

    # The files to add or update in this commit.
    member put_files : ::Array(AWS::CodeCommit::PutFileEntry), "putFiles"

    # The files to delete in this commit. These files still exist in earlier
    # commits.
    member delete_files : ::Array(AWS::CodeCommit::DeleteFileEntry), "deleteFiles"

    # The file modes to update for files in this commit.
    member set_file_modes : ::Array(AWS::CodeCommit::SetFileModeEntry), "setFileModes"

    define_shape_methods
  end

  class CreateCommitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full commit ID of the commit that contains your committed file
    # changes.
    member commit_id : ::String, "commitId"

    # The full SHA-1 pointer of the tree information for the commit that
    # contains the commited file changes.
    member tree_id : ::String, "treeId"

    # The files added as part of the committed file changes.
    member files_added : ::Array(AWS::CodeCommit::FileMetadata), "filesAdded"

    # The files updated as part of the commited file changes.
    member files_updated : ::Array(AWS::CodeCommit::FileMetadata), "filesUpdated"

    # The files deleted as part of the committed file changes.
    member files_deleted : ::Array(AWS::CodeCommit::FileMetadata), "filesDeleted"

    define_shape_methods
  end

  class CreatePullRequestApprovalRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the pull request for which you want to
    # create the approval rule.
    member pull_request_id : ::String, "pullRequestId", required: true

    # **Required.**
    # The name for the approval rule.
    member approval_rule_name : ::String, "approvalRuleName", required: true

    # **Required.**
    # The content of the approval rule, including the number of approvals
    # needed and the structure of an approval pool defined for approvals, if
    # any. For more information about approval pools, see the CodeCommit
    # User Guide.
    #
    # **Note:**
    #
    # When you create the content of the approval rule, you can specify
    # approvers in an approval pool in one of two ways:
    #
    # - **CodeCommitApprovers**: This option only requires an Amazon Web
    #   Services account and a resource. It can be used for both IAM users
    #   and federated access users whose name matches the provided resource
    #   name. This is a very powerful option that offers a great deal of
    #   flexibility. For example, if you specify the Amazon Web Services
    #   account *123456789012* and *Mary_Major*, all of the following would
    #   be counted as approvals coming from that user: An IAM user in the
    #   account (arn:aws:iam::*123456789012*:user/*Mary_Major*)
    # - A federated user identified in IAM as Mary_Major
    #   (arn:aws:sts::*123456789012*:federated-user/*Mary_Major*)
    #
    # This option does not recognize an active session of someone assuming
    # the role of CodeCommitReview with a role session name of *Mary_Major*
    # (arn:aws:sts::*123456789012*:assumed-role/CodeCommitReview/*Mary_Major*)
    # unless you include a wildcard (*Mary_Major).
    #
    # **Fully qualified ARN**: This option allows you to specify the fully
    # qualified Amazon Resource Name (ARN) of the IAM user or role.
    #
    # For more information about IAM ARNs, wildcards, and formats, see [IAM
    # Identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html)
    # in the *IAM User Guide*.
    member approval_rule_content : ::String, "approvalRuleContent", required: true

    define_shape_methods
  end

  class CreatePullRequestApprovalRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the created approval rule.
    member approval_rule : AWS::CodeCommit::ApprovalRule, "approvalRule", required: true

    define_shape_methods
  end

  class CreatePullRequestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The title of the pull request. This title is used to identify the pull
    # request to other users in the repository.
    member title : ::String, "title", required: true

    # A description of the pull request.
    member description : ::String, "description"

    # **Required.**
    # The targets for the pull request, including the source of the code to
    # be reviewed (the source branch) and the destination where the creator
    # of the pull request intends the code to be merged after the pull
    # request is closed (the destination branch).
    member targets : ::Array(AWS::CodeCommit::Target), "targets", required: true

    # A unique, client-generated idempotency token that, when provided in a
    # request, ensures the request cannot be repeated with a changed
    # parameter. If a request is received with the same parameters and a
    # token is included, the request returns information about the initial
    # request that used that token.
    #
    # **Note:**
    #
    # The Amazon Web ServicesSDKs prepopulate client request tokens. If you
    # are using an Amazon Web ServicesSDK, an idempotency token is created
    # for you.
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreatePullRequestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the newly created pull request.
    member pull_request : AWS::CodeCommit::PullRequest, "pullRequest", required: true

    define_shape_methods
  end

  # Represents the input of a create repository operation.
  class CreateRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the new repository to be created.
    #
    # **Note:**
    #
    # The repository name must be unique across the calling Amazon Web
    # Services account. Repository names are limited to 100 alphanumeric,
    # dash, and underscore characters, and cannot include certain
    # characters. For more information about the limits on repository names,
    # see
    # [Quotas](https://docs.aws.amazon.com/codecommit/latest/userguide/limits.html)
    # in the *CodeCommit User Guide*. The suffix .git is prohibited.
    member repository_name : ::String, "repositoryName", required: true

    # A comment or description about the new repository.
    #
    # **Note:**
    #
    # The description field for a repository accepts all HTML characters and
    # all valid Unicode characters. Applications that do not HTML-encode the
    # description and display it in a webpage can expose users to
    # potentially malicious code. Make sure that you HTML-encode the
    # description field in any application that uses this API to display the
    # repository description on a webpage.
    member repository_description : ::String, "repositoryDescription"

    # One or more tag key-value pairs to use when tagging this repository.
    member tags : ::Hash(::String, ::String), "tags"

    # The ID of the encryption key. You can view the ID of an encryption key
    # in the KMS console, or use the KMS APIs to programmatically retrieve a
    # key ID. For more information about acceptable values for kmsKeyID, see
    # [KeyId](https://docs.aws.amazon.com/kms/latest/APIReference/API_Decrypt.html#KMS-Decrypt-request-KeyId)
    # in the Decrypt API description in the *Key Management Service API
    # Reference*.
    #
    # If no key is specified, the default `aws/codecommit` Amazon Web
    # Services managed key is used.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  # Represents the output of a create repository operation.
  class CreateRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the newly created repository.
    member repository_metadata : AWS::CodeCommit::RepositoryMetadata, "repositoryMetadata"

    define_shape_methods
  end

  class CreateUnreferencedMergeCommitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository where you want to create the unreferenced
    # merge commit.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, a branch name or a full commit ID).
    member source_commit_specifier : ::String, "sourceCommitSpecifier", required: true

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, a branch name or a full commit ID).
    member destination_commit_specifier : ::String, "destinationCommitSpecifier", required: true

    # **Required.**
    # The merge option or strategy you want to use to merge the code.
    member merge_option : (AWS::CodeCommit::MergeOptionTypeEnum | ::String), "mergeOption", converter: AWS::CodeCommit::Converters::MergeOptionTypeEnum, required: true

    # The level of conflict detail to use. If unspecified, the default
    # FILE_LEVEL is used, which returns a not-mergeable result if the same
    # file has differences in both branches. If LINE_LEVEL is specified, a
    # conflict is considered not mergeable if the same file in both branches
    # has differences on the same line.
    member conflict_detail_level : (AWS::CodeCommit::ConflictDetailLevelTypeEnum | ::String), "conflictDetailLevel", converter: AWS::CodeCommit::Converters::ConflictDetailLevelTypeEnum

    # Specifies which branch to use when resolving conflicts, or whether to
    # attempt automatically merging two versions of a file. The default is
    # NONE, which requires any conflicts to be resolved manually before the
    # merge operation is successful.
    member conflict_resolution_strategy : (AWS::CodeCommit::ConflictResolutionStrategyTypeEnum | ::String), "conflictResolutionStrategy", converter: AWS::CodeCommit::Converters::ConflictResolutionStrategyTypeEnum

    # The name of the author who created the unreferenced commit. This
    # information is used as both the author and committer for the commit.
    member author_name : ::String, "authorName"

    # The email address for the person who created the unreferenced commit.
    member email : ::String, "email"

    # The commit message for the unreferenced commit.
    member commit_message : ::String, "commitMessage"

    # If the commit contains deletions, whether to keep a folder or folder
    # structure if the changes leave the folders empty. If this is specified
    # as true, a .gitkeep file is created for empty folders. The default is
    # false.
    member keep_empty_folders : ::Bool, "keepEmptyFolders"

    # If AUTOMERGE is the conflict resolution strategy, a list of inputs to
    # use when resolving conflicts during a merge.
    member conflict_resolution : AWS::CodeCommit::ConflictResolution, "conflictResolution"

    define_shape_methods
  end

  class CreateUnreferencedMergeCommitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full commit ID of the commit that contains your merge results.
    member commit_id : ::String, "commitId"

    # The full SHA-1 pointer of the tree information for the commit that
    # contains the merge results.
    member tree_id : ::String, "treeId"

    define_shape_methods
  end

  struct DefaultBranchCannotBeDeletedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified branch is the default branch for the repository, and
  # cannot be deleted. To delete this branch, you must first set another
  # branch as the default branch.
  class DefaultBranchCannotBeDeletedException < ServiceError
    json_error DefaultBranchCannotBeDeletedExceptionPayload, message: message, message_key: "message"
  end

  class DeleteApprovalRuleTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the approval rule template to delete.
    member approval_rule_template_name : ::String, "approvalRuleTemplateName", required: true

    define_shape_methods
  end

  class DeleteApprovalRuleTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the deleted approval rule template. If the
    # template has been previously deleted, the only response is a 200 OK.
    member approval_rule_template_id : ::String, "approvalRuleTemplateId", required: true

    define_shape_methods
  end

  # Represents the input of a delete branch operation.
  class DeleteBranchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository that contains the branch to be deleted.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The name of the branch to delete.
    member branch_name : ::String, "branchName", required: true

    define_shape_methods
  end

  # Represents the output of a delete branch operation.
  class DeleteBranchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the branch deleted by the operation, including the
    # branch name and the commit ID that was the tip of the branch.
    member deleted_branch : AWS::CodeCommit::BranchInfo, "deletedBranch"

    define_shape_methods
  end

  class DeleteCommentContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique, system-generated ID of the comment. To get this ID, use
    # GetCommentsForComparedCommit or GetCommentsForPullRequest.
    member comment_id : ::String, "commentId", required: true

    define_shape_methods
  end

  class DeleteCommentContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the comment you just deleted.
    member comment : AWS::CodeCommit::Comment, "comment"

    define_shape_methods
  end

  # A file that is deleted as part of a commit.
  class DeleteFileEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The full path of the file to be deleted, including the name of the
    # file.
    member file_path : ::String, "filePath", required: true

    define_shape_methods
  end

  class DeleteFileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository that contains the file to delete.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The name of the branch where the commit that deletes the file is made.
    member branch_name : ::String, "branchName", required: true

    # **Required.**
    # The fully qualified path to the file that to be deleted, including the
    # full name and extension of that file. For example, /examples/file.md
    # is a fully qualified path to a file named file.md in a folder named
    # examples.
    member file_path : ::String, "filePath", required: true

    # **Required.**
    # The ID of the commit that is the tip of the branch where you want to
    # create the commit that deletes the file. This must be the HEAD commit
    # for the branch. The commit that deletes the file is created from this
    # commit ID.
    member parent_commit_id : ::String, "parentCommitId", required: true

    # If a file is the only object in the folder or directory, specifies
    # whether to delete the folder or directory that contains the file. By
    # default, empty folders are deleted. This includes empty folders that
    # are part of the directory structure. For example, if the path to a
    # file is dir1/dir2/dir3/dir4, and dir2 and dir3 are empty, deleting the
    # last file in dir4 also deletes the empty folders dir4, dir3, and dir2.
    member keep_empty_folders : ::Bool, "keepEmptyFolders"

    # The commit message you want to include as part of deleting the file.
    # Commit messages are limited to 256 KB. If no message is specified, a
    # default message is used.
    member commit_message : ::String, "commitMessage"

    # The name of the author of the commit that deletes the file. If no name
    # is specified, the user's ARN is used as the author name and committer
    # name.
    member name : ::String, "name"

    # The email address for the commit that deletes the file. If no email
    # address is specified, the email address is left blank.
    member email : ::String, "email"

    define_shape_methods
  end

  class DeleteFileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The full commit ID of the commit that contains the change that deletes
    # the file.
    member commit_id : ::String, "commitId", required: true

    # **Required.**
    # The blob ID removed from the tree as part of deleting the file.
    member blob_id : ::String, "blobId", required: true

    # **Required.**
    # The full SHA-1 pointer of the tree information for the commit that
    # contains the delete file change.
    member tree_id : ::String, "treeId", required: true

    # **Required.**
    # The fully qualified path to the file to be deleted, including the full
    # name and extension of that file.
    member file_path : ::String, "filePath", required: true

    define_shape_methods
  end

  class DeletePullRequestApprovalRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the pull request that contains the approval
    # rule you want to delete.
    member pull_request_id : ::String, "pullRequestId", required: true

    # **Required.**
    # The name of the approval rule you want to delete.
    member approval_rule_name : ::String, "approvalRuleName", required: true

    define_shape_methods
  end

  class DeletePullRequestApprovalRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the deleted approval rule.
    #
    # **Note:**
    #
    # If the approval rule was deleted in an earlier API call, the response
    # is 200 OK without content.
    member approval_rule_id : ::String, "approvalRuleId", required: true

    define_shape_methods
  end

  # Represents the input of a delete repository operation.
  class DeleteRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository to delete.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  # Represents the output of a delete repository operation.
  class DeleteRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the repository that was deleted.
    member repository_id : ::String, "repositoryId"

    define_shape_methods
  end

  class DescribeMergeConflictsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository where you want to get information about a
    # merge conflict.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, a branch name or a full commit ID).
    member destination_commit_specifier : ::String, "destinationCommitSpecifier", required: true

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, a branch name or a full commit ID).
    member source_commit_specifier : ::String, "sourceCommitSpecifier", required: true

    # **Required.**
    # The merge option or strategy you want to use to merge the code.
    member merge_option : (AWS::CodeCommit::MergeOptionTypeEnum | ::String), "mergeOption", converter: AWS::CodeCommit::Converters::MergeOptionTypeEnum, required: true

    # The maximum number of merge hunks to include in the output.
    member max_merge_hunks : ::Int32, "maxMergeHunks"

    # **Required.**
    # The path of the target files used to describe the conflicts.
    member file_path : ::String, "filePath", required: true

    # The level of conflict detail to use. If unspecified, the default
    # FILE_LEVEL is used, which returns a not-mergeable result if the same
    # file has differences in both branches. If LINE_LEVEL is specified, a
    # conflict is considered not mergeable if the same file in both branches
    # has differences on the same line.
    member conflict_detail_level : (AWS::CodeCommit::ConflictDetailLevelTypeEnum | ::String), "conflictDetailLevel", converter: AWS::CodeCommit::Converters::ConflictDetailLevelTypeEnum

    # Specifies which branch to use when resolving conflicts, or whether to
    # attempt automatically merging two versions of a file. The default is
    # NONE, which requires any conflicts to be resolved manually before the
    # merge operation is successful.
    member conflict_resolution_strategy : (AWS::CodeCommit::ConflictResolutionStrategyTypeEnum | ::String), "conflictResolutionStrategy", converter: AWS::CodeCommit::Converters::ConflictResolutionStrategyTypeEnum

    # An enumeration token that, when provided in a request, returns the
    # next batch of the results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeMergeConflictsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains metadata about the conflicts found in the merge.
    member conflict_metadata : AWS::CodeCommit::ConflictMetadata, "conflictMetadata", required: true

    # **Required.**
    # A list of merge hunks of the differences between the files or lines.
    member merge_hunks : ::Array(AWS::CodeCommit::MergeHunk), "mergeHunks", required: true

    # **Required.**
    # The commit ID of the destination commit specifier that was used in the
    # merge evaluation.
    member destination_commit_id : ::String, "destinationCommitId", required: true

    # **Required.**
    # The commit ID of the source commit specifier that was used in the
    # merge evaluation.
    member source_commit_id : ::String, "sourceCommitId", required: true

    # An enumeration token that can be used in a request to return the next
    # batch of the results.
    member next_token : ::String, "nextToken"

    # The commit ID of the merge base.
    member base_commit_id : ::String, "baseCommitId"

    define_shape_methods
  end

  class DescribePullRequestEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the pull request. To get this ID, use
    # ListPullRequests.
    member pull_request_id : ::String, "pullRequestId", required: true

    # Optional. The pull request event type about which you want to return
    # information.
    member pull_request_event_type : (AWS::CodeCommit::PullRequestEventType | ::String), "pullRequestEventType", converter: AWS::CodeCommit::Converters::PullRequestEventType

    # The Amazon Resource Name (ARN) of the user whose actions resulted in
    # the event. Examples include updating the pull request with more
    # commits or changing the status of a pull request.
    member actor_arn : ::String, "actorArn"

    # An enumeration token that, when provided in a request, returns the
    # next batch of the results.
    member next_token : ::String, "nextToken"

    # A non-zero, non-negative integer used to limit the number of returned
    # results. The default is 100 events, which is also the maximum number
    # of events that can be returned in a result.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribePullRequestEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the pull request events.
    member pull_request_events : ::Array(AWS::CodeCommit::PullRequestEvent), "pullRequestEvents", required: true

    # An enumeration token that can be used in a request to return the next
    # batch of the results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A single line-level entry in a diff hunk. Each `DiffChange` describes
  # one line and its change type: unchanged context, an addition in the
  # after blob, or a deletion from the before blob.
  class DiffChange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of change for this line. Possible values:
    #
    # - `CONTEXT` – Unchanged line included for surrounding context.
    # - `ADD` – Line added in the after blob.
    # - `DELETE` – Line removed from the before blob.
    member type_ : (AWS::CodeCommit::DiffChangeType | ::String), "type", converter: AWS::CodeCommit::Converters::DiffChangeType

    # The 1-based line number in the before blob. This field is omitted for
    # `ADD` lines.
    member before_line_number : ::Int32, "beforeLineNumber"

    # The 1-based line number in the after blob. This field is omitted for
    # `DELETE` lines.
    member after_line_number : ::Int32, "afterLineNumber"

    # The text content of the line, without the trailing newline.
    member content : ::String, "content"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCommit::DiffChangeType, DiffChangeType,
    {Context, "CONTEXT", ""},
    {Add, "ADD", ""},
    {Delete, "DELETE", ""},
  )

  # A contiguous run of changed lines from a blob diff, together with any
  # surrounding unchanged context lines. Hunks are returned in order from
  # the start of the file to the end. Adjacent or overlapping hunks are
  # merged into a single hunk in the response.
  class DiffHunk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The 1-based line number in the before blob where this hunk begins.
    # When the hunk consists entirely of additions, `beforeLineCount` is
    # `0`.
    member before_start_line : ::Int32, "beforeStartLine"

    # The number of lines from the before blob covered by this hunk,
    # including any context lines.
    member before_line_count : ::Int32, "beforeLineCount"

    # The 1-based line number in the after blob where this hunk begins. When
    # the hunk consists entirely of deletions, `afterLineCount` is `0`.
    member after_start_line : ::Int32, "afterStartLine"

    # The number of lines from the after blob covered by this hunk,
    # including any context lines.
    member after_line_count : ::Int32, "afterLineCount"

    # An ordered list of line-level changes that make up this hunk. Each
    # entry indicates whether the line is unchanged context, an addition, or
    # a deletion.
    member changes : ::Array(AWS::CodeCommit::DiffChange), "changes"

    define_shape_methods
  end

  # Returns information about a set of differences for a commit specifier.
  class Difference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a `beforeBlob` data type object, including the ID,
    # the file mode permission code, and the path.
    member before_blob : AWS::CodeCommit::BlobMetadata, "beforeBlob"

    # Information about an `afterBlob` data type object, including the ID,
    # the file mode permission code, and the path.
    member after_blob : AWS::CodeCommit::BlobMetadata, "afterBlob"

    # Whether the change type of the difference is an addition (A), deletion
    # (D), or modification (M).
    member change_type : (AWS::CodeCommit::ChangeTypeEnum | ::String), "changeType", converter: AWS::CodeCommit::Converters::ChangeTypeEnum

    define_shape_methods
  end

  struct DirectoryNameConflictsWithFileNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A file cannot be added to the repository because the specified path name
  # has the same name as a file that already exists in this repository.
  # Either provide a different name for the file, or specify a different
  # path for the file.
  class DirectoryNameConflictsWithFileNameException < ServiceError
    json_error DirectoryNameConflictsWithFileNameExceptionPayload, message: message, message_key: "message"
  end

  class DisassociateApprovalRuleTemplateFromRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the approval rule template to disassociate from a
    # specified repository.
    member approval_rule_template_name : ::String, "approvalRuleTemplateName", required: true

    # **Required.**
    # The name of the repository you want to disassociate from the template.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  struct EncryptionIntegrityChecksFailedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # An encryption integrity check failed.
  class EncryptionIntegrityChecksFailedException < ServiceError
    json_error EncryptionIntegrityChecksFailedExceptionPayload, message: message, message_key: "message"
  end

  struct EncryptionKeyAccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # An encryption key could not be accessed.
  class EncryptionKeyAccessDeniedException < ServiceError
    json_error EncryptionKeyAccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  struct EncryptionKeyDisabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The encryption key is disabled.
  class EncryptionKeyDisabledException < ServiceError
    json_error EncryptionKeyDisabledExceptionPayload, message: message, message_key: "message"
  end

  struct EncryptionKeyInvalidIdExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The Key Management Service encryption key is not valid.
  class EncryptionKeyInvalidIdException < ServiceError
    json_error EncryptionKeyInvalidIdExceptionPayload, message: message, message_key: "message"
  end

  struct EncryptionKeyInvalidUsageExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A KMS encryption key was used to try and encrypt or decrypt a
  # repository, but either the repository or the key was not in a valid
  # state to support the operation.
  class EncryptionKeyInvalidUsageException < ServiceError
    json_error EncryptionKeyInvalidUsageExceptionPayload, message: message, message_key: "message"
  end

  struct EncryptionKeyNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # No encryption key was found.
  class EncryptionKeyNotFoundException < ServiceError
    json_error EncryptionKeyNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct EncryptionKeyRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A KMS encryption key ID is required but was not specified.
  class EncryptionKeyRequiredException < ServiceError
    json_error EncryptionKeyRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct EncryptionKeyUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The encryption key is not available.
  class EncryptionKeyUnavailableException < ServiceError
    json_error EncryptionKeyUnavailableExceptionPayload, message: message, message_key: "message"
  end

  class EvaluatePullRequestApprovalRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the pull request you want to evaluate.
    member pull_request_id : ::String, "pullRequestId", required: true

    # **Required.**
    # The system-generated ID for the pull request revision. To retrieve the
    # most recent revision ID for a pull request, use GetPullRequest.
    member revision_id : ::String, "revisionId", required: true

    define_shape_methods
  end

  class EvaluatePullRequestApprovalRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The result of the evaluation, including the names of the rules whose
    # conditions have been met (if any), the names of the rules whose
    # conditions have not been met (if any), whether the pull request is in
    # the approved state, and whether the pull request approval rule has
    # been set aside by an override.
    member evaluation : AWS::CodeCommit::Evaluation, "evaluation", required: true

    define_shape_methods
  end

  # Returns information about the approval rules applied to a pull request
  # and whether conditions have been met.
  class Evaluation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether the state of the pull request is approved.
    member approved : ::Bool, "approved", default: false

    # Whether the approval rule requirements for the pull request have been
    # overridden and no longer need to be met.
    member overridden : ::Bool, "overridden", default: false

    # The names of the approval rules that have had their conditions met.
    member approval_rules_satisfied : ::Array(::String), "approvalRulesSatisfied"

    # The names of the approval rules that have not had their conditions
    # met.
    member approval_rules_not_satisfied : ::Array(::String), "approvalRulesNotSatisfied"

    define_shape_methods
  end

  # Returns information about a file in a repository.
  class File
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The blob ID that contains the file information.
    member blob_id : ::String, "blobId"

    # The fully qualified path to the file in the repository.
    member absolute_path : ::String, "absolutePath"

    # The relative path of the file from the folder where the query
    # originated.
    member relative_path : ::String, "relativePath"

    # The extrapolated file mode permissions for the file. Valid values
    # include EXECUTABLE and NORMAL.
    member file_mode : (AWS::CodeCommit::FileModeTypeEnum | ::String), "fileMode", converter: AWS::CodeCommit::Converters::FileModeTypeEnum

    define_shape_methods
  end

  struct FileContentAndSourceFileSpecifiedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The commit cannot be created because both a source file and file content
  # have been specified for the same file. You cannot provide both. Either
  # specify a source file or provide the file content directly.
  class FileContentAndSourceFileSpecifiedException < ServiceError
    json_error FileContentAndSourceFileSpecifiedExceptionPayload, message: message, message_key: "message"
  end

  struct FileContentRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The file cannot be added because it is empty. Empty files cannot be
  # added to the repository with this API.
  class FileContentRequiredException < ServiceError
    json_error FileContentRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct FileContentSizeLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The file cannot be added because it is too large. The maximum file size
  # is 6 MB, and the combined file content change size is 7 MB. Consider
  # making these changes using a Git client.
  class FileContentSizeLimitExceededException < ServiceError
    json_error FileContentSizeLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  struct FileDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified file does not exist. Verify that you have used the correct
  # file name, full path, and extension.
  class FileDoesNotExistException < ServiceError
    json_error FileDoesNotExistExceptionPayload, message: message, message_key: "message"
  end

  struct FileEntryRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The commit cannot be created because no files have been specified as
  # added, updated, or changed (PutFile or DeleteFile) for the commit.
  class FileEntryRequiredException < ServiceError
    json_error FileEntryRequiredExceptionPayload, message: message, message_key: "message"
  end

  # A file to be added, updated, or deleted as part of a commit.
  class FileMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full path to the file to be added or updated, including the name
    # of the file.
    member absolute_path : ::String, "absolutePath"

    # The blob ID that contains the file information.
    member blob_id : ::String, "blobId"

    # The extrapolated file mode permissions for the file. Valid values
    # include EXECUTABLE and NORMAL.
    member file_mode : (AWS::CodeCommit::FileModeTypeEnum | ::String), "fileMode", converter: AWS::CodeCommit::Converters::FileModeTypeEnum

    define_shape_methods
  end

  struct FileModeRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The commit cannot be created because no file mode has been specified. A
  # file mode is required to update mode permissions for a file.
  class FileModeRequiredException < ServiceError
    json_error FileModeRequiredExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCommit::FileModeTypeEnum, FileModeTypeEnum,
    {Executable, "EXECUTABLE", ""},
    {Normal, "NORMAL", ""},
    {Symlink, "SYMLINK", ""},
  )

  # Information about file modes in a merge or pull request.
  class FileModes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The file mode of a file in the source of a merge or pull request.
    member source : (AWS::CodeCommit::FileModeTypeEnum | ::String), "source", converter: AWS::CodeCommit::Converters::FileModeTypeEnum

    # The file mode of a file in the destination of a merge or pull request.
    member destination : (AWS::CodeCommit::FileModeTypeEnum | ::String), "destination", converter: AWS::CodeCommit::Converters::FileModeTypeEnum

    # The file mode of a file in the base of a merge or pull request.
    member base : (AWS::CodeCommit::FileModeTypeEnum | ::String), "base", converter: AWS::CodeCommit::Converters::FileModeTypeEnum

    define_shape_methods
  end

  struct FileNameConflictsWithDirectoryNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A file cannot be added to the repository because the specified file name
  # has the same name as a directory in this repository. Either provide
  # another name for the file, or add the file in a directory that does not
  # match the file name.
  class FileNameConflictsWithDirectoryNameException < ServiceError
    json_error FileNameConflictsWithDirectoryNameExceptionPayload, message: message, message_key: "message"
  end

  struct FilePathConflictsWithSubmodulePathExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The commit cannot be created because a specified file path points to a
  # submodule. Verify that the destination files have valid file paths that
  # do not point to a submodule.
  class FilePathConflictsWithSubmodulePathException < ServiceError
    json_error FilePathConflictsWithSubmodulePathExceptionPayload, message: message, message_key: "message"
  end

  # Information about the size of files in a merge or pull request.
  class FileSizes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The size of a file in the source of a merge or pull request.
    member source : ::Int64, "source", default: 0_i64

    # The size of a file in the destination of a merge or pull request.
    member destination : ::Int64, "destination", default: 0_i64

    # The size of a file in the base of a merge or pull request.
    member base : ::Int64, "base", default: 0_i64

    define_shape_methods
  end

  struct FileTooLargeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified file exceeds the file size limit for CodeCommit. For more
  # information about limits in CodeCommit, see
  # [Quotas](https://docs.aws.amazon.com/codecommit/latest/userguide/limits.html)
  # in the *CodeCommit User Guide*.
  class FileTooLargeException < ServiceError
    json_error FileTooLargeExceptionPayload, message: message, message_key: "message"
  end

  # Information about a version of a file.
  class FileVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member commit : AWS::CodeCommit::Commit, "commit"

    # The blob ID of the object that represents the content of the file in
    # this version.
    member blob_id : ::String, "blobId"

    # The name and path of the file at which this blob is indexed which
    # contains the data for this version of the file. This value will vary
    # between file versions if a file is renamed or if its path changes.
    member path : ::String, "path"

    # An array of commit IDs that contain more recent versions of this file.
    # If there are no additional versions of the file, this array will be
    # empty.
    member revision_children : ::Array(::String), "revisionChildren"

    define_shape_methods
  end

  # Returns information about a folder in a repository.
  class Folder
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full SHA-1 pointer of the tree information for the commit that
    # contains the folder.
    member tree_id : ::String, "treeId"

    # The fully qualified path of the folder in the repository.
    member absolute_path : ::String, "absolutePath"

    # The relative path of the specified folder from the folder where the
    # query originated.
    member relative_path : ::String, "relativePath"

    define_shape_methods
  end

  struct FolderContentSizeLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The commit cannot be created because at least one of the overall changes
  # in the commit results in a folder whose contents exceed the limit of 6
  # MB. Either reduce the number and size of your changes, or split the
  # changes across multiple folders.
  class FolderContentSizeLimitExceededException < ServiceError
    json_error FolderContentSizeLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  struct FolderDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified folder does not exist. Either the folder name is not
  # correct, or you did not enter the full path to the folder.
  class FolderDoesNotExistException < ServiceError
    json_error FolderDoesNotExistExceptionPayload, message: message, message_key: "message"
  end

  class GetApprovalRuleTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the approval rule template for which you want to get
    # information.
    member approval_rule_template_name : ::String, "approvalRuleTemplateName", required: true

    define_shape_methods
  end

  class GetApprovalRuleTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The content and structure of the approval rule template.
    member approval_rule_template : AWS::CodeCommit::ApprovalRuleTemplate, "approvalRuleTemplate", required: true

    define_shape_methods
  end

  class GetBlobDifferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository that contains the blobs to compare.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The ID of the "after" (destination) blob in the diff. Typically the
    # value of `afterBlob.blobId` from a `Difference` object returned by
    # GetDifferences.
    member after_blob_id : ::String, "afterBlobId", required: true

    # The ID of the "before" (source) blob in the diff. Typically the value
    # of `beforeBlob.blobId` from a `Difference` object returned by
    # GetDifferences.
    #
    # If you do not specify a value, the operation returns a diff against an
    # empty before-state. This is equivalent to treating the file as newly
    # added.
    member before_blob_id : ::String, "beforeBlobId"

    # The number of unchanged lines of context to include before and after
    # each block of changes in a hunk. Valid values are 0 through 20.
    # Defaults to `3`.
    member context_lines : ::Int32, "contextLines"

    # Specifies whether to ignore whitespace-only changes when computing the
    # diff. When `true`, the operation treats lines that differ only in
    # whitespace as unchanged. Defaults to `false`.
    member ignore_whitespace : ::Bool, "ignoreWhitespace"

    # The maximum number of `DiffHunk` entries to return in a single
    # response page. Defaults to `100`.
    member max_results : ::Int32, "MaxResults"

    # An enumeration token that returns the next batch of results when
    # present in a request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetBlobDifferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An ordered list of diff hunks. Each hunk represents a contiguous run
    # of changed and adjacent context lines. The list is empty when the
    # blobs are identical or when the content is binary. The list is also
    # empty when a paginated request has already returned all hunks in
    # earlier pages, in which case `NextToken` is also `null`.
    member hunks : ::Array(AWS::CodeCommit::DiffHunk), "hunks", required: true

    # **Required.**
    # Specifies whether the operation treated the diff content as binary.
    # When `true`, the operation does not compute a line-level diff and
    # `hunks` is empty.
    member is_binary : ::Bool, "isBinary", required: true

    # **Required.**
    # The size, in bytes, of the blob identified by `afterBlobId`.
    member after_blob_size : ::Int64, "afterBlobSize", default: 0_i64, required: true

    # The size, in bytes, of the blob identified by `beforeBlobId`. Returns
    # `0` when you do not specify `beforeBlobId`.
    member before_blob_size : ::Int64, "beforeBlobSize", default: 0_i64

    # An enumeration token that can be used in a request to return the next
    # batch of `DiffHunk` entries. `null` when the response contains the
    # final page of the diff.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Represents the input of a get blob operation.
  class GetBlobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository that contains the blob.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The ID of the blob, which is its SHA-1 pointer.
    member blob_id : ::String, "blobId", required: true

    define_shape_methods
  end

  # Represents the output of a get blob operation.
  class GetBlobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The content of the blob, usually a file.
    member content : ::Bytes, "content", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  # Represents the input of a get branch operation.
  class GetBranchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the repository that contains the branch for which you want
    # to retrieve information.
    member repository_name : ::String, "repositoryName"

    # The name of the branch for which you want to retrieve information.
    member branch_name : ::String, "branchName"

    define_shape_methods
  end

  # Represents the output of a get branch operation.
  class GetBranchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the branch.
    member branch : AWS::CodeCommit::BranchInfo, "branch"

    define_shape_methods
  end

  class GetCommentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique, system-generated ID of the comment. To get this ID, use
    # GetCommentsForComparedCommit or GetCommentsForPullRequest.
    member comment_id : ::String, "commentId", required: true

    define_shape_methods
  end

  class GetCommentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The contents of the comment.
    member comment : AWS::CodeCommit::Comment, "comment"

    define_shape_methods
  end

  class GetCommentReactionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the comment for which you want to get reactions information.
    member comment_id : ::String, "commentId", required: true

    # Optional. The Amazon Resource Name (ARN) of the user or identity for
    # which you want to get reaction information.
    member reaction_user_arn : ::String, "reactionUserArn"

    # An enumeration token that, when provided in a request, returns the
    # next batch of the results.
    member next_token : ::String, "nextToken"

    # A non-zero, non-negative integer used to limit the number of returned
    # results. The default is the same as the allowed maximum, 1,000.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetCommentReactionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of reactions to the specified comment.
    member reactions_for_comment : ::Array(AWS::CodeCommit::ReactionForComment), "reactionsForComment", required: true

    # An enumeration token that can be used in a request to return the next
    # batch of the results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetCommentsForComparedCommitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository where you want to compare commits.
    member repository_name : ::String, "repositoryName", required: true

    # To establish the directionality of the comparison, the full commit ID
    # of the before commit.
    member before_commit_id : ::String, "beforeCommitId"

    # **Required.**
    # To establish the directionality of the comparison, the full commit ID
    # of the after commit.
    member after_commit_id : ::String, "afterCommitId", required: true

    # An enumeration token that when provided in a request, returns the next
    # batch of the results.
    member next_token : ::String, "nextToken"

    # A non-zero, non-negative integer used to limit the number of returned
    # results. The default is 100 comments, but you can configure up to 500.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetCommentsForComparedCommitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of comment objects on the compared commit.
    member comments_for_compared_commit_data : ::Array(AWS::CodeCommit::CommentsForComparedCommit), "commentsForComparedCommitData"

    # An enumeration token that can be used in a request to return the next
    # batch of the results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetCommentsForPullRequestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the pull request. To get this ID, use
    # ListPullRequests.
    member pull_request_id : ::String, "pullRequestId", required: true

    # The name of the repository that contains the pull request. Requirement
    # is conditional: `repositoryName` must be specified when
    # `beforeCommitId` and `afterCommitId` are included.
    member repository_name : ::String, "repositoryName"

    # The full commit ID of the commit in the destination branch that was
    # the tip of the branch at the time the pull request was created.
    # Requirement is conditional: `beforeCommitId` must be specified when
    # `repositoryName` is included.
    member before_commit_id : ::String, "beforeCommitId"

    # The full commit ID of the commit in the source branch that was the tip
    # of the branch at the time the comment was made. Requirement is
    # conditional: `afterCommitId` must be specified when `repositoryName`
    # is included.
    member after_commit_id : ::String, "afterCommitId"

    # An enumeration token that, when provided in a request, returns the
    # next batch of the results.
    member next_token : ::String, "nextToken"

    # A non-zero, non-negative integer used to limit the number of returned
    # results. The default is 100 comments. You can return up to 500
    # comments with a single request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetCommentsForPullRequestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of comment objects on the pull request.
    member comments_for_pull_request_data : ::Array(AWS::CodeCommit::CommentsForPullRequest), "commentsForPullRequestData"

    # An enumeration token that can be used in a request to return the next
    # batch of the results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the input of a get commit operation.
  class GetCommitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository to which the commit was made.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The commit ID. Commit IDs are the full SHA ID of the commit.
    member commit_id : ::String, "commitId", required: true

    define_shape_methods
  end

  # Represents the output of a get commit operation.
  class GetCommitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A commit data type object that contains information about the
    # specified commit.
    member commit : AWS::CodeCommit::Commit, "commit", required: true

    define_shape_methods
  end

  class GetDifferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository where you want to get differences.
    member repository_name : ::String, "repositoryName", required: true

    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, the full commit ID). Optional. If not
    # specified, all changes before the `afterCommitSpecifier` value are
    # shown. If you do not use `beforeCommitSpecifier` in your request,
    # consider limiting the results with `maxResults`.
    member before_commit_specifier : ::String, "beforeCommitSpecifier"

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit.
    member after_commit_specifier : ::String, "afterCommitSpecifier", required: true

    # The file path in which to check for differences. Limits the results to
    # this path. Can also be used to specify the previous name of a
    # directory or folder. If `beforePath` and `afterPath` are not
    # specified, differences are shown for all paths.
    member before_path : ::String, "beforePath"

    # The file path in which to check differences. Limits the results to
    # this path. Can also be used to specify the changed name of a directory
    # or folder, if it has changed. If not specified, differences are shown
    # for all paths.
    member after_path : ::String, "afterPath"

    # A non-zero, non-negative integer used to limit the number of returned
    # results.
    member max_results : ::Int32, "MaxResults"

    # An enumeration token that, when provided in a request, returns the
    # next batch of the results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetDifferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A data type object that contains information about the differences,
    # including whether the difference is added, modified, or deleted (A, D,
    # M).
    member differences : ::Array(AWS::CodeCommit::Difference), "differences"

    # An enumeration token that can be used in a request to return the next
    # batch of the results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetFileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository that contains the file.
    member repository_name : ::String, "repositoryName", required: true

    # The fully quaified reference that identifies the commit that contains
    # the file. For example, you can specify a full commit ID, a tag, a
    # branch name, or a reference such as refs/heads/main. If none is
    # provided, the head commit is used.
    member commit_specifier : ::String, "commitSpecifier"

    # **Required.**
    # The fully qualified path to the file, including the full name and
    # extension of the file. For example, /examples/file.md is the fully
    # qualified path to a file named file.md in a folder named examples.
    member file_path : ::String, "filePath", required: true

    define_shape_methods
  end

  class GetFileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The full commit ID of the commit that contains the content returned by
    # GetFile.
    member commit_id : ::String, "commitId", required: true

    # **Required.**
    # The blob ID of the object that represents the file content.
    member blob_id : ::String, "blobId", required: true

    # **Required.**
    # The fully qualified path to the specified file. Returns the name and
    # extension of the file.
    member file_path : ::String, "filePath", required: true

    # **Required.**
    # The extrapolated file mode permissions of the blob. Valid values
    # include strings such as EXECUTABLE and not numeric values.
    #
    # **Note:**
    #
    # The file mode permissions returned by this API are not the standard
    # file mode permission values, such as 100644, but rather extrapolated
    # values. See the supported return values.
    member file_mode : (AWS::CodeCommit::FileModeTypeEnum | ::String), "fileMode", converter: AWS::CodeCommit::Converters::FileModeTypeEnum, required: true

    # **Required.**
    # The size of the contents of the file, in bytes.
    member file_size : ::Int64, "fileSize", default: 0_i64, required: true

    # **Required.**
    # The base-64 encoded binary data object that represents the content of
    # the file.
    member file_content : ::Bytes, "fileContent", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  class GetFolderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository.
    member repository_name : ::String, "repositoryName", required: true

    # A fully qualified reference used to identify a commit that contains
    # the version of the folder's content to return. A fully qualified
    # reference can be a commit ID, branch name, tag, or reference such as
    # HEAD. If no specifier is provided, the folder content is returned as
    # it exists in the HEAD commit.
    member commit_specifier : ::String, "commitSpecifier"

    # **Required.**
    # The fully qualified path to the folder whose contents are returned,
    # including the folder name. For example, /examples is a fully-qualified
    # path to a folder named examples that was created off of the root
    # directory (/) of a repository.
    member folder_path : ::String, "folderPath", required: true

    define_shape_methods
  end

  class GetFolderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The full commit ID used as a reference for the returned version of the
    # folder content.
    member commit_id : ::String, "commitId", required: true

    # **Required.**
    # The fully qualified path of the folder whose contents are returned.
    member folder_path : ::String, "folderPath", required: true

    # The full SHA-1 pointer of the tree information for the commit that
    # contains the folder.
    member tree_id : ::String, "treeId"

    # The list of folders that exist under the specified folder, if any.
    member sub_folders : ::Array(AWS::CodeCommit::Folder), "subFolders"

    # The list of files in the specified folder, if any.
    member files : ::Array(AWS::CodeCommit::File), "files"

    # The list of symbolic links to other files and folders in the specified
    # folder, if any.
    member symbolic_links : ::Array(AWS::CodeCommit::SymbolicLink), "symbolicLinks"

    # The list of submodules in the specified folder, if any.
    member sub_modules : ::Array(AWS::CodeCommit::SubModule), "subModules"

    define_shape_methods
  end

  class GetMergeCommitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository that contains the merge commit about which
    # you want to get information.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, a branch name or a full commit ID).
    member source_commit_specifier : ::String, "sourceCommitSpecifier", required: true

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, a branch name or a full commit ID).
    member destination_commit_specifier : ::String, "destinationCommitSpecifier", required: true

    # The level of conflict detail to use. If unspecified, the default
    # FILE_LEVEL is used, which returns a not-mergeable result if the same
    # file has differences in both branches. If LINE_LEVEL is specified, a
    # conflict is considered not mergeable if the same file in both branches
    # has differences on the same line.
    member conflict_detail_level : (AWS::CodeCommit::ConflictDetailLevelTypeEnum | ::String), "conflictDetailLevel", converter: AWS::CodeCommit::Converters::ConflictDetailLevelTypeEnum

    # Specifies which branch to use when resolving conflicts, or whether to
    # attempt automatically merging two versions of a file. The default is
    # NONE, which requires any conflicts to be resolved manually before the
    # merge operation is successful.
    member conflict_resolution_strategy : (AWS::CodeCommit::ConflictResolutionStrategyTypeEnum | ::String), "conflictResolutionStrategy", converter: AWS::CodeCommit::Converters::ConflictResolutionStrategyTypeEnum

    define_shape_methods
  end

  class GetMergeCommitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The commit ID of the source commit specifier that was used in the
    # merge evaluation.
    member source_commit_id : ::String, "sourceCommitId"

    # The commit ID of the destination commit specifier that was used in the
    # merge evaluation.
    member destination_commit_id : ::String, "destinationCommitId"

    # The commit ID of the merge base.
    member base_commit_id : ::String, "baseCommitId"

    # The commit ID for the merge commit created when the source branch was
    # merged into the destination branch. If the fast-forward merge strategy
    # was used, there is no merge commit.
    member merged_commit_id : ::String, "mergedCommitId"

    define_shape_methods
  end

  class GetMergeConflictsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository where the pull request was created.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, a branch name or a full commit ID).
    member destination_commit_specifier : ::String, "destinationCommitSpecifier", required: true

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, a branch name or a full commit ID).
    member source_commit_specifier : ::String, "sourceCommitSpecifier", required: true

    # **Required.**
    # The merge option or strategy you want to use to merge the code.
    member merge_option : (AWS::CodeCommit::MergeOptionTypeEnum | ::String), "mergeOption", converter: AWS::CodeCommit::Converters::MergeOptionTypeEnum, required: true

    # The level of conflict detail to use. If unspecified, the default
    # FILE_LEVEL is used, which returns a not-mergeable result if the same
    # file has differences in both branches. If LINE_LEVEL is specified, a
    # conflict is considered not mergeable if the same file in both branches
    # has differences on the same line.
    member conflict_detail_level : (AWS::CodeCommit::ConflictDetailLevelTypeEnum | ::String), "conflictDetailLevel", converter: AWS::CodeCommit::Converters::ConflictDetailLevelTypeEnum

    # The maximum number of files to include in the output.
    member max_conflict_files : ::Int32, "maxConflictFiles"

    # Specifies which branch to use when resolving conflicts, or whether to
    # attempt automatically merging two versions of a file. The default is
    # NONE, which requires any conflicts to be resolved manually before the
    # merge operation is successful.
    member conflict_resolution_strategy : (AWS::CodeCommit::ConflictResolutionStrategyTypeEnum | ::String), "conflictResolutionStrategy", converter: AWS::CodeCommit::Converters::ConflictResolutionStrategyTypeEnum

    # An enumeration token that, when provided in a request, returns the
    # next batch of the results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetMergeConflictsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A Boolean value that indicates whether the code is mergeable by the
    # specified merge option.
    member mergeable : ::Bool, "mergeable", default: false, required: true

    # **Required.**
    # The commit ID of the destination commit specifier that was used in the
    # merge evaluation.
    member destination_commit_id : ::String, "destinationCommitId", required: true

    # **Required.**
    # The commit ID of the source commit specifier that was used in the
    # merge evaluation.
    member source_commit_id : ::String, "sourceCommitId", required: true

    # **Required.**
    # A list of metadata for any conflicting files. If the specified merge
    # strategy is FAST_FORWARD_MERGE, this list is always empty.
    member conflict_metadata_list : ::Array(AWS::CodeCommit::ConflictMetadata), "conflictMetadataList", required: true

    # The commit ID of the merge base.
    member base_commit_id : ::String, "baseCommitId"

    # An enumeration token that can be used in a request to return the next
    # batch of the results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetMergeOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository that contains the commits about which you
    # want to get merge options.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, a branch name or a full commit ID).
    member source_commit_specifier : ::String, "sourceCommitSpecifier", required: true

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, a branch name or a full commit ID).
    member destination_commit_specifier : ::String, "destinationCommitSpecifier", required: true

    # The level of conflict detail to use. If unspecified, the default
    # FILE_LEVEL is used, which returns a not-mergeable result if the same
    # file has differences in both branches. If LINE_LEVEL is specified, a
    # conflict is considered not mergeable if the same file in both branches
    # has differences on the same line.
    member conflict_detail_level : (AWS::CodeCommit::ConflictDetailLevelTypeEnum | ::String), "conflictDetailLevel", converter: AWS::CodeCommit::Converters::ConflictDetailLevelTypeEnum

    # Specifies which branch to use when resolving conflicts, or whether to
    # attempt automatically merging two versions of a file. The default is
    # NONE, which requires any conflicts to be resolved manually before the
    # merge operation is successful.
    member conflict_resolution_strategy : (AWS::CodeCommit::ConflictResolutionStrategyTypeEnum | ::String), "conflictResolutionStrategy", converter: AWS::CodeCommit::Converters::ConflictResolutionStrategyTypeEnum

    define_shape_methods
  end

  class GetMergeOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The merge option or strategy used to merge the code.
    member merge_options : ::Array((AWS::CodeCommit::MergeOptionTypeEnum | ::String)), "mergeOptions", converter: ::JSON::ArrayConverter(AWS::CodeCommit::Converters::MergeOptionTypeEnum), required: true

    # **Required.**
    # The commit ID of the source commit specifier that was used in the
    # merge evaluation.
    member source_commit_id : ::String, "sourceCommitId", required: true

    # **Required.**
    # The commit ID of the destination commit specifier that was used in the
    # merge evaluation.
    member destination_commit_id : ::String, "destinationCommitId", required: true

    # **Required.**
    # The commit ID of the merge base.
    member base_commit_id : ::String, "baseCommitId", required: true

    define_shape_methods
  end

  class GetPullRequestApprovalStatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID for the pull request.
    member pull_request_id : ::String, "pullRequestId", required: true

    # **Required.**
    # The system-generated ID for the pull request revision.
    member revision_id : ::String, "revisionId", required: true

    define_shape_methods
  end

  class GetPullRequestApprovalStatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about users who have approved the pull request.
    member approvals : ::Array(AWS::CodeCommit::Approval), "approvals"

    define_shape_methods
  end

  class GetPullRequestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the pull request. To get this ID, use
    # ListPullRequests.
    member pull_request_id : ::String, "pullRequestId", required: true

    define_shape_methods
  end

  class GetPullRequestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the specified pull request.
    member pull_request : AWS::CodeCommit::PullRequest, "pullRequest", required: true

    define_shape_methods
  end

  class GetPullRequestOverrideStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the pull request for which you want to get information about
    # whether approval rules have been set aside (overridden).
    member pull_request_id : ::String, "pullRequestId", required: true

    # **Required.**
    # The system-generated ID of the revision for the pull request. To
    # retrieve the most recent revision ID, use GetPullRequest.
    member revision_id : ::String, "revisionId", required: true

    define_shape_methods
  end

  class GetPullRequestOverrideStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A Boolean value that indicates whether a pull request has had its
    # rules set aside (TRUE) or whether all approval rules still apply
    # (FALSE).
    member overridden : ::Bool, "overridden", default: false

    # The Amazon Resource Name (ARN) of the user or identity that overrode
    # the rules and their requirements for the pull request.
    member overrider : ::String, "overrider"

    define_shape_methods
  end

  # Represents the input of a get repository operation.
  class GetRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository to get information about.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  # Represents the output of a get repository operation.
  class GetRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the repository.
    member repository_metadata : AWS::CodeCommit::RepositoryMetadata, "repositoryMetadata"

    define_shape_methods
  end

  # Represents the input of a get repository triggers operation.
  class GetRepositoryTriggersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository for which the trigger is configured.
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  # Represents the output of a get repository triggers operation.
  class GetRepositoryTriggersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated unique ID for the trigger.
    member configuration_id : ::String, "configurationId"

    # The JSON block of configuration information for each trigger.
    member triggers : ::Array(AWS::CodeCommit::RepositoryTrigger), "triggers"

    define_shape_methods
  end

  struct IdempotencyParameterMismatchExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The client request token is not valid. Either the token is not in a
  # valid format, or the token has been used in a previous request and
  # cannot be reused.
  class IdempotencyParameterMismatchException < ServiceError
    json_error IdempotencyParameterMismatchExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidActorArnExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The Amazon Resource Name (ARN) is not valid. Make sure that you have
  # provided the full ARN for the user who initiated the change for the pull
  # request, and then try again.
  class InvalidActorArnException < ServiceError
    json_error InvalidActorArnExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidApprovalRuleContentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The content for the approval rule is not valid.
  class InvalidApprovalRuleContentException < ServiceError
    json_error InvalidApprovalRuleContentExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidApprovalRuleNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The name for the approval rule is not valid.
  class InvalidApprovalRuleNameException < ServiceError
    json_error InvalidApprovalRuleNameExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidApprovalRuleTemplateContentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The content of the approval rule template is not valid.
  class InvalidApprovalRuleTemplateContentException < ServiceError
    json_error InvalidApprovalRuleTemplateContentExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidApprovalRuleTemplateDescriptionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The description for the approval rule template is not valid because it
  # exceeds the maximum characters allowed for a description. For more
  # information about limits in CodeCommit, see
  # [Quotas](https://docs.aws.amazon.com/codecommit/latest/userguide/limits.html)
  # in the *CodeCommit User Guide*.
  class InvalidApprovalRuleTemplateDescriptionException < ServiceError
    json_error InvalidApprovalRuleTemplateDescriptionExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidApprovalRuleTemplateNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The name of the approval rule template is not valid. Template names must
  # be between 1 and 100 valid characters in length. For more information
  # about limits in CodeCommit, see
  # [Quotas](https://docs.aws.amazon.com/codecommit/latest/userguide/limits.html)
  # in the *CodeCommit User Guide*.
  class InvalidApprovalRuleTemplateNameException < ServiceError
    json_error InvalidApprovalRuleTemplateNameExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidApprovalStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The state for the approval is not valid. Valid values include APPROVE
  # and REVOKE.
  class InvalidApprovalStateException < ServiceError
    json_error InvalidApprovalStateExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidAuthorArnExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The Amazon Resource Name (ARN) is not valid. Make sure that you have
  # provided the full ARN for the author of the pull request, and then try
  # again.
  class InvalidAuthorArnException < ServiceError
    json_error InvalidAuthorArnExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidBlobIdExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified blob is not valid.
  class InvalidBlobIdException < ServiceError
    json_error InvalidBlobIdExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidBranchNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified reference name is not valid.
  class InvalidBranchNameException < ServiceError
    json_error InvalidBranchNameExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidClientRequestTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The client request token is not valid.
  class InvalidClientRequestTokenException < ServiceError
    json_error InvalidClientRequestTokenExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidCommentIdExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The comment ID is not in a valid format. Make sure that you have
  # provided the full comment ID.
  class InvalidCommentIdException < ServiceError
    json_error InvalidCommentIdExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidCommitExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified commit is not valid.
  class InvalidCommitException < ServiceError
    json_error InvalidCommitExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidCommitIdExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified commit ID is not valid.
  class InvalidCommitIdException < ServiceError
    json_error InvalidCommitIdExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidConflictDetailLevelExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified conflict detail level is not valid.
  class InvalidConflictDetailLevelException < ServiceError
    json_error InvalidConflictDetailLevelExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidConflictResolutionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified conflict resolution list is not valid.
  class InvalidConflictResolutionException < ServiceError
    json_error InvalidConflictResolutionExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidConflictResolutionStrategyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified conflict resolution strategy is not valid.
  class InvalidConflictResolutionStrategyException < ServiceError
    json_error InvalidConflictResolutionStrategyExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidContinuationTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified continuation token is not valid.
  class InvalidContinuationTokenException < ServiceError
    json_error InvalidContinuationTokenExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidDeletionParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified deletion parameter is not valid.
  class InvalidDeletionParameterException < ServiceError
    json_error InvalidDeletionParameterExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidDescriptionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The pull request description is not valid. Descriptions cannot be more
  # than 1,000 characters.
  class InvalidDescriptionException < ServiceError
    json_error InvalidDescriptionExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidDestinationCommitSpecifierExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The destination commit specifier is not valid. You must provide a valid
  # branch name, tag, or full commit ID.
  class InvalidDestinationCommitSpecifierException < ServiceError
    json_error InvalidDestinationCommitSpecifierExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidEmailExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified email address either contains one or more characters that
  # are not allowed, or it exceeds the maximum number of characters allowed
  # for an email address.
  class InvalidEmailException < ServiceError
    json_error InvalidEmailExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidFileLocationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The location of the file is not valid. Make sure that you include the
  # file name and extension.
  class InvalidFileLocationException < ServiceError
    json_error InvalidFileLocationExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidFileModeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified file mode permission is not valid. For a list of valid
  # file mode permissions, see PutFile.
  class InvalidFileModeException < ServiceError
    json_error InvalidFileModeExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidFilePositionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The position is not valid. Make sure that the line number exists in the
  # version of the file you want to comment on.
  class InvalidFilePositionException < ServiceError
    json_error InvalidFilePositionExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidMaxConflictFilesExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified value for the number of conflict files to return is not
  # valid.
  class InvalidMaxConflictFilesException < ServiceError
    json_error InvalidMaxConflictFilesExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidMaxMergeHunksExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified value for the number of merge hunks to return is not
  # valid.
  class InvalidMaxMergeHunksException < ServiceError
    json_error InvalidMaxMergeHunksExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidMaxResultsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified number of maximum results is not valid.
  class InvalidMaxResultsException < ServiceError
    json_error InvalidMaxResultsExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidMergeOptionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified merge option is not valid for this operation. Not all
  # merge strategies are supported for all operations.
  class InvalidMergeOptionException < ServiceError
    json_error InvalidMergeOptionExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidOrderExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified sort order is not valid.
  class InvalidOrderException < ServiceError
    json_error InvalidOrderExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidOverrideStatusExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The override status is not valid. Valid statuses are OVERRIDE and
  # REVOKE.
  class InvalidOverrideStatusException < ServiceError
    json_error InvalidOverrideStatusExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParentCommitIdExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The parent commit ID is not valid. The commit ID cannot be empty, and
  # must match the head commit ID for the branch of the repository where you
  # want to add or update a file.
  class InvalidParentCommitIdException < ServiceError
    json_error InvalidParentCommitIdExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidPathExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified path is not valid.
  class InvalidPathException < ServiceError
    json_error InvalidPathExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidPullRequestEventTypeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The pull request event type is not valid.
  class InvalidPullRequestEventTypeException < ServiceError
    json_error InvalidPullRequestEventTypeExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidPullRequestIdExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The pull request ID is not valid. Make sure that you have provided the
  # full ID and that the pull request is in the specified repository, and
  # then try again.
  class InvalidPullRequestIdException < ServiceError
    json_error InvalidPullRequestIdExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidPullRequestStatusExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The pull request status is not valid. The only valid values are `OPEN`
  # and `CLOSED`.
  class InvalidPullRequestStatusException < ServiceError
    json_error InvalidPullRequestStatusExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidPullRequestStatusUpdateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The pull request status update is not valid. The only valid update is
  # from `OPEN` to `CLOSED`.
  class InvalidPullRequestStatusUpdateException < ServiceError
    json_error InvalidPullRequestStatusUpdateExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidReactionUserArnExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The Amazon Resource Name (ARN) of the user or identity is not valid.
  class InvalidReactionUserArnException < ServiceError
    json_error InvalidReactionUserArnExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidReactionValueExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The value of the reaction is not valid. For more information, see the
  # [CodeCommit User
  # Guide](https://docs.aws.amazon.com/codecommit/latest/userguide/welcome.html).
  class InvalidReactionValueException < ServiceError
    json_error InvalidReactionValueExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidReferenceNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified reference name format is not valid. Reference names must
  # conform to the Git references format (for example, refs/heads/main). For
  # more information, see [Git Internals - Git
  # References](https://git-scm.com/book/en/v2/Git-Internals-Git-References)
  # or consult your Git documentation.
  class InvalidReferenceNameException < ServiceError
    json_error InvalidReferenceNameExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRelativeFileVersionEnumExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # Either the enum is not in a valid format, or the specified file version
  # enum is not valid in respect to the current file version.
  class InvalidRelativeFileVersionEnumException < ServiceError
    json_error InvalidRelativeFileVersionEnumExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidReplacementContentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # Automerge was specified for resolving the conflict, but the replacement
  # type is not valid or content is missing.
  class InvalidReplacementContentException < ServiceError
    json_error InvalidReplacementContentExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidReplacementTypeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # Automerge was specified for resolving the conflict, but the specified
  # replacement type is not valid.
  class InvalidReplacementTypeException < ServiceError
    json_error InvalidReplacementTypeExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRepositoryDescriptionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified repository description is not valid.
  class InvalidRepositoryDescriptionException < ServiceError
    json_error InvalidRepositoryDescriptionExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRepositoryNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A specified repository name is not valid.
  #
  # **Note:**
  #
  # This exception occurs only when a specified repository name is not
  # valid. Other exceptions occur when a required repository parameter is
  # missing, or when a specified repository does not exist.
  class InvalidRepositoryNameException < ServiceError
    json_error InvalidRepositoryNameExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRepositoryTriggerBranchNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # One or more branch names specified for the trigger is not valid.
  class InvalidRepositoryTriggerBranchNameException < ServiceError
    json_error InvalidRepositoryTriggerBranchNameExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRepositoryTriggerCustomDataExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The custom data provided for the trigger is not valid.
  class InvalidRepositoryTriggerCustomDataException < ServiceError
    json_error InvalidRepositoryTriggerCustomDataExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRepositoryTriggerDestinationArnExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The Amazon Resource Name (ARN) for the trigger is not valid for the
  # specified destination. The most common reason for this error is that the
  # ARN does not meet the requirements for the service type.
  class InvalidRepositoryTriggerDestinationArnException < ServiceError
    json_error InvalidRepositoryTriggerDestinationArnExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRepositoryTriggerEventsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # One or more events specified for the trigger is not valid. Check to make
  # sure that all events specified match the requirements for allowed
  # events.
  class InvalidRepositoryTriggerEventsException < ServiceError
    json_error InvalidRepositoryTriggerEventsExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRepositoryTriggerNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The name of the trigger is not valid.
  class InvalidRepositoryTriggerNameException < ServiceError
    json_error InvalidRepositoryTriggerNameExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRepositoryTriggerRegionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The Amazon Web Services Region for the trigger target does not match the
  # Amazon Web Services Region for the repository. Triggers must be created
  # in the same Amazon Web Services Region as the target for the trigger.
  class InvalidRepositoryTriggerRegionException < ServiceError
    json_error InvalidRepositoryTriggerRegionExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidResourceArnExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The value for the resource ARN is not valid. For more information about
  # resources in CodeCommit, see [CodeCommit Resources and
  # Operations](https://docs.aws.amazon.com/codecommit/latest/userguide/auth-and-access-control-iam-access-control-identity-based.html#arn-formats)
  # in the CodeCommit User Guide.
  class InvalidResourceArnException < ServiceError
    json_error InvalidResourceArnExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRevisionIdExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The revision ID is not valid. Use GetPullRequest to determine the value.
  class InvalidRevisionIdException < ServiceError
    json_error InvalidRevisionIdExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRuleContentSha256ExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The SHA-256 hash signature for the rule content is not valid.
  class InvalidRuleContentSha256Exception < ServiceError
    json_error InvalidRuleContentSha256ExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidSortByExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified sort by value is not valid.
  class InvalidSortByException < ServiceError
    json_error InvalidSortByExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidSourceCommitSpecifierExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The source commit specifier is not valid. You must provide a valid
  # branch name, tag, or full commit ID.
  class InvalidSourceCommitSpecifierException < ServiceError
    json_error InvalidSourceCommitSpecifierExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidSystemTagUsageExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified tag is not valid. Key names cannot be prefixed with aws:.
  class InvalidSystemTagUsageException < ServiceError
    json_error InvalidSystemTagUsageExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidTagKeysListExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The list of tags is not valid.
  class InvalidTagKeysListException < ServiceError
    json_error InvalidTagKeysListExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidTagsMapExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The map of tags is not valid.
  class InvalidTagsMapException < ServiceError
    json_error InvalidTagsMapExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidTargetBranchExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified target branch is not valid.
  class InvalidTargetBranchException < ServiceError
    json_error InvalidTargetBranchExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidTargetExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The target for the pull request is not valid. A target must contain the
  # full values for the repository name, source branch, and destination
  # branch for the pull request.
  class InvalidTargetException < ServiceError
    json_error InvalidTargetExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidTargetsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The targets for the pull request is not valid or not in a valid format.
  # Targets are a list of target objects. Each target object must contain
  # the full values for the repository name, source branch, and destination
  # branch for a pull request.
  class InvalidTargetsException < ServiceError
    json_error InvalidTargetsExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidTitleExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The title of the pull request is not valid. Pull request titles cannot
  # exceed 100 characters in length.
  class InvalidTitleException < ServiceError
    json_error InvalidTitleExceptionPayload, message: message, message_key: "message"
  end

  # Information about whether a file is binary or textual in a merge or pull
  # request operation.
  class IsBinaryFile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The binary or non-binary status of file in the source of a merge or
    # pull request.
    member source : ::Bool, "source"

    # The binary or non-binary status of a file in the destination of a
    # merge or pull request.
    member destination : ::Bool, "destination"

    # The binary or non-binary status of a file in the base of a merge or
    # pull request.
    member base : ::Bool, "base"

    define_shape_methods
  end

  class ListApprovalRuleTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An enumeration token that, when provided in a request, returns the
    # next batch of the results.
    member next_token : ::String, "nextToken"

    # A non-zero, non-negative integer used to limit the number of returned
    # results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListApprovalRuleTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of all the approval rule templates found in the Amazon Web
    # Services Region for your Amazon Web Services account.
    member approval_rule_template_names : ::Array(::String), "approvalRuleTemplateNames"

    # An enumeration token that allows the operation to batch the next
    # results of the operation.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssociatedApprovalRuleTemplatesForRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository for which you want to list all associated
    # approval rule templates.
    member repository_name : ::String, "repositoryName", required: true

    # An enumeration token that, when provided in a request, returns the
    # next batch of the results.
    member next_token : ::String, "nextToken"

    # A non-zero, non-negative integer used to limit the number of returned
    # results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAssociatedApprovalRuleTemplatesForRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of all approval rule templates associated with the
    # repository.
    member approval_rule_template_names : ::Array(::String), "approvalRuleTemplateNames"

    # An enumeration token that allows the operation to batch the next
    # results of the operation.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the input of a list branches operation.
  class ListBranchesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository that contains the branches.
    member repository_name : ::String, "repositoryName", required: true

    # An enumeration token that allows the operation to batch the results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the output of a list branches operation.
  class ListBranchesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of branch names.
    member branches : ::Array(::String), "branches"

    # An enumeration token that returns the batch of the results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFileCommitHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository that contains the file.
    member repository_name : ::String, "repositoryName", required: true

    # The fully quaified reference that identifies the commit that contains
    # the file. For example, you can specify a full commit ID, a tag, a
    # branch name, or a reference such as `refs/heads/main`. If none is
    # provided, the head commit is used.
    member commit_specifier : ::String, "commitSpecifier"

    # **Required.**
    # The full path of the file whose history you want to retrieve,
    # including the name of the file.
    member file_path : ::String, "filePath", required: true

    # A non-zero, non-negative integer used to limit the number of returned
    # results.
    member max_results : ::Int32, "maxResults"

    # An enumeration token that allows the operation to batch the results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFileCommitHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of FileVersion objects that form a directed acyclic graph
    # (DAG) of the changes to the file made by the commits that changed the
    # file.
    member revision_dag : ::Array(AWS::CodeCommit::FileVersion), "revisionDag", required: true

    # An enumeration token that can be used to return the next batch of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPullRequestsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository for which you want to list pull requests.
    member repository_name : ::String, "repositoryName", required: true

    # Optional. The Amazon Resource Name (ARN) of the user who created the
    # pull request. If used, this filters the results to pull requests
    # created by that user.
    member author_arn : ::String, "authorArn"

    # Optional. The status of the pull request. If used, this refines the
    # results to the pull requests that match the specified status.
    member pull_request_status : (AWS::CodeCommit::PullRequestStatusEnum | ::String), "pullRequestStatus", converter: AWS::CodeCommit::Converters::PullRequestStatusEnum

    # An enumeration token that, when provided in a request, returns the
    # next batch of the results.
    member next_token : ::String, "nextToken"

    # A non-zero, non-negative integer used to limit the number of returned
    # results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListPullRequestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated IDs of the pull requests.
    member pull_request_ids : ::Array(::String), "pullRequestIds", required: true

    # An enumeration token that allows the operation to batch the next
    # results of the operation.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRepositoriesForApprovalRuleTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the approval rule template for which you want to list
    # repositories that are associated with that template.
    member approval_rule_template_name : ::String, "approvalRuleTemplateName", required: true

    # An enumeration token that, when provided in a request, returns the
    # next batch of the results.
    member next_token : ::String, "nextToken"

    # A non-zero, non-negative integer used to limit the number of returned
    # results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListRepositoriesForApprovalRuleTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of repository names that are associated with the specified
    # approval rule template.
    member repository_names : ::Array(::String), "repositoryNames"

    # An enumeration token that allows the operation to batch the next
    # results of the operation.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the input of a list repositories operation.
  class ListRepositoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An enumeration token that allows the operation to batch the results of
    # the operation. Batch sizes are 1,000 for list repository operations.
    # When the client sends the token back to CodeCommit, another page of
    # 1,000 records is retrieved.
    member next_token : ::String, "nextToken"

    # The criteria used to sort the results of a list repositories
    # operation.
    member sort_by : (AWS::CodeCommit::SortByEnum | ::String), "sortBy", converter: AWS::CodeCommit::Converters::SortByEnum

    # The order in which to sort the results of a list repositories
    # operation.
    member order : (AWS::CodeCommit::OrderEnum | ::String), "order", converter: AWS::CodeCommit::Converters::OrderEnum

    define_shape_methods
  end

  # Represents the output of a list repositories operation.
  class ListRepositoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the repositories called by the list repositories operation.
    member repositories : ::Array(AWS::CodeCommit::RepositoryNameIdPair), "repositories"

    # An enumeration token that allows the operation to batch the results of
    # the operation. Batch sizes are 1,000 for list repository operations.
    # When the client sends the token back to CodeCommit, another page of
    # 1,000 records is retrieved.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which you want to
    # get information about tags, if any.
    member resource_arn : ::String, "resourceArn", required: true

    # An enumeration token that, when provided in a request, returns the
    # next batch of the results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tag key and value pairs associated with the specified
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    # An enumeration token that allows the operation to batch the next
    # results of the operation.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Returns information about the location of a change or comment in the
  # comparison between two commits or a pull request.
  class Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the file being compared, including its extension and
    # subdirectory, if any.
    member file_path : ::String, "filePath"

    # The position of a change in a compared file, in line number format.
    member file_position : ::Int64, "filePosition"

    # In a comparison of commits or a pull request, whether the change is in
    # the before or after of that comparison.
    member relative_file_version : (AWS::CodeCommit::RelativeFileVersionEnum | ::String), "relativeFileVersion", converter: AWS::CodeCommit::Converters::RelativeFileVersionEnum

    define_shape_methods
  end

  struct ManualMergeRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The pull request cannot be merged automatically into the destination
  # branch. You must manually merge the branches and resolve any conflicts.
  class ManualMergeRequiredException < ServiceError
    json_error ManualMergeRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct MaximumBranchesExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The number of branches for the trigger was exceeded.
  class MaximumBranchesExceededException < ServiceError
    json_error MaximumBranchesExceededExceptionPayload, message: message, message_key: "message"
  end

  struct MaximumConflictResolutionEntriesExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The number of allowed conflict resolution entries was exceeded.
  class MaximumConflictResolutionEntriesExceededException < ServiceError
    json_error MaximumConflictResolutionEntriesExceededExceptionPayload, message: message, message_key: "message"
  end

  struct MaximumFileContentToLoadExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The number of files to load exceeds the allowed limit.
  class MaximumFileContentToLoadExceededException < ServiceError
    json_error MaximumFileContentToLoadExceededExceptionPayload, message: message, message_key: "message"
  end

  struct MaximumFileEntriesExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The number of specified files to change as part of this commit exceeds
  # the maximum number of files that can be changed in a single commit.
  # Consider using a Git client for these changes.
  class MaximumFileEntriesExceededException < ServiceError
    json_error MaximumFileEntriesExceededExceptionPayload, message: message, message_key: "message"
  end

  struct MaximumItemsToCompareExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The number of items to compare between the source or destination
  # branches and the merge base has exceeded the maximum allowed.
  class MaximumItemsToCompareExceededException < ServiceError
    json_error MaximumItemsToCompareExceededExceptionPayload, message: message, message_key: "message"
  end

  struct MaximumNumberOfApprovalsExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The number of approvals required for the approval rule exceeds the
  # maximum number allowed.
  class MaximumNumberOfApprovalsExceededException < ServiceError
    json_error MaximumNumberOfApprovalsExceededExceptionPayload, message: message, message_key: "message"
  end

  struct MaximumOpenPullRequestsExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # You cannot create the pull request because the repository has too many
  # open pull requests. The maximum number of open pull requests for a
  # repository is 1,000. Close one or more open pull requests, and then try
  # again.
  class MaximumOpenPullRequestsExceededException < ServiceError
    json_error MaximumOpenPullRequestsExceededExceptionPayload, message: message, message_key: "message"
  end

  struct MaximumRepositoryNamesExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of allowed repository names was exceeded. Currently,
  # this number is 100.
  class MaximumRepositoryNamesExceededException < ServiceError
    json_error MaximumRepositoryNamesExceededExceptionPayload, message: message, message_key: "message"
  end

  struct MaximumRepositoryTriggersExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The number of triggers allowed for the repository was exceeded.
  class MaximumRepositoryTriggersExceededException < ServiceError
    json_error MaximumRepositoryTriggersExceededExceptionPayload, message: message, message_key: "message"
  end

  struct MaximumRuleTemplatesAssociatedWithRepositoryExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of approval rule templates for a repository has been
  # exceeded. You cannot associate more than 25 approval rule templates with
  # a repository.
  class MaximumRuleTemplatesAssociatedWithRepositoryException < ServiceError
    json_error MaximumRuleTemplatesAssociatedWithRepositoryExceptionPayload, message: message, message_key: "message"
  end

  class MergeBranchesByFastForwardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository where you want to merge two branches.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, a branch name or a full commit ID).
    member source_commit_specifier : ::String, "sourceCommitSpecifier", required: true

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, a branch name or a full commit ID).
    member destination_commit_specifier : ::String, "destinationCommitSpecifier", required: true

    # The branch where the merge is applied.
    member target_branch : ::String, "targetBranch"

    define_shape_methods
  end

  class MergeBranchesByFastForwardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The commit ID of the merge in the destination or target branch.
    member commit_id : ::String, "commitId"

    # The tree ID of the merge in the destination or target branch.
    member tree_id : ::String, "treeId"

    define_shape_methods
  end

  class MergeBranchesBySquashRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository where you want to merge two branches.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, a branch name or a full commit ID).
    member source_commit_specifier : ::String, "sourceCommitSpecifier", required: true

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, a branch name or a full commit ID).
    member destination_commit_specifier : ::String, "destinationCommitSpecifier", required: true

    # The branch where the merge is applied.
    member target_branch : ::String, "targetBranch"

    # The level of conflict detail to use. If unspecified, the default
    # FILE_LEVEL is used, which returns a not-mergeable result if the same
    # file has differences in both branches. If LINE_LEVEL is specified, a
    # conflict is considered not mergeable if the same file in both branches
    # has differences on the same line.
    member conflict_detail_level : (AWS::CodeCommit::ConflictDetailLevelTypeEnum | ::String), "conflictDetailLevel", converter: AWS::CodeCommit::Converters::ConflictDetailLevelTypeEnum

    # Specifies which branch to use when resolving conflicts, or whether to
    # attempt automatically merging two versions of a file. The default is
    # NONE, which requires any conflicts to be resolved manually before the
    # merge operation is successful.
    member conflict_resolution_strategy : (AWS::CodeCommit::ConflictResolutionStrategyTypeEnum | ::String), "conflictResolutionStrategy", converter: AWS::CodeCommit::Converters::ConflictResolutionStrategyTypeEnum

    # The name of the author who created the commit. This information is
    # used as both the author and committer for the commit.
    member author_name : ::String, "authorName"

    # The email address of the person merging the branches. This information
    # is used in the commit information for the merge.
    member email : ::String, "email"

    # The commit message for the merge.
    member commit_message : ::String, "commitMessage"

    # If the commit contains deletions, whether to keep a folder or folder
    # structure if the changes leave the folders empty. If this is specified
    # as true, a .gitkeep file is created for empty folders. The default is
    # false.
    member keep_empty_folders : ::Bool, "keepEmptyFolders"

    # If AUTOMERGE is the conflict resolution strategy, a list of inputs to
    # use when resolving conflicts during a merge.
    member conflict_resolution : AWS::CodeCommit::ConflictResolution, "conflictResolution"

    define_shape_methods
  end

  class MergeBranchesBySquashResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The commit ID of the merge in the destination or target branch.
    member commit_id : ::String, "commitId"

    # The tree ID of the merge in the destination or target branch.
    member tree_id : ::String, "treeId"

    define_shape_methods
  end

  class MergeBranchesByThreeWayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository where you want to merge two branches.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, a branch name or a full commit ID).
    member source_commit_specifier : ::String, "sourceCommitSpecifier", required: true

    # **Required.**
    # The branch, tag, HEAD, or other fully qualified reference used to
    # identify a commit (for example, a branch name or a full commit ID).
    member destination_commit_specifier : ::String, "destinationCommitSpecifier", required: true

    # The branch where the merge is applied.
    member target_branch : ::String, "targetBranch"

    # The level of conflict detail to use. If unspecified, the default
    # FILE_LEVEL is used, which returns a not-mergeable result if the same
    # file has differences in both branches. If LINE_LEVEL is specified, a
    # conflict is considered not mergeable if the same file in both branches
    # has differences on the same line.
    member conflict_detail_level : (AWS::CodeCommit::ConflictDetailLevelTypeEnum | ::String), "conflictDetailLevel", converter: AWS::CodeCommit::Converters::ConflictDetailLevelTypeEnum

    # Specifies which branch to use when resolving conflicts, or whether to
    # attempt automatically merging two versions of a file. The default is
    # NONE, which requires any conflicts to be resolved manually before the
    # merge operation is successful.
    member conflict_resolution_strategy : (AWS::CodeCommit::ConflictResolutionStrategyTypeEnum | ::String), "conflictResolutionStrategy", converter: AWS::CodeCommit::Converters::ConflictResolutionStrategyTypeEnum

    # The name of the author who created the commit. This information is
    # used as both the author and committer for the commit.
    member author_name : ::String, "authorName"

    # The email address of the person merging the branches. This information
    # is used in the commit information for the merge.
    member email : ::String, "email"

    # The commit message to include in the commit information for the merge.
    member commit_message : ::String, "commitMessage"

    # If the commit contains deletions, whether to keep a folder or folder
    # structure if the changes leave the folders empty. If true, a .gitkeep
    # file is created for empty folders. The default is false.
    member keep_empty_folders : ::Bool, "keepEmptyFolders"

    # If AUTOMERGE is the conflict resolution strategy, a list of inputs to
    # use when resolving conflicts during a merge.
    member conflict_resolution : AWS::CodeCommit::ConflictResolution, "conflictResolution"

    define_shape_methods
  end

  class MergeBranchesByThreeWayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The commit ID of the merge in the destination or target branch.
    member commit_id : ::String, "commitId"

    # The tree ID of the merge in the destination or target branch.
    member tree_id : ::String, "treeId"

    define_shape_methods
  end

  # Information about merge hunks in a merge or pull request operation.
  class MergeHunk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A Boolean value indicating whether a combination of hunks contains a
    # conflict. Conflicts occur when the same file or the same lines in a
    # file were modified in both the source and destination of a merge or
    # pull request. Valid values include true, false, and null. True when
    # the hunk represents a conflict and one or more files contains a line
    # conflict. File mode conflicts in a merge do not set this to true.
    member is_conflict : ::Bool, "isConflict", default: false

    # Information about the merge hunk in the source of a merge or pull
    # request.
    member source : AWS::CodeCommit::MergeHunkDetail, "source"

    # Information about the merge hunk in the destination of a merge or pull
    # request.
    member destination : AWS::CodeCommit::MergeHunkDetail, "destination"

    # Information about the merge hunk in the base of a merge or pull
    # request.
    member base : AWS::CodeCommit::MergeHunkDetail, "base"

    define_shape_methods
  end

  # Information about the details of a merge hunk that contains a conflict
  # in a merge or pull request operation.
  class MergeHunkDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start position of the hunk in the merge result.
    member start_line : ::Int32, "startLine"

    # The end position of the hunk in the merge result.
    member end_line : ::Int32, "endLine"

    # The base-64 encoded content of the hunk merged region that might
    # contain a conflict.
    member hunk_content : ::String, "hunkContent"

    define_shape_methods
  end

  # Returns information about a merge or potential merge between a source
  # reference and a destination reference in a pull request.
  class MergeMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A Boolean value indicating whether the merge has been made.
    member is_merged : ::Bool, "isMerged", default: false

    # The Amazon Resource Name (ARN) of the user who merged the branches.
    member merged_by : ::String, "mergedBy"

    # The commit ID for the merge commit, if any.
    member merge_commit_id : ::String, "mergeCommitId"

    # The merge strategy used in the merge.
    member merge_option : (AWS::CodeCommit::MergeOptionTypeEnum | ::String), "mergeOption", converter: AWS::CodeCommit::Converters::MergeOptionTypeEnum

    define_shape_methods
  end

  # Information about the file operation conflicts in a merge operation.
  class MergeOperations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The operation (add, modify, or delete) on a file in the source of a
    # merge or pull request.
    member source : (AWS::CodeCommit::ChangeTypeEnum | ::String), "source", converter: AWS::CodeCommit::Converters::ChangeTypeEnum

    # The operation on a file in the destination of a merge or pull request.
    member destination : (AWS::CodeCommit::ChangeTypeEnum | ::String), "destination", converter: AWS::CodeCommit::Converters::ChangeTypeEnum

    define_shape_methods
  end

  struct MergeOptionRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A merge option or stategy is required, and none was provided.
  class MergeOptionRequiredException < ServiceError
    json_error MergeOptionRequiredExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCommit::MergeOptionTypeEnum, MergeOptionTypeEnum,
    {FastForwardMerge, "FAST_FORWARD_MERGE", ""},
    {SquashMerge, "SQUASH_MERGE", ""},
    {ThreeWayMerge, "THREE_WAY_MERGE", ""},
  )

  class MergePullRequestByFastForwardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the pull request. To get this ID, use
    # ListPullRequests.
    member pull_request_id : ::String, "pullRequestId", required: true

    # **Required.**
    # The name of the repository where the pull request was created.
    member repository_name : ::String, "repositoryName", required: true

    # The full commit ID of the original or updated commit in the pull
    # request source branch. Pass this value if you want an exception thrown
    # if the current commit ID of the tip of the source branch does not
    # match this commit ID.
    member source_commit_id : ::String, "sourceCommitId"

    define_shape_methods
  end

  class MergePullRequestByFastForwardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the specified pull request, including the merge.
    member pull_request : AWS::CodeCommit::PullRequest, "pullRequest"

    define_shape_methods
  end

  class MergePullRequestBySquashRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the pull request. To get this ID, use
    # ListPullRequests.
    member pull_request_id : ::String, "pullRequestId", required: true

    # **Required.**
    # The name of the repository where the pull request was created.
    member repository_name : ::String, "repositoryName", required: true

    # The full commit ID of the original or updated commit in the pull
    # request source branch. Pass this value if you want an exception thrown
    # if the current commit ID of the tip of the source branch does not
    # match this commit ID.
    member source_commit_id : ::String, "sourceCommitId"

    # The level of conflict detail to use. If unspecified, the default
    # FILE_LEVEL is used, which returns a not-mergeable result if the same
    # file has differences in both branches. If LINE_LEVEL is specified, a
    # conflict is considered not mergeable if the same file in both branches
    # has differences on the same line.
    member conflict_detail_level : (AWS::CodeCommit::ConflictDetailLevelTypeEnum | ::String), "conflictDetailLevel", converter: AWS::CodeCommit::Converters::ConflictDetailLevelTypeEnum

    # Specifies which branch to use when resolving conflicts, or whether to
    # attempt automatically merging two versions of a file. The default is
    # NONE, which requires any conflicts to be resolved manually before the
    # merge operation is successful.
    member conflict_resolution_strategy : (AWS::CodeCommit::ConflictResolutionStrategyTypeEnum | ::String), "conflictResolutionStrategy", converter: AWS::CodeCommit::Converters::ConflictResolutionStrategyTypeEnum

    # The commit message to include in the commit information for the merge.
    member commit_message : ::String, "commitMessage"

    # The name of the author who created the commit. This information is
    # used as both the author and committer for the commit.
    member author_name : ::String, "authorName"

    # The email address of the person merging the branches. This information
    # is used in the commit information for the merge.
    member email : ::String, "email"

    # If the commit contains deletions, whether to keep a folder or folder
    # structure if the changes leave the folders empty. If true, a .gitkeep
    # file is created for empty folders. The default is false.
    member keep_empty_folders : ::Bool, "keepEmptyFolders"

    # If AUTOMERGE is the conflict resolution strategy, a list of inputs to
    # use when resolving conflicts during a merge.
    member conflict_resolution : AWS::CodeCommit::ConflictResolution, "conflictResolution"

    define_shape_methods
  end

  class MergePullRequestBySquashResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member pull_request : AWS::CodeCommit::PullRequest, "pullRequest"

    define_shape_methods
  end

  class MergePullRequestByThreeWayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the pull request. To get this ID, use
    # ListPullRequests.
    member pull_request_id : ::String, "pullRequestId", required: true

    # **Required.**
    # The name of the repository where the pull request was created.
    member repository_name : ::String, "repositoryName", required: true

    # The full commit ID of the original or updated commit in the pull
    # request source branch. Pass this value if you want an exception thrown
    # if the current commit ID of the tip of the source branch does not
    # match this commit ID.
    member source_commit_id : ::String, "sourceCommitId"

    # The level of conflict detail to use. If unspecified, the default
    # FILE_LEVEL is used, which returns a not-mergeable result if the same
    # file has differences in both branches. If LINE_LEVEL is specified, a
    # conflict is considered not mergeable if the same file in both branches
    # has differences on the same line.
    member conflict_detail_level : (AWS::CodeCommit::ConflictDetailLevelTypeEnum | ::String), "conflictDetailLevel", converter: AWS::CodeCommit::Converters::ConflictDetailLevelTypeEnum

    # Specifies which branch to use when resolving conflicts, or whether to
    # attempt automatically merging two versions of a file. The default is
    # NONE, which requires any conflicts to be resolved manually before the
    # merge operation is successful.
    member conflict_resolution_strategy : (AWS::CodeCommit::ConflictResolutionStrategyTypeEnum | ::String), "conflictResolutionStrategy", converter: AWS::CodeCommit::Converters::ConflictResolutionStrategyTypeEnum

    # The commit message to include in the commit information for the merge.
    member commit_message : ::String, "commitMessage"

    # The name of the author who created the commit. This information is
    # used as both the author and committer for the commit.
    member author_name : ::String, "authorName"

    # The email address of the person merging the branches. This information
    # is used in the commit information for the merge.
    member email : ::String, "email"

    # If the commit contains deletions, whether to keep a folder or folder
    # structure if the changes leave the folders empty. If true, a .gitkeep
    # file is created for empty folders. The default is false.
    member keep_empty_folders : ::Bool, "keepEmptyFolders"

    # If AUTOMERGE is the conflict resolution strategy, a list of inputs to
    # use when resolving conflicts during a merge.
    member conflict_resolution : AWS::CodeCommit::ConflictResolution, "conflictResolution"

    define_shape_methods
  end

  class MergePullRequestByThreeWayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member pull_request : AWS::CodeCommit::PullRequest, "pullRequest"

    define_shape_methods
  end

  struct MultipleConflictResolutionEntriesExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # More than one conflict resolution entries exists for the conflict. A
  # conflict can have only one conflict resolution entry.
  class MultipleConflictResolutionEntriesException < ServiceError
    json_error MultipleConflictResolutionEntriesExceptionPayload, message: message, message_key: "message"
  end

  struct MultipleRepositoriesInPullRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # You cannot include more than one repository in a pull request. Make sure
  # you have specified only one repository name in your request, and then
  # try again.
  class MultipleRepositoriesInPullRequestException < ServiceError
    json_error MultipleRepositoriesInPullRequestExceptionPayload, message: message, message_key: "message"
  end

  struct NameLengthExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The user name is not valid because it has exceeded the character limit
  # for author names.
  class NameLengthExceededException < ServiceError
    json_error NameLengthExceededExceptionPayload, message: message, message_key: "message"
  end

  struct NoChangeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The commit cannot be created because no changes will be made to the
  # repository as a result of this commit. A commit must contain at least
  # one change.
  class NoChangeException < ServiceError
    json_error NoChangeExceptionPayload, message: message, message_key: "message"
  end

  struct NumberOfRuleTemplatesExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of approval rule templates has been exceeded for this
  # Amazon Web Services Region.
  class NumberOfRuleTemplatesExceededException < ServiceError
    json_error NumberOfRuleTemplatesExceededExceptionPayload, message: message, message_key: "message"
  end

  struct NumberOfRulesExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The approval rule cannot be added. The pull request has the maximum
  # number of approval rules associated with it.
  class NumberOfRulesExceededException < ServiceError
    json_error NumberOfRulesExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCommit::ObjectTypeEnum, ObjectTypeEnum,
    {File, "FILE", ""},
    {Directory, "DIRECTORY", ""},
    {GitLink, "GIT_LINK", ""},
    {SymbolicLink, "SYMBOLIC_LINK", ""},
  )

  # Information about the type of an object in a merge operation.
  class ObjectTypes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the object in the source branch.
    member source : (AWS::CodeCommit::ObjectTypeEnum | ::String), "source", converter: AWS::CodeCommit::Converters::ObjectTypeEnum

    # The type of the object in the destination branch.
    member destination : (AWS::CodeCommit::ObjectTypeEnum | ::String), "destination", converter: AWS::CodeCommit::Converters::ObjectTypeEnum

    # The type of the object in the base commit of the merge.
    member base : (AWS::CodeCommit::ObjectTypeEnum | ::String), "base", converter: AWS::CodeCommit::Converters::ObjectTypeEnum

    define_shape_methods
  end

  struct OperationNotAllowedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested action is not allowed.
  class OperationNotAllowedException < ServiceError
    json_error OperationNotAllowedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCommit::OrderEnum, OrderEnum,
    {Ascending, "ascending", ""},
    {Descending, "descending", ""},
  )

  # Returns information about the template that created the approval rule
  # for a pull request.
  class OriginApprovalRuleTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the template that created the approval rule.
    member approval_rule_template_id : ::String, "approvalRuleTemplateId"

    # The name of the template that created the approval rule.
    member approval_rule_template_name : ::String, "approvalRuleTemplateName"

    define_shape_methods
  end

  struct OverrideAlreadySetExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The pull request has already had its approval rules set to override.
  class OverrideAlreadySetException < ServiceError
    json_error OverrideAlreadySetExceptionPayload, message: message, message_key: "message"
  end

  class OverridePullRequestApprovalRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the pull request for which you want to
    # override all approval rule requirements. To get this information, use
    # GetPullRequest.
    member pull_request_id : ::String, "pullRequestId", required: true

    # **Required.**
    # The system-generated ID of the most recent revision of the pull
    # request. You cannot override approval rules for anything but the most
    # recent revision of a pull request. To get the revision ID, use
    # GetPullRequest.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # Whether you want to set aside approval rule requirements for the pull
    # request (OVERRIDE) or revoke a previous override and apply approval
    # rule requirements (REVOKE). REVOKE status is not stored.
    member override_status : (AWS::CodeCommit::OverrideStatus | ::String), "overrideStatus", converter: AWS::CodeCommit::Converters::OverrideStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCommit::OverrideStatus, OverrideStatus,
    {Override, "OVERRIDE", ""},
    {Revoke, "REVOKE", ""},
  )

  struct OverrideStatusRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # An override status is required, but no value was provided. Valid values
  # include OVERRIDE and REVOKE.
  class OverrideStatusRequiredException < ServiceError
    json_error OverrideStatusRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct ParentCommitDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The parent commit ID is not valid because it does not exist. The
  # specified parent commit ID does not exist in the specified branch of the
  # repository.
  class ParentCommitDoesNotExistException < ServiceError
    json_error ParentCommitDoesNotExistExceptionPayload, message: message, message_key: "message"
  end

  struct ParentCommitIdOutdatedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The file could not be added because the provided parent commit ID is not
  # the current tip of the specified branch. To view the full commit ID of
  # the current head of the branch, use GetBranch.
  class ParentCommitIdOutdatedException < ServiceError
    json_error ParentCommitIdOutdatedExceptionPayload, message: message, message_key: "message"
  end

  struct ParentCommitIdRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A parent commit ID is required. To view the full commit ID of a branch
  # in a repository, use GetBranch or a Git command (for example, git pull
  # or git log).
  class ParentCommitIdRequiredException < ServiceError
    json_error ParentCommitIdRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct PathDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified path does not exist.
  class PathDoesNotExistException < ServiceError
    json_error PathDoesNotExistExceptionPayload, message: message, message_key: "message"
  end

  struct PathRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The folderPath for a location cannot be null.
  class PathRequiredException < ServiceError
    json_error PathRequiredExceptionPayload, message: message, message_key: "message"
  end

  class PostCommentForComparedCommitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository where you want to post a comment on the
    # comparison between commits.
    member repository_name : ::String, "repositoryName", required: true

    # To establish the directionality of the comparison, the full commit ID
    # of the before commit. Required for commenting on any commit unless
    # that commit is the initial commit.
    member before_commit_id : ::String, "beforeCommitId"

    # **Required.**
    # To establish the directionality of the comparison, the full commit ID
    # of the after commit.
    member after_commit_id : ::String, "afterCommitId", required: true

    # The location of the comparison where you want to comment.
    member location : AWS::CodeCommit::Location, "location"

    # **Required.**
    # The content of the comment you want to make.
    member content : ::String, "content", required: true

    # A unique, client-generated idempotency token that, when provided in a
    # request, ensures the request cannot be repeated with a changed
    # parameter. If a request is received with the same parameters and a
    # token is included, the request returns information about the initial
    # request that used that token.
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class PostCommentForComparedCommitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the repository where you posted a comment on the
    # comparison between commits.
    member repository_name : ::String, "repositoryName"

    # In the directionality you established, the full commit ID of the
    # before commit.
    member before_commit_id : ::String, "beforeCommitId"

    # In the directionality you established, the full commit ID of the after
    # commit.
    member after_commit_id : ::String, "afterCommitId"

    # In the directionality you established, the blob ID of the before blob.
    member before_blob_id : ::String, "beforeBlobId"

    # In the directionality you established, the blob ID of the after blob.
    member after_blob_id : ::String, "afterBlobId"

    # The location of the comment in the comparison between the two commits.
    member location : AWS::CodeCommit::Location, "location"

    # The content of the comment you posted.
    member comment : AWS::CodeCommit::Comment, "comment"

    define_shape_methods
  end

  class PostCommentForPullRequestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the pull request. To get this ID, use
    # ListPullRequests.
    member pull_request_id : ::String, "pullRequestId", required: true

    # **Required.**
    # The name of the repository where you want to post a comment on a pull
    # request.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The full commit ID of the commit in the destination branch that was
    # the tip of the branch at the time the pull request was created.
    member before_commit_id : ::String, "beforeCommitId", required: true

    # **Required.**
    # The full commit ID of the commit in the source branch that is the
    # current tip of the branch for the pull request when you post the
    # comment.
    member after_commit_id : ::String, "afterCommitId", required: true

    # The location of the change where you want to post your comment. If no
    # location is provided, the comment is posted as a general comment on
    # the pull request difference between the before commit ID and the after
    # commit ID.
    member location : AWS::CodeCommit::Location, "location"

    # **Required.**
    # The content of your comment on the change.
    member content : ::String, "content", required: true

    # A unique, client-generated idempotency token that, when provided in a
    # request, ensures the request cannot be repeated with a changed
    # parameter. If a request is received with the same parameters and a
    # token is included, the request returns information about the initial
    # request that used that token.
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class PostCommentForPullRequestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the repository where you posted a comment on a pull
    # request.
    member repository_name : ::String, "repositoryName"

    # The system-generated ID of the pull request.
    member pull_request_id : ::String, "pullRequestId"

    # The full commit ID of the commit in the source branch used to create
    # the pull request, or in the case of an updated pull request, the full
    # commit ID of the commit used to update the pull request.
    member before_commit_id : ::String, "beforeCommitId"

    # The full commit ID of the commit in the destination branch where the
    # pull request is merged.
    member after_commit_id : ::String, "afterCommitId"

    # In the directionality of the pull request, the blob ID of the before
    # blob.
    member before_blob_id : ::String, "beforeBlobId"

    # In the directionality of the pull request, the blob ID of the after
    # blob.
    member after_blob_id : ::String, "afterBlobId"

    # The location of the change where you posted your comment.
    member location : AWS::CodeCommit::Location, "location"

    # The content of the comment you posted.
    member comment : AWS::CodeCommit::Comment, "comment"

    define_shape_methods
  end

  class PostCommentReplyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the comment to which you want to reply. To
    # get this ID, use GetCommentsForComparedCommit or
    # GetCommentsForPullRequest.
    member in_reply_to : ::String, "inReplyTo", required: true

    # A unique, client-generated idempotency token that, when provided in a
    # request, ensures the request cannot be repeated with a changed
    # parameter. If a request is received with the same parameters and a
    # token is included, the request returns information about the initial
    # request that used that token.
    member client_request_token : ::String, "clientRequestToken"

    # **Required.**
    # The contents of your reply to a comment.
    member content : ::String, "content", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class PostCommentReplyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the reply to a comment.
    member comment : AWS::CodeCommit::Comment, "comment"

    define_shape_methods
  end

  # Returns information about a pull request.
  class PullRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated ID of the pull request.
    member pull_request_id : ::String, "pullRequestId"

    # The user-defined title of the pull request. This title is displayed in
    # the list of pull requests to other repository users.
    member title : ::String, "title"

    # The user-defined description of the pull request. This description can
    # be used to clarify what should be reviewed and other details of the
    # request.
    member description : ::String, "description"

    # The day and time of the last user or system activity on the pull
    # request, in timestamp format.
    member last_activity_date : ::Time, "lastActivityDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the pull request was originally created, in
    # timestamp format.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The status of the pull request. Pull request status can only change
    # from `OPEN` to `CLOSED`.
    member pull_request_status : (AWS::CodeCommit::PullRequestStatusEnum | ::String), "pullRequestStatus", converter: AWS::CodeCommit::Converters::PullRequestStatusEnum

    # The Amazon Resource Name (ARN) of the user who created the pull
    # request.
    member author_arn : ::String, "authorArn"

    # The targets of the pull request, including the source branch and
    # destination branch for the pull request.
    member pull_request_targets : ::Array(AWS::CodeCommit::PullRequestTarget), "pullRequestTargets"

    # A unique, client-generated idempotency token that, when provided in a
    # request, ensures the request cannot be repeated with a changed
    # parameter. If a request is received with the same parameters and a
    # token is included, the request returns information about the initial
    # request that used that token.
    member client_request_token : ::String, "clientRequestToken"

    # The system-generated revision ID for the pull request.
    member revision_id : ::String, "revisionId"

    # The approval rules applied to the pull request.
    member approval_rules : ::Array(AWS::CodeCommit::ApprovalRule), "approvalRules"

    define_shape_methods
  end

  struct PullRequestAlreadyClosedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The pull request status cannot be updated because it is already closed.
  class PullRequestAlreadyClosedException < ServiceError
    json_error PullRequestAlreadyClosedExceptionPayload, message: message, message_key: "message"
  end

  struct PullRequestApprovalRulesNotSatisfiedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The pull request cannot be merged because one or more approval rules
  # applied to the pull request have conditions that have not been met.
  class PullRequestApprovalRulesNotSatisfiedException < ServiceError
    json_error PullRequestApprovalRulesNotSatisfiedExceptionPayload, message: message, message_key: "message"
  end

  struct PullRequestCannotBeApprovedByAuthorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The approval cannot be applied because the user approving the pull
  # request matches the user who created the pull request. You cannot
  # approve a pull request that you created.
  class PullRequestCannotBeApprovedByAuthorException < ServiceError
    json_error PullRequestCannotBeApprovedByAuthorExceptionPayload, message: message, message_key: "message"
  end

  # Metadata about the pull request that is used when comparing the pull
  # request source with its destination.
  class PullRequestCreatedEventMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the repository where the pull request was created.
    member repository_name : ::String, "repositoryName"

    # The commit ID on the source branch used when the pull request was
    # created.
    member source_commit_id : ::String, "sourceCommitId"

    # The commit ID of the tip of the branch specified as the destination
    # branch when the pull request was created.
    member destination_commit_id : ::String, "destinationCommitId"

    # The commit ID of the most recent commit that the source branch and the
    # destination branch have in common.
    member merge_base : ::String, "mergeBase"

    define_shape_methods
  end

  struct PullRequestDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The pull request ID could not be found. Make sure that you have
  # specified the correct repository name and pull request ID, and then try
  # again.
  class PullRequestDoesNotExistException < ServiceError
    json_error PullRequestDoesNotExistExceptionPayload, message: message, message_key: "message"
  end

  # Returns information about a pull request event.
  class PullRequestEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated ID of the pull request.
    member pull_request_id : ::String, "pullRequestId"

    # The day and time of the pull request event, in timestamp format.
    member event_date : ::Time, "eventDate", converter: AWS::JSON::EpochSecondsConverter

    # The type of the pull request event (for example, a status change event
    # (PULL_REQUEST_STATUS_CHANGED) or update event
    # (PULL_REQUEST_SOURCE_REFERENCE_UPDATED)).
    member pull_request_event_type : (AWS::CodeCommit::PullRequestEventType | ::String), "pullRequestEventType", converter: AWS::CodeCommit::Converters::PullRequestEventType

    # The Amazon Resource Name (ARN) of the user whose actions resulted in
    # the event. Examples include updating the pull request with more
    # commits or changing the status of a pull request.
    member actor_arn : ::String, "actorArn"

    # Information about the source and destination branches for the pull
    # request.
    member pull_request_created_event_metadata : AWS::CodeCommit::PullRequestCreatedEventMetadata, "pullRequestCreatedEventMetadata"

    # Information about the change in status for the pull request event.
    member pull_request_status_changed_event_metadata : AWS::CodeCommit::PullRequestStatusChangedEventMetadata, "pullRequestStatusChangedEventMetadata"

    # Information about the updated source branch for the pull request
    # event.
    member pull_request_source_reference_updated_event_metadata : AWS::CodeCommit::PullRequestSourceReferenceUpdatedEventMetadata, "pullRequestSourceReferenceUpdatedEventMetadata"

    # Information about the change in mergability state for the pull request
    # event.
    member pull_request_merged_state_changed_event_metadata : AWS::CodeCommit::PullRequestMergedStateChangedEventMetadata, "pullRequestMergedStateChangedEventMetadata"

    # Information about a pull request event.
    member approval_rule_event_metadata : AWS::CodeCommit::ApprovalRuleEventMetadata, "approvalRuleEventMetadata"

    # Information about an approval state change for a pull request.
    member approval_state_changed_event_metadata : AWS::CodeCommit::ApprovalStateChangedEventMetadata, "approvalStateChangedEventMetadata"

    # Information about an approval rule override event for a pull request.
    member approval_rule_overridden_event_metadata : AWS::CodeCommit::ApprovalRuleOverriddenEventMetadata, "approvalRuleOverriddenEventMetadata"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCommit::PullRequestEventType, PullRequestEventType,
    {PullRequestCreated, "PULL_REQUEST_CREATED", ""},
    {PullRequestStatusChanged, "PULL_REQUEST_STATUS_CHANGED", ""},
    {PullRequestSourceReferenceUpdated, "PULL_REQUEST_SOURCE_REFERENCE_UPDATED", ""},
    {PullRequestMergeStateChanged, "PULL_REQUEST_MERGE_STATE_CHANGED", ""},
    {PullRequestApprovalRuleCreated, "PULL_REQUEST_APPROVAL_RULE_CREATED", ""},
    {PullRequestApprovalRuleUpdated, "PULL_REQUEST_APPROVAL_RULE_UPDATED", ""},
    {PullRequestApprovalRuleDeleted, "PULL_REQUEST_APPROVAL_RULE_DELETED", ""},
    {PullRequestApprovalRuleOverridden, "PULL_REQUEST_APPROVAL_RULE_OVERRIDDEN", ""},
    {PullRequestApprovalStateChanged, "PULL_REQUEST_APPROVAL_STATE_CHANGED", ""},
  )

  struct PullRequestIdRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A pull request ID is required, but none was provided.
  class PullRequestIdRequiredException < ServiceError
    json_error PullRequestIdRequiredExceptionPayload, message: message, message_key: "message"
  end

  # Returns information about the change in the merge state for a pull
  # request event.
  class PullRequestMergedStateChangedEventMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the repository where the pull request was created.
    member repository_name : ::String, "repositoryName"

    # The name of the branch that the pull request is merged into.
    member destination_reference : ::String, "destinationReference"

    # Information about the merge state change event.
    member merge_metadata : AWS::CodeCommit::MergeMetadata, "mergeMetadata"

    define_shape_methods
  end

  # Information about an update to the source branch of a pull request.
  class PullRequestSourceReferenceUpdatedEventMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the repository where the pull request was updated.
    member repository_name : ::String, "repositoryName"

    # The full commit ID of the commit in the destination branch that was
    # the tip of the branch at the time the pull request was updated.
    member before_commit_id : ::String, "beforeCommitId"

    # The full commit ID of the commit in the source branch that was the tip
    # of the branch at the time the pull request was updated.
    member after_commit_id : ::String, "afterCommitId"

    # The commit ID of the most recent commit that the source branch and the
    # destination branch have in common.
    member merge_base : ::String, "mergeBase"

    define_shape_methods
  end

  # Information about a change to the status of a pull request.
  class PullRequestStatusChangedEventMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The changed status of the pull request.
    member pull_request_status : (AWS::CodeCommit::PullRequestStatusEnum | ::String), "pullRequestStatus", converter: AWS::CodeCommit::Converters::PullRequestStatusEnum

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCommit::PullRequestStatusEnum, PullRequestStatusEnum,
    {Open, "OPEN", ""},
    {Closed, "CLOSED", ""},
  )

  struct PullRequestStatusRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A pull request status is required, but none was provided.
  class PullRequestStatusRequiredException < ServiceError
    json_error PullRequestStatusRequiredExceptionPayload, message: message, message_key: "message"
  end

  # Returns information about a pull request target.
  class PullRequestTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the repository that contains the pull request source and
    # destination branches.
    member repository_name : ::String, "repositoryName"

    # The branch of the repository that contains the changes for the pull
    # request. Also known as the source branch.
    member source_reference : ::String, "sourceReference"

    # The branch of the repository where the pull request changes are
    # merged. Also known as the destination branch.
    member destination_reference : ::String, "destinationReference"

    # The full commit ID that is the tip of the destination branch. This is
    # the commit where the pull request was or will be merged.
    member destination_commit : ::String, "destinationCommit"

    # The full commit ID of the tip of the source branch used to create the
    # pull request. If the pull request branch is updated by a push while
    # the pull request is open, the commit ID changes to reflect the new tip
    # of the branch.
    member source_commit : ::String, "sourceCommit"

    # The commit ID of the most recent commit that the source branch and the
    # destination branch have in common.
    member merge_base : ::String, "mergeBase"

    # Returns metadata about the state of the merge, including whether the
    # merge has been made.
    member merge_metadata : AWS::CodeCommit::MergeMetadata, "mergeMetadata"

    define_shape_methods
  end

  class PutCommentReactionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the comment to which you want to add or update a reaction.
    member comment_id : ::String, "commentId", required: true

    # **Required.**
    # The emoji reaction you want to add or update. To remove a reaction,
    # provide a value of blank or null. You can also provide the value of
    # none. For information about emoji reaction values supported in
    # CodeCommit, see the [CodeCommit User
    # Guide](https://docs.aws.amazon.com/codecommit/latest/userguide/how-to-commit-comment.html#emoji-reaction-table).
    member reaction_value : ::String, "reactionValue", required: true

    define_shape_methods
  end

  # Information about a file added or updated as part of a commit.
  class PutFileEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The full path to the file in the repository, including the name of the
    # file.
    member file_path : ::String, "filePath", required: true

    # The extrapolated file mode permissions for the file. Valid values
    # include EXECUTABLE and NORMAL.
    member file_mode : (AWS::CodeCommit::FileModeTypeEnum | ::String), "fileMode", converter: AWS::CodeCommit::Converters::FileModeTypeEnum

    # The content of the file, if a source file is not specified.
    member file_content : ::Bytes, "fileContent", converter: AWS::JSON::Base64Converter

    # The name and full path of the file that contains the changes you want
    # to make as part of the commit, if you are not providing the file
    # content directly.
    member source_file : AWS::CodeCommit::SourceFileSpecifier, "sourceFile"

    define_shape_methods
  end

  struct PutFileEntryConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The commit cannot be created because one or more files specified in the
  # commit reference both a file and a folder.
  class PutFileEntryConflictException < ServiceError
    json_error PutFileEntryConflictExceptionPayload, message: message, message_key: "message"
  end

  class PutFileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository where you want to add or update the file.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The name of the branch where you want to add or update the file. If
    # this is an empty repository, this branch is created.
    member branch_name : ::String, "branchName", required: true

    # **Required.**
    # The content of the file, in binary object format.
    member file_content : ::Bytes, "fileContent", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The name of the file you want to add or update, including the relative
    # path to the file in the repository.
    #
    # **Note:**
    #
    # If the path does not currently exist in the repository, the path is
    # created as part of adding the file.
    member file_path : ::String, "filePath", required: true

    # The file mode permissions of the blob. Valid file mode permissions are
    # listed here.
    member file_mode : (AWS::CodeCommit::FileModeTypeEnum | ::String), "fileMode", converter: AWS::CodeCommit::Converters::FileModeTypeEnum

    # The full commit ID of the head commit in the branch where you want to
    # add or update the file. If this is an empty repository, no commit ID
    # is required. If this is not an empty repository, a commit ID is
    # required.
    #
    # The commit ID must match the ID of the head commit at the time of the
    # operation. Otherwise, an error occurs, and the file is not added or
    # updated.
    member parent_commit_id : ::String, "parentCommitId"

    # A message about why this file was added or updated. Although it is
    # optional, a message makes the commit history for your repository more
    # useful.
    member commit_message : ::String, "commitMessage"

    # The name of the person adding or updating the file. Although it is
    # optional, a name makes the commit history for your repository more
    # useful.
    member name : ::String, "name"

    # An email address for the person adding or updating the file.
    member email : ::String, "email"

    define_shape_methods
  end

  class PutFileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The full SHA ID of the commit that contains this file change.
    member commit_id : ::String, "commitId", required: true

    # **Required.**
    # The ID of the blob, which is its SHA-1 pointer.
    member blob_id : ::String, "blobId", required: true

    # **Required.**
    # The full SHA-1 pointer of the tree information for the commit that
    # contains this file change.
    member tree_id : ::String, "treeId", required: true

    define_shape_methods
  end

  # Represents the input of a put repository triggers operation.
  class PutRepositoryTriggersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository where you want to create or update the
    # trigger.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The JSON block of configuration information for each trigger.
    member triggers : ::Array(AWS::CodeCommit::RepositoryTrigger), "triggers", required: true

    define_shape_methods
  end

  # Represents the output of a put repository triggers operation.
  class PutRepositoryTriggersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated unique ID for the create or update operation.
    member configuration_id : ::String, "configurationId"

    define_shape_methods
  end

  # Information about the reaction values provided by users on a comment.
  class ReactionForComment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reaction for a specified comment.
    member reaction : AWS::CodeCommit::ReactionValueFormats, "reaction"

    # The Amazon Resource Names (ARNs) of users who have provided reactions
    # to the comment.
    member reaction_users : ::Array(::String), "reactionUsers"

    # A numerical count of users who reacted with the specified emoji whose
    # identities have been subsequently deleted from IAM. While these IAM
    # users or roles no longer exist, the reactions might still appear in
    # total reaction counts.
    member reactions_from_deleted_users_count : ::Int32, "reactionsFromDeletedUsersCount"

    define_shape_methods
  end

  struct ReactionLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The number of reactions has been exceeded. Reactions are limited to one
  # reaction per user for each individual comment ID.
  class ReactionLimitExceededException < ServiceError
    json_error ReactionLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # Information about the values for reactions to a comment. CodeCommit
  # supports a limited set of reactions.
  class ReactionValueFormats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Emoji Version 1.0 graphic of the reaction. These graphics are
    # interpreted slightly differently on different operating systems.
    member emoji : ::String, "emoji"

    # The emoji short code for the reaction. Short codes are interpreted
    # slightly differently on different operating systems.
    member short_code : ::String, "shortCode"

    # The Unicode codepoint for the reaction.
    member unicode : ::String, "unicode"

    define_shape_methods
  end

  struct ReactionValueRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A reaction value is required.
  class ReactionValueRequiredException < ServiceError
    json_error ReactionValueRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct ReferenceDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified reference does not exist. You must provide a full commit
  # ID.
  class ReferenceDoesNotExistException < ServiceError
    json_error ReferenceDoesNotExistExceptionPayload, message: message, message_key: "message"
  end

  struct ReferenceNameRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A reference name is required, but none was provided.
  class ReferenceNameRequiredException < ServiceError
    json_error ReferenceNameRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct ReferenceTypeNotSupportedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified reference is not a supported type.
  class ReferenceTypeNotSupportedException < ServiceError
    json_error ReferenceTypeNotSupportedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCommit::RelativeFileVersionEnum, RelativeFileVersionEnum,
    {Before, "BEFORE", ""},
    {After, "AFTER", ""},
  )

  # Information about a replacement content entry in the conflict of a merge
  # or pull request operation.
  class ReplaceContentEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path of the conflicting file.
    member file_path : ::String, "filePath", required: true

    # **Required.**
    # The replacement type to use when determining how to resolve the
    # conflict.
    member replacement_type : (AWS::CodeCommit::ReplacementTypeEnum | ::String), "replacementType", converter: AWS::CodeCommit::Converters::ReplacementTypeEnum, required: true

    # The base-64 encoded content to use when the replacement type is
    # USE_NEW_CONTENT.
    member content : ::Bytes, "content", converter: AWS::JSON::Base64Converter

    # The file mode to apply during conflict resoltion.
    member file_mode : (AWS::CodeCommit::FileModeTypeEnum | ::String), "fileMode", converter: AWS::CodeCommit::Converters::FileModeTypeEnum

    define_shape_methods
  end

  struct ReplacementContentRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # USE_NEW_CONTENT was specified, but no replacement content has been
  # provided.
  class ReplacementContentRequiredException < ServiceError
    json_error ReplacementContentRequiredExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCommit::ReplacementTypeEnum, ReplacementTypeEnum,
    {KeepBase, "KEEP_BASE", ""},
    {KeepSource, "KEEP_SOURCE", ""},
    {KeepDestination, "KEEP_DESTINATION", ""},
    {UseNewContent, "USE_NEW_CONTENT", ""},
  )

  struct ReplacementTypeRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A replacement type is required.
  class ReplacementTypeRequiredException < ServiceError
    json_error ReplacementTypeRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct RepositoryDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified repository does not exist.
  class RepositoryDoesNotExistException < ServiceError
    json_error RepositoryDoesNotExistExceptionPayload, message: message, message_key: "message"
  end

  struct RepositoryLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A repository resource limit was exceeded.
  class RepositoryLimitExceededException < ServiceError
    json_error RepositoryLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # Information about a repository.
  class RepositoryMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Amazon Web Services account associated with the
    # repository.
    member account_id : ::String, "accountId"

    # The ID of the repository.
    member repository_id : ::String, "repositoryId"

    # The repository's name.
    member repository_name : ::String, "repositoryName"

    # A comment or description about the repository.
    member repository_description : ::String, "repositoryDescription"

    # The repository's default branch name.
    member default_branch : ::String, "defaultBranch"

    # The date and time the repository was last modified, in timestamp
    # format.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the repository was created, in timestamp format.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The URL to use for cloning the repository over HTTPS.
    member clone_url_http : ::String, "cloneUrlHttp"

    # The URL to use for cloning the repository over SSH.
    member clone_url_ssh : ::String, "cloneUrlSsh"

    # The Amazon Resource Name (ARN) of the repository.
    member arn : ::String, "Arn"

    # The ID of the Key Management Service encryption key used to encrypt
    # and decrypt the repository.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods
  end

  struct RepositoryNameExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified repository name already exists.
  class RepositoryNameExistsException < ServiceError
    json_error RepositoryNameExistsExceptionPayload, message: message, message_key: "message"
  end

  # Information about a repository name and ID.
  class RepositoryNameIdPair
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name associated with the repository.
    member repository_name : ::String, "repositoryName"

    # The ID associated with the repository.
    member repository_id : ::String, "repositoryId"

    define_shape_methods
  end

  struct RepositoryNameRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A repository name is required, but was not specified.
  class RepositoryNameRequiredException < ServiceError
    json_error RepositoryNameRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct RepositoryNamesRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # At least one repository name object is required, but was not specified.
  class RepositoryNamesRequiredException < ServiceError
    json_error RepositoryNamesRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct RepositoryNotAssociatedWithPullRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The repository does not contain any pull requests with that pull request
  # ID. Use GetPullRequest to verify the correct repository name for the
  # pull request ID.
  class RepositoryNotAssociatedWithPullRequestException < ServiceError
    json_error RepositoryNotAssociatedWithPullRequestExceptionPayload, message: message, message_key: "message"
  end

  # Information about a trigger for a repository.
  #
  # **Note:**
  #
  # If you want to receive notifications about repository events, consider
  # using notifications instead of triggers. For more information, see
  # [Configuring notifications for repository
  # events](https://docs.aws.amazon.com/codecommit/latest/userguide/how-to-repository-email.html).
  class RepositoryTrigger
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the trigger.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the resource that is the target for a trigger (for example,
    # the ARN of a topic in Amazon SNS).
    member destination_arn : ::String, "destinationArn", required: true

    # **Required.**
    # The repository events that cause the trigger to run actions in another
    # service, such as sending a notification through Amazon SNS.
    #
    # **Note:**
    #
    # The valid value "all" cannot be used with any other values.
    member events : ::Array((AWS::CodeCommit::RepositoryTriggerEventEnum | ::String)), "events", converter: ::JSON::ArrayConverter(AWS::CodeCommit::Converters::RepositoryTriggerEventEnum), required: true

    # Any custom data associated with the trigger to be included in the
    # information sent to the target of the trigger.
    member custom_data : ::String, "customData"

    # The branches to be included in the trigger configuration. If you
    # specify an empty array, the trigger applies to all branches.
    #
    # **Note:**
    #
    # Although no content is required in the array, you must include the
    # array itself.
    member branches : ::Array(::String), "branches"

    define_shape_methods
  end

  struct RepositoryTriggerBranchNameListRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # At least one branch name is required, but was not specified in the
  # trigger configuration.
  class RepositoryTriggerBranchNameListRequiredException < ServiceError
    json_error RepositoryTriggerBranchNameListRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct RepositoryTriggerDestinationArnRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A destination ARN for the target service for the trigger is required,
  # but was not specified.
  class RepositoryTriggerDestinationArnRequiredException < ServiceError
    json_error RepositoryTriggerDestinationArnRequiredExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCommit::RepositoryTriggerEventEnum, RepositoryTriggerEventEnum,
    {All, "all", ""},
    {UpdateReference, "updateReference", ""},
    {CreateReference, "createReference", ""},
    {DeleteReference, "deleteReference", ""},
  )

  struct RepositoryTriggerEventsListRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # At least one event for the trigger is required, but was not specified.
  class RepositoryTriggerEventsListRequiredException < ServiceError
    json_error RepositoryTriggerEventsListRequiredExceptionPayload, message: message, message_key: "message"
  end

  # A trigger failed to run.
  class RepositoryTriggerExecutionFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the trigger that did not run.
    member trigger : ::String, "trigger"

    # Message information about the trigger that did not run.
    member failure_message : ::String, "failureMessage"

    define_shape_methods
  end

  struct RepositoryTriggerNameRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A name for the trigger is required, but was not specified.
  class RepositoryTriggerNameRequiredException < ServiceError
    json_error RepositoryTriggerNameRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct RepositoryTriggersListRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The list of triggers for the repository is required, but was not
  # specified.
  class RepositoryTriggersListRequiredException < ServiceError
    json_error RepositoryTriggersListRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceArnRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A valid Amazon Resource Name (ARN) for an CodeCommit resource is
  # required. For a list of valid resources in CodeCommit, see [CodeCommit
  # Resources and
  # Operations](https://docs.aws.amazon.com/codecommit/latest/userguide/auth-and-access-control-iam-access-control-identity-based.html#arn-formats)
  # in the CodeCommit User Guide.
  class ResourceArnRequiredException < ServiceError
    json_error ResourceArnRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct RestrictedSourceFileExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The commit cannot be created because one of the changes specifies
  # copying or moving a .gitkeep file.
  class RestrictedSourceFileException < ServiceError
    json_error RestrictedSourceFileExceptionPayload, message: message, message_key: "message"
  end

  struct RevisionIdRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A revision ID is required, but was not provided.
  class RevisionIdRequiredException < ServiceError
    json_error RevisionIdRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct RevisionNotCurrentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The revision ID provided in the request does not match the current
  # revision ID. Use GetPullRequest to retrieve the current revision ID.
  class RevisionNotCurrentException < ServiceError
    json_error RevisionNotCurrentExceptionPayload, message: message, message_key: "message"
  end

  struct SameFileContentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The file was not added or updated because the content of the file is
  # exactly the same as the content of that file in the repository and
  # branch that you specified.
  class SameFileContentException < ServiceError
    json_error SameFileContentExceptionPayload, message: message, message_key: "message"
  end

  struct SamePathRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The commit cannot be created because one or more changes in this commit
  # duplicate actions in the same file path. For example, you cannot make
  # the same delete request to the same file in the same file path twice, or
  # make a delete request and a move request to the same file as part of the
  # same commit.
  class SamePathRequestException < ServiceError
    json_error SamePathRequestExceptionPayload, message: message, message_key: "message"
  end

  # Information about the file mode changes.
  class SetFileModeEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The full path to the file, including the name of the file.
    member file_path : ::String, "filePath", required: true

    # **Required.**
    # The file mode for the file.
    member file_mode : (AWS::CodeCommit::FileModeTypeEnum | ::String), "fileMode", converter: AWS::CodeCommit::Converters::FileModeTypeEnum, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeCommit::SortByEnum, SortByEnum,
    {RepositoryName, "repositoryName", ""},
    {ModifiedDate, "lastModifiedDate", ""},
  )

  struct SourceAndDestinationAreSameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The source branch and destination branch for the pull request are the
  # same. You must specify different branches for the source and
  # destination.
  class SourceAndDestinationAreSameException < ServiceError
    json_error SourceAndDestinationAreSameExceptionPayload, message: message, message_key: "message"
  end

  struct SourceFileOrContentRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The commit cannot be created because no source files or file content
  # have been specified for the commit.
  class SourceFileOrContentRequiredException < ServiceError
    json_error SourceFileOrContentRequiredExceptionPayload, message: message, message_key: "message"
  end

  # Information about a source file that is part of changes made in a
  # commit.
  class SourceFileSpecifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The full path to the file, including the name of the file.
    member file_path : ::String, "filePath", required: true

    # Whether to remove the source file from the parent commit.
    member is_move : ::Bool, "isMove", default: false

    define_shape_methods
  end

  # Returns information about a submodule reference in a repository folder.
  class SubModule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The commit ID that contains the reference to the submodule.
    member commit_id : ::String, "commitId"

    # The fully qualified path to the folder that contains the reference to
    # the submodule.
    member absolute_path : ::String, "absolutePath"

    # The relative path of the submodule from the folder where the query
    # originated.
    member relative_path : ::String, "relativePath"

    define_shape_methods
  end

  # Returns information about a symbolic link in a repository folder.
  class SymbolicLink
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The blob ID that contains the information about the symbolic link.
    member blob_id : ::String, "blobId"

    # The fully qualified path to the folder that contains the symbolic
    # link.
    member absolute_path : ::String, "absolutePath"

    # The relative path of the symbolic link from the folder where the query
    # originated.
    member relative_path : ::String, "relativePath"

    # The file mode permissions of the blob that cotains information about
    # the symbolic link.
    member file_mode : (AWS::CodeCommit::FileModeTypeEnum | ::String), "fileMode", converter: AWS::CodeCommit::Converters::FileModeTypeEnum

    define_shape_methods
  end

  struct TagKeysListRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A list of tag keys is required. The list cannot be empty or null.
  class TagKeysListRequiredException < ServiceError
    json_error TagKeysListRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct TagPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The tag policy is not valid.
  class TagPolicyException < ServiceError
    json_error TagPolicyExceptionPayload, message: message, message_key: "message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to which you want to
    # add or update tags.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The key-value pair to use when tagging this repository.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  struct TagsMapRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A map of tags is required.
  class TagsMapRequiredException < ServiceError
    json_error TagsMapRequiredExceptionPayload, message: message, message_key: "message"
  end

  # Returns information about a target for a pull request.
  class Target
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository that contains the pull request.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The branch of the repository that contains the changes for the pull
    # request. Also known as the source branch.
    member source_reference : ::String, "sourceReference", required: true

    # The branch of the repository where the pull request changes are
    # merged. Also known as the destination branch.
    member destination_reference : ::String, "destinationReference"

    define_shape_methods
  end

  struct TargetRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A pull request target is required. It cannot be empty or null. A pull
  # request target must contain the full values for the repository name,
  # source branch, and destination branch for the pull request.
  class TargetRequiredException < ServiceError
    json_error TargetRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct TargetsRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # An array of target objects is required. It cannot be empty or null.
  class TargetsRequiredException < ServiceError
    json_error TargetsRequiredExceptionPayload, message: message, message_key: "message"
  end

  # Represents the input of a test repository triggers operation.
  class TestRepositoryTriggersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository in which to test the triggers.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The list of triggers to test.
    member triggers : ::Array(AWS::CodeCommit::RepositoryTrigger), "triggers", required: true

    define_shape_methods
  end

  # Represents the output of a test repository triggers operation.
  class TestRepositoryTriggersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of triggers that were successfully tested. This list provides
    # the names of the triggers that were successfully tested, separated by
    # commas.
    member successful_executions : ::Array(::String), "successfulExecutions"

    # The list of triggers that were not tested. This list provides the
    # names of the triggers that could not be tested, separated by commas.
    member failed_executions : ::Array(AWS::CodeCommit::RepositoryTriggerExecutionFailure), "failedExecutions"

    define_shape_methods
  end

  struct TipOfSourceReferenceIsDifferentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The tip of the source branch in the destination repository does not
  # match the tip of the source branch specified in your request. The pull
  # request might have been updated. Make sure that you have the latest
  # changes.
  class TipOfSourceReferenceIsDifferentException < ServiceError
    json_error TipOfSourceReferenceIsDifferentExceptionPayload, message: message, message_key: "message"
  end

  struct TipsDivergenceExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The divergence between the tips of the provided commit specifiers is too
  # great to determine whether there might be any merge conflicts. Locally
  # compare the specifiers using `git diff` or a diff tool.
  class TipsDivergenceExceededException < ServiceError
    json_error TipsDivergenceExceededExceptionPayload, message: message, message_key: "message"
  end

  struct TitleRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A pull request title is required. It cannot be empty or null.
  class TitleRequiredException < ServiceError
    json_error TitleRequiredExceptionPayload, message: message, message_key: "message"
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of tags for an CodeCommit resource has been exceeded.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to which you want to
    # remove tags.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tag key for each tag that you want to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UpdateApprovalRuleTemplateContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the approval rule template where you want to update the
    # content of the rule.
    member approval_rule_template_name : ::String, "approvalRuleTemplateName", required: true

    # **Required.**
    # The content that replaces the existing content of the rule. Content
    # statements must be complete. You cannot provide only the changes.
    member new_rule_content : ::String, "newRuleContent", required: true

    # The SHA-256 hash signature for the content of the approval rule. You
    # can retrieve this information by using GetPullRequest.
    member existing_rule_content_sha256 : ::String, "existingRuleContentSha256"

    define_shape_methods
  end

  class UpdateApprovalRuleTemplateContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member approval_rule_template : AWS::CodeCommit::ApprovalRuleTemplate, "approvalRuleTemplate", required: true

    define_shape_methods
  end

  class UpdateApprovalRuleTemplateDescriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the template for which you want to update the description.
    member approval_rule_template_name : ::String, "approvalRuleTemplateName", required: true

    # **Required.**
    # The updated description of the approval rule template.
    member approval_rule_template_description : ::String, "approvalRuleTemplateDescription", required: true

    define_shape_methods
  end

  class UpdateApprovalRuleTemplateDescriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The structure and content of the updated approval rule template.
    member approval_rule_template : AWS::CodeCommit::ApprovalRuleTemplate, "approvalRuleTemplate", required: true

    define_shape_methods
  end

  class UpdateApprovalRuleTemplateNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current name of the approval rule template.
    member old_approval_rule_template_name : ::String, "oldApprovalRuleTemplateName", required: true

    # **Required.**
    # The new name you want to apply to the approval rule template.
    member new_approval_rule_template_name : ::String, "newApprovalRuleTemplateName", required: true

    define_shape_methods
  end

  class UpdateApprovalRuleTemplateNameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The structure and content of the updated approval rule template.
    member approval_rule_template : AWS::CodeCommit::ApprovalRuleTemplate, "approvalRuleTemplate", required: true

    define_shape_methods
  end

  class UpdateCommentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the comment you want to update. To get this
    # ID, use GetCommentsForComparedCommit or GetCommentsForPullRequest.
    member comment_id : ::String, "commentId", required: true

    # **Required.**
    # The updated content to replace the existing content of the comment.
    member content : ::String, "content", required: true

    define_shape_methods
  end

  class UpdateCommentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the updated comment.
    member comment : AWS::CodeCommit::Comment, "comment"

    define_shape_methods
  end

  # Represents the input of an update default branch operation.
  class UpdateDefaultBranchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository for which you want to set or change the
    # default branch.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The name of the branch to set as the default branch.
    member default_branch_name : ::String, "defaultBranchName", required: true

    define_shape_methods
  end

  class UpdatePullRequestApprovalRuleContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the pull request.
    member pull_request_id : ::String, "pullRequestId", required: true

    # **Required.**
    # The name of the approval rule you want to update.
    member approval_rule_name : ::String, "approvalRuleName", required: true

    # The SHA-256 hash signature for the content of the approval rule. You
    # can retrieve this information by using GetPullRequest.
    member existing_rule_content_sha256 : ::String, "existingRuleContentSha256"

    # **Required.**
    # The updated content for the approval rule.
    #
    # **Note:**
    #
    # When you update the content of the approval rule, you can specify
    # approvers in an approval pool in one of two ways:
    #
    # - **CodeCommitApprovers**: This option only requires an Amazon Web
    #   Services account and a resource. It can be used for both IAM users
    #   and federated access users whose name matches the provided resource
    #   name. This is a very powerful option that offers a great deal of
    #   flexibility. For example, if you specify the Amazon Web Services
    #   account *123456789012* and *Mary_Major*, all of the following are
    #   counted as approvals coming from that user: An IAM user in the
    #   account (arn:aws:iam::*123456789012*:user/*Mary_Major*)
    # - A federated user identified in IAM as Mary_Major
    #   (arn:aws:sts::*123456789012*:federated-user/*Mary_Major*)
    #
    # This option does not recognize an active session of someone assuming
    # the role of CodeCommitReview with a role session name of *Mary_Major*
    # (arn:aws:sts::*123456789012*:assumed-role/CodeCommitReview/*Mary_Major*)
    # unless you include a wildcard (*Mary_Major).
    #
    # **Fully qualified ARN**: This option allows you to specify the fully
    # qualified Amazon Resource Name (ARN) of the IAM user or role.
    #
    # For more information about IAM ARNs, wildcards, and formats, see [IAM
    # Identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html)
    # in the *IAM User Guide*.
    member new_rule_content : ::String, "newRuleContent", required: true

    define_shape_methods
  end

  class UpdatePullRequestApprovalRuleContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the updated approval rule.
    member approval_rule : AWS::CodeCommit::ApprovalRule, "approvalRule", required: true

    define_shape_methods
  end

  class UpdatePullRequestApprovalStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the pull request.
    member pull_request_id : ::String, "pullRequestId", required: true

    # **Required.**
    # The system-generated ID of the revision.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The approval state to associate with the user on the pull request.
    member approval_state : (AWS::CodeCommit::ApprovalState | ::String), "approvalState", converter: AWS::CodeCommit::Converters::ApprovalState, required: true

    define_shape_methods
  end

  class UpdatePullRequestDescriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the pull request. To get this ID, use
    # ListPullRequests.
    member pull_request_id : ::String, "pullRequestId", required: true

    # **Required.**
    # The updated content of the description for the pull request. This
    # content replaces the existing description.
    member description : ::String, "description", required: true

    define_shape_methods
  end

  class UpdatePullRequestDescriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the updated pull request.
    member pull_request : AWS::CodeCommit::PullRequest, "pullRequest", required: true

    define_shape_methods
  end

  class UpdatePullRequestStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the pull request. To get this ID, use
    # ListPullRequests.
    member pull_request_id : ::String, "pullRequestId", required: true

    # **Required.**
    # The status of the pull request. The only valid operations are to
    # update the status from `OPEN` to `OPEN`, `OPEN` to `CLOSED` or from
    # `CLOSED` to `CLOSED`.
    member pull_request_status : (AWS::CodeCommit::PullRequestStatusEnum | ::String), "pullRequestStatus", converter: AWS::CodeCommit::Converters::PullRequestStatusEnum, required: true

    define_shape_methods
  end

  class UpdatePullRequestStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the pull request.
    member pull_request : AWS::CodeCommit::PullRequest, "pullRequest", required: true

    define_shape_methods
  end

  class UpdatePullRequestTitleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The system-generated ID of the pull request. To get this ID, use
    # ListPullRequests.
    member pull_request_id : ::String, "pullRequestId", required: true

    # **Required.**
    # The updated title of the pull request. This replaces the existing
    # title.
    member title : ::String, "title", required: true

    define_shape_methods
  end

  class UpdatePullRequestTitleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the updated pull request.
    member pull_request : AWS::CodeCommit::PullRequest, "pullRequest", required: true

    define_shape_methods
  end

  # Represents the input of an update repository description operation.
  class UpdateRepositoryDescriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository to set or change the comment or description
    # for.
    member repository_name : ::String, "repositoryName", required: true

    # The new comment or description for the specified repository.
    # Repository descriptions are limited to 1,000 characters.
    member repository_description : ::String, "repositoryDescription"

    define_shape_methods
  end

  class UpdateRepositoryEncryptionKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the repository for which you want to update the KMS
    # encryption key used to encrypt and decrypt the repository.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The ID of the encryption key. You can view the ID of an encryption key
    # in the KMS console, or use the KMS APIs to programmatically retrieve a
    # key ID. For more information about acceptable values for keyID, see
    # [KeyId](https://docs.aws.amazon.com/kms/latest/APIReference/API_Decrypt.html#KMS-Decrypt-request-KeyId)
    # in the Decrypt API description in the *Key Management Service API
    # Reference*.
    member kms_key_id : ::String, "kmsKeyId", required: true

    define_shape_methods
  end

  class UpdateRepositoryEncryptionKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the repository.
    member repository_id : ::String, "repositoryId"

    # The ID of the encryption key.
    member kms_key_id : ::String, "kmsKeyId"

    # The ID of the encryption key formerly used to encrypt and decrypt the
    # repository.
    member original_kms_key_id : ::String, "originalKmsKeyId"

    define_shape_methods
  end

  # Represents the input of an update repository description operation.
  class UpdateRepositoryNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current name of the repository.
    member old_name : ::String, "oldName", required: true

    # **Required.**
    # The new name for the repository.
    member new_name : ::String, "newName", required: true

    define_shape_methods
  end

  # Information about the user who made a specified commit.
  class UserInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the user who made the specified commit.
    member name : ::String, "name"

    # The email address associated with the user who made the commit, if
    # any.
    member email : ::String, "email"

    # The date when the specified commit was commited, in timestamp format
    # with GMT offset.
    member date : ::String, "date"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Any message associated with the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified input is either not valid, or it could not be validated.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
